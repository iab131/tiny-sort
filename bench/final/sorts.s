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

.globl sort_p10155_3
sort_p10155_3:
  mov 0(%rdi), %ecx
  mov %ecx, %r8d
  mov 8(%rdi), %eax
  cmovle %eax, %edx
  mov 4(%rdi), %r9d
  cmp %eax, %r9d
  cmovle 4(%rdi), %eax
  cmovl 8(%rdi), %r9d
  cmp %r9d, %r8d
  cmovle %r9d, %ecx
  mov %ecx, 8(%rdi)
  cmovle 0(%rdi), %r9d
  cmp %eax, %r8d
  cmovle %eax, %r9d
  mov %r9d, 4(%rdi)
  cmovge %eax, %r8d
  mov %r8d, 0(%rdi)
  ret

.globl sort_p5623_3
sort_p5623_3:
  mov 4(%rdi), %r8d
  mov 8(%rdi), %edx
  cmp 4(%rdi), %edx
  cmovle 4(%rdi), %edx
  cmovle 8(%rdi), %r8d
  mov 0(%rdi), %r9d
  cmp 0(%rdi), %edx
  mov %r9d, %esi
  mov %r8d, %eax
  cmp %r8d, %esi
  cmovg %r8d, %r9d
  mov %r9d, 0(%rdi)
  cmovge %esi, %r8d
  cmp %edx, %esi
  cmovl %edx, %esi
  mov %esi, 8(%rdi)
  cmovle %r8d, %edx
  mov %edx, 4(%rdi)
  ret

.globl sort_p9890_3
sort_p9890_3:
  mov 8(%rdi), %r9d
  mov 4(%rdi), %ecx
  cmp %r9d, %ecx
  cmovle 4(%rdi), %r9d
  mov 8(%rdi), %eax
  cmovg %ecx, %eax
  mov %eax, %r8d
  mov 0(%rdi), %ecx
  mov %ecx, %esi
  cmp %ecx, %r9d
  cmovle %r9d, %ecx
  cmovl %esi, %r9d
  cmp %eax, %r9d
  cmovge %eax, %r9d
  mov %r9d, 4(%rdi)
  cmovg 0(%rdi), %eax
  mov %ecx, 0(%rdi)
  mov %eax, 8(%rdi)
  ret

.globl sort_q4791_3
sort_q4791_3:
  mov 4(%rdi), %r10d
  mov 8(%rdi), %ecx
  cmp %ecx, %r10d
  cmovge 4(%rdi), %ecx
  cmovg 8(%rdi), %r10d
  mov 0(%rdi), %eax
  mov 0(%rdi), %r9d
  cmp %ecx, %eax
  cmovg %ecx, %eax
  cmovge %r9d, %ecx
  mov %ecx, 8(%rdi)
  cmp %r10d, %r9d
  cmovl %r10d, %eax
  mov %eax, 4(%rdi)
  cmovg %r10d, %r9d
  mov %r9d, 0(%rdi)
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

.globl sort_p6117_4
sort_p6117_4:
  mov 0(%rdi), %r8d
  mov 0(%rdi), %r10d
  cmp 12(%rdi), %r8d
  mov 4(%rdi), %edx
  cmovg 12(%rdi), %r10d
  mov %r10d, %r9d
  mov 8(%rdi), %esi
  cmovl 12(%rdi), %r8d
  cmp %edx, %esi
  cmovle %edx, %esi
  cmovl 8(%rdi), %edx
  cmp %edx, %r9d
  mov %r8d, %ecx
  cmovl %edx, %r9d
  cmovl %r10d, %edx
  cmp %ecx, %esi
  cmovle %esi, %ecx
  cmovl %r8d, %esi
  mov %esi, 12(%rdi)
  cmp %ecx, %r9d
  mov %ecx, %eax
  cmovl %r9d, %eax
  mov %eax, 4(%rdi)
  cmovg %r9d, %ecx
  mov %ecx, 8(%rdi)
  cmp 0(%rdi), %esi
  mov %edx, 0(%rdi)
  ret

.globl sort_p8973_4
sort_p8973_4:
  mov 12(%rdi), %r10d
  mov 8(%rdi), %edx
  mov 0(%rdi), %eax
  mov %eax, %r9d
  cmp %r10d, %edx
  cmovg %edx, %r10d
  cmovge 12(%rdi), %edx
  cmp %esi, %r10d
  cmp 4(%rdi), %eax
  mov %edx, %ecx
  cmovge 4(%rdi), %r9d
  cmovl 4(%rdi), %eax
  cmp %ecx, %r9d
  cmovl %r9d, %ecx
  mov %ecx, 0(%rdi)
  cmovl %edx, %r9d
  cmp %r10d, %eax
  mov 4(%rdi), %esi
  mov %r10d, %esi
  cmovg %eax, %r10d
  mov %r10d, 12(%rdi)
  cmovg %esi, %eax
  mov %r9d, %ecx
  mov 4(%rdi), %r10d
  cmp %r9d, %eax
  cmovge %eax, %r9d
  mov %r9d, 8(%rdi)
  cmovg %ecx, %eax
  mov %eax, 4(%rdi)
  ret

