#include <linux/mm.h>
#include <asm/system.h>
#include <asm/io.h>
#include <asm/hwrpb.h>

#define N(a) (sizeof(a)/sizeof(a[0]))

static char unofficial_names[][8] = { "100", "Ruffian" };
static char sys_unknown[] = "Unknown";
static char systype_names[][16] = {
        "0",
        "ADU", "Cobra", "Ruby", "Flamingo", "Mannequin", "Jensen",
        "Pelican", "Morgan", "Sable", "Medulla", "Noname",
        "Turbolaser", "Avanti", "Mustang", "Alcor", "Tradewind",
        "Mikasa", "EB64", "EB66", "EB64+", "AlphaBook1",
        "Rawhide", "K2", "Lynx", "XL", "EB164", "Noritake",
        "Cortex", "29", "Miata", "XXM", "Takara", "Yukon",
        "Tsunami", "Wildfire", "CUSCO"
};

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
char eb164_names[][8] = { "EB164", "PC164", "LX164", "SX164", "RX164" };
int eb164_indices[] =
    { 0, 0, 0, 1, 1, 1, 1, 1, 2, 2, 2, 2, 3, 3, 3, 3, 4 };

char alcor_names[][16] = { "Alcor", "Maverick", "Bret" };
int alcor_indices[] =
    { 0, 0, 0, 1, 1, 1, 0, 0, 0, 0, 0, 0, 2, 2, 2, 2, 2, 2 };

char eb64p_names[][16] = { "EB64+", "Cabriolet", "AlphaPCI64" };
int eb64p_indices[] = { 0, 0, 1, 2 };

char eb66_names[][8] = { "EB66", "EB66+" };
int eb66_indices[] = { 0, 0, 1 };

char rawhide_names[][16] = {
	"Dodge", "Wrangler", "Durango", "Tincup", "DaVinci"
};
int rawhide_indices[] = { 0, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4 };

char tsunami_names[][16] = {
	"0", "DP264", "Warhol", "Windjammer", "Monet", "Clipper",
	"Goldrush", "Webbrick", "Catamaran"
};
int tsunami_indices[] = { 0, 1, 2, 3, 4, 5, 6, 7, 8 };

struct alpha_machine_vector *get_sysvec(long type, long variation,
					long cpu)
{
	static struct alpha_machine_vector *systype_vecs[] = {
		NULL,		/* 0 */
		NULL,		/* ADU */
		NULL,		/* Cobra */
		NULL,		/* Ruby */
		NULL,		/* Flamingo */
		NULL,		/* Mannequin */
		&jensen_mv,
		NULL,		/* Pelican */
		NULL,		/* Morgan */
		NULL,		/* Sable -- see below.  */
		NULL,		/* Medulla */
		&noname_mv,
		NULL,		/* Turbolaser */
		&avanti_mv,
		NULL,		/* Mustang */
		&alcor_mv,	/* Alcor, Bret, Maverick.  */
		NULL,		/* Tradewind */
		NULL,		/* Mikasa -- see below.  */
		NULL,		/* EB64 */
		NULL,		/* EB66 -- see variation.  */
		NULL,		/* EB64+ -- see variation.  */
		&alphabook1_mv,
		&rawhide_mv,
		NULL,		/* K2 */
		NULL,		/* Lynx */
		&xl_mv,
		NULL,		/* EB164 -- see variation.  */
		NULL,		/* Noritake -- see below.  */
		NULL,		/* Cortex */
		NULL,		/* 29 */
		&miata_mv,
		NULL,		/* XXM */
		&takara_mv,
		NULL,		/* Yukon */
		NULL,		/* Tsunami -- see variation.  */
		NULL,		/* Wildfire */
		NULL,		/* CUSCO */
	};

	static struct alpha_machine_vector *unofficial_vecs[] = {
		NULL,		/* 100 */
		&ruffian_mv,
	};

	static struct alpha_machine_vector *alcor_vecs[] = {
		&alcor_mv, &xlt_mv, &xlt_mv
	};

	static struct alpha_machine_vector *eb164_vecs[] = {
		&eb164_mv, &pc164_mv, &lx164_mv, &sx164_mv, &rx164_mv
	};

	static struct alpha_machine_vector *eb64p_vecs[] = {
		&eb64p_mv,
		&cabriolet_mv,
		NULL		/* AlphaPCI64 */
	};

	static struct alpha_machine_vector *eb66_vecs[] = {
		&eb66_mv,
		&eb66p_mv
	};

	static struct alpha_machine_vector *tsunami_vecs[] = {
		NULL,
		&dp264_mv,	/* dp264 */
		&dp264_mv,	/* warhol */
		&dp264_mv,	/* windjammer */
		&monet_mv,	/* monet */
		&clipper_mv,	/* clipper */
		&dp264_mv,	/* goldrush */
		&webbrick_mv,	/* webbrick */
		&dp264_mv,	/* catamaran */
	};

	/* ??? Do we need to distinguish between Rawhides?  */

	struct alpha_machine_vector *vec;

	/* Restore real CABRIO and EB66+ family names, ie EB64+ and EB66 */
	if (type < 0)
		type = -type;

	/* Search the system tables first... */
	vec = NULL;
	if (type < N(systype_vecs)) {
		vec = systype_vecs[type];
	} else if ((type > ST_UNOFFICIAL_BIAS) &&
		   (type - ST_UNOFFICIAL_BIAS) < N(unofficial_vecs)) {
		vec = unofficial_vecs[type - ST_UNOFFICIAL_BIAS];
	}

	/* If we've not found one, try for a variation.  */

	if (!vec) {
		/* Member ID is a bit-field. */
		long member = (variation >> 10) & 0x3f;

		switch (type) {
		case ST_DEC_ALCOR:
			if (member < N(alcor_indices))
				vec = alcor_vecs[alcor_indices[member]];
			break;
		case ST_DEC_EB164:
			if (member < N(eb164_indices))
				vec = eb164_vecs[eb164_indices[member]];
			break;
		case ST_DEC_EB64P:
			if (member < N(eb64p_indices))
				vec = eb64p_vecs[eb64p_indices[member]];
			break;
		case ST_DEC_EB66:
			if (member < N(eb66_indices))
				vec = eb66_vecs[eb66_indices[member]];
			break;
		case ST_DEC_TSUNAMI:
			if (member < N(tsunami_indices))
				vec =
				    tsunami_vecs[tsunami_indices[member]];
			break;
		case ST_DEC_1000:
			cpu &= 0xffffffff;
			if (cpu == EV5_CPU || cpu == EV56_CPU)
				vec = &mikasa_primo_mv;
			else
				vec = &mikasa_mv;
			break;
		case ST_DEC_NORITAKE:
			cpu &= 0xffffffff;
			if (cpu == EV5_CPU || cpu == EV56_CPU)
				vec = &noritake_primo_mv;
			else
				vec = &noritake_mv;
			break;
		case ST_DEC_2100_A500:
			cpu &= 0xffffffff;
			if (cpu == EV5_CPU || cpu == EV56_CPU)
				vec = &sable_gamma_mv;
			else
				vec = &sable_mv;
			break;
		}
	}
	return vec;
}

