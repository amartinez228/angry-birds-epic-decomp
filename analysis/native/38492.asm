
C:\Users\Adria\Downloads\epic-rust\analysis\libil2cpp-x86.so:     file format elf32-i386


Disassembly of section .text:

014ba304:
 14ba304:	push   ebp
 14ba305:	mov    ebp,esp
 14ba307:	push   ebx
 14ba308:	push   edi
 14ba309:	push   esi
 14ba30a:	and    esp,0xfffffff0
 14ba30d:	sub    esp,0x20
 14ba310:	call   14ba315
 14ba315:	pop    ebx
 14ba316:	add    ebx,0xa57c2f
 14ba31c:	mov    esi,DWORD PTR [ebp+0xc]
 14ba31f:	mov    edi,DWORD PTR [ebp+0x8]
 14ba322:	mov    al,BYTE PTR [ebx+0x65a31]
 14ba328:	test   al,al
 14ba32a:	jne    14ba343
 14ba32c:	lea    eax,[ebx-0x665dd4]
 14ba332:	mov    eax,DWORD PTR [eax]
 14ba334:	mov    DWORD PTR [esp],eax
 14ba337:	call   1ca6e8
 14ba33c:	mov    BYTE PTR [ebx+0x65a31],0x1
 14ba343:	mov    DWORD PTR [esp+0x4],esi
 14ba347:	mov    DWORD PTR [esp],edi
 14ba34a:	mov    DWORD PTR [esp+0x8],0x0
 14ba352:	call   eb2518  ; ABH.GameDatas.Battle.SkillBattleDataBase::Init
 14ba357:	mov    DWORD PTR [esp],edi
 14ba35a:	mov    DWORD PTR [esp+0x4],0x0
 14ba362:	call   eb2617  ; ABH.GameDatas.Battle.SkillBattleDataBase::get_Model
 14ba367:	test   eax,eax
 14ba369:	je     14ba54f
 14ba36f:	mov    DWORD PTR [esp],eax
 14ba372:	mov    DWORD PTR [esp+0x4],0x0
 14ba37a:	call   6b143c  ; ABH.GameDatas.SkillGameData::get_SkillParameters
 14ba37f:	test   eax,eax
 14ba381:	je     14ba54f
 14ba387:	lea    ecx,[edi+0x3c]
 14ba38a:	lea    edx,[ebx+0x56b70]  ; literal "health_in_percent"
 14ba390:	mov    edx,DWORD PTR [edx]
 14ba392:	lea    esi,[ebx+0x4a034]
 14ba398:	mov    DWORD PTR [esp+0x18],esi
 14ba39c:	mov    esi,DWORD PTR [esi]
 14ba39e:	mov    DWORD PTR [esp+0xc],esi
 14ba3a2:	mov    DWORD PTR [esp+0x8],ecx
 14ba3a6:	mov    DWORD PTR [esp+0x4],edx
 14ba3aa:	mov    DWORD PTR [esp],eax
 14ba3ad:	call   61f168  ; shared address: System.Collections.Generic.Dictionary`2<string, float>::TryGetValue | System.Collections.Generic.Dictionary`2<object, float>::TryGetValue
 14ba3b2:	mov    DWORD PTR [esp],edi
 14ba3b5:	mov    DWORD PTR [esp+0x4],0x0
 14ba3bd:	call   eb2617  ; ABH.GameDatas.Battle.SkillBattleDataBase::get_Model
 14ba3c2:	test   eax,eax
 14ba3c4:	je     14ba54f
 14ba3ca:	mov    DWORD PTR [esp],eax
 14ba3cd:	mov    DWORD PTR [esp+0x4],0x0
 14ba3d5:	call   6b143c  ; ABH.GameDatas.SkillGameData::get_SkillParameters
 14ba3da:	test   eax,eax
 14ba3dc:	je     14ba54f
 14ba3e2:	lea    ecx,[edi+0x48]
 14ba3e5:	lea    edx,[ebx+0x56e10]  ; literal "hot_in_percent"
 14ba3eb:	mov    edx,DWORD PTR [edx]
 14ba3ed:	mov    esi,DWORD PTR [esp+0x18]
 14ba3f1:	mov    esi,DWORD PTR [esi]
 14ba3f3:	mov    DWORD PTR [esp+0xc],esi
 14ba3f7:	mov    DWORD PTR [esp+0x8],ecx
 14ba3fb:	mov    DWORD PTR [esp+0x4],edx
 14ba3ff:	mov    DWORD PTR [esp],eax
 14ba402:	call   61f168  ; shared address: System.Collections.Generic.Dictionary`2<string, float>::TryGetValue | System.Collections.Generic.Dictionary`2<object, float>::TryGetValue
 14ba407:	mov    DWORD PTR [esp],edi
 14ba40a:	mov    DWORD PTR [esp+0x4],0x0
 14ba412:	call   eb2617  ; ABH.GameDatas.Battle.SkillBattleDataBase::get_Model
 14ba417:	test   eax,eax
 14ba419:	je     14ba54f
 14ba41f:	mov    DWORD PTR [esp],eax
 14ba422:	mov    DWORD PTR [esp+0x4],0x0
 14ba42a:	call   6b143c  ; ABH.GameDatas.SkillGameData::get_SkillParameters
 14ba42f:	test   eax,eax
 14ba431:	je     14ba54f
 14ba437:	lea    ecx,[edi+0x44]
 14ba43a:	lea    edx,[ebx+0x56e14]  ; literal "hot_chance"
 14ba440:	mov    edx,DWORD PTR [edx]
 14ba442:	mov    esi,DWORD PTR [esp+0x18]
 14ba446:	mov    esi,DWORD PTR [esi]
 14ba448:	mov    DWORD PTR [esp+0xc],esi
 14ba44c:	mov    esi,edi
 14ba44e:	mov    DWORD PTR [esp+0x8],ecx
 14ba452:	mov    DWORD PTR [esp+0x4],edx
 14ba456:	mov    DWORD PTR [esp],eax
 14ba459:	call   61f168  ; shared address: System.Collections.Generic.Dictionary`2<string, float>::TryGetValue | System.Collections.Generic.Dictionary`2<object, float>::TryGetValue
 14ba45e:	mov    DWORD PTR [esp],esi
 14ba461:	mov    DWORD PTR [esp+0x4],0x0
 14ba469:	call   eb2617  ; ABH.GameDatas.Battle.SkillBattleDataBase::get_Model
 14ba46e:	test   eax,eax
 14ba470:	je     14ba54f
 14ba476:	mov    DWORD PTR [esp],eax
 14ba479:	mov    DWORD PTR [esp+0x4],0x0
 14ba481:	call   6b143c  ; ABH.GameDatas.SkillGameData::get_SkillParameters
 14ba486:	test   eax,eax
 14ba488:	je     14ba54f
 14ba48e:	lea    ecx,[ebx+0x538b4]  ; literal "all"
 14ba494:	mov    ecx,DWORD PTR [ecx]
 14ba496:	lea    edi,[ebx+0x4a014]
 14ba49c:	mov    edx,DWORD PTR [edi]
 14ba49e:	mov    DWORD PTR [esp+0x8],edx
 14ba4a2:	mov    DWORD PTR [esp+0x4],ecx
 14ba4a6:	mov    DWORD PTR [esp],eax
 14ba4a9:	call   61e326  ; shared address: System.Collections.Generic.Dictionary`2<string, float>::ContainsKey | System.Collections.Generic.Dictionary`2<object, float>::ContainsKey
 14ba4ae:	mov    BYTE PTR [esi+0x4c],al
 14ba4b1:	mov    DWORD PTR [esp],esi
 14ba4b4:	mov    DWORD PTR [esp+0x4],0x0
 14ba4bc:	call   eb2617  ; ABH.GameDatas.Battle.SkillBattleDataBase::get_Model
 14ba4c1:	test   eax,eax
 14ba4c3:	je     14ba54f
 14ba4c9:	mov    DWORD PTR [esp],eax
 14ba4cc:	mov    DWORD PTR [esp+0x4],0x0
 14ba4d4:	call   6b143c  ; ABH.GameDatas.SkillGameData::get_SkillParameters
 14ba4d9:	test   eax,eax
 14ba4db:	je     14ba54f
 14ba4dd:	lea    ecx,[ebx+0x56df4]  ; literal "self"
 14ba4e3:	mov    ecx,DWORD PTR [ecx]
 14ba4e5:	mov    edx,DWORD PTR [edi]
 14ba4e7:	mov    DWORD PTR [esp+0x8],edx
 14ba4eb:	mov    DWORD PTR [esp+0x4],ecx
 14ba4ef:	mov    DWORD PTR [esp],eax
 14ba4f2:	call   61e326  ; shared address: System.Collections.Generic.Dictionary`2<string, float>::ContainsKey | System.Collections.Generic.Dictionary`2<object, float>::ContainsKey
 14ba4f7:	mov    BYTE PTR [esi+0x4d],al
 14ba4fa:	mov    DWORD PTR [esp],esi
 14ba4fd:	mov    DWORD PTR [esp+0x4],0x0
 14ba505:	call   eb2617  ; ABH.GameDatas.Battle.SkillBattleDataBase::get_Model
 14ba50a:	test   eax,eax
 14ba50c:	je     14ba54f
 14ba50e:	mov    DWORD PTR [esp],eax
 14ba511:	mov    DWORD PTR [esp+0x4],0x0
 14ba519:	call   6b143c  ; ABH.GameDatas.SkillGameData::get_SkillParameters
 14ba51e:	test   eax,eax
 14ba520:	je     14ba54f
 14ba522:	lea    ecx,[ebx+0x56df0]  ; literal "invoker"
 14ba528:	mov    ecx,DWORD PTR [ecx]
 14ba52a:	mov    edx,DWORD PTR [edi]
 14ba52c:	mov    DWORD PTR [esp+0x8],edx
 14ba530:	mov    DWORD PTR [esp+0x4],ecx
 14ba534:	mov    DWORD PTR [esp],eax
 14ba537:	call   61e326  ; shared address: System.Collections.Generic.Dictionary`2<string, float>::ContainsKey | System.Collections.Generic.Dictionary`2<object, float>::ContainsKey
 14ba53c:	test   al,al
 14ba53e:	je     14ba547
 14ba540:	mov    DWORD PTR [esi+0x50],0x3f800000
 14ba547:	lea    esp,[ebp-0xc]
 14ba54a:	pop    esi
 14ba54b:	pop    edi
 14ba54c:	pop    ebx
 14ba54d:	pop    ebp
 14ba54e:	ret
 14ba54f:	call   1fbc48
 14ba554:	call   14bbc4c