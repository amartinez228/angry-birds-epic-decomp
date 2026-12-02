
C:\Users\Adria\Downloads\epic-rust-continuation\analysis\libil2cpp-x86.so:     file format elf32-i386


Disassembly of section .text:

00ec31cb:
  ec31cb:	push   ebp
  ec31cc:	mov    ebp,esp
  ec31ce:	and    esp,0xfffffffc
  ec31d1:	movss  xmm0,DWORD PTR [ebp+0x10]
  ec31d6:	mov    eax,DWORD PTR [ebp+0x8]
  ec31d9:	cmp    DWORD PTR [ebp+0xc],0x1
  ec31dd:	jne    ec31e9
  ec31df:	movss  DWORD PTR [eax+0xec],xmm0
  ec31e7:	jmp    ec31f1
  ec31e9:	movss  DWORD PTR [eax+0xe8],xmm0
  ec31f1:	mov    esp,ebp
  ec31f3:	pop    ebp
  ec31f4:	ret