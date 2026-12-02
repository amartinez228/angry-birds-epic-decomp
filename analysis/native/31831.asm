
analysis/libil2cpp-x86.so:     file format elf32-i386


Disassembly of section .text:

010255b2:
 10255b2:	push   ebp
 10255b3:	mov    ebp,esp
 10255b5:	push   ebx
 10255b6:	push   esi
 10255b7:	and    esp,0xfffffff0
 10255ba:	sub    esp,0x10
 10255bd:	call   10255c2
 10255c2:	pop    ebx
 10255c3:	add    ebx,0xeec982
 10255c9:	mov    al,BYTE PTR [ebx+0x631f7]
 10255cf:	test   al,al
 10255d1:	jne    10255ea
 10255d3:	lea    eax,[ebx-0x6591a4]
 10255d9:	mov    eax,DWORD PTR [eax]
 10255db:	mov    DWORD PTR [esp],eax
 10255de:	call   1ca6e8
 10255e3:	mov    BYTE PTR [ebx+0x631f7],0x1
 10255ea:	lea    eax,[ebx+0x4584c]
 10255f0:	mov    eax,DWORD PTR [eax]
 10255f2:	test   BYTE PTR [eax+0xb2],0x1
 10255f9:	je     1025609
 10255fb:	cmp    DWORD PTR [eax+0x60],0x0
 10255ff:	jne    1025609
 1025601:	mov    DWORD PTR [esp],eax
 1025604:	call   1db0b8
 1025609:	mov    DWORD PTR [esp+0x4],0x0
 1025611:	mov    DWORD PTR [esp],0x0
 1025618:	call   10768c2  ; DIContainerInfrastructure::get_AudioManager
 102561d:	mov    esi,eax
 102561f:	lea    eax,[ebx+0x44ebc]
 1025625:	mov    eax,DWORD PTR [eax]
 1025627:	test   BYTE PTR [eax+0xb2],0x1
 102562e:	je     102563e
 1025630:	cmp    DWORD PTR [eax+0x60],0x0
 1025634:	jne    102563e
 1025636:	mov    DWORD PTR [esp],eax
 1025639:	call   1db0b8
 102563e:	mov    DWORD PTR [esp+0x4],esi
 1025642:	mov    DWORD PTR [esp+0xc],0x0
 102564a:	mov    DWORD PTR [esp+0x8],0x0
 1025652:	mov    DWORD PTR [esp],0x0
 1025659:	call   167a0e6  ; UnityEngine.Object::op_Inequality
 102565e:	test   al,al
 1025660:	je     1025694
 1025662:	mov    eax,DWORD PTR [ebp+0x8]
 1025665:	mov    DWORD PTR [esp],eax
 1025668:	mov    DWORD PTR [esp+0x4],0x0
 1025670:	call   1501684  ; UnityEngine.Component::get_gameObject
 1025675:	test   esi,esi
 1025677:	je     102569b
 1025679:	mov    ecx,DWORD PTR [ebp+0xc]
 102567c:	mov    DWORD PTR [esp+0x8],eax
 1025680:	mov    DWORD PTR [esp+0x4],ecx
 1025684:	mov    DWORD PTR [esp],esi
 1025687:	mov    DWORD PTR [esp+0xc],0x0
 102568f:	call   10c6124  ; SoundManager::PlaySound
 1025694:	lea    esp,[ebp-0x8]
 1025697:	pop    esi
 1025698:	pop    ebx
 1025699:	pop    ebp
 102569a:	ret
 102569b:	call   1fbc48
 10256a0:	call   10231b1