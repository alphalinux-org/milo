#
# Linux Alpha Mini Loader Makefile.
#
# 		MILO - the Mini Loader for Linux/Alpha
#
# This file is subject to the terms and conditions of the GNU General Public
# License.  See the file "COPYING" in the main directory of this archive
# for more details.
#

.DEFAULT_GOAL := all

CONFIG_SHELL := $(shell if [ -x "$$BASH" ]; then echo $$BASH; \
          else if [ -x /bin/bash ]; then echo /bin/bash; \
          else echo sh; fi ; fi)

#
# Cross-compilation support.
#
CROSS_COMPILE ?= alpha-unknown-linux-gnu-

#
# Make "config" the default target if there is no configuration file.
#

ifeq (.config,$(wildcard .config))
  include .config
  ALL	= subdirs milo
else
  ALL	= config
endif

# Kernel config variables used by MILO's Makefile.
# These match the vendored 2.2.26 driver set we've included.
CONFIG_PCI        = y
CONFIG_PCI_QUIRKS = y
CONFIG_PCI_OLD_PROC = y
CONFIG_SCSI       = y
CONFIG_BLK_DEV_FD = y
CONFIG_BLK_DEV_SD = y
CONFIG_BLK_DEV_IDE = y
CONFIG_BLK_DEV_IDEDISK = y
CONFIG_BLK_DEV_IDECD = y
CONFIG_SCSI_NCR53C8XX = y

#
# What tools should we be using?
#

AS      = $(CROSS_COMPILE)as
LD      = $(CROSS_COMPILE)ld
CC      = $(CROSS_COMPILE)gcc
CPP     = $(CC) -E
NM      = $(CROSS_COMPILE)nm
STRIP   = $(CROSS_COMPILE)strip
OBJCOPY = $(CROSS_COMPILE)objcopy
AR      = $(CROSS_COMPILE)ar

# objstrip: use objcopy to produce a raw binary
OBJSTRIP = $(OBJCOPY) -O binary --strip-debug

#
# Set up our own linkflags, libraries and so on.
#

LINKFLAGS =  -non_shared -N
CFLAGS	  =	-Wall -Wstrict-prototypes -O2 -fomit-frame-pointer \
		-fno-strict-aliasing -mcpu=ev5 -pipe -mno-fp-regs \
		-ffixed-8 -Wa,-mev6 -D__KERNEL__ -D__linux__ \
		-fgnu89-inline -Iinclude

LIBS	  =   lib_kernel/lib.a arch/alpha/lib/lib.a

#
#  Where do things go in memory?
#

PALCODE_AT =     0xfffffc0000200000
STUB_AT	=	 0xfffffc0000210000
LOADER_AT =      0xfffffc0000d00000
FMU_AT =	 0xfffffc0000310000

DECOMP_PALBASE = 0x300000
DECOMP_PARAMS =	 0x300B00
DECOMP_BASE =	 0x300F00	# Must always be DECOMP_PARAMS + 1024

#
#  ...and how big are they?
#

PALCODE_SIZE =	0x10000
LOADER_SIZE =	0x20000

FULLLINKFLAGS := $(LINKFLAGS) -Ttext $(LOADER_AT) --defsym milo_global_flags=$(STUB_AT)-8
STUBLINKFLAGS := $(LINKFLAGS) -Ttext $(STUB_AT) --defsym milo_global_flags=$(STUB_AT)-8 \
		 --defsym get_new_mmu_context=0 --defsym last_asn=0
FMULINKFLAGS  := $(LINKFLAGS) -Ttext $(FMU_AT) --defsym milo_global_flags=$(STUB_AT)-8
MILOLINKFLAGS := $(LINKFLAGS) -Ttext $(DECOMP_BASE) \
		 --defsym get_new_mmu_context=0 --defsym last_asn=0

#
# Local libraries that Milo needs
#

FSLIB  		= fs-milo.a
VIDEOLIB	= video-milo.a
ifdef MINI_FREE_BIOSEMU
VIDEOLIB	:= $(VIDEOLIB) video/x86/libx86.a
endif

MINI_LIBS	:= fs/$(FSLIB) video/$(VIDEOLIB)

#
# Platform objects now built from vendored kernel/ sources.
#

KPATH	:= kernel

#
# AlphaBook1 is a NONAME.
#

ifdef MINI_ALPHA_NONAME
MACHINE_TYPE 	=  -DDC21066
PALCODE_DIR  	=  palcode/noname
SYSTEM_SPECIFIC =  -DMINI_NVRAM
SPEC_OBJECTS	=  nvram.o
ALL		:= $(ALL) mboot milo.dd fmu.gz
ASFLAGS   	=  -m21066
PLATFORM_OBJECTS   := $(PLATFORM_OBJECTS) $(KPATH)/sys_sio.o 
# unwanted:
PLATFORM_OBJECTS   := $(PLATFORM_OBJECTS) $(KPATH)/core_apecs.o
endif

# UDB flashing works for a non generic kernel only at the moment.
# As Milo Makefile has to be cleaned up completely to get rid of all
# the inconsistencies. Uncomment the following 3 lines to build
# the neccessary tools.

#ifdef MINI_ALPHA_UDB
#ALL            := $(ALL) makeflash miloflsh
#endif

