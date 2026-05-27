#Genmake v1.1 01/09/92  Copyright(c) 1990,'91,'92 by Kyle Saunders
CC= cc
CFLAGS= -g -O -I. -I../include
LFLAGS= -lc

TOUCH = /usr/bin/touch

#
install:	commlib.a

commlib.a:	disassm.o romhead.o
		-rm -f commlib.a
		ar cr commlib.a disassm.o romhead.o
		ar ts commlib.a >/dev/null

disassm.o: disassm.c
		$(CC) $(CFLAGS) -c disassm.c

romhead.o: romhead.c
		$(CC) $(CFLAGS) -c romhead.c

depend: disassm.c romhead.c
		makedepend -f $(MAKEFILE) -- $(CFLAGS) -- disassm.c romhead.c

clean:
		rm -f *.o *~ \#*\# *.bak core

# DO NOT DELETE THIS LINE -- make depend depends on it.
