
C:\Users\Adria\Downloads\epic-rust-continuation\analysis\libil2cpp-x86.so:     file format elf32-i386


Disassembly of section .text:

014bc3d6:
 14bc3d6:	push   ebp
 14bc3d7:	mov    ebp,esp
 14bc3d9:	push   ebx
 14bc3da:	push   edi
 14bc3db:	push   esi
 14bc3dc:	and    esp,0xfffffff0
 14bc3df:	sub    esp,0x70
 14bc3e2:	call   14bc3e7
 14bc3e7:	pop    ebx
 14bc3e8:	add    ebx,0xa55b5d
 14bc3ee:	mov    DWORD PTR [esp+0x40],ebx
 14bc3f2:	mov    edi,DWORD PTR [ebp+0x8]
 14bc3f5:	mov    al,BYTE PTR [ebx+0x65a3c]
 14bc3fb:	test   al,al
 14bc3fd:	jne    14bc416
 14bc3ff:	lea    eax,[ebx-0x6582a8]
 14bc405:	mov    eax,DWORD PTR [eax]
 14bc407:	mov    DWORD PTR [esp],eax
 14bc40a:	call   1ca6e8
 14bc40f:	mov    BYTE PTR [ebx+0x65a3c],0x1
 14bc416:	mov    eax,DWORD PTR [edi+0x30]
 14bc419:	mov    DWORD PTR [edi+0x30],0xffffffff
 14bc420:	test   eax,eax
 14bc422:	jne    14bc51e
 14bc428:	lea    eax,[ebx+0x45ac0]
 14bc42e:	mov    eax,DWORD PTR [eax]
 14bc430:	mov    DWORD PTR [esp],eax
 14bc433:	call   20bfb2
 14bc438:	mov    DWORD PTR [esp+0x40],ebx
 14bc43c:	mov    esi,eax
 14bc43e:	mov    DWORD PTR [esp],esi
 14bc441:	mov    DWORD PTR [esp+0x4],0x0
 14bc449:	call   124632e  ; System.Object::.ctor
 14bc44e:	mov    DWORD PTR [edi+0x34],esi
 14bc451:	test   esi,esi
 14bc453:	je     14bd1b7
 14bc459:	mov    DWORD PTR [esi+0xc],edi
 14bc45c:	mov    eax,DWORD PTR [edi+0x34]
 14bc45f:	test   eax,eax
 14bc461:	je     14bd1b7
 14bc467:	mov    ecx,DWORD PTR [edi+0x8]
 14bc46a:	mov    DWORD PTR [eax+0x8],ecx
 14bc46d:	mov    eax,DWORD PTR [edi+0x24]
 14bc470:	test   eax,eax
 14bc472:	mov    ebx,DWORD PTR [esp+0x40]
 14bc476:	je     14bd1bb
 14bc47c:	mov    DWORD PTR [esp],eax
 14bc47f:	mov    DWORD PTR [esp+0x4],0x0
 14bc487:	call   eb2617  ; ABH.GameDatas.Battle.SkillBattleDataBase::get_Model
 14bc48c:	test   eax,eax
 14bc48e:	je     14bd1bb
 14bc494:	mov    DWORD PTR [esp],eax
 14bc497:	mov    DWORD PTR [esp+0x4],0x0
 14bc49f:	call   6b0fbb  ; ABH.GameDatas.SkillGameData::get_Balancing
 14bc4a4:	test   eax,eax
 14bc4a6:	je     14bd1bb
 14bc4ac:	mov    DWORD PTR [esp],eax
 14bc4af:	mov    DWORD PTR [esp+0x4],0x0
 14bc4b7:	call   17030c1  ; ABH.Shared.BalancingData.SkillBalancingData::get_NameId
 14bc4bc:	mov    ecx,DWORD PTR [edi+0x34]
 14bc4bf:	test   ecx,ecx
 14bc4c1:	je     14bd1bb
 14bc4c7:	mov    DWORD PTR [esp+0x3c],eax
 14bc4cb:	mov    edx,DWORD PTR [ecx+0x8]
 14bc4ce:	test   edx,edx
 14bc4d0:	je     14bd1bb
 14bc4d6:	lea    eax,[ebx+0x45874]
 14bc4dc:	mov    DWORD PTR [esp+0x44],eax
 14bc4e0:	mov    eax,DWORD PTR [eax]
 14bc4e2:	mov    ecx,DWORD PTR [edx]
 14bc4e4:	mov    DWORD PTR [esp+0x38],edx
 14bc4e8:	movzx  edx,WORD PTR [ecx+0xaa]
 14bc4ef:	test   edx,edx
 14bc4f1:	je     14bc502
 14bc4f3:	mov    esi,DWORD PTR [ecx+0x4c]
 14bc4f6:	xor    edi,edi
 14bc4f8:	cmp    DWORD PTR [esi+edi*8],eax
 14bc4fb:	je     14bc52f
 14bc4fd:	inc    edi
 14bc4fe:	cmp    edi,edx
 14bc500:	jb     14bc4f8
 14bc502:	mov    DWORD PTR [esp+0x4],eax
 14bc506:	mov    esi,DWORD PTR [esp+0x38]
 14bc50a:	mov    DWORD PTR [esp],esi
 14bc50d:	mov    DWORD PTR [esp+0x8],0xb
 14bc515:	call   1c1964
 14bc51a:	mov    ecx,eax
 14bc51c:	jmp    14bc53e
 14bc51e:	cmp    eax,0x1
 14bc521:	jne    14bd1aa
 14bc527:	lea    ecx,[edi+0x24]
 14bc52a:	jmp    14bc961
 14bc52f:	mov    eax,DWORD PTR [esi+edi*8+0x4]
 14bc533:	lea    ecx,[ecx+eax*8+0x10c]
 14bc53a:	mov    esi,DWORD PTR [esp+0x38]
 14bc53e:	mov    eax,DWORD PTR [ecx+0x4]
 14bc541:	mov    DWORD PTR [esp+0x4],eax
 14bc545:	mov    DWORD PTR [esp],esi
 14bc548:	call   DWORD PTR [ecx]
 14bc54a:	mov    edi,eax
 14bc54c:	lea    eax,[ebx+0x430e4]
 14bc552:	mov    eax,DWORD PTR [eax]
 14bc554:	test   BYTE PTR [eax+0xb2],0x1
 14bc55b:	mov    esi,DWORD PTR [ebp+0x8]
 14bc55e:	je     14bc56e
 14bc560:	cmp    DWORD PTR [eax+0x60],0x0
 14bc564:	jne    14bc56e
 14bc566:	mov    DWORD PTR [esp],eax
 14bc569:	call   1db0b8
 14bc56e:	lea    eax,[ebx+0x56b98]  ; literal "Trigger support skill: "
 14bc574:	mov    eax,DWORD PTR [eax]
 14bc576:	lea    ecx,[ebx+0x56b9c]  ; literal "; Target: "
 14bc57c:	mov    ecx,DWORD PTR [ecx]
 14bc57e:	mov    DWORD PTR [esp+0x10],edi
 14bc582:	mov    DWORD PTR [esp+0xc],ecx
 14bc586:	mov    ecx,DWORD PTR [esp+0x3c]
 14bc58a:	mov    DWORD PTR [esp+0x8],ecx
 14bc58e:	mov    DWORD PTR [esp+0x4],eax
 14bc592:	mov    DWORD PTR [esp+0x14],0x0
 14bc59a:	mov    DWORD PTR [esp],0x0
 14bc5a1:	call   cc1627  ; System.String::Concat
 14bc5a6:	mov    DWORD PTR [esp+0x4],eax
 14bc5aa:	mov    DWORD PTR [esp+0x8],0x0
 14bc5b2:	mov    DWORD PTR [esp],0x0
 14bc5b9:	call   1068c69  ; DebugLog::Log
 14bc5be:	mov    eax,DWORD PTR [esi+0x24]
 14bc5c1:	test   eax,eax
 14bc5c3:	je     14bd1bb
 14bc5c9:	mov    ecx,DWORD PTR [esi+0xc]
 14bc5cc:	mov    DWORD PTR [eax+0x30],ecx
 14bc5cf:	mov    eax,DWORD PTR [esi+0x34]
 14bc5d2:	test   eax,eax
 14bc5d4:	je     14bd1bb
 14bc5da:	mov    ecx,DWORD PTR [esi+0x24]
 14bc5dd:	test   ecx,ecx
 14bc5df:	je     14bd1bb
 14bc5e5:	lea    edx,[esi+0x24]
 14bc5e8:	mov    DWORD PTR [esp+0x3c],edx
 14bc5ec:	mov    eax,DWORD PTR [eax+0x8]
 14bc5ef:	mov    DWORD PTR [ecx+0x18],eax
 14bc5f2:	mov    edi,DWORD PTR [edx]
 14bc5f4:	test   edi,edi
 14bc5f6:	je     14bd1bb
 14bc5fc:	cmp    BYTE PTR [edi+0x48],0x0
 14bc600:	je     14bc713
 14bc606:	lea    eax,[ebx+0x45890]
 14bc60c:	mov    eax,DWORD PTR [eax]
 14bc60e:	mov    DWORD PTR [esp],eax
 14bc611:	call   20bfb2
 14bc616:	mov    DWORD PTR [esp+0x40],ebx
 14bc61a:	mov    esi,eax
 14bc61c:	lea    eax,[ebx+0x4a074]
 14bc622:	mov    eax,DWORD PTR [eax]
 14bc624:	mov    DWORD PTR [esp+0x4],eax
 14bc628:	mov    DWORD PTR [esp],esi
 14bc62b:	call   4c15d9  ; shared address: System.Collections.Generic.List`1<object>::.ctor | System.Collections.Generic.List`1<string>::.ctor | System.Collections.Generic.List`1<System.Configuration.ConfigurationProperty>::.ctor | +191 other aliases
 14bc630:	mov    DWORD PTR [edi+0x34],esi
 14bc633:	mov    eax,DWORD PTR [esp+0x3c]
 14bc637:	mov    eax,DWORD PTR [eax]
 14bc639:	test   eax,eax
 14bc63b:	je     14bd1b7
 14bc641:	mov    edx,DWORD PTR [ebp+0x8]
 14bc644:	mov    ecx,DWORD PTR [edx+0x10]
 14bc647:	test   ecx,ecx
 14bc649:	je     14bd1b7
 14bc64f:	mov    eax,DWORD PTR [eax+0x34]
 14bc652:	mov    DWORD PTR [esp+0x38],eax
 14bc656:	mov    eax,DWORD PTR [ecx+0x58]
 14bc659:	mov    DWORD PTR [esp+0x34],eax
 14bc65d:	mov    eax,DWORD PTR [edx+0x34]
 14bc660:	mov    DWORD PTR [esp+0x30],eax
 14bc664:	mov    ebx,DWORD PTR [esp+0x40]
 14bc668:	lea    eax,[ebx+0x4a538]
 14bc66e:	mov    edi,DWORD PTR [eax]
 14bc670:	lea    eax,[ebx+0x4588c]
 14bc676:	mov    eax,DWORD PTR [eax]
 14bc678:	mov    DWORD PTR [esp],eax
 14bc67b:	call   20bfb2
 14bc680:	mov    esi,eax
 14bc682:	mov    DWORD PTR [esp+0x68],edi
 14bc686:	lea    eax,[ebx+0x4a054]
 14bc68c:	mov    eax,DWORD PTR [eax]
 14bc68e:	mov    DWORD PTR [esp+0xc],eax
 14bc692:	mov    eax,DWORD PTR [esp+0x68]
 14bc696:	mov    DWORD PTR [esp+0x8],eax
 14bc69a:	mov    eax,DWORD PTR [esp+0x30]
 14bc69e:	mov    DWORD PTR [esp+0x4],eax
 14bc6a2:	mov    DWORD PTR [esp],esi
 14bc6a5:	call   159e10c  ; shared address: System.Func`2<System.Reflection.MemberInfo, bool>::.ctor | System.Func`2<System.Reflection.ConstructorInfo, bool>::.ctor | System.Func`2<System.Reflection.FieldInfo, bool>::.ctor | +68 other aliases
 14bc6aa:	lea    eax,[ebx+0x4a058]
 14bc6b0:	mov    eax,DWORD PTR [eax]
 14bc6b2:	mov    DWORD PTR [esp+0xc],eax
 14bc6b6:	mov    DWORD PTR [esp+0x8],esi
 14bc6ba:	mov    eax,DWORD PTR [esp+0x34]
 14bc6be:	mov    DWORD PTR [esp+0x4],eax
 14bc6c2:	mov    DWORD PTR [esp],0x0
 14bc6c9:	call   9c0237  ; shared address: System.Linq.Enumerable::Where | System.Linq.Enumerable::Where | System.Linq.Enumerable::Where | +38 other aliases
 14bc6ce:	lea    ecx,[ebx+0x4a080]
 14bc6d4:	mov    ecx,DWORD PTR [ecx]
 14bc6d6:	mov    DWORD PTR [esp+0x8],ecx
 14bc6da:	mov    DWORD PTR [esp+0x4],eax
 14bc6de:	mov    DWORD PTR [esp],0x0
 14bc6e5:	call   9c7738  ; shared address: System.Linq.Enumerable::ToList | System.Linq.Enumerable::ToList | System.Linq.Enumerable::ToList | +48 other aliases
 14bc6ea:	mov    edx,DWORD PTR [esp+0x38]
 14bc6ee:	test   edx,edx
 14bc6f0:	je     14bd1bb
 14bc6f6:	lea    ecx,[ebx+0x4a084]
 14bc6fc:	mov    ecx,DWORD PTR [ecx]
 14bc6fe:	mov    DWORD PTR [esp+0x8],ecx
 14bc702:	mov    DWORD PTR [esp+0x4],eax
 14bc706:	mov    DWORD PTR [esp],edx
 14bc709:	call   4c29d3  ; shared address: System.Collections.Generic.List`1<object>::AddRange | System.Collections.Generic.List`1<System.Runtime.Serialization.DataMemberInfo>::AddRange | System.Collections.Generic.List`1<System.Reflection.MemberInfo>::AddRange | +15 other aliases
 14bc70e:	jmp    14bc7ca
 14bc713:	mov    al,BYTE PTR [edi+0x49]
 14bc716:	mov    BYTE PTR [esp+0x38],al
 14bc71a:	lea    eax,[ebx+0x45890]
 14bc720:	mov    eax,DWORD PTR [eax]
 14bc722:	mov    DWORD PTR [esp],eax
 14bc725:	call   20bfb2
 14bc72a:	mov    DWORD PTR [esp+0x40],ebx
 14bc72e:	mov    esi,eax
 14bc730:	lea    eax,[ebx+0x4a074]
 14bc736:	mov    eax,DWORD PTR [eax]
 14bc738:	mov    DWORD PTR [esp+0x4],eax
 14bc73c:	mov    DWORD PTR [esp],esi
 14bc73f:	call   4c15d9  ; shared address: System.Collections.Generic.List`1<object>::.ctor | System.Collections.Generic.List`1<string>::.ctor | System.Collections.Generic.List`1<System.Configuration.ConfigurationProperty>::.ctor | +191 other aliases
 14bc744:	cmp    BYTE PTR [esp+0x38],0x0
 14bc749:	je     14bc792
 14bc74b:	test   esi,esi
 14bc74d:	je     14bd1b7
 14bc753:	mov    eax,DWORD PTR [ebp+0x8]
 14bc756:	mov    eax,DWORD PTR [eax+0xc]
 14bc759:	mov    ebx,DWORD PTR [esp+0x40]
 14bc75d:	lea    ecx,[ebx+0x4a078]
 14bc763:	mov    ecx,DWORD PTR [ecx]
 14bc765:	mov    DWORD PTR [esp+0x8],ecx
 14bc769:	mov    DWORD PTR [esp+0x4],eax
 14bc76d:	mov    DWORD PTR [esp],esi
 14bc770:	call   4c23b4  ; shared address: System.Collections.Generic.List`1<object>::Add | System.Collections.Generic.List`1<string>::Add | System.Collections.Generic.List`1<System.Configuration.ConfigurationProperty>::Add | +157 other aliases
 14bc775:	mov    DWORD PTR [edi+0x34],esi
 14bc778:	mov    esi,DWORD PTR [ebp+0x8]
 14bc77b:	mov    eax,DWORD PTR [esi+0x24]
 14bc77e:	test   eax,eax
 14bc780:	je     14bd1b7
 14bc786:	mov    ecx,DWORD PTR [esi+0xc]
 14bc789:	mov    DWORD PTR [eax+0x18],ecx
 14bc78c:	mov    ebx,DWORD PTR [esp+0x40]
 14bc790:	jmp    14bc7cd
 14bc792:	mov    eax,DWORD PTR [ebp+0x8]
 14bc795:	mov    eax,DWORD PTR [eax+0x34]
 14bc798:	test   eax,eax
 14bc79a:	je     14bd1b7
 14bc7a0:	test   esi,esi
 14bc7a2:	je     14bd1b7
 14bc7a8:	mov    eax,DWORD PTR [eax+0x8]
 14bc7ab:	mov    ebx,DWORD PTR [esp+0x40]
 14bc7af:	lea    ecx,[ebx+0x4a078]
 14bc7b5:	mov    ecx,DWORD PTR [ecx]
 14bc7b7:	mov    DWORD PTR [esp+0x8],ecx
 14bc7bb:	mov    DWORD PTR [esp+0x4],eax
 14bc7bf:	mov    DWORD PTR [esp],esi
 14bc7c2:	call   4c23b4  ; shared address: System.Collections.Generic.List`1<object>::Add | System.Collections.Generic.List`1<string>::Add | System.Collections.Generic.List`1<System.Configuration.ConfigurationProperty>::Add | +157 other aliases
 14bc7c7:	mov    DWORD PTR [edi+0x34],esi
 14bc7ca:	mov    esi,DWORD PTR [ebp+0x8]
 14bc7cd:	mov    eax,DWORD PTR [esi+0x24]
 14bc7d0:	test   eax,eax
 14bc7d2:	je     14bd1bb
 14bc7d8:	mov    ecx,DWORD PTR [esi+0x34]
 14bc7db:	test   ecx,ecx
 14bc7dd:	je     14bd1bb
 14bc7e3:	mov    edx,DWORD PTR [esi+0xc]
 14bc7e6:	mov    esi,DWORD PTR [esi+0x10]
 14bc7e9:	mov    edi,DWORD PTR [eax+0x34]
 14bc7ec:	mov    ecx,DWORD PTR [ecx+0x8]
 14bc7ef:	mov    DWORD PTR [esp+0x10],ecx
 14bc7f3:	mov    DWORD PTR [esp+0xc],edi
 14bc7f7:	mov    DWORD PTR [esp+0x8],edx
 14bc7fb:	mov    DWORD PTR [esp+0x4],esi
 14bc7ff:	mov    DWORD PTR [esp],eax
 14bc802:	mov    DWORD PTR [esp+0x14],0x0
 14bc80a:	call   eba86c  ; ABH.GameDatas.Battle.SkillBattleDataBase::EvaluateCharge
 14bc80f:	mov    esi,DWORD PTR [esp+0x3c]
 14bc813:	mov    ecx,DWORD PTR [esi]
 14bc815:	test   al,al
 14bc817:	je     14bc871
 14bc819:	test   ecx,ecx
 14bc81b:	je     14bd1b7
 14bc821:	mov    esi,DWORD PTR [ecx+0x30]
 14bc824:	test   esi,esi
 14bc826:	je     14bd1b7
 14bc82c:	mov    eax,DWORD PTR [esp+0x44]
 14bc830:	mov    eax,DWORD PTR [eax]
 14bc832:	mov    ebx,DWORD PTR [esi]
 14bc834:	movzx  edx,WORD PTR [ebx+0xaa]
 14bc83b:	test   edx,edx
 14bc83d:	je     14bc852
 14bc83f:	mov    edi,DWORD PTR [ebx+0x4c]
 14bc842:	xor    ecx,ecx
 14bc844:	cmp    DWORD PTR [edi+ecx*8],eax
 14bc847:	je     14bc8f7
 14bc84d:	inc    ecx
 14bc84e:	cmp    ecx,edx
 14bc850:	jb     14bc844
 14bc852:	mov    DWORD PTR [esp+0x4],eax
 14bc856:	mov    DWORD PTR [esp],esi
 14bc859:	mov    DWORD PTR [esp+0x8],0x11
 14bc861:	mov    ebx,DWORD PTR [esp+0x40]
 14bc865:	call   1c1964
 14bc86a:	mov    ecx,eax
 14bc86c:	jmp    14bc906
 14bc871:	test   ecx,ecx
 14bc873:	je     14bd1bb
 14bc879:	mov    eax,DWORD PTR [ecx+0xc]
 14bc87c:	mov    DWORD PTR [esp+0x8],eax
 14bc880:	mov    DWORD PTR [esp],ecx
 14bc883:	mov    DWORD PTR [esp+0x10],0x0
 14bc88b:	mov    DWORD PTR [esp+0xc],0x0
 14bc893:	mov    DWORD PTR [esp+0x4],0x0
 14bc89b:	mov    DWORD PTR [esp+0x40],ebx
 14bc89f:	call   eb2a30  ; ABH.GameDatas.Battle.SkillBattleDataBase::SpawnVisualEffects
 14bc8a4:	mov    eax,DWORD PTR [esi]
 14bc8a6:	test   eax,eax
 14bc8a8:	je     14bd1b7
 14bc8ae:	mov    esi,DWORD PTR [eax+0x30]
 14bc8b1:	test   esi,esi
 14bc8b3:	je     14bd1b7
 14bc8b9:	mov    eax,DWORD PTR [esp+0x44]
 14bc8bd:	mov    eax,DWORD PTR [eax]
 14bc8bf:	mov    ebx,DWORD PTR [esi]
 14bc8c1:	movzx  edx,WORD PTR [ebx+0xaa]
 14bc8c8:	test   edx,edx
 14bc8ca:	je     14bc8db
 14bc8cc:	mov    edi,DWORD PTR [ebx+0x4c]
 14bc8cf:	xor    ecx,ecx
 14bc8d1:	cmp    DWORD PTR [edi+ecx*8],eax
 14bc8d4:	je     14bc937
 14bc8d6:	inc    ecx
 14bc8d7:	cmp    ecx,edx
 14bc8d9:	jb     14bc8d1
 14bc8db:	mov    DWORD PTR [esp+0x4],eax
 14bc8df:	mov    DWORD PTR [esp],esi
 14bc8e2:	mov    DWORD PTR [esp+0x8],0x58
 14bc8ea:	mov    ebx,DWORD PTR [esp+0x40]
 14bc8ee:	call   1c1964
 14bc8f3:	mov    ecx,eax
 14bc8f5:	jmp    14bc946
 14bc8f7:	mov    eax,DWORD PTR [edi+ecx*8+0x4]
 14bc8fb:	lea    ecx,[ebx+eax*8+0x13c]
 14bc902:	mov    ebx,DWORD PTR [esp+0x40]
 14bc906:	mov    eax,DWORD PTR [ecx+0x4]
 14bc909:	mov    DWORD PTR [esp+0x4],eax
 14bc90d:	mov    DWORD PTR [esp],esi
 14bc910:	call   DWORD PTR [ecx]
 14bc912:	test   eax,eax
 14bc914:	je     14bd1bb
 14bc91a:	mov    DWORD PTR [esp],eax
 14bc91d:	mov    DWORD PTR [esp+0x8],0x0
 14bc925:	mov    DWORD PTR [esp+0x4],0x0
 14bc92d:	call   8d196a  ; CharacterControllerBattleGroundBase::set_targetSheltered
 14bc932:	jmp    14bd1aa
 14bc937:	mov    eax,DWORD PTR [edi+ecx*8+0x4]
 14bc93b:	lea    ecx,[ebx+eax*8+0x374]
 14bc942:	mov    ebx,DWORD PTR [esp+0x40]
 14bc946:	mov    eax,DWORD PTR [ecx+0x4]
 14bc949:	mov    DWORD PTR [esp+0x4],eax
 14bc94d:	mov    DWORD PTR [esp],esi
 14bc950:	call   DWORD PTR [ecx]
 14bc952:	test   al,al
 14bc954:	mov    edi,DWORD PTR [ebp+0x8]
 14bc957:	mov    ecx,DWORD PTR [esp+0x3c]
 14bc95b:	je     14bcff2
 14bc961:	mov    eax,DWORD PTR [ecx]
 14bc963:	test   eax,eax
 14bc965:	je     14bd1bb
 14bc96b:	mov    DWORD PTR [esp+0x3c],ecx
 14bc96f:	mov    eax,DWORD PTR [eax+0x34]
 14bc972:	test   eax,eax
 14bc974:	je     14bd1bb
 14bc97a:	lea    ecx,[ebx+0x4a228]
 14bc980:	mov    ecx,DWORD PTR [ecx]
 14bc982:	mov    DWORD PTR [esp+0x8],ecx
 14bc986:	mov    DWORD PTR [esp+0x4],eax
 14bc98a:	lea    eax,[esp+0x58]
 14bc98e:	mov    DWORD PTR [esp],eax
 14bc991:	call   4c350f  ; shared address: System.Collections.Generic.List`1<object>::GetEnumerator | System.Collections.Generic.List`1<System.Configuration.ConfigurationProperty>::GetEnumerator | System.Collections.Generic.List`1<System.Net.Cookie>::GetEnumerator | +129 other aliases
 14bc996:	sub    esp,0x4
 14bc999:	lea    eax,[edi+0x14]
 14bc99c:	mov    DWORD PTR [esp+0x38],eax
 14bc9a0:	movsd  xmm0,QWORD PTR [esp+0x58]
 14bc9a6:	movsd  xmm1,QWORD PTR [esp+0x60]
 14bc9ac:	movsd  QWORD PTR [edi+0x1c],xmm1
 14bc9b1:	movsd  QWORD PTR [edi+0x14],xmm0
 14bc9b6:	lea    eax,[ebx+0x4a230]
 14bc9bc:	mov    DWORD PTR [esp+0x34],eax
 14bc9c0:	movss  xmm0,DWORD PTR [ebx-0x64fc2c]
 14bc9c8:	movss  DWORD PTR [esp+0x28],xmm0
 14bc9ce:	mov    eax,DWORD PTR [esp+0x34]
 14bc9d2:	mov    eax,DWORD PTR [eax]
 14bc9d4:	mov    DWORD PTR [esp+0x4],eax
 14bc9d8:	mov    eax,DWORD PTR [esp+0x38]
 14bc9dc:	mov    DWORD PTR [esp],eax
 14bc9df:	call   447e4e
 14bc9e4:	test   al,al
 14bc9e6:	je     14bd0bc
 14bc9ec:	lea    eax,[ebx+0x4a22c]
 14bc9f2:	mov    eax,DWORD PTR [eax]
 14bc9f4:	mov    DWORD PTR [esp+0x4],eax
 14bc9f8:	mov    eax,DWORD PTR [esp+0x38]
 14bc9fc:	mov    DWORD PTR [esp],eax
 14bc9ff:	call   447f1e
 14bca04:	mov    DWORD PTR [esp+0x44],eax
 14bca08:	mov    eax,DWORD PTR [esp+0x3c]
 14bca0c:	mov    ecx,DWORD PTR [eax]
 14bca0e:	test   ecx,ecx
 14bca10:	je     14bd0c9
 14bca16:	movss  xmm0,DWORD PTR [ecx+0x3c]
 14bca1b:	xorps  xmm1,xmm1
 14bca1e:	ucomiss xmm0,xmm1
 14bca21:	jne    14bca25
 14bca23:	jnp    14bc9ce
 14bca25:	cmp    BYTE PTR [ecx+0x4b],0x0
 14bca29:	je     14bca74
 14bca2b:	mov    edi,DWORD PTR [ecx+0x30]
 14bca2e:	test   edi,edi
 14bca30:	je     14bd105
 14bca36:	lea    eax,[ebx+0x45874]
 14bca3c:	mov    eax,DWORD PTR [eax]
 14bca3e:	mov    ebx,DWORD PTR [edi]
 14bca40:	movzx  edx,WORD PTR [ebx+0xaa]
 14bca47:	test   edx,edx
 14bca49:	je     14bca5a
 14bca4b:	mov    esi,DWORD PTR [ebx+0x4c]
 14bca4e:	xor    ecx,ecx
 14bca50:	cmp    DWORD PTR [esi+ecx*8],eax
 14bca53:	je     14bcabe
 14bca55:	inc    ecx
 14bca56:	cmp    ecx,edx
 14bca58:	jb     14bca50
 14bca5a:	mov    DWORD PTR [esp+0x4],eax
 14bca5e:	mov    DWORD PTR [esp],edi
 14bca61:	mov    DWORD PTR [esp+0x8],0x19
 14bca69:	mov    ebx,DWORD PTR [esp+0x40]
 14bca6d:	call   1c1964
 14bca72:	jmp    14bcacd
 14bca74:	mov    ecx,DWORD PTR [esp+0x44]
 14bca78:	test   ecx,ecx
 14bca7a:	je     14bd119
 14bca80:	lea    eax,[ebx+0x45874]
 14bca86:	mov    eax,DWORD PTR [eax]
 14bca88:	mov    ecx,DWORD PTR [ecx]
 14bca8a:	movzx  edx,WORD PTR [ecx+0xaa]
 14bca91:	test   edx,edx
 14bca93:	je     14bcaa4
 14bca95:	mov    esi,DWORD PTR [ecx+0x4c]
 14bca98:	xor    edi,edi
 14bca9a:	cmp    DWORD PTR [esi+edi*8],eax
 14bca9d:	je     14bcae7
 14bca9f:	inc    edi
 14bcaa0:	cmp    edi,edx
 14bcaa2:	jb     14bca9a
 14bcaa4:	mov    DWORD PTR [esp+0x4],eax
 14bcaa8:	mov    eax,DWORD PTR [esp+0x44]
 14bcaac:	mov    DWORD PTR [esp],eax
 14bcaaf:	mov    DWORD PTR [esp+0x8],0x19
 14bcab7:	call   1c1964
 14bcabc:	jmp    14bcaf2
 14bcabe:	mov    eax,DWORD PTR [esi+ecx*8+0x4]
 14bcac2:	lea    eax,[ebx+eax*8+0x17c]
 14bcac9:	mov    ebx,DWORD PTR [esp+0x40]
 14bcacd:	mov    ecx,DWORD PTR [eax]
 14bcacf:	mov    eax,DWORD PTR [eax+0x4]
 14bcad2:	mov    DWORD PTR [esp+0x4],eax
 14bcad6:	mov    DWORD PTR [esp],edi
 14bcad9:	call   ecx
 14bcadb:	fstp   DWORD PTR [esp+0x54]
 14bcadf:	movss  xmm0,DWORD PTR [esp+0x54]
 14bcae5:	jmp    14bcb0e
 14bcae7:	mov    eax,DWORD PTR [esi+edi*8+0x4]
 14bcaeb:	lea    eax,[ecx+eax*8+0x17c]
 14bcaf2:	mov    ecx,DWORD PTR [eax]
 14bcaf4:	mov    eax,DWORD PTR [eax+0x4]
 14bcaf7:	mov    DWORD PTR [esp+0x4],eax
 14bcafb:	mov    eax,DWORD PTR [esp+0x44]
 14bcaff:	mov    DWORD PTR [esp],eax
 14bcb02:	call   ecx
 14bcb04:	fstp   DWORD PTR [esp+0x50]
 14bcb08:	movss  xmm0,DWORD PTR [esp+0x50]
 14bcb0e:	mov    ecx,DWORD PTR [esp+0x3c]
 14bcb12:	mov    eax,DWORD PTR [ecx]
 14bcb14:	test   eax,eax
 14bcb16:	je     14bd0d3
 14bcb1c:	movss  DWORD PTR [esp+0x30],xmm0
 14bcb22:	mov    esi,ecx
 14bcb24:	mov    ecx,DWORD PTR [eax+0xc]
 14bcb27:	mov    DWORD PTR [esp+0x8],ecx
 14bcb2b:	mov    DWORD PTR [esp],eax
 14bcb2e:	mov    DWORD PTR [esp+0x10],0x0
 14bcb36:	mov    DWORD PTR [esp+0xc],0x0
 14bcb3e:	mov    DWORD PTR [esp+0x4],0x3
 14bcb46:	call   eb2a30  ; ABH.GameDatas.Battle.SkillBattleDataBase::SpawnVisualEffects
 14bcb4b:	mov    ecx,DWORD PTR [esi]
 14bcb4d:	test   ecx,ecx
 14bcb4f:	movss  xmm0,DWORD PTR [esp+0x30]
 14bcb55:	je     14bd0dd
 14bcb5b:	mov    edx,DWORD PTR [esp+0x44]
 14bcb5f:	test   edx,edx
 14bcb61:	je     14bd0e7
 14bcb67:	lea    eax,[ebx+0x45874]
 14bcb6d:	mov    DWORD PTR [esp+0x2c],eax
 14bcb71:	mov    eax,DWORD PTR [eax]
 14bcb73:	mulss  xmm0,DWORD PTR [ecx+0x3c]
 14bcb78:	mov    ecx,DWORD PTR [edx]
 14bcb7a:	movzx  edx,WORD PTR [ecx+0xaa]
 14bcb81:	test   edx,edx
 14bcb83:	je     14bcb94
 14bcb85:	mov    esi,DWORD PTR [ecx+0x4c]
 14bcb88:	xor    edi,edi
 14bcb8a:	cmp    DWORD PTR [esi+edi*8],eax
 14bcb8d:	je     14bcbbd
 14bcb8f:	inc    edi
 14bcb90:	cmp    edi,edx
 14bcb92:	jb     14bcb8a
 14bcb94:	movss  DWORD PTR [esp+0x30],xmm0
 14bcb9a:	mov    DWORD PTR [esp+0x4],eax
 14bcb9e:	mov    eax,DWORD PTR [esp+0x44]
 14bcba2:	mov    DWORD PTR [esp],eax
 14bcba5:	mov    DWORD PTR [esp+0x8],0x70
 14bcbad:	call   1c1964
 14bcbb2:	mov    esi,DWORD PTR [ebp+0x8]
 14bcbb5:	movss  xmm0,DWORD PTR [esp+0x30]
 14bcbbb:	jmp    14bcbcb
 14bcbbd:	mov    eax,DWORD PTR [esi+edi*8+0x4]
 14bcbc1:	lea    eax,[ecx+eax*8+0x434]
 14bcbc8:	mov    esi,DWORD PTR [ebp+0x8]
 14bcbcb:	divss  xmm0,DWORD PTR [esp+0x28]
 14bcbd1:	mov    ecx,DWORD PTR [eax]
 14bcbd3:	mov    eax,DWORD PTR [eax+0x4]
 14bcbd6:	mov    DWORD PTR [esp+0xc],eax
 14bcbda:	mov    eax,DWORD PTR [esp+0x44]
 14bcbde:	mov    DWORD PTR [esp+0x8],eax
 14bcbe2:	movss  DWORD PTR [esp+0x4],xmm0
 14bcbe8:	mov    DWORD PTR [esp],eax
 14bcbeb:	call   ecx
 14bcbed:	mov    DWORD PTR [esp+0x4],0x0
 14bcbf5:	mov    DWORD PTR [esp],0x0
 14bcbfc:	call   109314e  ; DIContainerLogic::GetBattleService
 14bcc01:	test   eax,eax
 14bcc03:	je     14bd0f1
 14bcc09:	mov    ecx,DWORD PTR [esi+0xc]
 14bcc0c:	mov    edx,DWORD PTR [esi+0x10]
 14bcc0f:	mov    DWORD PTR [esp+0x20],ecx
 14bcc13:	mov    DWORD PTR [esp+0x8],edx
 14bcc17:	mov    ecx,DWORD PTR [esp+0x44]
 14bcc1b:	mov    DWORD PTR [esp+0x4],ecx
 14bcc1f:	mov    DWORD PTR [esp],eax
 14bcc22:	mov    DWORD PTR [esp+0x24],0x0
 14bcc2a:	mov    DWORD PTR [esp+0x1c],0x1
 14bcc32:	mov    DWORD PTR [esp+0x18],0x1
 14bcc3a:	mov    DWORD PTR [esp+0x14],0x1
 14bcc42:	mov    DWORD PTR [esp+0x10],0x1
 14bcc4a:	mov    DWORD PTR [esp+0xc],0x1
 14bcc52:	call   50a1af  ; ABH.Services.Logic.BattleService::HealCurrentTurn
 14bcc57:	mov    eax,DWORD PTR [esp+0x44]
 14bcc5b:	cmp    eax,DWORD PTR [esi+0xc]
 14bcc5e:	je     14bccd7
 14bcc60:	mov    eax,DWORD PTR [esp+0x2c]
 14bcc64:	mov    eax,DWORD PTR [eax]
 14bcc66:	mov    ecx,DWORD PTR [esp+0x44]
 14bcc6a:	mov    ecx,DWORD PTR [ecx]
 14bcc6c:	movzx  edx,WORD PTR [ecx+0xaa]
 14bcc73:	test   edx,edx
 14bcc75:	je     14bcc86
 14bcc77:	mov    esi,DWORD PTR [ecx+0x4c]
 14bcc7a:	xor    edi,edi
 14bcc7c:	cmp    DWORD PTR [esi+edi*8],eax
 14bcc7f:	je     14bcca0
 14bcc81:	inc    edi
 14bcc82:	cmp    edi,edx
 14bcc84:	jb     14bcc7c
 14bcc86:	mov    DWORD PTR [esp+0x4],eax
 14bcc8a:	mov    eax,DWORD PTR [esp+0x44]
 14bcc8e:	mov    DWORD PTR [esp],eax
 14bcc91:	mov    DWORD PTR [esp+0x8],0x11
 14bcc99:	call   1c1964
 14bcc9e:	jmp    14bccab
 14bcca0:	mov    eax,DWORD PTR [esi+edi*8+0x4]
 14bcca4:	lea    eax,[ecx+eax*8+0x13c]
 14bccab:	mov    ecx,DWORD PTR [eax]
 14bccad:	mov    eax,DWORD PTR [eax+0x4]
 14bccb0:	mov    DWORD PTR [esp+0x4],eax
 14bccb4:	mov    eax,DWORD PTR [esp+0x44]
 14bccb8:	mov    DWORD PTR [esp],eax
 14bccbb:	call   ecx
 14bccbd:	test   eax,eax
 14bccbf:	je     14bd10f
 14bccc5:	mov    DWORD PTR [esp],eax
 14bccc8:	mov    DWORD PTR [esp+0x4],0x0
 14bccd0:	call   8de7cd  ; CharacterControllerBattleGroundBase::PlayCheerCharacter
 14bccd5:	fstp   st(0)
 14bccd7:	mov    eax,DWORD PTR [esp+0x3c]
 14bccdb:	mov    eax,DWORD PTR [eax]
 14bccdd:	test   eax,eax
 14bccdf:	je     14bd0fb
 14bcce5:	cmp    BYTE PTR [eax+0x4a],0x0
 14bcce9:	je     14bc9ce
 14bccef:	mov    eax,DWORD PTR [esp+0x2c]
 14bccf3:	mov    eax,DWORD PTR [eax]
 14bccf5:	mov    ecx,DWORD PTR [esp+0x44]
 14bccf9:	mov    ecx,DWORD PTR [ecx]
 14bccfb:	movzx  edx,WORD PTR [ecx+0xaa]
 14bcd02:	test   edx,edx
 14bcd04:	je     14bcd15
 14bcd06:	mov    esi,DWORD PTR [ecx+0x4c]
 14bcd09:	xor    edi,edi
 14bcd0b:	cmp    DWORD PTR [esi+edi*8],eax
 14bcd0e:	je     14bcd2f
 14bcd10:	inc    edi
 14bcd11:	cmp    edi,edx
 14bcd13:	jb     14bcd0b
 14bcd15:	mov    DWORD PTR [esp+0x4],eax
 14bcd19:	mov    eax,DWORD PTR [esp+0x44]
 14bcd1d:	mov    DWORD PTR [esp],eax
 14bcd20:	mov    DWORD PTR [esp+0x8],0x58
 14bcd28:	call   1c1964
 14bcd2d:	jmp    14bcd3a
 14bcd2f:	mov    eax,DWORD PTR [esi+edi*8+0x4]
 14bcd33:	lea    eax,[ecx+eax*8+0x374]
 14bcd3a:	mov    ecx,DWORD PTR [eax]
 14bcd3c:	mov    eax,DWORD PTR [eax+0x4]
 14bcd3f:	mov    DWORD PTR [esp+0x4],eax
 14bcd43:	mov    eax,DWORD PTR [esp+0x44]
 14bcd47:	mov    DWORD PTR [esp],eax
 14bcd4a:	call   ecx
 14bcd4c:	test   al,al
 14bcd4e:	je     14bc9ce
 14bcd54:	mov    eax,DWORD PTR [esp+0x2c]
 14bcd58:	mov    eax,DWORD PTR [eax]
 14bcd5a:	mov    ecx,DWORD PTR [esp+0x44]
 14bcd5e:	mov    ecx,DWORD PTR [ecx]
 14bcd60:	movzx  edx,WORD PTR [ecx+0xaa]
 14bcd67:	test   edx,edx
 14bcd69:	je     14bcd7a
 14bcd6b:	mov    esi,DWORD PTR [ecx+0x4c]
 14bcd6e:	xor    edi,edi
 14bcd70:	cmp    DWORD PTR [esi+edi*8],eax
 14bcd73:	je     14bcd94
 14bcd75:	inc    edi
 14bcd76:	cmp    edi,edx
 14bcd78:	jb     14bcd70
 14bcd7a:	mov    DWORD PTR [esp+0x4],eax
 14bcd7e:	mov    eax,DWORD PTR [esp+0x44]
 14bcd82:	mov    DWORD PTR [esp],eax
 14bcd85:	mov    DWORD PTR [esp+0x8],0x59
 14bcd8d:	call   1c1964
 14bcd92:	jmp    14bcd9f
 14bcd94:	mov    eax,DWORD PTR [esi+edi*8+0x4]
 14bcd98:	lea    eax,[ecx+eax*8+0x37c]
 14bcd9f:	mov    ecx,DWORD PTR [eax]
 14bcda1:	mov    eax,DWORD PTR [eax+0x4]
 14bcda4:	mov    DWORD PTR [esp+0x8],eax
 14bcda8:	mov    eax,DWORD PTR [esp+0x44]
 14bcdac:	mov    DWORD PTR [esp],eax
 14bcdaf:	mov    DWORD PTR [esp+0x4],0x0
 14bcdb7:	call   ecx
 14bcdb9:	mov    eax,DWORD PTR [esp+0x2c]
 14bcdbd:	mov    eax,DWORD PTR [eax]
 14bcdbf:	mov    ecx,DWORD PTR [esp+0x44]
 14bcdc3:	mov    ecx,DWORD PTR [ecx]
 14bcdc5:	movzx  edx,WORD PTR [ecx+0xaa]
 14bcdcc:	test   edx,edx
 14bcdce:	je     14bcddf
 14bcdd0:	mov    esi,DWORD PTR [ecx+0x4c]
 14bcdd3:	xor    edi,edi
 14bcdd5:	cmp    DWORD PTR [esi+edi*8],eax
 14bcdd8:	je     14bcdfc
 14bcdda:	inc    edi
 14bcddb:	cmp    edi,edx
 14bcddd:	jb     14bcdd5
 14bcddf:	mov    DWORD PTR [esp+0x4],eax
 14bcde3:	mov    eax,DWORD PTR [esp+0x44]
 14bcde7:	mov    DWORD PTR [esp],eax
 14bcdea:	mov    DWORD PTR [esp+0x8],0x7f
 14bcdf2:	call   1c1964
 14bcdf7:	mov    esi,DWORD PTR [ebp+0x8]
 14bcdfa:	jmp    14bce0a
 14bcdfc:	mov    eax,DWORD PTR [esi+edi*8+0x4]
 14bce00:	lea    eax,[ecx+eax*8+0x4ac]
 14bce07:	mov    esi,DWORD PTR [ebp+0x8]
 14bce0a:	mov    ecx,DWORD PTR [eax]
 14bce0c:	mov    eax,DWORD PTR [eax+0x4]
 14bce0f:	mov    DWORD PTR [esp+0x8],eax
 14bce13:	mov    eax,DWORD PTR [esp+0x44]
 14bce17:	mov    DWORD PTR [esp],eax
 14bce1a:	mov    DWORD PTR [esp+0x4],0x0
 14bce22:	call   ecx
 14bce24:	mov    DWORD PTR [esp+0x4],0x0
 14bce2c:	mov    DWORD PTR [esp],0x0
 14bce33:	call   109314e  ; DIContainerLogic::GetBattleService
 14bce38:	test   eax,eax
 14bce3a:	je     14bd123
 14bce40:	mov    ecx,DWORD PTR [esi+0x10]
 14bce43:	mov    DWORD PTR [esp+0x4],ecx
 14bce47:	mov    DWORD PTR [esp],eax
 14bce4a:	mov    DWORD PTR [esp+0xc],0x0
 14bce52:	mov    DWORD PTR [esp+0x8],0x0
 14bce5a:	call   505253  ; ABH.Services.Logic.BattleService::ReCalculateInitiative
 14bce5f:	mov    DWORD PTR [esp+0x4],0x0
 14bce67:	mov    DWORD PTR [esp],0x0
 14bce6e:	call   109314e  ; DIContainerLogic::GetBattleService
 14bce73:	test   eax,eax
 14bce75:	je     14bd12d
 14bce7b:	mov    ecx,DWORD PTR [esi+0x10]
 14bce7e:	mov    edx,DWORD PTR [esp+0x44]
 14bce82:	mov    DWORD PTR [esp+0x8],edx
 14bce86:	mov    DWORD PTR [esp+0x4],ecx
 14bce8a:	mov    DWORD PTR [esp],eax
 14bce8d:	mov    DWORD PTR [esp+0xc],0x0
 14bce95:	call   50a6f4  ; ABH.Services.Logic.BattleService::AddNewCombatantToBattle
 14bce9a:	mov    eax,DWORD PTR [esp+0x2c]
 14bce9e:	mov    eax,DWORD PTR [eax]
 14bcea0:	mov    ecx,DWORD PTR [esp+0x44]
 14bcea4:	mov    ecx,DWORD PTR [ecx]
 14bcea6:	movzx  edx,WORD PTR [ecx+0xaa]
 14bcead:	test   edx,edx
 14bceaf:	je     14bcec0
 14bceb1:	mov    esi,DWORD PTR [ecx+0x4c]
 14bceb4:	xor    edi,edi
 14bceb6:	cmp    DWORD PTR [esi+edi*8],eax
 14bceb9:	je     14bceda
 14bcebb:	inc    edi
 14bcebc:	cmp    edi,edx
 14bcebe:	jb     14bceb6
 14bcec0:	mov    DWORD PTR [esp+0x4],eax
 14bcec4:	mov    eax,DWORD PTR [esp+0x44]
 14bcec8:	mov    DWORD PTR [esp],eax
 14bcecb:	mov    DWORD PTR [esp+0x8],0x11
 14bced3:	call   1c1964
 14bced8:	jmp    14bcee5
 14bceda:	mov    eax,DWORD PTR [esi+edi*8+0x4]
 14bcede:	lea    eax,[ecx+eax*8+0x13c]
 14bcee5:	mov    ecx,DWORD PTR [eax]
 14bcee7:	mov    eax,DWORD PTR [eax+0x4]
 14bceea:	mov    DWORD PTR [esp+0x4],eax
 14bceee:	mov    eax,DWORD PTR [esp+0x44]
 14bcef2:	mov    DWORD PTR [esp],eax
 14bcef5:	call   ecx
 14bcef7:	test   eax,eax
 14bcef9:	je     14bd137
 14bceff:	mov    ecx,DWORD PTR [eax]
 14bcf01:	mov    edx,DWORD PTR [ecx+0xfc]
 14bcf07:	mov    ecx,DWORD PTR [ecx+0x100]
 14bcf0d:	mov    DWORD PTR [esp+0x4],ecx
 14bcf11:	mov    DWORD PTR [esp],eax
 14bcf14:	call   edx
 14bcf16:	mov    eax,DWORD PTR [esp+0x2c]
 14bcf1a:	mov    eax,DWORD PTR [eax]
 14bcf1c:	mov    ecx,DWORD PTR [esp+0x44]
 14bcf20:	mov    ecx,DWORD PTR [ecx]
 14bcf22:	movzx  edx,WORD PTR [ecx+0xaa]
 14bcf29:	test   edx,edx
 14bcf2b:	je     14bcf3c
 14bcf2d:	mov    esi,DWORD PTR [ecx+0x4c]
 14bcf30:	xor    edi,edi
 14bcf32:	cmp    DWORD PTR [esi+edi*8],eax
 14bcf35:	je     14bcf56
 14bcf37:	inc    edi
 14bcf38:	cmp    edi,edx
 14bcf3a:	jb     14bcf32
 14bcf3c:	mov    DWORD PTR [esp+0x4],eax
 14bcf40:	mov    eax,DWORD PTR [esp+0x44]
 14bcf44:	mov    DWORD PTR [esp],eax
 14bcf47:	mov    DWORD PTR [esp+0x8],0x11
 14bcf4f:	call   1c1964
 14bcf54:	jmp    14bcf61
 14bcf56:	mov    eax,DWORD PTR [esi+edi*8+0x4]
 14bcf5a:	lea    eax,[ecx+eax*8+0x13c]
 14bcf61:	mov    ecx,DWORD PTR [eax]
 14bcf63:	mov    eax,DWORD PTR [eax+0x4]
 14bcf66:	mov    DWORD PTR [esp+0x4],eax
 14bcf6a:	mov    eax,DWORD PTR [esp+0x44]
 14bcf6e:	mov    DWORD PTR [esp],eax
 14bcf71:	call   ecx
 14bcf73:	test   eax,eax
 14bcf75:	je     14bd141
 14bcf7b:	mov    DWORD PTR [esp],eax
 14bcf7e:	mov    DWORD PTR [esp+0x4],0x0
 14bcf86:	call   8d892b  ; CharacterControllerBattleGroundBase::PlayReviveAnimation
 14bcf8b:	fstp   st(0)
 14bcf8d:	mov    DWORD PTR [esp+0x4],0x0
 14bcf95:	mov    DWORD PTR [esp],0x0
 14bcf9c:	call   109314e  ; DIContainerLogic::GetBattleService
 14bcfa1:	mov    ecx,DWORD PTR [esp+0x3c]
 14bcfa5:	mov    ecx,DWORD PTR [ecx]
 14bcfa7:	test   ecx,ecx
 14bcfa9:	je     14bd14b
 14bcfaf:	test   eax,eax
 14bcfb1:	je     14bd155
 14bcfb7:	movss  xmm0,DWORD PTR [ecx+0x3c]
 14bcfbc:	mov    ecx,DWORD PTR [esp+0x44]
 14bcfc0:	mov    DWORD PTR [esp+0x10],ecx
 14bcfc4:	mov    DWORD PTR [esp+0xc],ecx
 14bcfc8:	movss  DWORD PTR [esp+0x4],xmm0
 14bcfce:	mov    DWORD PTR [esp],eax
 14bcfd1:	mov    DWORD PTR [esp+0x14],0x0
 14bcfd9:	mov    DWORD PTR [esp+0x8],0x28
 14bcfe1:	call   508843  ; ABH.Services.Logic.BattleService::ApplyEffectsOnTriggerType
 14bcfe6:	fstp   st(0)
 14bcfe8:	jmp    14bc9ce
 14bcfed:	jmp    14bd15c
 14bcff2:	mov    esi,DWORD PTR [edi+0xc]
 14bcff5:	test   esi,esi
 14bcff7:	je     14bd1b7
 14bcffd:	mov    eax,DWORD PTR [esp+0x44]
 14bd001:	mov    eax,DWORD PTR [eax]
 14bd003:	mov    ebx,DWORD PTR [esi]
 14bd005:	movzx  edx,WORD PTR [ebx+0xaa]
 14bd00c:	test   edx,edx
 14bd00e:	je     14bd01f
 14bd010:	mov    edi,DWORD PTR [ebx+0x4c]
 14bd013:	xor    ecx,ecx
 14bd015:	cmp    DWORD PTR [edi+ecx*8],eax
 14bd018:	je     14bd03b
 14bd01a:	inc    ecx
 14bd01b:	cmp    ecx,edx
 14bd01d:	jb     14bd015
 14bd01f:	mov    DWORD PTR [esp+0x4],eax
 14bd023:	mov    DWORD PTR [esp],esi
 14bd026:	mov    DWORD PTR [esp+0x8],0x11
 14bd02e:	mov    ebx,DWORD PTR [esp+0x40]
 14bd032:	call   1c1964
 14bd037:	mov    ecx,eax
 14bd039:	jmp    14bd04a
 14bd03b:	mov    eax,DWORD PTR [edi+ecx*8+0x4]
 14bd03f:	lea    ecx,[ebx+eax*8+0x13c]
 14bd046:	mov    ebx,DWORD PTR [esp+0x40]
 14bd04a:	mov    eax,DWORD PTR [ecx+0x4]
 14bd04d:	mov    DWORD PTR [esp+0x4],eax
 14bd051:	mov    DWORD PTR [esp],esi
 14bd054:	call   DWORD PTR [ecx]
 14bd056:	test   eax,eax
 14bd058:	je     14bd1bb
 14bd05e:	mov    DWORD PTR [esp],eax
 14bd061:	mov    DWORD PTR [esp+0x4],0x0
 14bd069:	call   8df02e  ; CharacterControllerBattleGroundBase::PlaySupportAnimation
 14bd06e:	fstp   TBYTE PTR [esp+0x44]
 14bd072:	lea    eax,[ebx+0x45664]
 14bd078:	mov    eax,DWORD PTR [eax]
 14bd07a:	mov    DWORD PTR [esp],eax
 14bd07d:	call   20bfb2
 14bd082:	mov    esi,eax
 14bd084:	fld    TBYTE PTR [esp+0x44]
 14bd088:	fstp   DWORD PTR [esp+0x4]
 14bd08c:	mov    DWORD PTR [esp],esi
 14bd08f:	mov    DWORD PTR [esp+0x8],0x0
 14bd097:	call   177a9d1  ; UnityEngine.WaitForSeconds::.ctor
 14bd09c:	mov    eax,DWORD PTR [ebp+0x8]
 14bd09f:	mov    DWORD PTR [eax+0x28],esi
 14bd0a2:	mov    ecx,eax
 14bd0a4:	mov    al,0x1
 14bd0a6:	cmp    BYTE PTR [ecx+0x2c],0x0
 14bd0aa:	jne    14bd1ac
 14bd0b0:	mov    DWORD PTR [ecx+0x30],0x1
 14bd0b7:	jmp    14bd1ac
 14bd0bc:	xor    esi,esi
 14bd0be:	mov    al,0x1
 14bd0c0:	mov    DWORD PTR [esp+0x44],eax
 14bd0c4:	jmp    14bd178
 14bd0c9:	call   1fbc48
 14bd0ce:	call   14bbc4c
 14bd0d3:	call   1fbc48
 14bd0d8:	call   14bbc4c
 14bd0dd:	call   1fbc48
 14bd0e2:	call   14bbc4c
 14bd0e7:	call   1fbc48
 14bd0ec:	call   14bbc4c
 14bd0f1:	call   1fbc48
 14bd0f6:	call   14bbc4c
 14bd0fb:	call   1fbc48
 14bd100:	call   14bbc4c
 14bd105:	call   1fbc48
 14bd10a:	call   14bbc4c
 14bd10f:	call   1fbc48
 14bd114:	call   14bbc4c
 14bd119:	call   1fbc48
 14bd11e:	call   14bbc4c
 14bd123:	call   1fbc48
 14bd128:	call   14bbc4c
 14bd12d:	call   1fbc48
 14bd132:	call   14bbc4c
 14bd137:	call   1fbc48
 14bd13c:	call   14bbc4c
 14bd141:	call   1fbc48
 14bd146:	call   14bbc4c
 14bd14b:	call   1fbc48
 14bd150:	call   14bbc4c
 14bd155:	call   1fbc48
 14bd15a:	jmp    14bd1cd
 14bd15c:	cmp    edx,0x1
 14bd15f:	jne    14bd1c5
 14bd161:	mov    DWORD PTR [esp],eax
 14bd164:	call   1ba3f0
 14bd169:	mov    esi,DWORD PTR [eax]
 14bd16b:	call   1b9ce0
 14bd170:	mov    DWORD PTR [esp+0x44],0x0
 14bd178:	lea    eax,[ebx+0x4a234]
 14bd17e:	mov    eax,DWORD PTR [eax]
 14bd180:	mov    DWORD PTR [esp+0x4],eax
 14bd184:	mov    eax,DWORD PTR [esp+0x38]
 14bd188:	mov    DWORD PTR [esp],eax
 14bd18b:	mov    edi,ebx
 14bd18d:	call   447df6
 14bd192:	xor    eax,eax
 14bd194:	mov    ecx,DWORD PTR [esp+0x44]
 14bd198:	test   cl,cl
 14bd19a:	jne    14bd1ac
 14bd19c:	test   esi,esi
 14bd19e:	je     14bd1ac
 14bd1a0:	mov    DWORD PTR [esp],esi
 14bd1a3:	mov    ebx,edi
 14bd1a5:	call   1fbb20
 14bd1aa:	xor    eax,eax
 14bd1ac:	movzx  eax,al
 14bd1af:	lea    esp,[ebp-0xc]
 14bd1b2:	pop    esi
 14bd1b3:	pop    edi
 14bd1b4:	pop    ebx
 14bd1b5:	pop    ebp
 14bd1b6:	ret
 14bd1b7:	mov    ebx,DWORD PTR [esp+0x40]
 14bd1bb:	call   1fbc48
 14bd1c0:	call   14bbc4c
 14bd1c5:	mov    DWORD PTR [esp],eax
 14bd1c8:	call   1b9bd0
 14bd1cd:	call   14bbc4c