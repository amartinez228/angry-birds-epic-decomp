
C:\Users\Adria\Downloads\epic-rust-continuation\analysis\libil2cpp-x86.so:     file format elf32-i386


Disassembly of section .text:

014bd2a0:
 14bd2a0:	push   ebp
 14bd2a1:	mov    ebp,esp
 14bd2a3:	push   ebx
 14bd2a4:	push   edi
 14bd2a5:	push   esi
 14bd2a6:	and    esp,0xfffffff0
 14bd2a9:	sub    esp,0x20
 14bd2ac:	call   14bd2b1
 14bd2b1:	pop    ebx
 14bd2b2:	add    ebx,0xa54c93
 14bd2b8:	mov    esi,DWORD PTR [ebp+0xc]
 14bd2bb:	mov    al,BYTE PTR [ebx+0x65a3e]
 14bd2c1:	test   al,al
 14bd2c3:	jne    14bd2dc
 14bd2c5:	lea    eax,[ebx-0x658410]
 14bd2cb:	mov    eax,DWORD PTR [eax]
 14bd2cd:	mov    DWORD PTR [esp],eax
 14bd2d0:	call   1ca6e8
 14bd2d5:	mov    BYTE PTR [ebx+0x65a3e],0x1
 14bd2dc:	test   esi,esi
 14bd2de:	je     14bd3be
 14bd2e4:	lea    eax,[ebx+0x45874]
 14bd2ea:	mov    DWORD PTR [esp+0x18],eax
 14bd2ee:	mov    eax,DWORD PTR [eax]
 14bd2f0:	mov    ecx,DWORD PTR [esi]
 14bd2f2:	movzx  edx,WORD PTR [ecx+0xaa]
 14bd2f9:	test   edx,edx
 14bd2fb:	je     14bd30c
 14bd2fd:	mov    esi,DWORD PTR [ecx+0x4c]
 14bd300:	xor    edi,edi
 14bd302:	cmp    DWORD PTR [esi+edi*8],eax
 14bd305:	je     14bd327
 14bd307:	inc    edi
 14bd308:	cmp    edi,edx
 14bd30a:	jb     14bd302
 14bd30c:	mov    DWORD PTR [esp+0x4],eax
 14bd310:	mov    esi,DWORD PTR [ebp+0xc]
 14bd313:	mov    DWORD PTR [esp],esi
 14bd316:	mov    DWORD PTR [esp+0x8],0x2f
 14bd31e:	call   1c1964
 14bd323:	mov    ecx,eax
 14bd325:	jmp    14bd335
 14bd327:	mov    eax,DWORD PTR [esi+edi*8+0x4]
 14bd32b:	lea    ecx,[ecx+eax*8+0x22c]
 14bd332:	mov    esi,DWORD PTR [ebp+0xc]
 14bd335:	mov    eax,DWORD PTR [ecx+0x4]
 14bd338:	mov    DWORD PTR [esp+0x4],eax
 14bd33c:	mov    DWORD PTR [esp],esi
 14bd33f:	call   DWORD PTR [ecx]
 14bd341:	mov    DWORD PTR [esp+0x14],eax
 14bd345:	mov    eax,DWORD PTR [ebp+0x8]
 14bd348:	mov    esi,DWORD PTR [eax+0x8]
 14bd34b:	test   esi,esi
 14bd34d:	je     14bd3be
 14bd34f:	mov    eax,DWORD PTR [esp+0x18]
 14bd353:	mov    eax,DWORD PTR [eax]
 14bd355:	mov    ecx,DWORD PTR [esi]
 14bd357:	mov    DWORD PTR [esp+0x18],ecx
 14bd35b:	movzx  edx,WORD PTR [ecx+0xaa]
 14bd362:	test   edx,edx
 14bd364:	je     14bd379
 14bd366:	mov    ecx,DWORD PTR [esp+0x18]
 14bd36a:	mov    edi,DWORD PTR [ecx+0x4c]
 14bd36d:	xor    ecx,ecx
 14bd36f:	cmp    DWORD PTR [edi+ecx*8],eax
 14bd372:	je     14bd391
 14bd374:	inc    ecx
 14bd375:	cmp    ecx,edx
 14bd377:	jb     14bd36f
 14bd379:	mov    DWORD PTR [esp+0x4],eax
 14bd37d:	mov    DWORD PTR [esp],esi
 14bd380:	mov    DWORD PTR [esp+0x8],0x2f
 14bd388:	call   1c1964
 14bd38d:	mov    ecx,eax
 14bd38f:	jmp    14bd3a0
 14bd391:	mov    eax,DWORD PTR [edi+ecx*8+0x4]
 14bd395:	mov    ecx,DWORD PTR [esp+0x18]
 14bd399:	lea    ecx,[ecx+eax*8+0x22c]
 14bd3a0:	mov    eax,DWORD PTR [ecx+0x4]
 14bd3a3:	mov    DWORD PTR [esp+0x4],eax
 14bd3a7:	mov    DWORD PTR [esp],esi
 14bd3aa:	call   DWORD PTR [ecx]
 14bd3ac:	cmp    DWORD PTR [esp+0x14],eax
 14bd3b0:	sete   al
 14bd3b3:	movzx  eax,al
 14bd3b6:	lea    esp,[ebp-0xc]
 14bd3b9:	pop    esi
 14bd3ba:	pop    edi
 14bd3bb:	pop    ebx
 14bd3bc:	pop    ebp
 14bd3bd:	ret
 14bd3be:	call   1fbc48
 14bd3c3:	call   14bbc4c