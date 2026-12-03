
analysis/libil2cpp-x86.so:     file format elf32-i386


Disassembly of section .text:

010c80e8:
 10c80e8:	push   ebp
 10c80e9:	mov    ebp,esp
 10c80eb:	push   ebx
 10c80ec:	push   edi
 10c80ed:	push   esi
 10c80ee:	and    esp,0xfffffff0
 10c80f1:	sub    esp,0x50
 10c80f4:	call   10c80f9
 10c80f9:	pop    ebx
 10c80fa:	add    ebx,0xe49e4b
 10c8100:	mov    esi,DWORD PTR [ebp+0x8]
 10c8103:	mov    al,BYTE PTR [ebx+0x63630]
 10c8109:	test   al,al
 10c810b:	jne    10c8124
 10c810d:	lea    eax,[ebx-0x65ab3c]
 10c8113:	mov    eax,DWORD PTR [eax]
 10c8115:	mov    DWORD PTR [esp],eax
 10c8118:	call   1ca6e8
 10c811d:	mov    BYTE PTR [ebx+0x63630],0x1
 10c8124:	xorps  xmm0,xmm0
 10c8127:	movaps XMMWORD PTR [esp+0x30],xmm0
 10c812c:	mov    eax,DWORD PTR [esi+0xc]
 10c812f:	test   eax,eax
 10c8131:	je     10c82c1
 10c8137:	lea    ecx,[ebx+0x4fd08]
 10c813d:	mov    ecx,DWORD PTR [ecx]
 10c813f:	mov    DWORD PTR [esp+0x8],ecx
 10c8143:	mov    DWORD PTR [esp+0x4],eax
 10c8147:	lea    eax,[esp+0x20]
 10c814b:	mov    DWORD PTR [esp],eax
 10c814e:	call   4c350f  ; shared address: System.Collections.Generic.List`1<object>::GetEnumerator | System.Collections.Generic.List`1<System.Configuration.ConfigurationProperty>::GetEnumerator | System.Collections.Generic.List`1<System.Net.Cookie>::GetEnumerator | +129 other aliases
 10c8153:	sub    esp,0x4
 10c8156:	movsd  xmm0,QWORD PTR [esp+0x20]
 10c815c:	movsd  xmm1,QWORD PTR [esp+0x28]
 10c8162:	movsd  QWORD PTR [esp+0x38],xmm1
 10c8168:	movsd  QWORD PTR [esp+0x30],xmm0
 10c816e:	lea    eax,[ebx+0x4fd10]
 10c8174:	mov    DWORD PTR [esp+0x1c],eax
 10c8178:	mov    eax,DWORD PTR [esp+0x1c]
 10c817c:	mov    eax,DWORD PTR [eax]
 10c817e:	mov    DWORD PTR [esp+0x4],eax
 10c8182:	lea    eax,[esp+0x30]
 10c8186:	mov    DWORD PTR [esp],eax
 10c8189:	call   447e4e
 10c818e:	test   al,al
 10c8190:	je     10c8256
 10c8196:	lea    eax,[ebx+0x4fd0c]
 10c819c:	mov    eax,DWORD PTR [eax]
 10c819e:	mov    DWORD PTR [esp+0x4],eax
 10c81a2:	lea    eax,[esp+0x30]
 10c81a6:	mov    DWORD PTR [esp],eax
 10c81a9:	call   447f1e
 10c81ae:	mov    esi,eax
 10c81b0:	test   esi,esi
 10c81b2:	je     10c8260
 10c81b8:	mov    edi,DWORD PTR [esi+0x8]
 10c81bb:	lea    eax,[ebx+0x430e4]
 10c81c1:	mov    eax,DWORD PTR [eax]
 10c81c3:	test   BYTE PTR [eax+0xb2],0x1
 10c81ca:	je     10c81da
 10c81cc:	cmp    DWORD PTR [eax+0x60],0x0
 10c81d0:	jne    10c81da
 10c81d2:	mov    DWORD PTR [esp],eax
 10c81d5:	call   1db0b8
 10c81da:	mov    DWORD PTR [esp+0x8],edi
 10c81de:	mov    eax,DWORD PTR [ebp+0xc]
 10c81e1:	mov    DWORD PTR [esp+0x4],eax
 10c81e5:	mov    DWORD PTR [esp+0xc],0x0
 10c81ed:	mov    DWORD PTR [esp],0x0
 10c81f4:	call   ca24cf  ; System.String::op_Equality
 10c81f9:	test   al,al
 10c81fb:	je     10c8178
 10c8201:	lea    eax,[ebx+0x4584c]
 10c8207:	mov    eax,DWORD PTR [eax]
 10c8209:	test   BYTE PTR [eax+0xb2],0x1
 10c8210:	je     10c8220
 10c8212:	cmp    DWORD PTR [eax+0x60],0x0
 10c8216:	jne    10c8220
 10c8218:	mov    DWORD PTR [esp],eax
 10c821b:	call   1db0b8
 10c8220:	mov    DWORD PTR [esp+0x4],0x0
 10c8228:	mov    DWORD PTR [esp],0x0
 10c822f:	call   10768c2  ; DIContainerInfrastructure::get_AudioManager
 10c8234:	test   eax,eax
 10c8236:	je     10c826a
 10c8238:	mov    ecx,DWORD PTR [esi+0xc]
 10c823b:	mov    DWORD PTR [esp+0x4],ecx
 10c823f:	mov    DWORD PTR [esp],eax
 10c8242:	mov    DWORD PTR [esp+0x8],0x1
 10c824a:	call   10c678a  ; SoundManager::PlaySound
 10c824f:	jmp    10c8178
 10c8254:	jmp    10c8271
 10c8256:	xor    esi,esi
 10c8258:	mov    al,0x1
 10c825a:	mov    DWORD PTR [esp+0x1c],eax
 10c825e:	jmp    10c828d
 10c8260:	call   1fbc48
 10c8265:	call   10a4f7a
 10c826a:	call   1fbc48
 10c826f:	jmp    10c82d3
 10c8271:	cmp    edx,0x1
 10c8274:	jne    10c82cb
 10c8276:	mov    DWORD PTR [esp],eax
 10c8279:	call   1ba3f0
 10c827e:	mov    esi,DWORD PTR [eax]
 10c8280:	call   1b9ce0
 10c8285:	mov    DWORD PTR [esp+0x1c],0x0
 10c828d:	lea    eax,[ebx+0x4fd14]
 10c8293:	mov    eax,DWORD PTR [eax]
 10c8295:	mov    DWORD PTR [esp+0x4],eax
 10c8299:	lea    eax,[esp+0x30]
 10c829d:	mov    DWORD PTR [esp],eax
 10c82a0:	call   447df6
 10c82a5:	mov    eax,DWORD PTR [esp+0x1c]
 10c82a9:	test   al,al
 10c82ab:	jne    10c82b9
 10c82ad:	test   esi,esi
 10c82af:	je     10c82b9
 10c82b1:	mov    DWORD PTR [esp],esi
 10c82b4:	call   1fbb20
 10c82b9:	lea    esp,[ebp-0xc]
 10c82bc:	pop    esi
 10c82bd:	pop    edi
 10c82be:	pop    ebx
 10c82bf:	pop    ebp
 10c82c0:	ret
 10c82c1:	call   1fbc48
 10c82c6:	call   10a4f7a
 10c82cb:	mov    DWORD PTR [esp],eax
 10c82ce:	call   1b9bd0
 10c82d3:	call   10a4f7a