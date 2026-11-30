
C:\Users\Adria\Downloads\epic-rust-continuation\analysis\libil2cpp-x86.so:     file format elf32-i386


Disassembly of section .text:

0141c5c7:
 141c5c7:	push   ebp
 141c5c8:	mov    ebp,esp
 141c5ca:	push   ebx
 141c5cb:	push   edi
 141c5cc:	push   esi
 141c5cd:	and    esp,0xfffffff0
 141c5d0:	sub    esp,0x20
 141c5d3:	call   141c5d8
 141c5d8:	pop    ebx
 141c5d9:	add    ebx,0xaf596c
 141c5df:	mov    esi,DWORD PTR [ebp+0xc]
 141c5e2:	mov    al,BYTE PTR [ebx+0x655b4]
 141c5e8:	test   al,al
 141c5ea:	jne    141c603
 141c5ec:	lea    eax,[ebx-0x658398]
 141c5f2:	mov    eax,DWORD PTR [eax]
 141c5f4:	mov    DWORD PTR [esp],eax
 141c5f7:	call   1ca6e8
 141c5fc:	mov    BYTE PTR [ebx+0x655b4],0x1
 141c603:	test   esi,esi
 141c605:	je     141c6e5
 141c60b:	lea    eax,[ebx+0x45874]
 141c611:	mov    DWORD PTR [esp+0x18],eax
 141c615:	mov    eax,DWORD PTR [eax]
 141c617:	mov    ecx,DWORD PTR [esi]
 141c619:	movzx  edx,WORD PTR [ecx+0xaa]
 141c620:	test   edx,edx
 141c622:	je     141c633
 141c624:	mov    esi,DWORD PTR [ecx+0x4c]
 141c627:	xor    edi,edi
 141c629:	cmp    DWORD PTR [esi+edi*8],eax
 141c62c:	je     141c64e
 141c62e:	inc    edi
 141c62f:	cmp    edi,edx
 141c631:	jb     141c629
 141c633:	mov    DWORD PTR [esp+0x4],eax
 141c637:	mov    esi,DWORD PTR [ebp+0xc]
 141c63a:	mov    DWORD PTR [esp],esi
 141c63d:	mov    DWORD PTR [esp+0x8],0x2f
 141c645:	call   1c1964
 141c64a:	mov    ecx,eax
 141c64c:	jmp    141c65c
 141c64e:	mov    eax,DWORD PTR [esi+edi*8+0x4]
 141c652:	lea    ecx,[ecx+eax*8+0x22c]
 141c659:	mov    esi,DWORD PTR [ebp+0xc]
 141c65c:	mov    eax,DWORD PTR [ecx+0x4]
 141c65f:	mov    DWORD PTR [esp+0x4],eax
 141c663:	mov    DWORD PTR [esp],esi
 141c666:	call   DWORD PTR [ecx]
 141c668:	mov    DWORD PTR [esp+0x14],eax
 141c66c:	mov    eax,DWORD PTR [ebp+0x8]
 141c66f:	mov    esi,DWORD PTR [eax+0x8]
 141c672:	test   esi,esi
 141c674:	je     141c6e5
 141c676:	mov    eax,DWORD PTR [esp+0x18]
 141c67a:	mov    eax,DWORD PTR [eax]
 141c67c:	mov    ecx,DWORD PTR [esi]
 141c67e:	mov    DWORD PTR [esp+0x18],ecx
 141c682:	movzx  edx,WORD PTR [ecx+0xaa]
 141c689:	test   edx,edx
 141c68b:	je     141c6a0
 141c68d:	mov    ecx,DWORD PTR [esp+0x18]
 141c691:	mov    edi,DWORD PTR [ecx+0x4c]
 141c694:	xor    ecx,ecx
 141c696:	cmp    DWORD PTR [edi+ecx*8],eax
 141c699:	je     141c6b8
 141c69b:	inc    ecx
 141c69c:	cmp    ecx,edx
 141c69e:	jb     141c696
 141c6a0:	mov    DWORD PTR [esp+0x4],eax
 141c6a4:	mov    DWORD PTR [esp],esi
 141c6a7:	mov    DWORD PTR [esp+0x8],0x2f
 141c6af:	call   1c1964
 141c6b4:	mov    ecx,eax
 141c6b6:	jmp    141c6c7
 141c6b8:	mov    eax,DWORD PTR [edi+ecx*8+0x4]
 141c6bc:	mov    ecx,DWORD PTR [esp+0x18]
 141c6c0:	lea    ecx,[ecx+eax*8+0x22c]
 141c6c7:	mov    eax,DWORD PTR [ecx+0x4]
 141c6ca:	mov    DWORD PTR [esp+0x4],eax
 141c6ce:	mov    DWORD PTR [esp],esi
 141c6d1:	call   DWORD PTR [ecx]
 141c6d3:	cmp    DWORD PTR [esp+0x14],eax
 141c6d7:	sete   al
 141c6da:	movzx  eax,al
 141c6dd:	lea    esp,[ebp-0xc]
 141c6e0:	pop    esi
 141c6e1:	pop    edi
 141c6e2:	pop    ebx
 141c6e3:	pop    ebp
 141c6e4:	ret
 141c6e5:	call   1fbc48
 141c6ea:	call   13f24e0