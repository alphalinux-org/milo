#Genmake v1.1 01/09/92  Copyright(c) 1990,'91,'92 by Kyle Saunders
CC		= cc
CFLAGS		= -g -O2 -I. -I../include
LFLAGS		= -lc
COMMON		= ../common
INCLUDE		= ../include
COMMONLIB	= $(COMMON)/commlib.a
LOADLIBES	+= $(COMMONLIB)
ifeq ($(EB_TOOLBOX),)
 TOOLBOX    	= ../bin
else
 TOOLBOX    	= $(EB_TOOLBOX)
endif


TOUCH = /usr/bin/touch
#

tools:		clist

disassembler.o: disassembler.o
		$(CC) $(CFLAGS) -c disassembler.c

install:	clist
		cp clist $(TOOLBOX)/.
    	    	
clean:
		rm -f *.o *~ core alist

# DO NOT DELETE THIS LINE -- make depend depends on it.

