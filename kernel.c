/* kernel.c
 *
 * This File contains lots of minimal or dummy kernel functions
 * needed to handle kernel drivers of v2.2+
 *
 * This file is subject to the terms and conditions of the GNU General
 * Public License.  See the file "COPYING" in the main directory of this
 * archive for more details.
 *
 * Stefan Reinauer, <stepan@suse.de>
 */

#include <linux/config.h>
#include <linux/kernel.h>
#include <linux/types.h>
#include <linux/kdev_t.h>
#include <linux/console.h>
#include <linux/sched.h>
#include <linux/mm.h>
#include <linux/errno.h>

#include <linux/malloc.h>
#include <linux/init.h>
#include <linux/unistd.h>
#include <linux/utsname.h>
#include <linux/smp_lock.h>
#include <linux/module.h>
#include <linux/vmalloc.h>

#include <asm/types.h>
#include <asm/pgtable.h>
#include <asm/mmu_context.h>
#include <asm/uaccess.h>
#include <asm/ucontext.h>

#include <linux/smp_lock.h>
#include "milo.h"

#define PIDHASH_SZ (NR_TASKS >> 2)

/*****************************************************
 *     Data structures                               *
 *****************************************************/

struct poll_table_entry {
	struct file *filp;
	struct wait_queue wait;
	struct wait_queue **wait_address;
};

typedef struct poll_table_struct {
	struct poll_table_struct *next;
	unsigned int nr;
	struct poll_table_entry *entry;
} poll_table;

struct sigframe {
	struct sigcontext sc;
	unsigned long extramask[_NSIG_WORDS - 1];
	unsigned int retcode[3];
};

struct rt_sigframe {
	struct siginfo info;
	struct ucontext uc;
	unsigned int retcode[3];
};

struct task_struct *pidhash[PIDHASH_SZ];
unsigned long event;

struct unaligned_stat {
	unsigned long count, va, pc;
} unaligned[2];

/*****************************************************
 *     Shutdown functions                            *
 *****************************************************/

void machine_halt(void)
{
#ifdef DEBUG_KERNEL
	printk("Milo halted.\n");
#endif
	halt();
}

void machine_power_off(void)
{
#ifdef DEBUG_KERNEL
	printk("Got power off signal. Milo halted.\n");
#endif
	halt();
}
void machine_restart(char *cmd)
{
#ifdef DEBUG_KERNEL
	printk("Got restart signal. Milo halted.\n");
#endif
//      alpha_mv.kill_arch(LINUX_REBOOT_CMD_RESTART, restart_cmd);
	halt();
}

void do_exit(long code)
{
#ifdef DEBUG_KERNEL
	printk("Uh oh.. Exiting.\n");
#endif
	halt();
}

asmlinkage int sys_exit(int error_code)
{
	do_exit((error_code & 0xff) << 8);
}

#if 0
void generic_kill_arch(int mode, char *restart_cmd)
{
#ifdef DEBUG_KERNEL
	printk("generic_kill_arch()\n");
#endif
	halt();
}
#endif

/*****************************************************
 *     Output fucntions                              *
 *****************************************************/

void show_regs(struct pt_regs *regs)
{
	printk("\nps: %04lx pc: [<%016lx>]\n", regs->ps, regs->pc);
	printk("rp: [<%016lx>] sp: %p\n", regs->r26, regs + 1);
	printk(" r0: %016lx  r1: %016lx  r2: %016lx  r3: %016lx\n",
	       regs->r0, regs->r1, regs->r2, regs->r3);
	printk(" r4: %016lx  r5: %016lx  r6: %016lx  r7: %016lx\n",
	       regs->r4, regs->r5, regs->r6, regs->r7);
	printk(" r8: %016lx r16: %016lx r17: %016lx r18: %016lx\n",
	       regs->r8, regs->r16, regs->r17, regs->r18);
	printk("r19: %016lx r20: %016lx r21: %016lx r22: %016lx\n",
	       regs->r19, regs->r20, regs->r21, regs->r22);
	printk("r23: %016lx r24: %016lx r25: %016lx r26: %016lx\n",
	       regs->r23, regs->r24, regs->r25, regs->r26);
	printk("r27: %016lx r28: %016lx r29: %016lx hae: %016lx\n",
	       regs->r27, regs->r28, regs->gp, regs->hae);
}

void show_mem(void)
{
#ifdef DEBUG_KERNEL
	printk("show_mem(): Not yet implemented.\n");
#endif
}

void show_state(void)
{
#ifdef DEBUG_KERNEL
	printk("show_state()\n");
#endif
}

/*****************************************************
 *     Console dummy functions                       *
 *****************************************************/

struct console *console_drivers = NULL;

