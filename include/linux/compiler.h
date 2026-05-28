/* SPDX-License-Identifier: GPL-2.0 */
#ifndef __LINUX_COMPILER_H
#define __LINUX_COMPILER_H

#define noinline		__attribute__((noinline))
#define __visible
#define __user
#define __kernel
#define __force
#define __cold			__attribute__((cold))
#define __init
#define __initdata
#define __exit
#define __exitdata
#define __pure			__attribute__((pure))
#define __aligned(x)		__attribute__((aligned(x)))

#endif /* __LINUX_COMPILER_H */
