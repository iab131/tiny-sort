.text
.globl sort_ad3
sort_ad3:
  mov 0x4(%rdi), %eax
  mov 0x8(%rdi), %ecx
  cmp %eax, %ecx
  mov %eax, %edx
  cmovl %ecx, %edx
  mov (%rdi), %r8d
  cmovg %ecx, %eax
  cmp %r8d, %eax
  mov %r8d, %ecx
  cmovl %eax, %ecx
  cmovle %r8d, %eax
  mov %eax, 0x8(%rdi)
  cmp %ecx, %edx
  cmovle %edx, %r8d
  mov %r8d, (%rdi)
  cmovg %edx, %ecx
  mov %ecx, 0x4(%rdi)
  ret

.globl sort_b3
sort_b3:
  mov 4(%rdi), %edx
  mov 8(%rdi), %r8d
  cmp 8(%rdi), %edx
  cmovl 8(%rdi), %edx
  cmovl 4(%rdi), %r8d
  mov %edx, %ecx
  cmp 0(%rdi), %edx
  cmovg 0(%rdi), %ecx
  cmovl 0(%rdi), %edx
  mov %edx, 8(%rdi)
  cmp 0(%rdi), %r8d
  cmovg %r8d, %ecx
  mov %ecx, 4(%rdi)
  cmovge 0(%rdi), %r8d
  mov %r8d, 0(%rdi)
  ret

.globl sort_a4
sort_a4:
  mov 0(%rdi), %eax
  mov 4(%rdi), %ecx
  mov 8(%rdi), %edx
  mov 12(%rdi), %esi
  cmp %esi, %edx
  cmovg %edx, %r8d
  mov %ecx, %r9d
  cmovle %esi, %r8d
  cmovge %esi, %edx
  cmp %r9d, %eax
  cmovl %eax, %r9d
  cmovg %eax, %ecx
  cmp %edx, %r9d
  cmovne %r9d, %eax
  cmovl %edx, %r9d
  cmovl %eax, %edx
  mov %edx, 0(%rdi)
  mov %r8d, %edx
  cmp %edx, %ecx
  mov %r9d, %esi
  cmovl %ecx, %edx
  cmovl %r8d, %ecx
  mov %ecx, 12(%rdi)
  cmp %edx, %r9d
  cmovge %edx, %r9d
  mov %r9d, 4(%rdi)
  cmovge %esi, %edx
  mov %edx, 8(%rdi)
  ret

.globl sort_ad4
sort_ad4:
  mov 0x8(%rdi), %eax
  mov (%rdi), %ecx
  mov 0x4(%rdi), %edx
  cmp %eax, %ecx
  mov %eax, %r8d
  cmovl %ecx, %r8d
  cmovl %eax, %ecx
  mov 0xc(%rdi), %r9d
  cmp %r9d, %edx
  mov %r9d, %eax
  cmovl %edx, %eax
  cmovl %r9d, %edx
  cmp %eax, %r8d
  mov %eax, %r9d
  cmovl %r8d, %r9d
  cmovge %r8d, %eax
  mov %r9d, (%rdi)
  cmp %edx, %ecx
  mov %edx, %r8d
  cmovl %ecx, %r8d
  cmovge %ecx, %edx
  mov %edx, 0xc(%rdi)
  cmp %r8d, %eax
  mov %r8d, %ecx
  cmovl %eax, %ecx
  cmovge %eax, %r8d
  mov %r8d, 0x8(%rdi)
  mov %ecx, 0x4(%rdi)
  ret

.globl sort_b4
sort_b4:
  mov 4(%rdi), %ecx
  mov 0(%rdi), %eax
  cmp %ecx, %eax
  cmovg 0(%rdi), %ecx
  mov 12(%rdi), %esi
  mov 8(%rdi), %edx
  cmovge 4(%rdi), %eax
  cmp %esi, %edx
  cmovg %edx, %esi
  mov %eax, %r8d
  cmovge 12(%rdi), %edx
  cmp %edx, %eax
  cmovg %edx, %eax
  mov %eax, 0(%rdi)
  cmovge %r8d, %edx
  cmp %esi, %ecx
  mov %ecx, %r8d
  cmovg %esi, %ecx
  cmovge %r8d, %esi
  mov %esi, 12(%rdi)
  mov %ecx, %eax
  cmp %edx, %eax
  cmovle %edx, %ecx
  mov %ecx, 8(%rdi)
  cmovl %eax, %edx
  mov %edx, 4(%rdi)
  ret

