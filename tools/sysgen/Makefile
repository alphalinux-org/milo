#Genmake v1.1 01/09/92  Copyright(c) 1990,'91,'92 by Kyle Saunders
CC		= cc 
CFLAGS		= -g -I. -I../include
LFLAGS		= -lc
COMMON		= ../common
INCLUDE		= ../include
ifeq ($(EB_TOOLBOX),)
 TOOLBOX    	= ../bin
else
 TOOLBOX    	= $(EB_TOOLBOX)
endif

TOUCH = /usr/bin/touch
#

all:		sysgen

sysgen:		sysgen.c
		$(CC) $(CFLAGS) -o sysgen sysgen.c $(LFLAGS)

install:    	sysgen
		cp -fp sysgen $(TOOLBOX)/.
		chmod 775 $(TOOLBOX)/sysgen

depend: 	sysgen.c
		makedepend -I../include sysgen.c

clean:		
		rm -f *.o *~ \#*\# *.bak *.a core\
		sysgen  
		rcsclean

# DO NOT DELETE THIS LINE -- make depend depends on it.

