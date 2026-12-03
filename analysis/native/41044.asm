
C:\Users\Adria\Downloads\epic-rust-continuation\analysis\libil2cpp-x86.so:     file format elf32-i386


Disassembly of section .text:

005169f6:
  5169f6:	push   ebp
  5169f7:	mov    ebp,esp
  5169f9:	push   ebx
  5169fa:	push   edi
  5169fb:	push   esi
  5169fc:	and    esp,0xfffffff0
  5169ff:	sub    esp,0x40
  516a02:	call   516a07
  516a07:	pop    ebx
  516a08:	add    ebx,0x19fb53d
  516a0e:	mov    esi,DWORD PTR [ebp+0x10]
  516a11:	mov    al,BYTE PTR [ebx+0x5d544]
  516a17:	test   al,al
  516a19:	jne    516a32
  516a1b:	lea    eax,[ebx-0x66f554]
  516a21:	mov    eax,DWORD PTR [eax]
  516a23:	mov    DWORD PTR [esp],eax
  516a26:	call   1ca6e8
  516a2b:	mov    BYTE PTR [ebx+0x5d544],0x1
  516a32:	test   esi,esi
  516a34:	je     516d4c
  516a3a:	lea    eax,[ebx+0x45874]
  516a40:	mov    DWORD PTR [esp+0x2c],eax
  516a44:	mov    eax,DWORD PTR [eax]
  516a46:	mov    ecx,DWORD PTR [esi]
  516a48:	movzx  edx,WORD PTR [ecx+0xaa]
  516a4f:	test   edx,edx
  516a51:	je     516a62
  516a53:	mov    edi,DWORD PTR [ecx+0x4c]
  516a56:	xor    esi,esi
  516a58:	cmp    DWORD PTR [edi+esi*8],eax
  516a5b:	je     516a7d
  516a5d:	inc    esi
  516a5e:	cmp    esi,edx
  516a60:	jb     516a58
  516a62:	mov    DWORD PTR [esp+0x4],eax
  516a66:	mov    esi,DWORD PTR [ebp+0x10]
  516a69:	mov    DWORD PTR [esp],esi
  516a6c:	mov    DWORD PTR [esp+0x8],0x2f
  516a74:	call   1c1964
  516a79:	mov    ecx,eax
  516a7b:	jmp    516a8b
  516a7d:	mov    eax,DWORD PTR [edi+esi*8+0x4]
  516a81:	lea    ecx,[ecx+eax*8+0x22c]
  516a88:	mov    esi,DWORD PTR [ebp+0x10]
  516a8b:	mov    eax,DWORD PTR [ecx+0x4]
  516a8e:	mov    DWORD PTR [esp+0x4],eax
  516a92:	mov    DWORD PTR [esp],esi
  516a95:	call   DWORD PTR [ecx]
  516a97:	mov    DWORD PTR [esp+0x8],eax
  516a9b:	mov    eax,DWORD PTR [ebp+0xc]
  516a9e:	mov    DWORD PTR [esp+0x4],eax
  516aa2:	call   50c1bb  ; ABH.Services.Logic.BattleService::IsRageAvailiable
  516aa7:	test   al,al
  516aa9:	je     516d44
  516aaf:	mov    eax,DWORD PTR [esp+0x2c]
  516ab3:	mov    eax,DWORD PTR [eax]
  516ab5:	mov    ecx,DWORD PTR [esi]
  516ab7:	movzx  edx,WORD PTR [ecx+0xaa]
  516abe:	test   edx,edx
  516ac0:	je     516ad1
  516ac2:	mov    edi,DWORD PTR [ecx+0x4c]
  516ac5:	xor    esi,esi
  516ac7:	cmp    DWORD PTR [edi+esi*8],eax
  516aca:	je     516aec
  516acc:	inc    esi
  516acd:	cmp    esi,edx
  516acf:	jb     516ac7
  516ad1:	mov    DWORD PTR [esp+0x4],eax
  516ad5:	mov    esi,DWORD PTR [ebp+0x10]
  516ad8:	mov    DWORD PTR [esp],esi
  516adb:	mov    DWORD PTR [esp+0x8],0x2f
  516ae3:	call   1c1964
  516ae8:	mov    ecx,eax
  516aea:	jmp    516afa
  516aec:	mov    eax,DWORD PTR [edi+esi*8+0x4]
  516af0:	lea    ecx,[ecx+eax*8+0x22c]
  516af7:	mov    esi,DWORD PTR [ebp+0x10]
  516afa:	mov    eax,DWORD PTR [ecx+0x4]
  516afd:	mov    DWORD PTR [esp+0x4],eax
  516b01:	mov    DWORD PTR [esp],esi
  516b04:	call   DWORD PTR [ecx]
  516b06:	mov    ecx,DWORD PTR [ebp+0xc]
  516b09:	test   ecx,ecx
  516b0b:	je     516d4c
  516b11:	movss  xmm0,DWORD PTR [ebp+0x14]
  516b16:	movss  DWORD PTR [esp+0x28],xmm0
  516b1c:	mov    DWORD PTR [esp+0x4],eax
  516b20:	mov    DWORD PTR [esp],ecx
  516b23:	mov    DWORD PTR [esp+0x8],0x0
  516b2b:	call   ec3193  ; ABH.GameDatas.Battle.BattleGameData::GetFactionRage
  516b30:	fstp   DWORD PTR [esp+0x38]
  516b34:	movss  xmm0,DWORD PTR [esp+0x38]
  516b3a:	addss  xmm0,DWORD PTR [ebp+0x14]
  516b3f:	ucomiss xmm0,DWORD PTR [ebx-0x64fc2c]
  516b46:	jbe    516bd2
  516b4c:	mov    eax,DWORD PTR [esp+0x2c]
  516b50:	mov    eax,DWORD PTR [eax]
  516b52:	mov    ecx,DWORD PTR [esi]
  516b54:	movzx  edx,WORD PTR [ecx+0xaa]
  516b5b:	test   edx,edx
  516b5d:	je     516b6e
  516b5f:	mov    edi,DWORD PTR [ecx+0x4c]
  516b62:	xor    esi,esi
  516b64:	cmp    DWORD PTR [edi+esi*8],eax
  516b67:	je     516b89
  516b69:	inc    esi
  516b6a:	cmp    esi,edx
  516b6c:	jb     516b64
  516b6e:	mov    DWORD PTR [esp+0x4],eax
  516b72:	mov    esi,DWORD PTR [ebp+0x10]
  516b75:	mov    DWORD PTR [esp],esi
  516b78:	mov    DWORD PTR [esp+0x8],0x2f
  516b80:	call   1c1964
  516b85:	mov    ecx,eax
  516b87:	jmp    516b97
  516b89:	mov    eax,DWORD PTR [edi+esi*8+0x4]
  516b8d:	lea    ecx,[ecx+eax*8+0x22c]
  516b94:	mov    esi,DWORD PTR [ebp+0x10]
  516b97:	mov    eax,DWORD PTR [ecx+0x4]
  516b9a:	mov    DWORD PTR [esp+0x4],eax
  516b9e:	mov    DWORD PTR [esp],esi
  516ba1:	call   DWORD PTR [ecx]
  516ba3:	mov    DWORD PTR [esp+0x4],eax
  516ba7:	mov    eax,DWORD PTR [ebp+0xc]
  516baa:	mov    DWORD PTR [esp],eax
  516bad:	mov    DWORD PTR [esp+0x8],0x0
  516bb5:	call   ec3193  ; ABH.GameDatas.Battle.BattleGameData::GetFactionRage
  516bba:	fstp   DWORD PTR [esp+0x34]
  516bbe:	movss  xmm0,DWORD PTR [ebx-0x64fc2c]
  516bc6:	subss  xmm0,DWORD PTR [esp+0x34]
  516bcc:	movss  DWORD PTR [esp+0x28],xmm0
  516bd2:	mov    eax,DWORD PTR [esp+0x2c]
  516bd6:	mov    eax,DWORD PTR [eax]
  516bd8:	mov    ecx,DWORD PTR [esi]
  516bda:	movzx  edx,WORD PTR [ecx+0xaa]
  516be1:	test   edx,edx
  516be3:	je     516bf4
  516be5:	mov    edi,DWORD PTR [ecx+0x4c]
  516be8:	xor    esi,esi
  516bea:	cmp    DWORD PTR [edi+esi*8],eax
  516bed:	je     516c0f
  516bef:	inc    esi
  516bf0:	cmp    esi,edx
  516bf2:	jb     516bea
  516bf4:	mov    DWORD PTR [esp+0x4],eax
  516bf8:	mov    esi,DWORD PTR [ebp+0x10]
  516bfb:	mov    DWORD PTR [esp],esi
  516bfe:	mov    DWORD PTR [esp+0x8],0x2f
  516c06:	call   1c1964
  516c0b:	mov    ecx,eax
  516c0d:	jmp    516c1d
  516c0f:	mov    eax,DWORD PTR [edi+esi*8+0x4]
  516c13:	lea    ecx,[ecx+eax*8+0x22c]
  516c1a:	mov    esi,DWORD PTR [ebp+0x10]
  516c1d:	mov    eax,DWORD PTR [ecx+0x4]
  516c20:	mov    DWORD PTR [esp+0x4],eax
  516c24:	mov    DWORD PTR [esp],esi
  516c27:	call   DWORD PTR [ecx]
  516c29:	mov    DWORD PTR [esp+0x24],eax
  516c2d:	mov    eax,DWORD PTR [esp+0x2c]
  516c31:	mov    eax,DWORD PTR [eax]
  516c33:	mov    ecx,DWORD PTR [esi]
  516c35:	movzx  edx,WORD PTR [ecx+0xaa]
  516c3c:	test   edx,edx
  516c3e:	je     516c4f
  516c40:	mov    esi,DWORD PTR [ecx+0x4c]
  516c43:	xor    edi,edi
  516c45:	cmp    DWORD PTR [esi+edi*8],eax
  516c48:	je     516c6a
  516c4a:	inc    edi
  516c4b:	cmp    edi,edx
  516c4d:	jb     516c45
  516c4f:	mov    DWORD PTR [esp+0x4],eax
  516c53:	mov    esi,DWORD PTR [ebp+0x10]
  516c56:	mov    DWORD PTR [esp],esi
  516c59:	mov    DWORD PTR [esp+0x8],0x2f
  516c61:	call   1c1964
  516c66:	mov    ecx,eax
  516c68:	jmp    516c78
  516c6a:	mov    eax,DWORD PTR [esi+edi*8+0x4]
  516c6e:	lea    ecx,[ecx+eax*8+0x22c]
  516c75:	mov    esi,DWORD PTR [ebp+0x10]
  516c78:	mov    eax,DWORD PTR [ecx+0x4]
  516c7b:	mov    DWORD PTR [esp+0x4],eax
  516c7f:	mov    DWORD PTR [esp],esi
  516c82:	call   DWORD PTR [ecx]
  516c84:	mov    DWORD PTR [esp+0x4],eax
  516c88:	mov    edi,DWORD PTR [ebp+0xc]
  516c8b:	mov    DWORD PTR [esp],edi
  516c8e:	mov    DWORD PTR [esp+0x8],0x0
  516c96:	call   ec3193  ; ABH.GameDatas.Battle.BattleGameData::GetFactionRage
  516c9b:	fstp   DWORD PTR [esp+0x30]
  516c9f:	movss  xmm0,DWORD PTR [esp+0x30]
  516ca5:	lea    eax,[ebx+0x44ec8]
  516cab:	mov    eax,DWORD PTR [eax]
  516cad:	test   BYTE PTR [eax+0xb2],0x1
  516cb4:	je     516cd0
  516cb6:	cmp    DWORD PTR [eax+0x60],0x0
  516cba:	jne    516cd0
  516cbc:	mov    DWORD PTR [esp],eax
  516cbf:	movss  DWORD PTR [esp+0x2c],xmm0
  516cc5:	call   1db0b8
  516cca:	movss  xmm0,DWORD PTR [esp+0x2c]
  516cd0:	addss  xmm0,DWORD PTR [esp+0x28]
  516cd6:	movss  DWORD PTR [esp+0x4],xmm0
  516cdc:	mov    DWORD PTR [esp+0xc],0x0
  516ce4:	mov    DWORD PTR [esp+0x8],0x42c80000
  516cec:	mov    DWORD PTR [esp],0x0
  516cf3:	call   1385308  ; UnityEngine.Mathf::Min
  516cf8:	fstp   DWORD PTR [esp+0x8]
  516cfc:	mov    eax,DWORD PTR [esp+0x24]
  516d00:	mov    DWORD PTR [esp+0x4],eax
  516d04:	mov    DWORD PTR [esp],edi
  516d07:	mov    DWORD PTR [esp+0xc],0x0
  516d0f:	call   ec31cb  ; ABH.GameDatas.Battle.BattleGameData::SetFactionRage
  516d14:	mov    DWORD PTR [esp+0x8],esi
  516d18:	movss  xmm0,DWORD PTR [esp+0x28]
  516d1e:	movss  DWORD PTR [esp+0x4],xmm0
  516d24:	mov    DWORD PTR [esp],edi
  516d27:	mov    DWORD PTR [esp+0x14],0x0
  516d2f:	mov    DWORD PTR [esp+0x10],0x0
  516d37:	mov    DWORD PTR [esp+0xc],0x1
  516d3f:	call   ec3e81  ; ABH.GameDatas.Battle.BattleGameData::RegisterRageIncrease
  516d44:	lea    esp,[ebp-0xc]
  516d47:	pop    esi
  516d48:	pop    edi
  516d49:	pop    ebx
  516d4a:	pop    ebp
  516d4b:	ret
  516d4c:	call   1fbc48
  516d51:	call   540b98