void register_console(struct console *console)
{
#ifdef DEBUG_KERNEL
	printk("register_console()\n");
#endif
}

int unregister_console(struct console *console)
{
#ifdef DEBUG_KERNEL
	printk("unregister_console()\n");
#endif
	return 0;
}

/*****************************************************
 *     Memory management dummy functions             *
 *****************************************************/

int kill_pg(pid_t pgrp, int sig, int priv)
{
#ifdef DEBUG_KERNEL
	printk("kill_pg()\n");
#endif
	return 0;
}

void exit_mm(struct task_struct *tsk)
{
#ifdef DEBUG_KERNEL
	printk("exit_mm()\n");
#endif
}

/*****************************************************
 *     process handling                              *
 *****************************************************/

int do_execve(char *filename, char **argv, char **envp,
	      struct pt_regs *regs)
{
#ifdef DEBUG_KERNEL
	printk("do_execve()\n");
#endif
	return -E2BIG;
}

int alpha_clone(unsigned long clone_flags, unsigned long usp,
		struct switch_stack *swstack)
{
	if (!usp)
		usp = rdusp();
	return do_fork(clone_flags, usp, (struct pt_regs *) (swstack + 1));
}

int do_fork(unsigned long clone_flags, unsigned long usp,
	    struct pt_regs *regs)
{
#ifdef DEBUG_KERNEL
	printk("do_fork()\n");
#endif
	return -ENOMEM;
}

int kill_proc(pid_t pid, int sig, int priv)
{
#ifdef DEBUG_KERNEL
	printk("kill_proc()\n");
#endif
	return 0;
}

int in_group_p(gid_t grp) /* stolen from kernel/sys.c */
{
	printk("is_orphaned_pgrp()\n");
	return 0;
}

int is_orphaned_pgrp(int pgrp)
{
#ifdef DEBUG_KERNEL
	printk("is_orphaned_pgrp()\n");
#endif
	return 0;
}

int session_of_pgrp(int pgrp)
{
#ifdef DEBUG_KERNEL
	printk("session_of_pgrp()\n");
#endif
	return -1;
}

int send_sig(int sig, struct task_struct *p, int priv)
{
#ifdef DEBUG_KERNEL
	printk("send_sig()\n");
#endif
	return send_sig_info(sig, (void *) (long) (priv != 0), p);
}

int send_sig_info(int sig, struct siginfo *info, struct task_struct *t)
{
#ifdef DEBUG_KERNEL
	printk("send_sig_info()\n");
#endif
	return 0;
}

asmlinkage int
do_signal(sigset_t * oldset, struct pt_regs *regs, struct switch_stack *sw,
	  unsigned long r0, unsigned long r19)
{
#ifdef DEBUG_KERNEL
	printk("do_signal();\n");
#endif
	return 0;
}

/*****************************************************
 *     Other stuff                                   *
 *****************************************************/

void __pollwait(struct file *filp, struct wait_queue **wait_address,
		poll_table * p)
{
#ifdef DEBUG_KERNEL
	printk("__pollwait()\n");
#endif
}

int __down_interruptible(struct semaphore *sem)
{
#ifdef DEBUG_KERNEL
	printk(" __down_interruptible()\n");
#endif
	return 0;
}

#if 1
struct file *inuse_filps = NULL;

void fput(struct file *file)
{
	printk("fput called\n");
}
#endif
void __fput(struct file *filp)
{
	struct dentry *dentry = filp->f_dentry;
	struct inode *inode = dentry->d_inode;

	if (filp->f_op && filp->f_op->release)
		filp->f_op->release(inode, filp);
	filp->f_dentry = NULL;
	if (filp->f_mode & FMODE_WRITE)
		put_write_access(inode);
	dput(dentry);
}

int do_truncate(struct dentry *dentry, unsigned long length)
{
#ifdef DEBUG_KERNEL
	printk("do_truncate()\n");
#endif
	return 0;
}

void truncate_inode_pages(struct inode *inode, unsigned long start)
{
#ifdef DEBUG_KERNEL
	printk("truncate_inode_pages()\n");
#endif
}

void free_uid(struct task_struct *p)
{
#ifdef DEBUG_KERNEL
	printk("free_uid();\n");
#endif
}

int alloc_uid(struct task_struct *p)
{
#ifdef DEBUG_KERNEL
	printk("alloc_uid()\n");
#endif
	return 0;
}

asmlinkage int sys_close(unsigned int fd)
{
#ifdef DEBUG_KERNEL
	printk("sys_close();\n");
#endif
	return -EBADF;
}

