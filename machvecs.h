/*
cat machvecs | \
while read mach
do
  machine=`echo $mach|cut -f1 -d\_`
  big=`echo $machine|tr "a-z" "A-Z"`
  echo "#ifdef CONFIG_ALPHA_$big"
  echo "     extern struct alpha_machine_vector $mach;"
  echo "#else"
  echo "	struct alpha_machine_vector $mach;"
  echo "#endif"
done > machvecs-new.h 
*/

/* Unsupported boxes must always have a non external machvec */
struct alpha_machine_vector
        jensen_mv,
        noritake_mv,
        noritake_primo_mv,
        rawhide_mv,
        rx164_mv,
        sable_gamma_mv,
        sable_mv,
        dp264_mv,
        clipper_mv,
        webbrick_mv,
        monet_mv;

#ifdef CONFIG_ALPHA_AVANTI
	extern struct alpha_machine_vector avanti_mv;
#else
	struct alpha_machine_vector avanti_mv;
#endif
#ifdef CONFIG_ALPHA_NONAME
	extern struct alpha_machine_vector noname_mv;
#else
	struct alpha_machine_vector noname_mv;
#endif
#ifdef CONFIG_ALPHA_ALCOR
	extern struct alpha_machine_vector alcor_mv;
#else
	struct alpha_machine_vector alcor_mv;
#endif
#ifdef CONFIG_ALPHA_EB66
	extern struct alpha_machine_vector eb66_mv;
#else
	struct alpha_machine_vector eb66_mv;
#endif
#ifdef CONFIG_ALPHA_EB64P
	extern struct alpha_machine_vector eb64p_mv;
#else
	struct alpha_machine_vector eb64p_mv;
#endif
#ifdef CONFIG_ALPHA_EB66P
	extern struct alpha_machine_vector eb66p_mv;
#else
	struct alpha_machine_vector eb66p_mv;
#endif
#ifdef CONFIG_ALPHA_EB164
	extern struct alpha_machine_vector eb164_mv;
#else
	struct alpha_machine_vector eb164_mv;
#endif
#ifdef CONFIG_ALPHA_PC164
	extern struct alpha_machine_vector pc164_mv;
#else
	struct alpha_machine_vector pc164_mv;
#endif
#ifdef CONFIG_ALPHA_LX164
	extern struct alpha_machine_vector lx164_mv;
#else
	struct alpha_machine_vector lx164_mv;
#endif
#ifdef CONFIG_ALPHA_SX164
	extern struct alpha_machine_vector sx164_mv;
#else
	struct alpha_machine_vector sx164_mv;
#endif
#ifdef CONFIG_ALPHA_RX164
	extern struct alpha_machine_vector rx164_mv;
#else
	struct alpha_machine_vector rx164_mv;
#endif
#ifdef CONFIG_ALPHA_XL
	extern struct alpha_machine_vector xl_mv;
#else
	struct alpha_machine_vector xl_mv;
#endif
#ifdef CONFIG_ALPHA_TAKARA
	extern struct alpha_machine_vector takara_mv;
#else
	struct alpha_machine_vector takara_mv;
#endif
#ifdef CONFIG_ALPHA_MIATA
	extern struct alpha_machine_vector miata_mv;
#else
	struct alpha_machine_vector miata_mv;
#endif
#ifdef CONFIG_ALPHA_XLT
	extern struct alpha_machine_vector xlt_mv;
#else
	struct alpha_machine_vector xlt_mv;
#endif
#ifdef CONFIG_ALPHA_ALPHABOOK1
	extern struct alpha_machine_vector alphabook1_mv;
#else
	struct alpha_machine_vector alphabook1_mv;
#endif
#ifdef CONFIG_ALPHA_MIKASA
	extern struct alpha_machine_vector mikasa_mv;
#else
	struct alpha_machine_vector mikasa_mv;
#endif
#ifdef CONFIG_ALPHA_MIKASA
	extern struct alpha_machine_vector mikasa_primo_mv;
#else
	struct alpha_machine_vector mikasa_primo_mv;
#endif
#ifdef CONFIG_ALPHA_NORITAKE
	extern struct alpha_machine_vector noritake_mv;
#else
	struct alpha_machine_vector noritake_mv;
#endif
#ifdef CONFIG_ALPHA_NORITAKE
	extern struct alpha_machine_vector noritake_primo_mv;
#else
	struct alpha_machine_vector noritake_primo_mv;
#endif
#ifdef CONFIG_ALPHA_CABRIOLET
	extern struct alpha_machine_vector cabriolet_mv;
#else
	struct alpha_machine_vector cabriolet_mv;
#endif
#ifdef CONFIG_ALPHA_RUFFIAN
	extern struct alpha_machine_vector ruffian_mv;
#else
	struct alpha_machine_vector ruffian_mv;
#endif