void get_sysnames(long type, long variation,
	     char **type_name, char **variation_name)
{
	long member;

	/* Restore real CABRIO and EB66+ family names, ie EB64+ and EB66 */
	if (type < 0)
		type = -type;

	/* If not in the tables, make it UNKNOWN,
	   else set type name to family */
	if (type < N(systype_names)) {
		*type_name = systype_names[type];
	} else if ((type > ST_UNOFFICIAL_BIAS) &&
		   (type - ST_UNOFFICIAL_BIAS) < N(unofficial_names)) {
		*type_name = unofficial_names[type - ST_UNOFFICIAL_BIAS];
	} else {
		*type_name = sys_unknown;
		*variation_name = sys_unknown;
		return;
	}

	/* Set variation to "0"; if variation is zero, done */
	*variation_name = systype_names[0];
	if (variation == 0) {
		return;
	}

	member = (variation >> 10) & 0x3f;	/* member ID is a bit-field */

	switch (type) {		/* select by family */
	default:		/* default to variation "0" for now */
		break;
	case ST_DEC_EB164:
		if (member < N(eb164_indices))
			*variation_name =
			    eb164_names[eb164_indices[member]];
		break;
	case ST_DEC_ALCOR:
		if (member < N(alcor_indices))
			*variation_name =
			    alcor_names[alcor_indices[member]];
		break;
	case ST_DEC_EB64P:
		if (member < N(eb64p_indices))
			*variation_name =
			    eb64p_names[eb64p_indices[member]];
		break;
	case ST_DEC_EB66:
		if (member < N(eb66_indices))
			*variation_name = eb66_names[eb66_indices[member]];
		break;
	case ST_DEC_RAWHIDE:
		if (member < N(rawhide_indices))
			*variation_name =
			    rawhide_names[rawhide_indices[member]];
		break;
	case ST_DEC_TSUNAMI:
		if (member < N(tsunami_indices))
			*variation_name =
			    tsunami_names[tsunami_indices[member]];
		break;
	}
}


struct alpha_machine_vector *get_milovector(void)
{
        struct alpha_machine_vector *vec = NULL;
        char *type_name, *var_name;
	struct percpu_struct *cpu;

        get_sysnames(hwrpb->sys_type, hwrpb->sys_variation,
                     &type_name, &var_name);
        if (*var_name == '0')
                var_name = "";

        if (!vec) {
                cpu =
                    (struct percpu_struct *) ((char *) hwrpb +
                                              hwrpb->processor_offset);
                vec =
                    get_sysvec(hwrpb->sys_type, hwrpb->sys_variation,
                               cpu->type);
        }

        if (!vec) {
		panic("Unsupported system type: %s%s%s (%ld %ld)\n",
                      type_name, (*var_name ? " variation " : ""),
                      var_name, hwrpb->sys_type, hwrpb->sys_variation);
        }

	return vec;
}

