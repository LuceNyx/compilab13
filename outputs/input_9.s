.data
print_fmt: .string "%ld \n"

.text

.globl main
main:
 pushq %rbp
 movq %rsp, %rbp
 subq $48, %rsp
 movq $2, %rax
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
  pushq %rax
  pushq %rax
 movq $1, %rax
  movq %rax, %rcx
  popq %rax
  movq %rcx, 8(%rax)
  pushq %rax
 movq $2, %rax
  movq %rax, %rcx
  popq %rax
  movq %rcx, 16(%rax)
  pushq %rax
 movq $3, %rax
  movq %rax, %rcx
  popq %rax
  movq %rcx, 24(%rax)
  pushq %rax
 movq $4, %rax
  movq %rax, %rcx
  popq %rax
  movq %rcx, 32(%rax)
  popq %rax
  movq %rax, -8(%rbp)
 movq $2, %rax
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
  pushq %rax
  pushq %rax
 movq $5, %rax
  movq %rax, %rcx
  popq %rax
  movq %rcx, 8(%rax)
  pushq %rax
 movq $6, %rax
  movq %rax, %rcx
  popq %rax
  movq %rcx, 16(%rax)
  pushq %rax
 movq $7, %rax
  movq %rax, %rcx
  popq %rax
  movq %rcx, 24(%rax)
  pushq %rax
 movq $8, %rax
  movq %rax, %rcx
  popq %rax
  movq %rcx, 32(%rax)
  popq %rax
  movq %rax, -16(%rbp)
 movq $2, %rax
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
  movq %rax, -24(%rbp)
 movq $0, %rax
  movq %rax, -32(%rbp)
while_0:
 movq -32(%rbp), %rax
 pushq %rax
 movq $2, %rax
 movq %rax, %rcx
 popq %rax
 cmpq %rcx, %rax
 movq $0, %rax
 setl %al
 movzbq %al, %rax
 cmpq $0, %rax
 je endwhile_0
 movq $0, %rax
  movq %rax, -40(%rbp)
while_1:
 movq -40(%rbp), %rax
 pushq %rax
 movq $2, %rax
 movq %rax, %rcx
 popq %rax
 cmpq %rcx, %rax
 movq $0, %rax
 setl %al
 movzbq %al, %rax
 cmpq $0, %rax
 je endwhile_1
 movq -32(%rbp), %rax
  pushq %rax
 movq -40(%rbp), %rax
  pushq %rax
  movq -8(%rbp), %rbx
  movq 0(%rbx), %rcx
  popq %rax
  popq %rdx
  imulq %rcx, %rdx
  addq %rax, %rdx
  movq 8(%rbx, %rdx, 8), %rax
 pushq %rax
 movq -32(%rbp), %rax
  pushq %rax
 movq -40(%rbp), %rax
  pushq %rax
  movq -16(%rbp), %rbx
  movq 0(%rbx), %rcx
  popq %rax
  popq %rdx
  imulq %rcx, %rdx
  addq %rax, %rdx
  movq 8(%rbx, %rdx, 8), %rax
 movq %rax, %rcx
 popq %rax
 addq %rcx, %rax
  pushq %rax
 movq -32(%rbp), %rax
  pushq %rax
 movq -40(%rbp), %rax
  pushq %rax
  movq -24(%rbp), %rbx
  movq 0(%rbx), %rcx
  popq %rax
  popq %rdx
  imulq %rcx, %rdx
  addq %rax, %rdx
  popq %rcx
  movq %rcx, 8(%rbx, %rdx, 8)
 movq -32(%rbp), %rax
  pushq %rax
 movq -40(%rbp), %rax
  pushq %rax
  movq -24(%rbp), %rbx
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
 movq -40(%rbp), %rax
 pushq %rax
 movq $1, %rax
 movq %rax, %rcx
 popq %rax
 addq %rcx, %rax
  movq %rax, -40(%rbp)
 jmp while_1
endwhile_1:
 movq -32(%rbp), %rax
 pushq %rax
 movq $1, %rax
 movq %rax, %rcx
 popq %rax
 addq %rcx, %rax
  movq %rax, -32(%rbp)
 jmp while_0
endwhile_0:
 movq $0, %rax
 jmp .end_main
 movq $0, %rax
.end_main:
 leave
 ret