.globl sort_a5
sort_a5:
  mov 0(%rdi), %eax
  mov 4(%rdi), %ecx
  mov 8(%rdi), %edx
  mov 12(%rdi), %esi
  mov 16(%rdi), %r8d
  mov %eax, %r10d
  mov %esi, %r9d
  cmp %ecx, %eax
  cmovge %ecx, %eax
  cmovg %r10d, %ecx
  cmp %r8d, %r9d
  cmovge %r8d, %esi
  cmovge %r9d, %r8d
  mov %eax, %r10d
  cmp %r8d, %edx
  mov %r8d, %r9d
  cmovl %edx, %r9d
  cmovg %edx, %r8d
  cmp %esi, %r9d
  cmovge %esi, %edx
  cmovg %r9d, %esi
  cmp %esi, %r10d
  cmovg %esi, %eax
  cmovg %r10d, %esi
  cmp %edx, %r10d
  cmovg %edx, %r10d
  mov %r10d, 0(%rdi)
  cmovle %edx, %eax
  mov %ecx, %r10d
  cmp %r8d, %r10d
  cmovge %r8d, %ecx
  cmovg %r10d, %r8d
  mov %r8d, 16(%rdi)
  cmp %eax, %ecx
  cmovge %eax, %r10d
  mov %r10d, 4(%rdi)
  cmovge %ecx, %edx
  cmp %ecx, %esi
  cmovl %esi, %edx
  mov %edx, 8(%rdi)
  cmovle %ecx, %esi
  mov %esi, 12(%rdi)
  ret

.globl sort_ad5
sort_ad5:
  mov (%rdi), %eax
  mov 0x4(%rdi), %ecx
  cmp %eax, %ecx
  mov %eax, %edx
  cmovl %ecx, %edx
  cmovg %ecx, %eax
  mov 0xc(%rdi), %r8d
  mov 0x10(%rdi), %ecx
  cmp %r8d, %ecx
  mov %r8d, %r9d
  cmovl %ecx, %r9d
  cmovg %ecx, %r8d
  mov 0x8(%rdi), %r10d
  cmp %r10d, %r8d
  mov %r10d, %ecx
  cmovl %r8d, %ecx
  cmovle %r10d, %r8d
  cmp %ecx, %r9d
  cmovle %r9d, %r10d
  cmovg %r9d, %ecx
  cmp %eax, %r8d
  mov %eax, %r9d
  cmovl %r8d, %r9d
  cmovle %eax, %r8d
  cmp %edx, %ecx
  mov %edx, %eax
  cmovl %ecx, %eax
  cmovle %edx, %ecx
  mov %r8d, 0x10(%rdi)
  cmp %eax, %r10d
  cmovle %r10d, %edx
  mov %edx, (%rdi)
  cmovg %r10d, %eax
  cmp %r9d, %ecx
  mov %r9d, %r8d
  cmovl %ecx, %r8d
  cmovle %r9d, %ecx
  mov %ecx, 0xc(%rdi)
  cmp %r8d, %eax
  cmovle %eax, %r9d
  mov %r9d, 0x4(%rdi)
  cmovg %eax, %r8d
  mov %r8d, 0x8(%rdi)
  ret

.globl sort_b5
sort_b5:
  mov 12(%rdi), %esi
  mov %esi, %r8d
  mov 0(%rdi), %eax
  mov 16(%rdi), %r11d
  cmp 16(%rdi), %eax
  mov 8(%rdi), %r9d
  cmovge %r11d, %eax
  mov %eax, %r10d
  cmovg 0(%rdi), %r11d
  cmp 4(%rdi), %r8d
  cmovge 4(%rdi), %esi
  cmovl 4(%rdi), %r8d
  cmp %r8d, %r9d
  cmovge %r8d, %r9d
  mov %esi, %edx
  cmovge 8(%rdi), %r8d
  cmp %edx, %r9d
  cmovg %r9d, %esi
  cmovl 8(%rdi), %edx
  cmp %esi, %eax
  cmovg %esi, %eax
  cmovge %r10d, %esi
  cmp %edx, %r10d
  cmovle %edx, %eax
  cmovg %edx, %r10d
  mov %r10d, 0(%rdi)
  cmp %edx, %r11d
  cmovl %r11d, %eax
  mov %eax, 4(%rdi)
  cmovge %r11d, %edx
  cmp %r8d, %r11d
  cmovl %r8d, %r11d
  mov %r11d, 16(%rdi)
  cmovge %r8d, %edx
  mov %edx, %eax
  cmp %esi, %edx
  cmovge %esi, %eax
  mov %eax, 8(%rdi)
  cmovge %edx, %esi
  mov %esi, 12(%rdi)
  ret

