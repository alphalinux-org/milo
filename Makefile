#
# Linux Alpha Miniloader make file.  Build this against the kernel.
# It produces:
#
# milo	- the Miniloader for Kernel 2.2
#
# This file is subject to the terms and conditions of the GNU General Public
# License.  See the file "COPYING" in the main directory of this archive
# for more details.
#
# This Makefile is made by  david.rusling@reo.mts.dec.com with
# model from Linux original system Makefile.
#
# This stuff only compiles on an Linux/elf system - sorry.
#

CONFIG_SHELL := $(shell if [ -x "$$BASH" ]; then echo $$BASH; \
	  else if [ -x /bin/bash ]; then echo /bin/bash; \
	  else if [ -x /usr/local/bin/bash ]; then echo /usr/local/bin/bash ;\
          else echo sh; fi ; fi; fi)

#
# Make "config" the default target if there is no configuration file or
# "depend" the target if there is no top-level dependency information.
#

ifeq (.config,$(wildcard .config))
include .config
include $(KSRC)/.config
ifeq (autoconf.h,$(wildcard autoconf.h))
ALL	= subdirs milo
else
ALL	= oldconfig subdirs milo
endif
else
ALL	= config
endif

#
# Now, what tools should we be using?
# 

AS     = as
LD     = ld
CC     = gcc
CPP    = $(CC) -E
NM     = nm
STRIP  = strip
OBJSTRIP = $(KSRC)/arch/alpha/boot/tools/objstrip

#
# Set up some of our own linkflags, libraries and so on.
#
LINKFLAGS =  -non_shared -N 

CFLAGS	  =  -Wall -Wstrict-prototypes -O2 -fomit-frame-pointer -fno-strict-aliasing -mcpu=ev56 \
             -pipe -mno-fp-regs -ffixed-8 -Wa,-m21164a -D__KERNEL__  -D__linux__

LIBS	  =   $(KSRC)/lib/lib.a $(KSRC)/arch/alpha/lib/lib.a

#
# Local libraries that Milo needs
#

ifdef MINI_DIGITAL_BIOSEMU
X86LIB	= video/x86-digital/biosem.o
endif
ifdef MINI_FREE_BIOSEMU
X86LIB	= video/x86/libx86.a
endif

MINI_LIBS	:= $(X86LIB) $(LIBS)

FSLIB  		= fs-milo.a
MINI_LIBS	:= $(MINI_LIBS) fs/$(FSLIB)

#
#  Where do things go in memory?  Be careful with this as you need to have 
#  things like relocate.S agree with these numbers.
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
STUBLINKFLAGS := $(LINKFLAGS) -Ttext $(STUB_AT) --defsym milo_global_flags=$(STUB_AT)-8
FMULINKFLAGS  := $(LINKFLAGS) -Ttext $(FMU_AT) --defsym milo_global_flags=$(STUB_AT)-8
MILOLINKFLAGS := $(LINKFLAGS) -Ttext $(DECOMP_BASE)

TOOLS=	tools/bin/data  tools/bin/sysgen \
	tools/bin/clist tools/bin/makerom \
	tools/bin/miloctl

#
#  The main config utility tells us what sort of system it is.  Here we derive
#  some more information from this, like where's the PALcode?  Some of these control 
#  the things that get built later on.
#

ifdef CONFIG_ALPHA_GENERIC
CONFIG_ALPHA_RUFFIAN=y
CFLAGS := $(CFLAGS) -DCONFIG_ALPHA_RUFFIAN=1
endif

ifdef CONFIG_ALPHA_NONAME
MACHINE_TYPE 	=  -DDC21066
PALCODE_DIR  	=  palcode/noname
SYSTEM_SPECIFIC =  -DMINI_NVRAM
SPEC_OBJECTS	=  nvram.o
ALL		:= $(ALL) mboot milo.dd fmu.gz
ASFLAGS   	=  -m21066
endif

ifdef CONFIG_ALPHA_P2K
MACHINE_TYPE 	=  -DDC21066
PALCODE_DIR  	=  palcode/p2k
SYSTEM_SPECIFIC = 
ASFLAGS   	=  -m21066
endif

