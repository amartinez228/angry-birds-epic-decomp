
C:\Users\Adria\Downloads\epic-rust-continuation\analysis\libil2cpp-x86.so:     file format elf32-i386


Disassembly of section .text:

0051afa7:
  51afa7:	push   ebp
  51afa8:	mov    ebp,esp
  51afaa:	push   ebx
  51afab:	push   esi
  51afac:	and    esp,0xfffffff0
  51afaf:	sub    esp,0x20
  51afb2:	call   51afb7
  51afb7:	pop    ebx
  51afb8:	add    ebx,0x19f6f8d
  51afbe:	mov    esi,DWORD PTR [ebp+0x14]
  51afc1:	mov    al,BYTE PTR [ebx+0x5d560]
  51afc7:	test   al,al
  51afc9:	jne    51afe2
  51afcb:	lea    eax,[ebx-0x66f2f8]
  51afd1:	mov    eax,DWORD PTR [eax]
  51afd3:	mov    DWORD PTR [esp],eax
  51afd6:	call   1ca6e8
  51afdb:	mov    BYTE PTR [ebx+0x5d560],0x1
  51afe2:	test   esi,esi
  51afe4:	je     51b075
  51afea:	mov    DWORD PTR [esp],esi
  51afed:	mov    DWORD PTR [esp+0x4],0x0
  51aff5:	call   179af85  ; ABH.Shared.Models.Generic.BattleEffect::get_Values
  51affa:	test   eax,eax
  51affc:	je     51b075
  51affe:	mov    esi,DWORD PTR [ebp+0x10]
  51b001:	lea    ecx,[ebx+0x4a30c]
  51b007:	mov    ecx,DWORD PTR [ecx]
  51b009:	mov    DWORD PTR [esp+0x8],ecx
  51b00d:	mov    DWORD PTR [esp],eax
  51b010:	mov    DWORD PTR [esp+0x4],0x0
  51b018:	call   4d54a2  ; System.Collections.Generic.List`1<float>::get_Item
  51b01d:	fstp   DWORD PTR [esp+0x1c]
  51b021:	test   esi,esi
  51b023:	je     51b075
  51b025:	movss  xmm0,DWORD PTR [esp+0x1c]
  51b02b:	movss  DWORD PTR [esp+0x14],xmm0
  51b031:	mov    DWORD PTR [esp],esi
  51b034:	mov    DWORD PTR [esp+0x8],0x0
  51b03c:	mov    DWORD PTR [esp+0x4],0x0
  51b044:	call   ec08b6  ; ABH.GameDatas.Battle.BattleEffectGameData::EvaluateEffect
  51b049:	movss  xmm0,DWORD PTR [ebp+0xc]
  51b04e:	movss  xmm1,DWORD PTR [esp+0x14]
  51b054:	mulss  xmm1,xmm0
  51b058:	divss  xmm1,DWORD PTR [ebx-0x64fc30]
  51b060:	addss  xmm1,xmm0
  51b064:	movss  DWORD PTR [esp+0x18],xmm1
  51b06a:	fld    DWORD PTR [esp+0x18]
  51b06e:	lea    esp,[ebp-0x8]
  51b071:	pop    esi
  51b072:	pop    ebx
  51b073:	pop    ebp
  51b074:	ret
  51b075:	call   1fbc48
  51b07a:	call   540b98