.globl sort_a6
sort_a6:
  push %rbp
  mov 8(%rdi), %eax
  mov 20(%rdi), %esi
  cmp %esi, %eax
  mov 0(%rdi), %r9d
  mov 16(%rdi), %edx
  mov 12(%rdi), %r8d
  cmovge %eax, %r10d
  cmovl %esi, %r10d
  cmovge %esi, %eax
  cmp %r8d, %edx
  cmovl %edx, %r8d
  mov 12(%rdi), %esi
  cmovl %esi, %edx
  cmp %r9d, %edx
  cmovge %r9d, %r11d
  mov 4(%rdi), %ecx
  cmovle %edx, %r11d
  cmovle %r9d, %edx
  cmp %ecx, %r10d
  mov %ecx, %esi
  cmovl %r10d, %ecx
  cmovle %esi, %r10d
  cmp %ecx, %eax
  cmovg %eax, %ecx
  cmovle %eax, %esi
  mov %esi, %ebp
  cmp %r9d, %r8d
  cmovle %r8d, %r9d
  cmovg %r8d, %r11d
  mov %edx, %r8d
  cmp %edx, %r10d
  cmovl %r10d, %r8d
  cmovle %edx, %r10d
  mov %r10d, 20(%rdi)
  cmp %r9d, %esi
  cmovg %r9d, %ebp
  mov %ebp, 0(%rdi)
  cmovl %r9d, %esi
  mov %ecx, %r10d
  cmp %r11d, %ecx
  cmovge %r11d, %r10d
  cmovle %r11d, %ecx
  mov %esi, %edx
  cmp %r10d, %esi
  cmovle %r10d, %esi
  cmovle %edx, %r10d
  mov %r10d, 4(%rdi)
  cmp %r8d, %esi
  cmovg %r8d, %esi
  mov %esi, 8(%rdi)
  cmovle %r8d, %edx
  cmp %edx, %ecx
  cmovle %ecx, %edx
  mov %edx, 12(%rdi)
  cmovge %ecx, %r8d
  mov %r8d, 16(%rdi)
  pop %rbp
  ret

.globl sort_ad6
sort_ad6:
  push %rbx
  mov 0x14(%rdi), %r9d
  mov 0xc(%rdi), %r10d
  mov 0x8(%rdi), %ecx
  mov 0x10(%rdi), %eax
  mov %ecx, %edx
  mov (%rdi), %ebx
  mov 0x14(%rdi), %r8d
  mov (%rdi), %r11d
  cmp %eax, %r8d
  cmovg %eax, %r9d
  cmovl %eax, %r8d
  mov 0x4(%rdi), %eax
  cmp %eax, %edx
  cmovg %eax, %edx
  cmovle %eax, %ecx
  cmp %r11d, %ecx
  cmovle %ecx, %r11d
  mov 0xc(%rdi), %eax
  cmovle %ebx, %ecx
  cmp %r10d, %r8d
  cmovle %r8d, %r10d
  cmovl %eax, %r8d
  cmp %eax, %r9d
  cmovge %r9d, %r10d
  cmovl %r9d, %eax
  cmp %ebx, %edx
  cmovle %edx, %ebx
  cmovge %edx, %r11d
  cmp %ecx, %r8d
  mov %ecx, %edx
  cmovl %r8d, %edx
  cmovle %ecx, %r8d
  mov %ebx, %ecx
  cmp %ecx, %eax
  cmovge %eax, %ebx
  cmovle %eax, %ecx
  mov %ebx, %eax
  cmp %r11d, %r10d
  mov %r8d, 0x14(%rdi)
  mov %r11d, %r8d
  cmovle %r10d, %r8d
  cmovle %r11d, %r10d
  cmp %r8d, %ebx
  cmovl %r8d, %eax
  mov %ecx, (%rdi)
  cmovg %r8d, %ebx
  cmp %edx, %eax
  mov %ebx, 0x4(%rdi)
  mov %edx, %ecx
  cmovg %eax, %ecx
  cmovge %edx, %eax
  cmp %edx, %r10d
  cmovl %r10d, %ecx
  cmovl %edx, %r10d
  mov %ecx, 0xc(%rdi)
  mov %r10d, 0x10(%rdi)
  mov %eax, 0x8(%rdi)
  pop %rbx
  ret