ifdef MINI_ALPHA_APECS
PLATFORM_OBJECTS	:=	$(PLATFORM_OBJECTS) $(KPATH)/core_apecs.o
endif
ifdef MINI_ALPHA_LCA
PLATFORM_OBJECTS	:=	$(PLATFORM_OBJECTS) $(KPATH)/core_lca.o
endif

ifdef MINI_ALPHA_P2K
MACHINE_TYPE 	=  -DDC21066
PALCODE_DIR  	=  palcode/p2k
SYSTEM_SPECIFIC =
ASFLAGS   	=  -m21066
PLATFORM_OBJECTS   := $(PLATFORM_OBJECTS) $(KPATH)/sys_sio.o $(KPATH)/core_apecs.o
# unwanted:
PLATFORM_OBJECTS   := $(PLATFORM_OBJECTS) $(KPATH)/core_lca.o
endif

ifdef MINI_ALPHA_CABRIOLET
MACHINE_TYPE	=  -DDC21064
PALCODE_DIR	=  palcode/eb64p
SYSTEM_SPECIFIC	=  -DI28F008SA -DMINI_NVRAM
SPEC_OBJECTS	=  nvram.o
ALL		:= $(ALL) mboot  milo.dd milo.rom fmu.gz
ASFLAGS  	=  -m21064
PLATFORM_OBJECTS   := $(PLATFORM_OBJECTS) $(KPATH)/sys_cabriolet.o 
# unwanted
PLATFORM_OBJECTS   := $(PLATFORM_OBJECTS) $(KPATH)/core_lca.o $(KPATH)/core_pyxis.o $(KPATH)/core_cia.o
endif

ifdef MINI_ALPHA_EB164
MACHINE_TYPE	=  -DDC21164
PALCODE_DIR 	=  palcode/eb164
SYSTEM_SPECIFIC =  -DI28F008SA -DMINI_NVRAM
SPEC_OBJECTS	=  nvram.o
ALL		:= $(ALL) mboot  milo.dd milo.rom fmu.gz
ASFLAGS   	=  -m21164
PLATFORM_OBJECTS   := $(PLATFORM_OBJECTS)  $(KPATH)/sys_cabriolet.o $(KPATH)/core_cia.o
# unwanted
PLATFORM_OBJECTS   := $(PLATFORM_OBJECTS) $(KPATH)/core_lca.o $(KPATH)/core_pyxis.o $(KPATH)/core_apecs.o
endif

ifdef MINI_ALPHA_PC164
MACHINE_TYPE	=  -DDC21164
PALCODE_DIR 	=  palcode/pc164
SYSTEM_SPECIFIC	=  -DI28F008SA -DMINI_NVRAM
SPEC_OBJECTS	=  nvram.o
ALL		:= $(ALL) mboot  milo.dd milo.rom fmu.gz
ASFLAGS   	= -m21164
PLATFORM_OBJECTS   := $(PLATFORM_OBJECTS) $(KPATH)/sys_cabriolet.o $(KPATH)/core_cia.o
# unwanted
PLATFORM_OBJECTS   := $(PLATFORM_OBJECTS) $(KPATH)/core_lca.o $(KPATH)/core_pyxis.o $(KPATH)/core_apecs.o
endif

ifdef MINI_ALPHA_LX164
MACHINE_TYPE	=  -DDC21164
PALCODE_DIR 	=  palcode/lx164
SYSTEM_SPECIFIC =  -DI28F008SA -DMINI_NVRAM
SPEC_OBJECTS	=  nvram.o
ALL		:= $(ALL) mboot  milo.dd milo.rom fmu.gz
ASFLAGS   	=  -m21164
PLATFORM_OBJECTS   := $(PLATFORM_OBJECTS) $(KPATH)/sys_cabriolet.o $(KPATH)/core_pyxis.o
# unwanted
PLATFORM_OBJECTS   := $(PLATFORM_OBJECTS) $(KPATH)/core_lca.o $(KPATH)/core_cia.o $(KPATH)/core_apecs.o
endif

ifdef MINI_ALPHA_SX164
MACHINE_TYPE	=  -DDC21164 -DDC21164PC
PALCODE_DIR 	=  palcode/sx164
SYSTEM_SPECIFIC =  -DI28F008SA #-DMINI_NVRAM
ALL		:= $(ALL) mboot  milo.dd milo.rom fmu.gz
ASFLAGS   	=  -m21164
PLATFORM_OBJECTS   := $(PLATFORM_OBJECTS) $(KPATH)/sys_sx164.o $(KPATH)/core_pyxis.o
endif

ifdef MINI_ALPHA_RUFFIAN
MACHINE_TYPE	=  -DDC21164
PALCODE_DIR 	=  palcode/pc164
SYSTEM_SPECIFIC =
ALL		:= $(ALL) mboot
ASFLAGS		= -m21164a
PLATFORM_OBJECTS   := $(PLATFORM_OBJECTS) $(KPATH)/sys_ruffian.o $(KPATH)/core_pyxis.o
endif

