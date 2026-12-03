
analysis/libil2cpp-x86.so:     file format elf32-i386


Disassembly of section .text:

00a47ded:
  a47ded:	push   ebp
  a47dee:	mov    ebp,esp
  a47df0:	push   ebx
  a47df1:	push   edi
  a47df2:	push   esi
  a47df3:	and    esp,0xfffffff0
  a47df6:	sub    esp,0x40
  a47df9:	call   a47dfe
  a47dfe:	pop    ebx
  a47dff:	add    ebx,0x14ca146
  a47e05:	mov    edi,DWORD PTR [ebp+0x8]
  a47e08:	mov    al,BYTE PTR [ebx+0x60aaa]
  a47e0e:	test   al,al
  a47e10:	jne    a47e29
  a47e12:	lea    eax,[ebx-0x656780]
  a47e18:	mov    eax,DWORD PTR [eax]
  a47e1a:	mov    DWORD PTR [esp],eax
  a47e1d:	call   1ca6e8
  a47e22:	mov    BYTE PTR [ebx+0x60aaa],0x1
  a47e29:	mov    eax,DWORD PTR [edi+0x20]
  a47e2c:	mov    DWORD PTR [edi+0x20],0xffffffff
  a47e33:	cmp    eax,0x5
  a47e36:	ja     a4827e
  a47e3c:	mov    eax,DWORD PTR [ebx+eax*4-0x6283c8]
  a47e43:	add    eax,ebx
  a47e45:	jmp    eax
  a47e47:	lea    eax,[ebx+0x4584c]
  a47e4d:	mov    eax,DWORD PTR [eax]
  a47e4f:	test   BYTE PTR [eax+0xb2],0x1
  a47e56:	je     a47e66
  a47e58:	cmp    DWORD PTR [eax+0x60],0x0
  a47e5c:	jne    a47e66
  a47e5e:	mov    DWORD PTR [esp],eax
  a47e61:	call   1db0b8
  a47e66:	mov    DWORD PTR [esp+0x4],0x0
  a47e6e:	mov    DWORD PTR [esp],0x0
  a47e75:	call   106bfe9  ; DIContainerInfrastructure::get_BackButtonMgr
  a47e7a:	test   eax,eax
  a47e7c:	je     a485a9
  a47e82:	lea    ecx,[ebx+0x5901c]  ; literal "result_won_spin"
  a47e88:	mov    ecx,DWORD PTR [ecx]
  a47e8a:	mov    DWORD PTR [esp+0x4],ecx
  a47e8e:	mov    DWORD PTR [esp],eax
  a47e91:	mov    DWORD PTR [esp+0x8],0x0
  a47e99:	call   e1bc16  ; AndroidBackButtonMgr::RegisterBlockReason
  a47e9e:	mov    DWORD PTR [esp+0x4],0x0
  a47ea6:	mov    DWORD PTR [esp],0x0
  a47ead:	call   10768c2  ; DIContainerInfrastructure::get_AudioManager
  a47eb2:	test   eax,eax
  a47eb4:	je     a485a9
  a47eba:	lea    ecx,[ebx+0x59020]  ; literal "UI_Wheel"
  a47ec0:	mov    ecx,DWORD PTR [ecx]
  a47ec2:	mov    DWORD PTR [esp+0x4],ecx
  a47ec6:	mov    DWORD PTR [esp],eax
  a47ec9:	mov    DWORD PTR [esp+0x8],0x0
  a47ed1:	call   10c6754  ; SoundManager::PlaySound
  a47ed6:	mov    DWORD PTR [edi+0x8],eax
  a47ed9:	mov    eax,DWORD PTR [edi+0x14]
  a47edc:	test   eax,eax
  a47ede:	je     a485a9
  a47ee4:	mov    eax,DWORD PTR [eax+0x60]
  a47ee7:	test   eax,eax
  a47ee9:	je     a485a9
  a47eef:	lea    ecx,[ebx+0x59024]  ; literal "WheelOfLoot_StartSpinning"
  a47ef5:	mov    ecx,DWORD PTR [ecx]
  a47ef7:	mov    DWORD PTR [esp+0x4],ecx
  a47efb:	mov    DWORD PTR [esp],eax
  a47efe:	mov    DWORD PTR [esp+0x8],0x0
  a47f06:	call   14f72b9  ; UnityEngine.Animation::Play
  a47f0b:	mov    eax,DWORD PTR [edi+0x14]
  a47f0e:	test   eax,eax
  a47f10:	je     a485a9
  a47f16:	mov    esi,DWORD PTR [eax+0xc0]
  a47f1c:	lea    eax,[ebx+0x44ebc]
  a47f22:	mov    eax,DWORD PTR [eax]
  a47f24:	test   BYTE PTR [eax+0xb2],0x1
  a47f2b:	je     a47f3b
  a47f2d:	cmp    DWORD PTR [eax+0x60],0x0
  a47f31:	jne    a47f3b
  a47f33:	mov    DWORD PTR [esp],eax
  a47f36:	call   1db0b8
  a47f3b:	mov    DWORD PTR [esp+0x4],esi
  a47f3f:	mov    DWORD PTR [esp+0x8],0x0
  a47f47:	mov    DWORD PTR [esp],0x0
  a47f4e:	call   1679a11  ; UnityEngine.Object::op_Implicit
  a47f53:	test   al,al
  a47f55:	je     a47fbc
  a47f57:	mov    eax,DWORD PTR [edi+0x14]
  a47f5a:	test   eax,eax
  a47f5c:	je     a485a9
  a47f62:	mov    eax,DWORD PTR [eax+0xc0]
  a47f68:	test   eax,eax
  a47f6a:	je     a485a9
  a47f70:	lea    ecx,[ebx+0x59028]  ; literal "wheel_spinning"
  a47f76:	mov    ecx,DWORD PTR [ecx]
  a47f78:	mov    DWORD PTR [esp+0x4],ecx
  a47f7c:	mov    DWORD PTR [esp],eax
  a47f7f:	mov    DWORD PTR [esp+0x8],0x0
  a47f87:	call   10c80e8  ; SoundTriggerList::OnTriggerEventFired
  a47f8c:	jmp    a47fbc
  a47f8e:	mov    eax,DWORD PTR [edi+0x14]
  a47f91:	test   eax,eax
  a47f93:	je     a485a9
  a47f99:	mov    eax,DWORD PTR [eax+0x60]
  a47f9c:	test   eax,eax
  a47f9e:	je     a485a9
  a47fa4:	mov    DWORD PTR [esp],eax
  a47fa7:	mov    DWORD PTR [esp+0x4],0x0
  a47faf:	call   14f700f  ; UnityEngine.Animation::get_isPlaying
  a47fb4:	test   al,al
  a47fb6:	je     a483a0
  a47fbc:	mov    DWORD PTR [edi+0x18],0x0
  a47fc3:	mov    al,0x1
  a47fc5:	cmp    BYTE PTR [edi+0x1c],0x0
  a47fc9:	jne    a48280
  a47fcf:	mov    DWORD PTR [edi+0x20],0x1
  a47fd6:	jmp    a48280
  a47fdb:	mov    eax,DWORD PTR [edi+0x14]
  a47fde:	test   eax,eax
  a47fe0:	je     a485a9
  a47fe6:	mov    eax,DWORD PTR [eax+0x60]
  a47fe9:	test   eax,eax
  a47feb:	je     a485a9
  a47ff1:	mov    DWORD PTR [esp],eax
  a47ff4:	mov    DWORD PTR [esp+0x4],0x0
  a47ffc:	call   14f700f  ; UnityEngine.Animation::get_isPlaying
  a48001:	test   al,al
  a48003:	jne    a484e3
  a48009:	mov    esi,DWORD PTR [edi+0x8]
  a4800c:	test   esi,esi
  a4800e:	je     a48520
  a48014:	lea    eax,[ebx+0x46440]
  a4801a:	mov    eax,DWORD PTR [eax]
  a4801c:	mov    ecx,DWORD PTR [esi]
  a4801e:	mov    DWORD PTR [esp+0x20],ecx
  a48022:	movzx  edx,WORD PTR [ecx+0xaa]
  a48029:	test   edx,edx
  a4802b:	je     a48044
  a4802d:	mov    ecx,DWORD PTR [esp+0x20]
  a48031:	mov    edi,DWORD PTR [ecx+0x4c]
  a48034:	xor    ecx,ecx
  a48036:	cmp    DWORD PTR [edi+ecx*8],eax
  a48039:	je     a48502
  a4803f:	inc    ecx
  a48040:	cmp    ecx,edx
  a48042:	jb     a48036
  a48044:	mov    DWORD PTR [esp+0x4],eax
  a48048:	mov    DWORD PTR [esp],esi
  a4804b:	mov    DWORD PTR [esp+0x8],0x1
  a48053:	call   1c1964
  a48058:	jmp    a48511
  a4805d:	mov    eax,DWORD PTR [edi+0x14]
  a48060:	test   eax,eax
  a48062:	je     a485a9
  a48068:	mov    ecx,DWORD PTR [eax+0x4c]
  a4806b:	test   ecx,ecx
  a4806d:	je     a485a9
  a48073:	mov    ecx,DWORD PTR [ecx+0x14]
  a48076:	test   ecx,ecx
  a48078:	je     a485a9
  a4807e:	mov    ecx,DWORD PTR [ecx+0x20]
  a48081:	mov    DWORD PTR [edi+0xc],ecx
  a48084:	mov    edx,DWORD PTR [eax+0x4c]
  a48087:	test   edx,edx
  a48089:	je     a485a9
  a4808f:	mov    edx,DWORD PTR [edx+0x14]
  a48092:	test   edx,edx
  a48094:	je     a485a9
  a4809a:	mov    edx,DWORD PTR [edx+0x28]
  a4809d:	mov    DWORD PTR [edi+0x10],edx
  a480a0:	test   ecx,ecx
  a480a2:	jle    a4828b
  a480a8:	test   edx,edx
  a480aa:	je     a480cc
  a480ac:	cmp    ecx,0x2
  a480af:	jl     a4828b
  a480b5:	cmp    edx,0x7
  a480b8:	je     a480cc
  a480ba:	cmp    ecx,0x3
  a480bd:	jl     a4828b
  a480c3:	cmp    edx,0x6
  a480c6:	jne    a4828b
  a480cc:	mov    esi,DWORD PTR [eax+0xc0]
  a480d2:	lea    eax,[ebx+0x44ebc]
  a480d8:	mov    eax,DWORD PTR [eax]
  a480da:	test   BYTE PTR [eax+0xb2],0x1
  a480e1:	je     a480f1
  a480e3:	cmp    DWORD PTR [eax+0x60],0x0
  a480e7:	jne    a480f1
  a480e9:	mov    DWORD PTR [esp],eax
  a480ec:	call   1db0b8
  a480f1:	mov    DWORD PTR [esp+0x4],esi
  a480f5:	mov    DWORD PTR [esp+0x8],0x0
  a480fd:	mov    DWORD PTR [esp],0x0
  a48104:	call   1679a11  ; UnityEngine.Object::op_Implicit
  a48109:	test   al,al
  a4810b:	je     a48301
  a48111:	mov    eax,DWORD PTR [edi+0x14]
  a48114:	test   eax,eax
  a48116:	je     a485a9
  a4811c:	mov    eax,DWORD PTR [eax+0xc0]
  a48122:	test   eax,eax
  a48124:	je     a485a9
  a4812a:	lea    ecx,[ebx+0x59030]  ; literal "reward_main"
  a48130:	jmp    a482eb
  a48135:	mov    eax,DWORD PTR [edi+0x14]
  a48138:	test   eax,eax
  a4813a:	je     a485a9
  a48140:	mov    esi,DWORD PTR [eax+0x64]
  a48143:	test   esi,esi
  a48145:	je     a485a9
  a4814b:	cmp    DWORD PTR [esi+0xc],0x0
  a4814f:	jne    a4815e
  a48151:	call   1fc7e4
  a48156:	mov    DWORD PTR [esp],eax
  a48159:	call   1fbb20
  a4815e:	mov    eax,DWORD PTR [esi+0x10]
  a48161:	test   eax,eax
  a48163:	je     a485a9
  a48169:	mov    DWORD PTR [esp],eax
  a4816c:	mov    DWORD PTR [esp+0x4],0x0
  a48174:	call   14f700f  ; UnityEngine.Animation::get_isPlaying
  a48179:	test   al,al
  a4817b:	jne    a4837e
  a48181:	mov    DWORD PTR [esp+0x4],0x0
  a48189:	mov    DWORD PTR [esp],0x0
  a48190:	call   10659dc  ; DIContainerLogic::GetPacingBalancing
  a48195:	test   eax,eax
  a48197:	je     a485a9
  a4819d:	mov    DWORD PTR [esp],eax
  a481a0:	mov    DWORD PTR [esp+0x4],0x0
  a481a8:	call   78198e  ; PacingBalancing::get_TimeForShowRewardWheel
  a481ad:	fstp   TBYTE PTR [esp+0x20]
  a481b1:	lea    eax,[ebx+0x45664]
  a481b7:	mov    eax,DWORD PTR [eax]
  a481b9:	mov    DWORD PTR [esp],eax
  a481bc:	call   20bfb2
  a481c1:	mov    esi,eax
  a481c3:	fld    TBYTE PTR [esp+0x20]
  a481c7:	fstp   DWORD PTR [esp+0x4]
  a481cb:	mov    DWORD PTR [esp],esi
  a481ce:	mov    DWORD PTR [esp+0x8],0x0
  a481d6:	call   177a9d1  ; UnityEngine.WaitForSeconds::.ctor
  a481db:	mov    ecx,DWORD PTR [ebp+0x8]
  a481de:	mov    DWORD PTR [ecx+0x18],esi
  a481e1:	mov    al,0x1
  a481e3:	cmp    BYTE PTR [ecx+0x1c],0x0
  a481e7:	jne    a48280
  a481ed:	mov    DWORD PTR [ecx+0x20],0x5
  a481f4:	jmp    a48280
  a481f9:	lea    eax,[ebx+0x4584c]
  a481ff:	mov    eax,DWORD PTR [eax]
  a48201:	test   BYTE PTR [eax+0xb2],0x1
  a48208:	je     a48218
  a4820a:	cmp    DWORD PTR [eax+0x60],0x0
  a4820e:	jne    a48218
  a48210:	mov    DWORD PTR [esp],eax
  a48213:	call   1db0b8
  a48218:	mov    DWORD PTR [esp+0x4],0x0
  a48220:	mov    DWORD PTR [esp],0x0
  a48227:	call   106bfe9  ; DIContainerInfrastructure::get_BackButtonMgr
  a4822c:	test   eax,eax
  a4822e:	je     a485a9
  a48234:	lea    ecx,[ebx+0x5901c]  ; literal "result_won_spin"
  a4823a:	mov    ecx,DWORD PTR [ecx]
  a4823c:	mov    DWORD PTR [esp+0x4],ecx
  a48240:	mov    DWORD PTR [esp],eax
  a48243:	mov    DWORD PTR [esp+0x8],0x0
  a4824b:	call   e1be84  ; AndroidBackButtonMgr::DeRegisterBlockReason
  a48250:	mov    esi,DWORD PTR [edi+0x14]
  a48253:	test   esi,esi
  a48255:	je     a485a9
  a4825b:	mov    DWORD PTR [esp],esi
  a4825e:	call   a427ae  ; BattleResultWon::ShowConfirmedCraftingResult
  a48263:	mov    DWORD PTR [esp+0x4],eax
  a48267:	mov    DWORD PTR [esp],esi
  a4826a:	mov    DWORD PTR [esp+0x8],0x0
  a48272:	call   139db95  ; UnityEngine.MonoBehaviour::StartCoroutine
  a48277:	mov    DWORD PTR [edi+0x20],0xffffffff
  a4827e:	xor    eax,eax
  a48280:	movzx  eax,al
  a48283:	lea    esp,[ebp-0xc]
  a48286:	pop    esi
  a48287:	pop    edi
  a48288:	pop    ebx
  a48289:	pop    ebp
  a4828a:	ret
  a4828b:	mov    esi,DWORD PTR [eax+0xc0]
  a48291:	lea    eax,[ebx+0x44ebc]
  a48297:	mov    eax,DWORD PTR [eax]
  a48299:	test   BYTE PTR [eax+0xb2],0x1
  a482a0:	je     a482b0
  a482a2:	cmp    DWORD PTR [eax+0x60],0x0
  a482a6:	jne    a482b0
  a482a8:	mov    DWORD PTR [esp],eax
  a482ab:	call   1db0b8
  a482b0:	mov    DWORD PTR [esp+0x4],esi
  a482b4:	mov    DWORD PTR [esp+0x8],0x0
  a482bc:	mov    DWORD PTR [esp],0x0
  a482c3:	call   1679a11  ; UnityEngine.Object::op_Implicit
  a482c8:	test   al,al
  a482ca:	je     a48301
  a482cc:	mov    eax,DWORD PTR [edi+0x14]
  a482cf:	test   eax,eax
  a482d1:	je     a485a9
  a482d7:	mov    eax,DWORD PTR [eax+0xc0]
  a482dd:	test   eax,eax
  a482df:	je     a485a9
  a482e5:	lea    ecx,[ebx+0x59034]  ; literal "reward_base"
  a482eb:	mov    ecx,DWORD PTR [ecx]
  a482ed:	mov    DWORD PTR [esp+0x4],ecx
  a482f1:	mov    DWORD PTR [esp],eax
  a482f4:	mov    DWORD PTR [esp+0x8],0x0
  a482fc:	call   10c80e8  ; SoundTriggerList::OnTriggerEventFired
  a48301:	mov    eax,DWORD PTR [edi+0x14]
  a48304:	test   eax,eax
  a48306:	je     a485a9
  a4830c:	xor    esi,esi
  a4830e:	mov    ecx,DWORD PTR [eax+0x4c]
  a48311:	test   ecx,ecx
  a48313:	je     a485a9
  a48319:	mov    ecx,DWORD PTR [ecx+0x14]
  a4831c:	test   ecx,ecx
  a4831e:	je     a485a9
  a48324:	cmp    esi,DWORD PTR [ecx+0x20]
  a48327:	jge    a4837e
  a48329:	mov    edi,DWORD PTR [eax+0x64]
  a4832c:	test   edi,edi
  a4832e:	je     a485a9
  a48334:	cmp    DWORD PTR [edi+0xc],esi
  a48337:	ja     a48346
  a48339:	call   1fc7e4
  a4833e:	mov    DWORD PTR [esp],eax
  a48341:	call   1fbb20
  a48346:	mov    eax,DWORD PTR [edi+esi*4+0x10]
  a4834a:	test   eax,eax
  a4834c:	je     a485a9
  a48352:	lea    ecx,[ebx+0x59038]  ; literal "WheelOfLoot_RewardGained"
  a48358:	mov    ecx,DWORD PTR [ecx]
  a4835a:	mov    DWORD PTR [esp+0x4],ecx
  a4835e:	mov    DWORD PTR [esp],eax
  a48361:	mov    DWORD PTR [esp+0x8],0x0
  a48369:	call   14f72b9  ; UnityEngine.Animation::Play
  a4836e:	inc    esi
  a4836f:	mov    eax,DWORD PTR [ebp+0x8]
  a48372:	mov    eax,DWORD PTR [eax+0x14]
  a48375:	test   eax,eax
  a48377:	jne    a4830e
  a48379:	jmp    a485a9
  a4837e:	mov    ecx,DWORD PTR [ebp+0x8]
  a48381:	mov    DWORD PTR [ecx+0x18],0x0
  a48388:	mov    al,0x1
  a4838a:	cmp    BYTE PTR [ecx+0x1c],0x0
  a4838e:	jne    a48280
  a48394:	mov    DWORD PTR [ecx+0x20],0x4
  a4839b:	jmp    a48280
  a483a0:	mov    eax,DWORD PTR [edi+0x14]
  a483a3:	test   eax,eax
  a483a5:	je     a485a9
  a483ab:	mov    eax,DWORD PTR [eax+0x94]
  a483b1:	test   eax,eax
  a483b3:	je     a485a9
  a483b9:	mov    DWORD PTR [esp],eax
  a483bc:	mov    DWORD PTR [esp+0x4],0x0
  a483c4:	call   150157d  ; UnityEngine.Component::get_transform
  a483c9:	mov    esi,eax
  a483cb:	mov    eax,DWORD PTR [edi+0x14]
  a483ce:	test   eax,eax
  a483d0:	je     a485a9
  a483d6:	movss  xmm0,DWORD PTR [eax+0x104]
  a483de:	mov    DWORD PTR [esp+0x34],0x0
  a483e6:	mov    DWORD PTR [esp+0x30],0x0
  a483ee:	mov    DWORD PTR [esp+0x38],0x0
  a483f6:	movss  DWORD PTR [esp+0xc],xmm0
  a483fc:	lea    eax,[esp+0x30]
  a48400:	mov    DWORD PTR [esp],eax
  a48403:	mov    DWORD PTR [esp+0x10],0x0
  a4840b:	mov    DWORD PTR [esp+0x8],0x0
  a48413:	mov    DWORD PTR [esp+0x4],0x0
  a4841b:	call   1776fe2
  a48420:	test   esi,esi
  a48422:	je     a485a9
  a48428:	mov    eax,DWORD PTR [esp+0x38]
  a4842c:	mov    DWORD PTR [esp+0xc],eax
  a48430:	movsd  xmm0,QWORD PTR [esp+0x30]
  a48436:	movsd  QWORD PTR [esp+0x4],xmm0
  a4843c:	mov    DWORD PTR [esp],esi
  a4843f:	mov    DWORD PTR [esp+0x10],0x0
  a48447:	call   17764e4  ; UnityEngine.Transform::set_localEulerAngles
  a4844c:	mov    eax,DWORD PTR [edi+0x14]
  a4844f:	test   eax,eax
  a48451:	je     a485a9
  a48457:	mov    ecx,DWORD PTR [eax+0x4c]
  a4845a:	test   ecx,ecx
  a4845c:	je     a485a9
  a48462:	mov    ecx,DWORD PTR [ecx+0x14]
  a48465:	test   ecx,ecx
  a48467:	je     a485a9
  a4846d:	mov    eax,DWORD PTR [eax+0x94]
  a48473:	test   eax,eax
  a48475:	je     a485a9
  a4847b:	mov    ecx,DWORD PTR [ecx+0x28]
  a4847e:	inc    ecx
  a4847f:	cvtsi2ss xmm0,ecx
  a48483:	mulss  xmm0,DWORD PTR [ebx-0x628b7c]
  a4848b:	mov    DWORD PTR [esp],eax
  a4848e:	movss  DWORD PTR [esp+0xc],xmm0
  a48494:	mov    DWORD PTR [esp+0x10],0x0
  a4849c:	mov    DWORD PTR [esp+0x8],0x0
  a484a4:	mov    DWORD PTR [esp+0x4],0x0
  a484ac:	call   1777347  ; UnityEngine.Transform::Rotate
  a484b1:	mov    eax,DWORD PTR [edi+0x14]
  a484b4:	test   eax,eax
  a484b6:	je     a485a9
  a484bc:	mov    eax,DWORD PTR [eax+0x60]
  a484bf:	test   eax,eax
  a484c1:	je     a485a9
  a484c7:	lea    ecx,[ebx+0x5902c]  ; literal "WheelOfLoot_EndSpinning"
  a484cd:	mov    ecx,DWORD PTR [ecx]
  a484cf:	mov    DWORD PTR [esp+0x4],ecx
  a484d3:	mov    DWORD PTR [esp],eax
  a484d6:	mov    DWORD PTR [esp+0x8],0x0
  a484de:	call   14f72b9  ; UnityEngine.Animation::Play
  a484e3:	mov    DWORD PTR [edi+0x18],0x0
  a484ea:	mov    al,0x1
  a484ec:	cmp    BYTE PTR [edi+0x1c],0x0
  a484f0:	jne    a48280
  a484f6:	mov    DWORD PTR [edi+0x20],0x2
  a484fd:	jmp    a48280
  a48502:	mov    eax,DWORD PTR [edi+ecx*8+0x4]
  a48506:	mov    ecx,DWORD PTR [esp+0x20]
  a4850a:	lea    eax,[ecx+eax*8+0xbc]
  a48511:	mov    ecx,DWORD PTR [eax+0x4]
  a48514:	mov    DWORD PTR [esp+0x4],ecx
  a48518:	mov    DWORD PTR [esp],esi
  a4851b:	call   DWORD PTR [eax]
  a4851d:	mov    edi,DWORD PTR [ebp+0x8]
  a48520:	mov    DWORD PTR [esp+0x4],0x0
  a48528:	mov    DWORD PTR [esp],0x0
  a4852f:	call   10659dc  ; DIContainerLogic::GetPacingBalancing
  a48534:	test   eax,eax
  a48536:	je     a485a9
  a48538:	mov    DWORD PTR [esp],eax
  a4853b:	mov    DWORD PTR [esp+0x4],0x0
  a48543:	call   78198e  ; PacingBalancing::get_TimeForShowRewardWheel
  a48548:	fstp   DWORD PTR [esp+0x2c]
  a4854c:	movss  xmm0,DWORD PTR [esp+0x2c]
  a48552:	movss  DWORD PTR [esp+0x20],xmm0
  a48558:	lea    eax,[ebx+0x45664]
  a4855e:	mov    eax,DWORD PTR [eax]
  a48560:	mov    DWORD PTR [esp],eax
  a48563:	call   20bfb2
  a48568:	mov    esi,eax
  a4856a:	movss  xmm0,DWORD PTR [esp+0x20]
  a48570:	mulss  xmm0,DWORD PTR [ebx-0x6cefe4]
  a48578:	movss  DWORD PTR [esp+0x4],xmm0
  a4857e:	mov    DWORD PTR [esp],esi
  a48581:	mov    DWORD PTR [esp+0x8],0x0
  a48589:	call   177a9d1  ; UnityEngine.WaitForSeconds::.ctor
  a4858e:	mov    DWORD PTR [edi+0x18],esi
  a48591:	mov    al,0x1
  a48593:	cmp    BYTE PTR [edi+0x1c],0x0
  a48597:	jne    a48280
  a4859d:	mov    DWORD PTR [edi+0x20],0x3
  a485a4:	jmp    a48280
  a485a9:	call   1fbc48
  a485ae:	call   9ef4ac