.globl sort_b6
sort_b6:
  push %rbx
  mov 12(%rdi), %r10d
  mov 20(%rdi), %r9d
  mov 0(%rdi), %eax
  mov 4(%rdi), %esi
  cmp %r9d, %eax
  cmovge %r9d, %eax
  mov 16(%rdi), %r8d
  cmovge 0(%rdi), %r9d
  mov 8(%rdi), %edx
  cmp 12(%rdi), %esi
  cmovl %r10d, %esi
  mov %esi, %ebx
  cmovl 4(%rdi), %r10d
  cmp 16(%rdi), %edx
  cmovg 8(%rdi), %r8d
  cmovge 16(%rdi), %edx
  cmp %edx, %r10d
  mov %r10d, %ecx
  cmovge %edx, %ecx
  cmovg %r10d, %edx
  cmp %r8d, %esi
  cmovge %r8d, %esi
  mov %eax, %r11d
  cmovl %r8d, %ebx
  mov %r9d, %r8d
  cmp %esi, %eax
  cmovge %esi, %eax
  cmovge %r11d, %esi
  cmp %r9d, %edx
  cmovg %edx, %r9d
  cmovg %r8d, %edx
  cmp %ecx, %eax
  cmovge %ecx, %r11d
  mov %r11d, 0(%rdi)
  cmovl %ecx, %eax
  cmp %esi, %edx
  mov %edx, %ecx
  cmovge %esi, %edx
  cmovg %ecx, %esi
  cmp %r8d, %ebx
  cmovge %ebx, %r8d
  mov %r8d, 20(%rdi)
  cmovge %r9d, %ebx
  cmp %eax, %ecx
  cmovg %eax, %ecx
  mov %ecx, 4(%rdi)
  cmovl %eax, %edx
  mov %edx, 8(%rdi)
  mov %esi, %r11d
  cmp %esi, %ebx
  cmovge %ebx, %r11d
  mov %r11d, 16(%rdi)
  cmovg %esi, %ebx
  mov %ebx, 12(%rdi)
  pop %rbx
  ret

.globl sort_a7
sort_a7:
  push %rbx
  push %rbp
  mov 0(%rdi), %eax
  mov 4(%rdi), %ecx
  mov 8(%rdi), %edx
  mov 12(%rdi), %esi
  mov 16(%rdi), %r8d
  mov 20(%rdi), %r9d
  mov 24(%rdi), %r10d
  cmp %r10d, %eax
  mov %eax, %ebx
  cmovge %r10d, %ebx
  cmovge %eax, %r10d
  mov %edx, %r11d
  cmp %esi, %r11d
  mov %r8d, %ebp
  cmovge %esi, %edx
  cmovg %r11d, %esi
  cmp %r9d, %ebp
  mov %edx, %eax
  cmovge %r9d, %r8d
  cmovge %ebp, %r9d
  cmp %edx, %ebx
  cmovg %ebx, %edx
  cmovle %ebx, %eax
  cmp %r8d, %ecx
  mov %esi, %r11d
  mov %ecx, %ebp
  cmovg %r8d, %ecx
  cmovg %ebp, %r8d
  cmp %r10d, %esi
  cmovg %r10d, %esi
  cmovge %r11d, %r10d
  cmp %ecx, %eax
  mov %ecx, %r11d
  mov %r8d, %ebp
  cmovg %eax, %ecx
  cmovle %eax, %r11d
  mov %r11d, 0(%rdi)
  cmp %r9d, %edx
  mov %r9d, %r11d
  cmovge %edx, %r9d
  cmovg %r11d, %edx
  cmp %r8d, %esi
  cmovg %esi, %r8d
  mov %edx, %eax
  cmovg %ebp, %esi
  cmp %eax, %ecx
  cmovg %ecx, %eax
  cmovge %edx, %ecx
  cmp %r10d, %r8d
  mov %r9d, %ebx
  cmovg %r10d, %r8d
  cmovle %r10d, %ebp
  mov %eax, %r10d
  cmp %esi, %eax
  cmovle %esi, %r10d
  cmovge %esi, %eax
  cmp %r9d, %r8d
  cmovle %r8d, %ebx
  cmovle %r9d, %r8d
  cmp %eax, %ecx
  mov %ebx, %r11d
  cmovle %ecx, %esi
  mov %esi, 4(%rdi)
  cmovl %eax, %ecx
  mov %ecx, 8(%rdi)
  cmp %r11d, %r10d
  cmovle %r10d, %r11d
  mov %r11d, 12(%rdi)
  cmovle %ebx, %r10d
  mov %r10d, 16(%rdi)
  cmp %ebp, %r9d
  cmovge %ebp, %r8d
  mov %r8d, 20(%rdi)
  cmovle %ebp, %r9d
  mov %r9d, 24(%rdi)
  pop %rbp
  pop %rbx
  ret

