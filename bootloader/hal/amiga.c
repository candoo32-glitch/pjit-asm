/*
 * amiga.c -- the bootloader's accesses to the Amiga's bus (the GPMC window, 16-bit device memory at guest address 0). The Beta boards meet the Amiga's data lines
 * straight; the byte-swapper board crosses D7:D0 with D15:D8. Through the swapper a little-endian halfword load sees the 68000's word byte-reversed and a byte
 * keeps its address; straight, the load sees the word as it is and a byte travels on the other lane, so it is written at address ^ 1 and the GreenPAK raises
 * the strobe of that lane (asn_image_noswap). Reads take the whole word, which needs no strobe choice.
 *
 * The board kind is detected before the GPMC starts and while the Amiga is held in RESET. The GreenPAK supply test (v0.8+ powers it from ball M1; v0.6 does
 * not) runs every boot and takes precedence; an EEPROM record is a fallback if the electrical test is inconclusive. ROM contents do not select the lane mapping.
 *
 * Copyright (c) 2026 the Buffee Project - http://www.buffee.ca
 * Licensed under Creative Commons Attribution-NonCommercial-ShareAlike 4.0 International (see LICENSE).
 */
#include "main.h"
#include "gpak.h"
#include "amiga.h"
#include "../src/request.h"

int amiga_lanes = LANES_SWAPPER;
int amiga_lanes_from = LANES_FROM_NONE;

static const char* const lanes_name[] = { "through the byte swapper", "straight (no byte swapper): bytes swapped in software" };
static const char* const lanes_from_name[] = { "assumed", "the board kind stored in the EEPROM", "the GreenPAK supply test", "the byte-swapper safe default" };

static inline uint16_t raw16(uint32_t a) { return *(volatile uint16_t*)(a & ~1u); }

uint16_t AmigaRead16(uint32_t a) {
    uint16_t w = raw16(a);
    return amiga_lanes == LANES_STRAIGHT ? w : __builtin_bswap16(w);
}

void AmigaWrite16(uint32_t a, uint16_t v) {
    *(volatile uint16_t*)(a & ~1u) = amiga_lanes == LANES_STRAIGHT ? v : __builtin_bswap16(v);
}

uint8_t AmigaRead8(uint32_t a) {
    uint16_t w = AmigaRead16(a);
    return (a & 1) ? (uint8_t)w : (uint8_t)(w >> 8);
}

void AmigaWrite8(uint32_t a, uint8_t v) {
    *(volatile uint8_t*)(amiga_lanes == LANES_STRAIGHT ? a ^ 1u : a) = v;
}

/* A Kickstart's 32-bit words, added with each carry folded back in, come to FFFFFFFF (a 256 KB one seen twice in 512 KB too). The sum does not change when words
   change places, so it misses a read from the wrong address; AmigaCopyROM compares two reads as well. An image that is not a Kickstart is not checked. */
int KickstartSumOK(const void* image, uint32_t bytes) {
    const uint8_t* p = (const uint8_t*)image;
    uint32_t sum = 0, w, i;

    if (bytes < 0x40000u || p[0] != 0x11 || (p[1] != 0x11 && p[1] != 0x14)) return 1;
    for (i = 0; i < bytes; i += 4) {
        w = (uint32_t)p[i] << 24 | (uint32_t)p[i + 1] << 16 | (uint32_t)p[i + 2] << 8 | p[i + 3];
        sum += w;
        if (sum < w) sum++;
    }
    return sum == 0xFFFFFFFFu;
}

uint32_t AmigaCompare(const void* copy, uint32_t src, uint32_t bytes) {
    const uint16_t* c = (const uint16_t*)copy;
    uint32_t i, bad = 0;
    uint16_t w;

    for (i = 0; i < bytes / 2; i++) {
        w = raw16(src + 2 * i);
        if (amiga_lanes == LANES_STRAIGHT) w = __builtin_bswap16(w);
        bad += w != c[i];
    }
    return bad;
}

