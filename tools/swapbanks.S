	.text

	.globl	swap_banks

	/* $16 - the number of the bank to swap with */

	.align	5	/* cache line */
swap_banks:
	br	2f
1:
	ldq	$1, 0($8)
	sll	$16, 5, $2
	addq	$1, $2, $2
	ldl	$3, 0xA00($1)	/* Source bank configuration register */
	bic	$3, 1, $7
	ldl	$4, 0xA00($2)	/* Dest. bank configuration register */
	br	3f

	.align	5
2:
	nop
	br	$8, 4f
	.quad	0xfffffc0180000000
3:
	bic	$4, 1, $8
	stl	$8, 0xA00($2)
	stl	$7, 0xA00($1)
	br	5f

	.align	5
4:
	br	6f
5:
	mb
	ldl	$5, 0x800($1)	/* Source bank base address register */
	ldl	$6, 0x800($2)	/* Dest. bank base address register */
	stl	$5, 0x800($2)
	stl	$6, 0x800($1)
	mb
	br	7f

	.align	5
6:
	br	1b
7:
	stl	$4, 0xA00($2)
	stl	$3, 0xA00($1)
	mb
	ret	($26)
