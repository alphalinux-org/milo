/*
 *  milo/generic.c, provides machine vector to all stages of milo loading. 
 *
 *  Stefan Reinauer, <stepan@suse.de>
 *
 */

#include <asm/system.h>
#include <asm/io.h>
#include <asm/hwrpb.h>

//#include <linux/vmalloc.h>
extern struct alpha_machine_vector ruffian_mv;
struct alpha_machine_vector alpha_mv;
