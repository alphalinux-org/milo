/*
 *  generic.c
 *  provides machine vector to all stages of milo loading. 
 *
 * This file is subject to the terms and conditions of the GNU General
 * Public License.  See the file "COPYING" in the main directory of this
 * archive for more details.
 *
 *  Stefan Reinauer, <stepan@suse.de>
 *
 */

#include <asm/system.h>
#include <asm/io.h>
#include <asm/hwrpb.h>
#include <linux/vmalloc.h>
#include "milo.h"

#ifdef MINI_ALPHA_RUFFIAN
extern struct alpha_machine_vector ruffian_mv;
#endif
#ifdef MINI_ALPHA_LX164
extern struct alpha_machine_vector lx164_mv;
#endif


struct alpha_machine_vector alpha_mv;

void init_machvec(void);
void init_machvec(void)
{
#ifdef MINI_ALPHA_RUFFIAN
	alpha_mv=ruffian_mv;
#endif
#ifdef MINI_ALPHA_LX164
	alpha_mv=lx164_mv;
#endif
}


/* **************************************** */

void generic_kill_arch(int mode, char *restart_cmd)
{
#ifdef DEBUG_KERNEL
        printk("generic_kill_arch()\n");
#endif
        halt();
}