.globl sort_ad7
sort_ad7:
  push %rbx
  push %r12
  push %r13
  push %r14
  mov (%rdi), %r12d
  mov 0xc(%rdi), %r9d
  mov 0x10(%rdi), %r8d
  mov 0x14(%rdi), %r10d
  mov 0x18(%rdi), %r11d
  mov 0x8(%rdi), %ecx
  mov %r12d, %ebx
  mov 0x4(%rdi), %edx
  mov %r9d, %eax
  cmp %eax, %r8d
  cmovl %r8d, %r9d
  cmovl %eax, %r8d
  mov 0x4(%rdi), %eax
  cmp %edx, %ecx
  cmovl %ecx, %edx
  cmovle %eax, %ecx
  cmp %r12d, %ecx
  cmovle %ecx, %r12d
  mov 0x14(%rdi), %eax
  cmovle %ebx, %ecx
  mov %ecx, %r13d
  cmp %eax, %r11d
  cmovl %r11d, %eax
  mov %r9d, %ebx
  cmovle %r10d, %r11d
  cmp %ebx, %eax
  cmovl %eax, %ebx
  cmovle %r9d, %eax
  cmp %r8d, %r11d
  mov %r8d, %r10d
  cmovl %r11d, %r10d
  cmovle %r8d, %r11d
  cmp %r13d, %r11d
  mov %r12d, %r8d
  cmovle %r11d, %r13d
  cmovle %ecx, %r11d
  mov %edx, %r9d
  mov %r11d, 0x18(%rdi)
  mov %r13d, %ecx
  cmp %r9d, %eax
  cmovle %eax, %r9d
  cmovl %edx, %eax
  cmp %r8d, %r10d
  cmovl %r10d, %r8d
  cmovl %r12d, %r10d
  cmp %ecx, %eax
  cmovle %eax, %ecx
  cmovle %r13d, %eax
  cmp %r12d, %ebx
  mov %ecx, %edx
  cmovg %ebx, %r8d
  cmovle %ebx, %r12d
  mov %r9d, %r14d
  cmp %r12d, %r9d
  cmovl %r12d, %r14d
  cmovl %r9d, %r12d
  cmp %ecx, %r10d
  cmovl %r10d, %edx
  cmovge %r10d, %ecx
  mov %edx, %r11d
  cmp %r9d, %r8d
  cmovl %r8d, %r14d
  mov %r14d, 0x4(%rdi)
  mov %r12d, (%rdi)
  cmovl %r9d, %r8d
  cmp %edx, %r8d
  cmovl %r8d, %r11d
  cmovge %r8d, %edx
  mov %r11d, 0x8(%rdi)
  cmp %ecx, %eax
  mov %edx, 0xc(%rdi)
  mov %ecx, %r11d
  cmovge %eax, %ecx
  mov %ecx, 0x14(%rdi)
  cmovle %eax, %r11d
  mov %r11d, 0x10(%rdi)
  pop %r14
  pop %r13
  pop %r12
  pop %rbx
  ret

