
C:\Users\Adria\Downloads\epic-rust-continuation\analysis\libil2cpp-x86.so:     file format elf32-i386


Disassembly of section .text:

00e98c24:
  e98c24:	push   ebp
  e98c25:	mov    ebp,esp
  e98c27:	push   ebx
  e98c28:	push   edi
  e98c29:	push   esi
  e98c2a:	and    esp,0xfffffff0
  e98c2d:	sub    esp,0x20
  e98c30:	call   e98c35
  e98c35:	pop    ebx
  e98c36:	add    ebx,0x107930f
  e98c3c:	mov    esi,DWORD PTR [ebp+0x8]
  e98c3f:	mov    al,BYTE PTR [ebx+0x625d2]
  e98c45:	test   al,al
  e98c47:	jne    e98c60
  e98c49:	lea    eax,[ebx-0x655830]
  e98c4f:	mov    eax,DWORD PTR [eax]
  e98c51:	mov    DWORD PTR [esp],eax
  e98c54:	call   1ca6e8
  e98c59:	mov    BYTE PTR [ebx+0x625d2],0x1
  e98c60:	mov    DWORD PTR [esp],esi
  e98c63:	call   e98807  ; UIPlaySound::get_canPlay
  e98c68:	test   al,al
  e98c6a:	je     e98cda
  e98c6c:	cmp    DWORD PTR [esi+0x10],0x0
  e98c70:	jne    e98cda
  e98c72:	mov    edi,DWORD PTR [esi+0xc]
  e98c75:	movss  xmm0,DWORD PTR [esi+0x14]
  e98c7a:	movss  xmm1,DWORD PTR [esi+0x18]
  e98c7f:	lea    eax,[ebx+0x46470]
  e98c85:	mov    eax,DWORD PTR [eax]
  e98c87:	test   BYTE PTR [eax+0xb2],0x1
  e98c8e:	je     e98cb6
  e98c90:	cmp    DWORD PTR [eax+0x60],0x0
  e98c94:	jne    e98cb6
  e98c96:	mov    DWORD PTR [esp],eax
  e98c99:	movss  DWORD PTR [esp+0x18],xmm0
  e98c9f:	movss  DWORD PTR [esp+0x14],xmm1
  e98ca5:	call   1db0b8
  e98caa:	movss  xmm1,DWORD PTR [esp+0x14]
  e98cb0:	movss  xmm0,DWORD PTR [esp+0x18]
  e98cb6:	movss  DWORD PTR [esp+0xc],xmm1
  e98cbc:	movss  DWORD PTR [esp+0x8],xmm0
  e98cc2:	mov    DWORD PTR [esp+0x4],edi
  e98cc6:	mov    DWORD PTR [esp+0x10],0x0
  e98cce:	mov    DWORD PTR [esp],0x0
  e98cd5:	call   7617e2  ; NGUITools::PlaySound
  e98cda:	lea    esp,[ebp-0xc]
  e98cdd:	pop    esi
  e98cde:	pop    edi
  e98cdf:	pop    ebx
  e98ce0:	pop    ebp
  e98ce1:	ret