ifdef MINI_ALPHA_TAKARA
MACHINE_TYPE	=  -DDC21164
PALCODE_DIR	=  palcode/takara
SYSTEM_SPECIFIC	=  -DI28F008SA #-DMINI_NVRAM
ALL		:= $(ALL) mboot milo.dd milo.rom fmu.gz
ASFLAGS   	=  -m21164
PLATFORM_OBJECTS   := $(PLATFORM_OBJECTS) $(KPATH)/sys_takara.o $(KPATH)/core_cia.o
endif

ifdef MINI_ALPHA_ALCOR
MACHINE_TYPE 	=  -DDC21164
PALCODE_DIR 	=  palcode/eb164
SYSTEM_SPECIFIC =
ALL		:= $(ALL) mboot  milo.dd
ASFLAGS   	=  -m21164
PLATFORM_OBJECTS   := $(PLATFORM_OBJECTS) $(KPATH)/sys_alcor.o $(KPATH)/core_cia.o
endif

ifdef MINI_ALPHA_XLT
MACHINE_TYPE	=  -DDC21164
PALCODE_DIR	=  palcode/eb164
SYSTEM_SPECIFIC	=
ALL		:= $(ALL) mboot  milo.dd
ASFLAGS   	=  -m21164
PLATFORM_OBJECTS   := $(PLATFORM_OBJECTS) $(KPATH)/sys_alcor.o $(KPATH)/core_cia.o
endif

ifdef MINI_ALPHA_MIATA
MACHINE_TYPE	=  -DDC21164 -DMINI_ALPHA_MIATA
PALCODE_DIR 	=  palcode/miata
SYSTEM_SPECIFIC =
ALL		:= $(ALL) mboot  milo.dd
ASFLAGS   	=  -m21164
PLATFORM_OBJECTS   := $(PLATFORM_OBJECTS) $(KPATH)/sys_miata.o $(KPATH)/core_pyxis.o
endif

ifdef MINI_ALPHA_EB66
MACHINE_TYPE	=  -DDC21066
PALCODE_DIR	=  palcode/eb66
SYSTEM_SPECIFIC =
ASFLAGS   	=  -m21066
PLATFORM_OBJECTS   := $(PLATFORM_OBJECTS) $(KPATH)/sys_eb64p.o 
# unwanted
PLATFORM_OBJECTS   := $(PLATFORM_OBJECTS) $(KPATH)/core_apecs.o
endif

ifdef MINI_ALPHA_EB64P
MACHINE_TYPE	=  -DDC21064
PALCODE_DIR	=  palcode/eb64p
SYSTEM_SPECIFIC	=
ASFLAGS		=  -m21064
ALL		:= $(ALL)
PLATFORM_OBJECTS   := $(PLATFORM_OBJECTS) $(KPATH)/sys_eb64p.o $(KPATH)/core_lca.o
# unwanted
PLATFORM_OBJECTS   := $(PLATFORM_OBJECTS) $(KPATH)/core_lca.o
endif

#
# Alpha XL is Avanti, too!
#

ifdef MINI_ALPHA_AVANTI
MACHINE_TYPE	=  -DDC21064
PALCODE_DIR 	=  palcode/avanti
SYSTEM_SPECIFIC =
ASFLAGS   	=  -m21064
ALL		:= $(ALL) mboot  milo.dd
PLATFORM_OBJECTS   := $(PLATFORM_OBJECTS) $(KPATH)/sys_sio.o 
# unwanted
PLATFORM_OBJECTS   := $(PLATFORM_OBJECTS) $(KPATH)/core_lca.o
endif

ifdef MINI_ALPHA_MIKASA
MACHINE_TYPE 	=  -DDC21064
PALCODE_DIR	=  palcode/mikasa
SYSTEM_SPECIFIC =
ASFLAGS   	=  -m21064
ALL		:= $(ALL) mboot  milo.dd
PLATFORM_OBJECTS  := $(PLATFORM_OBJECTS) $(KPATH)/sys_mikasa.o $(KPATH)/core_apecs.o
#unwanted
PLATFORM_OBJECTS   := $(PLATFORM_OBJECTS) $(KPATH)/core_cia.o
endif

ifdef MINI_ALPHA_EB66P
MACHINE_TYPE	=  -DDC21066
PALCODE_DIR	=  palcode/eb66p
BUILD_FLASH	=  1
SYSTEM_SPECIFIC =  -DI28F008SA -DMINI_NVRAM
SPEC_OBJECTS	=  nvram.o
ALL		:= $(ALL) fmu.gz
ASFLAGS   	=  -m21066
PLATFORM_OBJECTS  := $(PLATFORM_OBJECTS) $(KPATH)/sys_cabriolet.o 
# unwanted
PLATFORM_OBJECTS   := $(PLATFORM_OBJECTS) $(KPATH)/core_cia.o $(KPATH)/core_pyxis.o $(KPATH)/core_apecs.o
endif

#
#  Set up the compile and build time constants that we need.
#

WHERE	=	-DPALCODE_AT=$(PALCODE_AT) \
		-DLOADER_AT=$(LOADER_AT) \
		-DSTUB_AT=$(STUB_AT) \
		-DDECOMP_PALBASE=$(DECOMP_PALBASE) \
		-DDECOMP_PARAMS=$(DECOMP_PARAMS) \
		-DDECOMP_BASE=$(DECOMP_BASE)

