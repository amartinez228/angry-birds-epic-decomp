
C:\Users\Adria\Downloads\epic-rust\analysis\libil2cpp-x86.so:     file format elf32-i386


Disassembly of section .text:

00529c03:
  529c03:	push   ebp
  529c04:	mov    ebp,esp
  529c06:	push   ebx
  529c07:	push   edi
  529c08:	push   esi
  529c09:	and    esp,0xfffffff0
  529c0c:	sub    esp,0x50
  529c0f:	call   529c14
  529c14:	pop    ebx
  529c15:	add    ebx,0x19e8330
  529c1b:	mov    edi,DWORD PTR [ebp+0x14]
  529c1e:	mov    al,BYTE PTR [ebx+0x5d598]
  529c24:	test   al,al
  529c26:	jne    529c3f
  529c28:	lea    eax,[ebx-0x66f218]
  529c2e:	mov    eax,DWORD PTR [eax]
  529c30:	mov    DWORD PTR [esp],eax
  529c33:	call   1ca6e8
  529c38:	mov    BYTE PTR [ebx+0x5d598],0x1
  529c3f:	test   edi,edi
  529c41:	je     52a0c3
  529c47:	mov    DWORD PTR [esp],edi
  529c4a:	mov    DWORD PTR [esp+0x4],0x0
  529c52:	call   179af85  ; ABH.Shared.Models.Generic.BattleEffect::get_Values
  529c57:	test   eax,eax
  529c59:	je     52a0c3
  529c5f:	mov    esi,DWORD PTR [ebp+0x10]
  529c62:	lea    ecx,[ebx+0x4a4f0]
  529c68:	mov    ecx,DWORD PTR [ecx]
  529c6a:	mov    DWORD PTR [esp+0x4],ecx
  529c6e:	mov    DWORD PTR [esp],eax
  529c71:	call   4d5492  ; System.Collections.Generic.List`1<float>::get_Count
  529c76:	cmp    eax,0x2
  529c79:	jne    529d3b
  529c7f:	mov    DWORD PTR [esp],edi
  529c82:	mov    DWORD PTR [esp+0x4],0x0
  529c8a:	call   179af85  ; ABH.Shared.Models.Generic.BattleEffect::get_Values
  529c8f:	test   eax,eax
  529c91:	je     52a0c3
  529c97:	lea    edi,[ebx+0x4a30c]
  529c9d:	mov    ecx,DWORD PTR [edi]
  529c9f:	mov    DWORD PTR [esp+0x8],ecx
  529ca3:	mov    DWORD PTR [esp],eax
  529ca6:	mov    DWORD PTR [esp+0x4],0x1
  529cae:	call   4d54a2  ; System.Collections.Generic.List`1<float>::get_Item
  529cb3:	fstp   DWORD PTR [esp+0x40]
  529cb7:	test   esi,esi
  529cb9:	je     52a0c3
  529cbf:	movss  xmm0,DWORD PTR [esp+0x40]
  529cc5:	mov    edx,DWORD PTR [esi+0x20]
  529cc8:	ucomiss xmm0,DWORD PTR [ebx-0x64fc28]
  529ccf:	jne    529d94
  529cd5:	jp     529d94
  529cdb:	mov    DWORD PTR [esp+0x20],edi
  529cdf:	mov    DWORD PTR [esp+0x28],edx
  529ce3:	mov    esi,DWORD PTR [esi+0x24]
  529ce6:	test   esi,esi
  529ce8:	je     52a0c3
  529cee:	lea    eax,[ebx+0x45874]
  529cf4:	mov    DWORD PTR [esp+0x1c],eax
  529cf8:	mov    eax,DWORD PTR [eax]
  529cfa:	mov    ecx,DWORD PTR [esi]
  529cfc:	mov    DWORD PTR [esp+0x24],ecx
  529d00:	movzx  edx,WORD PTR [ecx+0xaa]
  529d07:	test   edx,edx
  529d09:	je     529d22
  529d0b:	mov    ecx,DWORD PTR [esp+0x24]
  529d0f:	mov    edi,DWORD PTR [ecx+0x4c]
  529d12:	xor    ecx,ecx
  529d14:	cmp    DWORD PTR [edi+ecx*8],eax
  529d17:	je     529ed8
  529d1d:	inc    ecx
  529d1e:	cmp    ecx,edx
  529d20:	jb     529d14
  529d22:	mov    DWORD PTR [esp+0x4],eax
  529d26:	mov    DWORD PTR [esp],esi
  529d29:	mov    DWORD PTR [esp+0x8],0x19
  529d31:	call   1c1964
  529d36:	jmp    529ee7
  529d3b:	test   esi,esi
  529d3d:	je     52a0c3
  529d43:	mov    edx,DWORD PTR [esi+0x20]
  529d46:	test   edx,edx
  529d48:	je     52a0c3
  529d4e:	lea    eax,[ebx+0x45874]
  529d54:	mov    DWORD PTR [esp+0x20],eax
  529d58:	mov    eax,DWORD PTR [eax]
  529d5a:	mov    ecx,DWORD PTR [edx]
  529d5c:	mov    DWORD PTR [esp+0x24],edx
  529d60:	movzx  edx,WORD PTR [ecx+0xaa]
  529d67:	test   edx,edx
  529d69:	je     529d7a
  529d6b:	mov    edi,DWORD PTR [ecx+0x4c]
  529d6e:	xor    esi,esi
  529d70:	cmp    DWORD PTR [edi+esi*8],eax
  529d73:	je     529ded
  529d75:	inc    esi
  529d76:	cmp    esi,edx
  529d78:	jb     529d70
  529d7a:	mov    DWORD PTR [esp+0x4],eax
  529d7e:	mov    edi,DWORD PTR [esp+0x24]
  529d82:	mov    DWORD PTR [esp],edi
  529d85:	mov    DWORD PTR [esp+0x8],0x19
  529d8d:	call   1c1964
  529d92:	jmp    529dfc
  529d94:	mov    DWORD PTR [esp+0x20],edi
  529d98:	test   edx,edx
  529d9a:	je     52a0c3
  529da0:	lea    eax,[ebx+0x45874]
  529da6:	mov    DWORD PTR [esp+0x1c],eax
  529daa:	mov    eax,DWORD PTR [eax]
  529dac:	mov    ecx,DWORD PTR [edx]
  529dae:	mov    DWORD PTR [esp+0x28],edx
  529db2:	movzx  edx,WORD PTR [ecx+0xaa]
  529db9:	test   edx,edx
  529dbb:	je     529dd0
  529dbd:	mov    edi,DWORD PTR [ecx+0x4c]
  529dc0:	xor    esi,esi
  529dc2:	cmp    DWORD PTR [edi+esi*8],eax
  529dc5:	je     529f9a
  529dcb:	inc    esi
  529dcc:	cmp    esi,edx
  529dce:	jb     529dc2
  529dd0:	mov    DWORD PTR [esp+0x4],eax
  529dd4:	mov    edi,DWORD PTR [esp+0x28]
  529dd8:	mov    DWORD PTR [esp],edi
  529ddb:	mov    DWORD PTR [esp+0x8],0x19
  529de3:	call   1c1964
  529de8:	jmp    529fa9
  529ded:	mov    eax,DWORD PTR [edi+esi*8+0x4]
  529df1:	lea    eax,[ecx+eax*8+0x17c]
  529df8:	mov    edi,DWORD PTR [esp+0x24]
  529dfc:	mov    ecx,DWORD PTR [eax+0x4]
  529dff:	mov    DWORD PTR [esp+0x4],ecx
  529e03:	mov    DWORD PTR [esp],edi
  529e06:	call   DWORD PTR [eax]
  529e08:	fstp   DWORD PTR [esp+0x48]
  529e0c:	movss  xmm0,DWORD PTR [esp+0x48]
  529e12:	movss  DWORD PTR [esp+0x28],xmm0
  529e18:	mov    eax,DWORD PTR [ebp+0x14]
  529e1b:	mov    DWORD PTR [esp],eax
  529e1e:	mov    DWORD PTR [esp+0x4],0x0
  529e26:	call   179af85  ; ABH.Shared.Models.Generic.BattleEffect::get_Values
  529e2b:	test   eax,eax
  529e2d:	mov    esi,DWORD PTR [ebp+0x10]
  529e30:	je     52a0c3
  529e36:	lea    ecx,[ebx+0x4a30c]
  529e3c:	mov    ecx,DWORD PTR [ecx]
  529e3e:	mov    DWORD PTR [esp+0x8],ecx
  529e42:	mov    DWORD PTR [esp],eax
  529e45:	mov    DWORD PTR [esp+0x4],0x0
  529e4d:	call   4d54a2  ; System.Collections.Generic.List`1<float>::get_Item
  529e52:	fstp   DWORD PTR [esp+0x44]
  529e56:	mov    eax,DWORD PTR [esi+0x24]
  529e59:	mov    DWORD PTR [esp+0x1c],eax
  529e5d:	mov    eax,DWORD PTR [esp+0x20]
  529e61:	mov    eax,DWORD PTR [eax]
  529e63:	movss  xmm0,DWORD PTR [esp+0x28]
  529e69:	mulss  xmm0,DWORD PTR [esp+0x44]
  529e6f:	divss  xmm0,DWORD PTR [ebx-0x64fc2c]
  529e77:	mov    ecx,DWORD PTR [edi]
  529e79:	movzx  edx,WORD PTR [ecx+0xaa]
  529e80:	test   edx,edx
  529e82:	je     529e93
  529e84:	mov    edi,DWORD PTR [ecx+0x4c]
  529e87:	xor    esi,esi
  529e89:	cmp    DWORD PTR [edi+esi*8],eax
  529e8c:	je     529eb9
  529e8e:	inc    esi
  529e8f:	cmp    esi,edx
  529e91:	jb     529e89
  529e93:	mov    DWORD PTR [esp+0x4],eax
  529e97:	mov    esi,DWORD PTR [esp+0x24]
  529e9b:	mov    DWORD PTR [esp],esi
  529e9e:	mov    DWORD PTR [esp+0x8],0x70
  529ea6:	movss  DWORD PTR [esp+0x28],xmm0
  529eac:	call   1c1964
  529eb1:	movss  xmm0,DWORD PTR [esp+0x28]
  529eb7:	jmp    529ec8
  529eb9:	mov    eax,DWORD PTR [edi+esi*8+0x4]
  529ebd:	lea    eax,[ecx+eax*8+0x434]
  529ec4:	mov    esi,DWORD PTR [esp+0x24]
  529ec8:	mov    ecx,DWORD PTR [eax+0x4]
  529ecb:	mov    DWORD PTR [esp+0xc],ecx
  529ecf:	mov    ecx,DWORD PTR [esp+0x1c]
  529ed3:	jmp    52a07e
  529ed8:	mov    eax,DWORD PTR [edi+ecx*8+0x4]
  529edc:	mov    ecx,DWORD PTR [esp+0x24]
  529ee0:	lea    eax,[ecx+eax*8+0x17c]
  529ee7:	mov    ecx,DWORD PTR [eax+0x4]
  529eea:	mov    DWORD PTR [esp+0x4],ecx
  529eee:	mov    DWORD PTR [esp],esi
  529ef1:	call   DWORD PTR [eax]
  529ef3:	fstp   DWORD PTR [esp+0x34]
  529ef7:	movss  xmm0,DWORD PTR [esp+0x34]
  529efd:	movss  DWORD PTR [esp+0x24],xmm0
  529f03:	mov    eax,DWORD PTR [ebp+0x14]
  529f06:	mov    DWORD PTR [esp],eax
  529f09:	mov    DWORD PTR [esp+0x4],0x0
  529f11:	call   179af85  ; ABH.Shared.Models.Generic.BattleEffect::get_Values
  529f16:	test   eax,eax
  529f18:	mov    esi,DWORD PTR [esp+0x28]
  529f1c:	mov    ecx,DWORD PTR [esp+0x20]
  529f20:	je     52a0c3
  529f26:	mov    ecx,DWORD PTR [ecx]
  529f28:	mov    DWORD PTR [esp+0x8],ecx
  529f2c:	mov    DWORD PTR [esp],eax
  529f2f:	mov    DWORD PTR [esp+0x4],0x0
  529f37:	call   4d54a2  ; System.Collections.Generic.List`1<float>::get_Item
  529f3c:	fstp   DWORD PTR [esp+0x30]
  529f40:	test   esi,esi
  529f42:	mov    eax,DWORD PTR [ebp+0x10]
  529f45:	je     52a0c3
  529f4b:	mov    eax,DWORD PTR [eax+0x24]
  529f4e:	mov    DWORD PTR [esp+0x20],eax
  529f52:	mov    eax,DWORD PTR [esp+0x1c]
  529f56:	mov    eax,DWORD PTR [eax]
  529f58:	movss  xmm0,DWORD PTR [esp+0x24]
  529f5e:	mulss  xmm0,DWORD PTR [esp+0x30]
  529f64:	divss  xmm0,DWORD PTR [ebx-0x64fc2c]
  529f6c:	mov    ecx,DWORD PTR [esi]
  529f6e:	movzx  edx,WORD PTR [ecx+0xaa]
  529f75:	test   edx,edx
  529f77:	je     52a03e
  529f7d:	mov    edi,DWORD PTR [ecx+0x4c]
  529f80:	xor    esi,esi
  529f82:	cmp    DWORD PTR [edi+esi*8],eax
  529f85:	je     529f91
  529f87:	inc    esi
  529f88:	cmp    esi,edx
  529f8a:	jb     529f82
  529f8c:	jmp    52a03e
  529f91:	mov    eax,DWORD PTR [edi+esi*8+0x4]
  529f95:	jmp    52a068
  529f9a:	mov    eax,DWORD PTR [edi+esi*8+0x4]
  529f9e:	lea    eax,[ecx+eax*8+0x17c]
  529fa5:	mov    edi,DWORD PTR [esp+0x28]
  529fa9:	mov    ecx,DWORD PTR [eax+0x4]
  529fac:	mov    DWORD PTR [esp+0x4],ecx
  529fb0:	mov    DWORD PTR [esp],edi
  529fb3:	call   DWORD PTR [eax]
  529fb5:	fstp   DWORD PTR [esp+0x3c]
  529fb9:	movss  xmm0,DWORD PTR [esp+0x3c]
  529fbf:	movss  DWORD PTR [esp+0x24],xmm0
  529fc5:	mov    eax,DWORD PTR [ebp+0x14]
  529fc8:	mov    DWORD PTR [esp],eax
  529fcb:	mov    DWORD PTR [esp+0x4],0x0
  529fd3:	call   179af85  ; ABH.Shared.Models.Generic.BattleEffect::get_Values
  529fd8:	test   eax,eax
  529fda:	mov    esi,DWORD PTR [ebp+0x10]
  529fdd:	je     52a0c3
  529fe3:	mov    ecx,DWORD PTR [esp+0x20]
  529fe7:	mov    ecx,DWORD PTR [ecx]
  529fe9:	mov    DWORD PTR [esp+0x8],ecx
  529fed:	mov    DWORD PTR [esp],eax
  529ff0:	mov    DWORD PTR [esp+0x4],0x0
  529ff8:	call   4d54a2  ; System.Collections.Generic.List`1<float>::get_Item
  529ffd:	fstp   DWORD PTR [esp+0x38]
  52a001:	mov    eax,DWORD PTR [esi+0x24]
  52a004:	mov    DWORD PTR [esp+0x20],eax
  52a008:	mov    eax,DWORD PTR [esp+0x1c]
  52a00c:	mov    eax,DWORD PTR [eax]
  52a00e:	movss  xmm0,DWORD PTR [esp+0x24]
  52a014:	mulss  xmm0,DWORD PTR [esp+0x38]
  52a01a:	divss  xmm0,DWORD PTR [ebx-0x64fc2c]
  52a022:	mov    ecx,DWORD PTR [edi]
  52a024:	movzx  edx,WORD PTR [ecx+0xaa]
  52a02b:	test   edx,edx
  52a02d:	je     52a03e
  52a02f:	mov    esi,DWORD PTR [ecx+0x4c]
  52a032:	xor    edi,edi
  52a034:	cmp    DWORD PTR [esi+edi*8],eax
  52a037:	je     52a064
  52a039:	inc    edi
  52a03a:	cmp    edi,edx
  52a03c:	jb     52a034
  52a03e:	mov    DWORD PTR [esp+0x4],eax
  52a042:	mov    esi,DWORD PTR [esp+0x28]
  52a046:	mov    DWORD PTR [esp],esi
  52a049:	mov    DWORD PTR [esp+0x8],0x70
  52a051:	movss  DWORD PTR [esp+0x24],xmm0
  52a057:	call   1c1964
  52a05c:	movss  xmm0,DWORD PTR [esp+0x24]
  52a062:	jmp    52a073
  52a064:	mov    eax,DWORD PTR [esi+edi*8+0x4]
  52a068:	lea    eax,[ecx+eax*8+0x434]
  52a06f:	mov    esi,DWORD PTR [esp+0x28]
  52a073:	mov    ecx,DWORD PTR [eax+0x4]
  52a076:	mov    DWORD PTR [esp+0xc],ecx
  52a07a:	mov    ecx,DWORD PTR [esp+0x20]
  52a07e:	mov    DWORD PTR [esp+0x8],ecx
  52a082:	movss  DWORD PTR [esp+0x4],xmm0
  52a088:	mov    DWORD PTR [esp],esi
  52a08b:	call   DWORD PTR [eax]
  52a08d:	mov    eax,DWORD PTR [ebp+0x10]
  52a090:	test   eax,eax
  52a092:	je     52a0c3
  52a094:	mov    DWORD PTR [esp],eax
  52a097:	mov    DWORD PTR [esp+0x8],0x0
  52a09f:	mov    DWORD PTR [esp+0x4],0x0
  52a0a7:	call   ec08b6  ; ABH.GameDatas.Battle.BattleEffectGameData::EvaluateEffect
  52a0ac:	movss  xmm0,DWORD PTR [ebp+0xc]
  52a0b1:	movss  DWORD PTR [esp+0x2c],xmm0
  52a0b7:	fld    DWORD PTR [esp+0x2c]
  52a0bb:	lea    esp,[ebp-0xc]
  52a0be:	pop    esi
  52a0bf:	pop    edi
  52a0c0:	pop    ebx
  52a0c1:	pop    ebp
  52a0c2:	ret
  52a0c3:	call   1fbc48
  52a0c8:	call   540b98