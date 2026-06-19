.data
print_fmt: .string "%ld \n"

.text

.globl sumaLista
sumaLista:
 pushq %rbp
 movq %rsp, %rbp
 subq $32, %rsp
 movq %rdi, -8(%rbp)
 movq %rsi, -16(%rbp)
 movq $0, %rax
  movq %rax, -24(%rbp)
 movq $0, %rax
  movq %rax, -32(%rbp)
while_0:
 movq -24(%rbp), %rax
 pushq %rax
 movq -16(%rbp), %rax
 movq %rax, %rcx
 popq %rax
 cmpq %rcx, %rax
 movq $0, %rax
 setl %al
 movzbq %al, %rax
 cmpq $0, %rax
 je endwhile_0
 movq -32(%rbp), %rax
 pushq %rax
 movq -24(%rbp), %rax
  lea -8(%rbp), %rbx
  movq (%rbx), %rbx
  salq $3, %rax
  addq %rax, %rbx
  movq (%rbx), %rax
 movq %rax, %rcx
 popq %rax
 addq %rcx, %rax
  movq %rax, -32(%rbp)
 movq -24(%rbp), %rax
 pushq %rax
 movq $1, %rax
 movq %rax, %rcx
 popq %rax
 addq %rcx, %rax
  movq %rax, -24(%rbp)
 jmp while_0
endwhile_0:
 movq -32(%rbp), %rax
 jmp .end_sumaLista
 movq $0, %rax
.end_sumaLista:
 leave
 ret

.globl mayorLista
mayorLista:
 pushq %rbp
 movq %rsp, %rbp
 subq $32, %rsp
 movq %rdi, -8(%rbp)
 movq %rsi, -16(%rbp)
 movq $1, %rax
  movq %rax, -24(%rbp)
 movq $0, %rax
  lea -8(%rbp), %rbx
  movq (%rbx), %rbx
  salq $3, %rax
  addq %rax, %rbx
  movq (%rbx), %rax
  movq %rax, -32(%rbp)
while_1:
 movq -24(%rbp), %rax
 pushq %rax
 movq -16(%rbp), %rax
 movq %rax, %rcx
 popq %rax
 cmpq %rcx, %rax
 movq $0, %rax
 setl %al
 movzbq %al, %rax
 cmpq $0, %rax
 je endwhile_1
 movq -24(%rbp), %rax
  lea -8(%rbp), %rbx
  movq (%rbx), %rbx
  salq $3, %rax
  addq %rax, %rbx
  movq (%rbx), %rax
 pushq %rax
 movq -32(%rbp), %rax
 movq %rax, %rcx
 popq %rax
 cmpq %rcx, %rax
 movq $0, %rax
 setg %al
 movzbq %al, %rax
 cmpq $0, %rax
 je else_2
 movq -24(%rbp), %rax
  lea -8(%rbp), %rbx
  movq (%rbx), %rbx
  salq $3, %rax
  addq %rax, %rbx
  movq (%rbx), %rax
  movq %rax, -32(%rbp)
 jmp endif_2
else_2:
endif_2:
 movq -24(%rbp), %rax
 pushq %rax
 movq $1, %rax
 movq %rax, %rcx
 popq %rax
 addq %rcx, %rax
  movq %rax, -24(%rbp)
 jmp while_1
endwhile_1:
 movq -32(%rbp), %rax
 jmp .end_mayorLista
 movq $0, %rax
.end_mayorLista:
 leave
 ret

.globl main
main:
 pushq %rbp
 movq %rsp, %rbp
 subq $16, %rsp
  movq $32, %rcx
  subq $32, %rsp
  call malloc
  addq $32, %rsp
  pushq %rax
  pushq %rax
 movq $4, %rax
  movq %rax, %rcx
  popq %rax
  movq %rcx, 0(%rax)
  pushq %rax
 movq $8, %rax
  movq %rax, %rcx
  popq %rax
  movq %rcx, 8(%rax)
  pushq %rax
 movq $3, %rax
  movq %rax, %rcx
  popq %rax
  movq %rcx, 16(%rax)
  pushq %rax
 movq $9, %rax
  movq %rax, %rcx
  popq %rax
  movq %rcx, 24(%rax)
  popq %rax
  movq %rax, -8(%rbp)
  movq $16, %rcx
  subq $32, %rsp
  call malloc
  addq $32, %rsp
  pushq %rax
  popq %rax
  movq %rax, -16(%rbp)
 movq -8(%rbp), %rax
 movq %rax, %rdi
 movq $4, %rax
 movq %rax, %rsi
 call sumaLista
  pushq %rax
  movq -16(%rbp), %rbx
  popq %rcx
  movq %rcx, 0(%rbx)
 movq -8(%rbp), %rax
 movq %rax, %rdi
 movq $4, %rax
 movq %rax, %rsi
 call mayorLista
  pushq %rax
  movq -16(%rbp), %rbx
  popq %rcx
  movq %rcx, 8(%rbx)
  movq -16(%rbp), %rax
  movq 0(%rax), %rax
 movq %rax, %rdx
 leaq print_fmt(%rip), %rcx
 movq $0, %rax
 subq $32, %rsp
 call printf
 addq $32, %rsp
  movq -16(%rbp), %rax
  movq 8(%rax), %rax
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
