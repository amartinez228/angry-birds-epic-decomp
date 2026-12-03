
C:\Users\Adria\Downloads\epic-rust-continuation\analysis\libil2cpp-x86.so:     file format elf32-i386


Disassembly of section .text:

00509dc3:
  509dc3:	push   ebp
  509dc4:	mov    ebp,esp
  509dc6:	push   ebx
  509dc7:	push   edi
  509dc8:	push   esi
  509dc9:	and    esp,0xfffffff0
  509dcc:	sub    esp,0x40
  509dcf:	call   509dd4
  509dd4:	pop    ebx
  509dd5:	add    ebx,0x1a08170
  509ddb:	mov    esi,DWORD PTR [ebp+0x14]
  509dde:	mov    al,BYTE PTR [ebx+0x5d509]
  509de4:	test   al,al
  509de6:	jne    509dff
  509de8:	lea    eax,[ebx-0x66f538]
  509dee:	mov    eax,DWORD PTR [eax]
  509df0:	mov    DWORD PTR [esp],eax
  509df3:	call   1ca6e8
  509df8:	mov    BYTE PTR [ebx+0x5d509],0x1
  509dff:	test   esi,esi
  509e01:	je     50a1a5
  509e07:	lea    eax,[ebx+0x45874]
  509e0d:	mov    DWORD PTR [esp+0x28],eax
  509e11:	mov    DWORD PTR [esp+0x2c],ebx
  509e15:	mov    eax,DWORD PTR [eax]
  509e17:	mov    ecx,DWORD PTR [esi]
  509e19:	mov    ebx,esi
  509e1b:	movzx  edx,WORD PTR [ecx+0xaa]
  509e22:	test   edx,edx
  509e24:	je     509e35
  509e26:	mov    edi,DWORD PTR [ecx+0x4c]
  509e29:	xor    esi,esi
  509e2b:	cmp    DWORD PTR [edi+esi*8],eax
  509e2e:	je     509e53
  509e30:	inc    esi
  509e31:	cmp    esi,edx
  509e33:	jb     509e2b
  509e35:	mov    DWORD PTR [esp+0x4],eax
  509e39:	mov    esi,ebx
  509e3b:	mov    DWORD PTR [esp],esi
  509e3e:	mov    DWORD PTR [esp+0x8],0x2f
  509e46:	mov    ebx,DWORD PTR [esp+0x2c]
  509e4a:	call   1c1964
  509e4f:	mov    ecx,eax
  509e51:	jmp    509e64
  509e53:	mov    eax,DWORD PTR [edi+esi*8+0x4]
  509e57:	lea    ecx,[ecx+eax*8+0x22c]
  509e5e:	mov    esi,ebx
  509e60:	mov    ebx,DWORD PTR [esp+0x2c]
  509e64:	mov    DWORD PTR [esp+0x2c],ebx
  509e68:	mov    eax,DWORD PTR [ecx+0x4]
  509e6b:	mov    DWORD PTR [esp+0x4],eax
  509e6f:	mov    DWORD PTR [esp],esi
  509e72:	call   DWORD PTR [ecx]
  509e74:	mov    DWORD PTR [esp+0x8],eax
  509e78:	mov    eax,DWORD PTR [ebp+0x10]
  509e7b:	mov    DWORD PTR [esp+0x4],eax
  509e7f:	call   50c1bb  ; ABH.Services.Logic.BattleService::IsRageAvailiable
  509e84:	test   al,al
  509e86:	je     50a199
  509e8c:	mov    eax,DWORD PTR [esp+0x28]
  509e90:	mov    eax,DWORD PTR [eax]
  509e92:	mov    ecx,DWORD PTR [esi]
  509e94:	mov    ebx,esi
  509e96:	movzx  edx,WORD PTR [ecx+0xaa]
  509e9d:	test   edx,edx
  509e9f:	je     509eb0
  509ea1:	mov    edi,DWORD PTR [ecx+0x4c]
  509ea4:	xor    esi,esi
  509ea6:	cmp    DWORD PTR [edi+esi*8],eax
  509ea9:	je     509ece
  509eab:	inc    esi
  509eac:	cmp    esi,edx
  509eae:	jb     509ea6
  509eb0:	mov    DWORD PTR [esp+0x4],eax
  509eb4:	mov    edi,ebx
  509eb6:	mov    DWORD PTR [esp],edi
  509eb9:	mov    DWORD PTR [esp+0x8],0x2f
  509ec1:	mov    ebx,DWORD PTR [esp+0x2c]
  509ec5:	call   1c1964
  509eca:	mov    ecx,eax
  509ecc:	jmp    509edf
  509ece:	mov    eax,DWORD PTR [edi+esi*8+0x4]
  509ed2:	lea    ecx,[ecx+eax*8+0x22c]
  509ed9:	mov    edi,ebx
  509edb:	mov    ebx,DWORD PTR [esp+0x2c]
  509edf:	mov    eax,DWORD PTR [ecx+0x4]
  509ee2:	mov    DWORD PTR [esp+0x4],eax
  509ee6:	mov    DWORD PTR [esp],edi
  509ee9:	call   DWORD PTR [ecx]
  509eeb:	test   eax,eax
  509eed:	je     509f16
  509eef:	mov    eax,DWORD PTR [ebp+0x10]
  509ef2:	test   eax,eax
  509ef4:	je     50a1a1
  509efa:	mov    DWORD PTR [esp],eax
  509efd:	mov    DWORD PTR [esp+0x4],0x0
  509f05:	mov    ebx,DWORD PTR [esp+0x2c]
  509f09:	call   eb49ac  ; ABH.GameDatas.Battle.BattleGameData::get_IsPvP
  509f0e:	test   al,al
  509f10:	je     50a199
  509f16:	movss  xmm1,DWORD PTR [ebp+0xc]
  509f1b:	xorps  xmm0,xmm0
  509f1e:	ucomiss xmm1,xmm0
  509f21:	jbe    509fb4
  509f27:	mov    eax,DWORD PTR [ebp+0x10]
  509f2a:	test   eax,eax
  509f2c:	je     50a1a1
  509f32:	mov    eax,DWORD PTR [eax+0x30]
  509f35:	mov    DWORD PTR [esp+0x24],eax
  509f39:	mov    eax,DWORD PTR [esp+0x2c]
  509f3d:	lea    eax,[eax+0x45820]
  509f43:	mov    eax,DWORD PTR [eax]
  509f45:	test   BYTE PTR [eax+0xb2],0x1
  509f4c:	je     509f60
  509f4e:	cmp    DWORD PTR [eax+0x60],0x0
  509f52:	jne    509f60
  509f54:	mov    DWORD PTR [esp],eax
  509f57:	mov    ebx,DWORD PTR [esp+0x2c]
  509f5b:	call   1db0b8
  509f60:	mov    DWORD PTR [esp+0x4],0x0
  509f68:	mov    DWORD PTR [esp],0x0
  509f6f:	mov    ebx,DWORD PTR [esp+0x2c]
  509f73:	call   106ecf4  ; DIContainerBalancing::get_GameConstantsBalancingDataProvider
  509f78:	test   eax,eax
  509f7a:	je     50a1a5
  509f80:	mov    DWORD PTR [esp],eax
  509f83:	mov    DWORD PTR [esp+0x4],0x0
  509f8b:	call   ab9811  ; ABH.Shared.BalancingData.GameConstantsBalancingDataProvider::get_RageMeterFullOnTotalHealthLostFactor
  509f90:	fstp   DWORD PTR [esp+0x38]
  509f94:	cvtsi2ss xmm0,DWORD PTR [esp+0x24]
  509f9a:	movss  xmm1,DWORD PTR [ebp+0xc]
  509f9f:	divss  xmm1,xmm0
  509fa3:	mulss  xmm1,DWORD PTR [esp+0x38]
  509fa9:	mulss  xmm1,DWORD PTR [ebx-0x64fc2c]
  509fb1:	movaps xmm0,xmm1
  509fb4:	mov    esi,DWORD PTR [ebp+0x8]
  509fb7:	mov    DWORD PTR [esp+0xc],edi
  509fbb:	movss  DWORD PTR [esp+0x4],xmm0
  509fc1:	mov    DWORD PTR [esp],esi
  509fc4:	mov    DWORD PTR [esp+0x10],0x0
  509fcc:	mov    DWORD PTR [esp+0x8],0xd
  509fd4:	mov    ebx,DWORD PTR [esp+0x2c]
  509fd8:	call   508843  ; ABH.Services.Logic.BattleService::ApplyEffectsOnTriggerType
  509fdd:	mov    DWORD PTR [esp+0xc],edi
  509fe1:	fstp   DWORD PTR [esp+0x4]
  509fe5:	mov    DWORD PTR [esp],esi
  509fe8:	mov    DWORD PTR [esp+0x10],0x0
  509ff0:	mov    DWORD PTR [esp+0x8],0x19
  509ff8:	call   508843  ; ABH.Services.Logic.BattleService::ApplyEffectsOnTriggerType
  509ffd:	fstp   DWORD PTR [esp+0x34]
  50a001:	movss  xmm0,DWORD PTR [esp+0x34]
  50a007:	movss  DWORD PTR [esp+0x24],xmm0
  50a00d:	mov    eax,DWORD PTR [esp+0x28]
  50a011:	mov    eax,DWORD PTR [eax]
  50a013:	mov    ecx,DWORD PTR [edi]
  50a015:	mov    ebx,edi
  50a017:	movzx  edx,WORD PTR [ecx+0xaa]
  50a01e:	test   edx,edx
  50a020:	je     50a031
  50a022:	mov    edi,DWORD PTR [ecx+0x4c]
  50a025:	xor    esi,esi
  50a027:	cmp    DWORD PTR [edi+esi*8],eax
  50a02a:	je     50a04f
  50a02c:	inc    esi
  50a02d:	cmp    esi,edx
  50a02f:	jb     50a027
  50a031:	mov    DWORD PTR [esp+0x4],eax
  50a035:	mov    esi,ebx
  50a037:	mov    DWORD PTR [esp],esi
  50a03a:	mov    DWORD PTR [esp+0x8],0x2f
  50a042:	mov    ebx,DWORD PTR [esp+0x2c]
  50a046:	call   1c1964
  50a04b:	mov    ecx,eax
  50a04d:	jmp    50a060
  50a04f:	mov    eax,DWORD PTR [edi+esi*8+0x4]
  50a053:	lea    ecx,[ecx+eax*8+0x22c]
  50a05a:	mov    esi,ebx
  50a05c:	mov    ebx,DWORD PTR [esp+0x2c]
  50a060:	mov    eax,DWORD PTR [ecx+0x4]
  50a063:	mov    DWORD PTR [esp+0x4],eax
  50a067:	mov    DWORD PTR [esp],esi
  50a06a:	call   DWORD PTR [ecx]
  50a06c:	mov    DWORD PTR [esp+0x20],eax
  50a070:	mov    eax,DWORD PTR [esp+0x28]
  50a074:	mov    eax,DWORD PTR [eax]
  50a076:	mov    ecx,DWORD PTR [esi]
  50a078:	mov    ebx,esi
  50a07a:	movzx  edx,WORD PTR [ecx+0xaa]
  50a081:	test   edx,edx
  50a083:	je     50a094
  50a085:	mov    esi,DWORD PTR [ecx+0x4c]
  50a088:	xor    edi,edi
  50a08a:	cmp    DWORD PTR [esi+edi*8],eax
  50a08d:	je     50a0b2
  50a08f:	inc    edi
  50a090:	cmp    edi,edx
  50a092:	jb     50a08a
  50a094:	mov    DWORD PTR [esp+0x4],eax
  50a098:	mov    esi,ebx
  50a09a:	mov    DWORD PTR [esp],esi
  50a09d:	mov    DWORD PTR [esp+0x8],0x2f
  50a0a5:	mov    ebx,DWORD PTR [esp+0x2c]
  50a0a9:	call   1c1964
  50a0ae:	mov    ecx,eax
  50a0b0:	jmp    50a0c3
  50a0b2:	mov    eax,DWORD PTR [esi+edi*8+0x4]
  50a0b6:	lea    ecx,[ecx+eax*8+0x22c]
  50a0bd:	mov    esi,ebx
  50a0bf:	mov    ebx,DWORD PTR [esp+0x2c]
  50a0c3:	mov    eax,DWORD PTR [ecx+0x4]
  50a0c6:	mov    DWORD PTR [esp+0x4],eax
  50a0ca:	mov    DWORD PTR [esp],esi
  50a0cd:	call   DWORD PTR [ecx]
  50a0cf:	mov    ecx,DWORD PTR [ebp+0x10]
  50a0d2:	test   ecx,ecx
  50a0d4:	je     50a1a5
  50a0da:	mov    DWORD PTR [esp+0x4],eax
  50a0de:	mov    DWORD PTR [esp],ecx
  50a0e1:	mov    edi,ecx
  50a0e3:	mov    DWORD PTR [esp+0x8],0x0
  50a0eb:	call   ec3193  ; ABH.GameDatas.Battle.BattleGameData::GetFactionRage
  50a0f0:	fstp   DWORD PTR [esp+0x30]
  50a0f4:	movss  xmm0,DWORD PTR [esp+0x30]
  50a0fa:	lea    eax,[ebx+0x44ec8]
  50a100:	mov    eax,DWORD PTR [eax]
  50a102:	test   BYTE PTR [eax+0xb2],0x1
  50a109:	je     50a125
  50a10b:	cmp    DWORD PTR [eax+0x60],0x0
  50a10f:	jne    50a125
  50a111:	mov    DWORD PTR [esp],eax
  50a114:	movss  DWORD PTR [esp+0x28],xmm0
  50a11a:	call   1db0b8
  50a11f:	movss  xmm0,DWORD PTR [esp+0x28]
  50a125:	addss  xmm0,DWORD PTR [esp+0x24]
  50a12b:	movss  DWORD PTR [esp+0x4],xmm0
  50a131:	mov    DWORD PTR [esp+0xc],0x0
  50a139:	mov    DWORD PTR [esp+0x8],0x42c80000
  50a141:	mov    DWORD PTR [esp],0x0
  50a148:	call   1385308  ; UnityEngine.Mathf::Min
  50a14d:	fstp   DWORD PTR [esp+0x8]
  50a151:	mov    eax,DWORD PTR [esp+0x20]
  50a155:	mov    DWORD PTR [esp+0x4],eax
  50a159:	mov    DWORD PTR [esp],edi
  50a15c:	mov    DWORD PTR [esp+0xc],0x0
  50a164:	call   ec31cb  ; ABH.GameDatas.Battle.BattleGameData::SetFactionRage
  50a169:	mov    DWORD PTR [esp+0x8],esi
  50a16d:	movss  xmm0,DWORD PTR [esp+0x24]
  50a173:	movss  DWORD PTR [esp+0x4],xmm0
  50a179:	mov    DWORD PTR [esp],edi
  50a17c:	mov    DWORD PTR [esp+0x14],0x0
  50a184:	mov    DWORD PTR [esp+0x10],0x0
  50a18c:	mov    DWORD PTR [esp+0xc],0x0
  50a194:	call   ec3e81  ; ABH.GameDatas.Battle.BattleGameData::RegisterRageIncrease
  50a199:	lea    esp,[ebp-0xc]
  50a19c:	pop    esi
  50a19d:	pop    edi
  50a19e:	pop    ebx
  50a19f:	pop    ebp
  50a1a0:	ret
  50a1a1:	mov    ebx,DWORD PTR [esp+0x2c]
  50a1a5:	call   1fbc48
  50a1aa:	call   540b98