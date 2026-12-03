
C:\Users\Adria\Downloads\epic-rust-continuation\analysis\libil2cpp-x86.so:     file format elf32-i386


Disassembly of section .text:

0102590d:
 102590d:	push   ebp
 102590e:	mov    ebp,esp
 1025910:	push   ebx
 1025911:	push   edi
 1025912:	push   esi
 1025913:	and    esp,0xfffffff0
 1025916:	sub    esp,0x50
 1025919:	call   102591e
 102591e:	pop    ebx
 102591f:	add    ebx,0xeec626
 1025925:	mov    al,BYTE PTR [ebx+0x631fc]
 102592b:	test   al,al
 102592d:	jne    1025946
 102592f:	lea    eax,[ebx-0x659190]
 1025935:	mov    eax,DWORD PTR [eax]
 1025937:	mov    DWORD PTR [esp],eax
 102593a:	call   1ca6e8
 102593f:	mov    BYTE PTR [ebx+0x631fc],0x1
 1025946:	xorps  xmm0,xmm0
 1025949:	movaps XMMWORD PTR [esp+0x30],xmm0
 102594e:	mov    eax,DWORD PTR [ebp+0x8]
 1025951:	mov    eax,DWORD PTR [eax+0x10]
 1025954:	test   eax,eax
 1025956:	je     1025b1e
 102595c:	lea    ecx,[ebx+0x4fd08]
 1025962:	mov    ecx,DWORD PTR [ecx]
 1025964:	mov    DWORD PTR [esp+0x8],ecx
 1025968:	mov    DWORD PTR [esp+0x4],eax
 102596c:	lea    eax,[esp+0x20]
 1025970:	mov    DWORD PTR [esp],eax
 1025973:	call   4c350f  ; shared address: System.Collections.Generic.List`1<object>::GetEnumerator | System.Collections.Generic.List`1<System.Configuration.ConfigurationProperty>::GetEnumerator | System.Collections.Generic.List`1<System.Net.Cookie>::GetEnumerator | +129 other aliases
 1025978:	sub    esp,0x4
 102597b:	movsd  xmm0,QWORD PTR [esp+0x20]
 1025981:	movsd  xmm1,QWORD PTR [esp+0x28]
 1025987:	movsd  QWORD PTR [esp+0x38],xmm1
 102598d:	movsd  QWORD PTR [esp+0x30],xmm0
 1025993:	lea    eax,[ebx+0x4fd10]
 1025999:	mov    DWORD PTR [esp+0x1c],eax
 102599d:	mov    eax,DWORD PTR [esp+0x1c]
 10259a1:	mov    eax,DWORD PTR [eax]
 10259a3:	mov    DWORD PTR [esp+0x4],eax
 10259a7:	lea    eax,[esp+0x30]
 10259ab:	mov    DWORD PTR [esp],eax
 10259ae:	call   447e4e
 10259b3:	test   al,al
 10259b5:	je     1025aa9
 10259bb:	lea    eax,[ebx+0x4fd0c]
 10259c1:	mov    eax,DWORD PTR [eax]
 10259c3:	mov    DWORD PTR [esp+0x4],eax
 10259c7:	lea    eax,[esp+0x30]
 10259cb:	mov    DWORD PTR [esp],eax
 10259ce:	call   447f1e
 10259d3:	mov    esi,eax
 10259d5:	cmp    DWORD PTR [ebp+0xc],0x0
 10259d9:	je     1025ab3
 10259df:	test   esi,esi
 10259e1:	je     1025abd
 10259e7:	mov    eax,DWORD PTR [ebp+0xc]
 10259ea:	mov    ecx,DWORD PTR [eax+0x30]
 10259ed:	mov    edi,DWORD PTR [esi+0x8]
 10259f0:	lea    eax,[ebx+0x430e4]
 10259f6:	mov    eax,DWORD PTR [eax]
 10259f8:	test   BYTE PTR [eax+0xb2],0x1
 10259ff:	je     1025a17
 1025a01:	cmp    DWORD PTR [eax+0x60],0x0
 1025a05:	jne    1025a17
 1025a07:	mov    DWORD PTR [esp],eax
 1025a0a:	mov    DWORD PTR [esp+0x18],ecx
 1025a0e:	call   1db0b8
 1025a13:	mov    ecx,DWORD PTR [esp+0x18]
 1025a17:	mov    DWORD PTR [esp+0x8],edi
 1025a1b:	mov    DWORD PTR [esp+0x4],ecx
 1025a1f:	mov    DWORD PTR [esp+0xc],0x0
 1025a27:	mov    DWORD PTR [esp],0x0
 1025a2e:	call   ca24cf  ; System.String::op_Equality
 1025a33:	test   al,al
 1025a35:	je     102599d
 1025a3b:	lea    eax,[ebx+0x4584c]
 1025a41:	mov    eax,DWORD PTR [eax]
 1025a43:	test   BYTE PTR [eax+0xb2],0x1
 1025a4a:	je     1025a5a
 1025a4c:	cmp    DWORD PTR [eax+0x60],0x0
 1025a50:	jne    1025a5a
 1025a52:	mov    DWORD PTR [esp],eax
 1025a55:	call   1db0b8
 1025a5a:	mov    DWORD PTR [esp+0x4],0x0
 1025a62:	mov    DWORD PTR [esp],0x0
 1025a69:	call   10768c2  ; DIContainerInfrastructure::get_AudioManager
 1025a6e:	mov    edi,eax
 1025a70:	mov    esi,DWORD PTR [esi+0xc]
 1025a73:	mov    eax,DWORD PTR [ebp+0x8]
 1025a76:	mov    DWORD PTR [esp],eax
 1025a79:	mov    DWORD PTR [esp+0x4],0x0
 1025a81:	call   1501684  ; UnityEngine.Component::get_gameObject
 1025a86:	test   edi,edi
 1025a88:	je     1025ac7
 1025a8a:	mov    DWORD PTR [esp+0x8],eax
 1025a8e:	mov    DWORD PTR [esp+0x4],esi
 1025a92:	mov    DWORD PTR [esp],edi
 1025a95:	mov    DWORD PTR [esp+0xc],0x0
 1025a9d:	call   10c6124  ; SoundManager::PlaySound
 1025aa2:	jmp    102599d
 1025aa7:	jmp    1025ace
 1025aa9:	xor    esi,esi
 1025aab:	mov    al,0x1
 1025aad:	mov    DWORD PTR [esp+0x1c],eax
 1025ab1:	jmp    1025aea
 1025ab3:	call   1fbc48
 1025ab8:	call   10231b1
 1025abd:	call   1fbc48
 1025ac2:	call   10231b1
 1025ac7:	call   1fbc48
 1025acc:	jmp    1025b30
 1025ace:	cmp    edx,0x1
 1025ad1:	jne    1025b28
 1025ad3:	mov    DWORD PTR [esp],eax
 1025ad6:	call   1ba3f0
 1025adb:	mov    esi,DWORD PTR [eax]
 1025add:	call   1b9ce0
 1025ae2:	mov    DWORD PTR [esp+0x1c],0x0
 1025aea:	lea    eax,[ebx+0x4fd14]
 1025af0:	mov    eax,DWORD PTR [eax]
 1025af2:	mov    DWORD PTR [esp+0x4],eax
 1025af6:	lea    eax,[esp+0x30]
 1025afa:	mov    DWORD PTR [esp],eax
 1025afd:	call   447df6
 1025b02:	mov    eax,DWORD PTR [esp+0x1c]
 1025b06:	test   al,al
 1025b08:	jne    1025b16
 1025b0a:	test   esi,esi
 1025b0c:	je     1025b16
 1025b0e:	mov    DWORD PTR [esp],esi
 1025b11:	call   1fbb20
 1025b16:	lea    esp,[ebp-0xc]
 1025b19:	pop    esi
 1025b1a:	pop    edi
 1025b1b:	pop    ebx
 1025b1c:	pop    ebp
 1025b1d:	ret
 1025b1e:	call   1fbc48
 1025b23:	call   10231b1
 1025b28:	mov    DWORD PTR [esp],eax
 1025b2b:	call   1b9bd0
 1025b30:	call   10231b1