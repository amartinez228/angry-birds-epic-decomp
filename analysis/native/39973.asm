
C:\Users\Adria\Downloads\epic-rust-continuation\analysis\libil2cpp-x86.so:     file format elf32-i386


Disassembly of section .text:

00ab9811:
  ab9811:	push   ebp
  ab9812:	mov    ebp,esp
  ab9814:	push   ebx
  ab9815:	push   esi
  ab9816:	and    esp,0xfffffff0
  ab9819:	sub    esp,0x10
  ab981c:	call   ab9821
  ab9821:	pop    ebx
  ab9822:	add    ebx,0x1458723
  ab9828:	mov    esi,DWORD PTR [ebp+0x8]
  ab982b:	mov    al,BYTE PTR [ebx+0x60d5f]
  ab9831:	test   al,al
  ab9833:	jne    ab984c
  ab9835:	lea    eax,[ebx-0x666900]
  ab983b:	mov    eax,DWORD PTR [eax]
  ab983d:	mov    DWORD PTR [esp],eax
  ab9840:	call   1ca6e8
  ab9845:	mov    BYTE PTR [ebx+0x60d5f],0x1
  ab984c:	lea    eax,[ebx+0x57de8]  ; literal "RageMeterFullOnTotalHealthLostFactor"
  ab9852:	mov    eax,DWORD PTR [eax]
  ab9854:	mov    DWORD PTR [esp+0x4],eax
  ab9858:	mov    DWORD PTR [esp],esi
  ab985b:	call   ab8cad  ; ABH.Shared.BalancingData.GameConstantsBalancingDataProvider::GetBalancingData
  ab9860:	test   eax,eax
  ab9862:	je     ab987b
  ab9864:	mov    DWORD PTR [esp],eax
  ab9867:	mov    DWORD PTR [esp+0x4],0x0
  ab986f:	call   17011c4  ; ABH.Shared.BalancingData.GameConstantsBalancingData::get_FloatValue
  ab9874:	lea    esp,[ebp-0x8]
  ab9877:	pop    esi
  ab9878:	pop    ebx
  ab9879:	pop    ebp
  ab987a:	ret
  ab987b:	call   1fbc48
  ab9880:	call   ab1162