ifdef CONFIG_ALPHA_CABRIOLET
MACHINE_TYPE	=  -DDC21064
PALCODE_DIR	=  palcode/eb64p
SYSTEM_SPECIFIC	=  -DI28F008SA -DMINI_NVRAM
SPEC_OBJECTS	=  nvram.o
ALL		:= $(ALL) mboot  milo.dd milo.rom fmu.gz
ASFLAGS  	=  -m21064
endif

ifdef CONFIG_ALPHA_EB164
MACHINE_TYPE	=  -DDC21164
PALCODE_DIR 	=  palcode/eb164
SYSTEM_SPECIFIC =  -DI28F008SA -DMINI_NVRAM
SPEC_OBJECTS	=  nvram.o
ALL		:= $(ALL) mboot  milo.dd milo.rom fmu.gz
ASFLAGS   	=  -m21164
endif

ifdef CONFIG_ALPHA_PC164
MACHINE_TYPE	=  -DDC21164
PALCODE_DIR 	=  palcode/pc164
SYSTEM_SPECIFIC	=  -DI28F008SA -DMINI_NVRAM
SPEC_OBJECTS	=  nvram.o
ALL		:= $(ALL) mboot  milo.dd milo.rom fmu.gz
ASFLAGS   	= -m21164
endif

ifdef CONFIG_ALPHA_LX164
MACHINE_TYPE	=  -DDC21164
PALCODE_DIR 	=  palcode/lx164
SYSTEM_SPECIFIC =  -DI28F008SA -DMINI_NVRAM
SPEC_OBJECTS	=  nvram.o
ALL		:= $(ALL) mboot  milo.dd # milo.rom fmu.gz
ASFLAGS   	=  -m21164
endif

ifdef CONFIG_ALPHA_SX164
MACHINE_TYPE	=  -DDC21164 -DDC21164PC
PALCODE_DIR 	=  palcode/sx164
SYSTEM_SPECIFIC =  -DI28F008SA #-DMINI_NVRAM
ALL		:= $(ALL) mboot  milo.dd milo.rom fmu.gz
ASFLAGS   	=  -m21164
endif

ifdef CONFIG_ALPHA_RUFFIAN
MACHINE_TYPE	=  -DDC21164
PALCODE_DIR 	=  palcode/pc164
SYSTEM_SPECIFIC = 
ALL		:= $(ALL) mboot
ASFLAGS		= -m21164a
endif

ifdef CONFIG_ALPHA_TAKARA
MACHINE_TYPE	=  -DDC21164
PALCODE_DIR	=  palcode/takara
SYSTEM_SPECIFIC	=  -DI28F008SA #-DMINI_NVRAM
ALL		:= $(ALL) mboot milo.dd milo.rom fmu.gz
ASFLAGS   	=  -m21164
endif

ifdef CONFIG_ALPHA_ALCOR
MACHINE_TYPE 	=  -DDC21164
PALCODE_DIR 	=  palcode/eb164
SYSTEM_SPECIFIC = 
ALL		:= $(ALL) mboot  milo.dd
ASFLAGS   	=  -m21164
endif

ifdef CONFIG_ALPHA_XLT
MACHINE_TYPE	=  -DDC21164
PALCODE_DIR	=  palcode/eb164
SYSTEM_SPECIFIC	= 
ALL		:= $(ALL) mboot  milo.dd
ASFLAGS   	=  -m21164
endif

ifdef CONFIG_ALPHA_MIATA
MACHINE_TYPE	=  -DDC21164
PALCODE_DIR 	=  palcode/miata
SYSTEM_SPECIFIC = 
ALL		:= $(ALL) mboot  milo.dd
ASFLAGS   	=  -m21164
endif

ifdef CONFIG_ALPHA_EB66
MACHINE_TYPE	=  -DDC21066 
PALCODE_DIR	=  palcode/eb66
SYSTEM_SPECIFIC = 
ASFLAGS   	=  -m21066
endif

