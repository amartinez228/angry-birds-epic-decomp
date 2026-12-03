
C:\Users\Adria\Downloads\epic-rust-continuation\analysis\libil2cpp-x86.so:     file format elf32-i386


Disassembly of section .text:

00edb67b:
  edb67b:	push   ebp
  edb67c:	mov    ebp,esp
  edb67e:	push   ebx
  edb67f:	push   edi
  edb680:	push   esi
  edb681:	and    esp,0xfffffff0
  edb684:	sub    esp,0x50
  edb687:	call   edb68c
  edb68c:	pop    ebx
  edb68d:	add    ebx,0x10368b8
  edb693:	mov    al,BYTE PTR [ebx+0x627a9]
  edb699:	test   al,al
  edb69b:	jne    edb6b4
  edb69d:	lea    eax,[ebx-0x670570]
  edb6a3:	mov    eax,DWORD PTR [eax]
  edb6a5:	mov    DWORD PTR [esp],eax
  edb6a8:	call   1ca6e8
  edb6ad:	mov    BYTE PTR [ebx+0x627a9],0x1
  edb6b4:	lea    eax,[ebx+0x45290]
  edb6ba:	mov    eax,DWORD PTR [eax]
  edb6bc:	mov    DWORD PTR [esp],eax
  edb6bf:	call   20bfb2
  edb6c4:	mov    esi,eax
  edb6c6:	lea    eax,[ebx+0x49708]
  edb6cc:	mov    eax,DWORD PTR [eax]
  edb6ce:	mov    DWORD PTR [esp+0x4],eax
  edb6d2:	mov    DWORD PTR [esp],esi
  edb6d5:	call   4d21ef  ; System.Collections.Generic.List`1<float>::.ctor
  edb6da:	lea    eax,[ebx+0x4589c]
  edb6e0:	mov    eax,DWORD PTR [eax]
  edb6e2:	mov    DWORD PTR [esp],eax
  edb6e5:	call   20bfb2
  edb6ea:	mov    DWORD PTR [esp+0x48],eax
  edb6ee:	lea    ecx,[ebx+0x4a138]
  edb6f4:	mov    ecx,DWORD PTR [ecx]
  edb6f6:	mov    DWORD PTR [esp+0x4],ecx
  edb6fa:	mov    DWORD PTR [esp],eax
  edb6fd:	call   4c15d9  ; shared address: System.Collections.Generic.List`1<object>::.ctor | System.Collections.Generic.List`1<string>::.ctor | System.Collections.Generic.List`1<System.Configuration.ConfigurationProperty>::.ctor | +191 other aliases
  edb702:	lea    eax,[ebx+0x454a8]
  edb708:	mov    eax,DWORD PTR [eax]
  edb70a:	mov    DWORD PTR [esp],eax
  edb70d:	call   20bfb2
  edb712:	mov    edi,eax
  edb714:	mov    DWORD PTR [esp],edi
  edb717:	mov    DWORD PTR [esp+0x4],0x0
  edb71f:	call   179b034  ; ABH.Shared.Models.Generic.BattleEffect::.ctor
  edb724:	test   edi,edi
  edb726:	je     edb9ce
  edb72c:	mov    DWORD PTR [esp],edi
  edb72f:	mov    DWORD PTR [esp+0x8],0x0
  edb737:	mov    DWORD PTR [esp+0x4],0x3
  edb73f:	call   179af4f  ; ABH.Shared.Models.Generic.BattleEffect::set_EffectTrigger
  edb744:	mov    DWORD PTR [esp],edi
  edb747:	mov    DWORD PTR [esp+0x8],0x0
  edb74f:	mov    DWORD PTR [esp+0x4],0x1c
  edb757:	call   179af2c  ; ABH.Shared.Models.Generic.BattleEffect::set_EffectType
  edb75c:	mov    DWORD PTR [esp+0x4],esi
  edb760:	mov    esi,DWORD PTR [ebp+0x8]
  edb763:	mov    DWORD PTR [esp],edi
  edb766:	mov    DWORD PTR [esp+0x8],0x0
  edb76e:	call   179af95  ; ABH.Shared.Models.Generic.BattleEffect::set_Values
  edb773:	mov    eax,DWORD PTR [esi+0x8]
  edb776:	test   eax,eax
  edb778:	je     edb9ce
  edb77e:	mov    DWORD PTR [esp],eax
  edb781:	mov    DWORD PTR [esp+0x4],0x0
  edb789:	call   6b0fbb  ; ABH.GameDatas.SkillGameData::get_Balancing
  edb78e:	test   eax,eax
  edb790:	je     edb9ce
  edb796:	mov    DWORD PTR [esp],eax
  edb799:	mov    DWORD PTR [esp+0x4],0x0
  edb7a1:	call   17031b6  ; ABH.Shared.BalancingData.SkillBalancingData::get_EffectType
  edb7a6:	mov    DWORD PTR [esp+0x4],eax
  edb7aa:	mov    DWORD PTR [esp],edi
  edb7ad:	mov    DWORD PTR [esp+0x8],0x0
  edb7b5:	call   179affe  ; ABH.Shared.Models.Generic.BattleEffect::set_AfflicionType
  edb7ba:	mov    eax,DWORD PTR [esi+0x8]
  edb7bd:	test   eax,eax
  edb7bf:	je     edb9ce
  edb7c5:	mov    DWORD PTR [esp],eax
  edb7c8:	mov    DWORD PTR [esp+0x4],0x0
  edb7d0:	call   6b0fbb  ; ABH.GameDatas.SkillGameData::get_Balancing
  edb7d5:	test   eax,eax
  edb7d7:	je     edb9ce
  edb7dd:	mov    DWORD PTR [esp],eax
  edb7e0:	mov    DWORD PTR [esp+0x4],0x0
  edb7e8:	call   1703170  ; ABH.Shared.BalancingData.SkillBalancingData::get_EffectDuration
  edb7ed:	mov    DWORD PTR [esp+0x4],eax
  edb7f1:	mov    DWORD PTR [esp],edi
  edb7f4:	mov    DWORD PTR [esp+0x8],0x0
  edb7fc:	call   179af72  ; ABH.Shared.Models.Generic.BattleEffect::set_Duration
  edb801:	mov    eax,DWORD PTR [esi+0x8]
  edb804:	test   eax,eax
  edb806:	je     edb9ce
  edb80c:	mov    DWORD PTR [esp],eax
  edb80f:	mov    DWORD PTR [esp+0x4],0x0
  edb817:	call   6b0fbb  ; ABH.GameDatas.SkillGameData::get_Balancing
  edb81c:	test   eax,eax
  edb81e:	je     edb9ce
  edb824:	mov    DWORD PTR [esp],eax
  edb827:	mov    DWORD PTR [esp+0x4],0x0
  edb82f:	call   17032ad  ; ABH.Shared.BalancingData.SkillBalancingData::get_EffectIconAssetId
  edb834:	mov    DWORD PTR [esp+0x4],eax
  edb838:	mov    DWORD PTR [esp],edi
  edb83b:	mov    DWORD PTR [esp+0x8],0x0
  edb843:	call   179afdb  ; ABH.Shared.Models.Generic.BattleEffect::set_EffectAssetId
  edb848:	mov    eax,DWORD PTR [esi+0x8]
  edb84b:	test   eax,eax
  edb84d:	je     edb9ce
  edb853:	mov    DWORD PTR [esp],eax
  edb856:	mov    DWORD PTR [esp+0x4],0x0
  edb85e:	call   6b0fbb  ; ABH.GameDatas.SkillGameData::get_Balancing
  edb863:	test   eax,eax
  edb865:	je     edb9ce
  edb86b:	mov    DWORD PTR [esp],eax
  edb86e:	mov    DWORD PTR [esp+0x4],0x0
  edb876:	call   170328a  ; ABH.Shared.BalancingData.SkillBalancingData::get_EffectIconAtlasId
  edb87b:	mov    DWORD PTR [esp+0x4],eax
  edb87f:	mov    DWORD PTR [esp],edi
  edb882:	mov    DWORD PTR [esp+0x8],0x0
  edb88a:	call   179afb8  ; ABH.Shared.Models.Generic.BattleEffect::set_EffectAtlasId
  edb88f:	mov    ecx,DWORD PTR [esp+0x48]
  edb893:	test   ecx,ecx
  edb895:	je     edb9ce
  edb89b:	lea    eax,[ebx+0x4a144]
  edb8a1:	mov    eax,DWORD PTR [eax]
  edb8a3:	mov    DWORD PTR [esp+0x8],eax
  edb8a7:	mov    DWORD PTR [esp+0x4],edi
  edb8ab:	mov    DWORD PTR [esp],ecx
  edb8ae:	call   4c23b4  ; shared address: System.Collections.Generic.List`1<object>::Add | System.Collections.Generic.List`1<string>::Add | System.Collections.Generic.List`1<System.Configuration.ConfigurationProperty>::Add | +157 other aliases
  edb8b3:	mov    eax,DWORD PTR [esi+0x8]
  edb8b6:	test   eax,eax
  edb8b8:	je     edb9ce
  edb8be:	mov    DWORD PTR [esp],eax
  edb8c1:	mov    DWORD PTR [esp+0x4],0x0
  edb8c9:	call   6b0fbb  ; ABH.GameDatas.SkillGameData::get_Balancing
  edb8ce:	test   eax,eax
  edb8d0:	je     edb9ce
  edb8d6:	mov    DWORD PTR [esp],eax
  edb8d9:	mov    DWORD PTR [esp+0x4],0x0
  edb8e1:	call   1703170  ; ABH.Shared.BalancingData.SkillBalancingData::get_EffectDuration
  edb8e6:	mov    ecx,DWORD PTR [esi+0x8]
  edb8e9:	test   ecx,ecx
  edb8eb:	je     edb9ce
  edb8f1:	mov    DWORD PTR [esp+0x44],eax
  edb8f5:	mov    DWORD PTR [esp],ecx
  edb8f8:	mov    DWORD PTR [esp+0x4],0x0
  edb900:	call   6b0fbb  ; ABH.GameDatas.SkillGameData::get_Balancing
  edb905:	test   eax,eax
  edb907:	je     edb9ce
  edb90d:	mov    DWORD PTR [esp],eax
  edb910:	mov    DWORD PTR [esp+0x4],0x0
  edb918:	call   17030e4  ; ABH.Shared.BalancingData.SkillBalancingData::get_AssetId
  edb91d:	mov    DWORD PTR [esp+0x40],eax
  edb921:	mov    eax,DWORD PTR [esi]
  edb923:	mov    ecx,DWORD PTR [eax+0x110]
  edb929:	mov    DWORD PTR [esp+0x4],ecx
  edb92d:	mov    DWORD PTR [esp],esi
  edb930:	call   DWORD PTR [eax+0x10c]
  edb936:	mov    DWORD PTR [esp+0x3c],eax
  edb93a:	mov    eax,DWORD PTR [esi+0x8]
  edb93d:	test   eax,eax
  edb93f:	je     edb9ce
  edb945:	mov    DWORD PTR [esp],eax
  edb948:	mov    DWORD PTR [esp+0x4],0x0
  edb950:	call   6b291c  ; ABH.GameDatas.SkillGameData::get_SkillNameId
  edb955:	mov    edi,eax
  edb957:	lea    eax,[ebx+0x458a8]
  edb95d:	mov    eax,DWORD PTR [eax]
  edb95f:	mov    DWORD PTR [esp],eax
  edb962:	call   20bfb2
  edb967:	mov    esi,eax
  edb969:	mov    DWORD PTR [esp+0x28],edi
  edb96d:	mov    eax,DWORD PTR [esp+0x3c]
  edb971:	mov    DWORD PTR [esp+0x24],eax
  edb975:	mov    eax,DWORD PTR [esp+0x40]
  edb979:	mov    DWORD PTR [esp+0x1c],eax
  edb97d:	mov    eax,DWORD PTR [ebp+0xc]
  edb980:	mov    DWORD PTR [esp+0x18],eax
  edb984:	mov    eax,DWORD PTR [esp+0x44]
  edb988:	mov    DWORD PTR [esp+0x14],eax
  edb98c:	mov    eax,DWORD PTR [esp+0x48]
  edb990:	mov    DWORD PTR [esp+0x10],eax
  edb994:	mov    eax,DWORD PTR [ebp+0x14]
  edb997:	mov    DWORD PTR [esp+0x8],eax
  edb99b:	mov    eax,DWORD PTR [ebp+0x10]
  edb99e:	mov    DWORD PTR [esp+0x4],eax
  edb9a2:	mov    DWORD PTR [esp],esi
  edb9a5:	mov    DWORD PTR [esp+0x20],0x2
  edb9ad:	call   ebd536  ; ABH.GameDatas.Battle.BattleEffectGameData::.ctor
  edb9b2:	test   esi,esi
  edb9b4:	je     edb9ce
  edb9b6:	mov    DWORD PTR [esp],esi
  edb9b9:	mov    DWORD PTR [esp+0x4],0x1
  edb9c1:	call   ebf8b0  ; ABH.GameDatas.Battle.BattleEffectGameData::AddEffect
  edb9c6:	lea    esp,[ebp-0xc]
  edb9c9:	pop    esi
  edb9ca:	pop    edi
  edb9cb:	pop    ebx
  edb9cc:	pop    ebp
  edb9cd:	ret
  edb9ce:	call   1fbc48
  edb9d3:	call   ebbb41