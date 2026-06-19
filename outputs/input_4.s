.data
print_fmt: .string "%ld \n"

.text

.globl main
main:
 pushq %rbp
 movq %rsp, %rbp
 subq $16, %rsp
  movq $16, %rcx
  subq $32, %rsp
  call malloc
  addq $32, %rsp
  pushq %rax
  pushq %rax
 movq $2, %rax
  movq %rax, %rcx
  popq %rax
  movq %rcx, 0(%rax)
  pushq %rax
 movq $3, %rax
  movq %rax, %rcx
  popq %rax
  movq %rcx, 8(%rax)
  popq %rax
  movq %rax, -8(%rbp)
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
