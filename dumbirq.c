/*
 * dumbirq.c
 * adds the neccessary dummy symbols to get milo through  
 * the relocate and stub stages. These symbols are needed
 * by most of the sys_* files in $(KSRC)/arch/alpha/kernel/
 *
 * This file is subject to the terms and conditions of the GNU General
 * Public License.  See the file "COPYING" in the main directory of this
 * archive for more details.
 *
 * Stefan Reinauer, <stepan@suse.de>
 *
 */

#include <linux/config.h>
#include <linux/kernel.h>
#include <linux/ptrace.h>
#include <linux/sched.h>
#include <asm/current.h>
#include <asm/io.h>
#include <asm/machvec.h> 
#include <asm/mmu_context.h> 

int alpha_use_srm_setup;

void
enable_irq(unsigned int irq_nr)
{
	printk ("enable_irq\n");

}

void
handle_irq(int irq, int ack, struct pt_regs * regs)
{
	printk ("handle_irq\n");
}

void request_region(unsigned long from, unsigned long num, const char *name)
{
	printk ("request_region\n");

}

void
process_mcheck_info(unsigned long vector, unsigned long la_ptr,
                  struct pt_regs *regs, char *machine,
                  unsigned int debug, unsigned int expected)
{
	printk ("process_mcheck_info\n");

}

/* ---- */

void ev5_flush_tlb_current(struct mm_struct *mm)
{
//        get_new_mmu_context(current, mm);
//        reload_context(current);
}

void
ev5_flush_tlb_other(struct mm_struct *mm)
{
        mm->context = 0;
}

void
ev5_flush_tlb_current_page(struct mm_struct * mm,
                           struct vm_area_struct *vma,
                           unsigned long addr)
{

}

void
ev5_get_mmu_context(struct task_struct *p)
{

}
