
C:\Users\Adria\Downloads\epic-rust-continuation\analysis\libil2cpp-x86.so:     file format elf32-i386


Disassembly of section .text:

01412903:
 1412903:	push   ebp
 1412904:	mov    ebp,esp
 1412906:	push   ebx
 1412907:	push   edi
 1412908:	push   esi
 1412909:	and    esp,0xfffffff0
 141290c:	sub    esp,0x50
 141290f:	call   1412914
 1412914:	pop    ebx
 1412915:	add    ebx,0xaff630
 141291b:	mov    esi,DWORD PTR [ebp+0x8]
 141291e:	mov    al,BYTE PTR [ebx+0x6556e]
 1412924:	test   al,al
 1412926:	jne    141293f
 1412928:	lea    eax,[ebx-0x65d350]
 141292e:	mov    eax,DWORD PTR [eax]
 1412930:	mov    DWORD PTR [esp],eax
 1412933:	call   1ca6e8
 1412938:	mov    BYTE PTR [ebx+0x6556e],0x1
 141293f:	mov    DWORD PTR [esp],esi
 1412942:	mov    DWORD PTR [esp+0x4],0x0
 141294a:	call   eb2617  ; ABH.GameDatas.Battle.SkillBattleDataBase::get_Model
 141294f:	test   eax,eax
 1412951:	je     1412ebe
 1412957:	mov    DWORD PTR [esp],eax
 141295a:	mov    DWORD PTR [esp+0x4],0x0
 1412962:	call   6b0fbb  ; ABH.GameDatas.SkillGameData::get_Balancing
 1412967:	test   eax,eax
 1412969:	je     1412ebe
 141296f:	mov    esi,DWORD PTR [ebp+0x14]
 1412972:	mov    DWORD PTR [esp],eax
 1412975:	mov    DWORD PTR [esp+0x4],0x0
 141297d:	call   17030c1  ; ABH.Shared.BalancingData.SkillBalancingData::get_NameId
 1412982:	mov    DWORD PTR [esp+0x48],eax
 1412986:	test   esi,esi
 1412988:	je     1412ebe
 141298e:	lea    eax,[ebx+0x45874]
 1412994:	mov    DWORD PTR [esp+0x44],eax
 1412998:	mov    eax,DWORD PTR [eax]
 141299a:	mov    ecx,DWORD PTR [esi]
 141299c:	movzx  edx,WORD PTR [ecx+0xaa]
 14129a3:	test   edx,edx
 14129a5:	je     14129b6
 14129a7:	mov    edi,DWORD PTR [ecx+0x4c]
 14129aa:	xor    esi,esi
 14129ac:	cmp    DWORD PTR [edi+esi*8],eax
 14129af:	je     14129d1
 14129b1:	inc    esi
 14129b2:	cmp    esi,edx
 14129b4:	jb     14129ac
 14129b6:	mov    DWORD PTR [esp+0x4],eax
 14129ba:	mov    esi,DWORD PTR [ebp+0x14]
 14129bd:	mov    DWORD PTR [esp],esi
 14129c0:	mov    DWORD PTR [esp+0x8],0xb
 14129c8:	call   1c1964
 14129cd:	mov    ecx,eax
 14129cf:	jmp    14129df
 14129d1:	mov    eax,DWORD PTR [edi+esi*8+0x4]
 14129d5:	lea    ecx,[ecx+eax*8+0x10c]
 14129dc:	mov    esi,DWORD PTR [ebp+0x14]
 14129df:	mov    eax,DWORD PTR [ecx+0x4]
 14129e2:	mov    DWORD PTR [esp+0x4],eax
 14129e6:	mov    DWORD PTR [esp],esi
 14129e9:	call   DWORD PTR [ecx]
 14129eb:	mov    edi,eax
 14129ed:	lea    eax,[ebx+0x430e4]
 14129f3:	mov    eax,DWORD PTR [eax]
 14129f5:	test   BYTE PTR [eax+0xb2],0x1
 14129fc:	je     1412a0c
 14129fe:	cmp    DWORD PTR [eax+0x60],0x0
 1412a02:	jne    1412a0c
 1412a04:	mov    DWORD PTR [esp],eax
 1412a07:	call   1db0b8
 1412a0c:	lea    eax,[ebx+0x56ba0]  ; literal "Trigger environmental skill: "
 1412a12:	mov    eax,DWORD PTR [eax]
 1412a14:	lea    ecx,[ebx+0x56b9c]  ; literal "; Target: "
 1412a1a:	mov    ecx,DWORD PTR [ecx]
 1412a1c:	mov    DWORD PTR [esp+0x10],edi
 1412a20:	mov    DWORD PTR [esp+0xc],ecx
 1412a24:	mov    ecx,DWORD PTR [esp+0x48]
 1412a28:	mov    DWORD PTR [esp+0x8],ecx
 1412a2c:	mov    DWORD PTR [esp+0x4],eax
 1412a30:	mov    DWORD PTR [esp+0x14],0x0
 1412a38:	mov    DWORD PTR [esp],0x0
 1412a3f:	call   cc1627  ; System.String::Concat
 1412a44:	mov    DWORD PTR [esp+0x4],eax
 1412a48:	mov    DWORD PTR [esp+0x8],0x0
 1412a50:	mov    DWORD PTR [esp],0x0
 1412a57:	call   1068c69  ; DebugLog::Log
 1412a5c:	mov    eax,DWORD PTR [ebp+0x8]
 1412a5f:	mov    ecx,DWORD PTR [ebp+0x10]
 1412a62:	mov    DWORD PTR [eax+0x30],ecx
 1412a65:	mov    eax,DWORD PTR [esp+0x44]
 1412a69:	mov    eax,DWORD PTR [eax]
 1412a6b:	mov    ecx,DWORD PTR [esi]
 1412a6d:	movzx  edx,WORD PTR [ecx+0xaa]
 1412a74:	test   edx,edx
 1412a76:	je     1412a87
 1412a78:	mov    esi,DWORD PTR [ecx+0x4c]
 1412a7b:	xor    edi,edi
 1412a7d:	cmp    DWORD PTR [esi+edi*8],eax
 1412a80:	je     1412aa2
 1412a82:	inc    edi
 1412a83:	cmp    edi,edx
 1412a85:	jb     1412a7d
 1412a87:	mov    DWORD PTR [esp+0x4],eax
 1412a8b:	mov    esi,DWORD PTR [ebp+0x14]
 1412a8e:	mov    DWORD PTR [esp],esi
 1412a91:	mov    DWORD PTR [esp+0x8],0x55
 1412a99:	call   1c1964
 1412a9e:	mov    ecx,eax
 1412aa0:	jmp    1412ab0
 1412aa2:	mov    eax,DWORD PTR [esi+edi*8+0x4]
 1412aa6:	lea    ecx,[ecx+eax*8+0x35c]
 1412aad:	mov    esi,DWORD PTR [ebp+0x14]
 1412ab0:	mov    eax,DWORD PTR [ecx+0x4]
 1412ab3:	mov    DWORD PTR [esp+0x4],eax
 1412ab7:	mov    DWORD PTR [esp],esi
 1412aba:	call   DWORD PTR [ecx]
 1412abc:	test   al,al
 1412abe:	je     1412eb6
 1412ac4:	lea    eax,[ebx+0x45290]
 1412aca:	mov    eax,DWORD PTR [eax]
 1412acc:	mov    DWORD PTR [esp],eax
 1412acf:	call   20bfb2
 1412ad4:	mov    edi,eax
 1412ad6:	lea    eax,[ebx+0x49708]
 1412adc:	mov    eax,DWORD PTR [eax]
 1412ade:	mov    DWORD PTR [esp+0x4],eax
 1412ae2:	mov    DWORD PTR [esp],edi
 1412ae5:	call   4d21ef  ; System.Collections.Generic.List`1<float>::.ctor
 1412aea:	test   edi,edi
 1412aec:	je     1412ebe
 1412af2:	mov    esi,DWORD PTR [ebp+0x8]
 1412af5:	movss  xmm0,DWORD PTR [esi+0x3c]
 1412afa:	lea    eax,[ebx+0x4970c]
 1412b00:	mov    eax,DWORD PTR [eax]
 1412b02:	mov    DWORD PTR [esp+0x8],eax
 1412b06:	movss  DWORD PTR [esp+0x4],xmm0
 1412b0c:	mov    DWORD PTR [esp],edi
 1412b0f:	mov    DWORD PTR [esp+0x44],edi
 1412b13:	call   4d30f2  ; System.Collections.Generic.List`1<float>::Add
 1412b18:	lea    eax,[ebx+0x4589c]
 1412b1e:	mov    eax,DWORD PTR [eax]
 1412b20:	mov    DWORD PTR [esp],eax
 1412b23:	call   20bfb2
 1412b28:	mov    DWORD PTR [esp+0x48],eax
 1412b2c:	lea    ecx,[ebx+0x4a138]
 1412b32:	mov    ecx,DWORD PTR [ecx]
 1412b34:	mov    DWORD PTR [esp+0x4],ecx
 1412b38:	mov    DWORD PTR [esp],eax
 1412b3b:	call   4c15d9  ; shared address: System.Collections.Generic.List`1<object>::.ctor | System.Collections.Generic.List`1<string>::.ctor | System.Collections.Generic.List`1<System.Configuration.ConfigurationProperty>::.ctor | +191 other aliases
 1412b40:	lea    eax,[ebx+0x454a8]
 1412b46:	mov    eax,DWORD PTR [eax]
 1412b48:	mov    DWORD PTR [esp],eax
 1412b4b:	call   20bfb2
 1412b50:	mov    edi,eax
 1412b52:	mov    DWORD PTR [esp],edi
 1412b55:	mov    DWORD PTR [esp+0x4],0x0
 1412b5d:	call   179b034  ; ABH.Shared.Models.Generic.BattleEffect::.ctor
 1412b62:	test   edi,edi
 1412b64:	je     1412ebe
 1412b6a:	mov    DWORD PTR [esp],edi
 1412b6d:	mov    DWORD PTR [esp+0x8],0x0
 1412b75:	mov    DWORD PTR [esp+0x4],0xd
 1412b7d:	call   179af4f  ; ABH.Shared.Models.Generic.BattleEffect::set_EffectTrigger
 1412b82:	mov    DWORD PTR [esp],edi
 1412b85:	mov    DWORD PTR [esp+0x8],0x0
 1412b8d:	mov    DWORD PTR [esp+0x4],0x28
 1412b95:	call   179af2c  ; ABH.Shared.Models.Generic.BattleEffect::set_EffectType
 1412b9a:	mov    DWORD PTR [esp],esi
 1412b9d:	mov    DWORD PTR [esp+0x4],0x0
 1412ba5:	call   eb2617  ; ABH.GameDatas.Battle.SkillBattleDataBase::get_Model
 1412baa:	test   eax,eax
 1412bac:	je     1412ebe
 1412bb2:	mov    DWORD PTR [esp],eax
 1412bb5:	mov    DWORD PTR [esp+0x4],0x0
 1412bbd:	call   6b0fbb  ; ABH.GameDatas.SkillGameData::get_Balancing
 1412bc2:	test   eax,eax
 1412bc4:	je     1412ebe
 1412bca:	mov    DWORD PTR [esp],eax
 1412bcd:	mov    DWORD PTR [esp+0x4],0x0
 1412bd5:	call   17031b6  ; ABH.Shared.BalancingData.SkillBalancingData::get_EffectType
 1412bda:	mov    DWORD PTR [esp+0x4],eax
 1412bde:	mov    DWORD PTR [esp],edi
 1412be1:	mov    DWORD PTR [esp+0x8],0x0
 1412be9:	call   179affe  ; ABH.Shared.Models.Generic.BattleEffect::set_AfflicionType
 1412bee:	mov    eax,DWORD PTR [esp+0x44]
 1412bf2:	mov    DWORD PTR [esp+0x4],eax
 1412bf6:	mov    DWORD PTR [esp],edi
 1412bf9:	mov    DWORD PTR [esp+0x8],0x0
 1412c01:	call   179af95  ; ABH.Shared.Models.Generic.BattleEffect::set_Values
 1412c06:	mov    DWORD PTR [esp],esi
 1412c09:	mov    DWORD PTR [esp+0x4],0x0
 1412c11:	call   eb2617  ; ABH.GameDatas.Battle.SkillBattleDataBase::get_Model
 1412c16:	test   eax,eax
 1412c18:	je     1412ebe
 1412c1e:	mov    DWORD PTR [esp],eax
 1412c21:	mov    DWORD PTR [esp+0x4],0x0
 1412c29:	call   6b0fbb  ; ABH.GameDatas.SkillGameData::get_Balancing
 1412c2e:	test   eax,eax
 1412c30:	je     1412ebe
 1412c36:	mov    DWORD PTR [esp],eax
 1412c39:	mov    DWORD PTR [esp+0x4],0x0
 1412c41:	call   1703170  ; ABH.Shared.BalancingData.SkillBalancingData::get_EffectDuration
 1412c46:	mov    DWORD PTR [esp+0x4],eax
 1412c4a:	mov    DWORD PTR [esp],edi
 1412c4d:	mov    DWORD PTR [esp+0x8],0x0
 1412c55:	call   179af72  ; ABH.Shared.Models.Generic.BattleEffect::set_Duration
 1412c5a:	mov    DWORD PTR [esp],esi
 1412c5d:	mov    DWORD PTR [esp+0x4],0x0
 1412c65:	call   eb2617  ; ABH.GameDatas.Battle.SkillBattleDataBase::get_Model
 1412c6a:	test   eax,eax
 1412c6c:	je     1412ebe
 1412c72:	mov    DWORD PTR [esp],eax
 1412c75:	mov    DWORD PTR [esp+0x4],0x0
 1412c7d:	call   6b0fbb  ; ABH.GameDatas.SkillGameData::get_Balancing
 1412c82:	test   eax,eax
 1412c84:	je     1412ebe
 1412c8a:	mov    DWORD PTR [esp],eax
 1412c8d:	mov    DWORD PTR [esp+0x4],0x0
 1412c95:	call   17032ad  ; ABH.Shared.BalancingData.SkillBalancingData::get_EffectIconAssetId
 1412c9a:	mov    DWORD PTR [esp+0x4],eax
 1412c9e:	mov    DWORD PTR [esp],edi
 1412ca1:	mov    DWORD PTR [esp+0x8],0x0
 1412ca9:	call   179afdb  ; ABH.Shared.Models.Generic.BattleEffect::set_EffectAssetId
 1412cae:	mov    DWORD PTR [esp],esi
 1412cb1:	mov    DWORD PTR [esp+0x4],0x0
 1412cb9:	call   eb2617  ; ABH.GameDatas.Battle.SkillBattleDataBase::get_Model
 1412cbe:	test   eax,eax
 1412cc0:	je     1412ebe
 1412cc6:	mov    DWORD PTR [esp],eax
 1412cc9:	mov    DWORD PTR [esp+0x4],0x0
 1412cd1:	call   6b0fbb  ; ABH.GameDatas.SkillGameData::get_Balancing
 1412cd6:	test   eax,eax
 1412cd8:	je     1412ebe
 1412cde:	mov    DWORD PTR [esp],eax
 1412ce1:	mov    DWORD PTR [esp+0x4],0x0
 1412ce9:	call   170328a  ; ABH.Shared.BalancingData.SkillBalancingData::get_EffectIconAtlasId
 1412cee:	mov    DWORD PTR [esp+0x4],eax
 1412cf2:	mov    DWORD PTR [esp],edi
 1412cf5:	mov    DWORD PTR [esp+0x8],0x0
 1412cfd:	call   179afb8  ; ABH.Shared.Models.Generic.BattleEffect::set_EffectAtlasId
 1412d02:	mov    ecx,DWORD PTR [esp+0x48]
 1412d06:	test   ecx,ecx
 1412d08:	je     1412ebe
 1412d0e:	lea    eax,[ebx+0x4a144]
 1412d14:	mov    eax,DWORD PTR [eax]
 1412d16:	mov    DWORD PTR [esp+0x8],eax
 1412d1a:	mov    DWORD PTR [esp+0x4],edi
 1412d1e:	mov    DWORD PTR [esp],ecx
 1412d21:	call   4c23b4  ; shared address: System.Collections.Generic.List`1<object>::Add | System.Collections.Generic.List`1<string>::Add | System.Collections.Generic.List`1<System.Configuration.ConfigurationProperty>::Add | +157 other aliases
 1412d26:	mov    DWORD PTR [esp],esi
 1412d29:	mov    DWORD PTR [esp+0x4],0x0
 1412d31:	call   eb2617  ; ABH.GameDatas.Battle.SkillBattleDataBase::get_Model
 1412d36:	test   eax,eax
 1412d38:	je     1412ebe
 1412d3e:	mov    DWORD PTR [esp],eax
 1412d41:	mov    DWORD PTR [esp+0x4],0x0
 1412d49:	call   6b0fbb  ; ABH.GameDatas.SkillGameData::get_Balancing
 1412d4e:	test   eax,eax
 1412d50:	je     1412ebe
 1412d56:	mov    DWORD PTR [esp],eax
 1412d59:	mov    DWORD PTR [esp+0x4],0x0
 1412d61:	call   1703170  ; ABH.Shared.BalancingData.SkillBalancingData::get_EffectDuration
 1412d66:	mov    edi,eax
 1412d68:	mov    DWORD PTR [esp],esi
 1412d6b:	mov    DWORD PTR [esp+0x4],0x0
 1412d73:	call   eb2617  ; ABH.GameDatas.Battle.SkillBattleDataBase::get_Model
 1412d78:	test   eax,eax
 1412d7a:	je     1412ebe
 1412d80:	mov    DWORD PTR [esp],eax
 1412d83:	mov    DWORD PTR [esp+0x4],0x0
 1412d8b:	call   6b0fbb  ; ABH.GameDatas.SkillGameData::get_Balancing
 1412d90:	test   eax,eax
 1412d92:	je     1412ebe
 1412d98:	mov    DWORD PTR [esp],eax
 1412d9b:	mov    DWORD PTR [esp+0x4],0x0
 1412da3:	call   17030e4  ; ABH.Shared.BalancingData.SkillBalancingData::get_AssetId
 1412da8:	mov    DWORD PTR [esp+0x44],eax
 1412dac:	mov    DWORD PTR [esp],esi
 1412daf:	mov    DWORD PTR [esp+0x4],0x0
 1412db7:	call   eb2617  ; ABH.GameDatas.Battle.SkillBattleDataBase::get_Model
 1412dbc:	test   eax,eax
 1412dbe:	je     1412ebe
 1412dc4:	mov    DWORD PTR [esp+0x40],edi
 1412dc8:	mov    DWORD PTR [esp],eax
 1412dcb:	mov    DWORD PTR [esp+0x4],0x0
 1412dd3:	call   6b0fbb  ; ABH.GameDatas.SkillGameData::get_Balancing
 1412dd8:	test   eax,eax
 1412dda:	je     1412ebe
 1412de0:	mov    DWORD PTR [esp],eax
 1412de3:	mov    DWORD PTR [esp+0x4],0x0
 1412deb:	call   17031b6  ; ABH.Shared.BalancingData.SkillBalancingData::get_EffectType
 1412df0:	mov    DWORD PTR [esp+0x3c],eax
 1412df4:	mov    eax,DWORD PTR [esi]
 1412df6:	mov    ecx,DWORD PTR [eax+0x110]
 1412dfc:	mov    DWORD PTR [esp+0x4],ecx
 1412e00:	mov    DWORD PTR [esp],esi
 1412e03:	call   DWORD PTR [eax+0x10c]
 1412e09:	mov    DWORD PTR [esp+0x38],eax
 1412e0d:	mov    DWORD PTR [esp],esi
 1412e10:	mov    DWORD PTR [esp+0x4],0x0
 1412e18:	call   eb2617  ; ABH.GameDatas.Battle.SkillBattleDataBase::get_Model
 1412e1d:	test   eax,eax
 1412e1f:	je     1412ebe
 1412e25:	mov    DWORD PTR [esp],eax
 1412e28:	mov    DWORD PTR [esp+0x4],0x0
 1412e30:	call   6b291c  ; ABH.GameDatas.SkillGameData::get_SkillNameId
 1412e35:	mov    edi,eax
 1412e37:	lea    eax,[ebx+0x458a8]
 1412e3d:	mov    eax,DWORD PTR [eax]
 1412e3f:	mov    DWORD PTR [esp],eax
 1412e42:	call   20bfb2
 1412e47:	mov    esi,eax
 1412e49:	mov    DWORD PTR [esp+0x24],edi
 1412e4d:	mov    eax,DWORD PTR [esp+0x38]
 1412e51:	mov    DWORD PTR [esp+0x20],eax
 1412e55:	mov    eax,DWORD PTR [esp+0x3c]
 1412e59:	mov    DWORD PTR [esp+0x1c],eax
 1412e5d:	mov    eax,DWORD PTR [esp+0x44]
 1412e61:	mov    DWORD PTR [esp+0x18],eax
 1412e65:	mov    eax,DWORD PTR [ebp+0xc]
 1412e68:	mov    DWORD PTR [esp+0x14],eax
 1412e6c:	mov    eax,DWORD PTR [esp+0x40]
 1412e70:	mov    DWORD PTR [esp+0x10],eax
 1412e74:	mov    eax,DWORD PTR [esp+0x48]
 1412e78:	mov    DWORD PTR [esp+0xc],eax
 1412e7c:	mov    eax,DWORD PTR [ebp+0x14]
 1412e7f:	mov    DWORD PTR [esp+0x8],eax
 1412e83:	mov    eax,DWORD PTR [ebp+0x10]
 1412e86:	mov    DWORD PTR [esp+0x4],eax
 1412e8a:	mov    DWORD PTR [esp],esi
 1412e8d:	mov    DWORD PTR [esp+0x28],0x0
 1412e95:	call   ebd4cc  ; ABH.GameDatas.Battle.BattleEffectGameData::.ctor
 1412e9a:	test   esi,esi
 1412e9c:	je     1412ebe
 1412e9e:	mov    DWORD PTR [esp],esi
 1412ea1:	mov    DWORD PTR [esp+0x8],0x0
 1412ea9:	mov    DWORD PTR [esp+0x4],0x1
 1412eb1:	call   ebf8b0  ; ABH.GameDatas.Battle.BattleEffectGameData::AddEffect
 1412eb6:	lea    esp,[ebp-0xc]
 1412eb9:	pop    esi
 1412eba:	pop    edi
 1412ebb:	pop    ebx
 1412ebc:	pop    ebp
 1412ebd:	ret
 1412ebe:	call   1fbc48
 1412ec3:	call   13f24e0