.globl sort_b7
sort_b7:
  push %rbx
  push %rbp
  push %r12
  mov 20(%rdi), %edx
  mov 24(%rdi), %ebx
  mov 8(%rdi), %eax
  mov 20(%rdi), %r10d
  cmp 12(%rdi), %edx
  mov 16(%rdi), %esi
  mov 0(%rdi), %r9d
  cmovge 12(%rdi), %r10d
  cmovl 12(%rdi), %edx
  cmp 4(%rdi), %eax
  cmovl 8(%rdi), %r11d
  cmovl 4(%rdi), %eax
  cmovge 4(%rdi), %r11d
  cmp %r9d, %eax
  cmovge %eax, %r9d
  mov %r10d, %ebp
  cmovge 0(%rdi), %eax
  cmp %esi, %ebx
  cmovg %esi, %ebx
  cmovge 24(%rdi), %esi
  mov %esi, %r8d
  cmp %ebp, %ebx
  cmovl %ebx, %r10d
  mov %eax, %r12d
  cmovle %ebp, %ebx
  cmp %edx, %esi
  cmovle %edx, %r8d
  mov %ebx, %ecx
  mov %r9d, %ebp
  cmovl %esi, %edx
  cmp %r9d, %r8d
  cmovl %r8d, %ebp
  cmovle %r9d, %r8d
  mov %r8d, 24(%rdi)
  cmp %r11d, %ebx
  cmovle %r11d, %ebx
  cmovge %r11d, %ecx
  cmp %r12d, %edx
  cmovg %edx, %eax
  cmovg %r12d, %edx
  mov %ebx, %r9d
  cmp %ebp, %r9d
  cmovle %ebp, %ebx
  cmovg %ebp, %r9d
  cmp %r12d, %r10d
  cmovle %r10d, %r12d
  cmovl %edx, %r10d
  cmp %r12d, %r11d
  cmovge %r12d, %r11d
  mov %r11d, 0(%rdi)
  mov %r9d, %r11d
  cmovge %ecx, %r12d
  cmp %r9d, %eax
  cmovle %eax, %r11d
  cmovge %eax, %r9d
  cmp %r12d, %r10d
  cmovle %r10d, %r12d
  mov %r12d, 4(%rdi)
  mov %r11d, %edx
  cmovge %r10d, %ecx
  cmp %edx, %ecx
  cmovge %ecx, %r11d
  mov %r11d, 12(%rdi)
  cmovle %ecx, %edx
  mov %edx, 8(%rdi)
  cmp %ebx, %eax
  cmovg %ebx, %r9d
  mov %r9d, 16(%rdi)
  cmovge %eax, %ebx
  mov %ebx, 20(%rdi)
  pop %r12
  pop %rbp
  pop %rbx
  ret

.globl sort_a8
sort_a8:
  push %rbx
  push %rbp
  push %r13
  mov 0(%rdi), %r11d
  mov 28(%rdi), %ecx
  cmp %r11d, %ecx
  mov 28(%rdi), %ebx
  mov 8(%rdi), %eax
  mov 4(%rdi), %ebp
  mov 24(%rdi), %edx
  mov 12(%rdi), %r10d
  mov 20(%rdi), %r8d
  cmovle %r11d, %ecx
  cmovl %ebx, %r11d
  cmp %ebp, %r10d
  cmovle %r10d, %ebx
  mov %r8d, %esi
  cmovge %ebp, %ebx
  cmovl %ebp, %r10d
  mov %r11d, %ebp
  mov 16(%rdi), %r9d
  cmp %r9d, %r8d
  cmovl %r9d, %r8d
  cmovg %r9d, %esi
  cmp %ebp, %ebx
  cmovle %ebx, %ebp
  mov %edx, %r9d
  cmovle %r11d, %ebx
  mov %esi, %r11d
  cmp %r9d, %eax
  mov %ebp, %r13d
  cmovle %eax, %r9d
  cmovle %edx, %eax
  cmp %r11d, %r9d
  cmovle %r9d, %r11d
  cmovle %esi, %r9d
  cmp %ecx, %r10d
  cmovle %r10d, %esi
  cmovg %ecx, %esi
  mov %ebx, %edx
  cmovl %ecx, %r10d
  mov %r8d, %ecx
  cmp %esi, %edx
  cmovg %esi, %ebx
  cmovl %esi, %edx
  cmp %ebp, %r11d
  cmovg %r11d, %ebp
  cmovl %r11d, %r13d
  mov %r13d, 0(%rdi)
  cmp %ecx, %eax
  cmovl %eax, %ecx
  cmovl %r8d, %eax
  mov %r9d, %r8d
  cmp %ecx, %r9d
  cmovge %ecx, %r8d
  cmovge %r9d, %ecx
  mov %edx, %esi
  cmp %ebx, %r8d
  cmovle %ebx, %r11d
  cmovle %r8d, %ebx
  cmovl %r11d, %r8d
  mov %ebx, %r13d
  cmp %r10d, %eax
  mov %r10d, %r9d
  cmovle %eax, %r9d
  cmovge %eax, %r10d
  mov %r10d, 28(%rdi)
  cmp %edx, %ecx
  cmovle %ecx, %esi
  cmovge %r9d, %eax
  cmovl %edx, %ecx
  cmp %ebx, %ebp
  cmovl %ebp, %r13d
  mov %r13d, 4(%rdi)
  cmovge %ebp, %ebx
  cmp %r9d, %ecx
  cmovle %ecx, %eax
  cmovle %r9d, %ecx
  mov %ecx, 24(%rdi)
  cmp %esi, %ebp
  cmovl %esi, %ebp
  cmovle %ebx, %esi
  mov %esi, 8(%rdi)
  cmovl %ebp, %ebx
  cmp %r9d, %r8d
  cmovl %r8d, %r9d
  cmovle %eax, %r8d
  mov %r8d, 20(%rdi)
  cmp %r9d, %ebp
  cmovle %r9d, %ebp
  mov %ebp, 16(%rdi)
  cmovle %ebx, %r9d
  mov %r9d, 12(%rdi)
  pop %r13
  pop %rbp
  pop %rbx
  ret

