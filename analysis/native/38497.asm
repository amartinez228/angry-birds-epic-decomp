
C:\Users\Adria\Downloads\epic-rust\analysis\libil2cpp-x86.so:     file format elf32-i386


Disassembly of section .text:

014bab8a:
 14bab8a:	push   ebp
 14bab8b:	mov    ebp,esp
 14bab8d:	push   ebx
 14bab8e:	push   edi
 14bab8f:	push   esi
 14bab90:	and    esp,0xfffffff0
 14bab93:	sub    esp,0x90
 14bab99:	call   14bab9e
 14bab9e:	pop    ebx
 14bab9f:	add    ebx,0xa573a6
 14baba5:	mov    edi,DWORD PTR [ebp+0x8]
 14baba8:	mov    al,BYTE PTR [ebx+0x65a35]
 14babae:	test   al,al
 14babb0:	jne    14babc9
 14babb2:	lea    eax,[ebx-0x6582f4]
 14babb8:	mov    eax,DWORD PTR [eax]
 14babba:	mov    DWORD PTR [esp],eax
 14babbd:	call   1ca6e8
 14babc2:	mov    BYTE PTR [ebx+0x65a35],0x1
 14babc9:	mov    eax,DWORD PTR [edi+0x30]
 14babcc:	mov    DWORD PTR [edi+0x30],0xffffffff
 14babd3:	cmp    eax,0x1
 14babd6:	jne    14bb497
 14babdc:	mov    eax,DWORD PTR [edi+0x24]
 14babdf:	test   eax,eax
 14babe1:	je     14bbb67
 14babe7:	mov    eax,DWORD PTR [eax+0x34]
 14babea:	test   eax,eax
 14babec:	je     14bbb67
 14babf2:	lea    ecx,[ebx+0x4a228]
 14babf8:	mov    ecx,DWORD PTR [ecx]
 14babfa:	mov    DWORD PTR [esp+0x8],ecx
 14babfe:	mov    DWORD PTR [esp+0x4],eax
 14bac02:	lea    eax,[esp+0x78]
 14bac06:	mov    DWORD PTR [esp],eax
 14bac09:	call   4c350f  ; shared address: System.Collections.Generic.List`1<object>::GetEnumerator | System.Collections.Generic.List`1<System.Configuration.ConfigurationProperty>::GetEnumerator | System.Collections.Generic.List`1<System.Net.Cookie>::GetEnumerator | +129 other aliases
 14bac0e:	sub    esp,0x4
 14bac11:	lea    eax,[edi+0x14]
 14bac14:	mov    DWORD PTR [esp+0x58],eax
 14bac18:	movsd  xmm0,QWORD PTR [esp+0x78]
 14bac1e:	movsd  xmm1,QWORD PTR [esp+0x80]
 14bac27:	movsd  QWORD PTR [edi+0x1c],xmm1
 14bac2c:	movsd  QWORD PTR [edi+0x14],xmm0
 14bac31:	mov    esi,edi
 14bac33:	lea    eax,[ebx+0x4a230]
 14bac39:	mov    DWORD PTR [esp+0x50],eax
 14bac3d:	movss  xmm0,DWORD PTR [ebx-0x64fc2c]
 14bac45:	movss  DWORD PTR [esp+0x54],xmm0
 14bac4b:	mov    DWORD PTR [esp+0x68],ebx
 14bac4f:	mov    eax,DWORD PTR [esp+0x50]
 14bac53:	mov    eax,DWORD PTR [eax]
 14bac55:	mov    DWORD PTR [esp+0x4],eax
 14bac59:	mov    eax,DWORD PTR [esp+0x58]
 14bac5d:	mov    DWORD PTR [esp],eax
 14bac60:	mov    ebx,DWORD PTR [esp+0x68]
 14bac64:	call   447e4e
 14bac69:	test   al,al
 14bac6b:	je     14bb926
 14bac71:	mov    ebx,DWORD PTR [esp+0x68]
 14bac75:	lea    eax,[ebx+0x4a22c]
 14bac7b:	mov    eax,DWORD PTR [eax]
 14bac7d:	mov    DWORD PTR [esp+0x4],eax
 14bac81:	mov    eax,DWORD PTR [esp+0x58]
 14bac85:	mov    DWORD PTR [esp],eax
 14bac88:	call   447f1e
 14bac8d:	mov    DWORD PTR [esp+0x5c],eax
 14bac91:	mov    ecx,DWORD PTR [esi+0x24]
 14bac94:	test   ecx,ecx
 14bac96:	je     14bb937
 14bac9c:	movss  xmm0,DWORD PTR [ecx+0x3c]
 14baca1:	movss  DWORD PTR [esp+0x4c],xmm0
 14baca7:	movss  xmm0,DWORD PTR [ecx+0x50]
 14bacac:	xorps  xmm1,xmm1
 14bacaf:	ucomiss xmm0,xmm1
 14bacb2:	jae    14bad06
 14bacb4:	mov    ecx,DWORD PTR [esp+0x5c]
 14bacb8:	test   ecx,ecx
 14bacba:	je     14bb95d
 14bacc0:	mov    eax,DWORD PTR [esp+0x68]
 14bacc4:	lea    eax,[eax+0x45874]
 14bacca:	mov    eax,DWORD PTR [eax]
 14baccc:	mov    ecx,DWORD PTR [ecx]
 14bacce:	movzx  edx,WORD PTR [ecx+0xaa]
 14bacd5:	test   edx,edx
 14bacd7:	je     14bace8
 14bacd9:	mov    esi,DWORD PTR [ecx+0x4c]
 14bacdc:	xor    edi,edi
 14bacde:	cmp    DWORD PTR [esi+edi*8],eax
 14bace1:	je     14bad53
 14bace3:	inc    edi
 14bace4:	cmp    edi,edx
 14bace6:	jb     14bacde
 14bace8:	mov    DWORD PTR [esp+0x4],eax
 14bacec:	mov    eax,DWORD PTR [esp+0x5c]
 14bacf0:	mov    DWORD PTR [esp],eax
 14bacf3:	mov    DWORD PTR [esp+0x8],0x19
 14bacfb:	mov    ebx,DWORD PTR [esp+0x68]
 14bacff:	call   1c1964
 14bad04:	jmp    14bad5e
 14bad06:	mov    edi,DWORD PTR [ecx+0x30]
 14bad09:	test   edi,edi
 14bad0b:	je     14bb96b
 14bad11:	mov    eax,DWORD PTR [esp+0x68]
 14bad15:	lea    eax,[eax+0x45874]
 14bad1b:	mov    eax,DWORD PTR [eax]
 14bad1d:	mov    ecx,DWORD PTR [edi]
 14bad1f:	movzx  edx,WORD PTR [ecx+0xaa]
 14bad26:	test   edx,edx
 14bad28:	je     14bad39
 14bad2a:	mov    esi,DWORD PTR [ecx+0x4c]
 14bad2d:	xor    ebx,ebx
 14bad2f:	cmp    DWORD PTR [esi+ebx*8],eax
 14bad32:	je     14bad80
 14bad34:	inc    ebx
 14bad35:	cmp    ebx,edx
 14bad37:	jb     14bad2f
 14bad39:	mov    DWORD PTR [esp+0x4],eax
 14bad3d:	mov    DWORD PTR [esp],edi
 14bad40:	mov    DWORD PTR [esp+0x8],0x19
 14bad48:	mov    ebx,DWORD PTR [esp+0x68]
 14bad4c:	call   1c1964
 14bad51:	jmp    14bad8b
 14bad53:	mov    eax,DWORD PTR [esi+edi*8+0x4]
 14bad57:	lea    eax,[ecx+eax*8+0x17c]
 14bad5e:	mov    ecx,DWORD PTR [eax]
 14bad60:	mov    eax,DWORD PTR [eax+0x4]
 14bad63:	mov    DWORD PTR [esp+0x4],eax
 14bad67:	mov    eax,DWORD PTR [esp+0x5c]
 14bad6b:	mov    DWORD PTR [esp],eax
 14bad6e:	mov    ebx,DWORD PTR [esp+0x68]
 14bad72:	call   ecx
 14bad74:	fstp   DWORD PTR [esp+0x70]
 14bad78:	movss  xmm0,DWORD PTR [esp+0x70]
 14bad7e:	jmp    14bada7
 14bad80:	mov    eax,DWORD PTR [esi+ebx*8+0x4]
 14bad84:	lea    eax,[ecx+eax*8+0x17c]
 14bad8b:	mov    ecx,DWORD PTR [eax]
 14bad8d:	mov    eax,DWORD PTR [eax+0x4]
 14bad90:	mov    DWORD PTR [esp+0x4],eax
 14bad94:	mov    DWORD PTR [esp],edi
 14bad97:	mov    ebx,DWORD PTR [esp+0x68]
 14bad9b:	call   ecx
 14bad9d:	fstp   DWORD PTR [esp+0x74]
 14bada1:	movss  xmm0,DWORD PTR [esp+0x74]
 14bada7:	mov    edi,DWORD PTR [esp+0x5c]
 14badab:	test   edi,edi
 14badad:	mov    ebx,DWORD PTR [esp+0x68]
 14badb1:	je     14bb945
 14badb7:	lea    eax,[ebx+0x45874]
 14badbd:	mov    DWORD PTR [esp+0x44],eax
 14badc1:	mov    eax,DWORD PTR [eax]
 14badc3:	mov    ecx,DWORD PTR [edi]
 14badc5:	movzx  edx,WORD PTR [ecx+0xaa]
 14badcc:	test   edx,edx
 14badce:	je     14baddf
 14badd0:	mov    esi,DWORD PTR [ecx+0x4c]
 14badd3:	xor    ebx,ebx
 14badd5:	cmp    DWORD PTR [esi+ebx*8],eax
 14badd8:	je     14badff
 14badda:	inc    ebx
 14baddb:	cmp    ebx,edx
 14baddd:	jb     14badd5
 14baddf:	movss  DWORD PTR [esp+0x48],xmm0
 14bade5:	mov    DWORD PTR [esp+0x4],eax
 14bade9:	mov    DWORD PTR [esp],edi
 14badec:	mov    DWORD PTR [esp+0x8],0x70
 14badf4:	mov    ebx,DWORD PTR [esp+0x68]
 14badf8:	call   1c1964
 14badfd:	jmp    14bae10
 14badff:	movss  DWORD PTR [esp+0x48],xmm0
 14bae05:	mov    eax,DWORD PTR [esi+ebx*8+0x4]
 14bae09:	lea    eax,[ecx+eax*8+0x434]
 14bae10:	movss  xmm0,DWORD PTR [esp+0x4c]
 14bae16:	mulss  xmm0,DWORD PTR [esp+0x48]
 14bae1c:	divss  xmm0,DWORD PTR [esp+0x54]
 14bae22:	mov    ecx,DWORD PTR [eax]
 14bae24:	mov    eax,DWORD PTR [eax+0x4]
 14bae27:	mov    DWORD PTR [esp+0xc],eax
 14bae2b:	mov    DWORD PTR [esp+0x8],edi
 14bae2f:	movss  DWORD PTR [esp+0x4],xmm0
 14bae35:	mov    DWORD PTR [esp],edi
 14bae38:	mov    ebx,DWORD PTR [esp+0x68]
 14bae3c:	call   ecx
 14bae3e:	mov    DWORD PTR [esp+0x4],0x0
 14bae46:	mov    DWORD PTR [esp],0x0
 14bae4d:	mov    ebx,DWORD PTR [esp+0x68]
 14bae51:	call   167eb9e  ; UnityEngine.Random::get_value
 14bae56:	fstp   DWORD PTR [esp+0x6c]
 14bae5a:	mov    eax,DWORD PTR [ebp+0x8]
 14bae5d:	mov    eax,DWORD PTR [eax+0x24]
 14bae60:	test   eax,eax
 14bae62:	je     14bb94f
 14bae68:	movss  xmm0,DWORD PTR [eax+0x44]
 14bae6d:	divss  xmm0,DWORD PTR [esp+0x54]
 14bae73:	ucomiss xmm0,DWORD PTR [esp+0x6c]
 14bae78:	jb     14bb412
 14bae7e:	mov    eax,DWORD PTR [esp+0x44]
 14bae82:	mov    eax,DWORD PTR [eax]
 14bae84:	mov    ecx,DWORD PTR [esp+0x5c]
 14bae88:	mov    ecx,DWORD PTR [ecx]
 14bae8a:	movzx  edx,WORD PTR [ecx+0xaa]
 14bae91:	test   edx,edx
 14bae93:	je     14baea4
 14bae95:	mov    esi,DWORD PTR [ecx+0x4c]
 14bae98:	xor    edi,edi
 14bae9a:	cmp    DWORD PTR [esi+edi*8],eax
 14bae9d:	je     14baec2
 14bae9f:	inc    edi
 14baea0:	cmp    edi,edx
 14baea2:	jb     14bae9a
 14baea4:	mov    DWORD PTR [esp+0x4],eax
 14baea8:	mov    eax,DWORD PTR [esp+0x5c]
 14baeac:	mov    DWORD PTR [esp],eax
 14baeaf:	mov    DWORD PTR [esp+0x8],0x11
 14baeb7:	mov    ebx,DWORD PTR [esp+0x68]
 14baebb:	call   1c1964
 14baec0:	jmp    14baecd
 14baec2:	mov    eax,DWORD PTR [esi+edi*8+0x4]
 14baec6:	lea    eax,[ecx+eax*8+0x13c]
 14baecd:	mov    ecx,DWORD PTR [eax]
 14baecf:	mov    eax,DWORD PTR [eax+0x4]
 14baed2:	mov    DWORD PTR [esp+0x4],eax
 14baed6:	mov    eax,DWORD PTR [esp+0x5c]
 14baeda:	mov    DWORD PTR [esp],eax
 14baedd:	mov    ebx,DWORD PTR [esp+0x68]
 14baee1:	call   ecx
 14baee3:	test   eax,eax
 14baee5:	je     14bb987
 14baeeb:	mov    DWORD PTR [esp],eax
 14baeee:	mov    DWORD PTR [esp+0x4],0x0
 14baef6:	mov    ebx,DWORD PTR [esp+0x68]
 14baefa:	call   8de7cd  ; CharacterControllerBattleGroundBase::PlayCheerCharacter
 14baeff:	fstp   st(0)
 14baf01:	mov    ebx,DWORD PTR [esp+0x68]
 14baf05:	lea    eax,[ebx+0x45290]
 14baf0b:	mov    eax,DWORD PTR [eax]
 14baf0d:	mov    DWORD PTR [esp],eax
 14baf10:	call   20bfb2
 14baf15:	mov    edi,eax
 14baf17:	mov    ebx,DWORD PTR [esp+0x68]
 14baf1b:	lea    eax,[ebx+0x49708]
 14baf21:	mov    eax,DWORD PTR [eax]
 14baf23:	mov    DWORD PTR [esp+0x4],eax
 14baf27:	mov    DWORD PTR [esp],edi
 14baf2a:	call   4d21ef  ; System.Collections.Generic.List`1<float>::.ctor
 14baf2f:	mov    eax,DWORD PTR [ebp+0x8]
 14baf32:	mov    eax,DWORD PTR [eax+0x24]
 14baf35:	test   eax,eax
 14baf37:	je     14bb995
 14baf3d:	test   edi,edi
 14baf3f:	je     14bb9a3
 14baf45:	movss  xmm0,DWORD PTR [eax+0x48]
 14baf4a:	mov    ebx,DWORD PTR [esp+0x68]
 14baf4e:	lea    esi,[ebx+0x4970c]
 14baf54:	mov    eax,DWORD PTR [esi]
 14baf56:	mov    DWORD PTR [esp+0x8],eax
 14baf5a:	movss  DWORD PTR [esp+0x4],xmm0
 14baf60:	mov    DWORD PTR [esp],edi
 14baf63:	call   4d30f2  ; System.Collections.Generic.List`1<float>::Add
 14baf68:	mov    eax,DWORD PTR [ebp+0x8]
 14baf6b:	mov    eax,DWORD PTR [eax+0x24]
 14baf6e:	test   eax,eax
 14baf70:	je     14bb9b1
 14baf76:	movss  xmm0,DWORD PTR [eax+0x50]
 14baf7b:	mov    eax,DWORD PTR [esi]
 14baf7d:	mov    DWORD PTR [esp+0x8],eax
 14baf81:	movss  DWORD PTR [esp+0x4],xmm0
 14baf87:	mov    DWORD PTR [esp],edi
 14baf8a:	mov    ebx,DWORD PTR [esp+0x68]
 14baf8e:	call   4d30f2  ; System.Collections.Generic.List`1<float>::Add
 14baf93:	mov    eax,DWORD PTR [ebp+0x8]
 14baf96:	mov    eax,DWORD PTR [eax+0xc]
 14baf99:	mov    DWORD PTR [esp+0x44],eax
 14baf9d:	mov    ebx,DWORD PTR [esp+0x68]
 14bafa1:	lea    eax,[ebx+0x4589c]
 14bafa7:	mov    eax,DWORD PTR [eax]
 14bafa9:	mov    DWORD PTR [esp],eax
 14bafac:	call   20bfb2
 14bafb1:	mov    DWORD PTR [esp+0x48],eax
 14bafb5:	mov    ebx,DWORD PTR [esp+0x68]
 14bafb9:	lea    eax,[ebx+0x4a138]
 14bafbf:	mov    eax,DWORD PTR [eax]
 14bafc1:	mov    DWORD PTR [esp+0x4],eax
 14bafc5:	mov    eax,DWORD PTR [esp+0x48]
 14bafc9:	mov    DWORD PTR [esp],eax
 14bafcc:	call   4c15d9  ; shared address: System.Collections.Generic.List`1<object>::.ctor | System.Collections.Generic.List`1<string>::.ctor | System.Collections.Generic.List`1<System.Configuration.ConfigurationProperty>::.ctor | +191 other aliases
 14bafd1:	mov    ebx,DWORD PTR [esp+0x68]
 14bafd5:	lea    eax,[ebx+0x454a8]
 14bafdb:	mov    eax,DWORD PTR [eax]
 14bafdd:	mov    DWORD PTR [esp],eax
 14bafe0:	call   20bfb2
 14bafe5:	mov    esi,eax
 14bafe7:	mov    DWORD PTR [esp],esi
 14bafea:	mov    DWORD PTR [esp+0x4],0x0
 14baff2:	mov    ebx,DWORD PTR [esp+0x68]
 14baff6:	call   179b034  ; ABH.Shared.Models.Generic.BattleEffect::.ctor
 14baffb:	test   esi,esi
 14baffd:	je     14bb9bf
 14bb003:	mov    DWORD PTR [esp],esi
 14bb006:	mov    DWORD PTR [esp+0x4c],esi
 14bb00a:	mov    DWORD PTR [esp+0x8],0x0
 14bb012:	mov    DWORD PTR [esp+0x4],0x4
 14bb01a:	mov    ebx,DWORD PTR [esp+0x68]
 14bb01e:	call   179af4f  ; ABH.Shared.Models.Generic.BattleEffect::set_EffectTrigger
 14bb023:	mov    eax,DWORD PTR [esp+0x4c]
 14bb027:	mov    DWORD PTR [esp],eax
 14bb02a:	mov    DWORD PTR [esp+0x8],0x0
 14bb032:	mov    DWORD PTR [esp+0x4],0x8
 14bb03a:	mov    ebx,DWORD PTR [esp+0x68]
 14bb03e:	call   179af2c  ; ABH.Shared.Models.Generic.BattleEffect::set_EffectType
 14bb043:	mov    DWORD PTR [esp+0x4],edi
 14bb047:	mov    eax,DWORD PTR [esp+0x4c]
 14bb04b:	mov    DWORD PTR [esp],eax
 14bb04e:	mov    DWORD PTR [esp+0x8],0x0
 14bb056:	mov    ebx,DWORD PTR [esp+0x68]
 14bb05a:	call   179af95  ; ABH.Shared.Models.Generic.BattleEffect::set_Values
 14bb05f:	mov    ecx,DWORD PTR [ebp+0x8]
 14bb062:	mov    eax,DWORD PTR [ecx+0x24]
 14bb065:	test   eax,eax
 14bb067:	je     14bb9cd
 14bb06d:	mov    esi,ecx
 14bb06f:	mov    DWORD PTR [esp],eax
 14bb072:	mov    DWORD PTR [esp+0x4],0x0
 14bb07a:	mov    ebx,DWORD PTR [esp+0x68]
 14bb07e:	call   eb2617  ; ABH.GameDatas.Battle.SkillBattleDataBase::get_Model
 14bb083:	test   eax,eax
 14bb085:	je     14bb9db
 14bb08b:	mov    DWORD PTR [esp],eax
 14bb08e:	mov    DWORD PTR [esp+0x4],0x0
 14bb096:	mov    ebx,DWORD PTR [esp+0x68]
 14bb09a:	call   6b0fbb  ; ABH.GameDatas.SkillGameData::get_Balancing
 14bb09f:	test   eax,eax
 14bb0a1:	je     14bb9e9
 14bb0a7:	mov    DWORD PTR [esp],eax
 14bb0aa:	mov    DWORD PTR [esp+0x4],0x0
 14bb0b2:	mov    ebx,DWORD PTR [esp+0x68]
 14bb0b6:	call   17031b6  ; ABH.Shared.BalancingData.SkillBalancingData::get_EffectType
 14bb0bb:	mov    DWORD PTR [esp+0x4],eax
 14bb0bf:	mov    eax,DWORD PTR [esp+0x4c]
 14bb0c3:	mov    DWORD PTR [esp],eax
 14bb0c6:	mov    DWORD PTR [esp+0x8],0x0
 14bb0ce:	mov    ebx,DWORD PTR [esp+0x68]
 14bb0d2:	call   179affe  ; ABH.Shared.Models.Generic.BattleEffect::set_AfflicionType
 14bb0d7:	mov    eax,DWORD PTR [esi+0x24]
 14bb0da:	test   eax,eax
 14bb0dc:	je     14bb9f7
 14bb0e2:	mov    DWORD PTR [esp],eax
 14bb0e5:	mov    DWORD PTR [esp+0x4],0x0
 14bb0ed:	mov    ebx,DWORD PTR [esp+0x68]
 14bb0f1:	call   eb2617  ; ABH.GameDatas.Battle.SkillBattleDataBase::get_Model
 14bb0f6:	test   eax,eax
 14bb0f8:	je     14bba05
 14bb0fe:	mov    DWORD PTR [esp],eax
 14bb101:	mov    DWORD PTR [esp+0x4],0x0
 14bb109:	mov    ebx,DWORD PTR [esp+0x68]
 14bb10d:	call   6b0fbb  ; ABH.GameDatas.SkillGameData::get_Balancing
 14bb112:	test   eax,eax
 14bb114:	je     14bba13
 14bb11a:	mov    DWORD PTR [esp],eax
 14bb11d:	mov    DWORD PTR [esp+0x4],0x0
 14bb125:	mov    ebx,DWORD PTR [esp+0x68]
 14bb129:	call   1703170  ; ABH.Shared.BalancingData.SkillBalancingData::get_EffectDuration
 14bb12e:	mov    DWORD PTR [esp+0x4],eax
 14bb132:	mov    eax,DWORD PTR [esp+0x4c]
 14bb136:	mov    DWORD PTR [esp],eax
 14bb139:	mov    DWORD PTR [esp+0x8],0x0
 14bb141:	mov    ebx,DWORD PTR [esp+0x68]
 14bb145:	call   179af72  ; ABH.Shared.Models.Generic.BattleEffect::set_Duration
 14bb14a:	mov    eax,DWORD PTR [esi+0x24]
 14bb14d:	test   eax,eax
 14bb14f:	je     14bba21
 14bb155:	mov    DWORD PTR [esp],eax
 14bb158:	mov    DWORD PTR [esp+0x4],0x0
 14bb160:	mov    ebx,DWORD PTR [esp+0x68]
 14bb164:	call   eb2617  ; ABH.GameDatas.Battle.SkillBattleDataBase::get_Model
 14bb169:	test   eax,eax
 14bb16b:	je     14bba2f
 14bb171:	mov    DWORD PTR [esp],eax
 14bb174:	mov    DWORD PTR [esp+0x4],0x0
 14bb17c:	mov    ebx,DWORD PTR [esp+0x68]
 14bb180:	call   6b0fbb  ; ABH.GameDatas.SkillGameData::get_Balancing
 14bb185:	test   eax,eax
 14bb187:	je     14bba3d
 14bb18d:	mov    DWORD PTR [esp],eax
 14bb190:	mov    DWORD PTR [esp+0x4],0x0
 14bb198:	mov    ebx,DWORD PTR [esp+0x68]
 14bb19c:	call   17032ad  ; ABH.Shared.BalancingData.SkillBalancingData::get_EffectIconAssetId
 14bb1a1:	mov    DWORD PTR [esp+0x4],eax
 14bb1a5:	mov    eax,DWORD PTR [esp+0x4c]
 14bb1a9:	mov    DWORD PTR [esp],eax
 14bb1ac:	mov    DWORD PTR [esp+0x8],0x0
 14bb1b4:	mov    ebx,DWORD PTR [esp+0x68]
 14bb1b8:	call   179afdb  ; ABH.Shared.Models.Generic.BattleEffect::set_EffectAssetId
 14bb1bd:	mov    eax,DWORD PTR [esi+0x24]
 14bb1c0:	test   eax,eax
 14bb1c2:	je     14bba4b
 14bb1c8:	mov    DWORD PTR [esp],eax
 14bb1cb:	mov    DWORD PTR [esp+0x4],0x0
 14bb1d3:	mov    ebx,DWORD PTR [esp+0x68]
 14bb1d7:	call   eb2617  ; ABH.GameDatas.Battle.SkillBattleDataBase::get_Model
 14bb1dc:	test   eax,eax
 14bb1de:	je     14bba59
 14bb1e4:	mov    DWORD PTR [esp],eax
 14bb1e7:	mov    DWORD PTR [esp+0x4],0x0
 14bb1ef:	mov    ebx,DWORD PTR [esp+0x68]
 14bb1f3:	call   6b0fbb  ; ABH.GameDatas.SkillGameData::get_Balancing
 14bb1f8:	test   eax,eax
 14bb1fa:	je     14bba67
 14bb200:	mov    DWORD PTR [esp],eax
 14bb203:	mov    DWORD PTR [esp+0x4],0x0
 14bb20b:	mov    ebx,DWORD PTR [esp+0x68]
 14bb20f:	call   170328a  ; ABH.Shared.BalancingData.SkillBalancingData::get_EffectIconAtlasId
 14bb214:	mov    DWORD PTR [esp+0x4],eax
 14bb218:	mov    eax,DWORD PTR [esp+0x4c]
 14bb21c:	mov    DWORD PTR [esp],eax
 14bb21f:	mov    DWORD PTR [esp+0x8],0x0
 14bb227:	mov    ebx,DWORD PTR [esp+0x68]
 14bb22b:	call   179afb8  ; ABH.Shared.Models.Generic.BattleEffect::set_EffectAtlasId
 14bb230:	mov    ecx,DWORD PTR [esp+0x48]
 14bb234:	test   ecx,ecx
 14bb236:	je     14bba75
 14bb23c:	mov    ebx,DWORD PTR [esp+0x68]
 14bb240:	lea    eax,[ebx+0x4a144]
 14bb246:	mov    eax,DWORD PTR [eax]
 14bb248:	mov    DWORD PTR [esp+0x8],eax
 14bb24c:	mov    eax,DWORD PTR [esp+0x4c]
 14bb250:	mov    DWORD PTR [esp+0x4],eax
 14bb254:	mov    DWORD PTR [esp],ecx
 14bb257:	call   4c23b4  ; shared address: System.Collections.Generic.List`1<object>::Add | System.Collections.Generic.List`1<string>::Add | System.Collections.Generic.List`1<System.Configuration.ConfigurationProperty>::Add | +157 other aliases
 14bb25c:	mov    eax,DWORD PTR [esi+0x24]
 14bb25f:	test   eax,eax
 14bb261:	je     14bba83
 14bb267:	mov    DWORD PTR [esp],eax
 14bb26a:	mov    DWORD PTR [esp+0x4],0x0
 14bb272:	mov    ebx,DWORD PTR [esp+0x68]
 14bb276:	call   eb2617  ; ABH.GameDatas.Battle.SkillBattleDataBase::get_Model
 14bb27b:	test   eax,eax
 14bb27d:	je     14bba91
 14bb283:	mov    DWORD PTR [esp],eax
 14bb286:	mov    DWORD PTR [esp+0x4],0x0
 14bb28e:	mov    ebx,DWORD PTR [esp+0x68]
 14bb292:	call   6b0fbb  ; ABH.GameDatas.SkillGameData::get_Balancing
 14bb297:	test   eax,eax
 14bb299:	je     14bba9f
 14bb29f:	mov    DWORD PTR [esp],eax
 14bb2a2:	mov    DWORD PTR [esp+0x4],0x0
 14bb2aa:	mov    ebx,DWORD PTR [esp+0x68]
 14bb2ae:	call   1703170  ; ABH.Shared.BalancingData.SkillBalancingData::get_EffectDuration
 14bb2b3:	mov    DWORD PTR [esp+0x4c],eax
 14bb2b7:	mov    eax,DWORD PTR [esi+0x24]
 14bb2ba:	test   eax,eax
 14bb2bc:	je     14bbaad
 14bb2c2:	mov    ecx,DWORD PTR [esi+0x10]
 14bb2c5:	mov    DWORD PTR [esp+0x40],ecx
 14bb2c9:	mov    DWORD PTR [esp],eax
 14bb2cc:	mov    DWORD PTR [esp+0x4],0x0
 14bb2d4:	mov    ebx,DWORD PTR [esp+0x68]
 14bb2d8:	call   eb2617  ; ABH.GameDatas.Battle.SkillBattleDataBase::get_Model
 14bb2dd:	test   eax,eax
 14bb2df:	je     14bbabb
 14bb2e5:	mov    DWORD PTR [esp],eax
 14bb2e8:	mov    DWORD PTR [esp+0x4],0x0
 14bb2f0:	mov    ebx,DWORD PTR [esp+0x68]
 14bb2f4:	call   6b0fbb  ; ABH.GameDatas.SkillGameData::get_Balancing
 14bb2f9:	test   eax,eax
 14bb2fb:	je     14bbac9
 14bb301:	mov    DWORD PTR [esp],eax
 14bb304:	mov    DWORD PTR [esp+0x4],0x0
 14bb30c:	mov    ebx,DWORD PTR [esp+0x68]
 14bb310:	call   17030e4  ; ABH.Shared.BalancingData.SkillBalancingData::get_AssetId
 14bb315:	mov    DWORD PTR [esp+0x3c],eax
 14bb319:	mov    eax,DWORD PTR [esi+0x24]
 14bb31c:	test   eax,eax
 14bb31e:	je     14bbad7
 14bb324:	mov    ecx,DWORD PTR [eax]
 14bb326:	mov    edx,DWORD PTR [ecx+0x10c]
 14bb32c:	mov    ecx,DWORD PTR [ecx+0x110]
 14bb332:	mov    DWORD PTR [esp+0x4],ecx
 14bb336:	mov    DWORD PTR [esp],eax
 14bb339:	mov    ebx,DWORD PTR [esp+0x68]
 14bb33d:	call   edx
 14bb33f:	mov    DWORD PTR [esp+0x38],eax
 14bb343:	mov    eax,DWORD PTR [esi+0x24]
 14bb346:	test   eax,eax
 14bb348:	je     14bbae5
 14bb34e:	mov    DWORD PTR [esp],eax
 14bb351:	mov    DWORD PTR [esp+0x4],0x0
 14bb359:	mov    ebx,DWORD PTR [esp+0x68]
 14bb35d:	call   eb2617  ; ABH.GameDatas.Battle.SkillBattleDataBase::get_Model
 14bb362:	test   eax,eax
 14bb364:	je     14bbaf3
 14bb36a:	mov    DWORD PTR [esp],eax
 14bb36d:	mov    DWORD PTR [esp+0x4],0x0
 14bb375:	mov    ebx,DWORD PTR [esp+0x68]
 14bb379:	call   6b291c  ; ABH.GameDatas.SkillGameData::get_SkillNameId
 14bb37e:	mov    esi,eax
 14bb380:	mov    ebx,DWORD PTR [esp+0x68]
 14bb384:	lea    eax,[ebx+0x458a8]
 14bb38a:	mov    eax,DWORD PTR [eax]
 14bb38c:	mov    DWORD PTR [esp],eax
 14bb38f:	call   20bfb2
 14bb394:	mov    edi,eax
 14bb396:	mov    DWORD PTR [esp+0x24],esi
 14bb39a:	mov    eax,DWORD PTR [esp+0x38]
 14bb39e:	mov    DWORD PTR [esp+0x20],eax
 14bb3a2:	mov    eax,DWORD PTR [esp+0x3c]
 14bb3a6:	mov    DWORD PTR [esp+0x18],eax
 14bb3aa:	mov    eax,DWORD PTR [esp+0x40]
 14bb3ae:	mov    DWORD PTR [esp+0x14],eax
 14bb3b2:	mov    eax,DWORD PTR [esp+0x4c]
 14bb3b6:	mov    DWORD PTR [esp+0x10],eax
 14bb3ba:	mov    eax,DWORD PTR [esp+0x48]
 14bb3be:	mov    DWORD PTR [esp+0xc],eax
 14bb3c2:	mov    eax,DWORD PTR [esp+0x5c]
 14bb3c6:	mov    DWORD PTR [esp+0x8],eax
 14bb3ca:	mov    eax,DWORD PTR [esp+0x44]
 14bb3ce:	mov    DWORD PTR [esp+0x4],eax
 14bb3d2:	mov    DWORD PTR [esp],edi
 14bb3d5:	mov    DWORD PTR [esp+0x28],0x0
 14bb3dd:	mov    DWORD PTR [esp+0x1c],0x1
 14bb3e5:	mov    ebx,DWORD PTR [esp+0x68]
 14bb3e9:	call   ebd4cc  ; ABH.GameDatas.Battle.BattleEffectGameData::.ctor
 14bb3ee:	test   edi,edi
 14bb3f0:	je     14bbb01
 14bb3f6:	mov    DWORD PTR [esp],edi
 14bb3f9:	mov    DWORD PTR [esp+0x8],0x0
 14bb401:	mov    DWORD PTR [esp+0x4],0x1
 14bb409:	mov    ebx,DWORD PTR [esp+0x68]
 14bb40d:	call   ebf8b0  ; ABH.GameDatas.Battle.BattleEffectGameData::AddEffect
 14bb412:	mov    DWORD PTR [esp+0x4],0x0
 14bb41a:	mov    DWORD PTR [esp],0x0
 14bb421:	mov    ebx,DWORD PTR [esp+0x68]
 14bb425:	call   109314e  ; DIContainerLogic::GetBattleService
 14bb42a:	test   eax,eax
 14bb42c:	je     14bb979
 14bb432:	mov    ecx,DWORD PTR [ebp+0x8]
 14bb435:	mov    esi,ecx
 14bb437:	mov    ecx,DWORD PTR [esi+0xc]
 14bb43a:	mov    edx,DWORD PTR [esi+0x10]
 14bb43d:	mov    DWORD PTR [esp+0x20],ecx
 14bb441:	mov    DWORD PTR [esp+0x8],edx
 14bb445:	mov    ecx,DWORD PTR [esp+0x5c]
 14bb449:	mov    DWORD PTR [esp+0x4],ecx
 14bb44d:	mov    DWORD PTR [esp],eax
 14bb450:	mov    DWORD PTR [esp+0x24],0x0
 14bb458:	mov    DWORD PTR [esp+0x1c],0x1
 14bb460:	mov    DWORD PTR [esp+0x18],0x0
 14bb468:	mov    DWORD PTR [esp+0x14],0x0
 14bb470:	mov    DWORD PTR [esp+0x10],0x0
 14bb478:	mov    DWORD PTR [esp+0xc],0x1
 14bb480:	mov    ebx,DWORD PTR [esp+0x68]
 14bb484:	call   50a1af  ; ABH.Services.Logic.BattleService::HealCurrentTurn
 14bb489:	jmp    14bac4f
 14bb48e:	mov    ebx,DWORD PTR [esp+0x68]
 14bb492:	jmp    14bbb0c
 14bb497:	test   eax,eax
 14bb499:	jne    14bbb56
 14bb49f:	lea    eax,[ebx+0x45ab8]
 14bb4a5:	mov    eax,DWORD PTR [eax]
 14bb4a7:	mov    DWORD PTR [esp],eax
 14bb4aa:	call   20bfb2
 14bb4af:	mov    esi,eax
 14bb4b1:	mov    DWORD PTR [esp],esi
 14bb4b4:	mov    DWORD PTR [esp+0x4],0x0
 14bb4bc:	call   124632e  ; System.Object::.ctor
 14bb4c1:	mov    DWORD PTR [edi+0x34],esi
 14bb4c4:	test   esi,esi
 14bb4c6:	je     14bbb67
 14bb4cc:	mov    DWORD PTR [esi+0xc],edi
 14bb4cf:	mov    eax,DWORD PTR [edi+0x34]
 14bb4d2:	test   eax,eax
 14bb4d4:	je     14bbb67
 14bb4da:	mov    ecx,DWORD PTR [edi+0x8]
 14bb4dd:	mov    DWORD PTR [eax+0x8],ecx
 14bb4e0:	mov    eax,DWORD PTR [edi+0x24]
 14bb4e3:	test   eax,eax
 14bb4e5:	je     14bbb67
 14bb4eb:	mov    DWORD PTR [esp],eax
 14bb4ee:	mov    DWORD PTR [esp+0x4],0x0
 14bb4f6:	call   eb2617  ; ABH.GameDatas.Battle.SkillBattleDataBase::get_Model
 14bb4fb:	test   eax,eax
 14bb4fd:	je     14bbb67
 14bb503:	mov    DWORD PTR [esp],eax
 14bb506:	mov    DWORD PTR [esp+0x4],0x0
 14bb50e:	call   6b0fbb  ; ABH.GameDatas.SkillGameData::get_Balancing
 14bb513:	test   eax,eax
 14bb515:	je     14bbb67
 14bb51b:	mov    DWORD PTR [esp],eax
 14bb51e:	mov    DWORD PTR [esp+0x4],0x0
 14bb526:	call   17030c1  ; ABH.Shared.BalancingData.SkillBalancingData::get_NameId
 14bb52b:	mov    ecx,DWORD PTR [edi+0x34]
 14bb52e:	test   ecx,ecx
 14bb530:	je     14bbb67
 14bb536:	mov    DWORD PTR [esp+0x5c],eax
 14bb53a:	mov    edx,DWORD PTR [ecx+0x8]
 14bb53d:	test   edx,edx
 14bb53f:	je     14bbb67
 14bb545:	lea    eax,[ebx+0x45874]
 14bb54b:	mov    DWORD PTR [esp+0x54],eax
 14bb54f:	mov    eax,DWORD PTR [eax]
 14bb551:	mov    ecx,DWORD PTR [edx]
 14bb553:	mov    DWORD PTR [esp+0x58],edx
 14bb557:	movzx  edx,WORD PTR [ecx+0xaa]
 14bb55e:	test   edx,edx
 14bb560:	je     14bb571
 14bb562:	mov    esi,DWORD PTR [ecx+0x4c]
 14bb565:	xor    edi,edi
 14bb567:	cmp    DWORD PTR [esi+edi*8],eax
 14bb56a:	je     14bb58d
 14bb56c:	inc    edi
 14bb56d:	cmp    edi,edx
 14bb56f:	jb     14bb567
 14bb571:	mov    DWORD PTR [esp+0x4],eax
 14bb575:	mov    esi,DWORD PTR [esp+0x58]
 14bb579:	mov    DWORD PTR [esp],esi
 14bb57c:	mov    DWORD PTR [esp+0x8],0xb
 14bb584:	call   1c1964
 14bb589:	mov    ecx,eax
 14bb58b:	jmp    14bb59c
 14bb58d:	mov    eax,DWORD PTR [esi+edi*8+0x4]
 14bb591:	lea    ecx,[ecx+eax*8+0x10c]
 14bb598:	mov    esi,DWORD PTR [esp+0x58]
 14bb59c:	mov    eax,DWORD PTR [ecx+0x4]
 14bb59f:	mov    DWORD PTR [esp+0x4],eax
 14bb5a3:	mov    DWORD PTR [esp],esi
 14bb5a6:	call   DWORD PTR [ecx]
 14bb5a8:	mov    edi,eax
 14bb5aa:	lea    eax,[ebx+0x430e4]
 14bb5b0:	mov    eax,DWORD PTR [eax]
 14bb5b2:	test   BYTE PTR [eax+0xb2],0x1
 14bb5b9:	je     14bb5c9
 14bb5bb:	cmp    DWORD PTR [eax+0x60],0x0
 14bb5bf:	jne    14bb5c9
 14bb5c1:	mov    DWORD PTR [esp],eax
 14bb5c4:	call   1db0b8
 14bb5c9:	lea    eax,[ebx+0x56b98]  ; literal "Trigger support skill: "
 14bb5cf:	mov    eax,DWORD PTR [eax]
 14bb5d1:	lea    ecx,[ebx+0x56b9c]  ; literal "; Target: "
 14bb5d7:	mov    ecx,DWORD PTR [ecx]
 14bb5d9:	mov    DWORD PTR [esp+0x10],edi
 14bb5dd:	mov    DWORD PTR [esp+0xc],ecx
 14bb5e1:	mov    ecx,DWORD PTR [esp+0x5c]
 14bb5e5:	mov    DWORD PTR [esp+0x8],ecx
 14bb5e9:	mov    DWORD PTR [esp+0x4],eax
 14bb5ed:	mov    DWORD PTR [esp+0x14],0x0
 14bb5f5:	mov    DWORD PTR [esp],0x0
 14bb5fc:	call   cc1627  ; System.String::Concat
 14bb601:	mov    DWORD PTR [esp+0x4],eax
 14bb605:	mov    DWORD PTR [esp+0x8],0x0
 14bb60d:	mov    DWORD PTR [esp],0x0
 14bb614:	call   1068c69  ; DebugLog::Log
 14bb619:	mov    edx,DWORD PTR [ebp+0x8]
 14bb61c:	mov    eax,DWORD PTR [edx+0x24]
 14bb61f:	test   eax,eax
 14bb621:	je     14bbb67
 14bb627:	mov    ecx,DWORD PTR [edx+0xc]
 14bb62a:	mov    DWORD PTR [eax+0x30],ecx
 14bb62d:	mov    eax,DWORD PTR [edx+0x34]
 14bb630:	test   eax,eax
 14bb632:	je     14bbb67
 14bb638:	mov    ecx,DWORD PTR [edx+0x24]
 14bb63b:	test   ecx,ecx
 14bb63d:	je     14bbb67
 14bb643:	mov    eax,DWORD PTR [eax+0x8]
 14bb646:	mov    DWORD PTR [ecx+0x18],eax
 14bb649:	mov    edi,DWORD PTR [edx+0x24]
 14bb64c:	test   edi,edi
 14bb64e:	je     14bbb67
 14bb654:	cmp    BYTE PTR [edi+0x4c],0x0
 14bb658:	je     14bb76e
 14bb65e:	mov    DWORD PTR [esp+0x68],ebx
 14bb662:	lea    eax,[ebx+0x45890]
 14bb668:	mov    eax,DWORD PTR [eax]
 14bb66a:	mov    DWORD PTR [esp],eax
 14bb66d:	call   20bfb2
 14bb672:	mov    esi,eax
 14bb674:	lea    eax,[ebx+0x4a074]
 14bb67a:	mov    eax,DWORD PTR [eax]
 14bb67c:	mov    DWORD PTR [esp+0x4],eax
 14bb680:	mov    DWORD PTR [esp],esi
 14bb683:	call   4c15d9  ; shared address: System.Collections.Generic.List`1<object>::.ctor | System.Collections.Generic.List`1<string>::.ctor | System.Collections.Generic.List`1<System.Configuration.ConfigurationProperty>::.ctor | +191 other aliases
 14bb688:	mov    DWORD PTR [edi+0x34],esi
 14bb68b:	mov    edx,DWORD PTR [ebp+0x8]
 14bb68e:	mov    eax,DWORD PTR [edx+0x24]
 14bb691:	test   eax,eax
 14bb693:	je     14bbb63
 14bb699:	mov    ecx,DWORD PTR [edx+0x10]
 14bb69c:	test   ecx,ecx
 14bb69e:	je     14bbb63
 14bb6a4:	mov    eax,DWORD PTR [eax+0x34]
 14bb6a7:	mov    DWORD PTR [esp+0x5c],eax
 14bb6ab:	mov    eax,DWORD PTR [ecx+0x58]
 14bb6ae:	mov    DWORD PTR [esp+0x58],eax
 14bb6b2:	mov    eax,DWORD PTR [edx+0x34]
 14bb6b5:	mov    DWORD PTR [esp+0x50],eax
 14bb6b9:	mov    ebx,DWORD PTR [esp+0x68]
 14bb6bd:	lea    eax,[ebx+0x4a534]
 14bb6c3:	mov    edi,DWORD PTR [eax]
 14bb6c5:	lea    eax,[ebx+0x4588c]
 14bb6cb:	mov    eax,DWORD PTR [eax]
 14bb6cd:	mov    DWORD PTR [esp],eax
 14bb6d0:	call   20bfb2
 14bb6d5:	mov    esi,eax
 14bb6d7:	mov    DWORD PTR [esp+0x88],edi
 14bb6de:	lea    eax,[ebx+0x4a054]
 14bb6e4:	mov    eax,DWORD PTR [eax]
 14bb6e6:	mov    DWORD PTR [esp+0xc],eax
 14bb6ea:	mov    eax,DWORD PTR [esp+0x88]
 14bb6f1:	mov    DWORD PTR [esp+0x8],eax
 14bb6f5:	mov    eax,DWORD PTR [esp+0x50]
 14bb6f9:	mov    DWORD PTR [esp+0x4],eax
 14bb6fd:	mov    DWORD PTR [esp],esi
 14bb700:	call   159e10c  ; shared address: System.Func`2<System.Reflection.MemberInfo, bool>::.ctor | System.Func`2<System.Reflection.ConstructorInfo, bool>::.ctor | System.Func`2<System.Reflection.FieldInfo, bool>::.ctor | +68 other aliases
 14bb705:	lea    eax,[ebx+0x4a058]
 14bb70b:	mov    eax,DWORD PTR [eax]
 14bb70d:	mov    DWORD PTR [esp+0xc],eax
 14bb711:	mov    DWORD PTR [esp+0x8],esi
 14bb715:	mov    eax,DWORD PTR [esp+0x58]
 14bb719:	mov    DWORD PTR [esp+0x4],eax
 14bb71d:	mov    DWORD PTR [esp],0x0
 14bb724:	call   9c0237  ; shared address: System.Linq.Enumerable::Where | System.Linq.Enumerable::Where | System.Linq.Enumerable::Where | +38 other aliases
 14bb729:	lea    ecx,[ebx+0x4a080]
 14bb72f:	mov    ecx,DWORD PTR [ecx]
 14bb731:	mov    DWORD PTR [esp+0x8],ecx
 14bb735:	mov    DWORD PTR [esp+0x4],eax
 14bb739:	mov    DWORD PTR [esp],0x0
 14bb740:	call   9c7738  ; shared address: System.Linq.Enumerable::ToList | System.Linq.Enumerable::ToList | System.Linq.Enumerable::ToList | +48 other aliases
 14bb745:	mov    edx,DWORD PTR [esp+0x5c]
 14bb749:	test   edx,edx
 14bb74b:	je     14bbb67
 14bb751:	lea    ecx,[ebx+0x4a084]
 14bb757:	mov    ecx,DWORD PTR [ecx]
 14bb759:	mov    DWORD PTR [esp+0x8],ecx
 14bb75d:	mov    DWORD PTR [esp+0x4],eax
 14bb761:	mov    DWORD PTR [esp],edx
 14bb764:	call   4c29d3  ; shared address: System.Collections.Generic.List`1<object>::AddRange | System.Collections.Generic.List`1<System.Runtime.Serialization.DataMemberInfo>::AddRange | System.Collections.Generic.List`1<System.Reflection.MemberInfo>::AddRange | +15 other aliases
 14bb769:	jmp    14bb825
 14bb76e:	mov    al,BYTE PTR [edi+0x4d]
 14bb771:	mov    BYTE PTR [esp+0x5c],al
 14bb775:	mov    DWORD PTR [esp+0x68],ebx
 14bb779:	lea    eax,[ebx+0x45890]
 14bb77f:	mov    eax,DWORD PTR [eax]
 14bb781:	mov    DWORD PTR [esp],eax
 14bb784:	call   20bfb2
 14bb789:	mov    esi,eax
 14bb78b:	lea    eax,[ebx+0x4a074]
 14bb791:	mov    eax,DWORD PTR [eax]
 14bb793:	mov    DWORD PTR [esp+0x4],eax
 14bb797:	mov    DWORD PTR [esp],esi
 14bb79a:	call   4c15d9  ; shared address: System.Collections.Generic.List`1<object>::.ctor | System.Collections.Generic.List`1<string>::.ctor | System.Collections.Generic.List`1<System.Configuration.ConfigurationProperty>::.ctor | +191 other aliases
 14bb79f:	cmp    BYTE PTR [esp+0x5c],0x0
 14bb7a4:	je     14bb7ed
 14bb7a6:	test   esi,esi
 14bb7a8:	je     14bbb63
 14bb7ae:	mov    eax,DWORD PTR [ebp+0x8]
 14bb7b1:	mov    eax,DWORD PTR [eax+0xc]
 14bb7b4:	mov    ebx,DWORD PTR [esp+0x68]
 14bb7b8:	lea    ecx,[ebx+0x4a078]
 14bb7be:	mov    ecx,DWORD PTR [ecx]
 14bb7c0:	mov    DWORD PTR [esp+0x8],ecx
 14bb7c4:	mov    DWORD PTR [esp+0x4],eax
 14bb7c8:	mov    DWORD PTR [esp],esi
 14bb7cb:	call   4c23b4  ; shared address: System.Collections.Generic.List`1<object>::Add | System.Collections.Generic.List`1<string>::Add | System.Collections.Generic.List`1<System.Configuration.ConfigurationProperty>::Add | +157 other aliases
 14bb7d0:	mov    DWORD PTR [edi+0x34],esi
 14bb7d3:	mov    esi,DWORD PTR [ebp+0x8]
 14bb7d6:	mov    eax,DWORD PTR [esi+0x24]
 14bb7d9:	test   eax,eax
 14bb7db:	je     14bbb63
 14bb7e1:	mov    ecx,DWORD PTR [esi+0xc]
 14bb7e4:	mov    DWORD PTR [eax+0x18],ecx
 14bb7e7:	mov    ebx,DWORD PTR [esp+0x68]
 14bb7eb:	jmp    14bb828
 14bb7ed:	mov    eax,DWORD PTR [ebp+0x8]
 14bb7f0:	mov    eax,DWORD PTR [eax+0x34]
 14bb7f3:	test   eax,eax
 14bb7f5:	je     14bbb63
 14bb7fb:	test   esi,esi
 14bb7fd:	je     14bbb63
 14bb803:	mov    eax,DWORD PTR [eax+0x8]
 14bb806:	mov    ebx,DWORD PTR [esp+0x68]
 14bb80a:	lea    ecx,[ebx+0x4a078]
 14bb810:	mov    ecx,DWORD PTR [ecx]
 14bb812:	mov    DWORD PTR [esp+0x8],ecx
 14bb816:	mov    DWORD PTR [esp+0x4],eax
 14bb81a:	mov    DWORD PTR [esp],esi
 14bb81d:	call   4c23b4  ; shared address: System.Collections.Generic.List`1<object>::Add | System.Collections.Generic.List`1<string>::Add | System.Collections.Generic.List`1<System.Configuration.ConfigurationProperty>::Add | +157 other aliases
 14bb822:	mov    DWORD PTR [edi+0x34],esi
 14bb825:	mov    esi,DWORD PTR [ebp+0x8]
 14bb828:	mov    eax,DWORD PTR [esi+0x24]
 14bb82b:	test   eax,eax
 14bb82d:	je     14bbb67
 14bb833:	mov    ecx,DWORD PTR [eax+0xc]
 14bb836:	mov    DWORD PTR [esp+0x8],ecx
 14bb83a:	mov    DWORD PTR [esp],eax
 14bb83d:	mov    DWORD PTR [esp+0x10],0x0
 14bb845:	mov    DWORD PTR [esp+0xc],0x0
 14bb84d:	mov    DWORD PTR [esp+0x4],0x0
 14bb855:	mov    DWORD PTR [esp+0x68],ebx
 14bb859:	call   eb2a30  ; ABH.GameDatas.Battle.SkillBattleDataBase::SpawnVisualEffects
 14bb85e:	mov    esi,DWORD PTR [esi+0xc]
 14bb861:	test   esi,esi
 14bb863:	je     14bbb63
 14bb869:	mov    eax,DWORD PTR [esp+0x54]
 14bb86d:	mov    eax,DWORD PTR [eax]
 14bb86f:	mov    ebx,DWORD PTR [esi]
 14bb871:	movzx  edx,WORD PTR [ebx+0xaa]
 14bb878:	test   edx,edx
 14bb87a:	je     14bb88b
 14bb87c:	mov    edi,DWORD PTR [ebx+0x4c]
 14bb87f:	xor    ecx,ecx
 14bb881:	cmp    DWORD PTR [edi+ecx*8],eax
 14bb884:	je     14bb8a7
 14bb886:	inc    ecx
 14bb887:	cmp    ecx,edx
 14bb889:	jb     14bb881
 14bb88b:	mov    DWORD PTR [esp+0x4],eax
 14bb88f:	mov    DWORD PTR [esp],esi
 14bb892:	mov    DWORD PTR [esp+0x8],0x11
 14bb89a:	mov    ebx,DWORD PTR [esp+0x68]
 14bb89e:	call   1c1964
 14bb8a3:	mov    ecx,eax
 14bb8a5:	jmp    14bb8b6
 14bb8a7:	mov    eax,DWORD PTR [edi+ecx*8+0x4]
 14bb8ab:	lea    ecx,[ebx+eax*8+0x13c]
 14bb8b2:	mov    ebx,DWORD PTR [esp+0x68]
 14bb8b6:	mov    eax,DWORD PTR [ecx+0x4]
 14bb8b9:	mov    DWORD PTR [esp+0x4],eax
 14bb8bd:	mov    DWORD PTR [esp],esi
 14bb8c0:	call   DWORD PTR [ecx]
 14bb8c2:	test   eax,eax
 14bb8c4:	mov    edi,DWORD PTR [ebp+0x8]
 14bb8c7:	je     14bbb67
 14bb8cd:	mov    DWORD PTR [esp],eax
 14bb8d0:	mov    DWORD PTR [esp+0x4],0x0
 14bb8d8:	call   8df02e  ; CharacterControllerBattleGroundBase::PlaySupportAnimation
 14bb8dd:	fstp   TBYTE PTR [esp+0x5c]
 14bb8e1:	lea    eax,[ebx+0x45664]
 14bb8e7:	mov    eax,DWORD PTR [eax]
 14bb8e9:	mov    DWORD PTR [esp],eax
 14bb8ec:	call   20bfb2
 14bb8f1:	mov    esi,eax
 14bb8f3:	fld    TBYTE PTR [esp+0x5c]
 14bb8f7:	fstp   DWORD PTR [esp+0x4]
 14bb8fb:	mov    DWORD PTR [esp],esi
 14bb8fe:	mov    DWORD PTR [esp+0x8],0x0
 14bb906:	call   177a9d1  ; UnityEngine.WaitForSeconds::.ctor
 14bb90b:	mov    DWORD PTR [edi+0x28],esi
 14bb90e:	mov    al,0x1
 14bb910:	cmp    BYTE PTR [edi+0x2c],0x0
 14bb914:	jne    14bbb58
 14bb91a:	mov    DWORD PTR [edi+0x30],0x1
 14bb921:	jmp    14bbb58
 14bb926:	xor    esi,esi
 14bb928:	mov    al,0x1
 14bb92a:	mov    DWORD PTR [esp+0x5c],eax
 14bb92e:	mov    ebx,DWORD PTR [esp+0x68]
 14bb932:	jmp    14bbb28
 14bb937:	mov    ebx,DWORD PTR [esp+0x68]
 14bb93b:	call   1fbc48
 14bb940:	call   14bbc4c
 14bb945:	call   1fbc48
 14bb94a:	call   14bbc4c
 14bb94f:	mov    ebx,DWORD PTR [esp+0x68]
 14bb953:	call   1fbc48
 14bb958:	call   14bbc4c
 14bb95d:	mov    ebx,DWORD PTR [esp+0x68]
 14bb961:	call   1fbc48
 14bb966:	call   14bbc4c
 14bb96b:	mov    ebx,DWORD PTR [esp+0x68]
 14bb96f:	call   1fbc48
 14bb974:	call   14bbc4c
 14bb979:	mov    ebx,DWORD PTR [esp+0x68]
 14bb97d:	call   1fbc48
 14bb982:	call   14bbc4c
 14bb987:	mov    ebx,DWORD PTR [esp+0x68]
 14bb98b:	call   1fbc48
 14bb990:	call   14bbc4c
 14bb995:	mov    ebx,DWORD PTR [esp+0x68]
 14bb999:	call   1fbc48
 14bb99e:	call   14bbc4c
 14bb9a3:	mov    ebx,DWORD PTR [esp+0x68]
 14bb9a7:	call   1fbc48
 14bb9ac:	call   14bbc4c
 14bb9b1:	mov    ebx,DWORD PTR [esp+0x68]
 14bb9b5:	call   1fbc48
 14bb9ba:	call   14bbc4c
 14bb9bf:	mov    ebx,DWORD PTR [esp+0x68]
 14bb9c3:	call   1fbc48
 14bb9c8:	call   14bbc4c
 14bb9cd:	mov    ebx,DWORD PTR [esp+0x68]
 14bb9d1:	call   1fbc48
 14bb9d6:	call   14bbc4c
 14bb9db:	mov    ebx,DWORD PTR [esp+0x68]
 14bb9df:	call   1fbc48
 14bb9e4:	call   14bbc4c
 14bb9e9:	mov    ebx,DWORD PTR [esp+0x68]
 14bb9ed:	call   1fbc48
 14bb9f2:	call   14bbc4c
 14bb9f7:	mov    ebx,DWORD PTR [esp+0x68]
 14bb9fb:	call   1fbc48
 14bba00:	call   14bbc4c
 14bba05:	mov    ebx,DWORD PTR [esp+0x68]
 14bba09:	call   1fbc48
 14bba0e:	call   14bbc4c
 14bba13:	mov    ebx,DWORD PTR [esp+0x68]
 14bba17:	call   1fbc48
 14bba1c:	call   14bbc4c
 14bba21:	mov    ebx,DWORD PTR [esp+0x68]
 14bba25:	call   1fbc48
 14bba2a:	call   14bbc4c
 14bba2f:	mov    ebx,DWORD PTR [esp+0x68]
 14bba33:	call   1fbc48
 14bba38:	call   14bbc4c
 14bba3d:	mov    ebx,DWORD PTR [esp+0x68]
 14bba41:	call   1fbc48
 14bba46:	call   14bbc4c
 14bba4b:	mov    ebx,DWORD PTR [esp+0x68]
 14bba4f:	call   1fbc48
 14bba54:	call   14bbc4c
 14bba59:	mov    ebx,DWORD PTR [esp+0x68]
 14bba5d:	call   1fbc48
 14bba62:	call   14bbc4c
 14bba67:	mov    ebx,DWORD PTR [esp+0x68]
 14bba6b:	call   1fbc48
 14bba70:	call   14bbc4c
 14bba75:	mov    ebx,DWORD PTR [esp+0x68]
 14bba79:	call   1fbc48
 14bba7e:	call   14bbc4c
 14bba83:	mov    ebx,DWORD PTR [esp+0x68]
 14bba87:	call   1fbc48
 14bba8c:	call   14bbc4c
 14bba91:	mov    ebx,DWORD PTR [esp+0x68]
 14bba95:	call   1fbc48
 14bba9a:	call   14bbc4c
 14bba9f:	mov    ebx,DWORD PTR [esp+0x68]
 14bbaa3:	call   1fbc48
 14bbaa8:	call   14bbc4c
 14bbaad:	mov    ebx,DWORD PTR [esp+0x68]
 14bbab1:	call   1fbc48
 14bbab6:	call   14bbc4c
 14bbabb:	mov    ebx,DWORD PTR [esp+0x68]
 14bbabf:	call   1fbc48
 14bbac4:	call   14bbc4c
 14bbac9:	mov    ebx,DWORD PTR [esp+0x68]
 14bbacd:	call   1fbc48
 14bbad2:	call   14bbc4c
 14bbad7:	mov    ebx,DWORD PTR [esp+0x68]
 14bbadb:	call   1fbc48
 14bbae0:	call   14bbc4c
 14bbae5:	mov    ebx,DWORD PTR [esp+0x68]
 14bbae9:	call   1fbc48
 14bbaee:	call   14bbc4c
 14bbaf3:	mov    ebx,DWORD PTR [esp+0x68]
 14bbaf7:	call   1fbc48
 14bbafc:	call   14bbc4c
 14bbb01:	mov    ebx,DWORD PTR [esp+0x68]
 14bbb05:	call   1fbc48
 14bbb0a:	jmp    14bbb79
 14bbb0c:	cmp    edx,0x1
 14bbb0f:	jne    14bbb71
 14bbb11:	mov    DWORD PTR [esp],eax
 14bbb14:	call   1ba3f0
 14bbb19:	mov    esi,DWORD PTR [eax]
 14bbb1b:	call   1b9ce0
 14bbb20:	mov    DWORD PTR [esp+0x5c],0x0
 14bbb28:	lea    eax,[ebx+0x4a234]
 14bbb2e:	mov    eax,DWORD PTR [eax]
 14bbb30:	mov    DWORD PTR [esp+0x4],eax
 14bbb34:	mov    eax,DWORD PTR [esp+0x58]
 14bbb38:	mov    DWORD PTR [esp],eax
 14bbb3b:	call   447df6
 14bbb40:	xor    eax,eax
 14bbb42:	mov    ecx,DWORD PTR [esp+0x5c]
 14bbb46:	test   cl,cl
 14bbb48:	jne    14bbb58
 14bbb4a:	test   esi,esi
 14bbb4c:	je     14bbb58
 14bbb4e:	mov    DWORD PTR [esp],esi
 14bbb51:	call   1fbb20
 14bbb56:	xor    eax,eax
 14bbb58:	movzx  eax,al
 14bbb5b:	lea    esp,[ebp-0xc]
 14bbb5e:	pop    esi
 14bbb5f:	pop    edi
 14bbb60:	pop    ebx
 14bbb61:	pop    ebp
 14bbb62:	ret
 14bbb63:	mov    ebx,DWORD PTR [esp+0x68]
 14bbb67:	call   1fbc48
 14bbb6c:	call   14bbc4c
 14bbb71:	mov    DWORD PTR [esp],eax
 14bbb74:	call   1b9bd0
 14bbb79:	call   14bbc4c