
C:\Users\Adria\Downloads\epic-rust-continuation\analysis\libil2cpp-x86.so:     file format elf32-i386


Disassembly of section .text:

0051b07f:
  51b07f:	push   ebp
  51b080:	mov    ebp,esp
  51b082:	push   ebx
  51b083:	push   esi
  51b084:	and    esp,0xfffffff0
  51b087:	sub    esp,0x20
  51b08a:	call   51b08f
  51b08f:	pop    ebx
  51b090:	add    ebx,0x19f6eb5
  51b096:	mov    esi,DWORD PTR [ebp+0x14]
  51b099:	mov    al,BYTE PTR [ebx+0x5d561]
  51b09f:	test   al,al
  51b0a1:	jne    51b0ba
  51b0a3:	lea    eax,[ebx-0x66f2f4]
  51b0a9:	mov    eax,DWORD PTR [eax]
  51b0ab:	mov    DWORD PTR [esp],eax
  51b0ae:	call   1ca6e8
  51b0b3:	mov    BYTE PTR [ebx+0x5d561],0x1
  51b0ba:	test   esi,esi
  51b0bc:	je     51b148
  51b0c2:	mov    DWORD PTR [esp],esi
  51b0c5:	mov    DWORD PTR [esp+0x4],0x0
  51b0cd:	call   179af85  ; ABH.Shared.Models.Generic.BattleEffect::get_Values
  51b0d2:	test   eax,eax
  51b0d4:	je     51b148
  51b0d6:	lea    ecx,[ebx+0x4a30c]
  51b0dc:	mov    ecx,DWORD PTR [ecx]
  51b0de:	mov    DWORD PTR [esp+0x8],ecx
  51b0e2:	mov    DWORD PTR [esp],eax
  51b0e5:	mov    DWORD PTR [esp+0x4],0x0
  51b0ed:	call   4d54a2  ; System.Collections.Generic.List`1<float>::get_Item
  51b0f2:	fstp   DWORD PTR [esp+0x1c]
  51b0f6:	movss  xmm1,DWORD PTR [ebp+0xc]
  51b0fb:	addss  xmm1,DWORD PTR [esp+0x1c]
  51b101:	xorps  xmm0,xmm0
  51b104:	ucomiss xmm1,xmm0
  51b107:	movaps xmm0,xmm1
  51b10a:	jbe    51b137
  51b10c:	movss  DWORD PTR [esp+0x14],xmm0
  51b112:	mov    eax,DWORD PTR [ebp+0x10]
  51b115:	test   eax,eax
  51b117:	je     51b148
  51b119:	mov    DWORD PTR [esp],eax
  51b11c:	mov    DWORD PTR [esp+0x8],0x0
  51b124:	mov    DWORD PTR [esp+0x4],0x0
  51b12c:	call   ec08b6  ; ABH.GameDatas.Battle.BattleEffectGameData::EvaluateEffect
  51b131:	movss  xmm0,DWORD PTR [esp+0x14]
  51b137:	movss  DWORD PTR [esp+0x18],xmm0
  51b13d:	fld    DWORD PTR [esp+0x18]
  51b141:	lea    esp,[ebp-0x8]
  51b144:	pop    esi
  51b145:	pop    ebx
  51b146:	pop    ebp
  51b147:	ret
  51b148:	call   1fbc48
  51b14d:	call   540b98