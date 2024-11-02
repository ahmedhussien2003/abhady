
obj/user/mergesort_static:     file format elf32-i386


Disassembly of section .text:

00800020 <_start>:
// starts us running when we are initially loaded into a new environment.
.text
.globl _start
_start:
	// See if we were started with arguments on the stack
	mov $0, %eax
  800020:	b8 00 00 00 00       	mov    $0x0,%eax
	cmpl $USTACKTOP, %esp
  800025:	81 fc 00 e0 bf ee    	cmp    $0xeebfe000,%esp
	jne args_exist
  80002b:	75 04                	jne    800031 <args_exist>

	// If not, push dummy argc/argv arguments.
	// This happens when we are loaded by the kernel,
	// because the kernel does not know about passing arguments.
	pushl $0
  80002d:	6a 00                	push   $0x0
	pushl $0
  80002f:	6a 00                	push   $0x0

00800031 <args_exist>:

args_exist:
	call libmain
  800031:	e8 d5 06 00 00       	call   80070b <libmain>
1:      jmp 1b
  800036:	eb fe                	jmp    800036 <args_exist+0x5>

00800038 <_main>:
void Merge(int* A, int p, int q, int r);

uint32 CheckSorted(int *Elements, int NumOfElements);

void _main(void)
{
  800038:	55                   	push   %ebp
  800039:	89 e5                	mov    %esp,%ebp
  80003b:	81 ec 28 01 00 00    	sub    $0x128,%esp
	char Line[255] ;
	char Chose ;
	int numOfRep = 0;
  800041:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
	do
	{
		numOfRep++ ;
  800048:	ff 45 f0             	incl   -0x10(%ebp)
		//2012: lock the interrupt
		sys_lock_cons();
  80004b:	e8 cc 18 00 00       	call   80191c <sys_lock_cons>

		cprintf("\n");
  800050:	83 ec 0c             	sub    $0xc,%esp
  800053:	68 40 21 80 00       	push   $0x802140
  800058:	e8 b8 0a 00 00       	call   800b15 <cprintf>
  80005d:	83 c4 10             	add    $0x10,%esp
		cprintf("!!!!!!!!!!!!!!!!!!!!\n");
  800060:	83 ec 0c             	sub    $0xc,%esp
  800063:	68 42 21 80 00       	push   $0x802142
  800068:	e8 a8 0a 00 00       	call   800b15 <cprintf>
  80006d:	83 c4 10             	add    $0x10,%esp
		cprintf("!!!! MERGE SORT !!!!\n");
  800070:	83 ec 0c             	sub    $0xc,%esp
  800073:	68 58 21 80 00       	push   $0x802158
  800078:	e8 98 0a 00 00       	call   800b15 <cprintf>
  80007d:	83 c4 10             	add    $0x10,%esp
		cprintf("!!!!!!!!!!!!!!!!!!!!\n");
  800080:	83 ec 0c             	sub    $0xc,%esp
  800083:	68 42 21 80 00       	push   $0x802142
  800088:	e8 88 0a 00 00       	call   800b15 <cprintf>
  80008d:	83 c4 10             	add    $0x10,%esp
		cprintf("\n");
  800090:	83 ec 0c             	sub    $0xc,%esp
  800093:	68 40 21 80 00       	push   $0x802140
  800098:	e8 78 0a 00 00       	call   800b15 <cprintf>
  80009d:	83 c4 10             	add    $0x10,%esp
		int NumOfElements = 800000;
  8000a0:	c7 45 ec 00 35 0c 00 	movl   $0xc3500,-0x14(%ebp)
		cprintf("Enter the number of elements: %d\n", NumOfElements) ;
  8000a7:	83 ec 08             	sub    $0x8,%esp
  8000aa:	ff 75 ec             	pushl  -0x14(%ebp)
  8000ad:	68 70 21 80 00       	push   $0x802170
  8000b2:	e8 5e 0a 00 00       	call   800b15 <cprintf>
  8000b7:	83 c4 10             	add    $0x10,%esp

		cprintf("Chose the initialization method:\n") ;
  8000ba:	83 ec 0c             	sub    $0xc,%esp
  8000bd:	68 94 21 80 00       	push   $0x802194
  8000c2:	e8 4e 0a 00 00       	call   800b15 <cprintf>
  8000c7:	83 c4 10             	add    $0x10,%esp
		cprintf("a) Ascending\n") ;
  8000ca:	83 ec 0c             	sub    $0xc,%esp
  8000cd:	68 b6 21 80 00       	push   $0x8021b6
  8000d2:	e8 3e 0a 00 00       	call   800b15 <cprintf>
  8000d7:	83 c4 10             	add    $0x10,%esp
		cprintf("b) Descending\n") ;
  8000da:	83 ec 0c             	sub    $0xc,%esp
  8000dd:	68 c4 21 80 00       	push   $0x8021c4
  8000e2:	e8 2e 0a 00 00       	call   800b15 <cprintf>
  8000e7:	83 c4 10             	add    $0x10,%esp
		cprintf("c) Semi random\n");
  8000ea:	83 ec 0c             	sub    $0xc,%esp
  8000ed:	68 d3 21 80 00       	push   $0x8021d3
  8000f2:	e8 1e 0a 00 00       	call   800b15 <cprintf>
  8000f7:	83 c4 10             	add    $0x10,%esp
		do
		{
			cprintf("Select: ") ;
  8000fa:	83 ec 0c             	sub    $0xc,%esp
  8000fd:	68 e3 21 80 00       	push   $0x8021e3
  800102:	e8 0e 0a 00 00       	call   800b15 <cprintf>
  800107:	83 c4 10             	add    $0x10,%esp
			Chose = 'c' ;
  80010a:	c6 45 f7 63          	movb   $0x63,-0x9(%ebp)
			cputchar(Chose);
  80010e:	0f be 45 f7          	movsbl -0x9(%ebp),%eax
  800112:	83 ec 0c             	sub    $0xc,%esp
  800115:	50                   	push   %eax
  800116:	e8 b4 05 00 00       	call   8006cf <cputchar>
  80011b:	83 c4 10             	add    $0x10,%esp
			cputchar('\n');
  80011e:	83 ec 0c             	sub    $0xc,%esp
  800121:	6a 0a                	push   $0xa
  800123:	e8 a7 05 00 00       	call   8006cf <cputchar>
  800128:	83 c4 10             	add    $0x10,%esp
		} while (Chose != 'a' && Chose != 'b' && Chose != 'c');
  80012b:	80 7d f7 61          	cmpb   $0x61,-0x9(%ebp)
  80012f:	74 0c                	je     80013d <_main+0x105>
  800131:	80 7d f7 62          	cmpb   $0x62,-0x9(%ebp)
  800135:	74 06                	je     80013d <_main+0x105>
  800137:	80 7d f7 63          	cmpb   $0x63,-0x9(%ebp)
  80013b:	75 bd                	jne    8000fa <_main+0xc2>

		//2012: lock the interrupt
		sys_unlock_cons();
  80013d:	e8 f4 17 00 00       	call   801936 <sys_unlock_cons>

		//int *Elements = malloc(sizeof(int) * NumOfElements) ;
		int *Elements = __Elements;
  800142:	c7 45 e8 60 04 b1 00 	movl   $0xb10460,-0x18(%ebp)
		int  i ;
		switch (Chose)
  800149:	0f be 45 f7          	movsbl -0x9(%ebp),%eax
  80014d:	83 f8 62             	cmp    $0x62,%eax
  800150:	74 1d                	je     80016f <_main+0x137>
  800152:	83 f8 63             	cmp    $0x63,%eax
  800155:	74 2b                	je     800182 <_main+0x14a>
  800157:	83 f8 61             	cmp    $0x61,%eax
  80015a:	75 39                	jne    800195 <_main+0x15d>
		{
		case 'a':
			InitializeAscending(Elements, NumOfElements);
  80015c:	83 ec 08             	sub    $0x8,%esp
  80015f:	ff 75 ec             	pushl  -0x14(%ebp)
  800162:	ff 75 e8             	pushl  -0x18(%ebp)
  800165:	e8 e7 01 00 00       	call   800351 <InitializeAscending>
  80016a:	83 c4 10             	add    $0x10,%esp
			break ;
  80016d:	eb 37                	jmp    8001a6 <_main+0x16e>
		case 'b':
			InitializeIdentical(Elements, NumOfElements);
  80016f:	83 ec 08             	sub    $0x8,%esp
  800172:	ff 75 ec             	pushl  -0x14(%ebp)
  800175:	ff 75 e8             	pushl  -0x18(%ebp)
  800178:	e8 05 02 00 00       	call   800382 <InitializeIdentical>
  80017d:	83 c4 10             	add    $0x10,%esp
			break ;
  800180:	eb 24                	jmp    8001a6 <_main+0x16e>
		case 'c':
			InitializeSemiRandom(Elements, NumOfElements);
  800182:	83 ec 08             	sub    $0x8,%esp
  800185:	ff 75 ec             	pushl  -0x14(%ebp)
  800188:	ff 75 e8             	pushl  -0x18(%ebp)
  80018b:	e8 27 02 00 00       	call   8003b7 <InitializeSemiRandom>
  800190:	83 c4 10             	add    $0x10,%esp
			break ;
  800193:	eb 11                	jmp    8001a6 <_main+0x16e>
		default:
			InitializeSemiRandom(Elements, NumOfElements);
  800195:	83 ec 08             	sub    $0x8,%esp
  800198:	ff 75 ec             	pushl  -0x14(%ebp)
  80019b:	ff 75 e8             	pushl  -0x18(%ebp)
  80019e:	e8 14 02 00 00       	call   8003b7 <InitializeSemiRandom>
  8001a3:	83 c4 10             	add    $0x10,%esp
		}

		MSort(Elements, 1, NumOfElements);
  8001a6:	83 ec 04             	sub    $0x4,%esp
  8001a9:	ff 75 ec             	pushl  -0x14(%ebp)
  8001ac:	6a 01                	push   $0x1
  8001ae:	ff 75 e8             	pushl  -0x18(%ebp)
  8001b1:	e8 e0 02 00 00       	call   800496 <MSort>
  8001b6:	83 c4 10             	add    $0x10,%esp

		sys_lock_cons();
  8001b9:	e8 5e 17 00 00       	call   80191c <sys_lock_cons>
		cprintf("Sorting is Finished!!!!it'll be checked now....\n") ;
  8001be:	83 ec 0c             	sub    $0xc,%esp
  8001c1:	68 ec 21 80 00       	push   $0x8021ec
  8001c6:	e8 4a 09 00 00       	call   800b15 <cprintf>
  8001cb:	83 c4 10             	add    $0x10,%esp
		//PrintElements(Elements, NumOfElements);
		sys_unlock_cons();
  8001ce:	e8 63 17 00 00       	call   801936 <sys_unlock_cons>

		uint32 Sorted = CheckSorted(Elements, NumOfElements);
  8001d3:	83 ec 08             	sub    $0x8,%esp
  8001d6:	ff 75 ec             	pushl  -0x14(%ebp)
  8001d9:	ff 75 e8             	pushl  -0x18(%ebp)
  8001dc:	e8 c6 00 00 00       	call   8002a7 <CheckSorted>
  8001e1:	83 c4 10             	add    $0x10,%esp
  8001e4:	89 45 e4             	mov    %eax,-0x1c(%ebp)

		if(Sorted == 0) panic("The array is NOT sorted correctly") ;
  8001e7:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  8001eb:	75 14                	jne    800201 <_main+0x1c9>
  8001ed:	83 ec 04             	sub    $0x4,%esp
  8001f0:	68 20 22 80 00       	push   $0x802220
  8001f5:	6a 51                	push   $0x51
  8001f7:	68 42 22 80 00       	push   $0x802242
  8001fc:	e8 57 06 00 00       	call   800858 <_panic>
		else
		{
			sys_lock_cons();
  800201:	e8 16 17 00 00       	call   80191c <sys_lock_cons>
			cprintf("===============================================\n") ;
  800206:	83 ec 0c             	sub    $0xc,%esp
  800209:	68 5c 22 80 00       	push   $0x80225c
  80020e:	e8 02 09 00 00       	call   800b15 <cprintf>
  800213:	83 c4 10             	add    $0x10,%esp
			cprintf("Congratulations!! The array is sorted correctly\n") ;
  800216:	83 ec 0c             	sub    $0xc,%esp
  800219:	68 90 22 80 00       	push   $0x802290
  80021e:	e8 f2 08 00 00       	call   800b15 <cprintf>
  800223:	83 c4 10             	add    $0x10,%esp
			cprintf("===============================================\n\n") ;
  800226:	83 ec 0c             	sub    $0xc,%esp
  800229:	68 c4 22 80 00       	push   $0x8022c4
  80022e:	e8 e2 08 00 00       	call   800b15 <cprintf>
  800233:	83 c4 10             	add    $0x10,%esp
			sys_unlock_cons();
  800236:	e8 fb 16 00 00       	call   801936 <sys_unlock_cons>
		}

		//free(Elements) ;

		sys_lock_cons();
  80023b:	e8 dc 16 00 00       	call   80191c <sys_lock_cons>
		Chose = 0 ;
  800240:	c6 45 f7 00          	movb   $0x0,-0x9(%ebp)
		while (Chose != 'y' && Chose != 'n')
  800244:	eb 3e                	jmp    800284 <_main+0x24c>
		{
			cprintf("Do you want to repeat (y/n): ") ;
  800246:	83 ec 0c             	sub    $0xc,%esp
  800249:	68 f6 22 80 00       	push   $0x8022f6
  80024e:	e8 c2 08 00 00       	call   800b15 <cprintf>
  800253:	83 c4 10             	add    $0x10,%esp
			Chose = 'n' ;
  800256:	c6 45 f7 6e          	movb   $0x6e,-0x9(%ebp)
			cputchar(Chose);
  80025a:	0f be 45 f7          	movsbl -0x9(%ebp),%eax
  80025e:	83 ec 0c             	sub    $0xc,%esp
  800261:	50                   	push   %eax
  800262:	e8 68 04 00 00       	call   8006cf <cputchar>
  800267:	83 c4 10             	add    $0x10,%esp
			cputchar('\n');
  80026a:	83 ec 0c             	sub    $0xc,%esp
  80026d:	6a 0a                	push   $0xa
  80026f:	e8 5b 04 00 00       	call   8006cf <cputchar>
  800274:	83 c4 10             	add    $0x10,%esp
			cputchar('\n');
  800277:	83 ec 0c             	sub    $0xc,%esp
  80027a:	6a 0a                	push   $0xa
  80027c:	e8 4e 04 00 00       	call   8006cf <cputchar>
  800281:	83 c4 10             	add    $0x10,%esp

		//free(Elements) ;

		sys_lock_cons();
		Chose = 0 ;
		while (Chose != 'y' && Chose != 'n')
  800284:	80 7d f7 79          	cmpb   $0x79,-0x9(%ebp)
  800288:	74 06                	je     800290 <_main+0x258>
  80028a:	80 7d f7 6e          	cmpb   $0x6e,-0x9(%ebp)
  80028e:	75 b6                	jne    800246 <_main+0x20e>
			Chose = 'n' ;
			cputchar(Chose);
			cputchar('\n');
			cputchar('\n');
		}
		sys_unlock_cons();
  800290:	e8 a1 16 00 00       	call   801936 <sys_unlock_cons>

	} while (Chose == 'y');
  800295:	80 7d f7 79          	cmpb   $0x79,-0x9(%ebp)
  800299:	0f 84 a9 fd ff ff    	je     800048 <_main+0x10>

	//To indicate that it's completed successfully
	inctst();
  80029f:	e8 32 1a 00 00       	call   801cd6 <inctst>

}
  8002a4:	90                   	nop
  8002a5:	c9                   	leave  
  8002a6:	c3                   	ret    

008002a7 <CheckSorted>:


