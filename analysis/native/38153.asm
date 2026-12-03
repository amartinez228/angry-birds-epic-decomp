
C:\Users\Adria\Downloads\epic-rust-continuation\analysis\libil2cpp-x86.so:     file format elf32-i386


Disassembly of section .text:

014c0edc:
 14c0edc:	push   ebp
 14c0edd:	mov    ebp,esp
 14c0edf:	push   ebx
 14c0ee0:	push   edi
 14c0ee1:	push   esi
 14c0ee2:	and    esp,0xfffffff0
 14c0ee5:	sub    esp,0x20
 14c0ee8:	call   14c0eed
 14c0eed:	pop    ebx
 14c0eee:	add    ebx,0xa51057
 14c0ef4:	mov    edi,DWORD PTR [ebp+0xc]
 14c0ef7:	mov    esi,DWORD PTR [ebp+0x8]
 14c0efa:	mov    al,BYTE PTR [ebx+0x65a53]
 14c0f00:	test   al,al
 14c0f02:	jne    14c0f1b
 14c0f04:	lea    eax,[ebx-0x665d7c]
 14c0f0a:	mov    eax,DWORD PTR [eax]
 14c0f0c:	mov    DWORD PTR [esp],eax
 14c0f0f:	call   1ca6e8
 14c0f14:	mov    BYTE PTR [ebx+0x65a53],0x1
 14c0f1b:	mov    DWORD PTR [esp+0x4],edi
 14c0f1f:	mov    DWORD PTR [esp],esi
 14c0f22:	mov    DWORD PTR [esp+0x8],0x0
 14c0f2a:	call   eb2518  ; ABH.GameDatas.Battle.SkillBattleDataBase::Init
 14c0f2f:	mov    DWORD PTR [esp],esi
 14c0f32:	mov    DWORD PTR [esp+0x4],0x0
 14c0f3a:	call   eb2617  ; ABH.GameDatas.Battle.SkillBattleDataBase::get_Model
 14c0f3f:	test   eax,eax
 14c0f41:	je     14c0fd5
 14c0f47:	mov    DWORD PTR [esp],eax
 14c0f4a:	mov    DWORD PTR [esp+0x4],0x0
 14c0f52:	call   6b143c  ; ABH.GameDatas.SkillGameData::get_SkillParameters
 14c0f57:	test   eax,eax
 14c0f59:	je     14c0fd5
 14c0f5b:	lea    ecx,[esi+0x3c]
 14c0f5e:	lea    edx,[ebx+0x56b70]  ; literal "health_in_percent"
 14c0f64:	mov    edx,DWORD PTR [edx]
 14c0f66:	lea    edi,[ebx+0x4a034]
 14c0f6c:	mov    edi,DWORD PTR [edi]
 14c0f6e:	mov    DWORD PTR [esp+0xc],edi
 14c0f72:	mov    DWORD PTR [esp+0x8],ecx
 14c0f76:	mov    DWORD PTR [esp+0x4],edx
 14c0f7a:	mov    DWORD PTR [esp],eax
 14c0f7d:	call   61f168  ; shared address: System.Collections.Generic.Dictionary`2<string, float>::TryGetValue | System.Collections.Generic.Dictionary`2<object, float>::TryGetValue
 14c0f82:	mov    DWORD PTR [esp],esi
 14c0f85:	mov    DWORD PTR [esp+0x4],0x0
 14c0f8d:	call   eb2617  ; ABH.GameDatas.Battle.SkillBattleDataBase::get_Model
 14c0f92:	test   eax,eax
 14c0f94:	je     14c0fd5
 14c0f96:	mov    DWORD PTR [esp],eax
 14c0f99:	mov    DWORD PTR [esp+0x4],0x0
 14c0fa1:	call   6b143c  ; ABH.GameDatas.SkillGameData::get_SkillParameters
 14c0fa6:	test   eax,eax
 14c0fa8:	je     14c0fd5
 14c0faa:	lea    ecx,[ebx+0x538b4]  ; literal "all"
 14c0fb0:	mov    ecx,DWORD PTR [ecx]
 14c0fb2:	lea    edx,[ebx+0x4a014]
 14c0fb8:	mov    edx,DWORD PTR [edx]
 14c0fba:	mov    DWORD PTR [esp+0x8],edx
 14c0fbe:	mov    DWORD PTR [esp+0x4],ecx
 14c0fc2:	mov    DWORD PTR [esp],eax
 14c0fc5:	call   61e326  ; shared address: System.Collections.Generic.Dictionary`2<string, float>::ContainsKey | System.Collections.Generic.Dictionary`2<object, float>::ContainsKey
 14c0fca:	mov    BYTE PTR [esi+0x48],al
 14c0fcd:	lea    esp,[ebp-0xc]
 14c0fd0:	pop    esi
 14c0fd1:	pop    edi
 14c0fd2:	pop    ebx
 14c0fd3:	pop    ebp
 14c0fd4:	ret
 14c0fd5:	call   1fbc48
 14c0fda:	call   14bbc4c