
C:\Users\Adria\Downloads\epic-rust-continuation\analysis\libil2cpp-x86.so:     file format elf32-i386


Disassembly of section .text:

0105510c:
 105510c:	push   ebp
 105510d:	mov    ebp,esp
 105510f:	push   ebx
 1055110:	push   edi
 1055111:	push   esi
 1055112:	and    esp,0xfffffff0
 1055115:	sub    esp,0x20
 1055118:	call   105511d
 105511d:	pop    ebx
 105511e:	add    ebx,0xebce27
 1055124:	mov    esi,DWORD PTR [ebp+0x8]
 1055127:	mov    al,BYTE PTR [ebx+0x6330d]
 105512d:	test   al,al
 105512f:	jne    1055148
 1055131:	lea    eax,[ebx-0x6560f8]
 1055137:	mov    eax,DWORD PTR [eax]
 1055139:	mov    DWORD PTR [esp],eax
 105513c:	call   1ca6e8
 1055141:	mov    BYTE PTR [ebx+0x6330d],0x1
 1055148:	mov    DWORD PTR [esp],esi
 105514b:	mov    DWORD PTR [esp+0x4],0x0
 1055153:	call   14fce6f  ; UnityEngine.Behaviour::get_enabled
 1055158:	test   al,al
 105515a:	je     10551da
 105515c:	mov    cl,BYTE PTR [ebp+0xc]
 105515f:	mov    eax,DWORD PTR [esi+0x10]
 1055162:	test   cl,cl
 1055164:	je     105516d
 1055166:	cmp    eax,0x3
 1055169:	je     1055172
 105516b:	jmp    10551da
 105516d:	cmp    eax,0x4
 1055170:	jne    10551da
 1055172:	mov    edi,DWORD PTR [esi+0xc]
 1055175:	movss  xmm0,DWORD PTR [esi+0x14]
 105517a:	movss  xmm1,DWORD PTR [esi+0x18]
 105517f:	lea    eax,[ebx+0x46470]
 1055185:	mov    eax,DWORD PTR [eax]
 1055187:	test   BYTE PTR [eax+0xb2],0x1
 105518e:	je     10551b6
 1055190:	cmp    DWORD PTR [eax+0x60],0x0
 1055194:	jne    10551b6
 1055196:	mov    DWORD PTR [esp],eax
 1055199:	movss  DWORD PTR [esp+0x18],xmm0
 105519f:	movss  DWORD PTR [esp+0x14],xmm1
 10551a5:	call   1db0b8
 10551aa:	movss  xmm1,DWORD PTR [esp+0x14]
 10551b0:	movss  xmm0,DWORD PTR [esp+0x18]
 10551b6:	movss  DWORD PTR [esp+0xc],xmm1
 10551bc:	movss  DWORD PTR [esp+0x8],xmm0
 10551c2:	mov    DWORD PTR [esp+0x4],edi
 10551c6:	mov    DWORD PTR [esp+0x10],0x0
 10551ce:	mov    DWORD PTR [esp],0x0
 10551d5:	call   7617e2  ; NGUITools::PlaySound
 10551da:	lea    esp,[ebp-0xc]
 10551dd:	pop    esi
 10551de:	pop    edi
 10551df:	pop    ebx
 10551e0:	pop    ebp
 10551e1:	ret