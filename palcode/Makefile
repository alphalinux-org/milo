#
# 	Build all the different flavours of PALcode.
#

MAKE 		= make

all:		eb64 eb66 eb66_p1 eb64p eb64p_p1 noname mikasa

eb64:		dummy
		@echo '***** Making eb64 PALcode *****'
		cd eb64; $(MAKE)

eb66:		dummy
		echo '***** Making eb66 PALcode *****'
		cd eb66; $(MAKE)

eb66_p1:	dummy
		echo '***** Making eb66_p1 PALcode *****'
		cd eb66_p1; $(MAKE)

eb64p:		dummy
		echo '***** Making eb64p PALcode *****'
		cd eb64p; $(MAKE)

eb64p_p1:		dummy
		echo '***** Making eb64p_p1 PALcode *****'
		cd eb64p_p1; $(MAKE)

noname:			dummy
		echo '***** Making noname PALcode *****'
		cd noname; $(MAKE)

mikasa:		dummy
		echo '***** Making mikasa PALcode *****'
		cd mikasa; $(MAKE)


dummy:

clean:		
	$(MAKE) -C eb64 clean
	$(MAKE) -C eb66 clean
	$(MAKE) -C eb66_p1 clean 
	$(MAKE) -C eb64p clean
	$(MAKE) -C eb64p_p1 clean
	$(MAKE) -C noname clean
	$(MAKE) -C mikasa clean
