
C:\Users\Adria\Downloads\epic-rust-continuation\analysis\libil2cpp-x86.so:     file format elf32-i386


Disassembly of section .text:

00e98b35:
  e98b35:	push   ebp
  e98b36:	mov    ebp,esp
  e98b38:	push   ebx
  e98b39:	push   edi
  e98b3a:	push   esi
  e98b3b:	and    esp,0xfffffff0
  e98b3e:	sub    esp,0x20
  e98b41:	call   e98b46
  e98b46:	pop    ebx
  e98b47:	add    ebx,0x10793fe
  e98b4d:	mov    esi,DWORD PTR [ebp+0x8]
  e98b50:	mov    al,BYTE PTR [ebx+0x625d1]
  e98b56:	test   al,al
  e98b58:	jne    e98b71
  e98b5a:	lea    eax,[ebx-0x655820]
  e98b60:	mov    eax,DWORD PTR [eax]
  e98b62:	mov    DWORD PTR [esp],eax
  e98b65:	call   1ca6e8
  e98b6a:	mov    BYTE PTR [ebx+0x625d1],0x1
  e98b71:	mov    cl,BYTE PTR [ebp+0xc]
  e98b74:	cmp    DWORD PTR [esi+0x10],0x3
  e98b78:	jne    e98b92
  e98b7a:	cmp    BYTE PTR [esi+0x1c],0x0
  e98b7e:	setne  al
  e98b81:	xor    al,cl
  e98b83:	movzx  eax,al
  e98b86:	cmp    eax,0x1
  e98b89:	jne    e98c1c
  e98b8f:	mov    BYTE PTR [esi+0x1c],cl
  e98b92:	mov    DWORD PTR [esp],esi
  e98b95:	call   e98807  ; UIPlaySound::get_canPlay
  e98b9a:	mov    cl,BYTE PTR [ebp+0xc]
  e98b9d:	test   al,al
  e98b9f:	je     e98c1c
  e98ba1:	mov    eax,DWORD PTR [esi+0x10]
  e98ba4:	test   cl,cl
  e98ba6:	je     e98baf
  e98ba8:	cmp    eax,0x3
  e98bab:	je     e98bb4
  e98bad:	jmp    e98c1c
  e98baf:	cmp    eax,0x4
  e98bb2:	jne    e98c1c
  e98bb4:	mov    edi,DWORD PTR [esi+0xc]
  e98bb7:	movss  xmm0,DWORD PTR [esi+0x14]
  e98bbc:	movss  xmm1,DWORD PTR [esi+0x18]
  e98bc1:	lea    eax,[ebx+0x46470]
  e98bc7:	mov    eax,DWORD PTR [eax]
  e98bc9:	test   BYTE PTR [eax+0xb2],0x1
  e98bd0:	je     e98bf8
  e98bd2:	cmp    DWORD PTR [eax+0x60],0x0
  e98bd6:	jne    e98bf8
  e98bd8:	mov    DWORD PTR [esp],eax
  e98bdb:	movss  DWORD PTR [esp+0x18],xmm0
  e98be1:	movss  DWORD PTR [esp+0x14],xmm1
  e98be7:	call   1db0b8
  e98bec:	movss  xmm1,DWORD PTR [esp+0x14]
  e98bf2:	movss  xmm0,DWORD PTR [esp+0x18]
  e98bf8:	movss  DWORD PTR [esp+0xc],xmm1
  e98bfe:	movss  DWORD PTR [esp+0x8],xmm0
  e98c04:	mov    DWORD PTR [esp+0x4],edi
  e98c08:	mov    DWORD PTR [esp+0x10],0x0
  e98c10:	mov    DWORD PTR [esp],0x0
  e98c17:	call   7617e2  ; NGUITools::PlaySound
  e98c1c:	lea    esp,[ebp-0xc]
  e98c1f:	pop    esi
  e98c20:	pop    edi
  e98c21:	pop    ebx
  e98c22:	pop    ebp
  e98c23:	ret