#Genmake v1.1 01/09/92  Copyright(c) 1990,'91,'92 by Kyle Saunders
CC		= cc
QUICKSTRIP	:= $(KSRC)/arch/alpha/boot/tools/objstrip 
CFLAGS		= -g -O -I. -I../include
LFLAGS		= -lc
COMMON		= ../common
INCLUDE		= ../include
COMMONLIB	= $(COMMON)/commlib.a
ifeq ($(EB_TOOLBOX),)
 TOOLBOX	= ../bin
else
 TOOLBOX	= $(EB_TOOLBOX)
endif
OFILES		= makerom.o compress.o

tools:		makerom

makerom:	$(OFILES) $(COMMONLIB)
		$(CC) $(CFLAGS) -o makerom $(OFILES) $(COMMONLIB) $(LFLAGS)

makerom.o:	makerom.c \
		../include/c_32_64.h 
		$(CC) $(CFLAGS) -c makerom.c

compress.o:	compress.c \
		../include/c_32_64.h 
		$(CC) $(CFLAGS) -c compress.c

install:    	makerom
		cp -fp makerom $(TOOLBOX)
		$(QUICKSTRIP) $(TOOLBOX)/makerom
		chmod 775 $(TOOLBOX)/makerom

depend: makerom.c compress.c
		makedepend -f $(MAKEFILE) -- $(CFLAGS) -- makerom.c compress.c

clean:
		rm -f *.o *~ \#*\# *.bak *.a core\
		makerom
		rcsclean

# DO NOT DELETE THIS LINE -- make depend depends on it.

compress.o: /usr/include/stdio.h /usr/include/libio.h
compress.o: /usr/include/_G_config.h /usr/include/ctype.h
compress.o: /usr/include/features.h /usr/include/sys/cdefs.h
compress.o: /usr/include/string.h
compress.o: /usr/include/stdlib.h /usr/include/errno.h
compress.o: /usr/include/linux/errno.h /usr/include/asm/errno.h
compress.o: /usr/include/alloca.h
makerom.o: /usr/include/stdio.h /usr/include/libio.h /usr/include/_G_config.h
makerom.o: /usr/include/ctype.h /usr/include/features.h
makerom.o: /usr/include/sys/cdefs.h /usr/include/string.h
makerom.o: /usr/include/stdlib.h /usr/include/errno.h
makerom.o: /usr/include/linux/errno.h /usr/include/asm/errno.h
makerom.o: /usr/include/alloca.h