SIZES	=	-DPALCODE_SIZE=$(PALCODE_SIZE) \
		-DLOADER_SIZE=$(LOADER_SIZE)

DEFINES	= $(WHERE) $(SIZES) \
	  $(MACHINE_TYPE) \
	  $(SYSTEM_SPECIFIC)

ifdef MILO_BOOT_DEV
DEFINES := $(DEFINES) -DMILO_BOOT_DEV='"$(MILO_BOOT_DEV)"'
endif

INCLUDES = -I. -Ifs -Ivideo  -I$(PALCODE_DIR) -Iinclude

.c.s:
	$(CC) $(CFLAGS) $(DEFINES) $(INCLUDES) -S -o $*.s $<
.s.o:
	$(AS) $(ASFLAGS) -o $*.o $<
.c.o:
	$(CC) $(CFLAGS) $(DEFINES) $(INCLUDES) -c -o $*.o $<
.S.s:
	$(CC) -D__ASSEMBLY__ -traditional -E -o $*.s $<
.S.o:
	$(CC) -D__ASSEMBLY__ $(DEFINES) $(INCLUDES) -mcpu=ev56 -Wa,-m21164a  \
		-traditional -E -o $*.s_p $<
	$(AS) $(ASFLAGS) -traditional -o $*.o $*.s_p || rm $*.s_p
	rm -f $*.s_p

# head.o MUST be the first entry in OBJECTS !!
OBJECTS	:=	head.o entry.o version.o boot.o hwrpb.o cpu.o milo.o \
		memory.o env.o flash/28f008sa.o timer.o devices.o kernel.o \
		zip/misc.o zip/inflate.o zip/unzip.o generic.o $(SPEC_OBJECTS)

COMMON_OBJECTS	= kbd.o printf.o lib.o support.o
ifdef MINI_SERIAL_ECHO
COMMON_OBJECTS	:= $(COMMON_OBJECTS) uart.o
endif

KERNEL_OBJECTS := kernel/softirq.o kernel/irq.o

FLASH_OBJECTS = head.o flash/flash_main.o \
		flash/noname.o flash/eb.o flash/28f008sa.o generic.o dumbflash.o \
		flash/flash.o

MAKEFLASH_OBJECTS = flash/makeflash.o flash/noname.o flash/flash_image.o

STUB_OBJECTS =	head.o stub.o support.o \
		zip/inflate.o zip/unzip.o # dumbirq.o generic.o uart.o printf.o 


RELOCATE_OBJECTS = head.o relocate.o # uart.o printf.o dumbirq.o generic.o

# **********************************************************
#
# Platform dependant local files.
#

ifdef MINI_ALPHA_PC164
OBJECTS		:= $(OBJECTS) smc.o
FLASH_OBJECTS	:= $(FLASH_OBJECTS) smc.o
#STUB_OBJECTS	:= $(STUB_OBJECTS) smc.o
#RELOCATE_OBJECTS := $(RELOCATE_OBJECTS) smc.o
endif

ifdef MINI_ALPHA_CABRIOLET
OBJECTS		:= $(OBJECTS) smc.o
FLASH_OBJECTS	:= $(FLASH_OBJECTS) smc.o
#STUB_OBJECTS	:= $(STUB_OBJECTS) smc.o
#RELOCATE_OBJECTS := $(RELOCATE_OBJECTS) smc.o
endif

ifdef MINI_ALPHA_EB66P
OBJECTS		:= $(OBJECTS) smc.o
FLASH_OBJECTS	:= $(FLASH_OBJECTS) smc.o
#STUB_OBJECTS	:= $(STUB_OBJECTS) smc.o
#RELOCATE_OBJECTS := $(RELOCATE_OBJECTS) smc.o
endif

ifdef MINI_ALPHA_EB164
OBJECTS		:= $(OBJECTS) smc.o
FLASH_OBJECTS	:= $(FLASH_OBJECTS) smc.o
#STUB_OBJECTS	:= $(STUB_OBJECTS) smc.o
#RELOCATE_OBJECTS := $(RELOCATE_OBJECTS) smc.o
endif

ifdef MINI_ALPHA_LX164
KERNEL_OBJECTS	:= $(KPATH)/smc37c93x.o $(KERNEL_OBJECTS)
FLASH_OBJECTS	:= $(FLASH_OBJECTS) smc.o
#STUB_OBJECTS	:= $(STUB_OBJECTS) smc.o
#RELOCATE_OBJECTS := $(RELOCATE_OBJECTS) smc.o
endif

ifdef MINI_ALPHA_MIATA
PLATFORM_OBJECTS	:= $(KPATH)/smc37c669.o $(PLATFORM_OBJECTS)
endif

ifdef MINI_ALPHA_SX164
PLATFORM_OBJECTS	:= $(KPATH)/smc37c669.o $(PLATFORM_OBJECTS)
RELOCATE_OBJECTS	:= $(RELOCATE_OBJECTS) smc.o
STUB_OBJECTS		:= $(STUB_OBJECTS) smc.o
endif

ifdef MINI_ALPHA_MIKASA
OBJECTS		:= $(OBJECTS) pceb.o
endif

