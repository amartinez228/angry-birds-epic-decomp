
C:\Users\Adria\Downloads\epic-rust-continuation\analysis\libil2cpp-x86.so:     file format elf32-i386


Disassembly of section .text:

0141bd4a:
 141bd4a:	push   ebp
 141bd4b:	mov    ebp,esp
 141bd4d:	push   ebx
 141bd4e:	push   edi
 141bd4f:	push   esi
 141bd50:	and    esp,0xfffffff0
 141bd53:	sub    esp,0x70
 141bd56:	call   141bd5b
 141bd5b:	pop    ebx
 141bd5c:	add    ebx,0xaf61e9
 141bd62:	mov    esi,DWORD PTR [ebp+0x8]
 141bd65:	mov    al,BYTE PTR [ebx+0x655b2]
 141bd6b:	test   al,al
 141bd6d:	jne    141bd86
 141bd6f:	lea    eax,[ebx-0x65832c]
 141bd75:	mov    eax,DWORD PTR [eax]
 141bd77:	mov    DWORD PTR [esp],eax
 141bd7a:	call   1ca6e8
 141bd7f:	mov    BYTE PTR [ebx+0x655b2],0x1
 141bd86:	cmp    DWORD PTR [esi+0x20],0x0
 141bd8a:	mov    DWORD PTR [esi+0x20],0xffffffff
 141bd91:	jne    141c4eb
 141bd97:	lea    eax,[ebx+0x45d8c]
 141bd9d:	mov    eax,DWORD PTR [eax]
 141bd9f:	mov    DWORD PTR [esp],eax
 141bda2:	call   20bfb2
 141bda7:	mov    edi,eax
 141bda9:	mov    DWORD PTR [esp],edi
 141bdac:	mov    DWORD PTR [esp+0x4],0x0
 141bdb4:	call   124632e  ; System.Object::.ctor
 141bdb9:	test   edi,edi
 141bdbb:	je     141c4fd
 141bdc1:	mov    DWORD PTR [edi+0xc],esi
 141bdc4:	mov    eax,DWORD PTR [esi+0xc]
 141bdc7:	mov    DWORD PTR [edi+0x8],eax
 141bdca:	mov    DWORD PTR [esp+0x54],edi
 141bdce:	mov    eax,DWORD PTR [esi+0x14]
 141bdd1:	test   eax,eax
 141bdd3:	je     141c4fd
 141bdd9:	mov    DWORD PTR [esp],eax
 141bddc:	mov    DWORD PTR [esp+0x4],0x0
 141bde4:	call   eb2617  ; ABH.GameDatas.Battle.SkillBattleDataBase::get_Model
 141bde9:	test   eax,eax
 141bdeb:	je     141c4fd
 141bdf1:	mov    DWORD PTR [esp],eax
 141bdf4:	mov    DWORD PTR [esp+0x4],0x0
 141bdfc:	call   6b0fbb  ; ABH.GameDatas.SkillGameData::get_Balancing
 141be01:	test   eax,eax
 141be03:	je     141c4fd
 141be09:	mov    DWORD PTR [esp],eax
 141be0c:	mov    DWORD PTR [esp+0x4],0x0
 141be14:	call   17030c1  ; ABH.Shared.BalancingData.SkillBalancingData::get_NameId
 141be19:	mov    DWORD PTR [esp+0x5c],eax
 141be1d:	mov    edx,DWORD PTR [esi+0x8]
 141be20:	test   edx,edx
 141be22:	je     141c4fd
 141be28:	lea    eax,[ebx+0x45874]
 141be2e:	mov    DWORD PTR [esp+0x50],eax
 141be32:	mov    eax,DWORD PTR [eax]
 141be34:	mov    ecx,DWORD PTR [edx]
 141be36:	mov    DWORD PTR [esp+0x58],edx
 141be3a:	movzx  edx,WORD PTR [ecx+0xaa]
 141be41:	test   edx,edx
 141be43:	je     141be54
 141be45:	mov    esi,DWORD PTR [ecx+0x4c]
 141be48:	xor    edi,edi
 141be4a:	cmp    DWORD PTR [esi+edi*8],eax
 141be4d:	je     141be70
 141be4f:	inc    edi
 141be50:	cmp    edi,edx
 141be52:	jb     141be4a
 141be54:	mov    DWORD PTR [esp+0x4],eax
 141be58:	mov    esi,DWORD PTR [esp+0x58]
 141be5c:	mov    DWORD PTR [esp],esi
 141be5f:	mov    DWORD PTR [esp+0x8],0xb
 141be67:	call   1c1964
 141be6c:	mov    ecx,eax
 141be6e:	jmp    141be7f
 141be70:	mov    eax,DWORD PTR [esi+edi*8+0x4]
 141be74:	lea    ecx,[ecx+eax*8+0x10c]
 141be7b:	mov    esi,DWORD PTR [esp+0x58]
 141be7f:	mov    eax,DWORD PTR [ecx+0x4]
 141be82:	mov    DWORD PTR [esp+0x4],eax
 141be86:	mov    DWORD PTR [esp],esi
 141be89:	call   DWORD PTR [ecx]
 141be8b:	mov    edi,eax
 141be8d:	lea    eax,[ebx+0x430e4]
 141be93:	mov    eax,DWORD PTR [eax]
 141be95:	test   BYTE PTR [eax+0xb2],0x1
 141be9c:	je     141beac
 141be9e:	cmp    DWORD PTR [eax+0x60],0x0
 141bea2:	jne    141beac
 141bea4:	mov    DWORD PTR [esp],eax
 141bea7:	call   1db0b8
 141beac:	mov    DWORD PTR [esp+0x3c],ebx
 141beb0:	lea    eax,[ebx+0x56b98]  ; literal "Trigger support skill: "
 141beb6:	mov    eax,DWORD PTR [eax]
 141beb8:	lea    ecx,[ebx+0x56b9c]  ; literal "; Target: "
 141bebe:	mov    ecx,DWORD PTR [ecx]
 141bec0:	mov    DWORD PTR [esp+0x10],edi
 141bec4:	mov    DWORD PTR [esp+0xc],ecx
 141bec8:	mov    ecx,DWORD PTR [esp+0x5c]
 141becc:	mov    DWORD PTR [esp+0x8],ecx
 141bed0:	mov    DWORD PTR [esp+0x4],eax
 141bed4:	mov    DWORD PTR [esp+0x14],0x0
 141bedc:	mov    DWORD PTR [esp],0x0
 141bee3:	call   cc1627  ; System.String::Concat
 141bee8:	mov    DWORD PTR [esp+0x4],eax
 141beec:	mov    DWORD PTR [esp+0x8],0x0
 141bef4:	mov    DWORD PTR [esp],0x0
 141befb:	call   1068c69  ; DebugLog::Log
 141bf00:	mov    edi,DWORD PTR [ebp+0x8]
 141bf03:	mov    eax,DWORD PTR [edi+0x14]
 141bf06:	test   eax,eax
 141bf08:	je     141c4f5
 141bf0e:	mov    edx,DWORD PTR [esp+0x54]
 141bf12:	mov    ecx,DWORD PTR [edx+0x8]
 141bf15:	mov    DWORD PTR [eax+0x30],ecx
 141bf18:	mov    eax,DWORD PTR [edi+0x14]
 141bf1b:	test   eax,eax
 141bf1d:	je     141c4f5
 141bf23:	mov    ecx,DWORD PTR [edx+0x8]
 141bf26:	mov    edx,DWORD PTR [edi+0x8]
 141bf29:	mov    esi,DWORD PTR [edi+0x10]
 141bf2c:	mov    ebx,edi
 141bf2e:	mov    edi,DWORD PTR [eax+0x34]
 141bf31:	mov    DWORD PTR [esp+0x10],edx
 141bf35:	mov    DWORD PTR [esp+0xc],edi
 141bf39:	mov    edi,ebx
 141bf3b:	mov    DWORD PTR [esp+0x8],ecx
 141bf3f:	mov    DWORD PTR [esp+0x4],esi
 141bf43:	mov    DWORD PTR [esp],eax
 141bf46:	mov    DWORD PTR [esp+0x14],0x0
 141bf4e:	mov    ebx,DWORD PTR [esp+0x3c]
 141bf52:	call   eba86c  ; ABH.GameDatas.Battle.SkillBattleDataBase::EvaluateCharge
 141bf57:	test   al,al
 141bf59:	jne    141c4eb
 141bf5f:	lea    eax,[ebx+0x45890]
 141bf65:	mov    eax,DWORD PTR [eax]
 141bf67:	mov    DWORD PTR [esp],eax
 141bf6a:	call   20bfb2
 141bf6f:	lea    ecx,[ebx+0x4a074]
 141bf75:	mov    ecx,DWORD PTR [ecx]
 141bf77:	mov    DWORD PTR [esp+0x4],ecx
 141bf7b:	mov    DWORD PTR [esp],eax
 141bf7e:	mov    esi,eax
 141bf80:	call   4c15d9  ; shared address: System.Collections.Generic.List`1<object>::.ctor | System.Collections.Generic.List`1<string>::.ctor | System.Collections.Generic.List`1<System.Configuration.ConfigurationProperty>::.ctor | +191 other aliases
 141bf85:	mov    eax,DWORD PTR [edi+0x14]
 141bf88:	test   eax,eax
 141bf8a:	je     141c4fd
 141bf90:	cmp    BYTE PTR [eax+0x44],0x0
 141bf94:	je     141c033
 141bf9a:	mov    eax,DWORD PTR [edi+0x10]
 141bf9d:	test   eax,eax
 141bf9f:	je     141c4fd
 141bfa5:	mov    eax,DWORD PTR [eax+0x58]
 141bfa8:	mov    DWORD PTR [esp+0x5c],eax
 141bfac:	lea    eax,[ebx+0x4a744]
 141bfb2:	mov    edi,DWORD PTR [eax]
 141bfb4:	lea    eax,[ebx+0x4588c]
 141bfba:	mov    eax,DWORD PTR [eax]
 141bfbc:	mov    DWORD PTR [esp],eax
 141bfbf:	call   20bfb2
 141bfc4:	mov    esi,eax
 141bfc6:	mov    DWORD PTR [esp+0x68],edi
 141bfca:	lea    eax,[ebx+0x4a054]
 141bfd0:	mov    eax,DWORD PTR [eax]
 141bfd2:	mov    DWORD PTR [esp+0xc],eax
 141bfd6:	mov    eax,DWORD PTR [esp+0x68]
 141bfda:	mov    DWORD PTR [esp+0x8],eax
 141bfde:	mov    eax,DWORD PTR [esp+0x54]
 141bfe2:	mov    DWORD PTR [esp+0x4],eax
 141bfe6:	mov    DWORD PTR [esp],esi
 141bfe9:	call   159e10c  ; shared address: System.Func`2<System.Reflection.MemberInfo, bool>::.ctor | System.Func`2<System.Reflection.ConstructorInfo, bool>::.ctor | System.Func`2<System.Reflection.FieldInfo, bool>::.ctor | +68 other aliases
 141bfee:	lea    eax,[ebx+0x4a058]
 141bff4:	mov    eax,DWORD PTR [eax]
 141bff6:	mov    DWORD PTR [esp+0xc],eax
 141bffa:	mov    DWORD PTR [esp+0x8],esi
 141bffe:	mov    eax,DWORD PTR [esp+0x5c]
 141c002:	mov    DWORD PTR [esp+0x4],eax
 141c006:	mov    DWORD PTR [esp],0x0
 141c00d:	call   9c0237  ; shared address: System.Linq.Enumerable::Where | System.Linq.Enumerable::Where | System.Linq.Enumerable::Where | +38 other aliases
 141c012:	lea    ecx,[ebx+0x4a080]
 141c018:	mov    ecx,DWORD PTR [ecx]
 141c01a:	mov    DWORD PTR [esp+0x8],ecx
 141c01e:	mov    DWORD PTR [esp+0x4],eax
 141c022:	mov    DWORD PTR [esp],0x0
 141c029:	call   9c7738  ; shared address: System.Linq.Enumerable::ToList | System.Linq.Enumerable::ToList | System.Linq.Enumerable::ToList | +48 other aliases
 141c02e:	mov    edi,DWORD PTR [ebp+0x8]
 141c031:	jmp    141c05c
 141c033:	mov    edx,esi
 141c035:	test   edx,edx
 141c037:	je     141c4fd
 141c03d:	mov    eax,DWORD PTR [edi+0x8]
 141c040:	lea    ecx,[ebx+0x4a078]
 141c046:	mov    ecx,DWORD PTR [ecx]
 141c048:	mov    DWORD PTR [esp+0x8],ecx
 141c04c:	mov    DWORD PTR [esp+0x4],eax
 141c050:	mov    DWORD PTR [esp],edx
 141c053:	mov    esi,edx
 141c055:	call   4c23b4  ; shared address: System.Collections.Generic.List`1<object>::Add | System.Collections.Generic.List`1<string>::Add | System.Collections.Generic.List`1<System.Configuration.ConfigurationProperty>::Add | +157 other aliases
 141c05a:	mov    eax,esi
 141c05c:	mov    DWORD PTR [esp+0x5c],eax
 141c060:	mov    edx,DWORD PTR [edi+0x14]
 141c063:	test   edx,edx
 141c065:	je     141c4fd
 141c06b:	mov    ecx,DWORD PTR [edx+0xc]
 141c06e:	mov    DWORD PTR [esp+0xc],eax
 141c072:	mov    DWORD PTR [esp+0x8],ecx
 141c076:	mov    DWORD PTR [esp],edx
 141c079:	mov    DWORD PTR [esp+0x14],0x0
 141c081:	mov    DWORD PTR [esp+0x10],0x0
 141c089:	mov    DWORD PTR [esp+0x4],0x0
 141c091:	mov    esi,eax
 141c093:	mov    DWORD PTR [esp+0x5c],esi
 141c097:	call   ec9974  ; ABH.GameDatas.Battle.SkillBattleDataBase::SpawnVisualEffects
 141c09c:	mov    ecx,esi
 141c09e:	test   ecx,ecx
 141c0a0:	je     141c4fd
 141c0a6:	xor    esi,esi
 141c0a8:	lea    eax,[ebx+0x4a048]
 141c0ae:	mov    DWORD PTR [esp+0x38],eax
 141c0b2:	movss  xmm0,DWORD PTR [ebx-0x64fc2c]
 141c0ba:	movss  DWORD PTR [esp+0x34],xmm0
 141c0c0:	jmp    141c115
 141c0c2:	mov    edi,DWORD PTR [edi+0x10]
 141c0c5:	mov    edx,DWORD PTR [esp+0x54]
 141c0c9:	mov    edx,DWORD PTR [edx+0x8]
 141c0cc:	mov    DWORD PTR [esp+0x20],edx
 141c0d0:	mov    DWORD PTR [esp+0x8],edi
 141c0d4:	mov    DWORD PTR [esp+0x4],eax
 141c0d8:	mov    DWORD PTR [esp],ecx
 141c0db:	mov    DWORD PTR [esp+0x24],0x0
 141c0e3:	mov    DWORD PTR [esp+0x1c],0x1
 141c0eb:	mov    DWORD PTR [esp+0x18],0x0
 141c0f3:	mov    DWORD PTR [esp+0x14],0x0
 141c0fb:	mov    DWORD PTR [esp+0x10],0x0
 141c103:	mov    DWORD PTR [esp+0xc],0x1
 141c10b:	call   50a1af  ; ABH.Services.Logic.BattleService::HealCurrentTurn
 141c110:	inc    esi
 141c111:	mov    ecx,DWORD PTR [esp+0x5c]
 141c115:	mov    eax,DWORD PTR [esp+0x38]
 141c119:	mov    eax,DWORD PTR [eax]
 141c11b:	mov    DWORD PTR [esp+0x4],eax
 141c11f:	mov    DWORD PTR [esp],ecx
 141c122:	call   4c46f7  ; shared address: System.Collections.Generic.List`1<object>::get_Count | System.Collections.Generic.List`1<string>::get_Count | System.Collections.Generic.List`1<System.Configuration.ConfigurationProperty>::get_Count | +147 other aliases
 141c127:	cmp    esi,eax
 141c129:	jge    141c2c5
 141c12f:	lea    edi,[ebx+0x4a0ac]
 141c135:	mov    DWORD PTR [esp+0x48],edi
 141c139:	mov    eax,DWORD PTR [edi]
 141c13b:	mov    DWORD PTR [esp+0x8],eax
 141c13f:	mov    DWORD PTR [esp+0x4],esi
 141c143:	mov    eax,DWORD PTR [esp+0x5c]
 141c147:	mov    DWORD PTR [esp],eax
 141c14a:	mov    DWORD PTR [esp+0x4c],esi
 141c14e:	call   4c4707  ; shared address: System.Collections.Generic.List`1<object>::get_Item | System.Collections.Generic.List`1<System.Collections.Generic.RBTree+Node>::get_Item | System.Collections.Generic.List`1<System.Net.Cookie>::get_Item | +132 other aliases
 141c153:	mov    DWORD PTR [esp+0x58],eax
 141c157:	mov    eax,DWORD PTR [edi]
 141c159:	mov    DWORD PTR [esp+0x8],eax
 141c15d:	mov    DWORD PTR [esp+0x4],esi
 141c161:	mov    eax,DWORD PTR [esp+0x5c]
 141c165:	mov    DWORD PTR [esp],eax
 141c168:	call   4c4707  ; shared address: System.Collections.Generic.List`1<object>::get_Item | System.Collections.Generic.List`1<System.Collections.Generic.RBTree+Node>::get_Item | System.Collections.Generic.List`1<System.Net.Cookie>::get_Item | +132 other aliases
 141c16d:	mov    edi,eax
 141c16f:	test   edi,edi
 141c171:	je     141c4f5
 141c177:	mov    eax,DWORD PTR [esp+0x50]
 141c17b:	mov    eax,DWORD PTR [eax]
 141c17d:	mov    ebx,DWORD PTR [edi]
 141c17f:	movzx  edx,WORD PTR [ebx+0xaa]
 141c186:	test   edx,edx
 141c188:	je     141c199
 141c18a:	mov    esi,DWORD PTR [ebx+0x4c]
 141c18d:	xor    ecx,ecx
 141c18f:	cmp    DWORD PTR [esi+ecx*8],eax
 141c192:	je     141c1b3
 141c194:	inc    ecx
 141c195:	cmp    ecx,edx
 141c197:	jb     141c18f
 141c199:	mov    DWORD PTR [esp+0x4],eax
 141c19d:	mov    DWORD PTR [esp],edi
 141c1a0:	mov    DWORD PTR [esp+0x8],0x19
 141c1a8:	mov    ebx,DWORD PTR [esp+0x3c]
 141c1ac:	call   1c1964
 141c1b1:	jmp    141c1c2
 141c1b3:	mov    eax,DWORD PTR [esi+ecx*8+0x4]
 141c1b7:	lea    eax,[ebx+eax*8+0x17c]
 141c1be:	mov    ebx,DWORD PTR [esp+0x3c]
 141c1c2:	mov    ecx,DWORD PTR [eax+0x4]
 141c1c5:	mov    DWORD PTR [esp+0x4],ecx
 141c1c9:	mov    DWORD PTR [esp],edi
 141c1cc:	call   DWORD PTR [eax]
 141c1ce:	fstp   DWORD PTR [esp+0x60]
 141c1d2:	mov    eax,DWORD PTR [ebp+0x8]
 141c1d5:	mov    ecx,DWORD PTR [eax+0x14]
 141c1d8:	test   ecx,ecx
 141c1da:	mov    edx,DWORD PTR [esp+0x58]
 141c1de:	je     141c4fd
 141c1e4:	mov    edi,ebx
 141c1e6:	test   edx,edx
 141c1e8:	mov    eax,DWORD PTR [esp+0x54]
 141c1ec:	je     141c4fb
 141c1f2:	movss  xmm0,DWORD PTR [esp+0x60]
 141c1f8:	mov    eax,DWORD PTR [eax+0x8]
 141c1fb:	mov    DWORD PTR [esp+0x44],eax
 141c1ff:	mov    eax,DWORD PTR [esp+0x50]
 141c203:	mov    eax,DWORD PTR [eax]
 141c205:	mulss  xmm0,DWORD PTR [ecx+0x3c]
 141c20a:	divss  xmm0,DWORD PTR [esp+0x34]
 141c210:	mov    ecx,DWORD PTR [edx]
 141c212:	movzx  edx,WORD PTR [ecx+0xaa]
 141c219:	test   edx,edx
 141c21b:	je     141c22c
 141c21d:	mov    esi,DWORD PTR [ecx+0x4c]
 141c220:	xor    ebx,ebx
 141c222:	cmp    DWORD PTR [esi+ebx*8],eax
 141c225:	je     141c254
 141c227:	inc    ebx
 141c228:	cmp    ebx,edx
 141c22a:	jb     141c222
 141c22c:	mov    DWORD PTR [esp+0x4],eax
 141c230:	mov    esi,DWORD PTR [esp+0x58]
 141c234:	mov    DWORD PTR [esp],esi
 141c237:	mov    DWORD PTR [esp+0x8],0x70
 141c23f:	mov    ebx,edi
 141c241:	movss  DWORD PTR [esp+0x40],xmm0
 141c247:	call   1c1964
 141c24c:	movss  xmm0,DWORD PTR [esp+0x40]
 141c252:	jmp    141c265
 141c254:	mov    eax,DWORD PTR [esi+ebx*8+0x4]
 141c258:	lea    eax,[ecx+eax*8+0x434]
 141c25f:	mov    ebx,edi
 141c261:	mov    esi,DWORD PTR [esp+0x58]
 141c265:	mov    ecx,DWORD PTR [eax+0x4]
 141c268:	mov    DWORD PTR [esp+0xc],ecx
 141c26c:	mov    ecx,DWORD PTR [esp+0x44]
 141c270:	mov    DWORD PTR [esp+0x8],ecx
 141c274:	movss  DWORD PTR [esp+0x4],xmm0
 141c27a:	mov    DWORD PTR [esp],esi
 141c27d:	call   DWORD PTR [eax]
 141c27f:	mov    DWORD PTR [esp+0x4],0x0
 141c287:	mov    DWORD PTR [esp],0x0
 141c28e:	call   109314e  ; DIContainerLogic::GetBattleService
 141c293:	mov    edi,eax
 141c295:	mov    eax,DWORD PTR [esp+0x48]
 141c299:	mov    eax,DWORD PTR [eax]
 141c29b:	mov    DWORD PTR [esp+0x8],eax
 141c29f:	mov    esi,DWORD PTR [esp+0x4c]
 141c2a3:	mov    DWORD PTR [esp+0x4],esi
 141c2a7:	mov    eax,DWORD PTR [esp+0x5c]
 141c2ab:	mov    DWORD PTR [esp],eax
 141c2ae:	call   4c4707  ; shared address: System.Collections.Generic.List`1<object>::get_Item | System.Collections.Generic.List`1<System.Collections.Generic.RBTree+Node>::get_Item | System.Collections.Generic.List`1<System.Net.Cookie>::get_Item | +132 other aliases
 141c2b3:	test   edi,edi
 141c2b5:	mov    ecx,edi
 141c2b7:	mov    edi,DWORD PTR [ebp+0x8]
 141c2ba:	jne    141c0c2
 141c2c0:	jmp    141c4fd
 141c2c5:	mov    edx,DWORD PTR [esp+0x5c]
 141c2c9:	mov    eax,DWORD PTR [ebp+0x8]
 141c2cc:	mov    eax,DWORD PTR [eax+0x14]
 141c2cf:	test   eax,eax
 141c2d1:	je     141c4fd
 141c2d7:	mov    ecx,DWORD PTR [eax+0xc]
 141c2da:	mov    DWORD PTR [esp+0xc],edx
 141c2de:	mov    DWORD PTR [esp+0x8],ecx
 141c2e2:	mov    DWORD PTR [esp],eax
 141c2e5:	mov    DWORD PTR [esp+0x14],0x0
 141c2ed:	mov    DWORD PTR [esp+0x10],0x0
 141c2f5:	mov    DWORD PTR [esp+0x4],0x3
 141c2fd:	mov    DWORD PTR [esp+0x3c],ebx
 141c301:	call   ec9974  ; ABH.GameDatas.Battle.SkillBattleDataBase::SpawnVisualEffects
 141c306:	mov    eax,DWORD PTR [esp+0x54]
 141c30a:	mov    esi,DWORD PTR [eax+0x8]
 141c30d:	test   esi,esi
 141c30f:	je     141c4f5
 141c315:	mov    eax,DWORD PTR [esp+0x50]
 141c319:	mov    eax,DWORD PTR [eax]
 141c31b:	mov    ecx,DWORD PTR [esi]
 141c31d:	movzx  edx,WORD PTR [ecx+0xaa]
 141c324:	test   edx,edx
 141c326:	je     141c337
 141c328:	mov    edi,DWORD PTR [ecx+0x4c]
 141c32b:	xor    ebx,ebx
 141c32d:	cmp    DWORD PTR [edi+ebx*8],eax
 141c330:	je     141c351
 141c332:	inc    ebx
 141c333:	cmp    ebx,edx
 141c335:	jb     141c32d
 141c337:	mov    DWORD PTR [esp+0x4],eax
 141c33b:	mov    DWORD PTR [esp],esi
 141c33e:	mov    DWORD PTR [esp+0x8],0x1f
 141c346:	mov    ebx,DWORD PTR [esp+0x3c]
 141c34a:	call   1c1964
 141c34f:	jmp    141c360
 141c351:	mov    eax,DWORD PTR [edi+ebx*8+0x4]
 141c355:	lea    eax,[ecx+eax*8+0x1ac]
 141c35c:	mov    ebx,DWORD PTR [esp+0x3c]
 141c360:	mov    ecx,DWORD PTR [eax+0x4]
 141c363:	mov    DWORD PTR [esp+0x4],ecx
 141c367:	mov    DWORD PTR [esp],esi
 141c36a:	call   DWORD PTR [eax]
 141c36c:	fstp   DWORD PTR [esp+0x64]
 141c370:	movss  xmm0,DWORD PTR [esp+0x64]
 141c376:	mov    eax,DWORD PTR [esp+0x54]
 141c37a:	mov    eax,DWORD PTR [eax+0x8]
 141c37d:	mov    DWORD PTR [esp+0x5c],eax
 141c381:	mov    eax,DWORD PTR [esp+0x50]
 141c385:	mov    eax,DWORD PTR [eax]
 141c387:	mov    ecx,DWORD PTR [esi]
 141c389:	movzx  edx,WORD PTR [ecx+0xaa]
 141c390:	test   edx,edx
 141c392:	je     141c3a3
 141c394:	mov    edi,DWORD PTR [ecx+0x4c]
 141c397:	xor    ebx,ebx
 141c399:	cmp    DWORD PTR [edi+ebx*8],eax
 141c39c:	je     141c3c9
 141c39e:	inc    ebx
 141c39f:	cmp    ebx,edx
 141c3a1:	jb     141c399
 141c3a3:	mov    DWORD PTR [esp+0x4],eax
 141c3a7:	mov    DWORD PTR [esp],esi
 141c3aa:	mov    DWORD PTR [esp+0x8],0x6f
 141c3b2:	mov    ebx,DWORD PTR [esp+0x3c]
 141c3b6:	movss  DWORD PTR [esp+0x58],xmm0
 141c3bc:	call   1c1964
 141c3c1:	movss  xmm0,DWORD PTR [esp+0x58]
 141c3c7:	jmp    141c3d8
 141c3c9:	mov    eax,DWORD PTR [edi+ebx*8+0x4]
 141c3cd:	lea    eax,[ecx+eax*8+0x42c]
 141c3d4:	mov    ebx,DWORD PTR [esp+0x3c]
 141c3d8:	mov    ecx,DWORD PTR [eax+0x4]
 141c3db:	mov    DWORD PTR [esp+0xc],ecx
 141c3df:	mov    ecx,DWORD PTR [esp+0x5c]
 141c3e3:	mov    DWORD PTR [esp+0x8],ecx
 141c3e7:	movss  DWORD PTR [esp+0x4],xmm0
 141c3ed:	mov    DWORD PTR [esp],esi
 141c3f0:	call   DWORD PTR [eax]
 141c3f2:	mov    DWORD PTR [esp+0x4],0x0
 141c3fa:	mov    DWORD PTR [esp],0x0
 141c401:	call   109314e  ; DIContainerLogic::GetBattleService
 141c406:	test   eax,eax
 141c408:	mov    edx,DWORD PTR [ebp+0x8]
 141c40b:	je     141c4fd
 141c411:	mov    esi,DWORD PTR [esp+0x54]
 141c415:	mov    ecx,DWORD PTR [esi+0x8]
 141c418:	mov    edx,DWORD PTR [edx+0x10]
 141c41b:	mov    DWORD PTR [esp+0xc],ecx
 141c41f:	mov    DWORD PTR [esp+0x8],edx
 141c423:	mov    DWORD PTR [esp+0x4],ecx
 141c427:	mov    DWORD PTR [esp],eax
 141c42a:	mov    DWORD PTR [esp+0x20],0x0
 141c432:	mov    DWORD PTR [esp+0x1c],0x0
 141c43a:	mov    DWORD PTR [esp+0x18],0x0
 141c442:	mov    DWORD PTR [esp+0x14],0x1
 141c44a:	mov    DWORD PTR [esp+0x10],0x0
 141c452:	call   508d21  ; ABH.Services.Logic.BattleService::DealDamageFromCurrentTurn
 141c457:	mov    esi,DWORD PTR [esi+0x8]
 141c45a:	test   esi,esi
 141c45c:	je     141c4f5
 141c462:	mov    eax,DWORD PTR [esp+0x50]
 141c466:	mov    eax,DWORD PTR [eax]
 141c468:	mov    ecx,DWORD PTR [esi]
 141c46a:	movzx  edx,WORD PTR [ecx+0xaa]
 141c471:	test   edx,edx
 141c473:	je     141c484
 141c475:	mov    edi,DWORD PTR [ecx+0x4c]
 141c478:	xor    ebx,ebx
 141c47a:	cmp    DWORD PTR [edi+ebx*8],eax
 141c47d:	je     141c4a0
 141c47f:	inc    ebx
 141c480:	cmp    ebx,edx
 141c482:	jb     141c47a
 141c484:	mov    DWORD PTR [esp+0x4],eax
 141c488:	mov    DWORD PTR [esp],esi
 141c48b:	mov    DWORD PTR [esp+0x8],0x11
 141c493:	mov    ebx,DWORD PTR [esp+0x3c]
 141c497:	call   1c1964
 141c49c:	mov    ecx,eax
 141c49e:	jmp    141c4af
 141c4a0:	mov    eax,DWORD PTR [edi+ebx*8+0x4]
 141c4a4:	lea    ecx,[ecx+eax*8+0x13c]
 141c4ab:	mov    ebx,DWORD PTR [esp+0x3c]
 141c4af:	mov    eax,DWORD PTR [ecx+0x4]
 141c4b2:	mov    DWORD PTR [esp+0x4],eax
 141c4b6:	mov    DWORD PTR [esp],esi
 141c4b9:	call   DWORD PTR [ecx]
 141c4bb:	test   eax,eax
 141c4bd:	je     141c4fd
 141c4bf:	mov    DWORD PTR [esp],eax
 141c4c2:	mov    DWORD PTR [esp+0x4],0x0
 141c4ca:	call   1501684  ; UnityEngine.Component::get_gameObject
 141c4cf:	test   eax,eax
 141c4d1:	je     141c4fd
 141c4d3:	mov    DWORD PTR [esp],eax
 141c4d6:	mov    DWORD PTR [esp+0x8],0x0
 141c4de:	mov    DWORD PTR [esp+0x4],0x0
 141c4e6:	call   137e9a1  ; UnityEngine.GameObject::SetActive
 141c4eb:	xor    eax,eax
 141c4ed:	lea    esp,[ebp-0xc]
 141c4f0:	pop    esi
 141c4f1:	pop    edi
 141c4f2:	pop    ebx
 141c4f3:	pop    ebp
 141c4f4:	ret
 141c4f5:	mov    ebx,DWORD PTR [esp+0x3c]
 141c4f9:	jmp    141c4fd
 141c4fb:	mov    ebx,edi
 141c4fd:	call   1fbc48
 141c502:	call   13f24e0