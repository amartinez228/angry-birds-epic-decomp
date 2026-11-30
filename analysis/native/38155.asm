
C:\Users\Adria\Downloads\epic-rust-continuation\analysis\libil2cpp-x86.so:     file format elf32-i386


Disassembly of section .text:

014c186a:
 14c186a:	push   ebp
 14c186b:	mov    ebp,esp
 14c186d:	push   ebx
 14c186e:	push   edi
 14c186f:	push   esi
 14c1870:	and    esp,0xfffffff0
 14c1873:	sub    esp,0x10
 14c1876:	call   14c187b
 14c187b:	pop    ebx
 14c187c:	add    ebx,0xa506c9
 14c1882:	mov    al,BYTE PTR [ebx+0x65a55]
 14c1888:	test   al,al
 14c188a:	jne    14c18a3
 14c188c:	lea    eax,[ebx-0x665d8c]
 14c1892:	mov    eax,DWORD PTR [eax]
 14c1894:	mov    DWORD PTR [esp],eax
 14c1897:	call   1ca6e8
 14c189c:	mov    BYTE PTR [ebx+0x65a55],0x1
 14c18a3:	lea    eax,[ebx+0x45ad8]
 14c18a9:	mov    eax,DWORD PTR [eax]
 14c18ab:	mov    DWORD PTR [esp],eax
 14c18ae:	call   20bfb2
 14c18b3:	mov    esi,eax
 14c18b5:	mov    DWORD PTR [esp],esi
 14c18b8:	mov    DWORD PTR [esp+0x4],0x0
 14c18c0:	call   124632e  ; System.Object::.ctor
 14c18c5:	test   esi,esi
 14c18c7:	je     14c18eb
 14c18c9:	mov    eax,DWORD PTR [ebp+0x14]
 14c18cc:	mov    ecx,DWORD PTR [ebp+0x10]
 14c18cf:	mov    edx,DWORD PTR [ebp+0xc]
 14c18d2:	mov    edi,DWORD PTR [ebp+0x8]
 14c18d5:	mov    DWORD PTR [esi+0x8],edx
 14c18d8:	mov    DWORD PTR [esi+0xc],ecx
 14c18db:	mov    DWORD PTR [esi+0x10],eax
 14c18de:	mov    DWORD PTR [esi+0x14],edi
 14c18e1:	mov    eax,esi
 14c18e3:	lea    esp,[ebp-0xc]
 14c18e6:	pop    esi
 14c18e7:	pop    edi
 14c18e8:	pop    ebx
 14c18e9:	pop    ebp
 14c18ea:	ret
 14c18eb:	call   1fbc48
 14c18f0:	call   14bbc4c