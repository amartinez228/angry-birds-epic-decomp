
C:\Users\Adria\Downloads\epic-rust-continuation\analysis\libil2cpp-x86.so:     file format elf32-i386


Disassembly of section .text:

006bd54f:
  6bd54f:	push   ebp
  6bd550:	mov    ebp,esp
  6bd552:	push   ebx
  6bd553:	push   edi
  6bd554:	push   esi
  6bd555:	and    esp,0xfffffff0
  6bd558:	sub    esp,0xa0
  6bd55e:	call   6bd563
  6bd563:	pop    ebx
  6bd564:	add    ebx,0x18549e1
  6bd56a:	mov    edi,DWORD PTR [ebp+0x8]
  6bd56d:	mov    al,BYTE PTR [ebx+0x5f61a]
  6bd573:	test   al,al
  6bd575:	jne    6bd58e
  6bd577:	lea    eax,[ebx-0x658230]
  6bd57d:	mov    eax,DWORD PTR [eax]
  6bd57f:	mov    DWORD PTR [esp],eax
  6bd582:	call   1ca6e8
  6bd587:	mov    BYTE PTR [ebx+0x5f61a],0x1
  6bd58e:	mov    eax,DWORD PTR [edi+0x48]
  6bd591:	mov    DWORD PTR [edi+0x48],0xffffffff
  6bd598:	cmp    eax,0x1
  6bd59b:	jne    6bdba6
  6bd5a1:	mov    eax,DWORD PTR [edi+0x3c]
  6bd5a4:	test   eax,eax
  6bd5a6:	je     6bebc6
  6bd5ac:	mov    eax,DWORD PTR [eax+0x34]
  6bd5af:	test   eax,eax
  6bd5b1:	je     6bebc6
  6bd5b7:	lea    ecx,[ebx+0x4a228]
  6bd5bd:	mov    DWORD PTR [esp+0x54],ecx
  6bd5c1:	mov    ecx,DWORD PTR [ecx]
  6bd5c3:	mov    DWORD PTR [esp+0x8],ecx
  6bd5c7:	mov    DWORD PTR [esp+0x4],eax
  6bd5cb:	lea    eax,[esp+0x88]
  6bd5d2:	mov    DWORD PTR [esp],eax
  6bd5d5:	call   4c350f  ; shared address: System.Collections.Generic.List`1<object>::GetEnumerator | System.Collections.Generic.List`1<System.Configuration.ConfigurationProperty>::GetEnumerator | System.Collections.Generic.List`1<System.Net.Cookie>::GetEnumerator | +129 other aliases
  6bd5da:	sub    esp,0x4
  6bd5dd:	lea    eax,[edi+0x18]
  6bd5e0:	mov    DWORD PTR [esp+0x60],eax
  6bd5e4:	movsd  xmm0,QWORD PTR [esp+0x88]
  6bd5ed:	movsd  xmm1,QWORD PTR [esp+0x90]
  6bd5f6:	movsd  QWORD PTR [edi+0x20],xmm1
  6bd5fb:	movsd  QWORD PTR [edi+0x18],xmm0
  6bd600:	lea    eax,[edi+0x14]
  6bd603:	mov    DWORD PTR [esp+0x58],eax
  6bd607:	lea    eax,[ebx+0x4a230]
  6bd60d:	mov    DWORD PTR [esp+0x5c],eax
  6bd611:	mov    eax,DWORD PTR [esp+0x5c]
  6bd615:	mov    eax,DWORD PTR [eax]
  6bd617:	mov    DWORD PTR [esp+0x4],eax
  6bd61b:	mov    eax,DWORD PTR [esp+0x60]
  6bd61f:	mov    DWORD PTR [esp],eax
  6bd622:	call   447e4e
  6bd627:	test   al,al
  6bd629:	je     6bdfe5
  6bd62f:	lea    eax,[ebx+0x4a22c]
  6bd635:	mov    eax,DWORD PTR [eax]
  6bd637:	mov    DWORD PTR [esp+0x4],eax
  6bd63b:	mov    eax,DWORD PTR [esp+0x60]
  6bd63f:	mov    DWORD PTR [esp],eax
  6bd642:	call   447f1e
  6bd647:	mov    DWORD PTR [esp+0x64],eax
  6bd64b:	mov    edi,DWORD PTR [ebp+0x8]
  6bd64e:	mov    eax,DWORD PTR [edi+0x4c]
  6bd651:	test   eax,eax
  6bd653:	je     6be005
  6bd659:	mov    ecx,DWORD PTR [esp+0x64]
  6bd65d:	cmp    ecx,DWORD PTR [eax+0x8]
  6bd660:	je     6bd6e7
  6bd666:	mov    ecx,DWORD PTR [esp+0x64]
  6bd66a:	test   ecx,ecx
  6bd66c:	je     6be033
  6bd672:	lea    eax,[ebx+0x45874]
  6bd678:	mov    eax,DWORD PTR [eax]
  6bd67a:	mov    ecx,DWORD PTR [ecx]
  6bd67c:	movzx  edx,WORD PTR [ecx+0xaa]
  6bd683:	test   edx,edx
  6bd685:	je     6bd696
  6bd687:	mov    esi,DWORD PTR [ecx+0x4c]
  6bd68a:	xor    edi,edi
  6bd68c:	cmp    DWORD PTR [esi+edi*8],eax
  6bd68f:	je     6bd6b0
  6bd691:	inc    edi
  6bd692:	cmp    edi,edx
  6bd694:	jb     6bd68c
  6bd696:	mov    DWORD PTR [esp+0x4],eax
  6bd69a:	mov    eax,DWORD PTR [esp+0x64]
  6bd69e:	mov    DWORD PTR [esp],eax
  6bd6a1:	mov    DWORD PTR [esp+0x8],0x11
  6bd6a9:	call   1c1964
  6bd6ae:	jmp    6bd6bb
  6bd6b0:	mov    eax,DWORD PTR [esi+edi*8+0x4]
  6bd6b4:	lea    eax,[ecx+eax*8+0x13c]
  6bd6bb:	mov    ecx,DWORD PTR [eax]
  6bd6bd:	mov    eax,DWORD PTR [eax+0x4]
  6bd6c0:	mov    DWORD PTR [esp+0x4],eax
  6bd6c4:	mov    eax,DWORD PTR [esp+0x64]
  6bd6c8:	mov    DWORD PTR [esp],eax
  6bd6cb:	call   ecx
  6bd6cd:	test   eax,eax
  6bd6cf:	je     6be040
  6bd6d5:	mov    DWORD PTR [esp],eax
  6bd6d8:	mov    DWORD PTR [esp+0x4],0x0
  6bd6e0:	call   8de7cd  ; CharacterControllerBattleGroundBase::PlayCheerCharacter
  6bd6e5:	fstp   st(0)
  6bd6e7:	mov    edi,DWORD PTR [ebp+0x8]
  6bd6ea:	mov    eax,DWORD PTR [edi+0x3c]
  6bd6ed:	test   eax,eax
  6bd6ef:	je     6be00f
  6bd6f5:	mov    DWORD PTR [esp],eax
  6bd6f8:	mov    DWORD PTR [esp+0x4],0x0
  6bd700:	call   eb2617  ; ABH.GameDatas.Battle.SkillBattleDataBase::get_Model
  6bd705:	test   eax,eax
  6bd707:	je     6be019
  6bd70d:	mov    DWORD PTR [esp],eax
  6bd710:	call   6b143c  ; ABH.GameDatas.SkillGameData::get_SkillParameters
  6bd715:	test   eax,eax
  6bd717:	je     6be026
  6bd71d:	lea    ecx,[ebx+0x56bac]  ; literal "percent"
  6bd723:	mov    ecx,DWORD PTR [ecx]
  6bd725:	lea    edx,[ebx+0x4a034]
  6bd72b:	mov    edx,DWORD PTR [edx]
  6bd72d:	mov    DWORD PTR [esp+0xc],edx
  6bd731:	mov    edx,DWORD PTR [esp+0x58]
  6bd735:	mov    DWORD PTR [esp+0x8],edx
  6bd739:	mov    DWORD PTR [esp+0x4],ecx
  6bd73d:	mov    DWORD PTR [esp],eax
  6bd740:	call   61f168  ; shared address: System.Collections.Generic.Dictionary`2<string, float>::TryGetValue | System.Collections.Generic.Dictionary`2<object, float>::TryGetValue
  6bd745:	test   al,al
  6bd747:	je     6bd611
  6bd74d:	lea    eax,[ebx+0x45290]
  6bd753:	mov    eax,DWORD PTR [eax]
  6bd755:	mov    DWORD PTR [esp],eax
  6bd758:	call   20bfb2
  6bd75d:	mov    esi,eax
  6bd75f:	lea    eax,[ebx+0x49708]
  6bd765:	mov    eax,DWORD PTR [eax]
  6bd767:	mov    DWORD PTR [esp+0x4],eax
  6bd76b:	mov    DWORD PTR [esp],esi
  6bd76e:	call   4d21ef  ; System.Collections.Generic.List`1<float>::.ctor
  6bd773:	test   esi,esi
  6bd775:	je     6be04d
  6bd77b:	mov    eax,DWORD PTR [esp+0x58]
  6bd77f:	movss  xmm0,DWORD PTR [eax]
  6bd783:	lea    eax,[ebx+0x4970c]
  6bd789:	mov    eax,DWORD PTR [eax]
  6bd78b:	mov    DWORD PTR [esp+0x8],eax
  6bd78f:	movss  DWORD PTR [esp+0x4],xmm0
  6bd795:	mov    DWORD PTR [esp],esi
  6bd798:	call   4d30f2  ; System.Collections.Generic.List`1<float>::Add
  6bd79d:	mov    edi,DWORD PTR [ebp+0x8]
  6bd7a0:	mov    eax,DWORD PTR [edi+0x4c]
  6bd7a3:	test   eax,eax
  6bd7a5:	je     6be05a
  6bd7ab:	mov    eax,DWORD PTR [eax+0x8]
  6bd7ae:	mov    DWORD PTR [esp+0x4c],eax
  6bd7b2:	lea    eax,[ebx+0x4589c]
  6bd7b8:	mov    eax,DWORD PTR [eax]
  6bd7ba:	mov    DWORD PTR [esp],eax
  6bd7bd:	call   20bfb2
  6bd7c2:	mov    DWORD PTR [esp+0x50],eax
  6bd7c6:	lea    eax,[ebx+0x4a138]
  6bd7cc:	mov    eax,DWORD PTR [eax]
  6bd7ce:	mov    DWORD PTR [esp+0x4],eax
  6bd7d2:	mov    eax,DWORD PTR [esp+0x50]
  6bd7d6:	mov    DWORD PTR [esp],eax
  6bd7d9:	call   4c15d9  ; shared address: System.Collections.Generic.List`1<object>::.ctor | System.Collections.Generic.List`1<string>::.ctor | System.Collections.Generic.List`1<System.Configuration.ConfigurationProperty>::.ctor | +191 other aliases
  6bd7de:	lea    eax,[ebx+0x454a8]
  6bd7e4:	mov    eax,DWORD PTR [eax]
  6bd7e6:	mov    DWORD PTR [esp],eax
  6bd7e9:	call   20bfb2
  6bd7ee:	mov    edi,eax
  6bd7f0:	mov    DWORD PTR [esp],edi
  6bd7f3:	mov    DWORD PTR [esp+0x4],0x0
  6bd7fb:	call   179b034  ; ABH.Shared.Models.Generic.BattleEffect::.ctor
  6bd800:	test   edi,edi
  6bd802:	je     6be064
  6bd808:	mov    DWORD PTR [esp],edi
  6bd80b:	mov    DWORD PTR [esp+0x8],0x0
  6bd813:	mov    DWORD PTR [esp+0x4],0x2
  6bd81b:	call   179af4f  ; ABH.Shared.Models.Generic.BattleEffect::set_EffectTrigger
  6bd820:	mov    DWORD PTR [esp],edi
  6bd823:	mov    DWORD PTR [esp+0x8],0x0
  6bd82b:	mov    DWORD PTR [esp+0x4],0xd
  6bd833:	call   179af2c  ; ABH.Shared.Models.Generic.BattleEffect::set_EffectType
  6bd838:	mov    eax,DWORD PTR [ebp+0x8]
  6bd83b:	mov    eax,DWORD PTR [eax+0x3c]
  6bd83e:	test   eax,eax
  6bd840:	je     6be071
  6bd846:	mov    DWORD PTR [esp],eax
  6bd849:	mov    DWORD PTR [esp+0x4],0x0
  6bd851:	call   eb2617  ; ABH.GameDatas.Battle.SkillBattleDataBase::get_Model
  6bd856:	test   eax,eax
  6bd858:	je     6be07e
  6bd85e:	mov    eax,DWORD PTR [eax+0x8]
  6bd861:	test   eax,eax
  6bd863:	je     6be08b
  6bd869:	mov    DWORD PTR [esp],eax
  6bd86c:	mov    DWORD PTR [esp+0x4],0x0
  6bd874:	call   17031b6  ; ABH.Shared.BalancingData.SkillBalancingData::get_EffectType
  6bd879:	mov    DWORD PTR [esp+0x4],eax
  6bd87d:	mov    DWORD PTR [esp],edi
  6bd880:	mov    DWORD PTR [esp+0x8],0x0
  6bd888:	call   179affe  ; ABH.Shared.Models.Generic.BattleEffect::set_AfflicionType
  6bd88d:	mov    DWORD PTR [esp+0x4],esi
  6bd891:	mov    DWORD PTR [esp],edi
  6bd894:	mov    DWORD PTR [esp+0x8],0x0
  6bd89c:	call   179af95  ; ABH.Shared.Models.Generic.BattleEffect::set_Values
  6bd8a1:	mov    eax,DWORD PTR [ebp+0x8]
  6bd8a4:	mov    eax,DWORD PTR [eax+0x3c]
  6bd8a7:	test   eax,eax
  6bd8a9:	je     6be098
  6bd8af:	mov    DWORD PTR [esp],eax
  6bd8b2:	mov    DWORD PTR [esp+0x4],0x0
  6bd8ba:	call   eb2617  ; ABH.GameDatas.Battle.SkillBattleDataBase::get_Model
  6bd8bf:	test   eax,eax
  6bd8c1:	je     6be0a5
  6bd8c7:	mov    eax,DWORD PTR [eax+0x8]
  6bd8ca:	test   eax,eax
  6bd8cc:	je     6be0b2
  6bd8d2:	mov    DWORD PTR [esp],eax
  6bd8d5:	mov    DWORD PTR [esp+0x4],0x0
  6bd8dd:	call   1703170  ; ABH.Shared.BalancingData.SkillBalancingData::get_EffectDuration
  6bd8e2:	mov    DWORD PTR [esp+0x4],eax
  6bd8e6:	mov    DWORD PTR [esp],edi
  6bd8e9:	mov    DWORD PTR [esp+0x8],0x0
  6bd8f1:	call   179af72  ; ABH.Shared.Models.Generic.BattleEffect::set_Duration
  6bd8f6:	mov    eax,DWORD PTR [ebp+0x8]
  6bd8f9:	mov    eax,DWORD PTR [eax+0x3c]
  6bd8fc:	test   eax,eax
  6bd8fe:	je     6be0bf
  6bd904:	mov    DWORD PTR [esp],eax
  6bd907:	mov    DWORD PTR [esp+0x4],0x0
  6bd90f:	call   eb2617  ; ABH.GameDatas.Battle.SkillBattleDataBase::get_Model
  6bd914:	test   eax,eax
  6bd916:	je     6be0cc
  6bd91c:	mov    eax,DWORD PTR [eax+0x8]
  6bd91f:	test   eax,eax
  6bd921:	je     6be0d9
  6bd927:	mov    DWORD PTR [esp],eax
  6bd92a:	mov    DWORD PTR [esp+0x4],0x0
  6bd932:	call   17032ad  ; ABH.Shared.BalancingData.SkillBalancingData::get_EffectIconAssetId
  6bd937:	mov    DWORD PTR [esp+0x4],eax
  6bd93b:	mov    DWORD PTR [esp],edi
  6bd93e:	mov    DWORD PTR [esp+0x8],0x0
  6bd946:	call   179afdb  ; ABH.Shared.Models.Generic.BattleEffect::set_EffectAssetId
  6bd94b:	mov    eax,DWORD PTR [ebp+0x8]
  6bd94e:	mov    eax,DWORD PTR [eax+0x3c]
  6bd951:	test   eax,eax
  6bd953:	je     6be0e6
  6bd959:	mov    DWORD PTR [esp],eax
  6bd95c:	mov    DWORD PTR [esp+0x4],0x0
  6bd964:	call   eb2617  ; ABH.GameDatas.Battle.SkillBattleDataBase::get_Model
  6bd969:	test   eax,eax
  6bd96b:	je     6be0f3
  6bd971:	mov    eax,DWORD PTR [eax+0x8]
  6bd974:	test   eax,eax
  6bd976:	je     6be100
  6bd97c:	mov    DWORD PTR [esp],eax
  6bd97f:	mov    DWORD PTR [esp+0x4],0x0
  6bd987:	call   170328a  ; ABH.Shared.BalancingData.SkillBalancingData::get_EffectIconAtlasId
  6bd98c:	mov    DWORD PTR [esp+0x4],eax
  6bd990:	mov    DWORD PTR [esp],edi
  6bd993:	mov    DWORD PTR [esp+0x8],0x0
  6bd99b:	call   179afb8  ; ABH.Shared.Models.Generic.BattleEffect::set_EffectAtlasId
  6bd9a0:	mov    ecx,DWORD PTR [esp+0x50]
  6bd9a4:	test   ecx,ecx
  6bd9a6:	je     6be10d
  6bd9ac:	lea    eax,[ebx+0x4a144]
  6bd9b2:	mov    eax,DWORD PTR [eax]
  6bd9b4:	mov    DWORD PTR [esp+0x8],eax
  6bd9b8:	mov    DWORD PTR [esp+0x4],edi
  6bd9bc:	mov    DWORD PTR [esp],ecx
  6bd9bf:	call   4c23b4  ; shared address: System.Collections.Generic.List`1<object>::Add | System.Collections.Generic.List`1<string>::Add | System.Collections.Generic.List`1<System.Configuration.ConfigurationProperty>::Add | +157 other aliases
  6bd9c4:	mov    edi,DWORD PTR [ebp+0x8]
  6bd9c7:	mov    eax,DWORD PTR [edi+0x3c]
  6bd9ca:	test   eax,eax
  6bd9cc:	je     6be11a
  6bd9d2:	mov    DWORD PTR [esp],eax
  6bd9d5:	mov    DWORD PTR [esp+0x4],0x0
  6bd9dd:	call   eb2617  ; ABH.GameDatas.Battle.SkillBattleDataBase::get_Model
  6bd9e2:	test   eax,eax
  6bd9e4:	je     6be124
  6bd9ea:	mov    eax,DWORD PTR [eax+0x8]
  6bd9ed:	test   eax,eax
  6bd9ef:	je     6be131
  6bd9f5:	mov    DWORD PTR [esp],eax
  6bd9f8:	mov    DWORD PTR [esp+0x4],0x0
  6bda00:	call   1703170  ; ABH.Shared.BalancingData.SkillBalancingData::get_EffectDuration
  6bda05:	mov    DWORD PTR [esp+0x48],eax
  6bda09:	mov    edi,DWORD PTR [ebp+0x8]
  6bda0c:	mov    eax,DWORD PTR [edi+0x3c]
  6bda0f:	test   eax,eax
  6bda11:	je     6be13e
  6bda17:	mov    ecx,DWORD PTR [edi+0x10]
  6bda1a:	mov    DWORD PTR [esp+0x44],ecx
  6bda1e:	mov    DWORD PTR [esp],eax
  6bda21:	mov    DWORD PTR [esp+0x4],0x0
  6bda29:	call   eb2617  ; ABH.GameDatas.Battle.SkillBattleDataBase::get_Model
  6bda2e:	test   eax,eax
  6bda30:	je     6be148
  6bda36:	mov    eax,DWORD PTR [eax+0x8]
  6bda39:	test   eax,eax
  6bda3b:	je     6be155
  6bda41:	mov    DWORD PTR [esp],eax
  6bda44:	mov    DWORD PTR [esp+0x4],0x0
  6bda4c:	call   17030e4  ; ABH.Shared.BalancingData.SkillBalancingData::get_AssetId
  6bda51:	mov    DWORD PTR [esp+0x40],eax
  6bda55:	mov    edi,DWORD PTR [ebp+0x8]
  6bda58:	mov    eax,DWORD PTR [edi+0x3c]
  6bda5b:	test   eax,eax
  6bda5d:	je     6be162
  6bda63:	mov    DWORD PTR [esp],eax
  6bda66:	mov    DWORD PTR [esp+0x4],0x0
  6bda6e:	call   eb2617  ; ABH.GameDatas.Battle.SkillBattleDataBase::get_Model
  6bda73:	test   eax,eax
  6bda75:	je     6be16c
  6bda7b:	mov    eax,DWORD PTR [eax+0x8]
  6bda7e:	test   eax,eax
  6bda80:	je     6be179
  6bda86:	mov    DWORD PTR [esp],eax
  6bda89:	mov    DWORD PTR [esp+0x4],0x0
  6bda91:	call   17031b6  ; ABH.Shared.BalancingData.SkillBalancingData::get_EffectType
  6bda96:	mov    DWORD PTR [esp+0x3c],eax
  6bda9a:	mov    edi,DWORD PTR [ebp+0x8]
  6bda9d:	mov    eax,DWORD PTR [edi+0x3c]
  6bdaa0:	test   eax,eax
  6bdaa2:	je     6be186
  6bdaa8:	mov    ecx,DWORD PTR [eax]
  6bdaaa:	mov    edx,DWORD PTR [ecx+0x10c]
  6bdab0:	mov    ecx,DWORD PTR [ecx+0x110]
  6bdab6:	mov    DWORD PTR [esp+0x4],ecx
  6bdaba:	mov    DWORD PTR [esp],eax
  6bdabd:	call   edx
  6bdabf:	mov    DWORD PTR [esp+0x38],eax
  6bdac3:	mov    edi,DWORD PTR [ebp+0x8]
  6bdac6:	mov    eax,DWORD PTR [edi+0x3c]
  6bdac9:	test   eax,eax
  6bdacb:	je     6be190
  6bdad1:	mov    DWORD PTR [esp],eax
  6bdad4:	mov    DWORD PTR [esp+0x4],0x0
  6bdadc:	call   eb2617  ; ABH.GameDatas.Battle.SkillBattleDataBase::get_Model
  6bdae1:	test   eax,eax
  6bdae3:	je     6be19a
  6bdae9:	mov    DWORD PTR [esp],eax
  6bdaec:	call   6b291c  ; ABH.GameDatas.SkillGameData::get_SkillNameId
  6bdaf1:	mov    edi,eax
  6bdaf3:	lea    eax,[ebx+0x458a8]
  6bdaf9:	mov    eax,DWORD PTR [eax]
  6bdafb:	mov    DWORD PTR [esp],eax
  6bdafe:	call   20bfb2
  6bdb03:	mov    esi,eax
  6bdb05:	mov    DWORD PTR [esp+0x24],edi
  6bdb09:	mov    eax,DWORD PTR [esp+0x38]
  6bdb0d:	mov    DWORD PTR [esp+0x20],eax
  6bdb11:	mov    eax,DWORD PTR [esp+0x3c]
  6bdb15:	mov    DWORD PTR [esp+0x1c],eax
  6bdb19:	mov    eax,DWORD PTR [esp+0x40]
  6bdb1d:	mov    DWORD PTR [esp+0x18],eax
  6bdb21:	mov    eax,DWORD PTR [esp+0x44]
  6bdb25:	mov    DWORD PTR [esp+0x14],eax
  6bdb29:	mov    eax,DWORD PTR [esp+0x48]
  6bdb2d:	mov    DWORD PTR [esp+0x10],eax
  6bdb31:	mov    eax,DWORD PTR [esp+0x50]
  6bdb35:	mov    DWORD PTR [esp+0xc],eax
  6bdb39:	mov    eax,DWORD PTR [esp+0x64]
  6bdb3d:	mov    DWORD PTR [esp+0x8],eax
  6bdb41:	mov    eax,DWORD PTR [esp+0x4c]
  6bdb45:	mov    DWORD PTR [esp+0x4],eax
  6bdb49:	mov    DWORD PTR [esp],esi
  6bdb4c:	mov    DWORD PTR [esp+0x28],0x0
  6bdb54:	call   ebd4cc  ; ABH.GameDatas.Battle.BattleEffectGameData::.ctor
  6bdb59:	test   esi,esi
  6bdb5b:	je     6be1a7
  6bdb61:	mov    DWORD PTR [esp],esi
  6bdb64:	mov    DWORD PTR [esp+0x8],0x0
  6bdb6c:	mov    DWORD PTR [esp+0x4],0x0
  6bdb74:	call   ebe0cc  ; ABH.GameDatas.Battle.BattleEffectGameData::SetPersistanceAfterDefeat
  6bdb79:	test   eax,eax
  6bdb7b:	je     6be1b4
  6bdb81:	mov    DWORD PTR [esp],eax
  6bdb84:	mov    DWORD PTR [esp+0x8],0x0
  6bdb8c:	mov    DWORD PTR [esp+0x4],0x1
  6bdb94:	call   ebf8b0  ; ABH.GameDatas.Battle.BattleEffectGameData::AddEffect
  6bdb99:	jmp    6bd611
  6bdb9e:	mov    edi,DWORD PTR [ebp+0x8]
  6bdba1:	jmp    6be1c1
  6bdba6:	test   eax,eax
  6bdba8:	jne    6bebb9
  6bdbae:	lea    eax,[ebx+0x45df8]
  6bdbb4:	mov    eax,DWORD PTR [eax]
  6bdbb6:	mov    DWORD PTR [esp],eax
  6bdbb9:	call   20bfb2
  6bdbbe:	mov    esi,eax
  6bdbc0:	mov    DWORD PTR [esp],esi
  6bdbc3:	mov    DWORD PTR [esp+0x4],0x0
  6bdbcb:	call   124632e  ; System.Object::.ctor
  6bdbd0:	mov    DWORD PTR [edi+0x4c],esi
  6bdbd3:	test   esi,esi
  6bdbd5:	je     6bebc6
  6bdbdb:	mov    DWORD PTR [esi+0xc],edi
  6bdbde:	mov    eax,DWORD PTR [edi+0x4c]
  6bdbe1:	test   eax,eax
  6bdbe3:	je     6bebc6
  6bdbe9:	mov    ecx,DWORD PTR [edi+0xc]
  6bdbec:	mov    DWORD PTR [eax+0x8],ecx
  6bdbef:	mov    eax,DWORD PTR [edi+0x3c]
  6bdbf2:	test   eax,eax
  6bdbf4:	je     6bebc6
  6bdbfa:	mov    DWORD PTR [esp],eax
  6bdbfd:	mov    DWORD PTR [esp+0x4],0x0
  6bdc05:	call   eb2617  ; ABH.GameDatas.Battle.SkillBattleDataBase::get_Model
  6bdc0a:	test   eax,eax
  6bdc0c:	je     6bebc6
  6bdc12:	mov    eax,DWORD PTR [eax+0x8]
  6bdc15:	test   eax,eax
  6bdc17:	je     6bebc6
  6bdc1d:	mov    DWORD PTR [esp],eax
  6bdc20:	mov    DWORD PTR [esp+0x4],0x0
  6bdc28:	call   17030c1  ; ABH.Shared.BalancingData.SkillBalancingData::get_NameId
  6bdc2d:	mov    DWORD PTR [esp+0x64],eax
  6bdc31:	mov    edx,DWORD PTR [edi+0x8]
  6bdc34:	test   edx,edx
  6bdc36:	je     6bebc6
  6bdc3c:	lea    eax,[ebx+0x45874]
  6bdc42:	mov    DWORD PTR [esp+0x5c],eax
  6bdc46:	mov    eax,DWORD PTR [eax]
  6bdc48:	mov    ecx,DWORD PTR [edx]
  6bdc4a:	mov    DWORD PTR [esp+0x60],edx
  6bdc4e:	movzx  edx,WORD PTR [ecx+0xaa]
  6bdc55:	test   edx,edx
  6bdc57:	je     6bdc68
  6bdc59:	mov    esi,DWORD PTR [ecx+0x4c]
  6bdc5c:	xor    edi,edi
  6bdc5e:	cmp    DWORD PTR [esi+edi*8],eax
  6bdc61:	je     6bdc84
  6bdc63:	inc    edi
  6bdc64:	cmp    edi,edx
  6bdc66:	jb     6bdc5e
  6bdc68:	mov    DWORD PTR [esp+0x4],eax
  6bdc6c:	mov    esi,DWORD PTR [esp+0x60]
  6bdc70:	mov    DWORD PTR [esp],esi
  6bdc73:	mov    DWORD PTR [esp+0x8],0xb
  6bdc7b:	call   1c1964
  6bdc80:	mov    ecx,eax
  6bdc82:	jmp    6bdc93
  6bdc84:	mov    eax,DWORD PTR [esi+edi*8+0x4]
  6bdc88:	lea    ecx,[ecx+eax*8+0x10c]
  6bdc8f:	mov    esi,DWORD PTR [esp+0x60]
  6bdc93:	mov    eax,DWORD PTR [ecx+0x4]
  6bdc96:	mov    DWORD PTR [esp+0x4],eax
  6bdc9a:	mov    DWORD PTR [esp],esi
  6bdc9d:	call   DWORD PTR [ecx]
  6bdc9f:	mov    edi,eax
  6bdca1:	lea    eax,[ebx+0x430e4]
  6bdca7:	mov    eax,DWORD PTR [eax]
  6bdca9:	test   BYTE PTR [eax+0xb2],0x1
  6bdcb0:	je     6bdcc0
  6bdcb2:	cmp    DWORD PTR [eax+0x60],0x0
  6bdcb6:	jne    6bdcc0
  6bdcb8:	mov    DWORD PTR [esp],eax
  6bdcbb:	call   1db0b8
  6bdcc0:	lea    eax,[ebx+0x56b98]  ; literal "Trigger support skill: "
  6bdcc6:	mov    eax,DWORD PTR [eax]
  6bdcc8:	lea    ecx,[ebx+0x56b9c]  ; literal "; Target: "
  6bdcce:	mov    ecx,DWORD PTR [ecx]
  6bdcd0:	mov    DWORD PTR [esp+0x10],edi
  6bdcd4:	mov    DWORD PTR [esp+0xc],ecx
  6bdcd8:	mov    ecx,DWORD PTR [esp+0x64]
  6bdcdc:	mov    DWORD PTR [esp+0x8],ecx
  6bdce0:	mov    DWORD PTR [esp+0x4],eax
  6bdce4:	mov    DWORD PTR [esp+0x14],0x0
  6bdcec:	mov    DWORD PTR [esp],0x0
  6bdcf3:	call   cc1627  ; System.String::Concat
  6bdcf8:	mov    DWORD PTR [esp+0x4],eax
  6bdcfc:	mov    DWORD PTR [esp+0x8],0x0
  6bdd04:	mov    DWORD PTR [esp],0x0
  6bdd0b:	call   1068c69  ; DebugLog::Log
  6bdd10:	mov    esi,DWORD PTR [ebp+0x8]
  6bdd13:	mov    eax,DWORD PTR [esi+0x4c]
  6bdd16:	test   eax,eax
  6bdd18:	je     6bebc6
  6bdd1e:	mov    ecx,DWORD PTR [esi+0x3c]
  6bdd21:	test   ecx,ecx
  6bdd23:	je     6bebc6
  6bdd29:	mov    eax,DWORD PTR [eax+0x8]
  6bdd2c:	mov    DWORD PTR [ecx+0x30],eax
  6bdd2f:	mov    eax,DWORD PTR [esi+0x3c]
  6bdd32:	test   eax,eax
  6bdd34:	je     6bebc6
  6bdd3a:	mov    DWORD PTR [esp],eax
  6bdd3d:	mov    DWORD PTR [esp+0x4],0x0
  6bdd45:	call   eb2617  ; ABH.GameDatas.Battle.SkillBattleDataBase::get_Model
  6bdd4a:	test   eax,eax
  6bdd4c:	je     6bebc6
  6bdd52:	mov    DWORD PTR [esp],eax
  6bdd55:	call   6b143c  ; ABH.GameDatas.SkillGameData::get_SkillParameters
  6bdd5a:	test   eax,eax
  6bdd5c:	je     6bebc6
  6bdd62:	lea    ecx,[ebx+0x538b4]  ; literal "all"
  6bdd68:	mov    ecx,DWORD PTR [ecx]
  6bdd6a:	lea    edx,[ebx+0x4a014]
  6bdd70:	mov    edx,DWORD PTR [edx]
  6bdd72:	mov    DWORD PTR [esp+0x8],edx
  6bdd76:	mov    DWORD PTR [esp+0x4],ecx
  6bdd7a:	mov    DWORD PTR [esp],eax
  6bdd7d:	call   61e326  ; shared address: System.Collections.Generic.Dictionary`2<string, float>::ContainsKey | System.Collections.Generic.Dictionary`2<object, float>::ContainsKey
  6bdd82:	mov    BYTE PTR [esp+0x64],al
  6bdd86:	mov    edi,DWORD PTR [esi+0x3c]
  6bdd89:	lea    eax,[ebx+0x45890]
  6bdd8f:	mov    eax,DWORD PTR [eax]
  6bdd91:	mov    DWORD PTR [esp],eax
  6bdd94:	call   20bfb2
  6bdd99:	mov    esi,eax
  6bdd9b:	lea    eax,[ebx+0x4a074]
  6bdda1:	mov    eax,DWORD PTR [eax]
  6bdda3:	mov    DWORD PTR [esp+0x4],eax
  6bdda7:	mov    DWORD PTR [esp],esi
  6bddaa:	call   4c15d9  ; shared address: System.Collections.Generic.List`1<object>::.ctor | System.Collections.Generic.List`1<string>::.ctor | System.Collections.Generic.List`1<System.Configuration.ConfigurationProperty>::.ctor | +191 other aliases
  6bddaf:	cmp    BYTE PTR [esp+0x64],0x0
  6bddb4:	je     6bdea1
  6bddba:	test   edi,edi
  6bddbc:	je     6bebc6
  6bddc2:	mov    DWORD PTR [edi+0x34],esi
  6bddc5:	mov    edx,DWORD PTR [ebp+0x8]
  6bddc8:	mov    eax,DWORD PTR [edx+0x3c]
  6bddcb:	test   eax,eax
  6bddcd:	je     6bebc6
  6bddd3:	mov    ecx,DWORD PTR [edx+0x10]
  6bddd6:	test   ecx,ecx
  6bddd8:	je     6bebc6
  6bddde:	mov    eax,DWORD PTR [eax+0x34]
  6bdde1:	mov    DWORD PTR [esp+0x64],eax
  6bdde5:	mov    eax,DWORD PTR [ecx+0x58]
  6bdde8:	mov    DWORD PTR [esp+0x60],eax
  6bddec:	mov    eax,DWORD PTR [edx+0x4c]
  6bddef:	mov    DWORD PTR [esp+0x58],eax
  6bddf3:	lea    eax,[ebx+0x4a7dc]
  6bddf9:	mov    edi,DWORD PTR [eax]
  6bddfb:	lea    eax,[ebx+0x4588c]
  6bde01:	mov    eax,DWORD PTR [eax]
  6bde03:	mov    DWORD PTR [esp],eax
  6bde06:	call   20bfb2
  6bde0b:	mov    esi,eax
  6bde0d:	mov    DWORD PTR [esp+0x98],edi
  6bde14:	lea    eax,[ebx+0x4a054]
  6bde1a:	mov    eax,DWORD PTR [eax]
  6bde1c:	mov    DWORD PTR [esp+0xc],eax
  6bde20:	mov    eax,DWORD PTR [esp+0x98]
  6bde27:	mov    DWORD PTR [esp+0x8],eax
  6bde2b:	mov    eax,DWORD PTR [esp+0x58]
  6bde2f:	mov    DWORD PTR [esp+0x4],eax
  6bde33:	mov    DWORD PTR [esp],esi
  6bde36:	call   159e10c  ; shared address: System.Func`2<System.Reflection.MemberInfo, bool>::.ctor | System.Func`2<System.Reflection.ConstructorInfo, bool>::.ctor | System.Func`2<System.Reflection.FieldInfo, bool>::.ctor | +68 other aliases
  6bde3b:	lea    eax,[ebx+0x4a058]
  6bde41:	mov    eax,DWORD PTR [eax]
  6bde43:	mov    DWORD PTR [esp+0xc],eax
  6bde47:	mov    DWORD PTR [esp+0x8],esi
  6bde4b:	mov    eax,DWORD PTR [esp+0x60]
  6bde4f:	mov    DWORD PTR [esp+0x4],eax
  6bde53:	mov    DWORD PTR [esp],0x0
  6bde5a:	call   9c0237  ; shared address: System.Linq.Enumerable::Where | System.Linq.Enumerable::Where | System.Linq.Enumerable::Where | +38 other aliases
  6bde5f:	lea    ecx,[ebx+0x4a080]
  6bde65:	mov    ecx,DWORD PTR [ecx]
  6bde67:	mov    DWORD PTR [esp+0x8],ecx
  6bde6b:	mov    DWORD PTR [esp+0x4],eax
  6bde6f:	mov    DWORD PTR [esp],0x0
  6bde76:	call   9c7738  ; shared address: System.Linq.Enumerable::ToList | System.Linq.Enumerable::ToList | System.Linq.Enumerable::ToList | +48 other aliases
  6bde7b:	mov    edx,DWORD PTR [esp+0x64]
  6bde7f:	test   edx,edx
  6bde81:	je     6bebc6
  6bde87:	lea    ecx,[ebx+0x4a084]
  6bde8d:	mov    ecx,DWORD PTR [ecx]
  6bde8f:	mov    DWORD PTR [esp+0x8],ecx
  6bde93:	mov    DWORD PTR [esp+0x4],eax
  6bde97:	mov    DWORD PTR [esp],edx
  6bde9a:	call   4c29d3  ; shared address: System.Collections.Generic.List`1<object>::AddRange | System.Collections.Generic.List`1<System.Runtime.Serialization.DataMemberInfo>::AddRange | System.Collections.Generic.List`1<System.Reflection.MemberInfo>::AddRange | +15 other aliases
  6bde9f:	jmp    6bded2
  6bdea1:	test   esi,esi
  6bdea3:	je     6bebc6
  6bdea9:	mov    eax,DWORD PTR [ebp+0x8]
  6bdeac:	mov    eax,DWORD PTR [eax+0x8]
  6bdeaf:	lea    ecx,[ebx+0x4a078]
  6bdeb5:	mov    ecx,DWORD PTR [ecx]
  6bdeb7:	mov    DWORD PTR [esp+0x8],ecx
  6bdebb:	mov    DWORD PTR [esp+0x4],eax
  6bdebf:	mov    DWORD PTR [esp],esi
  6bdec2:	call   4c23b4  ; shared address: System.Collections.Generic.List`1<object>::Add | System.Collections.Generic.List`1<string>::Add | System.Collections.Generic.List`1<System.Configuration.ConfigurationProperty>::Add | +157 other aliases
  6bdec7:	test   edi,edi
  6bdec9:	je     6bebc6
  6bdecf:	mov    DWORD PTR [edi+0x34],esi
  6bded2:	mov    esi,DWORD PTR [ebp+0x8]
  6bded5:	mov    DWORD PTR [esi+0x14],0x0
  6bdedc:	mov    eax,DWORD PTR [esi+0x3c]
  6bdedf:	test   eax,eax
  6bdee1:	je     6bebc6
  6bdee7:	mov    ecx,DWORD PTR [eax+0xc]
  6bdeea:	mov    DWORD PTR [esp+0x8],ecx
  6bdeee:	mov    DWORD PTR [esp],eax
  6bdef1:	mov    DWORD PTR [esp+0x10],0x0
  6bdef9:	mov    DWORD PTR [esp+0xc],0x0
  6bdf01:	mov    DWORD PTR [esp+0x4],0x0
  6bdf09:	call   eb2a30  ; ABH.GameDatas.Battle.SkillBattleDataBase::SpawnVisualEffects
  6bdf0e:	mov    eax,DWORD PTR [esi+0x4c]
  6bdf11:	test   eax,eax
  6bdf13:	je     6bebc6
  6bdf19:	mov    esi,DWORD PTR [eax+0x8]
  6bdf1c:	test   esi,esi
  6bdf1e:	je     6bebc6
  6bdf24:	mov    eax,DWORD PTR [esp+0x5c]
  6bdf28:	mov    eax,DWORD PTR [eax]
  6bdf2a:	mov    ecx,DWORD PTR [esi]
  6bdf2c:	mov    DWORD PTR [esp+0x64],ecx
  6bdf30:	movzx  edx,WORD PTR [ecx+0xaa]
  6bdf37:	test   edx,edx
  6bdf39:	je     6bdf4e
  6bdf3b:	mov    ecx,DWORD PTR [esp+0x64]
  6bdf3f:	mov    edi,DWORD PTR [ecx+0x4c]
  6bdf42:	xor    ecx,ecx
  6bdf44:	cmp    DWORD PTR [edi+ecx*8],eax
  6bdf47:	je     6bdf66
  6bdf49:	inc    ecx
  6bdf4a:	cmp    ecx,edx
  6bdf4c:	jb     6bdf44
  6bdf4e:	mov    DWORD PTR [esp+0x4],eax
  6bdf52:	mov    DWORD PTR [esp],esi
  6bdf55:	mov    DWORD PTR [esp+0x8],0x11
  6bdf5d:	call   1c1964
  6bdf62:	mov    ecx,eax
  6bdf64:	jmp    6bdf75
  6bdf66:	mov    eax,DWORD PTR [edi+ecx*8+0x4]
  6bdf6a:	mov    ecx,DWORD PTR [esp+0x64]
  6bdf6e:	lea    ecx,[ecx+eax*8+0x13c]
  6bdf75:	mov    eax,DWORD PTR [ecx+0x4]
  6bdf78:	mov    DWORD PTR [esp+0x4],eax
  6bdf7c:	mov    DWORD PTR [esp],esi
  6bdf7f:	call   DWORD PTR [ecx]
  6bdf81:	test   eax,eax
  6bdf83:	mov    edi,DWORD PTR [ebp+0x8]
  6bdf86:	je     6bebc6
  6bdf8c:	mov    DWORD PTR [esp],eax
  6bdf8f:	mov    DWORD PTR [esp+0x4],0x0
  6bdf97:	call   8df02e  ; CharacterControllerBattleGroundBase::PlaySupportAnimation
  6bdf9c:	fstp   TBYTE PTR [esp+0x64]
  6bdfa0:	lea    eax,[ebx+0x45664]
  6bdfa6:	mov    eax,DWORD PTR [eax]
  6bdfa8:	mov    DWORD PTR [esp],eax
  6bdfab:	call   20bfb2
  6bdfb0:	mov    esi,eax
  6bdfb2:	fld    TBYTE PTR [esp+0x64]
  6bdfb6:	fstp   DWORD PTR [esp+0x4]
  6bdfba:	mov    DWORD PTR [esp],esi
  6bdfbd:	mov    DWORD PTR [esp+0x8],0x0
  6bdfc5:	call   177a9d1  ; UnityEngine.WaitForSeconds::.ctor
  6bdfca:	mov    DWORD PTR [edi+0x40],esi
  6bdfcd:	mov    al,0x1
  6bdfcf:	cmp    BYTE PTR [edi+0x44],0x0
  6bdfd3:	jne    6bebbb
  6bdfd9:	mov    DWORD PTR [edi+0x48],0x1
  6bdfe0:	jmp    6bebbb
  6bdfe5:	lea    eax,[ebx+0x4a234]
  6bdfeb:	mov    eax,DWORD PTR [eax]
  6bdfed:	mov    DWORD PTR [esp+0x4],eax
  6bdff1:	mov    eax,DWORD PTR [esp+0x60]
  6bdff5:	mov    DWORD PTR [esp],eax
  6bdff8:	call   447df6
  6bdffd:	mov    edi,DWORD PTR [ebp+0x8]
  6be000:	jmp    6be1fd
  6be005:	call   1fbc48
  6be00a:	call   6b106a
  6be00f:	call   1fbc48
  6be014:	call   6b106a
  6be019:	mov    edi,DWORD PTR [ebp+0x8]
  6be01c:	call   1fbc48
  6be021:	call   6b106a
  6be026:	mov    edi,DWORD PTR [ebp+0x8]
  6be029:	call   1fbc48
  6be02e:	call   6b106a
  6be033:	mov    edi,DWORD PTR [ebp+0x8]
  6be036:	call   1fbc48
  6be03b:	call   6b106a
  6be040:	mov    edi,DWORD PTR [ebp+0x8]
  6be043:	call   1fbc48
  6be048:	call   6b106a
  6be04d:	mov    edi,DWORD PTR [ebp+0x8]
  6be050:	call   1fbc48
  6be055:	call   6b106a
  6be05a:	call   1fbc48
  6be05f:	call   6b106a
  6be064:	mov    edi,DWORD PTR [ebp+0x8]
  6be067:	call   1fbc48
  6be06c:	call   6b106a
  6be071:	mov    edi,DWORD PTR [ebp+0x8]
  6be074:	call   1fbc48
  6be079:	call   6b106a
  6be07e:	mov    edi,DWORD PTR [ebp+0x8]
  6be081:	call   1fbc48
  6be086:	call   6b106a
  6be08b:	mov    edi,DWORD PTR [ebp+0x8]
  6be08e:	call   1fbc48
  6be093:	call   6b106a
  6be098:	mov    edi,DWORD PTR [ebp+0x8]
  6be09b:	call   1fbc48
  6be0a0:	call   6b106a
  6be0a5:	mov    edi,DWORD PTR [ebp+0x8]
  6be0a8:	call   1fbc48
  6be0ad:	call   6b106a
  6be0b2:	mov    edi,DWORD PTR [ebp+0x8]
  6be0b5:	call   1fbc48
  6be0ba:	call   6b106a
  6be0bf:	mov    edi,DWORD PTR [ebp+0x8]
  6be0c2:	call   1fbc48
  6be0c7:	call   6b106a
  6be0cc:	mov    edi,DWORD PTR [ebp+0x8]
  6be0cf:	call   1fbc48
  6be0d4:	call   6b106a
  6be0d9:	mov    edi,DWORD PTR [ebp+0x8]
  6be0dc:	call   1fbc48
  6be0e1:	call   6b106a
  6be0e6:	mov    edi,DWORD PTR [ebp+0x8]
  6be0e9:	call   1fbc48
  6be0ee:	call   6b106a
  6be0f3:	mov    edi,DWORD PTR [ebp+0x8]
  6be0f6:	call   1fbc48
  6be0fb:	call   6b106a
  6be100:	mov    edi,DWORD PTR [ebp+0x8]
  6be103:	call   1fbc48
  6be108:	call   6b106a
  6be10d:	mov    edi,DWORD PTR [ebp+0x8]
  6be110:	call   1fbc48
  6be115:	call   6b106a
  6be11a:	call   1fbc48
  6be11f:	call   6b106a
  6be124:	mov    edi,DWORD PTR [ebp+0x8]
  6be127:	call   1fbc48
  6be12c:	call   6b106a
  6be131:	mov    edi,DWORD PTR [ebp+0x8]
  6be134:	call   1fbc48
  6be139:	call   6b106a
  6be13e:	call   1fbc48
  6be143:	call   6b106a
  6be148:	mov    edi,DWORD PTR [ebp+0x8]
  6be14b:	call   1fbc48
  6be150:	call   6b106a
  6be155:	mov    edi,DWORD PTR [ebp+0x8]
  6be158:	call   1fbc48
  6be15d:	call   6b106a
  6be162:	call   1fbc48
  6be167:	call   6b106a
  6be16c:	mov    edi,DWORD PTR [ebp+0x8]
  6be16f:	call   1fbc48
  6be174:	call   6b106a
  6be179:	mov    edi,DWORD PTR [ebp+0x8]
  6be17c:	call   1fbc48
  6be181:	call   6b106a
  6be186:	call   1fbc48
  6be18b:	call   6b106a
  6be190:	call   1fbc48
  6be195:	call   6b106a
  6be19a:	mov    edi,DWORD PTR [ebp+0x8]
  6be19d:	call   1fbc48
  6be1a2:	call   6b106a
  6be1a7:	mov    edi,DWORD PTR [ebp+0x8]
  6be1aa:	call   1fbc48
  6be1af:	call   6b106a
  6be1b4:	mov    edi,DWORD PTR [ebp+0x8]
  6be1b7:	call   1fbc48
  6be1bc:	jmp    6bebd8
  6be1c1:	cmp    edx,0x1
  6be1c4:	jne    6bebd0
  6be1ca:	mov    DWORD PTR [esp],eax
  6be1cd:	call   1ba3f0
  6be1d2:	mov    esi,DWORD PTR [eax]
  6be1d4:	call   1b9ce0
  6be1d9:	lea    eax,[ebx+0x4a234]
  6be1df:	mov    eax,DWORD PTR [eax]
  6be1e1:	mov    DWORD PTR [esp+0x4],eax
  6be1e5:	mov    eax,DWORD PTR [esp+0x60]
  6be1e9:	mov    DWORD PTR [esp],eax
  6be1ec:	call   447df6
  6be1f1:	test   esi,esi
  6be1f3:	je     6be1fd
  6be1f5:	mov    DWORD PTR [esp],esi
  6be1f8:	call   1fbb20
  6be1fd:	mov    eax,DWORD PTR [edi+0x3c]
  6be200:	mov    DWORD PTR [esp+0x64],eax
  6be204:	lea    eax,[ebx+0x45890]
  6be20a:	mov    eax,DWORD PTR [eax]
  6be20c:	mov    DWORD PTR [esp],eax
  6be20f:	call   20bfb2
  6be214:	mov    esi,eax
  6be216:	lea    eax,[ebx+0x4a074]
  6be21c:	mov    eax,DWORD PTR [eax]
  6be21e:	mov    DWORD PTR [esp+0x4],eax
  6be222:	mov    DWORD PTR [esp],esi
  6be225:	call   4c15d9  ; shared address: System.Collections.Generic.List`1<object>::.ctor | System.Collections.Generic.List`1<string>::.ctor | System.Collections.Generic.List`1<System.Configuration.ConfigurationProperty>::.ctor | +191 other aliases
  6be22a:	mov    eax,DWORD PTR [esp+0x64]
  6be22e:	test   eax,eax
  6be230:	je     6bebc6
  6be236:	mov    DWORD PTR [eax+0x34],esi
  6be239:	mov    eax,DWORD PTR [edi+0x3c]
  6be23c:	test   eax,eax
  6be23e:	je     6bebc6
  6be244:	mov    ecx,DWORD PTR [edi+0x10]
  6be247:	test   ecx,ecx
  6be249:	je     6bebc6
  6be24f:	mov    eax,DWORD PTR [eax+0x34]
  6be252:	mov    DWORD PTR [esp+0x64],eax
  6be256:	mov    eax,DWORD PTR [ecx+0x58]
  6be259:	mov    DWORD PTR [esp+0x60],eax
  6be25d:	mov    eax,DWORD PTR [edi+0x4c]
  6be260:	mov    DWORD PTR [esp+0x58],eax
  6be264:	lea    eax,[ebx+0x4a7e0]
  6be26a:	mov    edi,DWORD PTR [eax]
  6be26c:	lea    eax,[ebx+0x4588c]
  6be272:	mov    eax,DWORD PTR [eax]
  6be274:	mov    DWORD PTR [esp],eax
  6be277:	call   20bfb2
  6be27c:	mov    esi,eax
  6be27e:	mov    DWORD PTR [esp+0x80],edi
  6be285:	lea    eax,[ebx+0x4a054]
  6be28b:	mov    eax,DWORD PTR [eax]
  6be28d:	mov    DWORD PTR [esp+0xc],eax
  6be291:	mov    eax,DWORD PTR [esp+0x80]
  6be298:	mov    DWORD PTR [esp+0x8],eax
  6be29c:	mov    eax,DWORD PTR [esp+0x58]
  6be2a0:	mov    DWORD PTR [esp+0x4],eax
  6be2a4:	mov    DWORD PTR [esp],esi
  6be2a7:	call   159e10c  ; shared address: System.Func`2<System.Reflection.MemberInfo, bool>::.ctor | System.Func`2<System.Reflection.ConstructorInfo, bool>::.ctor | System.Func`2<System.Reflection.FieldInfo, bool>::.ctor | +68 other aliases
  6be2ac:	lea    eax,[ebx+0x4a058]
  6be2b2:	mov    eax,DWORD PTR [eax]
  6be2b4:	mov    DWORD PTR [esp+0xc],eax
  6be2b8:	mov    DWORD PTR [esp+0x8],esi
  6be2bc:	mov    eax,DWORD PTR [esp+0x60]
  6be2c0:	mov    DWORD PTR [esp+0x4],eax
  6be2c4:	mov    DWORD PTR [esp],0x0
  6be2cb:	call   9c0237  ; shared address: System.Linq.Enumerable::Where | System.Linq.Enumerable::Where | System.Linq.Enumerable::Where | +38 other aliases
  6be2d0:	lea    ecx,[ebx+0x4a080]
  6be2d6:	mov    ecx,DWORD PTR [ecx]
  6be2d8:	mov    DWORD PTR [esp+0x8],ecx
  6be2dc:	mov    DWORD PTR [esp+0x4],eax
  6be2e0:	mov    DWORD PTR [esp],0x0
  6be2e7:	call   9c7738  ; shared address: System.Linq.Enumerable::ToList | System.Linq.Enumerable::ToList | System.Linq.Enumerable::ToList | +48 other aliases
  6be2ec:	mov    edx,DWORD PTR [esp+0x64]
  6be2f0:	test   edx,edx
  6be2f2:	je     6bebc6
  6be2f8:	lea    ecx,[ebx+0x4a084]
  6be2fe:	mov    ecx,DWORD PTR [ecx]
  6be300:	mov    DWORD PTR [esp+0x8],ecx
  6be304:	mov    DWORD PTR [esp+0x4],eax
  6be308:	mov    DWORD PTR [esp],edx
  6be30b:	call   4c29d3  ; shared address: System.Collections.Generic.List`1<object>::AddRange | System.Collections.Generic.List`1<System.Runtime.Serialization.DataMemberInfo>::AddRange | System.Collections.Generic.List`1<System.Reflection.MemberInfo>::AddRange | +15 other aliases
  6be310:	mov    eax,DWORD PTR [ebp+0x8]
  6be313:	mov    ecx,eax
  6be315:	mov    eax,DWORD PTR [ecx+0x3c]
  6be318:	test   eax,eax
  6be31a:	mov    esi,ecx
  6be31c:	je     6bebc6
  6be322:	mov    eax,DWORD PTR [eax+0x34]
  6be325:	test   eax,eax
  6be327:	je     6bebc6
  6be32d:	mov    ecx,DWORD PTR [esp+0x54]
  6be331:	mov    ecx,DWORD PTR [ecx]
  6be333:	mov    DWORD PTR [esp+0x8],ecx
  6be337:	mov    DWORD PTR [esp+0x4],eax
  6be33b:	lea    eax,[esp+0x70]
  6be33f:	mov    DWORD PTR [esp],eax
  6be342:	call   4c350f  ; shared address: System.Collections.Generic.List`1<object>::GetEnumerator | System.Collections.Generic.List`1<System.Configuration.ConfigurationProperty>::GetEnumerator | System.Collections.Generic.List`1<System.Net.Cookie>::GetEnumerator | +129 other aliases
  6be347:	sub    esp,0x4
  6be34a:	lea    eax,[esi+0x28]
  6be34d:	mov    DWORD PTR [esp+0x64],eax
  6be351:	movsd  xmm0,QWORD PTR [esp+0x70]
  6be357:	movsd  xmm1,QWORD PTR [esp+0x78]
  6be35d:	movsd  QWORD PTR [esi+0x30],xmm1
  6be362:	movsd  QWORD PTR [esi+0x28],xmm0
  6be367:	mov    eax,DWORD PTR [esp+0x5c]
  6be36b:	mov    eax,DWORD PTR [eax]
  6be36d:	mov    DWORD PTR [esp+0x4],eax
  6be371:	mov    eax,DWORD PTR [esp+0x64]
  6be375:	mov    DWORD PTR [esp],eax
  6be378:	call   447e4e
  6be37d:	test   al,al
  6be37f:	je     6be9fd
  6be385:	lea    eax,[ebx+0x4a22c]
  6be38b:	mov    eax,DWORD PTR [eax]
  6be38d:	mov    DWORD PTR [esp+0x4],eax
  6be391:	mov    eax,DWORD PTR [esp+0x64]
  6be395:	mov    DWORD PTR [esp],eax
  6be398:	call   447f1e
  6be39d:	mov    ecx,eax
  6be39f:	test   ecx,ecx
  6be3a1:	je     6bea0d
  6be3a7:	lea    eax,[ebx+0x45874]
  6be3ad:	mov    DWORD PTR [esp+0x58],eax
  6be3b1:	mov    eax,DWORD PTR [eax]
  6be3b3:	mov    DWORD PTR [esp+0x60],ecx
  6be3b7:	mov    ecx,DWORD PTR [ecx]
  6be3b9:	movzx  edx,WORD PTR [ecx+0xaa]
  6be3c0:	test   edx,edx
  6be3c2:	je     6be3d3
  6be3c4:	mov    esi,DWORD PTR [ecx+0x4c]
  6be3c7:	xor    edi,edi
  6be3c9:	cmp    DWORD PTR [esi+edi*8],eax
  6be3cc:	je     6be3ed
  6be3ce:	inc    edi
  6be3cf:	cmp    edi,edx
  6be3d1:	jb     6be3c9
  6be3d3:	mov    DWORD PTR [esp+0x4],eax
  6be3d7:	mov    eax,DWORD PTR [esp+0x60]
  6be3db:	mov    DWORD PTR [esp],eax
  6be3de:	mov    DWORD PTR [esp+0x8],0x13
  6be3e6:	call   1c1964
  6be3eb:	jmp    6be3f8
  6be3ed:	mov    eax,DWORD PTR [esi+edi*8+0x4]
  6be3f1:	lea    eax,[ecx+eax*8+0x14c]
  6be3f8:	mov    ecx,DWORD PTR [eax]
  6be3fa:	mov    eax,DWORD PTR [eax+0x4]
  6be3fd:	mov    DWORD PTR [esp+0x4],eax
  6be401:	mov    eax,DWORD PTR [esp+0x60]
  6be405:	mov    DWORD PTR [esp],eax
  6be408:	call   ecx
  6be40a:	test   al,al
  6be40c:	jne    6be367
  6be412:	lea    eax,[ebx+0x45290]
  6be418:	mov    eax,DWORD PTR [eax]
  6be41a:	mov    DWORD PTR [esp],eax
  6be41d:	call   20bfb2
  6be422:	mov    esi,eax
  6be424:	lea    eax,[ebx+0x49708]
  6be42a:	mov    eax,DWORD PTR [eax]
  6be42c:	mov    DWORD PTR [esp+0x4],eax
  6be430:	mov    DWORD PTR [esp],esi
  6be433:	call   4d21ef  ; System.Collections.Generic.List`1<float>::.ctor
  6be438:	test   esi,esi
  6be43a:	je     6bea1a
  6be440:	lea    eax,[ebx+0x4970c]
  6be446:	mov    eax,DWORD PTR [eax]
  6be448:	mov    DWORD PTR [esp+0x8],eax
  6be44c:	mov    DWORD PTR [esp],esi
  6be44f:	mov    DWORD PTR [esp+0x4],0x3f800000
  6be457:	call   4d30f2  ; System.Collections.Generic.List`1<float>::Add
  6be45c:	mov    edi,DWORD PTR [ebp+0x8]
  6be45f:	mov    eax,DWORD PTR [edi+0x4c]
  6be462:	test   eax,eax
  6be464:	je     6bea27
  6be46a:	mov    ecx,DWORD PTR [edi+0x8]
  6be46d:	mov    DWORD PTR [esp+0x50],ecx
  6be471:	mov    eax,DWORD PTR [eax+0x8]
  6be474:	mov    DWORD PTR [esp+0x4c],eax
  6be478:	lea    eax,[ebx+0x4589c]
  6be47e:	mov    eax,DWORD PTR [eax]
  6be480:	mov    DWORD PTR [esp],eax
  6be483:	call   20bfb2
  6be488:	mov    DWORD PTR [esp+0x54],eax
  6be48c:	lea    eax,[ebx+0x4a138]
  6be492:	mov    eax,DWORD PTR [eax]
  6be494:	mov    DWORD PTR [esp+0x4],eax
  6be498:	mov    eax,DWORD PTR [esp+0x54]
  6be49c:	mov    DWORD PTR [esp],eax
  6be49f:	call   4c15d9  ; shared address: System.Collections.Generic.List`1<object>::.ctor | System.Collections.Generic.List`1<string>::.ctor | System.Collections.Generic.List`1<System.Configuration.ConfigurationProperty>::.ctor | +191 other aliases
  6be4a4:	lea    eax,[ebx+0x454a8]
  6be4aa:	mov    eax,DWORD PTR [eax]
  6be4ac:	mov    DWORD PTR [esp],eax
  6be4af:	call   20bfb2
  6be4b4:	mov    edi,eax
  6be4b6:	mov    DWORD PTR [esp],edi
  6be4b9:	mov    DWORD PTR [esp+0x4],0x0
  6be4c1:	call   179b034  ; ABH.Shared.Models.Generic.BattleEffect::.ctor
  6be4c6:	test   edi,edi
  6be4c8:	je     6bea31
  6be4ce:	mov    DWORD PTR [esp],edi
  6be4d1:	mov    DWORD PTR [esp+0x8],0x0
  6be4d9:	mov    DWORD PTR [esp+0x4],0x2
  6be4e1:	call   179affe  ; ABH.Shared.Models.Generic.BattleEffect::set_AfflicionType
  6be4e6:	mov    DWORD PTR [esp],edi
  6be4e9:	mov    DWORD PTR [esp+0x8],0x0
  6be4f1:	mov    DWORD PTR [esp+0x4],0x3
  6be4f9:	call   179af4f  ; ABH.Shared.Models.Generic.BattleEffect::set_EffectTrigger
  6be4fe:	mov    DWORD PTR [esp],edi
  6be501:	mov    DWORD PTR [esp+0x8],0x0
  6be509:	mov    DWORD PTR [esp+0x4],0x9
  6be511:	call   179af2c  ; ABH.Shared.Models.Generic.BattleEffect::set_EffectType
  6be516:	mov    DWORD PTR [esp+0x4],esi
  6be51a:	mov    DWORD PTR [esp],edi
  6be51d:	mov    DWORD PTR [esp+0x8],0x0
  6be525:	call   179af95  ; ABH.Shared.Models.Generic.BattleEffect::set_Values
  6be52a:	mov    eax,DWORD PTR [ebp+0x8]
  6be52d:	mov    eax,DWORD PTR [eax+0x3c]
  6be530:	test   eax,eax
  6be532:	je     6bea3e
  6be538:	mov    DWORD PTR [esp],eax
  6be53b:	mov    DWORD PTR [esp+0x4],0x0
  6be543:	call   eb2617  ; ABH.GameDatas.Battle.SkillBattleDataBase::get_Model
  6be548:	test   eax,eax
  6be54a:	je     6bea4b
  6be550:	mov    eax,DWORD PTR [eax+0x8]
  6be553:	test   eax,eax
  6be555:	je     6bea58
  6be55b:	mov    DWORD PTR [esp],eax
  6be55e:	mov    DWORD PTR [esp+0x4],0x0
  6be566:	call   1703170  ; ABH.Shared.BalancingData.SkillBalancingData::get_EffectDuration
  6be56b:	mov    DWORD PTR [esp+0x4],eax
  6be56f:	mov    DWORD PTR [esp],edi
  6be572:	mov    DWORD PTR [esp+0x8],0x0
  6be57a:	call   179af72  ; ABH.Shared.Models.Generic.BattleEffect::set_Duration
  6be57f:	mov    eax,DWORD PTR [ebp+0x8]
  6be582:	mov    eax,DWORD PTR [eax+0x3c]
  6be585:	test   eax,eax
  6be587:	je     6bea65
  6be58d:	mov    DWORD PTR [esp],eax
  6be590:	mov    DWORD PTR [esp+0x4],0x0
  6be598:	call   eb2617  ; ABH.GameDatas.Battle.SkillBattleDataBase::get_Model
  6be59d:	test   eax,eax
  6be59f:	je     6bea72
  6be5a5:	mov    eax,DWORD PTR [eax+0x8]
  6be5a8:	test   eax,eax
  6be5aa:	je     6bea7f
  6be5b0:	mov    DWORD PTR [esp],eax
  6be5b3:	mov    DWORD PTR [esp+0x4],0x0
  6be5bb:	call   17032ad  ; ABH.Shared.BalancingData.SkillBalancingData::get_EffectIconAssetId
  6be5c0:	mov    DWORD PTR [esp+0x4],eax
  6be5c4:	mov    DWORD PTR [esp],edi
  6be5c7:	mov    DWORD PTR [esp+0x8],0x0
  6be5cf:	call   179afdb  ; ABH.Shared.Models.Generic.BattleEffect::set_EffectAssetId
  6be5d4:	mov    eax,DWORD PTR [ebp+0x8]
  6be5d7:	mov    eax,DWORD PTR [eax+0x3c]
  6be5da:	test   eax,eax
  6be5dc:	je     6bea8c
  6be5e2:	mov    DWORD PTR [esp],eax
  6be5e5:	mov    DWORD PTR [esp+0x4],0x0
  6be5ed:	call   eb2617  ; ABH.GameDatas.Battle.SkillBattleDataBase::get_Model
  6be5f2:	test   eax,eax
  6be5f4:	je     6bea99
  6be5fa:	mov    eax,DWORD PTR [eax+0x8]
  6be5fd:	test   eax,eax
  6be5ff:	je     6beaa6
  6be605:	mov    DWORD PTR [esp],eax
  6be608:	mov    DWORD PTR [esp+0x4],0x0
  6be610:	call   170328a  ; ABH.Shared.BalancingData.SkillBalancingData::get_EffectIconAtlasId
  6be615:	mov    DWORD PTR [esp+0x4],eax
  6be619:	mov    DWORD PTR [esp],edi
  6be61c:	mov    DWORD PTR [esp+0x8],0x0
  6be624:	call   179afb8  ; ABH.Shared.Models.Generic.BattleEffect::set_EffectAtlasId
  6be629:	mov    ecx,DWORD PTR [esp+0x54]
  6be62d:	test   ecx,ecx
  6be62f:	je     6beab3
  6be635:	lea    eax,[ebx+0x4a144]
  6be63b:	mov    eax,DWORD PTR [eax]
  6be63d:	mov    DWORD PTR [esp+0x8],eax
  6be641:	mov    DWORD PTR [esp+0x4],edi
  6be645:	mov    DWORD PTR [esp],ecx
  6be648:	call   4c23b4  ; shared address: System.Collections.Generic.List`1<object>::Add | System.Collections.Generic.List`1<string>::Add | System.Collections.Generic.List`1<System.Configuration.ConfigurationProperty>::Add | +157 other aliases
  6be64d:	mov    edi,DWORD PTR [ebp+0x8]
  6be650:	mov    eax,DWORD PTR [edi+0x3c]
  6be653:	test   eax,eax
  6be655:	je     6beac0
  6be65b:	mov    DWORD PTR [esp],eax
  6be65e:	mov    DWORD PTR [esp+0x4],0x0
  6be666:	call   eb2617  ; ABH.GameDatas.Battle.SkillBattleDataBase::get_Model
  6be66b:	test   eax,eax
  6be66d:	je     6beaca
  6be673:	mov    eax,DWORD PTR [eax+0x8]
  6be676:	test   eax,eax
  6be678:	je     6bead7
  6be67e:	mov    DWORD PTR [esp],eax
  6be681:	mov    DWORD PTR [esp+0x4],0x0
  6be689:	call   1703170  ; ABH.Shared.BalancingData.SkillBalancingData::get_EffectDuration
  6be68e:	mov    DWORD PTR [esp+0x48],eax
  6be692:	mov    edi,DWORD PTR [ebp+0x8]
  6be695:	mov    eax,DWORD PTR [edi+0x3c]
  6be698:	test   eax,eax
  6be69a:	je     6beae4
  6be6a0:	mov    ecx,DWORD PTR [edi+0x10]
  6be6a3:	mov    DWORD PTR [esp+0x44],ecx
  6be6a7:	mov    ecx,DWORD PTR [eax]
  6be6a9:	mov    edx,DWORD PTR [ecx+0x10c]
  6be6af:	mov    ecx,DWORD PTR [ecx+0x110]
  6be6b5:	mov    DWORD PTR [esp+0x4],ecx
  6be6b9:	mov    DWORD PTR [esp],eax
  6be6bc:	call   edx
  6be6be:	mov    DWORD PTR [esp+0x40],eax
  6be6c2:	mov    edi,DWORD PTR [ebp+0x8]
  6be6c5:	mov    eax,DWORD PTR [edi+0x3c]
  6be6c8:	test   eax,eax
  6be6ca:	je     6beaee
  6be6d0:	mov    DWORD PTR [esp],eax
  6be6d3:	mov    DWORD PTR [esp+0x4],0x0
  6be6db:	call   eb2617  ; ABH.GameDatas.Battle.SkillBattleDataBase::get_Model
  6be6e0:	test   eax,eax
  6be6e2:	je     6beaf8
  6be6e8:	mov    DWORD PTR [esp],eax
  6be6eb:	call   6b291c  ; ABH.GameDatas.SkillGameData::get_SkillNameId
  6be6f0:	mov    edi,eax
  6be6f2:	lea    eax,[ebx+0x458a8]
  6be6f8:	mov    eax,DWORD PTR [eax]
  6be6fa:	mov    DWORD PTR [esp],eax
  6be6fd:	call   20bfb2
  6be702:	mov    esi,eax
  6be704:	lea    eax,[ebx+0x56be0]  ; literal "Force_Target"
  6be70a:	mov    eax,DWORD PTR [eax]
  6be70c:	mov    DWORD PTR [esp+0x28],edi
  6be710:	mov    ecx,DWORD PTR [esp+0x40]
  6be714:	mov    DWORD PTR [esp+0x24],ecx
  6be718:	mov    DWORD PTR [esp+0x1c],eax
  6be71c:	mov    eax,DWORD PTR [esp+0x44]
  6be720:	mov    DWORD PTR [esp+0x18],eax
  6be724:	mov    eax,DWORD PTR [esp+0x48]
  6be728:	mov    DWORD PTR [esp+0x14],eax
  6be72c:	mov    eax,DWORD PTR [esp+0x54]
  6be730:	mov    DWORD PTR [esp+0x10],eax
  6be734:	mov    eax,DWORD PTR [esp+0x4c]
  6be738:	mov    DWORD PTR [esp+0xc],eax
  6be73c:	mov    eax,DWORD PTR [esp+0x60]
  6be740:	mov    DWORD PTR [esp+0x8],eax
  6be744:	mov    eax,DWORD PTR [esp+0x50]
  6be748:	mov    DWORD PTR [esp+0x4],eax
  6be74c:	mov    DWORD PTR [esp],esi
  6be74f:	mov    DWORD PTR [esp+0x2c],0x0
  6be757:	mov    DWORD PTR [esp+0x20],0x2
  6be75f:	call   ebd536  ; ABH.GameDatas.Battle.BattleEffectGameData::.ctor
  6be764:	test   esi,esi
  6be766:	je     6beb05
  6be76c:	mov    DWORD PTR [esp],esi
  6be76f:	mov    DWORD PTR [esp+0x8],0x0
  6be777:	mov    DWORD PTR [esp+0x4],0x0
  6be77f:	call   ebe0cc  ; ABH.GameDatas.Battle.BattleEffectGameData::SetPersistanceAfterDefeat
  6be784:	test   eax,eax
  6be786:	je     6beb12
  6be78c:	mov    DWORD PTR [esp],eax
  6be78f:	mov    DWORD PTR [esp+0x8],0x0
  6be797:	mov    DWORD PTR [esp+0x4],0x1
  6be79f:	call   ebf8b0  ; ABH.GameDatas.Battle.BattleEffectGameData::AddEffect
  6be7a4:	mov    eax,DWORD PTR [esp+0x58]
  6be7a8:	mov    eax,DWORD PTR [eax]
  6be7aa:	mov    ecx,DWORD PTR [esp+0x60]
  6be7ae:	mov    ecx,DWORD PTR [ecx]
  6be7b0:	movzx  edx,WORD PTR [ecx+0xaa]
  6be7b7:	test   edx,edx
  6be7b9:	je     6be7ca
  6be7bb:	mov    esi,DWORD PTR [ecx+0x4c]
  6be7be:	xor    edi,edi
  6be7c0:	cmp    DWORD PTR [esi+edi*8],eax
  6be7c3:	je     6be7e4
  6be7c5:	inc    edi
  6be7c6:	cmp    edi,edx
  6be7c8:	jb     6be7c0
  6be7ca:	mov    DWORD PTR [esp+0x4],eax
  6be7ce:	mov    eax,DWORD PTR [esp+0x60]
  6be7d2:	mov    DWORD PTR [esp],eax
  6be7d5:	mov    DWORD PTR [esp+0x8],0x11
  6be7dd:	call   1c1964
  6be7e2:	jmp    6be7ef
  6be7e4:	mov    eax,DWORD PTR [esi+edi*8+0x4]
  6be7e8:	lea    eax,[ecx+eax*8+0x13c]
  6be7ef:	mov    ecx,DWORD PTR [eax]
  6be7f1:	mov    eax,DWORD PTR [eax+0x4]
  6be7f4:	mov    DWORD PTR [esp+0x4],eax
  6be7f8:	mov    eax,DWORD PTR [esp+0x60]
  6be7fc:	mov    DWORD PTR [esp],eax
  6be7ff:	call   ecx
  6be801:	test   eax,eax
  6be803:	je     6beb1f
  6be809:	cmp    DWORD PTR [eax+0x6c],0x0
  6be80d:	je     6be367
  6be813:	mov    eax,DWORD PTR [esp+0x58]
  6be817:	mov    eax,DWORD PTR [eax]
  6be819:	mov    ecx,DWORD PTR [esp+0x60]
  6be81d:	mov    ecx,DWORD PTR [ecx]
  6be81f:	movzx  edx,WORD PTR [ecx+0xaa]
  6be826:	test   edx,edx
  6be828:	je     6be839
  6be82a:	mov    esi,DWORD PTR [ecx+0x4c]
  6be82d:	xor    edi,edi
  6be82f:	cmp    DWORD PTR [esi+edi*8],eax
  6be832:	je     6be853
  6be834:	inc    edi
  6be835:	cmp    edi,edx
  6be837:	jb     6be82f
  6be839:	mov    DWORD PTR [esp+0x4],eax
  6be83d:	mov    eax,DWORD PTR [esp+0x60]
  6be841:	mov    DWORD PTR [esp],eax
  6be844:	mov    DWORD PTR [esp+0x8],0x11
  6be84c:	call   1c1964
  6be851:	jmp    6be85e
  6be853:	mov    eax,DWORD PTR [esi+edi*8+0x4]
  6be857:	lea    eax,[ecx+eax*8+0x13c]
  6be85e:	mov    ecx,DWORD PTR [eax]
  6be860:	mov    eax,DWORD PTR [eax+0x4]
  6be863:	mov    DWORD PTR [esp+0x4],eax
  6be867:	mov    eax,DWORD PTR [esp+0x60]
  6be86b:	mov    DWORD PTR [esp],eax
  6be86e:	call   ecx
  6be870:	test   eax,eax
  6be872:	je     6beb2c
  6be878:	mov    eax,DWORD PTR [eax+0x6c]
  6be87b:	test   eax,eax
  6be87d:	je     6beb39
  6be883:	lea    ecx,[ebx+0x4a378]
  6be889:	mov    ecx,DWORD PTR [ecx]
  6be88b:	mov    DWORD PTR [esp+0x4],ecx
  6be88f:	mov    DWORD PTR [esp],eax
  6be892:	call   61b4a2  ; shared address: System.Collections.Generic.Dictionary`2<object, object>::get_Values | System.Collections.Generic.Dictionary`2<string, UnityEngine.GUIStyle>::get_Values | System.Collections.Generic.Dictionary`2<string, ABH.GameDatas.Battle.BattleEffectGameData>::get_Values | +19 other aliases
  6be897:	lea    ecx,[ebx+0x4a37c]
  6be89d:	mov    ecx,DWORD PTR [ecx]
  6be89f:	mov    DWORD PTR [esp+0x8],ecx
  6be8a3:	mov    DWORD PTR [esp+0x4],eax
  6be8a7:	mov    DWORD PTR [esp],0x0
  6be8ae:	call   15eff96  ; shared address: System.Linq.Enumerable::FirstOrDefault | System.Linq.Enumerable::FirstOrDefault | System.Linq.Enumerable::FirstOrDefault | +31 other aliases
  6be8b3:	mov    esi,eax
  6be8b5:	lea    eax,[ebx+0x44ebc]
  6be8bb:	mov    eax,DWORD PTR [eax]
  6be8bd:	test   BYTE PTR [eax+0xb2],0x1
  6be8c4:	je     6be8d4
  6be8c6:	cmp    DWORD PTR [eax+0x60],0x0
  6be8ca:	jne    6be8d4
  6be8cc:	mov    DWORD PTR [esp],eax
  6be8cf:	call   1db0b8
  6be8d4:	mov    DWORD PTR [esp+0x4],esi
  6be8d8:	mov    DWORD PTR [esp+0xc],0x0
  6be8e0:	mov    DWORD PTR [esp+0x8],0x0
  6be8e8:	mov    DWORD PTR [esp],0x0
  6be8ef:	call   167a0e6  ; UnityEngine.Object::op_Inequality
  6be8f4:	test   al,al
  6be8f6:	je     6be367
  6be8fc:	test   esi,esi
  6be8fe:	je     6beb46
  6be904:	cmp    BYTE PTR [esi+0x2c],0x0
  6be908:	je     6be367
  6be90e:	mov    edi,DWORD PTR [ebp+0x8]
  6be911:	mov    ecx,DWORD PTR [edi+0x8]
  6be914:	test   ecx,ecx
  6be916:	je     6beb53
  6be91c:	mov    eax,DWORD PTR [esp+0x58]
  6be920:	mov    eax,DWORD PTR [eax]
  6be922:	mov    edx,DWORD PTR [ecx]
  6be924:	mov    DWORD PTR [esp+0x58],edx
  6be928:	mov    DWORD PTR [esp+0x60],ecx
  6be92c:	movzx  edx,WORD PTR [edx+0xaa]
  6be933:	test   edx,edx
  6be935:	je     6be94a
  6be937:	mov    ecx,DWORD PTR [esp+0x58]
  6be93b:	mov    ecx,DWORD PTR [ecx+0x4c]
  6be93e:	xor    edi,edi
  6be940:	cmp    DWORD PTR [ecx+edi*8],eax
  6be943:	je     6be964
  6be945:	inc    edi
  6be946:	cmp    edi,edx
  6be948:	jb     6be940
  6be94a:	mov    DWORD PTR [esp+0x4],eax
  6be94e:	mov    eax,DWORD PTR [esp+0x60]
  6be952:	mov    DWORD PTR [esp],eax
  6be955:	mov    DWORD PTR [esp+0x8],0xc
  6be95d:	call   1c1964
  6be962:	jmp    6be973
  6be964:	mov    eax,DWORD PTR [ecx+edi*8+0x4]
  6be968:	mov    ecx,DWORD PTR [esp+0x58]
  6be96c:	lea    eax,[ecx+eax*8+0x114]
  6be973:	mov    ecx,DWORD PTR [eax]
  6be975:	mov    eax,DWORD PTR [eax+0x4]
  6be978:	mov    DWORD PTR [esp+0x4],eax
  6be97c:	mov    eax,DWORD PTR [esp+0x60]
  6be980:	mov    DWORD PTR [esp],eax
  6be983:	call   ecx
  6be985:	mov    edi,eax
  6be987:	lea    eax,[ebx+0x430e4]
  6be98d:	mov    eax,DWORD PTR [eax]
  6be98f:	test   BYTE PTR [eax+0xb2],0x1
  6be996:	je     6be9a6
  6be998:	cmp    DWORD PTR [eax+0x60],0x0
  6be99c:	jne    6be9a6
  6be99e:	mov    DWORD PTR [esp],eax
  6be9a1:	call   1db0b8
  6be9a6:	lea    eax,[ebx+0x56be4]  ; literal "Target_"
  6be9ac:	mov    eax,DWORD PTR [eax]
  6be9ae:	mov    DWORD PTR [esp+0x8],edi
  6be9b2:	mov    DWORD PTR [esp+0x4],eax
  6be9b6:	mov    DWORD PTR [esp+0xc],0x0
  6be9be:	mov    DWORD PTR [esp],0x0
  6be9c5:	call   ca462a  ; System.String::Concat
  6be9ca:	mov    DWORD PTR [esp+0x4],eax
  6be9ce:	mov    DWORD PTR [esp],esi
  6be9d1:	mov    DWORD PTR [esp+0x8],0x0
  6be9d9:	call   8da674  ; CharacterSpeechBubble::SetTargetIcon
  6be9de:	mov    DWORD PTR [esp],esi
  6be9e1:	mov    DWORD PTR [esp+0x4],0x0
  6be9e9:	call   8da71e  ; CharacterSpeechBubble::UpdateSkill
  6be9ee:	fstp   st(0)
  6be9f0:	jmp    6be367
  6be9f5:	mov    edi,DWORD PTR [ebp+0x8]
  6be9f8:	jmp    6beb5d
  6be9fd:	xor    esi,esi
  6be9ff:	mov    al,0x1
  6bea01:	mov    DWORD PTR [esp+0x60],eax
  6bea05:	mov    edi,DWORD PTR [ebp+0x8]
  6bea08:	jmp    6beb79
  6bea0d:	mov    edi,DWORD PTR [ebp+0x8]
  6bea10:	call   1fbc48
  6bea15:	call   6b106a
  6bea1a:	mov    edi,DWORD PTR [ebp+0x8]
  6bea1d:	call   1fbc48
  6bea22:	call   6b106a
  6bea27:	call   1fbc48
  6bea2c:	call   6b106a
  6bea31:	mov    edi,DWORD PTR [ebp+0x8]
  6bea34:	call   1fbc48
  6bea39:	call   6b106a
  6bea3e:	mov    edi,DWORD PTR [ebp+0x8]
  6bea41:	call   1fbc48
  6bea46:	call   6b106a
  6bea4b:	mov    edi,DWORD PTR [ebp+0x8]
  6bea4e:	call   1fbc48
  6bea53:	call   6b106a
  6bea58:	mov    edi,DWORD PTR [ebp+0x8]
  6bea5b:	call   1fbc48
  6bea60:	call   6b106a
  6bea65:	mov    edi,DWORD PTR [ebp+0x8]
  6bea68:	call   1fbc48
  6bea6d:	call   6b106a
  6bea72:	mov    edi,DWORD PTR [ebp+0x8]
  6bea75:	call   1fbc48
  6bea7a:	call   6b106a
  6bea7f:	mov    edi,DWORD PTR [ebp+0x8]
  6bea82:	call   1fbc48
  6bea87:	call   6b106a
  6bea8c:	mov    edi,DWORD PTR [ebp+0x8]
  6bea8f:	call   1fbc48
  6bea94:	call   6b106a
  6bea99:	mov    edi,DWORD PTR [ebp+0x8]
  6bea9c:	call   1fbc48
  6beaa1:	call   6b106a
  6beaa6:	mov    edi,DWORD PTR [ebp+0x8]
  6beaa9:	call   1fbc48
  6beaae:	call   6b106a
  6beab3:	mov    edi,DWORD PTR [ebp+0x8]
  6beab6:	call   1fbc48
  6beabb:	call   6b106a
  6beac0:	call   1fbc48
  6beac5:	call   6b106a
  6beaca:	mov    edi,DWORD PTR [ebp+0x8]
  6beacd:	call   1fbc48
  6bead2:	call   6b106a
  6bead7:	mov    edi,DWORD PTR [ebp+0x8]
  6beada:	call   1fbc48
  6beadf:	call   6b106a
  6beae4:	call   1fbc48
  6beae9:	call   6b106a
  6beaee:	call   1fbc48
  6beaf3:	call   6b106a
  6beaf8:	mov    edi,DWORD PTR [ebp+0x8]
  6beafb:	call   1fbc48
  6beb00:	call   6b106a
  6beb05:	mov    edi,DWORD PTR [ebp+0x8]
  6beb08:	call   1fbc48
  6beb0d:	call   6b106a
  6beb12:	mov    edi,DWORD PTR [ebp+0x8]
  6beb15:	call   1fbc48
  6beb1a:	call   6b106a
  6beb1f:	mov    edi,DWORD PTR [ebp+0x8]
  6beb22:	call   1fbc48
  6beb27:	call   6b106a
  6beb2c:	mov    edi,DWORD PTR [ebp+0x8]
  6beb2f:	call   1fbc48
  6beb34:	call   6b106a
  6beb39:	mov    edi,DWORD PTR [ebp+0x8]
  6beb3c:	call   1fbc48
  6beb41:	call   6b106a
  6beb46:	mov    edi,DWORD PTR [ebp+0x8]
  6beb49:	call   1fbc48
  6beb4e:	call   6b106a
  6beb53:	call   1fbc48
  6beb58:	jmp    6bebdd
  6beb5d:	cmp    edx,0x1
  6beb60:	jne    6bebd0
  6beb62:	mov    DWORD PTR [esp],eax
  6beb65:	call   1ba3f0
  6beb6a:	mov    esi,DWORD PTR [eax]
  6beb6c:	call   1b9ce0
  6beb71:	mov    DWORD PTR [esp+0x60],0x0
  6beb79:	lea    eax,[ebx+0x4a234]
  6beb7f:	mov    eax,DWORD PTR [eax]
  6beb81:	mov    DWORD PTR [esp+0x4],eax
  6beb85:	mov    eax,DWORD PTR [esp+0x64]
  6beb89:	mov    DWORD PTR [esp],eax
  6beb8c:	call   447df6
  6beb91:	mov    eax,DWORD PTR [esp+0x60]
  6beb95:	test   al,al
  6beb97:	jne    6beba5
  6beb99:	test   esi,esi
  6beb9b:	je     6beba5
  6beb9d:	mov    DWORD PTR [esp],esi
  6beba0:	call   1fbb20
  6beba5:	mov    eax,DWORD PTR [edi+0x3c]
  6beba8:	test   eax,eax
  6bebaa:	je     6bebc6
  6bebac:	mov    ecx,DWORD PTR [edi+0x8]
  6bebaf:	mov    DWORD PTR [eax+0x30],ecx
  6bebb2:	mov    DWORD PTR [edi+0x38],0x0
  6bebb9:	xor    eax,eax
  6bebbb:	movzx  eax,al
  6bebbe:	lea    esp,[ebp-0xc]
  6bebc1:	pop    esi
  6bebc2:	pop    edi
  6bebc3:	pop    ebx
  6bebc4:	pop    ebp
  6bebc5:	ret
  6bebc6:	call   1fbc48
  6bebcb:	call   6b106a
  6bebd0:	mov    DWORD PTR [esp],eax
  6bebd3:	call   1b9bd0
  6bebd8:	call   6b106a
  6bebdd:	call   6b106a