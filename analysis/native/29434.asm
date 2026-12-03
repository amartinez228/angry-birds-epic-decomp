
C:\Users\Adria\Downloads\epic-rust-continuation\analysis\libil2cpp-x86.so:     file format elf32-i386


Disassembly of section .text:

010551e2:
 10551e2:	push   ebp
 10551e3:	mov    ebp,esp
 10551e5:	push   ebx
 10551e6:	push   edi
 10551e7:	push   esi
 10551e8:	and    esp,0xfffffff0
 10551eb:	sub    esp,0x20
 10551ee:	call   10551f3
 10551f3:	pop    ebx
 10551f4:	add    ebx,0xebcd51
 10551fa:	mov    esi,DWORD PTR [ebp+0x8]
 10551fd:	mov    al,BYTE PTR [ebx+0x6330e]
 1055203:	test   al,al
 1055205:	jne    105521e
 1055207:	lea    eax,[ebx-0x656100]
 105520d:	mov    eax,DWORD PTR [eax]
 105520f:	mov    DWORD PTR [esp],eax
 1055212:	call   1ca6e8
 1055217:	mov    BYTE PTR [ebx+0x6330e],0x1
 105521e:	mov    DWORD PTR [esp],esi
 1055221:	mov    DWORD PTR [esp+0x4],0x0
 1055229:	call   14fce6f  ; UnityEngine.Behaviour::get_enabled
 105522e:	test   al,al
 1055230:	je     10552a0
 1055232:	cmp    DWORD PTR [esi+0x10],0x0
 1055236:	jne    10552a0
 1055238:	mov    edi,DWORD PTR [esi+0xc]
 105523b:	movss  xmm0,DWORD PTR [esi+0x14]
 1055240:	movss  xmm1,DWORD PTR [esi+0x18]
 1055245:	lea    eax,[ebx+0x46470]
 105524b:	mov    eax,DWORD PTR [eax]
 105524d:	test   BYTE PTR [eax+0xb2],0x1
 1055254:	je     105527c
 1055256:	cmp    DWORD PTR [eax+0x60],0x0
 105525a:	jne    105527c
 105525c:	mov    DWORD PTR [esp],eax
 105525f:	movss  DWORD PTR [esp+0x18],xmm0
 1055265:	movss  DWORD PTR [esp+0x14],xmm1
 105526b:	call   1db0b8
 1055270:	movss  xmm1,DWORD PTR [esp+0x14]
 1055276:	movss  xmm0,DWORD PTR [esp+0x18]
 105527c:	movss  DWORD PTR [esp+0xc],xmm1
 1055282:	movss  DWORD PTR [esp+0x8],xmm0
 1055288:	mov    DWORD PTR [esp+0x4],edi
 105528c:	mov    DWORD PTR [esp+0x10],0x0
 1055294:	mov    DWORD PTR [esp],0x0
 105529b:	call   7617e2  ; NGUITools::PlaySound
 10552a0:	lea    esp,[ebp-0xc]
 10552a3:	pop    esi
 10552a4:	pop    edi
 10552a5:	pop    ebx
 10552a6:	pop    ebp
 10552a7:	ret