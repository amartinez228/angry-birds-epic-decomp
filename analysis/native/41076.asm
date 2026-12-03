
C:\Users\Adria\Downloads\epic-rust-continuation\analysis\libil2cpp-x86.so:     file format elf32-i386


Disassembly of section .text:

0051aec7:
  51aec7:	push   ebp
  51aec8:	mov    ebp,esp
  51aeca:	push   ebx
  51aecb:	push   esi
  51aecc:	and    esp,0xfffffff0
  51aecf:	sub    esp,0x20
  51aed2:	call   51aed7
  51aed7:	pop    ebx
  51aed8:	add    ebx,0x19f706d
  51aede:	mov    esi,DWORD PTR [ebp+0x14]
  51aee1:	mov    al,BYTE PTR [ebx+0x5d55f]
  51aee7:	test   al,al
  51aee9:	jne    51af02
  51aeeb:	lea    eax,[ebx-0x66f2fc]
  51aef1:	mov    eax,DWORD PTR [eax]
  51aef3:	mov    DWORD PTR [esp],eax
  51aef6:	call   1ca6e8
  51aefb:	mov    BYTE PTR [ebx+0x5d55f],0x1
  51af02:	test   esi,esi
  51af04:	je     51af9d
  51af0a:	mov    DWORD PTR [esp],esi
  51af0d:	mov    DWORD PTR [esp+0x4],0x0
  51af15:	call   179af85  ; ABH.Shared.Models.Generic.BattleEffect::get_Values
  51af1a:	test   eax,eax
  51af1c:	je     51af9d
  51af1e:	lea    ecx,[ebx+0x4a30c]
  51af24:	mov    ecx,DWORD PTR [ecx]
  51af26:	mov    DWORD PTR [esp+0x8],ecx
  51af2a:	mov    DWORD PTR [esp],eax
  51af2d:	mov    DWORD PTR [esp+0x4],0x0
  51af35:	call   4d54a2  ; System.Collections.Generic.List`1<float>::get_Item
  51af3a:	fstp   DWORD PTR [esp+0x1c]
  51af3e:	movss  xmm1,DWORD PTR [esp+0x1c]
  51af44:	movss  xmm0,DWORD PTR [ebp+0xc]
  51af49:	mulss  xmm1,xmm0
  51af4d:	divss  xmm1,DWORD PTR [ebx-0x64fc2c]
  51af55:	addss  xmm1,xmm0
  51af59:	xorps  xmm0,xmm0
  51af5c:	ucomiss xmm1,xmm0
  51af5f:	jbe    51af8c
  51af61:	movss  DWORD PTR [esp+0x14],xmm1
  51af67:	mov    eax,DWORD PTR [ebp+0x10]
  51af6a:	test   eax,eax
  51af6c:	je     51af9d
  51af6e:	mov    DWORD PTR [esp],eax
  51af71:	mov    DWORD PTR [esp+0x8],0x0
  51af79:	mov    DWORD PTR [esp+0x4],0x0
  51af81:	call   ec08b6  ; ABH.GameDatas.Battle.BattleEffectGameData::EvaluateEffect
  51af86:	movss  xmm1,DWORD PTR [esp+0x14]
  51af8c:	movss  DWORD PTR [esp+0x18],xmm1
  51af92:	fld    DWORD PTR [esp+0x18]
  51af96:	lea    esp,[ebp-0x8]
  51af99:	pop    esi
  51af9a:	pop    ebx
  51af9b:	pop    ebp
  51af9c:	ret
  51af9d:	call   1fbc48
  51afa2:	call   540b98