ifdef CONFIG_ALPHA_EB64P
MACHINE_TYPE	=  -DDC21064
PALCODE_DIR	=  palcode/eb64p
SYSTEM_SPECIFIC	= 
ASFLAGS		=  -m21064
ALL		:= $(ALL) 
endif

ifdef CONFIG_ALPHA_AVANTI
MACHINE_TYPE	=  -DDC21064
PALCODE_DIR 	=  palcode/avanti
SYSTEM_SPECIFIC =  
ASFLAGS   	=  -m21064
ALL		:= $(ALL) mboot  milo.dd
endif

ifdef CONFIG_ALPHA_MIKASA
MACHINE_TYPE 	=  -DDC21064
PALCODE_DIR	=  palcode/mikasa
SYSTEM_SPECIFIC = 
ASFLAGS   	=  -m21064
ALL		:= $(ALL) mboot  milo.dd
endif

ifdef CONFIG_ALPHA_EB66P
MACHINE_TYPE	=  -DDC21066
PALCODE_DIR	=  palcode/eb66p
BUILD_FLASH	=  1
SYSTEM_SPECIFIC =  -DI28F008SA -DMINI_NVRAM
SPEC_OBJECTS	=  nvram.o
ALL		:= $(ALL) fmu.gz
ASFLAGS   	=  -m21066
endif

#
#  Set up the compile and build time constants that we need.
#
WHERE   =    	-DPALCODE_AT=$(PALCODE_AT) \
		-DLOADER_AT=$(LOADER_AT) \
		-DSTUB_AT=$(STUB_AT) \
		-DDECOMP_PALBASE=$(DECOMP_PALBASE) \
		-DDECOMP_PARAMS=$(DECOMP_PARAMS) \
		-DDECOMP_BASE=$(DECOMP_BASE)

SIZES   =	-DPALCODE_SIZE=$(PALCODE_SIZE) \
		-DLOADER_SIZE=$(LOADER_SIZE) 

DEFINES = $(WHERE) $(SIZES) \
	  $(MACHINE_TYPE) \
	  $(SYSTEM_SPECIFIC)

INCLUDES = -I. -Ivideo/x86 -Ifs -I$(KSRC)/include -I$(KSRC) -I$(PALCODE_DIR)/ -I$(KSRC)/include/linux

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

ifdef MINI_EXTERNAL_FONT
FONTOBJECT = video/extfont.o
else
FONTOBJECT = video/font.o
endif

COMMON_OBJECTS := video/video.o video/biosvga.o kbd.o printf.o lib.o support.o $(FONTOBJECT)

ifdef MINI_SERIAL_ECHO
  COMMON_OBJECTS := $(COMMON_OBJECTS) uart.o
endif

ifdef MINI_DIGITAL_BIOSEMU
  COMMON_OBJECTS := $(COMMON_OBJECTS) video/x86_sysenv.o 
endif

ifdef MINI_FREE_BIOSEMU
  COMMON_OBJECTS := $(COMMON_OBJECTS) video/x86_sysenv.o 
endif

ifdef MINI_TGA_CONSOLE
  COMMON_OBJECTS := $(COMMON_OBJECTS) video/tga.o
endif

ZIPOBJECTS = zip/misc.o zip/inflate.o zip/unzip.o

# head.o MUST be the first entry!!
OBJECTS := \
	head.o entry.o version.o boot_main.o $(ZIPOBJECTS) hwrpb.o cpu.o milo.o \
	memory.o env.o flash/28f008sa.o timer.o devices.o kernel.o $(SPEC_OBJECTS) \
	console.o \
	$(KSRC)/init/version.o $(KSRC)/kernel/softirq.o \
	$(KSRC)/arch/alpha/kernel/irq.o $(KSRC)/arch/alpha/kernel/setup.o $(KSRC)/kernel/sys.o

MILO_EXE_OBJECTS :=  milo.compressed.o uart.o printf.o generic.o

FLASH_OBJECTS = head.o flash/flash_main.o flash/flash.o flash/noname.o flash/eb.o flash/28f008sa.o generic.o

