
C:\Users\Adria\Downloads\epic-rust-continuation\analysis\libil2cpp-x86.so:     file format elf32-i386


Disassembly of section .text:

00a48652:
  a48652:	push   ebp
  a48653:	mov    ebp,esp
  a48655:	push   ebx
  a48656:	push   edi
  a48657:	push   esi
  a48658:	and    esp,0xfffffff0
  a4865b:	sub    esp,0x50
  a4865e:	call   a48663
  a48663:	pop    ebx
  a48664:	add    ebx,0x14c98e1
  a4866a:	mov    edi,DWORD PTR [ebp+0x8]
  a4866d:	mov    al,BYTE PTR [ebx+0x60aac]
  a48673:	test   al,al
  a48675:	jne    a4868e
  a48677:	lea    eax,[ebx-0x656744]
  a4867d:	mov    eax,DWORD PTR [eax]
  a4867f:	mov    DWORD PTR [esp],eax
  a48682:	call   1ca6e8
  a48687:	mov    BYTE PTR [ebx+0x60aac],0x1
  a4868e:	mov    eax,DWORD PTR [edi+0x44]
  a48691:	mov    DWORD PTR [edi+0x44],0xffffffff
  a48698:	cmp    eax,0x5
  a4869b:	ja     a49910
  a486a1:	mov    eax,DWORD PTR [ebx+eax*4-0x6283b0]
  a486a8:	add    eax,ebx
  a486aa:	jmp    eax
  a486ac:	mov    eax,DWORD PTR [edi+0x38]
  a486af:	test   eax,eax
  a486b1:	je     a4991d
  a486b7:	mov    eax,DWORD PTR [eax+0x50]
  a486ba:	test   eax,eax
  a486bc:	je     a4991d
  a486c2:	mov    DWORD PTR [esp],eax
  a486c5:	mov    DWORD PTR [esp+0x4],0x0
  a486cd:	call   14f700f  ; UnityEngine.Animation::get_isPlaying
  a486d2:	test   al,al
  a486d4:	je     a48aa5
  a486da:	mov    DWORD PTR [edi+0x3c],0x0
  a486e1:	mov    al,0x1
  a486e3:	cmp    BYTE PTR [edi+0x40],0x0
  a486e7:	jne    a49912
  a486ed:	mov    DWORD PTR [edi+0x44],0x1
  a486f4:	jmp    a49912
  a486f9:	mov    eax,DWORD PTR [edi+0x38]
  a486fc:	test   eax,eax
  a486fe:	je     a4991d
  a48704:	mov    edx,DWORD PTR [eax+0x48]
  a48707:	test   edx,edx
  a48709:	je     a4991d
  a4870f:	mov    ecx,DWORD PTR [edi+0x10]
  a48712:	cmp    ecx,DWORD PTR [edx+0x30]
  a48715:	jge    a48ddd
  a4871b:	lea    eax,[edi+0x24]
  a4871e:	mov    DWORD PTR [esp+0x14],eax
  a48722:	lea    esi,[edi+0x28]
  a48725:	lea    eax,[edi+0x20]
  a48728:	mov    DWORD PTR [esp+0x1c],eax
  a4872c:	lea    eax,[edi+0x2c]
  a4872f:	mov    DWORD PTR [esp+0x18],eax
  a48733:	jmp    a48ce7
  a48738:	lea    eax,[ebx+0x4584c]
  a4873e:	mov    eax,DWORD PTR [eax]
  a48740:	test   BYTE PTR [eax+0xb2],0x1
  a48747:	je     a48757
  a48749:	cmp    DWORD PTR [eax+0x60],0x0
  a4874d:	jne    a48757
  a4874f:	mov    DWORD PTR [esp],eax
  a48752:	call   1db0b8
  a48757:	mov    DWORD PTR [esp+0x4],0x0
  a4875f:	mov    DWORD PTR [esp],0x0
  a48766:	call   10768c2  ; DIContainerInfrastructure::get_AudioManager
  a4876b:	test   eax,eax
  a4876d:	je     a4991d
  a48773:	lea    ecx,[ebx+0x58fe8]  ; literal "background_wheel_rolled_cheer"
  a48779:	mov    ecx,DWORD PTR [ecx]
  a4877b:	mov    DWORD PTR [esp+0x4],ecx
  a4877f:	mov    DWORD PTR [esp],eax
  a48782:	mov    DWORD PTR [esp+0x8],0x0
  a4878a:	call   10c6754  ; SoundManager::PlaySound
  a4878f:	mov    DWORD PTR [esp+0x4],0x0
  a48797:	mov    DWORD PTR [esp],0x0
  a4879e:	call   10768c2  ; DIContainerInfrastructure::get_AudioManager
  a487a3:	test   eax,eax
  a487a5:	je     a4991d
  a487ab:	lea    ecx,[ebx+0x59058]  ; literal "music_wheel"
  a487b1:	mov    ecx,DWORD PTR [ecx]
  a487b3:	mov    DWORD PTR [esp+0x4],ecx
  a487b7:	mov    DWORD PTR [esp],eax
  a487ba:	mov    DWORD PTR [esp+0x8],0x0
  a487c2:	call   10c6754  ; SoundManager::PlaySound
  a487c7:	mov    eax,DWORD PTR [edi+0x38]
  a487ca:	test   eax,eax
  a487cc:	je     a4991d
  a487d2:	mov    eax,DWORD PTR [eax+0x50]
  a487d5:	test   eax,eax
  a487d7:	je     a4991d
  a487dd:	lea    ecx,[ebx+0x5905c]  ; literal "BattleWon_Step1_Leave"
  a487e3:	mov    ecx,DWORD PTR [ecx]
  a487e5:	mov    DWORD PTR [esp+0x4],ecx
  a487e9:	mov    DWORD PTR [esp],eax
  a487ec:	mov    DWORD PTR [esp+0x8],0x0
  a487f4:	call   14f72b9  ; UnityEngine.Animation::Play
  a487f9:	mov    eax,DWORD PTR [edi+0x38]
  a487fc:	test   eax,eax
  a487fe:	je     a4991d
  a48804:	mov    eax,DWORD PTR [eax+0xa4]
  a4880a:	test   eax,eax
  a4880c:	je     a4991d
  a48812:	mov    DWORD PTR [esp],eax
  a48815:	mov    DWORD PTR [esp+0x8],0x0
  a4881d:	mov    DWORD PTR [esp+0x4],0x1
  a48825:	call   137e9a1  ; UnityEngine.GameObject::SetActive
  a4882a:	mov    DWORD PTR [esp+0x4],0x0
  a48832:	mov    DWORD PTR [esp],0x0
  a48839:	call   10768c2  ; DIContainerInfrastructure::get_AudioManager
  a4883e:	test   eax,eax
  a48840:	je     a4991d
  a48846:	lea    ecx,[ebx+0x59060]  ; literal "ui_wheel_enter"
  a4884c:	mov    ecx,DWORD PTR [ecx]
  a4884e:	mov    DWORD PTR [esp+0x4],ecx
  a48852:	mov    DWORD PTR [esp],eax
  a48855:	mov    DWORD PTR [esp+0x8],0x0
  a4885d:	call   10c6754  ; SoundManager::PlaySound
  a48862:	mov    eax,DWORD PTR [edi+0x38]
  a48865:	test   eax,eax
  a48867:	je     a4991d
  a4886d:	mov    eax,DWORD PTR [eax+0x5c]
  a48870:	test   eax,eax
  a48872:	je     a4991d
  a48878:	lea    ecx,[ebx+0x58fc8]  ; literal "BattleWon_Step2_Enter"
  a4887e:	mov    ecx,DWORD PTR [ecx]
  a48880:	mov    DWORD PTR [esp+0x4],ecx
  a48884:	mov    DWORD PTR [esp],eax
  a48887:	mov    DWORD PTR [esp+0x8],0x0
  a4888f:	call   14f72b9  ; UnityEngine.Animation::Play
  a48894:	lea    eax,[ebx+0x45894]
  a4889a:	mov    eax,DWORD PTR [eax]
  a4889c:	mov    DWORD PTR [esp],eax
  a4889f:	call   20bfb2
  a488a4:	mov    esi,eax
  a488a6:	mov    DWORD PTR [esp],esi
  a488a9:	mov    DWORD PTR [esp+0x4],0x0
  a488b1:	call   177a908  ; UnityEngine.WaitForEndOfFrame::.ctor
  a488b6:	mov    DWORD PTR [edi+0x3c],esi
  a488b9:	mov    al,0x1
  a488bb:	cmp    BYTE PTR [edi+0x40],0x0
  a488bf:	jne    a49912
  a488c5:	mov    DWORD PTR [edi+0x44],0x4
  a488cc:	jmp    a49912
  a488d1:	mov    eax,DWORD PTR [edi+0x38]
  a488d4:	test   eax,eax
  a488d6:	je     a4991d
  a488dc:	mov    DWORD PTR [esp],eax
  a488df:	call   a3e3d3  ; BattleResultWon::SetLootIcons
  a488e4:	mov    eax,DWORD PTR [edi+0x38]
  a488e7:	test   eax,eax
  a488e9:	je     a4991d
  a488ef:	mov    eax,DWORD PTR [eax+0x5c]
  a488f2:	test   eax,eax
  a488f4:	je     a4991d
  a488fa:	lea    ecx,[ebx+0x58fc8]  ; literal "BattleWon_Step2_Enter"
  a48900:	mov    ecx,DWORD PTR [ecx]
  a48902:	mov    DWORD PTR [esp+0x4],ecx
  a48906:	mov    DWORD PTR [esp],eax
  a48909:	mov    DWORD PTR [esp+0x8],0x0
  a48911:	call   14f70dd  ; UnityEngine.Animation::get_Item
  a48916:	test   eax,eax
  a48918:	je     a4991d
  a4891e:	mov    DWORD PTR [esp],eax
  a48921:	mov    DWORD PTR [esp+0x4],0x0
  a48929:	call   14f8ee3  ; UnityEngine.AnimationState::get_length
  a4892e:	fstp   TBYTE PTR [esp+0x1c]
  a48932:	lea    eax,[ebx+0x45664]
  a48938:	mov    eax,DWORD PTR [eax]
  a4893a:	mov    DWORD PTR [esp],eax
  a4893d:	call   20bfb2
  a48942:	mov    esi,eax
  a48944:	fld    TBYTE PTR [esp+0x1c]
  a48948:	fstp   DWORD PTR [esp+0x4]
  a4894c:	mov    DWORD PTR [esp],esi
  a4894f:	mov    DWORD PTR [esp+0x8],0x0
  a48957:	call   177a9d1  ; UnityEngine.WaitForSeconds::.ctor
  a4895c:	mov    DWORD PTR [edi+0x3c],esi
  a4895f:	mov    al,0x1
  a48961:	cmp    BYTE PTR [edi+0x40],0x0
  a48965:	jne    a49912
  a4896b:	mov    DWORD PTR [edi+0x44],0x5
  a48972:	jmp    a49912
  a48977:	mov    eax,DWORD PTR [edi+0x38]
  a4897a:	test   eax,eax
  a4897c:	je     a4991d
  a48982:	xor    esi,esi
  a48984:	mov    ecx,DWORD PTR [eax+0x48]
  a48987:	test   ecx,ecx
  a48989:	je     a4991d
  a4898f:	cmp    esi,DWORD PTR [ecx+0x20]
  a48992:	jge    a489e9
  a48994:	mov    edi,DWORD PTR [eax+0x64]
  a48997:	test   edi,edi
  a48999:	je     a4991d
  a4899f:	cmp    DWORD PTR [edi+0xc],esi
  a489a2:	ja     a489b1
  a489a4:	call   1fc7e4
  a489a9:	mov    DWORD PTR [esp],eax
  a489ac:	call   1fbb20
  a489b1:	mov    eax,DWORD PTR [edi+esi*4+0x10]
  a489b5:	test   eax,eax
  a489b7:	je     a4991d
  a489bd:	lea    ecx,[ebx+0x59008]  ; literal "WheelOfLoot_RewardUnlocked"
  a489c3:	mov    ecx,DWORD PTR [ecx]
  a489c5:	mov    DWORD PTR [esp+0x4],ecx
  a489c9:	mov    DWORD PTR [esp],eax
  a489cc:	mov    DWORD PTR [esp+0x8],0x0
  a489d4:	call   14f72b9  ; UnityEngine.Animation::Play
  a489d9:	inc    esi
  a489da:	mov    eax,DWORD PTR [ebp+0x8]
  a489dd:	mov    eax,DWORD PTR [eax+0x38]
  a489e0:	test   eax,eax
  a489e2:	jne    a48984
  a489e4:	jmp    a4991d
  a489e9:	lea    eax,[ebx+0x4584c]
  a489ef:	mov    eax,DWORD PTR [eax]
  a489f1:	test   BYTE PTR [eax+0xb2],0x1
  a489f8:	je     a48a08
  a489fa:	cmp    DWORD PTR [eax+0x60],0x0
  a489fe:	jne    a48a08
  a48a00:	mov    DWORD PTR [esp],eax
  a48a03:	call   1db0b8
  a48a08:	mov    DWORD PTR [esp+0x4],0x0
  a48a10:	mov    DWORD PTR [esp],0x0
  a48a17:	call   1066e8c  ; DIContainerInfrastructure::get_TutorialMgr
  a48a1c:	mov    edi,eax
  a48a1e:	lea    esi,[ebx+0x430e4]
  a48a24:	mov    eax,DWORD PTR [esi]
  a48a26:	test   BYTE PTR [eax+0xb2],0x1
  a48a2d:	je     a48a3f
  a48a2f:	cmp    DWORD PTR [eax+0x60],0x0
  a48a33:	jne    a48a3f
  a48a35:	mov    DWORD PTR [esp],eax
  a48a38:	call   1db0b8
  a48a3d:	mov    eax,DWORD PTR [esi]
  a48a3f:	test   edi,edi
  a48a41:	je     a4991d
  a48a47:	mov    eax,DWORD PTR [eax+0x50]
  a48a4a:	mov    eax,DWORD PTR [eax]
  a48a4c:	mov    DWORD PTR [esp+0x18],eax
  a48a50:	lea    eax,[ebx+0x45f9c]
  a48a56:	mov    eax,DWORD PTR [eax]
  a48a58:	lea    ecx,[ebx+0x57f94]  ; literal "battle_won_wheel_started"
  a48a5e:	mov    ecx,DWORD PTR [ecx]
  a48a60:	mov    DWORD PTR [esp+0x14],ecx
  a48a64:	mov    ecx,DWORD PTR [edi]
  a48a66:	mov    DWORD PTR [esp+0x1c],edi
  a48a6a:	movzx  edx,WORD PTR [ecx+0xaa]
  a48a71:	test   edx,edx
  a48a73:	je     a48a88
  a48a75:	mov    edi,DWORD PTR [ecx+0x4c]
  a48a78:	xor    esi,esi
  a48a7a:	cmp    DWORD PTR [edi+esi*8],eax
  a48a7d:	je     a4980b
  a48a83:	inc    esi
  a48a84:	cmp    esi,edx
  a48a86:	jb     a48a7a
  a48a88:	mov    DWORD PTR [esp+0x4],eax
  a48a8c:	mov    esi,DWORD PTR [esp+0x1c]
  a48a90:	mov    DWORD PTR [esp],esi
  a48a93:	mov    DWORD PTR [esp+0x8],0x4
  a48a9b:	call   1c1964
  a48aa0:	jmp    a4981a
  a48aa5:	lea    eax,[ebx+0x4584c]
  a48aab:	mov    eax,DWORD PTR [eax]
  a48aad:	test   BYTE PTR [eax+0xb2],0x1
  a48ab4:	je     a48ac4
  a48ab6:	cmp    DWORD PTR [eax+0x60],0x0
  a48aba:	jne    a48ac4
  a48abc:	mov    DWORD PTR [esp],eax
  a48abf:	call   1db0b8
  a48ac4:	mov    DWORD PTR [esp+0x4],0x0
  a48acc:	mov    DWORD PTR [esp],0x0
  a48ad3:	call   10768c2  ; DIContainerInfrastructure::get_AudioManager
  a48ad8:	test   eax,eax
  a48ada:	je     a4991d
  a48ae0:	lea    ecx,[ebx+0x5903c]  ; literal "background_wheel_enter_loop"
  a48ae6:	mov    ecx,DWORD PTR [ecx]
  a48ae8:	mov    DWORD PTR [esp+0x4],ecx
  a48aec:	mov    DWORD PTR [esp],eax
  a48aef:	mov    DWORD PTR [esp+0x8],0x0
  a48af7:	call   10c6754  ; SoundManager::PlaySound
  a48afc:	mov    eax,DWORD PTR [edi+0x38]
  a48aff:	test   eax,eax
  a48b01:	je     a4991d
  a48b07:	mov    eax,DWORD PTR [eax+0x58]
  a48b0a:	test   eax,eax
  a48b0c:	je     a4991d
  a48b12:	lea    ecx,[ebx+0x59040]  ; literal "Value_Counting"
  a48b18:	mov    ecx,DWORD PTR [ecx]
  a48b1a:	mov    DWORD PTR [esp+0x4],ecx
  a48b1e:	mov    DWORD PTR [esp],eax
  a48b21:	mov    DWORD PTR [esp+0x8],0x0
  a48b29:	call   14f72b9  ; UnityEngine.Animation::Play
  a48b2e:	mov    eax,DWORD PTR [edi+0x38]
  a48b31:	test   eax,eax
  a48b33:	je     a4991d
  a48b39:	mov    ecx,DWORD PTR [eax+0x48]
  a48b3c:	test   ecx,ecx
  a48b3e:	je     a4991d
  a48b44:	cvtsi2ss xmm0,DWORD PTR [ecx+0x24]
  a48b49:	divss  xmm0,DWORD PTR [ebx-0x628cc8]
  a48b51:	cvttss2si ecx,xmm0
  a48b55:	mov    DWORD PTR [edi+0x8],ecx
  a48b58:	shl    ecx,0x2
  a48b5b:	mov    DWORD PTR [edi+0xc],ecx
  a48b5e:	mov    DWORD PTR [edi+0x10],0x0
  a48b65:	mov    DWORD PTR [edi+0x14],0x0
  a48b6c:	mov    eax,DWORD PTR [eax+0x48]
  a48b6f:	test   eax,eax
  a48b71:	je     a4991d
  a48b77:	xorps  xmm0,xmm0
  a48b7a:	cvtsi2ss xmm0,DWORD PTR [eax+0x30]
  a48b7f:	cvtsi2ss xmm1,ecx
  a48b83:	divss  xmm0,xmm1
  a48b87:	movss  DWORD PTR [edi+0x18],xmm0
  a48b8c:	mov    DWORD PTR [esp+0x4],0x0
  a48b94:	mov    DWORD PTR [esp],0x0
  a48b9b:	call   10659dc  ; DIContainerLogic::GetPacingBalancing
  a48ba0:	test   eax,eax
  a48ba2:	je     a4991d
  a48ba8:	mov    DWORD PTR [esp],eax
  a48bab:	mov    DWORD PTR [esp+0x4],0x0
  a48bb3:	call   781a6d  ; PacingBalancing::get_ScoringAnimationMaxTime
  a48bb8:	fstp   DWORD PTR [esp+0x2c]
  a48bbc:	movss  xmm0,DWORD PTR [esp+0x2c]
  a48bc2:	movss  DWORD PTR [edi+0x1c],xmm0
  a48bc7:	mulss  xmm0,DWORD PTR [edi+0x18]
  a48bcc:	movss  DWORD PTR [edi+0x20],xmm0
  a48bd1:	mov    DWORD PTR [esp+0x4],0x0
  a48bd9:	mov    DWORD PTR [esp],0x0
  a48be0:	call   17755ca  ; UnityEngine.Time::get_realtimeSinceStartup
  a48be5:	fstp   DWORD PTR [edi+0x24]
  a48be8:	mov    DWORD PTR [edi+0x28],0x0
  a48bef:	mov    DWORD PTR [edi+0x2c],0x0
  a48bf6:	mov    eax,DWORD PTR [edi+0x38]
  a48bf9:	test   eax,eax
  a48bfb:	je     a4991d
  a48c01:	mov    ecx,DWORD PTR [eax+0x48]
  a48c04:	test   ecx,ecx
  a48c06:	je     a4991d
  a48c0c:	mov    ecx,DWORD PTR [ecx+0x34]
  a48c0f:	mov    DWORD PTR [edi+0x30],ecx
  a48c12:	mov    esi,DWORD PTR [eax+0xc0]
  a48c18:	lea    eax,[ebx+0x44ebc]
  a48c1e:	mov    eax,DWORD PTR [eax]
  a48c20:	test   BYTE PTR [eax+0xb2],0x1
  a48c27:	je     a48c37
  a48c29:	cmp    DWORD PTR [eax+0x60],0x0
  a48c2d:	jne    a48c37
  a48c2f:	mov    DWORD PTR [esp],eax
  a48c32:	call   1db0b8
  a48c37:	lea    eax,[edi+0x20]
  a48c3a:	mov    DWORD PTR [esp+0x1c],eax
  a48c3e:	lea    eax,[edi+0x24]
  a48c41:	mov    DWORD PTR [esp+0x14],eax
  a48c45:	lea    eax,[edi+0x28]
  a48c48:	mov    DWORD PTR [esp+0x10],eax
  a48c4c:	lea    eax,[edi+0x2c]
  a48c4f:	mov    DWORD PTR [esp+0x18],eax
  a48c53:	mov    DWORD PTR [esp+0x4],esi
  a48c57:	mov    DWORD PTR [esp+0x8],0x0
  a48c5f:	mov    DWORD PTR [esp],0x0
  a48c66:	call   1679a11  ; UnityEngine.Object::op_Implicit
  a48c6b:	test   al,al
  a48c6d:	je     a48ce3
  a48c6f:	mov    eax,DWORD PTR [edi+0x38]
  a48c72:	test   eax,eax
  a48c74:	je     a4991d
  a48c7a:	mov    DWORD PTR [esp],eax
  a48c7d:	mov    DWORD PTR [esp+0x4],0x0
  a48c85:	call   12501cb  ; System.Object::GetType
  a48c8a:	lea    ecx,[ebx+0x59044]  ; literal "Starting scoring sound."
  a48c90:	mov    ecx,DWORD PTR [ecx]
  a48c92:	mov    DWORD PTR [esp+0x8],ecx
  a48c96:	mov    DWORD PTR [esp+0x4],eax
  a48c9a:	mov    DWORD PTR [esp+0xc],0x0
  a48ca2:	mov    DWORD PTR [esp],0x0
  a48ca9:	call   1066ae8  ; DebugLog::Log
  a48cae:	mov    eax,DWORD PTR [edi+0x38]
  a48cb1:	test   eax,eax
  a48cb3:	je     a4991d
  a48cb9:	mov    eax,DWORD PTR [eax+0xc0]
  a48cbf:	test   eax,eax
  a48cc1:	je     a4991d
  a48cc7:	lea    ecx,[ebx+0x59048]  ; literal "score_counting"
  a48ccd:	mov    ecx,DWORD PTR [ecx]
  a48ccf:	mov    DWORD PTR [esp+0x4],ecx
  a48cd3:	mov    DWORD PTR [esp],eax
  a48cd6:	mov    DWORD PTR [esp+0x8],0x0
  a48cde:	call   10c80e8  ; SoundTriggerList::OnTriggerEventFired
  a48ce3:	mov    esi,DWORD PTR [esp+0x10]
  a48ce7:	mov    DWORD PTR [esp+0x4],0x0
  a48cef:	mov    DWORD PTR [esp],0x0
  a48cf6:	call   17755ca  ; UnityEngine.Time::get_realtimeSinceStartup
  a48cfb:	fstp   DWORD PTR [esp+0x28]
  a48cff:	movss  xmm1,DWORD PTR [esp+0x28]
  a48d05:	mov    eax,DWORD PTR [esp+0x14]
  a48d09:	subss  xmm1,DWORD PTR [eax]
  a48d0d:	movss  DWORD PTR [esi],xmm1
  a48d11:	mov    eax,DWORD PTR [esp+0x1c]
  a48d15:	divss  xmm1,DWORD PTR [eax]
  a48d19:	movss  xmm0,DWORD PTR [ebx-0x64fc28]
  a48d21:	minss  xmm0,xmm1
  a48d25:	mov    eax,DWORD PTR [esp+0x18]
  a48d29:	movss  DWORD PTR [eax],xmm0
  a48d2d:	mov    eax,DWORD PTR [edi+0x38]
  a48d30:	test   eax,eax
  a48d32:	je     a4991d
  a48d38:	mov    ecx,DWORD PTR [eax+0x48]
  a48d3b:	test   ecx,ecx
  a48d3d:	je     a4991d
  a48d43:	xorps  xmm1,xmm1
  a48d46:	cvtsi2ss xmm1,DWORD PTR [ecx+0x30]
  a48d4b:	mulss  xmm1,xmm0
  a48d4f:	cvttss2si ecx,xmm1
  a48d53:	mov    DWORD PTR [edi+0x10],ecx
  a48d56:	mov    edx,DWORD PTR [eax+0x48]
  a48d59:	test   edx,edx
  a48d5b:	je     a4991d
  a48d61:	xorps  xmm1,xmm1
  a48d64:	cvtsi2ss xmm1,DWORD PTR [edx+0x34]
  a48d69:	mulss  xmm0,xmm1
  a48d6d:	cvttss2si edx,xmm0
  a48d71:	mov    DWORD PTR [edi+0x30],edx
  a48d74:	mov    esi,DWORD PTR [eax+0x48]
  a48d77:	test   esi,esi
  a48d79:	je     a4991d
  a48d7f:	lea    edx,[edi+0x30]
  a48d82:	mov    esi,DWORD PTR [esi+0x30]
  a48d85:	cmp    ecx,esi
  a48d87:	jle    a48d8c
  a48d89:	mov    DWORD PTR [edi+0x10],esi
  a48d8c:	mov    esi,DWORD PTR [eax+0xb0]
  a48d92:	mov    DWORD PTR [esp],edx
  a48d95:	mov    DWORD PTR [esp+0x4],0x0
  a48d9d:	call   100342f
  a48da2:	test   esi,esi
  a48da4:	je     a4991d
  a48daa:	mov    DWORD PTR [esp+0x4],eax
  a48dae:	mov    DWORD PTR [esp],esi
  a48db1:	mov    DWORD PTR [esp+0x8],0x0
  a48db9:	call   e7d863  ; UILabel::set_text
  a48dbe:	mov    eax,DWORD PTR [edi+0x14]
  a48dc1:	cmp    eax,0x2
  a48dc4:	je     a49537
  a48dca:	cmp    eax,0x1
  a48dcd:	jne    a49546
  a48dd3:	mov    ecx,DWORD PTR [edi+0x8]
  a48dd6:	add    ecx,ecx
  a48dd8:	jmp    a4953b
  a48ddd:	cmp    DWORD PTR [edi+0x14],0x0
  a48de1:	jne    a4908b
  a48de7:	mov    DWORD PTR [esp+0x40],0x0
  a48def:	lea    eax,[ebx+0x43120]
  a48df5:	mov    DWORD PTR [esp+0x14],eax
  a48df9:	mov    eax,DWORD PTR [eax]
  a48dfb:	lea    ecx,[esp+0x40]
  a48dff:	mov    DWORD PTR [esp+0x4],ecx
  a48e03:	mov    DWORD PTR [esp],eax
  a48e06:	call   20bf14
  a48e0b:	mov    esi,eax
  a48e0d:	lea    eax,[ebx+0x430e4]
  a48e13:	mov    DWORD PTR [esp+0x1c],eax
  a48e17:	mov    eax,DWORD PTR [eax]
  a48e19:	test   BYTE PTR [eax+0xb2],0x1
  a48e20:	je     a48e30
  a48e22:	cmp    DWORD PTR [eax+0x60],0x0
  a48e26:	jne    a48e30
  a48e28:	mov    DWORD PTR [esp],eax
  a48e2b:	call   1db0b8
  a48e30:	lea    eax,[ebx+0x5904c]  ; literal "play star animation "
  a48e36:	mov    eax,DWORD PTR [eax]
  a48e38:	mov    DWORD PTR [esp+0x8],esi
  a48e3c:	mov    DWORD PTR [esp+0x4],eax
  a48e40:	mov    DWORD PTR [esp+0xc],0x0
  a48e48:	mov    DWORD PTR [esp],0x0
  a48e4f:	call   cb2fed  ; System.String::Concat
  a48e54:	mov    DWORD PTR [esp+0x4],eax
  a48e58:	mov    DWORD PTR [esp+0x8],0x0
  a48e60:	mov    DWORD PTR [esp],0x0
  a48e67:	call   1068c69  ; DebugLog::Log
  a48e6c:	mov    eax,DWORD PTR [edi+0x38]
  a48e6f:	test   eax,eax
  a48e71:	je     a4991d
  a48e77:	mov    esi,DWORD PTR [eax+0x8c]
  a48e7d:	test   esi,esi
  a48e7f:	je     a4991d
  a48e85:	mov    ecx,DWORD PTR [edi+0x14]
  a48e88:	cmp    DWORD PTR [esi+0xc],ecx
  a48e8b:	ja     a48ead
  a48e8d:	mov    DWORD PTR [esp+0x18],ecx
  a48e91:	call   1fc7e4
  a48e96:	mov    DWORD PTR [esp],eax
  a48e99:	call   1fbb20
  a48e9e:	mov    ecx,DWORD PTR [esp+0x18]
  a48ea2:	mov    eax,DWORD PTR [edi+0x38]
  a48ea5:	test   eax,eax
  a48ea7:	je     a4991d
  a48ead:	mov    edi,DWORD PTR [eax+0x8c]
  a48eb3:	test   edi,edi
  a48eb5:	je     a4991d
  a48ebb:	mov    eax,DWORD PTR [esi+ecx*4+0x10]
  a48ebf:	mov    DWORD PTR [esp+0x18],eax
  a48ec3:	mov    eax,DWORD PTR [ebp+0x8]
  a48ec6:	mov    esi,DWORD PTR [eax+0x14]
  a48ec9:	cmp    DWORD PTR [edi+0xc],esi
  a48ecc:	ja     a48edb
  a48ece:	call   1fc7e4
  a48ed3:	mov    DWORD PTR [esp],eax
  a48ed6:	call   1fbb20
  a48edb:	mov    eax,DWORD PTR [edi+esi*4+0x10]
  a48edf:	test   eax,eax
  a48ee1:	je     a4991d
  a48ee7:	mov    DWORD PTR [esp],eax
  a48eea:	mov    DWORD PTR [esp+0x4],0x0
  a48ef2:	call   11b72b5  ; UISprite::get_spriteName
  a48ef7:	test   eax,eax
  a48ef9:	mov    edi,DWORD PTR [ebp+0x8]
  a48efc:	je     a4991d
  a48f02:	mov    ecx,DWORD PTR [esp+0x1c]
  a48f06:	mov    ecx,DWORD PTR [ecx]
  a48f08:	mov    ecx,DWORD PTR [ecx+0x50]
  a48f0b:	mov    ecx,DWORD PTR [ecx]
  a48f0d:	lea    edx,[ebx+0x58fb0]  ; literal "_Desaturated"
  a48f13:	mov    edx,DWORD PTR [edx]
  a48f15:	mov    DWORD PTR [esp+0x8],ecx
  a48f19:	mov    DWORD PTR [esp+0x4],edx
  a48f1d:	mov    DWORD PTR [esp],eax
  a48f20:	mov    DWORD PTR [esp+0xc],0x0
  a48f28:	call   cbfb3e  ; System.String::Replace
  a48f2d:	mov    ecx,DWORD PTR [esp+0x18]
  a48f31:	test   ecx,ecx
  a48f33:	je     a4991d
  a48f39:	mov    DWORD PTR [esp+0x4],eax
  a48f3d:	mov    DWORD PTR [esp],ecx
  a48f40:	mov    DWORD PTR [esp+0x8],0x0
  a48f48:	call   11b7154  ; UISprite::set_spriteName
  a48f4d:	mov    eax,DWORD PTR [edi+0x38]
  a48f50:	test   eax,eax
  a48f52:	je     a4991d
  a48f58:	mov    esi,DWORD PTR [eax+0x88]
  a48f5e:	test   esi,esi
  a48f60:	je     a4991d
  a48f66:	mov    edi,DWORD PTR [edi+0x14]
  a48f69:	cmp    DWORD PTR [esi+0xc],edi
  a48f6c:	ja     a48f7b
  a48f6e:	call   1fc7e4
  a48f73:	mov    DWORD PTR [esp],eax
  a48f76:	call   1fbb20
  a48f7b:	mov    eax,DWORD PTR [esi+edi*4+0x10]
  a48f7f:	test   eax,eax
  a48f81:	je     a4991d
  a48f87:	mov    DWORD PTR [esp],eax
  a48f8a:	mov    DWORD PTR [esp+0x4],0x0
  a48f92:	call   14f7174  ; UnityEngine.Animation::Play
  a48f97:	mov    ecx,DWORD PTR [ebp+0x8]
  a48f9a:	mov    eax,DWORD PTR [ecx+0x38]
  a48f9d:	test   eax,eax
  a48f9f:	je     a4991d
  a48fa5:	mov    esi,DWORD PTR [eax+0x90]
  a48fab:	test   esi,esi
  a48fad:	je     a4991d
  a48fb3:	mov    edi,DWORD PTR [ecx+0x14]
  a48fb6:	cmp    DWORD PTR [esi+0xc],edi
  a48fb9:	ja     a48fc8
  a48fbb:	call   1fc7e4
  a48fc0:	mov    DWORD PTR [esp],eax
  a48fc3:	call   1fbb20
  a48fc8:	mov    eax,DWORD PTR [esi+edi*4+0x10]
  a48fcc:	test   eax,eax
  a48fce:	je     a4991d
  a48fd4:	mov    DWORD PTR [esp],eax
  a48fd7:	mov    DWORD PTR [esp+0x4],0x0
  a48fdf:	call   167a3a0  ; UnityEngine.ParticleSystem::Play
  a48fe4:	lea    eax,[ebx+0x4584c]
  a48fea:	mov    eax,DWORD PTR [eax]
  a48fec:	test   BYTE PTR [eax+0xb2],0x1
  a48ff3:	mov    edi,DWORD PTR [ebp+0x8]
  a48ff6:	je     a49006
  a48ff8:	cmp    DWORD PTR [eax+0x60],0x0
  a48ffc:	jne    a49006
  a48ffe:	mov    DWORD PTR [esp],eax
  a49001:	call   1db0b8
  a49006:	mov    DWORD PTR [esp+0x4],0x0
  a4900e:	mov    DWORD PTR [esp],0x0
  a49015:	call   10768c2  ; DIContainerInfrastructure::get_AudioManager
  a4901a:	mov    esi,eax
  a4901c:	mov    eax,DWORD PTR [edi+0x14]
  a4901f:	inc    eax
  a49020:	mov    DWORD PTR [esp+0x3c],eax
  a49024:	mov    eax,DWORD PTR [esp+0x14]
  a49028:	mov    eax,DWORD PTR [eax]
  a4902a:	lea    ecx,[esp+0x3c]
  a4902e:	mov    DWORD PTR [esp+0x4],ecx
  a49032:	mov    DWORD PTR [esp],eax
  a49035:	call   20bf14
  a4903a:	lea    ecx,[ebx+0x59050]  ; literal "UI_Star_"
  a49040:	mov    ecx,DWORD PTR [ecx]
  a49042:	mov    DWORD PTR [esp+0x8],eax
  a49046:	mov    DWORD PTR [esp+0x4],ecx
  a4904a:	mov    DWORD PTR [esp+0xc],0x0
  a49052:	mov    DWORD PTR [esp],0x0
  a49059:	call   cb2fed  ; System.String::Concat
  a4905e:	test   esi,esi
  a49060:	je     a4991d
  a49066:	mov    DWORD PTR [esp+0x4],eax
  a4906a:	mov    DWORD PTR [esp],esi
  a4906d:	mov    DWORD PTR [esp+0x8],0x0
  a49075:	call   10c6754  ; SoundManager::PlaySound
  a4907a:	inc    DWORD PTR [edi+0x14]
  a4907d:	mov    eax,DWORD PTR [edi+0x38]
  a49080:	test   eax,eax
  a49082:	je     a4991d
  a49088:	mov    ecx,DWORD PTR [edi+0x10]
  a4908b:	mov    edx,DWORD PTR [eax+0x48]
  a4908e:	test   edx,edx
  a49090:	je     a4991d
  a49096:	mov    edx,DWORD PTR [edx+0x30]
  a49099:	cmp    ecx,edx
  a4909b:	jge    a490a0
  a4909d:	mov    DWORD PTR [edi+0x10],edx
  a490a0:	mov    esi,DWORD PTR [eax+0xb0]
  a490a6:	lea    eax,[edi+0x30]
  a490a9:	mov    DWORD PTR [esp],eax
  a490ac:	mov    DWORD PTR [esp+0x4],0x0
  a490b4:	call   100342f
  a490b9:	test   esi,esi
  a490bb:	je     a4991d
  a490c1:	mov    DWORD PTR [esp+0x4],eax
  a490c5:	mov    DWORD PTR [esp],esi
  a490c8:	mov    DWORD PTR [esp+0x8],0x0
  a490d0:	call   e7d863  ; UILabel::set_text
  a490d5:	mov    BYTE PTR [edi+0x34],0x0
  a490d9:	mov    eax,DWORD PTR [edi+0x14]
  a490dc:	test   eax,eax
  a490de:	je     a490ec
  a490e0:	cmp    eax,0x1
  a490e3:	jne    a490f9
  a490e5:	mov    ecx,DWORD PTR [edi+0x8]
  a490e8:	add    ecx,ecx
  a490ea:	jmp    a49106
  a490ec:	mov    ecx,DWORD PTR [edi+0x10]
  a490ef:	cmp    ecx,DWORD PTR [edi+0x8]
  a490f2:	jge    a4910f
  a490f4:	jmp    a493b1
  a490f9:	cmp    eax,0x2
  a490fc:	jne    a493b1
  a49102:	imul   ecx,DWORD PTR [edi+0x8],0x3
  a49106:	cmp    DWORD PTR [edi+0x10],ecx
  a49109:	jl     a493b1
  a4910f:	mov    DWORD PTR [esp+0x38],eax
  a49113:	lea    eax,[ebx+0x43120]
  a49119:	mov    DWORD PTR [esp+0x14],eax
  a4911d:	mov    eax,DWORD PTR [eax]
  a4911f:	lea    ecx,[esp+0x38]
  a49123:	mov    DWORD PTR [esp+0x4],ecx
  a49127:	mov    DWORD PTR [esp],eax
  a4912a:	call   20bf14
  a4912f:	mov    esi,eax
  a49131:	lea    eax,[ebx+0x430e4]
  a49137:	mov    DWORD PTR [esp+0x1c],eax
  a4913b:	mov    eax,DWORD PTR [eax]
  a4913d:	test   BYTE PTR [eax+0xb2],0x1
  a49144:	je     a49154
  a49146:	cmp    DWORD PTR [eax+0x60],0x0
  a4914a:	jne    a49154
  a4914c:	mov    DWORD PTR [esp],eax
  a4914f:	call   1db0b8
  a49154:	lea    eax,[ebx+0x5904c]  ; literal "play star animation "
  a4915a:	mov    eax,DWORD PTR [eax]
  a4915c:	mov    DWORD PTR [esp+0x8],esi
  a49160:	mov    DWORD PTR [esp+0x4],eax
  a49164:	mov    DWORD PTR [esp+0xc],0x0
  a4916c:	mov    DWORD PTR [esp],0x0
  a49173:	call   cb2fed  ; System.String::Concat
  a49178:	mov    DWORD PTR [esp+0x4],eax
  a4917c:	mov    DWORD PTR [esp+0x8],0x0
  a49184:	mov    DWORD PTR [esp],0x0
  a4918b:	call   1068c69  ; DebugLog::Log
  a49190:	mov    eax,DWORD PTR [edi+0x38]
  a49193:	test   eax,eax
  a49195:	je     a4991d
  a4919b:	mov    esi,DWORD PTR [eax+0x8c]
  a491a1:	test   esi,esi
  a491a3:	je     a4991d
  a491a9:	mov    ecx,DWORD PTR [edi+0x14]
  a491ac:	cmp    DWORD PTR [esi+0xc],ecx
  a491af:	ja     a491d1
  a491b1:	mov    DWORD PTR [esp+0x18],ecx
  a491b5:	call   1fc7e4
  a491ba:	mov    DWORD PTR [esp],eax
  a491bd:	call   1fbb20
  a491c2:	mov    ecx,DWORD PTR [esp+0x18]
  a491c6:	mov    eax,DWORD PTR [edi+0x38]
  a491c9:	test   eax,eax
  a491cb:	je     a4991d
  a491d1:	mov    edi,DWORD PTR [eax+0x8c]
  a491d7:	test   edi,edi
  a491d9:	je     a4991d
  a491df:	mov    eax,DWORD PTR [esi+ecx*4+0x10]
  a491e3:	mov    DWORD PTR [esp+0x18],eax
  a491e7:	mov    eax,DWORD PTR [ebp+0x8]
  a491ea:	mov    esi,DWORD PTR [eax+0x14]
  a491ed:	cmp    DWORD PTR [edi+0xc],esi
  a491f0:	ja     a491ff
  a491f2:	call   1fc7e4
  a491f7:	mov    DWORD PTR [esp],eax
  a491fa:	call   1fbb20
  a491ff:	mov    eax,DWORD PTR [edi+esi*4+0x10]
  a49203:	test   eax,eax
  a49205:	je     a4991d
  a4920b:	mov    DWORD PTR [esp],eax
  a4920e:	mov    DWORD PTR [esp+0x4],0x0
  a49216:	call   11b72b5  ; UISprite::get_spriteName
  a4921b:	test   eax,eax
  a4921d:	mov    edi,DWORD PTR [ebp+0x8]
  a49220:	je     a4991d
  a49226:	mov    ecx,DWORD PTR [esp+0x1c]
  a4922a:	mov    ecx,DWORD PTR [ecx]
  a4922c:	mov    ecx,DWORD PTR [ecx+0x50]
  a4922f:	mov    ecx,DWORD PTR [ecx]
  a49231:	lea    edx,[ebx+0x58fb0]  ; literal "_Desaturated"
  a49237:	mov    edx,DWORD PTR [edx]
  a49239:	mov    DWORD PTR [esp+0x8],ecx
  a4923d:	mov    DWORD PTR [esp+0x4],edx
  a49241:	mov    DWORD PTR [esp],eax
  a49244:	mov    DWORD PTR [esp+0xc],0x0
  a4924c:	call   cbfb3e  ; System.String::Replace
  a49251:	mov    ecx,DWORD PTR [esp+0x18]
  a49255:	test   ecx,ecx
  a49257:	je     a4991d
  a4925d:	mov    DWORD PTR [esp+0x4],eax
  a49261:	mov    DWORD PTR [esp],ecx
  a49264:	mov    DWORD PTR [esp+0x8],0x0
  a4926c:	call   11b7154  ; UISprite::set_spriteName
  a49271:	mov    eax,DWORD PTR [edi+0x38]
  a49274:	test   eax,eax
  a49276:	je     a4991d
  a4927c:	mov    esi,DWORD PTR [eax+0x88]
  a49282:	test   esi,esi
  a49284:	je     a4991d
  a4928a:	mov    edi,DWORD PTR [edi+0x14]
  a4928d:	cmp    DWORD PTR [esi+0xc],edi
  a49290:	ja     a4929f
  a49292:	call   1fc7e4
  a49297:	mov    DWORD PTR [esp],eax
  a4929a:	call   1fbb20
  a4929f:	mov    eax,DWORD PTR [esi+edi*4+0x10]
  a492a3:	test   eax,eax
  a492a5:	je     a4991d
  a492ab:	mov    DWORD PTR [esp],eax
  a492ae:	mov    DWORD PTR [esp+0x4],0x0
  a492b6:	call   14f7174  ; UnityEngine.Animation::Play
  a492bb:	mov    ecx,DWORD PTR [ebp+0x8]
  a492be:	mov    eax,DWORD PTR [ecx+0x38]
  a492c1:	test   eax,eax
  a492c3:	je     a4991d
  a492c9:	mov    esi,DWORD PTR [eax+0x90]
  a492cf:	test   esi,esi
  a492d1:	je     a4991d
  a492d7:	mov    edi,DWORD PTR [ecx+0x14]
  a492da:	cmp    DWORD PTR [esi+0xc],edi
  a492dd:	ja     a492ec
  a492df:	call   1fc7e4
  a492e4:	mov    DWORD PTR [esp],eax
  a492e7:	call   1fbb20
  a492ec:	mov    eax,DWORD PTR [esi+edi*4+0x10]
  a492f0:	test   eax,eax
  a492f2:	je     a4991d
  a492f8:	mov    DWORD PTR [esp],eax
  a492fb:	mov    DWORD PTR [esp+0x4],0x0
  a49303:	call   167a3a0  ; UnityEngine.ParticleSystem::Play
  a49308:	lea    eax,[ebx+0x4584c]
  a4930e:	mov    eax,DWORD PTR [eax]
  a49310:	test   BYTE PTR [eax+0xb2],0x1
  a49317:	mov    edi,DWORD PTR [ebp+0x8]
  a4931a:	je     a4932a
  a4931c:	cmp    DWORD PTR [eax+0x60],0x0
  a49320:	jne    a4932a
  a49322:	mov    DWORD PTR [esp],eax
  a49325:	call   1db0b8
  a4932a:	mov    DWORD PTR [esp+0x4],0x0
  a49332:	mov    DWORD PTR [esp],0x0
  a49339:	call   10768c2  ; DIContainerInfrastructure::get_AudioManager
  a4933e:	mov    esi,eax
  a49340:	mov    eax,DWORD PTR [edi+0x14]
  a49343:	inc    eax
  a49344:	mov    DWORD PTR [esp+0x34],eax
  a49348:	mov    eax,DWORD PTR [esp+0x14]
  a4934c:	mov    eax,DWORD PTR [eax]
  a4934e:	lea    ecx,[esp+0x34]
  a49352:	mov    DWORD PTR [esp+0x4],ecx
  a49356:	mov    DWORD PTR [esp],eax
  a49359:	call   20bf14
  a4935e:	lea    ecx,[ebx+0x59050]  ; literal "UI_Star_"
  a49364:	mov    ecx,DWORD PTR [ecx]
  a49366:	mov    DWORD PTR [esp+0x8],eax
  a4936a:	mov    DWORD PTR [esp+0x4],ecx
  a4936e:	mov    DWORD PTR [esp+0xc],0x0
  a49376:	mov    DWORD PTR [esp],0x0
  a4937d:	call   cb2fed  ; System.String::Concat
  a49382:	test   esi,esi
  a49384:	je     a4991d
  a4938a:	mov    DWORD PTR [esp+0x4],eax
  a4938e:	mov    DWORD PTR [esp],esi
  a49391:	mov    DWORD PTR [esp+0x8],0x0
  a49399:	call   10c6754  ; SoundManager::PlaySound
  a4939e:	mov    eax,DWORD PTR [edi+0x14]
  a493a1:	inc    eax
  a493a2:	mov    DWORD PTR [edi+0x14],eax
  a493a5:	cmp    BYTE PTR [edi+0x34],0x0
  a493a9:	je     a490dc
  a493af:	jmp    a493b5
  a493b1:	mov    BYTE PTR [edi+0x34],0x1
  a493b5:	lea    eax,[ebx+0x4584c]
  a493bb:	mov    eax,DWORD PTR [eax]
  a493bd:	test   BYTE PTR [eax+0xb2],0x1
  a493c4:	je     a493d4
  a493c6:	cmp    DWORD PTR [eax+0x60],0x0
  a493ca:	jne    a493d4
  a493cc:	mov    DWORD PTR [esp],eax
  a493cf:	call   1db0b8
  a493d4:	mov    DWORD PTR [esp+0x4],0x0
  a493dc:	mov    DWORD PTR [esp],0x0
  a493e3:	call   10768c2  ; DIContainerInfrastructure::get_AudioManager
  a493e8:	test   eax,eax
  a493ea:	je     a4991d
  a493f0:	lea    ecx,[ebx+0x5903c]  ; literal "background_wheel_enter_loop"
  a493f6:	mov    ecx,DWORD PTR [ecx]
  a493f8:	mov    DWORD PTR [esp+0x4],ecx
  a493fc:	mov    DWORD PTR [esp],eax
  a493ff:	mov    DWORD PTR [esp+0x8],0x0
  a49407:	call   10c64b0  ; SoundManager::StopSound
  a4940c:	mov    eax,DWORD PTR [edi+0x38]
  a4940f:	test   eax,eax
  a49411:	je     a4991d
  a49417:	mov    eax,DWORD PTR [eax+0x58]
  a4941a:	test   eax,eax
  a4941c:	je     a4991d
  a49422:	mov    DWORD PTR [esp],eax
  a49425:	mov    DWORD PTR [esp+0x4],0x0
  a4942d:	call   14f6d4c  ; UnityEngine.Animation::Stop
  a49432:	mov    eax,DWORD PTR [edi+0x38]
  a49435:	test   eax,eax
  a49437:	je     a4991d
  a4943d:	mov    esi,DWORD PTR [eax+0xc0]
  a49443:	lea    eax,[ebx+0x44ebc]
  a49449:	mov    eax,DWORD PTR [eax]
  a4944b:	test   BYTE PTR [eax+0xb2],0x1
  a49452:	je     a49462
  a49454:	cmp    DWORD PTR [eax+0x60],0x0
  a49458:	jne    a49462
  a4945a:	mov    DWORD PTR [esp],eax
  a4945d:	call   1db0b8
  a49462:	mov    DWORD PTR [esp+0x4],esi
  a49466:	mov    DWORD PTR [esp+0x8],0x0
  a4946e:	mov    DWORD PTR [esp],0x0
  a49475:	call   1679a11  ; UnityEngine.Object::op_Implicit
  a4947a:	test   al,al
  a4947c:	je     a494f2
  a4947e:	mov    eax,DWORD PTR [edi+0x38]
  a49481:	test   eax,eax
  a49483:	je     a4991d
  a49489:	mov    DWORD PTR [esp],eax
  a4948c:	mov    DWORD PTR [esp+0x4],0x0
  a49494:	call   12501cb  ; System.Object::GetType
  a49499:	lea    ecx,[ebx+0x59054]  ; literal "Stopping scoring sound."
  a4949f:	mov    ecx,DWORD PTR [ecx]
  a494a1:	mov    DWORD PTR [esp+0x8],ecx
  a494a5:	mov    DWORD PTR [esp+0x4],eax
  a494a9:	mov    DWORD PTR [esp+0xc],0x0
  a494b1:	mov    DWORD PTR [esp],0x0
  a494b8:	call   1066ae8  ; DebugLog::Log
  a494bd:	mov    eax,DWORD PTR [edi+0x38]
  a494c0:	test   eax,eax
  a494c2:	je     a4991d
  a494c8:	mov    eax,DWORD PTR [eax+0xc0]
  a494ce:	test   eax,eax
  a494d0:	je     a4991d
  a494d6:	lea    ecx,[ebx+0x59048]  ; literal "score_counting"
  a494dc:	mov    ecx,DWORD PTR [ecx]
  a494de:	mov    DWORD PTR [esp+0x4],ecx
  a494e2:	mov    DWORD PTR [esp],eax
  a494e5:	mov    DWORD PTR [esp+0x8],0x0
  a494ed:	call   10c82d8  ; SoundTriggerList::OnTriggerEventStop
  a494f2:	lea    eax,[ebx+0x45664]
  a494f8:	mov    eax,DWORD PTR [eax]
  a494fa:	mov    DWORD PTR [esp],eax
  a494fd:	call   20bfb2
  a49502:	mov    esi,eax
  a49504:	mov    DWORD PTR [esp],esi
  a49507:	mov    DWORD PTR [esp+0x8],0x0
  a4950f:	mov    DWORD PTR [esp+0x4],0x3f800000
  a49517:	call   177a9d1  ; UnityEngine.WaitForSeconds::.ctor
  a4951c:	mov    DWORD PTR [edi+0x3c],esi
  a4951f:	mov    al,0x1
  a49521:	cmp    BYTE PTR [edi+0x40],0x0
  a49525:	jne    a49912
  a4952b:	mov    DWORD PTR [edi+0x44],0x3
  a49532:	jmp    a49912
  a49537:	imul   ecx,DWORD PTR [edi+0x8],0x3
  a4953b:	cmp    DWORD PTR [edi+0x10],ecx
  a4953e:	jl     a497ec
  a49544:	jmp    a4955a
  a49546:	test   eax,eax
  a49548:	jne    a497ec
  a4954e:	mov    ecx,DWORD PTR [edi+0x10]
  a49551:	cmp    ecx,DWORD PTR [edi+0x8]
  a49554:	jl     a497ec
  a4955a:	mov    DWORD PTR [esp+0x48],eax
  a4955e:	lea    eax,[ebx+0x43120]
  a49564:	mov    DWORD PTR [esp+0x14],eax
  a49568:	mov    eax,DWORD PTR [eax]
  a4956a:	lea    ecx,[esp+0x48]
  a4956e:	mov    DWORD PTR [esp+0x4],ecx
  a49572:	mov    DWORD PTR [esp],eax
  a49575:	call   20bf14
  a4957a:	mov    esi,eax
  a4957c:	lea    eax,[ebx+0x430e4]
  a49582:	mov    DWORD PTR [esp+0x1c],eax
  a49586:	mov    eax,DWORD PTR [eax]
  a49588:	test   BYTE PTR [eax+0xb2],0x1
  a4958f:	je     a4959f
  a49591:	cmp    DWORD PTR [eax+0x60],0x0
  a49595:	jne    a4959f
  a49597:	mov    DWORD PTR [esp],eax
  a4959a:	call   1db0b8
  a4959f:	lea    eax,[ebx+0x5904c]  ; literal "play star animation "
  a495a5:	mov    eax,DWORD PTR [eax]
  a495a7:	mov    DWORD PTR [esp+0x8],esi
  a495ab:	mov    DWORD PTR [esp+0x4],eax
  a495af:	mov    DWORD PTR [esp+0xc],0x0
  a495b7:	mov    DWORD PTR [esp],0x0
  a495be:	call   cb2fed  ; System.String::Concat
  a495c3:	mov    DWORD PTR [esp+0x4],eax
  a495c7:	mov    DWORD PTR [esp+0x8],0x0
  a495cf:	mov    DWORD PTR [esp],0x0
  a495d6:	call   1068c69  ; DebugLog::Log
  a495db:	mov    eax,DWORD PTR [edi+0x38]
  a495de:	test   eax,eax
  a495e0:	je     a4991d
  a495e6:	mov    esi,DWORD PTR [eax+0x8c]
  a495ec:	test   esi,esi
  a495ee:	je     a4991d
  a495f4:	mov    ecx,DWORD PTR [edi+0x14]
  a495f7:	cmp    DWORD PTR [esi+0xc],ecx
  a495fa:	ja     a4961c
  a495fc:	mov    DWORD PTR [esp+0x18],ecx
  a49600:	call   1fc7e4
  a49605:	mov    DWORD PTR [esp],eax
  a49608:	call   1fbb20
  a4960d:	mov    ecx,DWORD PTR [esp+0x18]
  a49611:	mov    eax,DWORD PTR [edi+0x38]
  a49614:	test   eax,eax
  a49616:	je     a4991d
  a4961c:	mov    edi,DWORD PTR [eax+0x8c]
  a49622:	test   edi,edi
  a49624:	je     a4991d
  a4962a:	mov    eax,DWORD PTR [esi+ecx*4+0x10]
  a4962e:	mov    DWORD PTR [esp+0x18],eax
  a49632:	mov    eax,DWORD PTR [ebp+0x8]
  a49635:	mov    esi,DWORD PTR [eax+0x14]
  a49638:	cmp    DWORD PTR [edi+0xc],esi
  a4963b:	ja     a4964a
  a4963d:	call   1fc7e4
  a49642:	mov    DWORD PTR [esp],eax
  a49645:	call   1fbb20
  a4964a:	mov    eax,DWORD PTR [edi+esi*4+0x10]
  a4964e:	test   eax,eax
  a49650:	je     a4991d
  a49656:	mov    DWORD PTR [esp],eax
  a49659:	mov    DWORD PTR [esp+0x4],0x0
  a49661:	call   11b72b5  ; UISprite::get_spriteName
  a49666:	test   eax,eax
  a49668:	mov    edi,DWORD PTR [ebp+0x8]
  a4966b:	je     a4991d
  a49671:	mov    ecx,DWORD PTR [esp+0x1c]
  a49675:	mov    ecx,DWORD PTR [ecx]
  a49677:	mov    ecx,DWORD PTR [ecx+0x50]
  a4967a:	mov    ecx,DWORD PTR [ecx]
  a4967c:	lea    edx,[ebx+0x58fb0]  ; literal "_Desaturated"
  a49682:	mov    edx,DWORD PTR [edx]
  a49684:	mov    DWORD PTR [esp+0x8],ecx
  a49688:	mov    DWORD PTR [esp+0x4],edx
  a4968c:	mov    DWORD PTR [esp],eax
  a4968f:	mov    DWORD PTR [esp+0xc],0x0
  a49697:	call   cbfb3e  ; System.String::Replace
  a4969c:	mov    ecx,DWORD PTR [esp+0x18]
  a496a0:	test   ecx,ecx
  a496a2:	je     a4991d
  a496a8:	mov    DWORD PTR [esp+0x4],eax
  a496ac:	mov    DWORD PTR [esp],ecx
  a496af:	mov    DWORD PTR [esp+0x8],0x0
  a496b7:	call   11b7154  ; UISprite::set_spriteName
  a496bc:	mov    eax,DWORD PTR [edi+0x38]
  a496bf:	test   eax,eax
  a496c1:	je     a4991d
  a496c7:	mov    esi,DWORD PTR [eax+0x88]
  a496cd:	test   esi,esi
  a496cf:	je     a4991d
  a496d5:	mov    edi,DWORD PTR [edi+0x14]
  a496d8:	cmp    DWORD PTR [esi+0xc],edi
  a496db:	ja     a496ea
  a496dd:	call   1fc7e4
  a496e2:	mov    DWORD PTR [esp],eax
  a496e5:	call   1fbb20
  a496ea:	mov    eax,DWORD PTR [esi+edi*4+0x10]
  a496ee:	test   eax,eax
  a496f0:	je     a4991d
  a496f6:	mov    DWORD PTR [esp],eax
  a496f9:	mov    DWORD PTR [esp+0x4],0x0
  a49701:	call   14f7174  ; UnityEngine.Animation::Play
  a49706:	mov    ecx,DWORD PTR [ebp+0x8]
  a49709:	mov    eax,DWORD PTR [ecx+0x38]
  a4970c:	test   eax,eax
  a4970e:	je     a4991d
  a49714:	mov    esi,DWORD PTR [eax+0x90]
  a4971a:	test   esi,esi
  a4971c:	je     a4991d
  a49722:	mov    edi,DWORD PTR [ecx+0x14]
  a49725:	cmp    DWORD PTR [esi+0xc],edi
  a49728:	ja     a49737
  a4972a:	call   1fc7e4
  a4972f:	mov    DWORD PTR [esp],eax
  a49732:	call   1fbb20
  a49737:	mov    eax,DWORD PTR [esi+edi*4+0x10]
  a4973b:	test   eax,eax
  a4973d:	je     a4991d
  a49743:	mov    DWORD PTR [esp],eax
  a49746:	mov    DWORD PTR [esp+0x4],0x0
  a4974e:	call   167a3a0  ; UnityEngine.ParticleSystem::Play
  a49753:	lea    eax,[ebx+0x4584c]
  a49759:	mov    eax,DWORD PTR [eax]
  a4975b:	test   BYTE PTR [eax+0xb2],0x1
  a49762:	mov    edi,DWORD PTR [ebp+0x8]
  a49765:	je     a49775
  a49767:	cmp    DWORD PTR [eax+0x60],0x0
  a4976b:	jne    a49775
  a4976d:	mov    DWORD PTR [esp],eax
  a49770:	call   1db0b8
  a49775:	mov    DWORD PTR [esp+0x4],0x0
  a4977d:	mov    DWORD PTR [esp],0x0
  a49784:	call   10768c2  ; DIContainerInfrastructure::get_AudioManager
  a49789:	mov    esi,eax
  a4978b:	mov    eax,DWORD PTR [edi+0x14]
  a4978e:	inc    eax
  a4978f:	mov    DWORD PTR [esp+0x44],eax
  a49793:	mov    eax,DWORD PTR [esp+0x14]
  a49797:	mov    eax,DWORD PTR [eax]
  a49799:	lea    ecx,[esp+0x44]
  a4979d:	mov    DWORD PTR [esp+0x4],ecx
  a497a1:	mov    DWORD PTR [esp],eax
  a497a4:	call   20bf14
  a497a9:	lea    ecx,[ebx+0x59050]  ; literal "UI_Star_"
  a497af:	mov    ecx,DWORD PTR [ecx]
  a497b1:	mov    DWORD PTR [esp+0x8],eax
  a497b5:	mov    DWORD PTR [esp+0x4],ecx
  a497b9:	mov    DWORD PTR [esp+0xc],0x0
  a497c1:	mov    DWORD PTR [esp],0x0
  a497c8:	call   cb2fed  ; System.String::Concat
  a497cd:	test   esi,esi
  a497cf:	je     a4991d
  a497d5:	mov    DWORD PTR [esp+0x4],eax
  a497d9:	mov    DWORD PTR [esp],esi
  a497dc:	mov    DWORD PTR [esp+0x8],0x0
  a497e4:	call   10c6754  ; SoundManager::PlaySound
  a497e9:	inc    DWORD PTR [edi+0x14]
  a497ec:	mov    DWORD PTR [edi+0x3c],0x0
  a497f3:	mov    al,0x1
  a497f5:	cmp    BYTE PTR [edi+0x40],0x0
  a497f9:	jne    a49912
  a497ff:	mov    DWORD PTR [edi+0x44],0x2
  a49806:	jmp    a49912
  a4980b:	mov    eax,DWORD PTR [edi+esi*8+0x4]
  a4980f:	lea    eax,[ecx+eax*8+0xd4]
  a49816:	mov    esi,DWORD PTR [esp+0x1c]
  a4981a:	mov    ecx,DWORD PTR [eax+0x4]
  a4981d:	mov    DWORD PTR [esp+0xc],ecx
  a49821:	mov    ecx,DWORD PTR [esp+0x18]
  a49825:	mov    DWORD PTR [esp+0x8],ecx
  a49829:	mov    ecx,DWORD PTR [esp+0x14]
  a4982d:	mov    DWORD PTR [esp+0x4],ecx
  a49831:	mov    DWORD PTR [esp],esi
  a49834:	call   DWORD PTR [eax]
  a49836:	mov    edi,DWORD PTR [ebp+0x8]
  a49839:	mov    esi,edi
  a4983b:	mov    eax,DWORD PTR [esi+0x38]
  a4983e:	test   eax,eax
  a49840:	je     a4991d
  a49846:	mov    BYTE PTR [eax+0xf0],0x1
  a4984d:	mov    DWORD PTR [esp+0x4],0x0
  a49855:	mov    DWORD PTR [esp],0x0
  a4985c:	call   106bfe9  ; DIContainerInfrastructure::get_BackButtonMgr
  a49861:	test   eax,eax
  a49863:	je     a4991d
  a49869:	lea    ecx,[ebx+0x58fac]  ; literal "result_won_enter"
  a4986f:	mov    ecx,DWORD PTR [ecx]
  a49871:	mov    DWORD PTR [esp+0x4],ecx
  a49875:	mov    DWORD PTR [esp],eax
  a49878:	mov    DWORD PTR [esp+0x8],0x0
  a49880:	call   e1be84  ; AndroidBackButtonMgr::DeRegisterBlockReason
  a49885:	mov    DWORD PTR [esp+0x4],0x0
  a4988d:	mov    DWORD PTR [esp],0x0
  a49894:	call   106bfe9  ; DIContainerInfrastructure::get_BackButtonMgr
  a49899:	mov    DWORD PTR [esp+0x1c],eax
  a4989d:	mov    eax,DWORD PTR [esi+0x38]
  a498a0:	mov    DWORD PTR [esp+0x18],eax
  a498a4:	lea    eax,[ebx+0x4c81c]
  a498aa:	mov    esi,DWORD PTR [eax]
  a498ac:	lea    eax,[ebx+0x457f4]
  a498b2:	mov    eax,DWORD PTR [eax]
  a498b4:	mov    DWORD PTR [esp],eax
  a498b7:	call   20bfb2
  a498bc:	mov    edi,eax
  a498be:	mov    DWORD PTR [esp+0x30],esi
  a498c2:	mov    eax,DWORD PTR [esp+0x30]
  a498c6:	mov    DWORD PTR [esp+0x8],eax
  a498ca:	mov    eax,DWORD PTR [esp+0x18]
  a498ce:	mov    DWORD PTR [esp+0x4],eax
  a498d2:	mov    DWORD PTR [esp],edi
  a498d5:	mov    DWORD PTR [esp+0xc],0x0
  a498dd:	call   17176df  ; System.Action::.ctor
  a498e2:	mov    eax,DWORD PTR [esp+0x1c]
  a498e6:	test   eax,eax
  a498e8:	je     a4991d
  a498ea:	mov    DWORD PTR [esp+0x8],edi
  a498ee:	mov    DWORD PTR [esp],eax
  a498f1:	mov    DWORD PTR [esp+0xc],0x0
  a498f9:	mov    DWORD PTR [esp+0x4],0x3
  a49901:	call   e1c02d  ; AndroidBackButtonMgr::RegisterAction
  a49906:	mov    eax,DWORD PTR [ebp+0x8]
  a49909:	mov    DWORD PTR [eax+0x44],0xffffffff
  a49910:	xor    eax,eax
  a49912:	movzx  eax,al
  a49915:	lea    esp,[ebp-0xc]
  a49918:	pop    esi
  a49919:	pop    edi
  a4991a:	pop    ebx
  a4991b:	pop    ebp
  a4991c:	ret
  a4991d:	call   1fbc48
  a49922:	call   9ef4ac