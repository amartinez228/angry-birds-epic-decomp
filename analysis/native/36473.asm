
C:\Users\Adria\Downloads\epic-rust-continuation\analysis\libil2cpp-x86.so:     file format elf32-i386


Disassembly of section .text:

006b34cd:
  6b34cd:	push   ebp
  6b34ce:	mov    ebp,esp
  6b34d0:	push   ebx
  6b34d1:	push   edi
  6b34d2:	push   esi
  6b34d3:	and    esp,0xfffffff0
  6b34d6:	sub    esp,0x30
  6b34d9:	call   6b34de
  6b34de:	pop    ebx
  6b34df:	add    ebx,0x185ea66
  6b34e5:	mov    edi,DWORD PTR [ebp+0x8]
  6b34e8:	mov    al,BYTE PTR [ebx+0x5f5de]
  6b34ee:	test   al,al
  6b34f0:	jne    6b3509
  6b34f2:	lea    eax,[ebx-0x65828c]
  6b34f8:	mov    eax,DWORD PTR [eax]
  6b34fa:	mov    DWORD PTR [esp],eax
  6b34fd:	call   1ca6e8
  6b3502:	mov    BYTE PTR [ebx+0x5f5de],0x1
  6b3509:	mov    eax,DWORD PTR [edi+0x2c]
  6b350c:	mov    DWORD PTR [edi+0x2c],0xffffffff
  6b3513:	cmp    eax,0x1
  6b3516:	jne    6b352a
  6b3518:	movss  xmm0,DWORD PTR [edi+0x14]
  6b351d:	addss  xmm0,DWORD PTR [ebx-0x64fc1c]
  6b3525:	jmp    6b35e8
  6b352a:	test   eax,eax
  6b352c:	jne    6b37f6
  6b3532:	lea    eax,[ebx+0x45dbc]
  6b3538:	mov    eax,DWORD PTR [eax]
  6b353a:	mov    DWORD PTR [esp],eax
  6b353d:	call   20bfb2
  6b3542:	mov    esi,eax
  6b3544:	mov    DWORD PTR [esp],esi
  6b3547:	mov    DWORD PTR [esp+0x4],0x0
  6b354f:	call   124632e  ; System.Object::.ctor
  6b3554:	mov    DWORD PTR [edi+0x30],esi
  6b3557:	test   esi,esi
  6b3559:	je     6b3898
  6b355f:	mov    DWORD PTR [esi+0xc],edi
  6b3562:	mov    eax,DWORD PTR [edi+0x30]
  6b3565:	test   eax,eax
  6b3567:	je     6b3898
  6b356d:	mov    ecx,DWORD PTR [edi+0x10]
  6b3570:	mov    DWORD PTR [eax+0x8],ecx
  6b3573:	mov    eax,DWORD PTR [edi+0x20]
  6b3576:	test   eax,eax
  6b3578:	je     6b3898
  6b357e:	mov    ecx,DWORD PTR [edi+0x8]
  6b3581:	mov    DWORD PTR [eax+0x30],ecx
  6b3584:	mov    eax,DWORD PTR [edi+0x20]
  6b3587:	test   eax,eax
  6b3589:	je     6b3898
  6b358f:	mov    ecx,DWORD PTR [edi+0x30]
  6b3592:	test   ecx,ecx
  6b3594:	je     6b3898
  6b359a:	mov    edx,DWORD PTR [edi+0x8]
  6b359d:	mov    esi,DWORD PTR [edi+0xc]
  6b35a0:	mov    edi,DWORD PTR [eax+0x34]
  6b35a3:	mov    ecx,DWORD PTR [ecx+0x8]
  6b35a6:	mov    DWORD PTR [esp+0x10],ecx
  6b35aa:	mov    DWORD PTR [esp+0xc],edi
  6b35ae:	mov    DWORD PTR [esp+0x8],edx
  6b35b2:	mov    DWORD PTR [esp+0x4],esi
  6b35b6:	mov    DWORD PTR [esp],eax
  6b35b9:	mov    DWORD PTR [esp+0x14],0x0
  6b35c1:	call   eba86c  ; ABH.GameDatas.Battle.SkillBattleDataBase::EvaluateCharge
  6b35c6:	test   al,al
  6b35c8:	jne    6b37f6
  6b35ce:	mov    eax,DWORD PTR [ebp+0x8]
  6b35d1:	mov    ecx,eax
  6b35d3:	mov    eax,DWORD PTR [ecx+0x20]
  6b35d6:	test   eax,eax
  6b35d8:	mov    edi,ecx
  6b35da:	je     6b3898
  6b35e0:	movss  xmm0,DWORD PTR [eax+0x8c]
  6b35e8:	movss  DWORD PTR [edi+0x14],xmm0
  6b35ed:	xorps  xmm1,xmm1
  6b35f0:	ucomiss xmm0,xmm1
  6b35f3:	jbe    6b376a
  6b35f9:	mov    eax,DWORD PTR [edi+0xc]
  6b35fc:	test   eax,eax
  6b35fe:	je     6b3898
  6b3604:	mov    eax,DWORD PTR [eax+0x58]
  6b3607:	mov    DWORD PTR [esp+0x24],eax
  6b360b:	mov    eax,DWORD PTR [edi+0x30]
  6b360e:	mov    DWORD PTR [esp+0x20],eax
  6b3612:	lea    eax,[ebx+0x4a7a0]
  6b3618:	mov    edi,DWORD PTR [eax]
  6b361a:	lea    eax,[ebx+0x4588c]
  6b3620:	mov    eax,DWORD PTR [eax]
  6b3622:	mov    DWORD PTR [esp],eax
  6b3625:	call   20bfb2
  6b362a:	mov    esi,eax
  6b362c:	mov    DWORD PTR [esp+0x28],edi
  6b3630:	lea    eax,[ebx+0x4a054]
  6b3636:	mov    eax,DWORD PTR [eax]
  6b3638:	mov    DWORD PTR [esp+0xc],eax
  6b363c:	mov    eax,DWORD PTR [esp+0x28]
  6b3640:	mov    DWORD PTR [esp+0x8],eax
  6b3644:	mov    eax,DWORD PTR [esp+0x20]
  6b3648:	mov    DWORD PTR [esp+0x4],eax
  6b364c:	mov    DWORD PTR [esp],esi
  6b364f:	call   159e10c  ; shared address: System.Func`2<System.Reflection.MemberInfo, bool>::.ctor | System.Func`2<System.Reflection.ConstructorInfo, bool>::.ctor | System.Func`2<System.Reflection.FieldInfo, bool>::.ctor | +68 other aliases
  6b3654:	lea    eax,[ebx+0x4a058]
  6b365a:	mov    eax,DWORD PTR [eax]
  6b365c:	mov    DWORD PTR [esp+0xc],eax
  6b3660:	mov    DWORD PTR [esp+0x8],esi
  6b3664:	mov    eax,DWORD PTR [esp+0x24]
  6b3668:	mov    DWORD PTR [esp+0x4],eax
  6b366c:	mov    DWORD PTR [esp],0x0
  6b3673:	call   9c0237  ; shared address: System.Linq.Enumerable::Where | System.Linq.Enumerable::Where | System.Linq.Enumerable::Where | +38 other aliases
  6b3678:	lea    ecx,[ebx+0x4a080]
  6b367e:	mov    ecx,DWORD PTR [ecx]
  6b3680:	mov    DWORD PTR [esp+0x8],ecx
  6b3684:	mov    DWORD PTR [esp+0x4],eax
  6b3688:	mov    DWORD PTR [esp],0x0
  6b368f:	call   9c7738  ; shared address: System.Linq.Enumerable::ToList | System.Linq.Enumerable::ToList | System.Linq.Enumerable::ToList | +48 other aliases
  6b3694:	mov    esi,DWORD PTR [ebp+0x8]
  6b3697:	mov    DWORD PTR [esi+0x18],eax
  6b369a:	test   eax,eax
  6b369c:	je     6b3898
  6b36a2:	lea    edi,[ebx+0x4a048]
  6b36a8:	mov    ecx,DWORD PTR [edi]
  6b36aa:	mov    DWORD PTR [esp+0x4],ecx
  6b36ae:	mov    DWORD PTR [esp],eax
  6b36b1:	call   4c46f7  ; shared address: System.Collections.Generic.List`1<object>::get_Count | System.Collections.Generic.List`1<string>::get_Count | System.Collections.Generic.List`1<System.Configuration.ConfigurationProperty>::get_Count | +147 other aliases
  6b36b6:	test   eax,eax
  6b36b8:	je     6b37f6
  6b36be:	mov    ecx,DWORD PTR [esi+0x18]
  6b36c1:	test   ecx,ecx
  6b36c3:	je     6b3898
  6b36c9:	mov    eax,DWORD PTR [edi]
  6b36cb:	mov    DWORD PTR [esp+0x4],eax
  6b36cf:	mov    DWORD PTR [esp],ecx
  6b36d2:	mov    edi,ecx
  6b36d4:	call   4c46f7  ; shared address: System.Collections.Generic.List`1<object>::get_Count | System.Collections.Generic.List`1<string>::get_Count | System.Collections.Generic.List`1<System.Configuration.ConfigurationProperty>::get_Count | +147 other aliases
  6b36d9:	mov    DWORD PTR [esp+0x8],eax
  6b36dd:	mov    DWORD PTR [esp+0xc],0x0
  6b36e5:	mov    DWORD PTR [esp+0x4],0x0
  6b36ed:	mov    DWORD PTR [esp],0x0
  6b36f4:	call   167eb06  ; UnityEngine.Random::Range
  6b36f9:	lea    ecx,[ebx+0x4a0ac]
  6b36ff:	mov    ecx,DWORD PTR [ecx]
  6b3701:	mov    DWORD PTR [esp+0x8],ecx
  6b3705:	mov    DWORD PTR [esp+0x4],eax
  6b3709:	mov    DWORD PTR [esp],edi
  6b370c:	call   4c4707  ; shared address: System.Collections.Generic.List`1<object>::get_Item | System.Collections.Generic.List`1<System.Collections.Generic.RBTree+Node>::get_Item | System.Collections.Generic.List`1<System.Net.Cookie>::get_Item | +132 other aliases
  6b3711:	mov    DWORD PTR [esi+0x1c],eax
  6b3714:	mov    esi,DWORD PTR [esi+0x8]
  6b3717:	test   esi,esi
  6b3719:	je     6b3898
  6b371f:	lea    eax,[ebx+0x45874]
  6b3725:	mov    eax,DWORD PTR [eax]
  6b3727:	mov    ecx,DWORD PTR [esi]
  6b3729:	mov    DWORD PTR [esp+0x24],ecx
  6b372d:	movzx  edx,WORD PTR [ecx+0xaa]
  6b3734:	test   edx,edx
  6b3736:	je     6b374f
  6b3738:	mov    ecx,DWORD PTR [esp+0x24]
  6b373c:	mov    edi,DWORD PTR [ecx+0x4c]
  6b373f:	xor    ecx,ecx
  6b3741:	cmp    DWORD PTR [edi+ecx*8],eax
  6b3744:	je     6b3803
  6b374a:	inc    ecx
  6b374b:	cmp    ecx,edx
  6b374d:	jb     6b3741
  6b374f:	mov    DWORD PTR [esp+0x4],eax
  6b3753:	mov    DWORD PTR [esp],esi
  6b3756:	mov    DWORD PTR [esp+0x8],0x11
  6b375e:	call   1c1964
  6b3763:	mov    ecx,eax
  6b3765:	jmp    6b3812
  6b376a:	mov    esi,DWORD PTR [edi+0x8]
  6b376d:	test   esi,esi
  6b376f:	je     6b3898
  6b3775:	lea    eax,[ebx+0x45874]
  6b377b:	mov    eax,DWORD PTR [eax]
  6b377d:	mov    ecx,DWORD PTR [esi]
  6b377f:	mov    DWORD PTR [esp+0x24],ecx
  6b3783:	movzx  edx,WORD PTR [ecx+0xaa]
  6b378a:	test   edx,edx
  6b378c:	je     6b37a1
  6b378e:	mov    ecx,DWORD PTR [esp+0x24]
  6b3792:	mov    edi,DWORD PTR [ecx+0x4c]
  6b3795:	xor    ecx,ecx
  6b3797:	cmp    DWORD PTR [edi+ecx*8],eax
  6b379a:	je     6b37b9
  6b379c:	inc    ecx
  6b379d:	cmp    ecx,edx
  6b379f:	jb     6b3797
  6b37a1:	mov    DWORD PTR [esp+0x4],eax
  6b37a5:	mov    DWORD PTR [esp],esi
  6b37a8:	mov    DWORD PTR [esp+0x8],0x11
  6b37b0:	call   1c1964
  6b37b5:	mov    ecx,eax
  6b37b7:	jmp    6b37c8
  6b37b9:	mov    eax,DWORD PTR [edi+ecx*8+0x4]
  6b37bd:	mov    ecx,DWORD PTR [esp+0x24]
  6b37c1:	lea    ecx,[ecx+eax*8+0x13c]
  6b37c8:	mov    eax,DWORD PTR [ecx+0x4]
  6b37cb:	mov    DWORD PTR [esp+0x4],eax
  6b37cf:	mov    DWORD PTR [esp],esi
  6b37d2:	call   DWORD PTR [ecx]
  6b37d4:	test   eax,eax
  6b37d6:	mov    esi,DWORD PTR [ebp+0x8]
  6b37d9:	je     6b3898
  6b37df:	mov    DWORD PTR [esp],eax
  6b37e2:	mov    DWORD PTR [esp+0x4],0x0
  6b37ea:	call   8d8278  ; CharacterControllerBattleGroundBase::PlayIdle
  6b37ef:	mov    DWORD PTR [esi+0x2c],0xffffffff
  6b37f6:	xor    eax,eax
  6b37f8:	movzx  eax,al
  6b37fb:	lea    esp,[ebp-0xc]
  6b37fe:	pop    esi
  6b37ff:	pop    edi
  6b3800:	pop    ebx
  6b3801:	pop    ebp
  6b3802:	ret
  6b3803:	mov    eax,DWORD PTR [edi+ecx*8+0x4]
  6b3807:	mov    ecx,DWORD PTR [esp+0x24]
  6b380b:	lea    ecx,[ecx+eax*8+0x13c]
  6b3812:	mov    eax,DWORD PTR [ecx+0x4]
  6b3815:	mov    DWORD PTR [esp+0x4],eax
  6b3819:	mov    DWORD PTR [esp],esi
  6b381c:	call   DWORD PTR [ecx]
  6b381e:	mov    DWORD PTR [esp+0x24],eax
  6b3822:	mov    esi,DWORD PTR [ebp+0x8]
  6b3825:	mov    eax,DWORD PTR [esi+0x20]
  6b3828:	test   eax,eax
  6b382a:	je     6b3898
  6b382c:	mov    ecx,DWORD PTR [esi+0x1c]
  6b382f:	mov    edx,DWORD PTR [esi+0x8]
  6b3832:	mov    edi,DWORD PTR [esi+0xc]
  6b3835:	mov    DWORD PTR [esp+0xc],ecx
  6b3839:	mov    DWORD PTR [esp+0x8],edx
  6b383d:	mov    DWORD PTR [esp+0x4],edi
  6b3841:	mov    DWORD PTR [esp],eax
  6b3844:	mov    DWORD PTR [esp+0x18],0x0
  6b384c:	mov    DWORD PTR [esp+0x14],0x0
  6b3854:	mov    DWORD PTR [esp+0x10],0x0
  6b385c:	call   eb4542  ; ABH.GameDatas.Battle.AttackSkillTemplate::DoAction
  6b3861:	mov    ecx,DWORD PTR [esp+0x24]
  6b3865:	test   ecx,ecx
  6b3867:	je     6b3898
  6b3869:	mov    DWORD PTR [esp+0x4],eax
  6b386d:	mov    DWORD PTR [esp],ecx
  6b3870:	mov    DWORD PTR [esp+0x8],0x0
  6b3878:	call   139db95  ; UnityEngine.MonoBehaviour::StartCoroutine
  6b387d:	mov    DWORD PTR [esi+0x24],eax
  6b3880:	mov    al,0x1
  6b3882:	cmp    BYTE PTR [esi+0x28],0x0
  6b3886:	jne    6b37f8
  6b388c:	mov    DWORD PTR [esi+0x2c],0x1
  6b3893:	jmp    6b37f8
  6b3898:	call   1fbc48
  6b389d:	call   6b106a