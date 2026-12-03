
C:\Users\Adria\Downloads\epic-rust-continuation\analysis\libil2cpp-x86.so:     file format elf32-i386


Disassembly of section .text:

01605c8f:
 1605c8f:	push   ebp
 1605c90:	mov    ebp,esp
 1605c92:	push   ebx
 1605c93:	push   edi
 1605c94:	push   esi
 1605c95:	and    esp,0xfffffff0
 1605c98:	sub    esp,0xb0
 1605c9e:	call   1605ca3
 1605ca3:	pop    ebx
 1605ca4:	add    ebx,0x90c2a1
 1605caa:	mov    esi,DWORD PTR [ebp+0x8]
 1605cad:	mov    al,BYTE PTR [ebx+0x66bae]
 1605cb3:	test   al,al
 1605cb5:	jne    1605cce
 1605cb7:	lea    eax,[ebx-0x66fdcc]
 1605cbd:	mov    eax,DWORD PTR [eax]
 1605cbf:	mov    DWORD PTR [esp],eax
 1605cc2:	call   1ca6e8
 1605cc7:	mov    BYTE PTR [ebx+0x66bae],0x1
 1605cce:	xorps  xmm0,xmm0
 1605cd1:	movaps XMMWORD PTR [esp+0x90],xmm0
 1605cd9:	mov    DWORD PTR [esp+0xa0],0x0
 1605ce4:	movaps XMMWORD PTR [esp+0x80],xmm0
 1605cec:	test   esi,esi
 1605cee:	je     16060c9
 1605cf4:	mov    eax,DWORD PTR [esi]
 1605cf6:	mov    ecx,DWORD PTR [eax+0x5f0]
 1605cfc:	mov    DWORD PTR [esp+0x4],ecx
 1605d00:	mov    DWORD PTR [esp],esi
 1605d03:	call   DWORD PTR [eax+0x5ec]
 1605d09:	test   al,al
 1605d0b:	jne    1606090
 1605d11:	mov    eax,DWORD PTR [ebp+0xc]
 1605d14:	mov    eax,DWORD PTR [eax+0xc]
 1605d17:	mov    eax,DWORD PTR [eax+0x54]
 1605d1a:	mov    eax,DWORD PTR [eax+0x18]
 1605d1d:	mov    DWORD PTR [esp+0x4],eax
 1605d21:	mov    DWORD PTR [esp],esi
 1605d24:	call   DWORD PTR [eax]
 1605d26:	test   eax,eax
 1605d28:	je     16060c9
 1605d2e:	lea    ecx,[ebx+0x4a2a0]
 1605d34:	mov    ecx,DWORD PTR [ecx]
 1605d36:	mov    DWORD PTR [esp+0x4],ecx
 1605d3a:	mov    DWORD PTR [esp],eax
 1605d3d:	call   61b4a2  ; shared address: System.Collections.Generic.Dictionary`2<object, object>::get_Values | System.Collections.Generic.Dictionary`2<string, UnityEngine.GUIStyle>::get_Values | System.Collections.Generic.Dictionary`2<string, ABH.GameDatas.Battle.BattleEffectGameData>::get_Values | +19 other aliases
 1605d42:	test   eax,eax
 1605d44:	je     16060c9
 1605d4a:	lea    ecx,[ebx+0x4a2a4]
 1605d50:	mov    ecx,DWORD PTR [ecx]
 1605d52:	mov    DWORD PTR [esp+0x8],ecx
 1605d56:	mov    DWORD PTR [esp+0x4],eax
 1605d5a:	lea    eax,[esp+0x68]
 1605d5e:	mov    DWORD PTR [esp],eax
 1605d61:	call   12374c5  ; shared address: System.Collections.Generic.Dictionary`2+ValueCollection<object, object>::GetEnumerator | System.Collections.Generic.Dictionary`2+ValueCollection<string, UnityEngine.GUIStyle>::GetEnumerator | System.Collections.Generic.Dictionary`2+ValueCollection<string, ABH.GameDatas.Battle.BattleEffectGameData>::GetEnumerator | +11 other aliases
 1605d66:	sub    esp,0x4
 1605d69:	mov    eax,DWORD PTR [esp+0x78]
 1605d6d:	mov    DWORD PTR [esp+0xa0],eax
 1605d74:	movsd  xmm0,QWORD PTR [esp+0x68]
 1605d7a:	movsd  xmm1,QWORD PTR [esp+0x70]
 1605d80:	movsd  QWORD PTR [esp+0x98],xmm1
 1605d89:	movsd  QWORD PTR [esp+0x90],xmm0
 1605d92:	xor    esi,esi
 1605d94:	lea    eax,[ebx+0x4a2b4]
 1605d9a:	mov    DWORD PTR [esp+0x14],eax
 1605d9e:	mov    DWORD PTR [esp+0x1c],0x0
 1605da6:	mov    eax,DWORD PTR [esp+0x14]
 1605daa:	mov    eax,DWORD PTR [eax]
 1605dac:	mov    DWORD PTR [esp+0x4],eax
 1605db0:	lea    eax,[esp+0x90]
 1605db7:	mov    DWORD PTR [esp],eax
 1605dba:	call   12276c5
 1605dbf:	test   al,al
 1605dc1:	je     1605fa8
 1605dc7:	lea    eax,[ebx+0x4a2a8]
 1605dcd:	mov    eax,DWORD PTR [eax]
 1605dcf:	mov    DWORD PTR [esp+0x4],eax
 1605dd3:	lea    eax,[esp+0x90]
 1605dda:	mov    DWORD PTR [esp],eax
 1605ddd:	call   1227754
 1605de2:	test   eax,eax
 1605de4:	je     1605fb2
 1605dea:	mov    eax,DWORD PTR [eax+0x8]
 1605ded:	test   eax,eax
 1605def:	je     1605fbc
 1605df5:	lea    ecx,[ebx+0x4a13c]
 1605dfb:	mov    ecx,DWORD PTR [ecx]
 1605dfd:	mov    DWORD PTR [esp+0x8],ecx
 1605e01:	mov    DWORD PTR [esp+0x4],eax
 1605e05:	lea    eax,[esp+0x58]
 1605e09:	mov    DWORD PTR [esp],eax
 1605e0c:	call   4c350f  ; shared address: System.Collections.Generic.List`1<object>::GetEnumerator | System.Collections.Generic.List`1<System.Configuration.ConfigurationProperty>::GetEnumerator | System.Collections.Generic.List`1<System.Net.Cookie>::GetEnumerator | +129 other aliases
 1605e11:	sub    esp,0x4
 1605e14:	movsd  xmm0,QWORD PTR [esp+0x58]
 1605e1a:	movsd  xmm1,QWORD PTR [esp+0x60]
 1605e20:	movsd  QWORD PTR [esp+0x88],xmm1
 1605e29:	movsd  QWORD PTR [esp+0x80],xmm0
 1605e32:	lea    eax,[ebx+0x4a148]
 1605e38:	mov    eax,DWORD PTR [eax]
 1605e3a:	mov    DWORD PTR [esp+0x4],eax
 1605e3e:	lea    eax,[esp+0x80]
 1605e45:	mov    DWORD PTR [esp],eax
 1605e48:	call   447e4e
 1605e4d:	mov    edi,0x78
 1605e52:	test   al,al
 1605e54:	je     1605e8f
 1605e56:	lea    eax,[ebx+0x4a140]
 1605e5c:	mov    eax,DWORD PTR [eax]
 1605e5e:	mov    DWORD PTR [esp+0x4],eax
 1605e62:	lea    eax,[esp+0x80]
 1605e69:	mov    DWORD PTR [esp],eax
 1605e6c:	call   447f1e
 1605e71:	test   eax,eax
 1605e73:	je     1605e9b
 1605e75:	mov    DWORD PTR [esp],eax
 1605e78:	mov    DWORD PTR [esp+0x4],0x0
 1605e80:	call   179af1c  ; ABH.Shared.Models.Generic.BattleEffect::get_EffectType
 1605e85:	mov    edi,0x99
 1605e8a:	cmp    eax,0x1c
 1605e8d:	jne    1605e32
 1605e8f:	mov    eax,DWORD PTR [esp+0x1c]
 1605e93:	mov    DWORD PTR [esp+0x18],eax
 1605e97:	jmp    1605ec3
 1605e99:	jmp    1605ea5
 1605e9b:	call   1fbc48
 1605ea0:	jmp    16060db
 1605ea5:	cmp    edx,0x1
 1605ea8:	jne    1605fc6
 1605eae:	mov    DWORD PTR [esp],eax
 1605eb1:	call   1ba3f0
 1605eb6:	mov    eax,DWORD PTR [eax]
 1605eb8:	mov    DWORD PTR [esp+0x18],eax
 1605ebc:	call   1b9ce0
 1605ec1:	mov    edi,esi
 1605ec3:	lea    eax,[ebx+0x48ab0]
 1605ec9:	mov    edx,DWORD PTR [eax]
 1605ecb:	mov    DWORD PTR [esp+0x1c],edx
 1605ecf:	mov    DWORD PTR [esp+0x40],edx
 1605ed3:	mov    DWORD PTR [esp+0x44],0x0
 1605edb:	movsd  xmm0,QWORD PTR [esp+0x80]
 1605ee4:	movsd  xmm1,QWORD PTR [esp+0x88]
 1605eed:	lea    eax,[esp+0x48]
 1605ef1:	movsd  QWORD PTR [eax+0x8],xmm1
 1605ef6:	movsd  QWORD PTR [eax],xmm0
 1605efa:	lea    eax,[ebx+0x431a4]
 1605f00:	mov    ecx,DWORD PTR [eax]
 1605f02:	movzx  edx,WORD PTR [edx+0xaa]
 1605f09:	test   edx,edx
 1605f0b:	je     1605f20
 1605f0d:	mov    eax,DWORD PTR [esp+0x1c]
 1605f11:	mov    esi,DWORD PTR [eax+0x4c]
 1605f14:	xor    eax,eax
 1605f16:	cmp    DWORD PTR [esi+eax*8],ecx
 1605f19:	je     1605f3c
 1605f1b:	inc    eax
 1605f1c:	cmp    eax,edx
 1605f1e:	jb     1605f16
 1605f20:	mov    esi,edi
 1605f22:	mov    DWORD PTR [esp+0x4],ecx
 1605f26:	lea    eax,[esp+0x40]
 1605f2a:	mov    DWORD PTR [esp],eax
 1605f2d:	mov    DWORD PTR [esp+0x8],0x0
 1605f35:	call   1c1964
 1605f3a:	jmp    1605f4b
 1605f3c:	mov    eax,DWORD PTR [esi+eax*8+0x4]
 1605f40:	mov    ecx,DWORD PTR [esp+0x1c]
 1605f44:	lea    eax,[ecx+eax*8+0xb4]
 1605f4b:	mov    esi,edi
 1605f4d:	mov    ecx,DWORD PTR [eax]
 1605f4f:	mov    eax,DWORD PTR [eax+0x4]
 1605f52:	mov    DWORD PTR [esp+0x4],eax
 1605f56:	lea    eax,[esp+0x40]
 1605f5a:	mov    DWORD PTR [esp],eax
 1605f5d:	call   ecx
 1605f5f:	xor    esi,esi
 1605f61:	cmp    edi,0x78
 1605f64:	mov    eax,DWORD PTR [esp+0x18]
 1605f68:	mov    DWORD PTR [esp+0x1c],eax
 1605f6c:	je     1605da6
 1605f72:	cmp    edi,0x99
 1605f78:	je     16060b4
 1605f7e:	mov    DWORD PTR [esp+0x1c],0x0
 1605f86:	cmp    DWORD PTR [esp+0x18],0x0
 1605f8b:	mov    esi,edi
 1605f8d:	je     1605da6
 1605f93:	mov    esi,edi
 1605f95:	mov    eax,DWORD PTR [esp+0x18]
 1605f99:	mov    DWORD PTR [esp],eax
 1605f9c:	call   1fbb20
 1605fa1:	jmp    1605da6
 1605fa6:	jmp    1605fc6
 1605fa8:	mov    DWORD PTR [esp+0x14],0x97
 1605fb0:	jmp    1605fea
 1605fb2:	call   1fbc48
 1605fb7:	call   1608243
 1605fbc:	call   1fbc48
 1605fc1:	jmp    16060e0
 1605fc6:	mov    ecx,0x1
 1605fcb:	cmp    edx,ecx
 1605fcd:	jne    16060d3
 1605fd3:	mov    DWORD PTR [esp+0x14],esi
 1605fd7:	mov    DWORD PTR [esp],eax
 1605fda:	call   1ba3f0
 1605fdf:	mov    eax,DWORD PTR [eax]
 1605fe1:	mov    DWORD PTR [esp+0x1c],eax
 1605fe5:	call   1b9ce0
 1605fea:	lea    eax,[ebx+0x48ab4]
 1605ff0:	mov    eax,DWORD PTR [eax]
 1605ff2:	mov    DWORD PTR [esp+0x20],eax
 1605ff6:	mov    DWORD PTR [esp+0x24],0x0
 1605ffe:	mov    ecx,DWORD PTR [esp+0xa0]
 1606005:	mov    DWORD PTR [esp+0x38],ecx
 1606009:	movsd  xmm0,QWORD PTR [esp+0x90]
 1606012:	movsd  xmm1,QWORD PTR [esp+0x98]
 160601b:	movsd  QWORD PTR [esp+0x30],xmm1
 1606021:	movsd  QWORD PTR [esp+0x28],xmm0
 1606027:	lea    ecx,[ebx+0x431a4]
 160602d:	mov    ecx,DWORD PTR [ecx]
 160602f:	movzx  edx,WORD PTR [eax+0xaa]
 1606036:	test   edx,edx
 1606038:	je     1606049
 160603a:	mov    esi,DWORD PTR [eax+0x4c]
 160603d:	xor    edi,edi
 160603f:	cmp    DWORD PTR [esi+edi*8],ecx
 1606042:	je     1606063
 1606044:	inc    edi
 1606045:	cmp    edi,edx
 1606047:	jb     160603f
 1606049:	mov    DWORD PTR [esp+0x4],ecx
 160604d:	lea    eax,[esp+0x20]
 1606051:	mov    DWORD PTR [esp],eax
 1606054:	mov    DWORD PTR [esp+0x8],0x0
 160605c:	call   1c1964
 1606061:	jmp    160606e
 1606063:	mov    ecx,DWORD PTR [esi+edi*8+0x4]
 1606067:	lea    eax,[eax+ecx*8+0xb4]
 160606e:	mov    ecx,DWORD PTR [eax+0x4]
 1606071:	mov    DWORD PTR [esp+0x4],ecx
 1606075:	lea    ecx,[esp+0x20]
 1606079:	mov    DWORD PTR [esp],ecx
 160607c:	call   DWORD PTR [eax]
 160607e:	mov    eax,DWORD PTR [esp+0x14]
 1606082:	cmp    eax,0x97
 1606087:	je     16060a7
 1606089:	cmp    eax,0x99
 160608e:	jne    1606094
 1606090:	xor    eax,eax
 1606092:	jmp    16060a9
 1606094:	cmp    DWORD PTR [esp+0x1c],0x0
 1606099:	je     16060a7
 160609b:	mov    eax,DWORD PTR [esp+0x1c]
 160609f:	mov    DWORD PTR [esp],eax
 16060a2:	call   1fbb20
 16060a7:	mov    al,0x1
 16060a9:	movzx  eax,al
 16060ac:	lea    esp,[ebp-0xc]
 16060af:	pop    esi
 16060b0:	pop    edi
 16060b1:	pop    ebx
 16060b2:	pop    ebp
 16060b3:	ret
 16060b4:	mov    DWORD PTR [esp+0x14],0x99
 16060bc:	mov    eax,DWORD PTR [esp+0x18]
 16060c0:	mov    DWORD PTR [esp+0x1c],eax
 16060c4:	jmp    1605fea
 16060c9:	call   1fbc48
 16060ce:	call   1608243
 16060d3:	mov    DWORD PTR [esp],eax
 16060d6:	call   1b9bd0
 16060db:	call   1608243
 16060e0:	call   1608243