/* A ROM read through the bus for MapROM or the flash: read, read again and compare, and check a Kickstart's sum; a few tries, each line of the console saying why. */
int AmigaCopyROM(void* dst, uint32_t src, uint32_t bytes) {
    const uint32_t step = 0x2000u;                                 /* between looks at ESC */
    uint32_t i, bad;
    int k;

    for (k = 0; k < ROM_COPY_TRIES; k++) {
        for (i = 0; i < bytes; i += step) { AmigaCopy((uint8_t*)dst + i, src + i, step); if (uart_break) return -2; }
        for (i = 0, bad = 0; i < bytes; i += step) { bad += AmigaCompare((uint8_t*)dst + i, src + i, step); if (uart_break) return -2; }
        if (bad) printf("ROM at %06lX: %lu words read differently twice: reading it again\n", (unsigned long)src, (unsigned long)bad);
        else if (!KickstartSumOK(dst, bytes)) printf("ROM at %06lX: a bad Kickstart checksum: reading it again\n", (unsigned long)src);
        else return 0;
    }
    printf("ROM at %06lX: no good copy in %d tries: the bus misreads\n", (unsigned long)src, ROM_COPY_TRIES);
    return -1;
}

void AmigaCopy(void* dst, uint32_t src, uint32_t bytes) {
    uint16_t* d = (uint16_t*)dst;
    uint32_t i;

    if (amiga_lanes == LANES_STRAIGHT) for (i = 0; i < bytes / 2; i++) d[i] = __builtin_bswap16(raw16(src + 2 * i));
    else for (i = 0; i < bytes / 2; i++) d[i] = raw16(src + 2 * i);        /* through the swapper the halfword is already in memory order */
}

static int UseLanes(int lanes, int from) {
    if (!GPUseImage(lanes == LANES_STRAIGHT)) return 0;
    amiga_lanes = lanes;
    amiga_lanes_from = from;
    return 1;
}

static int StoreKind(int kind) {                                /* not under the debugger, where only a request writes: the next boot from the flash stores it */
    if (boot.eeprom == CFG_NO_EEPROM || jtag_entry[0] == JTAG_MAGIC || SaveBoardKind(kind)) return 0;
    info("Board kind stored in the EEPROM\n");
    return 1;
}

int AmigaFindLanes(void) {
    int kind = LoadBoardKind(), p = GPPowerTest(), lanes;

    /* This runs before GPMC initialization and before RESET is released. */
    if (p == -2) { printf("Data lines: GreenPAK image restore failed during detection\n"); return -1; }
    if (p >= 0) {
        lanes = p ? LANES_SWAPPER : LANES_STRAIGHT;
        if (kind >= 0 && kind != lanes) printf("Data lines: supply test overrides the EEPROM board record\n");
        if (!UseLanes(lanes, LANES_FROM_TEST)) { printf("Data lines: could not load the detected GreenPAK image\n"); return -1; }
        if (kind != lanes) StoreKind(lanes);
    } else if (kind >= 0) {
        lanes = kind;
        if (!UseLanes(lanes, LANES_FROM_RECORD)) { printf("Data lines: could not load the EEPROM-selected GreenPAK image\n"); return -1; }
        printf("Data lines: GreenPAK supply test inconclusive; using EEPROM board record\n");
    } else {
        lanes = LANES_SWAPPER;
        if (!UseLanes(lanes, LANES_FROM_ASSUMED)) { printf("Data lines: could not load the default GreenPAK image\n"); return -1; }
        printf("Data lines: GreenPAK supply test inconclusive and no EEPROM board record; using byte-swapper default\n");
    }
    printf("GreenPAK byte swapper: %s (%s)\n",
           lanes == LANES_SWAPPER ? "enabled" : "disabled", lanes_from_name[amiga_lanes_from]);
    info("Data lines: %s (%s)\n", lanes_name[amiga_lanes], lanes_from_name[amiga_lanes_from]);
    return 0;
}

int AmigaRetestLanes(void) {
    int p = GPPowerTest();

    if (p < 0) return -1;
    if (!UseLanes(p ? LANES_SWAPPER : LANES_STRAIGHT, LANES_FROM_TEST)) return -1;
    StoreKind(amiga_lanes);
    return amiga_lanes;
}

const char* AmigaLanesName(void) {
    return amiga_lanes_from == LANES_FROM_NONE ? "not known yet" : lanes_name[amiga_lanes];
}

const char* AmigaLanesFrom(void) {
    return lanes_from_name[amiga_lanes_from];
}
