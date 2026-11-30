
C:\Users\Adria\Downloads\epic-rust-continuation\analysis\libil2cpp-x86.so:     file format elf32-i386


Disassembly of section .text:

014c0fdf:
 14c0fdf:	push   ebp
 14c0fe0:	mov    ebp,esp
 14c0fe2:	push   ebx
 14c0fe3:	push   edi
 14c0fe4:	push   esi
 14c0fe5:	and    esp,0xfffffff0
 14c0fe8:	sub    esp,0x80
 14c0fee:	call   14c0ff3
 14c0ff3:	pop    ebx
 14c0ff4:	add    ebx,0xa50f51
 14c0ffa:	mov    esi,DWORD PTR [ebp+0x8]
 14c0ffd:	mov    al,BYTE PTR [ebx+0x65a54]
 14c1003:	test   al,al
 14c1005:	jne    14c101e
 14c1007:	lea    eax,[ebx-0x665d88]
 14c100d:	mov    eax,DWORD PTR [eax]
 14c100f:	mov    DWORD PTR [esp],eax
 14c1012:	call   1ca6e8
 14c1017:	mov    BYTE PTR [ebx+0x65a54],0x1
 14c101e:	xorps  xmm0,xmm0
 14c1021:	movaps XMMWORD PTR [esp+0x60],xmm0
 14c1026:	mov    DWORD PTR [esp],esi
 14c1029:	mov    DWORD PTR [esp+0x4],0x0
 14c1031:	call   eb2617  ; ABH.GameDatas.Battle.SkillBattleDataBase::get_Model
 14c1036:	test   eax,eax
 14c1038:	je     14c185b
 14c103e:	mov    DWORD PTR [esp],eax
 14c1041:	mov    DWORD PTR [esp+0x4],0x0
 14c1049:	call   6b0fbb  ; ABH.GameDatas.SkillGameData::get_Balancing
 14c104e:	test   eax,eax
 14c1050:	je     14c185b
 14c1056:	mov    esi,DWORD PTR [ebp+0x14]
 14c1059:	mov    DWORD PTR [esp],eax
 14c105c:	mov    DWORD PTR [esp+0x4],0x0
 14c1064:	call   17030c1  ; ABH.Shared.BalancingData.SkillBalancingData::get_NameId
 14c1069:	mov    DWORD PTR [esp+0x48],eax
 14c106d:	test   esi,esi
 14c106f:	je     14c185b
 14c1075:	lea    eax,[ebx+0x45874]
 14c107b:	mov    DWORD PTR [esp+0x44],eax
 14c107f:	mov    DWORD PTR [esp+0x4c],ebx
 14c1083:	mov    eax,DWORD PTR [eax]
 14c1085:	mov    ecx,DWORD PTR [esi]
 14c1087:	mov    ebx,esi
 14c1089:	movzx  edx,WORD PTR [ecx+0xaa]
 14c1090:	test   edx,edx
 14c1092:	je     14c10a3
 14c1094:	mov    edi,DWORD PTR [ecx+0x4c]
 14c1097:	xor    esi,esi
 14c1099:	cmp    DWORD PTR [edi+esi*8],eax
 14c109c:	je     14c10c1
 14c109e:	inc    esi
 14c109f:	cmp    esi,edx
 14c10a1:	jb     14c1099
 14c10a3:	mov    DWORD PTR [esp+0x4],eax
 14c10a7:	mov    esi,ebx
 14c10a9:	mov    DWORD PTR [esp],esi
 14c10ac:	mov    DWORD PTR [esp+0x8],0xb
 14c10b4:	mov    ebx,DWORD PTR [esp+0x4c]
 14c10b8:	call   1c1964
 14c10bd:	mov    ecx,eax
 14c10bf:	jmp    14c10d2
 14c10c1:	mov    eax,DWORD PTR [edi+esi*8+0x4]
 14c10c5:	lea    ecx,[ecx+eax*8+0x10c]
 14c10cc:	mov    esi,ebx
 14c10ce:	mov    ebx,DWORD PTR [esp+0x4c]
 14c10d2:	mov    eax,DWORD PTR [ecx+0x4]
 14c10d5:	mov    DWORD PTR [esp+0x4],eax
 14c10d9:	mov    DWORD PTR [esp],esi
 14c10dc:	call   DWORD PTR [ecx]
 14c10de:	mov    edi,eax
 14c10e0:	lea    eax,[ebx+0x430e4]
 14c10e6:	mov    eax,DWORD PTR [eax]
 14c10e8:	test   BYTE PTR [eax+0xb2],0x1
 14c10ef:	je     14c10ff
 14c10f1:	cmp    DWORD PTR [eax+0x60],0x0
 14c10f5:	jne    14c10ff
 14c10f7:	mov    DWORD PTR [esp],eax
 14c10fa:	call   1db0b8
 14c10ff:	lea    eax,[ebx+0x56ba8]  ; literal "Trigger set bonus skill: "
 14c1105:	mov    eax,DWORD PTR [eax]
 14c1107:	lea    ecx,[ebx+0x56b9c]  ; literal "; Target: "
 14c110d:	mov    ecx,DWORD PTR [ecx]
 14c110f:	mov    DWORD PTR [esp+0x10],edi
 14c1113:	mov    DWORD PTR [esp+0xc],ecx
 14c1117:	mov    ecx,DWORD PTR [esp+0x48]
 14c111b:	mov    DWORD PTR [esp+0x8],ecx
 14c111f:	mov    DWORD PTR [esp+0x4],eax
 14c1123:	mov    DWORD PTR [esp+0x14],0x0
 14c112b:	mov    DWORD PTR [esp],0x0
 14c1132:	call   cc1627  ; System.String::Concat
 14c1137:	mov    DWORD PTR [esp+0x4],eax
 14c113b:	mov    DWORD PTR [esp+0x8],0x0
 14c1143:	mov    DWORD PTR [esp],0x0
 14c114a:	mov    esi,ebx
 14c114c:	call   1068c69  ; DebugLog::Log
 14c1151:	mov    edi,DWORD PTR [ebp+0x8]
 14c1154:	mov    eax,DWORD PTR [ebp+0x10]
 14c1157:	mov    DWORD PTR [edi+0x30],eax
 14c115a:	mov    eax,DWORD PTR [ebp+0x14]
 14c115d:	mov    DWORD PTR [edi+0x18],eax
 14c1160:	cmp    BYTE PTR [edi+0x4a],0x0
 14c1164:	jne    14c1847
 14c116a:	mov    BYTE PTR [edi+0x4a],0x1
 14c116e:	cmp    BYTE PTR [edi+0x48],0x0
 14c1172:	je     14c1208
 14c1178:	mov    ebx,esi
 14c117a:	mov    DWORD PTR [esp+0x4c],ebx
 14c117e:	lea    eax,[ebx+0x45890]
 14c1184:	mov    eax,DWORD PTR [eax]
 14c1186:	mov    DWORD PTR [esp],eax
 14c1189:	call   20bfb2
 14c118e:	mov    esi,eax
 14c1190:	mov    DWORD PTR [esp+0x48],esi
 14c1194:	lea    eax,[ebx+0x4a074]
 14c119a:	mov    eax,DWORD PTR [eax]
 14c119c:	mov    DWORD PTR [esp+0x4],eax
 14c11a0:	mov    DWORD PTR [esp],esi
 14c11a3:	call   4c15d9  ; shared address: System.Collections.Generic.List`1<object>::.ctor | System.Collections.Generic.List`1<string>::.ctor | System.Collections.Generic.List`1<System.Configuration.ConfigurationProperty>::.ctor | +191 other aliases
 14c11a8:	mov    DWORD PTR [edi+0x34],esi
 14c11ab:	mov    eax,DWORD PTR [ebp+0xc]
 14c11ae:	test   eax,eax
 14c11b0:	je     14c1857
 14c11b6:	mov    eax,DWORD PTR [eax+0x68]
 14c11b9:	mov    DWORD PTR [esp+0x40],eax
 14c11bd:	mov    eax,DWORD PTR [esp+0x44]
 14c11c1:	mov    eax,DWORD PTR [eax]
 14c11c3:	mov    ecx,DWORD PTR [ebp+0x14]
 14c11c6:	mov    edx,ecx
 14c11c8:	mov    ecx,DWORD PTR [edx]
 14c11ca:	mov    ebx,edx
 14c11cc:	movzx  edx,WORD PTR [ecx+0xaa]
 14c11d3:	test   edx,edx
 14c11d5:	je     14c11ea
 14c11d7:	mov    edi,DWORD PTR [ecx+0x4c]
 14c11da:	xor    esi,esi
 14c11dc:	cmp    DWORD PTR [edi+esi*8],eax
 14c11df:	je     14c1273
 14c11e5:	inc    esi
 14c11e6:	cmp    esi,edx
 14c11e8:	jb     14c11dc
 14c11ea:	mov    DWORD PTR [esp+0x4],eax
 14c11ee:	mov    esi,ebx
 14c11f0:	mov    DWORD PTR [esp],esi
 14c11f3:	mov    DWORD PTR [esp+0x8],0x2f
 14c11fb:	mov    ebx,DWORD PTR [esp+0x4c]
 14c11ff:	call   1c1964
 14c1204:	mov    ecx,eax
 14c1206:	jmp    14c1284
 14c1208:	mov    al,BYTE PTR [edi+0x49]
 14c120b:	mov    BYTE PTR [esp+0x48],al
 14c120f:	mov    ebx,esi
 14c1211:	lea    eax,[ebx+0x45890]
 14c1217:	mov    eax,DWORD PTR [eax]
 14c1219:	mov    DWORD PTR [esp],eax
 14c121c:	call   20bfb2
 14c1221:	mov    esi,eax
 14c1223:	lea    eax,[ebx+0x4a074]
 14c1229:	mov    eax,DWORD PTR [eax]
 14c122b:	mov    DWORD PTR [esp+0x4],eax
 14c122f:	mov    DWORD PTR [esp],esi
 14c1232:	call   4c15d9  ; shared address: System.Collections.Generic.List`1<object>::.ctor | System.Collections.Generic.List`1<string>::.ctor | System.Collections.Generic.List`1<System.Configuration.ConfigurationProperty>::.ctor | +191 other aliases
 14c1237:	test   esi,esi
 14c1239:	je     14c185b
 14c123f:	cmp    BYTE PTR [esp+0x48],0x0
 14c1244:	lea    eax,[ebx+0x4a078]
 14c124a:	mov    eax,DWORD PTR [eax]
 14c124c:	je     14c12e0
 14c1252:	mov    DWORD PTR [esp+0x8],eax
 14c1256:	mov    eax,DWORD PTR [ebp+0x10]
 14c1259:	mov    DWORD PTR [esp+0x4],eax
 14c125d:	mov    DWORD PTR [esp],esi
 14c1260:	call   4c23b4  ; shared address: System.Collections.Generic.List`1<object>::Add | System.Collections.Generic.List`1<string>::Add | System.Collections.Generic.List`1<System.Configuration.ConfigurationProperty>::Add | +157 other aliases
 14c1265:	mov    DWORD PTR [edi+0x34],esi
 14c1268:	mov    eax,DWORD PTR [ebp+0x10]
 14c126b:	mov    DWORD PTR [edi+0x18],eax
 14c126e:	jmp    14c12f6
 14c1273:	mov    eax,DWORD PTR [edi+esi*8+0x4]
 14c1277:	lea    ecx,[ecx+eax*8+0x22c]
 14c127e:	mov    esi,ebx
 14c1280:	mov    ebx,DWORD PTR [esp+0x4c]
 14c1284:	mov    eax,DWORD PTR [ecx+0x4]
 14c1287:	mov    DWORD PTR [esp+0x4],eax
 14c128b:	mov    DWORD PTR [esp],esi
 14c128e:	call   DWORD PTR [ecx]
 14c1290:	mov    edx,DWORD PTR [esp+0x40]
 14c1294:	test   edx,edx
 14c1296:	mov    esi,DWORD PTR [ebp+0x8]
 14c1299:	je     14c185b
 14c129f:	lea    ecx,[ebx+0x4a04c]
 14c12a5:	mov    ecx,DWORD PTR [ecx]
 14c12a7:	mov    DWORD PTR [esp+0x8],ecx
 14c12ab:	mov    DWORD PTR [esp+0x4],eax
 14c12af:	mov    DWORD PTR [esp],edx
 14c12b2:	call   1242740  ; shared address: System.Collections.Generic.Dictionary`2<ABH.Shared.Generic.Faction, unresolved-type@0x1e67f90(kind=0x15,data=0x1f272e4)>::get_Item | System.Collections.Generic.Dictionary`2<ABH.Shared.Generic.Faction, string>::get_Item | System.Collections.Generic.Dictionary`2<ABH.Shared.Generic.Faction, unresolved-type@0x1e62fa0(kind=0x15,data=0x1f1e554)>::get_Item | +1 other aliases
 14c12b7:	mov    edx,DWORD PTR [esp+0x48]
 14c12bb:	test   edx,edx
 14c12bd:	je     14c185b
 14c12c3:	lea    ecx,[ebx+0x4a084]
 14c12c9:	mov    ecx,DWORD PTR [ecx]
 14c12cb:	mov    DWORD PTR [esp+0x8],ecx
 14c12cf:	mov    DWORD PTR [esp+0x4],eax
 14c12d3:	mov    DWORD PTR [esp],edx
 14c12d6:	call   4c29d3  ; shared address: System.Collections.Generic.List`1<object>::AddRange | System.Collections.Generic.List`1<System.Runtime.Serialization.DataMemberInfo>::AddRange | System.Collections.Generic.List`1<System.Reflection.MemberInfo>::AddRange | +15 other aliases
 14c12db:	mov    esi,DWORD PTR [esi+0x34]
 14c12de:	jmp    14c12f6
 14c12e0:	mov    DWORD PTR [esp+0x8],eax
 14c12e4:	mov    eax,DWORD PTR [ebp+0x14]
 14c12e7:	mov    DWORD PTR [esp+0x4],eax
 14c12eb:	mov    DWORD PTR [esp],esi
 14c12ee:	call   4c23b4  ; shared address: System.Collections.Generic.List`1<object>::Add | System.Collections.Generic.List`1<string>::Add | System.Collections.Generic.List`1<System.Configuration.ConfigurationProperty>::Add | +157 other aliases
 14c12f3:	mov    DWORD PTR [edi+0x34],esi
 14c12f6:	test   esi,esi
 14c12f8:	je     14c185b
 14c12fe:	lea    eax,[ebx+0x4a228]
 14c1304:	mov    eax,DWORD PTR [eax]
 14c1306:	mov    DWORD PTR [esp+0x8],eax
 14c130a:	mov    DWORD PTR [esp+0x4],esi
 14c130e:	lea    eax,[esp+0x50]
 14c1312:	mov    DWORD PTR [esp],eax
 14c1315:	call   4c350f  ; shared address: System.Collections.Generic.List`1<object>::GetEnumerator | System.Collections.Generic.List`1<System.Configuration.ConfigurationProperty>::GetEnumerator | System.Collections.Generic.List`1<System.Net.Cookie>::GetEnumerator | +129 other aliases
 14c131a:	sub    esp,0x4
 14c131d:	movsd  xmm0,QWORD PTR [esp+0x50]
 14c1323:	movsd  xmm1,QWORD PTR [esp+0x58]
 14c1329:	movsd  QWORD PTR [esp+0x68],xmm1
 14c132f:	movsd  QWORD PTR [esp+0x60],xmm0
 14c1335:	lea    eax,[ebx+0x4a230]
 14c133b:	mov    DWORD PTR [esp+0x44],eax
 14c133f:	mov    eax,DWORD PTR [esp+0x44]
 14c1343:	mov    eax,DWORD PTR [eax]
 14c1345:	mov    DWORD PTR [esp+0x4],eax
 14c1349:	lea    eax,[esp+0x60]
 14c134d:	mov    DWORD PTR [esp],eax
 14c1350:	call   447e4e
 14c1355:	test   al,al
 14c1357:	je     14c1747
 14c135d:	lea    eax,[ebx+0x4a22c]
 14c1363:	mov    eax,DWORD PTR [eax]
 14c1365:	mov    DWORD PTR [esp+0x4],eax
 14c1369:	lea    eax,[esp+0x60]
 14c136d:	mov    DWORD PTR [esp],eax
 14c1370:	call   447f1e
 14c1375:	lea    eax,[ebx+0x45290]
 14c137b:	mov    eax,DWORD PTR [eax]
 14c137d:	mov    DWORD PTR [esp],eax
 14c1380:	call   20bfb2
 14c1385:	mov    esi,eax
 14c1387:	lea    eax,[ebx+0x49708]
 14c138d:	mov    eax,DWORD PTR [eax]
 14c138f:	mov    DWORD PTR [esp+0x4],eax
 14c1393:	mov    DWORD PTR [esp],esi
 14c1396:	call   4d21ef  ; System.Collections.Generic.List`1<float>::.ctor
 14c139b:	test   esi,esi
 14c139d:	je     14c1754
 14c13a3:	mov    eax,DWORD PTR [ebp+0x8]
 14c13a6:	movss  xmm0,DWORD PTR [eax+0x3c]
 14c13ab:	lea    eax,[ebx+0x4970c]
 14c13b1:	mov    eax,DWORD PTR [eax]
 14c13b3:	mov    DWORD PTR [esp+0x8],eax
 14c13b7:	movss  DWORD PTR [esp+0x4],xmm0
 14c13bd:	mov    DWORD PTR [esp],esi
 14c13c0:	call   4d30f2  ; System.Collections.Generic.List`1<float>::Add
 14c13c5:	lea    eax,[ebx+0x4589c]
 14c13cb:	mov    eax,DWORD PTR [eax]
 14c13cd:	mov    DWORD PTR [esp],eax
 14c13d0:	call   20bfb2
 14c13d5:	mov    DWORD PTR [esp+0x48],eax
 14c13d9:	lea    eax,[ebx+0x4a138]
 14c13df:	mov    eax,DWORD PTR [eax]
 14c13e1:	mov    DWORD PTR [esp+0x4],eax
 14c13e5:	mov    eax,DWORD PTR [esp+0x48]
 14c13e9:	mov    DWORD PTR [esp],eax
 14c13ec:	call   4c15d9  ; shared address: System.Collections.Generic.List`1<object>::.ctor | System.Collections.Generic.List`1<string>::.ctor | System.Collections.Generic.List`1<System.Configuration.ConfigurationProperty>::.ctor | +191 other aliases
 14c13f1:	lea    eax,[ebx+0x454a8]
 14c13f7:	mov    eax,DWORD PTR [eax]
 14c13f9:	mov    DWORD PTR [esp],eax
 14c13fc:	call   20bfb2
 14c1401:	mov    edi,eax
 14c1403:	mov    DWORD PTR [esp],edi
 14c1406:	mov    DWORD PTR [esp+0x4],0x0
 14c140e:	call   179b034  ; ABH.Shared.Models.Generic.BattleEffect::.ctor
 14c1413:	test   edi,edi
 14c1415:	je     14c175e
 14c141b:	mov    DWORD PTR [esp],edi
 14c141e:	mov    DWORD PTR [esp+0x8],0x0
 14c1426:	mov    DWORD PTR [esp+0x4],0x15
 14c142e:	call   179af4f  ; ABH.Shared.Models.Generic.BattleEffect::set_EffectTrigger
 14c1433:	mov    DWORD PTR [esp],edi
 14c1436:	mov    DWORD PTR [esp+0x8],0x0
 14c143e:	mov    DWORD PTR [esp+0x4],0x39
 14c1446:	call   179af2c  ; ABH.Shared.Models.Generic.BattleEffect::set_EffectType
 14c144b:	mov    DWORD PTR [esp+0x4],esi
 14c144f:	mov    DWORD PTR [esp],edi
 14c1452:	mov    DWORD PTR [esp+0x8],0x0
 14c145a:	call   179af95  ; ABH.Shared.Models.Generic.BattleEffect::set_Values
 14c145f:	mov    eax,DWORD PTR [ebp+0x8]
 14c1462:	mov    DWORD PTR [esp],eax
 14c1465:	mov    DWORD PTR [esp+0x4],0x0
 14c146d:	call   eb2617  ; ABH.GameDatas.Battle.SkillBattleDataBase::get_Model
 14c1472:	test   eax,eax
 14c1474:	je     14c1768
 14c147a:	mov    DWORD PTR [esp],eax
 14c147d:	mov    DWORD PTR [esp+0x4],0x0
 14c1485:	call   6b0fbb  ; ABH.GameDatas.SkillGameData::get_Balancing
 14c148a:	test   eax,eax
 14c148c:	je     14c1772
 14c1492:	mov    DWORD PTR [esp],eax
 14c1495:	mov    DWORD PTR [esp+0x4],0x0
 14c149d:	call   17031b6  ; ABH.Shared.BalancingData.SkillBalancingData::get_EffectType
 14c14a2:	mov    DWORD PTR [esp+0x4],eax
 14c14a6:	mov    DWORD PTR [esp],edi
 14c14a9:	mov    DWORD PTR [esp+0x8],0x0
 14c14b1:	call   179affe  ; ABH.Shared.Models.Generic.BattleEffect::set_AfflicionType
 14c14b6:	mov    eax,DWORD PTR [ebp+0x8]
 14c14b9:	mov    DWORD PTR [esp],eax
 14c14bc:	mov    DWORD PTR [esp+0x4],0x0
 14c14c4:	call   eb2617  ; ABH.GameDatas.Battle.SkillBattleDataBase::get_Model
 14c14c9:	test   eax,eax
 14c14cb:	je     14c177c
 14c14d1:	mov    DWORD PTR [esp],eax
 14c14d4:	mov    DWORD PTR [esp+0x4],0x0
 14c14dc:	call   6b0fbb  ; ABH.GameDatas.SkillGameData::get_Balancing
 14c14e1:	test   eax,eax
 14c14e3:	je     14c1786
 14c14e9:	mov    DWORD PTR [esp],eax
 14c14ec:	mov    DWORD PTR [esp+0x4],0x0
 14c14f4:	call   1703170  ; ABH.Shared.BalancingData.SkillBalancingData::get_EffectDuration
 14c14f9:	mov    DWORD PTR [esp+0x4],eax
 14c14fd:	mov    DWORD PTR [esp],edi
 14c1500:	mov    DWORD PTR [esp+0x8],0x0
 14c1508:	call   179af72  ; ABH.Shared.Models.Generic.BattleEffect::set_Duration
 14c150d:	mov    eax,DWORD PTR [ebp+0x8]
 14c1510:	mov    DWORD PTR [esp],eax
 14c1513:	mov    DWORD PTR [esp+0x4],0x0
 14c151b:	call   eb2617  ; ABH.GameDatas.Battle.SkillBattleDataBase::get_Model
 14c1520:	test   eax,eax
 14c1522:	je     14c1790
 14c1528:	mov    DWORD PTR [esp],eax
 14c152b:	mov    DWORD PTR [esp+0x4],0x0
 14c1533:	call   6b0fbb  ; ABH.GameDatas.SkillGameData::get_Balancing
 14c1538:	test   eax,eax
 14c153a:	je     14c179a
 14c1540:	mov    DWORD PTR [esp],eax
 14c1543:	mov    DWORD PTR [esp+0x4],0x0
 14c154b:	call   17032ad  ; ABH.Shared.BalancingData.SkillBalancingData::get_EffectIconAssetId
 14c1550:	mov    DWORD PTR [esp+0x4],eax
 14c1554:	mov    DWORD PTR [esp],edi
 14c1557:	mov    DWORD PTR [esp+0x8],0x0
 14c155f:	call   179afdb  ; ABH.Shared.Models.Generic.BattleEffect::set_EffectAssetId
 14c1564:	mov    eax,DWORD PTR [ebp+0x8]
 14c1567:	mov    DWORD PTR [esp],eax
 14c156a:	mov    DWORD PTR [esp+0x4],0x0
 14c1572:	call   eb2617  ; ABH.GameDatas.Battle.SkillBattleDataBase::get_Model
 14c1577:	test   eax,eax
 14c1579:	je     14c17a4
 14c157f:	mov    DWORD PTR [esp],eax
 14c1582:	mov    DWORD PTR [esp+0x4],0x0
 14c158a:	call   6b0fbb  ; ABH.GameDatas.SkillGameData::get_Balancing
 14c158f:	test   eax,eax
 14c1591:	je     14c17ae
 14c1597:	mov    DWORD PTR [esp],eax
 14c159a:	mov    DWORD PTR [esp+0x4],0x0
 14c15a2:	call   170328a  ; ABH.Shared.BalancingData.SkillBalancingData::get_EffectIconAtlasId
 14c15a7:	mov    DWORD PTR [esp+0x4],eax
 14c15ab:	mov    DWORD PTR [esp],edi
 14c15ae:	mov    DWORD PTR [esp+0x8],0x0
 14c15b6:	call   179afb8  ; ABH.Shared.Models.Generic.BattleEffect::set_EffectAtlasId
 14c15bb:	mov    ecx,DWORD PTR [esp+0x48]
 14c15bf:	test   ecx,ecx
 14c15c1:	je     14c17b8
 14c15c7:	lea    eax,[ebx+0x4a144]
 14c15cd:	mov    eax,DWORD PTR [eax]
 14c15cf:	mov    DWORD PTR [esp+0x8],eax
 14c15d3:	mov    DWORD PTR [esp+0x4],edi
 14c15d7:	mov    DWORD PTR [esp],ecx
 14c15da:	call   4c23b4  ; shared address: System.Collections.Generic.List`1<object>::Add | System.Collections.Generic.List`1<string>::Add | System.Collections.Generic.List`1<System.Configuration.ConfigurationProperty>::Add | +157 other aliases
 14c15df:	mov    eax,DWORD PTR [ebp+0x8]
 14c15e2:	mov    DWORD PTR [esp],eax
 14c15e5:	mov    DWORD PTR [esp+0x4],0x0
 14c15ed:	call   eb2617  ; ABH.GameDatas.Battle.SkillBattleDataBase::get_Model
 14c15f2:	test   eax,eax
 14c15f4:	je     14c17c2
 14c15fa:	mov    DWORD PTR [esp],eax
 14c15fd:	mov    DWORD PTR [esp+0x4],0x0
 14c1605:	call   6b0fbb  ; ABH.GameDatas.SkillGameData::get_Balancing
 14c160a:	test   eax,eax
 14c160c:	je     14c17cc
 14c1612:	mov    DWORD PTR [esp],eax
 14c1615:	mov    DWORD PTR [esp+0x4],0x0
 14c161d:	call   1703170  ; ABH.Shared.BalancingData.SkillBalancingData::get_EffectDuration
 14c1622:	mov    DWORD PTR [esp+0x40],eax
 14c1626:	mov    eax,DWORD PTR [ebp+0x8]
 14c1629:	mov    DWORD PTR [esp],eax
 14c162c:	mov    DWORD PTR [esp+0x4],0x0
 14c1634:	call   eb2617  ; ABH.GameDatas.Battle.SkillBattleDataBase::get_Model
 14c1639:	test   eax,eax
 14c163b:	je     14c17d6
 14c1641:	mov    DWORD PTR [esp],eax
 14c1644:	mov    DWORD PTR [esp+0x4],0x0
 14c164c:	call   6b0fbb  ; ABH.GameDatas.SkillGameData::get_Balancing
 14c1651:	test   eax,eax
 14c1653:	je     14c17e0
 14c1659:	mov    DWORD PTR [esp],eax
 14c165c:	mov    DWORD PTR [esp+0x4],0x0
 14c1664:	call   17030e4  ; ABH.Shared.BalancingData.SkillBalancingData::get_AssetId
 14c1669:	mov    DWORD PTR [esp+0x3c],eax
 14c166d:	mov    eax,DWORD PTR [ebp+0x8]
 14c1670:	mov    edx,eax
 14c1672:	mov    eax,DWORD PTR [edx]
 14c1674:	mov    ecx,DWORD PTR [eax+0x10c]
 14c167a:	mov    eax,DWORD PTR [eax+0x110]
 14c1680:	mov    DWORD PTR [esp+0x4],eax
 14c1684:	mov    DWORD PTR [esp],edx
 14c1687:	call   ecx
 14c1689:	mov    DWORD PTR [esp+0x38],eax
 14c168d:	mov    eax,DWORD PTR [ebp+0x8]
 14c1690:	mov    DWORD PTR [esp],eax
 14c1693:	mov    DWORD PTR [esp+0x4],0x0
 14c169b:	call   eb2617  ; ABH.GameDatas.Battle.SkillBattleDataBase::get_Model
 14c16a0:	test   eax,eax
 14c16a2:	je     14c17ea
 14c16a8:	mov    DWORD PTR [esp],eax
 14c16ab:	mov    DWORD PTR [esp+0x4],0x0
 14c16b3:	call   6b291c  ; ABH.GameDatas.SkillGameData::get_SkillNameId
 14c16b8:	mov    esi,eax
 14c16ba:	lea    eax,[ebx+0x458a8]
 14c16c0:	mov    eax,DWORD PTR [eax]
 14c16c2:	mov    DWORD PTR [esp],eax
 14c16c5:	call   20bfb2
 14c16ca:	mov    edi,eax
 14c16cc:	mov    DWORD PTR [esp+0x24],esi
 14c16d0:	mov    eax,DWORD PTR [esp+0x38]
 14c16d4:	mov    DWORD PTR [esp+0x20],eax
 14c16d8:	mov    eax,DWORD PTR [esp+0x3c]
 14c16dc:	mov    DWORD PTR [esp+0x18],eax
 14c16e0:	mov    eax,DWORD PTR [ebp+0xc]
 14c16e3:	mov    DWORD PTR [esp+0x14],eax
 14c16e7:	mov    eax,DWORD PTR [esp+0x40]
 14c16eb:	mov    DWORD PTR [esp+0x10],eax
 14c16ef:	mov    eax,DWORD PTR [esp+0x48]
 14c16f3:	mov    DWORD PTR [esp+0xc],eax
 14c16f7:	mov    eax,DWORD PTR [ebp+0x14]
 14c16fa:	mov    DWORD PTR [esp+0x8],eax
 14c16fe:	mov    eax,DWORD PTR [ebp+0x10]
 14c1701:	mov    DWORD PTR [esp+0x4],eax
 14c1705:	mov    DWORD PTR [esp],edi
 14c1708:	mov    DWORD PTR [esp+0x28],0x0
 14c1710:	mov    DWORD PTR [esp+0x1c],0x5
 14c1718:	call   ebd4cc  ; ABH.GameDatas.Battle.BattleEffectGameData::.ctor
 14c171d:	test   edi,edi
 14c171f:	je     14c17f4
 14c1725:	mov    DWORD PTR [esp],edi
 14c1728:	mov    DWORD PTR [esp+0x8],0x0
 14c1730:	mov    DWORD PTR [esp+0x4],0x1
 14c1738:	call   ebf8b0  ; ABH.GameDatas.Battle.BattleEffectGameData::AddEffect
 14c173d:	jmp    14c133f
 14c1742:	jmp    14c17fb
 14c1747:	xor    esi,esi
 14c1749:	mov    al,0x1
 14c174b:	mov    DWORD PTR [esp+0x48],eax
 14c174f:	jmp    14c1817
 14c1754:	call   1fbc48
 14c1759:	call   14bbc4c
 14c175e:	call   1fbc48
 14c1763:	call   14bbc4c
 14c1768:	call   1fbc48
 14c176d:	call   14bbc4c
 14c1772:	call   1fbc48
 14c1777:	call   14bbc4c
 14c177c:	call   1fbc48
 14c1781:	call   14bbc4c
 14c1786:	call   1fbc48
 14c178b:	call   14bbc4c
 14c1790:	call   1fbc48
 14c1795:	call   14bbc4c
 14c179a:	call   1fbc48
 14c179f:	call   14bbc4c
 14c17a4:	call   1fbc48
 14c17a9:	call   14bbc4c
 14c17ae:	call   1fbc48
 14c17b3:	call   14bbc4c
 14c17b8:	call   1fbc48
 14c17bd:	call   14bbc4c
 14c17c2:	call   1fbc48
 14c17c7:	call   14bbc4c
 14c17cc:	call   1fbc48
 14c17d1:	call   14bbc4c
 14c17d6:	call   1fbc48
 14c17db:	call   14bbc4c
 14c17e0:	call   1fbc48
 14c17e5:	call   14bbc4c
 14c17ea:	call   1fbc48
 14c17ef:	call   14bbc4c
 14c17f4:	call   1fbc48
 14c17f9:	jmp    14c1865
 14c17fb:	cmp    edx,0x1
 14c17fe:	jne    14c184f
 14c1800:	mov    DWORD PTR [esp],eax
 14c1803:	call   1ba3f0
 14c1808:	mov    esi,DWORD PTR [eax]
 14c180a:	call   1b9ce0
 14c180f:	mov    DWORD PTR [esp+0x48],0x0
 14c1817:	lea    eax,[ebx+0x4a234]
 14c181d:	mov    eax,DWORD PTR [eax]
 14c181f:	mov    DWORD PTR [esp+0x4],eax
 14c1823:	lea    eax,[esp+0x60]
 14c1827:	mov    DWORD PTR [esp],eax
 14c182a:	mov    edi,ebx
 14c182c:	call   447df6
 14c1831:	mov    eax,DWORD PTR [esp+0x48]
 14c1835:	test   al,al
 14c1837:	jne    14c1847
 14c1839:	test   esi,esi
 14c183b:	je     14c1847
 14c183d:	mov    DWORD PTR [esp],esi
 14c1840:	mov    ebx,edi
 14c1842:	call   1fbb20
 14c1847:	lea    esp,[ebp-0xc]
 14c184a:	pop    esi
 14c184b:	pop    edi
 14c184c:	pop    ebx
 14c184d:	pop    ebp
 14c184e:	ret
 14c184f:	mov    DWORD PTR [esp],eax
 14c1852:	call   1b9bd0
 14c1857:	mov    ebx,DWORD PTR [esp+0x4c]
 14c185b:	call   1fbc48
 14c1860:	call   14bbc4c
 14c1865:	call   14bbc4c