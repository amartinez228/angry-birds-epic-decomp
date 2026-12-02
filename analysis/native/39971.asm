
C:\Users\Adria\Downloads\epic-rust-continuation\analysis\libil2cpp-x86.so:     file format elf32-i386


Disassembly of section .text:

00ab9729:
  ab9729:	push   ebp
  ab972a:	mov    ebp,esp
  ab972c:	push   ebx
  ab972d:	push   esi
  ab972e:	and    esp,0xfffffff0
  ab9731:	sub    esp,0x10
  ab9734:	call   ab9739
  ab9739:	pop    ebx
  ab973a:	add    ebx,0x145880b
  ab9740:	mov    esi,DWORD PTR [ebp+0x8]
  ab9743:	mov    al,BYTE PTR [ebx+0x60d5d]
  ab9749:	test   al,al
  ab974b:	jne    ab9764
  ab974d:	lea    eax,[ebx-0x6668f8]
  ab9753:	mov    eax,DWORD PTR [eax]
  ab9755:	mov    DWORD PTR [esp],eax
  ab9758:	call   1ca6e8
  ab975d:	mov    BYTE PTR [ebx+0x60d5d],0x1
  ab9764:	lea    eax,[ebx+0x57de0]  ; literal "RageMeterIncreasePerHitInPercent"
  ab976a:	mov    eax,DWORD PTR [eax]
  ab976c:	mov    DWORD PTR [esp+0x4],eax
  ab9770:	mov    DWORD PTR [esp],esi
  ab9773:	call   ab8cad  ; ABH.Shared.BalancingData.GameConstantsBalancingDataProvider::GetBalancingData
  ab9778:	test   eax,eax
  ab977a:	je     ab9793
  ab977c:	mov    DWORD PTR [esp],eax
  ab977f:	mov    DWORD PTR [esp+0x4],0x0
  ab9787:	call   17011c4  ; ABH.Shared.BalancingData.GameConstantsBalancingData::get_FloatValue
  ab978c:	lea    esp,[ebp-0x8]
  ab978f:	pop    esi
  ab9790:	pop    ebx
  ab9791:	pop    ebp
  ab9792:	ret
  ab9793:	call   1fbc48
  ab9798:	call   ab1162