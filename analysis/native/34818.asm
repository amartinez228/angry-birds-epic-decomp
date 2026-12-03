
C:\Users\Adria\Downloads\epic-rust-continuation\analysis\libil2cpp-x86.so:     file format elf32-i386


Disassembly of section .text:

00ec3193:
  ec3193:	push   ebp
  ec3194:	mov    ebp,esp
  ec3196:	and    esp,0xfffffffc
  ec3199:	call   ec319e
  ec319e:	pop    ecx
  ec319f:	add    ecx,0x104eda6
  ec31a5:	mov    edx,DWORD PTR [ebp+0xc]
  ec31a8:	mov    eax,DWORD PTR [ebp+0x8]
  ec31ab:	cmp    edx,0x3
  ec31ae:	ja     ec31b9
  ec31b0:	add    ecx,DWORD PTR [ecx+edx*4-0x5de3a8]
  ec31b7:	jmp    ecx
  ec31b9:	add    eax,0xe8
  ec31be:	fld    DWORD PTR [eax]
  ec31c0:	mov    esp,ebp
  ec31c2:	pop    ebp
  ec31c3:	ret
  ec31c4:	add    eax,0xec
  ec31c9:	jmp    ec31be