STUB_OBJECTS = \
	head.o stub_main.o uart.o printf.o support.o generic.o \
        zip/inflate.o zip/unzip.o

RELOCATE_OBJECTS = head.o relocate.o

ifdef CONFIG_ALPHA_GENERIC
OBJECTS := $(OBJECTS) $(KSRC)/arch/alpha/kernel/smc37c93x.o $(KSRC)/arch/alpha/kernel/smc37c669.o
endif

ifdef CONFIG_ALPHA_PC164
#OBJECTS	:= $(OBJECTS) smc.o
#FLASH_OBJECTS	:= $(FLASH_OBJECTS) smc.o
STUB_OBJECTS	:= $(STUB_OBJECTS) smc.o
endif

ifdef CONFIG_ALPHA_LX164
OBJECTS	:= $(KSRC)/arch/alpha/kernel/smc37c93x.o $(OBJECTS)
MILO_EXE_OBJECTS := $(MILO_EXE_OBJECTS) smc93x.o

#FLASH_OBJECTS	:= $(FLASH_OBJECTS) smc.o
STUB_OBJECTS	:= $(STUB_OBJECTS) smc.o
endif

ifdef CONFIG_ALPHA_MIKASA
OBJECTS		:= $(OBJECTS) pceb.o
endif

ifdef CONFIG_ALPHA_ALCOR
OBJECTS		:= $(OBJECTS) pceb.o
endif

#
#  What objects/libraries that we need from the Linux kernel depends on what 
#  we're building.
#
ifdef CONFIG_ALPHA_GENERIC
COMMON_OBJECTS := $(COMMON_OBJECTS) $(KSRC)/arch/alpha/kernel/core_lca.o \
		  $(KSRC)/arch/alpha/kernel/core_apecs.o \
		  $(KSRC)/arch/alpha/kernel/core_cia.o \
		  $(KSRC)/arch/alpha/kernel/core_pyxis.o \
		  $(KSRC)/arch/alpha/kernel/sys_alcor.o \
		  $(KSRC)/arch/alpha/kernel/sys_cabriolet.o \
		  $(KSRC)/arch/alpha/kernel/sys_eb64p.o \
		  $(KSRC)/arch/alpha/kernel/sys_miata.o \
		  $(KSRC)/arch/alpha/kernel/sys_mikasa.o \
		  $(KSRC)/arch/alpha/kernel/sys_sio.o \
		  $(KSRC)/arch/alpha/kernel/sys_sx164.o \
		  $(KSRC)/arch/alpha/kernel/sys_takara.o \
		  $(KSRC)/arch/alpha/kernel/sys_ruffian.o

else

# Core logic support

ifdef CONFIG_ALPHA_LCA
COMMON_OBJECTS := $(COMMON_OBJECTS) $(KSRC)/arch/alpha/kernel/core_lca.o 
endif

ifdef CONFIG_ALPHA_APECS
COMMON_OBJECTS := $(COMMON_OBJECTS) $(KSRC)/arch/alpha/kernel/core_apecs.o 
endif

ifdef CONFIG_ALPHA_CIA
COMMON_OBJECTS := $(COMMON_OBJECTS) $(KSRC)/arch/alpha/kernel/core_cia.o 
endif

ifdef CONFIG_ALPHA_PYXIS
COMMON_OBJECTS := $(COMMON_OBJECTS) $(KSRC)/arch/alpha/kernel/core_pyxis.o 
endif

