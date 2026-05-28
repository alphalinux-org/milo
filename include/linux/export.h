/* SPDX-License-Identifier: GPL-2.0 */
#ifndef _LINUX_EXPORT_H
#define _LINUX_EXPORT_H

#ifdef __ASSEMBLY__
/* In assembly files, EXPORT_SYMBOL marks the stack non-executable. */
#define EXPORT_SYMBOL(sym)	.section .note.GNU-stack,"",@progbits
#define EXPORT_SYMBOL_GPL(sym)	.section .note.GNU-stack,"",@progbits
#else
#define EXPORT_SYMBOL(sym)
#define EXPORT_SYMBOL_GPL(sym)
#endif

#endif /* _LINUX_EXPORT_H */
