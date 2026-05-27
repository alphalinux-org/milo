CC	= gcc
CFLG	= -O2 -pipe -Wall $(CFLAGS)
LDFLAGS	= -s
SBINDIR	= ../bin

all:	miloctl srmbootfat

miloctl: miloctl.c ../../flags.h
	$(CC) $(CFLG) $(LDFLAGS) -o miloctl miloctl.c

srmbootfat: srmbootfat.c msdos.h
	$(CC) $(CFLG) $(LDFLAGS) -o srmbootfat srmbootfat.c

install: all
	cp -fp miloctl srmbootfat $(SBINDIR)

clean:
	rm -f srmbootfat miloctl
	rm -f ../bin/srmbootfat ../bin/miloctl

