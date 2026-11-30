
C:\Users\Adria\Downloads\epic-rust-continuation\analysis\libil2cpp-x86.so:     file format elf32-i386


Disassembly of section .text:

014bbda9:
 14bbda9:	push   ebp
 14bbdaa:	mov    ebp,esp
 14bbdac:	push   ebx
 14bbdad:	push   edi
 14bbdae:	push   esi
 14bbdaf:	and    esp,0xfffffff0
 14bbdb2:	sub    esp,0x20
 14bbdb5:	call   14bbdba
 14bbdba:	pop    ebx
 14bbdbb:	add    ebx,0xa5618a
 14bbdc1:	mov    esi,DWORD PTR [ebp+0xc]
 14bbdc4:	mov    edi,DWORD PTR [ebp+0x8]
 14bbdc7:	mov    al,BYTE PTR [ebx+0x65a38]
 14bbdcd:	test   al,al
 14bbdcf:	jne    14bbde8
 14bbdd1:	lea    eax,[ebx-0x665dc4]
 14bbdd7:	mov    eax,DWORD PTR [eax]
 14bbdd9:	mov    DWORD PTR [esp],eax
 14bbddc:	call   1ca6e8
 14bbde1:	mov    BYTE PTR [ebx+0x65a38],0x1
 14bbde8:	mov    DWORD PTR [esp+0x4],esi
 14bbdec:	mov    DWORD PTR [esp],edi
 14bbdef:	mov    DWORD PTR [esp+0x8],0x0
 14bbdf7:	call   eb2518  ; ABH.GameDatas.Battle.SkillBattleDataBase::Init
 14bbdfc:	mov    DWORD PTR [esp],edi
 14bbdff:	mov    DWORD PTR [esp+0x4],0x0
 14bbe07:	call   eb2617  ; ABH.GameDatas.Battle.SkillBattleDataBase::get_Model
 14bbe0c:	test   eax,eax
 14bbe0e:	je     14bbfe0
 14bbe14:	mov    DWORD PTR [esp],eax
 14bbe17:	mov    DWORD PTR [esp+0x4],0x0
 14bbe1f:	call   6b143c  ; ABH.GameDatas.SkillGameData::get_SkillParameters
 14bbe24:	test   eax,eax
 14bbe26:	je     14bbfe0
 14bbe2c:	lea    ecx,[edi+0x3c]
 14bbe2f:	lea    edx,[ebx+0x56b70]  ; literal "health_in_percent"
 14bbe35:	mov    edx,DWORD PTR [edx]
 14bbe37:	lea    esi,[ebx+0x4a034]
 14bbe3d:	mov    DWORD PTR [esp+0x18],esi
 14bbe41:	mov    esi,DWORD PTR [esi]
 14bbe43:	mov    DWORD PTR [esp+0xc],esi
 14bbe47:	mov    DWORD PTR [esp+0x8],ecx
 14bbe4b:	mov    DWORD PTR [esp+0x4],edx
 14bbe4f:	mov    DWORD PTR [esp],eax
 14bbe52:	call   61f168  ; shared address: System.Collections.Generic.Dictionary`2<string, float>::TryGetValue | System.Collections.Generic.Dictionary`2<object, float>::TryGetValue
 14bbe57:	mov    DWORD PTR [esp],edi
 14bbe5a:	mov    DWORD PTR [esp+0x4],0x0
 14bbe62:	call   eb2617  ; ABH.GameDatas.Battle.SkillBattleDataBase::get_Model
 14bbe67:	test   eax,eax
 14bbe69:	je     14bbfe0
 14bbe6f:	mov    DWORD PTR [esp],eax
 14bbe72:	mov    DWORD PTR [esp+0x4],0x0
 14bbe7a:	call   6b143c  ; ABH.GameDatas.SkillGameData::get_SkillParameters
 14bbe7f:	test   eax,eax
 14bbe81:	je     14bbfe0
 14bbe87:	lea    ecx,[edi+0x44]
 14bbe8a:	lea    edx,[ebx+0x56b88]  ; literal "charge"
 14bbe90:	mov    edx,DWORD PTR [edx]
 14bbe92:	mov    esi,DWORD PTR [esp+0x18]
 14bbe96:	mov    esi,DWORD PTR [esi]
 14bbe98:	mov    DWORD PTR [esp+0xc],esi
 14bbe9c:	mov    esi,edi
 14bbe9e:	mov    DWORD PTR [esp+0x8],ecx
 14bbea2:	mov    DWORD PTR [esp+0x4],edx
 14bbea6:	mov    DWORD PTR [esp],eax
 14bbea9:	call   61f168  ; shared address: System.Collections.Generic.Dictionary`2<string, float>::TryGetValue | System.Collections.Generic.Dictionary`2<object, float>::TryGetValue
 14bbeae:	mov    DWORD PTR [esp],esi
 14bbeb1:	mov    DWORD PTR [esp+0x4],0x0
 14bbeb9:	call   eb2617  ; ABH.GameDatas.Battle.SkillBattleDataBase::get_Model
 14bbebe:	test   eax,eax
 14bbec0:	je     14bbfe0
 14bbec6:	mov    DWORD PTR [esp],eax
 14bbec9:	mov    DWORD PTR [esp+0x4],0x0
 14bbed1:	call   6b143c  ; ABH.GameDatas.SkillGameData::get_SkillParameters
 14bbed6:	test   eax,eax
 14bbed8:	je     14bbfe0
 14bbede:	lea    ecx,[ebx+0x538b4]  ; literal "all"
 14bbee4:	mov    ecx,DWORD PTR [ecx]
 14bbee6:	lea    edi,[ebx+0x4a014]
 14bbeec:	mov    edx,DWORD PTR [edi]
 14bbeee:	mov    DWORD PTR [esp+0x8],edx
 14bbef2:	mov    DWORD PTR [esp+0x4],ecx
 14bbef6:	mov    DWORD PTR [esp],eax
 14bbef9:	call   61e326  ; shared address: System.Collections.Generic.Dictionary`2<string, float>::ContainsKey | System.Collections.Generic.Dictionary`2<object, float>::ContainsKey
 14bbefe:	mov    BYTE PTR [esi+0x48],al
 14bbf01:	mov    DWORD PTR [esp],esi
 14bbf04:	mov    DWORD PTR [esp+0x4],0x0
 14bbf0c:	call   eb2617  ; ABH.GameDatas.Battle.SkillBattleDataBase::get_Model
 14bbf11:	test   eax,eax
 14bbf13:	je     14bbfe0
 14bbf19:	mov    DWORD PTR [esp],eax
 14bbf1c:	mov    DWORD PTR [esp+0x4],0x0
 14bbf24:	call   6b143c  ; ABH.GameDatas.SkillGameData::get_SkillParameters
 14bbf29:	test   eax,eax
 14bbf2b:	je     14bbfe0
 14bbf31:	lea    ecx,[ebx+0x56df4]  ; literal "self"
 14bbf37:	mov    ecx,DWORD PTR [ecx]
 14bbf39:	mov    edx,DWORD PTR [edi]
 14bbf3b:	mov    DWORD PTR [esp+0x8],edx
 14bbf3f:	mov    DWORD PTR [esp+0x4],ecx
 14bbf43:	mov    DWORD PTR [esp],eax
 14bbf46:	call   61e326  ; shared address: System.Collections.Generic.Dictionary`2<string, float>::ContainsKey | System.Collections.Generic.Dictionary`2<object, float>::ContainsKey
 14bbf4b:	mov    BYTE PTR [esi+0x49],al
 14bbf4e:	mov    DWORD PTR [esp],esi
 14bbf51:	mov    DWORD PTR [esp+0x4],0x0
 14bbf59:	call   eb2617  ; ABH.GameDatas.Battle.SkillBattleDataBase::get_Model
 14bbf5e:	test   eax,eax
 14bbf60:	je     14bbfe0
 14bbf62:	mov    DWORD PTR [esp],eax
 14bbf65:	mov    DWORD PTR [esp+0x4],0x0
 14bbf6d:	call   6b143c  ; ABH.GameDatas.SkillGameData::get_SkillParameters
 14bbf72:	test   eax,eax
 14bbf74:	je     14bbfe0
 14bbf76:	lea    ecx,[ebx+0x56e18]  ; literal "revive"
 14bbf7c:	mov    ecx,DWORD PTR [ecx]
 14bbf7e:	mov    edx,DWORD PTR [edi]
 14bbf80:	mov    DWORD PTR [esp+0x8],edx
 14bbf84:	mov    DWORD PTR [esp+0x4],ecx
 14bbf88:	mov    DWORD PTR [esp],eax
 14bbf8b:	call   61e326  ; shared address: System.Collections.Generic.Dictionary`2<string, float>::ContainsKey | System.Collections.Generic.Dictionary`2<object, float>::ContainsKey
 14bbf90:	mov    BYTE PTR [esi+0x4a],al
 14bbf93:	mov    DWORD PTR [esp],esi
 14bbf96:	mov    DWORD PTR [esp+0x4],0x0
 14bbf9e:	call   eb2617  ; ABH.GameDatas.Battle.SkillBattleDataBase::get_Model
 14bbfa3:	test   eax,eax
 14bbfa5:	je     14bbfe0
 14bbfa7:	mov    DWORD PTR [esp],eax
 14bbfaa:	mov    DWORD PTR [esp+0x4],0x0
 14bbfb2:	call   6b143c  ; ABH.GameDatas.SkillGameData::get_SkillParameters
 14bbfb7:	test   eax,eax
 14bbfb9:	je     14bbfe0
 14bbfbb:	lea    ecx,[ebx+0x56df0]  ; literal "invoker"
 14bbfc1:	mov    ecx,DWORD PTR [ecx]
 14bbfc3:	mov    edx,DWORD PTR [edi]
 14bbfc5:	mov    DWORD PTR [esp+0x8],edx
 14bbfc9:	mov    DWORD PTR [esp+0x4],ecx
 14bbfcd:	mov    DWORD PTR [esp],eax
 14bbfd0:	call   61e326  ; shared address: System.Collections.Generic.Dictionary`2<string, float>::ContainsKey | System.Collections.Generic.Dictionary`2<object, float>::ContainsKey
 14bbfd5:	mov    BYTE PTR [esi+0x4b],al
 14bbfd8:	lea    esp,[ebp-0xc]
 14bbfdb:	pop    esi
 14bbfdc:	pop    edi
 14bbfdd:	pop    ebx
 14bbfde:	pop    ebp
 14bbfdf:	ret
 14bbfe0:	call   1fbc48
 14bbfe5:	call   14bbc4c