/*
 *  milo/proc.c based on linux/fs/proc/array.c
 *
 *  This file is subject to the terms and conditions of the GNU General
 *  Public License.  See the file "COPYING" in the main directory of this
 *  archive for more details.
 *
 *  Stefan Reinauer, <stepan@suse.de>
 *
 *  Copyright (C) 1992  by Linus Torvalds
 *  based on ideas by Darren Senn
 */

#include <linux/proc_fs.h>
#include "milo.h"

#define proc_dummy_operations proc_array_inode_operations 

struct inode_operations proc_array_inode_operations = {
	NULL,			/* default base directory file-ops */
	NULL,			/* create */
	NULL,			/* lookup */
	NULL,			/* link */
	NULL,			/* unlink */
	NULL,			/* symlink */
	NULL,			/* mkdir */
	NULL,			/* rmdir */
	NULL,			/* mknod */
	NULL,			/* rename */
	NULL,			/* readlink */
	NULL,			/* follow_link */
	NULL,			/* readpage */
	NULL,			/* writepage */
	NULL,			/* bmap */
	NULL,			/* truncate */
	NULL			/* permission */
};

/*
 * This is the root "inode" in the /proc tree..
 */

struct proc_dir_entry proc_root = {
	PROC_ROOT_INO, 5, "/proc",
	S_IFDIR | S_IRUGO | S_IXUGO, 2, 0, 0,
	0, &proc_dummy_operations,
	NULL, NULL,
	NULL,
	&proc_root, NULL
};

struct proc_dir_entry *proc_bus;

/* dummies for fs/proc/proc_tty.c */

void proc_tty_register_driver(struct tty_driver *driver)
{
#ifdef DEBUG_PROC
	printk ("Warning: proc_tty_register_driver() called.\n");
#endif
}

void proc_tty_unregister_driver(struct tty_driver *driver)
{
#ifdef DEBUG_PROC
	printk ("Warning: proc_tty_unregister_driver() called.\n");
#endif
}

/* Dummies for fs/proc/generic.c */

void remove_proc_entry(const char *name, struct proc_dir_entry *parent)
{
#ifdef DEBUG_PROC
	printk ("Warning: remove_proc_entry() called.\n");
#endif
}

struct proc_dir_entry *create_proc_entry(const char *name, mode_t mode,
                                         struct proc_dir_entry *parent)
{
#ifdef DEBUG_PROC
	printk ("Warning: create_proc_entry() called\n");
#endif
	return NULL;
}

/* other dummies */

int proc_register(struct proc_dir_entry *driver, struct proc_dir_entry *x)
{
	return 0;
}

int proc_unregister(struct proc_dir_entry *driver, int x)
{
	return 0;
}

struct inode_operations proc_scsi_inode_operations;
struct proc_dir_entry *proc_scsi;