uint32 CheckSorted(int *Elements, int NumOfElements)
{
  8002a7:	55                   	push   %ebp
  8002a8:	89 e5                	mov    %esp,%ebp
  8002aa:	83 ec 10             	sub    $0x10,%esp
	uint32 Sorted = 1 ;
  8002ad:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)
	int i ;
	for (i = 0 ; i < NumOfElements - 1; i++)
  8002b4:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
  8002bb:	eb 33                	jmp    8002f0 <CheckSorted+0x49>
	{
		if (Elements[i] > Elements[i+1])
  8002bd:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8002c0:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  8002c7:	8b 45 08             	mov    0x8(%ebp),%eax
  8002ca:	01 d0                	add    %edx,%eax
  8002cc:	8b 10                	mov    (%eax),%edx
  8002ce:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8002d1:	40                   	inc    %eax
  8002d2:	8d 0c 85 00 00 00 00 	lea    0x0(,%eax,4),%ecx
  8002d9:	8b 45 08             	mov    0x8(%ebp),%eax
  8002dc:	01 c8                	add    %ecx,%eax
  8002de:	8b 00                	mov    (%eax),%eax
  8002e0:	39 c2                	cmp    %eax,%edx
  8002e2:	7e 09                	jle    8002ed <CheckSorted+0x46>
		{
			Sorted = 0 ;
  8002e4:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
			break;
  8002eb:	eb 0c                	jmp    8002f9 <CheckSorted+0x52>

uint32 CheckSorted(int *Elements, int NumOfElements)
{
	uint32 Sorted = 1 ;
	int i ;
	for (i = 0 ; i < NumOfElements - 1; i++)
  8002ed:	ff 45 f8             	incl   -0x8(%ebp)
  8002f0:	8b 45 0c             	mov    0xc(%ebp),%eax
  8002f3:	48                   	dec    %eax
  8002f4:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  8002f7:	7f c4                	jg     8002bd <CheckSorted+0x16>
		{
			Sorted = 0 ;
			break;
		}
	}
	return Sorted ;
  8002f9:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  8002fc:	c9                   	leave  
  8002fd:	c3                   	ret    

008002fe <Swap>:

///Private Functions


void Swap(int *Elements, int First, int Second)
{
  8002fe:	55                   	push   %ebp
  8002ff:	89 e5                	mov    %esp,%ebp
  800301:	83 ec 10             	sub    $0x10,%esp
	int Tmp = Elements[First] ;
  800304:	8b 45 0c             	mov    0xc(%ebp),%eax
  800307:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  80030e:	8b 45 08             	mov    0x8(%ebp),%eax
  800311:	01 d0                	add    %edx,%eax
  800313:	8b 00                	mov    (%eax),%eax
  800315:	89 45 fc             	mov    %eax,-0x4(%ebp)
	Elements[First] = Elements[Second] ;
  800318:	8b 45 0c             	mov    0xc(%ebp),%eax
  80031b:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  800322:	8b 45 08             	mov    0x8(%ebp),%eax
  800325:	01 c2                	add    %eax,%edx
  800327:	8b 45 10             	mov    0x10(%ebp),%eax
  80032a:	8d 0c 85 00 00 00 00 	lea    0x0(,%eax,4),%ecx
  800331:	8b 45 08             	mov    0x8(%ebp),%eax
  800334:	01 c8                	add    %ecx,%eax
  800336:	8b 00                	mov    (%eax),%eax
  800338:	89 02                	mov    %eax,(%edx)
	Elements[Second] = Tmp ;
  80033a:	8b 45 10             	mov    0x10(%ebp),%eax
  80033d:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  800344:	8b 45 08             	mov    0x8(%ebp),%eax
  800347:	01 c2                	add    %eax,%edx
  800349:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80034c:	89 02                	mov    %eax,(%edx)
}
  80034e:	90                   	nop
  80034f:	c9                   	leave  
  800350:	c3                   	ret    

00800351 <InitializeAscending>:

void InitializeAscending(int *Elements, int NumOfElements)
{
  800351:	55                   	push   %ebp
  800352:	89 e5                	mov    %esp,%ebp
  800354:	83 ec 10             	sub    $0x10,%esp
	int i ;
	for (i = 0 ; i < NumOfElements ; i++)
  800357:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  80035e:	eb 17                	jmp    800377 <InitializeAscending+0x26>
	{
		(Elements)[i] = i ;
  800360:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800363:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  80036a:	8b 45 08             	mov    0x8(%ebp),%eax
  80036d:	01 c2                	add    %eax,%edx
  80036f:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800372:	89 02                	mov    %eax,(%edx)
}

void InitializeAscending(int *Elements, int NumOfElements)
{
	int i ;
	for (i = 0 ; i < NumOfElements ; i++)
  800374:	ff 45 fc             	incl   -0x4(%ebp)
  800377:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80037a:	3b 45 0c             	cmp    0xc(%ebp),%eax
  80037d:	7c e1                	jl     800360 <InitializeAscending+0xf>
	{
		(Elements)[i] = i ;
	}

}
  80037f:	90                   	nop
  800380:	c9                   	leave  
  800381:	c3                   	ret    

00800382 <InitializeIdentical>:

void InitializeIdentical(int *Elements, int NumOfElements)
{
  800382:	55                   	push   %ebp
  800383:	89 e5                	mov    %esp,%ebp
  800385:	83 ec 10             	sub    $0x10,%esp
	int i ;
	for (i = 0 ; i < NumOfElements ; i++)
  800388:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  80038f:	eb 1b                	jmp    8003ac <InitializeIdentical+0x2a>
	{
		Elements[i] = NumOfElements - i - 1 ;
  800391:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800394:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  80039b:	8b 45 08             	mov    0x8(%ebp),%eax
  80039e:	01 c2                	add    %eax,%edx
  8003a0:	8b 45 0c             	mov    0xc(%ebp),%eax
  8003a3:	2b 45 fc             	sub    -0x4(%ebp),%eax
  8003a6:	48                   	dec    %eax
  8003a7:	89 02                	mov    %eax,(%edx)
}

void InitializeIdentical(int *Elements, int NumOfElements)
{
	int i ;
	for (i = 0 ; i < NumOfElements ; i++)
  8003a9:	ff 45 fc             	incl   -0x4(%ebp)
  8003ac:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8003af:	3b 45 0c             	cmp    0xc(%ebp),%eax
  8003b2:	7c dd                	jl     800391 <InitializeIdentical+0xf>
	{
		Elements[i] = NumOfElements - i - 1 ;
	}

}
  8003b4:	90                   	nop
  8003b5:	c9                   	leave  
  8003b6:	c3                   	ret    

008003b7 <InitializeSemiRandom>:

void InitializeSemiRandom(int *Elements, int NumOfElements)
{
  8003b7:	55                   	push   %ebp
  8003b8:	89 e5                	mov    %esp,%ebp
  8003ba:	83 ec 10             	sub    $0x10,%esp
	int i ;
	int Repetition = NumOfElements / 3 ;
  8003bd:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  8003c0:	b8 56 55 55 55       	mov    $0x55555556,%eax
  8003c5:	f7 e9                	imul   %ecx
  8003c7:	c1 f9 1f             	sar    $0x1f,%ecx
  8003ca:	89 d0                	mov    %edx,%eax
  8003cc:	29 c8                	sub    %ecx,%eax
  8003ce:	89 45 f8             	mov    %eax,-0x8(%ebp)
	if (Repetition == 0)
  8003d1:	83 7d f8 00          	cmpl   $0x0,-0x8(%ebp)
  8003d5:	75 07                	jne    8003de <InitializeSemiRandom+0x27>
			Repetition = 3;
  8003d7:	c7 45 f8 03 00 00 00 	movl   $0x3,-0x8(%ebp)
	for (i = 0 ; i < NumOfElements ; i++)
  8003de:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  8003e5:	eb 1e                	jmp    800405 <InitializeSemiRandom+0x4e>
	{
		Elements[i] = i % Repetition ;
  8003e7:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8003ea:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  8003f1:	8b 45 08             	mov    0x8(%ebp),%eax
  8003f4:	8d 0c 02             	lea    (%edx,%eax,1),%ecx
  8003f7:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8003fa:	99                   	cltd   
  8003fb:	f7 7d f8             	idivl  -0x8(%ebp)
  8003fe:	89 d0                	mov    %edx,%eax
  800400:	89 01                	mov    %eax,(%ecx)
{
	int i ;
	int Repetition = NumOfElements / 3 ;
	if (Repetition == 0)
			Repetition = 3;
	for (i = 0 ; i < NumOfElements ; i++)
  800402:	ff 45 fc             	incl   -0x4(%ebp)
  800405:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800408:	3b 45 0c             	cmp    0xc(%ebp),%eax
  80040b:	7c da                	jl     8003e7 <InitializeSemiRandom+0x30>
	{
		Elements[i] = i % Repetition ;
		//	cprintf("i=%d\n",i);
	}

}
  80040d:	90                   	nop
  80040e:	c9                   	leave  
  80040f:	c3                   	ret    

00800410 <PrintElements>:

void PrintElements(int *Elements, int NumOfElements)
{
  800410:	55                   	push   %ebp
  800411:	89 e5                	mov    %esp,%ebp
  800413:	83 ec 18             	sub    $0x18,%esp
	int i ;
	int NumsPerLine = 20 ;
  800416:	c7 45 f0 14 00 00 00 	movl   $0x14,-0x10(%ebp)
	for (i = 0 ; i < NumOfElements-1 ; i++)
  80041d:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
  800424:	eb 42                	jmp    800468 <PrintElements+0x58>
	{
		if (i%NumsPerLine == 0)
  800426:	8b 45 f4             	mov    -0xc(%ebp),%eax
  800429:	99                   	cltd   
  80042a:	f7 7d f0             	idivl  -0x10(%ebp)
  80042d:	89 d0                	mov    %edx,%eax
  80042f:	85 c0                	test   %eax,%eax
  800431:	75 10                	jne    800443 <PrintElements+0x33>
			cprintf("\n");
  800433:	83 ec 0c             	sub    $0xc,%esp
  800436:	68 40 21 80 00       	push   $0x802140
  80043b:	e8 d5 06 00 00       	call   800b15 <cprintf>
  800440:	83 c4 10             	add    $0x10,%esp
		cprintf("%d, ",Elements[i]);
  800443:	8b 45 f4             	mov    -0xc(%ebp),%eax
  800446:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  80044d:	8b 45 08             	mov    0x8(%ebp),%eax
  800450:	01 d0                	add    %edx,%eax
  800452:	8b 00                	mov    (%eax),%eax
  800454:	83 ec 08             	sub    $0x8,%esp
  800457:	50                   	push   %eax
  800458:	68 14 23 80 00       	push   $0x802314
  80045d:	e8 b3 06 00 00       	call   800b15 <cprintf>
  800462:	83 c4 10             	add    $0x10,%esp

void PrintElements(int *Elements, int NumOfElements)
{
	int i ;
	int NumsPerLine = 20 ;
	for (i = 0 ; i < NumOfElements-1 ; i++)
  800465:	ff 45 f4             	incl   -0xc(%ebp)
  800468:	8b 45 0c             	mov    0xc(%ebp),%eax
  80046b:	48                   	dec    %eax
  80046c:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  80046f:	7f b5                	jg     800426 <PrintElements+0x16>
	{
		if (i%NumsPerLine == 0)
			cprintf("\n");
		cprintf("%d, ",Elements[i]);
	}
	cprintf("%d\n",Elements[i]);
  800471:	8b 45 f4             	mov    -0xc(%ebp),%eax
  800474:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  80047b:	8b 45 08             	mov    0x8(%ebp),%eax
  80047e:	01 d0                	add    %edx,%eax
  800480:	8b 00                	mov    (%eax),%eax
  800482:	83 ec 08             	sub    $0x8,%esp
  800485:	50                   	push   %eax
  800486:	68 19 23 80 00       	push   $0x802319
  80048b:	e8 85 06 00 00       	call   800b15 <cprintf>
  800490:	83 c4 10             	add    $0x10,%esp

}
  800493:	90                   	nop
  800494:	c9                   	leave  
  800495:	c3                   	ret    

00800496 <MSort>:


void MSort(int* A, int p, int r)
{
  800496:	55                   	push   %ebp
  800497:	89 e5                	mov    %esp,%ebp
  800499:	83 ec 18             	sub    $0x18,%esp
	if (p >= r)
  80049c:	8b 45 0c             	mov    0xc(%ebp),%eax
  80049f:	3b 45 10             	cmp    0x10(%ebp),%eax
  8004a2:	7d 54                	jge    8004f8 <MSort+0x62>
	{
		return;
	}

	int q = (p + r) / 2;
  8004a4:	8b 55 0c             	mov    0xc(%ebp),%edx
  8004a7:	8b 45 10             	mov    0x10(%ebp),%eax
  8004aa:	01 d0                	add    %edx,%eax
  8004ac:	89 c2                	mov    %eax,%edx
  8004ae:	c1 ea 1f             	shr    $0x1f,%edx
  8004b1:	01 d0                	add    %edx,%eax
  8004b3:	d1 f8                	sar    %eax
  8004b5:	89 45 f4             	mov    %eax,-0xc(%ebp)

	MSort(A, p, q);
  8004b8:	83 ec 04             	sub    $0x4,%esp
  8004bb:	ff 75 f4             	pushl  -0xc(%ebp)
  8004be:	ff 75 0c             	pushl  0xc(%ebp)
  8004c1:	ff 75 08             	pushl  0x8(%ebp)
  8004c4:	e8 cd ff ff ff       	call   800496 <MSort>
  8004c9:	83 c4 10             	add    $0x10,%esp

	MSort(A, q + 1, r);
  8004cc:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8004cf:	40                   	inc    %eax
  8004d0:	83 ec 04             	sub    $0x4,%esp
  8004d3:	ff 75 10             	pushl  0x10(%ebp)
  8004d6:	50                   	push   %eax
  8004d7:	ff 75 08             	pushl  0x8(%ebp)
  8004da:	e8 b7 ff ff ff       	call   800496 <MSort>
  8004df:	83 c4 10             	add    $0x10,%esp

	Merge(A, p, q, r);
  8004e2:	ff 75 10             	pushl  0x10(%ebp)
  8004e5:	ff 75 f4             	pushl  -0xc(%ebp)
  8004e8:	ff 75 0c             	pushl  0xc(%ebp)
  8004eb:	ff 75 08             	pushl  0x8(%ebp)
  8004ee:	e8 08 00 00 00       	call   8004fb <Merge>
  8004f3:	83 c4 10             	add    $0x10,%esp
  8004f6:	eb 01                	jmp    8004f9 <MSort+0x63>

void MSort(int* A, int p, int r)
{
	if (p >= r)
	{
		return;
  8004f8:	90                   	nop

	MSort(A, q + 1, r);

	Merge(A, p, q, r);

}
  8004f9:	c9                   	leave  
  8004fa:	c3                   	ret    

008004fb <Merge>:

void Merge(int* A, int p, int q, int r)
{
  8004fb:	55                   	push   %ebp
  8004fc:	89 e5                	mov    %esp,%ebp
  8004fe:	83 ec 30             	sub    $0x30,%esp
	int leftCapacity = q - p + 1;
  800501:	8b 45 10             	mov    0x10(%ebp),%eax
  800504:	2b 45 0c             	sub    0xc(%ebp),%eax
  800507:	40                   	inc    %eax
  800508:	89 45 e8             	mov    %eax,-0x18(%ebp)

	int rightCapacity = r - q;
  80050b:	8b 45 14             	mov    0x14(%ebp),%eax
  80050e:	2b 45 10             	sub    0x10(%ebp),%eax
  800511:	89 45 e4             	mov    %eax,-0x1c(%ebp)

	int leftIndex = 0;
  800514:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)

	int rightIndex = 0;
  80051b:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)

	//int* Left = malloc(sizeof(int) * leftCapacity);
	int* Left = __Left ;
  800522:	c7 45 e0 40 30 80 00 	movl   $0x803040,-0x20(%ebp)
	int* Right = __Right;
  800529:	c7 45 dc 60 d8 e1 00 	movl   $0xe1d860,-0x24(%ebp)

	//	int Left[5000] ;
	//	int Right[5000] ;

	int i, j, k;
	for (i = 0; i < leftCapacity; i++)
  800530:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
  800537:	eb 2f                	jmp    800568 <Merge+0x6d>
	{
		Left[i] = A[p + i - 1];
  800539:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80053c:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  800543:	8b 45 e0             	mov    -0x20(%ebp),%eax
  800546:	01 c2                	add    %eax,%edx
  800548:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  80054b:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80054e:	01 c8                	add    %ecx,%eax
  800550:	05 ff ff ff 3f       	add    $0x3fffffff,%eax
  800555:	8d 0c 85 00 00 00 00 	lea    0x0(,%eax,4),%ecx
  80055c:	8b 45 08             	mov    0x8(%ebp),%eax
  80055f:	01 c8                	add    %ecx,%eax
  800561:	8b 00                	mov    (%eax),%eax
  800563:	89 02                	mov    %eax,(%edx)

	//	int Left[5000] ;
	//	int Right[5000] ;

	int i, j, k;
	for (i = 0; i < leftCapacity; i++)
  800565:	ff 45 f4             	incl   -0xc(%ebp)
  800568:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80056b:	3b 45 e8             	cmp    -0x18(%ebp),%eax
  80056e:	7c c9                	jl     800539 <Merge+0x3e>
	{
		Left[i] = A[p + i - 1];
	}
	for (j = 0; j < rightCapacity; j++)
  800570:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  800577:	eb 2a                	jmp    8005a3 <Merge+0xa8>
	{
		Right[j] = A[q + j];
  800579:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80057c:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  800583:	8b 45 dc             	mov    -0x24(%ebp),%eax
  800586:	01 c2                	add    %eax,%edx
  800588:	8b 4d 10             	mov    0x10(%ebp),%ecx
  80058b:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80058e:	01 c8                	add    %ecx,%eax
  800590:	8d 0c 85 00 00 00 00 	lea    0x0(,%eax,4),%ecx
  800597:	8b 45 08             	mov    0x8(%ebp),%eax
  80059a:	01 c8                	add    %ecx,%eax
  80059c:	8b 00                	mov    (%eax),%eax
  80059e:	89 02                	mov    %eax,(%edx)
	int i, j, k;
	for (i = 0; i < leftCapacity; i++)
	{
		Left[i] = A[p + i - 1];
	}
	for (j = 0; j < rightCapacity; j++)
  8005a0:	ff 45 f0             	incl   -0x10(%ebp)
  8005a3:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8005a6:	3b 45 e4             	cmp    -0x1c(%ebp),%eax
  8005a9:	7c ce                	jl     800579 <Merge+0x7e>
	{
		Right[j] = A[q + j];
	}

	for ( k = p; k <= r; k++)
  8005ab:	8b 45 0c             	mov    0xc(%ebp),%eax
  8005ae:	89 45 ec             	mov    %eax,-0x14(%ebp)
  8005b1:	e9 0a 01 00 00       	jmp    8006c0 <Merge+0x1c5>
	{
		if (leftIndex < leftCapacity && rightIndex < rightCapacity)
  8005b6:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8005b9:	3b 45 e8             	cmp    -0x18(%ebp),%eax
  8005bc:	0f 8d 95 00 00 00    	jge    800657 <Merge+0x15c>
  8005c2:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8005c5:	3b 45 e4             	cmp    -0x1c(%ebp),%eax
  8005c8:	0f 8d 89 00 00 00    	jge    800657 <Merge+0x15c>
		{
			if (Left[leftIndex] < Right[rightIndex] )
  8005ce:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8005d1:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  8005d8:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8005db:	01 d0                	add    %edx,%eax
  8005dd:	8b 10                	mov    (%eax),%edx
  8005df:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8005e2:	8d 0c 85 00 00 00 00 	lea    0x0(,%eax,4),%ecx
  8005e9:	8b 45 dc             	mov    -0x24(%ebp),%eax
  8005ec:	01 c8                	add    %ecx,%eax
  8005ee:	8b 00                	mov    (%eax),%eax
  8005f0:	39 c2                	cmp    %eax,%edx
  8005f2:	7d 33                	jge    800627 <Merge+0x12c>
			{
				A[k - 1] = Left[leftIndex++];
  8005f4:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8005f7:	05 ff ff ff 3f       	add    $0x3fffffff,%eax
  8005fc:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  800603:	8b 45 08             	mov    0x8(%ebp),%eax
  800606:	8d 0c 02             	lea    (%edx,%eax,1),%ecx
  800609:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80060c:	8d 50 01             	lea    0x1(%eax),%edx
  80060f:	89 55 fc             	mov    %edx,-0x4(%ebp)
  800612:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  800619:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80061c:	01 d0                	add    %edx,%eax
  80061e:	8b 00                	mov    (%eax),%eax
  800620:	89 01                	mov    %eax,(%ecx)

	for ( k = p; k <= r; k++)
	{
		if (leftIndex < leftCapacity && rightIndex < rightCapacity)
		{
			if (Left[leftIndex] < Right[rightIndex] )
  800622:	e9 96 00 00 00       	jmp    8006bd <Merge+0x1c2>
			{
				A[k - 1] = Left[leftIndex++];
			}
			else
			{
				A[k - 1] = Right[rightIndex++];
  800627:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80062a:	05 ff ff ff 3f       	add    $0x3fffffff,%eax
  80062f:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  800636:	8b 45 08             	mov    0x8(%ebp),%eax
  800639:	8d 0c 02             	lea    (%edx,%eax,1),%ecx
  80063c:	8b 45 f8             	mov    -0x8(%ebp),%eax
  80063f:	8d 50 01             	lea    0x1(%eax),%edx
  800642:	89 55 f8             	mov    %edx,-0x8(%ebp)
  800645:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  80064c:	8b 45 dc             	mov    -0x24(%ebp),%eax
  80064f:	01 d0                	add    %edx,%eax
  800651:	8b 00                	mov    (%eax),%eax
  800653:	89 01                	mov    %eax,(%ecx)

	for ( k = p; k <= r; k++)
	{
		if (leftIndex < leftCapacity && rightIndex < rightCapacity)
		{
			if (Left[leftIndex] < Right[rightIndex] )
  800655:	eb 66                	jmp    8006bd <Merge+0x1c2>
			else
			{
				A[k - 1] = Right[rightIndex++];
			}
		}
		else if (leftIndex < leftCapacity)
  800657:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80065a:	3b 45 e8             	cmp    -0x18(%ebp),%eax
  80065d:	7d 30                	jge    80068f <Merge+0x194>
		{
			A[k - 1] = Left[leftIndex++];
  80065f:	8b 45 ec             	mov    -0x14(%ebp),%eax
  800662:	05 ff ff ff 3f       	add    $0x3fffffff,%eax
  800667:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  80066e:	8b 45 08             	mov    0x8(%ebp),%eax
  800671:	8d 0c 02             	lea    (%edx,%eax,1),%ecx
  800674:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800677:	8d 50 01             	lea    0x1(%eax),%edx
  80067a:	89 55 fc             	mov    %edx,-0x4(%ebp)
  80067d:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  800684:	8b 45 e0             	mov    -0x20(%ebp),%eax
  800687:	01 d0                	add    %edx,%eax
  800689:	8b 00                	mov    (%eax),%eax
  80068b:	89 01                	mov    %eax,(%ecx)
  80068d:	eb 2e                	jmp    8006bd <Merge+0x1c2>
		}
		else
		{
			A[k - 1] = Right[rightIndex++];
  80068f:	8b 45 ec             	mov    -0x14(%ebp),%eax
  800692:	05 ff ff ff 3f       	add    $0x3fffffff,%eax
  800697:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  80069e:	8b 45 08             	mov    0x8(%ebp),%eax
  8006a1:	8d 0c 02             	lea    (%edx,%eax,1),%ecx
  8006a4:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8006a7:	8d 50 01             	lea    0x1(%eax),%edx
  8006aa:	89 55 f8             	mov    %edx,-0x8(%ebp)
  8006ad:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  8006b4:	8b 45 dc             	mov    -0x24(%ebp),%eax
  8006b7:	01 d0                	add    %edx,%eax
  8006b9:	8b 00                	mov    (%eax),%eax
  8006bb:	89 01                	mov    %eax,(%ecx)
	for (j = 0; j < rightCapacity; j++)
	{
		Right[j] = A[q + j];
	}

	for ( k = p; k <= r; k++)
  8006bd:	ff 45 ec             	incl   -0x14(%ebp)
  8006c0:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8006c3:	3b 45 14             	cmp    0x14(%ebp),%eax
  8006c6:	0f 8e ea fe ff ff    	jle    8005b6 <Merge+0xbb>
		{
			A[k - 1] = Right[rightIndex++];
		}
	}

}
  8006cc:	90                   	nop
  8006cd:	c9                   	leave  
  8006ce:	c3                   	ret    

008006cf <cputchar>:
#include <inc/lib.h>


void
cputchar(int ch)
{
  8006cf:	55                   	push   %ebp
  8006d0:	89 e5                	mov    %esp,%ebp
  8006d2:	83 ec 18             	sub    $0x18,%esp
	char c = ch;
  8006d5:	8b 45 08             	mov    0x8(%ebp),%eax
  8006d8:	88 45 f7             	mov    %al,-0x9(%ebp)

	// Unlike standard Unix's putchar,
	// the cputchar function _always_ outputs to the system console.
	//sys_cputs(&c, 1);

	sys_cputc(c);
  8006db:	0f be 45 f7          	movsbl -0x9(%ebp),%eax
  8006df:	83 ec 0c             	sub    $0xc,%esp
  8006e2:	50                   	push   %eax
  8006e3:	e8 7f 13 00 00       	call   801a67 <sys_cputc>
  8006e8:	83 c4 10             	add    $0x10,%esp
}
  8006eb:	90                   	nop
  8006ec:	c9                   	leave  
  8006ed:	c3                   	ret    

008006ee <getchar>:


int
getchar(void)
{
  8006ee:	55                   	push   %ebp
  8006ef:	89 e5                	mov    %esp,%ebp
  8006f1:	83 ec 18             	sub    $0x18,%esp
	int c =sys_cgetc();
  8006f4:	e8 0a 12 00 00       	call   801903 <sys_cgetc>
  8006f9:	89 45 f4             	mov    %eax,-0xc(%ebp)
	return c;
  8006fc:	8b 45 f4             	mov    -0xc(%ebp),%eax
}
  8006ff:	c9                   	leave  
  800700:	c3                   	ret    

00800701 <iscons>:

int iscons(int fdnum)
{
  800701:	55                   	push   %ebp
  800702:	89 e5                	mov    %esp,%ebp
	// used by readline
	return 1;
  800704:	b8 01 00 00 00       	mov    $0x1,%eax
}
  800709:	5d                   	pop    %ebp
  80070a:	c3                   	ret    

0080070b <libmain>:

volatile struct Env *myEnv = NULL;
volatile char *binaryname = "(PROGRAM NAME UNKNOWN)";
void
libmain(int argc, char **argv)
{
  80070b:	55                   	push   %ebp
  80070c:	89 e5                	mov    %esp,%ebp
  80070e:	83 ec 18             	sub    $0x18,%esp
	int envIndex = sys_getenvindex();
  800711:	e8 82 14 00 00       	call   801b98 <sys_getenvindex>
  800716:	89 45 f4             	mov    %eax,-0xc(%ebp)

	myEnv = &(envs[envIndex]);
  800719:	8b 55 f4             	mov    -0xc(%ebp),%edx
  80071c:	89 d0                	mov    %edx,%eax
  80071e:	c1 e0 06             	shl    $0x6,%eax
  800721:	29 d0                	sub    %edx,%eax
  800723:	c1 e0 02             	shl    $0x2,%eax
  800726:	01 d0                	add    %edx,%eax
  800728:	8d 0c 85 00 00 00 00 	lea    0x0(,%eax,4),%ecx
  80072f:	01 c8                	add    %ecx,%eax
  800731:	c1 e0 03             	shl    $0x3,%eax
  800734:	01 d0                	add    %edx,%eax
  800736:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  80073d:	29 c2                	sub    %eax,%edx
  80073f:	8d 04 95 00 00 00 00 	lea    0x0(,%edx,4),%eax
  800746:	89 c2                	mov    %eax,%edx
  800748:	8d 82 00 00 c0 ee    	lea    -0x11400000(%edx),%eax
  80074e:	a3 20 30 80 00       	mov    %eax,0x803020

	//SET THE PROGRAM NAME
	if (myEnv->prog_name[0] != '\0')
  800753:	a1 20 30 80 00       	mov    0x803020,%eax
  800758:	8a 40 20             	mov    0x20(%eax),%al
  80075b:	84 c0                	test   %al,%al
  80075d:	74 0d                	je     80076c <libmain+0x61>
		binaryname = myEnv->prog_name;
  80075f:	a1 20 30 80 00       	mov    0x803020,%eax
  800764:	83 c0 20             	add    $0x20,%eax
  800767:	a3 00 30 80 00       	mov    %eax,0x803000

	// set env to point at our env structure in envs[].
	// env = envs;

	// save the name of the program so that panic() can use it
	if (argc > 0)
  80076c:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  800770:	7e 0a                	jle    80077c <libmain+0x71>
		binaryname = argv[0];
  800772:	8b 45 0c             	mov    0xc(%ebp),%eax
  800775:	8b 00                	mov    (%eax),%eax
  800777:	a3 00 30 80 00       	mov    %eax,0x803000

	// call user main routine
	_main(argc, argv);
  80077c:	83 ec 08             	sub    $0x8,%esp
  80077f:	ff 75 0c             	pushl  0xc(%ebp)
  800782:	ff 75 08             	pushl  0x8(%ebp)
  800785:	e8 ae f8 ff ff       	call   800038 <_main>
  80078a:	83 c4 10             	add    $0x10,%esp



	//	sys_lock_cons();
	sys_lock_cons();
  80078d:	e8 8a 11 00 00       	call   80191c <sys_lock_cons>
	{
		cprintf("**************************************\n");
  800792:	83 ec 0c             	sub    $0xc,%esp
  800795:	68 38 23 80 00       	push   $0x802338
  80079a:	e8 76 03 00 00       	call   800b15 <cprintf>
  80079f:	83 c4 10             	add    $0x10,%esp
		cprintf("Num of PAGE faults = %d, modif = %d\n", myEnv->pageFaultsCounter, myEnv->nModifiedPages);
  8007a2:	a1 20 30 80 00       	mov    0x803020,%eax
  8007a7:	8b 90 50 da 01 00    	mov    0x1da50(%eax),%edx
  8007ad:	a1 20 30 80 00       	mov    0x803020,%eax
  8007b2:	8b 80 40 da 01 00    	mov    0x1da40(%eax),%eax
  8007b8:	83 ec 04             	sub    $0x4,%esp
  8007bb:	52                   	push   %edx
  8007bc:	50                   	push   %eax
  8007bd:	68 60 23 80 00       	push   $0x802360
  8007c2:	e8 4e 03 00 00       	call   800b15 <cprintf>
  8007c7:	83 c4 10             	add    $0x10,%esp
		cprintf("# PAGE IN (from disk) = %d, # PAGE OUT (on disk) = %d, # NEW PAGE ADDED (on disk) = %d\n", myEnv->nPageIn, myEnv->nPageOut,myEnv->nNewPageAdded);
  8007ca:	a1 20 30 80 00       	mov    0x803020,%eax
  8007cf:	8b 88 64 da 01 00    	mov    0x1da64(%eax),%ecx
  8007d5:	a1 20 30 80 00       	mov    0x803020,%eax
  8007da:	8b 90 60 da 01 00    	mov    0x1da60(%eax),%edx
  8007e0:	a1 20 30 80 00       	mov    0x803020,%eax
  8007e5:	8b 80 5c da 01 00    	mov    0x1da5c(%eax),%eax
  8007eb:	51                   	push   %ecx
  8007ec:	52                   	push   %edx
  8007ed:	50                   	push   %eax
  8007ee:	68 88 23 80 00       	push   $0x802388
  8007f3:	e8 1d 03 00 00       	call   800b15 <cprintf>
  8007f8:	83 c4 10             	add    $0x10,%esp
		//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
		cprintf("Num of clocks = %d\n", myEnv->nClocks);
  8007fb:	a1 20 30 80 00       	mov    0x803020,%eax
  800800:	8b 80 68 da 01 00    	mov    0x1da68(%eax),%eax
  800806:	83 ec 08             	sub    $0x8,%esp
  800809:	50                   	push   %eax
  80080a:	68 e0 23 80 00       	push   $0x8023e0
  80080f:	e8 01 03 00 00       	call   800b15 <cprintf>
  800814:	83 c4 10             	add    $0x10,%esp
		cprintf("**************************************\n");
  800817:	83 ec 0c             	sub    $0xc,%esp
  80081a:	68 38 23 80 00       	push   $0x802338
  80081f:	e8 f1 02 00 00       	call   800b15 <cprintf>
  800824:	83 c4 10             	add    $0x10,%esp
	}
	sys_unlock_cons();
  800827:	e8 0a 11 00 00       	call   801936 <sys_unlock_cons>
//	sys_unlock_cons();

	// exit gracefully
	exit();
  80082c:	e8 19 00 00 00       	call   80084a <exit>
}
  800831:	90                   	nop
  800832:	c9                   	leave  
  800833:	c3                   	ret    

00800834 <destroy>:

#include <inc/lib.h>

void
destroy(void)
{
  800834:	55                   	push   %ebp
  800835:	89 e5                	mov    %esp,%ebp
  800837:	83 ec 08             	sub    $0x8,%esp
	sys_destroy_env(0);
  80083a:	83 ec 0c             	sub    $0xc,%esp
  80083d:	6a 00                	push   $0x0
  80083f:	e8 20 13 00 00       	call   801b64 <sys_destroy_env>
  800844:	83 c4 10             	add    $0x10,%esp
}
  800847:	90                   	nop
  800848:	c9                   	leave  
  800849:	c3                   	ret    

0080084a <exit>:

void
exit(void)
{
  80084a:	55                   	push   %ebp
  80084b:	89 e5                	mov    %esp,%ebp
  80084d:	83 ec 08             	sub    $0x8,%esp
	sys_exit_env();
  800850:	e8 75 13 00 00       	call   801bca <sys_exit_env>
}
  800855:	90                   	nop
  800856:	c9                   	leave  
  800857:	c3                   	ret    

00800858 <_panic>:
 * It prints "panic: <message>", then causes a breakpoint exception,
 * which causes FOS to enter the FOS kernel monitor.
 */
void
_panic(const char *file, int line, const char *fmt,...)
{
  800858:	55                   	push   %ebp
  800859:	89 e5                	mov    %esp,%ebp
  80085b:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	va_start(ap, fmt);
  80085e:	8d 45 10             	lea    0x10(%ebp),%eax
  800861:	83 c0 04             	add    $0x4,%eax
  800864:	89 45 f4             	mov    %eax,-0xc(%ebp)
	// Print the panic message
	if (argv0)
  800867:	a1 64 ac 12 01       	mov    0x112ac64,%eax
  80086c:	85 c0                	test   %eax,%eax
  80086e:	74 16                	je     800886 <_panic+0x2e>
		cprintf("%s: ", argv0);
  800870:	a1 64 ac 12 01       	mov    0x112ac64,%eax
  800875:	83 ec 08             	sub    $0x8,%esp
  800878:	50                   	push   %eax
  800879:	68 f4 23 80 00       	push   $0x8023f4
  80087e:	e8 92 02 00 00       	call   800b15 <cprintf>
  800883:	83 c4 10             	add    $0x10,%esp
	cprintf("user panic in %s at %s:%d: ", binaryname, file, line);
  800886:	a1 00 30 80 00       	mov    0x803000,%eax
  80088b:	ff 75 0c             	pushl  0xc(%ebp)
  80088e:	ff 75 08             	pushl  0x8(%ebp)
  800891:	50                   	push   %eax
  800892:	68 f9 23 80 00       	push   $0x8023f9
  800897:	e8 79 02 00 00       	call   800b15 <cprintf>
  80089c:	83 c4 10             	add    $0x10,%esp
	vcprintf(fmt, ap);
  80089f:	8b 45 10             	mov    0x10(%ebp),%eax
  8008a2:	83 ec 08             	sub    $0x8,%esp
  8008a5:	ff 75 f4             	pushl  -0xc(%ebp)
  8008a8:	50                   	push   %eax
  8008a9:	e8 fc 01 00 00       	call   800aaa <vcprintf>
  8008ae:	83 c4 10             	add    $0x10,%esp
	vcprintf("\n", NULL);
  8008b1:	83 ec 08             	sub    $0x8,%esp
  8008b4:	6a 00                	push   $0x0
  8008b6:	68 15 24 80 00       	push   $0x802415
  8008bb:	e8 ea 01 00 00       	call   800aaa <vcprintf>
  8008c0:	83 c4 10             	add    $0x10,%esp
	// Cause a breakpoint exception
//	while (1);
//		asm volatile("int3");

	//2013: exit the panic env only
	exit() ;
  8008c3:	e8 82 ff ff ff       	call   80084a <exit>

	// should not return here
	while (1) ;
  8008c8:	eb fe                	jmp    8008c8 <_panic+0x70>

008008ca <CheckWSArrayWithoutLastIndex>:
}

void CheckWSArrayWithoutLastIndex(uint32 *expectedPages, int arraySize)
{
  8008ca:	55                   	push   %ebp
  8008cb:	89 e5                	mov    %esp,%ebp
  8008cd:	83 ec 28             	sub    $0x28,%esp
	if (arraySize != myEnv->page_WS_max_size)
  8008d0:	a1 20 30 80 00       	mov    0x803020,%eax
  8008d5:	8b 90 84 00 00 00    	mov    0x84(%eax),%edx
  8008db:	8b 45 0c             	mov    0xc(%ebp),%eax
  8008de:	39 c2                	cmp    %eax,%edx
  8008e0:	74 14                	je     8008f6 <CheckWSArrayWithoutLastIndex+0x2c>
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
  8008e2:	83 ec 04             	sub    $0x4,%esp
  8008e5:	68 18 24 80 00       	push   $0x802418
  8008ea:	6a 26                	push   $0x26
  8008ec:	68 64 24 80 00       	push   $0x802464
  8008f1:	e8 62 ff ff ff       	call   800858 <_panic>
	}
	int expectedNumOfEmptyLocs = 0;
  8008f6:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	for (int e = 0; e < arraySize; e++) {
  8008fd:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  800904:	e9 c5 00 00 00       	jmp    8009ce <CheckWSArrayWithoutLastIndex+0x104>
		if (expectedPages[e] == 0) {
  800909:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80090c:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  800913:	8b 45 08             	mov    0x8(%ebp),%eax
  800916:	01 d0                	add    %edx,%eax
  800918:	8b 00                	mov    (%eax),%eax
  80091a:	85 c0                	test   %eax,%eax
  80091c:	75 08                	jne    800926 <CheckWSArrayWithoutLastIndex+0x5c>
			expectedNumOfEmptyLocs++;
  80091e:	ff 45 f4             	incl   -0xc(%ebp)
			continue;
  800921:	e9 a5 00 00 00       	jmp    8009cb <CheckWSArrayWithoutLastIndex+0x101>
		}
		int found = 0;
  800926:	c7 45 ec 00 00 00 00 	movl   $0x0,-0x14(%ebp)
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  80092d:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
  800934:	eb 69                	jmp    80099f <CheckWSArrayWithoutLastIndex+0xd5>
			if (myEnv->__uptr_pws[w].empty == 0) {
  800936:	a1 20 30 80 00       	mov    0x803020,%eax
  80093b:	8b 88 38 da 01 00    	mov    0x1da38(%eax),%ecx
  800941:	8b 55 e8             	mov    -0x18(%ebp),%edx
  800944:	89 d0                	mov    %edx,%eax
  800946:	01 c0                	add    %eax,%eax
  800948:	01 d0                	add    %edx,%eax
  80094a:	c1 e0 03             	shl    $0x3,%eax
  80094d:	01 c8                	add    %ecx,%eax
  80094f:	8a 40 04             	mov    0x4(%eax),%al
  800952:	84 c0                	test   %al,%al
  800954:	75 46                	jne    80099c <CheckWSArrayWithoutLastIndex+0xd2>
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  800956:	a1 20 30 80 00       	mov    0x803020,%eax
  80095b:	8b 88 38 da 01 00    	mov    0x1da38(%eax),%ecx
  800961:	8b 55 e8             	mov    -0x18(%ebp),%edx
  800964:	89 d0                	mov    %edx,%eax
  800966:	01 c0                	add    %eax,%eax
  800968:	01 d0                	add    %edx,%eax
  80096a:	c1 e0 03             	shl    $0x3,%eax
  80096d:	01 c8                	add    %ecx,%eax
  80096f:	8b 00                	mov    (%eax),%eax
  800971:	89 45 dc             	mov    %eax,-0x24(%ebp)
  800974:	8b 45 dc             	mov    -0x24(%ebp),%eax
  800977:	25 00 f0 ff ff       	and    $0xfffff000,%eax
  80097c:	89 c2                	mov    %eax,%edx
						== expectedPages[e]) {
  80097e:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800981:	8d 0c 85 00 00 00 00 	lea    0x0(,%eax,4),%ecx
  800988:	8b 45 08             	mov    0x8(%ebp),%eax
  80098b:	01 c8                	add    %ecx,%eax
  80098d:	8b 00                	mov    (%eax),%eax
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
			if (myEnv->__uptr_pws[w].empty == 0) {
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  80098f:	39 c2                	cmp    %eax,%edx
  800991:	75 09                	jne    80099c <CheckWSArrayWithoutLastIndex+0xd2>
						== expectedPages[e]) {
					found = 1;
  800993:	c7 45 ec 01 00 00 00 	movl   $0x1,-0x14(%ebp)
					break;
  80099a:	eb 15                	jmp    8009b1 <CheckWSArrayWithoutLastIndex+0xe7>
		if (expectedPages[e] == 0) {
			expectedNumOfEmptyLocs++;
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  80099c:	ff 45 e8             	incl   -0x18(%ebp)
  80099f:	a1 20 30 80 00       	mov    0x803020,%eax
  8009a4:	8b 90 84 00 00 00    	mov    0x84(%eax),%edx
  8009aa:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8009ad:	39 c2                	cmp    %eax,%edx
  8009af:	77 85                	ja     800936 <CheckWSArrayWithoutLastIndex+0x6c>
					found = 1;
					break;
				}
			}
		}
		if (!found)
  8009b1:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  8009b5:	75 14                	jne    8009cb <CheckWSArrayWithoutLastIndex+0x101>
			panic(
  8009b7:	83 ec 04             	sub    $0x4,%esp
  8009ba:	68 70 24 80 00       	push   $0x802470
  8009bf:	6a 3a                	push   $0x3a
  8009c1:	68 64 24 80 00       	push   $0x802464
  8009c6:	e8 8d fe ff ff       	call   800858 <_panic>
	if (arraySize != myEnv->page_WS_max_size)
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
	}
	int expectedNumOfEmptyLocs = 0;
	for (int e = 0; e < arraySize; e++) {
  8009cb:	ff 45 f0             	incl   -0x10(%ebp)
  8009ce:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8009d1:	3b 45 0c             	cmp    0xc(%ebp),%eax
  8009d4:	0f 8c 2f ff ff ff    	jl     800909 <CheckWSArrayWithoutLastIndex+0x3f>
		}
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
  8009da:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  8009e1:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
  8009e8:	eb 26                	jmp    800a10 <CheckWSArrayWithoutLastIndex+0x146>
		if (myEnv->__uptr_pws[w].empty == 1) {
  8009ea:	a1 20 30 80 00       	mov    0x803020,%eax
  8009ef:	8b 88 38 da 01 00    	mov    0x1da38(%eax),%ecx
  8009f5:	8b 55 e0             	mov    -0x20(%ebp),%edx
  8009f8:	89 d0                	mov    %edx,%eax
  8009fa:	01 c0                	add    %eax,%eax
  8009fc:	01 d0                	add    %edx,%eax
  8009fe:	c1 e0 03             	shl    $0x3,%eax
  800a01:	01 c8                	add    %ecx,%eax
  800a03:	8a 40 04             	mov    0x4(%eax),%al
  800a06:	3c 01                	cmp    $0x1,%al
  800a08:	75 03                	jne    800a0d <CheckWSArrayWithoutLastIndex+0x143>
			actualNumOfEmptyLocs++;
  800a0a:	ff 45 e4             	incl   -0x1c(%ebp)
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  800a0d:	ff 45 e0             	incl   -0x20(%ebp)
  800a10:	a1 20 30 80 00       	mov    0x803020,%eax
  800a15:	8b 90 84 00 00 00    	mov    0x84(%eax),%edx
  800a1b:	8b 45 e0             	mov    -0x20(%ebp),%eax
  800a1e:	39 c2                	cmp    %eax,%edx
  800a20:	77 c8                	ja     8009ea <CheckWSArrayWithoutLastIndex+0x120>
		if (myEnv->__uptr_pws[w].empty == 1) {
			actualNumOfEmptyLocs++;
		}
	}
	if (expectedNumOfEmptyLocs != actualNumOfEmptyLocs)
  800a22:	8b 45 f4             	mov    -0xc(%ebp),%eax
  800a25:	3b 45 e4             	cmp    -0x1c(%ebp),%eax
  800a28:	74 14                	je     800a3e <CheckWSArrayWithoutLastIndex+0x174>
		panic(
  800a2a:	83 ec 04             	sub    $0x4,%esp
  800a2d:	68 c4 24 80 00       	push   $0x8024c4
  800a32:	6a 44                	push   $0x44
  800a34:	68 64 24 80 00       	push   $0x802464
  800a39:	e8 1a fe ff ff       	call   800858 <_panic>
				"PAGE WS entry checking failed... number of empty locations is not correct");
}
  800a3e:	90                   	nop
  800a3f:	c9                   	leave  
  800a40:	c3                   	ret    

00800a41 <putch>:
	int idx; // current buffer index
	int cnt; // total bytes printed so far
	char buf[256];
};

static void putch(int ch, struct printbuf *b) {
  800a41:	55                   	push   %ebp
  800a42:	89 e5                	mov    %esp,%ebp
  800a44:	83 ec 08             	sub    $0x8,%esp
	b->buf[b->idx++] = ch;
  800a47:	8b 45 0c             	mov    0xc(%ebp),%eax
  800a4a:	8b 00                	mov    (%eax),%eax
  800a4c:	8d 48 01             	lea    0x1(%eax),%ecx
  800a4f:	8b 55 0c             	mov    0xc(%ebp),%edx
  800a52:	89 0a                	mov    %ecx,(%edx)
  800a54:	8b 55 08             	mov    0x8(%ebp),%edx
  800a57:	88 d1                	mov    %dl,%cl
  800a59:	8b 55 0c             	mov    0xc(%ebp),%edx
  800a5c:	88 4c 02 08          	mov    %cl,0x8(%edx,%eax,1)
	if (b->idx == 256 - 1) {
  800a60:	8b 45 0c             	mov    0xc(%ebp),%eax
  800a63:	8b 00                	mov    (%eax),%eax
  800a65:	3d ff 00 00 00       	cmp    $0xff,%eax
  800a6a:	75 2c                	jne    800a98 <putch+0x57>
		sys_cputs(b->buf, b->idx, printProgName);
  800a6c:	a0 40 04 b1 00       	mov    0xb10440,%al
  800a71:	0f b6 c0             	movzbl %al,%eax
  800a74:	8b 55 0c             	mov    0xc(%ebp),%edx
  800a77:	8b 12                	mov    (%edx),%edx
  800a79:	89 d1                	mov    %edx,%ecx
  800a7b:	8b 55 0c             	mov    0xc(%ebp),%edx
  800a7e:	83 c2 08             	add    $0x8,%edx
  800a81:	83 ec 04             	sub    $0x4,%esp
  800a84:	50                   	push   %eax
  800a85:	51                   	push   %ecx
  800a86:	52                   	push   %edx
  800a87:	e8 4e 0e 00 00       	call   8018da <sys_cputs>
  800a8c:	83 c4 10             	add    $0x10,%esp
		b->idx = 0;
  800a8f:	8b 45 0c             	mov    0xc(%ebp),%eax
  800a92:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	}
	b->cnt++;
  800a98:	8b 45 0c             	mov    0xc(%ebp),%eax
  800a9b:	8b 40 04             	mov    0x4(%eax),%eax
  800a9e:	8d 50 01             	lea    0x1(%eax),%edx
  800aa1:	8b 45 0c             	mov    0xc(%ebp),%eax
  800aa4:	89 50 04             	mov    %edx,0x4(%eax)
}
  800aa7:	90                   	nop
  800aa8:	c9                   	leave  
  800aa9:	c3                   	ret    

00800aaa <vcprintf>:

int vcprintf(const char *fmt, va_list ap) {
  800aaa:	55                   	push   %ebp
  800aab:	89 e5                	mov    %esp,%ebp
  800aad:	81 ec 18 01 00 00    	sub    $0x118,%esp
	struct printbuf b;

	b.idx = 0;
  800ab3:	c7 85 f0 fe ff ff 00 	movl   $0x0,-0x110(%ebp)
  800aba:	00 00 00 
	b.cnt = 0;
  800abd:	c7 85 f4 fe ff ff 00 	movl   $0x0,-0x10c(%ebp)
  800ac4:	00 00 00 
	vprintfmt((void*) putch, &b, fmt, ap);
  800ac7:	ff 75 0c             	pushl  0xc(%ebp)
  800aca:	ff 75 08             	pushl  0x8(%ebp)
  800acd:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  800ad3:	50                   	push   %eax
  800ad4:	68 41 0a 80 00       	push   $0x800a41
  800ad9:	e8 11 02 00 00       	call   800cef <vprintfmt>
  800ade:	83 c4 10             	add    $0x10,%esp
	sys_cputs(b.buf, b.idx, printProgName);
  800ae1:	a0 40 04 b1 00       	mov    0xb10440,%al
  800ae6:	0f b6 c0             	movzbl %al,%eax
  800ae9:	8b 95 f0 fe ff ff    	mov    -0x110(%ebp),%edx
  800aef:	83 ec 04             	sub    $0x4,%esp
  800af2:	50                   	push   %eax
  800af3:	52                   	push   %edx
  800af4:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  800afa:	83 c0 08             	add    $0x8,%eax
  800afd:	50                   	push   %eax
  800afe:	e8 d7 0d 00 00       	call   8018da <sys_cputs>
  800b03:	83 c4 10             	add    $0x10,%esp

	printProgName = 0;
  800b06:	c6 05 40 04 b1 00 00 	movb   $0x0,0xb10440
	return b.cnt;
  800b0d:	8b 85 f4 fe ff ff    	mov    -0x10c(%ebp),%eax
}
  800b13:	c9                   	leave  
  800b14:	c3                   	ret    

00800b15 <cprintf>:

//%@: to print the program name and ID before the message
//%~: to print the message directly
int cprintf(const char *fmt, ...) {
  800b15:	55                   	push   %ebp
  800b16:	89 e5                	mov    %esp,%ebp
  800b18:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int cnt;
	printProgName = 1 ;
  800b1b:	c6 05 40 04 b1 00 01 	movb   $0x1,0xb10440
	va_start(ap, fmt);
  800b22:	8d 45 0c             	lea    0xc(%ebp),%eax
  800b25:	89 45 f4             	mov    %eax,-0xc(%ebp)
	cnt = vcprintf(fmt, ap);
  800b28:	8b 45 08             	mov    0x8(%ebp),%eax
  800b2b:	83 ec 08             	sub    $0x8,%esp
  800b2e:	ff 75 f4             	pushl  -0xc(%ebp)
  800b31:	50                   	push   %eax
  800b32:	e8 73 ff ff ff       	call   800aaa <vcprintf>
  800b37:	83 c4 10             	add    $0x10,%esp
  800b3a:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);

	return cnt;
  800b3d:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  800b40:	c9                   	leave  
  800b41:	c3                   	ret    

00800b42 <atomic_cprintf>:

//%@: to print the program name and ID before the message
//%~: to print the message directly
int atomic_cprintf(const char *fmt, ...)
{
  800b42:	55                   	push   %ebp
  800b43:	89 e5                	mov    %esp,%ebp
  800b45:	83 ec 18             	sub    $0x18,%esp
	int cnt;
	sys_lock_cons();
  800b48:	e8 cf 0d 00 00       	call   80191c <sys_lock_cons>
	{
		va_list ap;
		va_start(ap, fmt);
  800b4d:	8d 45 0c             	lea    0xc(%ebp),%eax
  800b50:	89 45 f4             	mov    %eax,-0xc(%ebp)
		cnt = vcprintf(fmt, ap);
  800b53:	8b 45 08             	mov    0x8(%ebp),%eax
  800b56:	83 ec 08             	sub    $0x8,%esp
  800b59:	ff 75 f4             	pushl  -0xc(%ebp)
  800b5c:	50                   	push   %eax
  800b5d:	e8 48 ff ff ff       	call   800aaa <vcprintf>
  800b62:	83 c4 10             	add    $0x10,%esp
  800b65:	89 45 f0             	mov    %eax,-0x10(%ebp)
		va_end(ap);
	}
	sys_unlock_cons();
  800b68:	e8 c9 0d 00 00       	call   801936 <sys_unlock_cons>
	return cnt;
  800b6d:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  800b70:	c9                   	leave  
  800b71:	c3                   	ret    

00800b72 <printnum>:
 * using specified putch function and associated pointer putdat.
 */
static void
printnum(void (*putch)(int, void*), void *putdat,
	 unsigned long long num, unsigned base, int width, int padc)
{
  800b72:	55                   	push   %ebp
  800b73:	89 e5                	mov    %esp,%ebp
  800b75:	53                   	push   %ebx
  800b76:	83 ec 14             	sub    $0x14,%esp
  800b79:	8b 45 10             	mov    0x10(%ebp),%eax
  800b7c:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800b7f:	8b 45 14             	mov    0x14(%ebp),%eax
  800b82:	89 45 f4             	mov    %eax,-0xc(%ebp)
	// first recursively print all preceding (more significant) digits
	if (num >= base) {
  800b85:	8b 45 18             	mov    0x18(%ebp),%eax
  800b88:	ba 00 00 00 00       	mov    $0x0,%edx
  800b8d:	3b 55 f4             	cmp    -0xc(%ebp),%edx
  800b90:	77 55                	ja     800be7 <printnum+0x75>
  800b92:	3b 55 f4             	cmp    -0xc(%ebp),%edx
  800b95:	72 05                	jb     800b9c <printnum+0x2a>
  800b97:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  800b9a:	77 4b                	ja     800be7 <printnum+0x75>
		printnum(putch, putdat, num / base, base, width - 1, padc);
  800b9c:	8b 45 1c             	mov    0x1c(%ebp),%eax
  800b9f:	8d 58 ff             	lea    -0x1(%eax),%ebx
  800ba2:	8b 45 18             	mov    0x18(%ebp),%eax
  800ba5:	ba 00 00 00 00       	mov    $0x0,%edx
  800baa:	52                   	push   %edx
  800bab:	50                   	push   %eax
  800bac:	ff 75 f4             	pushl  -0xc(%ebp)
  800baf:	ff 75 f0             	pushl  -0x10(%ebp)
  800bb2:	e8 21 13 00 00       	call   801ed8 <__udivdi3>
  800bb7:	83 c4 10             	add    $0x10,%esp
  800bba:	83 ec 04             	sub    $0x4,%esp
  800bbd:	ff 75 20             	pushl  0x20(%ebp)
  800bc0:	53                   	push   %ebx
  800bc1:	ff 75 18             	pushl  0x18(%ebp)
  800bc4:	52                   	push   %edx
  800bc5:	50                   	push   %eax
  800bc6:	ff 75 0c             	pushl  0xc(%ebp)
  800bc9:	ff 75 08             	pushl  0x8(%ebp)
  800bcc:	e8 a1 ff ff ff       	call   800b72 <printnum>
  800bd1:	83 c4 20             	add    $0x20,%esp
  800bd4:	eb 1a                	jmp    800bf0 <printnum+0x7e>
	} else {
		// print any needed pad characters before first digit
		while (--width > 0)
			putch(padc, putdat);
  800bd6:	83 ec 08             	sub    $0x8,%esp
  800bd9:	ff 75 0c             	pushl  0xc(%ebp)
  800bdc:	ff 75 20             	pushl  0x20(%ebp)
  800bdf:	8b 45 08             	mov    0x8(%ebp),%eax
  800be2:	ff d0                	call   *%eax
  800be4:	83 c4 10             	add    $0x10,%esp
	// first recursively print all preceding (more significant) digits
	if (num >= base) {
		printnum(putch, putdat, num / base, base, width - 1, padc);
	} else {
		// print any needed pad characters before first digit
		while (--width > 0)
  800be7:	ff 4d 1c             	decl   0x1c(%ebp)
  800bea:	83 7d 1c 00          	cmpl   $0x0,0x1c(%ebp)
  800bee:	7f e6                	jg     800bd6 <printnum+0x64>
			putch(padc, putdat);
	}

	// then print this (the least significant) digit
	putch("0123456789abcdef"[num % base], putdat);
  800bf0:	8b 4d 18             	mov    0x18(%ebp),%ecx
  800bf3:	bb 00 00 00 00       	mov    $0x0,%ebx
  800bf8:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800bfb:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800bfe:	53                   	push   %ebx
  800bff:	51                   	push   %ecx
  800c00:	52                   	push   %edx
  800c01:	50                   	push   %eax
  800c02:	e8 e1 13 00 00       	call   801fe8 <__umoddi3>
  800c07:	83 c4 10             	add    $0x10,%esp
  800c0a:	05 34 27 80 00       	add    $0x802734,%eax
  800c0f:	8a 00                	mov    (%eax),%al
  800c11:	0f be c0             	movsbl %al,%eax
  800c14:	83 ec 08             	sub    $0x8,%esp
  800c17:	ff 75 0c             	pushl  0xc(%ebp)
  800c1a:	50                   	push   %eax
  800c1b:	8b 45 08             	mov    0x8(%ebp),%eax
  800c1e:	ff d0                	call   *%eax
  800c20:	83 c4 10             	add    $0x10,%esp
}
  800c23:	90                   	nop
  800c24:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  800c27:	c9                   	leave  
  800c28:	c3                   	ret    

00800c29 <getuint>:

// Get an unsigned int of various possible sizes from a varargs list,
// depending on the lflag parameter.
static unsigned long long
getuint(va_list *ap, int lflag)
{
  800c29:	55                   	push   %ebp
  800c2a:	89 e5                	mov    %esp,%ebp
	if (lflag >= 2)
  800c2c:	83 7d 0c 01          	cmpl   $0x1,0xc(%ebp)
  800c30:	7e 1c                	jle    800c4e <getuint+0x25>
		return va_arg(*ap, unsigned long long);
  800c32:	8b 45 08             	mov    0x8(%ebp),%eax
  800c35:	8b 00                	mov    (%eax),%eax
  800c37:	8d 50 08             	lea    0x8(%eax),%edx
  800c3a:	8b 45 08             	mov    0x8(%ebp),%eax
  800c3d:	89 10                	mov    %edx,(%eax)
  800c3f:	8b 45 08             	mov    0x8(%ebp),%eax
  800c42:	8b 00                	mov    (%eax),%eax
  800c44:	83 e8 08             	sub    $0x8,%eax
  800c47:	8b 50 04             	mov    0x4(%eax),%edx
  800c4a:	8b 00                	mov    (%eax),%eax
  800c4c:	eb 40                	jmp    800c8e <getuint+0x65>
	else if (lflag)
  800c4e:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800c52:	74 1e                	je     800c72 <getuint+0x49>
		return va_arg(*ap, unsigned long);
  800c54:	8b 45 08             	mov    0x8(%ebp),%eax
  800c57:	8b 00                	mov    (%eax),%eax
  800c59:	8d 50 04             	lea    0x4(%eax),%edx
  800c5c:	8b 45 08             	mov    0x8(%ebp),%eax
  800c5f:	89 10                	mov    %edx,(%eax)
  800c61:	8b 45 08             	mov    0x8(%ebp),%eax
  800c64:	8b 00                	mov    (%eax),%eax
  800c66:	83 e8 04             	sub    $0x4,%eax
  800c69:	8b 00                	mov    (%eax),%eax
  800c6b:	ba 00 00 00 00       	mov    $0x0,%edx
  800c70:	eb 1c                	jmp    800c8e <getuint+0x65>
	else
		return va_arg(*ap, unsigned int);
  800c72:	8b 45 08             	mov    0x8(%ebp),%eax
  800c75:	8b 00                	mov    (%eax),%eax
  800c77:	8d 50 04             	lea    0x4(%eax),%edx
  800c7a:	8b 45 08             	mov    0x8(%ebp),%eax
  800c7d:	89 10                	mov    %edx,(%eax)
  800c7f:	8b 45 08             	mov    0x8(%ebp),%eax
  800c82:	8b 00                	mov    (%eax),%eax
  800c84:	83 e8 04             	sub    $0x4,%eax
  800c87:	8b 00                	mov    (%eax),%eax
  800c89:	ba 00 00 00 00       	mov    $0x0,%edx
}
  800c8e:	5d                   	pop    %ebp
  800c8f:	c3                   	ret    

00800c90 <getint>:

// Same as getuint but signed - can't use getuint
// because of sign extension
static long long
getint(va_list *ap, int lflag)
{
  800c90:	55                   	push   %ebp
  800c91:	89 e5                	mov    %esp,%ebp
	if (lflag >= 2)
  800c93:	83 7d 0c 01          	cmpl   $0x1,0xc(%ebp)
  800c97:	7e 1c                	jle    800cb5 <getint+0x25>
		return va_arg(*ap, long long);
  800c99:	8b 45 08             	mov    0x8(%ebp),%eax
  800c9c:	8b 00                	mov    (%eax),%eax
  800c9e:	8d 50 08             	lea    0x8(%eax),%edx
  800ca1:	8b 45 08             	mov    0x8(%ebp),%eax
  800ca4:	89 10                	mov    %edx,(%eax)
  800ca6:	8b 45 08             	mov    0x8(%ebp),%eax
  800ca9:	8b 00                	mov    (%eax),%eax
  800cab:	83 e8 08             	sub    $0x8,%eax
  800cae:	8b 50 04             	mov    0x4(%eax),%edx
  800cb1:	8b 00                	mov    (%eax),%eax
  800cb3:	eb 38                	jmp    800ced <getint+0x5d>
	else if (lflag)
  800cb5:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800cb9:	74 1a                	je     800cd5 <getint+0x45>
		return va_arg(*ap, long);
  800cbb:	8b 45 08             	mov    0x8(%ebp),%eax
  800cbe:	8b 00                	mov    (%eax),%eax
  800cc0:	8d 50 04             	lea    0x4(%eax),%edx
  800cc3:	8b 45 08             	mov    0x8(%ebp),%eax
  800cc6:	89 10                	mov    %edx,(%eax)
  800cc8:	8b 45 08             	mov    0x8(%ebp),%eax
  800ccb:	8b 00                	mov    (%eax),%eax
  800ccd:	83 e8 04             	sub    $0x4,%eax
  800cd0:	8b 00                	mov    (%eax),%eax
  800cd2:	99                   	cltd   
  800cd3:	eb 18                	jmp    800ced <getint+0x5d>
	else
		return va_arg(*ap, int);
  800cd5:	8b 45 08             	mov    0x8(%ebp),%eax
  800cd8:	8b 00                	mov    (%eax),%eax
  800cda:	8d 50 04             	lea    0x4(%eax),%edx
  800cdd:	8b 45 08             	mov    0x8(%ebp),%eax
  800ce0:	89 10                	mov    %edx,(%eax)
  800ce2:	8b 45 08             	mov    0x8(%ebp),%eax
  800ce5:	8b 00                	mov    (%eax),%eax
  800ce7:	83 e8 04             	sub    $0x4,%eax
  800cea:	8b 00                	mov    (%eax),%eax
  800cec:	99                   	cltd   
}
  800ced:	5d                   	pop    %ebp
  800cee:	c3                   	ret    

00800cef <vprintfmt>:
// Main function to format and print a string.
void printfmt(void (*putch)(int, void*), void *putdat, const char *fmt, ...);

void
vprintfmt(void (*putch)(int, void*), void *putdat, const char *fmt, va_list ap)
{
  800cef:	55                   	push   %ebp
  800cf0:	89 e5                	mov    %esp,%ebp
  800cf2:	56                   	push   %esi
  800cf3:	53                   	push   %ebx
  800cf4:	83 ec 20             	sub    $0x20,%esp
	unsigned long long num;
	int base, lflag, width, precision, altflag;
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
  800cf7:	eb 17                	jmp    800d10 <vprintfmt+0x21>
			if (ch == '\0')
  800cf9:	85 db                	test   %ebx,%ebx
  800cfb:	0f 84 c1 03 00 00    	je     8010c2 <vprintfmt+0x3d3>
				return;
			putch(ch, putdat);
  800d01:	83 ec 08             	sub    $0x8,%esp
  800d04:	ff 75 0c             	pushl  0xc(%ebp)
  800d07:	53                   	push   %ebx
  800d08:	8b 45 08             	mov    0x8(%ebp),%eax
  800d0b:	ff d0                	call   *%eax
  800d0d:	83 c4 10             	add    $0x10,%esp
	unsigned long long num;
	int base, lflag, width, precision, altflag;
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
  800d10:	8b 45 10             	mov    0x10(%ebp),%eax
  800d13:	8d 50 01             	lea    0x1(%eax),%edx
  800d16:	89 55 10             	mov    %edx,0x10(%ebp)
  800d19:	8a 00                	mov    (%eax),%al
  800d1b:	0f b6 d8             	movzbl %al,%ebx
  800d1e:	83 fb 25             	cmp    $0x25,%ebx
  800d21:	75 d6                	jne    800cf9 <vprintfmt+0xa>
				return;
			putch(ch, putdat);
		}

		// Process a %-escape sequence
		padc = ' ';
  800d23:	c6 45 db 20          	movb   $0x20,-0x25(%ebp)
		width = -1;
  800d27:	c7 45 e4 ff ff ff ff 	movl   $0xffffffff,-0x1c(%ebp)
		precision = -1;
  800d2e:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
		lflag = 0;
  800d35:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
		altflag = 0;
  800d3c:	c7 45 dc 00 00 00 00 	movl   $0x0,-0x24(%ebp)
	reswitch:
		switch (ch = *(unsigned char *) fmt++) {
  800d43:	8b 45 10             	mov    0x10(%ebp),%eax
  800d46:	8d 50 01             	lea    0x1(%eax),%edx
  800d49:	89 55 10             	mov    %edx,0x10(%ebp)
  800d4c:	8a 00                	mov    (%eax),%al
  800d4e:	0f b6 d8             	movzbl %al,%ebx
  800d51:	8d 43 dd             	lea    -0x23(%ebx),%eax
  800d54:	83 f8 5b             	cmp    $0x5b,%eax
  800d57:	0f 87 3d 03 00 00    	ja     80109a <vprintfmt+0x3ab>
  800d5d:	8b 04 85 58 27 80 00 	mov    0x802758(,%eax,4),%eax
  800d64:	ff e0                	jmp    *%eax

		// flag to pad on the right
		case '-':
			padc = '-';
  800d66:	c6 45 db 2d          	movb   $0x2d,-0x25(%ebp)
			goto reswitch;
  800d6a:	eb d7                	jmp    800d43 <vprintfmt+0x54>

		// flag to pad with 0's instead of spaces
		case '0':
			padc = '0';
  800d6c:	c6 45 db 30          	movb   $0x30,-0x25(%ebp)
			goto reswitch;
  800d70:	eb d1                	jmp    800d43 <vprintfmt+0x54>
		case '5':
		case '6':
		case '7':
		case '8':
		case '9':
			for (precision = 0; ; ++fmt) {
  800d72:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
				precision = precision * 10 + ch - '0';
  800d79:	8b 55 e0             	mov    -0x20(%ebp),%edx
  800d7c:	89 d0                	mov    %edx,%eax
  800d7e:	c1 e0 02             	shl    $0x2,%eax
  800d81:	01 d0                	add    %edx,%eax
  800d83:	01 c0                	add    %eax,%eax
  800d85:	01 d8                	add    %ebx,%eax
  800d87:	83 e8 30             	sub    $0x30,%eax
  800d8a:	89 45 e0             	mov    %eax,-0x20(%ebp)
				ch = *fmt;
  800d8d:	8b 45 10             	mov    0x10(%ebp),%eax
  800d90:	8a 00                	mov    (%eax),%al
  800d92:	0f be d8             	movsbl %al,%ebx
				if (ch < '0' || ch > '9')
  800d95:	83 fb 2f             	cmp    $0x2f,%ebx
  800d98:	7e 3e                	jle    800dd8 <vprintfmt+0xe9>
  800d9a:	83 fb 39             	cmp    $0x39,%ebx
  800d9d:	7f 39                	jg     800dd8 <vprintfmt+0xe9>
		case '5':
		case '6':
		case '7':
		case '8':
		case '9':
			for (precision = 0; ; ++fmt) {
  800d9f:	ff 45 10             	incl   0x10(%ebp)
				precision = precision * 10 + ch - '0';
				ch = *fmt;
				if (ch < '0' || ch > '9')
					break;
			}
  800da2:	eb d5                	jmp    800d79 <vprintfmt+0x8a>
			goto process_precision;

		case '*':
			precision = va_arg(ap, int);
  800da4:	8b 45 14             	mov    0x14(%ebp),%eax
  800da7:	83 c0 04             	add    $0x4,%eax
  800daa:	89 45 14             	mov    %eax,0x14(%ebp)
  800dad:	8b 45 14             	mov    0x14(%ebp),%eax
  800db0:	83 e8 04             	sub    $0x4,%eax
  800db3:	8b 00                	mov    (%eax),%eax
  800db5:	89 45 e0             	mov    %eax,-0x20(%ebp)
			goto process_precision;
  800db8:	eb 1f                	jmp    800dd9 <vprintfmt+0xea>

		case '.':
			if (width < 0)
  800dba:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800dbe:	79 83                	jns    800d43 <vprintfmt+0x54>
				width = 0;
  800dc0:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
			goto reswitch;
  800dc7:	e9 77 ff ff ff       	jmp    800d43 <vprintfmt+0x54>

		case '#':
			altflag = 1;
  800dcc:	c7 45 dc 01 00 00 00 	movl   $0x1,-0x24(%ebp)
			goto reswitch;
  800dd3:	e9 6b ff ff ff       	jmp    800d43 <vprintfmt+0x54>
				precision = precision * 10 + ch - '0';
				ch = *fmt;
				if (ch < '0' || ch > '9')
					break;
			}
			goto process_precision;
  800dd8:	90                   	nop
		case '#':
			altflag = 1;
			goto reswitch;

		process_precision:
			if (width < 0)
  800dd9:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800ddd:	0f 89 60 ff ff ff    	jns    800d43 <vprintfmt+0x54>
				width = precision, precision = -1;
  800de3:	8b 45 e0             	mov    -0x20(%ebp),%eax
  800de6:	89 45 e4             	mov    %eax,-0x1c(%ebp)
  800de9:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
			goto reswitch;
  800df0:	e9 4e ff ff ff       	jmp    800d43 <vprintfmt+0x54>

		// long flag (doubled for long long)
		case 'l':
			lflag++;
  800df5:	ff 45 e8             	incl   -0x18(%ebp)
			goto reswitch;
  800df8:	e9 46 ff ff ff       	jmp    800d43 <vprintfmt+0x54>

		// character
		case 'c':
			putch(va_arg(ap, int), putdat);
  800dfd:	8b 45 14             	mov    0x14(%ebp),%eax
  800e00:	83 c0 04             	add    $0x4,%eax
  800e03:	89 45 14             	mov    %eax,0x14(%ebp)
  800e06:	8b 45 14             	mov    0x14(%ebp),%eax
  800e09:	83 e8 04             	sub    $0x4,%eax
  800e0c:	8b 00                	mov    (%eax),%eax
  800e0e:	83 ec 08             	sub    $0x8,%esp
  800e11:	ff 75 0c             	pushl  0xc(%ebp)
  800e14:	50                   	push   %eax
  800e15:	8b 45 08             	mov    0x8(%ebp),%eax
  800e18:	ff d0                	call   *%eax
  800e1a:	83 c4 10             	add    $0x10,%esp
			break;
  800e1d:	e9 9b 02 00 00       	jmp    8010bd <vprintfmt+0x3ce>

		// error message
		case 'e':
			err = va_arg(ap, int);
  800e22:	8b 45 14             	mov    0x14(%ebp),%eax
  800e25:	83 c0 04             	add    $0x4,%eax
  800e28:	89 45 14             	mov    %eax,0x14(%ebp)
  800e2b:	8b 45 14             	mov    0x14(%ebp),%eax
  800e2e:	83 e8 04             	sub    $0x4,%eax
  800e31:	8b 18                	mov    (%eax),%ebx
			if (err < 0)
  800e33:	85 db                	test   %ebx,%ebx
  800e35:	79 02                	jns    800e39 <vprintfmt+0x14a>
				err = -err;
  800e37:	f7 db                	neg    %ebx
			if (err > MAXERROR || (p = error_string[err]) == NULL)
  800e39:	83 fb 64             	cmp    $0x64,%ebx
  800e3c:	7f 0b                	jg     800e49 <vprintfmt+0x15a>
  800e3e:	8b 34 9d a0 25 80 00 	mov    0x8025a0(,%ebx,4),%esi
  800e45:	85 f6                	test   %esi,%esi
  800e47:	75 19                	jne    800e62 <vprintfmt+0x173>
				printfmt(putch, putdat, "error %d", err);
  800e49:	53                   	push   %ebx
  800e4a:	68 45 27 80 00       	push   $0x802745
  800e4f:	ff 75 0c             	pushl  0xc(%ebp)
  800e52:	ff 75 08             	pushl  0x8(%ebp)
  800e55:	e8 70 02 00 00       	call   8010ca <printfmt>
  800e5a:	83 c4 10             	add    $0x10,%esp
			else
				printfmt(putch, putdat, "%s", p);
			break;
  800e5d:	e9 5b 02 00 00       	jmp    8010bd <vprintfmt+0x3ce>
			if (err < 0)
				err = -err;
			if (err > MAXERROR || (p = error_string[err]) == NULL)
				printfmt(putch, putdat, "error %d", err);
			else
				printfmt(putch, putdat, "%s", p);
  800e62:	56                   	push   %esi
  800e63:	68 4e 27 80 00       	push   $0x80274e
  800e68:	ff 75 0c             	pushl  0xc(%ebp)
  800e6b:	ff 75 08             	pushl  0x8(%ebp)
  800e6e:	e8 57 02 00 00       	call   8010ca <printfmt>
  800e73:	83 c4 10             	add    $0x10,%esp
			break;
  800e76:	e9 42 02 00 00       	jmp    8010bd <vprintfmt+0x3ce>

		// string
		case 's':
			if ((p = va_arg(ap, char *)) == NULL)
  800e7b:	8b 45 14             	mov    0x14(%ebp),%eax
  800e7e:	83 c0 04             	add    $0x4,%eax
  800e81:	89 45 14             	mov    %eax,0x14(%ebp)
  800e84:	8b 45 14             	mov    0x14(%ebp),%eax
  800e87:	83 e8 04             	sub    $0x4,%eax
  800e8a:	8b 30                	mov    (%eax),%esi
  800e8c:	85 f6                	test   %esi,%esi
  800e8e:	75 05                	jne    800e95 <vprintfmt+0x1a6>
				p = "(null)";
  800e90:	be 51 27 80 00       	mov    $0x802751,%esi
			if (width > 0 && padc != '-')
  800e95:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800e99:	7e 6d                	jle    800f08 <vprintfmt+0x219>
  800e9b:	80 7d db 2d          	cmpb   $0x2d,-0x25(%ebp)
  800e9f:	74 67                	je     800f08 <vprintfmt+0x219>
				for (width -= strnlen(p, precision); width > 0; width--)
  800ea1:	8b 45 e0             	mov    -0x20(%ebp),%eax
  800ea4:	83 ec 08             	sub    $0x8,%esp
  800ea7:	50                   	push   %eax
  800ea8:	56                   	push   %esi
  800ea9:	e8 1e 03 00 00       	call   8011cc <strnlen>
  800eae:	83 c4 10             	add    $0x10,%esp
  800eb1:	29 45 e4             	sub    %eax,-0x1c(%ebp)
  800eb4:	eb 16                	jmp    800ecc <vprintfmt+0x1dd>
					putch(padc, putdat);
  800eb6:	0f be 45 db          	movsbl -0x25(%ebp),%eax
  800eba:	83 ec 08             	sub    $0x8,%esp
  800ebd:	ff 75 0c             	pushl  0xc(%ebp)
  800ec0:	50                   	push   %eax
  800ec1:	8b 45 08             	mov    0x8(%ebp),%eax
  800ec4:	ff d0                	call   *%eax
  800ec6:	83 c4 10             	add    $0x10,%esp
		// string
		case 's':
			if ((p = va_arg(ap, char *)) == NULL)
				p = "(null)";
			if (width > 0 && padc != '-')
				for (width -= strnlen(p, precision); width > 0; width--)
  800ec9:	ff 4d e4             	decl   -0x1c(%ebp)
  800ecc:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800ed0:	7f e4                	jg     800eb6 <vprintfmt+0x1c7>
					putch(padc, putdat);
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
  800ed2:	eb 34                	jmp    800f08 <vprintfmt+0x219>
				if (altflag && (ch < ' ' || ch > '~'))
  800ed4:	83 7d dc 00          	cmpl   $0x0,-0x24(%ebp)
  800ed8:	74 1c                	je     800ef6 <vprintfmt+0x207>
  800eda:	83 fb 1f             	cmp    $0x1f,%ebx
  800edd:	7e 05                	jle    800ee4 <vprintfmt+0x1f5>
  800edf:	83 fb 7e             	cmp    $0x7e,%ebx
  800ee2:	7e 12                	jle    800ef6 <vprintfmt+0x207>
					putch('?', putdat);
  800ee4:	83 ec 08             	sub    $0x8,%esp
  800ee7:	ff 75 0c             	pushl  0xc(%ebp)
  800eea:	6a 3f                	push   $0x3f
  800eec:	8b 45 08             	mov    0x8(%ebp),%eax
  800eef:	ff d0                	call   *%eax
  800ef1:	83 c4 10             	add    $0x10,%esp
  800ef4:	eb 0f                	jmp    800f05 <vprintfmt+0x216>
				else
					putch(ch, putdat);
  800ef6:	83 ec 08             	sub    $0x8,%esp
  800ef9:	ff 75 0c             	pushl  0xc(%ebp)
  800efc:	53                   	push   %ebx
  800efd:	8b 45 08             	mov    0x8(%ebp),%eax
  800f00:	ff d0                	call   *%eax
  800f02:	83 c4 10             	add    $0x10,%esp
			if ((p = va_arg(ap, char *)) == NULL)
				p = "(null)";
			if (width > 0 && padc != '-')
				for (width -= strnlen(p, precision); width > 0; width--)
					putch(padc, putdat);
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
  800f05:	ff 4d e4             	decl   -0x1c(%ebp)
  800f08:	89 f0                	mov    %esi,%eax
  800f0a:	8d 70 01             	lea    0x1(%eax),%esi
  800f0d:	8a 00                	mov    (%eax),%al
  800f0f:	0f be d8             	movsbl %al,%ebx
  800f12:	85 db                	test   %ebx,%ebx
  800f14:	74 24                	je     800f3a <vprintfmt+0x24b>
  800f16:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  800f1a:	78 b8                	js     800ed4 <vprintfmt+0x1e5>
  800f1c:	ff 4d e0             	decl   -0x20(%ebp)
  800f1f:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  800f23:	79 af                	jns    800ed4 <vprintfmt+0x1e5>
				if (altflag && (ch < ' ' || ch > '~'))
					putch('?', putdat);
				else
					putch(ch, putdat);
			for (; width > 0; width--)
  800f25:	eb 13                	jmp    800f3a <vprintfmt+0x24b>
				putch(' ', putdat);
  800f27:	83 ec 08             	sub    $0x8,%esp
  800f2a:	ff 75 0c             	pushl  0xc(%ebp)
  800f2d:	6a 20                	push   $0x20
  800f2f:	8b 45 08             	mov    0x8(%ebp),%eax
  800f32:	ff d0                	call   *%eax
  800f34:	83 c4 10             	add    $0x10,%esp
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
				if (altflag && (ch < ' ' || ch > '~'))
					putch('?', putdat);
				else
					putch(ch, putdat);
			for (; width > 0; width--)
  800f37:	ff 4d e4             	decl   -0x1c(%ebp)
  800f3a:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800f3e:	7f e7                	jg     800f27 <vprintfmt+0x238>
				putch(' ', putdat);
			break;
  800f40:	e9 78 01 00 00       	jmp    8010bd <vprintfmt+0x3ce>

		// (signed) decimal
		case 'd':
			num = getint(&ap, lflag);
  800f45:	83 ec 08             	sub    $0x8,%esp
  800f48:	ff 75 e8             	pushl  -0x18(%ebp)
  800f4b:	8d 45 14             	lea    0x14(%ebp),%eax
  800f4e:	50                   	push   %eax
  800f4f:	e8 3c fd ff ff       	call   800c90 <getint>
  800f54:	83 c4 10             	add    $0x10,%esp
  800f57:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800f5a:	89 55 f4             	mov    %edx,-0xc(%ebp)
			if ((long long) num < 0) {
  800f5d:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800f60:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800f63:	85 d2                	test   %edx,%edx
  800f65:	79 23                	jns    800f8a <vprintfmt+0x29b>
				putch('-', putdat);
  800f67:	83 ec 08             	sub    $0x8,%esp
  800f6a:	ff 75 0c             	pushl  0xc(%ebp)
  800f6d:	6a 2d                	push   $0x2d
  800f6f:	8b 45 08             	mov    0x8(%ebp),%eax
  800f72:	ff d0                	call   *%eax
  800f74:	83 c4 10             	add    $0x10,%esp
				num = -(long long) num;
  800f77:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800f7a:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800f7d:	f7 d8                	neg    %eax
  800f7f:	83 d2 00             	adc    $0x0,%edx
  800f82:	f7 da                	neg    %edx
  800f84:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800f87:	89 55 f4             	mov    %edx,-0xc(%ebp)
			}
			base = 10;
  800f8a:	c7 45 ec 0a 00 00 00 	movl   $0xa,-0x14(%ebp)
			goto number;
  800f91:	e9 bc 00 00 00       	jmp    801052 <vprintfmt+0x363>

		// unsigned decimal
		case 'u':
			num = getuint(&ap, lflag);
  800f96:	83 ec 08             	sub    $0x8,%esp
  800f99:	ff 75 e8             	pushl  -0x18(%ebp)
  800f9c:	8d 45 14             	lea    0x14(%ebp),%eax
  800f9f:	50                   	push   %eax
  800fa0:	e8 84 fc ff ff       	call   800c29 <getuint>
  800fa5:	83 c4 10             	add    $0x10,%esp
  800fa8:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800fab:	89 55 f4             	mov    %edx,-0xc(%ebp)
			base = 10;
  800fae:	c7 45 ec 0a 00 00 00 	movl   $0xa,-0x14(%ebp)
			goto number;
  800fb5:	e9 98 00 00 00       	jmp    801052 <vprintfmt+0x363>

		// (unsigned) octal
		case 'o':
			// Replace this with your code.
			putch('X', putdat);
  800fba:	83 ec 08             	sub    $0x8,%esp
  800fbd:	ff 75 0c             	pushl  0xc(%ebp)
  800fc0:	6a 58                	push   $0x58
  800fc2:	8b 45 08             	mov    0x8(%ebp),%eax
  800fc5:	ff d0                	call   *%eax
  800fc7:	83 c4 10             	add    $0x10,%esp
			putch('X', putdat);
  800fca:	83 ec 08             	sub    $0x8,%esp
  800fcd:	ff 75 0c             	pushl  0xc(%ebp)
  800fd0:	6a 58                	push   $0x58
  800fd2:	8b 45 08             	mov    0x8(%ebp),%eax
  800fd5:	ff d0                	call   *%eax
  800fd7:	83 c4 10             	add    $0x10,%esp
			putch('X', putdat);
  800fda:	83 ec 08             	sub    $0x8,%esp
  800fdd:	ff 75 0c             	pushl  0xc(%ebp)
  800fe0:	6a 58                	push   $0x58
  800fe2:	8b 45 08             	mov    0x8(%ebp),%eax
  800fe5:	ff d0                	call   *%eax
  800fe7:	83 c4 10             	add    $0x10,%esp
			break;
  800fea:	e9 ce 00 00 00       	jmp    8010bd <vprintfmt+0x3ce>

		// pointer
		case 'p':
			putch('0', putdat);
  800fef:	83 ec 08             	sub    $0x8,%esp
  800ff2:	ff 75 0c             	pushl  0xc(%ebp)
  800ff5:	6a 30                	push   $0x30
  800ff7:	8b 45 08             	mov    0x8(%ebp),%eax
  800ffa:	ff d0                	call   *%eax
  800ffc:	83 c4 10             	add    $0x10,%esp
			putch('x', putdat);
  800fff:	83 ec 08             	sub    $0x8,%esp
  801002:	ff 75 0c             	pushl  0xc(%ebp)
  801005:	6a 78                	push   $0x78
  801007:	8b 45 08             	mov    0x8(%ebp),%eax
  80100a:	ff d0                	call   *%eax
  80100c:	83 c4 10             	add    $0x10,%esp
			num = (unsigned long long)
				(uint32) va_arg(ap, void *);
  80100f:	8b 45 14             	mov    0x14(%ebp),%eax
  801012:	83 c0 04             	add    $0x4,%eax
  801015:	89 45 14             	mov    %eax,0x14(%ebp)
  801018:	8b 45 14             	mov    0x14(%ebp),%eax
  80101b:	83 e8 04             	sub    $0x4,%eax
  80101e:	8b 00                	mov    (%eax),%eax

		// pointer
		case 'p':
			putch('0', putdat);
			putch('x', putdat);
			num = (unsigned long long)
  801020:	89 45 f0             	mov    %eax,-0x10(%ebp)
  801023:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
				(uint32) va_arg(ap, void *);
			base = 16;
  80102a:	c7 45 ec 10 00 00 00 	movl   $0x10,-0x14(%ebp)
			goto number;
  801031:	eb 1f                	jmp    801052 <vprintfmt+0x363>

		// (unsigned) hexadecimal
		case 'x':
			num = getuint(&ap, lflag);
  801033:	83 ec 08             	sub    $0x8,%esp
  801036:	ff 75 e8             	pushl  -0x18(%ebp)
  801039:	8d 45 14             	lea    0x14(%ebp),%eax
  80103c:	50                   	push   %eax
  80103d:	e8 e7 fb ff ff       	call   800c29 <getuint>
  801042:	83 c4 10             	add    $0x10,%esp
  801045:	89 45 f0             	mov    %eax,-0x10(%ebp)
  801048:	89 55 f4             	mov    %edx,-0xc(%ebp)
			base = 16;
  80104b:	c7 45 ec 10 00 00 00 	movl   $0x10,-0x14(%ebp)
		number:
			printnum(putch, putdat, num, base, width, padc);
  801052:	0f be 55 db          	movsbl -0x25(%ebp),%edx
  801056:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801059:	83 ec 04             	sub    $0x4,%esp
  80105c:	52                   	push   %edx
  80105d:	ff 75 e4             	pushl  -0x1c(%ebp)
  801060:	50                   	push   %eax
  801061:	ff 75 f4             	pushl  -0xc(%ebp)
  801064:	ff 75 f0             	pushl  -0x10(%ebp)
  801067:	ff 75 0c             	pushl  0xc(%ebp)
  80106a:	ff 75 08             	pushl  0x8(%ebp)
  80106d:	e8 00 fb ff ff       	call   800b72 <printnum>
  801072:	83 c4 20             	add    $0x20,%esp
			break;
  801075:	eb 46                	jmp    8010bd <vprintfmt+0x3ce>

		// escaped '%' character
		case '%':
			putch(ch, putdat);
  801077:	83 ec 08             	sub    $0x8,%esp
  80107a:	ff 75 0c             	pushl  0xc(%ebp)
  80107d:	53                   	push   %ebx
  80107e:	8b 45 08             	mov    0x8(%ebp),%eax
  801081:	ff d0                	call   *%eax
  801083:	83 c4 10             	add    $0x10,%esp
			break;
  801086:	eb 35                	jmp    8010bd <vprintfmt+0x3ce>

		/**********************************/
		/*2023*/
		// DON'T Print Program Name & UD
		case '~':
			printProgName = 0;
  801088:	c6 05 40 04 b1 00 00 	movb   $0x0,0xb10440
			break;
  80108f:	eb 2c                	jmp    8010bd <vprintfmt+0x3ce>
		// Print Program Name & UD
		case '@':
			printProgName = 1;
  801091:	c6 05 40 04 b1 00 01 	movb   $0x1,0xb10440
			break;
  801098:	eb 23                	jmp    8010bd <vprintfmt+0x3ce>
		/**********************************/

		// unrecognized escape sequence - just print it literally
		default:
			putch('%', putdat);
  80109a:	83 ec 08             	sub    $0x8,%esp
  80109d:	ff 75 0c             	pushl  0xc(%ebp)
  8010a0:	6a 25                	push   $0x25
  8010a2:	8b 45 08             	mov    0x8(%ebp),%eax
  8010a5:	ff d0                	call   *%eax
  8010a7:	83 c4 10             	add    $0x10,%esp
			for (fmt--; fmt[-1] != '%'; fmt--)
  8010aa:	ff 4d 10             	decl   0x10(%ebp)
  8010ad:	eb 03                	jmp    8010b2 <vprintfmt+0x3c3>
  8010af:	ff 4d 10             	decl   0x10(%ebp)
  8010b2:	8b 45 10             	mov    0x10(%ebp),%eax
  8010b5:	48                   	dec    %eax
  8010b6:	8a 00                	mov    (%eax),%al
  8010b8:	3c 25                	cmp    $0x25,%al
  8010ba:	75 f3                	jne    8010af <vprintfmt+0x3c0>
				/* do nothing */;
			break;
  8010bc:	90                   	nop
		}
	}
  8010bd:	e9 35 fc ff ff       	jmp    800cf7 <vprintfmt+0x8>
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
			if (ch == '\0')
				return;
  8010c2:	90                   	nop
			for (fmt--; fmt[-1] != '%'; fmt--)
				/* do nothing */;
			break;
		}
	}
}
  8010c3:	8d 65 f8             	lea    -0x8(%ebp),%esp
  8010c6:	5b                   	pop    %ebx
  8010c7:	5e                   	pop    %esi
  8010c8:	5d                   	pop    %ebp
  8010c9:	c3                   	ret    

008010ca <printfmt>:

void
printfmt(void (*putch)(int, void*), void *putdat, const char *fmt, ...)
{
  8010ca:	55                   	push   %ebp
  8010cb:	89 e5                	mov    %esp,%ebp
  8010cd:	83 ec 18             	sub    $0x18,%esp
	va_list ap;

	va_start(ap, fmt);
  8010d0:	8d 45 10             	lea    0x10(%ebp),%eax
  8010d3:	83 c0 04             	add    $0x4,%eax
  8010d6:	89 45 f4             	mov    %eax,-0xc(%ebp)
	vprintfmt(putch, putdat, fmt, ap);
  8010d9:	8b 45 10             	mov    0x10(%ebp),%eax
  8010dc:	ff 75 f4             	pushl  -0xc(%ebp)
  8010df:	50                   	push   %eax
  8010e0:	ff 75 0c             	pushl  0xc(%ebp)
  8010e3:	ff 75 08             	pushl  0x8(%ebp)
  8010e6:	e8 04 fc ff ff       	call   800cef <vprintfmt>
  8010eb:	83 c4 10             	add    $0x10,%esp
	va_end(ap);
}
  8010ee:	90                   	nop
  8010ef:	c9                   	leave  
  8010f0:	c3                   	ret    

008010f1 <sprintputch>:
	int cnt;
};

static void
sprintputch(int ch, struct sprintbuf *b)
{
  8010f1:	55                   	push   %ebp
  8010f2:	89 e5                	mov    %esp,%ebp
	b->cnt++;
  8010f4:	8b 45 0c             	mov    0xc(%ebp),%eax
  8010f7:	8b 40 08             	mov    0x8(%eax),%eax
  8010fa:	8d 50 01             	lea    0x1(%eax),%edx
  8010fd:	8b 45 0c             	mov    0xc(%ebp),%eax
  801100:	89 50 08             	mov    %edx,0x8(%eax)
	if (b->buf < b->ebuf)
  801103:	8b 45 0c             	mov    0xc(%ebp),%eax
  801106:	8b 10                	mov    (%eax),%edx
  801108:	8b 45 0c             	mov    0xc(%ebp),%eax
  80110b:	8b 40 04             	mov    0x4(%eax),%eax
  80110e:	39 c2                	cmp    %eax,%edx
  801110:	73 12                	jae    801124 <sprintputch+0x33>
		*b->buf++ = ch;
  801112:	8b 45 0c             	mov    0xc(%ebp),%eax
  801115:	8b 00                	mov    (%eax),%eax
  801117:	8d 48 01             	lea    0x1(%eax),%ecx
  80111a:	8b 55 0c             	mov    0xc(%ebp),%edx
  80111d:	89 0a                	mov    %ecx,(%edx)
  80111f:	8b 55 08             	mov    0x8(%ebp),%edx
  801122:	88 10                	mov    %dl,(%eax)
}
  801124:	90                   	nop
  801125:	5d                   	pop    %ebp
  801126:	c3                   	ret    

00801127 <vsnprintf>:

int
vsnprintf(char *buf, int n, const char *fmt, va_list ap)
{
  801127:	55                   	push   %ebp
  801128:	89 e5                	mov    %esp,%ebp
  80112a:	83 ec 18             	sub    $0x18,%esp
	struct sprintbuf b = {buf, buf+n-1, 0};
  80112d:	8b 45 08             	mov    0x8(%ebp),%eax
  801130:	89 45 ec             	mov    %eax,-0x14(%ebp)
  801133:	8b 45 0c             	mov    0xc(%ebp),%eax
  801136:	8d 50 ff             	lea    -0x1(%eax),%edx
  801139:	8b 45 08             	mov    0x8(%ebp),%eax
  80113c:	01 d0                	add    %edx,%eax
  80113e:	89 45 f0             	mov    %eax,-0x10(%ebp)
  801141:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)

	if (buf == NULL || n < 1)
  801148:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  80114c:	74 06                	je     801154 <vsnprintf+0x2d>
  80114e:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  801152:	7f 07                	jg     80115b <vsnprintf+0x34>
		return -E_INVAL;
  801154:	b8 03 00 00 00       	mov    $0x3,%eax
  801159:	eb 20                	jmp    80117b <vsnprintf+0x54>

	// print the string to the buffer
	vprintfmt((void*)sprintputch, &b, fmt, ap);
  80115b:	ff 75 14             	pushl  0x14(%ebp)
  80115e:	ff 75 10             	pushl  0x10(%ebp)
  801161:	8d 45 ec             	lea    -0x14(%ebp),%eax
  801164:	50                   	push   %eax
  801165:	68 f1 10 80 00       	push   $0x8010f1
  80116a:	e8 80 fb ff ff       	call   800cef <vprintfmt>
  80116f:	83 c4 10             	add    $0x10,%esp

	// null terminate the buffer
	*b.buf = '\0';
  801172:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801175:	c6 00 00             	movb   $0x0,(%eax)

	return b.cnt;
  801178:	8b 45 f4             	mov    -0xc(%ebp),%eax
}
  80117b:	c9                   	leave  
  80117c:	c3                   	ret    

0080117d <snprintf>:

int
snprintf(char *buf, int n, const char *fmt, ...)
{
  80117d:	55                   	push   %ebp
  80117e:	89 e5                	mov    %esp,%ebp
  801180:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int rc;

	va_start(ap, fmt);
  801183:	8d 45 10             	lea    0x10(%ebp),%eax
  801186:	83 c0 04             	add    $0x4,%eax
  801189:	89 45 f4             	mov    %eax,-0xc(%ebp)
	rc = vsnprintf(buf, n, fmt, ap);
  80118c:	8b 45 10             	mov    0x10(%ebp),%eax
  80118f:	ff 75 f4             	pushl  -0xc(%ebp)
  801192:	50                   	push   %eax
  801193:	ff 75 0c             	pushl  0xc(%ebp)
  801196:	ff 75 08             	pushl  0x8(%ebp)
  801199:	e8 89 ff ff ff       	call   801127 <vsnprintf>
  80119e:	83 c4 10             	add    $0x10,%esp
  8011a1:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);

	return rc;
  8011a4:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  8011a7:	c9                   	leave  
  8011a8:	c3                   	ret    

008011a9 <strlen>:
#include <inc/string.h>
#include <inc/assert.h>

int
strlen(const char *s)
{
  8011a9:	55                   	push   %ebp
  8011aa:	89 e5                	mov    %esp,%ebp
  8011ac:	83 ec 10             	sub    $0x10,%esp
	int n;

	for (n = 0; *s != '\0'; s++)
  8011af:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  8011b6:	eb 06                	jmp    8011be <strlen+0x15>
		n++;
  8011b8:	ff 45 fc             	incl   -0x4(%ebp)
int
strlen(const char *s)
{
	int n;

	for (n = 0; *s != '\0'; s++)
  8011bb:	ff 45 08             	incl   0x8(%ebp)
  8011be:	8b 45 08             	mov    0x8(%ebp),%eax
  8011c1:	8a 00                	mov    (%eax),%al
  8011c3:	84 c0                	test   %al,%al
  8011c5:	75 f1                	jne    8011b8 <strlen+0xf>
		n++;
	return n;
  8011c7:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  8011ca:	c9                   	leave  
  8011cb:	c3                   	ret    

008011cc <strnlen>:

int
strnlen(const char *s, uint32 size)
{
  8011cc:	55                   	push   %ebp
  8011cd:	89 e5                	mov    %esp,%ebp
  8011cf:	83 ec 10             	sub    $0x10,%esp
	int n;

	for (n = 0; size > 0 && *s != '\0'; s++, size--)
  8011d2:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  8011d9:	eb 09                	jmp    8011e4 <strnlen+0x18>
		n++;
  8011db:	ff 45 fc             	incl   -0x4(%ebp)
int
strnlen(const char *s, uint32 size)
{
	int n;

	for (n = 0; size > 0 && *s != '\0'; s++, size--)
  8011de:	ff 45 08             	incl   0x8(%ebp)
  8011e1:	ff 4d 0c             	decl   0xc(%ebp)
  8011e4:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  8011e8:	74 09                	je     8011f3 <strnlen+0x27>
  8011ea:	8b 45 08             	mov    0x8(%ebp),%eax
  8011ed:	8a 00                	mov    (%eax),%al
  8011ef:	84 c0                	test   %al,%al
  8011f1:	75 e8                	jne    8011db <strnlen+0xf>
		n++;
	return n;
  8011f3:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  8011f6:	c9                   	leave  
  8011f7:	c3                   	ret    

008011f8 <strcpy>:

char *
strcpy(char *dst, const char *src)
{
  8011f8:	55                   	push   %ebp
  8011f9:	89 e5                	mov    %esp,%ebp
  8011fb:	83 ec 10             	sub    $0x10,%esp
	char *ret;

	ret = dst;
  8011fe:	8b 45 08             	mov    0x8(%ebp),%eax
  801201:	89 45 fc             	mov    %eax,-0x4(%ebp)
	while ((*dst++ = *src++) != '\0')
  801204:	90                   	nop
  801205:	8b 45 08             	mov    0x8(%ebp),%eax
  801208:	8d 50 01             	lea    0x1(%eax),%edx
  80120b:	89 55 08             	mov    %edx,0x8(%ebp)
  80120e:	8b 55 0c             	mov    0xc(%ebp),%edx
  801211:	8d 4a 01             	lea    0x1(%edx),%ecx
  801214:	89 4d 0c             	mov    %ecx,0xc(%ebp)
  801217:	8a 12                	mov    (%edx),%dl
  801219:	88 10                	mov    %dl,(%eax)
  80121b:	8a 00                	mov    (%eax),%al
  80121d:	84 c0                	test   %al,%al
  80121f:	75 e4                	jne    801205 <strcpy+0xd>
		/* do nothing */;
	return ret;
  801221:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  801224:	c9                   	leave  
  801225:	c3                   	ret    

00801226 <strncpy>:

char *
strncpy(char *dst, const char *src, uint32 size) {
  801226:	55                   	push   %ebp
  801227:	89 e5                	mov    %esp,%ebp
  801229:	83 ec 10             	sub    $0x10,%esp
	uint32 i;
	char *ret;

	ret = dst;
  80122c:	8b 45 08             	mov    0x8(%ebp),%eax
  80122f:	89 45 f8             	mov    %eax,-0x8(%ebp)
	for (i = 0; i < size; i++) {
  801232:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  801239:	eb 1f                	jmp    80125a <strncpy+0x34>
		*dst++ = *src;
  80123b:	8b 45 08             	mov    0x8(%ebp),%eax
  80123e:	8d 50 01             	lea    0x1(%eax),%edx
  801241:	89 55 08             	mov    %edx,0x8(%ebp)
  801244:	8b 55 0c             	mov    0xc(%ebp),%edx
  801247:	8a 12                	mov    (%edx),%dl
  801249:	88 10                	mov    %dl,(%eax)
		// If strlen(src) < size, null-pad 'dst' out to 'size' chars
		if (*src != '\0')
  80124b:	8b 45 0c             	mov    0xc(%ebp),%eax
  80124e:	8a 00                	mov    (%eax),%al
  801250:	84 c0                	test   %al,%al
  801252:	74 03                	je     801257 <strncpy+0x31>
			src++;
  801254:	ff 45 0c             	incl   0xc(%ebp)
strncpy(char *dst, const char *src, uint32 size) {
	uint32 i;
	char *ret;

	ret = dst;
	for (i = 0; i < size; i++) {
  801257:	ff 45 fc             	incl   -0x4(%ebp)
  80125a:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80125d:	3b 45 10             	cmp    0x10(%ebp),%eax
  801260:	72 d9                	jb     80123b <strncpy+0x15>
		*dst++ = *src;
		// If strlen(src) < size, null-pad 'dst' out to 'size' chars
		if (*src != '\0')
			src++;
	}
	return ret;
  801262:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  801265:	c9                   	leave  
  801266:	c3                   	ret    

00801267 <strlcpy>:

uint32
strlcpy(char *dst, const char *src, uint32 size)
{
  801267:	55                   	push   %ebp
  801268:	89 e5                	mov    %esp,%ebp
  80126a:	83 ec 10             	sub    $0x10,%esp
	char *dst_in;

	dst_in = dst;
  80126d:	8b 45 08             	mov    0x8(%ebp),%eax
  801270:	89 45 fc             	mov    %eax,-0x4(%ebp)
	if (size > 0) {
  801273:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  801277:	74 30                	je     8012a9 <strlcpy+0x42>
		while (--size > 0 && *src != '\0')
  801279:	eb 16                	jmp    801291 <strlcpy+0x2a>
			*dst++ = *src++;
  80127b:	8b 45 08             	mov    0x8(%ebp),%eax
  80127e:	8d 50 01             	lea    0x1(%eax),%edx
  801281:	89 55 08             	mov    %edx,0x8(%ebp)
  801284:	8b 55 0c             	mov    0xc(%ebp),%edx
  801287:	8d 4a 01             	lea    0x1(%edx),%ecx
  80128a:	89 4d 0c             	mov    %ecx,0xc(%ebp)
  80128d:	8a 12                	mov    (%edx),%dl
  80128f:	88 10                	mov    %dl,(%eax)
{
	char *dst_in;

	dst_in = dst;
	if (size > 0) {
		while (--size > 0 && *src != '\0')
  801291:	ff 4d 10             	decl   0x10(%ebp)
  801294:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  801298:	74 09                	je     8012a3 <strlcpy+0x3c>
  80129a:	8b 45 0c             	mov    0xc(%ebp),%eax
  80129d:	8a 00                	mov    (%eax),%al
  80129f:	84 c0                	test   %al,%al
  8012a1:	75 d8                	jne    80127b <strlcpy+0x14>
			*dst++ = *src++;
		*dst = '\0';
  8012a3:	8b 45 08             	mov    0x8(%ebp),%eax
  8012a6:	c6 00 00             	movb   $0x0,(%eax)
	}
	return dst - dst_in;
  8012a9:	8b 55 08             	mov    0x8(%ebp),%edx
  8012ac:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8012af:	29 c2                	sub    %eax,%edx
  8012b1:	89 d0                	mov    %edx,%eax
}
  8012b3:	c9                   	leave  
  8012b4:	c3                   	ret    

008012b5 <strcmp>:

int
strcmp(const char *p, const char *q)
{
  8012b5:	55                   	push   %ebp
  8012b6:	89 e5                	mov    %esp,%ebp
	while (*p && *p == *q)
  8012b8:	eb 06                	jmp    8012c0 <strcmp+0xb>
		p++, q++;
  8012ba:	ff 45 08             	incl   0x8(%ebp)
  8012bd:	ff 45 0c             	incl   0xc(%ebp)
}

int
strcmp(const char *p, const char *q)
{
	while (*p && *p == *q)
  8012c0:	8b 45 08             	mov    0x8(%ebp),%eax
  8012c3:	8a 00                	mov    (%eax),%al
  8012c5:	84 c0                	test   %al,%al
  8012c7:	74 0e                	je     8012d7 <strcmp+0x22>
  8012c9:	8b 45 08             	mov    0x8(%ebp),%eax
  8012cc:	8a 10                	mov    (%eax),%dl
  8012ce:	8b 45 0c             	mov    0xc(%ebp),%eax
  8012d1:	8a 00                	mov    (%eax),%al
  8012d3:	38 c2                	cmp    %al,%dl
  8012d5:	74 e3                	je     8012ba <strcmp+0x5>
		p++, q++;
	return (int) ((unsigned char) *p - (unsigned char) *q);
  8012d7:	8b 45 08             	mov    0x8(%ebp),%eax
  8012da:	8a 00                	mov    (%eax),%al
  8012dc:	0f b6 d0             	movzbl %al,%edx
  8012df:	8b 45 0c             	mov    0xc(%ebp),%eax
  8012e2:	8a 00                	mov    (%eax),%al
  8012e4:	0f b6 c0             	movzbl %al,%eax
  8012e7:	29 c2                	sub    %eax,%edx
  8012e9:	89 d0                	mov    %edx,%eax
}
  8012eb:	5d                   	pop    %ebp
  8012ec:	c3                   	ret    

008012ed <strncmp>:

int
strncmp(const char *p, const char *q, uint32 n)
{
  8012ed:	55                   	push   %ebp
  8012ee:	89 e5                	mov    %esp,%ebp
	while (n > 0 && *p && *p == *q)
  8012f0:	eb 09                	jmp    8012fb <strncmp+0xe>
		n--, p++, q++;
  8012f2:	ff 4d 10             	decl   0x10(%ebp)
  8012f5:	ff 45 08             	incl   0x8(%ebp)
  8012f8:	ff 45 0c             	incl   0xc(%ebp)
}

int
strncmp(const char *p, const char *q, uint32 n)
{
	while (n > 0 && *p && *p == *q)
  8012fb:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  8012ff:	74 17                	je     801318 <strncmp+0x2b>
  801301:	8b 45 08             	mov    0x8(%ebp),%eax
  801304:	8a 00                	mov    (%eax),%al
  801306:	84 c0                	test   %al,%al
  801308:	74 0e                	je     801318 <strncmp+0x2b>
  80130a:	8b 45 08             	mov    0x8(%ebp),%eax
  80130d:	8a 10                	mov    (%eax),%dl
  80130f:	8b 45 0c             	mov    0xc(%ebp),%eax
  801312:	8a 00                	mov    (%eax),%al
  801314:	38 c2                	cmp    %al,%dl
  801316:	74 da                	je     8012f2 <strncmp+0x5>
		n--, p++, q++;
	if (n == 0)
  801318:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  80131c:	75 07                	jne    801325 <strncmp+0x38>
		return 0;
  80131e:	b8 00 00 00 00       	mov    $0x0,%eax
  801323:	eb 14                	jmp    801339 <strncmp+0x4c>
	else
		return (int) ((unsigned char) *p - (unsigned char) *q);
  801325:	8b 45 08             	mov    0x8(%ebp),%eax
  801328:	8a 00                	mov    (%eax),%al
  80132a:	0f b6 d0             	movzbl %al,%edx
  80132d:	8b 45 0c             	mov    0xc(%ebp),%eax
  801330:	8a 00                	mov    (%eax),%al
  801332:	0f b6 c0             	movzbl %al,%eax
  801335:	29 c2                	sub    %eax,%edx
  801337:	89 d0                	mov    %edx,%eax
}
  801339:	5d                   	pop    %ebp
  80133a:	c3                   	ret    

0080133b <strchr>:

// Return a pointer to the first occurrence of 'c' in 's',
// or a null pointer if the string has no 'c'.
char *
strchr(const char *s, char c)
{
  80133b:	55                   	push   %ebp
  80133c:	89 e5                	mov    %esp,%ebp
  80133e:	83 ec 04             	sub    $0x4,%esp
  801341:	8b 45 0c             	mov    0xc(%ebp),%eax
  801344:	88 45 fc             	mov    %al,-0x4(%ebp)
	for (; *s; s++)
  801347:	eb 12                	jmp    80135b <strchr+0x20>
		if (*s == c)
  801349:	8b 45 08             	mov    0x8(%ebp),%eax
  80134c:	8a 00                	mov    (%eax),%al
  80134e:	3a 45 fc             	cmp    -0x4(%ebp),%al
  801351:	75 05                	jne    801358 <strchr+0x1d>
			return (char *) s;
  801353:	8b 45 08             	mov    0x8(%ebp),%eax
  801356:	eb 11                	jmp    801369 <strchr+0x2e>
// Return a pointer to the first occurrence of 'c' in 's',
// or a null pointer if the string has no 'c'.
char *
strchr(const char *s, char c)
{
	for (; *s; s++)
  801358:	ff 45 08             	incl   0x8(%ebp)
  80135b:	8b 45 08             	mov    0x8(%ebp),%eax
  80135e:	8a 00                	mov    (%eax),%al
  801360:	84 c0                	test   %al,%al
  801362:	75 e5                	jne    801349 <strchr+0xe>
		if (*s == c)
			return (char *) s;
	return 0;
  801364:	b8 00 00 00 00       	mov    $0x0,%eax
}
  801369:	c9                   	leave  
  80136a:	c3                   	ret    

0080136b <strfind>:

// Return a pointer to the first occurrence of 'c' in 's',
// or a pointer to the string-ending null character if the string has no 'c'.
char *
strfind(const char *s, char c)
{
  80136b:	55                   	push   %ebp
  80136c:	89 e5                	mov    %esp,%ebp
  80136e:	83 ec 04             	sub    $0x4,%esp
  801371:	8b 45 0c             	mov    0xc(%ebp),%eax
  801374:	88 45 fc             	mov    %al,-0x4(%ebp)
	for (; *s; s++)
  801377:	eb 0d                	jmp    801386 <strfind+0x1b>
		if (*s == c)
  801379:	8b 45 08             	mov    0x8(%ebp),%eax
  80137c:	8a 00                	mov    (%eax),%al
  80137e:	3a 45 fc             	cmp    -0x4(%ebp),%al
  801381:	74 0e                	je     801391 <strfind+0x26>
// Return a pointer to the first occurrence of 'c' in 's',
// or a pointer to the string-ending null character if the string has no 'c'.
char *
strfind(const char *s, char c)
{
	for (; *s; s++)
  801383:	ff 45 08             	incl   0x8(%ebp)
  801386:	8b 45 08             	mov    0x8(%ebp),%eax
  801389:	8a 00                	mov    (%eax),%al
  80138b:	84 c0                	test   %al,%al
  80138d:	75 ea                	jne    801379 <strfind+0xe>
  80138f:	eb 01                	jmp    801392 <strfind+0x27>
		if (*s == c)
			break;
  801391:	90                   	nop
	return (char *) s;
  801392:	8b 45 08             	mov    0x8(%ebp),%eax
}
  801395:	c9                   	leave  
  801396:	c3                   	ret    

00801397 <memset>:


void *
memset(void *v, int c, uint32 n)
{
  801397:	55                   	push   %ebp
  801398:	89 e5                	mov    %esp,%ebp
  80139a:	83 ec 10             	sub    $0x10,%esp
	char *p;
	int m;

	p = v;
  80139d:	8b 45 08             	mov    0x8(%ebp),%eax
  8013a0:	89 45 fc             	mov    %eax,-0x4(%ebp)
	m = n;
  8013a3:	8b 45 10             	mov    0x10(%ebp),%eax
  8013a6:	89 45 f8             	mov    %eax,-0x8(%ebp)
	while (--m >= 0)
  8013a9:	eb 0e                	jmp    8013b9 <memset+0x22>
		*p++ = c;
  8013ab:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8013ae:	8d 50 01             	lea    0x1(%eax),%edx
  8013b1:	89 55 fc             	mov    %edx,-0x4(%ebp)
  8013b4:	8b 55 0c             	mov    0xc(%ebp),%edx
  8013b7:	88 10                	mov    %dl,(%eax)
	char *p;
	int m;

	p = v;
	m = n;
	while (--m >= 0)
  8013b9:	ff 4d f8             	decl   -0x8(%ebp)
  8013bc:	83 7d f8 00          	cmpl   $0x0,-0x8(%ebp)
  8013c0:	79 e9                	jns    8013ab <memset+0x14>
		*p++ = c;

	return v;
  8013c2:	8b 45 08             	mov    0x8(%ebp),%eax
}
  8013c5:	c9                   	leave  
  8013c6:	c3                   	ret    

008013c7 <memcpy>:

void *
memcpy(void *dst, const void *src, uint32 n)
{
  8013c7:	55                   	push   %ebp
  8013c8:	89 e5                	mov    %esp,%ebp
  8013ca:	83 ec 10             	sub    $0x10,%esp
	const char *s;
	char *d;

	s = src;
  8013cd:	8b 45 0c             	mov    0xc(%ebp),%eax
  8013d0:	89 45 fc             	mov    %eax,-0x4(%ebp)
	d = dst;
  8013d3:	8b 45 08             	mov    0x8(%ebp),%eax
  8013d6:	89 45 f8             	mov    %eax,-0x8(%ebp)
	while (n-- > 0)
  8013d9:	eb 16                	jmp    8013f1 <memcpy+0x2a>
		*d++ = *s++;
  8013db:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8013de:	8d 50 01             	lea    0x1(%eax),%edx
  8013e1:	89 55 f8             	mov    %edx,-0x8(%ebp)
  8013e4:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8013e7:	8d 4a 01             	lea    0x1(%edx),%ecx
  8013ea:	89 4d fc             	mov    %ecx,-0x4(%ebp)
  8013ed:	8a 12                	mov    (%edx),%dl
  8013ef:	88 10                	mov    %dl,(%eax)
	const char *s;
	char *d;

	s = src;
	d = dst;
	while (n-- > 0)
  8013f1:	8b 45 10             	mov    0x10(%ebp),%eax
  8013f4:	8d 50 ff             	lea    -0x1(%eax),%edx
  8013f7:	89 55 10             	mov    %edx,0x10(%ebp)
  8013fa:	85 c0                	test   %eax,%eax
  8013fc:	75 dd                	jne    8013db <memcpy+0x14>
		*d++ = *s++;

	return dst;
  8013fe:	8b 45 08             	mov    0x8(%ebp),%eax
}
  801401:	c9                   	leave  
  801402:	c3                   	ret    

00801403 <memmove>:

void *
memmove(void *dst, const void *src, uint32 n)
{
  801403:	55                   	push   %ebp
  801404:	89 e5                	mov    %esp,%ebp
  801406:	83 ec 10             	sub    $0x10,%esp
	const char *s;
	char *d;

	s = src;
  801409:	8b 45 0c             	mov    0xc(%ebp),%eax
  80140c:	89 45 fc             	mov    %eax,-0x4(%ebp)
	d = dst;
  80140f:	8b 45 08             	mov    0x8(%ebp),%eax
  801412:	89 45 f8             	mov    %eax,-0x8(%ebp)
	if (s < d && s + n > d) {
  801415:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801418:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  80141b:	73 50                	jae    80146d <memmove+0x6a>
  80141d:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801420:	8b 45 10             	mov    0x10(%ebp),%eax
  801423:	01 d0                	add    %edx,%eax
  801425:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  801428:	76 43                	jbe    80146d <memmove+0x6a>
		s += n;
  80142a:	8b 45 10             	mov    0x10(%ebp),%eax
  80142d:	01 45 fc             	add    %eax,-0x4(%ebp)
		d += n;
  801430:	8b 45 10             	mov    0x10(%ebp),%eax
  801433:	01 45 f8             	add    %eax,-0x8(%ebp)
		while (n-- > 0)
  801436:	eb 10                	jmp    801448 <memmove+0x45>
			*--d = *--s;
  801438:	ff 4d f8             	decl   -0x8(%ebp)
  80143b:	ff 4d fc             	decl   -0x4(%ebp)
  80143e:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801441:	8a 10                	mov    (%eax),%dl
  801443:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801446:	88 10                	mov    %dl,(%eax)
	s = src;
	d = dst;
	if (s < d && s + n > d) {
		s += n;
		d += n;
		while (n-- > 0)
  801448:	8b 45 10             	mov    0x10(%ebp),%eax
  80144b:	8d 50 ff             	lea    -0x1(%eax),%edx
  80144e:	89 55 10             	mov    %edx,0x10(%ebp)
  801451:	85 c0                	test   %eax,%eax
  801453:	75 e3                	jne    801438 <memmove+0x35>
	const char *s;
	char *d;

	s = src;
	d = dst;
	if (s < d && s + n > d) {
  801455:	eb 23                	jmp    80147a <memmove+0x77>
		d += n;
		while (n-- > 0)
			*--d = *--s;
	} else
		while (n-- > 0)
			*d++ = *s++;
  801457:	8b 45 f8             	mov    -0x8(%ebp),%eax
  80145a:	8d 50 01             	lea    0x1(%eax),%edx
  80145d:	89 55 f8             	mov    %edx,-0x8(%ebp)
  801460:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801463:	8d 4a 01             	lea    0x1(%edx),%ecx
  801466:	89 4d fc             	mov    %ecx,-0x4(%ebp)
  801469:	8a 12                	mov    (%edx),%dl
  80146b:	88 10                	mov    %dl,(%eax)
		s += n;
		d += n;
		while (n-- > 0)
			*--d = *--s;
	} else
		while (n-- > 0)
  80146d:	8b 45 10             	mov    0x10(%ebp),%eax
  801470:	8d 50 ff             	lea    -0x1(%eax),%edx
  801473:	89 55 10             	mov    %edx,0x10(%ebp)
  801476:	85 c0                	test   %eax,%eax
  801478:	75 dd                	jne    801457 <memmove+0x54>
			*d++ = *s++;

	return dst;
  80147a:	8b 45 08             	mov    0x8(%ebp),%eax
}
  80147d:	c9                   	leave  
  80147e:	c3                   	ret    

0080147f <memcmp>:

int
memcmp(const void *v1, const void *v2, uint32 n)
{
  80147f:	55                   	push   %ebp
  801480:	89 e5                	mov    %esp,%ebp
  801482:	83 ec 10             	sub    $0x10,%esp
	const uint8 *s1 = (const uint8 *) v1;
  801485:	8b 45 08             	mov    0x8(%ebp),%eax
  801488:	89 45 fc             	mov    %eax,-0x4(%ebp)
	const uint8 *s2 = (const uint8 *) v2;
  80148b:	8b 45 0c             	mov    0xc(%ebp),%eax
  80148e:	89 45 f8             	mov    %eax,-0x8(%ebp)

	while (n-- > 0) {
  801491:	eb 2a                	jmp    8014bd <memcmp+0x3e>
		if (*s1 != *s2)
  801493:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801496:	8a 10                	mov    (%eax),%dl
  801498:	8b 45 f8             	mov    -0x8(%ebp),%eax
  80149b:	8a 00                	mov    (%eax),%al
  80149d:	38 c2                	cmp    %al,%dl
  80149f:	74 16                	je     8014b7 <memcmp+0x38>
			return (int) *s1 - (int) *s2;
  8014a1:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8014a4:	8a 00                	mov    (%eax),%al
  8014a6:	0f b6 d0             	movzbl %al,%edx
  8014a9:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8014ac:	8a 00                	mov    (%eax),%al
  8014ae:	0f b6 c0             	movzbl %al,%eax
  8014b1:	29 c2                	sub    %eax,%edx
  8014b3:	89 d0                	mov    %edx,%eax
  8014b5:	eb 18                	jmp    8014cf <memcmp+0x50>
		s1++, s2++;
  8014b7:	ff 45 fc             	incl   -0x4(%ebp)
  8014ba:	ff 45 f8             	incl   -0x8(%ebp)
memcmp(const void *v1, const void *v2, uint32 n)
{
	const uint8 *s1 = (const uint8 *) v1;
	const uint8 *s2 = (const uint8 *) v2;

	while (n-- > 0) {
  8014bd:	8b 45 10             	mov    0x10(%ebp),%eax
  8014c0:	8d 50 ff             	lea    -0x1(%eax),%edx
  8014c3:	89 55 10             	mov    %edx,0x10(%ebp)
  8014c6:	85 c0                	test   %eax,%eax
  8014c8:	75 c9                	jne    801493 <memcmp+0x14>
		if (*s1 != *s2)
			return (int) *s1 - (int) *s2;
		s1++, s2++;
	}

	return 0;
  8014ca:	b8 00 00 00 00       	mov    $0x0,%eax
}
  8014cf:	c9                   	leave  
  8014d0:	c3                   	ret    

008014d1 <memfind>:

void *
memfind(const void *s, int c, uint32 n)
{
  8014d1:	55                   	push   %ebp
  8014d2:	89 e5                	mov    %esp,%ebp
  8014d4:	83 ec 10             	sub    $0x10,%esp
	const void *ends = (const char *) s + n;
  8014d7:	8b 55 08             	mov    0x8(%ebp),%edx
  8014da:	8b 45 10             	mov    0x10(%ebp),%eax
  8014dd:	01 d0                	add    %edx,%eax
  8014df:	89 45 fc             	mov    %eax,-0x4(%ebp)
	for (; s < ends; s++)
  8014e2:	eb 15                	jmp    8014f9 <memfind+0x28>
		if (*(const unsigned char *) s == (unsigned char) c)
  8014e4:	8b 45 08             	mov    0x8(%ebp),%eax
  8014e7:	8a 00                	mov    (%eax),%al
  8014e9:	0f b6 d0             	movzbl %al,%edx
  8014ec:	8b 45 0c             	mov    0xc(%ebp),%eax
  8014ef:	0f b6 c0             	movzbl %al,%eax
  8014f2:	39 c2                	cmp    %eax,%edx
  8014f4:	74 0d                	je     801503 <memfind+0x32>

void *
memfind(const void *s, int c, uint32 n)
{
	const void *ends = (const char *) s + n;
	for (; s < ends; s++)
  8014f6:	ff 45 08             	incl   0x8(%ebp)
  8014f9:	8b 45 08             	mov    0x8(%ebp),%eax
  8014fc:	3b 45 fc             	cmp    -0x4(%ebp),%eax
  8014ff:	72 e3                	jb     8014e4 <memfind+0x13>
  801501:	eb 01                	jmp    801504 <memfind+0x33>
		if (*(const unsigned char *) s == (unsigned char) c)
			break;
  801503:	90                   	nop
	return (void *) s;
  801504:	8b 45 08             	mov    0x8(%ebp),%eax
}
  801507:	c9                   	leave  
  801508:	c3                   	ret    

00801509 <strtol>:

long
strtol(const char *s, char **endptr, int base)
{
  801509:	55                   	push   %ebp
  80150a:	89 e5                	mov    %esp,%ebp
  80150c:	83 ec 10             	sub    $0x10,%esp
	int neg = 0;
  80150f:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	long val = 0;
  801516:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)

	// gobble initial whitespace
	while (*s == ' ' || *s == '\t')
  80151d:	eb 03                	jmp    801522 <strtol+0x19>
		s++;
  80151f:	ff 45 08             	incl   0x8(%ebp)
{
	int neg = 0;
	long val = 0;

	// gobble initial whitespace
	while (*s == ' ' || *s == '\t')
  801522:	8b 45 08             	mov    0x8(%ebp),%eax
  801525:	8a 00                	mov    (%eax),%al
  801527:	3c 20                	cmp    $0x20,%al
  801529:	74 f4                	je     80151f <strtol+0x16>
  80152b:	8b 45 08             	mov    0x8(%ebp),%eax
  80152e:	8a 00                	mov    (%eax),%al
  801530:	3c 09                	cmp    $0x9,%al
  801532:	74 eb                	je     80151f <strtol+0x16>
		s++;

	// plus/minus sign
	if (*s == '+')
  801534:	8b 45 08             	mov    0x8(%ebp),%eax
  801537:	8a 00                	mov    (%eax),%al
  801539:	3c 2b                	cmp    $0x2b,%al
  80153b:	75 05                	jne    801542 <strtol+0x39>
		s++;
  80153d:	ff 45 08             	incl   0x8(%ebp)
  801540:	eb 13                	jmp    801555 <strtol+0x4c>
	else if (*s == '-')
  801542:	8b 45 08             	mov    0x8(%ebp),%eax
  801545:	8a 00                	mov    (%eax),%al
  801547:	3c 2d                	cmp    $0x2d,%al
  801549:	75 0a                	jne    801555 <strtol+0x4c>
		s++, neg = 1;
  80154b:	ff 45 08             	incl   0x8(%ebp)
  80154e:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)

	// hex or octal base prefix
	if ((base == 0 || base == 16) && (s[0] == '0' && s[1] == 'x'))
  801555:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  801559:	74 06                	je     801561 <strtol+0x58>
  80155b:	83 7d 10 10          	cmpl   $0x10,0x10(%ebp)
  80155f:	75 20                	jne    801581 <strtol+0x78>
  801561:	8b 45 08             	mov    0x8(%ebp),%eax
  801564:	8a 00                	mov    (%eax),%al
  801566:	3c 30                	cmp    $0x30,%al
  801568:	75 17                	jne    801581 <strtol+0x78>
  80156a:	8b 45 08             	mov    0x8(%ebp),%eax
  80156d:	40                   	inc    %eax
  80156e:	8a 00                	mov    (%eax),%al
  801570:	3c 78                	cmp    $0x78,%al
  801572:	75 0d                	jne    801581 <strtol+0x78>
		s += 2, base = 16;
  801574:	83 45 08 02          	addl   $0x2,0x8(%ebp)
  801578:	c7 45 10 10 00 00 00 	movl   $0x10,0x10(%ebp)
  80157f:	eb 28                	jmp    8015a9 <strtol+0xa0>
	else if (base == 0 && s[0] == '0')
  801581:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  801585:	75 15                	jne    80159c <strtol+0x93>
  801587:	8b 45 08             	mov    0x8(%ebp),%eax
  80158a:	8a 00                	mov    (%eax),%al
  80158c:	3c 30                	cmp    $0x30,%al
  80158e:	75 0c                	jne    80159c <strtol+0x93>
		s++, base = 8;
  801590:	ff 45 08             	incl   0x8(%ebp)
  801593:	c7 45 10 08 00 00 00 	movl   $0x8,0x10(%ebp)
  80159a:	eb 0d                	jmp    8015a9 <strtol+0xa0>
	else if (base == 0)
  80159c:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  8015a0:	75 07                	jne    8015a9 <strtol+0xa0>
		base = 10;
  8015a2:	c7 45 10 0a 00 00 00 	movl   $0xa,0x10(%ebp)

	// digits
	while (1) {
		int dig;

		if (*s >= '0' && *s <= '9')
  8015a9:	8b 45 08             	mov    0x8(%ebp),%eax
  8015ac:	8a 00                	mov    (%eax),%al
  8015ae:	3c 2f                	cmp    $0x2f,%al
  8015b0:	7e 19                	jle    8015cb <strtol+0xc2>
  8015b2:	8b 45 08             	mov    0x8(%ebp),%eax
  8015b5:	8a 00                	mov    (%eax),%al
  8015b7:	3c 39                	cmp    $0x39,%al
  8015b9:	7f 10                	jg     8015cb <strtol+0xc2>
			dig = *s - '0';
  8015bb:	8b 45 08             	mov    0x8(%ebp),%eax
  8015be:	8a 00                	mov    (%eax),%al
  8015c0:	0f be c0             	movsbl %al,%eax
  8015c3:	83 e8 30             	sub    $0x30,%eax
  8015c6:	89 45 f4             	mov    %eax,-0xc(%ebp)
  8015c9:	eb 42                	jmp    80160d <strtol+0x104>
		else if (*s >= 'a' && *s <= 'z')
  8015cb:	8b 45 08             	mov    0x8(%ebp),%eax
  8015ce:	8a 00                	mov    (%eax),%al
  8015d0:	3c 60                	cmp    $0x60,%al
  8015d2:	7e 19                	jle    8015ed <strtol+0xe4>
  8015d4:	8b 45 08             	mov    0x8(%ebp),%eax
  8015d7:	8a 00                	mov    (%eax),%al
  8015d9:	3c 7a                	cmp    $0x7a,%al
  8015db:	7f 10                	jg     8015ed <strtol+0xe4>
			dig = *s - 'a' + 10;
  8015dd:	8b 45 08             	mov    0x8(%ebp),%eax
  8015e0:	8a 00                	mov    (%eax),%al
  8015e2:	0f be c0             	movsbl %al,%eax
  8015e5:	83 e8 57             	sub    $0x57,%eax
  8015e8:	89 45 f4             	mov    %eax,-0xc(%ebp)
  8015eb:	eb 20                	jmp    80160d <strtol+0x104>
		else if (*s >= 'A' && *s <= 'Z')
  8015ed:	8b 45 08             	mov    0x8(%ebp),%eax
  8015f0:	8a 00                	mov    (%eax),%al
  8015f2:	3c 40                	cmp    $0x40,%al
  8015f4:	7e 39                	jle    80162f <strtol+0x126>
  8015f6:	8b 45 08             	mov    0x8(%ebp),%eax
  8015f9:	8a 00                	mov    (%eax),%al
  8015fb:	3c 5a                	cmp    $0x5a,%al
  8015fd:	7f 30                	jg     80162f <strtol+0x126>
			dig = *s - 'A' + 10;
  8015ff:	8b 45 08             	mov    0x8(%ebp),%eax
  801602:	8a 00                	mov    (%eax),%al
  801604:	0f be c0             	movsbl %al,%eax
  801607:	83 e8 37             	sub    $0x37,%eax
  80160a:	89 45 f4             	mov    %eax,-0xc(%ebp)
		else
			break;
		if (dig >= base)
  80160d:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801610:	3b 45 10             	cmp    0x10(%ebp),%eax
  801613:	7d 19                	jge    80162e <strtol+0x125>
			break;
		s++, val = (val * base) + dig;
  801615:	ff 45 08             	incl   0x8(%ebp)
  801618:	8b 45 f8             	mov    -0x8(%ebp),%eax
  80161b:	0f af 45 10          	imul   0x10(%ebp),%eax
  80161f:	89 c2                	mov    %eax,%edx
  801621:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801624:	01 d0                	add    %edx,%eax
  801626:	89 45 f8             	mov    %eax,-0x8(%ebp)
		// we don't properly detect overflow!
	}
  801629:	e9 7b ff ff ff       	jmp    8015a9 <strtol+0xa0>
		else if (*s >= 'A' && *s <= 'Z')
			dig = *s - 'A' + 10;
		else
			break;
		if (dig >= base)
			break;
  80162e:	90                   	nop
		s++, val = (val * base) + dig;
		// we don't properly detect overflow!
	}

	if (endptr)
  80162f:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  801633:	74 08                	je     80163d <strtol+0x134>
		*endptr = (char *) s;
  801635:	8b 45 0c             	mov    0xc(%ebp),%eax
  801638:	8b 55 08             	mov    0x8(%ebp),%edx
  80163b:	89 10                	mov    %edx,(%eax)
	return (neg ? -val : val);
  80163d:	83 7d fc 00          	cmpl   $0x0,-0x4(%ebp)
  801641:	74 07                	je     80164a <strtol+0x141>
  801643:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801646:	f7 d8                	neg    %eax
  801648:	eb 03                	jmp    80164d <strtol+0x144>
  80164a:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  80164d:	c9                   	leave  
  80164e:	c3                   	ret    

0080164f <ltostr>:

void
ltostr(long value, char *str)
{
  80164f:	55                   	push   %ebp
  801650:	89 e5                	mov    %esp,%ebp
  801652:	83 ec 20             	sub    $0x20,%esp
	int neg = 0;
  801655:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	int s = 0 ;
  80165c:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)

	// plus/minus sign
	if (value < 0)
  801663:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  801667:	79 13                	jns    80167c <ltostr+0x2d>
	{
		neg = 1;
  801669:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)
		str[0] = '-';
  801670:	8b 45 0c             	mov    0xc(%ebp),%eax
  801673:	c6 00 2d             	movb   $0x2d,(%eax)
		value = value * -1 ;
  801676:	f7 5d 08             	negl   0x8(%ebp)
		s++ ;
  801679:	ff 45 f8             	incl   -0x8(%ebp)
	}
	do
	{
		int mod = value % 10 ;
  80167c:	8b 45 08             	mov    0x8(%ebp),%eax
  80167f:	b9 0a 00 00 00       	mov    $0xa,%ecx
  801684:	99                   	cltd   
  801685:	f7 f9                	idiv   %ecx
  801687:	89 55 ec             	mov    %edx,-0x14(%ebp)
		str[s++] = mod + '0' ;
  80168a:	8b 45 f8             	mov    -0x8(%ebp),%eax
  80168d:	8d 50 01             	lea    0x1(%eax),%edx
  801690:	89 55 f8             	mov    %edx,-0x8(%ebp)
  801693:	89 c2                	mov    %eax,%edx
  801695:	8b 45 0c             	mov    0xc(%ebp),%eax
  801698:	01 d0                	add    %edx,%eax
  80169a:	8b 55 ec             	mov    -0x14(%ebp),%edx
  80169d:	83 c2 30             	add    $0x30,%edx
  8016a0:	88 10                	mov    %dl,(%eax)
		value = value / 10 ;
  8016a2:	8b 4d 08             	mov    0x8(%ebp),%ecx
  8016a5:	b8 67 66 66 66       	mov    $0x66666667,%eax
  8016aa:	f7 e9                	imul   %ecx
  8016ac:	c1 fa 02             	sar    $0x2,%edx
  8016af:	89 c8                	mov    %ecx,%eax
  8016b1:	c1 f8 1f             	sar    $0x1f,%eax
  8016b4:	29 c2                	sub    %eax,%edx
  8016b6:	89 d0                	mov    %edx,%eax
  8016b8:	89 45 08             	mov    %eax,0x8(%ebp)
	/*2023 FIX el7 :)*/
	//} while (value % 10 != 0);
	} while (value != 0);
  8016bb:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  8016bf:	75 bb                	jne    80167c <ltostr+0x2d>

	//reverse the string
	int start = 0 ;
  8016c1:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	int end = s-1 ;
  8016c8:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8016cb:	48                   	dec    %eax
  8016cc:	89 45 f0             	mov    %eax,-0x10(%ebp)
	if (neg)
  8016cf:	83 7d fc 00          	cmpl   $0x0,-0x4(%ebp)
  8016d3:	74 3d                	je     801712 <ltostr+0xc3>
		start = 1 ;
  8016d5:	c7 45 f4 01 00 00 00 	movl   $0x1,-0xc(%ebp)
	while(start<end)
  8016dc:	eb 34                	jmp    801712 <ltostr+0xc3>
	{
		char tmp = str[start] ;
  8016de:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8016e1:	8b 45 0c             	mov    0xc(%ebp),%eax
  8016e4:	01 d0                	add    %edx,%eax
  8016e6:	8a 00                	mov    (%eax),%al
  8016e8:	88 45 eb             	mov    %al,-0x15(%ebp)
		str[start] = str[end] ;
  8016eb:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8016ee:	8b 45 0c             	mov    0xc(%ebp),%eax
  8016f1:	01 c2                	add    %eax,%edx
  8016f3:	8b 4d f0             	mov    -0x10(%ebp),%ecx
  8016f6:	8b 45 0c             	mov    0xc(%ebp),%eax
  8016f9:	01 c8                	add    %ecx,%eax
  8016fb:	8a 00                	mov    (%eax),%al
  8016fd:	88 02                	mov    %al,(%edx)
		str[end] = tmp;
  8016ff:	8b 55 f0             	mov    -0x10(%ebp),%edx
  801702:	8b 45 0c             	mov    0xc(%ebp),%eax
  801705:	01 c2                	add    %eax,%edx
  801707:	8a 45 eb             	mov    -0x15(%ebp),%al
  80170a:	88 02                	mov    %al,(%edx)
		start++ ;
  80170c:	ff 45 f4             	incl   -0xc(%ebp)
		end-- ;
  80170f:	ff 4d f0             	decl   -0x10(%ebp)
	//reverse the string
	int start = 0 ;
	int end = s-1 ;
	if (neg)
		start = 1 ;
	while(start<end)
  801712:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801715:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  801718:	7c c4                	jl     8016de <ltostr+0x8f>
		str[end] = tmp;
		start++ ;
		end-- ;
	}

	str[s] = 0 ;
  80171a:	8b 55 f8             	mov    -0x8(%ebp),%edx
  80171d:	8b 45 0c             	mov    0xc(%ebp),%eax
  801720:	01 d0                	add    %edx,%eax
  801722:	c6 00 00             	movb   $0x0,(%eax)
	// we don't properly detect overflow!

}
  801725:	90                   	nop
  801726:	c9                   	leave  
  801727:	c3                   	ret    

00801728 <strcconcat>:

void
strcconcat(const char *str1, const char *str2, char *final)
{
  801728:	55                   	push   %ebp
  801729:	89 e5                	mov    %esp,%ebp
  80172b:	83 ec 10             	sub    $0x10,%esp
	int len1 = strlen(str1);
  80172e:	ff 75 08             	pushl  0x8(%ebp)
  801731:	e8 73 fa ff ff       	call   8011a9 <strlen>
  801736:	83 c4 04             	add    $0x4,%esp
  801739:	89 45 f4             	mov    %eax,-0xc(%ebp)
	int len2 = strlen(str2);
  80173c:	ff 75 0c             	pushl  0xc(%ebp)
  80173f:	e8 65 fa ff ff       	call   8011a9 <strlen>
  801744:	83 c4 04             	add    $0x4,%esp
  801747:	89 45 f0             	mov    %eax,-0x10(%ebp)
	int s = 0 ;
  80174a:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	for (s=0 ; s < len1 ; s++)
  801751:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  801758:	eb 17                	jmp    801771 <strcconcat+0x49>
		final[s] = str1[s] ;
  80175a:	8b 55 fc             	mov    -0x4(%ebp),%edx
  80175d:	8b 45 10             	mov    0x10(%ebp),%eax
  801760:	01 c2                	add    %eax,%edx
  801762:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  801765:	8b 45 08             	mov    0x8(%ebp),%eax
  801768:	01 c8                	add    %ecx,%eax
  80176a:	8a 00                	mov    (%eax),%al
  80176c:	88 02                	mov    %al,(%edx)
strcconcat(const char *str1, const char *str2, char *final)
{
	int len1 = strlen(str1);
	int len2 = strlen(str2);
	int s = 0 ;
	for (s=0 ; s < len1 ; s++)
  80176e:	ff 45 fc             	incl   -0x4(%ebp)
  801771:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801774:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  801777:	7c e1                	jl     80175a <strcconcat+0x32>
		final[s] = str1[s] ;

	int i = 0 ;
  801779:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
	for (i=0 ; i < len2 ; i++)
  801780:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
  801787:	eb 1f                	jmp    8017a8 <strcconcat+0x80>
		final[s++] = str2[i] ;
  801789:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80178c:	8d 50 01             	lea    0x1(%eax),%edx
  80178f:	89 55 fc             	mov    %edx,-0x4(%ebp)
  801792:	89 c2                	mov    %eax,%edx
  801794:	8b 45 10             	mov    0x10(%ebp),%eax
  801797:	01 c2                	add    %eax,%edx
  801799:	8b 4d f8             	mov    -0x8(%ebp),%ecx
  80179c:	8b 45 0c             	mov    0xc(%ebp),%eax
  80179f:	01 c8                	add    %ecx,%eax
  8017a1:	8a 00                	mov    (%eax),%al
  8017a3:	88 02                	mov    %al,(%edx)
	int s = 0 ;
	for (s=0 ; s < len1 ; s++)
		final[s] = str1[s] ;

	int i = 0 ;
	for (i=0 ; i < len2 ; i++)
  8017a5:	ff 45 f8             	incl   -0x8(%ebp)
  8017a8:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8017ab:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  8017ae:	7c d9                	jl     801789 <strcconcat+0x61>
		final[s++] = str2[i] ;

	final[s] = 0;
  8017b0:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8017b3:	8b 45 10             	mov    0x10(%ebp),%eax
  8017b6:	01 d0                	add    %edx,%eax
  8017b8:	c6 00 00             	movb   $0x0,(%eax)
}
  8017bb:	90                   	nop
  8017bc:	c9                   	leave  
  8017bd:	c3                   	ret    

008017be <strsplit>:
int strsplit(char *string, char *SPLIT_CHARS, char **argv, int * argc)
{
  8017be:	55                   	push   %ebp
  8017bf:	89 e5                	mov    %esp,%ebp
	// Parse the command string into splitchars-separated arguments
	*argc = 0;
  8017c1:	8b 45 14             	mov    0x14(%ebp),%eax
  8017c4:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	(argv)[*argc] = 0;
  8017ca:	8b 45 14             	mov    0x14(%ebp),%eax
  8017cd:	8b 00                	mov    (%eax),%eax
  8017cf:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  8017d6:	8b 45 10             	mov    0x10(%ebp),%eax
  8017d9:	01 d0                	add    %edx,%eax
  8017db:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	while (1)
	{
		// trim splitchars
		while (*string && strchr(SPLIT_CHARS, *string))
  8017e1:	eb 0c                	jmp    8017ef <strsplit+0x31>
			*string++ = 0;
  8017e3:	8b 45 08             	mov    0x8(%ebp),%eax
  8017e6:	8d 50 01             	lea    0x1(%eax),%edx
  8017e9:	89 55 08             	mov    %edx,0x8(%ebp)
  8017ec:	c6 00 00             	movb   $0x0,(%eax)
	*argc = 0;
	(argv)[*argc] = 0;
	while (1)
	{
		// trim splitchars
		while (*string && strchr(SPLIT_CHARS, *string))
  8017ef:	8b 45 08             	mov    0x8(%ebp),%eax
  8017f2:	8a 00                	mov    (%eax),%al
  8017f4:	84 c0                	test   %al,%al
  8017f6:	74 18                	je     801810 <strsplit+0x52>
  8017f8:	8b 45 08             	mov    0x8(%ebp),%eax
  8017fb:	8a 00                	mov    (%eax),%al
  8017fd:	0f be c0             	movsbl %al,%eax
  801800:	50                   	push   %eax
  801801:	ff 75 0c             	pushl  0xc(%ebp)
  801804:	e8 32 fb ff ff       	call   80133b <strchr>
  801809:	83 c4 08             	add    $0x8,%esp
  80180c:	85 c0                	test   %eax,%eax
  80180e:	75 d3                	jne    8017e3 <strsplit+0x25>
			*string++ = 0;

		//if the command string is finished, then break the loop
		if (*string == 0)
  801810:	8b 45 08             	mov    0x8(%ebp),%eax
  801813:	8a 00                	mov    (%eax),%al
  801815:	84 c0                	test   %al,%al
  801817:	74 5a                	je     801873 <strsplit+0xb5>
			break;

		//check current number of arguments
		if (*argc == MAX_ARGUMENTS-1)
  801819:	8b 45 14             	mov    0x14(%ebp),%eax
  80181c:	8b 00                	mov    (%eax),%eax
  80181e:	83 f8 0f             	cmp    $0xf,%eax
  801821:	75 07                	jne    80182a <strsplit+0x6c>
		{
			return 0;
  801823:	b8 00 00 00 00       	mov    $0x0,%eax
  801828:	eb 66                	jmp    801890 <strsplit+0xd2>
		}

		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
  80182a:	8b 45 14             	mov    0x14(%ebp),%eax
  80182d:	8b 00                	mov    (%eax),%eax
  80182f:	8d 48 01             	lea    0x1(%eax),%ecx
  801832:	8b 55 14             	mov    0x14(%ebp),%edx
  801835:	89 0a                	mov    %ecx,(%edx)
  801837:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  80183e:	8b 45 10             	mov    0x10(%ebp),%eax
  801841:	01 c2                	add    %eax,%edx
  801843:	8b 45 08             	mov    0x8(%ebp),%eax
  801846:	89 02                	mov    %eax,(%edx)
		while (*string && !strchr(SPLIT_CHARS, *string))
  801848:	eb 03                	jmp    80184d <strsplit+0x8f>
			string++;
  80184a:	ff 45 08             	incl   0x8(%ebp)
			return 0;
		}

		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
		while (*string && !strchr(SPLIT_CHARS, *string))
  80184d:	8b 45 08             	mov    0x8(%ebp),%eax
  801850:	8a 00                	mov    (%eax),%al
  801852:	84 c0                	test   %al,%al
  801854:	74 8b                	je     8017e1 <strsplit+0x23>
  801856:	8b 45 08             	mov    0x8(%ebp),%eax
  801859:	8a 00                	mov    (%eax),%al
  80185b:	0f be c0             	movsbl %al,%eax
  80185e:	50                   	push   %eax
  80185f:	ff 75 0c             	pushl  0xc(%ebp)
  801862:	e8 d4 fa ff ff       	call   80133b <strchr>
  801867:	83 c4 08             	add    $0x8,%esp
  80186a:	85 c0                	test   %eax,%eax
  80186c:	74 dc                	je     80184a <strsplit+0x8c>
			string++;
	}
  80186e:	e9 6e ff ff ff       	jmp    8017e1 <strsplit+0x23>
		while (*string && strchr(SPLIT_CHARS, *string))
			*string++ = 0;

		//if the command string is finished, then break the loop
		if (*string == 0)
			break;
  801873:	90                   	nop
		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
		while (*string && !strchr(SPLIT_CHARS, *string))
			string++;
	}
	(argv)[*argc] = 0;
  801874:	8b 45 14             	mov    0x14(%ebp),%eax
  801877:	8b 00                	mov    (%eax),%eax
  801879:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  801880:	8b 45 10             	mov    0x10(%ebp),%eax
  801883:	01 d0                	add    %edx,%eax
  801885:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	return 1 ;
  80188b:	b8 01 00 00 00       	mov    $0x1,%eax
}
  801890:	c9                   	leave  
  801891:	c3                   	ret    

00801892 <str2lower>:


char* str2lower(char *dst, const char *src)
{
  801892:	55                   	push   %ebp
  801893:	89 e5                	mov    %esp,%ebp
  801895:	83 ec 08             	sub    $0x8,%esp
	//[PROJECT]
	panic("str2lower is not implemented yet!");
  801898:	83 ec 04             	sub    $0x4,%esp
  80189b:	68 c8 28 80 00       	push   $0x8028c8
  8018a0:	68 3f 01 00 00       	push   $0x13f
  8018a5:	68 ea 28 80 00       	push   $0x8028ea
  8018aa:	e8 a9 ef ff ff       	call   800858 <_panic>

008018af <syscall>:
#include <inc/syscall.h>
#include <inc/lib.h>

static inline uint32
syscall(int num, uint32 a1, uint32 a2, uint32 a3, uint32 a4, uint32 a5)
{
  8018af:	55                   	push   %ebp
  8018b0:	89 e5                	mov    %esp,%ebp
  8018b2:	57                   	push   %edi
  8018b3:	56                   	push   %esi
  8018b4:	53                   	push   %ebx
  8018b5:	83 ec 10             	sub    $0x10,%esp
	//
	// The last clause tells the assembler that this can
	// potentially change the condition codes and arbitrary
	// memory locations.

	asm volatile("int %1\n"
  8018b8:	8b 45 08             	mov    0x8(%ebp),%eax
  8018bb:	8b 55 0c             	mov    0xc(%ebp),%edx
  8018be:	8b 4d 10             	mov    0x10(%ebp),%ecx
  8018c1:	8b 5d 14             	mov    0x14(%ebp),%ebx
  8018c4:	8b 7d 18             	mov    0x18(%ebp),%edi
  8018c7:	8b 75 1c             	mov    0x1c(%ebp),%esi
  8018ca:	cd 30                	int    $0x30
  8018cc:	89 45 f0             	mov    %eax,-0x10(%ebp)
		  "b" (a3),
		  "D" (a4),
		  "S" (a5)
		: "cc", "memory");

	return ret;
  8018cf:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  8018d2:	83 c4 10             	add    $0x10,%esp
  8018d5:	5b                   	pop    %ebx
  8018d6:	5e                   	pop    %esi
  8018d7:	5f                   	pop    %edi
  8018d8:	5d                   	pop    %ebp
  8018d9:	c3                   	ret    

008018da <sys_cputs>:

void
sys_cputs(const char *s, uint32 len, uint8 printProgName)
{
  8018da:	55                   	push   %ebp
  8018db:	89 e5                	mov    %esp,%ebp
  8018dd:	83 ec 04             	sub    $0x4,%esp
  8018e0:	8b 45 10             	mov    0x10(%ebp),%eax
  8018e3:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputs, (uint32) s, len, (uint32)printProgName, 0, 0);
  8018e6:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  8018ea:	8b 45 08             	mov    0x8(%ebp),%eax
  8018ed:	6a 00                	push   $0x0
  8018ef:	6a 00                	push   $0x0
  8018f1:	52                   	push   %edx
  8018f2:	ff 75 0c             	pushl  0xc(%ebp)
  8018f5:	50                   	push   %eax
  8018f6:	6a 00                	push   $0x0
  8018f8:	e8 b2 ff ff ff       	call   8018af <syscall>
  8018fd:	83 c4 18             	add    $0x18,%esp
}
  801900:	90                   	nop
  801901:	c9                   	leave  
  801902:	c3                   	ret    

00801903 <sys_cgetc>:

int
sys_cgetc(void)
{
  801903:	55                   	push   %ebp
  801904:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_cgetc, 0, 0, 0, 0, 0);
  801906:	6a 00                	push   $0x0
  801908:	6a 00                	push   $0x0
  80190a:	6a 00                	push   $0x0
  80190c:	6a 00                	push   $0x0
  80190e:	6a 00                	push   $0x0
  801910:	6a 02                	push   $0x2
  801912:	e8 98 ff ff ff       	call   8018af <syscall>
  801917:	83 c4 18             	add    $0x18,%esp
}
  80191a:	c9                   	leave  
  80191b:	c3                   	ret    

0080191c <sys_lock_cons>:

void sys_lock_cons(void)
{
  80191c:	55                   	push   %ebp
  80191d:	89 e5                	mov    %esp,%ebp
	syscall(SYS_lock_cons, 0, 0, 0, 0, 0);
  80191f:	6a 00                	push   $0x0
  801921:	6a 00                	push   $0x0
  801923:	6a 00                	push   $0x0
  801925:	6a 00                	push   $0x0
  801927:	6a 00                	push   $0x0
  801929:	6a 03                	push   $0x3
  80192b:	e8 7f ff ff ff       	call   8018af <syscall>
  801930:	83 c4 18             	add    $0x18,%esp
}
  801933:	90                   	nop
  801934:	c9                   	leave  
  801935:	c3                   	ret    

00801936 <sys_unlock_cons>:
void sys_unlock_cons(void)
{
  801936:	55                   	push   %ebp
  801937:	89 e5                	mov    %esp,%ebp
	syscall(SYS_unlock_cons, 0, 0, 0, 0, 0);
  801939:	6a 00                	push   $0x0
  80193b:	6a 00                	push   $0x0
  80193d:	6a 00                	push   $0x0
  80193f:	6a 00                	push   $0x0
  801941:	6a 00                	push   $0x0
  801943:	6a 04                	push   $0x4
  801945:	e8 65 ff ff ff       	call   8018af <syscall>
  80194a:	83 c4 18             	add    $0x18,%esp
}
  80194d:	90                   	nop
  80194e:	c9                   	leave  
  80194f:	c3                   	ret    

00801950 <__sys_allocate_page>:

int __sys_allocate_page(void *va, int perm)
{
  801950:	55                   	push   %ebp
  801951:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_allocate_page, (uint32) va, perm, 0 , 0, 0);
  801953:	8b 55 0c             	mov    0xc(%ebp),%edx
  801956:	8b 45 08             	mov    0x8(%ebp),%eax
  801959:	6a 00                	push   $0x0
  80195b:	6a 00                	push   $0x0
  80195d:	6a 00                	push   $0x0
  80195f:	52                   	push   %edx
  801960:	50                   	push   %eax
  801961:	6a 08                	push   $0x8
  801963:	e8 47 ff ff ff       	call   8018af <syscall>
  801968:	83 c4 18             	add    $0x18,%esp
}
  80196b:	c9                   	leave  
  80196c:	c3                   	ret    

0080196d <__sys_map_frame>:

int __sys_map_frame(int32 srcenv, void *srcva, int32 dstenv, void *dstva, int perm)
{
  80196d:	55                   	push   %ebp
  80196e:	89 e5                	mov    %esp,%ebp
  801970:	56                   	push   %esi
  801971:	53                   	push   %ebx
	return syscall(SYS_map_frame, srcenv, (uint32) srcva, dstenv, (uint32) dstva, perm);
  801972:	8b 75 18             	mov    0x18(%ebp),%esi
  801975:	8b 5d 14             	mov    0x14(%ebp),%ebx
  801978:	8b 4d 10             	mov    0x10(%ebp),%ecx
  80197b:	8b 55 0c             	mov    0xc(%ebp),%edx
  80197e:	8b 45 08             	mov    0x8(%ebp),%eax
  801981:	56                   	push   %esi
  801982:	53                   	push   %ebx
  801983:	51                   	push   %ecx
  801984:	52                   	push   %edx
  801985:	50                   	push   %eax
  801986:	6a 09                	push   $0x9
  801988:	e8 22 ff ff ff       	call   8018af <syscall>
  80198d:	83 c4 18             	add    $0x18,%esp
}
  801990:	8d 65 f8             	lea    -0x8(%ebp),%esp
  801993:	5b                   	pop    %ebx
  801994:	5e                   	pop    %esi
  801995:	5d                   	pop    %ebp
  801996:	c3                   	ret    

00801997 <__sys_unmap_frame>:

int __sys_unmap_frame(int32 envid, void *va)
{
  801997:	55                   	push   %ebp
  801998:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_unmap_frame, envid, (uint32) va, 0, 0, 0);
  80199a:	8b 55 0c             	mov    0xc(%ebp),%edx
  80199d:	8b 45 08             	mov    0x8(%ebp),%eax
  8019a0:	6a 00                	push   $0x0
  8019a2:	6a 00                	push   $0x0
  8019a4:	6a 00                	push   $0x0
  8019a6:	52                   	push   %edx
  8019a7:	50                   	push   %eax
  8019a8:	6a 0a                	push   $0xa
  8019aa:	e8 00 ff ff ff       	call   8018af <syscall>
  8019af:	83 c4 18             	add    $0x18,%esp
}
  8019b2:	c9                   	leave  
  8019b3:	c3                   	ret    

008019b4 <sys_calculate_required_frames>:

uint32 sys_calculate_required_frames(uint32 start_virtual_address, uint32 size)
{
  8019b4:	55                   	push   %ebp
  8019b5:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_req_frames, start_virtual_address, (uint32) size, 0, 0, 0);
  8019b7:	6a 00                	push   $0x0
  8019b9:	6a 00                	push   $0x0
  8019bb:	6a 00                	push   $0x0
  8019bd:	ff 75 0c             	pushl  0xc(%ebp)
  8019c0:	ff 75 08             	pushl  0x8(%ebp)
  8019c3:	6a 0b                	push   $0xb
  8019c5:	e8 e5 fe ff ff       	call   8018af <syscall>
  8019ca:	83 c4 18             	add    $0x18,%esp
}
  8019cd:	c9                   	leave  
  8019ce:	c3                   	ret    

008019cf <sys_calculate_free_frames>:

uint32 sys_calculate_free_frames()
{
  8019cf:	55                   	push   %ebp
  8019d0:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_free_frames, 0, 0, 0, 0, 0);
  8019d2:	6a 00                	push   $0x0
  8019d4:	6a 00                	push   $0x0
  8019d6:	6a 00                	push   $0x0
  8019d8:	6a 00                	push   $0x0
  8019da:	6a 00                	push   $0x0
  8019dc:	6a 0c                	push   $0xc
  8019de:	e8 cc fe ff ff       	call   8018af <syscall>
  8019e3:	83 c4 18             	add    $0x18,%esp
}
  8019e6:	c9                   	leave  
  8019e7:	c3                   	ret    

008019e8 <sys_calculate_modified_frames>:
uint32 sys_calculate_modified_frames()
{
  8019e8:	55                   	push   %ebp
  8019e9:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_modified_frames, 0, 0, 0, 0, 0);
  8019eb:	6a 00                	push   $0x0
  8019ed:	6a 00                	push   $0x0
  8019ef:	6a 00                	push   $0x0
  8019f1:	6a 00                	push   $0x0
  8019f3:	6a 00                	push   $0x0
  8019f5:	6a 0d                	push   $0xd
  8019f7:	e8 b3 fe ff ff       	call   8018af <syscall>
  8019fc:	83 c4 18             	add    $0x18,%esp
}
  8019ff:	c9                   	leave  
  801a00:	c3                   	ret    

00801a01 <sys_calculate_notmod_frames>:

uint32 sys_calculate_notmod_frames()
{
  801a01:	55                   	push   %ebp
  801a02:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_notmod_frames, 0, 0, 0, 0, 0);
  801a04:	6a 00                	push   $0x0
  801a06:	6a 00                	push   $0x0
  801a08:	6a 00                	push   $0x0
  801a0a:	6a 00                	push   $0x0
  801a0c:	6a 00                	push   $0x0
  801a0e:	6a 0e                	push   $0xe
  801a10:	e8 9a fe ff ff       	call   8018af <syscall>
  801a15:	83 c4 18             	add    $0x18,%esp
}
  801a18:	c9                   	leave  
  801a19:	c3                   	ret    

00801a1a <sys_pf_calculate_allocated_pages>:

int sys_pf_calculate_allocated_pages()
{
  801a1a:	55                   	push   %ebp
  801a1b:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_pf_calc_allocated_pages, 0,0,0,0,0);
  801a1d:	6a 00                	push   $0x0
  801a1f:	6a 00                	push   $0x0
  801a21:	6a 00                	push   $0x0
  801a23:	6a 00                	push   $0x0
  801a25:	6a 00                	push   $0x0
  801a27:	6a 0f                	push   $0xf
  801a29:	e8 81 fe ff ff       	call   8018af <syscall>
  801a2e:	83 c4 18             	add    $0x18,%esp
}
  801a31:	c9                   	leave  
  801a32:	c3                   	ret    

00801a33 <sys_calculate_pages_tobe_removed_ready_exit>:

int sys_calculate_pages_tobe_removed_ready_exit(uint32 WS_or_MEMORY_flag)
{
  801a33:	55                   	push   %ebp
  801a34:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calculate_pages_tobe_removed_ready_exit, WS_or_MEMORY_flag,0,0,0,0);
  801a36:	6a 00                	push   $0x0
  801a38:	6a 00                	push   $0x0
  801a3a:	6a 00                	push   $0x0
  801a3c:	6a 00                	push   $0x0
  801a3e:	ff 75 08             	pushl  0x8(%ebp)
  801a41:	6a 10                	push   $0x10
  801a43:	e8 67 fe ff ff       	call   8018af <syscall>
  801a48:	83 c4 18             	add    $0x18,%esp
}
  801a4b:	c9                   	leave  
  801a4c:	c3                   	ret    

00801a4d <sys_scarce_memory>:

void sys_scarce_memory()
{
  801a4d:	55                   	push   %ebp
  801a4e:	89 e5                	mov    %esp,%ebp
	syscall(SYS_scarce_memory,0,0,0,0,0);
  801a50:	6a 00                	push   $0x0
  801a52:	6a 00                	push   $0x0
  801a54:	6a 00                	push   $0x0
  801a56:	6a 00                	push   $0x0
  801a58:	6a 00                	push   $0x0
  801a5a:	6a 11                	push   $0x11
  801a5c:	e8 4e fe ff ff       	call   8018af <syscall>
  801a61:	83 c4 18             	add    $0x18,%esp
}
  801a64:	90                   	nop
  801a65:	c9                   	leave  
  801a66:	c3                   	ret    

00801a67 <sys_cputc>:

void
sys_cputc(const char c)
{
  801a67:	55                   	push   %ebp
  801a68:	89 e5                	mov    %esp,%ebp
  801a6a:	83 ec 04             	sub    $0x4,%esp
  801a6d:	8b 45 08             	mov    0x8(%ebp),%eax
  801a70:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputc, (uint32) c, 0, 0, 0, 0);
  801a73:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  801a77:	6a 00                	push   $0x0
  801a79:	6a 00                	push   $0x0
  801a7b:	6a 00                	push   $0x0
  801a7d:	6a 00                	push   $0x0
  801a7f:	50                   	push   %eax
  801a80:	6a 01                	push   $0x1
  801a82:	e8 28 fe ff ff       	call   8018af <syscall>
  801a87:	83 c4 18             	add    $0x18,%esp
}
  801a8a:	90                   	nop
  801a8b:	c9                   	leave  
  801a8c:	c3                   	ret    

00801a8d <sys_clear_ffl>:


//NEW'12: BONUS2 Testing
void
sys_clear_ffl()
{
  801a8d:	55                   	push   %ebp
  801a8e:	89 e5                	mov    %esp,%ebp
	syscall(SYS_clearFFL,0, 0, 0, 0, 0);
  801a90:	6a 00                	push   $0x0
  801a92:	6a 00                	push   $0x0
  801a94:	6a 00                	push   $0x0
  801a96:	6a 00                	push   $0x0
  801a98:	6a 00                	push   $0x0
  801a9a:	6a 14                	push   $0x14
  801a9c:	e8 0e fe ff ff       	call   8018af <syscall>
  801aa1:	83 c4 18             	add    $0x18,%esp
}
  801aa4:	90                   	nop
  801aa5:	c9                   	leave  
  801aa6:	c3                   	ret    

00801aa7 <sys_createSharedObject>:

int sys_createSharedObject(char* shareName, uint32 size, uint8 isWritable, void* virtual_address)
{
  801aa7:	55                   	push   %ebp
  801aa8:	89 e5                	mov    %esp,%ebp
  801aaa:	83 ec 04             	sub    $0x4,%esp
  801aad:	8b 45 10             	mov    0x10(%ebp),%eax
  801ab0:	88 45 fc             	mov    %al,-0x4(%ebp)
	return syscall(SYS_create_shared_object,(uint32)shareName, (uint32)size, isWritable, (uint32)virtual_address,  0);
  801ab3:	8b 4d 14             	mov    0x14(%ebp),%ecx
  801ab6:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  801aba:	8b 45 08             	mov    0x8(%ebp),%eax
  801abd:	6a 00                	push   $0x0
  801abf:	51                   	push   %ecx
  801ac0:	52                   	push   %edx
  801ac1:	ff 75 0c             	pushl  0xc(%ebp)
  801ac4:	50                   	push   %eax
  801ac5:	6a 15                	push   $0x15
  801ac7:	e8 e3 fd ff ff       	call   8018af <syscall>
  801acc:	83 c4 18             	add    $0x18,%esp
}
  801acf:	c9                   	leave  
  801ad0:	c3                   	ret    

00801ad1 <sys_getSizeOfSharedObject>:

//2017:
int sys_getSizeOfSharedObject(int32 ownerID, char* shareName)
{
  801ad1:	55                   	push   %ebp
  801ad2:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_size_of_shared_object,(uint32) ownerID, (uint32)shareName, 0, 0, 0);
  801ad4:	8b 55 0c             	mov    0xc(%ebp),%edx
  801ad7:	8b 45 08             	mov    0x8(%ebp),%eax
  801ada:	6a 00                	push   $0x0
  801adc:	6a 00                	push   $0x0
  801ade:	6a 00                	push   $0x0
  801ae0:	52                   	push   %edx
  801ae1:	50                   	push   %eax
  801ae2:	6a 16                	push   $0x16
  801ae4:	e8 c6 fd ff ff       	call   8018af <syscall>
  801ae9:	83 c4 18             	add    $0x18,%esp
}
  801aec:	c9                   	leave  
  801aed:	c3                   	ret    

00801aee <sys_getSharedObject>:
//==========

int sys_getSharedObject(int32 ownerID, char* shareName, void* virtual_address)
{
  801aee:	55                   	push   %ebp
  801aef:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_shared_object,(uint32) ownerID, (uint32)shareName, (uint32)virtual_address, 0, 0);
  801af1:	8b 4d 10             	mov    0x10(%ebp),%ecx
  801af4:	8b 55 0c             	mov    0xc(%ebp),%edx
  801af7:	8b 45 08             	mov    0x8(%ebp),%eax
  801afa:	6a 00                	push   $0x0
  801afc:	6a 00                	push   $0x0
  801afe:	51                   	push   %ecx
  801aff:	52                   	push   %edx
  801b00:	50                   	push   %eax
  801b01:	6a 17                	push   $0x17
  801b03:	e8 a7 fd ff ff       	call   8018af <syscall>
  801b08:	83 c4 18             	add    $0x18,%esp
}
  801b0b:	c9                   	leave  
  801b0c:	c3                   	ret    

00801b0d <sys_freeSharedObject>:

int sys_freeSharedObject(int32 sharedObjectID, void *startVA)
{
  801b0d:	55                   	push   %ebp
  801b0e:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_free_shared_object,(uint32) sharedObjectID, (uint32) startVA, 0, 0, 0);
  801b10:	8b 55 0c             	mov    0xc(%ebp),%edx
  801b13:	8b 45 08             	mov    0x8(%ebp),%eax
  801b16:	6a 00                	push   $0x0
  801b18:	6a 00                	push   $0x0
  801b1a:	6a 00                	push   $0x0
  801b1c:	52                   	push   %edx
  801b1d:	50                   	push   %eax
  801b1e:	6a 18                	push   $0x18
  801b20:	e8 8a fd ff ff       	call   8018af <syscall>
  801b25:	83 c4 18             	add    $0x18,%esp
}
  801b28:	c9                   	leave  
  801b29:	c3                   	ret    

00801b2a <sys_create_env>:

int sys_create_env(char* programName, unsigned int page_WS_size,unsigned int LRU_second_list_size,unsigned int percent_WS_pages_to_remove)
{
  801b2a:	55                   	push   %ebp
  801b2b:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_create_env,(uint32)programName, (uint32)page_WS_size,(uint32)LRU_second_list_size, (uint32)percent_WS_pages_to_remove, 0);
  801b2d:	8b 45 08             	mov    0x8(%ebp),%eax
  801b30:	6a 00                	push   $0x0
  801b32:	ff 75 14             	pushl  0x14(%ebp)
  801b35:	ff 75 10             	pushl  0x10(%ebp)
  801b38:	ff 75 0c             	pushl  0xc(%ebp)
  801b3b:	50                   	push   %eax
  801b3c:	6a 19                	push   $0x19
  801b3e:	e8 6c fd ff ff       	call   8018af <syscall>
  801b43:	83 c4 18             	add    $0x18,%esp
}
  801b46:	c9                   	leave  
  801b47:	c3                   	ret    

00801b48 <sys_run_env>:

void sys_run_env(int32 envId)
{
  801b48:	55                   	push   %ebp
  801b49:	89 e5                	mov    %esp,%ebp
	syscall(SYS_run_env, (int32)envId, 0, 0, 0, 0);
  801b4b:	8b 45 08             	mov    0x8(%ebp),%eax
  801b4e:	6a 00                	push   $0x0
  801b50:	6a 00                	push   $0x0
  801b52:	6a 00                	push   $0x0
  801b54:	6a 00                	push   $0x0
  801b56:	50                   	push   %eax
  801b57:	6a 1a                	push   $0x1a
  801b59:	e8 51 fd ff ff       	call   8018af <syscall>
  801b5e:	83 c4 18             	add    $0x18,%esp
}
  801b61:	90                   	nop
  801b62:	c9                   	leave  
  801b63:	c3                   	ret    

00801b64 <sys_destroy_env>:

int sys_destroy_env(int32  envid)
{
  801b64:	55                   	push   %ebp
  801b65:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_destroy_env, envid, 0, 0, 0, 0);
  801b67:	8b 45 08             	mov    0x8(%ebp),%eax
  801b6a:	6a 00                	push   $0x0
  801b6c:	6a 00                	push   $0x0
  801b6e:	6a 00                	push   $0x0
  801b70:	6a 00                	push   $0x0
  801b72:	50                   	push   %eax
  801b73:	6a 1b                	push   $0x1b
  801b75:	e8 35 fd ff ff       	call   8018af <syscall>
  801b7a:	83 c4 18             	add    $0x18,%esp
}
  801b7d:	c9                   	leave  
  801b7e:	c3                   	ret    

00801b7f <sys_getenvid>:

int32 sys_getenvid(void)
{
  801b7f:	55                   	push   %ebp
  801b80:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvid, 0, 0, 0, 0, 0);
  801b82:	6a 00                	push   $0x0
  801b84:	6a 00                	push   $0x0
  801b86:	6a 00                	push   $0x0
  801b88:	6a 00                	push   $0x0
  801b8a:	6a 00                	push   $0x0
  801b8c:	6a 05                	push   $0x5
  801b8e:	e8 1c fd ff ff       	call   8018af <syscall>
  801b93:	83 c4 18             	add    $0x18,%esp
}
  801b96:	c9                   	leave  
  801b97:	c3                   	ret    

00801b98 <sys_getenvindex>:

//2017
int32 sys_getenvindex(void)
{
  801b98:	55                   	push   %ebp
  801b99:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvindex, 0, 0, 0, 0, 0);
  801b9b:	6a 00                	push   $0x0
  801b9d:	6a 00                	push   $0x0
  801b9f:	6a 00                	push   $0x0
  801ba1:	6a 00                	push   $0x0
  801ba3:	6a 00                	push   $0x0
  801ba5:	6a 06                	push   $0x6
  801ba7:	e8 03 fd ff ff       	call   8018af <syscall>
  801bac:	83 c4 18             	add    $0x18,%esp
}
  801baf:	c9                   	leave  
  801bb0:	c3                   	ret    

00801bb1 <sys_getparentenvid>:

int32 sys_getparentenvid(void)
{
  801bb1:	55                   	push   %ebp
  801bb2:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getparentenvid, 0, 0, 0, 0, 0);
  801bb4:	6a 00                	push   $0x0
  801bb6:	6a 00                	push   $0x0
  801bb8:	6a 00                	push   $0x0
  801bba:	6a 00                	push   $0x0
  801bbc:	6a 00                	push   $0x0
  801bbe:	6a 07                	push   $0x7
  801bc0:	e8 ea fc ff ff       	call   8018af <syscall>
  801bc5:	83 c4 18             	add    $0x18,%esp
}
  801bc8:	c9                   	leave  
  801bc9:	c3                   	ret    

00801bca <sys_exit_env>:


void sys_exit_env(void)
{
  801bca:	55                   	push   %ebp
  801bcb:	89 e5                	mov    %esp,%ebp
	syscall(SYS_exit_env, 0, 0, 0, 0, 0);
  801bcd:	6a 00                	push   $0x0
  801bcf:	6a 00                	push   $0x0
  801bd1:	6a 00                	push   $0x0
  801bd3:	6a 00                	push   $0x0
  801bd5:	6a 00                	push   $0x0
  801bd7:	6a 1c                	push   $0x1c
  801bd9:	e8 d1 fc ff ff       	call   8018af <syscall>
  801bde:	83 c4 18             	add    $0x18,%esp
}
  801be1:	90                   	nop
  801be2:	c9                   	leave  
  801be3:	c3                   	ret    

00801be4 <sys_get_virtual_time>:


struct uint64 sys_get_virtual_time()
{
  801be4:	55                   	push   %ebp
  801be5:	89 e5                	mov    %esp,%ebp
  801be7:	83 ec 10             	sub    $0x10,%esp
	struct uint64 result;
	syscall(SYS_get_virtual_time, (uint32)&(result.low), (uint32)&(result.hi), 0, 0, 0);
  801bea:	8d 45 f8             	lea    -0x8(%ebp),%eax
  801bed:	8d 50 04             	lea    0x4(%eax),%edx
  801bf0:	8d 45 f8             	lea    -0x8(%ebp),%eax
  801bf3:	6a 00                	push   $0x0
  801bf5:	6a 00                	push   $0x0
  801bf7:	6a 00                	push   $0x0
  801bf9:	52                   	push   %edx
  801bfa:	50                   	push   %eax
  801bfb:	6a 1d                	push   $0x1d
  801bfd:	e8 ad fc ff ff       	call   8018af <syscall>
  801c02:	83 c4 18             	add    $0x18,%esp
	return result;
  801c05:	8b 4d 08             	mov    0x8(%ebp),%ecx
  801c08:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801c0b:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801c0e:	89 01                	mov    %eax,(%ecx)
  801c10:	89 51 04             	mov    %edx,0x4(%ecx)
}
  801c13:	8b 45 08             	mov    0x8(%ebp),%eax
  801c16:	c9                   	leave  
  801c17:	c2 04 00             	ret    $0x4

00801c1a <sys_move_user_mem>:

// 2014
void sys_move_user_mem(uint32 src_virtual_address, uint32 dst_virtual_address, uint32 size)
{
  801c1a:	55                   	push   %ebp
  801c1b:	89 e5                	mov    %esp,%ebp
	syscall(SYS_move_user_mem, src_virtual_address, dst_virtual_address, size, 0, 0);
  801c1d:	6a 00                	push   $0x0
  801c1f:	6a 00                	push   $0x0
  801c21:	ff 75 10             	pushl  0x10(%ebp)
  801c24:	ff 75 0c             	pushl  0xc(%ebp)
  801c27:	ff 75 08             	pushl  0x8(%ebp)
  801c2a:	6a 13                	push   $0x13
  801c2c:	e8 7e fc ff ff       	call   8018af <syscall>
  801c31:	83 c4 18             	add    $0x18,%esp
	return ;
  801c34:	90                   	nop
}
  801c35:	c9                   	leave  
  801c36:	c3                   	ret    

00801c37 <sys_rcr2>:
uint32 sys_rcr2()
{
  801c37:	55                   	push   %ebp
  801c38:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_rcr2, 0, 0, 0, 0, 0);
  801c3a:	6a 00                	push   $0x0
  801c3c:	6a 00                	push   $0x0
  801c3e:	6a 00                	push   $0x0
  801c40:	6a 00                	push   $0x0
  801c42:	6a 00                	push   $0x0
  801c44:	6a 1e                	push   $0x1e
  801c46:	e8 64 fc ff ff       	call   8018af <syscall>
  801c4b:	83 c4 18             	add    $0x18,%esp
}
  801c4e:	c9                   	leave  
  801c4f:	c3                   	ret    

00801c50 <sys_bypassPageFault>:

void sys_bypassPageFault(uint8 instrLength)
{
  801c50:	55                   	push   %ebp
  801c51:	89 e5                	mov    %esp,%ebp
  801c53:	83 ec 04             	sub    $0x4,%esp
  801c56:	8b 45 08             	mov    0x8(%ebp),%eax
  801c59:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_bypassPageFault, instrLength, 0, 0, 0, 0);
  801c5c:	0f b6 45 fc          	movzbl -0x4(%ebp),%eax
  801c60:	6a 00                	push   $0x0
  801c62:	6a 00                	push   $0x0
  801c64:	6a 00                	push   $0x0
  801c66:	6a 00                	push   $0x0
  801c68:	50                   	push   %eax
  801c69:	6a 1f                	push   $0x1f
  801c6b:	e8 3f fc ff ff       	call   8018af <syscall>
  801c70:	83 c4 18             	add    $0x18,%esp
	return ;
  801c73:	90                   	nop
}
  801c74:	c9                   	leave  
  801c75:	c3                   	ret    

00801c76 <rsttst>:
void rsttst()
{
  801c76:	55                   	push   %ebp
  801c77:	89 e5                	mov    %esp,%ebp
	syscall(SYS_rsttst, 0, 0, 0, 0, 0);
  801c79:	6a 00                	push   $0x0
  801c7b:	6a 00                	push   $0x0
  801c7d:	6a 00                	push   $0x0
  801c7f:	6a 00                	push   $0x0
  801c81:	6a 00                	push   $0x0
  801c83:	6a 21                	push   $0x21
  801c85:	e8 25 fc ff ff       	call   8018af <syscall>
  801c8a:	83 c4 18             	add    $0x18,%esp
	return ;
  801c8d:	90                   	nop
}
  801c8e:	c9                   	leave  
  801c8f:	c3                   	ret    

00801c90 <tst>:
void tst(uint32 n, uint32 v1, uint32 v2, char c, int inv)
{
  801c90:	55                   	push   %ebp
  801c91:	89 e5                	mov    %esp,%ebp
  801c93:	83 ec 04             	sub    $0x4,%esp
  801c96:	8b 45 14             	mov    0x14(%ebp),%eax
  801c99:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_testNum, n, v1, v2, c, inv);
  801c9c:	8b 55 18             	mov    0x18(%ebp),%edx
  801c9f:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  801ca3:	52                   	push   %edx
  801ca4:	50                   	push   %eax
  801ca5:	ff 75 10             	pushl  0x10(%ebp)
  801ca8:	ff 75 0c             	pushl  0xc(%ebp)
  801cab:	ff 75 08             	pushl  0x8(%ebp)
  801cae:	6a 20                	push   $0x20
  801cb0:	e8 fa fb ff ff       	call   8018af <syscall>
  801cb5:	83 c4 18             	add    $0x18,%esp
	return ;
  801cb8:	90                   	nop
}
  801cb9:	c9                   	leave  
  801cba:	c3                   	ret    

00801cbb <chktst>:
void chktst(uint32 n)
{
  801cbb:	55                   	push   %ebp
  801cbc:	89 e5                	mov    %esp,%ebp
	syscall(SYS_chktst, n, 0, 0, 0, 0);
  801cbe:	6a 00                	push   $0x0
  801cc0:	6a 00                	push   $0x0
  801cc2:	6a 00                	push   $0x0
  801cc4:	6a 00                	push   $0x0
  801cc6:	ff 75 08             	pushl  0x8(%ebp)
  801cc9:	6a 22                	push   $0x22
  801ccb:	e8 df fb ff ff       	call   8018af <syscall>
  801cd0:	83 c4 18             	add    $0x18,%esp
	return ;
  801cd3:	90                   	nop
}
  801cd4:	c9                   	leave  
  801cd5:	c3                   	ret    

00801cd6 <inctst>:

void inctst()
{
  801cd6:	55                   	push   %ebp
  801cd7:	89 e5                	mov    %esp,%ebp
	syscall(SYS_inctst, 0, 0, 0, 0, 0);
  801cd9:	6a 00                	push   $0x0
  801cdb:	6a 00                	push   $0x0
  801cdd:	6a 00                	push   $0x0
  801cdf:	6a 00                	push   $0x0
  801ce1:	6a 00                	push   $0x0
  801ce3:	6a 23                	push   $0x23
  801ce5:	e8 c5 fb ff ff       	call   8018af <syscall>
  801cea:	83 c4 18             	add    $0x18,%esp
	return ;
  801ced:	90                   	nop
}
  801cee:	c9                   	leave  
  801cef:	c3                   	ret    

00801cf0 <gettst>:
uint32 gettst()
{
  801cf0:	55                   	push   %ebp
  801cf1:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_gettst, 0, 0, 0, 0, 0);
  801cf3:	6a 00                	push   $0x0
  801cf5:	6a 00                	push   $0x0
  801cf7:	6a 00                	push   $0x0
  801cf9:	6a 00                	push   $0x0
  801cfb:	6a 00                	push   $0x0
  801cfd:	6a 24                	push   $0x24
  801cff:	e8 ab fb ff ff       	call   8018af <syscall>
  801d04:	83 c4 18             	add    $0x18,%esp
}
  801d07:	c9                   	leave  
  801d08:	c3                   	ret    

00801d09 <sys_isUHeapPlacementStrategyFIRSTFIT>:


//2015
uint32 sys_isUHeapPlacementStrategyFIRSTFIT()
{
  801d09:	55                   	push   %ebp
  801d0a:	89 e5                	mov    %esp,%ebp
  801d0c:	83 ec 10             	sub    $0x10,%esp
	uint32 ret = syscall(SYS_get_heap_strategy, 0, 0, 0, 0, 0);
  801d0f:	6a 00                	push   $0x0
  801d11:	6a 00                	push   $0x0
  801d13:	6a 00                	push   $0x0
  801d15:	6a 00                	push   $0x0
  801d17:	6a 00                	push   $0x0
  801d19:	6a 25                	push   $0x25
  801d1b:	e8 8f fb ff ff       	call   8018af <syscall>
  801d20:	83 c4 18             	add    $0x18,%esp
  801d23:	89 45 fc             	mov    %eax,-0x4(%ebp)
	if (ret == UHP_PLACE_FIRSTFIT)
  801d26:	83 7d fc 01          	cmpl   $0x1,-0x4(%ebp)
  801d2a:	75 07                	jne    801d33 <sys_isUHeapPlacementStrategyFIRSTFIT+0x2a>
		return 1;
  801d2c:	b8 01 00 00 00       	mov    $0x1,%eax
  801d31:	eb 05                	jmp    801d38 <sys_isUHeapPlacementStrategyFIRSTFIT+0x2f>
	else
		return 0;
  801d33:	b8 00 00 00 00       	mov    $0x0,%eax
}
  801d38:	c9                   	leave  
  801d39:	c3                   	ret    

00801d3a <sys_isUHeapPlacementStrategyBESTFIT>:
uint32 sys_isUHeapPlacementStrategyBESTFIT()
{
  801d3a:	55                   	push   %ebp
  801d3b:	89 e5                	mov    %esp,%ebp
  801d3d:	83 ec 10             	sub    $0x10,%esp
	uint32 ret = syscall(SYS_get_heap_strategy, 0, 0, 0, 0, 0);
  801d40:	6a 00                	push   $0x0
  801d42:	6a 00                	push   $0x0
  801d44:	6a 00                	push   $0x0
  801d46:	6a 00                	push   $0x0
  801d48:	6a 00                	push   $0x0
  801d4a:	6a 25                	push   $0x25
  801d4c:	e8 5e fb ff ff       	call   8018af <syscall>
  801d51:	83 c4 18             	add    $0x18,%esp
  801d54:	89 45 fc             	mov    %eax,-0x4(%ebp)
	if (ret == UHP_PLACE_BESTFIT)
  801d57:	83 7d fc 02          	cmpl   $0x2,-0x4(%ebp)
  801d5b:	75 07                	jne    801d64 <sys_isUHeapPlacementStrategyBESTFIT+0x2a>
		return 1;
  801d5d:	b8 01 00 00 00       	mov    $0x1,%eax
  801d62:	eb 05                	jmp    801d69 <sys_isUHeapPlacementStrategyBESTFIT+0x2f>
	else
		return 0;
  801d64:	b8 00 00 00 00       	mov    $0x0,%eax
}
  801d69:	c9                   	leave  
  801d6a:	c3                   	ret    

00801d6b <sys_isUHeapPlacementStrategyNEXTFIT>:
uint32 sys_isUHeapPlacementStrategyNEXTFIT()
{
  801d6b:	55                   	push   %ebp
  801d6c:	89 e5                	mov    %esp,%ebp
  801d6e:	83 ec 10             	sub    $0x10,%esp
	uint32 ret = syscall(SYS_get_heap_strategy, 0, 0, 0, 0, 0);
  801d71:	6a 00                	push   $0x0
  801d73:	6a 00                	push   $0x0
  801d75:	6a 00                	push   $0x0
  801d77:	6a 00                	push   $0x0
  801d79:	6a 00                	push   $0x0
  801d7b:	6a 25                	push   $0x25
  801d7d:	e8 2d fb ff ff       	call   8018af <syscall>
  801d82:	83 c4 18             	add    $0x18,%esp
  801d85:	89 45 fc             	mov    %eax,-0x4(%ebp)
	if (ret == UHP_PLACE_NEXTFIT)
  801d88:	83 7d fc 03          	cmpl   $0x3,-0x4(%ebp)
  801d8c:	75 07                	jne    801d95 <sys_isUHeapPlacementStrategyNEXTFIT+0x2a>
		return 1;
  801d8e:	b8 01 00 00 00       	mov    $0x1,%eax
  801d93:	eb 05                	jmp    801d9a <sys_isUHeapPlacementStrategyNEXTFIT+0x2f>
	else
		return 0;
  801d95:	b8 00 00 00 00       	mov    $0x0,%eax
}
  801d9a:	c9                   	leave  
  801d9b:	c3                   	ret    

00801d9c <sys_isUHeapPlacementStrategyWORSTFIT>:
uint32 sys_isUHeapPlacementStrategyWORSTFIT()
{
  801d9c:	55                   	push   %ebp
  801d9d:	89 e5                	mov    %esp,%ebp
  801d9f:	83 ec 10             	sub    $0x10,%esp
	uint32 ret = syscall(SYS_get_heap_strategy, 0, 0, 0, 0, 0);
  801da2:	6a 00                	push   $0x0
  801da4:	6a 00                	push   $0x0
  801da6:	6a 00                	push   $0x0
  801da8:	6a 00                	push   $0x0
  801daa:	6a 00                	push   $0x0
  801dac:	6a 25                	push   $0x25
  801dae:	e8 fc fa ff ff       	call   8018af <syscall>
  801db3:	83 c4 18             	add    $0x18,%esp
  801db6:	89 45 fc             	mov    %eax,-0x4(%ebp)
	if (ret == UHP_PLACE_WORSTFIT)
  801db9:	83 7d fc 04          	cmpl   $0x4,-0x4(%ebp)
  801dbd:	75 07                	jne    801dc6 <sys_isUHeapPlacementStrategyWORSTFIT+0x2a>
		return 1;
  801dbf:	b8 01 00 00 00       	mov    $0x1,%eax
  801dc4:	eb 05                	jmp    801dcb <sys_isUHeapPlacementStrategyWORSTFIT+0x2f>
	else
		return 0;
  801dc6:	b8 00 00 00 00       	mov    $0x0,%eax
}
  801dcb:	c9                   	leave  
  801dcc:	c3                   	ret    

00801dcd <sys_set_uheap_strategy>:

void sys_set_uheap_strategy(uint32 heapStrategy)
{
  801dcd:	55                   	push   %ebp
  801dce:	89 e5                	mov    %esp,%ebp
	syscall(SYS_set_heap_strategy, heapStrategy, 0, 0, 0, 0);
  801dd0:	6a 00                	push   $0x0
  801dd2:	6a 00                	push   $0x0
  801dd4:	6a 00                	push   $0x0
  801dd6:	6a 00                	push   $0x0
  801dd8:	ff 75 08             	pushl  0x8(%ebp)
  801ddb:	6a 26                	push   $0x26
  801ddd:	e8 cd fa ff ff       	call   8018af <syscall>
  801de2:	83 c4 18             	add    $0x18,%esp
	return ;
  801de5:	90                   	nop
}
  801de6:	c9                   	leave  
  801de7:	c3                   	ret    

00801de8 <sys_check_LRU_lists>:

//2020
int sys_check_LRU_lists(uint32* active_list_content, uint32* second_list_content, int actual_active_list_size, int actual_second_list_size)
{
  801de8:	55                   	push   %ebp
  801de9:	89 e5                	mov    %esp,%ebp
  801deb:	53                   	push   %ebx
	return syscall(SYS_check_LRU_lists, (uint32)active_list_content, (uint32)second_list_content, (uint32)actual_active_list_size, (uint32)actual_second_list_size, 0);
  801dec:	8b 5d 14             	mov    0x14(%ebp),%ebx
  801def:	8b 4d 10             	mov    0x10(%ebp),%ecx
  801df2:	8b 55 0c             	mov    0xc(%ebp),%edx
  801df5:	8b 45 08             	mov    0x8(%ebp),%eax
  801df8:	6a 00                	push   $0x0
  801dfa:	53                   	push   %ebx
  801dfb:	51                   	push   %ecx
  801dfc:	52                   	push   %edx
  801dfd:	50                   	push   %eax
  801dfe:	6a 27                	push   $0x27
  801e00:	e8 aa fa ff ff       	call   8018af <syscall>
  801e05:	83 c4 18             	add    $0x18,%esp
}
  801e08:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  801e0b:	c9                   	leave  
  801e0c:	c3                   	ret    

00801e0d <sys_check_LRU_lists_free>:

int sys_check_LRU_lists_free(uint32* list_content, int list_size)
{
  801e0d:	55                   	push   %ebp
  801e0e:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_LRU_lists_free, (uint32)list_content, (uint32)list_size , 0, 0, 0);
  801e10:	8b 55 0c             	mov    0xc(%ebp),%edx
  801e13:	8b 45 08             	mov    0x8(%ebp),%eax
  801e16:	6a 00                	push   $0x0
  801e18:	6a 00                	push   $0x0
  801e1a:	6a 00                	push   $0x0
  801e1c:	52                   	push   %edx
  801e1d:	50                   	push   %eax
  801e1e:	6a 28                	push   $0x28
  801e20:	e8 8a fa ff ff       	call   8018af <syscall>
  801e25:	83 c4 18             	add    $0x18,%esp
}
  801e28:	c9                   	leave  
  801e29:	c3                   	ret    

00801e2a <sys_check_WS_list>:

int sys_check_WS_list(uint32* WS_list_content, int actual_WS_list_size, uint32 last_WS_element_content, bool chk_in_order)
{
  801e2a:	55                   	push   %ebp
  801e2b:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_WS_list, (uint32)WS_list_content, (uint32)actual_WS_list_size , last_WS_element_content, (uint32)chk_in_order, 0);
  801e2d:	8b 4d 14             	mov    0x14(%ebp),%ecx
  801e30:	8b 55 0c             	mov    0xc(%ebp),%edx
  801e33:	8b 45 08             	mov    0x8(%ebp),%eax
  801e36:	6a 00                	push   $0x0
  801e38:	51                   	push   %ecx
  801e39:	ff 75 10             	pushl  0x10(%ebp)
  801e3c:	52                   	push   %edx
  801e3d:	50                   	push   %eax
  801e3e:	6a 29                	push   $0x29
  801e40:	e8 6a fa ff ff       	call   8018af <syscall>
  801e45:	83 c4 18             	add    $0x18,%esp
}
  801e48:	c9                   	leave  
  801e49:	c3                   	ret    

00801e4a <sys_allocate_chunk>:
void sys_allocate_chunk(uint32 virtual_address, uint32 size, uint32 perms)
{
  801e4a:	55                   	push   %ebp
  801e4b:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_chunk_in_mem, virtual_address, size, perms, 0, 0);
  801e4d:	6a 00                	push   $0x0
  801e4f:	6a 00                	push   $0x0
  801e51:	ff 75 10             	pushl  0x10(%ebp)
  801e54:	ff 75 0c             	pushl  0xc(%ebp)
  801e57:	ff 75 08             	pushl  0x8(%ebp)
  801e5a:	6a 12                	push   $0x12
  801e5c:	e8 4e fa ff ff       	call   8018af <syscall>
  801e61:	83 c4 18             	add    $0x18,%esp
	return ;
  801e64:	90                   	nop
}
  801e65:	c9                   	leave  
  801e66:	c3                   	ret    

00801e67 <sys_utilities>:
void sys_utilities(char* utilityName, int value)
{
  801e67:	55                   	push   %ebp
  801e68:	89 e5                	mov    %esp,%ebp
	syscall(SYS_utilities, (uint32)utilityName, value, 0, 0, 0);
  801e6a:	8b 55 0c             	mov    0xc(%ebp),%edx
  801e6d:	8b 45 08             	mov    0x8(%ebp),%eax
  801e70:	6a 00                	push   $0x0
  801e72:	6a 00                	push   $0x0
  801e74:	6a 00                	push   $0x0
  801e76:	52                   	push   %edx
  801e77:	50                   	push   %eax
  801e78:	6a 2a                	push   $0x2a
  801e7a:	e8 30 fa ff ff       	call   8018af <syscall>
  801e7f:	83 c4 18             	add    $0x18,%esp
	return;
  801e82:	90                   	nop
}
  801e83:	c9                   	leave  
  801e84:	c3                   	ret    

00801e85 <sys_sbrk>:


//TODO: [PROJECT'24.MS1 - #02] [2] SYSTEM CALLS - Implement these system calls
void* sys_sbrk(int increment)
{
  801e85:	55                   	push   %ebp
  801e86:	89 e5                	mov    %esp,%ebp
	return (void *)syscall(SYS_SBRK, increment, 0, 0, 0, 0);
  801e88:	8b 45 08             	mov    0x8(%ebp),%eax
  801e8b:	6a 00                	push   $0x0
  801e8d:	6a 00                	push   $0x0
  801e8f:	6a 00                	push   $0x0
  801e91:	6a 00                	push   $0x0
  801e93:	50                   	push   %eax
  801e94:	6a 2b                	push   $0x2b
  801e96:	e8 14 fa ff ff       	call   8018af <syscall>
  801e9b:	83 c4 18             	add    $0x18,%esp
}
  801e9e:	c9                   	leave  
  801e9f:	c3                   	ret    

00801ea0 <sys_free_user_mem>:

void sys_free_user_mem(uint32 virtual_address, uint32 size)
{
  801ea0:	55                   	push   %ebp
  801ea1:	89 e5                	mov    %esp,%ebp
	syscall(SYS_FREE_USER_MEM, virtual_address, size, 0, 0, 0);
  801ea3:	6a 00                	push   $0x0
  801ea5:	6a 00                	push   $0x0
  801ea7:	6a 00                	push   $0x0
  801ea9:	ff 75 0c             	pushl  0xc(%ebp)
  801eac:	ff 75 08             	pushl  0x8(%ebp)
  801eaf:	6a 2c                	push   $0x2c
  801eb1:	e8 f9 f9 ff ff       	call   8018af <syscall>
  801eb6:	83 c4 18             	add    $0x18,%esp
	return;
  801eb9:	90                   	nop
}
  801eba:	c9                   	leave  
  801ebb:	c3                   	ret    

00801ebc <sys_allocate_user_mem>:

void sys_allocate_user_mem(uint32 virtual_address, uint32 size)
{
  801ebc:	55                   	push   %ebp
  801ebd:	89 e5                	mov    %esp,%ebp
	syscall(SYS_ALLOCATE_USER_MEM, virtual_address, size, 0, 0, 0);
  801ebf:	6a 00                	push   $0x0
  801ec1:	6a 00                	push   $0x0
  801ec3:	6a 00                	push   $0x0
  801ec5:	ff 75 0c             	pushl  0xc(%ebp)
  801ec8:	ff 75 08             	pushl  0x8(%ebp)
  801ecb:	6a 2d                	push   $0x2d
  801ecd:	e8 dd f9 ff ff       	call   8018af <syscall>
  801ed2:	83 c4 18             	add    $0x18,%esp
	return;
  801ed5:	90                   	nop
}
  801ed6:	c9                   	leave  
  801ed7:	c3                   	ret    

00801ed8 <__udivdi3>:
  801ed8:	55                   	push   %ebp
  801ed9:	57                   	push   %edi
  801eda:	56                   	push   %esi
  801edb:	53                   	push   %ebx
  801edc:	83 ec 1c             	sub    $0x1c,%esp
  801edf:	8b 5c 24 30          	mov    0x30(%esp),%ebx
  801ee3:	8b 4c 24 34          	mov    0x34(%esp),%ecx
  801ee7:	8b 7c 24 38          	mov    0x38(%esp),%edi
  801eeb:	89 5c 24 08          	mov    %ebx,0x8(%esp)
  801eef:	89 ca                	mov    %ecx,%edx
  801ef1:	89 f8                	mov    %edi,%eax
  801ef3:	8b 74 24 3c          	mov    0x3c(%esp),%esi
  801ef7:	85 f6                	test   %esi,%esi
  801ef9:	75 2d                	jne    801f28 <__udivdi3+0x50>
  801efb:	39 cf                	cmp    %ecx,%edi
  801efd:	77 65                	ja     801f64 <__udivdi3+0x8c>
  801eff:	89 fd                	mov    %edi,%ebp
  801f01:	85 ff                	test   %edi,%edi
  801f03:	75 0b                	jne    801f10 <__udivdi3+0x38>
  801f05:	b8 01 00 00 00       	mov    $0x1,%eax
  801f0a:	31 d2                	xor    %edx,%edx
  801f0c:	f7 f7                	div    %edi
  801f0e:	89 c5                	mov    %eax,%ebp
  801f10:	31 d2                	xor    %edx,%edx
  801f12:	89 c8                	mov    %ecx,%eax
  801f14:	f7 f5                	div    %ebp
  801f16:	89 c1                	mov    %eax,%ecx
  801f18:	89 d8                	mov    %ebx,%eax
  801f1a:	f7 f5                	div    %ebp
  801f1c:	89 cf                	mov    %ecx,%edi
  801f1e:	89 fa                	mov    %edi,%edx
  801f20:	83 c4 1c             	add    $0x1c,%esp
  801f23:	5b                   	pop    %ebx
  801f24:	5e                   	pop    %esi
  801f25:	5f                   	pop    %edi
  801f26:	5d                   	pop    %ebp
  801f27:	c3                   	ret    
  801f28:	39 ce                	cmp    %ecx,%esi
  801f2a:	77 28                	ja     801f54 <__udivdi3+0x7c>
  801f2c:	0f bd fe             	bsr    %esi,%edi
  801f2f:	83 f7 1f             	xor    $0x1f,%edi
  801f32:	75 40                	jne    801f74 <__udivdi3+0x9c>
  801f34:	39 ce                	cmp    %ecx,%esi
  801f36:	72 0a                	jb     801f42 <__udivdi3+0x6a>
  801f38:	3b 44 24 08          	cmp    0x8(%esp),%eax
  801f3c:	0f 87 9e 00 00 00    	ja     801fe0 <__udivdi3+0x108>
  801f42:	b8 01 00 00 00       	mov    $0x1,%eax
  801f47:	89 fa                	mov    %edi,%edx
  801f49:	83 c4 1c             	add    $0x1c,%esp
  801f4c:	5b                   	pop    %ebx
  801f4d:	5e                   	pop    %esi
  801f4e:	5f                   	pop    %edi
  801f4f:	5d                   	pop    %ebp
  801f50:	c3                   	ret    
  801f51:	8d 76 00             	lea    0x0(%esi),%esi
  801f54:	31 ff                	xor    %edi,%edi
  801f56:	31 c0                	xor    %eax,%eax
  801f58:	89 fa                	mov    %edi,%edx
  801f5a:	83 c4 1c             	add    $0x1c,%esp
  801f5d:	5b                   	pop    %ebx
  801f5e:	5e                   	pop    %esi
  801f5f:	5f                   	pop    %edi
  801f60:	5d                   	pop    %ebp
  801f61:	c3                   	ret    
  801f62:	66 90                	xchg   %ax,%ax
  801f64:	89 d8                	mov    %ebx,%eax
  801f66:	f7 f7                	div    %edi
  801f68:	31 ff                	xor    %edi,%edi
  801f6a:	89 fa                	mov    %edi,%edx
  801f6c:	83 c4 1c             	add    $0x1c,%esp
  801f6f:	5b                   	pop    %ebx
  801f70:	5e                   	pop    %esi
  801f71:	5f                   	pop    %edi
  801f72:	5d                   	pop    %ebp
  801f73:	c3                   	ret    
  801f74:	bd 20 00 00 00       	mov    $0x20,%ebp
  801f79:	89 eb                	mov    %ebp,%ebx
  801f7b:	29 fb                	sub    %edi,%ebx
  801f7d:	89 f9                	mov    %edi,%ecx
  801f7f:	d3 e6                	shl    %cl,%esi
  801f81:	89 c5                	mov    %eax,%ebp
  801f83:	88 d9                	mov    %bl,%cl
  801f85:	d3 ed                	shr    %cl,%ebp
  801f87:	89 e9                	mov    %ebp,%ecx
  801f89:	09 f1                	or     %esi,%ecx
  801f8b:	89 4c 24 0c          	mov    %ecx,0xc(%esp)
  801f8f:	89 f9                	mov    %edi,%ecx
  801f91:	d3 e0                	shl    %cl,%eax
  801f93:	89 c5                	mov    %eax,%ebp
  801f95:	89 d6                	mov    %edx,%esi
  801f97:	88 d9                	mov    %bl,%cl
  801f99:	d3 ee                	shr    %cl,%esi
  801f9b:	89 f9                	mov    %edi,%ecx
  801f9d:	d3 e2                	shl    %cl,%edx
  801f9f:	8b 44 24 08          	mov    0x8(%esp),%eax
  801fa3:	88 d9                	mov    %bl,%cl
  801fa5:	d3 e8                	shr    %cl,%eax
  801fa7:	09 c2                	or     %eax,%edx
  801fa9:	89 d0                	mov    %edx,%eax
  801fab:	89 f2                	mov    %esi,%edx
  801fad:	f7 74 24 0c          	divl   0xc(%esp)
  801fb1:	89 d6                	mov    %edx,%esi
  801fb3:	89 c3                	mov    %eax,%ebx
  801fb5:	f7 e5                	mul    %ebp
  801fb7:	39 d6                	cmp    %edx,%esi
  801fb9:	72 19                	jb     801fd4 <__udivdi3+0xfc>
  801fbb:	74 0b                	je     801fc8 <__udivdi3+0xf0>
  801fbd:	89 d8                	mov    %ebx,%eax
  801fbf:	31 ff                	xor    %edi,%edi
  801fc1:	e9 58 ff ff ff       	jmp    801f1e <__udivdi3+0x46>
  801fc6:	66 90                	xchg   %ax,%ax
  801fc8:	8b 54 24 08          	mov    0x8(%esp),%edx
  801fcc:	89 f9                	mov    %edi,%ecx
  801fce:	d3 e2                	shl    %cl,%edx
  801fd0:	39 c2                	cmp    %eax,%edx
  801fd2:	73 e9                	jae    801fbd <__udivdi3+0xe5>
  801fd4:	8d 43 ff             	lea    -0x1(%ebx),%eax
  801fd7:	31 ff                	xor    %edi,%edi
  801fd9:	e9 40 ff ff ff       	jmp    801f1e <__udivdi3+0x46>
  801fde:	66 90                	xchg   %ax,%ax
  801fe0:	31 c0                	xor    %eax,%eax
  801fe2:	e9 37 ff ff ff       	jmp    801f1e <__udivdi3+0x46>
  801fe7:	90                   	nop

00801fe8 <__umoddi3>:
  801fe8:	55                   	push   %ebp
  801fe9:	57                   	push   %edi
  801fea:	56                   	push   %esi
  801feb:	53                   	push   %ebx
  801fec:	83 ec 1c             	sub    $0x1c,%esp
  801fef:	8b 4c 24 30          	mov    0x30(%esp),%ecx
  801ff3:	8b 74 24 34          	mov    0x34(%esp),%esi
  801ff7:	8b 7c 24 38          	mov    0x38(%esp),%edi
  801ffb:	8b 44 24 3c          	mov    0x3c(%esp),%eax
  801fff:	89 44 24 0c          	mov    %eax,0xc(%esp)
  802003:	89 4c 24 08          	mov    %ecx,0x8(%esp)
  802007:	89 f3                	mov    %esi,%ebx
  802009:	89 fa                	mov    %edi,%edx
  80200b:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  80200f:	89 34 24             	mov    %esi,(%esp)
  802012:	85 c0                	test   %eax,%eax
  802014:	75 1a                	jne    802030 <__umoddi3+0x48>
  802016:	39 f7                	cmp    %esi,%edi
  802018:	0f 86 a2 00 00 00    	jbe    8020c0 <__umoddi3+0xd8>
  80201e:	89 c8                	mov    %ecx,%eax
  802020:	89 f2                	mov    %esi,%edx
  802022:	f7 f7                	div    %edi
  802024:	89 d0                	mov    %edx,%eax
  802026:	31 d2                	xor    %edx,%edx
  802028:	83 c4 1c             	add    $0x1c,%esp
  80202b:	5b                   	pop    %ebx
  80202c:	5e                   	pop    %esi
  80202d:	5f                   	pop    %edi
  80202e:	5d                   	pop    %ebp
  80202f:	c3                   	ret    
  802030:	39 f0                	cmp    %esi,%eax
  802032:	0f 87 ac 00 00 00    	ja     8020e4 <__umoddi3+0xfc>
  802038:	0f bd e8             	bsr    %eax,%ebp
  80203b:	83 f5 1f             	xor    $0x1f,%ebp
  80203e:	0f 84 ac 00 00 00    	je     8020f0 <__umoddi3+0x108>
  802044:	bf 20 00 00 00       	mov    $0x20,%edi
  802049:	29 ef                	sub    %ebp,%edi
  80204b:	89 fe                	mov    %edi,%esi
  80204d:	89 7c 24 0c          	mov    %edi,0xc(%esp)
  802051:	89 e9                	mov    %ebp,%ecx
  802053:	d3 e0                	shl    %cl,%eax
  802055:	89 d7                	mov    %edx,%edi
  802057:	89 f1                	mov    %esi,%ecx
  802059:	d3 ef                	shr    %cl,%edi
  80205b:	09 c7                	or     %eax,%edi
  80205d:	89 e9                	mov    %ebp,%ecx
  80205f:	d3 e2                	shl    %cl,%edx
  802061:	89 14 24             	mov    %edx,(%esp)
  802064:	89 d8                	mov    %ebx,%eax
  802066:	d3 e0                	shl    %cl,%eax
  802068:	89 c2                	mov    %eax,%edx
  80206a:	8b 44 24 08          	mov    0x8(%esp),%eax
  80206e:	d3 e0                	shl    %cl,%eax
  802070:	89 44 24 04          	mov    %eax,0x4(%esp)
  802074:	8b 44 24 08          	mov    0x8(%esp),%eax
  802078:	89 f1                	mov    %esi,%ecx
  80207a:	d3 e8                	shr    %cl,%eax
  80207c:	09 d0                	or     %edx,%eax
  80207e:	d3 eb                	shr    %cl,%ebx
  802080:	89 da                	mov    %ebx,%edx
  802082:	f7 f7                	div    %edi
  802084:	89 d3                	mov    %edx,%ebx
  802086:	f7 24 24             	mull   (%esp)
  802089:	89 c6                	mov    %eax,%esi
  80208b:	89 d1                	mov    %edx,%ecx
  80208d:	39 d3                	cmp    %edx,%ebx
  80208f:	0f 82 87 00 00 00    	jb     80211c <__umoddi3+0x134>
  802095:	0f 84 91 00 00 00    	je     80212c <__umoddi3+0x144>
  80209b:	8b 54 24 04          	mov    0x4(%esp),%edx
  80209f:	29 f2                	sub    %esi,%edx
  8020a1:	19 cb                	sbb    %ecx,%ebx
  8020a3:	89 d8                	mov    %ebx,%eax
  8020a5:	8a 4c 24 0c          	mov    0xc(%esp),%cl
  8020a9:	d3 e0                	shl    %cl,%eax
  8020ab:	89 e9                	mov    %ebp,%ecx
  8020ad:	d3 ea                	shr    %cl,%edx
  8020af:	09 d0                	or     %edx,%eax
  8020b1:	89 e9                	mov    %ebp,%ecx
  8020b3:	d3 eb                	shr    %cl,%ebx
  8020b5:	89 da                	mov    %ebx,%edx
  8020b7:	83 c4 1c             	add    $0x1c,%esp
  8020ba:	5b                   	pop    %ebx
  8020bb:	5e                   	pop    %esi
  8020bc:	5f                   	pop    %edi
  8020bd:	5d                   	pop    %ebp
  8020be:	c3                   	ret    
  8020bf:	90                   	nop
  8020c0:	89 fd                	mov    %edi,%ebp
  8020c2:	85 ff                	test   %edi,%edi
  8020c4:	75 0b                	jne    8020d1 <__umoddi3+0xe9>
  8020c6:	b8 01 00 00 00       	mov    $0x1,%eax
  8020cb:	31 d2                	xor    %edx,%edx
  8020cd:	f7 f7                	div    %edi
  8020cf:	89 c5                	mov    %eax,%ebp
  8020d1:	89 f0                	mov    %esi,%eax
  8020d3:	31 d2                	xor    %edx,%edx
  8020d5:	f7 f5                	div    %ebp
  8020d7:	89 c8                	mov    %ecx,%eax
  8020d9:	f7 f5                	div    %ebp
  8020db:	89 d0                	mov    %edx,%eax
  8020dd:	e9 44 ff ff ff       	jmp    802026 <__umoddi3+0x3e>
  8020e2:	66 90                	xchg   %ax,%ax
  8020e4:	89 c8                	mov    %ecx,%eax
  8020e6:	89 f2                	mov    %esi,%edx
  8020e8:	83 c4 1c             	add    $0x1c,%esp
  8020eb:	5b                   	pop    %ebx
  8020ec:	5e                   	pop    %esi
  8020ed:	5f                   	pop    %edi
  8020ee:	5d                   	pop    %ebp
  8020ef:	c3                   	ret    
  8020f0:	3b 04 24             	cmp    (%esp),%eax
  8020f3:	72 06                	jb     8020fb <__umoddi3+0x113>
  8020f5:	3b 7c 24 04          	cmp    0x4(%esp),%edi
  8020f9:	77 0f                	ja     80210a <__umoddi3+0x122>
  8020fb:	89 f2                	mov    %esi,%edx
  8020fd:	29 f9                	sub    %edi,%ecx
  8020ff:	1b 54 24 0c          	sbb    0xc(%esp),%edx
  802103:	89 14 24             	mov    %edx,(%esp)
  802106:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  80210a:	8b 44 24 04          	mov    0x4(%esp),%eax
  80210e:	8b 14 24             	mov    (%esp),%edx
  802111:	83 c4 1c             	add    $0x1c,%esp
  802114:	5b                   	pop    %ebx
  802115:	5e                   	pop    %esi
  802116:	5f                   	pop    %edi
  802117:	5d                   	pop    %ebp
  802118:	c3                   	ret    
  802119:	8d 76 00             	lea    0x0(%esi),%esi
  80211c:	2b 04 24             	sub    (%esp),%eax
  80211f:	19 fa                	sbb    %edi,%edx
  802121:	89 d1                	mov    %edx,%ecx
  802123:	89 c6                	mov    %eax,%esi
  802125:	e9 71 ff ff ff       	jmp    80209b <__umoddi3+0xb3>
  80212a:	66 90                	xchg   %ax,%ax
  80212c:	39 44 24 04          	cmp    %eax,0x4(%esp)
  802130:	72 ea                	jb     80211c <__umoddi3+0x134>
  802132:	89 d9                	mov    %ebx,%ecx
  802134:	e9 62 ff ff ff       	jmp    80209b <__umoddi3+0xb3>