# Board support
ifneq ($(CONFIG_ALPHA_ALCOR)$(CONFIG_ALPHA_XLT),)
OBJECTS   := $(KSRC)/arch/alpha/kernel/sys_alcor.o $(OBJECTS)
endif
ifneq ($(CONFIG_ALPHA_CABRIOLET)$(CONFIG_ALPHA_EB164)$(CONFIG_ALPHA_EB66P)$(CONFIG_ALPHA_LX164)$(CONFIG_ALPHA_PC164),)
OBJECTS   := $(KSRC)/arch/alpha/kernel/sys_cabriolet.o $(OBJECTS)
endif
ifneq ($(CONFIG_ALPHA_EB64P)$(CONFIG_ALPHA_EB66),)
OBJECTS   := $(KSRC)/arch/alpha/kernel/sys_eb64p.o $(OBJECTS)
endif
ifdef CONFIG_ALPHA_MIATA
OBJECTS   := $(KSRC)/arch/alpha/kernel/sys_miata.o $(OBJECTS)
endif
ifdef CONFIG_ALPHA_MIKASA
OBJJECTS  := $(KSRC)/arch/alpha/kernel/sys_mikasa.o $(OBJECTS)
endif
ifneq ($(CONFIG_ALPHA_BOOK1)$(CONFIG_ALPHA_AVANTI)$(CONFIG_ALPHA_NONAME)$(CONFIG_ALPHA_P2K)$(CONFIG_ALPHA_XL),)
OBJECTS   := $(KSRC)/arch/alpha/kernel/sys_sio.o $(OBJECTS)
endif
ifdef CONFIG_ALPHA_SX164
OBJECTS   := $(KSRC)/arch/alpha/kernel/sys_sx164.o $(OBJECTS)
endif
ifdef CONFIG_ALPHA_TAKARA
OBJECTS   := $(KSRC)/arch/alpha/kernel/sys_takara.o $(OBJECTS)
endif
ifdef CONFIG_ALPHA_RUFFIAN
OBJECTS   := $(OBJECTS) $(KSRC)/arch/alpha/kernel/sys_ruffian.o
endif

endif

ifdef CONFIG_PCI
COMMON_OBJECTS := $(COMMON_OBJECTS)  \
		  $(KSRC)/arch/alpha/kernel/bios32.o \
		  $(KSRC)/drivers/pci/pci.o \
		  $(KSRC)/drivers/pci/proc.o \
		  $(KSRC)/drivers/pci/compat.o

ifdef CONFIG_PCI_OLD_PROC
COMMON_OBJECTS := $(COMMON_OBJECTS)  \
		  $(KSRC)/drivers/pci/oldproc.o
endif
ifdef CONFIG_PCI_QUIRKS
COMMON_OBJECTS := $(COMMON_OBJECTS)  \
		  $(KSRC)/drivers/pci/quirks.o
endif
endif

ifdef CONFIG_SCSI
OBJECTS := $(OBJECTS) $(KSRC)/kernel/resource.o
OBJECTS := $(OBJECTS) $(KSRC)/drivers/block/block.a
OBJECTS := $(OBJECTS) $(KSRC)/drivers/scsi/scsi.a
OBJECTS := $(OBJECTS) $(KSRC)/drivers/cdrom/cdrom.o
endif

ifdef CONFIG_BLOCK_DEV_FD
ifndef CONFIG_SCSI
OBJECTS := $(OBJECTS) $(KSRC)/drivers/block/block.a
endif
endif

ifdef CONFIG_PROC_FS
OBJECTS := $(OBJECTS) proc.o
endif

#
#  Filesystem handling stuff.
#

OBJECTS := $(OBJECTS) $(KSRC)/fs/dcache.o
OBJECTS := $(OBJECTS) $(KSRC)/fs/fcntl.o
OBJECTS := $(OBJECTS) $(KSRC)/fs/file.o
OBJECTS := $(OBJECTS) $(KSRC)/fs/locks.o 
OBJECTS := $(OBJECTS) $(KSRC)/fs/inode.o
OBJECTS := $(OBJECTS) $(KSRC)/fs/file_table.o
OBJECTS := $(OBJECTS) $(KSRC)/fs/namei.o

#
# character devices.
#
#

OBJECTS := $(OBJECTS) $(KSRC)/drivers/char/random.o
#OBJECTS := $(OBJECTS) $(KSRC)/drivers/char/
#OBJECTS := $(OBJECTS) $(KSRC)/drivers/char/
#OBJECTS := $(OBJECTS) $(KSRC)/drivers/char/
#OBJECTS := $(OBJECTS) $(KSRC)/drivers/char/
#OBJECTS := $(OBJECTS) $(KSRC)/drivers/char/

