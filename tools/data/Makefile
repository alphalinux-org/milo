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

all:		data

data:		data.c
		$(CC) $(CFLAGS) -o data data.c $(LFLAGS)

install:    	data
		cp -fp data $(TOOLBOX)/.
		chmod 775 $(TOOLBOX)/data

depend: 	data.c
		makedepend -I../include data.c

clean:		
		rm -f *.o *~ \#*\# *.bak *.a core\
		data  
		rcsclean

# DO NOT DELETE THIS LINE -- make depend depends on it.

