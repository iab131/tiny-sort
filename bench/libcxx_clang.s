# Generated from libcxx_sorts.c by: clang -target x86_64-linux-gnu -O2 -fno-addrsig -S -DLC(x)=lcc_##x libcxx_sorts.c -o libcxx_clang.s
	.file	"libcxx_sorts.c"
	.text
	.globl	lcc_sort3                       # -- Begin function lcc_sort3
	.p2align	4
	.type	lcc_sort3,@function
lcc_sort3:                              # @lcc_sort3
	.cfi_startproc
# %bb.0:
	movl	(%rdi), %ecx
	movl	4(%rdi), %esi
	movl	8(%rdi), %edx
	cmpl	%edx, %esi
	movl	%edx, %eax
	cmovll	%esi, %eax
	cmovgl	%esi, %edx
	cmpl	%ecx, %edx
	movl	%ecx, %esi
	cmovgl	%edx, %esi
	movl	%esi, 8(%rdi)
	cmpl	%eax, %ecx
	jl	.LBB0_2
# %bb.1:
	cmpl	%ecx, %edx
	cmovll	%edx, %ecx
	movl	%eax, (%rdi)
	movl	%ecx, %eax
.LBB0_2:
	movl	%eax, 4(%rdi)
	retq
.Lfunc_end0:
	.size	lcc_sort3, .Lfunc_end0-lcc_sort3
	.cfi_endproc
                                        # -- End function
	.globl	lcc_sort4                       # -- Begin function lcc_sort4
	.p2align	4
	.type	lcc_sort4,@function
lcc_sort4:                              # @lcc_sort4
	.cfi_startproc
# %bb.0:
	movl	8(%rdi), %eax
	movl	(%rdi), %ecx
	cmpl	%eax, %ecx
	movl	%eax, %edx
	cmovll	%ecx, %edx
	movl	4(%rdi), %esi
	cmovgl	%ecx, %eax
	movl	12(%rdi), %ecx
	cmpl	%ecx, %esi
	movl	%ecx, %r8d
	cmovll	%esi, %r8d
	cmovgl	%esi, %ecx
	cmpl	%r8d, %edx
	movl	%r8d, %esi
	cmovll	%edx, %esi
	cmovgl	%edx, %r8d
	cmpl	%ecx, %eax
	movl	%ecx, %edx
	cmovll	%eax, %edx
	movl	%esi, (%rdi)
	cmovgl	%eax, %ecx
	movl	%ecx, 12(%rdi)
	cmpl	%edx, %r8d
	movl	%edx, %eax
	cmovll	%r8d, %eax
	cmovgl	%r8d, %edx
	movl	%edx, 8(%rdi)
	movl	%eax, 4(%rdi)
	retq
.Lfunc_end1:
	.size	lcc_sort4, .Lfunc_end1-lcc_sort4
	.cfi_endproc
                                        # -- End function
	.globl	lcc_sort5                       # -- Begin function lcc_sort5
	.p2align	4
	.type	lcc_sort5,@function
lcc_sort5:                              # @lcc_sort5
	.cfi_startproc
# %bb.0:
	pushq	%rbx
	.cfi_def_cfa_offset 16
	.cfi_offset %rbx, -16
	movl	(%rdi), %eax
	movl	4(%rdi), %r8d
	cmpl	%r8d, %eax
	movl	%r8d, %ecx
	cmovll	%eax, %ecx
	cmovgl	%eax, %r8d
	leaq	4(%rdi), %r10
	movl	%r8d, 4(%rdi)
	movl	%ecx, (%rdi)
	leaq	12(%rdi), %rsi
	movl	12(%rdi), %edx
	movl	16(%rdi), %eax
	cmpl	%eax, %edx
	movl	%eax, %r11d
	cmovll	%edx, %r11d
	cmovgl	%edx, %eax
	leaq	16(%rdi), %rbx
	movl	8(%rdi), %r9d
	cmpl	%r9d, %eax
	movl	%r9d, %edx
	cmovgl	%eax, %edx
	cmovgel	%r9d, %eax
	movl	%edx, 16(%rdi)
	cmpl	%r11d, %r9d
	cmovgel	%r11d, %r9d
	cmovll	%r11d, %eax
	movl	%eax, 12(%rdi)
	cmpl	%edx, %r8d
	cmovll	%r8d, %edx
	cmovgeq	%r10, %rbx
	movl	(%rbx), %r8d
	cmpl	%ecx, %eax
	cmovgel	%ecx, %eax
	movl	%r8d, 16(%rdi)
	cmovlq	%rdi, %rsi
	cmpl	%r9d, %eax
	cmovgel	%r9d, %ecx
	cmovlel	%r9d, %eax
	movl	(%rsi), %esi
	movl	%ecx, (%rdi)
	cmpl	%edx, %esi
	movl	%edx, %ecx
	cmovll	%esi, %ecx
	cmovlel	%edx, %esi
	movl	%esi, 12(%rdi)
	cmpl	%eax, %ecx
	cmovgel	%eax, %edx
	cmovlel	%eax, %ecx
	movl	%edx, 4(%rdi)
	movl	%ecx, 8(%rdi)
	popq	%rbx
	.cfi_def_cfa_offset 8
	retq
.Lfunc_end2:
	.size	lcc_sort5, .Lfunc_end2-lcc_sort5
	.cfi_endproc
                                        # -- End function
	.ident	"Apple clang version 21.0.0 (clang-2100.5.3.3)"
	.section	".note.GNU-stack","",@progbits