#
#  The set of targets for this directory depends on what system we're 
#  building the miniloader for.
#
all:	$(ALL)
	@echo now build a rom, burn some flash or load an image!

SUBDIRS	:= $(PALCODE_DIR) fs

ifdef MINI_DIGITAL_BIOSEMU
$(X86LIB):
	(cd video/x86-digital && uudecode biosem.o.uu)
endif

ifdef MINI_FREE_BIOSEMU
$(X86LIB):
	(cd video/x86 && make )
endif

subdirs: dummy
	set -e; for i in $(SUBDIRS); do $(MAKE) -C $$i KSRC=$(KSRC); done

config: 
	$(CONFIG_SHELL) Configure config.in

oldconfig: 
	$(CONFIG_SHELL) Configure -d config.in


# ----------------------------------------------------------------------------
#	milo (a relocatable image that can be loaded by _anything_!
# ----------------------------------------------------------------------------

micropal.i:	micropal.S
	$(CPP) $(DEFINES) -D__ASSEMBLY__ $(INCLUDES) $< > micropal.i

micropal.o:	micropal.i
	$(AS) $(ASFLAGS) -o micropal.o micropal.i

micropal:	micropal.o
	$(LD) -e Start $(LINKFLAGS) -o $@ micropal.o

milo.compressed.s:	tools/bin/data milo.compressed
	tools/bin/data -v milo.compressed milo.compressed.s

milo.compressed.o:	milo.compressed.s

micropal.nh:	micropal $(OBJSTRIP)
	strip micropal
	$(OBJSTRIP) -v micropal micropal.nh

relocate.o:	relocate.c

smc.o:		smc.c

pceb.o:		pceb.c

smc93x.o:	smc93x.c

milo.exe: $(RELOCATE_OBJECTS) milo.compressed.o smc93x.o
	$(LD) $(MILOLINKFLAGS) $(RELOCATE_OBJECTS) $(MILO_EXE_OBJECTS) $(LIBS) \
		-o milo.exe || \
		(rm -f milo.exe && exit 1)
	$(NM) milo.exe | grep -v '\(compiled\)\|\(\.o$$\)\|\( a \)' | sort > relocate.map
	strip $@

milo.nh:	milo.exe $(OBJSTRIP)
	$(OBJSTRIP) -v milo.exe milo.nh

parblock.nh:
	echo -n "MILO Init command=" > parblock.nh

milo:	micropal.nh parblock.nh milo.nh tools/bin/sysgen tools/bin/miloctl $(X86LIB)
	tools/bin/sysgen -v \
		-s -e$(DECOMP_PALBASE) micropal.nh \
		-s -e$(DECOMP_PARAMS) parblock.nh \
		-s -e$(DECOMP_BASE) milo.nh \
		-o milo
	tools/bin/miloctl -v milo +S +V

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

milo.compressed.exe: $(STUB_OBJECTS) milo.full.o
	$(LD) $(STUBLINKFLAGS) $(STUB_OBJECTS) \
		milo.full.o $(LIBS) \
		-o milo.compressed.exe || \
		(rm -f milo.compressed.exe && exit 1)
	$(NM) milo.compressed.exe | grep -v '\(compiled\)\|\(\.o$$\)\|\( a \)' | sort > stub.map

milo.compressed.nh:	milo.compressed.exe $(OBJSTRIP)
	cp -f milo.compressed.exe milo.compressed.stripped
	$(STRIP) milo.compressed.stripped
	$(OBJSTRIP) -v milo.compressed.stripped milo.compressed.nh

milo.compressed: $(PALCODE_DIR)/osfpal.nh milo.compressed.nh tools/bin/sysgen 
	tools/bin/sysgen -v \
		-s -e$(PALCODE_AT) $(PALCODE_DIR)/osfpal.nh \
		-s -e$(STUB_AT) milo.compressed.nh \
		-o milo.compressed

# ----------------------------------------------------------------------------
#	The miniloader itself (milo.full)
# ----------------------------------------------------------------------------