.globl sort_ad8
sort_ad8:
  push %rbx
  push %r12
  push %r13
  push %r14
  mov 0x8(%rdi), %r8d
  mov 0x4(%rdi), %ecx
  mov 0x18(%rdi), %ebx
  mov 0x10(%rdi), %r11d
  mov 0x14(%rdi), %r10d
  mov 0x18(%rdi), %r12d
  mov 0xc(%rdi), %r9d
  mov (%rdi), %edx
  mov %edx, %eax
  cmp %eax, %ecx
  cmovl %ecx, %edx
  cmovle %eax, %ecx
  mov %r8d, %eax
  cmp %r8d, %r9d
  mov %edx, %r13d
  cmovle %r9d, %eax
  cmovl %r8d, %r9d
  cmp %r11d, %r10d
  mov 0x10(%rdi), %r8d
  cmovl %r10d, %r11d
  cmovl %r8d, %r10d
  mov 0x1c(%rdi), %r8d
  cmp %r13d, %eax
  cmovle %eax, %r13d
  mov %r13d, %r14d
  cmovl %edx, %eax
  cmp %ebx, %r8d
  cmovle %r8d, %r12d
  mov %r11d, %edx
  cmovle %ebx, %r8d
  cmp %edx, %r12d
  mov %ecx, %ebx
  cmovl %r12d, %edx
  cmovl %r11d, %r12d
  cmp %ecx, %r9d
  cmovl %r9d, %ebx
  cmovle %ecx, %r9d
  cmp %ebx, %eax
  mov %ebx, %r11d
  cmovge %eax, %ebx
  cmovl %eax, %r11d
  mov %r11d, %eax
  cmp %r13d, %edx
  mov %r10d, %ecx
  cmovl %edx, %r14d
  cmovl %r13d, %edx
  cmp %r10d, %r8d
  cmovle %r8d, %ecx
  cmovle %r10d, %r8d
  cmovl %ecx, %r10d
  cmp %ecx, %r12d
  cmovl %r12d, %r10d
  mov %r14d, (%rdi)
  cmovge %r12d, %ecx
  cmp %r11d, %r10d
  cmovl %r10d, %eax
  cmovle %r11d, %r10d
  mov %r9d, %r12d
  cmp %r9d, %r8d
  cmovl %r8d, %r12d
  cmovl %r9d, %r8d
  mov %ebx, %r11d
  mov %r8d, 0x1c(%rdi)
  cmp %r11d, %ecx
  cmovl %ecx, %r11d
  mov %eax, %r8d
  cmovl %ebx, %ecx
  cmp %r8d, %edx
  cmovg %edx, %eax
  mov %r11d, %ebx
  cmovle %edx, %r8d
  cmp %r12d, %ecx
  mov %r8d, 0x4(%rdi)
  mov %r12d, %r8d
  cmovl %ecx, %r8d
  cmovle %r12d, %ecx
  cmp %r11d, %eax
  cmovle %eax, %ebx
  cmovle %r11d, %eax
  cmp %r12d, %r10d
  mov %ebx, 0x8(%rdi)
  cmovge %r10d, %r8d
  cmovle %r10d, %r12d
  mov %r12d, %ebx
  cmp %r12d, %eax
  mov %ecx, 0x18(%rdi)
  cmovg %eax, %ebx
  mov %ebx, 0x10(%rdi)
  mov %r8d, 0x14(%rdi)
  cmovg %r12d, %eax
  mov %eax, 0xc(%rdi)
  pop %r14
  pop %r13
  pop %r12
  pop %rbx
  ret