.globl sort_q4867_4
sort_q4867_4:
  mov 0(%rdi), %eax
  mov 0(%rdi), %r8d
  mov 8(%rdi), %edx
  cmp 4(%rdi), %eax
  mov 12(%rdi), %r11d
  cmovle 4(%rdi), %r8d
  cmovg 4(%rdi), %eax
  cmp 12(%rdi), %edx
  cmovge 12(%rdi), %edx
  cmovg 8(%rdi), %r11d
  mov %edx, %ecx
  cmp %edx, %eax
  cmovg %eax, %edx
  cmovg %ecx, %eax
  mov %edx, %r9d
  cmp %r11d, %r8d
  mov %r11d, %esi
  cmovle %r8d, %esi
  cmovle %r11d, %r8d
  mov %r8d, 12(%rdi)
  cmp %esi, %r9d
  mov 0(%rdi), %r10d
  mov %eax, 0(%rdi)
  cmovle %esi, %edx
  mov %edx, 8(%rdi)
  cmovle %r9d, %esi
  mov %esi, 4(%rdi)
  ret

.globl sort_q5034_4
sort_q5034_4:
  mov 12(%rdi), %esi
  mov 0(%rdi), %r8d
  cmp 4(%rdi), %r8d
  mov 8(%rdi), %edx
  mov 0(%rdi), %eax
  cmovle 4(%rdi), %r8d
  cmovge 4(%rdi), %eax
  cmp %esi, %edx
  cmovge %esi, %edx
  cmovge 8(%rdi), %esi
  mov %edx, %r9d
  cmp %r9d, %eax
  mov %r8d, %ecx
  cmovge %eax, %edx
  mov %edx, %r11d
  cmovl %eax, %r9d
  cmp %esi, %r8d
  cmovg %esi, %ecx
  cmovg %r8d, %esi
  mov %esi, 12(%rdi)
  cmp %edx, %ecx
  mov 0(%rdi), %r10d
  mov %r9d, 0(%rdi)
  cmovl %ecx, %r11d
  mov %r11d, 4(%rdi)
  cmovl %edx, %ecx
  mov %ecx, 8(%rdi)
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

.globl sort_p4098_5
sort_p4098_5:
  mov 4(%rdi), %edx
  mov 12(%rdi), %r8d
  mov 8(%rdi), %r9d
  mov %r8d, %esi
  mov %edx, %eax
  cmp %eax, %r9d
  cmovge %r9d, %eax
  cmovle %r9d, %edx
  mov 16(%rdi), %r10d
  mov 0(%rdi), %r9d
  cmp %r8d, %r10d
  cmovge %r10d, %esi
  cmovge %r8d, %r10d
  mov %r9d, %ecx
  cmp %r9d, %esi
  mov %eax, %r8d
  cmovle %esi, %ecx
  cmovle %r9d, %esi
  cmp %r9d, %r10d
  cmovge %r10d, %ecx
  cmovl %r10d, %r9d
  cmp %r8d, %esi
  cmovge %esi, %eax
  mov %eax, 16(%rdi)
  cmovg %r8d, %esi
  mov %ecx, %eax
  cmp %edx, %eax
  cmovle %edx, %ecx
  cmovg %edx, %eax
  cmp %edx, %r9d
  cmovl %r9d, %edx
  mov %edx, 0(%rdi)
  cmovge %r9d, %eax
  cmp %esi, %ecx
  mov %esi, %edx
  cmovge %ecx, %edx
  mov %edx, 12(%rdi)
  cmovl %ecx, %esi
  cmp %r8d, %r9d
  cmovg %r8d, %eax
  mov %eax, 4(%rdi)
  cmovge %r9d, %esi
  mov %esi, 8(%rdi)
  ret

