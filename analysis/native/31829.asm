
analysis/libil2cpp-x86.so:     file format elf32-i386


Disassembly of section .text:

010c82d8:
 10c82d8:	push   ebp
 10c82d9:	mov    ebp,esp
 10c82db:	push   ebx
 10c82dc:	push   edi
 10c82dd:	push   esi
 10c82de:	and    esp,0xfffffff0
 10c82e1:	sub    esp,0x50
 10c82e4:	call   10c82e9
 10c82e9:	pop    ebx
 10c82ea:	add    ebx,0xe49c5b
 10c82f0:	mov    esi,DWORD PTR [ebp+0x8]
 10c82f3:	mov    al,BYTE PTR [ebx+0x63631]
 10c82f9:	test   al,al
 10c82fb:	jne    10c8314
 10c82fd:	lea    eax,[ebx-0x65ab38]
 10c8303:	mov    eax,DWORD PTR [eax]
 10c8305:	mov    DWORD PTR [esp],eax
 10c8308:	call   1ca6e8
 10c830d:	mov    BYTE PTR [ebx+0x63631],0x1
 10c8314:	xorps  xmm0,xmm0
 10c8317:	movaps XMMWORD PTR [esp+0x30],xmm0
 10c831c:	mov    eax,DWORD PTR [esi+0xc]
 10c831f:	test   eax,eax
 10c8321:	je     10c84a9
 10c8327:	lea    ecx,[ebx+0x4fd08]
 10c832d:	mov    ecx,DWORD PTR [ecx]
 10c832f:	mov    DWORD PTR [esp+0x8],ecx
 10c8333:	mov    DWORD PTR [esp+0x4],eax
 10c8337:	lea    eax,[esp+0x20]
 10c833b:	mov    DWORD PTR [esp],eax
 10c833e:	call   4c350f  ; shared address: System.Collections.Generic.List`1<object>::GetEnumerator | System.Collections.Generic.List`1<System.Configuration.ConfigurationProperty>::GetEnumerator | System.Collections.Generic.List`1<System.Net.Cookie>::GetEnumerator | +129 other aliases
 10c8343:	sub    esp,0x4
 10c8346:	movsd  xmm0,QWORD PTR [esp+0x20]
 10c834c:	movsd  xmm1,QWORD PTR [esp+0x28]
 10c8352:	movsd  QWORD PTR [esp+0x38],xmm1
 10c8358:	movsd  QWORD PTR [esp+0x30],xmm0
 10c835e:	lea    eax,[ebx+0x4fd10]
 10c8364:	mov    DWORD PTR [esp+0x1c],eax
 10c8368:	mov    eax,DWORD PTR [esp+0x1c]
 10c836c:	mov    eax,DWORD PTR [eax]
 10c836e:	mov    DWORD PTR [esp+0x4],eax
 10c8372:	lea    eax,[esp+0x30]
 10c8376:	mov    DWORD PTR [esp],eax
 10c8379:	call   447e4e
 10c837e:	test   al,al
 10c8380:	je     10c843e
 10c8386:	lea    eax,[ebx+0x4fd0c]
 10c838c:	mov    eax,DWORD PTR [eax]
 10c838e:	mov    DWORD PTR [esp+0x4],eax
 10c8392:	lea    eax,[esp+0x30]
 10c8396:	mov    DWORD PTR [esp],eax
 10c8399:	call   447f1e
 10c839e:	mov    esi,eax
 10c83a0:	test   esi,esi
 10c83a2:	je     10c8448
 10c83a8:	mov    edi,DWORD PTR [esi+0x8]
 10c83ab:	lea    eax,[ebx+0x430e4]
 10c83b1:	mov    eax,DWORD PTR [eax]
 10c83b3:	test   BYTE PTR [eax+0xb2],0x1
 10c83ba:	je     10c83ca
 10c83bc:	cmp    DWORD PTR [eax+0x60],0x0
 10c83c0:	jne    10c83ca
 10c83c2:	mov    DWORD PTR [esp],eax
 10c83c5:	call   1db0b8
 10c83ca:	mov    DWORD PTR [esp+0x8],edi
 10c83ce:	mov    eax,DWORD PTR [ebp+0xc]
 10c83d1:	mov    DWORD PTR [esp+0x4],eax
 10c83d5:	mov    DWORD PTR [esp+0xc],0x0
 10c83dd:	mov    DWORD PTR [esp],0x0
 10c83e4:	call   ca24cf  ; System.String::op_Equality
 10c83e9:	test   al,al
 10c83eb:	je     10c8368
 10c83f1:	lea    eax,[ebx+0x4584c]
 10c83f7:	mov    eax,DWORD PTR [eax]
 10c83f9:	test   BYTE PTR [eax+0xb2],0x1
 10c8400:	je     10c8410
 10c8402:	cmp    DWORD PTR [eax+0x60],0x0
 10c8406:	jne    10c8410
 10c8408:	mov    DWORD PTR [esp],eax
 10c840b:	call   1db0b8
 10c8410:	mov    DWORD PTR [esp+0x4],0x0
 10c8418:	mov    DWORD PTR [esp],0x0
 10c841f:	call   10768c2  ; DIContainerInfrastructure::get_AudioManager
 10c8424:	test   eax,eax
 10c8426:	je     10c8452
 10c8428:	mov    ecx,DWORD PTR [esi+0xc]
 10c842b:	mov    DWORD PTR [esp+0x4],ecx
 10c842f:	mov    DWORD PTR [esp],eax
 10c8432:	call   10c64b0  ; SoundManager::StopSound
 10c8437:	jmp    10c8368
 10c843c:	jmp    10c8459
 10c843e:	xor    esi,esi
 10c8440:	mov    al,0x1
 10c8442:	mov    DWORD PTR [esp+0x1c],eax
 10c8446:	jmp    10c8475
 10c8448:	call   1fbc48
 10c844d:	call   10a4f7a
 10c8452:	call   1fbc48
 10c8457:	jmp    10c84bb
 10c8459:	cmp    edx,0x1
 10c845c:	jne    10c84b3
 10c845e:	mov    DWORD PTR [esp],eax
 10c8461:	call   1ba3f0
 10c8466:	mov    esi,DWORD PTR [eax]
 10c8468:	call   1b9ce0
 10c846d:	mov    DWORD PTR [esp+0x1c],0x0
 10c8475:	lea    eax,[ebx+0x4fd14]
 10c847b:	mov    eax,DWORD PTR [eax]
 10c847d:	mov    DWORD PTR [esp+0x4],eax
 10c8481:	lea    eax,[esp+0x30]
 10c8485:	mov    DWORD PTR [esp],eax
 10c8488:	call   447df6
 10c848d:	mov    eax,DWORD PTR [esp+0x1c]
 10c8491:	test   al,al
 10c8493:	jne    10c84a1
 10c8495:	test   esi,esi
 10c8497:	je     10c84a1
 10c8499:	mov    DWORD PTR [esp],esi
 10c849c:	call   1fbb20
 10c84a1:	lea    esp,[ebp-0xc]
 10c84a4:	pop    esi
 10c84a5:	pop    edi
 10c84a6:	pop    ebx
 10c84a7:	pop    ebp
 10c84a8:	ret
 10c84a9:	call   1fbc48
 10c84ae:	call   10a4f7a
 10c84b3:	mov    DWORD PTR [esp],eax
 10c84b6:	call   1b9bd0
 10c84bb:	call   10a4f7a