ifdef MINI_ALPHA_ALCOR
OBJECTS		:= $(OBJECTS) pceb.o
endif

# ************************************************************************************
#
#  What objects/libraries we need depends on what we're building.

ifeq ($(CONFIG_PCI),y)

KERNEL_OBJECTS := $(KERNEL_OBJECTS)  \
		  $(KPATH)/bios32.o \
		  drivers/pci/pci.o \
		  drivers/pci/compat.o

FLASH_OBJECTS := $(FLASH_OBJECTS)  \
		  $(KPATH)/bios32.o \
		  drivers/pci/pci.o \
		  drivers/pci/compat.o

ifeq ($(CONFIG_PCI_OLD_PROC),y)
KERNEL_OBJECTS := $(KERNEL_OBJECTS) drivers/pci/oldproc.o
endif

ifeq ($(CONFIG_PCI_QUIRKS),y)
KERNEL_OBJECTS := $(KERNEL_OBJECTS) drivers/pci/quirks.o
FLASH_OBJECTS := $(FLASH_OBJECTS) drivers/pci/quirks.o
endif

endif

ifeq ($(CONFIG_SCSI),y)
KERNEL_OBJECTS := $(KERNEL_OBJECTS) kernel/resource.o
KERNEL_OBJECTS := $(KERNEL_OBJECTS) drivers/block/block.a
KERNEL_OBJECTS := $(KERNEL_OBJECTS) drivers/scsi/scsi.a
KERNEL_OBJECTS := $(KERNEL_OBJECTS) drivers/cdrom/cdrom.a
endif

ifeq ($(CONFIG_BLK_DEV_FD),y)
ifneq ($(CONFIG_SCSI),y)
KERNEL_OBJECTS := $(KERNEL_OBJECTS) drivers/block/block.a
endif
endif

ifdef CONFIG_PROC_FS
OBJECTS	:=	$(OBJECTS) proc.o
endif

# ***********************************************************************

# All compiled objects depend on autoconf.h; declare this once so parallel
# builds don't start compiling before it's generated.
$(OBJECTS) $(COMMON_OBJECTS) $(STUB_OBJECTS) $(RELOCATE_OBJECTS) \
$(KERNEL_OBJECTS) $(BLOCK_OBJS) $(SCSI_OBJS) $(CDROM_OBJS): autoconf.h

#
# Rules for vendored kernel source in kernel/
#

KERNEL_CFLAGS = $(CFLAGS) -Ikernel -Idrivers/scsi -Idrivers/block

kernel/%.o: kernel/%.c
	$(CC) $(KERNEL_CFLAGS) $(DEFINES) -c -o $@ $<

kernel/%.o: kernel/%.S
	$(CC) -D__ASSEMBLY__ $(DEFINES) $(KERNEL_CFLAGS) -mcpu=ev56 -Wa,-m21164a \
		-traditional -E -o $@_p $<
	$(AS) $(ASFLAGS) -traditional -o $@ $@_p || rm $@_p
	rm -f $@_p

#
# Rules for vendored drivers
#

DRIVER_CFLAGS = $(CFLAGS) -Ikernel -Idrivers/scsi -Idrivers/block \
		-Idrivers/cdrom -Idrivers/pci

drivers/pci/%.o: drivers/pci/%.c
	$(CC) $(DRIVER_CFLAGS) $(DEFINES) -c -o $@ $<

drivers/block/%.o: drivers/block/%.c
	$(CC) $(DRIVER_CFLAGS) $(DEFINES) -c -o $@ $<

drivers/scsi/%.o: drivers/scsi/%.c
	$(CC) $(DRIVER_CFLAGS) $(DEFINES) -c -o $@ $<

drivers/cdrom/%.o: drivers/cdrom/%.c
	$(CC) $(DRIVER_CFLAGS) $(DEFINES) -c -o $@ $<

# block.a: core block layer + IDE + floppy
BLOCK_OBJS = drivers/block/ll_rw_blk.o drivers/block/genhd.o \
	     drivers/block/floppy.o \
	     drivers/block/ide.o drivers/block/ide-probe.o \
	     drivers/block/ide-disk.o drivers/block/ide-cd.o

drivers/block/block.a: $(BLOCK_OBJS)
	$(AR) rcs $@ $(BLOCK_OBJS)

# scsi.a: midlayer + NCR53C8XX + SCSI disk
SCSI_OBJS = drivers/scsi/scsi.o drivers/scsi/hosts.o \
	    drivers/scsi/scsi_ioctl.o drivers/scsi/constants.o \
	    drivers/scsi/scsicam.o drivers/scsi/scsi_queue.o \
	    drivers/scsi/scsi_error.o drivers/scsi/scsi_obsolete.o \
	    drivers/scsi/sd.o drivers/scsi/sd_ioctl.o \
	    drivers/scsi/ncr53c8xx.o

drivers/scsi/scsi.a: $(SCSI_OBJS)
	$(AR) rcs $@ $(SCSI_OBJS)

# cdrom.a
CDROM_OBJS = drivers/cdrom/cdrom.o

drivers/cdrom/cdrom.a: $(CDROM_OBJS)
	$(AR) rcs $@ $(CDROM_OBJS)

