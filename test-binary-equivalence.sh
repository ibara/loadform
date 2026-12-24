#!/usr/bin/env bash

set -euo pipefail

insns64="adcq addq andq cmpq movq orq sbbq subq testq xchgq xorq"
regs64="%rax %rbx %rcx %rdx %rdi %rsi %rbp %rsp %r8 %r9 %r10 %r11 %r12 %r13 %r14 %r15"

insns32="adcl addl andl cmpl movl orl sbbl subl testl xchgl xorl"
regs32="%eax %ebx %ecx %edx %edi %esi %ebp %esp %r8d %r9d %r10d %r11d %r12d %r13d %r14d %r15d"

insns16="adcw addw andw cmpw movw orw sbbw subw testw xchgw xorw"
regs16="%ax %bx %cx %dx %di %si %bp %sp %r8w %r9w %r10w %r11w %r12w %r13w %r14w %r15w"

insns8="adcb addb andb cmpb movb orb sbbb subb testb xchgb xorb"
regs8="%al %bl %cl %dl %dil %sil %bpl %spl %r8b %r9b %r10b %r11b %r12b %r13b %r14b %r15b"

rm -f output.s output.o instructions.txt process.d output2.s output2.o

for insn in $insns64 ; do
  for dest in $regs64 ; do
    for src in $regs64 ; do
      printf "\t%s\t%s, %s\n" "$insn" "$src" "$dest" >> output.s
    done
  done
done

for insn in $insns32 ; do
  for dest in $regs32 ; do
    for src in $regs32 ; do
      printf "\t%s\t%s, %s\n" "$insn" "$src" "$dest" >> output.s
    done
  done
done

for insn in $insns16 ; do
  for dest in $regs16 ; do
    for src in $regs16 ; do
      printf "\t%s\t%s, %s\n" "$insn" "$src" "$dest" >> output.s
    done
  done
done

for insn in $insns8 ; do
  for dest in $regs8 ; do
    for src in $regs8 ; do
      printf "\t%s\t%s, %s\n" "$insn" "$src" "$dest" >> output.s
    done
  done
done

./loadform -o output2.s output.s

as -o output.o output.s
as -o output2.o output2.s

size output.o output2.o