milo.full.exe: version.h $(OBJECTS) $(COMMON_OBJECTS) $(MINI_LIBS)
	$(LD) $(FULLLINKFLAGS) $(OBJECTS) \
		$(COMMON_OBJECTS) $(MINI_LIBS) \
		-o milo.full.exe || \
		(rm -f milo.full.exe && exit 1)
	$(NM) milo.full.exe | grep -v '\(compiled\)\|\(\.o$$\)\|\( a \)' | sort > milo.map

milo.full.stripped: milo.full.exe
	cp -f milo.full.exe milo.full.stripped
	$(STRIP) milo.full.stripped

milo.full:	milo.full.stripped $(OBJSTRIP)
	$(OBJSTRIP) -v milo.full.stripped milo.full

video/extfont.s:	tools/bin/data $(MINI_FONT_FILE)
	tools/bin/data -vn -l console_font $(MINI_FONT_FILE) video/extfont.s

video/extfont.o:	video/extfont.s

# ----------------------------------------------------------------------------
#	boot block loadable milo.
# ----------------------------------------------------------------------------

mboot:	milo $(OBJSTRIP)
	$(OBJSTRIP) -v -p milo mboot >/dev/null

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

ifdef CONFIG_ALPHA_NONAME
flash/flash_image.s:	tools/bin/data milo 
	tools/bin/data -v milo flash_image.s
else
flash/flash_image.s:	tools/bin/data milo.rom
	tools/bin/data -v milo.rom flash_image.s
endif

flash/flash_image.o:	flash/flash_image.s

fmu.gz:	fmu
	cp -f fmu tmp
	gzip -9 tmp
	mv tmp.gz fmu.gz

fmu: $(FLASH_OBJECTS) $(COMMON_OBJECTS) $(MINI_LIBS) flash/flash_image.o
	$(LD) $(FMULINKFLAGS) \
		$(FLASH_OBJECTS) $(COMMON_OBJECTS) flash/flash_image.o \
		$(MINI_LIBS) \
		-o fmu || \
		(rm -f fmu && exit 1)
	$(NM) fmu | grep -v '\(compiled\)\|\(\.o$$\)\|\( a \)' | sort > fmu.map
	$(STRIP) fmu

# ----------------------------------------------------------------------------
#	The tools that we need to build the miniloader.
# ----------------------------------------------------------------------------

tools:	$(TOOLS)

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

tools/common/commlib.a:	tools/common/c_32_64.c tools/common/disassm.c 
	tools/common/romhead.c
	(cd tools/common ; make all) 

clean:
	rm -f $(ALL) *.nh *.map *.lis *.exe *.o fs/*.o fs/*~ video/*.o flash/flash_image.s *.gz  \
		mboot *~ milo.exe milo.full* milo.dd milo.rom milo.compressed* \
		*.stripped *.i fmu micropal autoconf.h extfont.s \
		version.h video/x86-digital/biosem.o
	$(MAKE) -C fs FSLIB=$(FSLIB) KSRC=$(KSRC) clean
	for i in palcode/*; do $(MAKE) -C $$i clean; done
	rm -f ./*/*.o ./*/*~ $(TOOLS)
	$(MAKE) -C video/x86 clean
	(cd tools/list ; make clean) 
	(cd tools/makerom ; make clean) 
	(cd tools/data ; make clean) 
	(cd tools/common ; make clean) 
	(cd tools/sysgen ; make clean) 
	(cd tools/boot ; make clean) 

dep:

# ----------------------------------------------------------------------------
# Version number, build date, ...
# ----------------------------------------------------------------------------

version.h:
	@echo "#define MILO_RELEASE	\"`pwd | sed -e 's/.*milo-//'`\"" > t
	@echo "#define MILO_BUILD_TIME	`date +%Y%m%d%H%M`" >> t
	@echo "#define MILO_BUILD_DATE	\"`date`\"" >> t
	@echo "#define MILO_BUILD_BY	\"`whoami`\"" >> t
	@echo "#define MILO_COMPILER	\"`$(CC) -v 2>&1 | tail -1`\"" >> t
	@mv -f t $@

version.o: version.c version.h

dummy:

