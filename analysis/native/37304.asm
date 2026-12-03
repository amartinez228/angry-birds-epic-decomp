
C:\Users\Adria\Downloads\epic-rust-continuation\analysis\libil2cpp-x86.so:     file format elf32-i386


Disassembly of section .text:

014d5464:
 14d5464:	push   ebp
 14d5465:	mov    ebp,esp
 14d5467:	push   ebx
 14d5468:	push   edi
 14d5469:	push   esi
 14d546a:	and    esp,0xfffffff0
 14d546d:	sub    esp,0x50
 14d5470:	call   14d5475
 14d5475:	pop    ebx
 14d5476:	add    ebx,0xa3cacf
 14d547c:	mov    esi,DWORD PTR [ebp+0x8]
 14d547f:	mov    al,BYTE PTR [ebx+0x65add]
 14d5485:	test   al,al
 14d5487:	jne    14d54a0
 14d5489:	lea    eax,[ebx-0x6654dc]
 14d548f:	mov    eax,DWORD PTR [eax]
 14d5491:	mov    DWORD PTR [esp],eax
 14d5494:	call   1ca6e8
 14d5499:	mov    BYTE PTR [ebx+0x65add],0x1
 14d54a0:	mov    DWORD PTR [esp],esi
 14d54a3:	mov    DWORD PTR [esp+0x4],0x0
 14d54ab:	call   eb2617  ; ABH.GameDatas.Battle.SkillBattleDataBase::get_Model
 14d54b0:	test   eax,eax
 14d54b2:	je     14d59b8
 14d54b8:	mov    DWORD PTR [esp],eax
 14d54bb:	mov    DWORD PTR [esp+0x4],0x0
 14d54c3:	call   6b0fbb  ; ABH.GameDatas.SkillGameData::get_Balancing
 14d54c8:	test   eax,eax
 14d54ca:	je     14d59b8
 14d54d0:	mov    esi,DWORD PTR [ebp+0x14]
 14d54d3:	mov    DWORD PTR [esp],eax
 14d54d6:	mov    DWORD PTR [esp+0x4],0x0
 14d54de:	call   17030c1  ; ABH.Shared.BalancingData.SkillBalancingData::get_NameId
 14d54e3:	mov    DWORD PTR [esp+0x48],eax
 14d54e7:	test   esi,esi
 14d54e9:	je     14d59b8
 14d54ef:	lea    eax,[ebx+0x45874]
 14d54f5:	mov    eax,DWORD PTR [eax]
 14d54f7:	mov    ecx,DWORD PTR [esi]
 14d54f9:	movzx  edx,WORD PTR [ecx+0xaa]
 14d5500:	test   edx,edx
 14d5502:	je     14d5513
 14d5504:	mov    edi,DWORD PTR [ecx+0x4c]
 14d5507:	xor    esi,esi
 14d5509:	cmp    DWORD PTR [edi+esi*8],eax
 14d550c:	je     14d552e
 14d550e:	inc    esi
 14d550f:	cmp    esi,edx
 14d5511:	jb     14d5509
 14d5513:	mov    DWORD PTR [esp+0x4],eax
 14d5517:	mov    esi,DWORD PTR [ebp+0x14]
 14d551a:	mov    DWORD PTR [esp],esi
 14d551d:	mov    DWORD PTR [esp+0x8],0xb
 14d5525:	call   1c1964
 14d552a:	mov    ecx,eax
 14d552c:	jmp    14d553c
 14d552e:	mov    eax,DWORD PTR [edi+esi*8+0x4]
 14d5532:	lea    ecx,[ecx+eax*8+0x10c]
 14d5539:	mov    esi,DWORD PTR [ebp+0x14]
 14d553c:	mov    eax,DWORD PTR [ecx+0x4]
 14d553f:	mov    DWORD PTR [esp+0x4],eax
 14d5543:	mov    DWORD PTR [esp],esi
 14d5546:	call   DWORD PTR [ecx]
 14d5548:	mov    edi,eax
 14d554a:	lea    eax,[ebx+0x430e4]
 14d5550:	mov    eax,DWORD PTR [eax]
 14d5552:	test   BYTE PTR [eax+0xb2],0x1
 14d5559:	je     14d5569
 14d555b:	cmp    DWORD PTR [eax+0x60],0x0
 14d555f:	jne    14d5569
 14d5561:	mov    DWORD PTR [esp],eax
 14d5564:	call   1db0b8
 14d5569:	lea    eax,[ebx+0x56ba0]  ; literal "Trigger environmental skill: "
 14d556f:	mov    eax,DWORD PTR [eax]
 14d5571:	lea    ecx,[ebx+0x56b9c]  ; literal "; Target: "
 14d5577:	mov    ecx,DWORD PTR [ecx]
 14d5579:	mov    DWORD PTR [esp+0x10],edi
 14d557d:	mov    DWORD PTR [esp+0xc],ecx
 14d5581:	mov    ecx,DWORD PTR [esp+0x48]
 14d5585:	mov    DWORD PTR [esp+0x8],ecx
 14d5589:	mov    DWORD PTR [esp+0x4],eax
 14d558d:	mov    DWORD PTR [esp+0x14],0x0
 14d5595:	mov    DWORD PTR [esp],0x0
 14d559c:	call   cc1627  ; System.String::Concat
 14d55a1:	mov    DWORD PTR [esp+0x4],eax
 14d55a5:	mov    DWORD PTR [esp+0x8],0x0
 14d55ad:	mov    DWORD PTR [esp],0x0
 14d55b4:	call   1068c69  ; DebugLog::Log
 14d55b9:	mov    eax,DWORD PTR [ebp+0x8]
 14d55bc:	mov    edi,eax
 14d55be:	mov    eax,DWORD PTR [ebp+0x10]
 14d55c1:	mov    DWORD PTR [edi+0x30],eax
 14d55c4:	lea    eax,[ebx+0x45290]
 14d55ca:	mov    eax,DWORD PTR [eax]
 14d55cc:	mov    DWORD PTR [esp],eax
 14d55cf:	call   20bfb2
 14d55d4:	mov    esi,eax
 14d55d6:	lea    eax,[ebx+0x49708]
 14d55dc:	mov    eax,DWORD PTR [eax]
 14d55de:	mov    DWORD PTR [esp+0x4],eax
 14d55e2:	mov    DWORD PTR [esp],esi
 14d55e5:	call   4d21ef  ; System.Collections.Generic.List`1<float>::.ctor
 14d55ea:	test   esi,esi
 14d55ec:	je     14d59b8
 14d55f2:	movss  xmm0,DWORD PTR [edi+0x3c]
 14d55f7:	lea    eax,[ebx+0x4970c]
 14d55fd:	mov    eax,DWORD PTR [eax]
 14d55ff:	mov    DWORD PTR [esp+0x8],eax
 14d5603:	movss  DWORD PTR [esp+0x4],xmm0
 14d5609:	mov    DWORD PTR [esp],esi
 14d560c:	call   4d30f2  ; System.Collections.Generic.List`1<float>::Add
 14d5611:	lea    eax,[ebx+0x4589c]
 14d5617:	mov    eax,DWORD PTR [eax]
 14d5619:	mov    DWORD PTR [esp],eax
 14d561c:	call   20bfb2
 14d5621:	mov    DWORD PTR [esp+0x48],eax
 14d5625:	lea    ecx,[ebx+0x4a138]
 14d562b:	mov    ecx,DWORD PTR [ecx]
 14d562d:	mov    DWORD PTR [esp+0x4],ecx
 14d5631:	mov    DWORD PTR [esp],eax
 14d5634:	call   4c15d9  ; shared address: System.Collections.Generic.List`1<object>::.ctor | System.Collections.Generic.List`1<string>::.ctor | System.Collections.Generic.List`1<System.Configuration.ConfigurationProperty>::.ctor | +191 other aliases
 14d5639:	lea    eax,[ebx+0x454a8]
 14d563f:	mov    eax,DWORD PTR [eax]
 14d5641:	mov    DWORD PTR [esp],eax
 14d5644:	call   20bfb2
 14d5649:	mov    edi,eax
 14d564b:	mov    DWORD PTR [esp],edi
 14d564e:	mov    DWORD PTR [esp+0x4],0x0
 14d5656:	call   179b034  ; ABH.Shared.Models.Generic.BattleEffect::.ctor
 14d565b:	test   edi,edi
 14d565d:	je     14d59b8
 14d5663:	mov    DWORD PTR [esp],edi
 14d5666:	mov    DWORD PTR [esp+0x8],0x0
 14d566e:	mov    DWORD PTR [esp+0x4],0xd
 14d5676:	call   179af4f  ; ABH.Shared.Models.Generic.BattleEffect::set_EffectTrigger
 14d567b:	mov    DWORD PTR [esp],edi
 14d567e:	mov    DWORD PTR [esp+0x8],0x0
 14d5686:	mov    DWORD PTR [esp+0x4],0x27
 14d568e:	call   179af2c  ; ABH.Shared.Models.Generic.BattleEffect::set_EffectType
 14d5693:	mov    DWORD PTR [esp+0x4],esi
 14d5697:	mov    DWORD PTR [esp],edi
 14d569a:	mov    DWORD PTR [esp+0x8],0x0
 14d56a2:	call   179af95  ; ABH.Shared.Models.Generic.BattleEffect::set_Values
 14d56a7:	mov    eax,DWORD PTR [ebp+0x8]
 14d56aa:	mov    esi,eax
 14d56ac:	mov    DWORD PTR [esp],esi
 14d56af:	mov    DWORD PTR [esp+0x4],0x0
 14d56b7:	call   eb2617  ; ABH.GameDatas.Battle.SkillBattleDataBase::get_Model
 14d56bc:	test   eax,eax
 14d56be:	je     14d59b8
 14d56c4:	mov    DWORD PTR [esp],eax
 14d56c7:	mov    DWORD PTR [esp+0x4],0x0
 14d56cf:	call   6b0fbb  ; ABH.GameDatas.SkillGameData::get_Balancing
 14d56d4:	test   eax,eax
 14d56d6:	je     14d59b8
 14d56dc:	mov    DWORD PTR [esp],eax
 14d56df:	mov    DWORD PTR [esp+0x4],0x0
 14d56e7:	call   17031b6  ; ABH.Shared.BalancingData.SkillBalancingData::get_EffectType
 14d56ec:	mov    DWORD PTR [esp+0x4],eax
 14d56f0:	mov    DWORD PTR [esp],edi
 14d56f3:	mov    DWORD PTR [esp+0x8],0x0
 14d56fb:	call   179affe  ; ABH.Shared.Models.Generic.BattleEffect::set_AfflicionType
 14d5700:	mov    DWORD PTR [esp],esi
 14d5703:	mov    DWORD PTR [esp+0x4],0x0
 14d570b:	call   eb2617  ; ABH.GameDatas.Battle.SkillBattleDataBase::get_Model
 14d5710:	test   eax,eax
 14d5712:	je     14d59b8
 14d5718:	mov    DWORD PTR [esp],eax
 14d571b:	mov    DWORD PTR [esp+0x4],0x0
 14d5723:	call   6b0fbb  ; ABH.GameDatas.SkillGameData::get_Balancing
 14d5728:	test   eax,eax
 14d572a:	je     14d59b8
 14d5730:	mov    DWORD PTR [esp],eax
 14d5733:	mov    DWORD PTR [esp+0x4],0x0
 14d573b:	call   1703170  ; ABH.Shared.BalancingData.SkillBalancingData::get_EffectDuration
 14d5740:	mov    DWORD PTR [esp+0x4],eax
 14d5744:	mov    DWORD PTR [esp],edi
 14d5747:	mov    DWORD PTR [esp+0x8],0x0
 14d574f:	call   179af72  ; ABH.Shared.Models.Generic.BattleEffect::set_Duration
 14d5754:	mov    DWORD PTR [esp],esi
 14d5757:	mov    DWORD PTR [esp+0x4],0x0
 14d575f:	call   eb2617  ; ABH.GameDatas.Battle.SkillBattleDataBase::get_Model
 14d5764:	test   eax,eax
 14d5766:	je     14d59b8
 14d576c:	mov    DWORD PTR [esp],eax
 14d576f:	mov    DWORD PTR [esp+0x4],0x0
 14d5777:	call   6b0fbb  ; ABH.GameDatas.SkillGameData::get_Balancing
 14d577c:	test   eax,eax
 14d577e:	je     14d59b8
 14d5784:	mov    DWORD PTR [esp],eax
 14d5787:	mov    DWORD PTR [esp+0x4],0x0
 14d578f:	call   17032ad  ; ABH.Shared.BalancingData.SkillBalancingData::get_EffectIconAssetId
 14d5794:	mov    DWORD PTR [esp+0x4],eax
 14d5798:	mov    DWORD PTR [esp],edi
 14d579b:	mov    DWORD PTR [esp+0x8],0x0
 14d57a3:	call   179afdb  ; ABH.Shared.Models.Generic.BattleEffect::set_EffectAssetId
 14d57a8:	mov    DWORD PTR [esp],esi
 14d57ab:	mov    DWORD PTR [esp+0x4],0x0
 14d57b3:	call   eb2617  ; ABH.GameDatas.Battle.SkillBattleDataBase::get_Model
 14d57b8:	test   eax,eax
 14d57ba:	je     14d59b8
 14d57c0:	mov    DWORD PTR [esp],eax
 14d57c3:	mov    DWORD PTR [esp+0x4],0x0
 14d57cb:	call   6b0fbb  ; ABH.GameDatas.SkillGameData::get_Balancing
 14d57d0:	test   eax,eax
 14d57d2:	je     14d59b8
 14d57d8:	mov    DWORD PTR [esp],eax
 14d57db:	mov    DWORD PTR [esp+0x4],0x0
 14d57e3:	call   170328a  ; ABH.Shared.BalancingData.SkillBalancingData::get_EffectIconAtlasId
 14d57e8:	mov    DWORD PTR [esp+0x4],eax
 14d57ec:	mov    DWORD PTR [esp],edi
 14d57ef:	mov    DWORD PTR [esp+0x8],0x0
 14d57f7:	call   179afb8  ; ABH.Shared.Models.Generic.BattleEffect::set_EffectAtlasId
 14d57fc:	mov    ecx,DWORD PTR [esp+0x48]
 14d5800:	test   ecx,ecx
 14d5802:	je     14d59b8
 14d5808:	lea    eax,[ebx+0x4a144]
 14d580e:	mov    eax,DWORD PTR [eax]
 14d5810:	mov    DWORD PTR [esp+0x8],eax
 14d5814:	mov    DWORD PTR [esp+0x4],edi
 14d5818:	mov    DWORD PTR [esp],ecx
 14d581b:	call   4c23b4  ; shared address: System.Collections.Generic.List`1<object>::Add | System.Collections.Generic.List`1<string>::Add | System.Collections.Generic.List`1<System.Configuration.ConfigurationProperty>::Add | +157 other aliases
 14d5820:	mov    DWORD PTR [esp],esi
 14d5823:	mov    DWORD PTR [esp+0x4],0x0
 14d582b:	call   eb2617  ; ABH.GameDatas.Battle.SkillBattleDataBase::get_Model
 14d5830:	test   eax,eax
 14d5832:	je     14d59b8
 14d5838:	mov    DWORD PTR [esp],eax
 14d583b:	mov    DWORD PTR [esp+0x4],0x0
 14d5843:	call   6b0fbb  ; ABH.GameDatas.SkillGameData::get_Balancing
 14d5848:	test   eax,eax
 14d584a:	je     14d59b8
 14d5850:	mov    DWORD PTR [esp],eax
 14d5853:	mov    DWORD PTR [esp+0x4],0x0
 14d585b:	call   1703170  ; ABH.Shared.BalancingData.SkillBalancingData::get_EffectDuration
 14d5860:	mov    edi,eax
 14d5862:	mov    DWORD PTR [esp],esi
 14d5865:	mov    DWORD PTR [esp+0x4],0x0
 14d586d:	call   eb2617  ; ABH.GameDatas.Battle.SkillBattleDataBase::get_Model
 14d5872:	test   eax,eax
 14d5874:	je     14d59b8
 14d587a:	mov    DWORD PTR [esp],eax
 14d587d:	mov    DWORD PTR [esp+0x4],0x0
 14d5885:	call   6b0fbb  ; ABH.GameDatas.SkillGameData::get_Balancing
 14d588a:	test   eax,eax
 14d588c:	je     14d59b8
 14d5892:	mov    DWORD PTR [esp],eax
 14d5895:	mov    DWORD PTR [esp+0x4],0x0
 14d589d:	call   17030e4  ; ABH.Shared.BalancingData.SkillBalancingData::get_AssetId
 14d58a2:	mov    DWORD PTR [esp+0x44],eax
 14d58a6:	mov    DWORD PTR [esp],esi
 14d58a9:	mov    DWORD PTR [esp+0x4],0x0
 14d58b1:	call   eb2617  ; ABH.GameDatas.Battle.SkillBattleDataBase::get_Model
 14d58b6:	test   eax,eax
 14d58b8:	je     14d59b8
 14d58be:	mov    DWORD PTR [esp+0x40],edi
 14d58c2:	mov    DWORD PTR [esp],eax
 14d58c5:	mov    DWORD PTR [esp+0x4],0x0
 14d58cd:	call   6b0fbb  ; ABH.GameDatas.SkillGameData::get_Balancing
 14d58d2:	test   eax,eax
 14d58d4:	je     14d59b8
 14d58da:	mov    DWORD PTR [esp],eax
 14d58dd:	mov    DWORD PTR [esp+0x4],0x0
 14d58e5:	call   17031b6  ; ABH.Shared.BalancingData.SkillBalancingData::get_EffectType
 14d58ea:	mov    DWORD PTR [esp+0x3c],eax
 14d58ee:	mov    eax,DWORD PTR [esi]
 14d58f0:	mov    ecx,DWORD PTR [eax+0x110]
 14d58f6:	mov    DWORD PTR [esp+0x4],ecx
 14d58fa:	mov    DWORD PTR [esp],esi
 14d58fd:	call   DWORD PTR [eax+0x10c]
 14d5903:	mov    DWORD PTR [esp+0x38],eax
 14d5907:	mov    DWORD PTR [esp],esi
 14d590a:	mov    DWORD PTR [esp+0x4],0x0
 14d5912:	call   eb2617  ; ABH.GameDatas.Battle.SkillBattleDataBase::get_Model
 14d5917:	test   eax,eax
 14d5919:	je     14d59b8
 14d591f:	mov    DWORD PTR [esp],eax
 14d5922:	mov    DWORD PTR [esp+0x4],0x0
 14d592a:	call   6b291c  ; ABH.GameDatas.SkillGameData::get_SkillNameId
 14d592f:	mov    esi,eax
 14d5931:	lea    eax,[ebx+0x458a8]
 14d5937:	mov    eax,DWORD PTR [eax]
 14d5939:	mov    DWORD PTR [esp],eax
 14d593c:	call   20bfb2
 14d5941:	mov    edi,eax
 14d5943:	mov    DWORD PTR [esp+0x24],esi
 14d5947:	mov    eax,DWORD PTR [esp+0x38]
 14d594b:	mov    DWORD PTR [esp+0x20],eax
 14d594f:	mov    eax,DWORD PTR [esp+0x3c]
 14d5953:	mov    DWORD PTR [esp+0x1c],eax
 14d5957:	mov    eax,DWORD PTR [esp+0x44]
 14d595b:	mov    DWORD PTR [esp+0x18],eax
 14d595f:	mov    eax,DWORD PTR [ebp+0xc]
 14d5962:	mov    DWORD PTR [esp+0x14],eax
 14d5966:	mov    eax,DWORD PTR [esp+0x40]
 14d596a:	mov    DWORD PTR [esp+0x10],eax
 14d596e:	mov    eax,DWORD PTR [esp+0x48]
 14d5972:	mov    DWORD PTR [esp+0xc],eax
 14d5976:	mov    eax,DWORD PTR [ebp+0x14]
 14d5979:	mov    DWORD PTR [esp+0x8],eax
 14d597d:	mov    eax,DWORD PTR [ebp+0x10]
 14d5980:	mov    DWORD PTR [esp+0x4],eax
 14d5984:	mov    DWORD PTR [esp],edi
 14d5987:	mov    DWORD PTR [esp+0x28],0x0
 14d598f:	call   ebd4cc  ; ABH.GameDatas.Battle.BattleEffectGameData::.ctor
 14d5994:	test   edi,edi
 14d5996:	je     14d59b8
 14d5998:	mov    DWORD PTR [esp],edi
 14d599b:	mov    DWORD PTR [esp+0x8],0x0
 14d59a3:	mov    DWORD PTR [esp+0x4],0x1
 14d59ab:	call   ebf8b0  ; ABH.GameDatas.Battle.BattleEffectGameData::AddEffect
 14d59b0:	lea    esp,[ebp-0xc]
 14d59b3:	pop    esi
 14d59b4:	pop    edi
 14d59b5:	pop    ebx
 14d59b6:	pop    ebp
 14d59b7:	ret
 14d59b8:	call   1fbc48
 14d59bd:	call   14bbc4c