
C:\Users\Adria\Downloads\epic-rust\analysis\libil2cpp-x86.so:     file format elf32-i386


Disassembly of section .text:

014bbc52:
 14bbc52:	push   ebp
 14bbc53:	mov    ebp,esp
 14bbc55:	push   ebx
 14bbc56:	push   edi
 14bbc57:	push   esi
 14bbc58:	and    esp,0xfffffff0
 14bbc5b:	sub    esp,0x20
 14bbc5e:	call   14bbc63
 14bbc63:	pop    ebx
 14bbc64:	add    ebx,0xa562e1
 14bbc6a:	mov    esi,DWORD PTR [ebp+0xc]
 14bbc6d:	mov    al,BYTE PTR [ebx+0x65a37]
 14bbc73:	test   al,al
 14bbc75:	jne    14bbc8e
 14bbc77:	lea    eax,[ebx-0x6583b8]
 14bbc7d:	mov    eax,DWORD PTR [eax]
 14bbc7f:	mov    DWORD PTR [esp],eax
 14bbc82:	call   1ca6e8
 14bbc87:	mov    BYTE PTR [ebx+0x65a37],0x1
 14bbc8e:	test   esi,esi
 14bbc90:	je     14bbd70
 14bbc96:	lea    eax,[ebx+0x45874]
 14bbc9c:	mov    DWORD PTR [esp+0x18],eax
 14bbca0:	mov    eax,DWORD PTR [eax]
 14bbca2:	mov    ecx,DWORD PTR [esi]
 14bbca4:	movzx  edx,WORD PTR [ecx+0xaa]
 14bbcab:	test   edx,edx
 14bbcad:	je     14bbcbe
 14bbcaf:	mov    esi,DWORD PTR [ecx+0x4c]
 14bbcb2:	xor    edi,edi
 14bbcb4:	cmp    DWORD PTR [esi+edi*8],eax
 14bbcb7:	je     14bbcd9
 14bbcb9:	inc    edi
 14bbcba:	cmp    edi,edx
 14bbcbc:	jb     14bbcb4
 14bbcbe:	mov    DWORD PTR [esp+0x4],eax
 14bbcc2:	mov    esi,DWORD PTR [ebp+0xc]
 14bbcc5:	mov    DWORD PTR [esp],esi
 14bbcc8:	mov    DWORD PTR [esp+0x8],0x2f
 14bbcd0:	call   1c1964
 14bbcd5:	mov    ecx,eax
 14bbcd7:	jmp    14bbce7
 14bbcd9:	mov    eax,DWORD PTR [esi+edi*8+0x4]
 14bbcdd:	lea    ecx,[ecx+eax*8+0x22c]
 14bbce4:	mov    esi,DWORD PTR [ebp+0xc]
 14bbce7:	mov    eax,DWORD PTR [ecx+0x4]
 14bbcea:	mov    DWORD PTR [esp+0x4],eax
 14bbcee:	mov    DWORD PTR [esp],esi
 14bbcf1:	call   DWORD PTR [ecx]
 14bbcf3:	mov    DWORD PTR [esp+0x14],eax
 14bbcf7:	mov    eax,DWORD PTR [ebp+0x8]
 14bbcfa:	mov    esi,DWORD PTR [eax+0x8]
 14bbcfd:	test   esi,esi
 14bbcff:	je     14bbd70
 14bbd01:	mov    eax,DWORD PTR [esp+0x18]
 14bbd05:	mov    eax,DWORD PTR [eax]
 14bbd07:	mov    ecx,DWORD PTR [esi]
 14bbd09:	mov    DWORD PTR [esp+0x18],ecx
 14bbd0d:	movzx  edx,WORD PTR [ecx+0xaa]
 14bbd14:	test   edx,edx
 14bbd16:	je     14bbd2b
 14bbd18:	mov    ecx,DWORD PTR [esp+0x18]
 14bbd1c:	mov    edi,DWORD PTR [ecx+0x4c]
 14bbd1f:	xor    ecx,ecx
 14bbd21:	cmp    DWORD PTR [edi+ecx*8],eax
 14bbd24:	je     14bbd43
 14bbd26:	inc    ecx
 14bbd27:	cmp    ecx,edx
 14bbd29:	jb     14bbd21
 14bbd2b:	mov    DWORD PTR [esp+0x4],eax
 14bbd2f:	mov    DWORD PTR [esp],esi
 14bbd32:	mov    DWORD PTR [esp+0x8],0x2f
 14bbd3a:	call   1c1964
 14bbd3f:	mov    ecx,eax
 14bbd41:	jmp    14bbd52
 14bbd43:	mov    eax,DWORD PTR [edi+ecx*8+0x4]
 14bbd47:	mov    ecx,DWORD PTR [esp+0x18]
 14bbd4b:	lea    ecx,[ecx+eax*8+0x22c]
 14bbd52:	mov    eax,DWORD PTR [ecx+0x4]
 14bbd55:	mov    DWORD PTR [esp+0x4],eax
 14bbd59:	mov    DWORD PTR [esp],esi
 14bbd5c:	call   DWORD PTR [ecx]
 14bbd5e:	cmp    DWORD PTR [esp+0x14],eax
 14bbd62:	sete   al
 14bbd65:	movzx  eax,al
 14bbd68:	lea    esp,[ebp-0xc]
 14bbd6b:	pop    esi
 14bbd6c:	pop    edi
 14bbd6d:	pop    ebx
 14bbd6e:	pop    ebp
 14bbd6f:	ret
 14bbd70:	call   1fbc48
 14bbd75:	call   14bbc4c