#
# Rules for vendored library sources
#

ARCH_LIB_CFLAGS = $(CFLAGS)

arch/alpha/lib/%.o: arch/alpha/lib/%.c
	$(CC) $(ARCH_LIB_CFLAGS) -c -o $@ $<

arch/alpha/lib/%.o: arch/alpha/lib/%.S
	$(CC) -D__ASSEMBLY__ $(ARCH_LIB_CFLAGS) -mcpu=ev56 -Wa,-m21164a \
		-E -o $@_p $<
	$(AS) $(ASFLAGS) -o $@ $@_p || rm $@_p
	rm -f $@_p

# divide.S must be compiled 4 times with different flags
arch/alpha/lib/__divqu.o: arch/alpha/lib/divide.S
	$(CC) -D__ASSEMBLY__ $(ARCH_LIB_CFLAGS) -mcpu=ev56 -Wa,-m21164a \
		-DDIV -E -o $@_p $<
	$(AS) $(ASFLAGS) -o $@ $@_p || rm $@_p
	rm -f $@_p

arch/alpha/lib/__remqu.o: arch/alpha/lib/divide.S
	$(CC) -D__ASSEMBLY__ $(ARCH_LIB_CFLAGS) -mcpu=ev56 -Wa,-m21164a \
		-E -o $@_p $<
	$(AS) $(ASFLAGS) -o $@ $@_p || rm $@_p
	rm -f $@_p

arch/alpha/lib/__divlu.o: arch/alpha/lib/divide.S
	$(CC) -D__ASSEMBLY__ $(ARCH_LIB_CFLAGS) -mcpu=ev56 -Wa,-m21164a \
		-DDIV -DINTSIZE -E -o $@_p $<
	$(AS) $(ASFLAGS) -o $@ $@_p || rm $@_p
	rm -f $@_p

arch/alpha/lib/__remlu.o: arch/alpha/lib/divide.S
	$(CC) -D__ASSEMBLY__ $(ARCH_LIB_CFLAGS) -mcpu=ev56 -Wa,-m21164a \
		-DINTSIZE -E -o $@_p $<
	$(AS) $(ASFLAGS) -o $@ $@_p || rm $@_p
	rm -f $@_p

ARCH_LIB_OBJS = arch/alpha/lib/__divqu.o arch/alpha/lib/__remqu.o \
		arch/alpha/lib/__divlu.o arch/alpha/lib/__remlu.o \
		arch/alpha/lib/memcpy.o \
		arch/alpha/lib/memset.o arch/alpha/lib/strcpy.o \
		arch/alpha/lib/strlen.o arch/alpha/lib/strcat.o \
		arch/alpha/lib/strchr.o arch/alpha/lib/strrchr.o \
		arch/alpha/lib/strncat.o arch/alpha/lib/strncpy.o \
		arch/alpha/lib/stxcpy.o arch/alpha/lib/stxncpy.o \
		arch/alpha/lib/copy_user.o arch/alpha/lib/clear_user.o \
		arch/alpha/lib/strncpy_from_user.o \
		arch/alpha/lib/strlen_user.o \
		arch/alpha/lib/semaphore.o \
		arch/alpha/lib/strcasecmp.o arch/alpha/lib/io.o

arch/alpha/lib/lib.a: $(ARCH_LIB_OBJS)
	$(AR) rcs $@ $(ARCH_LIB_OBJS)

LIB_KERNEL_CFLAGS = $(CFLAGS) -Iinclude

lib_kernel/%.o: lib_kernel/%.c
	$(CC) $(LIB_KERNEL_CFLAGS) -c -o $@ $<

LIB_KERNEL_OBJS = lib_kernel/string.o lib_kernel/vsprintf.o \
		  lib_kernel/ctype.o

lib_kernel/lib.a: $(LIB_KERNEL_OBJS)
	$(AR) rcs $@ $(LIB_KERNEL_OBJS)

#
#  The set of targets for this directory depends on what system we're
#  building the miniloader for.
#
all:	$(ALL)
	@echo
	@echo Now build a rom, burn some flash or load an image!

SUBDIRS	:= $(PALCODE_DIR) fs video

dummy:


fs/fs-milo.a: autoconf.h dummy
	$(MAKE) -C fs KSRC=$(CURDIR) CROSS_COMPILE=$(CROSS_COMPILE)

video/video-milo.a: autoconf.h dummy
	$(MAKE) -C video KSRC=$(CURDIR) CROSS_COMPILE=$(CROSS_COMPILE)

$(PALCODE_DIR)/osfpal.nh: dummy
	$(MAKE) -C $(PALCODE_DIR) KSRC=$(CURDIR) CROSS_COMPILE=$(CROSS_COMPILE)

subdirs: fs/fs-milo.a video/video-milo.a $(PALCODE_DIR)/osfpal.nh

config:	dummy
	$(CONFIG_SHELL) Configure config.in

oldconfig:
	$(CONFIG_SHELL) Configure -d config.in

