#
# First, where's the linux kernel that we're building against?
#
include ../.config
include $(KSRC)/.config

TOPDIR=..
DEFINES	=
INCLUDES = -I../../include -I. -I.. -I$(KSRC)/include -I$(KSRC) -I$(KSRC)/include/linux
CFLAGS  =  -Wall -Wstrict-prototypes -O2 -fomit-frame-pointer \
	   -pipe -mno-fp-regs -ffixed-8  -Wa,-m21164a -D__KERNEL__ -D__linux__ \
	   -mcpu=ev56 -fno-strict-aliasing 

LDFLAGS	= -O

LOBJS	= \
	ext2.o isofs.o fs.o dos.o

FSLIB	= fs-milo.a
LOADLIBES = $(FSLIB)

all:	$(FSLIB) 

$(FSLIB): $(FSLIB)($(LOBJS))

fs.o: 	fs.c 
	$(CC) $(CFLAGS) $(DEFINES) $(INCLUDES) -c -o $*.o $<

ext2.o: ext2.c 
	$(CC) $(CFLAGS) $(DEFINES) $(INCLUDES) -c -o $*.o $<

dos.o: dos.c 
	$(CC) $(CFLAGS) $(DEFINES) $(INCLUDES) -c -o $*.o $<

isofs.o: isofs.c 
	$(CC) $(CFLAGS) $(DEFINES) $(INCLUDES) -c -o $*.o $<

clean:
	rm -f $(FSLIB) ginit dump-bios *.o *~
