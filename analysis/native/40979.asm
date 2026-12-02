
C:\Users\Adria\Downloads\epic-rust-continuation\analysis\libil2cpp-x86.so:     file format elf32-i386


Disassembly of section .text:

0050c1bb:
  50c1bb:	push   ebp
  50c1bc:	mov    ebp,esp
  50c1be:	push   ebx
  50c1bf:	and    esp,0xfffffff0
  50c1c2:	sub    esp,0x20
  50c1c5:	call   50c1ca
  50c1ca:	pop    ebx
  50c1cb:	add    ebx,0x1a05d7a
  50c1d1:	mov    eax,DWORD PTR [ebp+0xc]
  50c1d4:	test   eax,eax
  50c1d6:	je     50c1f8
  50c1d8:	mov    ecx,DWORD PTR [ebp+0x10]
  50c1db:	mov    DWORD PTR [esp+0x4],ecx
  50c1df:	mov    DWORD PTR [esp],eax
  50c1e2:	mov    DWORD PTR [esp+0x8],0x0
  50c1ea:	call   ec3120  ; ABH.GameDatas.Battle.BattleGameData::GetRageAvailable
  50c1ef:	movzx  eax,al
  50c1f2:	lea    esp,[ebp-0x4]
  50c1f5:	pop    ebx
  50c1f6:	pop    ebp
  50c1f7:	ret
  50c1f8:	call   1fbc48
  50c1fd:	call   540b98