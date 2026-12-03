
C:\Users\Adria\Downloads\epic-rust-continuation\analysis\libil2cpp-x86.so:     file format elf32-i386


Disassembly of section .text:

0141b843:
 141b843:	push   ebp
 141b844:	mov    ebp,esp
 141b846:	push   ebx
 141b847:	push   edi
 141b848:	push   esi
 141b849:	and    esp,0xfffffff0
 141b84c:	sub    esp,0x20
 141b84f:	call   141b854
 141b854:	pop    ebx
 141b855:	add    ebx,0xaf66f0
 141b85b:	mov    esi,DWORD PTR [ebp+0xc]
 141b85e:	mov    edi,DWORD PTR [ebp+0x8]
 141b861:	mov    al,BYTE PTR [ebx+0x655ae]
 141b867:	test   al,al
 141b869:	jne    141b882
 141b86b:	lea    eax,[ebx-0x65c32c]
 141b871:	mov    eax,DWORD PTR [eax]
 141b873:	mov    DWORD PTR [esp],eax
 141b876:	call   1ca6e8
 141b87b:	mov    BYTE PTR [ebx+0x655ae],0x1
 141b882:	mov    DWORD PTR [esp+0x4],esi
 141b886:	mov    DWORD PTR [esp],edi
 141b889:	mov    DWORD PTR [esp+0x8],0x0
 141b891:	call   eb2518  ; ABH.GameDatas.Battle.SkillBattleDataBase::Init
 141b896:	mov    DWORD PTR [esp],edi
 141b899:	mov    DWORD PTR [esp+0x4],0x0
 141b8a1:	call   eb2617  ; ABH.GameDatas.Battle.SkillBattleDataBase::get_Model
 141b8a6:	test   eax,eax
 141b8a8:	je     141b995
 141b8ae:	mov    DWORD PTR [esp],eax
 141b8b1:	mov    DWORD PTR [esp+0x4],0x0
 141b8b9:	call   6b143c  ; ABH.GameDatas.SkillGameData::get_SkillParameters
 141b8be:	test   eax,eax
 141b8c0:	je     141b995
 141b8c6:	lea    ecx,[edi+0x3c]
 141b8c9:	lea    edx,[ebx+0x56b70]  ; literal "health_in_percent"
 141b8cf:	mov    edx,DWORD PTR [edx]
 141b8d1:	lea    esi,[ebx+0x4a034]
 141b8d7:	mov    DWORD PTR [esp+0x18],esi
 141b8db:	mov    esi,DWORD PTR [esi]
 141b8dd:	mov    DWORD PTR [esp+0xc],esi
 141b8e1:	mov    DWORD PTR [esp+0x8],ecx
 141b8e5:	mov    DWORD PTR [esp+0x4],edx
 141b8e9:	mov    DWORD PTR [esp],eax
 141b8ec:	call   61f168  ; shared address: System.Collections.Generic.Dictionary`2<string, float>::TryGetValue | System.Collections.Generic.Dictionary`2<object, float>::TryGetValue
 141b8f1:	mov    DWORD PTR [esp],edi
 141b8f4:	mov    DWORD PTR [esp+0x4],0x0
 141b8fc:	call   eb2617  ; ABH.GameDatas.Battle.SkillBattleDataBase::get_Model
 141b901:	test   eax,eax
 141b903:	je     141b995
 141b909:	mov    DWORD PTR [esp],eax
 141b90c:	mov    DWORD PTR [esp+0x4],0x0
 141b914:	call   6b143c  ; ABH.GameDatas.SkillGameData::get_SkillParameters
 141b919:	test   eax,eax
 141b91b:	je     141b995
 141b91d:	lea    ecx,[edi+0x40]
 141b920:	lea    edx,[ebx+0x56b88]  ; literal "charge"
 141b926:	mov    edx,DWORD PTR [edx]
 141b928:	mov    esi,DWORD PTR [esp+0x18]
 141b92c:	mov    esi,DWORD PTR [esi]
 141b92e:	mov    DWORD PTR [esp+0xc],esi
 141b932:	mov    DWORD PTR [esp+0x8],ecx
 141b936:	mov    DWORD PTR [esp+0x4],edx
 141b93a:	mov    DWORD PTR [esp],eax
 141b93d:	call   61f168  ; shared address: System.Collections.Generic.Dictionary`2<string, float>::TryGetValue | System.Collections.Generic.Dictionary`2<object, float>::TryGetValue
 141b942:	mov    DWORD PTR [esp],edi
 141b945:	mov    DWORD PTR [esp+0x4],0x0
 141b94d:	call   eb2617  ; ABH.GameDatas.Battle.SkillBattleDataBase::get_Model
 141b952:	test   eax,eax
 141b954:	je     141b995
 141b956:	mov    DWORD PTR [esp],eax
 141b959:	mov    DWORD PTR [esp+0x4],0x0
 141b961:	call   6b143c  ; ABH.GameDatas.SkillGameData::get_SkillParameters
 141b966:	test   eax,eax
 141b968:	je     141b995
 141b96a:	lea    ecx,[ebx+0x538b4]  ; literal "all"
 141b970:	mov    ecx,DWORD PTR [ecx]
 141b972:	lea    edx,[ebx+0x4a014]
 141b978:	mov    edx,DWORD PTR [edx]
 141b97a:	mov    DWORD PTR [esp+0x8],edx
 141b97e:	mov    DWORD PTR [esp+0x4],ecx
 141b982:	mov    DWORD PTR [esp],eax
 141b985:	call   61e326  ; shared address: System.Collections.Generic.Dictionary`2<string, float>::ContainsKey | System.Collections.Generic.Dictionary`2<object, float>::ContainsKey
 141b98a:	mov    BYTE PTR [edi+0x44],al
 141b98d:	lea    esp,[ebp-0xc]
 141b990:	pop    esi
 141b991:	pop    edi
 141b992:	pop    ebx
 141b993:	pop    ebp
 141b994:	ret
 141b995:	call   1fbc48
 141b99a:	call   13f24e0