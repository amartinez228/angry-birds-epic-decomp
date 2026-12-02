
C:\Users\Adria\Downloads\epic-rust-continuation\analysis\libil2cpp-x86.so:     file format elf32-i386


Disassembly of section .text:

00ab979d:
  ab979d:	push   ebp
  ab979e:	mov    ebp,esp
  ab97a0:	push   ebx
  ab97a1:	push   esi
  ab97a2:	and    esp,0xfffffff0
  ab97a5:	sub    esp,0x10
  ab97a8:	call   ab97ad
  ab97ad:	pop    ebx
  ab97ae:	add    ebx,0x1458797
  ab97b4:	mov    esi,DWORD PTR [ebp+0x8]
  ab97b7:	mov    al,BYTE PTR [ebx+0x60d5e]
  ab97bd:	test   al,al
  ab97bf:	jne    ab97d8
  ab97c1:	lea    eax,[ebx-0x6668fc]
  ab97c7:	mov    eax,DWORD PTR [eax]
  ab97c9:	mov    DWORD PTR [esp],eax
  ab97cc:	call   1ca6e8
  ab97d1:	mov    BYTE PTR [ebx+0x60d5e],0x1
  ab97d8:	lea    eax,[ebx+0x57de4]  ; literal "RageMeterIncreasePerHiAfterFirstAOEInPercent"
  ab97de:	mov    eax,DWORD PTR [eax]
  ab97e0:	mov    DWORD PTR [esp+0x4],eax
  ab97e4:	mov    DWORD PTR [esp],esi
  ab97e7:	call   ab8cad  ; ABH.Shared.BalancingData.GameConstantsBalancingDataProvider::GetBalancingData
  ab97ec:	test   eax,eax
  ab97ee:	je     ab9807
  ab97f0:	mov    DWORD PTR [esp],eax
  ab97f3:	mov    DWORD PTR [esp+0x4],0x0
  ab97fb:	call   17011c4  ; ABH.Shared.BalancingData.GameConstantsBalancingData::get_FloatValue
  ab9800:	lea    esp,[ebp-0x8]
  ab9803:	pop    esi
  ab9804:	pop    ebx
  ab9805:	pop    ebp
  ab9806:	ret
  ab9807:	call   1fbc48
  ab980c:	call   ab1162