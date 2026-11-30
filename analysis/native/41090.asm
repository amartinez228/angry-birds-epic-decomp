
C:\Users\Adria\Downloads\epic-rust-continuation\analysis\libil2cpp-x86.so:     file format elf32-i386


Disassembly of section .text:

0051df28:
  51df28:	push   ebp
  51df29:	mov    ebp,esp
  51df2b:	push   ebx
  51df2c:	push   edi
  51df2d:	push   esi
  51df2e:	and    esp,0xfffffff0
  51df31:	sub    esp,0x60
  51df34:	call   51df39
  51df39:	pop    ebx
  51df3a:	add    ebx,0x19f400b
  51df40:	mov    esi,DWORD PTR [ebp+0x14]
  51df43:	mov    al,BYTE PTR [ebx+0x5d56d]
  51df49:	test   al,al
  51df4b:	jne    51df64
  51df4d:	lea    eax,[ebx-0x66f2c4]
  51df53:	mov    eax,DWORD PTR [eax]
  51df55:	mov    DWORD PTR [esp],eax
  51df58:	call   1ca6e8
  51df5d:	mov    BYTE PTR [ebx+0x5d56d],0x1
  51df64:	test   esi,esi
  51df66:	je     51e507
  51df6c:	mov    DWORD PTR [esp],esi
  51df6f:	mov    DWORD PTR [esp+0x4],0x0
  51df77:	call   179af85  ; ABH.Shared.Models.Generic.BattleEffect::get_Values
  51df7c:	test   eax,eax
  51df7e:	je     51e507
  51df84:	lea    ecx,[ebx+0x4a4f0]
  51df8a:	mov    ecx,DWORD PTR [ecx]
  51df8c:	mov    DWORD PTR [esp+0x4],ecx
  51df90:	mov    DWORD PTR [esp],eax
  51df93:	call   4d5492  ; System.Collections.Generic.List`1<float>::get_Count
  51df98:	cmp    eax,0x2
  51df9b:	jl     51e01c
  51df9d:	mov    DWORD PTR [esp+0x4],0x0
  51dfa5:	mov    DWORD PTR [esp],0x0
  51dfac:	call   167eb9e  ; UnityEngine.Random::get_value
  51dfb1:	fstp   DWORD PTR [esp+0x58]
  51dfb5:	movss  xmm0,DWORD PTR [esp+0x58]
  51dfbb:	movss  DWORD PTR [esp+0x3c],xmm0
  51dfc1:	mov    DWORD PTR [esp],esi
  51dfc4:	mov    DWORD PTR [esp+0x4],0x0
  51dfcc:	call   179af85  ; ABH.Shared.Models.Generic.BattleEffect::get_Values
  51dfd1:	test   eax,eax
  51dfd3:	je     51e507
  51dfd9:	lea    ecx,[ebx+0x4a30c]
  51dfdf:	mov    ecx,DWORD PTR [ecx]
  51dfe1:	mov    DWORD PTR [esp+0x8],ecx
  51dfe5:	mov    DWORD PTR [esp],eax
  51dfe8:	mov    DWORD PTR [esp+0x4],0x1
  51dff0:	call   4d54a2  ; System.Collections.Generic.List`1<float>::get_Item
  51dff5:	fstp   DWORD PTR [esp+0x54]
  51dff9:	movss  xmm0,DWORD PTR [esp+0x54]
  51dfff:	divss  xmm0,DWORD PTR [ebx-0x64fc2c]
  51e007:	movss  xmm1,DWORD PTR [esp+0x3c]
  51e00d:	ucomiss xmm1,xmm0
  51e010:	jbe    51e01c
  51e012:	movss  xmm0,DWORD PTR [ebp+0xc]
  51e017:	jmp    51e4f1
  51e01c:	mov    eax,DWORD PTR [ebp+0x10]
  51e01f:	test   eax,eax
  51e021:	je     51e507
  51e027:	mov    esi,DWORD PTR [eax+0x24]
  51e02a:	test   esi,esi
  51e02c:	je     51e507
  51e032:	lea    eax,[ebx+0x45874]
  51e038:	mov    DWORD PTR [esp+0x3c],eax
  51e03c:	mov    DWORD PTR [esp+0x40],ebx
  51e040:	mov    eax,DWORD PTR [eax]
  51e042:	mov    ebx,DWORD PTR [esi]
  51e044:	movzx  edx,WORD PTR [ebx+0xaa]
  51e04b:	test   edx,edx
  51e04d:	je     51e05e
  51e04f:	mov    edi,DWORD PTR [ebx+0x4c]
  51e052:	xor    ecx,ecx
  51e054:	cmp    DWORD PTR [edi+ecx*8],eax
  51e057:	je     51e078
  51e059:	inc    ecx
  51e05a:	cmp    ecx,edx
  51e05c:	jb     51e054
  51e05e:	mov    DWORD PTR [esp+0x4],eax
  51e062:	mov    DWORD PTR [esp],esi
  51e065:	mov    DWORD PTR [esp+0x8],0x91
  51e06d:	mov    ebx,DWORD PTR [esp+0x40]
  51e071:	call   1c1964
  51e076:	jmp    51e087
  51e078:	mov    eax,DWORD PTR [edi+ecx*8+0x4]
  51e07c:	lea    eax,[ebx+eax*8+0x53c]
  51e083:	mov    ebx,DWORD PTR [esp+0x40]
  51e087:	mov    DWORD PTR [esp+0x40],ebx
  51e08b:	mov    ecx,DWORD PTR [eax+0x4]
  51e08e:	mov    DWORD PTR [esp+0x8],ecx
  51e092:	mov    DWORD PTR [esp],esi
  51e095:	mov    DWORD PTR [esp+0x4],0x1
  51e09d:	call   DWORD PTR [eax]
  51e09f:	mov    eax,DWORD PTR [ebp+0x10]
  51e0a2:	mov    edi,DWORD PTR [eax+0x20]
  51e0a5:	test   edi,edi
  51e0a7:	je     51e503
  51e0ad:	mov    eax,DWORD PTR [esp+0x3c]
  51e0b1:	mov    eax,DWORD PTR [eax]
  51e0b3:	mov    ecx,DWORD PTR [edi]
  51e0b5:	movzx  edx,WORD PTR [ecx+0xaa]
  51e0bc:	test   edx,edx
  51e0be:	je     51e0cf
  51e0c0:	mov    esi,DWORD PTR [ecx+0x4c]
  51e0c3:	xor    ebx,ebx
  51e0c5:	cmp    DWORD PTR [esi+ebx*8],eax
  51e0c8:	je     51e0e9
  51e0ca:	inc    ebx
  51e0cb:	cmp    ebx,edx
  51e0cd:	jb     51e0c5
  51e0cf:	mov    DWORD PTR [esp+0x4],eax
  51e0d3:	mov    DWORD PTR [esp],edi
  51e0d6:	mov    DWORD PTR [esp+0x8],0x1f
  51e0de:	mov    ebx,DWORD PTR [esp+0x40]
  51e0e2:	call   1c1964
  51e0e7:	jmp    51e0f8
  51e0e9:	mov    eax,DWORD PTR [esi+ebx*8+0x4]
  51e0ed:	lea    eax,[ecx+eax*8+0x1ac]
  51e0f4:	mov    ebx,DWORD PTR [esp+0x40]
  51e0f8:	mov    ecx,DWORD PTR [eax+0x4]
  51e0fb:	mov    DWORD PTR [esp+0x4],ecx
  51e0ff:	mov    DWORD PTR [esp],edi
  51e102:	call   DWORD PTR [eax]
  51e104:	fstp   DWORD PTR [esp+0x50]
  51e108:	movss  xmm0,DWORD PTR [esp+0x50]
  51e10e:	mov    eax,DWORD PTR [esp+0x3c]
  51e112:	mov    eax,DWORD PTR [eax]
  51e114:	addss  xmm0,DWORD PTR [ebx-0x64fc1c]
  51e11c:	mov    ecx,DWORD PTR [edi]
  51e11e:	movzx  edx,WORD PTR [ecx+0xaa]
  51e125:	test   edx,edx
  51e127:	je     51e138
  51e129:	mov    esi,DWORD PTR [ecx+0x4c]
  51e12c:	xor    ebx,ebx
  51e12e:	cmp    DWORD PTR [esi+ebx*8],eax
  51e131:	je     51e15e
  51e133:	inc    ebx
  51e134:	cmp    ebx,edx
  51e136:	jb     51e12e
  51e138:	mov    DWORD PTR [esp+0x4],eax
  51e13c:	mov    DWORD PTR [esp],edi
  51e13f:	mov    DWORD PTR [esp+0x8],0x26
  51e147:	mov    ebx,DWORD PTR [esp+0x40]
  51e14b:	movss  DWORD PTR [esp+0x38],xmm0
  51e151:	call   1c1964
  51e156:	movss  xmm0,DWORD PTR [esp+0x38]
  51e15c:	jmp    51e16d
  51e15e:	mov    eax,DWORD PTR [esi+ebx*8+0x4]
  51e162:	lea    eax,[ecx+eax*8+0x1e4]
  51e169:	mov    ebx,DWORD PTR [esp+0x40]
  51e16d:	mov    ecx,DWORD PTR [eax+0x4]
  51e170:	mov    DWORD PTR [esp+0x8],ecx
  51e174:	movss  DWORD PTR [esp+0x4],xmm0
  51e17a:	mov    DWORD PTR [esp],edi
  51e17d:	call   DWORD PTR [eax]
  51e17f:	mov    eax,DWORD PTR [ebp+0x10]
  51e182:	mov    esi,DWORD PTR [eax+0x20]
  51e185:	test   esi,esi
  51e187:	je     51e503
  51e18d:	mov    eax,DWORD PTR [esp+0x3c]
  51e191:	mov    eax,DWORD PTR [eax]
  51e193:	mov    ecx,DWORD PTR [esi]
  51e195:	movzx  edx,WORD PTR [ecx+0xaa]
  51e19c:	test   edx,edx
  51e19e:	je     51e1af
  51e1a0:	mov    edi,DWORD PTR [ecx+0x4c]
  51e1a3:	xor    ebx,ebx
  51e1a5:	cmp    DWORD PTR [edi+ebx*8],eax
  51e1a8:	je     51e1c9
  51e1aa:	inc    ebx
  51e1ab:	cmp    ebx,edx
  51e1ad:	jb     51e1a5
  51e1af:	mov    DWORD PTR [esp+0x4],eax
  51e1b3:	mov    DWORD PTR [esp],esi
  51e1b6:	mov    DWORD PTR [esp+0x8],0x20
  51e1be:	mov    ebx,DWORD PTR [esp+0x40]
  51e1c2:	call   1c1964
  51e1c7:	jmp    51e1d8
  51e1c9:	mov    eax,DWORD PTR [edi+ebx*8+0x4]
  51e1cd:	lea    eax,[ecx+eax*8+0x1b4]
  51e1d4:	mov    ebx,DWORD PTR [esp+0x40]
  51e1d8:	mov    ecx,DWORD PTR [eax+0x4]
  51e1db:	mov    DWORD PTR [esp+0x8],ecx
  51e1df:	mov    DWORD PTR [esp],esi
  51e1e2:	mov    DWORD PTR [esp+0x4],0x3f800000
  51e1ea:	call   DWORD PTR [eax]
  51e1ec:	mov    eax,DWORD PTR [ebp+0x10]
  51e1ef:	mov    edi,DWORD PTR [eax+0x20]
  51e1f2:	test   edi,edi
  51e1f4:	je     51e503
  51e1fa:	mov    eax,DWORD PTR [esp+0x3c]
  51e1fe:	mov    eax,DWORD PTR [eax]
  51e200:	mov    ecx,DWORD PTR [edi]
  51e202:	movzx  edx,WORD PTR [ecx+0xaa]
  51e209:	test   edx,edx
  51e20b:	je     51e21c
  51e20d:	mov    esi,DWORD PTR [ecx+0x4c]
  51e210:	xor    ebx,ebx
  51e212:	cmp    DWORD PTR [esi+ebx*8],eax
  51e215:	je     51e236
  51e217:	inc    ebx
  51e218:	cmp    ebx,edx
  51e21a:	jb     51e212
  51e21c:	mov    DWORD PTR [esp+0x4],eax
  51e220:	mov    DWORD PTR [esp],edi
  51e223:	mov    DWORD PTR [esp+0x8],0x19
  51e22b:	mov    ebx,DWORD PTR [esp+0x40]
  51e22f:	call   1c1964
  51e234:	jmp    51e245
  51e236:	mov    eax,DWORD PTR [esi+ebx*8+0x4]
  51e23a:	lea    eax,[ecx+eax*8+0x17c]
  51e241:	mov    ebx,DWORD PTR [esp+0x40]
  51e245:	mov    ecx,DWORD PTR [eax+0x4]
  51e248:	mov    DWORD PTR [esp+0x4],ecx
  51e24c:	mov    DWORD PTR [esp],edi
  51e24f:	call   DWORD PTR [eax]
  51e251:	fstp   DWORD PTR [esp+0x4c]
  51e255:	movss  xmm0,DWORD PTR [esp+0x4c]
  51e25b:	movss  DWORD PTR [esp+0x38],xmm0
  51e261:	mov    eax,DWORD PTR [ebp+0x14]
  51e264:	mov    DWORD PTR [esp],eax
  51e267:	mov    DWORD PTR [esp+0x4],0x0
  51e26f:	call   179af85  ; ABH.Shared.Models.Generic.BattleEffect::get_Values
  51e274:	test   eax,eax
  51e276:	je     51e507
  51e27c:	lea    ecx,[ebx+0x4a30c]
  51e282:	mov    ecx,DWORD PTR [ecx]
  51e284:	mov    DWORD PTR [esp+0x8],ecx
  51e288:	mov    DWORD PTR [esp],eax
  51e28b:	mov    DWORD PTR [esp+0x4],0x0
  51e293:	call   4d54a2  ; System.Collections.Generic.List`1<float>::get_Item
  51e298:	fstp   DWORD PTR [esp+0x48]
  51e29c:	mov    eax,DWORD PTR [ebp+0x10]
  51e29f:	mov    eax,DWORD PTR [eax+0x24]
  51e2a2:	mov    DWORD PTR [esp+0x34],eax
  51e2a6:	mov    eax,DWORD PTR [esp+0x3c]
  51e2aa:	mov    eax,DWORD PTR [eax]
  51e2ac:	movss  xmm0,DWORD PTR [esp+0x38]
  51e2b2:	mulss  xmm0,DWORD PTR [esp+0x48]
  51e2b8:	divss  xmm0,DWORD PTR [ebx-0x64fc2c]
  51e2c0:	addss  xmm0,DWORD PTR [ebx-0x64fc1c]
  51e2c8:	mov    ecx,DWORD PTR [edi]
  51e2ca:	movzx  edx,WORD PTR [ecx+0xaa]
  51e2d1:	test   edx,edx
  51e2d3:	je     51e2e4
  51e2d5:	mov    esi,DWORD PTR [ecx+0x4c]
  51e2d8:	xor    ebx,ebx
  51e2da:	cmp    DWORD PTR [esi+ebx*8],eax
  51e2dd:	je     51e30a
  51e2df:	inc    ebx
  51e2e0:	cmp    ebx,edx
  51e2e2:	jb     51e2da
  51e2e4:	mov    DWORD PTR [esp+0x4],eax
  51e2e8:	mov    DWORD PTR [esp],edi
  51e2eb:	mov    DWORD PTR [esp+0x8],0x70
  51e2f3:	mov    ebx,DWORD PTR [esp+0x40]
  51e2f7:	movss  DWORD PTR [esp+0x38],xmm0
  51e2fd:	call   1c1964
  51e302:	movss  xmm0,DWORD PTR [esp+0x38]
  51e308:	jmp    51e319
  51e30a:	mov    eax,DWORD PTR [esi+ebx*8+0x4]
  51e30e:	lea    eax,[ecx+eax*8+0x434]
  51e315:	mov    ebx,DWORD PTR [esp+0x40]
  51e319:	mov    ecx,DWORD PTR [eax+0x4]
  51e31c:	mov    DWORD PTR [esp+0xc],ecx
  51e320:	mov    ecx,DWORD PTR [esp+0x34]
  51e324:	mov    DWORD PTR [esp+0x8],ecx
  51e328:	movss  DWORD PTR [esp+0x4],xmm0
  51e32e:	mov    DWORD PTR [esp],edi
  51e331:	call   DWORD PTR [eax]
  51e333:	mov    eax,DWORD PTR [ebp+0x10]
  51e336:	mov    esi,DWORD PTR [eax+0x20]
  51e339:	test   esi,esi
  51e33b:	je     51e503
  51e341:	mov    eax,DWORD PTR [esp+0x3c]
  51e345:	mov    eax,DWORD PTR [eax]
  51e347:	mov    ecx,DWORD PTR [esi]
  51e349:	movzx  edx,WORD PTR [ecx+0xaa]
  51e350:	test   edx,edx
  51e352:	je     51e363
  51e354:	mov    edi,DWORD PTR [ecx+0x4c]
  51e357:	xor    ebx,ebx
  51e359:	cmp    DWORD PTR [edi+ebx*8],eax
  51e35c:	je     51e37f
  51e35e:	inc    ebx
  51e35f:	cmp    ebx,edx
  51e361:	jb     51e359
  51e363:	mov    DWORD PTR [esp+0x4],eax
  51e367:	mov    DWORD PTR [esp],esi
  51e36a:	mov    DWORD PTR [esp+0x8],0x11
  51e372:	mov    ebx,DWORD PTR [esp+0x40]
  51e376:	call   1c1964
  51e37b:	mov    ecx,eax
  51e37d:	jmp    51e38e
  51e37f:	mov    eax,DWORD PTR [edi+ebx*8+0x4]
  51e383:	lea    ecx,[ecx+eax*8+0x13c]
  51e38a:	mov    ebx,DWORD PTR [esp+0x40]
  51e38e:	mov    eax,DWORD PTR [ecx+0x4]
  51e391:	mov    DWORD PTR [esp+0x4],eax
  51e395:	mov    DWORD PTR [esp],esi
  51e398:	call   DWORD PTR [ecx]
  51e39a:	test   eax,eax
  51e39c:	je     51e507
  51e3a2:	mov    DWORD PTR [esp],eax
  51e3a5:	mov    DWORD PTR [esp+0x8],0x0
  51e3ad:	mov    DWORD PTR [esp+0x4],0x3d4ccccd
  51e3b5:	call   8e2262  ; CharacterControllerBattleGroundBase::CleanCursesWithDelay
  51e3ba:	mov    eax,DWORD PTR [ebp+0x10]
  51e3bd:	mov    esi,DWORD PTR [eax+0x20]
  51e3c0:	test   esi,esi
  51e3c2:	je     51e503
  51e3c8:	mov    eax,DWORD PTR [esp+0x3c]
  51e3cc:	mov    eax,DWORD PTR [eax]
  51e3ce:	mov    ecx,DWORD PTR [esi]
  51e3d0:	movzx  edx,WORD PTR [ecx+0xaa]
  51e3d7:	test   edx,edx
  51e3d9:	je     51e3ea
  51e3db:	mov    edi,DWORD PTR [ecx+0x4c]
  51e3de:	xor    ebx,ebx
  51e3e0:	cmp    DWORD PTR [edi+ebx*8],eax
  51e3e3:	je     51e406
  51e3e5:	inc    ebx
  51e3e6:	cmp    ebx,edx
  51e3e8:	jb     51e3e0
  51e3ea:	mov    DWORD PTR [esp+0x4],eax
  51e3ee:	mov    DWORD PTR [esp],esi
  51e3f1:	mov    DWORD PTR [esp+0x8],0x11
  51e3f9:	mov    ebx,DWORD PTR [esp+0x40]
  51e3fd:	call   1c1964
  51e402:	mov    ecx,eax
  51e404:	jmp    51e415
  51e406:	mov    eax,DWORD PTR [edi+ebx*8+0x4]
  51e40a:	lea    ecx,[ecx+eax*8+0x13c]
  51e411:	mov    ebx,DWORD PTR [esp+0x40]
  51e415:	mov    eax,DWORD PTR [ecx+0x4]
  51e418:	mov    DWORD PTR [esp+0x4],eax
  51e41c:	mov    DWORD PTR [esp],esi
  51e41f:	call   DWORD PTR [ecx]
  51e421:	test   eax,eax
  51e423:	je     51e507
  51e429:	mov    DWORD PTR [esp],eax
  51e42c:	mov    DWORD PTR [esp+0x8],0x0
  51e434:	mov    DWORD PTR [esp+0x4],0x3d4ccccd
  51e43c:	call   8e2199  ; CharacterControllerBattleGroundBase::CleanBlessingsWithDelay
  51e441:	mov    DWORD PTR [esp+0x4],0x0
  51e449:	mov    DWORD PTR [esp],0x0
  51e450:	call   109314e  ; DIContainerLogic::GetBattleService
  51e455:	test   eax,eax
  51e457:	je     51e507
  51e45d:	mov    ecx,DWORD PTR [ebp+0x10]
  51e460:	mov    edi,ecx
  51e462:	mov    ecx,DWORD PTR [edi+0xc]
  51e465:	mov    edx,DWORD PTR [edi+0x20]
  51e468:	mov    DWORD PTR [esp+0x8],ecx
  51e46c:	mov    DWORD PTR [esp+0x4],edx
  51e470:	mov    DWORD PTR [esp],eax
  51e473:	mov    DWORD PTR [esp+0x20],0x0
  51e47b:	mov    DWORD PTR [esp+0x1c],0x0
  51e483:	mov    DWORD PTR [esp+0x18],0x0
  51e48b:	mov    DWORD PTR [esp+0x14],0x1
  51e493:	mov    DWORD PTR [esp+0x10],0x1
  51e49b:	mov    DWORD PTR [esp+0xc],0x1
  51e4a3:	call   50a1af  ; ABH.Services.Logic.BattleService::HealCurrentTurn
  51e4a8:	mov    esi,eax
  51e4aa:	mov    DWORD PTR [esp],edi
  51e4ad:	mov    DWORD PTR [esp+0x8],0x0
  51e4b5:	mov    DWORD PTR [esp+0x4],0x0
  51e4bd:	call   ec08b6  ; ABH.GameDatas.Battle.BattleEffectGameData::EvaluateEffect
  51e4c2:	mov    DWORD PTR [esp],edi
  51e4c5:	mov    DWORD PTR [esp+0xc],0x0
  51e4cd:	mov    DWORD PTR [esp+0x8],0x0
  51e4d5:	mov    DWORD PTR [esp+0x4],0x0
  51e4dd:	call   ebe37e  ; ABH.GameDatas.Battle.BattleEffectGameData::RemoveEffect
  51e4e2:	test   esi,esi
  51e4e4:	xorps  xmm0,xmm0
  51e4e7:	js     51e4f1
  51e4e9:	movss  xmm0,DWORD PTR [ebx-0x64fc28]
  51e4f1:	movss  DWORD PTR [esp+0x44],xmm0
  51e4f7:	fld    DWORD PTR [esp+0x44]
  51e4fb:	lea    esp,[ebp-0xc]
  51e4fe:	pop    esi
  51e4ff:	pop    edi
  51e500:	pop    ebx
  51e501:	pop    ebp
  51e502:	ret
  51e503:	mov    ebx,DWORD PTR [esp+0x40]
  51e507:	call   1fbc48
  51e50c:	call   540b98