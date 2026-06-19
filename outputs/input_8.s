.data
print_fmt: .string "%ld \n"

.text

.globl area
area:
 pushq %rbp
 movq %rsp, %rbp
 subq $16, %rsp
 movq %rdi, -8(%rbp)
  movq -8(%rbp), %rax
  movq 0(%rax), %rax
 pushq %rax
  movq -8(%rbp), %rax
  movq 8(%rax), %rax
 movq %rax, %rcx
 popq %rax
 imulq %rcx, %rax
 jmp .end_area
 movq $0, %rax
.end_area:
 leave
 ret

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
  popq %rax
  movq %rax, -8(%rbp)
 movq $3, %rax
  pushq %rax
  movq -8(%rbp), %rbx
  popq %rcx
  movq %rcx, 0(%rbx)
 movq $4, %rax
  pushq %rax
  movq -8(%rbp), %rbx
  popq %rcx
  movq %rcx, 8(%rbx)
 movq -8(%rbp), %rax
 movq %rax, %rdi
 call area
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
