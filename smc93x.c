/*****************************************************************************

       Copyright © 1993, 1994 Digital Equipment Corporation,
                       Maynard, Massachusetts.

                        All Rights Reserved

Permission to use, copy, modify, and distribute this software and its 
documentation for any purpose and without fee is hereby granted, provided  
that the copyright notice and this permission notice appear in all copies  
of software and supporting documentation, and that the name of Digital not  
be used in advertising or publicity pertaining to distribution of the software 
without specific, written prior permission. Digital grants this permission 
provided that you prominently mark, as not part of the original, any 
modifications made to this software or documentation.

Digital Equipment Corporation disclaims all warranties and/or guarantees  
with regard to this software, including all implied warranties of fitness for 
a particular purpose and merchantability, and makes no representations 
regarding the use of, or the results of the use of, the software and 
documentation in terms of correctness, accuracy, reliability, currentness or
otherwise; and you rely on the software, documentation and results solely at 
your own risk. 

******************************************************************************/

#include <asm/io.h>
#include <linux/delay.h>

unsigned long loops_per_sec = (1 << 12);
/* configuration on/off keys */
#define CONFIG_ON_KEY           0x55
#define CONFIG_OFF_KEY          0xaa


#define SER1                    4
#define SER2                    5
#define KYBD                    7

/* device "activate" register contents */
#define DEVICE_ON               1
#define DEVICE_OFF              0


/* Chip register offsets from base */
#define CONFIG_CONTROL          0x02
#define INDEX_ADDRESS           0x03
#define LOGICAL_DEVICE_NUMBER   0x07
#define DEVICE_ID               0x20
#define DEVICE_REV              0x21
#define POWER_CONTROL           0x22
#define POWER_MGMT              0x23
#define OSC                     0x24

#define ACTIVATE                0x30
#define ADDR_HI                 0x60
#define ADDR_LO                 0x61
#define INTERRUPT_SEL           0x70
#define INTERRUPT_SEL_2         0x72	/* KYBD/MOUS only */
#define DMA_CHANNEL_SEL         0x74	/* FDC/PARP only */



/* values that we read back that are expected ... */
#define VALID_DEVICE_ID         2


/* default device addresses */
#define KYBD_INTERRUPT          1
#define MOUS_INTERRUPT          12
#define COM2_BASE               0x2f8
#define COM2_INTERRUPT          3
#define COM1_BASE               0x3f8
#define COM1_INTERRUPT          4
#define PARP_BASE               0x3bc
#define PARP_INTERRUPT          7

static unsigned long SMCConfigState(unsigned long baseAddr)
{
	unsigned char devId;
	unsigned char devRev;

	unsigned long configPort;
	unsigned long indexPort;
	unsigned long dataPort;

	int i;

	configPort = indexPort = baseAddr;
	dataPort = configPort + 1;

#define NUM_RETRIES 5

	for (i = 0; i < NUM_RETRIES; i++) {
		outb(CONFIG_ON_KEY, configPort);
		outb(CONFIG_ON_KEY, configPort);
		outb(DEVICE_ID, indexPort);
		devId = inb(dataPort);
		if (devId == VALID_DEVICE_ID) {
			outb(DEVICE_REV, indexPort);
			devRev = inb(dataPort);
			break;
		} else
			udelay(100);
	}
	return (i != NUM_RETRIES) ? baseAddr : 0L;
}

static void SMCRunState(unsigned long baseAddr)
{
	outb(CONFIG_OFF_KEY, baseAddr);
}

static unsigned long SMCDetectUltraIO(void)
{
	unsigned long baseAddr;

	baseAddr = 0x3F0;
	if ((baseAddr = SMCConfigState(baseAddr)) == 0x3F0) {
		return (baseAddr);
	}
	baseAddr = 0x370;
	if ((baseAddr = SMCConfigState(baseAddr)) == 0x370) {
		return (baseAddr);
	}
	return ((unsigned long) 0);
}
static void SMCEnableDevice(unsigned long baseAddr,
			    unsigned long device,
			    unsigned long portaddr,
			    unsigned long interrupt)
{
	unsigned long indexPort;
	unsigned long dataPort;

	indexPort = baseAddr;
	dataPort = baseAddr + 1;

	outb(LOGICAL_DEVICE_NUMBER, indexPort);
	outb(device, dataPort);

	outb(ADDR_LO, indexPort);
	outb((portaddr & 0xFF), dataPort);

	outb(ADDR_HI, indexPort);
	outb((portaddr >> 8) & 0xFF, dataPort);

	outb(INTERRUPT_SEL, indexPort);
	outb(interrupt, dataPort);

	outb(ACTIVATE, indexPort);
	outb(DEVICE_ON, dataPort);
}
static void SMCEnableKYBD(unsigned long baseAddr)
{
	unsigned long indexPort;
	unsigned long dataPort;

	indexPort = baseAddr;
	dataPort = baseAddr + 1;

	outb(LOGICAL_DEVICE_NUMBER, indexPort);
	outb(KYBD, dataPort);

	outb(INTERRUPT_SEL, indexPort);	/* Primary interrupt select */
	outb(KYBD_INTERRUPT, dataPort);

	outb(INTERRUPT_SEL_2, indexPort);	/* Secondary interrupt select */
	outb(MOUS_INTERRUPT, dataPort);

	outb(ACTIVATE, indexPort);
	outb(DEVICE_ON, dataPort);
}


int SMC93x_Init(void)
{

	unsigned long SMCUltraBase;
	unsigned long flags;
	__save_and_cli(flags);
	if ((SMCUltraBase = SMCDetectUltraIO()) != 0UL) {
		SMCEnableDevice(SMCUltraBase, SER1, COM1_BASE,
				COM1_INTERRUPT);
		SMCEnableDevice(SMCUltraBase, SER2, COM2_BASE,
				COM2_INTERRUPT);
		SMCEnableKYBD(SMCUltraBase);
	}
	SMCRunState(SMCUltraBase);
	__restore_flags(flags);
	return 0;
}
