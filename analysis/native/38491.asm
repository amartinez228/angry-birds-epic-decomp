
C:\Users\Adria\Downloads\epic-rust\analysis\libil2cpp-x86.so:     file format elf32-i386


Disassembly of section .text:

014ba2d5:
 14ba2d5:	push   ebp
 14ba2d6:	mov    ebp,esp
 14ba2d8:	push   ebx
 14ba2d9:	and    esp,0xfffffff0
 14ba2dc:	sub    esp,0x20
 14ba2df:	call   14ba2e4
 14ba2e4:	pop    ebx
 14ba2e5:	add    ebx,0xa57c60
 14ba2eb:	mov    eax,DWORD PTR [ebp+0x8]
 14ba2ee:	mov    DWORD PTR [esp],eax
 14ba2f1:	mov    DWORD PTR [esp+0x4],0x0
 14ba2f9:	call   eb22e1  ; ABH.GameDatas.Battle.SkillBattleDataBase::.ctor
 14ba2fe:	lea    esp,[ebp-0x4]
 14ba301:	pop    ebx
 14ba302:	pop    ebp
 14ba303:	ret