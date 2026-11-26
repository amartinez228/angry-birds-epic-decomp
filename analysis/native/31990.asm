
C:\Users\Adria\Downloads\epic-rust\analysis\libil2cpp-x86.so:     file format elf32-i386


Disassembly of section .text:

00fa111f:
  fa111f:	push   ebp
  fa1120:	mov    ebp,esp
  fa1122:	push   ebx
  fa1123:	push   edi
  fa1124:	push   esi
  fa1125:	and    esp,0xfffffff0
  fa1128:	sub    esp,0x120
  fa112e:	call   fa1133
  fa1133:	pop    ebx
  fa1134:	add    ebx,0xf70e11
  fa113a:	mov    esi,DWORD PTR [ebp+0x8]
  fa113d:	mov    al,BYTE PTR [ebx+0x62e24]
  fa1143:	test   al,al
  fa1145:	jne    fa115e
  fa1147:	lea    eax,[ebx-0x657eac]
  fa114d:	mov    eax,DWORD PTR [eax]
  fa114f:	mov    DWORD PTR [esp],eax
  fa1152:	call   1ca6e8
  fa1157:	mov    BYTE PTR [ebx+0x62e24],0x1
  fa115e:	xorps  xmm0,xmm0
  fa1161:	movaps XMMWORD PTR [esp+0x100],xmm0
  fa1169:	mov    eax,DWORD PTR [esi+0x4c]
  fa116c:	mov    DWORD PTR [esi+0x4c],0xffffffff
  fa1173:	cmp    eax,0x10
  fa1176:	ja     fa1f2f
  fa117c:	mov    eax,DWORD PTR [ebx+eax*4-0x5ddbac]
  fa1183:	add    eax,ebx
  fa1185:	jmp    eax
  fa1187:	lea    eax,[ebx+0x4584c]
  fa118d:	mov    eax,DWORD PTR [eax]
  fa118f:	test   BYTE PTR [eax+0xb2],0x1
  fa1196:	je     fa11a6
  fa1198:	cmp    DWORD PTR [eax+0x60],0x0
  fa119c:	jne    fa11a6
  fa119e:	mov    DWORD PTR [esp],eax
  fa11a1:	call   1db0b8
  fa11a6:	mov    DWORD PTR [esp+0x4],0x0
  fa11ae:	mov    DWORD PTR [esp],0x0
  fa11b5:	call   1065500  ; DIContainerInfrastructure::GetCoreStateMgr
  fa11ba:	test   eax,eax
  fa11bc:	je     fa32d9
  fa11c2:	mov    eax,DWORD PTR [eax+0xc8]
  fa11c8:	test   eax,eax
  fa11ca:	je     fa32d9
  fa11d0:	mov    DWORD PTR [esp],eax
  fa11d3:	mov    DWORD PTR [esp+0x4],0x0
  fa11db:	call   1501684  ; UnityEngine.Component::get_gameObject
  fa11e0:	test   eax,eax
  fa11e2:	je     fa32d9
  fa11e8:	mov    DWORD PTR [esp],eax
  fa11eb:	mov    DWORD PTR [esp+0x4],0x0
  fa11f3:	call   137ea6f  ; UnityEngine.GameObject::get_activeInHierarchy
  fa11f8:	test   al,al
  fa11fa:	je     fa17e6
  fa1200:	mov    DWORD PTR [esi+0x8],0x0
  fa1207:	mov    eax,DWORD PTR [esi+0x40]
  fa120a:	test   eax,eax
  fa120c:	je     fa32d9
  fa1212:	cmp    BYTE PTR [eax+0x74],0x0
  fa1216:	je     fa1825
  fa121c:	movss  xmm0,DWORD PTR [esi+0x8]
  fa1221:	movss  DWORD PTR [esp+0x50],xmm0
  fa1227:	mov    DWORD PTR [esp+0x4],0x0
  fa122f:	mov    DWORD PTR [esp],0x0
  fa1236:	call   10659dc  ; DIContainerLogic::GetPacingBalancing
  fa123b:	test   eax,eax
  fa123d:	je     fa32d9
  fa1243:	mov    DWORD PTR [esp],eax
  fa1246:	mov    DWORD PTR [esp+0x4],0x0
  fa124e:	call   78195e  ; PacingBalancing::get_FallBackTimeWaitForBlockedMainLoop
  fa1253:	fstp   DWORD PTR [esp+0x68]
  fa1257:	movss  xmm0,DWORD PTR [esp+0x68]
  fa125d:	ucomiss xmm0,DWORD PTR [esp+0x50]
  fa1262:	jbe    fa182e
  fa1268:	movss  xmm0,DWORD PTR [esi+0x8]
  fa126d:	movss  DWORD PTR [esp+0x50],xmm0
  fa1273:	mov    DWORD PTR [esp+0x4],0x0
  fa127b:	mov    DWORD PTR [esp],0x0
  fa1282:	call   177530b  ; UnityEngine.Time::get_deltaTime
  fa1287:	fstp   DWORD PTR [esp+0x64]
  fa128b:	movss  xmm0,DWORD PTR [esp+0x50]
  fa1291:	addss  xmm0,DWORD PTR [esp+0x64]
  fa1297:	movss  DWORD PTR [esi+0x8],xmm0
  fa129c:	lea    eax,[ebx+0x45894]
  fa12a2:	mov    eax,DWORD PTR [eax]
  fa12a4:	mov    DWORD PTR [esp],eax
  fa12a7:	call   20bfb2
  fa12ac:	mov    edi,esi
  fa12ae:	mov    esi,eax
  fa12b0:	mov    DWORD PTR [esp],esi
  fa12b3:	mov    DWORD PTR [esp+0x4],0x0
  fa12bb:	call   177a908  ; UnityEngine.WaitForEndOfFrame::.ctor
  fa12c0:	mov    DWORD PTR [edi+0x44],esi
  fa12c3:	mov    al,0x1
  fa12c5:	cmp    BYTE PTR [edi+0x48],0x0
  fa12c9:	jne    fa1f31
  fa12cf:	mov    DWORD PTR [edi+0x4c],0x2
  fa12d6:	jmp    fa1f31
  fa12db:	lea    edi,[esi+0x40]
  fa12de:	mov    eax,DWORD PTR [edi]
  fa12e0:	test   eax,eax
  fa12e2:	je     fa32d9
  fa12e8:	mov    eax,DWORD PTR [eax+0x20]
  fa12eb:	test   eax,eax
  fa12ed:	je     fa32d9
  fa12f3:	mov    DWORD PTR [esp],eax
  fa12f6:	mov    DWORD PTR [esp+0x4],0x0
  fa12fe:	call   eb49ac  ; ABH.GameDatas.Battle.BattleGameData::get_IsPvP
  fa1303:	test   al,al
  fa1305:	jne    fa204d
  fa130b:	mov    esi,DWORD PTR [edi]
  fa130d:	test   esi,esi
  fa130f:	je     fa32d9
  fa1315:	mov    DWORD PTR [esp],esi
  fa1318:	call   f9cbb4  ; BattleMgr::DoKnockedOutTurns
  fa131d:	mov    DWORD PTR [esp+0x4],eax
  fa1321:	mov    DWORD PTR [esp],esi
  fa1324:	mov    DWORD PTR [esp+0x8],0x0
  fa132c:	call   139db95  ; UnityEngine.MonoBehaviour::StartCoroutine
  fa1331:	mov    edi,DWORD PTR [ebp+0x8]
  fa1334:	mov    DWORD PTR [edi+0x44],eax
  fa1337:	mov    al,0x1
  fa1339:	cmp    BYTE PTR [edi+0x48],0x0
  fa133d:	jne    fa1f31
  fa1343:	mov    DWORD PTR [edi+0x4c],0x4
  fa134a:	jmp    fa1f31
  fa134f:	lea    edi,[esi+0x40]
  fa1352:	jmp    fa204d
  fa1357:	mov    eax,DWORD PTR [esi+0x40]
  fa135a:	mov    edi,esi
  fa135c:	test   eax,eax
  fa135e:	je     fa32d9
  fa1364:	mov    esi,DWORD PTR [eax+0x20]
  fa1367:	mov    DWORD PTR [esp],eax
  fa136a:	mov    DWORD PTR [esp+0x4],0x0
  fa1372:	call   9f18af  ; BattleMgrBase::get_Model
  fa1377:	test   eax,eax
  fa1379:	je     fa32d9
  fa137f:	test   esi,esi
  fa1381:	je     fa32d9
  fa1387:	mov    eax,DWORD PTR [eax+0x20]
  fa138a:	mov    DWORD PTR [esp+0x4],eax
  fa138e:	mov    DWORD PTR [esp],esi
  fa1391:	mov    DWORD PTR [esp+0x8],0x0
  fa1399:	call   ec3a6a  ; ABH.GameDatas.Battle.BattleGameData::RaiseBirdsTurnStarted
  fa139e:	mov    esi,DWORD PTR [edi+0x40]
  fa13a1:	test   esi,esi
  fa13a3:	je     fa32d9
  fa13a9:	mov    DWORD PTR [esp],esi
  fa13ac:	call   f9cfcb  ; BattleMgr::CheckForStageProgressOrBattleEnd
  fa13b1:	mov    DWORD PTR [esp+0x4],eax
  fa13b5:	mov    DWORD PTR [esp],esi
  fa13b8:	mov    DWORD PTR [esp+0x8],0x0
  fa13c0:	call   139db95  ; UnityEngine.MonoBehaviour::StartCoroutine
  fa13c5:	mov    DWORD PTR [edi+0x44],eax
  fa13c8:	mov    al,0x1
  fa13ca:	cmp    BYTE PTR [edi+0x48],0x0
  fa13ce:	jne    fa1f31
  fa13d4:	mov    DWORD PTR [edi+0x4c],0x6
  fa13db:	jmp    fa1f31
  fa13e0:	mov    eax,DWORD PTR [esi+0x40]
  fa13e3:	test   eax,eax
  fa13e5:	je     fa32d9
  fa13eb:	cmp    BYTE PTR [eax+0x81],0x0
  fa13f2:	je     fa1ada
  fa13f8:	mov    DWORD PTR [esp],eax
  fa13fb:	mov    DWORD PTR [esp+0x4],0x0
  fa1403:	call   9f18af  ; BattleMgrBase::get_Model
  fa1408:	test   eax,eax
  fa140a:	je     fa32d9
  fa1410:	mov    edx,DWORD PTR [eax+0x58]
  fa1413:	lea    edi,[ebx+0x467a0]
  fa1419:	mov    eax,DWORD PTR [edi]
  fa141b:	mov    eax,DWORD PTR [eax+0x50]
  fa141e:	cmp    DWORD PTR [eax+0x1c],0x0
  fa1422:	jne    fa148c
  fa1424:	lea    eax,[ebx+0x4c524]
  fa142a:	mov    eax,DWORD PTR [eax]
  fa142c:	mov    DWORD PTR [esp+0x4c],eax
  fa1430:	lea    eax,[ebx+0x4588c]
  fa1436:	mov    eax,DWORD PTR [eax]
  fa1438:	mov    DWORD PTR [esp],eax
  fa143b:	mov    DWORD PTR [esp+0x50],edx
  fa143f:	call   20bfb2
  fa1444:	mov    esi,eax
  fa1446:	mov    eax,DWORD PTR [esp+0x4c]
  fa144a:	mov    DWORD PTR [esp+0xb0],eax
  fa1451:	lea    eax,[ebx+0x4a054]
  fa1457:	mov    eax,DWORD PTR [eax]
  fa1459:	mov    DWORD PTR [esp+0xc],eax
  fa145d:	mov    eax,DWORD PTR [esp+0xb0]
  fa1464:	mov    DWORD PTR [esp+0x8],eax
  fa1468:	mov    DWORD PTR [esp],esi
  fa146b:	mov    DWORD PTR [esp+0x4],0x0
  fa1473:	call   159e10c  ; shared address: System.Func`2<System.Reflection.MemberInfo, bool>::.ctor | System.Func`2<System.Reflection.ConstructorInfo, bool>::.ctor | System.Func`2<System.Reflection.FieldInfo, bool>::.ctor | +68 other aliases
  fa1478:	mov    edx,DWORD PTR [esp+0x50]
  fa147c:	mov    eax,DWORD PTR [edi]
  fa147e:	mov    eax,DWORD PTR [eax+0x50]
  fa1481:	mov    DWORD PTR [eax+0x1c],esi
  fa1484:	mov    esi,DWORD PTR [ebp+0x8]
  fa1487:	mov    eax,DWORD PTR [edi]
  fa1489:	mov    eax,DWORD PTR [eax+0x50]
  fa148c:	mov    eax,DWORD PTR [eax+0x1c]
  fa148f:	lea    ecx,[ebx+0x4a058]
  fa1495:	mov    ecx,DWORD PTR [ecx]
  fa1497:	mov    DWORD PTR [esp+0xc],ecx
  fa149b:	mov    DWORD PTR [esp+0x8],eax
  fa149f:	mov    DWORD PTR [esp+0x4],edx
  fa14a3:	mov    DWORD PTR [esp],0x0
  fa14aa:	call   9c0237  ; shared address: System.Linq.Enumerable::Where | System.Linq.Enumerable::Where | System.Linq.Enumerable::Where | +38 other aliases
  fa14af:	lea    ecx,[ebx+0x4a080]
  fa14b5:	mov    ecx,DWORD PTR [ecx]
  fa14b7:	mov    DWORD PTR [esp+0x8],ecx
  fa14bb:	mov    DWORD PTR [esp+0x4],eax
  fa14bf:	mov    DWORD PTR [esp],0x0
  fa14c6:	call   9c7738  ; shared address: System.Linq.Enumerable::ToList | System.Linq.Enumerable::ToList | System.Linq.Enumerable::ToList | +48 other aliases
  fa14cb:	mov    DWORD PTR [esi+0x10],eax
  fa14ce:	mov    eax,DWORD PTR [esi+0x40]
  fa14d1:	test   eax,eax
  fa14d3:	je     fa32d9
  fa14d9:	mov    edi,ebx
  fa14db:	lea    ecx,[esi+0x10]
  fa14de:	mov    DWORD PTR [esp+0x4c],ecx
  fa14e2:	mov    BYTE PTR [eax+0x81],0x0
  fa14e9:	jmp    fa1ae3
  fa14ee:	lea    eax,[esi+0x40]
  fa14f1:	mov    ecx,esi
  fa14f3:	mov    esi,DWORD PTR [eax]
  fa14f5:	test   esi,esi
  fa14f7:	je     fa32d9
  fa14fd:	mov    edi,ecx
  fa14ff:	mov    eax,DWORD PTR [edi+0x28]
  fa1502:	mov    DWORD PTR [esp+0x4],eax
  fa1506:	mov    DWORD PTR [esp],esi
  fa1509:	call   f9ca91  ; BattleMgr::StartCombatantTurn
  fa150e:	mov    DWORD PTR [esp+0x4],eax
  fa1512:	mov    DWORD PTR [esp],esi
  fa1515:	mov    esi,edi
  fa1517:	mov    DWORD PTR [esp+0x8],0x0
  fa151f:	mov    edi,ebx
  fa1521:	call   139db95  ; UnityEngine.MonoBehaviour::StartCoroutine
  fa1526:	lea    edx,[esi+0x24]
  fa1529:	lea    ecx,[esi+0x10]
  fa152c:	jmp    fa3411
  fa1531:	mov    eax,DWORD PTR [esi+0x40]
  fa1534:	mov    edi,esi
  fa1536:	test   eax,eax
  fa1538:	je     fa32d9
  fa153e:	cmp    BYTE PTR [eax+0x93],0x0
  fa1545:	je     fa1af1
  fa154b:	mov    BYTE PTR [eax+0x93],0x0
  fa1552:	lea    eax,[ebx+0x45664]
  fa1558:	mov    eax,DWORD PTR [eax]
  fa155a:	mov    DWORD PTR [esp],eax
  fa155d:	call   20bfb2
  fa1562:	mov    esi,eax
  fa1564:	mov    DWORD PTR [esp],esi
  fa1567:	mov    DWORD PTR [esp+0x8],0x0
  fa156f:	mov    DWORD PTR [esp+0x4],0x3f800000
  fa1577:	call   177a9d1  ; UnityEngine.WaitForSeconds::.ctor
  fa157c:	mov    DWORD PTR [edi+0x44],esi
  fa157f:	mov    ecx,edi
  fa1581:	mov    al,0x1
  fa1583:	cmp    BYTE PTR [ecx+0x48],0x0
  fa1587:	jne    fa1f31
  fa158d:	mov    DWORD PTR [ecx+0x4c],0x9
  fa1594:	jmp    fa1f31
  fa1599:	mov    edi,esi
  fa159b:	mov    esi,DWORD PTR [edi+0x40]
  fa159e:	test   esi,esi
  fa15a0:	je     fa32d9
  fa15a6:	mov    DWORD PTR [esp],esi
  fa15a9:	call   f9cfcb  ; BattleMgr::CheckForStageProgressOrBattleEnd
  fa15ae:	mov    DWORD PTR [esp+0x4],eax
  fa15b2:	mov    DWORD PTR [esp],esi
  fa15b5:	mov    DWORD PTR [esp+0x8],0x0
  fa15bd:	call   139db95  ; UnityEngine.MonoBehaviour::StartCoroutine
  fa15c2:	mov    DWORD PTR [edi+0x44],eax
  fa15c5:	mov    al,0x1
  fa15c7:	cmp    BYTE PTR [edi+0x48],0x0
  fa15cb:	jne    fa1f31
  fa15d1:	mov    DWORD PTR [edi+0x4c],0xa
  fa15d8:	jmp    fa1f31
  fa15dd:	mov    DWORD PTR [esp+0x4],0x0
  fa15e5:	mov    DWORD PTR [esp],0x0
  fa15ec:	call   109314e  ; DIContainerLogic::GetBattleService
  fa15f1:	mov    ecx,DWORD PTR [esi+0x40]
  fa15f4:	test   ecx,ecx
  fa15f6:	je     fa32d9
  fa15fc:	test   eax,eax
  fa15fe:	je     fa32d9
  fa1604:	mov    ecx,DWORD PTR [ecx+0x20]
  fa1607:	mov    DWORD PTR [esp+0x4],ecx
  fa160b:	mov    DWORD PTR [esp],eax
  fa160e:	mov    DWORD PTR [esp+0x8],0x0
  fa1616:	call   506aad  ; ABH.Services.Logic.BattleService::ReSetCurrentInitiative
  fa161b:	mov    eax,DWORD PTR [esi+0x40]
  fa161e:	test   eax,eax
  fa1620:	jne    fa1af3
  fa1626:	jmp    fa32d9
  fa162b:	lea    esi,[esi+0x40]
  fa162e:	jmp    fa3a6d
  fa1633:	mov    DWORD PTR [esp+0x4],0x0
  fa163b:	mov    DWORD PTR [esp],0x0
  fa1642:	call   109314e  ; DIContainerLogic::GetBattleService
  fa1647:	test   eax,eax
  fa1649:	je     fa4de5
  fa164f:	mov    ecx,DWORD PTR [esi+0x40]
  fa1652:	mov    edi,esi
  fa1654:	test   ecx,ecx
  fa1656:	je     fa4de5
  fa165c:	mov    esi,DWORD PTR [eax+0x10]
  fa165f:	mov    DWORD PTR [esp],ecx
  fa1662:	mov    DWORD PTR [esp+0x4],0x0
  fa166a:	call   9f18af  ; BattleMgrBase::get_Model
  fa166f:	test   esi,esi
  fa1671:	je     fa4de5
  fa1677:	mov    DWORD PTR [esp+0x4],eax
  fa167b:	mov    DWORD PTR [esp],esi
  fa167e:	mov    DWORD PTR [esp+0x8],0x0
  fa1686:	call   7f99ca  ; PvPAIService::CalculateTurn
  fa168b:	mov    DWORD PTR [edi+0xc],eax
  fa168e:	jmp    fa3c4d
  fa1693:	mov    eax,DWORD PTR [esi+0x40]
  fa1696:	mov    edi,esi
  fa1698:	test   eax,eax
  fa169a:	je     fa4de5
  fa16a0:	mov    esi,DWORD PTR [eax+0x20]
  fa16a3:	mov    DWORD PTR [esp],eax
  fa16a6:	mov    DWORD PTR [esp+0x4],0x0
  fa16ae:	call   9f18af  ; BattleMgrBase::get_Model
  fa16b3:	test   eax,eax
  fa16b5:	je     fa4de5
  fa16bb:	test   esi,esi
  fa16bd:	je     fa4de5
  fa16c3:	mov    eax,DWORD PTR [eax+0x20]
  fa16c6:	mov    DWORD PTR [esp+0x4],eax
  fa16ca:	mov    DWORD PTR [esp],esi
  fa16cd:	mov    DWORD PTR [esp+0x8],0x0
  fa16d5:	call   ec3ad1  ; ABH.GameDatas.Battle.BattleGameData::RaisePigsTurnStarted
  fa16da:	mov    esi,DWORD PTR [edi+0x40]
  fa16dd:	test   esi,esi
  fa16df:	je     fa4de5
  fa16e5:	mov    DWORD PTR [esp],esi
  fa16e8:	call   f9cfcb  ; BattleMgr::CheckForStageProgressOrBattleEnd
  fa16ed:	mov    DWORD PTR [esp+0x4],eax
  fa16f1:	mov    DWORD PTR [esp],esi
  fa16f4:	mov    DWORD PTR [esp+0x8],0x0
  fa16fc:	call   139db95  ; UnityEngine.MonoBehaviour::StartCoroutine
  fa1701:	mov    DWORD PTR [edi+0x44],eax
  fa1704:	mov    al,0x1
  fa1706:	cmp    BYTE PTR [edi+0x48],0x0
  fa170a:	jne    fa1f31
  fa1710:	mov    DWORD PTR [edi+0x4c],0xe
  fa1717:	jmp    fa1f31
  fa171c:	mov    eax,esi
  fa171e:	mov    esi,DWORD PTR [eax+0x40]
  fa1721:	mov    edi,eax
  fa1723:	test   esi,esi
  fa1725:	je     fa4de5
  fa172b:	mov    eax,DWORD PTR [esi+0x60]
  fa172e:	test   eax,eax
  fa1730:	je     fa1792
  fa1732:	lea    ecx,[ebx+0x4c548]
  fa1738:	mov    ecx,DWORD PTR [ecx]
  fa173a:	mov    DWORD PTR [esp+0x4],ecx
  fa173e:	mov    DWORD PTR [esp],eax
  fa1741:	call   159c003  ; shared address: System.Func`1<object>::Invoke | System.Func`1<string>::Invoke | System.Func`1<System.Collections.IEnumerator>::Invoke
  fa1746:	mov    DWORD PTR [esp+0x4],eax
  fa174a:	mov    DWORD PTR [esp],esi
  fa174d:	mov    DWORD PTR [esp+0x8],0x0
  fa1755:	call   139db95  ; UnityEngine.MonoBehaviour::StartCoroutine
  fa175a:	mov    DWORD PTR [edi+0x44],eax
  fa175d:	mov    al,0x1
  fa175f:	cmp    BYTE PTR [edi+0x48],0x0
  fa1763:	jne    fa1f31
  fa1769:	mov    DWORD PTR [edi+0x4c],0xf
  fa1770:	jmp    fa1f31
  fa1775:	mov    eax,DWORD PTR [esi+0x40]
  fa1778:	test   eax,eax
  fa177a:	je     fa4de5
  fa1780:	mov    DWORD PTR [eax+0x60],0x0
  fa1787:	mov    esi,DWORD PTR [esi+0x40]
  fa178a:	test   esi,esi
  fa178c:	je     fa4de5
  fa1792:	lea    eax,[ebx+0x58c98]  ; literal "DoNextStep"
  fa1798:	mov    eax,DWORD PTR [eax]
  fa179a:	mov    DWORD PTR [esp+0x4],eax
  fa179e:	mov    DWORD PTR [esp],esi
  fa17a1:	mov    DWORD PTR [esp+0x8],0x0
  fa17a9:	call   139dccd  ; UnityEngine.MonoBehaviour::StartCoroutine
  fa17ae:	jmp    fa1f2f
  fa17b3:	mov    eax,DWORD PTR [esi+0x40]
  fa17b6:	test   eax,eax
  fa17b8:	je     fa4de5
  fa17be:	lea    ecx,[ebx+0x58c98]  ; literal "DoNextStep"
  fa17c4:	mov    ecx,DWORD PTR [ecx]
  fa17c6:	mov    DWORD PTR [esp+0x4],ecx
  fa17ca:	mov    DWORD PTR [esp],eax
  fa17cd:	mov    DWORD PTR [esp+0x8],0x0
  fa17d5:	call   139dccd  ; UnityEngine.MonoBehaviour::StartCoroutine
  fa17da:	mov    DWORD PTR [esi+0x4c],0xffffffff
  fa17e1:	jmp    fa1f2f
  fa17e6:	lea    eax,[ebx+0x45894]
  fa17ec:	mov    eax,DWORD PTR [eax]
  fa17ee:	mov    DWORD PTR [esp],eax
  fa17f1:	call   20bfb2
  fa17f6:	mov    edi,esi
  fa17f8:	mov    esi,eax
  fa17fa:	mov    DWORD PTR [esp],esi
  fa17fd:	mov    DWORD PTR [esp+0x4],0x0
  fa1805:	call   177a908  ; UnityEngine.WaitForEndOfFrame::.ctor
  fa180a:	mov    DWORD PTR [edi+0x44],esi
  fa180d:	mov    al,0x1
  fa180f:	cmp    BYTE PTR [edi+0x48],0x0
  fa1813:	jne    fa1f31
  fa1819:	mov    DWORD PTR [edi+0x4c],0x1
  fa1820:	jmp    fa1f31
  fa1825:	mov    DWORD PTR [esi+0xc],0x0
  fa182c:	jmp    fa1840
  fa182e:	mov    eax,DWORD PTR [esi+0x40]
  fa1831:	mov    DWORD PTR [esi+0xc],0x0
  fa1838:	test   eax,eax
  fa183a:	je     fa32d9
  fa1840:	lea    edi,[esi+0x40]
  fa1843:	cmp    BYTE PTR [eax+0x30],0x0
  fa1847:	je     fa18d0
  fa184d:	mov    DWORD PTR [esp],eax
  fa1850:	mov    DWORD PTR [esp+0x4],0x0
  fa1858:	call   12501cb  ; System.Object::GetType
  fa185d:	lea    ecx,[ebx+0x58cc8]  ; literal "DoNextStep: Wave Ended!"
  fa1863:	mov    ecx,DWORD PTR [ecx]
  fa1865:	mov    DWORD PTR [esp+0x8],ecx
  fa1869:	mov    DWORD PTR [esp+0x4],eax
  fa186d:	mov    DWORD PTR [esp+0xc],0x0
  fa1875:	mov    DWORD PTR [esp],0x0
  fa187c:	call   1066ae8  ; DebugLog::Log
  fa1881:	mov    eax,DWORD PTR [edi]
  fa1883:	test   eax,eax
  fa1885:	je     fa32d9
  fa188b:	mov    BYTE PTR [eax+0x30],0x0
  fa188f:	mov    eax,DWORD PTR [edi]
  fa1891:	test   eax,eax
  fa1893:	je     fa32d9
  fa1899:	mov    DWORD PTR [esp],eax
  fa189c:	mov    DWORD PTR [esp+0x4],0x0
  fa18a4:	call   9f18af  ; BattleMgrBase::get_Model
  fa18a9:	test   eax,eax
  fa18ab:	je     fa32d9
  fa18b1:	mov    DWORD PTR [esp],eax
  fa18b4:	mov    DWORD PTR [esp+0x8],0x0
  fa18bc:	mov    DWORD PTR [esp+0x4],0x0
  fa18c4:	call   ec17be  ; ABH.GameDatas.Battle.BattleGameData::set_CurrentCombatant
  fa18c9:	mov    eax,DWORD PTR [edi]
  fa18cb:	jmp    fa1f05
  fa18d0:	cmp    BYTE PTR [eax+0x11d],0x0
  fa18d7:	jne    fa1fa2
  fa18dd:	mov    BYTE PTR [eax+0x11d],0x1
  fa18e4:	mov    eax,DWORD PTR [edi]
  fa18e6:	test   eax,eax
  fa18e8:	je     fa32d9
  fa18ee:	mov    DWORD PTR [esp+0x48],edi
  fa18f2:	mov    DWORD PTR [esp],eax
  fa18f5:	mov    DWORD PTR [esp+0x4],0x0
  fa18fd:	call   9f18af  ; BattleMgrBase::get_Model
  fa1902:	test   eax,eax
  fa1904:	je     fa32d9
  fa190a:	mov    edx,DWORD PTR [eax+0x58]
  fa190d:	lea    edi,[ebx+0x467a0]
  fa1913:	mov    eax,DWORD PTR [edi]
  fa1915:	mov    ecx,DWORD PTR [eax+0x50]
  fa1918:	cmp    DWORD PTR [ecx],0x0
  fa191b:	jne    fa197e
  fa191d:	lea    eax,[ebx+0x4c508]
  fa1923:	mov    eax,DWORD PTR [eax]
  fa1925:	mov    DWORD PTR [esp+0x4c],eax
  fa1929:	lea    eax,[ebx+0x4588c]
  fa192f:	mov    eax,DWORD PTR [eax]
  fa1931:	mov    DWORD PTR [esp],eax
  fa1934:	mov    DWORD PTR [esp+0x50],edx
  fa1938:	call   20bfb2
  fa193d:	mov    esi,eax
  fa193f:	mov    eax,DWORD PTR [esp+0x4c]
  fa1943:	mov    DWORD PTR [esp+0xf8],eax
  fa194a:	lea    eax,[ebx+0x4a054]
  fa1950:	mov    eax,DWORD PTR [eax]
  fa1952:	mov    DWORD PTR [esp+0xc],eax
  fa1956:	mov    eax,DWORD PTR [esp+0xf8]
  fa195d:	mov    DWORD PTR [esp+0x8],eax
  fa1961:	mov    DWORD PTR [esp],esi
  fa1964:	mov    DWORD PTR [esp+0x4],0x0
  fa196c:	call   159e10c  ; shared address: System.Func`2<System.Reflection.MemberInfo, bool>::.ctor | System.Func`2<System.Reflection.ConstructorInfo, bool>::.ctor | System.Func`2<System.Reflection.FieldInfo, bool>::.ctor | +68 other aliases
  fa1971:	mov    edx,DWORD PTR [esp+0x50]
  fa1975:	mov    eax,DWORD PTR [edi]
  fa1977:	mov    eax,DWORD PTR [eax+0x50]
  fa197a:	mov    DWORD PTR [eax],esi
  fa197c:	mov    eax,DWORD PTR [edi]
  fa197e:	mov    eax,DWORD PTR [eax+0x50]
  fa1981:	mov    eax,DWORD PTR [eax]
  fa1983:	lea    ecx,[ebx+0x4a058]
  fa1989:	mov    ecx,DWORD PTR [ecx]
  fa198b:	mov    DWORD PTR [esp+0xc],ecx
  fa198f:	mov    DWORD PTR [esp+0x8],eax
  fa1993:	mov    DWORD PTR [esp+0x4],edx
  fa1997:	mov    DWORD PTR [esp],0x0
  fa199e:	call   9c0237  ; shared address: System.Linq.Enumerable::Where | System.Linq.Enumerable::Where | System.Linq.Enumerable::Where | +38 other aliases
  fa19a3:	lea    ecx,[ebx+0x4a080]
  fa19a9:	mov    ecx,DWORD PTR [ecx]
  fa19ab:	mov    DWORD PTR [esp+0x8],ecx
  fa19af:	mov    DWORD PTR [esp+0x4],eax
  fa19b3:	mov    DWORD PTR [esp],0x0
  fa19ba:	call   9c7738  ; shared address: System.Linq.Enumerable::ToList | System.Linq.Enumerable::ToList | System.Linq.Enumerable::ToList | +48 other aliases
  fa19bf:	test   eax,eax
  fa19c1:	mov    edi,DWORD PTR [esp+0x48]
  fa19c5:	je     fa32d9
  fa19cb:	lea    ecx,[ebx+0x4a228]
  fa19d1:	mov    ecx,DWORD PTR [ecx]
  fa19d3:	mov    DWORD PTR [esp+0x8],ecx
  fa19d7:	mov    DWORD PTR [esp+0x4],eax
  fa19db:	lea    eax,[esp+0xe8]
  fa19e2:	mov    DWORD PTR [esp],eax
  fa19e5:	call   4c350f  ; shared address: System.Collections.Generic.List`1<object>::GetEnumerator | System.Collections.Generic.List`1<System.Configuration.ConfigurationProperty>::GetEnumerator | System.Collections.Generic.List`1<System.Net.Cookie>::GetEnumerator | +129 other aliases
  fa19ea:	sub    esp,0x4
  fa19ed:	movsd  xmm0,QWORD PTR [esp+0xe8]
  fa19f6:	movsd  xmm1,QWORD PTR [esp+0xf0]
  fa19ff:	movsd  QWORD PTR [esp+0x108],xmm1
  fa1a08:	movsd  QWORD PTR [esp+0x100],xmm0
  fa1a11:	lea    eax,[ebx+0x4a230]
  fa1a17:	mov    DWORD PTR [esp+0x50],eax
  fa1a1b:	mov    eax,DWORD PTR [esp+0x50]
  fa1a1f:	mov    eax,DWORD PTR [eax]
  fa1a21:	mov    DWORD PTR [esp+0x4],eax
  fa1a25:	lea    eax,[esp+0x100]
  fa1a2c:	mov    DWORD PTR [esp],eax
  fa1a2f:	call   447e4e
  fa1a34:	test   al,al
  fa1a36:	je     fa1f3c
  fa1a3c:	lea    eax,[ebx+0x4a22c]
  fa1a42:	mov    eax,DWORD PTR [eax]
  fa1a44:	mov    DWORD PTR [esp+0x4],eax
  fa1a48:	lea    eax,[esp+0x100]
  fa1a4f:	mov    DWORD PTR [esp],eax
  fa1a52:	call   447f1e
  fa1a57:	mov    esi,eax
  fa1a59:	test   esi,esi
  fa1a5b:	je     fa1f59
  fa1a61:	lea    eax,[ebx+0x45874]
  fa1a67:	mov    DWORD PTR [esp+0x5c],ebx
  fa1a6b:	mov    eax,DWORD PTR [eax]
  fa1a6d:	mov    ebx,DWORD PTR [esi]
  fa1a6f:	movzx  edx,WORD PTR [ebx+0xaa]
  fa1a76:	test   edx,edx
  fa1a78:	je     fa1a89
  fa1a7a:	mov    edi,DWORD PTR [ebx+0x4c]
  fa1a7d:	xor    ecx,ecx
  fa1a7f:	cmp    DWORD PTR [edi+ecx*8],eax
  fa1a82:	je     fa1aa7
  fa1a84:	inc    ecx
  fa1a85:	cmp    ecx,edx
  fa1a87:	jb     fa1a7f
  fa1a89:	mov    DWORD PTR [esp+0x4],eax
  fa1a8d:	mov    DWORD PTR [esp],esi
  fa1a90:	mov    DWORD PTR [esp+0x8],0x7f
  fa1a98:	mov    ebx,DWORD PTR [esp+0x5c]
  fa1a9c:	mov    edi,DWORD PTR [esp+0x48]
  fa1aa0:	call   1c1964
  fa1aa5:	jmp    fa1aba
  fa1aa7:	mov    eax,DWORD PTR [edi+ecx*8+0x4]
  fa1aab:	lea    eax,[ebx+eax*8+0x4ac]
  fa1ab2:	mov    ebx,DWORD PTR [esp+0x5c]
  fa1ab6:	mov    edi,DWORD PTR [esp+0x48]
  fa1aba:	mov    ecx,DWORD PTR [eax]
  fa1abc:	mov    eax,DWORD PTR [eax+0x4]
  fa1abf:	mov    DWORD PTR [esp+0x8],eax
  fa1ac3:	mov    DWORD PTR [esp],esi
  fa1ac6:	mov    DWORD PTR [esp+0x4],0x0
  fa1ace:	call   ecx
  fa1ad0:	jmp    fa1a1b
  fa1ad5:	jmp    fa1f63
  fa1ada:	mov    edi,ebx
  fa1adc:	lea    eax,[esi+0x10]
  fa1adf:	mov    DWORD PTR [esp+0x4c],eax
  fa1ae3:	mov    DWORD PTR [esi+0x24],0x0
  fa1aea:	xor    esi,esi
  fa1aec:	jmp    fa349d
  fa1af1:	mov    esi,edi
  fa1af3:	cmp    BYTE PTR [eax+0x30],0x0
  fa1af7:	je     fa36ed
  fa1afd:	mov    DWORD PTR [esp],eax
  fa1b00:	mov    DWORD PTR [esp+0x4],0x0
  fa1b08:	call   12501cb  ; System.Object::GetType
  fa1b0d:	lea    ecx,[ebx+0x58cd4]  ; literal "DoNextTurn: Wave Ended!"
  fa1b13:	mov    ecx,DWORD PTR [ecx]
  fa1b15:	mov    DWORD PTR [esp+0x8],ecx
  fa1b19:	mov    DWORD PTR [esp+0x4],eax
  fa1b1d:	mov    DWORD PTR [esp+0xc],0x0
  fa1b25:	mov    DWORD PTR [esp],0x0
  fa1b2c:	call   1066ae8  ; DebugLog::Log
  fa1b31:	mov    eax,DWORD PTR [esi+0x40]
  fa1b34:	test   eax,eax
  fa1b36:	je     fa32d9
  fa1b3c:	mov    BYTE PTR [eax+0x30],0x0
  fa1b40:	mov    eax,DWORD PTR [esi+0x40]
  fa1b43:	test   eax,eax
  fa1b45:	je     fa32d9
  fa1b4b:	mov    DWORD PTR [esp],eax
  fa1b4e:	mov    DWORD PTR [esp+0x4],0x0
  fa1b56:	call   9f18af  ; BattleMgrBase::get_Model
  fa1b5b:	test   eax,eax
  fa1b5d:	je     fa32d9
  fa1b63:	mov    DWORD PTR [esp],eax
  fa1b66:	mov    DWORD PTR [esp+0x8],0x0
  fa1b6e:	mov    DWORD PTR [esp+0x4],0x0
  fa1b76:	call   ec17be  ; ABH.GameDatas.Battle.BattleGameData::set_CurrentCombatant
  fa1b7b:	mov    eax,DWORD PTR [esi+0x40]
  fa1b7e:	test   eax,eax
  fa1b80:	je     fa32d9
  fa1b86:	mov    DWORD PTR [esp],eax
  fa1b89:	mov    DWORD PTR [esp+0x4],0x0
  fa1b91:	call   9f18af  ; BattleMgrBase::get_Model
  fa1b96:	test   eax,eax
  fa1b98:	je     fa32d9
  fa1b9e:	mov    edx,DWORD PTR [eax+0x58]
  fa1ba1:	lea    edi,[ebx+0x467a0]
  fa1ba7:	mov    eax,DWORD PTR [edi]
  fa1ba9:	mov    eax,DWORD PTR [eax+0x50]
  fa1bac:	cmp    DWORD PTR [eax+0x20],0x0
  fa1bb0:	jne    fa1c17
  fa1bb2:	lea    eax,[ebx+0x4c528]
  fa1bb8:	mov    eax,DWORD PTR [eax]
  fa1bba:	mov    DWORD PTR [esp+0x4c],eax
  fa1bbe:	lea    eax,[ebx+0x4588c]
  fa1bc4:	mov    eax,DWORD PTR [eax]
  fa1bc6:	mov    DWORD PTR [esp],eax
  fa1bc9:	mov    DWORD PTR [esp+0x50],edx
  fa1bcd:	call   20bfb2
  fa1bd2:	mov    esi,eax
  fa1bd4:	mov    eax,DWORD PTR [esp+0x4c]
  fa1bd8:	mov    DWORD PTR [esp+0xa8],eax
  fa1bdf:	lea    eax,[ebx+0x4a054]
  fa1be5:	mov    eax,DWORD PTR [eax]
  fa1be7:	mov    DWORD PTR [esp+0xc],eax
  fa1beb:	mov    eax,DWORD PTR [esp+0xa8]
  fa1bf2:	mov    DWORD PTR [esp+0x8],eax
  fa1bf6:	mov    DWORD PTR [esp],esi
  fa1bf9:	mov    DWORD PTR [esp+0x4],0x0
  fa1c01:	call   159e10c  ; shared address: System.Func`2<System.Reflection.MemberInfo, bool>::.ctor | System.Func`2<System.Reflection.ConstructorInfo, bool>::.ctor | System.Func`2<System.Reflection.FieldInfo, bool>::.ctor | +68 other aliases
  fa1c06:	mov    edx,DWORD PTR [esp+0x50]
  fa1c0a:	mov    eax,DWORD PTR [edi]
  fa1c0c:	mov    eax,DWORD PTR [eax+0x50]
  fa1c0f:	mov    DWORD PTR [eax+0x20],esi
  fa1c12:	mov    eax,DWORD PTR [edi]
  fa1c14:	mov    eax,DWORD PTR [eax+0x50]
  fa1c17:	mov    eax,DWORD PTR [eax+0x20]
  fa1c1a:	lea    ecx,[ebx+0x4a058]
  fa1c20:	mov    ecx,DWORD PTR [ecx]
  fa1c22:	mov    DWORD PTR [esp+0xc],ecx
  fa1c26:	mov    DWORD PTR [esp+0x8],eax
  fa1c2a:	mov    DWORD PTR [esp+0x4],edx
  fa1c2e:	mov    DWORD PTR [esp],0x0
  fa1c35:	call   9c0237  ; shared address: System.Linq.Enumerable::Where | System.Linq.Enumerable::Where | System.Linq.Enumerable::Where | +38 other aliases
  fa1c3a:	mov    esi,eax
  fa1c3c:	test   esi,esi
  fa1c3e:	je     fa32d9
  fa1c44:	lea    eax,[ebx+0x45944]
  fa1c4a:	mov    DWORD PTR [esp+0x5c],ebx
  fa1c4e:	mov    eax,DWORD PTR [eax]
  fa1c50:	mov    ecx,DWORD PTR [esi]
  fa1c52:	movzx  edx,WORD PTR [ecx+0xaa]
  fa1c59:	test   edx,edx
  fa1c5b:	je     fa1c6c
  fa1c5d:	mov    edi,DWORD PTR [ecx+0x4c]
  fa1c60:	xor    ebx,ebx
  fa1c62:	cmp    DWORD PTR [edi+ebx*8],eax
  fa1c65:	je     fa1c88
  fa1c67:	inc    ebx
  fa1c68:	cmp    ebx,edx
  fa1c6a:	jb     fa1c62
  fa1c6c:	mov    DWORD PTR [esp+0x4],eax
  fa1c70:	mov    DWORD PTR [esp],esi
  fa1c73:	mov    DWORD PTR [esp+0x8],0x0
  fa1c7b:	mov    ebx,DWORD PTR [esp+0x5c]
  fa1c7f:	call   1c1964
  fa1c84:	mov    ecx,eax
  fa1c86:	jmp    fa1c97
  fa1c88:	mov    eax,DWORD PTR [edi+ebx*8+0x4]
  fa1c8c:	lea    ecx,[ecx+eax*8+0xb4]
  fa1c93:	mov    ebx,DWORD PTR [esp+0x5c]
  fa1c97:	mov    DWORD PTR [esp+0x5c],ebx
  fa1c9b:	mov    eax,DWORD PTR [ecx+0x4]
  fa1c9e:	mov    DWORD PTR [esp+0x4],eax
  fa1ca2:	mov    DWORD PTR [esp],esi
  fa1ca5:	call   DWORD PTR [ecx]
  fa1ca7:	mov    edi,eax
  fa1ca9:	mov    esi,DWORD PTR [ebp+0x8]
  fa1cac:	mov    ebx,edi
  fa1cae:	test   ebx,ebx
  fa1cb0:	je     fa1e28
  fa1cb6:	mov    eax,DWORD PTR [esp+0x5c]
  fa1cba:	lea    eax,[eax+0x4319c]
  fa1cc0:	mov    eax,DWORD PTR [eax]
  fa1cc2:	mov    ecx,DWORD PTR [ebx]
  fa1cc4:	movzx  edx,WORD PTR [ecx+0xaa]
  fa1ccb:	test   edx,edx
  fa1ccd:	je     fa1cde
  fa1ccf:	mov    esi,DWORD PTR [ecx+0x4c]
  fa1cd2:	xor    edi,edi
  fa1cd4:	cmp    DWORD PTR [esi+edi*8],eax
  fa1cd7:	je     fa1cff
  fa1cd9:	inc    edi
  fa1cda:	cmp    edi,edx
  fa1cdc:	jb     fa1cd4
  fa1cde:	mov    DWORD PTR [esp+0x4],eax
  fa1ce2:	mov    DWORD PTR [esp],ebx
  fa1ce5:	mov    edi,ebx
  fa1ce7:	mov    DWORD PTR [esp+0x8],0x1
  fa1cef:	mov    ebx,DWORD PTR [esp+0x5c]
  fa1cf3:	mov    esi,DWORD PTR [ebp+0x8]
  fa1cf6:	call   1c1964
  fa1cfb:	mov    ebx,edi
  fa1cfd:	jmp    fa1d0d
  fa1cff:	mov    eax,DWORD PTR [esi+edi*8+0x4]
  fa1d03:	lea    eax,[ecx+eax*8+0xbc]
  fa1d0a:	mov    esi,DWORD PTR [ebp+0x8]
  fa1d0d:	mov    ecx,DWORD PTR [eax]
  fa1d0f:	mov    eax,DWORD PTR [eax+0x4]
  fa1d12:	mov    DWORD PTR [esp+0x4],eax
  fa1d16:	mov    DWORD PTR [esp],ebx
  fa1d19:	mov    edi,ebx
  fa1d1b:	mov    ebx,DWORD PTR [esp+0x5c]
  fa1d1f:	call   ecx
  fa1d21:	test   al,al
  fa1d23:	je     fa1e38
  fa1d29:	mov    eax,DWORD PTR [esp+0x5c]
  fa1d2d:	lea    eax,[eax+0x45948]
  fa1d33:	mov    eax,DWORD PTR [eax]
  fa1d35:	mov    ebx,edi
  fa1d37:	mov    ecx,DWORD PTR [ebx]
  fa1d39:	movzx  edx,WORD PTR [ecx+0xaa]
  fa1d40:	test   edx,edx
  fa1d42:	je     fa1d53
  fa1d44:	mov    edi,DWORD PTR [ecx+0x4c]
  fa1d47:	xor    esi,esi
  fa1d49:	cmp    DWORD PTR [edi+esi*8],eax
  fa1d4c:	je     fa1d74
  fa1d4e:	inc    esi
  fa1d4f:	cmp    esi,edx
  fa1d51:	jb     fa1d49
  fa1d53:	mov    DWORD PTR [esp+0x4],eax
  fa1d57:	mov    DWORD PTR [esp],ebx
  fa1d5a:	mov    edi,ebx
  fa1d5c:	mov    DWORD PTR [esp+0x8],0x0
  fa1d64:	mov    ebx,DWORD PTR [esp+0x5c]
  fa1d68:	mov    esi,DWORD PTR [ebp+0x8]
  fa1d6b:	call   1c1964
  fa1d70:	mov    ebx,edi
  fa1d72:	jmp    fa1d82
  fa1d74:	mov    eax,DWORD PTR [edi+esi*8+0x4]
  fa1d78:	lea    eax,[ecx+eax*8+0xb4]
  fa1d7f:	mov    esi,DWORD PTR [ebp+0x8]
  fa1d82:	mov    ecx,DWORD PTR [eax]
  fa1d84:	mov    eax,DWORD PTR [eax+0x4]
  fa1d87:	mov    DWORD PTR [esp+0x4],eax
  fa1d8b:	mov    DWORD PTR [esp],ebx
  fa1d8e:	mov    edi,ebx
  fa1d90:	mov    ebx,DWORD PTR [esp+0x5c]
  fa1d94:	call   ecx
  fa1d96:	mov    edx,eax
  fa1d98:	test   edx,edx
  fa1d9a:	je     fa1e47
  fa1da0:	mov    eax,DWORD PTR [esp+0x5c]
  fa1da4:	lea    eax,[eax+0x45874]
  fa1daa:	mov    eax,DWORD PTR [eax]
  fa1dac:	mov    ecx,DWORD PTR [edx]
  fa1dae:	mov    DWORD PTR [esp+0x50],edx
  fa1db2:	movzx  edx,WORD PTR [ecx+0xaa]
  fa1db9:	test   edx,edx
  fa1dbb:	je     fa1dcc
  fa1dbd:	mov    esi,DWORD PTR [ecx+0x4c]
  fa1dc0:	xor    ebx,ebx
  fa1dc2:	cmp    DWORD PTR [esi+ebx*8],eax
  fa1dc5:	je     fa1df1
  fa1dc7:	inc    ebx
  fa1dc8:	cmp    ebx,edx
  fa1dca:	jb     fa1dc2
  fa1dcc:	mov    DWORD PTR [esp+0x4],eax
  fa1dd0:	mov    eax,DWORD PTR [esp+0x50]
  fa1dd4:	mov    DWORD PTR [esp],eax
  fa1dd7:	mov    DWORD PTR [esp+0x8],0x7f
  fa1ddf:	mov    ebx,DWORD PTR [esp+0x5c]
  fa1de3:	mov    esi,DWORD PTR [ebp+0x8]
  fa1de6:	call   1c1964
  fa1deb:	mov    edx,DWORD PTR [esp+0x50]
  fa1def:	jmp    fa1e03
  fa1df1:	mov    eax,DWORD PTR [esi+ebx*8+0x4]
  fa1df5:	lea    eax,[ecx+eax*8+0x4ac]
  fa1dfc:	mov    esi,DWORD PTR [ebp+0x8]
  fa1dff:	mov    edx,DWORD PTR [esp+0x50]
  fa1e03:	mov    ecx,DWORD PTR [eax]
  fa1e05:	mov    eax,DWORD PTR [eax+0x4]
  fa1e08:	mov    DWORD PTR [esp+0x8],eax
  fa1e0c:	mov    DWORD PTR [esp],edx
  fa1e0f:	mov    DWORD PTR [esp+0x4],0x0
  fa1e17:	mov    ebx,DWORD PTR [esp+0x5c]
  fa1e1b:	call   ecx
  fa1e1d:	jmp    fa1cac
  fa1e22:	mov    ebx,DWORD PTR [esp+0x5c]
  fa1e26:	jmp    fa1e55
  fa1e28:	mov    edi,ebx
  fa1e2a:	mov    ebx,DWORD PTR [esp+0x5c]
  fa1e2e:	call   1fbc48
  fa1e33:	call   f6e364
  fa1e38:	mov    DWORD PTR [esp+0x50],0x0
  fa1e40:	mov    eax,0xac8
  fa1e45:	jmp    fa1e77
  fa1e47:	mov    ebx,DWORD PTR [esp+0x5c]
  fa1e4b:	call   1fbc48
  fa1e50:	jmp    fa32be
  fa1e55:	cmp    edx,0x1
  fa1e58:	jne    fa4df5
  fa1e5e:	mov    DWORD PTR [esp],eax
  fa1e61:	call   1ba3f0
  fa1e66:	mov    eax,DWORD PTR [eax]
  fa1e68:	mov    DWORD PTR [esp+0x50],eax
  fa1e6c:	mov    DWORD PTR [esp+0x5c],ebx
  fa1e70:	call   1b9ce0
  fa1e75:	xor    eax,eax
  fa1e77:	test   edi,edi
  fa1e79:	je     fa1ee7
  fa1e7b:	mov    DWORD PTR [esp+0x4c],eax
  fa1e7f:	mov    eax,DWORD PTR [esp+0x5c]
  fa1e83:	lea    eax,[eax+0x431a4]
  fa1e89:	mov    eax,DWORD PTR [eax]
  fa1e8b:	mov    ecx,DWORD PTR [edi]
  fa1e8d:	movzx  edx,WORD PTR [ecx+0xaa]
  fa1e94:	test   edx,edx
  fa1e96:	je     fa1ea7
  fa1e98:	mov    esi,DWORD PTR [ecx+0x4c]
  fa1e9b:	xor    ebx,ebx
  fa1e9d:	cmp    DWORD PTR [esi+ebx*8],eax
  fa1ea0:	je     fa1ec1
  fa1ea2:	inc    ebx
  fa1ea3:	cmp    ebx,edx
  fa1ea5:	jb     fa1e9d
  fa1ea7:	mov    DWORD PTR [esp+0x4],eax
  fa1eab:	mov    DWORD PTR [esp],edi
  fa1eae:	mov    DWORD PTR [esp+0x8],0x0
  fa1eb6:	mov    ebx,DWORD PTR [esp+0x5c]
  fa1eba:	call   1c1964
  fa1ebf:	jmp    fa1ed0
  fa1ec1:	mov    eax,DWORD PTR [esi+ebx*8+0x4]
  fa1ec5:	lea    eax,[ecx+eax*8+0xb4]
  fa1ecc:	mov    ebx,DWORD PTR [esp+0x5c]
  fa1ed0:	mov    DWORD PTR [esp+0x5c],ebx
  fa1ed4:	mov    ecx,DWORD PTR [eax+0x4]
  fa1ed7:	mov    DWORD PTR [esp+0x4],ecx
  fa1edb:	mov    DWORD PTR [esp],edi
  fa1ede:	call   DWORD PTR [eax]
  fa1ee0:	mov    esi,DWORD PTR [ebp+0x8]
  fa1ee3:	mov    eax,DWORD PTR [esp+0x4c]
  fa1ee7:	cmp    eax,0xac8
  fa1eec:	mov    ebx,DWORD PTR [esp+0x5c]
  fa1ef0:	mov    eax,DWORD PTR [esp+0x50]
  fa1ef4:	je     fa1f02
  fa1ef6:	test   eax,eax
  fa1ef8:	je     fa1f02
  fa1efa:	mov    DWORD PTR [esp],eax
  fa1efd:	call   1fbb20
  fa1f02:	mov    eax,DWORD PTR [esi+0x40]
  fa1f05:	test   eax,eax
  fa1f07:	je     fa32d9
  fa1f0d:	mov    eax,DWORD PTR [eax+0xbc]
  fa1f13:	test   eax,eax
  fa1f15:	je     fa32d9
  fa1f1b:	lea    ecx,[ebx+0x4c504]
  fa1f21:	mov    ecx,DWORD PTR [ecx]
  fa1f23:	mov    DWORD PTR [esp+0x4],ecx
  fa1f27:	mov    DWORD PTR [esp],eax
  fa1f2a:	call   4eed1a  ; shared address: System.Collections.Generic.Queue`1<object>::Clear | System.Collections.Generic.Queue`1<string>::Clear
  fa1f2f:	xor    eax,eax
  fa1f31:	movzx  eax,al
  fa1f34:	lea    esp,[ebp-0xc]
  fa1f37:	pop    esi
  fa1f38:	pop    edi
  fa1f39:	pop    ebx
  fa1f3a:	pop    ebp
  fa1f3b:	ret
  fa1f3c:	lea    eax,[ebx+0x4a234]
  fa1f42:	mov    eax,DWORD PTR [eax]
  fa1f44:	mov    DWORD PTR [esp+0x4],eax
  fa1f48:	lea    eax,[esp+0x100]
  fa1f4f:	mov    DWORD PTR [esp],eax
  fa1f52:	call   447df6
  fa1f57:	jmp    fa1fa2
  fa1f59:	call   1fbc48
  fa1f5e:	jmp    fa32c8
  fa1f63:	cmp    edx,0x1
  fa1f66:	jne    fa4df5
  fa1f6c:	mov    DWORD PTR [esp],eax
  fa1f6f:	call   1ba3f0
  fa1f74:	mov    esi,DWORD PTR [eax]
  fa1f76:	call   1b9ce0
  fa1f7b:	lea    eax,[ebx+0x4a234]
  fa1f81:	mov    eax,DWORD PTR [eax]
  fa1f83:	mov    DWORD PTR [esp+0x4],eax
  fa1f87:	lea    eax,[esp+0x100]
  fa1f8e:	mov    DWORD PTR [esp],eax
  fa1f91:	call   447df6
  fa1f96:	test   esi,esi
  fa1f98:	je     fa1fa2
  fa1f9a:	mov    DWORD PTR [esp],esi
  fa1f9d:	call   1fbb20
  fa1fa2:	mov    esi,DWORD PTR [edi]
  fa1fa4:	test   esi,esi
  fa1fa6:	je     fa32d9
  fa1fac:	mov    DWORD PTR [esp],esi
  fa1faf:	mov    DWORD PTR [esp+0x4],0x0
  fa1fb7:	call   9f18af  ; BattleMgrBase::get_Model
  fa1fbc:	test   eax,eax
  fa1fbe:	je     fa32d9
  fa1fc4:	mov    eax,DWORD PTR [eax+0x20]
  fa1fc7:	mov    DWORD PTR [esi+0x118],eax
  fa1fcd:	mov    DWORD PTR [esp+0x4],0x0
  fa1fd5:	mov    DWORD PTR [esp],0x0
  fa1fdc:	call   109314e  ; DIContainerLogic::GetBattleService
  fa1fe1:	mov    esi,eax
  fa1fe3:	mov    eax,DWORD PTR [edi]
  fa1fe5:	test   eax,eax
  fa1fe7:	je     fa32d9
  fa1fed:	mov    DWORD PTR [esp],eax
  fa1ff0:	mov    DWORD PTR [esp+0x4],0x0
  fa1ff8:	call   9f18af  ; BattleMgrBase::get_Model
  fa1ffd:	test   esi,esi
  fa1fff:	je     fa32d9
  fa2005:	mov    DWORD PTR [esp+0x4],eax
  fa2009:	mov    DWORD PTR [esp],esi
  fa200c:	mov    DWORD PTR [esp+0x8],0x0
  fa2014:	call   507d87  ; ABH.Services.Logic.BattleService::UpdateCurrentCombatant
  fa2019:	mov    eax,DWORD PTR [edi]
  fa201b:	test   eax,eax
  fa201d:	je     fa32d9
  fa2023:	mov    esi,DWORD PTR [eax+0x118]
  fa2029:	mov    DWORD PTR [esp],eax
  fa202c:	mov    DWORD PTR [esp+0x4],0x0
  fa2034:	call   9f18af  ; BattleMgrBase::get_Model
  fa2039:	test   eax,eax
  fa203b:	je     fa32d9
  fa2041:	cmp    esi,DWORD PTR [eax+0x20]
  fa2044:	jne    fa299e
  fa204a:	mov    esi,DWORD PTR [ebp+0x8]
  fa204d:	mov    eax,DWORD PTR [edi]
  fa204f:	test   eax,eax
  fa2051:	je     fa32d9
  fa2057:	mov    DWORD PTR [esp+0x48],edi
  fa205b:	mov    DWORD PTR [esp],eax
  fa205e:	mov    DWORD PTR [esp+0x4],0x0
  fa2066:	call   9f18af  ; BattleMgrBase::get_Model
  fa206b:	test   eax,eax
  fa206d:	je     fa32d9
  fa2073:	mov    edi,DWORD PTR [eax+0x58]
  fa2076:	lea    eax,[ebx+0x467a0]
  fa207c:	mov    DWORD PTR [esp+0x38],eax
  fa2080:	mov    eax,DWORD PTR [eax]
  fa2082:	mov    eax,DWORD PTR [eax+0x50]
  fa2085:	cmp    DWORD PTR [eax+0x8],0x0
  fa2089:	jne    fa20ef
  fa208b:	lea    eax,[ebx+0x4c510]
  fa2091:	mov    eax,DWORD PTR [eax]
  fa2093:	mov    DWORD PTR [esp+0x50],eax
  fa2097:	lea    eax,[ebx+0x4588c]
  fa209d:	mov    eax,DWORD PTR [eax]
  fa209f:	mov    DWORD PTR [esp],eax
  fa20a2:	call   20bfb2
  fa20a7:	mov    esi,eax
  fa20a9:	mov    eax,DWORD PTR [esp+0x50]
  fa20ad:	mov    DWORD PTR [esp+0xd8],eax
  fa20b4:	lea    eax,[ebx+0x4a054]
  fa20ba:	mov    eax,DWORD PTR [eax]
  fa20bc:	mov    DWORD PTR [esp+0xc],eax
  fa20c0:	mov    eax,DWORD PTR [esp+0xd8]
  fa20c7:	mov    DWORD PTR [esp+0x8],eax
  fa20cb:	mov    DWORD PTR [esp],esi
  fa20ce:	mov    DWORD PTR [esp+0x4],0x0
  fa20d6:	call   159e10c  ; shared address: System.Func`2<System.Reflection.MemberInfo, bool>::.ctor | System.Func`2<System.Reflection.ConstructorInfo, bool>::.ctor | System.Func`2<System.Reflection.FieldInfo, bool>::.ctor | +68 other aliases
  fa20db:	mov    ecx,DWORD PTR [esp+0x38]
  fa20df:	mov    eax,DWORD PTR [ecx]
  fa20e1:	mov    eax,DWORD PTR [eax+0x50]
  fa20e4:	mov    DWORD PTR [eax+0x8],esi
  fa20e7:	mov    esi,DWORD PTR [ebp+0x8]
  fa20ea:	mov    eax,DWORD PTR [ecx]
  fa20ec:	mov    eax,DWORD PTR [eax+0x50]
  fa20ef:	mov    eax,DWORD PTR [eax+0x8]
  fa20f2:	lea    ecx,[ebx+0x4a058]
  fa20f8:	mov    DWORD PTR [esp+0x3c],ecx
  fa20fc:	mov    ecx,DWORD PTR [ecx]
  fa20fe:	mov    DWORD PTR [esp+0xc],ecx
  fa2102:	mov    DWORD PTR [esp+0x8],eax
  fa2106:	mov    DWORD PTR [esp+0x4],edi
  fa210a:	mov    DWORD PTR [esp],0x0
  fa2111:	call   9c0237  ; shared address: System.Linq.Enumerable::Where | System.Linq.Enumerable::Where | System.Linq.Enumerable::Where | +38 other aliases
  fa2116:	lea    ecx,[ebx+0x4a080]
  fa211c:	mov    DWORD PTR [esp+0x34],ecx
  fa2120:	mov    ecx,DWORD PTR [ecx]
  fa2122:	mov    DWORD PTR [esp+0x8],ecx
  fa2126:	mov    DWORD PTR [esp+0x4],eax
  fa212a:	mov    DWORD PTR [esp],0x0
  fa2131:	call   9c7738  ; shared address: System.Linq.Enumerable::ToList | System.Linq.Enumerable::ToList | System.Linq.Enumerable::ToList | +48 other aliases
  fa2136:	mov    DWORD PTR [esi+0x10],eax
  fa2139:	mov    eax,DWORD PTR [esp+0x48]
  fa213d:	mov    eax,DWORD PTR [eax]
  fa213f:	test   eax,eax
  fa2141:	je     fa32d9
  fa2147:	mov    DWORD PTR [esp],eax
  fa214a:	mov    DWORD PTR [esp+0x4],0x0
  fa2152:	call   9f18af  ; BattleMgrBase::get_Model
  fa2157:	test   eax,eax
  fa2159:	je     fa32d9
  fa215f:	mov    DWORD PTR [esp],eax
  fa2162:	mov    DWORD PTR [esp+0x4],0x0
  fa216a:	call   ec17ae  ; ABH.GameDatas.Battle.BattleGameData::get_CurrentCombatant
  fa216f:	mov    esi,eax
  fa2171:	test   esi,esi
  fa2173:	je     fa32d9
  fa2179:	lea    eax,[ebx+0x45874]
  fa217f:	mov    DWORD PTR [esp+0x4c],eax
  fa2183:	mov    DWORD PTR [esp+0x5c],ebx
  fa2187:	mov    eax,DWORD PTR [eax]
  fa2189:	mov    ebx,DWORD PTR [esi]
  fa218b:	movzx  edx,WORD PTR [ebx+0xaa]
  fa2192:	test   edx,edx
  fa2194:	je     fa21a5
  fa2196:	mov    edi,DWORD PTR [ebx+0x4c]
  fa2199:	xor    ecx,ecx
  fa219b:	cmp    DWORD PTR [edi+ecx*8],eax
  fa219e:	je     fa21c1
  fa21a0:	inc    ecx
  fa21a1:	cmp    ecx,edx
  fa21a3:	jb     fa219b
  fa21a5:	mov    DWORD PTR [esp+0x4],eax
  fa21a9:	mov    DWORD PTR [esp],esi
  fa21ac:	mov    DWORD PTR [esp+0x8],0x2f
  fa21b4:	mov    ebx,DWORD PTR [esp+0x5c]
  fa21b8:	call   1c1964
  fa21bd:	mov    ecx,eax
  fa21bf:	jmp    fa21d0
  fa21c1:	mov    eax,DWORD PTR [edi+ecx*8+0x4]
  fa21c5:	lea    ecx,[ebx+eax*8+0x22c]
  fa21cc:	mov    ebx,DWORD PTR [esp+0x5c]
  fa21d0:	mov    eax,DWORD PTR [ecx+0x4]
  fa21d3:	mov    DWORD PTR [esp+0x4],eax
  fa21d7:	mov    DWORD PTR [esp],esi
  fa21da:	call   DWORD PTR [ecx]
  fa21dc:	mov    ecx,DWORD PTR [esp+0x48]
  fa21e0:	mov    esi,DWORD PTR [ecx]
  fa21e2:	test   eax,eax
  fa21e4:	je     fa2254
  fa21e6:	test   esi,esi
  fa21e8:	je     fa4de5
  fa21ee:	mov    DWORD PTR [esp],esi
  fa21f1:	mov    DWORD PTR [esp+0x4],0x0
  fa21f9:	call   9f18af  ; BattleMgrBase::get_Model
  fa21fe:	test   eax,eax
  fa2200:	je     fa4de5
  fa2206:	mov    DWORD PTR [esp],eax
  fa2209:	mov    DWORD PTR [esp+0x4],0x0
  fa2211:	call   ec17ae  ; ABH.GameDatas.Battle.BattleGameData::get_CurrentCombatant
  fa2216:	mov    DWORD PTR [esp+0x4],eax
  fa221a:	mov    DWORD PTR [esp],esi
  fa221d:	call   f9ca91  ; BattleMgr::StartCombatantTurn
  fa2222:	mov    DWORD PTR [esp+0x4],eax
  fa2226:	mov    DWORD PTR [esp],esi
  fa2229:	mov    DWORD PTR [esp+0x8],0x0
  fa2231:	call   139db95  ; UnityEngine.MonoBehaviour::StartCoroutine
  fa2236:	mov    ecx,DWORD PTR [ebp+0x8]
  fa2239:	mov    DWORD PTR [ecx+0x44],eax
  fa223c:	mov    al,0x1
  fa223e:	cmp    BYTE PTR [ecx+0x48],0x0
  fa2242:	jne    fa1f31
  fa2248:	mov    DWORD PTR [ecx+0x4c],0x10
  fa224f:	jmp    fa1f31
  fa2254:	test   esi,esi
  fa2256:	je     fa32d9
  fa225c:	mov    DWORD PTR [esp],esi
  fa225f:	mov    DWORD PTR [esp+0x4],0x0
  fa2267:	mov    esi,ebx
  fa2269:	call   9f18af  ; BattleMgrBase::get_Model
  fa226e:	test   eax,eax
  fa2270:	je     fa32cd
  fa2276:	mov    edi,DWORD PTR [eax+0x58]
  fa2279:	mov    eax,DWORD PTR [esp+0x38]
  fa227d:	mov    eax,DWORD PTR [eax]
  fa227f:	mov    eax,DWORD PTR [eax+0x50]
  fa2282:	cmp    DWORD PTR [eax+0xc],0x0
  fa2286:	jne    fa22eb
  fa2288:	mov    ebx,esi
  fa228a:	lea    eax,[ebx+0x4c514]
  fa2290:	mov    esi,DWORD PTR [eax]
  fa2292:	lea    eax,[ebx+0x4588c]
  fa2298:	mov    eax,DWORD PTR [eax]
  fa229a:	mov    DWORD PTR [esp],eax
  fa229d:	call   20bfb2
  fa22a2:	mov    DWORD PTR [esp+0x50],eax
  fa22a6:	mov    DWORD PTR [esp+0xd0],esi
  fa22ad:	lea    ecx,[ebx+0x4a054]
  fa22b3:	mov    ecx,DWORD PTR [ecx]
  fa22b5:	mov    DWORD PTR [esp+0xc],ecx
  fa22b9:	mov    ecx,DWORD PTR [esp+0xd0]
  fa22c0:	mov    DWORD PTR [esp+0x8],ecx
  fa22c4:	mov    DWORD PTR [esp],eax
  fa22c7:	mov    DWORD PTR [esp+0x4],0x0
  fa22cf:	mov    esi,ebx
  fa22d1:	call   159e10c  ; shared address: System.Func`2<System.Reflection.MemberInfo, bool>::.ctor | System.Func`2<System.Reflection.ConstructorInfo, bool>::.ctor | System.Func`2<System.Reflection.FieldInfo, bool>::.ctor | +68 other aliases
  fa22d6:	mov    ecx,DWORD PTR [esp+0x38]
  fa22da:	mov    eax,DWORD PTR [ecx]
  fa22dc:	mov    eax,DWORD PTR [eax+0x50]
  fa22df:	mov    edx,DWORD PTR [esp+0x50]
  fa22e3:	mov    DWORD PTR [eax+0xc],edx
  fa22e6:	mov    eax,DWORD PTR [ecx]
  fa22e8:	mov    eax,DWORD PTR [eax+0x50]
  fa22eb:	mov    eax,DWORD PTR [eax+0xc]
  fa22ee:	mov    ecx,DWORD PTR [esp+0x3c]
  fa22f2:	mov    ecx,DWORD PTR [ecx]
  fa22f4:	mov    DWORD PTR [esp+0xc],ecx
  fa22f8:	mov    DWORD PTR [esp+0x8],eax
  fa22fc:	mov    DWORD PTR [esp+0x4],edi
  fa2300:	mov    DWORD PTR [esp],0x0
  fa2307:	mov    ebx,esi
  fa2309:	call   9c0237  ; shared address: System.Linq.Enumerable::Where | System.Linq.Enumerable::Where | System.Linq.Enumerable::Where | +38 other aliases
  fa230e:	mov    ecx,DWORD PTR [esp+0x34]
  fa2312:	mov    ecx,DWORD PTR [ecx]
  fa2314:	mov    DWORD PTR [esp+0x8],ecx
  fa2318:	mov    DWORD PTR [esp+0x4],eax
  fa231c:	mov    DWORD PTR [esp],0x0
  fa2323:	call   9c7738  ; shared address: System.Linq.Enumerable::ToList | System.Linq.Enumerable::ToList | System.Linq.Enumerable::ToList | +48 other aliases
  fa2328:	mov    esi,DWORD PTR [ebp+0x8]
  fa232b:	mov    DWORD PTR [esi+0x14],eax
  fa232e:	test   eax,eax
  fa2330:	mov    esi,DWORD PTR [esp+0x48]
  fa2334:	je     fa32d9
  fa233a:	xor    edi,edi
  fa233c:	lea    ecx,[ebx+0x4a048]
  fa2342:	mov    DWORD PTR [esp+0x44],ecx
  fa2346:	mov    DWORD PTR [esp+0x50],edi
  fa234a:	mov    ecx,DWORD PTR [esp+0x44]
  fa234e:	mov    ecx,DWORD PTR [ecx]
  fa2350:	mov    DWORD PTR [esp+0x4],ecx
  fa2354:	mov    DWORD PTR [esp],eax
  fa2357:	call   4c46f7  ; shared address: System.Collections.Generic.List`1<object>::get_Count | System.Collections.Generic.List`1<string>::get_Count | System.Collections.Generic.List`1<System.Configuration.ConfigurationProperty>::get_Count | +147 other aliases
  fa235c:	cmp    edi,eax
  fa235e:	jge    fa2423
  fa2364:	mov    DWORD PTR [esp+0x4],0x0
  fa236c:	mov    DWORD PTR [esp],0x0
  fa2373:	call   109314e  ; DIContainerLogic::GetBattleService
  fa2378:	mov    DWORD PTR [esp+0x40],eax
  fa237c:	mov    eax,DWORD PTR [esi]
  fa237e:	test   eax,eax
  fa2380:	je     fa32d9
  fa2386:	mov    DWORD PTR [esp],eax
  fa2389:	mov    DWORD PTR [esp+0x4],0x0
  fa2391:	mov    edi,ebx
  fa2393:	call   9f18af  ; BattleMgrBase::get_Model
  fa2398:	test   eax,eax
  fa239a:	je     fa32d1
  fa23a0:	mov    ecx,DWORD PTR [ebp+0x8]
  fa23a3:	mov    ecx,DWORD PTR [ecx+0x14]
  fa23a6:	test   ecx,ecx
  fa23a8:	je     fa32d1
  fa23ae:	mov    esi,DWORD PTR [eax+0x20]
  fa23b1:	mov    ebx,edi
  fa23b3:	lea    eax,[ebx+0x4a0ac]
  fa23b9:	mov    eax,DWORD PTR [eax]
  fa23bb:	mov    DWORD PTR [esp+0x8],eax
  fa23bf:	mov    edi,DWORD PTR [esp+0x50]
  fa23c3:	mov    DWORD PTR [esp+0x4],edi
  fa23c7:	mov    DWORD PTR [esp],ecx
  fa23ca:	call   4c4707  ; shared address: System.Collections.Generic.List`1<object>::get_Item | System.Collections.Generic.List`1<System.Collections.Generic.RBTree+Node>::get_Item | System.Collections.Generic.List`1<System.Net.Cookie>::get_Item | +132 other aliases
  fa23cf:	mov    ecx,DWORD PTR [esp+0x40]
  fa23d3:	test   ecx,ecx
  fa23d5:	je     fa32d9
  fa23db:	cvtsi2ss xmm0,esi
  fa23df:	mov    DWORD PTR [esp+0xc],eax
  fa23e3:	movss  DWORD PTR [esp+0x4],xmm0
  fa23e9:	mov    DWORD PTR [esp],ecx
  fa23ec:	mov    DWORD PTR [esp+0x14],0x0
  fa23f4:	mov    DWORD PTR [esp+0x10],0x0
  fa23fc:	mov    DWORD PTR [esp+0x8],0x21
  fa2404:	call   508843  ; ABH.Services.Logic.BattleService::ApplyEffectsOnTriggerType
  fa2409:	fstp   st(0)
  fa240b:	inc    edi
  fa240c:	mov    esi,DWORD PTR [ebp+0x8]
  fa240f:	mov    eax,DWORD PTR [esi+0x14]
  fa2412:	test   eax,eax
  fa2414:	mov    esi,DWORD PTR [esp+0x48]
  fa2418:	jne    fa2346
  fa241e:	jmp    fa32d9
  fa2423:	mov    edi,esi
  fa2425:	mov    eax,DWORD PTR [edi]
  fa2427:	test   eax,eax
  fa2429:	je     fa32d9
  fa242f:	mov    DWORD PTR [esp],eax
  fa2432:	mov    DWORD PTR [esp+0x4],0x0
  fa243a:	mov    DWORD PTR [esp+0x5c],ebx
  fa243e:	call   12501cb  ; System.Object::GetType
  fa2443:	lea    ecx,[ebx+0x58ccc]  ; literal "DoNextTurn: Start Birds Turn!"
  fa2449:	mov    ecx,DWORD PTR [ecx]
  fa244b:	mov    DWORD PTR [esp+0x8],ecx
  fa244f:	mov    DWORD PTR [esp+0x4],eax
  fa2453:	mov    DWORD PTR [esp+0xc],0x0
  fa245b:	mov    DWORD PTR [esp],0x0
  fa2462:	call   1066ae8  ; DebugLog::Log
  fa2467:	mov    eax,DWORD PTR [edi]
  fa2469:	test   eax,eax
  fa246b:	je     fa32d9
  fa2471:	mov    DWORD PTR [esp],eax
  fa2474:	mov    DWORD PTR [esp+0x4],0x0
  fa247c:	call   9f18af  ; BattleMgrBase::get_Model
  fa2481:	test   eax,eax
  fa2483:	je     fa32d9
  fa2489:	mov    ecx,DWORD PTR [edi]
  fa248b:	test   ecx,ecx
  fa248d:	je     fa32d9
  fa2493:	mov    ecx,DWORD PTR [ecx+0x28]
  fa2496:	test   ecx,ecx
  fa2498:	je     fa32d9
  fa249e:	cmp    DWORD PTR [eax+0x20],0x1
  fa24a2:	jne    fa24c1
  fa24a4:	mov    DWORD PTR [esp],ecx
  fa24a7:	mov    DWORD PTR [esp+0xc],0x0
  fa24af:	mov    DWORD PTR [esp+0x8],0x0
  fa24b7:	mov    DWORD PTR [esp+0x4],0x2
  fa24bf:	jmp    fa24dc
  fa24c1:	mov    DWORD PTR [esp],ecx
  fa24c4:	mov    DWORD PTR [esp+0xc],0x0
  fa24cc:	mov    DWORD PTR [esp+0x8],0x0
  fa24d4:	mov    DWORD PTR [esp+0x4],0x1
  fa24dc:	call   a4ba0c  ; BattleUIStateMgr::ShowTurnIndicator
  fa24e1:	mov    DWORD PTR [esp+0x4],0x0
  fa24e9:	mov    DWORD PTR [esp],0x0
  fa24f0:	call   1093343  ; DIContainerLogic::GetPvpObjectivesService
  fa24f5:	test   eax,eax
  fa24f7:	je     fa32d9
  fa24fd:	mov    DWORD PTR [esp],eax
  fa2500:	mov    DWORD PTR [esp+0x4],0x0
  fa2508:	call   80b3cb  ; PvPObjectivesService::RoundOver
  fa250d:	mov    eax,DWORD PTR [edi]
  fa250f:	test   eax,eax
  fa2511:	je     fa32d9
  fa2517:	mov    DWORD PTR [esp],eax
  fa251a:	mov    DWORD PTR [esp+0x4],0x0
  fa2522:	call   9f18af  ; BattleMgrBase::get_Model
  fa2527:	test   eax,eax
  fa2529:	je     fa32d9
  fa252f:	mov    DWORD PTR [esp],eax
  fa2532:	mov    DWORD PTR [esp+0x4],0x0
  fa253a:	call   eb49ac  ; ABH.GameDatas.Battle.BattleGameData::get_IsPvP
  fa253f:	test   al,al
  fa2541:	je     fa261c
  fa2547:	lea    eax,[ebx+0x4584c]
  fa254d:	mov    eax,DWORD PTR [eax]
  fa254f:	test   BYTE PTR [eax+0xb2],0x1
  fa2556:	je     fa2566
  fa2558:	cmp    DWORD PTR [eax+0x60],0x0
  fa255c:	jne    fa2566
  fa255e:	mov    DWORD PTR [esp],eax
  fa2561:	call   1db0b8
  fa2566:	mov    DWORD PTR [esp+0x4],0x0
  fa256e:	mov    DWORD PTR [esp],0x0
  fa2575:	call   106970e  ; DIContainerInfrastructure::GetCurrentPlayer
  fa257a:	test   eax,eax
  fa257c:	je     fa32d9
  fa2582:	lea    ecx,[ebx+0x4a210]
  fa2588:	mov    ecx,DWORD PTR [ecx]
  fa258a:	mov    DWORD PTR [esp+0x4],ecx
  fa258e:	mov    DWORD PTR [esp],eax
  fa2591:	call   1607471  ; shared address: ABH.GameDatas.GameDataBase`2<object, object>::get_Data | ABH.GameDatas.GameDataBase`2<ABH.Shared.BalancingData.BirdBalancingData, ABH.Shared.Models.Character.BirdData>::get_Data | ABH.GameDatas.GameDataBase`2<ABH.Shared.BalancingData.BossBalancingData, ABH.Shared.Models.Character.BossData>::get_Data | +19 other aliases
  fa2596:	test   eax,eax
  fa2598:	je     fa32d9
  fa259e:	mov    DWORD PTR [esp],eax
  fa25a1:	mov    DWORD PTR [esp+0x4],0x0
  fa25a9:	call   179d809  ; ABH.Shared.Models.PlayerData::get_PvPTutorialDisplayState
  fa25ae:	cmp    eax,0x1
  fa25b1:	jne    fa261c
  fa25b3:	mov    eax,DWORD PTR [edi]
  fa25b5:	test   eax,eax
  fa25b7:	je     fa32d9
  fa25bd:	mov    DWORD PTR [esp],eax
  fa25c0:	mov    DWORD PTR [esp+0x4],0x0
  fa25c8:	call   9f18af  ; BattleMgrBase::get_Model
  fa25cd:	test   eax,eax
  fa25cf:	je     fa32d9
  fa25d5:	cmp    DWORD PTR [eax+0x20],0x0
  fa25d9:	jle    fa261c
  fa25db:	mov    esi,DWORD PTR [edi]
  fa25dd:	test   esi,esi
  fa25df:	je     fa32d9
  fa25e5:	mov    eax,DWORD PTR [esi+0x28]
  fa25e8:	test   eax,eax
  fa25ea:	je     fa32d9
  fa25f0:	mov    DWORD PTR [esp],eax
  fa25f3:	mov    DWORD PTR [esp+0x8],0x0
  fa25fb:	mov    DWORD PTR [esp+0x4],0x3
  fa2603:	call   a4da54  ; BattleUIStateMgr::HideAndShowPvPTip
  fa2608:	mov    DWORD PTR [esp+0x4],eax
  fa260c:	mov    DWORD PTR [esp],esi
  fa260f:	mov    DWORD PTR [esp+0x8],0x0
  fa2617:	call   139db95  ; UnityEngine.MonoBehaviour::StartCoroutine
  fa261c:	mov    eax,DWORD PTR [edi]
  fa261e:	test   eax,eax
  fa2620:	je     fa32d9
  fa2626:	mov    BYTE PTR [eax+0x89],0x1
  fa262d:	mov    eax,DWORD PTR [edi]
  fa262f:	test   eax,eax
  fa2631:	je     fa32d9
  fa2637:	mov    DWORD PTR [esp+0x50],0x0
  fa263f:	mov    DWORD PTR [esp],eax
  fa2642:	mov    DWORD PTR [esp+0x4],0x0
  fa264a:	call   9f18af  ; BattleMgrBase::get_Model
  fa264f:	test   eax,eax
  fa2651:	je     fa32d9
  fa2657:	mov    eax,DWORD PTR [eax+0x68]
  fa265a:	test   eax,eax
  fa265c:	je     fa32d9
  fa2662:	lea    esi,[ebx+0x4a04c]
  fa2668:	mov    ecx,DWORD PTR [esi]
  fa266a:	mov    DWORD PTR [esp+0x8],ecx
  fa266e:	mov    DWORD PTR [esp],eax
  fa2671:	mov    DWORD PTR [esp+0x4],0x0
  fa2679:	call   1242740  ; shared address: System.Collections.Generic.Dictionary`2<ABH.Shared.Generic.Faction, unresolved-type@0x1e67f90(kind=0x15,data=0x1f272e4)>::get_Item | System.Collections.Generic.Dictionary`2<ABH.Shared.Generic.Faction, string>::get_Item | System.Collections.Generic.Dictionary`2<ABH.Shared.Generic.Faction, unresolved-type@0x1e62fa0(kind=0x15,data=0x1f1e554)>::get_Item | +1 other aliases
  fa267e:	test   eax,eax
  fa2680:	je     fa32d9
  fa2686:	mov    ecx,DWORD PTR [esp+0x44]
  fa268a:	mov    ecx,DWORD PTR [ecx]
  fa268c:	mov    DWORD PTR [esp+0x4],ecx
  fa2690:	mov    DWORD PTR [esp],eax
  fa2693:	call   4c46f7  ; shared address: System.Collections.Generic.List`1<object>::get_Count | System.Collections.Generic.List`1<string>::get_Count | System.Collections.Generic.List`1<System.Configuration.ConfigurationProperty>::get_Count | +147 other aliases
  fa2698:	cmp    DWORD PTR [esp+0x50],eax
  fa269c:	jge    fa27a3
  fa26a2:	mov    eax,DWORD PTR [edi]
  fa26a4:	test   eax,eax
  fa26a6:	je     fa32d9
  fa26ac:	mov    DWORD PTR [esp],eax
  fa26af:	mov    DWORD PTR [esp+0x4],0x0
  fa26b7:	call   9f18af  ; BattleMgrBase::get_Model
  fa26bc:	test   eax,eax
  fa26be:	je     fa32d9
  fa26c4:	mov    eax,DWORD PTR [eax+0x68]
  fa26c7:	test   eax,eax
  fa26c9:	je     fa32d9
  fa26cf:	mov    ecx,DWORD PTR [esi]
  fa26d1:	mov    DWORD PTR [esp+0x8],ecx
  fa26d5:	mov    DWORD PTR [esp],eax
  fa26d8:	mov    DWORD PTR [esp+0x4],0x0
  fa26e0:	call   1242740  ; shared address: System.Collections.Generic.Dictionary`2<ABH.Shared.Generic.Faction, unresolved-type@0x1e67f90(kind=0x15,data=0x1f272e4)>::get_Item | System.Collections.Generic.Dictionary`2<ABH.Shared.Generic.Faction, string>::get_Item | System.Collections.Generic.Dictionary`2<ABH.Shared.Generic.Faction, unresolved-type@0x1e62fa0(kind=0x15,data=0x1f1e554)>::get_Item | +1 other aliases
  fa26e5:	test   eax,eax
  fa26e7:	je     fa32d9
  fa26ed:	lea    ecx,[ebx+0x4a0ac]
  fa26f3:	mov    ecx,DWORD PTR [ecx]
  fa26f5:	mov    DWORD PTR [esp+0x8],ecx
  fa26f9:	mov    ecx,DWORD PTR [esp+0x50]
  fa26fd:	mov    DWORD PTR [esp+0x4],ecx
  fa2701:	mov    DWORD PTR [esp],eax
  fa2704:	call   4c4707  ; shared address: System.Collections.Generic.List`1<object>::get_Item | System.Collections.Generic.List`1<System.Collections.Generic.RBTree+Node>::get_Item | System.Collections.Generic.List`1<System.Net.Cookie>::get_Item | +132 other aliases
  fa2709:	mov    esi,eax
  fa270b:	test   esi,esi
  fa270d:	je     fa32d5
  fa2713:	mov    eax,DWORD PTR [esp+0x4c]
  fa2717:	mov    eax,DWORD PTR [eax]
  fa2719:	mov    ebx,DWORD PTR [esi]
  fa271b:	movzx  edx,WORD PTR [ebx+0xaa]
  fa2722:	test   edx,edx
  fa2724:	je     fa2735
  fa2726:	mov    edi,DWORD PTR [ebx+0x4c]
  fa2729:	xor    ecx,ecx
  fa272b:	cmp    DWORD PTR [edi+ecx*8],eax
  fa272e:	je     fa2751
  fa2730:	inc    ecx
  fa2731:	cmp    ecx,edx
  fa2733:	jb     fa272b
  fa2735:	mov    DWORD PTR [esp+0x4],eax
  fa2739:	mov    DWORD PTR [esp],esi
  fa273c:	mov    DWORD PTR [esp+0x8],0x11
  fa2744:	mov    ebx,DWORD PTR [esp+0x5c]
  fa2748:	call   1c1964
  fa274d:	mov    ecx,eax
  fa274f:	jmp    fa2760
  fa2751:	mov    eax,DWORD PTR [edi+ecx*8+0x4]
  fa2755:	lea    ecx,[ebx+eax*8+0x13c]
  fa275c:	mov    ebx,DWORD PTR [esp+0x5c]
  fa2760:	mov    eax,DWORD PTR [ecx+0x4]
  fa2763:	mov    DWORD PTR [esp+0x4],eax
  fa2767:	mov    DWORD PTR [esp],esi
  fa276a:	call   DWORD PTR [ecx]
  fa276c:	test   eax,eax
  fa276e:	mov    edi,DWORD PTR [esp+0x48]
  fa2772:	je     fa32d9
  fa2778:	mov    DWORD PTR [esp],eax
  fa277b:	mov    DWORD PTR [esp+0x8],0x0
  fa2783:	mov    DWORD PTR [esp+0x4],0x1
  fa278b:	call   8de4fa  ; CharacterControllerBattleGroundBase::ToggleReviveme
  fa2790:	inc    DWORD PTR [esp+0x50]
  fa2794:	mov    eax,DWORD PTR [edi]
  fa2796:	test   eax,eax
  fa2798:	jne    fa263f
  fa279e:	jmp    fa32d9
  fa27a3:	mov    eax,DWORD PTR [ebp+0x8]
  fa27a6:	mov    DWORD PTR [eax+0x18],0x0
  fa27ad:	mov    eax,DWORD PTR [edi]
  fa27af:	test   eax,eax
  fa27b1:	je     fa32d9
  fa27b7:	mov    DWORD PTR [esp],eax
  fa27ba:	mov    DWORD PTR [esp+0x4],0x0
  fa27c2:	mov    esi,ebx
  fa27c4:	call   9f18af  ; BattleMgrBase::get_Model
  fa27c9:	test   eax,eax
  fa27cb:	je     fa32cd
  fa27d1:	mov    edi,DWORD PTR [eax+0x58]
  fa27d4:	mov    eax,DWORD PTR [esp+0x38]
  fa27d8:	mov    eax,DWORD PTR [eax]
  fa27da:	mov    eax,DWORD PTR [eax+0x50]
  fa27dd:	cmp    DWORD PTR [eax+0x10],0x0
  fa27e1:	jne    fa2846
  fa27e3:	mov    ebx,esi
  fa27e5:	lea    eax,[ebx+0x4c518]
  fa27eb:	mov    esi,DWORD PTR [eax]
  fa27ed:	lea    eax,[ebx+0x4588c]
  fa27f3:	mov    eax,DWORD PTR [eax]
  fa27f5:	mov    DWORD PTR [esp],eax
  fa27f8:	call   20bfb2
  fa27fd:	mov    DWORD PTR [esp+0x50],eax
  fa2801:	mov    DWORD PTR [esp+0xc8],esi
  fa2808:	lea    ecx,[ebx+0x4a054]
  fa280e:	mov    ecx,DWORD PTR [ecx]
  fa2810:	mov    DWORD PTR [esp+0xc],ecx
  fa2814:	mov    ecx,DWORD PTR [esp+0xc8]
  fa281b:	mov    DWORD PTR [esp+0x8],ecx
  fa281f:	mov    DWORD PTR [esp],eax
  fa2822:	mov    DWORD PTR [esp+0x4],0x0
  fa282a:	mov    esi,ebx
  fa282c:	call   159e10c  ; shared address: System.Func`2<System.Reflection.MemberInfo, bool>::.ctor | System.Func`2<System.Reflection.ConstructorInfo, bool>::.ctor | System.Func`2<System.Reflection.FieldInfo, bool>::.ctor | +68 other aliases
  fa2831:	mov    ecx,DWORD PTR [esp+0x38]
  fa2835:	mov    eax,DWORD PTR [ecx]
  fa2837:	mov    eax,DWORD PTR [eax+0x50]
  fa283a:	mov    edx,DWORD PTR [esp+0x50]
  fa283e:	mov    DWORD PTR [eax+0x10],edx
  fa2841:	mov    eax,DWORD PTR [ecx]
  fa2843:	mov    eax,DWORD PTR [eax+0x50]
  fa2846:	mov    eax,DWORD PTR [eax+0x10]
  fa2849:	mov    ecx,DWORD PTR [esp+0x3c]
  fa284d:	mov    ecx,DWORD PTR [ecx]
  fa284f:	mov    DWORD PTR [esp+0xc],ecx
  fa2853:	mov    DWORD PTR [esp+0x8],eax
  fa2857:	mov    DWORD PTR [esp+0x4],edi
  fa285b:	mov    DWORD PTR [esp],0x0
  fa2862:	mov    ebx,esi
  fa2864:	call   9c0237  ; shared address: System.Linq.Enumerable::Where | System.Linq.Enumerable::Where | System.Linq.Enumerable::Where | +38 other aliases
  fa2869:	mov    ecx,DWORD PTR [esp+0x34]
  fa286d:	mov    ecx,DWORD PTR [ecx]
  fa286f:	mov    DWORD PTR [esp+0x8],ecx
  fa2873:	mov    DWORD PTR [esp+0x4],eax
  fa2877:	mov    DWORD PTR [esp],0x0
  fa287e:	call   9c7738  ; shared address: System.Linq.Enumerable::ToList | System.Linq.Enumerable::ToList | System.Linq.Enumerable::ToList | +48 other aliases
  fa2883:	mov    ecx,DWORD PTR [ebp+0x8]
  fa2886:	mov    DWORD PTR [ecx+0x1c],eax
  fa2889:	mov    eax,DWORD PTR [esp+0x48]
  fa288d:	mov    eax,DWORD PTR [eax]
  fa288f:	test   eax,eax
  fa2891:	je     fa32d9
  fa2897:	mov    DWORD PTR [esp],eax
  fa289a:	mov    DWORD PTR [esp+0x4],0x0
  fa28a2:	mov    esi,ebx
  fa28a4:	call   9f18af  ; BattleMgrBase::get_Model
  fa28a9:	test   eax,eax
  fa28ab:	je     fa32cd
  fa28b1:	mov    edi,DWORD PTR [eax+0x58]
  fa28b4:	mov    eax,DWORD PTR [esp+0x38]
  fa28b8:	mov    eax,DWORD PTR [eax]
  fa28ba:	mov    eax,DWORD PTR [eax+0x50]
  fa28bd:	cmp    DWORD PTR [eax+0x14],0x0
  fa28c1:	jne    fa2926
  fa28c3:	mov    ebx,esi
  fa28c5:	lea    eax,[ebx+0x4c51c]
  fa28cb:	mov    esi,DWORD PTR [eax]
  fa28cd:	lea    eax,[ebx+0x4588c]
  fa28d3:	mov    eax,DWORD PTR [eax]
  fa28d5:	mov    DWORD PTR [esp],eax
  fa28d8:	call   20bfb2
  fa28dd:	mov    DWORD PTR [esp+0x50],eax
  fa28e1:	mov    DWORD PTR [esp+0xc0],esi
  fa28e8:	lea    ecx,[ebx+0x4a054]
  fa28ee:	mov    ecx,DWORD PTR [ecx]
  fa28f0:	mov    DWORD PTR [esp+0xc],ecx
  fa28f4:	mov    ecx,DWORD PTR [esp+0xc0]
  fa28fb:	mov    DWORD PTR [esp+0x8],ecx
  fa28ff:	mov    DWORD PTR [esp],eax
  fa2902:	mov    DWORD PTR [esp+0x4],0x0
  fa290a:	mov    esi,ebx
  fa290c:	call   159e10c  ; shared address: System.Func`2<System.Reflection.MemberInfo, bool>::.ctor | System.Func`2<System.Reflection.ConstructorInfo, bool>::.ctor | System.Func`2<System.Reflection.FieldInfo, bool>::.ctor | +68 other aliases
  fa2911:	mov    ecx,DWORD PTR [esp+0x38]
  fa2915:	mov    eax,DWORD PTR [ecx]
  fa2917:	mov    eax,DWORD PTR [eax+0x50]
  fa291a:	mov    edx,DWORD PTR [esp+0x50]
  fa291e:	mov    DWORD PTR [eax+0x14],edx
  fa2921:	mov    eax,DWORD PTR [ecx]
  fa2923:	mov    eax,DWORD PTR [eax+0x50]
  fa2926:	mov    eax,DWORD PTR [eax+0x14]
  fa2929:	mov    ecx,DWORD PTR [esp+0x3c]
  fa292d:	mov    ecx,DWORD PTR [ecx]
  fa292f:	mov    DWORD PTR [esp+0xc],ecx
  fa2933:	mov    DWORD PTR [esp+0x8],eax
  fa2937:	mov    DWORD PTR [esp+0x4],edi
  fa293b:	mov    DWORD PTR [esp],0x0
  fa2942:	mov    ebx,esi
  fa2944:	call   9c0237  ; shared address: System.Linq.Enumerable::Where | System.Linq.Enumerable::Where | System.Linq.Enumerable::Where | +38 other aliases
  fa2949:	mov    esi,eax
  fa294b:	test   esi,esi
  fa294d:	je     fa32d9
  fa2953:	lea    eax,[ebx+0x45944]
  fa2959:	mov    DWORD PTR [esp+0x5c],ebx
  fa295d:	mov    eax,DWORD PTR [eax]
  fa295f:	mov    ecx,DWORD PTR [esi]
  fa2961:	movzx  edx,WORD PTR [ecx+0xaa]
  fa2968:	test   edx,edx
  fa296a:	je     fa297f
  fa296c:	mov    edi,DWORD PTR [ecx+0x4c]
  fa296f:	xor    ebx,ebx
  fa2971:	cmp    DWORD PTR [edi+ebx*8],eax
  fa2974:	je     fa2b1e
  fa297a:	inc    ebx
  fa297b:	cmp    ebx,edx
  fa297d:	jb     fa2971
  fa297f:	mov    DWORD PTR [esp+0x4],eax
  fa2983:	mov    DWORD PTR [esp],esi
  fa2986:	mov    DWORD PTR [esp+0x8],0x0
  fa298e:	mov    ebx,DWORD PTR [esp+0x5c]
  fa2992:	call   1c1964
  fa2997:	mov    ecx,eax
  fa2999:	jmp    fa2b2d
  fa299e:	mov    eax,DWORD PTR [edi]
  fa29a0:	test   eax,eax
  fa29a2:	je     fa32d9
  fa29a8:	mov    BYTE PTR [eax+0x11d],0x0
  fa29af:	mov    eax,DWORD PTR [edi]
  fa29b1:	test   eax,eax
  fa29b3:	je     fa32d9
  fa29b9:	mov    eax,DWORD PTR [eax+0x20]
  fa29bc:	test   eax,eax
  fa29be:	je     fa32d9
  fa29c4:	mov    DWORD PTR [esp],eax
  fa29c7:	mov    DWORD PTR [esp+0x4],0x0
  fa29cf:	call   eb49ac  ; ABH.GameDatas.Battle.BattleGameData::get_IsPvP
  fa29d4:	test   al,al
  fa29d6:	je     fa2c9b
  fa29dc:	mov    esi,DWORD PTR [edi]
  fa29de:	test   esi,esi
  fa29e0:	je     fa32d9
  fa29e6:	mov    DWORD PTR [esp],esi
  fa29e9:	mov    DWORD PTR [esp+0x4],0x0
  fa29f1:	call   9f18af  ; BattleMgrBase::get_Model
  fa29f6:	test   eax,eax
  fa29f8:	je     fa32d9
  fa29fe:	mov    eax,DWORD PTR [eax+0x68]
  fa2a01:	test   eax,eax
  fa2a03:	je     fa32d9
  fa2a09:	lea    ecx,[ebx+0x4a04c]
  fa2a0f:	mov    ecx,DWORD PTR [ecx]
  fa2a11:	mov    DWORD PTR [esp+0x8],ecx
  fa2a15:	mov    DWORD PTR [esp],eax
  fa2a18:	mov    DWORD PTR [esp+0x4],0x0
  fa2a20:	call   1242740  ; shared address: System.Collections.Generic.Dictionary`2<ABH.Shared.Generic.Faction, unresolved-type@0x1e67f90(kind=0x15,data=0x1f272e4)>::get_Item | System.Collections.Generic.Dictionary`2<ABH.Shared.Generic.Faction, string>::get_Item | System.Collections.Generic.Dictionary`2<ABH.Shared.Generic.Faction, unresolved-type@0x1e62fa0(kind=0x15,data=0x1f1e554)>::get_Item | +1 other aliases
  fa2a25:	lea    edi,[ebx+0x467a0]
  fa2a2b:	mov    ecx,DWORD PTR [edi]
  fa2a2d:	mov    ecx,DWORD PTR [ecx+0x50]
  fa2a30:	cmp    DWORD PTR [ecx+0x4],0x0
  fa2a34:	jne    fa2aa1
  fa2a36:	lea    ecx,[ebx+0x4c50c]
  fa2a3c:	mov    ecx,DWORD PTR [ecx]
  fa2a3e:	mov    DWORD PTR [esp+0x4c],ecx
  fa2a42:	lea    ecx,[ebx+0x4588c]
  fa2a48:	mov    ecx,DWORD PTR [ecx]
  fa2a4a:	mov    DWORD PTR [esp],ecx
  fa2a4d:	mov    DWORD PTR [esp+0x50],eax
  fa2a51:	call   20bfb2
  fa2a56:	mov    DWORD PTR [esp+0x48],eax
  fa2a5a:	mov    ecx,DWORD PTR [esp+0x4c]
  fa2a5e:	mov    DWORD PTR [esp+0xe0],ecx
  fa2a65:	lea    ecx,[ebx+0x4a054]
  fa2a6b:	mov    ecx,DWORD PTR [ecx]
  fa2a6d:	mov    DWORD PTR [esp+0xc],ecx
  fa2a71:	mov    ecx,DWORD PTR [esp+0xe0]
  fa2a78:	mov    DWORD PTR [esp+0x8],ecx
  fa2a7c:	mov    DWORD PTR [esp],eax
  fa2a7f:	mov    DWORD PTR [esp+0x4],0x0
  fa2a87:	call   159e10c  ; shared address: System.Func`2<System.Reflection.MemberInfo, bool>::.ctor | System.Func`2<System.Reflection.ConstructorInfo, bool>::.ctor | System.Func`2<System.Reflection.FieldInfo, bool>::.ctor | +68 other aliases
  fa2a8c:	mov    eax,DWORD PTR [esp+0x50]
  fa2a90:	mov    ecx,DWORD PTR [edi]
  fa2a92:	mov    ecx,DWORD PTR [ecx+0x50]
  fa2a95:	mov    edx,DWORD PTR [esp+0x48]
  fa2a99:	mov    DWORD PTR [ecx+0x4],edx
  fa2a9c:	mov    ecx,DWORD PTR [edi]
  fa2a9e:	mov    ecx,DWORD PTR [ecx+0x50]
  fa2aa1:	mov    edx,DWORD PTR [ecx+0x4]
  fa2aa4:	lea    ecx,[ebx+0x4a058]
  fa2aaa:	mov    ecx,DWORD PTR [ecx]
  fa2aac:	mov    DWORD PTR [esp+0xc],ecx
  fa2ab0:	mov    DWORD PTR [esp+0x8],edx
  fa2ab4:	mov    DWORD PTR [esp+0x4],eax
  fa2ab8:	mov    DWORD PTR [esp],0x0
  fa2abf:	call   9c0237  ; shared address: System.Linq.Enumerable::Where | System.Linq.Enumerable::Where | System.Linq.Enumerable::Where | +38 other aliases
  fa2ac4:	lea    ecx,[ebx+0x4a080]
  fa2aca:	mov    ecx,DWORD PTR [ecx]
  fa2acc:	mov    DWORD PTR [esp+0x8],ecx
  fa2ad0:	mov    DWORD PTR [esp+0x4],eax
  fa2ad4:	mov    DWORD PTR [esp],0x0
  fa2adb:	call   9c7738  ; shared address: System.Linq.Enumerable::ToList | System.Linq.Enumerable::ToList | System.Linq.Enumerable::ToList | +48 other aliases
  fa2ae0:	mov    DWORD PTR [esp+0x4],eax
  fa2ae4:	mov    DWORD PTR [esp],esi
  fa2ae7:	call   f9cc5a  ; BattleMgr::DoKnockedOutOnesTurnForFaction
  fa2aec:	mov    DWORD PTR [esp+0x4],eax
  fa2af0:	mov    DWORD PTR [esp],esi
  fa2af3:	mov    DWORD PTR [esp+0x8],0x0
  fa2afb:	call   139db95  ; UnityEngine.MonoBehaviour::StartCoroutine
  fa2b00:	mov    ecx,DWORD PTR [ebp+0x8]
  fa2b03:	mov    DWORD PTR [ecx+0x44],eax
  fa2b06:	mov    al,0x1
  fa2b08:	cmp    BYTE PTR [ecx+0x48],0x0
  fa2b0c:	jne    fa1f31
  fa2b12:	mov    DWORD PTR [ecx+0x4c],0x3
  fa2b19:	jmp    fa1f31
  fa2b1e:	mov    eax,DWORD PTR [edi+ebx*8+0x4]
  fa2b22:	lea    ecx,[ecx+eax*8+0xb4]
  fa2b29:	mov    ebx,DWORD PTR [esp+0x5c]
  fa2b2d:	mov    eax,DWORD PTR [ecx+0x4]
  fa2b30:	mov    DWORD PTR [esp+0x4],eax
  fa2b34:	mov    DWORD PTR [esp],esi
  fa2b37:	call   DWORD PTR [ecx]
  fa2b39:	mov    esi,eax
  fa2b3b:	mov    eax,DWORD PTR [ebp+0x8]
  fa2b3e:	mov    DWORD PTR [eax+0x20],esi
  fa2b41:	jmp    fa2b49
  fa2b43:	mov    eax,DWORD PTR [ebp+0x8]
  fa2b46:	mov    esi,DWORD PTR [eax+0x20]
  fa2b49:	test   esi,esi
  fa2b4b:	je     fa2ca3
  fa2b51:	lea    eax,[ebx+0x4319c]
  fa2b57:	mov    DWORD PTR [esp+0x5c],ebx
  fa2b5b:	mov    eax,DWORD PTR [eax]
  fa2b5d:	mov    ecx,DWORD PTR [esi]
  fa2b5f:	movzx  edx,WORD PTR [ecx+0xaa]
  fa2b66:	test   edx,edx
  fa2b68:	je     fa2b79
  fa2b6a:	mov    edi,DWORD PTR [ecx+0x4c]
  fa2b6d:	xor    ebx,ebx
  fa2b6f:	cmp    DWORD PTR [edi+ebx*8],eax
  fa2b72:	je     fa2b93
  fa2b74:	inc    ebx
  fa2b75:	cmp    ebx,edx
  fa2b77:	jb     fa2b6f
  fa2b79:	mov    DWORD PTR [esp+0x4],eax
  fa2b7d:	mov    DWORD PTR [esp],esi
  fa2b80:	mov    DWORD PTR [esp+0x8],0x1
  fa2b88:	mov    ebx,DWORD PTR [esp+0x5c]
  fa2b8c:	call   1c1964
  fa2b91:	jmp    fa2ba2
  fa2b93:	mov    eax,DWORD PTR [edi+ebx*8+0x4]
  fa2b97:	lea    eax,[ecx+eax*8+0xbc]
  fa2b9e:	mov    ebx,DWORD PTR [esp+0x5c]
  fa2ba2:	mov    ecx,DWORD PTR [eax]
  fa2ba4:	mov    eax,DWORD PTR [eax+0x4]
  fa2ba7:	mov    DWORD PTR [esp+0x4],eax
  fa2bab:	mov    DWORD PTR [esp],esi
  fa2bae:	call   ecx
  fa2bb0:	test   al,al
  fa2bb2:	je     fa2cad
  fa2bb8:	mov    eax,DWORD PTR [ebp+0x8]
  fa2bbb:	mov    esi,DWORD PTR [eax+0x20]
  fa2bbe:	test   esi,esi
  fa2bc0:	je     fa2cb6
  fa2bc6:	lea    eax,[ebx+0x45948]
  fa2bcc:	mov    DWORD PTR [esp+0x5c],ebx
  fa2bd0:	mov    eax,DWORD PTR [eax]
  fa2bd2:	mov    ecx,DWORD PTR [esi]
  fa2bd4:	movzx  edx,WORD PTR [ecx+0xaa]
  fa2bdb:	test   edx,edx
  fa2bdd:	je     fa2bee
  fa2bdf:	mov    edi,DWORD PTR [ecx+0x4c]
  fa2be2:	xor    ebx,ebx
  fa2be4:	cmp    DWORD PTR [edi+ebx*8],eax
  fa2be7:	je     fa2c08
  fa2be9:	inc    ebx
  fa2bea:	cmp    ebx,edx
  fa2bec:	jb     fa2be4
  fa2bee:	mov    DWORD PTR [esp+0x4],eax
  fa2bf2:	mov    DWORD PTR [esp],esi
  fa2bf5:	mov    DWORD PTR [esp+0x8],0x0
  fa2bfd:	mov    ebx,DWORD PTR [esp+0x5c]
  fa2c01:	call   1c1964
  fa2c06:	jmp    fa2c17
  fa2c08:	mov    eax,DWORD PTR [edi+ebx*8+0x4]
  fa2c0c:	lea    eax,[ecx+eax*8+0xb4]
  fa2c13:	mov    ebx,DWORD PTR [esp+0x5c]
  fa2c17:	mov    ecx,DWORD PTR [eax]
  fa2c19:	mov    eax,DWORD PTR [eax+0x4]
  fa2c1c:	mov    DWORD PTR [esp+0x4],eax
  fa2c20:	mov    DWORD PTR [esp],esi
  fa2c23:	call   ecx
  fa2c25:	mov    esi,eax
  fa2c27:	test   esi,esi
  fa2c29:	je     fa2cc0
  fa2c2f:	mov    DWORD PTR [esp+0x5c],ebx
  fa2c33:	mov    eax,DWORD PTR [esp+0x4c]
  fa2c37:	mov    eax,DWORD PTR [eax]
  fa2c39:	mov    ecx,DWORD PTR [esi]
  fa2c3b:	movzx  edx,WORD PTR [ecx+0xaa]
  fa2c42:	test   edx,edx
  fa2c44:	je     fa2c55
  fa2c46:	mov    edi,DWORD PTR [ecx+0x4c]
  fa2c49:	xor    ebx,ebx
  fa2c4b:	cmp    DWORD PTR [edi+ebx*8],eax
  fa2c4e:	je     fa2c6f
  fa2c50:	inc    ebx
  fa2c51:	cmp    ebx,edx
  fa2c53:	jb     fa2c4b
  fa2c55:	mov    DWORD PTR [esp+0x4],eax
  fa2c59:	mov    DWORD PTR [esp],esi
  fa2c5c:	mov    DWORD PTR [esp+0x8],0x7f
  fa2c64:	mov    ebx,DWORD PTR [esp+0x5c]
  fa2c68:	call   1c1964
  fa2c6d:	jmp    fa2c7e
  fa2c6f:	mov    eax,DWORD PTR [edi+ebx*8+0x4]
  fa2c73:	lea    eax,[ecx+eax*8+0x4ac]
  fa2c7a:	mov    ebx,DWORD PTR [esp+0x5c]
  fa2c7e:	mov    ecx,DWORD PTR [eax]
  fa2c80:	mov    eax,DWORD PTR [eax+0x4]
  fa2c83:	mov    DWORD PTR [esp+0x8],eax
  fa2c87:	mov    DWORD PTR [esp],esi
  fa2c8a:	mov    DWORD PTR [esp+0x4],0x1
  fa2c92:	call   ecx
  fa2c94:	jmp    fa2b43
  fa2c99:	jmp    fa2cca
  fa2c9b:	mov    esi,DWORD PTR [ebp+0x8]
  fa2c9e:	jmp    fa12de
  fa2ca3:	call   1fbc48
  fa2ca8:	call   f6e364
  fa2cad:	xor    edi,edi
  fa2caf:	mov    ecx,0x5e0
  fa2cb4:	jmp    fa2ce4
  fa2cb6:	call   1fbc48
  fa2cbb:	call   f6e364
  fa2cc0:	call   1fbc48
  fa2cc5:	jmp    fa32c3
  fa2cca:	cmp    edx,0x1
  fa2ccd:	jne    fa4df5
  fa2cd3:	mov    DWORD PTR [esp],eax
  fa2cd6:	call   1ba3f0
  fa2cdb:	mov    edi,DWORD PTR [eax]
  fa2cdd:	call   1b9ce0
  fa2ce2:	xor    ecx,ecx
  fa2ce4:	mov    eax,DWORD PTR [ebp+0x8]
  fa2ce7:	mov    esi,DWORD PTR [eax+0x20]
  fa2cea:	test   esi,esi
  fa2cec:	je     fa2d57
  fa2cee:	mov    DWORD PTR [esp+0x40],ecx
  fa2cf2:	mov    DWORD PTR [esp+0x50],edi
  fa2cf6:	lea    eax,[ebx+0x431a4]
  fa2cfc:	mov    eax,DWORD PTR [eax]
  fa2cfe:	mov    ecx,DWORD PTR [esi]
  fa2d00:	movzx  edx,WORD PTR [ecx+0xaa]
  fa2d07:	test   edx,edx
  fa2d09:	je     fa2d1a
  fa2d0b:	mov    edi,DWORD PTR [ecx+0x4c]
  fa2d0e:	xor    ebx,ebx
  fa2d10:	cmp    DWORD PTR [edi+ebx*8],eax
  fa2d13:	je     fa2d34
  fa2d15:	inc    ebx
  fa2d16:	cmp    ebx,edx
  fa2d18:	jb     fa2d10
  fa2d1a:	mov    DWORD PTR [esp+0x4],eax
  fa2d1e:	mov    DWORD PTR [esp],esi
  fa2d21:	mov    DWORD PTR [esp+0x8],0x0
  fa2d29:	mov    ebx,DWORD PTR [esp+0x5c]
  fa2d2d:	call   1c1964
  fa2d32:	jmp    fa2d43
  fa2d34:	mov    eax,DWORD PTR [edi+ebx*8+0x4]
  fa2d38:	lea    eax,[ecx+eax*8+0xb4]
  fa2d3f:	mov    ebx,DWORD PTR [esp+0x5c]
  fa2d43:	mov    ecx,DWORD PTR [eax+0x4]
  fa2d46:	mov    DWORD PTR [esp+0x4],ecx
  fa2d4a:	mov    DWORD PTR [esp],esi
  fa2d4d:	call   DWORD PTR [eax]
  fa2d4f:	mov    edi,DWORD PTR [esp+0x50]
  fa2d53:	mov    ecx,DWORD PTR [esp+0x40]
  fa2d57:	cmp    ecx,0x5e0
  fa2d5d:	je     fa2d6b
  fa2d5f:	test   edi,edi
  fa2d61:	je     fa2d6b
  fa2d63:	mov    DWORD PTR [esp],edi
  fa2d66:	call   1fbb20
  fa2d6b:	mov    esi,DWORD PTR [ebp+0x8]
  fa2d6e:	mov    eax,DWORD PTR [esi+0x1c]
  fa2d71:	test   eax,eax
  fa2d73:	je     fa32d9
  fa2d79:	xor    edi,edi
  fa2d7b:	mov    ecx,DWORD PTR [esp+0x44]
  fa2d7f:	mov    ecx,DWORD PTR [ecx]
  fa2d81:	mov    DWORD PTR [esp+0x4],ecx
  fa2d85:	mov    DWORD PTR [esp],eax
  fa2d88:	call   4c46f7  ; shared address: System.Collections.Generic.List`1<object>::get_Count | System.Collections.Generic.List`1<string>::get_Count | System.Collections.Generic.List`1<System.Configuration.ConfigurationProperty>::get_Count | +147 other aliases
  fa2d8d:	cmp    edi,eax
  fa2d8f:	mov    eax,DWORD PTR [esi+0x1c]
  fa2d92:	jge    fa309f
  fa2d98:	test   eax,eax
  fa2d9a:	je     fa32d9
  fa2da0:	lea    ecx,[ebx+0x4a0ac]
  fa2da6:	mov    ecx,DWORD PTR [ecx]
  fa2da8:	mov    DWORD PTR [esp+0x8],ecx
  fa2dac:	mov    DWORD PTR [esp+0x4],edi
  fa2db0:	mov    DWORD PTR [esp+0x40],edi
  fa2db4:	mov    DWORD PTR [esp],eax
  fa2db7:	mov    esi,ebx
  fa2db9:	call   4c4707  ; shared address: System.Collections.Generic.List`1<object>::get_Item | System.Collections.Generic.List`1<System.Collections.Generic.RBTree+Node>::get_Item | System.Collections.Generic.List`1<System.Net.Cookie>::get_Item | +132 other aliases
  fa2dbe:	mov    edx,eax
  fa2dc0:	test   edx,edx
  fa2dc2:	je     fa32cd
  fa2dc8:	mov    eax,DWORD PTR [esp+0x4c]
  fa2dcc:	mov    eax,DWORD PTR [eax]
  fa2dce:	mov    ecx,DWORD PTR [edx]
  fa2dd0:	mov    DWORD PTR [esp+0x50],edx
  fa2dd4:	movzx  edx,WORD PTR [ecx+0xaa]
  fa2ddb:	test   edx,edx
  fa2ddd:	je     fa2dee
  fa2ddf:	mov    edi,DWORD PTR [ecx+0x4c]
  fa2de2:	xor    ebx,ebx
  fa2de4:	cmp    DWORD PTR [edi+ebx*8],eax
  fa2de7:	je     fa2e0a
  fa2de9:	inc    ebx
  fa2dea:	cmp    ebx,edx
  fa2dec:	jb     fa2de4
  fa2dee:	mov    DWORD PTR [esp+0x4],eax
  fa2df2:	mov    edi,DWORD PTR [esp+0x50]
  fa2df6:	mov    DWORD PTR [esp],edi
  fa2df9:	mov    DWORD PTR [esp+0x8],0x7f
  fa2e01:	mov    ebx,esi
  fa2e03:	call   1c1964
  fa2e08:	jmp    fa2e1b
  fa2e0a:	mov    eax,DWORD PTR [edi+ebx*8+0x4]
  fa2e0e:	lea    eax,[ecx+eax*8+0x4ac]
  fa2e15:	mov    ebx,esi
  fa2e17:	mov    edi,DWORD PTR [esp+0x50]
  fa2e1b:	mov    ecx,DWORD PTR [eax+0x4]
  fa2e1e:	mov    DWORD PTR [esp+0x8],ecx
  fa2e22:	mov    DWORD PTR [esp],edi
  fa2e25:	mov    DWORD PTR [esp+0x4],0x0
  fa2e2d:	call   DWORD PTR [eax]
  fa2e2f:	mov    eax,DWORD PTR [esp+0x4c]
  fa2e33:	mov    eax,DWORD PTR [eax]
  fa2e35:	mov    ecx,DWORD PTR [edi]
  fa2e37:	mov    esi,edi
  fa2e39:	movzx  edx,WORD PTR [ecx+0xaa]
  fa2e40:	test   edx,edx
  fa2e42:	je     fa2e53
  fa2e44:	mov    edi,DWORD PTR [ecx+0x4c]
  fa2e47:	xor    ebx,ebx
  fa2e49:	cmp    DWORD PTR [edi+ebx*8],eax
  fa2e4c:	je     fa2e6f
  fa2e4e:	inc    ebx
  fa2e4f:	cmp    ebx,edx
  fa2e51:	jb     fa2e49
  fa2e53:	mov    DWORD PTR [esp+0x4],eax
  fa2e57:	mov    DWORD PTR [esp],esi
  fa2e5a:	mov    DWORD PTR [esp+0x8],0x11
  fa2e62:	mov    ebx,DWORD PTR [esp+0x5c]
  fa2e66:	call   1c1964
  fa2e6b:	mov    ecx,eax
  fa2e6d:	jmp    fa2e7e
  fa2e6f:	mov    eax,DWORD PTR [edi+ebx*8+0x4]
  fa2e73:	lea    ecx,[ecx+eax*8+0x13c]
  fa2e7a:	mov    ebx,DWORD PTR [esp+0x5c]
  fa2e7e:	mov    DWORD PTR [esp+0x50],esi
  fa2e82:	mov    eax,DWORD PTR [ecx+0x4]
  fa2e85:	mov    DWORD PTR [esp+0x4],eax
  fa2e89:	mov    DWORD PTR [esp],esi
  fa2e8c:	call   DWORD PTR [ecx]
  fa2e8e:	test   eax,eax
  fa2e90:	je     fa32d9
  fa2e96:	mov    BYTE PTR [eax+0x35],0x0
  fa2e9a:	mov    DWORD PTR [esp+0x4],0x0
  fa2ea2:	mov    DWORD PTR [esp],0x0
  fa2ea9:	call   109314e  ; DIContainerLogic::GetBattleService
  fa2eae:	mov    edi,eax
  fa2eb0:	mov    eax,DWORD PTR [esp+0x48]
  fa2eb4:	mov    eax,DWORD PTR [eax]
  fa2eb6:	test   eax,eax
  fa2eb8:	je     fa32d9
  fa2ebe:	mov    DWORD PTR [esp],eax
  fa2ec1:	mov    DWORD PTR [esp+0x4],0x0
  fa2ec9:	mov    esi,ebx
  fa2ecb:	call   9f18af  ; BattleMgrBase::get_Model
  fa2ed0:	test   eax,eax
  fa2ed2:	je     fa32cd
  fa2ed8:	test   edi,edi
  fa2eda:	je     fa32cd
  fa2ee0:	cvtsi2ss xmm0,DWORD PTR [eax+0x20]
  fa2ee5:	mov    eax,DWORD PTR [esp+0x50]
  fa2ee9:	mov    DWORD PTR [esp+0xc],eax
  fa2eed:	movss  DWORD PTR [esp+0x4],xmm0
  fa2ef3:	mov    DWORD PTR [esp],edi
  fa2ef6:	mov    DWORD PTR [esp+0x14],0x0
  fa2efe:	mov    DWORD PTR [esp+0x10],0x0
  fa2f06:	mov    DWORD PTR [esp+0x8],0x4
  fa2f0e:	mov    ebx,esi
  fa2f10:	call   508843  ; ABH.Services.Logic.BattleService::ApplyEffectsOnTriggerType
  fa2f15:	fstp   st(0)
  fa2f17:	mov    DWORD PTR [esp+0x4],0x0
  fa2f1f:	mov    DWORD PTR [esp],0x0
  fa2f26:	call   109314e  ; DIContainerLogic::GetBattleService
  fa2f2b:	mov    esi,DWORD PTR [esp+0x48]
  fa2f2f:	mov    ecx,DWORD PTR [esi]
  fa2f31:	test   ecx,ecx
  fa2f33:	je     fa32d9
  fa2f39:	test   eax,eax
  fa2f3b:	je     fa32d9
  fa2f41:	mov    ecx,DWORD PTR [ecx+0x20]
  fa2f44:	mov    DWORD PTR [esp+0x8],ecx
  fa2f48:	mov    edi,DWORD PTR [esp+0x50]
  fa2f4c:	mov    DWORD PTR [esp+0x4],edi
  fa2f50:	mov    DWORD PTR [esp],eax
  fa2f53:	mov    DWORD PTR [esp+0x24],0x0
  fa2f5b:	mov    DWORD PTR [esp+0x20],0x0
  fa2f63:	mov    DWORD PTR [esp+0x1c],0x0
  fa2f6b:	mov    DWORD PTR [esp+0x18],0x0
  fa2f73:	mov    DWORD PTR [esp+0x14],0x0
  fa2f7b:	mov    DWORD PTR [esp+0x10],0x0
  fa2f83:	mov    DWORD PTR [esp+0xc],0x1
  fa2f8b:	call   50a1af  ; ABH.Services.Logic.BattleService::HealCurrentTurn
  fa2f90:	mov    DWORD PTR [esp+0x4],0x0
  fa2f98:	mov    DWORD PTR [esp],0x0
  fa2f9f:	call   109314e  ; DIContainerLogic::GetBattleService
  fa2fa4:	mov    ecx,DWORD PTR [esi]
  fa2fa6:	test   ecx,ecx
  fa2fa8:	je     fa32d9
  fa2fae:	test   eax,eax
  fa2fb0:	je     fa32d9
  fa2fb6:	mov    ecx,DWORD PTR [ecx+0x20]
  fa2fb9:	mov    DWORD PTR [esp+0x8],ecx
  fa2fbd:	mov    DWORD PTR [esp+0x4],edi
  fa2fc1:	mov    DWORD PTR [esp],eax
  fa2fc4:	mov    DWORD PTR [esp+0x20],0x0
  fa2fcc:	mov    DWORD PTR [esp+0x1c],0x0
  fa2fd4:	mov    DWORD PTR [esp+0x18],0x0
  fa2fdc:	mov    DWORD PTR [esp+0x14],0x1
  fa2fe4:	mov    DWORD PTR [esp+0x10],0x0
  fa2fec:	mov    DWORD PTR [esp+0xc],0x0
  fa2ff4:	call   508d21  ; ABH.Services.Logic.BattleService::DealDamageFromCurrentTurn
  fa2ff9:	mov    eax,DWORD PTR [esi]
  fa2ffb:	test   eax,eax
  fa2ffd:	je     fa32d9
  fa3003:	mov    DWORD PTR [esp],eax
  fa3006:	mov    DWORD PTR [esp+0x4],0x0
  fa300e:	mov    esi,ebx
  fa3010:	call   9f18af  ; BattleMgrBase::get_Model
  fa3015:	test   eax,eax
  fa3017:	je     fa32cd
  fa301d:	mov    eax,DWORD PTR [eax+0x20]
  fa3020:	mov    DWORD PTR [esp+0x3c],eax
  fa3024:	mov    eax,DWORD PTR [esp+0x4c]
  fa3028:	mov    eax,DWORD PTR [eax]
  fa302a:	mov    ecx,DWORD PTR [edi]
  fa302c:	movzx  edx,WORD PTR [ecx+0xaa]
  fa3033:	test   edx,edx
  fa3035:	je     fa3046
  fa3037:	mov    edi,DWORD PTR [ecx+0x4c]
  fa303a:	xor    ebx,ebx
  fa303c:	cmp    DWORD PTR [edi+ebx*8],eax
  fa303f:	je     fa3062
  fa3041:	inc    ebx
  fa3042:	cmp    ebx,edx
  fa3044:	jb     fa303c
  fa3046:	mov    DWORD PTR [esp+0x4],eax
  fa304a:	mov    edi,DWORD PTR [esp+0x50]
  fa304e:	mov    DWORD PTR [esp],edi
  fa3051:	mov    DWORD PTR [esp+0x8],0x65
  fa3059:	mov    ebx,esi
  fa305b:	call   1c1964
  fa3060:	jmp    fa3073
  fa3062:	mov    eax,DWORD PTR [edi+ebx*8+0x4]
  fa3066:	lea    eax,[ecx+eax*8+0x3dc]
  fa306d:	mov    ebx,esi
  fa306f:	mov    edi,DWORD PTR [esp+0x50]
  fa3073:	mov    ecx,DWORD PTR [eax+0x4]
  fa3076:	mov    DWORD PTR [esp+0x8],ecx
  fa307a:	mov    ecx,DWORD PTR [esp+0x3c]
  fa307e:	mov    DWORD PTR [esp+0x4],ecx
  fa3082:	mov    DWORD PTR [esp],edi
  fa3085:	call   DWORD PTR [eax]
  fa3087:	mov    edi,DWORD PTR [esp+0x40]
  fa308b:	inc    edi
  fa308c:	mov    esi,DWORD PTR [ebp+0x8]
  fa308f:	mov    eax,DWORD PTR [esi+0x1c]
  fa3092:	test   eax,eax
  fa3094:	jne    fa2d7b
  fa309a:	jmp    fa32d9
  fa309f:	test   eax,eax
  fa30a1:	je     fa32d9
  fa30a7:	xor    edi,edi
  fa30a9:	mov    ecx,DWORD PTR [esp+0x44]
  fa30ad:	mov    ecx,DWORD PTR [ecx]
  fa30af:	mov    DWORD PTR [esp+0x4],ecx
  fa30b3:	mov    DWORD PTR [esp],eax
  fa30b6:	call   4c46f7  ; shared address: System.Collections.Generic.List`1<object>::get_Count | System.Collections.Generic.List`1<string>::get_Count | System.Collections.Generic.List`1<System.Configuration.ConfigurationProperty>::get_Count | +147 other aliases
  fa30bb:	cmp    edi,eax
  fa30bd:	jge    fa3225
  fa30c3:	mov    eax,DWORD PTR [esi+0x1c]
  fa30c6:	test   eax,eax
  fa30c8:	je     fa32d9
  fa30ce:	lea    ecx,[ebx+0x4a0ac]
  fa30d4:	mov    ecx,DWORD PTR [ecx]
  fa30d6:	mov    DWORD PTR [esp+0x8],ecx
  fa30da:	mov    DWORD PTR [esp+0x4],edi
  fa30de:	mov    DWORD PTR [esp+0x50],edi
  fa30e2:	mov    DWORD PTR [esp],eax
  fa30e5:	mov    DWORD PTR [esp+0x5c],ebx
  fa30e9:	call   4c4707  ; shared address: System.Collections.Generic.List`1<object>::get_Item | System.Collections.Generic.List`1<System.Collections.Generic.RBTree+Node>::get_Item | System.Collections.Generic.List`1<System.Net.Cookie>::get_Item | +132 other aliases
  fa30ee:	mov    esi,eax
  fa30f0:	test   esi,esi
  fa30f2:	je     fa32d5
  fa30f8:	mov    eax,DWORD PTR [esp+0x4c]
  fa30fc:	mov    eax,DWORD PTR [eax]
  fa30fe:	mov    ecx,DWORD PTR [esi]
  fa3100:	movzx  edx,WORD PTR [ecx+0xaa]
  fa3107:	test   edx,edx
  fa3109:	je     fa311a
  fa310b:	mov    edi,DWORD PTR [ecx+0x4c]
  fa310e:	xor    ebx,ebx
  fa3110:	cmp    DWORD PTR [edi+ebx*8],eax
  fa3113:	je     fa3136
  fa3115:	inc    ebx
  fa3116:	cmp    ebx,edx
  fa3118:	jb     fa3110
  fa311a:	mov    DWORD PTR [esp+0x4],eax
  fa311e:	mov    DWORD PTR [esp],esi
  fa3121:	mov    DWORD PTR [esp+0x8],0x31
  fa3129:	mov    ebx,DWORD PTR [esp+0x5c]
  fa312d:	call   1c1964
  fa3132:	mov    ecx,eax
  fa3134:	jmp    fa3145
  fa3136:	mov    eax,DWORD PTR [edi+ebx*8+0x4]
  fa313a:	lea    ecx,[ecx+eax*8+0x23c]
  fa3141:	mov    ebx,DWORD PTR [esp+0x5c]
  fa3145:	mov    eax,DWORD PTR [ecx+0x4]
  fa3148:	mov    DWORD PTR [esp+0x4],eax
  fa314c:	mov    DWORD PTR [esp],esi
  fa314f:	call   DWORD PTR [ecx]
  fa3151:	test   eax,eax
  fa3153:	je     fa32d9
  fa3159:	lea    ecx,[ebx+0x4a2a0]
  fa315f:	mov    ecx,DWORD PTR [ecx]
  fa3161:	mov    DWORD PTR [esp+0x4],ecx
  fa3165:	mov    DWORD PTR [esp],eax
  fa3168:	call   61b4a2  ; shared address: System.Collections.Generic.Dictionary`2<object, object>::get_Values | System.Collections.Generic.Dictionary`2<string, UnityEngine.GUIStyle>::get_Values | System.Collections.Generic.Dictionary`2<string, ABH.GameDatas.Battle.BattleEffectGameData>::get_Values | +19 other aliases
  fa316d:	mov    edx,eax
  fa316f:	mov    eax,DWORD PTR [esp+0x38]
  fa3173:	mov    eax,DWORD PTR [eax]
  fa3175:	mov    eax,DWORD PTR [eax+0x50]
  fa3178:	cmp    DWORD PTR [eax+0x18],0x0
  fa317c:	mov    esi,DWORD PTR [ebp+0x8]
  fa317f:	mov    edi,DWORD PTR [esp+0x50]
  fa3183:	jne    fa31ed
  fa3185:	lea    eax,[ebx+0x4c520]
  fa318b:	mov    edi,DWORD PTR [eax]
  fa318d:	lea    eax,[ebx+0x45a08]
  fa3193:	mov    eax,DWORD PTR [eax]
  fa3195:	mov    DWORD PTR [esp],eax
  fa3198:	mov    DWORD PTR [esp+0x48],edx
  fa319c:	call   20bfb2
  fa31a1:	mov    esi,eax
  fa31a3:	mov    DWORD PTR [esp+0xb8],edi
  fa31aa:	mov    edi,DWORD PTR [esp+0x50]
  fa31ae:	lea    eax,[ebx+0x4a4d4]
  fa31b4:	mov    eax,DWORD PTR [eax]
  fa31b6:	mov    DWORD PTR [esp+0xc],eax
  fa31ba:	mov    eax,DWORD PTR [esp+0xb8]
  fa31c1:	mov    DWORD PTR [esp+0x8],eax
  fa31c5:	mov    DWORD PTR [esp],esi
  fa31c8:	mov    DWORD PTR [esp+0x4],0x0
  fa31d0:	call   159e10c  ; shared address: System.Func`2<System.Reflection.MemberInfo, bool>::.ctor | System.Func`2<System.Reflection.ConstructorInfo, bool>::.ctor | System.Func`2<System.Reflection.FieldInfo, bool>::.ctor | +68 other aliases
  fa31d5:	mov    edx,DWORD PTR [esp+0x48]
  fa31d9:	mov    ecx,DWORD PTR [esp+0x38]
  fa31dd:	mov    eax,DWORD PTR [ecx]
  fa31df:	mov    eax,DWORD PTR [eax+0x50]
  fa31e2:	mov    DWORD PTR [eax+0x18],esi
  fa31e5:	mov    esi,DWORD PTR [ebp+0x8]
  fa31e8:	mov    eax,DWORD PTR [ecx]
  fa31ea:	mov    eax,DWORD PTR [eax+0x50]
  fa31ed:	mov    eax,DWORD PTR [eax+0x18]
  fa31f0:	lea    ecx,[ebx+0x4b2e4]
  fa31f6:	mov    ecx,DWORD PTR [ecx]
  fa31f8:	mov    DWORD PTR [esp+0xc],ecx
  fa31fc:	mov    DWORD PTR [esp+0x8],eax
  fa3200:	mov    DWORD PTR [esp+0x4],edx
  fa3204:	mov    DWORD PTR [esp],0x0
  fa320b:	call   9bc953  ; shared address: System.Linq.Enumerable::Any | System.Linq.Enumerable::Any | System.Linq.Enumerable::Any | +13 other aliases
  fa3210:	test   al,al
  fa3212:	jne    fa3232
  fa3214:	inc    edi
  fa3215:	mov    eax,DWORD PTR [esi+0x1c]
  fa3218:	test   eax,eax
  fa321a:	jne    fa30a9
  fa3220:	jmp    fa32d9
  fa3225:	movss  xmm0,DWORD PTR [esi+0x18]
  fa322a:	movss  DWORD PTR [esp+0x50],xmm0
  fa3230:	jmp    fa3273
  fa3232:	mov    DWORD PTR [esp+0x4],0x0
  fa323a:	mov    DWORD PTR [esp],0x0
  fa3241:	call   10659dc  ; DIContainerLogic::GetPacingBalancing
  fa3246:	test   eax,eax
  fa3248:	je     fa32d9
  fa324e:	mov    DWORD PTR [esp],eax
  fa3251:	mov    DWORD PTR [esp+0x4],0x0
  fa3259:	call   78196e  ; PacingBalancing::get_TimeForFocusInituativeAndDOTS
  fa325e:	fstp   DWORD PTR [esp+0x60]
  fa3262:	movss  xmm0,DWORD PTR [esp+0x60]
  fa3268:	movss  DWORD PTR [esp+0x50],xmm0
  fa326e:	movss  DWORD PTR [esi+0x18],xmm0
  fa3273:	mov    edi,esi
  fa3275:	lea    eax,[ebx+0x45664]
  fa327b:	mov    eax,DWORD PTR [eax]
  fa327d:	mov    DWORD PTR [esp],eax
  fa3280:	call   20bfb2
  fa3285:	mov    esi,eax
  fa3287:	movss  xmm0,DWORD PTR [esp+0x50]
  fa328d:	movss  DWORD PTR [esp+0x4],xmm0
  fa3293:	mov    DWORD PTR [esp],esi
  fa3296:	mov    DWORD PTR [esp+0x8],0x0
  fa329e:	call   177a9d1  ; UnityEngine.WaitForSeconds::.ctor
  fa32a3:	mov    DWORD PTR [edi+0x44],esi
  fa32a6:	mov    al,0x1
  fa32a8:	cmp    BYTE PTR [edi+0x48],0x0
  fa32ac:	jne    fa1f31
  fa32b2:	mov    DWORD PTR [edi+0x4c],0x5
  fa32b9:	jmp    fa1f31
  fa32be:	call   f6e364
  fa32c3:	call   f6e364
  fa32c8:	call   f6e364
  fa32cd:	mov    ebx,esi
  fa32cf:	jmp    fa32d9
  fa32d1:	mov    ebx,edi
  fa32d3:	jmp    fa32d9
  fa32d5:	mov    ebx,DWORD PTR [esp+0x5c]
  fa32d9:	call   1fbc48
  fa32de:	call   f6e364
  fa32e3:	test   dx,dx
  fa32e6:	je     fa32f7
  fa32e8:	mov    esi,DWORD PTR [ecx+0x4c]
  fa32eb:	xor    ebx,ebx
  fa32ed:	cmp    DWORD PTR [esi+ebx*8],eax
  fa32f0:	je     fa3317
  fa32f2:	inc    ebx
  fa32f3:	cmp    ebx,edx
  fa32f5:	jb     fa32ed
  fa32f7:	mov    DWORD PTR [esp+0x4],eax
  fa32fb:	mov    esi,DWORD PTR [esp+0x48]
  fa32ff:	mov    DWORD PTR [esp],esi
  fa3302:	mov    DWORD PTR [esp+0x8],0x7f
  fa330a:	mov    ebx,DWORD PTR [esp+0x5c]
  fa330e:	call   1c1964
  fa3313:	mov    edx,esi
  fa3315:	jmp    fa332a
  fa3317:	mov    eax,DWORD PTR [esi+ebx*8+0x4]
  fa331b:	lea    eax,[ecx+eax*8+0x4ac]
  fa3322:	mov    ebx,DWORD PTR [esp+0x5c]
  fa3326:	mov    edx,DWORD PTR [esp+0x48]
  fa332a:	mov    ecx,DWORD PTR [eax+0x4]
  fa332d:	mov    DWORD PTR [esp+0x8],ecx
  fa3331:	mov    DWORD PTR [esp],edx
  fa3334:	mov    DWORD PTR [esp+0x4],0x1
  fa333c:	mov    edi,ebx
  fa333e:	call   DWORD PTR [eax]
  fa3340:	mov    ecx,DWORD PTR [esp+0x4c]
  fa3344:	mov    edx,DWORD PTR [esp+0x50]
  fa3348:	jmp    fa3411
  fa334d:	test   dx,dx
  fa3350:	je     fa3361
  fa3352:	mov    esi,DWORD PTR [ecx+0x4c]
  fa3355:	xor    ebx,ebx
  fa3357:	cmp    DWORD PTR [esi+ebx*8],eax
  fa335a:	je     fa3387
  fa335c:	inc    ebx
  fa335d:	cmp    ebx,edx
  fa335f:	jb     fa3357
  fa3361:	mov    DWORD PTR [esp+0x44],edi
  fa3365:	mov    DWORD PTR [esp+0x4],eax
  fa3369:	mov    esi,DWORD PTR [esp+0x48]
  fa336d:	mov    DWORD PTR [esp],esi
  fa3370:	mov    DWORD PTR [esp+0x8],0x55
  fa3378:	mov    ebx,DWORD PTR [esp+0x5c]
  fa337c:	call   1c1964
  fa3381:	mov    edx,esi
  fa3383:	mov    ecx,eax
  fa3385:	jmp    fa339e
  fa3387:	mov    DWORD PTR [esp+0x44],edi
  fa338b:	mov    eax,DWORD PTR [esi+ebx*8+0x4]
  fa338f:	lea    ecx,[ecx+eax*8+0x35c]
  fa3396:	mov    ebx,DWORD PTR [esp+0x5c]
  fa339a:	mov    edx,DWORD PTR [esp+0x48]
  fa339e:	mov    eax,DWORD PTR [ecx+0x4]
  fa33a1:	mov    DWORD PTR [esp+0x4],eax
  fa33a5:	mov    DWORD PTR [esp],edx
  fa33a8:	mov    edi,ebx
  fa33aa:	call   DWORD PTR [ecx]
  fa33ac:	test   al,al
  fa33ae:	mov    eax,DWORD PTR [ebp+0x8]
  fa33b1:	mov    ecx,DWORD PTR [esp+0x4c]
  fa33b5:	mov    edx,DWORD PTR [esp+0x50]
  fa33b9:	je     fa3411
  fa33bb:	mov    esi,DWORD PTR [eax+0x28]
  fa33be:	test   esi,esi
  fa33c0:	je     fa32d1
  fa33c6:	mov    eax,DWORD PTR [esp+0x44]
  fa33ca:	mov    eax,DWORD PTR [eax]
  fa33cc:	mov    ecx,DWORD PTR [esi]
  fa33ce:	mov    DWORD PTR [esp+0x50],ecx
  fa33d2:	movzx  edx,WORD PTR [ecx+0xaa]
  fa33d9:	test   edx,edx
  fa33db:	je     fa33f4
  fa33dd:	mov    ecx,DWORD PTR [esp+0x50]
  fa33e1:	mov    ecx,DWORD PTR [ecx+0x4c]
  fa33e4:	xor    ebx,ebx
  fa33e6:	cmp    DWORD PTR [ecx+ebx*8],eax
  fa33e9:	je     fa4852
  fa33ef:	inc    ebx
  fa33f0:	cmp    ebx,edx
  fa33f2:	jb     fa33e6
  fa33f4:	mov    DWORD PTR [esp+0x4],eax
  fa33f8:	mov    DWORD PTR [esp],esi
  fa33fb:	mov    DWORD PTR [esp+0x8],0x11
  fa3403:	mov    ebx,edi
  fa3405:	call   1c1964
  fa340a:	mov    ecx,eax
  fa340c:	jmp    fa4863
  fa3411:	mov    DWORD PTR [esp+0x4c],ecx
  fa3415:	mov    eax,DWORD PTR [ecx]
  fa3417:	test   eax,eax
  fa3419:	je     fa32d1
  fa341f:	mov    esi,DWORD PTR [edx]
  fa3421:	mov    DWORD PTR [esp+0x50],edx
  fa3425:	lea    ecx,[edi+0x4a048]
  fa342b:	mov    ecx,DWORD PTR [ecx]
  fa342d:	mov    DWORD PTR [esp+0x4],ecx
  fa3431:	mov    DWORD PTR [esp],eax
  fa3434:	mov    ebx,edi
  fa3436:	call   4c46f7  ; shared address: System.Collections.Generic.List`1<object>::get_Count | System.Collections.Generic.List`1<string>::get_Count | System.Collections.Generic.List`1<System.Configuration.ConfigurationProperty>::get_Count | +147 other aliases
  fa343b:	dec    eax
  fa343c:	cmp    esi,eax
  fa343e:	jge    fa3494
  fa3440:	mov    DWORD PTR [esp+0x4],0x0
  fa3448:	mov    DWORD PTR [esp],0x0
  fa344f:	mov    ebx,edi
  fa3451:	call   109314e  ; DIContainerLogic::GetBattleService
  fa3456:	mov    esi,eax
  fa3458:	mov    eax,DWORD PTR [ebp+0x8]
  fa345b:	mov    eax,DWORD PTR [eax+0x40]
  fa345e:	test   eax,eax
  fa3460:	je     fa32d9
  fa3466:	mov    DWORD PTR [esp],eax
  fa3469:	mov    DWORD PTR [esp+0x4],0x0
  fa3471:	call   9f18af  ; BattleMgrBase::get_Model
  fa3476:	test   esi,esi
  fa3478:	je     fa32d9
  fa347e:	mov    DWORD PTR [esp+0x4],eax
  fa3482:	mov    DWORD PTR [esp],esi
  fa3485:	mov    DWORD PTR [esp+0x8],0x0
  fa348d:	mov    edi,ebx
  fa348f:	call   507d87  ; ABH.Services.Logic.BattleService::UpdateCurrentCombatant
  fa3494:	mov    eax,DWORD PTR [esp+0x50]
  fa3498:	mov    esi,DWORD PTR [eax]
  fa349a:	inc    esi
  fa349b:	mov    DWORD PTR [eax],esi
  fa349d:	mov    eax,DWORD PTR [esp+0x4c]
  fa34a1:	mov    eax,DWORD PTR [eax]
  fa34a3:	test   eax,eax
  fa34a5:	je     fa32d1
  fa34ab:	mov    ebx,edi
  fa34ad:	lea    ecx,[ebx+0x4a048]
  fa34b3:	mov    ecx,DWORD PTR [ecx]
  fa34b5:	mov    DWORD PTR [esp+0x4],ecx
  fa34b9:	mov    DWORD PTR [esp],eax
  fa34bc:	call   4c46f7  ; shared address: System.Collections.Generic.List`1<object>::get_Count | System.Collections.Generic.List`1<string>::get_Count | System.Collections.Generic.List`1<System.Configuration.ConfigurationProperty>::get_Count | +147 other aliases
  fa34c1:	cmp    esi,eax
  fa34c3:	jge    fa3559
  fa34c9:	mov    eax,DWORD PTR [esp+0x4c]
  fa34cd:	mov    eax,DWORD PTR [eax]
  fa34cf:	test   eax,eax
  fa34d1:	mov    esi,DWORD PTR [ebp+0x8]
  fa34d4:	je     fa32d9
  fa34da:	mov    ecx,DWORD PTR [esi+0x24]
  fa34dd:	lea    edx,[ebx+0x4a0ac]
  fa34e3:	mov    edx,DWORD PTR [edx]
  fa34e5:	mov    DWORD PTR [esp+0x8],edx
  fa34e9:	mov    DWORD PTR [esp+0x4],ecx
  fa34ed:	mov    DWORD PTR [esp],eax
  fa34f0:	call   4c4707  ; shared address: System.Collections.Generic.List`1<object>::get_Item | System.Collections.Generic.List`1<System.Collections.Generic.RBTree+Node>::get_Item | System.Collections.Generic.List`1<System.Net.Cookie>::get_Item | +132 other aliases
  fa34f5:	mov    DWORD PTR [esi+0x28],eax
  fa34f8:	mov    eax,DWORD PTR [esi+0x40]
  fa34fb:	test   eax,eax
  fa34fd:	je     fa32d9
  fa3503:	mov    DWORD PTR [esp],eax
  fa3506:	mov    DWORD PTR [esp+0x4],0x0
  fa350e:	mov    DWORD PTR [esp+0x5c],ebx
  fa3512:	call   9f18af  ; BattleMgrBase::get_Model
  fa3517:	test   eax,eax
  fa3519:	je     fa32d5
  fa351f:	mov    edx,DWORD PTR [esi+0x28]
  fa3522:	test   edx,edx
  fa3524:	je     fa32d5
  fa352a:	lea    ecx,[esi+0x24]
  fa352d:	mov    DWORD PTR [esp+0x50],ecx
  fa3531:	cmp    BYTE PTR [eax+0x34],0x0
  fa3535:	mov    eax,DWORD PTR [esp+0x5c]
  fa3539:	lea    edi,[eax+0x45874]
  fa353f:	mov    eax,DWORD PTR [edi]
  fa3541:	mov    ecx,DWORD PTR [edx]
  fa3543:	mov    DWORD PTR [esp+0x48],edx
  fa3547:	movzx  edx,WORD PTR [ecx+0xaa]
  fa354e:	jne    fa32e3
  fa3554:	jmp    fa334d
  fa3559:	mov    edi,DWORD PTR [ebp+0x8]
  fa355c:	mov    esi,DWORD PTR [edi+0x40]
  fa355f:	test   esi,esi
  fa3561:	je     fa32d9
  fa3567:	mov    DWORD PTR [esp],esi
  fa356a:	mov    DWORD PTR [esp+0x4],0x0
  fa3572:	call   9f3ec5  ; BattleMgrBase::get_AutoBattle
  fa3577:	xor    al,0x1
  fa3579:	movzx  eax,al
  fa357c:	mov    DWORD PTR [esp+0x4],eax
  fa3580:	mov    DWORD PTR [esp],esi
  fa3583:	mov    DWORD PTR [esp+0x8],0x0
  fa358b:	call   9f3598  ; BattleMgrBase::set_IsConsumableUsePossible
  fa3590:	mov    eax,DWORD PTR [edi+0x40]
  fa3593:	test   eax,eax
  fa3595:	mov    esi,edi
  fa3597:	je     fa32d9
  fa359d:	mov    DWORD PTR [esp],eax
  fa35a0:	mov    DWORD PTR [esp+0x4],0x0
  fa35a8:	call   12501cb  ; System.Object::GetType
  fa35ad:	lea    ecx,[ebx+0x58cd0]  ; literal "DoNextTurn: Birds Turn!"
  fa35b3:	mov    ecx,DWORD PTR [ecx]
  fa35b5:	mov    DWORD PTR [esp+0x8],ecx
  fa35b9:	mov    DWORD PTR [esp+0x4],eax
  fa35bd:	mov    DWORD PTR [esp+0xc],0x0
  fa35c5:	mov    DWORD PTR [esp],0x0
  fa35cc:	call   1066ae8  ; DebugLog::Log
  fa35d1:	mov    eax,DWORD PTR [esi+0x40]
  fa35d4:	test   eax,eax
  fa35d6:	je     fa32d9
  fa35dc:	mov    eax,DWORD PTR [eax+0x20]
  fa35df:	test   eax,eax
  fa35e1:	je     fa32d9
  fa35e7:	mov    DWORD PTR [esp],eax
  fa35ea:	mov    DWORD PTR [esp+0x4],0x0
  fa35f2:	call   ec17ae  ; ABH.GameDatas.Battle.BattleGameData::get_CurrentCombatant
  fa35f7:	test   eax,eax
  fa35f9:	je     fa36bf
  fa35ff:	mov    eax,DWORD PTR [esi+0x40]
  fa3602:	test   eax,eax
  fa3604:	je     fa32d9
  fa360a:	mov    eax,DWORD PTR [eax+0x20]
  fa360d:	test   eax,eax
  fa360f:	je     fa32d9
  fa3615:	mov    DWORD PTR [esp],eax
  fa3618:	mov    DWORD PTR [esp+0x4],0x0
  fa3620:	call   ec17ae  ; ABH.GameDatas.Battle.BattleGameData::get_CurrentCombatant
  fa3625:	mov    esi,eax
  fa3627:	test   esi,esi
  fa3629:	je     fa32d9
  fa362f:	lea    eax,[ebx+0x45874]
  fa3635:	mov    DWORD PTR [esp+0x5c],ebx
  fa3639:	mov    eax,DWORD PTR [eax]
  fa363b:	mov    ecx,DWORD PTR [esi]
  fa363d:	movzx  edx,WORD PTR [ecx+0xaa]
  fa3644:	test   edx,edx
  fa3646:	je     fa3657
  fa3648:	mov    edi,DWORD PTR [ecx+0x4c]
  fa364b:	xor    ebx,ebx
  fa364d:	cmp    DWORD PTR [edi+ebx*8],eax
  fa3650:	je     fa3673
  fa3652:	inc    ebx
  fa3653:	cmp    ebx,edx
  fa3655:	jb     fa364d
  fa3657:	mov    DWORD PTR [esp+0x4],eax
  fa365b:	mov    DWORD PTR [esp],esi
  fa365e:	mov    DWORD PTR [esp+0x8],0x2f
  fa3666:	mov    ebx,DWORD PTR [esp+0x5c]
  fa366a:	call   1c1964
  fa366f:	mov    ecx,eax
  fa3671:	jmp    fa3682
  fa3673:	mov    eax,DWORD PTR [edi+ebx*8+0x4]
  fa3677:	lea    ecx,[ecx+eax*8+0x22c]
  fa367e:	mov    ebx,DWORD PTR [esp+0x5c]
  fa3682:	mov    eax,DWORD PTR [ecx+0x4]
  fa3685:	mov    DWORD PTR [esp+0x4],eax
  fa3689:	mov    DWORD PTR [esp],esi
  fa368c:	call   DWORD PTR [ecx]
  fa368e:	test   eax,eax
  fa3690:	mov    esi,DWORD PTR [ebp+0x8]
  fa3693:	jne    fa36bf
  fa3695:	mov    eax,DWORD PTR [esi+0x40]
  fa3698:	test   eax,eax
  fa369a:	je     fa32d9
  fa36a0:	mov    DWORD PTR [esp],eax
  fa36a3:	call   f9c3d5  ; BattleMgr::AutoBattleDoRage
  fa36a8:	test   al,al
  fa36aa:	je     fa36bf
  fa36ac:	mov    eax,DWORD PTR [esi+0x40]
  fa36af:	test   eax,eax
  fa36b1:	je     fa32d9
  fa36b7:	mov    DWORD PTR [esp],eax
  fa36ba:	call   f9bb07  ; BattleMgr::AutoBattleSelectRageSkillWithFallback
  fa36bf:	mov    eax,DWORD PTR [esi+0x40]
  fa36c2:	test   eax,eax
  fa36c4:	je     fa32d9
  fa36ca:	mov    DWORD PTR [esp],eax
  fa36cd:	mov    DWORD PTR [esp+0x8],0x0
  fa36d5:	mov    DWORD PTR [esp+0x4],0x1
  fa36dd:	call   9f1936  ; BattleMgrBase::set_IsPausePossible
  fa36e2:	mov    eax,DWORD PTR [esi+0x40]
  fa36e5:	test   eax,eax
  fa36e7:	je     fa32d9
  fa36ed:	mov    DWORD PTR [esp],eax
  fa36f0:	mov    DWORD PTR [esp+0x4],0x0
  fa36f8:	call   9f18af  ; BattleMgrBase::get_Model
  fa36fd:	test   eax,eax
  fa36ff:	je     fa32d9
  fa3705:	mov    edi,DWORD PTR [eax+0x58]
  fa3708:	lea    esi,[ebx+0x467a0]
  fa370e:	mov    eax,DWORD PTR [esi]
  fa3710:	mov    eax,DWORD PTR [eax+0x50]
  fa3713:	cmp    DWORD PTR [eax+0x24],0x0
  fa3717:	jne    fa3782
  fa3719:	lea    eax,[ebx+0x4c52c]
  fa371f:	mov    eax,DWORD PTR [eax]
  fa3721:	mov    DWORD PTR [esp+0x50],eax
  fa3725:	lea    eax,[ebx+0x4588c]
  fa372b:	mov    eax,DWORD PTR [eax]
  fa372d:	mov    DWORD PTR [esp],eax
  fa3730:	call   20bfb2
  fa3735:	mov    DWORD PTR [esp+0x40],esi
  fa3739:	mov    esi,eax
  fa373b:	mov    eax,DWORD PTR [esp+0x50]
  fa373f:	mov    DWORD PTR [esp+0xa0],eax
  fa3746:	lea    eax,[ebx+0x4a054]
  fa374c:	mov    eax,DWORD PTR [eax]
  fa374e:	mov    DWORD PTR [esp+0xc],eax
  fa3752:	mov    eax,DWORD PTR [esp+0xa0]
  fa3759:	mov    DWORD PTR [esp+0x8],eax
  fa375d:	mov    DWORD PTR [esp],esi
  fa3760:	mov    DWORD PTR [esp+0x4],0x0
  fa3768:	call   159e10c  ; shared address: System.Func`2<System.Reflection.MemberInfo, bool>::.ctor | System.Func`2<System.Reflection.ConstructorInfo, bool>::.ctor | System.Func`2<System.Reflection.FieldInfo, bool>::.ctor | +68 other aliases
  fa376d:	mov    eax,DWORD PTR [esp+0x40]
  fa3771:	mov    eax,DWORD PTR [eax]
  fa3773:	mov    eax,DWORD PTR [eax+0x50]
  fa3776:	mov    DWORD PTR [eax+0x24],esi
  fa3779:	mov    esi,DWORD PTR [esp+0x40]
  fa377d:	mov    eax,DWORD PTR [esi]
  fa377f:	mov    eax,DWORD PTR [eax+0x50]
  fa3782:	mov    eax,DWORD PTR [eax+0x24]
  fa3785:	lea    ecx,[ebx+0x4a058]
  fa378b:	mov    DWORD PTR [esp+0x3c],ecx
  fa378f:	mov    ecx,DWORD PTR [ecx]
  fa3791:	mov    DWORD PTR [esp+0xc],ecx
  fa3795:	mov    DWORD PTR [esp+0x8],eax
  fa3799:	mov    DWORD PTR [esp+0x4],edi
  fa379d:	mov    DWORD PTR [esp],0x0
  fa37a4:	call   9c0237  ; shared address: System.Linq.Enumerable::Where | System.Linq.Enumerable::Where | System.Linq.Enumerable::Where | +38 other aliases
  fa37a9:	lea    ecx,[ebx+0x4a080]
  fa37af:	mov    DWORD PTR [esp+0x50],ecx
  fa37b3:	mov    ecx,DWORD PTR [ecx]
  fa37b5:	mov    DWORD PTR [esp+0x8],ecx
  fa37b9:	mov    DWORD PTR [esp+0x4],eax
  fa37bd:	mov    DWORD PTR [esp],0x0
  fa37c4:	call   9c7738  ; shared address: System.Linq.Enumerable::ToList | System.Linq.Enumerable::ToList | System.Linq.Enumerable::ToList | +48 other aliases
  fa37c9:	test   eax,eax
  fa37cb:	je     fa32d9
  fa37d1:	lea    edi,[ebx+0x4a048]
  fa37d7:	mov    ecx,DWORD PTR [edi]
  fa37d9:	mov    DWORD PTR [esp+0x4],ecx
  fa37dd:	mov    DWORD PTR [esp],eax
  fa37e0:	call   4c46f7  ; shared address: System.Collections.Generic.List`1<object>::get_Count | System.Collections.Generic.List`1<string>::get_Count | System.Collections.Generic.List`1<System.Configuration.ConfigurationProperty>::get_Count | +147 other aliases
  fa37e5:	test   eax,eax
  fa37e7:	jle    fa382b
  fa37e9:	lea    eax,[ebx+0x45894]
  fa37ef:	mov    eax,DWORD PTR [eax]
  fa37f1:	mov    DWORD PTR [esp],eax
  fa37f4:	call   20bfb2
  fa37f9:	mov    esi,eax
  fa37fb:	mov    DWORD PTR [esp],esi
  fa37fe:	mov    DWORD PTR [esp+0x4],0x0
  fa3806:	call   177a908  ; UnityEngine.WaitForEndOfFrame::.ctor
  fa380b:	mov    eax,DWORD PTR [ebp+0x8]
  fa380e:	mov    DWORD PTR [eax+0x44],esi
  fa3811:	mov    ecx,eax
  fa3813:	mov    al,0x1
  fa3815:	cmp    BYTE PTR [ecx+0x48],0x0
  fa3819:	jne    fa1f31
  fa381f:	mov    DWORD PTR [ecx+0x4c],0x8
  fa3826:	jmp    fa1f31
  fa382b:	mov    DWORD PTR [esp+0x44],edi
  fa382f:	mov    DWORD PTR [esp+0x40],esi
  fa3833:	mov    esi,ebx
  fa3835:	mov    eax,DWORD PTR [ebp+0x8]
  fa3838:	lea    eax,[eax+0x40]
  fa383b:	mov    DWORD PTR [esp+0x48],eax
  fa383f:	mov    eax,DWORD PTR [eax]
  fa3841:	test   eax,eax
  fa3843:	je     fa32cd
  fa3849:	mov    DWORD PTR [esp],eax
  fa384c:	mov    DWORD PTR [esp+0x4],0x0
  fa3854:	mov    ebx,esi
  fa3856:	call   9f18af  ; BattleMgrBase::get_Model
  fa385b:	test   eax,eax
  fa385d:	je     fa32cd
  fa3863:	mov    edi,DWORD PTR [eax+0x58]
  fa3866:	mov    eax,DWORD PTR [esp+0x40]
  fa386a:	mov    eax,DWORD PTR [eax]
  fa386c:	mov    eax,DWORD PTR [eax+0x50]
  fa386f:	cmp    DWORD PTR [eax+0x28],0x0
  fa3873:	jne    fa38d8
  fa3875:	mov    ebx,esi
  fa3877:	lea    eax,[ebx+0x4c530]
  fa387d:	mov    esi,DWORD PTR [eax]
  fa387f:	lea    eax,[ebx+0x4588c]
  fa3885:	mov    eax,DWORD PTR [eax]
  fa3887:	mov    DWORD PTR [esp],eax
  fa388a:	call   20bfb2
  fa388f:	mov    DWORD PTR [esp+0x4c],eax
  fa3893:	mov    DWORD PTR [esp+0x98],esi
  fa389a:	lea    ecx,[ebx+0x4a054]
  fa38a0:	mov    ecx,DWORD PTR [ecx]
  fa38a2:	mov    DWORD PTR [esp+0xc],ecx
  fa38a6:	mov    ecx,DWORD PTR [esp+0x98]
  fa38ad:	mov    DWORD PTR [esp+0x8],ecx
  fa38b1:	mov    DWORD PTR [esp],eax
  fa38b4:	mov    DWORD PTR [esp+0x4],0x0
  fa38bc:	mov    esi,ebx
  fa38be:	call   159e10c  ; shared address: System.Func`2<System.Reflection.MemberInfo, bool>::.ctor | System.Func`2<System.Reflection.ConstructorInfo, bool>::.ctor | System.Func`2<System.Reflection.FieldInfo, bool>::.ctor | +68 other aliases
  fa38c3:	mov    ecx,DWORD PTR [esp+0x40]
  fa38c7:	mov    eax,DWORD PTR [ecx]
  fa38c9:	mov    eax,DWORD PTR [eax+0x50]
  fa38cc:	mov    edx,DWORD PTR [esp+0x4c]
  fa38d0:	mov    DWORD PTR [eax+0x28],edx
  fa38d3:	mov    eax,DWORD PTR [ecx]
  fa38d5:	mov    eax,DWORD PTR [eax+0x50]
  fa38d8:	mov    eax,DWORD PTR [eax+0x28]
  fa38db:	mov    ecx,DWORD PTR [esp+0x3c]
  fa38df:	mov    ecx,DWORD PTR [ecx]
  fa38e1:	mov    DWORD PTR [esp+0xc],ecx
  fa38e5:	mov    DWORD PTR [esp+0x8],eax
  fa38e9:	mov    DWORD PTR [esp+0x4],edi
  fa38ed:	mov    DWORD PTR [esp],0x0
  fa38f4:	mov    ebx,esi
  fa38f6:	call   9c0237  ; shared address: System.Linq.Enumerable::Where | System.Linq.Enumerable::Where | System.Linq.Enumerable::Where | +38 other aliases
  fa38fb:	mov    ecx,DWORD PTR [esp+0x50]
  fa38ff:	mov    ecx,DWORD PTR [ecx]
  fa3901:	mov    DWORD PTR [esp+0x8],ecx
  fa3905:	mov    DWORD PTR [esp+0x4],eax
  fa3909:	mov    DWORD PTR [esp],0x0
  fa3910:	mov    ebx,esi
  fa3912:	call   9c7738  ; shared address: System.Linq.Enumerable::ToList | System.Linq.Enumerable::ToList | System.Linq.Enumerable::ToList | +48 other aliases
  fa3917:	mov    ecx,DWORD PTR [ebp+0x8]
  fa391a:	test   ecx,ecx
  fa391c:	je     fa32cd
  fa3922:	mov    DWORD PTR [ecx+0x2c],eax
  fa3925:	test   eax,eax
  fa3927:	mov    ebx,esi
  fa3929:	mov    esi,DWORD PTR [esp+0x48]
  fa392d:	je     fa32d9
  fa3933:	xor    edi,edi
  fa3935:	mov    DWORD PTR [esp+0x50],edi
  fa3939:	mov    ecx,DWORD PTR [esp+0x44]
  fa393d:	mov    ecx,DWORD PTR [ecx]
  fa393f:	mov    DWORD PTR [esp+0x4],ecx
  fa3943:	mov    DWORD PTR [esp],eax
  fa3946:	call   4c46f7  ; shared address: System.Collections.Generic.List`1<object>::get_Count | System.Collections.Generic.List`1<string>::get_Count | System.Collections.Generic.List`1<System.Configuration.ConfigurationProperty>::get_Count | +147 other aliases
  fa394b:	cmp    edi,eax
  fa394d:	jge    fa3a12
  fa3953:	mov    DWORD PTR [esp+0x4],0x0
  fa395b:	mov    DWORD PTR [esp],0x0
  fa3962:	call   109314e  ; DIContainerLogic::GetBattleService
  fa3967:	mov    DWORD PTR [esp+0x4c],eax
  fa396b:	mov    eax,DWORD PTR [esi]
  fa396d:	test   eax,eax
  fa396f:	je     fa32d9
  fa3975:	mov    DWORD PTR [esp],eax
  fa3978:	mov    DWORD PTR [esp+0x4],0x0
  fa3980:	mov    edi,ebx
  fa3982:	call   9f18af  ; BattleMgrBase::get_Model
  fa3987:	test   eax,eax
  fa3989:	mov    ecx,DWORD PTR [ebp+0x8]
  fa398c:	je     fa32d1
  fa3992:	mov    ecx,DWORD PTR [ecx+0x2c]
  fa3995:	test   ecx,ecx
  fa3997:	je     fa32d1
  fa399d:	mov    esi,DWORD PTR [eax+0x20]
  fa39a0:	mov    ebx,edi
  fa39a2:	lea    eax,[ebx+0x4a0ac]
  fa39a8:	mov    eax,DWORD PTR [eax]
  fa39aa:	mov    DWORD PTR [esp+0x8],eax
  fa39ae:	mov    edi,DWORD PTR [esp+0x50]
  fa39b2:	mov    DWORD PTR [esp+0x4],edi
  fa39b6:	mov    DWORD PTR [esp],ecx
  fa39b9:	call   4c4707  ; shared address: System.Collections.Generic.List`1<object>::get_Item | System.Collections.Generic.List`1<System.Collections.Generic.RBTree+Node>::get_Item | System.Collections.Generic.List`1<System.Net.Cookie>::get_Item | +132 other aliases
  fa39be:	mov    ecx,DWORD PTR [esp+0x4c]
  fa39c2:	test   ecx,ecx
  fa39c4:	je     fa4de5
  fa39ca:	cvtsi2ss xmm0,esi
  fa39ce:	mov    DWORD PTR [esp+0xc],eax
  fa39d2:	movss  DWORD PTR [esp+0x4],xmm0
  fa39d8:	mov    DWORD PTR [esp],ecx
  fa39db:	mov    DWORD PTR [esp+0x14],0x0
  fa39e3:	mov    DWORD PTR [esp+0x10],0x0
  fa39eb:	mov    DWORD PTR [esp+0x8],0x21
  fa39f3:	call   508843  ; ABH.Services.Logic.BattleService::ApplyEffectsOnTriggerType
  fa39f8:	fstp   st(0)
  fa39fa:	inc    edi
  fa39fb:	mov    esi,DWORD PTR [ebp+0x8]
  fa39fe:	mov    eax,DWORD PTR [esi+0x2c]
  fa3a01:	test   eax,eax
  fa3a03:	mov    esi,DWORD PTR [esp+0x48]
  fa3a07:	jne    fa3935
  fa3a0d:	jmp    fa32d9
  fa3a12:	mov    eax,DWORD PTR [esi]
  fa3a14:	test   eax,eax
  fa3a16:	je     fa4de5
  fa3a1c:	mov    DWORD PTR [esp],eax
  fa3a1f:	mov    DWORD PTR [esp+0x8],0x0
  fa3a27:	mov    DWORD PTR [esp+0x4],0x0
  fa3a2f:	mov    DWORD PTR [esp+0x5c],ebx
  fa3a33:	call   9f3598  ; BattleMgrBase::set_IsConsumableUsePossible
  fa3a38:	mov    eax,DWORD PTR [esi]
  fa3a3a:	test   eax,eax
  fa3a3c:	je     fa4de5
  fa3a42:	cmp    BYTE PTR [eax+0x89],0x0
  fa3a49:	je     fa3a6d
  fa3a4b:	mov    DWORD PTR [esp],eax
  fa3a4e:	mov    DWORD PTR [esp+0x4],0x0
  fa3a56:	call   9f18af  ; BattleMgrBase::get_Model
  fa3a5b:	test   eax,eax
  fa3a5d:	je     fa4de5
  fa3a63:	cmp    BYTE PTR [eax+0x34],0x0
  fa3a67:	je     fa4591
  fa3a6d:	mov    eax,DWORD PTR [esi]
  fa3a6f:	test   eax,eax
  fa3a71:	je     fa4de5
  fa3a77:	mov    DWORD PTR [esp],eax
  fa3a7a:	mov    DWORD PTR [esp+0x4],0x0
  fa3a82:	call   9f18af  ; BattleMgrBase::get_Model
  fa3a87:	test   eax,eax
  fa3a89:	je     fa4de5
  fa3a8f:	mov    BYTE PTR [eax+0x34],0x0
  fa3a93:	mov    eax,DWORD PTR [esi]
  fa3a95:	test   eax,eax
  fa3a97:	je     fa4de5
  fa3a9d:	mov    DWORD PTR [esp],eax
  fa3aa0:	mov    DWORD PTR [esp+0x4],0x0
  fa3aa8:	call   12501cb  ; System.Object::GetType
  fa3aad:	lea    ecx,[ebx+0x58cd8]  ; literal "DoNextTurn: Pigs Turn started"
  fa3ab3:	mov    ecx,DWORD PTR [ecx]
  fa3ab5:	mov    DWORD PTR [esp+0x8],ecx
  fa3ab9:	mov    DWORD PTR [esp+0x4],eax
  fa3abd:	mov    DWORD PTR [esp+0xc],0x0
  fa3ac5:	mov    DWORD PTR [esp],0x0
  fa3acc:	call   1066ae8  ; DebugLog::Log
  fa3ad1:	mov    eax,DWORD PTR [esi]
  fa3ad3:	test   eax,eax
  fa3ad5:	je     fa4de5
  fa3adb:	mov    DWORD PTR [esp],eax
  fa3ade:	mov    DWORD PTR [esp+0x4],0x0
  fa3ae6:	call   9f18af  ; BattleMgrBase::get_Model
  fa3aeb:	test   eax,eax
  fa3aed:	je     fa4de5
  fa3af3:	mov    DWORD PTR [esp],eax
  fa3af6:	mov    DWORD PTR [esp+0x4],0x0
  fa3afe:	call   eb49ac  ; ABH.GameDatas.Battle.BattleGameData::get_IsPvP
  fa3b03:	test   al,al
  fa3b05:	je     fa3c4d
  fa3b0b:	mov    esi,DWORD PTR [esi]
  fa3b0d:	test   esi,esi
  fa3b0f:	je     fa4de5
  fa3b15:	mov    DWORD PTR [esp],esi
  fa3b18:	mov    DWORD PTR [esp+0x4],0x0
  fa3b20:	call   9f18af  ; BattleMgrBase::get_Model
  fa3b25:	test   eax,eax
  fa3b27:	je     fa4de5
  fa3b2d:	mov    eax,DWORD PTR [eax+0x68]
  fa3b30:	test   eax,eax
  fa3b32:	je     fa4de5
  fa3b38:	lea    ecx,[ebx+0x4a04c]
  fa3b3e:	mov    ecx,DWORD PTR [ecx]
  fa3b40:	mov    DWORD PTR [esp+0x8],ecx
  fa3b44:	mov    DWORD PTR [esp],eax
  fa3b47:	mov    DWORD PTR [esp+0x4],0x1
  fa3b4f:	call   1242740  ; shared address: System.Collections.Generic.Dictionary`2<ABH.Shared.Generic.Faction, unresolved-type@0x1e67f90(kind=0x15,data=0x1f272e4)>::get_Item | System.Collections.Generic.Dictionary`2<ABH.Shared.Generic.Faction, string>::get_Item | System.Collections.Generic.Dictionary`2<ABH.Shared.Generic.Faction, unresolved-type@0x1e62fa0(kind=0x15,data=0x1f1e554)>::get_Item | +1 other aliases
  fa3b54:	lea    edi,[ebx+0x467a0]
  fa3b5a:	mov    ecx,DWORD PTR [edi]
  fa3b5c:	mov    ecx,DWORD PTR [ecx+0x50]
  fa3b5f:	cmp    DWORD PTR [ecx+0x30],0x0
  fa3b63:	jne    fa3bd0
  fa3b65:	lea    ecx,[ebx+0x4c538]
  fa3b6b:	mov    ecx,DWORD PTR [ecx]
  fa3b6d:	mov    DWORD PTR [esp+0x4c],ecx
  fa3b71:	lea    ecx,[ebx+0x4588c]
  fa3b77:	mov    ecx,DWORD PTR [ecx]
  fa3b79:	mov    DWORD PTR [esp],ecx
  fa3b7c:	mov    DWORD PTR [esp+0x50],eax
  fa3b80:	call   20bfb2
  fa3b85:	mov    DWORD PTR [esp+0x48],eax
  fa3b89:	mov    ecx,DWORD PTR [esp+0x4c]
  fa3b8d:	mov    DWORD PTR [esp+0x88],ecx
  fa3b94:	lea    ecx,[ebx+0x4a054]
  fa3b9a:	mov    ecx,DWORD PTR [ecx]
  fa3b9c:	mov    DWORD PTR [esp+0xc],ecx
  fa3ba0:	mov    ecx,DWORD PTR [esp+0x88]
  fa3ba7:	mov    DWORD PTR [esp+0x8],ecx
  fa3bab:	mov    DWORD PTR [esp],eax
  fa3bae:	mov    DWORD PTR [esp+0x4],0x0
  fa3bb6:	call   159e10c  ; shared address: System.Func`2<System.Reflection.MemberInfo, bool>::.ctor | System.Func`2<System.Reflection.ConstructorInfo, bool>::.ctor | System.Func`2<System.Reflection.FieldInfo, bool>::.ctor | +68 other aliases
  fa3bbb:	mov    eax,DWORD PTR [esp+0x50]
  fa3bbf:	mov    ecx,DWORD PTR [edi]
  fa3bc1:	mov    ecx,DWORD PTR [ecx+0x50]
  fa3bc4:	mov    edx,DWORD PTR [esp+0x48]
  fa3bc8:	mov    DWORD PTR [ecx+0x30],edx
  fa3bcb:	mov    ecx,DWORD PTR [edi]
  fa3bcd:	mov    ecx,DWORD PTR [ecx+0x50]
  fa3bd0:	mov    edx,DWORD PTR [ecx+0x30]
  fa3bd3:	lea    ecx,[ebx+0x4a058]
  fa3bd9:	mov    ecx,DWORD PTR [ecx]
  fa3bdb:	mov    DWORD PTR [esp+0xc],ecx
  fa3bdf:	mov    DWORD PTR [esp+0x8],edx
  fa3be3:	mov    DWORD PTR [esp+0x4],eax
  fa3be7:	mov    DWORD PTR [esp],0x0
  fa3bee:	call   9c0237  ; shared address: System.Linq.Enumerable::Where | System.Linq.Enumerable::Where | System.Linq.Enumerable::Where | +38 other aliases
  fa3bf3:	lea    ecx,[ebx+0x4a080]
  fa3bf9:	mov    ecx,DWORD PTR [ecx]
  fa3bfb:	mov    DWORD PTR [esp+0x8],ecx
  fa3bff:	mov    DWORD PTR [esp+0x4],eax
  fa3c03:	mov    DWORD PTR [esp],0x0
  fa3c0a:	call   9c7738  ; shared address: System.Linq.Enumerable::ToList | System.Linq.Enumerable::ToList | System.Linq.Enumerable::ToList | +48 other aliases
  fa3c0f:	mov    DWORD PTR [esp+0x4],eax
  fa3c13:	mov    DWORD PTR [esp],esi
  fa3c16:	call   f9cc5a  ; BattleMgr::DoKnockedOutOnesTurnForFaction
  fa3c1b:	mov    DWORD PTR [esp+0x4],eax
  fa3c1f:	mov    DWORD PTR [esp],esi
  fa3c22:	mov    DWORD PTR [esp+0x8],0x0
  fa3c2a:	call   139db95  ; UnityEngine.MonoBehaviour::StartCoroutine
  fa3c2f:	mov    ecx,DWORD PTR [ebp+0x8]
  fa3c32:	mov    DWORD PTR [ecx+0x44],eax
  fa3c35:	mov    al,0x1
  fa3c37:	cmp    BYTE PTR [ecx+0x48],0x0
  fa3c3b:	jne    fa1f31
  fa3c41:	mov    DWORD PTR [ecx+0x4c],0xc
  fa3c48:	jmp    fa1f31
  fa3c4d:	mov    esi,DWORD PTR [ebp+0x8]
  fa3c50:	mov    eax,DWORD PTR [esi+0x40]
  fa3c53:	test   eax,eax
  fa3c55:	je     fa4de5
  fa3c5b:	mov    DWORD PTR [esp],eax
  fa3c5e:	call   f9c5b8  ; BattleMgr::LogCharactersByInitiative
  fa3c63:	mov    DWORD PTR [esp+0x4],0x0
  fa3c6b:	mov    DWORD PTR [esp],0x0
  fa3c72:	call   1093343  ; DIContainerLogic::GetPvpObjectivesService
  fa3c77:	test   eax,eax
  fa3c79:	je     fa4de5
  fa3c7f:	mov    DWORD PTR [esp],eax
  fa3c82:	mov    DWORD PTR [esp+0x4],0x0
  fa3c8a:	call   80b3cb  ; PvPObjectivesService::RoundOver
  fa3c8f:	mov    eax,DWORD PTR [esi+0x40]
  fa3c92:	test   eax,eax
  fa3c94:	je     fa4de5
  fa3c9a:	mov    eax,DWORD PTR [eax+0x28]
  fa3c9d:	test   eax,eax
  fa3c9f:	je     fa4de5
  fa3ca5:	mov    DWORD PTR [esp],eax
  fa3ca8:	mov    DWORD PTR [esp+0xc],0x0
  fa3cb0:	mov    DWORD PTR [esp+0x8],0x1
  fa3cb8:	mov    DWORD PTR [esp+0x4],0x0
  fa3cc0:	call   a4ba0c  ; BattleUIStateMgr::ShowTurnIndicator
  fa3cc5:	mov    eax,DWORD PTR [esi+0x40]
  fa3cc8:	test   eax,eax
  fa3cca:	je     fa4de5
  fa3cd0:	mov    DWORD PTR [esp],eax
  fa3cd3:	mov    DWORD PTR [esp+0x4],0x0
  fa3cdb:	call   9f18af  ; BattleMgrBase::get_Model
  fa3ce0:	test   eax,eax
  fa3ce2:	je     fa4de5
  fa3ce8:	mov    DWORD PTR [esp],eax
  fa3ceb:	mov    DWORD PTR [esp+0x4],0x0
  fa3cf3:	call   eb49ac  ; ABH.GameDatas.Battle.BattleGameData::get_IsPvP
  fa3cf8:	test   al,al
  fa3cfa:	je     fa3db4
  fa3d00:	lea    eax,[ebx+0x4584c]
  fa3d06:	mov    eax,DWORD PTR [eax]
  fa3d08:	test   BYTE PTR [eax+0xb2],0x1
  fa3d0f:	je     fa3d1f
  fa3d11:	cmp    DWORD PTR [eax+0x60],0x0
  fa3d15:	jne    fa3d1f
  fa3d17:	mov    DWORD PTR [esp],eax
  fa3d1a:	call   1db0b8
  fa3d1f:	mov    DWORD PTR [esp+0x4],0x0
  fa3d27:	mov    DWORD PTR [esp],0x0
  fa3d2e:	call   106970e  ; DIContainerInfrastructure::GetCurrentPlayer
  fa3d33:	test   eax,eax
  fa3d35:	je     fa4de5
  fa3d3b:	lea    ecx,[ebx+0x4a210]
  fa3d41:	mov    ecx,DWORD PTR [ecx]
  fa3d43:	mov    DWORD PTR [esp+0x4],ecx
  fa3d47:	mov    DWORD PTR [esp],eax
  fa3d4a:	call   1607471  ; shared address: ABH.GameDatas.GameDataBase`2<object, object>::get_Data | ABH.GameDatas.GameDataBase`2<ABH.Shared.BalancingData.BirdBalancingData, ABH.Shared.Models.Character.BirdData>::get_Data | ABH.GameDatas.GameDataBase`2<ABH.Shared.BalancingData.BossBalancingData, ABH.Shared.Models.Character.BossData>::get_Data | +19 other aliases
  fa3d4f:	test   eax,eax
  fa3d51:	je     fa4de5
  fa3d57:	mov    DWORD PTR [esp],eax
  fa3d5a:	mov    DWORD PTR [esp+0x4],0x0
  fa3d62:	call   179d809  ; ABH.Shared.Models.PlayerData::get_PvPTutorialDisplayState
  fa3d67:	cmp    eax,0x1
  fa3d6a:	jne    fa3db4
  fa3d6c:	mov    eax,esi
  fa3d6e:	mov    esi,DWORD PTR [eax+0x40]
  fa3d71:	mov    edi,eax
  fa3d73:	test   esi,esi
  fa3d75:	je     fa4de5
  fa3d7b:	mov    eax,DWORD PTR [esi+0x28]
  fa3d7e:	test   eax,eax
  fa3d80:	je     fa4de5
  fa3d86:	mov    DWORD PTR [esp],eax
  fa3d89:	mov    DWORD PTR [esp+0x8],0x0
  fa3d91:	mov    DWORD PTR [esp+0x4],0x2
  fa3d99:	call   a4da54  ; BattleUIStateMgr::HideAndShowPvPTip
  fa3d9e:	mov    DWORD PTR [esp+0x4],eax
  fa3da2:	mov    DWORD PTR [esp],esi
  fa3da5:	mov    DWORD PTR [esp+0x8],0x0
  fa3dad:	call   139db95  ; UnityEngine.MonoBehaviour::StartCoroutine
  fa3db2:	mov    esi,edi
  fa3db4:	mov    DWORD PTR [esi+0x34],0x0
  fa3dbb:	mov    eax,DWORD PTR [esi+0x40]
  fa3dbe:	test   eax,eax
  fa3dc0:	je     fa4de5
  fa3dc6:	mov    DWORD PTR [esp],eax
  fa3dc9:	mov    DWORD PTR [esp+0x4],0x0
  fa3dd1:	call   9f18af  ; BattleMgrBase::get_Model
  fa3dd6:	test   eax,eax
  fa3dd8:	je     fa4de5
  fa3dde:	mov    edi,DWORD PTR [eax+0x58]
  fa3de1:	lea    eax,[ebx+0x467a0]
  fa3de7:	mov    DWORD PTR [esp+0x40],eax
  fa3deb:	mov    eax,DWORD PTR [eax]
  fa3ded:	mov    eax,DWORD PTR [eax+0x50]
  fa3df0:	cmp    DWORD PTR [eax+0x34],0x0
  fa3df4:	jne    fa3e5a
  fa3df6:	lea    eax,[ebx+0x4c53c]
  fa3dfc:	mov    eax,DWORD PTR [eax]
  fa3dfe:	mov    DWORD PTR [esp+0x50],eax
  fa3e02:	lea    eax,[ebx+0x4588c]
  fa3e08:	mov    eax,DWORD PTR [eax]
  fa3e0a:	mov    DWORD PTR [esp],eax
  fa3e0d:	call   20bfb2
  fa3e12:	mov    esi,eax
  fa3e14:	mov    eax,DWORD PTR [esp+0x50]
  fa3e18:	mov    DWORD PTR [esp+0x80],eax
  fa3e1f:	lea    eax,[ebx+0x4a054]
  fa3e25:	mov    eax,DWORD PTR [eax]
  fa3e27:	mov    DWORD PTR [esp+0xc],eax
  fa3e2b:	mov    eax,DWORD PTR [esp+0x80]
  fa3e32:	mov    DWORD PTR [esp+0x8],eax
  fa3e36:	mov    DWORD PTR [esp],esi
  fa3e39:	mov    DWORD PTR [esp+0x4],0x0
  fa3e41:	call   159e10c  ; shared address: System.Func`2<System.Reflection.MemberInfo, bool>::.ctor | System.Func`2<System.Reflection.ConstructorInfo, bool>::.ctor | System.Func`2<System.Reflection.FieldInfo, bool>::.ctor | +68 other aliases
  fa3e46:	mov    ecx,DWORD PTR [esp+0x40]
  fa3e4a:	mov    eax,DWORD PTR [ecx]
  fa3e4c:	mov    eax,DWORD PTR [eax+0x50]
  fa3e4f:	mov    DWORD PTR [eax+0x34],esi
  fa3e52:	mov    esi,DWORD PTR [ebp+0x8]
  fa3e55:	mov    eax,DWORD PTR [ecx]
  fa3e57:	mov    eax,DWORD PTR [eax+0x50]
  fa3e5a:	mov    eax,DWORD PTR [eax+0x34]
  fa3e5d:	lea    ecx,[ebx+0x4a058]
  fa3e63:	mov    DWORD PTR [esp+0x3c],ecx
  fa3e67:	mov    ecx,DWORD PTR [ecx]
  fa3e69:	mov    DWORD PTR [esp+0xc],ecx
  fa3e6d:	mov    DWORD PTR [esp+0x8],eax
  fa3e71:	mov    DWORD PTR [esp+0x4],edi
  fa3e75:	mov    DWORD PTR [esp],0x0
  fa3e7c:	call   9c0237  ; shared address: System.Linq.Enumerable::Where | System.Linq.Enumerable::Where | System.Linq.Enumerable::Where | +38 other aliases
  fa3e81:	lea    ecx,[ebx+0x4a080]
  fa3e87:	mov    ecx,DWORD PTR [ecx]
  fa3e89:	mov    DWORD PTR [esp+0x8],ecx
  fa3e8d:	mov    DWORD PTR [esp+0x4],eax
  fa3e91:	mov    DWORD PTR [esp],0x0
  fa3e98:	call   9c7738  ; shared address: System.Linq.Enumerable::ToList | System.Linq.Enumerable::ToList | System.Linq.Enumerable::ToList | +48 other aliases
  fa3e9d:	mov    DWORD PTR [esi+0x38],eax
  fa3ea0:	test   eax,eax
  fa3ea2:	mov    DWORD PTR [esp+0x5c],ebx
  fa3ea6:	je     fa4de5
  fa3eac:	xor    edi,edi
  fa3eae:	lea    ecx,[ebx+0x4a048]
  fa3eb4:	mov    DWORD PTR [esp+0x44],ecx
  fa3eb8:	mov    ecx,DWORD PTR [esp+0x44]
  fa3ebc:	mov    ecx,DWORD PTR [ecx]
  fa3ebe:	mov    DWORD PTR [esp+0x4],ecx
  fa3ec2:	mov    DWORD PTR [esp],eax
  fa3ec5:	call   4c46f7  ; shared address: System.Collections.Generic.List`1<object>::get_Count | System.Collections.Generic.List`1<string>::get_Count | System.Collections.Generic.List`1<System.Configuration.ConfigurationProperty>::get_Count | +147 other aliases
  fa3eca:	cmp    edi,eax
  fa3ecc:	jge    fa4107
  fa3ed2:	mov    eax,DWORD PTR [esi+0x38]
  fa3ed5:	test   eax,eax
  fa3ed7:	je     fa4de5
  fa3edd:	lea    ecx,[ebx+0x4a0ac]
  fa3ee3:	mov    ecx,DWORD PTR [ecx]
  fa3ee5:	mov    DWORD PTR [esp+0x8],ecx
  fa3ee9:	mov    DWORD PTR [esp+0x4],edi
  fa3eed:	mov    DWORD PTR [esp+0x4c],edi
  fa3ef1:	mov    DWORD PTR [esp],eax
  fa3ef4:	call   4c4707  ; shared address: System.Collections.Generic.List`1<object>::get_Item | System.Collections.Generic.List`1<System.Collections.Generic.RBTree+Node>::get_Item | System.Collections.Generic.List`1<System.Net.Cookie>::get_Item | +132 other aliases
  fa3ef9:	mov    DWORD PTR [esp+0x50],eax
  fa3efd:	mov    DWORD PTR [esp+0x4],0x0
  fa3f05:	mov    DWORD PTR [esp],0x0
  fa3f0c:	call   109314e  ; DIContainerLogic::GetBattleService
  fa3f11:	mov    edi,eax
  fa3f13:	mov    eax,DWORD PTR [esi+0x40]
  fa3f16:	test   eax,eax
  fa3f18:	je     fa4de5
  fa3f1e:	mov    DWORD PTR [esp],eax
  fa3f21:	mov    DWORD PTR [esp+0x4],0x0
  fa3f29:	mov    esi,ebx
  fa3f2b:	call   9f18af  ; BattleMgrBase::get_Model
  fa3f30:	test   eax,eax
  fa3f32:	je     fa4de3
  fa3f38:	test   edi,edi
  fa3f3a:	je     fa4de3
  fa3f40:	cvtsi2ss xmm0,DWORD PTR [eax+0x20]
  fa3f45:	mov    eax,DWORD PTR [esp+0x50]
  fa3f49:	mov    DWORD PTR [esp+0xc],eax
  fa3f4d:	movss  DWORD PTR [esp+0x4],xmm0
  fa3f53:	mov    DWORD PTR [esp],edi
  fa3f56:	mov    DWORD PTR [esp+0x14],0x0
  fa3f5e:	mov    DWORD PTR [esp+0x10],0x0
  fa3f66:	mov    DWORD PTR [esp+0x8],0x4
  fa3f6e:	mov    ebx,esi
  fa3f70:	call   508843  ; ABH.Services.Logic.BattleService::ApplyEffectsOnTriggerType
  fa3f75:	fstp   st(0)
  fa3f77:	mov    DWORD PTR [esp+0x4],0x0
  fa3f7f:	mov    DWORD PTR [esp],0x0
  fa3f86:	call   109314e  ; DIContainerLogic::GetBattleService
  fa3f8b:	mov    esi,DWORD PTR [ebp+0x8]
  fa3f8e:	mov    ecx,DWORD PTR [esi+0x40]
  fa3f91:	test   ecx,ecx
  fa3f93:	je     fa4de5
  fa3f99:	test   eax,eax
  fa3f9b:	je     fa4de5
  fa3fa1:	mov    ecx,DWORD PTR [ecx+0x20]
  fa3fa4:	mov    DWORD PTR [esp+0x8],ecx
  fa3fa8:	mov    edi,DWORD PTR [esp+0x50]
  fa3fac:	mov    DWORD PTR [esp+0x4],edi
  fa3fb0:	mov    DWORD PTR [esp],eax
  fa3fb3:	mov    DWORD PTR [esp+0x24],0x0
  fa3fbb:	mov    DWORD PTR [esp+0x20],0x0
  fa3fc3:	mov    DWORD PTR [esp+0x1c],0x0
  fa3fcb:	mov    DWORD PTR [esp+0x18],0x0
  fa3fd3:	mov    DWORD PTR [esp+0x14],0x0
  fa3fdb:	mov    DWORD PTR [esp+0x10],0x0
  fa3fe3:	mov    DWORD PTR [esp+0xc],0x1
  fa3feb:	call   50a1af  ; ABH.Services.Logic.BattleService::HealCurrentTurn
  fa3ff0:	mov    DWORD PTR [esp+0x4],0x0
  fa3ff8:	mov    DWORD PTR [esp],0x0
  fa3fff:	call   109314e  ; DIContainerLogic::GetBattleService
  fa4004:	mov    ecx,DWORD PTR [esi+0x40]
  fa4007:	test   ecx,ecx
  fa4009:	je     fa4de5
  fa400f:	test   eax,eax
  fa4011:	je     fa4de5
  fa4017:	mov    ecx,DWORD PTR [ecx+0x20]
  fa401a:	mov    DWORD PTR [esp+0x8],ecx
  fa401e:	mov    DWORD PTR [esp+0x4],edi
  fa4022:	mov    DWORD PTR [esp],eax
  fa4025:	mov    DWORD PTR [esp+0x20],0x0
  fa402d:	mov    DWORD PTR [esp+0x1c],0x0
  fa4035:	mov    DWORD PTR [esp+0x18],0x0
  fa403d:	mov    DWORD PTR [esp+0x14],0x1
  fa4045:	mov    DWORD PTR [esp+0x10],0x0
  fa404d:	mov    DWORD PTR [esp+0xc],0x0
  fa4055:	call   508d21  ; ABH.Services.Logic.BattleService::DealDamageFromCurrentTurn
  fa405a:	mov    eax,DWORD PTR [esi+0x40]
  fa405d:	test   eax,eax
  fa405f:	je     fa4de5
  fa4065:	mov    DWORD PTR [esp],eax
  fa4068:	mov    DWORD PTR [esp+0x4],0x0
  fa4070:	call   9f18af  ; BattleMgrBase::get_Model
  fa4075:	test   eax,eax
  fa4077:	je     fa4de5
  fa407d:	test   edi,edi
  fa407f:	je     fa4de5
  fa4085:	mov    eax,DWORD PTR [eax+0x20]
  fa4088:	mov    DWORD PTR [esp+0x48],eax
  fa408c:	lea    eax,[ebx+0x45874]
  fa4092:	mov    eax,DWORD PTR [eax]
  fa4094:	mov    ecx,DWORD PTR [edi]
  fa4096:	mov    esi,edi
  fa4098:	movzx  edx,WORD PTR [ecx+0xaa]
  fa409f:	test   edx,edx
  fa40a1:	je     fa40b2
  fa40a3:	mov    edi,DWORD PTR [ecx+0x4c]
  fa40a6:	xor    ebx,ebx
  fa40a8:	cmp    DWORD PTR [edi+ebx*8],eax
  fa40ab:	je     fa40cc
  fa40ad:	inc    ebx
  fa40ae:	cmp    ebx,edx
  fa40b0:	jb     fa40a8
  fa40b2:	mov    DWORD PTR [esp+0x4],eax
  fa40b6:	mov    DWORD PTR [esp],esi
  fa40b9:	mov    DWORD PTR [esp+0x8],0x65
  fa40c1:	mov    ebx,DWORD PTR [esp+0x5c]
  fa40c5:	call   1c1964
  fa40ca:	jmp    fa40db
  fa40cc:	mov    eax,DWORD PTR [edi+ebx*8+0x4]
  fa40d0:	lea    eax,[ecx+eax*8+0x3dc]
  fa40d7:	mov    ebx,DWORD PTR [esp+0x5c]
  fa40db:	mov    ecx,DWORD PTR [eax+0x4]
  fa40de:	mov    DWORD PTR [esp+0x8],ecx
  fa40e2:	mov    ecx,DWORD PTR [esp+0x48]
  fa40e6:	mov    DWORD PTR [esp+0x4],ecx
  fa40ea:	mov    DWORD PTR [esp],esi
  fa40ed:	call   DWORD PTR [eax]
  fa40ef:	mov    edi,DWORD PTR [esp+0x4c]
  fa40f3:	inc    edi
  fa40f4:	mov    esi,DWORD PTR [ebp+0x8]
  fa40f7:	mov    eax,DWORD PTR [esi+0x38]
  fa40fa:	test   eax,eax
  fa40fc:	jne    fa3eb8
  fa4102:	jmp    fa4de5
  fa4107:	mov    eax,DWORD PTR [esi+0x40]
  fa410a:	test   eax,eax
  fa410c:	je     fa4de5
  fa4112:	mov    DWORD PTR [esp],eax
  fa4115:	mov    DWORD PTR [esp+0x4],0x0
  fa411d:	mov    esi,ebx
  fa411f:	call   9f18af  ; BattleMgrBase::get_Model
  fa4124:	test   eax,eax
  fa4126:	je     fa4de3
  fa412c:	mov    edi,DWORD PTR [eax+0x58]
  fa412f:	mov    eax,DWORD PTR [esp+0x40]
  fa4133:	mov    eax,DWORD PTR [eax]
  fa4135:	mov    eax,DWORD PTR [eax+0x50]
  fa4138:	cmp    DWORD PTR [eax+0x38],0x0
  fa413c:	jne    fa419b
  fa413e:	mov    ebx,esi
  fa4140:	lea    eax,[ebx+0x4c540]
  fa4146:	mov    esi,DWORD PTR [eax]
  fa4148:	lea    eax,[ebx+0x4588c]
  fa414e:	mov    eax,DWORD PTR [eax]
  fa4150:	mov    DWORD PTR [esp],eax
  fa4153:	call   20bfb2
  fa4158:	mov    DWORD PTR [esp+0x50],eax
  fa415c:	mov    DWORD PTR [esp+0x78],esi
  fa4160:	lea    ecx,[ebx+0x4a054]
  fa4166:	mov    ecx,DWORD PTR [ecx]
  fa4168:	mov    DWORD PTR [esp+0xc],ecx
  fa416c:	mov    ecx,DWORD PTR [esp+0x78]
  fa4170:	mov    DWORD PTR [esp+0x8],ecx
  fa4174:	mov    DWORD PTR [esp],eax
  fa4177:	mov    DWORD PTR [esp+0x4],0x0
  fa417f:	mov    esi,ebx
  fa4181:	call   159e10c  ; shared address: System.Func`2<System.Reflection.MemberInfo, bool>::.ctor | System.Func`2<System.Reflection.ConstructorInfo, bool>::.ctor | System.Func`2<System.Reflection.FieldInfo, bool>::.ctor | +68 other aliases
  fa4186:	mov    ecx,DWORD PTR [esp+0x40]
  fa418a:	mov    eax,DWORD PTR [ecx]
  fa418c:	mov    eax,DWORD PTR [eax+0x50]
  fa418f:	mov    edx,DWORD PTR [esp+0x50]
  fa4193:	mov    DWORD PTR [eax+0x38],edx
  fa4196:	mov    eax,DWORD PTR [ecx]
  fa4198:	mov    eax,DWORD PTR [eax+0x50]
  fa419b:	mov    eax,DWORD PTR [eax+0x38]
  fa419e:	mov    ecx,DWORD PTR [esp+0x3c]
  fa41a2:	mov    ecx,DWORD PTR [ecx]
  fa41a4:	mov    DWORD PTR [esp+0xc],ecx
  fa41a8:	mov    DWORD PTR [esp+0x8],eax
  fa41ac:	mov    DWORD PTR [esp+0x4],edi
  fa41b0:	mov    DWORD PTR [esp],0x0
  fa41b7:	mov    ebx,esi
  fa41b9:	call   9c0237  ; shared address: System.Linq.Enumerable::Where | System.Linq.Enumerable::Where | System.Linq.Enumerable::Where | +38 other aliases
  fa41be:	mov    esi,eax
  fa41c0:	test   esi,esi
  fa41c2:	je     fa4de5
  fa41c8:	lea    eax,[ebx+0x45944]
  fa41ce:	mov    DWORD PTR [esp+0x5c],ebx
  fa41d2:	mov    eax,DWORD PTR [eax]
  fa41d4:	mov    ecx,DWORD PTR [esi]
  fa41d6:	movzx  edx,WORD PTR [ecx+0xaa]
  fa41dd:	test   edx,edx
  fa41df:	je     fa41f0
  fa41e1:	mov    edi,DWORD PTR [ecx+0x4c]
  fa41e4:	xor    ebx,ebx
  fa41e6:	cmp    DWORD PTR [edi+ebx*8],eax
  fa41e9:	je     fa420c
  fa41eb:	inc    ebx
  fa41ec:	cmp    ebx,edx
  fa41ee:	jb     fa41e6
  fa41f0:	mov    DWORD PTR [esp+0x4],eax
  fa41f4:	mov    DWORD PTR [esp],esi
  fa41f7:	mov    DWORD PTR [esp+0x8],0x0
  fa41ff:	mov    ebx,DWORD PTR [esp+0x5c]
  fa4203:	call   1c1964
  fa4208:	mov    ecx,eax
  fa420a:	jmp    fa421b
  fa420c:	mov    eax,DWORD PTR [edi+ebx*8+0x4]
  fa4210:	lea    ecx,[ecx+eax*8+0xb4]
  fa4217:	mov    ebx,DWORD PTR [esp+0x5c]
  fa421b:	mov    DWORD PTR [esp+0x5c],ebx
  fa421f:	mov    eax,DWORD PTR [ecx+0x4]
  fa4222:	mov    DWORD PTR [esp+0x4],eax
  fa4226:	mov    DWORD PTR [esp],esi
  fa4229:	call   DWORD PTR [ecx]
  fa422b:	mov    esi,eax
  fa422d:	mov    eax,DWORD PTR [ebp+0x8]
  fa4230:	mov    DWORD PTR [eax+0x3c],esi
  fa4233:	test   esi,esi
  fa4235:	je     fa4481
  fa423b:	mov    eax,DWORD PTR [esp+0x5c]
  fa423f:	lea    eax,[eax+0x4319c]
  fa4245:	mov    DWORD PTR [esp+0x50],eax
  fa4249:	mov    eax,DWORD PTR [esp+0x50]
  fa424d:	mov    eax,DWORD PTR [eax]
  fa424f:	mov    ecx,DWORD PTR [esi]
  fa4251:	movzx  edx,WORD PTR [ecx+0xaa]
  fa4258:	test   edx,edx
  fa425a:	je     fa426b
  fa425c:	mov    edi,DWORD PTR [ecx+0x4c]
  fa425f:	xor    ebx,ebx
  fa4261:	cmp    DWORD PTR [edi+ebx*8],eax
  fa4264:	je     fa4285
  fa4266:	inc    ebx
  fa4267:	cmp    ebx,edx
  fa4269:	jb     fa4261
  fa426b:	mov    DWORD PTR [esp+0x4],eax
  fa426f:	mov    DWORD PTR [esp],esi
  fa4272:	mov    DWORD PTR [esp+0x8],0x1
  fa427a:	mov    ebx,DWORD PTR [esp+0x5c]
  fa427e:	call   1c1964
  fa4283:	jmp    fa4290
  fa4285:	mov    eax,DWORD PTR [edi+ebx*8+0x4]
  fa4289:	lea    eax,[ecx+eax*8+0xbc]
  fa4290:	mov    ecx,DWORD PTR [eax]
  fa4292:	mov    eax,DWORD PTR [eax+0x4]
  fa4295:	mov    DWORD PTR [esp+0x4],eax
  fa4299:	mov    DWORD PTR [esp],esi
  fa429c:	mov    ebx,DWORD PTR [esp+0x5c]
  fa42a0:	call   ecx
  fa42a2:	xor    edi,edi
  fa42a4:	mov    ecx,0x1010
  fa42a9:	test   al,al
  fa42ab:	je     fa483c
  fa42b1:	mov    eax,DWORD PTR [ebp+0x8]
  fa42b4:	mov    esi,DWORD PTR [eax+0x3c]
  fa42b7:	test   esi,esi
  fa42b9:	mov    ebx,DWORD PTR [esp+0x5c]
  fa42bd:	je     fa4848
  fa42c3:	lea    eax,[ebx+0x45948]
  fa42c9:	mov    eax,DWORD PTR [eax]
  fa42cb:	mov    ecx,DWORD PTR [esi]
  fa42cd:	movzx  edx,WORD PTR [ecx+0xaa]
  fa42d4:	test   edx,edx
  fa42d6:	je     fa42e7
  fa42d8:	mov    edi,DWORD PTR [ecx+0x4c]
  fa42db:	xor    ebx,ebx
  fa42dd:	cmp    DWORD PTR [edi+ebx*8],eax
  fa42e0:	je     fa4301
  fa42e2:	inc    ebx
  fa42e3:	cmp    ebx,edx
  fa42e5:	jb     fa42dd
  fa42e7:	mov    DWORD PTR [esp+0x4],eax
  fa42eb:	mov    DWORD PTR [esp],esi
  fa42ee:	mov    DWORD PTR [esp+0x8],0x0
  fa42f6:	mov    ebx,DWORD PTR [esp+0x5c]
  fa42fa:	call   1c1964
  fa42ff:	jmp    fa430c
  fa4301:	mov    eax,DWORD PTR [edi+ebx*8+0x4]
  fa4305:	lea    eax,[ecx+eax*8+0xb4]
  fa430c:	mov    ecx,DWORD PTR [eax]
  fa430e:	mov    eax,DWORD PTR [eax+0x4]
  fa4311:	mov    DWORD PTR [esp+0x4],eax
  fa4315:	mov    DWORD PTR [esp],esi
  fa4318:	mov    ebx,DWORD PTR [esp+0x5c]
  fa431c:	call   ecx
  fa431e:	mov    esi,eax
  fa4320:	test   esi,esi
  fa4322:	je     fa4473
  fa4328:	mov    eax,DWORD PTR [esp+0x5c]
  fa432c:	lea    eax,[eax+0x45878]
  fa4332:	mov    ecx,DWORD PTR [eax]
  fa4334:	mov    eax,DWORD PTR [esi]
  fa4336:	movzx  edx,BYTE PTR [ecx+0xac]
  fa433d:	movzx  edi,BYTE PTR [eax+0xac]
  fa4344:	cmp    edi,edx
  fa4346:	jb     fa4473
  fa434c:	mov    edi,DWORD PTR [eax+0x58]
  fa434f:	cmp    DWORD PTR [edi+edx*4-0x4],ecx
  fa4353:	jne    fa4473
  fa4359:	mov    ecx,DWORD PTR [esp+0x5c]
  fa435d:	lea    ecx,[ecx+0x45874]
  fa4363:	mov    ecx,DWORD PTR [ecx]
  fa4365:	movzx  edx,WORD PTR [eax+0xaa]
  fa436c:	test   edx,edx
  fa436e:	je     fa437f
  fa4370:	mov    edi,DWORD PTR [eax+0x4c]
  fa4373:	xor    ebx,ebx
  fa4375:	cmp    DWORD PTR [edi+ebx*8],ecx
  fa4378:	je     fa4399
  fa437a:	inc    ebx
  fa437b:	cmp    ebx,edx
  fa437d:	jb     fa4375
  fa437f:	mov    DWORD PTR [esp+0x4],ecx
  fa4383:	mov    DWORD PTR [esp],esi
  fa4386:	mov    DWORD PTR [esp+0x8],0x31
  fa438e:	mov    ebx,DWORD PTR [esp+0x5c]
  fa4392:	call   1c1964
  fa4397:	jmp    fa43a4
  fa4399:	mov    ecx,DWORD PTR [edi+ebx*8+0x4]
  fa439d:	lea    eax,[eax+ecx*8+0x23c]
  fa43a4:	mov    ecx,DWORD PTR [eax]
  fa43a6:	mov    eax,DWORD PTR [eax+0x4]
  fa43a9:	mov    DWORD PTR [esp+0x4],eax
  fa43ad:	mov    DWORD PTR [esp],esi
  fa43b0:	mov    ebx,DWORD PTR [esp+0x5c]
  fa43b4:	call   ecx
  fa43b6:	test   eax,eax
  fa43b8:	je     fa4d4b
  fa43be:	mov    ebx,DWORD PTR [esp+0x5c]
  fa43c2:	lea    ecx,[ebx+0x4a2a0]
  fa43c8:	mov    ecx,DWORD PTR [ecx]
  fa43ca:	mov    DWORD PTR [esp+0x4],ecx
  fa43ce:	mov    DWORD PTR [esp],eax
  fa43d1:	call   61b4a2  ; shared address: System.Collections.Generic.Dictionary`2<object, object>::get_Values | System.Collections.Generic.Dictionary`2<string, UnityEngine.GUIStyle>::get_Values | System.Collections.Generic.Dictionary`2<string, ABH.GameDatas.Battle.BattleEffectGameData>::get_Values | +19 other aliases
  fa43d6:	mov    esi,eax
  fa43d8:	mov    eax,DWORD PTR [esp+0x40]
  fa43dc:	mov    eax,DWORD PTR [eax]
  fa43de:	mov    eax,DWORD PTR [eax+0x50]
  fa43e1:	cmp    DWORD PTR [eax+0x3c],0x0
  fa43e5:	jne    fa4444
  fa43e7:	mov    ebx,DWORD PTR [esp+0x5c]
  fa43eb:	lea    eax,[ebx+0x4c544]
  fa43f1:	mov    edi,DWORD PTR [eax]
  fa43f3:	lea    eax,[ebx+0x45a08]
  fa43f9:	mov    eax,DWORD PTR [eax]
  fa43fb:	mov    DWORD PTR [esp],eax
  fa43fe:	call   20bfb2
  fa4403:	mov    DWORD PTR [esp+0x70],edi
  fa4407:	mov    ebx,DWORD PTR [esp+0x5c]
  fa440b:	lea    ecx,[ebx+0x4a4d4]
  fa4411:	mov    ecx,DWORD PTR [ecx]
  fa4413:	mov    DWORD PTR [esp+0xc],ecx
  fa4417:	mov    ecx,DWORD PTR [esp+0x70]
  fa441b:	mov    DWORD PTR [esp+0x8],ecx
  fa441f:	mov    DWORD PTR [esp],eax
  fa4422:	mov    DWORD PTR [esp+0x4],0x0
  fa442a:	mov    edi,eax
  fa442c:	call   159e10c  ; shared address: System.Func`2<System.Reflection.MemberInfo, bool>::.ctor | System.Func`2<System.Reflection.ConstructorInfo, bool>::.ctor | System.Func`2<System.Reflection.FieldInfo, bool>::.ctor | +68 other aliases
  fa4431:	mov    edx,edi
  fa4433:	mov    ecx,DWORD PTR [esp+0x40]
  fa4437:	mov    eax,DWORD PTR [ecx]
  fa4439:	mov    eax,DWORD PTR [eax+0x50]
  fa443c:	mov    DWORD PTR [eax+0x3c],edx
  fa443f:	mov    eax,DWORD PTR [ecx]
  fa4441:	mov    eax,DWORD PTR [eax+0x50]
  fa4444:	mov    eax,DWORD PTR [eax+0x3c]
  fa4447:	mov    ebx,DWORD PTR [esp+0x5c]
  fa444b:	lea    ecx,[ebx+0x4b2e4]
  fa4451:	mov    ecx,DWORD PTR [ecx]
  fa4453:	mov    DWORD PTR [esp+0xc],ecx
  fa4457:	mov    DWORD PTR [esp+0x8],eax
  fa445b:	mov    DWORD PTR [esp+0x4],esi
  fa445f:	mov    DWORD PTR [esp],0x0
  fa4466:	call   9bc953  ; shared address: System.Linq.Enumerable::Any | System.Linq.Enumerable::Any | System.Linq.Enumerable::Any | +13 other aliases
  fa446b:	test   al,al
  fa446d:	jne    fa4d59
  fa4473:	mov    eax,DWORD PTR [ebp+0x8]
  fa4476:	mov    esi,DWORD PTR [eax+0x3c]
  fa4479:	test   esi,esi
  fa447b:	jne    fa4249
  fa4481:	mov    ebx,DWORD PTR [esp+0x5c]
  fa4485:	call   1fbc48
  fa448a:	jmp    fa4dfd
  fa448f:	jmp    fa4495
  fa4491:	mov    ebx,DWORD PTR [esp+0x5c]
  fa4495:	cmp    edx,0x1
  fa4498:	jne    fa4df5
  fa449e:	mov    DWORD PTR [esp],eax
  fa44a1:	call   1ba3f0
  fa44a6:	mov    edi,DWORD PTR [eax]
  fa44a8:	call   1b9ce0
  fa44ad:	xor    ecx,ecx
  fa44af:	mov    eax,DWORD PTR [ebp+0x8]
  fa44b2:	mov    esi,DWORD PTR [eax+0x3c]
  fa44b5:	test   esi,esi
  fa44b7:	je     fa4522
  fa44b9:	mov    DWORD PTR [esp+0x4c],ecx
  fa44bd:	mov    DWORD PTR [esp+0x50],edi
  fa44c1:	lea    eax,[ebx+0x431a4]
  fa44c7:	mov    eax,DWORD PTR [eax]
  fa44c9:	mov    ecx,DWORD PTR [esi]
  fa44cb:	movzx  edx,WORD PTR [ecx+0xaa]
  fa44d2:	test   edx,edx
  fa44d4:	je     fa44e5
  fa44d6:	mov    edi,DWORD PTR [ecx+0x4c]
  fa44d9:	xor    ebx,ebx
  fa44db:	cmp    DWORD PTR [edi+ebx*8],eax
  fa44de:	je     fa44ff
  fa44e0:	inc    ebx
  fa44e1:	cmp    ebx,edx
  fa44e3:	jb     fa44db
  fa44e5:	mov    DWORD PTR [esp+0x4],eax
  fa44e9:	mov    DWORD PTR [esp],esi
  fa44ec:	mov    DWORD PTR [esp+0x8],0x0
  fa44f4:	mov    ebx,DWORD PTR [esp+0x5c]
  fa44f8:	call   1c1964
  fa44fd:	jmp    fa450e
  fa44ff:	mov    eax,DWORD PTR [edi+ebx*8+0x4]
  fa4503:	lea    eax,[ecx+eax*8+0xb4]
  fa450a:	mov    ebx,DWORD PTR [esp+0x5c]
  fa450e:	mov    ecx,DWORD PTR [eax+0x4]
  fa4511:	mov    DWORD PTR [esp+0x4],ecx
  fa4515:	mov    DWORD PTR [esp],esi
  fa4518:	call   DWORD PTR [eax]
  fa451a:	mov    edi,DWORD PTR [esp+0x50]
  fa451e:	mov    ecx,DWORD PTR [esp+0x4c]
  fa4522:	cmp    ecx,0x1010
  fa4528:	je     fa4536
  fa452a:	test   edi,edi
  fa452c:	je     fa4536
  fa452e:	mov    DWORD PTR [esp],edi
  fa4531:	call   1fbb20
  fa4536:	mov    eax,DWORD PTR [ebp+0x8]
  fa4539:	mov    edi,eax
  fa453b:	movss  xmm0,DWORD PTR [edi+0x34]
  fa4540:	movss  DWORD PTR [esp+0x50],xmm0
  fa4546:	lea    eax,[ebx+0x45664]
  fa454c:	mov    eax,DWORD PTR [eax]
  fa454e:	mov    DWORD PTR [esp],eax
  fa4551:	call   20bfb2
  fa4556:	mov    esi,eax
  fa4558:	movss  xmm0,DWORD PTR [esp+0x50]
  fa455e:	movss  DWORD PTR [esp+0x4],xmm0
  fa4564:	mov    DWORD PTR [esp],esi
  fa4567:	mov    DWORD PTR [esp+0x8],0x0
  fa456f:	call   177a9d1  ; UnityEngine.WaitForSeconds::.ctor
  fa4574:	mov    DWORD PTR [edi+0x44],esi
  fa4577:	mov    ecx,edi
  fa4579:	mov    al,0x1
  fa457b:	cmp    BYTE PTR [ecx+0x48],0x0
  fa457f:	jne    fa1f31
  fa4585:	mov    DWORD PTR [ecx+0x4c],0xd
  fa458c:	jmp    fa1f31
  fa4591:	mov    eax,DWORD PTR [esi]
  fa4593:	test   eax,eax
  fa4595:	je     fa4de5
  fa459b:	mov    BYTE PTR [eax+0x89],0x0
  fa45a2:	mov    eax,DWORD PTR [esi]
  fa45a4:	test   eax,eax
  fa45a6:	mov    edi,DWORD PTR [esp+0x44]
  fa45aa:	je     fa4de5
  fa45b0:	mov    eax,DWORD PTR [eax+0x28]
  fa45b3:	test   eax,eax
  fa45b5:	je     fa4de5
  fa45bb:	mov    DWORD PTR [esp],eax
  fa45be:	mov    DWORD PTR [esp+0x4],0x0
  fa45c6:	call   a4d7db  ; BattleUIStateMgr::LeaveSingleRevivePopup
  fa45cb:	mov    eax,DWORD PTR [esi]
  fa45cd:	test   eax,eax
  fa45cf:	mov    esi,edi
  fa45d1:	je     fa4de5
  fa45d7:	mov    DWORD PTR [esp+0x50],0x0
  fa45df:	mov    DWORD PTR [esp],eax
  fa45e2:	mov    DWORD PTR [esp+0x4],0x0
  fa45ea:	call   9f18af  ; BattleMgrBase::get_Model
  fa45ef:	test   eax,eax
  fa45f1:	je     fa4de5
  fa45f7:	mov    eax,DWORD PTR [eax+0x68]
  fa45fa:	test   eax,eax
  fa45fc:	je     fa4de5
  fa4602:	lea    edi,[ebx+0x4a04c]
  fa4608:	mov    ecx,DWORD PTR [edi]
  fa460a:	mov    DWORD PTR [esp+0x8],ecx
  fa460e:	mov    DWORD PTR [esp],eax
  fa4611:	mov    DWORD PTR [esp+0x4],0x0
  fa4619:	call   1242740  ; shared address: System.Collections.Generic.Dictionary`2<ABH.Shared.Generic.Faction, unresolved-type@0x1e67f90(kind=0x15,data=0x1f272e4)>::get_Item | System.Collections.Generic.Dictionary`2<ABH.Shared.Generic.Faction, string>::get_Item | System.Collections.Generic.Dictionary`2<ABH.Shared.Generic.Faction, unresolved-type@0x1e62fa0(kind=0x15,data=0x1f1e554)>::get_Item | +1 other aliases
  fa461e:	test   eax,eax
  fa4620:	je     fa4de5
  fa4626:	mov    ecx,DWORD PTR [esi]
  fa4628:	mov    DWORD PTR [esp+0x4],ecx
  fa462c:	mov    DWORD PTR [esp],eax
  fa462f:	call   4c46f7  ; shared address: System.Collections.Generic.List`1<object>::get_Count | System.Collections.Generic.List`1<string>::get_Count | System.Collections.Generic.List`1<System.Configuration.ConfigurationProperty>::get_Count | +147 other aliases
  fa4634:	mov    esi,eax
  fa4636:	mov    eax,DWORD PTR [esp+0x48]
  fa463a:	mov    eax,DWORD PTR [eax]
  fa463c:	test   eax,eax
  fa463e:	je     fa4de5
  fa4644:	mov    DWORD PTR [esp],eax
  fa4647:	mov    DWORD PTR [esp+0x4],0x0
  fa464f:	call   9f18af  ; BattleMgrBase::get_Model
  fa4654:	test   eax,eax
  fa4656:	je     fa4def
  fa465c:	cmp    DWORD PTR [esp+0x50],esi
  fa4660:	jge    fa474f
  fa4666:	mov    eax,DWORD PTR [eax+0x68]
  fa4669:	test   eax,eax
  fa466b:	je     fa4def
  fa4671:	mov    ecx,DWORD PTR [edi]
  fa4673:	mov    DWORD PTR [esp+0x8],ecx
  fa4677:	mov    DWORD PTR [esp],eax
  fa467a:	mov    DWORD PTR [esp+0x4],0x0
  fa4682:	mov    ebx,DWORD PTR [esp+0x5c]
  fa4686:	call   1242740  ; shared address: System.Collections.Generic.Dictionary`2<ABH.Shared.Generic.Faction, unresolved-type@0x1e67f90(kind=0x15,data=0x1f272e4)>::get_Item | System.Collections.Generic.Dictionary`2<ABH.Shared.Generic.Faction, string>::get_Item | System.Collections.Generic.Dictionary`2<ABH.Shared.Generic.Faction, unresolved-type@0x1e62fa0(kind=0x15,data=0x1f1e554)>::get_Item | +1 other aliases
  fa468b:	test   eax,eax
  fa468d:	je     fa4de5
  fa4693:	lea    ecx,[ebx+0x4a0ac]
  fa4699:	mov    ecx,DWORD PTR [ecx]
  fa469b:	mov    DWORD PTR [esp+0x8],ecx
  fa469f:	mov    ecx,DWORD PTR [esp+0x50]
  fa46a3:	mov    DWORD PTR [esp+0x4],ecx
  fa46a7:	mov    DWORD PTR [esp],eax
  fa46aa:	call   4c4707  ; shared address: System.Collections.Generic.List`1<object>::get_Item | System.Collections.Generic.List`1<System.Collections.Generic.RBTree+Node>::get_Item | System.Collections.Generic.List`1<System.Net.Cookie>::get_Item | +132 other aliases
  fa46af:	mov    esi,eax
  fa46b1:	test   esi,esi
  fa46b3:	je     fa4de5
  fa46b9:	lea    eax,[ebx+0x45874]
  fa46bf:	mov    eax,DWORD PTR [eax]
  fa46c1:	mov    ecx,DWORD PTR [esi]
  fa46c3:	movzx  edx,WORD PTR [ecx+0xaa]
  fa46ca:	test   edx,edx
  fa46cc:	je     fa46dd
  fa46ce:	mov    edi,DWORD PTR [ecx+0x4c]
  fa46d1:	xor    ebx,ebx
  fa46d3:	cmp    DWORD PTR [edi+ebx*8],eax
  fa46d6:	je     fa46f9
  fa46d8:	inc    ebx
  fa46d9:	cmp    ebx,edx
  fa46db:	jb     fa46d3
  fa46dd:	mov    DWORD PTR [esp+0x4],eax
  fa46e1:	mov    DWORD PTR [esp],esi
  fa46e4:	mov    DWORD PTR [esp+0x8],0x11
  fa46ec:	mov    ebx,DWORD PTR [esp+0x5c]
  fa46f0:	call   1c1964
  fa46f5:	mov    ecx,eax
  fa46f7:	jmp    fa4708
  fa46f9:	mov    eax,DWORD PTR [edi+ebx*8+0x4]
  fa46fd:	lea    ecx,[ecx+eax*8+0x13c]
  fa4704:	mov    ebx,DWORD PTR [esp+0x5c]
  fa4708:	mov    eax,DWORD PTR [ecx+0x4]
  fa470b:	mov    DWORD PTR [esp+0x4],eax
  fa470f:	mov    DWORD PTR [esp],esi
  fa4712:	call   DWORD PTR [ecx]
  fa4714:	test   eax,eax
  fa4716:	mov    esi,DWORD PTR [esp+0x48]
  fa471a:	je     fa4de5
  fa4720:	mov    DWORD PTR [esp],eax
  fa4723:	mov    DWORD PTR [esp+0x8],0x0
  fa472b:	mov    DWORD PTR [esp+0x4],0x0
  fa4733:	call   8de4fa  ; CharacterControllerBattleGroundBase::ToggleReviveme
  fa4738:	inc    DWORD PTR [esp+0x50]
  fa473c:	mov    eax,DWORD PTR [esi]
  fa473e:	test   eax,eax
  fa4740:	mov    esi,DWORD PTR [esp+0x44]
  fa4744:	jne    fa45df
  fa474a:	jmp    fa4de5
  fa474f:	mov    edi,DWORD PTR [eax+0x58]
  fa4752:	mov    eax,DWORD PTR [esp+0x40]
  fa4756:	mov    eax,DWORD PTR [eax]
  fa4758:	mov    eax,DWORD PTR [eax+0x50]
  fa475b:	cmp    DWORD PTR [eax+0x2c],0x0
  fa475f:	jne    fa47c6
  fa4761:	mov    ebx,DWORD PTR [esp+0x5c]
  fa4765:	lea    eax,[ebx+0x4c534]
  fa476b:	mov    eax,DWORD PTR [eax]
  fa476d:	mov    DWORD PTR [esp+0x50],eax
  fa4771:	lea    eax,[ebx+0x4588c]
  fa4777:	mov    eax,DWORD PTR [eax]
  fa4779:	mov    DWORD PTR [esp],eax
  fa477c:	call   20bfb2
  fa4781:	mov    esi,eax
  fa4783:	mov    eax,DWORD PTR [esp+0x50]
  fa4787:	mov    DWORD PTR [esp+0x90],eax
  fa478e:	lea    eax,[ebx+0x4a054]
  fa4794:	mov    eax,DWORD PTR [eax]
  fa4796:	mov    DWORD PTR [esp+0xc],eax
  fa479a:	mov    eax,DWORD PTR [esp+0x90]
  fa47a1:	mov    DWORD PTR [esp+0x8],eax
  fa47a5:	mov    DWORD PTR [esp],esi
  fa47a8:	mov    DWORD PTR [esp+0x4],0x0
  fa47b0:	call   159e10c  ; shared address: System.Func`2<System.Reflection.MemberInfo, bool>::.ctor | System.Func`2<System.Reflection.ConstructorInfo, bool>::.ctor | System.Func`2<System.Reflection.FieldInfo, bool>::.ctor | +68 other aliases
  fa47b5:	mov    ecx,DWORD PTR [esp+0x40]
  fa47b9:	mov    eax,DWORD PTR [ecx]
  fa47bb:	mov    eax,DWORD PTR [eax+0x50]
  fa47be:	mov    DWORD PTR [eax+0x2c],esi
  fa47c1:	mov    eax,DWORD PTR [ecx]
  fa47c3:	mov    eax,DWORD PTR [eax+0x50]
  fa47c6:	mov    eax,DWORD PTR [eax+0x2c]
  fa47c9:	mov    ecx,DWORD PTR [esp+0x3c]
  fa47cd:	mov    ecx,DWORD PTR [ecx]
  fa47cf:	mov    DWORD PTR [esp+0xc],ecx
  fa47d3:	mov    DWORD PTR [esp+0x8],eax
  fa47d7:	mov    DWORD PTR [esp+0x4],edi
  fa47db:	mov    DWORD PTR [esp],0x0
  fa47e2:	mov    ebx,DWORD PTR [esp+0x5c]
  fa47e6:	call   9c0237  ; shared address: System.Linq.Enumerable::Where | System.Linq.Enumerable::Where | System.Linq.Enumerable::Where | +38 other aliases
  fa47eb:	mov    esi,eax
  fa47ed:	test   esi,esi
  fa47ef:	je     fa4de5
  fa47f5:	lea    eax,[ebx+0x45944]
  fa47fb:	mov    eax,DWORD PTR [eax]
  fa47fd:	mov    ecx,DWORD PTR [esi]
  fa47ff:	movzx  edx,WORD PTR [ecx+0xaa]
  fa4806:	test   edx,edx
  fa4808:	je     fa481d
  fa480a:	mov    edi,DWORD PTR [ecx+0x4c]
  fa480d:	xor    ebx,ebx
  fa480f:	cmp    DWORD PTR [edi+ebx*8],eax
  fa4812:	je     fa48f1
  fa4818:	inc    ebx
  fa4819:	cmp    ebx,edx
  fa481b:	jb     fa480f
  fa481d:	mov    DWORD PTR [esp+0x4],eax
  fa4821:	mov    DWORD PTR [esp],esi
  fa4824:	mov    DWORD PTR [esp+0x8],0x0
  fa482c:	mov    ebx,DWORD PTR [esp+0x5c]
  fa4830:	call   1c1964
  fa4835:	mov    ecx,eax
  fa4837:	jmp    fa4900
  fa483c:	mov    ebx,DWORD PTR [esp+0x5c]
  fa4840:	mov    eax,DWORD PTR [ebp+0x8]
  fa4843:	jmp    fa44b2
  fa4848:	call   1fbc48
  fa484d:	call   f6e364
  fa4852:	mov    eax,DWORD PTR [ecx+ebx*8+0x4]
  fa4856:	mov    ecx,DWORD PTR [esp+0x50]
  fa485a:	lea    ecx,[ecx+eax*8+0x13c]
  fa4861:	mov    ebx,edi
  fa4863:	mov    eax,DWORD PTR [ecx+0x4]
  fa4866:	mov    DWORD PTR [esp+0x4],eax
  fa486a:	mov    DWORD PTR [esp],esi
  fa486d:	call   DWORD PTR [ecx]
  fa486f:	test   eax,eax
  fa4871:	je     fa32d9
  fa4877:	mov    DWORD PTR [esp],eax
  fa487a:	mov    DWORD PTR [esp+0x4],0x0
  fa4882:	call   8d1980  ; CharacterControllerBattleGroundBase::get_m_CounterAttack
  fa4887:	test   al,al
  fa4889:	mov    ecx,DWORD PTR [ebp+0x8]
  fa488c:	je     fa48e9
  fa488e:	mov    DWORD PTR [esp+0x5c],ebx
  fa4892:	mov    edi,DWORD PTR [ecx+0x28]
  fa4895:	test   edi,edi
  fa4897:	je     fa32d5
  fa489d:	mov    eax,DWORD PTR [ecx+0x40]
  fa48a0:	mov    DWORD PTR [esp+0x50],eax
  fa48a4:	mov    eax,DWORD PTR [esp+0x44]
  fa48a8:	mov    eax,DWORD PTR [eax]
  fa48aa:	mov    ecx,DWORD PTR [edi]
  fa48ac:	movzx  edx,WORD PTR [ecx+0xaa]
  fa48b3:	test   edx,edx
  fa48b5:	je     fa48ca
  fa48b7:	mov    esi,DWORD PTR [ecx+0x4c]
  fa48ba:	xor    ebx,ebx
  fa48bc:	cmp    DWORD PTR [esi+ebx*8],eax
  fa48bf:	je     fa4c29
  fa48c5:	inc    ebx
  fa48c6:	cmp    ebx,edx
  fa48c8:	jb     fa48bc
  fa48ca:	mov    DWORD PTR [esp+0x4],eax
  fa48ce:	mov    DWORD PTR [esp],edi
  fa48d1:	mov    DWORD PTR [esp+0x8],0x11
  fa48d9:	mov    ebx,DWORD PTR [esp+0x5c]
  fa48dd:	call   1c1964
  fa48e2:	mov    ecx,eax
  fa48e4:	jmp    fa4c38
  fa48e9:	lea    eax,[ecx+0x40]
  fa48ec:	jmp    fa14f3
  fa48f1:	mov    eax,DWORD PTR [edi+ebx*8+0x4]
  fa48f5:	lea    ecx,[ecx+eax*8+0xb4]
  fa48fc:	mov    ebx,DWORD PTR [esp+0x5c]
  fa4900:	mov    DWORD PTR [esp+0x5c],ebx
  fa4904:	mov    eax,DWORD PTR [ecx+0x4]
  fa4907:	mov    DWORD PTR [esp+0x4],eax
  fa490b:	mov    DWORD PTR [esp],esi
  fa490e:	call   DWORD PTR [ecx]
  fa4910:	mov    esi,eax
  fa4912:	mov    eax,DWORD PTR [ebp+0x8]
  fa4915:	mov    DWORD PTR [eax+0x30],esi
  fa4918:	test   esi,esi
  fa491a:	je     fa4ba0
  fa4920:	mov    eax,DWORD PTR [esp+0x5c]
  fa4924:	lea    eax,[eax+0x4319c]
  fa492a:	mov    DWORD PTR [esp+0x4c],eax
  fa492e:	mov    eax,DWORD PTR [esp+0x4c]
  fa4932:	mov    eax,DWORD PTR [eax]
  fa4934:	mov    ecx,DWORD PTR [esi]
  fa4936:	movzx  edx,WORD PTR [ecx+0xaa]
  fa493d:	test   edx,edx
  fa493f:	je     fa4950
  fa4941:	mov    edi,DWORD PTR [ecx+0x4c]
  fa4944:	xor    ebx,ebx
  fa4946:	cmp    DWORD PTR [edi+ebx*8],eax
  fa4949:	je     fa496a
  fa494b:	inc    ebx
  fa494c:	cmp    ebx,edx
  fa494e:	jb     fa4946
  fa4950:	mov    DWORD PTR [esp+0x4],eax
  fa4954:	mov    DWORD PTR [esp],esi
  fa4957:	mov    DWORD PTR [esp+0x8],0x1
  fa495f:	mov    ebx,DWORD PTR [esp+0x5c]
  fa4963:	call   1c1964
  fa4968:	jmp    fa4975
  fa496a:	mov    eax,DWORD PTR [edi+ebx*8+0x4]
  fa496e:	lea    eax,[ecx+eax*8+0xbc]
  fa4975:	mov    ecx,DWORD PTR [eax]
  fa4977:	mov    eax,DWORD PTR [eax+0x4]
  fa497a:	mov    DWORD PTR [esp+0x4],eax
  fa497e:	mov    DWORD PTR [esp],esi
  fa4981:	mov    ebx,DWORD PTR [esp+0x5c]
  fa4985:	call   ecx
  fa4987:	test   al,al
  fa4989:	je     fa4da3
  fa498f:	mov    eax,DWORD PTR [ebp+0x8]
  fa4992:	mov    esi,DWORD PTR [eax+0x30]
  fa4995:	test   esi,esi
  fa4997:	mov    ebx,DWORD PTR [esp+0x5c]
  fa499b:	je     fa4db3
  fa49a1:	lea    eax,[ebx+0x45948]
  fa49a7:	mov    eax,DWORD PTR [eax]
  fa49a9:	mov    ecx,DWORD PTR [esi]
  fa49ab:	movzx  edx,WORD PTR [ecx+0xaa]
  fa49b2:	test   edx,edx
  fa49b4:	je     fa49c5
  fa49b6:	mov    edi,DWORD PTR [ecx+0x4c]
  fa49b9:	xor    ebx,ebx
  fa49bb:	cmp    DWORD PTR [edi+ebx*8],eax
  fa49be:	je     fa49df
  fa49c0:	inc    ebx
  fa49c1:	cmp    ebx,edx
  fa49c3:	jb     fa49bb
  fa49c5:	mov    DWORD PTR [esp+0x4],eax
  fa49c9:	mov    DWORD PTR [esp],esi
  fa49cc:	mov    DWORD PTR [esp+0x8],0x0
  fa49d4:	mov    ebx,DWORD PTR [esp+0x5c]
  fa49d8:	call   1c1964
  fa49dd:	jmp    fa49ea
  fa49df:	mov    eax,DWORD PTR [edi+ebx*8+0x4]
  fa49e3:	lea    eax,[ecx+eax*8+0xb4]
  fa49ea:	mov    ecx,DWORD PTR [eax]
  fa49ec:	mov    eax,DWORD PTR [eax+0x4]
  fa49ef:	mov    DWORD PTR [esp+0x4],eax
  fa49f3:	mov    DWORD PTR [esp],esi
  fa49f6:	mov    ebx,DWORD PTR [esp+0x5c]
  fa49fa:	call   ecx
  fa49fc:	mov    esi,eax
  fa49fe:	test   esi,esi
  fa4a00:	je     fa4dbd
  fa4a06:	mov    eax,DWORD PTR [esp+0x5c]
  fa4a0a:	lea    eax,[eax+0x45874]
  fa4a10:	mov    DWORD PTR [esp+0x50],eax
  fa4a14:	mov    eax,DWORD PTR [eax]
  fa4a16:	mov    ecx,DWORD PTR [esi]
  fa4a18:	movzx  edx,WORD PTR [ecx+0xaa]
  fa4a1f:	test   edx,edx
  fa4a21:	je     fa4a32
  fa4a23:	mov    edi,DWORD PTR [ecx+0x4c]
  fa4a26:	xor    ebx,ebx
  fa4a28:	cmp    DWORD PTR [edi+ebx*8],eax
  fa4a2b:	je     fa4a4c
  fa4a2d:	inc    ebx
  fa4a2e:	cmp    ebx,edx
  fa4a30:	jb     fa4a28
  fa4a32:	mov    DWORD PTR [esp+0x4],eax
  fa4a36:	mov    DWORD PTR [esp],esi
  fa4a39:	mov    DWORD PTR [esp+0x8],0x11
  fa4a41:	mov    ebx,DWORD PTR [esp+0x5c]
  fa4a45:	call   1c1964
  fa4a4a:	jmp    fa4a57
  fa4a4c:	mov    eax,DWORD PTR [edi+ebx*8+0x4]
  fa4a50:	lea    eax,[ecx+eax*8+0x13c]
  fa4a57:	mov    ecx,DWORD PTR [eax]
  fa4a59:	mov    eax,DWORD PTR [eax+0x4]
  fa4a5c:	mov    DWORD PTR [esp+0x4],eax
  fa4a60:	mov    DWORD PTR [esp],esi
  fa4a63:	mov    ebx,DWORD PTR [esp+0x5c]
  fa4a67:	call   ecx
  fa4a69:	mov    edi,eax
  fa4a6b:	mov    eax,DWORD PTR [esp+0x5c]
  fa4a6f:	lea    eax,[eax+0x44ebc]
  fa4a75:	mov    eax,DWORD PTR [eax]
  fa4a77:	test   BYTE PTR [eax+0xb2],0x1
  fa4a7e:	je     fa4a92
  fa4a80:	cmp    DWORD PTR [eax+0x60],0x0
  fa4a84:	jne    fa4a92
  fa4a86:	mov    DWORD PTR [esp],eax
  fa4a89:	mov    ebx,DWORD PTR [esp+0x5c]
  fa4a8d:	call   1db0b8
  fa4a92:	mov    DWORD PTR [esp+0x4],edi
  fa4a96:	mov    DWORD PTR [esp+0xc],0x0
  fa4a9e:	mov    DWORD PTR [esp+0x8],0x0
  fa4aa6:	mov    DWORD PTR [esp],0x0
  fa4aad:	mov    ebx,DWORD PTR [esp+0x5c]
  fa4ab1:	call   167a0e6  ; UnityEngine.Object::op_Inequality
  fa4ab6:	test   al,al
  fa4ab8:	je     fa4b92
  fa4abe:	mov    eax,DWORD PTR [esp+0x50]
  fa4ac2:	mov    eax,DWORD PTR [eax]
  fa4ac4:	mov    ecx,DWORD PTR [esi]
  fa4ac6:	movzx  edx,WORD PTR [ecx+0xaa]
  fa4acd:	test   edx,edx
  fa4acf:	je     fa4ae0
  fa4ad1:	mov    edi,DWORD PTR [ecx+0x4c]
  fa4ad4:	xor    ebx,ebx
  fa4ad6:	cmp    DWORD PTR [edi+ebx*8],eax
  fa4ad9:	je     fa4afa
  fa4adb:	inc    ebx
  fa4adc:	cmp    ebx,edx
  fa4ade:	jb     fa4ad6
  fa4ae0:	mov    DWORD PTR [esp+0x4],eax
  fa4ae4:	mov    DWORD PTR [esp],esi
  fa4ae7:	mov    DWORD PTR [esp+0x8],0x56
  fa4aef:	mov    ebx,DWORD PTR [esp+0x5c]
  fa4af3:	call   1c1964
  fa4af8:	jmp    fa4b05
  fa4afa:	mov    eax,DWORD PTR [edi+ebx*8+0x4]
  fa4afe:	lea    eax,[ecx+eax*8+0x364]
  fa4b05:	mov    ecx,DWORD PTR [eax]
  fa4b07:	mov    eax,DWORD PTR [eax+0x4]
  fa4b0a:	mov    DWORD PTR [esp+0x4],eax
  fa4b0e:	mov    DWORD PTR [esp],esi
  fa4b11:	mov    ebx,DWORD PTR [esp+0x5c]
  fa4b15:	call   ecx
  fa4b17:	test   al,al
  fa4b19:	je     fa4b92
  fa4b1b:	mov    eax,DWORD PTR [esp+0x50]
  fa4b1f:	mov    eax,DWORD PTR [eax]
  fa4b21:	mov    ecx,DWORD PTR [esi]
  fa4b23:	movzx  edx,WORD PTR [ecx+0xaa]
  fa4b2a:	test   edx,edx
  fa4b2c:	je     fa4b3d
  fa4b2e:	mov    edi,DWORD PTR [ecx+0x4c]
  fa4b31:	xor    ebx,ebx
  fa4b33:	cmp    DWORD PTR [edi+ebx*8],eax
  fa4b36:	je     fa4b57
  fa4b38:	inc    ebx
  fa4b39:	cmp    ebx,edx
  fa4b3b:	jb     fa4b33
  fa4b3d:	mov    DWORD PTR [esp+0x4],eax
  fa4b41:	mov    DWORD PTR [esp],esi
  fa4b44:	mov    DWORD PTR [esp+0x8],0x11
  fa4b4c:	mov    ebx,DWORD PTR [esp+0x5c]
  fa4b50:	call   1c1964
  fa4b55:	jmp    fa4b62
  fa4b57:	mov    eax,DWORD PTR [edi+ebx*8+0x4]
  fa4b5b:	lea    eax,[ecx+eax*8+0x13c]
  fa4b62:	mov    ecx,DWORD PTR [eax]
  fa4b64:	mov    eax,DWORD PTR [eax+0x4]
  fa4b67:	mov    DWORD PTR [esp+0x4],eax
  fa4b6b:	mov    DWORD PTR [esp],esi
  fa4b6e:	mov    ebx,DWORD PTR [esp+0x5c]
  fa4b72:	call   ecx
  fa4b74:	test   eax,eax
  fa4b76:	je     fa4dd5
  fa4b7c:	mov    DWORD PTR [esp],eax
  fa4b7f:	mov    DWORD PTR [esp+0x4],0x0
  fa4b87:	mov    ebx,DWORD PTR [esp+0x5c]
  fa4b8b:	call   8d139b  ; CharacterControllerBattleGroundBase::PlayGoToBasePosition
  fa4b90:	fstp   st(0)
  fa4b92:	mov    eax,DWORD PTR [ebp+0x8]
  fa4b95:	mov    esi,DWORD PTR [eax+0x30]
  fa4b98:	test   esi,esi
  fa4b9a:	jne    fa492e
  fa4ba0:	mov    ebx,DWORD PTR [esp+0x5c]
  fa4ba4:	call   1fbc48
  fa4ba9:	jmp    fa4e02
  fa4bae:	jmp    fa4bb4
  fa4bb0:	mov    ebx,DWORD PTR [esp+0x5c]
  fa4bb4:	cmp    edx,0x1
  fa4bb7:	jne    fa4df5
  fa4bbd:	mov    DWORD PTR [esp],eax
  fa4bc0:	call   1ba3f0
  fa4bc5:	mov    edi,DWORD PTR [eax]
  fa4bc7:	call   1b9ce0
  fa4bcc:	xor    ecx,ecx
  fa4bce:	mov    eax,DWORD PTR [ebp+0x8]
  fa4bd1:	mov    esi,DWORD PTR [eax+0x30]
  fa4bd4:	test   esi,esi
  fa4bd6:	je     fa4cbd
  fa4bdc:	mov    DWORD PTR [esp+0x4c],ecx
  fa4be0:	mov    DWORD PTR [esp+0x50],edi
  fa4be4:	lea    eax,[ebx+0x431a4]
  fa4bea:	mov    eax,DWORD PTR [eax]
  fa4bec:	mov    ecx,DWORD PTR [esi]
  fa4bee:	movzx  edx,WORD PTR [ecx+0xaa]
  fa4bf5:	test   edx,edx
  fa4bf7:	je     fa4c0c
  fa4bf9:	mov    edi,DWORD PTR [ecx+0x4c]
  fa4bfc:	xor    ebx,ebx
  fa4bfe:	cmp    DWORD PTR [edi+ebx*8],eax
  fa4c01:	je     fa4c9a
  fa4c07:	inc    ebx
  fa4c08:	cmp    ebx,edx
  fa4c0a:	jb     fa4bfe
  fa4c0c:	mov    DWORD PTR [esp+0x4],eax
  fa4c10:	mov    DWORD PTR [esp],esi
  fa4c13:	mov    DWORD PTR [esp+0x8],0x0
  fa4c1b:	mov    ebx,DWORD PTR [esp+0x5c]
  fa4c1f:	call   1c1964
  fa4c24:	jmp    fa4ca9
  fa4c29:	mov    eax,DWORD PTR [esi+ebx*8+0x4]
  fa4c2d:	lea    ecx,[ecx+eax*8+0x13c]
  fa4c34:	mov    ebx,DWORD PTR [esp+0x5c]
  fa4c38:	mov    eax,DWORD PTR [ecx+0x4]
  fa4c3b:	mov    DWORD PTR [esp+0x4],eax
  fa4c3f:	mov    DWORD PTR [esp],edi
  fa4c42:	call   DWORD PTR [ecx]
  fa4c44:	test   eax,eax
  fa4c46:	je     fa32d9
  fa4c4c:	mov    DWORD PTR [esp],eax
  fa4c4f:	mov    DWORD PTR [esp+0x4],0x0
  fa4c57:	call   8e1e1b  ; CharacterControllerBattleGroundBase::CounterAttack
  fa4c5c:	mov    ecx,DWORD PTR [esp+0x50]
  fa4c60:	test   ecx,ecx
  fa4c62:	mov    esi,DWORD PTR [ebp+0x8]
  fa4c65:	je     fa32d9
  fa4c6b:	mov    DWORD PTR [esp+0x4],eax
  fa4c6f:	mov    DWORD PTR [esp],ecx
  fa4c72:	mov    DWORD PTR [esp+0x8],0x0
  fa4c7a:	call   139db95  ; UnityEngine.MonoBehaviour::StartCoroutine
  fa4c7f:	mov    DWORD PTR [esi+0x44],eax
  fa4c82:	mov    al,0x1
  fa4c84:	cmp    BYTE PTR [esi+0x48],0x0
  fa4c88:	jne    fa1f31
  fa4c8e:	mov    DWORD PTR [esi+0x4c],0x7
  fa4c95:	jmp    fa1f31
  fa4c9a:	mov    eax,DWORD PTR [edi+ebx*8+0x4]
  fa4c9e:	lea    eax,[ecx+eax*8+0xb4]
  fa4ca5:	mov    ebx,DWORD PTR [esp+0x5c]
  fa4ca9:	mov    ecx,DWORD PTR [eax+0x4]
  fa4cac:	mov    DWORD PTR [esp+0x4],ecx
  fa4cb0:	mov    DWORD PTR [esp],esi
  fa4cb3:	call   DWORD PTR [eax]
  fa4cb5:	mov    edi,DWORD PTR [esp+0x50]
  fa4cb9:	mov    ecx,DWORD PTR [esp+0x4c]
  fa4cbd:	cmp    ecx,0xcf7
  fa4cc3:	je     fa4cd1
  fa4cc5:	test   edi,edi
  fa4cc7:	je     fa4cd1
  fa4cc9:	mov    DWORD PTR [esp],edi
  fa4ccc:	call   1fbb20
  fa4cd1:	mov    DWORD PTR [esp+0x4],0x0
  fa4cd9:	mov    DWORD PTR [esp],0x0
  fa4ce0:	call   10659dc  ; DIContainerLogic::GetPacingBalancing
  fa4ce5:	test   eax,eax
  fa4ce7:	je     fa4de5
  fa4ced:	mov    DWORD PTR [esp],eax
  fa4cf0:	mov    DWORD PTR [esp+0x4],0x0
  fa4cf8:	call   781865  ; PacingBalancing::get_TimeFromFocusPosToBasePosInSec
  fa4cfd:	fstp   TBYTE PTR [esp+0x50]
  fa4d01:	lea    eax,[ebx+0x45664]
  fa4d07:	mov    eax,DWORD PTR [eax]
  fa4d09:	mov    DWORD PTR [esp],eax
  fa4d0c:	call   20bfb2
  fa4d11:	mov    esi,eax
  fa4d13:	fld    TBYTE PTR [esp+0x50]
  fa4d17:	fstp   DWORD PTR [esp+0x4]
  fa4d1b:	mov    DWORD PTR [esp],esi
  fa4d1e:	mov    DWORD PTR [esp+0x8],0x0
  fa4d26:	call   177a9d1  ; UnityEngine.WaitForSeconds::.ctor
  fa4d2b:	mov    eax,DWORD PTR [ebp+0x8]
  fa4d2e:	mov    DWORD PTR [eax+0x44],esi
  fa4d31:	mov    ecx,eax
  fa4d33:	mov    al,0x1
  fa4d35:	cmp    BYTE PTR [ecx+0x48],0x0
  fa4d39:	jne    fa1f31
  fa4d3f:	mov    DWORD PTR [ecx+0x4c],0xb
  fa4d46:	jmp    fa1f31
  fa4d4b:	mov    ebx,DWORD PTR [esp+0x5c]
  fa4d4f:	call   1fbc48
  fa4d54:	call   f6e364
  fa4d59:	mov    DWORD PTR [esp+0x4],0x0
  fa4d61:	mov    DWORD PTR [esp],0x0
  fa4d68:	mov    ebx,DWORD PTR [esp+0x5c]
  fa4d6c:	call   10659dc  ; DIContainerLogic::GetPacingBalancing
  fa4d71:	xor    edi,edi
  fa4d73:	test   eax,eax
  fa4d75:	je     fa4dcb
  fa4d77:	mov    DWORD PTR [esp],eax
  fa4d7a:	mov    DWORD PTR [esp+0x4],0x0
  fa4d82:	call   78196e  ; PacingBalancing::get_TimeForFocusInituativeAndDOTS
  fa4d87:	fstp   DWORD PTR [esp+0x6c]
  fa4d8b:	movss  xmm0,DWORD PTR [esp+0x6c]
  fa4d91:	mov    eax,DWORD PTR [ebp+0x8]
  fa4d94:	movss  DWORD PTR [eax+0x34],xmm0
  fa4d99:	mov    ecx,0x1010
  fa4d9e:	jmp    fa44b2
  fa4da3:	xor    edi,edi
  fa4da5:	mov    ecx,0xcf7
  fa4daa:	mov    ebx,DWORD PTR [esp+0x5c]
  fa4dae:	jmp    fa4bce
  fa4db3:	call   1fbc48
  fa4db8:	call   f6e364
  fa4dbd:	mov    ebx,DWORD PTR [esp+0x5c]
  fa4dc1:	call   1fbc48
  fa4dc6:	call   f6e364
  fa4dcb:	call   1fbc48
  fa4dd0:	call   f6e364
  fa4dd5:	mov    ebx,DWORD PTR [esp+0x5c]
  fa4dd9:	call   1fbc48
  fa4dde:	call   f6e364
  fa4de3:	mov    ebx,esi
  fa4de5:	call   1fbc48
  fa4dea:	call   f6e364
  fa4def:	mov    ebx,DWORD PTR [esp+0x5c]
  fa4df3:	jmp    fa4de5
  fa4df5:	mov    DWORD PTR [esp],eax
  fa4df8:	call   1b9bd0
  fa4dfd:	call   f6e364
  fa4e02:	call   f6e364