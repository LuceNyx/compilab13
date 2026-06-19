.data
print_fmt: .string "%ld \n"

.text

.globl main
main:
  pushq %rbp
  movq %rsp, %rbp
  subq $8, %rsp
  movq $16, %rdi
  call malloc@PLT
  pushq %rax
  popq %rax
  movq %rax, -8(%rbp)
  movq $2, %rax
  pushq %rax
  movq -8(%rbp), %rbx
  popq %rcx
  movq %rcx, 0(%rbx)
  movq $3, %rax
  pushq %rax
  movq -8(%rbp), %rbx
  popq %rcx
  movq %rcx, 8(%rbx)
  movq -8(%rbp), %rax
  movq 0(%rax), %rax
  movq %rax, %rsi
  leaq print_fmt(%rip), %rdi
  movq $0, %rax
  call printf@PLT
  movq -8(%rbp), %rax
  movq 8(%rax), %rax
  movq %rax, %rsi
  leaq print_fmt(%rip), %rdi
  movq $0, %rax
  call printf@PLT
  movq $0, %rax
  jmp .end_main
.end_main:
  leave
  ret

.section .note.GNU-stack,"",@progbits