.globl sort_b8
sort_b8:
  push %rbx
  push %rbp
  push %r12
  mov 0(%rdi), %r11d
  mov 4(%rdi), %ecx
  mov 8(%rdi), %ebx
  cmp %r11d, %ecx
  mov 12(%rdi), %r10d
  cmovle %ecx, %r11d
  cmovl 0(%rdi), %ecx
  mov %r11d, %ebp
  cmp 8(%rdi), %r10d
  mov 20(%rdi), %r8d
  mov 24(%rdi), %r9d
  cmovl 12(%rdi), %ebx
  mov 16(%rdi), %esi
  cmovle 8(%rdi), %r10d
  mov 28(%rdi), %eax
  cmp %esi, %r8d
  cmovle 16(%rdi), %r8d
  cmovl 20(%rdi), %esi
  mov %ecx, %edx
  cmp %ebp, %ebx
  cmovl %ebx, %ebp
  cmovl %r11d, %ebx
  cmp 24(%rdi), %eax
  cmovle %eax, %r9d
  cmovl 24(%rdi), %eax
  cmp %esi, %r9d
  cmovne %esi, %r11d
  cmovle %r9d, %r11d
  cmovle %esi, %r9d
  cmp %ecx, %r10d
  cmovle %r10d, %edx
  mov %edx, %esi
  cmovle %ecx, %r10d
  cmp %edx, %ebx
  mov %ebp, %r12d
  cmovg %ebx, %edx
  cmovl %ebx, %esi
  mov %r8d, %ecx
  cmp %ebp, %r11d
  cmovle %r11d, %r12d
  mov %r12d, 0(%rdi)
  cmovg %r11d, %ebp
  mov %ebp, %r11d
  cmp %r8d, %eax
  cmovl %eax, %ecx
  cmovle %r8d, %eax
  mov %esi, %ebx
  mov %r9d, %r8d
  cmp %ecx, %r8d
  cmovg %ecx, %r8d
  cmovge %r9d, %ecx
  cmp %esi, %r8d
  cmovle %r8d, %ebx
  mov %r10d, %r9d
  cmovle %esi, %r8d
  cmp %r10d, %eax
  mov %edx, %esi
  cmovge %eax, %r10d
  mov %r10d, 28(%rdi)
  cmovg %r9d, %eax
  cmp %edx, %ecx
  cmovle %ecx, %esi
  cmovle %edx, %ecx
  cmp %ebx, %r11d
  cmovge %ebx, %ebp
  mov %ebp, 4(%rdi)
  mov %eax, %r9d
  cmovge %r11d, %ebx
  cmp %r9d, %ecx
  cmovl %ecx, %eax
  cmovl %r9d, %ecx
  mov %ecx, 24(%rdi)
  cmp %esi, %r11d
  cmovg %esi, %ebx
  mov %ebx, 8(%rdi)
  cmovg %r11d, %esi
  cmp %r9d, %r8d
  cmovl %r8d, %r9d
  cmovg %r8d, %eax
  mov %eax, 20(%rdi)
  cmp %esi, %r9d
  cmovl %esi, %edx
  cmovge %r9d, %edx
  mov %edx, 16(%rdi)
  cmovge %esi, %r9d
  mov %r9d, 12(%rdi)
  pop %r12
  pop %rbp
  pop %rbx
  ret

.section .note.GNU-stack,"",@progbits
