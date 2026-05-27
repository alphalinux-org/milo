#
# First, where's the linux kernel that we're building against?
#
TOPDIR=..

include $(TOPDIR)/.config

CC = $(CROSS_COMPILE)gcc
AR = $(CROSS_COMPILE)ar
DEFINES	=
INCLUDES = -I. -I.. 
CFLAGS  =  -Wall -Wstrict-prototypes -O2 -fomit-frame-pointer \
	   -pipe -mno-fp-regs -ffixed-8  -Wa,-mev6 -D__KERNEL__ -D__linux__ \
	   -mcpu=ev5 -fno-strict-aliasing -fgnu89-inline -I$(TOPDIR)/include

LDFLAGS	= -O

LOBJS	= ext2.o dos.o isofs.o fs.o

FSLIB	= fs-milo.a

all:	$(FSLIB) 

$(FSLIB): $(LOBJS)
	$(AR) rcs $@ $^

fs.o: 	fs.c 
	$(CC) $(CFLAGS) $(DEFINES) $(INCLUDES) -c -o $*.o $<

ext2.o: ext2.c 
	$(CC) $(CFLAGS) $(DEFINES) $(INCLUDES) -c -o $*.o $<

dos.o: dos.c 
	$(CC) $(CFLAGS) $(DEFINES) $(INCLUDES) -c -o $*.o $<

isofs.o: isofs.c 
	$(CC) $(CFLAGS) $(DEFINES) $(INCLUDES) -c -o $*.o $<

reiserfs.o: reiserfs.c 
	$(CC) $(CFLAGS) $(DEFINES) $(INCLUDES) -c -o $*.o $<

clean:
	rm -f $(FSLIB) ginit dump-bios *.o *~