# Generate autoconf.h from .config plus the hardcoded CONFIG_* variables in
# this Makefile.  Keeping this as a proper rule (not oldconfig) avoids the
# interactive Configure prompt and fixes parallel-build races.
CONFIG_y_VARS = \
	CONFIG_PCI CONFIG_PCI_QUIRKS CONFIG_PCI_OLD_PROC \
	CONFIG_SCSI CONFIG_BLK_DEV_FD CONFIG_BLK_DEV_SD \
	CONFIG_BLK_DEV_IDE CONFIG_BLK_DEV_IDEDISK CONFIG_BLK_DEV_IDECD \
	CONFIG_SCSI_NCR53C8XX

autoconf.h: .config Makefile
	@{ grep '^[A-Za-z][A-Za-z0-9_]*=y' .config | \
	     sed 's/=y.*$$//' | sed 's/^/#define /' | sed 's/$$/ 1/'; \
	   printf '#define %s 1\n' $(CONFIG_y_VARS); \
	} | sort -u > $@


video/x86/libx86.a:
	$(MAKE) -C video/x86

# ----------------------------------------------------------------------------
#	milo (a relocatable image that can be loaded by _anything_!
# ----------------------------------------------------------------------------

micropal.i:	micropal.S
	$(CPP) $(DEFINES) -D__ASSEMBLY__ $(INCLUDES) $< > micropal.i

micropal.o:	micropal.i
	$(AS) $(ASFLAGS) -o micropal.o micropal.i

micropal:	micropal.o
	$(LD) -e Start -o $@ micropal.o

micropal.nh:	micropal
	$(STRIP) micropal
	$(OBJSTRIP) micropal micropal.nh

# ----------------------------------------------------------------------------
#	The miniloader itself (milo.full)
# ----------------------------------------------------------------------------

milo.full.exe: version.h $(OBJECTS) $(COMMON_OBJECTS) $(KERNEL_OBJECTS) $(PLATFORM_OBJECTS) $(MINI_LIBS) $(LIBS)

	$(LD) $(FULLLINKFLAGS) \
		$(OBJECTS) $(COMMON_OBJECTS) \
		$(KERNEL_OBJECTS) $(PLATFORM_OBJECTS) \
		$(MINI_LIBS) $(LIBS)  \
		-o milo.full.exe || \
		(rm -f milo.full.exe && exit 1)
	$(NM) milo.full.exe | grep -v '\(compiled\)\|\(\.o$$\)\|\( a \)' | sort > milo.map

milo.full.stripped: milo.full.exe
	cp -f milo.full.exe milo.full.stripped
	$(STRIP) milo.full.stripped

milo.full:	milo.full.stripped
	$(OBJSTRIP) milo.full.stripped milo.full

# ----------------------------------------------------------------------------
#	gunzip stub code (milo.compressed)
# ----------------------------------------------------------------------------

milo.full.s:	tools/bin/data milo.full
	rm -f milo.full.gz
	cp -f milo.full tmp
	gzip -9 tmp
	mv tmp.gz milo.full.gz
	tools/bin/data -v milo.full.gz milo.full.s

milo.full.o:	milo.full.s

milo.compressed.exe: $(STUB_OBJECTS) $(PLATFORM_OBJECTS) $(LIBS) milo.full.o
	$(LD) $(STUBLINKFLAGS) $(STUB_OBJECTS) $(LIBS) milo.full.o \
		-o milo.compressed.exe || \
		(rm -f milo.compressed.exe && exit 1)
	$(NM) milo.compressed.exe | grep -v '\(compiled\)\|\(\.o$$\)\|\( a \)' | sort > stub.map

milo.compressed.nh:	milo.compressed.exe
	cp -f milo.compressed.exe milo.compressed.stripped
	$(STRIP) milo.compressed.stripped
	$(OBJSTRIP) milo.compressed.stripped milo.compressed.nh

milo.compressed: $(PALCODE_DIR)/osfpal.nh milo.compressed.nh tools/bin/sysgen
	@tools/bin/sysgen \
		-s -e$(PALCODE_AT) $(PALCODE_DIR)/osfpal.nh \
		-s -e$(STUB_AT) milo.compressed.nh \
		-o milo.compressed

# ----------------------------------------------------------------------------
# Create final milo
# ----------------------------------------------------------------------------

milo.compressed.s:	tools/bin/data milo.compressed
	tools/bin/data -v milo.compressed milo.compressed.s

milo.compressed.o:	milo.compressed.s

milo.exe: $(RELOCATE_OBJECTS) $(PLATFORM_OBJECTS) $(LIBS) milo.compressed.o
	$(LD) $(MILOLINKFLAGS) $(RELOCATE_OBJECTS)  $(LIBS) milo.compressed.o \
		-o milo.exe || \
		(rm -f milo.exe && exit 1)
	$(NM) milo.exe | grep -v '\(compiled\)\|\(\.o$$\)\|\( a \)' | sort > relocate.map
	$(STRIP) $@

milo.nh:	milo.exe
	$(OBJSTRIP) milo.exe milo.nh

parblock.nh:
	echo -n "MILO Init command=" > parblock.nh

milo:	micropal.nh parblock.nh milo.nh tools/bin/sysgen tools/bin/miloctl
	@tools/bin/sysgen \
		-s -e$(DECOMP_PALBASE) micropal.nh \
		-s -e$(DECOMP_PARAMS) parblock.nh \
		-s -e$(DECOMP_BASE) milo.nh \
		-o milo
	tools/bin/miloctl -v milo +S +V

