
C:\Users\Adria\Downloads\epic-rust-continuation\analysis\libil2cpp-x86.so:     file format elf32-i386


Disassembly of section .text:

0050c202:
  50c202:	push   ebp
  50c203:	mov    ebp,esp
  50c205:	push   ebx
  50c206:	push   edi
  50c207:	push   esi
  50c208:	and    esp,0xfffffff0
  50c20b:	sub    esp,0x40
  50c20e:	call   50c213
  50c213:	pop    ebx
  50c214:	add    ebx,0x1a05d31
  50c21a:	mov    esi,DWORD PTR [ebp+0x10]
  50c21d:	mov    al,BYTE PTR [ebx+0x5d508]
  50c223:	test   al,al
  50c225:	jne    50c23e
  50c227:	lea    eax,[ebx-0x66f53c]
  50c22d:	mov    eax,DWORD PTR [eax]
  50c22f:	mov    DWORD PTR [esp],eax
  50c232:	call   1ca6e8
  50c237:	mov    BYTE PTR [ebx+0x5d508],0x1
  50c23e:	test   esi,esi
  50c240:	je     50c630
  50c246:	lea    eax,[ebx+0x45874]
  50c24c:	mov    DWORD PTR [esp+0x24],eax
  50c250:	mov    DWORD PTR [esp+0x28],ebx
  50c254:	mov    eax,DWORD PTR [eax]
  50c256:	mov    ecx,DWORD PTR [esi]
  50c258:	mov    ebx,esi
  50c25a:	movzx  edx,WORD PTR [ecx+0xaa]
  50c261:	test   edx,edx
  50c263:	je     50c274
  50c265:	mov    esi,DWORD PTR [ecx+0x4c]
  50c268:	xor    edi,edi
  50c26a:	cmp    DWORD PTR [esi+edi*8],eax
  50c26d:	je     50c292
  50c26f:	inc    edi
  50c270:	cmp    edi,edx
  50c272:	jb     50c26a
  50c274:	mov    DWORD PTR [esp+0x4],eax
  50c278:	mov    esi,ebx
  50c27a:	mov    DWORD PTR [esp],esi
  50c27d:	mov    DWORD PTR [esp+0x8],0x2f
  50c285:	mov    ebx,DWORD PTR [esp+0x28]
  50c289:	call   1c1964
  50c28e:	mov    ecx,eax
  50c290:	jmp    50c2a3
  50c292:	mov    eax,DWORD PTR [esi+edi*8+0x4]
  50c296:	lea    ecx,[ecx+eax*8+0x22c]
  50c29d:	mov    esi,ebx
  50c29f:	mov    ebx,DWORD PTR [esp+0x28]
  50c2a3:	mov    eax,DWORD PTR [ecx+0x4]
  50c2a6:	mov    DWORD PTR [esp+0x4],eax
  50c2aa:	mov    DWORD PTR [esp],esi
  50c2ad:	call   DWORD PTR [ecx]
  50c2af:	mov    DWORD PTR [esp+0x8],eax
  50c2b3:	mov    eax,DWORD PTR [ebp+0xc]
  50c2b6:	mov    DWORD PTR [esp+0x4],eax
  50c2ba:	call   50c1bb  ; ABH.Services.Logic.BattleService::IsRageAvailiable
  50c2bf:	test   al,al
  50c2c1:	je     50c628
  50c2c7:	mov    eax,DWORD PTR [esp+0x24]
  50c2cb:	mov    eax,DWORD PTR [eax]
  50c2cd:	mov    ecx,DWORD PTR [esi]
  50c2cf:	mov    ebx,esi
  50c2d1:	movzx  edx,WORD PTR [ecx+0xaa]
  50c2d8:	test   edx,edx
  50c2da:	je     50c2eb
  50c2dc:	mov    esi,DWORD PTR [ecx+0x4c]
  50c2df:	xor    edi,edi
  50c2e1:	cmp    DWORD PTR [esi+edi*8],eax
  50c2e4:	je     50c309
  50c2e6:	inc    edi
  50c2e7:	cmp    edi,edx
  50c2e9:	jb     50c2e1
  50c2eb:	mov    DWORD PTR [esp+0x4],eax
  50c2ef:	mov    esi,ebx
  50c2f1:	mov    DWORD PTR [esp],esi
  50c2f4:	mov    DWORD PTR [esp+0x8],0x2f
  50c2fc:	mov    ebx,DWORD PTR [esp+0x28]
  50c300:	call   1c1964
  50c305:	mov    ecx,eax
  50c307:	jmp    50c31a
  50c309:	mov    eax,DWORD PTR [esi+edi*8+0x4]
  50c30d:	lea    ecx,[ecx+eax*8+0x22c]
  50c314:	mov    esi,ebx
  50c316:	mov    ebx,DWORD PTR [esp+0x28]
  50c31a:	mov    eax,DWORD PTR [ecx+0x4]
  50c31d:	mov    DWORD PTR [esp+0x4],eax
  50c321:	mov    DWORD PTR [esp],esi
  50c324:	call   DWORD PTR [ecx]
  50c326:	test   eax,eax
  50c328:	mov    eax,DWORD PTR [ebp+0xc]
  50c32b:	je     50c34d
  50c32d:	test   eax,eax
  50c32f:	je     50c630
  50c335:	mov    DWORD PTR [esp],eax
  50c338:	mov    DWORD PTR [esp+0x4],0x0
  50c340:	call   eb49ac  ; ABH.GameDatas.Battle.BattleGameData::get_IsPvP
  50c345:	test   al,al
  50c347:	je     50c628
  50c34d:	mov    dl,BYTE PTR [ebp+0x14]
  50c350:	lea    eax,[ebx+0x45820]
  50c356:	mov    eax,DWORD PTR [eax]
  50c358:	movzx  ecx,WORD PTR [eax+0xb1]
  50c35f:	and    ecx,0x100
  50c365:	test   dl,dl
  50c367:	je     50c3b4
  50c369:	test   cx,cx
  50c36c:	je     50c37c
  50c36e:	cmp    DWORD PTR [eax+0x60],0x0
  50c372:	jne    50c37c
  50c374:	mov    DWORD PTR [esp],eax
  50c377:	call   1db0b8
  50c37c:	mov    DWORD PTR [esp+0x4],0x0
  50c384:	mov    DWORD PTR [esp],0x0
  50c38b:	call   106ecf4  ; DIContainerBalancing::get_GameConstantsBalancingDataProvider
  50c390:	test   eax,eax
  50c392:	je     50c630
  50c398:	mov    DWORD PTR [esp],eax
  50c39b:	mov    DWORD PTR [esp+0x4],0x0
  50c3a3:	call   ab9729  ; ABH.Shared.BalancingData.GameConstantsBalancingDataProvider::get_RageMeterIncreasePerHitInPercent
  50c3a8:	fstp   DWORD PTR [esp+0x34]
  50c3ac:	movss  xmm0,DWORD PTR [esp+0x34]
  50c3b2:	jmp    50c3fd
  50c3b4:	test   cx,cx
  50c3b7:	je     50c3c7
  50c3b9:	cmp    DWORD PTR [eax+0x60],0x0
  50c3bd:	jne    50c3c7
  50c3bf:	mov    DWORD PTR [esp],eax
  50c3c2:	call   1db0b8
  50c3c7:	mov    DWORD PTR [esp+0x4],0x0
  50c3cf:	mov    DWORD PTR [esp],0x0
  50c3d6:	call   106ecf4  ; DIContainerBalancing::get_GameConstantsBalancingDataProvider
  50c3db:	test   eax,eax
  50c3dd:	je     50c630
  50c3e3:	mov    DWORD PTR [esp],eax
  50c3e6:	mov    DWORD PTR [esp+0x4],0x0
  50c3ee:	call   ab979d  ; ABH.Shared.BalancingData.GameConstantsBalancingDataProvider::get_RageMeterIncreasePerHiAfterFirstAOEInPercent
  50c3f3:	fstp   DWORD PTR [esp+0x38]
  50c3f7:	movss  xmm0,DWORD PTR [esp+0x38]
  50c3fd:	mov    eax,DWORD PTR [ebp+0x8]
  50c400:	mov    DWORD PTR [esp+0xc],esi
  50c404:	movss  DWORD PTR [esp+0x4],xmm0
  50c40a:	mov    DWORD PTR [esp],eax
  50c40d:	mov    DWORD PTR [esp+0x10],0x0
  50c415:	mov    DWORD PTR [esp+0x8],0xd
  50c41d:	mov    DWORD PTR [esp+0x28],ebx
  50c421:	call   508843  ; ABH.Services.Logic.BattleService::ApplyEffectsOnTriggerType
  50c426:	fstp   DWORD PTR [esp+0x30]
  50c42a:	movss  xmm0,DWORD PTR [esp+0x30]
  50c430:	movss  DWORD PTR [esp+0x20],xmm0
  50c436:	mov    eax,DWORD PTR [esp+0x24]
  50c43a:	mov    eax,DWORD PTR [eax]
  50c43c:	mov    ecx,DWORD PTR [esi]
  50c43e:	mov    ebx,esi
  50c440:	movzx  edx,WORD PTR [ecx+0xaa]
  50c447:	test   edx,edx
  50c449:	je     50c45a
  50c44b:	mov    esi,DWORD PTR [ecx+0x4c]
  50c44e:	xor    edi,edi
  50c450:	cmp    DWORD PTR [esi+edi*8],eax
  50c453:	je     50c478
  50c455:	inc    edi
  50c456:	cmp    edi,edx
  50c458:	jb     50c450
  50c45a:	mov    DWORD PTR [esp+0x4],eax
  50c45e:	mov    esi,ebx
  50c460:	mov    DWORD PTR [esp],esi
  50c463:	mov    DWORD PTR [esp+0x8],0x2f
  50c46b:	mov    ebx,DWORD PTR [esp+0x28]
  50c46f:	call   1c1964
  50c474:	mov    ecx,eax
  50c476:	jmp    50c489
  50c478:	mov    eax,DWORD PTR [esi+edi*8+0x4]
  50c47c:	lea    ecx,[ecx+eax*8+0x22c]
  50c483:	mov    esi,ebx
  50c485:	mov    ebx,DWORD PTR [esp+0x28]
  50c489:	mov    eax,DWORD PTR [ecx+0x4]
  50c48c:	mov    DWORD PTR [esp+0x4],eax
  50c490:	mov    DWORD PTR [esp],esi
  50c493:	call   DWORD PTR [ecx]
  50c495:	mov    DWORD PTR [esp+0x1c],eax
  50c499:	mov    eax,DWORD PTR [esp+0x24]
  50c49d:	mov    eax,DWORD PTR [eax]
  50c49f:	mov    ecx,DWORD PTR [esi]
  50c4a1:	mov    ebx,esi
  50c4a3:	movzx  edx,WORD PTR [ecx+0xaa]
  50c4aa:	test   edx,edx
  50c4ac:	je     50c4bd
  50c4ae:	mov    esi,DWORD PTR [ecx+0x4c]
  50c4b1:	xor    edi,edi
  50c4b3:	cmp    DWORD PTR [esi+edi*8],eax
  50c4b6:	je     50c4db
  50c4b8:	inc    edi
  50c4b9:	cmp    edi,edx
  50c4bb:	jb     50c4b3
  50c4bd:	mov    DWORD PTR [esp+0x4],eax
  50c4c1:	mov    esi,ebx
  50c4c3:	mov    DWORD PTR [esp],esi
  50c4c6:	mov    DWORD PTR [esp+0x8],0x2f
  50c4ce:	mov    ebx,DWORD PTR [esp+0x28]
  50c4d2:	call   1c1964
  50c4d7:	mov    ecx,eax
  50c4d9:	jmp    50c4ec
  50c4db:	mov    eax,DWORD PTR [esi+edi*8+0x4]
  50c4df:	lea    ecx,[ecx+eax*8+0x22c]
  50c4e6:	mov    esi,ebx
  50c4e8:	mov    ebx,DWORD PTR [esp+0x28]
  50c4ec:	mov    eax,DWORD PTR [ecx+0x4]
  50c4ef:	mov    DWORD PTR [esp+0x4],eax
  50c4f3:	mov    DWORD PTR [esp],esi
  50c4f6:	call   DWORD PTR [ecx]
  50c4f8:	mov    edi,DWORD PTR [ebp+0xc]
  50c4fb:	test   edi,edi
  50c4fd:	je     50c630
  50c503:	mov    DWORD PTR [esp+0x4],eax
  50c507:	mov    DWORD PTR [esp],edi
  50c50a:	mov    DWORD PTR [esp+0x8],0x0
  50c512:	call   ec3193  ; ABH.GameDatas.Battle.BattleGameData::GetFactionRage
  50c517:	fstp   DWORD PTR [esp+0x2c]
  50c51b:	movss  xmm0,DWORD PTR [esp+0x2c]
  50c521:	lea    eax,[ebx+0x44ec8]
  50c527:	mov    eax,DWORD PTR [eax]
  50c529:	test   BYTE PTR [eax+0xb2],0x1
  50c530:	je     50c54c
  50c532:	cmp    DWORD PTR [eax+0x60],0x0
  50c536:	jne    50c54c
  50c538:	mov    DWORD PTR [esp],eax
  50c53b:	movss  DWORD PTR [esp+0x18],xmm0
  50c541:	call   1db0b8
  50c546:	movss  xmm0,DWORD PTR [esp+0x18]
  50c54c:	addss  xmm0,DWORD PTR [esp+0x20]
  50c552:	movss  DWORD PTR [esp+0x4],xmm0
  50c558:	mov    DWORD PTR [esp+0xc],0x0
  50c560:	mov    DWORD PTR [esp+0x8],0x42c80000
  50c568:	mov    DWORD PTR [esp],0x0
  50c56f:	call   1385308  ; UnityEngine.Mathf::Min
  50c574:	fstp   DWORD PTR [esp+0x8]
  50c578:	mov    eax,DWORD PTR [esp+0x1c]
  50c57c:	mov    DWORD PTR [esp+0x4],eax
  50c580:	mov    DWORD PTR [esp],edi
  50c583:	mov    DWORD PTR [esp+0xc],0x0
  50c58b:	call   ec31cb  ; ABH.GameDatas.Battle.BattleGameData::SetFactionRage
  50c590:	mov    eax,DWORD PTR [esp+0x24]
  50c594:	mov    eax,DWORD PTR [eax]
  50c596:	mov    ecx,DWORD PTR [esi]
  50c598:	mov    ebx,esi
  50c59a:	movzx  edx,WORD PTR [ecx+0xaa]
  50c5a1:	test   edx,edx
  50c5a3:	je     50c5b4
  50c5a5:	mov    esi,DWORD PTR [ecx+0x4c]
  50c5a8:	xor    edi,edi
  50c5aa:	cmp    DWORD PTR [esi+edi*8],eax
  50c5ad:	je     50c5d2
  50c5af:	inc    edi
  50c5b0:	cmp    edi,edx
  50c5b2:	jb     50c5aa
  50c5b4:	mov    DWORD PTR [esp+0x4],eax
  50c5b8:	mov    esi,ebx
  50c5ba:	mov    DWORD PTR [esp],esi
  50c5bd:	mov    DWORD PTR [esp+0x8],0x11
  50c5c5:	mov    ebx,DWORD PTR [esp+0x28]
  50c5c9:	call   1c1964
  50c5ce:	mov    ecx,eax
  50c5d0:	jmp    50c5e3
  50c5d2:	mov    eax,DWORD PTR [esi+edi*8+0x4]
  50c5d6:	lea    ecx,[ecx+eax*8+0x13c]
  50c5dd:	mov    esi,ebx
  50c5df:	mov    ebx,DWORD PTR [esp+0x28]
  50c5e3:	mov    eax,DWORD PTR [ecx+0x4]
  50c5e6:	mov    DWORD PTR [esp+0x4],eax
  50c5ea:	mov    DWORD PTR [esp],esi
  50c5ed:	call   DWORD PTR [ecx]
  50c5ef:	test   eax,eax
  50c5f1:	mov    ecx,DWORD PTR [ebp+0xc]
  50c5f4:	je     50c630
  50c5f6:	mov    eax,DWORD PTR [eax+0x84]
  50c5fc:	mov    DWORD PTR [esp+0x10],eax
  50c600:	mov    DWORD PTR [esp+0x8],esi
  50c604:	movss  xmm0,DWORD PTR [esp+0x20]
  50c60a:	movss  DWORD PTR [esp+0x4],xmm0
  50c610:	mov    DWORD PTR [esp],ecx
  50c613:	mov    DWORD PTR [esp+0x14],0x0
  50c61b:	mov    DWORD PTR [esp+0xc],0x1
  50c623:	call   ec3e81  ; ABH.GameDatas.Battle.BattleGameData::RegisterRageIncrease
  50c628:	lea    esp,[ebp-0xc]
  50c62b:	pop    esi
  50c62c:	pop    edi
  50c62d:	pop    ebx
  50c62e:	pop    ebp
  50c62f:	ret
  50c630:	call   1fbc48
  50c635:	call   540b98