int sock_fcntl(struct file *filp, unsigned int cmd, unsigned long arg)
{
#ifdef DEBUG_KERNEL
	printk("sock_fcntl();\n");
#endif
	return (-EINVAL);
}


/* ******************************************************************** */

/* Page faults should be easy since we use 1-to-1 virt2phys mapping */

asmlinkage void
do_page_fault(unsigned long address, unsigned long mmcsr,
	      long cause, struct pt_regs *regs)
{
#ifdef DEBUG_KERNEL
#if 0
	printk("Unable to handle kernel paging request at "
	       "virtual address %016lx\n", address);
#endif
#endif
}

asmlinkage void
do_entArith(unsigned long summary, unsigned long write_mask,
	    unsigned long a2, unsigned long a3, unsigned long a4,
	    unsigned long a5, struct pt_regs regs)
{
#ifdef DEBUG_KERNEL
	printk
	    ("Oops: You are lucky, got an arithmetic exception in Milo.\n");
#endif
}

asmlinkage void
do_entIF(unsigned long type, unsigned long a1,
	 unsigned long a2, unsigned long a3, unsigned long a4,
	 unsigned long a5, struct pt_regs regs)
{
#ifdef DEBUG_KERNEL
	printk("Oops: You are lucky, got an instruction fault.\n");
#endif
}

#if 1

/*
 * Event timer code
 */
#define TVN_BITS 6
#define TVR_BITS 8
#define TVN_SIZE (1 << TVN_BITS)
#define TVR_SIZE (1 << TVR_BITS)
#define TVN_MASK (TVN_SIZE - 1)
#define TVR_MASK (TVR_SIZE - 1)

struct timer_vec {
        int index;
        struct timer_list *vec[TVN_SIZE];
};

struct timer_vec_root {
        int index;
        struct timer_list *vec[TVR_SIZE];
};

static struct timer_vec tv5 = { 0 };
static struct timer_vec tv4 = { 0 };
static struct timer_vec tv3 = { 0 };
static struct timer_vec tv2 = { 0 };
static struct timer_vec_root tv1 = { 0 };
 

static unsigned long timer_jiffies = 0;

static inline void insert_timer(struct timer_list *timer,
                                struct timer_list **vec, int idx)
{
        if ((timer->next = vec[idx]))
                vec[idx]->prev = timer;
        vec[idx] = timer;
        timer->prev = (struct timer_list *)&vec[idx];
}

static inline void internal_add_timer(struct timer_list *timer)
{
        /*
         * must be cli-ed when calling this
         */
        unsigned long expires = timer->expires;
        unsigned long idx = expires - timer_jiffies;

        if (idx < TVR_SIZE) {
                int i = expires & TVR_MASK;
                insert_timer(timer, tv1.vec, i);
        } else if (idx < 1 << (TVR_BITS + TVN_BITS)) {
                int i = (expires >> TVR_BITS) & TVN_MASK;
                insert_timer(timer, tv2.vec, i);
        } else if (idx < 1 << (TVR_BITS + 2 * TVN_BITS)) {
                int i = (expires >> (TVR_BITS + TVN_BITS)) & TVN_MASK;
                insert_timer(timer, tv3.vec, i);
        } else if (idx < 1 << (TVR_BITS + 3 * TVN_BITS)) {
                int i = (expires >> (TVR_BITS + 2 * TVN_BITS)) & TVN_MASK;
                insert_timer(timer, tv4.vec, i);
        } else if ((signed long) idx < 0) {
                /* can happen if you add a timer with expires == jiffies,
                 * or you set a timer to go off in the past
                 */
                insert_timer(timer, tv1.vec, tv1.index);
        } else if (idx <= 0xffffffffUL) {
                int i = (expires >> (TVR_BITS + 3 * TVN_BITS)) & TVN_MASK;
                insert_timer(timer, tv5.vec, i);
        } else {
                /* Can only get here on architectures with 64-bit jiffies */
                timer->next = timer->prev = timer;
        }
}

static inline int detach_timer(struct timer_list *timer)
{
        struct timer_list *prev = timer->prev;
        if (prev) {
                struct timer_list *next = timer->next;
                prev->next = next;
                if (next)
                        next->prev = prev;
                return 1;
        }
        return 0;
}

void mod_timer(struct timer_list *timer, unsigned long expires)
{
        unsigned long flags;

        spin_lock_irqsave(&timerlist_lock, flags);
        timer->expires = expires;
        detach_timer(timer);
        internal_add_timer(timer);
        spin_unlock_irqrestore(&timerlist_lock, flags);
}
#endif
void es1888_init(void)
{
}

struct new_utsname system_utsname;

#ifdef CONFIG_ALPHA_GENERIC
int alpha_using_srm=0, alpha_use_srm_setup=0;
#endif
