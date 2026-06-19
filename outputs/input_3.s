.data
print_fmt: .string "%ld \n"

.text

.globl main
main:
 pushq %rbp
 movq %rsp, %rbp
 subq $16, %rsp
 movq $2, %rax
 movq $8, %rcx
  imulq %rcx, %rax
  movq %rax, %rcx
  subq $32, %rsp
  call malloc
  addq $32, %rsp
  movq %rax, -8(%rbp)
 movq $2, %rax
  pushq %rax
 movq $0, %rax
  movq %rax, %rdi
  popq %rax
  movq %rax, %rcx
  movq -8(%rbp), %rax
  movq %rcx, (%rax, %rdi, 8)
 movq $3, %rax
  pushq %rax
 movq $1, %rax
  movq %rax, %rdi
  popq %rax
  movq %rax, %rcx
  movq -8(%rbp), %rax
  movq %rcx, (%rax, %rdi, 8)
 movq $0, %rax
  lea -8(%rbp), %rbx
  movq (%rbx), %rbx
  salq $3, %rax
  addq %rax, %rbx
  movq (%rbx), %rax
 movq %rax, %rdx
 leaq print_fmt(%rip), %rcx
 movq $0, %rax
 subq $32, %rsp
 call printf
 addq $32, %rsp
 movq $1, %rax
  lea -8(%rbp), %rbx
  movq (%rbx), %rbx
  salq $3, %rax
  addq %rax, %rbx
  movq (%rbx), %rax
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