.globl sort_p5058_5
sort_p5058_5:
  mov 12(%rdi), %r8d
  mov 16(%rdi), %esi
  mov 0(%rdi), %r9d
  mov 4(%rdi), %edx
  mov %edx, %eax
  cmp %eax, %r9d
  mov %esi, %r10d
  cmovg %r9d, %eax
  cmovle %r9d, %edx
  cmp %r8d, %esi
  mov 8(%rdi), %r11d
  mov %r11d, %ecx
  mov %r11d, %r9d
  cmovg %r8d, %r10d
  cmovl %r8d, %esi
  cmp %ecx, %esi
  cmp %r9d, %esi
  cmovl %esi, %ecx
  cmovle %r11d, %esi
  cmp %r11d, %r10d
  mov %eax, %r8d
  cmovl %r10d, %r9d
  cmovg %r10d, %ecx
  cmp %eax, %esi
  cmovg %esi, %eax
  mov %eax, 16(%rdi)
  cmovg %r8d, %esi
  cmp %edx, %ecx
  mov %ecx, %eax
  cmovle %edx, %ecx
  cmovg %edx, %eax
  cmp %edx, %r9d
  cmovle %r9d, %edx
  mov %edx, 0(%rdi)
  cmovge %r9d, %eax
  mov %esi, %edx
  cmp %edx, %ecx
  cmovle %ecx, %esi
  cmovg %ecx, %edx
  mov %edx, 12(%rdi)
  cmp %r8d, %r9d
  cmovle %eax, %r8d
  mov %r8d, 4(%rdi)
  cmovge %r9d, %esi
  mov %esi, 8(%rdi)
  ret

.globl sort_q1453_5
sort_q1453_5:
  mov 4(%rdi), %ecx
  mov 8(%rdi), %esi
  mov 0(%rdi), %edx
  mov 0(%rdi), %eax
  cmp %edx, %ecx
  cmovge %ecx, %eax
  mov 12(%rdi), %r8d
  cmovl %ecx, %edx
  mov 16(%rdi), %ecx
  mov %r8d, %esi
  cmp %esi, %ecx
  mov 8(%rdi), %r9d
  cmovl %ecx, %r8d
  mov %eax, %r11d
  cmovge %ecx, %esi
  mov %r9d, %ecx
  cmp %r9d, %esi
  cmovle %esi, %ecx
  cmovl %r9d, %esi
  cmp %r9d, %r8d
  cmovl %r8d, %r9d
  cmovg %r8d, %ecx
  cmp %r11d, %esi
  mov %eax, %r8d
  cmovle %esi, %r8d
  cmovle %eax, %esi
  mov %esi, 16(%rdi)
  mov %edx, %eax
  cmp %eax, %ecx
  cmovle %ecx, %eax
  cmovl %edx, %ecx
  cmp %edx, %r9d
  cmovge %r9d, %eax
  mov %r8d, %esi
  cmovl %r9d, %edx
  mov %edx, 0(%rdi)
  cmp %esi, %ecx
  cmovl %ecx, %esi
  cmovl %r8d, %ecx
  mov %ecx, 12(%rdi)
  cmp %r8d, %r9d
  cmovle %eax, %r8d
  mov %r8d, 4(%rdi)
  cmovg %eax, %esi
  mov %esi, 8(%rdi)
  ret

.globl sort_q2415_5
sort_q2415_5:
  mov 0(%rdi), %edx
  mov 16(%rdi), %r8d
  mov 0(%rdi), %eax
  mov 8(%rdi), %r11d
  mov 12(%rdi), %r9d
  mov 4(%rdi), %esi
  cmp %eax, %r9d
  cmovg %r9d, %eax
  cmovl %r9d, %edx
  mov %r8d, %r10d
  cmp %esi, %r10d
  mov 8(%rdi), %ecx
  cmovge %esi, %r10d
  cmovge %r8d, %esi
  cmp %r11d, %esi
  cmovle %esi, %ecx
  mov %eax, %r8d
  cmovl %r11d, %esi
  cmp %r11d, %r10d
  mov %r10d, %r9d
  cmovge %r10d, %ecx
  cmovge %r11d, %r10d
  cmp %r8d, %esi
  cmovge %esi, %eax
  mov %eax, 16(%rdi)
  mov %edx, %eax
  mov %r10d, %r9d
  cmovge %r8d, %esi
  cmp %edx, %ecx
  cmovle %ecx, %eax
  cmovle %edx, %ecx
  cmp %edx, %r10d
  cmovle %r9d, %edx
  mov %edx, 0(%rdi)
  mov %esi, %edx
  cmovg %r9d, %eax
  cmp %edx, %ecx
  cmovle %ecx, %esi
  cmovg %ecx, %edx
  mov %edx, 12(%rdi)
  cmp %r9d, %r8d
  cmovle %r8d, %eax
  mov %eax, 4(%rdi)
  cmovge %esi, %r9d
  mov %r9d, 8(%rdi)
  ret

.section .note.GNU-stack,"",@progbits
