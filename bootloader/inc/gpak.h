#ifndef __GPAK_H__
#define __GPAK_H__

#include <stdint.h>

extern int  DetectGP(void);             /* finds the GreenPAK on I2C0 and writes the bus-logic design into it */
extern void GPEnableASn(void);          /* lets the GreenPAK drive ASn */
extern void GPReloadImage(void);        /* writes the design again (as at boot) */
extern int  GPUseImage(int noswap);     /* 1 if the selected board design was written, 0 if a write failed */
extern int  GPPowerTest(void);          /* 1: M1 powers the GreenPAK (swapper board), 0: it does not (straight), -1: inconclusive, -2: image restore failed */
extern void GPSetPhase(uint8_t table);  /* selects the parity gate's truth table */
extern int  ASNCalibrate(void);         /* hal/gpmc.c: chooses the table that puts ASn on the right clock phase; preserves chip RAM, -1 if it cannot */

#endif
