/****************************************************************************
*
*						Realmode X86 Emulator Library
*
* 				 Copyright (c) 1995 Free Software Foundation.
*            Portions Copyright (C) 1996-1998 SciTech Software, Inc.
*
*  ========================================================================
*
*   This program is free software; you can redistribute it and/or
*   modify it under the terms of the GNU General Public License as
*   published by the Free Software Foundation; either version 2 of the
*   License, or (at your option) any later version.
*
*   This program is distributed in the hope that it will be useful, but
*   WITHOUT ANY WARRANTY; without even the implied warranty of
*   MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the GNU
*   General Public License for more details.
*
*   You should have received a copy of the GNU General Public License
*   along with this program; if not, write to the Free Software
*   Foundation, Inc., 59 Temple Place - Suite 330, Boston,
*   MA 02111-1307, USA.
*
*   As a special exception, the authors of X86EMU give permission for
*   additional uses of the libraries built with this release of X86EMU.
*
*   The exception is that, if you link the X86EMU library with other files
*   to produce an executable, this does not by itself cause the
*   resulting executable to be covered by the GNU General Public
*   License.  Your use of that executable is in no way restricted on
*   account of linking the X86EMU library code into it.
*
*   This exception does not, however, invalidate any other reasons why
*   the executable file might be covered by the GNU General Public
*   License.
*
*   If you submit changes to X86EMU to the maintainers to be included in
*   a subsequent release, you agree by submitting the changes that
*   those changes may be distributed with this exception intact.
*
*   If you write modifications of your own for X86EMU, it is your choice
*   whether to permit this exception to apply to your modifications.
*   If you do not wish that, delete this exception notice.
*
*  ========================================================================
*
* Language:		ANSI C
* Environment:	Any
*
* Description:  Header file for the real mode x86 BIOS emulator, which is
*				used to warmboot any number of VGA compatible PCI/AGP
*				controllers under any OS, on any processor family that
*				supports PCI. We also allow the user application to call
*				real mode BIOS functions and Int 10h functions (including
*				the VESA BIOS).
*
****************************************************************************/

#ifndef __X86EMU_H
#define __X86EMU_H

/*---------------------- Macros and type definitions ----------------------*/

#pragma	pack(1)

typedef unsigned char	uchar;

typedef union {
	struct {
		uint    Zero:2;
		uint	Register:6;
		uint	Function:3;
		uint    Device:5;
		uint    Bus:8;
		uint    Reserved:7;
		uint	Enable:1;
		} p;
	ulong   i;
	} PCIslot;

/* Structure defining the PCI configuration space information for a
 * single PCI device on the PCI bus. We enumerate all this information
 * for all PCI devices on the bus.
 */

typedef struct {
	PCIslot	slot;
	uchar	mech1;
	ushort	VendorID;
	ushort	DeviceID;
	ushort	Command;
	ushort	Status;
	uchar  	RevID;
	uchar   Interface;
	uchar   SubClass;
	uchar   BaseClass;
	uchar	CacheLineSize;
	uchar   LatencyTimer;
	uchar   HeaderType;
	uchar   BIST;
	ulong   BaseAddress10;
	ulong   BaseAddress14;
	ulong   BaseAddress18;
	ulong   BaseAddress1C;
	ulong   BaseAddress20;
	ulong   BaseAddress24;
	ulong	CardbusCISPointer;
	ushort  SubSystemVendorID;
	ushort	SubSystemID;
	ulong   ROMBaseAddress;
	ulong	reserved1;
	ulong	reserved2;
	uchar	InterruptLine;
	uchar   InterruptPin;
	uchar   Min_Gnt;
	uchar	Max_Lat;
	} PCIDeviceInfo;

/****************************************************************************
REMARKS:
Data structure used to describe the details specific to a particular VGA
controller. This information is used to allow the VGA controller to be
swapped on the fly within the X86 emulator.

HEADER:
x86emu.h

MEMBERS:
pciInfo			- PCI device information block for the controller
BIOSImage		- Pointer to a read/write copy of the BIOS image
BIOSImageLen	- Length of the BIOS image
LowMem			- Copy of key low memory areas
****************************************************************************/
typedef struct {
	PCIDeviceInfo	*pciInfo;
	void			*BIOSImage;
	ulong			BIOSImageLen;
	uchar			LowMem[1536];
	} X86_VGAInfo;

/****************************************************************************
REMARKS:
Structure defining all the X86 Emulator API functions as exported from
the Binary Portable DLL.
{secret}
****************************************************************************/
#if 0
typedef struct {
	ulong	dwSize;
	ibool	(PMAPIP X86_init)(ibool shared,u32 debugFlags,int memSize,X86_VGAInfo *info);
	void	(PMAPIP X86_setVGA)(X86_VGAInfo *info);
	void	(PMAPIP X86_getVGA)(X86_VGAInfo *info);
	void *	(PMAPIP X86_mapRealPointer)(uint r_seg,uint r_off);
	void *	(PMAPIP X86_getVESABuf)(uint *len,uint *rseg,uint *roff);
	void 	(PMAPIP X86_callRealMode)(uint seg,uint off,RMREGS *regs,RMSREGS *sregs);
	int 	(PMAPIP X86_int86)(int intno,RMREGS *in,RMREGS *out);
	int 	(PMAPIP X86_int86x)(int intno,RMREGS *in,RMREGS *out,RMSREGS *sregs);
	void	(PMAPIP X86_mapShared)(void);
	void	(PMAPIP X86_exit)(void);
	} X86_exports;

/****************************************************************************
REMARKS:
Structure defining all the X86 Emulator API functions as imported into
the Binary Portable DLL.
{secret}
****************************************************************************/
typedef struct {
	ulong	dwSize;
	void	(_ASMAPIP PCI_mapShared)(void);
	ulong 	(_ASMAPIP PCI_accessReg)(int index,ulong value,int func,PCIDeviceInfo *info);
	} X86_imports;

/****************************************************************************
REMARKS:
Function pointer type for the Binary Portable DLL initialisation entry point.
{secret}
****************************************************************************/
typedef X86_exports * (PMAPIP X86_initLibrary_t)(ibool shared,PM_imports *pmImp,X86_imports *x86Imp);

#pragma	pack()

/*---------------------------- Global variables ---------------------------*/

#ifdef  __cplusplus
extern "C" {            			/* Use "C" linkage when in C++ mode */
#endif

/* {secret} Pointer to global imports structure.
 * Should not be used by application programs.
 */
extern X86_imports _VARAPI _X86_imports;

/*-------------------------- Function Prototypes --------------------------*/

/* X86 emulator library entry points */

ibool	PMAPI X86_init(ibool shared,u32 debugFlags,int memSize,X86_VGAInfo *info);
void	PMAPI X86_setVGA(X86_VGAInfo *info);
void	PMAPI X86_getVGA(X86_VGAInfo *info);
void *	PMAPI X86_mapRealPointer(uint r_seg,uint r_off);
void *	PMAPI X86_getVESABuf(uint *len,uint *rseg,uint *roff);
void 	PMAPI X86_callRealMode(uint seg,uint off,RMREGS *regs,RMSREGS *sregs);
int 	PMAPI X86_int86(int intno,RMREGS *in,RMREGS *out);
int 	PMAPI X86_int86x(int intno,RMREGS *in,RMREGS *out,RMSREGS *sregs);
void	PMAPI X86_mapShared(void);
void	PMAPI X86_exit(void);

#ifdef  __cplusplus
}                       			/* End of "C" linkage for C++   	*/
#endif

#endif

#endif /* __X86EMU_H */
