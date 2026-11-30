
C:\Users\Adria\Downloads\epic-rust-continuation\analysis\libil2cpp-x86.so:     file format elf32-i386


Disassembly of section .text:

016048e2:
 16048e2:	push   ebp
 16048e3:	mov    ebp,esp
 16048e5:	push   ebx
 16048e6:	push   edi
 16048e7:	push   esi
 16048e8:	and    esp,0xfffffff0
 16048eb:	sub    esp,0x30
 16048ee:	call   16048f3
 16048f3:	pop    ebx
 16048f4:	add    ebx,0x90d651
 16048fa:	mov    esi,DWORD PTR [ebp+0x8]
 16048fd:	mov    al,BYTE PTR [ebx+0x66b9d]
 1604903:	test   al,al
 1604905:	jne    160491e
 1604907:	lea    eax,[ebx-0x66fd94]
 160490d:	mov    eax,DWORD PTR [eax]
 160490f:	mov    DWORD PTR [esp],eax
 1604912:	call   1ca6e8
 1604917:	mov    BYTE PTR [ebx+0x66b9d],0x1
 160491e:	test   esi,esi
 1604920:	je     16049fb
 1604926:	mov    eax,DWORD PTR [ebp+0x14]
 1604929:	mov    ecx,DWORD PTR [ebp+0x10]
 160492c:	mov    eax,DWORD PTR [eax+0xc]
 160492f:	mov    eax,DWORD PTR [eax+0x54]
 1604932:	mov    eax,DWORD PTR [eax+0x38]
 1604935:	mov    DWORD PTR [esp+0x8],eax
 1604939:	mov    DWORD PTR [esp+0x4],ecx
 160493d:	mov    DWORD PTR [esp],esi
 1604940:	call   DWORD PTR [eax]
 1604942:	mov    DWORD PTR [esp+0x4],0x0
 160494a:	mov    DWORD PTR [esp],0x0
 1604951:	call   109314e  ; DIContainerLogic::GetBattleService
 1604956:	mov    esi,eax
 1604958:	lea    eax,[ebx+0x45900]
 160495e:	mov    eax,DWORD PTR [eax]
 1604960:	mov    DWORD PTR [esp],eax
 1604963:	call   20bfb2
 1604968:	mov    edi,eax
 160496a:	lea    eax,[ebx+0x4a310]
 1604970:	mov    eax,DWORD PTR [eax]
 1604972:	mov    DWORD PTR [esp+0x4],eax
 1604976:	mov    DWORD PTR [esp],edi
 1604979:	call   44eae2  ; System.Collections.Generic.List`1<ABH.Shared.Generic.BattleEffectType>::.ctor
 160497e:	test   edi,edi
 1604980:	je     16049fb
 1604982:	lea    eax,[ebx+0x4a314]
 1604988:	mov    eax,DWORD PTR [eax]
 160498a:	mov    DWORD PTR [esp+0x8],eax
 160498e:	mov    DWORD PTR [esp],edi
 1604991:	mov    DWORD PTR [esp+0x4],0x4d
 1604999:	call   44f9cd  ; System.Collections.Generic.List`1<ABH.Shared.Generic.BattleEffectType>::Add
 160499e:	test   esi,esi
 16049a0:	mov    ecx,esi
 16049a2:	je     16049fb
 16049a4:	movss  xmm0,DWORD PTR [ebp+0xc]
 16049a9:	mov    eax,DWORD PTR [ebp+0x10]
 16049ac:	mov    DWORD PTR [esp+0x14],eax
 16049b0:	mov    esi,DWORD PTR [ebp+0x8]
 16049b3:	mov    DWORD PTR [esp+0x10],esi
 16049b7:	mov    DWORD PTR [esp+0x8],edi
 16049bb:	movss  DWORD PTR [esp+0x4],xmm0
 16049c1:	mov    DWORD PTR [esp],ecx
 16049c4:	mov    DWORD PTR [esp+0x18],0x0
 16049cc:	mov    DWORD PTR [esp+0xc],0x18
 16049d4:	call   50bd48  ; ABH.Services.Logic.BattleService::ApplyEffectsOfTypeOnTriggerType
 16049d9:	fstp   DWORD PTR [esp+0x28]
 16049dd:	movss  xmm0,DWORD PTR [esp+0x28]
 16049e3:	addss  xmm0,DWORD PTR [esi+0x80]
 16049eb:	movss  DWORD PTR [esi+0x80],xmm0
 16049f3:	lea    esp,[ebp-0xc]
 16049f6:	pop    esi
 16049f7:	pop    edi
 16049f8:	pop    ebx
 16049f9:	pop    ebp
 16049fa:	ret
 16049fb:	call   1fbc48
 1604a00:	call   1608243