# ----------------------------------------------------------------------------

# ----------------------------------------------------------------------------
#	boot block loadable milo.
# ----------------------------------------------------------------------------

mboot:	milo
	cp -f milo mboot

milo.dd: mboot milo
	cat mboot milo > milo.dd

# ----------------------------------------------------------------------------
#	rom images
# ----------------------------------------------------------------------------

milo.rom:	milo tools/bin/makerom
	tools/bin/makerom -v -c -l200000 -i7 -s"MILO" milo -o milo.rom

# ----------------------------------------------------------------------------
#	flash update tool
# ----------------------------------------------------------------------------

ifdef MINI_ALPHA_NONAME
flash/flash_image.s:	tools/bin/data milo
	tools/bin/data -v milo flash/flash_image.s
else
flash/flash_image.s:	tools/bin/data milo.rom
	tools/bin/data -v milo.rom flash/flash_image.s
endif

flash/flash_image.o:	flash/flash_image.s

fmu.gz:	fmu
	cp -f fmu tmp
	gzip -9 tmp
	mv tmp.gz fmu.gz

fmu: $(FLASH_OBJECTS) $(COMMON_OBJECTS) $(MINI_LIBS) $(LIBS) $(FMU_OBJECTS) flash/flash_image.o
	$(LD) $(FMULINKFLAGS) \
		$(FLASH_OBJECTS) $(COMMON_OBJECTS) $(PLATFORM_OBJECTS) flash/flash_image.o \
		$(MINI_LIBS) $(LIBS) \
		-o fmu || \
(rm -f fmu && exit 1)
	$(NM) fmu | grep -v '\(compiled\)\|\(\.o$$\)\|\( a \)' | sort > fmu.map
	$(STRIP) fmu

flash/makeflash.o: flash/makeflash.c
	gcc -c -g -Wall flash/makeflash.c -o flash/makeflash.o

makeflash: $(MAKEFLASH_OBJECTS)
	$(CC) -g $(MAKEFLASH_OBJECTS) \
		-o makeflash

miloflsh: makeflash
	./makeflash miloflsh

# ----------------------------------------------------------------------------
#	The tools that we need to build the miniloader.
# ----------------------------------------------------------------------------

TOOLS=	tools/bin/data  tools/bin/sysgen \
	tools/bin/clist tools/bin/makerom \
	tools/bin/miloctl

tools:	$(TOOLS)
	(cd tools ; make install)

tools/bin/clist:	tools/list/clist.c tools/common/commlib.a
	(cd tools/list ; make install)

tools/bin/sysgen:	tools/sysgen/sysgen.c
	(cd tools/sysgen ; make install)

tools/bin/data:	tools/data/data.c
	(cd tools/data ; make install)

tools/bin/makerom:	tools/makerom/makerom.c
	(cd tools/makerom ; make install)

tools/bin/miloctl:	tools/boot/miloctl.c
	(cd tools/boot; make install)

tools/common/commlib.a:	tools/common/c_32_64.c tools/common/disassm.c tools/common/romhead.c
	(cd tools/common ; make all)

nokernel: dummy
	@echo "KSRC no longer needed; sources are vendored."


# ----------------------------------------------------------------------------
# Clean up ...
# ----------------------------------------------------------------------------

clean:
	rm -f $(ALL) *.nh *.map *.exe *.o flash/*.o flash/flash_image.s *.gz \
		mboot *~ milo.exe milo.full* milo.dd milo.rom milo.compressed* \
		*.stripped *.i fmu micropal autoconf.h version.h .config.old \
		zip/*.o kernel/*.o drivers/pci/*.o drivers/block/*.o \
		drivers/scsi/*.o drivers/cdrom/*.o \
		arch/alpha/lib/*.o lib_kernel/*.o \
		drivers/block/block.a drivers/scsi/scsi.a drivers/cdrom/cdrom.a \
		arch/alpha/lib/lib.a lib_kernel/lib.a

	$(MAKE) -C fs clean
	$(MAKE) -C video clean
	$(MAKE) -C tools clean
	$(MAKE) -C palcode clean

# ----------------------------------------------------------------------------
# Version number, build date, ...
# ----------------------------------------------------------------------------

SOURCE_DATE_EPOCH ?= $(shell git log -1 --format=%ct 2>/dev/null || echo 0)

version.h: dummy
	@echo "#define MILO_RELEASE	\"2.2\"" > t
	@echo "#define MILO_BUILD_TIME	`date -u -d @$(SOURCE_DATE_EPOCH) +%Y%m%d%H%M`" >> t
	@echo "#define MILO_BUILD_DATE	\"`date -u -d @$(SOURCE_DATE_EPOCH)`\"" >> t
	@echo "#define MILO_BUILD_BY	\"\"" >> t
	@echo "#define MILO_COMPILER	\"`$(CC) -v 2>&1 | tail -1`\"" >> t
	@echo "#define MILO_BINUTILS	\"`$(AS) -v --version 2>&1|head -1|cut -f7- -d\ `\"" >> t
	@mv -f t $@

version.o hwrpb.o pceb.o memory.o milo.o: version.h
version.o: version.c
