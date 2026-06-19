.data
print_fmt: .string "%ld \n"

.text

.globl main
main:
 pushq %rbp
 movq %rsp, %rbp
 subq $16, %rsp
 movq $1, %rax
  pushq %rax
 movq $2, %rax
  pushq %rax
  movq 8(%rsp), %rax
  imulq (%rsp), %rax
  addq $1, %rax
  salq $3, %rax
  movq %rax, %rcx
  subq $32, %rsp
  call malloc
  addq $32, %rsp
  popq %rcx
  movq %rcx, 0(%rax)
  addq $8, %rsp
  movq %rax, -8(%rbp)
 movq $2, %rax
  pushq %rax
 movq $0, %rax
  pushq %rax
 movq $0, %rax
  pushq %rax
  movq -8(%rbp), %rbx
  movq 0(%rbx), %rcx
  popq %rax
  popq %rdx
  imulq %rcx, %rdx
  addq %rax, %rdx
  popq %rcx
  movq %rcx, 8(%rbx, %rdx, 8)
 movq $3, %rax
  pushq %rax
 movq $0, %rax
  pushq %rax
 movq $1, %rax
  pushq %rax
  movq -8(%rbp), %rbx
  movq 0(%rbx), %rcx
  popq %rax
  popq %rdx
  imulq %rcx, %rdx
  addq %rax, %rdx
  popq %rcx
  movq %rcx, 8(%rbx, %rdx, 8)
 movq $0, %rax
  pushq %rax
 movq $0, %rax
  pushq %rax
  movq -8(%rbp), %rbx
  movq 0(%rbx), %rcx
  popq %rax
  popq %rdx
  imulq %rcx, %rdx
  addq %rax, %rdx
  movq 8(%rbx, %rdx, 8), %rax
 movq %rax, %rdx
 leaq print_fmt(%rip), %rcx
 movq $0, %rax
 subq $32, %rsp
 call printf
 addq $32, %rsp
 movq $0, %rax
  pushq %rax
 movq $1, %rax
  pushq %rax
  movq -8(%rbp), %rbx
  movq 0(%rbx), %rcx
  popq %rax
  popq %rdx
  imulq %rcx, %rdx
  addq %rax, %rdx
  movq 8(%rbx, %rdx, 8), %rax
 movq %rax, %rdx
 leaq print_fmt(%rip), %rcx
 movq $0, %rax
 subq $32, %rsp
 call printf
 addq $32, %rsp
 movq $0, %rax
 jmp .end_main
 movq $0, %rax
.end_main:
 leave
 ret
