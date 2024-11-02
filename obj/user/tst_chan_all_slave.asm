
obj/user/tst_chan_all_slave:     file format elf32-i386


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
  800031:	e8 2a 00 00 00       	call   800060 <libmain>
1:      jmp 1b
  800036:	eb fe                	jmp    800036 <args_exist+0x5>

00800038 <_main>:
// Slave program: sleep, increment test after wakeup
#include <inc/lib.h>

void
_main(void)
{
  800038:	55                   	push   %ebp
  800039:	89 e5                	mov    %esp,%ebp
  80003b:	83 ec 18             	sub    $0x18,%esp
	int envID = sys_getenvid();
  80003e:	e8 a8 12 00 00       	call   8012eb <sys_getenvid>
  800043:	89 45 f4             	mov    %eax,-0xc(%ebp)

	//Sleep on the channel
	sys_utilities("__Sleep__", 0);
  800046:	83 ec 08             	sub    $0x8,%esp
  800049:	6a 00                	push   $0x0
  80004b:	68 a0 1a 80 00       	push   $0x801aa0
  800050:	e8 7e 15 00 00       	call   8015d3 <sys_utilities>
  800055:	83 c4 10             	add    $0x10,%esp

	//indicates wakenup
	inctst();
  800058:	e8 e5 13 00 00       	call   801442 <inctst>

	return;
  80005d:	90                   	nop
}
  80005e:	c9                   	leave  
  80005f:	c3                   	ret    

00800060 <libmain>:

volatile struct Env *myEnv = NULL;
volatile char *binaryname = "(PROGRAM NAME UNKNOWN)";
void
libmain(int argc, char **argv)
{
  800060:	55                   	push   %ebp
  800061:	89 e5                	mov    %esp,%ebp
  800063:	83 ec 18             	sub    $0x18,%esp
	int envIndex = sys_getenvindex();
  800066:	e8 99 12 00 00       	call   801304 <sys_getenvindex>
  80006b:	89 45 f4             	mov    %eax,-0xc(%ebp)

	myEnv = &(envs[envIndex]);
  80006e:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800071:	89 d0                	mov    %edx,%eax
  800073:	c1 e0 06             	shl    $0x6,%eax
  800076:	29 d0                	sub    %edx,%eax
  800078:	c1 e0 02             	shl    $0x2,%eax
  80007b:	01 d0                	add    %edx,%eax
  80007d:	8d 0c 85 00 00 00 00 	lea    0x0(,%eax,4),%ecx
  800084:	01 c8                	add    %ecx,%eax
  800086:	c1 e0 03             	shl    $0x3,%eax
  800089:	01 d0                	add    %edx,%eax
  80008b:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  800092:	29 c2                	sub    %eax,%edx
  800094:	8d 04 95 00 00 00 00 	lea    0x0(,%edx,4),%eax
  80009b:	89 c2                	mov    %eax,%edx
  80009d:	8d 82 00 00 c0 ee    	lea    -0x11400000(%edx),%eax
  8000a3:	a3 04 30 80 00       	mov    %eax,0x803004

	//SET THE PROGRAM NAME
	if (myEnv->prog_name[0] != '\0')
  8000a8:	a1 04 30 80 00       	mov    0x803004,%eax
  8000ad:	8a 40 20             	mov    0x20(%eax),%al
  8000b0:	84 c0                	test   %al,%al
  8000b2:	74 0d                	je     8000c1 <libmain+0x61>
		binaryname = myEnv->prog_name;
  8000b4:	a1 04 30 80 00       	mov    0x803004,%eax
  8000b9:	83 c0 20             	add    $0x20,%eax
  8000bc:	a3 00 30 80 00       	mov    %eax,0x803000

	// set env to point at our env structure in envs[].
	// env = envs;

	// save the name of the program so that panic() can use it
	if (argc > 0)
  8000c1:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  8000c5:	7e 0a                	jle    8000d1 <libmain+0x71>
		binaryname = argv[0];
  8000c7:	8b 45 0c             	mov    0xc(%ebp),%eax
  8000ca:	8b 00                	mov    (%eax),%eax
  8000cc:	a3 00 30 80 00       	mov    %eax,0x803000

	// call user main routine
	_main(argc, argv);
  8000d1:	83 ec 08             	sub    $0x8,%esp
  8000d4:	ff 75 0c             	pushl  0xc(%ebp)
  8000d7:	ff 75 08             	pushl  0x8(%ebp)
  8000da:	e8 59 ff ff ff       	call   800038 <_main>
  8000df:	83 c4 10             	add    $0x10,%esp



	//	sys_lock_cons();
	sys_lock_cons();
  8000e2:	e8 a1 0f 00 00       	call   801088 <sys_lock_cons>
	{
		cprintf("**************************************\n");
  8000e7:	83 ec 0c             	sub    $0xc,%esp
  8000ea:	68 c4 1a 80 00       	push   $0x801ac4
  8000ef:	e8 8d 01 00 00       	call   800281 <cprintf>
  8000f4:	83 c4 10             	add    $0x10,%esp
		cprintf("Num of PAGE faults = %d, modif = %d\n", myEnv->pageFaultsCounter, myEnv->nModifiedPages);
  8000f7:	a1 04 30 80 00       	mov    0x803004,%eax
  8000fc:	8b 90 50 da 01 00    	mov    0x1da50(%eax),%edx
  800102:	a1 04 30 80 00       	mov    0x803004,%eax
  800107:	8b 80 40 da 01 00    	mov    0x1da40(%eax),%eax
  80010d:	83 ec 04             	sub    $0x4,%esp
  800110:	52                   	push   %edx
  800111:	50                   	push   %eax
  800112:	68 ec 1a 80 00       	push   $0x801aec
  800117:	e8 65 01 00 00       	call   800281 <cprintf>
  80011c:	83 c4 10             	add    $0x10,%esp
		cprintf("# PAGE IN (from disk) = %d, # PAGE OUT (on disk) = %d, # NEW PAGE ADDED (on disk) = %d\n", myEnv->nPageIn, myEnv->nPageOut,myEnv->nNewPageAdded);
  80011f:	a1 04 30 80 00       	mov    0x803004,%eax
  800124:	8b 88 64 da 01 00    	mov    0x1da64(%eax),%ecx
  80012a:	a1 04 30 80 00       	mov    0x803004,%eax
  80012f:	8b 90 60 da 01 00    	mov    0x1da60(%eax),%edx
  800135:	a1 04 30 80 00       	mov    0x803004,%eax
  80013a:	8b 80 5c da 01 00    	mov    0x1da5c(%eax),%eax
  800140:	51                   	push   %ecx
  800141:	52                   	push   %edx
  800142:	50                   	push   %eax
  800143:	68 14 1b 80 00       	push   $0x801b14
  800148:	e8 34 01 00 00       	call   800281 <cprintf>
  80014d:	83 c4 10             	add    $0x10,%esp
		//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
		cprintf("Num of clocks = %d\n", myEnv->nClocks);
  800150:	a1 04 30 80 00       	mov    0x803004,%eax
  800155:	8b 80 68 da 01 00    	mov    0x1da68(%eax),%eax
  80015b:	83 ec 08             	sub    $0x8,%esp
  80015e:	50                   	push   %eax
  80015f:	68 6c 1b 80 00       	push   $0x801b6c
  800164:	e8 18 01 00 00       	call   800281 <cprintf>
  800169:	83 c4 10             	add    $0x10,%esp
		cprintf("**************************************\n");
  80016c:	83 ec 0c             	sub    $0xc,%esp
  80016f:	68 c4 1a 80 00       	push   $0x801ac4
  800174:	e8 08 01 00 00       	call   800281 <cprintf>
  800179:	83 c4 10             	add    $0x10,%esp
	}
	sys_unlock_cons();
  80017c:	e8 21 0f 00 00       	call   8010a2 <sys_unlock_cons>
//	sys_unlock_cons();

	// exit gracefully
	exit();
  800181:	e8 19 00 00 00       	call   80019f <exit>
}
  800186:	90                   	nop
  800187:	c9                   	leave  
  800188:	c3                   	ret    

00800189 <destroy>:

#include <inc/lib.h>

void
destroy(void)
{
  800189:	55                   	push   %ebp
  80018a:	89 e5                	mov    %esp,%ebp
  80018c:	83 ec 08             	sub    $0x8,%esp
	sys_destroy_env(0);
  80018f:	83 ec 0c             	sub    $0xc,%esp
  800192:	6a 00                	push   $0x0
  800194:	e8 37 11 00 00       	call   8012d0 <sys_destroy_env>
  800199:	83 c4 10             	add    $0x10,%esp
}
  80019c:	90                   	nop
  80019d:	c9                   	leave  
  80019e:	c3                   	ret    

0080019f <exit>:

void
exit(void)
{
  80019f:	55                   	push   %ebp
  8001a0:	89 e5                	mov    %esp,%ebp
  8001a2:	83 ec 08             	sub    $0x8,%esp
	sys_exit_env();
  8001a5:	e8 8c 11 00 00       	call   801336 <sys_exit_env>
}
  8001aa:	90                   	nop
  8001ab:	c9                   	leave  
  8001ac:	c3                   	ret    

008001ad <putch>:
	int idx; // current buffer index
	int cnt; // total bytes printed so far
	char buf[256];
};

static void putch(int ch, struct printbuf *b) {
  8001ad:	55                   	push   %ebp
  8001ae:	89 e5                	mov    %esp,%ebp
  8001b0:	83 ec 08             	sub    $0x8,%esp
	b->buf[b->idx++] = ch;
  8001b3:	8b 45 0c             	mov    0xc(%ebp),%eax
  8001b6:	8b 00                	mov    (%eax),%eax
  8001b8:	8d 48 01             	lea    0x1(%eax),%ecx
  8001bb:	8b 55 0c             	mov    0xc(%ebp),%edx
  8001be:	89 0a                	mov    %ecx,(%edx)
  8001c0:	8b 55 08             	mov    0x8(%ebp),%edx
  8001c3:	88 d1                	mov    %dl,%cl
  8001c5:	8b 55 0c             	mov    0xc(%ebp),%edx
  8001c8:	88 4c 02 08          	mov    %cl,0x8(%edx,%eax,1)
	if (b->idx == 256 - 1) {
  8001cc:	8b 45 0c             	mov    0xc(%ebp),%eax
  8001cf:	8b 00                	mov    (%eax),%eax
  8001d1:	3d ff 00 00 00       	cmp    $0xff,%eax
  8001d6:	75 2c                	jne    800204 <putch+0x57>
		sys_cputs(b->buf, b->idx, printProgName);
  8001d8:	a0 08 30 80 00       	mov    0x803008,%al
  8001dd:	0f b6 c0             	movzbl %al,%eax
  8001e0:	8b 55 0c             	mov    0xc(%ebp),%edx
  8001e3:	8b 12                	mov    (%edx),%edx
  8001e5:	89 d1                	mov    %edx,%ecx
  8001e7:	8b 55 0c             	mov    0xc(%ebp),%edx
  8001ea:	83 c2 08             	add    $0x8,%edx
  8001ed:	83 ec 04             	sub    $0x4,%esp
  8001f0:	50                   	push   %eax
  8001f1:	51                   	push   %ecx
  8001f2:	52                   	push   %edx
  8001f3:	e8 4e 0e 00 00       	call   801046 <sys_cputs>
  8001f8:	83 c4 10             	add    $0x10,%esp
		b->idx = 0;
  8001fb:	8b 45 0c             	mov    0xc(%ebp),%eax
  8001fe:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	}
	b->cnt++;
  800204:	8b 45 0c             	mov    0xc(%ebp),%eax
  800207:	8b 40 04             	mov    0x4(%eax),%eax
  80020a:	8d 50 01             	lea    0x1(%eax),%edx
  80020d:	8b 45 0c             	mov    0xc(%ebp),%eax
  800210:	89 50 04             	mov    %edx,0x4(%eax)
}
  800213:	90                   	nop
  800214:	c9                   	leave  
  800215:	c3                   	ret    

00800216 <vcprintf>:

int vcprintf(const char *fmt, va_list ap) {
  800216:	55                   	push   %ebp
  800217:	89 e5                	mov    %esp,%ebp
  800219:	81 ec 18 01 00 00    	sub    $0x118,%esp
	struct printbuf b;

	b.idx = 0;
  80021f:	c7 85 f0 fe ff ff 00 	movl   $0x0,-0x110(%ebp)
  800226:	00 00 00 
	b.cnt = 0;
  800229:	c7 85 f4 fe ff ff 00 	movl   $0x0,-0x10c(%ebp)
  800230:	00 00 00 
	vprintfmt((void*) putch, &b, fmt, ap);
  800233:	ff 75 0c             	pushl  0xc(%ebp)
  800236:	ff 75 08             	pushl  0x8(%ebp)
  800239:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  80023f:	50                   	push   %eax
  800240:	68 ad 01 80 00       	push   $0x8001ad
  800245:	e8 11 02 00 00       	call   80045b <vprintfmt>
  80024a:	83 c4 10             	add    $0x10,%esp
	sys_cputs(b.buf, b.idx, printProgName);
  80024d:	a0 08 30 80 00       	mov    0x803008,%al
  800252:	0f b6 c0             	movzbl %al,%eax
  800255:	8b 95 f0 fe ff ff    	mov    -0x110(%ebp),%edx
  80025b:	83 ec 04             	sub    $0x4,%esp
  80025e:	50                   	push   %eax
  80025f:	52                   	push   %edx
  800260:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  800266:	83 c0 08             	add    $0x8,%eax
  800269:	50                   	push   %eax
  80026a:	e8 d7 0d 00 00       	call   801046 <sys_cputs>
  80026f:	83 c4 10             	add    $0x10,%esp

	printProgName = 0;
  800272:	c6 05 08 30 80 00 00 	movb   $0x0,0x803008
	return b.cnt;
  800279:	8b 85 f4 fe ff ff    	mov    -0x10c(%ebp),%eax
}
  80027f:	c9                   	leave  
  800280:	c3                   	ret    

00800281 <cprintf>:

//%@: to print the program name and ID before the message
//%~: to print the message directly
int cprintf(const char *fmt, ...) {
  800281:	55                   	push   %ebp
  800282:	89 e5                	mov    %esp,%ebp
  800284:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int cnt;
	printProgName = 1 ;
  800287:	c6 05 08 30 80 00 01 	movb   $0x1,0x803008
	va_start(ap, fmt);
  80028e:	8d 45 0c             	lea    0xc(%ebp),%eax
  800291:	89 45 f4             	mov    %eax,-0xc(%ebp)
	cnt = vcprintf(fmt, ap);
  800294:	8b 45 08             	mov    0x8(%ebp),%eax
  800297:	83 ec 08             	sub    $0x8,%esp
  80029a:	ff 75 f4             	pushl  -0xc(%ebp)
  80029d:	50                   	push   %eax
  80029e:	e8 73 ff ff ff       	call   800216 <vcprintf>
  8002a3:	83 c4 10             	add    $0x10,%esp
  8002a6:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);

	return cnt;
  8002a9:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  8002ac:	c9                   	leave  
  8002ad:	c3                   	ret    

008002ae <atomic_cprintf>:

//%@: to print the program name and ID before the message
//%~: to print the message directly
int atomic_cprintf(const char *fmt, ...)
{
  8002ae:	55                   	push   %ebp
  8002af:	89 e5                	mov    %esp,%ebp
  8002b1:	83 ec 18             	sub    $0x18,%esp
	int cnt;
	sys_lock_cons();
  8002b4:	e8 cf 0d 00 00       	call   801088 <sys_lock_cons>
	{
		va_list ap;
		va_start(ap, fmt);
  8002b9:	8d 45 0c             	lea    0xc(%ebp),%eax
  8002bc:	89 45 f4             	mov    %eax,-0xc(%ebp)
		cnt = vcprintf(fmt, ap);
  8002bf:	8b 45 08             	mov    0x8(%ebp),%eax
  8002c2:	83 ec 08             	sub    $0x8,%esp
  8002c5:	ff 75 f4             	pushl  -0xc(%ebp)
  8002c8:	50                   	push   %eax
  8002c9:	e8 48 ff ff ff       	call   800216 <vcprintf>
  8002ce:	83 c4 10             	add    $0x10,%esp
  8002d1:	89 45 f0             	mov    %eax,-0x10(%ebp)
		va_end(ap);
	}
	sys_unlock_cons();
  8002d4:	e8 c9 0d 00 00       	call   8010a2 <sys_unlock_cons>
	return cnt;
  8002d9:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  8002dc:	c9                   	leave  
  8002dd:	c3                   	ret    

008002de <printnum>:
 * using specified putch function and associated pointer putdat.
 */
static void
printnum(void (*putch)(int, void*), void *putdat,
	 unsigned long long num, unsigned base, int width, int padc)
{
  8002de:	55                   	push   %ebp
  8002df:	89 e5                	mov    %esp,%ebp
  8002e1:	53                   	push   %ebx
  8002e2:	83 ec 14             	sub    $0x14,%esp
  8002e5:	8b 45 10             	mov    0x10(%ebp),%eax
  8002e8:	89 45 f0             	mov    %eax,-0x10(%ebp)
  8002eb:	8b 45 14             	mov    0x14(%ebp),%eax
  8002ee:	89 45 f4             	mov    %eax,-0xc(%ebp)
	// first recursively print all preceding (more significant) digits
	if (num >= base) {
  8002f1:	8b 45 18             	mov    0x18(%ebp),%eax
  8002f4:	ba 00 00 00 00       	mov    $0x0,%edx
  8002f9:	3b 55 f4             	cmp    -0xc(%ebp),%edx
  8002fc:	77 55                	ja     800353 <printnum+0x75>
  8002fe:	3b 55 f4             	cmp    -0xc(%ebp),%edx
  800301:	72 05                	jb     800308 <printnum+0x2a>
  800303:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  800306:	77 4b                	ja     800353 <printnum+0x75>
		printnum(putch, putdat, num / base, base, width - 1, padc);
  800308:	8b 45 1c             	mov    0x1c(%ebp),%eax
  80030b:	8d 58 ff             	lea    -0x1(%eax),%ebx
  80030e:	8b 45 18             	mov    0x18(%ebp),%eax
  800311:	ba 00 00 00 00       	mov    $0x0,%edx
  800316:	52                   	push   %edx
  800317:	50                   	push   %eax
  800318:	ff 75 f4             	pushl  -0xc(%ebp)
  80031b:	ff 75 f0             	pushl  -0x10(%ebp)
  80031e:	e8 0d 15 00 00       	call   801830 <__udivdi3>
  800323:	83 c4 10             	add    $0x10,%esp
  800326:	83 ec 04             	sub    $0x4,%esp
  800329:	ff 75 20             	pushl  0x20(%ebp)
  80032c:	53                   	push   %ebx
  80032d:	ff 75 18             	pushl  0x18(%ebp)
  800330:	52                   	push   %edx
  800331:	50                   	push   %eax
  800332:	ff 75 0c             	pushl  0xc(%ebp)
  800335:	ff 75 08             	pushl  0x8(%ebp)
  800338:	e8 a1 ff ff ff       	call   8002de <printnum>
  80033d:	83 c4 20             	add    $0x20,%esp
  800340:	eb 1a                	jmp    80035c <printnum+0x7e>
	} else {
		// print any needed pad characters before first digit
		while (--width > 0)
			putch(padc, putdat);
  800342:	83 ec 08             	sub    $0x8,%esp
  800345:	ff 75 0c             	pushl  0xc(%ebp)
  800348:	ff 75 20             	pushl  0x20(%ebp)
  80034b:	8b 45 08             	mov    0x8(%ebp),%eax
  80034e:	ff d0                	call   *%eax
  800350:	83 c4 10             	add    $0x10,%esp
	// first recursively print all preceding (more significant) digits
	if (num >= base) {
		printnum(putch, putdat, num / base, base, width - 1, padc);
	} else {
		// print any needed pad characters before first digit
		while (--width > 0)
  800353:	ff 4d 1c             	decl   0x1c(%ebp)
  800356:	83 7d 1c 00          	cmpl   $0x0,0x1c(%ebp)
  80035a:	7f e6                	jg     800342 <printnum+0x64>
			putch(padc, putdat);
	}

	// then print this (the least significant) digit
	putch("0123456789abcdef"[num % base], putdat);
  80035c:	8b 4d 18             	mov    0x18(%ebp),%ecx
  80035f:	bb 00 00 00 00       	mov    $0x0,%ebx
  800364:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800367:	8b 55 f4             	mov    -0xc(%ebp),%edx
  80036a:	53                   	push   %ebx
  80036b:	51                   	push   %ecx
  80036c:	52                   	push   %edx
  80036d:	50                   	push   %eax
  80036e:	e8 cd 15 00 00       	call   801940 <__umoddi3>
  800373:	83 c4 10             	add    $0x10,%esp
  800376:	05 94 1d 80 00       	add    $0x801d94,%eax
  80037b:	8a 00                	mov    (%eax),%al
  80037d:	0f be c0             	movsbl %al,%eax
  800380:	83 ec 08             	sub    $0x8,%esp
  800383:	ff 75 0c             	pushl  0xc(%ebp)
  800386:	50                   	push   %eax
  800387:	8b 45 08             	mov    0x8(%ebp),%eax
  80038a:	ff d0                	call   *%eax
  80038c:	83 c4 10             	add    $0x10,%esp
}
  80038f:	90                   	nop
  800390:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  800393:	c9                   	leave  
  800394:	c3                   	ret    

00800395 <getuint>:

// Get an unsigned int of various possible sizes from a varargs list,
// depending on the lflag parameter.
static unsigned long long
getuint(va_list *ap, int lflag)
{
  800395:	55                   	push   %ebp
  800396:	89 e5                	mov    %esp,%ebp
	if (lflag >= 2)
  800398:	83 7d 0c 01          	cmpl   $0x1,0xc(%ebp)
  80039c:	7e 1c                	jle    8003ba <getuint+0x25>
		return va_arg(*ap, unsigned long long);
  80039e:	8b 45 08             	mov    0x8(%ebp),%eax
  8003a1:	8b 00                	mov    (%eax),%eax
  8003a3:	8d 50 08             	lea    0x8(%eax),%edx
  8003a6:	8b 45 08             	mov    0x8(%ebp),%eax
  8003a9:	89 10                	mov    %edx,(%eax)
  8003ab:	8b 45 08             	mov    0x8(%ebp),%eax
  8003ae:	8b 00                	mov    (%eax),%eax
  8003b0:	83 e8 08             	sub    $0x8,%eax
  8003b3:	8b 50 04             	mov    0x4(%eax),%edx
  8003b6:	8b 00                	mov    (%eax),%eax
  8003b8:	eb 40                	jmp    8003fa <getuint+0x65>
	else if (lflag)
  8003ba:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  8003be:	74 1e                	je     8003de <getuint+0x49>
		return va_arg(*ap, unsigned long);
  8003c0:	8b 45 08             	mov    0x8(%ebp),%eax
  8003c3:	8b 00                	mov    (%eax),%eax
  8003c5:	8d 50 04             	lea    0x4(%eax),%edx
  8003c8:	8b 45 08             	mov    0x8(%ebp),%eax
  8003cb:	89 10                	mov    %edx,(%eax)
  8003cd:	8b 45 08             	mov    0x8(%ebp),%eax
  8003d0:	8b 00                	mov    (%eax),%eax
  8003d2:	83 e8 04             	sub    $0x4,%eax
  8003d5:	8b 00                	mov    (%eax),%eax
  8003d7:	ba 00 00 00 00       	mov    $0x0,%edx
  8003dc:	eb 1c                	jmp    8003fa <getuint+0x65>
	else
		return va_arg(*ap, unsigned int);
  8003de:	8b 45 08             	mov    0x8(%ebp),%eax
  8003e1:	8b 00                	mov    (%eax),%eax
  8003e3:	8d 50 04             	lea    0x4(%eax),%edx
  8003e6:	8b 45 08             	mov    0x8(%ebp),%eax
  8003e9:	89 10                	mov    %edx,(%eax)
  8003eb:	8b 45 08             	mov    0x8(%ebp),%eax
  8003ee:	8b 00                	mov    (%eax),%eax
  8003f0:	83 e8 04             	sub    $0x4,%eax
  8003f3:	8b 00                	mov    (%eax),%eax
  8003f5:	ba 00 00 00 00       	mov    $0x0,%edx
}
  8003fa:	5d                   	pop    %ebp
  8003fb:	c3                   	ret    

008003fc <getint>:

// Same as getuint but signed - can't use getuint
// because of sign extension
static long long
getint(va_list *ap, int lflag)
{
  8003fc:	55                   	push   %ebp
  8003fd:	89 e5                	mov    %esp,%ebp
	if (lflag >= 2)
  8003ff:	83 7d 0c 01          	cmpl   $0x1,0xc(%ebp)
  800403:	7e 1c                	jle    800421 <getint+0x25>
		return va_arg(*ap, long long);
  800405:	8b 45 08             	mov    0x8(%ebp),%eax
  800408:	8b 00                	mov    (%eax),%eax
  80040a:	8d 50 08             	lea    0x8(%eax),%edx
  80040d:	8b 45 08             	mov    0x8(%ebp),%eax
  800410:	89 10                	mov    %edx,(%eax)
  800412:	8b 45 08             	mov    0x8(%ebp),%eax
  800415:	8b 00                	mov    (%eax),%eax
  800417:	83 e8 08             	sub    $0x8,%eax
  80041a:	8b 50 04             	mov    0x4(%eax),%edx
  80041d:	8b 00                	mov    (%eax),%eax
  80041f:	eb 38                	jmp    800459 <getint+0x5d>
	else if (lflag)
  800421:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800425:	74 1a                	je     800441 <getint+0x45>
		return va_arg(*ap, long);
  800427:	8b 45 08             	mov    0x8(%ebp),%eax
  80042a:	8b 00                	mov    (%eax),%eax
  80042c:	8d 50 04             	lea    0x4(%eax),%edx
  80042f:	8b 45 08             	mov    0x8(%ebp),%eax
  800432:	89 10                	mov    %edx,(%eax)
  800434:	8b 45 08             	mov    0x8(%ebp),%eax
  800437:	8b 00                	mov    (%eax),%eax
  800439:	83 e8 04             	sub    $0x4,%eax
  80043c:	8b 00                	mov    (%eax),%eax
  80043e:	99                   	cltd   
  80043f:	eb 18                	jmp    800459 <getint+0x5d>
	else
		return va_arg(*ap, int);
  800441:	8b 45 08             	mov    0x8(%ebp),%eax
  800444:	8b 00                	mov    (%eax),%eax
  800446:	8d 50 04             	lea    0x4(%eax),%edx
  800449:	8b 45 08             	mov    0x8(%ebp),%eax
  80044c:	89 10                	mov    %edx,(%eax)
  80044e:	8b 45 08             	mov    0x8(%ebp),%eax
  800451:	8b 00                	mov    (%eax),%eax
  800453:	83 e8 04             	sub    $0x4,%eax
  800456:	8b 00                	mov    (%eax),%eax
  800458:	99                   	cltd   
}
  800459:	5d                   	pop    %ebp
  80045a:	c3                   	ret    

0080045b <vprintfmt>:
// Main function to format and print a string.
void printfmt(void (*putch)(int, void*), void *putdat, const char *fmt, ...);

void
vprintfmt(void (*putch)(int, void*), void *putdat, const char *fmt, va_list ap)
{
  80045b:	55                   	push   %ebp
  80045c:	89 e5                	mov    %esp,%ebp
  80045e:	56                   	push   %esi
  80045f:	53                   	push   %ebx
  800460:	83 ec 20             	sub    $0x20,%esp
	unsigned long long num;
	int base, lflag, width, precision, altflag;
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
  800463:	eb 17                	jmp    80047c <vprintfmt+0x21>
			if (ch == '\0')
  800465:	85 db                	test   %ebx,%ebx
  800467:	0f 84 c1 03 00 00    	je     80082e <vprintfmt+0x3d3>
				return;
			putch(ch, putdat);
  80046d:	83 ec 08             	sub    $0x8,%esp
  800470:	ff 75 0c             	pushl  0xc(%ebp)
  800473:	53                   	push   %ebx
  800474:	8b 45 08             	mov    0x8(%ebp),%eax
  800477:	ff d0                	call   *%eax
  800479:	83 c4 10             	add    $0x10,%esp
	unsigned long long num;
	int base, lflag, width, precision, altflag;
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
  80047c:	8b 45 10             	mov    0x10(%ebp),%eax
  80047f:	8d 50 01             	lea    0x1(%eax),%edx
  800482:	89 55 10             	mov    %edx,0x10(%ebp)
  800485:	8a 00                	mov    (%eax),%al
  800487:	0f b6 d8             	movzbl %al,%ebx
  80048a:	83 fb 25             	cmp    $0x25,%ebx
  80048d:	75 d6                	jne    800465 <vprintfmt+0xa>
				return;
			putch(ch, putdat);
		}

		// Process a %-escape sequence
		padc = ' ';
  80048f:	c6 45 db 20          	movb   $0x20,-0x25(%ebp)
		width = -1;
  800493:	c7 45 e4 ff ff ff ff 	movl   $0xffffffff,-0x1c(%ebp)
		precision = -1;
  80049a:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
		lflag = 0;
  8004a1:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
		altflag = 0;
  8004a8:	c7 45 dc 00 00 00 00 	movl   $0x0,-0x24(%ebp)
	reswitch:
		switch (ch = *(unsigned char *) fmt++) {
  8004af:	8b 45 10             	mov    0x10(%ebp),%eax
  8004b2:	8d 50 01             	lea    0x1(%eax),%edx
  8004b5:	89 55 10             	mov    %edx,0x10(%ebp)
  8004b8:	8a 00                	mov    (%eax),%al
  8004ba:	0f b6 d8             	movzbl %al,%ebx
  8004bd:	8d 43 dd             	lea    -0x23(%ebx),%eax
  8004c0:	83 f8 5b             	cmp    $0x5b,%eax
  8004c3:	0f 87 3d 03 00 00    	ja     800806 <vprintfmt+0x3ab>
  8004c9:	8b 04 85 b8 1d 80 00 	mov    0x801db8(,%eax,4),%eax
  8004d0:	ff e0                	jmp    *%eax

		// flag to pad on the right
		case '-':
			padc = '-';
  8004d2:	c6 45 db 2d          	movb   $0x2d,-0x25(%ebp)
			goto reswitch;
  8004d6:	eb d7                	jmp    8004af <vprintfmt+0x54>

		// flag to pad with 0's instead of spaces
		case '0':
			padc = '0';
  8004d8:	c6 45 db 30          	movb   $0x30,-0x25(%ebp)
			goto reswitch;
  8004dc:	eb d1                	jmp    8004af <vprintfmt+0x54>
		case '5':
		case '6':
		case '7':
		case '8':
		case '9':
			for (precision = 0; ; ++fmt) {
  8004de:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
				precision = precision * 10 + ch - '0';
  8004e5:	8b 55 e0             	mov    -0x20(%ebp),%edx
  8004e8:	89 d0                	mov    %edx,%eax
  8004ea:	c1 e0 02             	shl    $0x2,%eax
  8004ed:	01 d0                	add    %edx,%eax
  8004ef:	01 c0                	add    %eax,%eax
  8004f1:	01 d8                	add    %ebx,%eax
  8004f3:	83 e8 30             	sub    $0x30,%eax
  8004f6:	89 45 e0             	mov    %eax,-0x20(%ebp)
				ch = *fmt;
  8004f9:	8b 45 10             	mov    0x10(%ebp),%eax
  8004fc:	8a 00                	mov    (%eax),%al
  8004fe:	0f be d8             	movsbl %al,%ebx
				if (ch < '0' || ch > '9')
  800501:	83 fb 2f             	cmp    $0x2f,%ebx
  800504:	7e 3e                	jle    800544 <vprintfmt+0xe9>
  800506:	83 fb 39             	cmp    $0x39,%ebx
  800509:	7f 39                	jg     800544 <vprintfmt+0xe9>
		case '5':
		case '6':
		case '7':
		case '8':
		case '9':
			for (precision = 0; ; ++fmt) {
  80050b:	ff 45 10             	incl   0x10(%ebp)
				precision = precision * 10 + ch - '0';
				ch = *fmt;
				if (ch < '0' || ch > '9')
					break;
			}
  80050e:	eb d5                	jmp    8004e5 <vprintfmt+0x8a>
			goto process_precision;

		case '*':
			precision = va_arg(ap, int);
  800510:	8b 45 14             	mov    0x14(%ebp),%eax
  800513:	83 c0 04             	add    $0x4,%eax
  800516:	89 45 14             	mov    %eax,0x14(%ebp)
  800519:	8b 45 14             	mov    0x14(%ebp),%eax
  80051c:	83 e8 04             	sub    $0x4,%eax
  80051f:	8b 00                	mov    (%eax),%eax
  800521:	89 45 e0             	mov    %eax,-0x20(%ebp)
			goto process_precision;
  800524:	eb 1f                	jmp    800545 <vprintfmt+0xea>

		case '.':
			if (width < 0)
  800526:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  80052a:	79 83                	jns    8004af <vprintfmt+0x54>
				width = 0;
  80052c:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
			goto reswitch;
  800533:	e9 77 ff ff ff       	jmp    8004af <vprintfmt+0x54>

		case '#':
			altflag = 1;
  800538:	c7 45 dc 01 00 00 00 	movl   $0x1,-0x24(%ebp)
			goto reswitch;
  80053f:	e9 6b ff ff ff       	jmp    8004af <vprintfmt+0x54>
				precision = precision * 10 + ch - '0';
				ch = *fmt;
				if (ch < '0' || ch > '9')
					break;
			}
			goto process_precision;
  800544:	90                   	nop
		case '#':
			altflag = 1;
			goto reswitch;

		process_precision:
			if (width < 0)
  800545:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800549:	0f 89 60 ff ff ff    	jns    8004af <vprintfmt+0x54>
				width = precision, precision = -1;
  80054f:	8b 45 e0             	mov    -0x20(%ebp),%eax
  800552:	89 45 e4             	mov    %eax,-0x1c(%ebp)
  800555:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
			goto reswitch;
  80055c:	e9 4e ff ff ff       	jmp    8004af <vprintfmt+0x54>

		// long flag (doubled for long long)
		case 'l':
			lflag++;
  800561:	ff 45 e8             	incl   -0x18(%ebp)
			goto reswitch;
  800564:	e9 46 ff ff ff       	jmp    8004af <vprintfmt+0x54>

		// character
		case 'c':
			putch(va_arg(ap, int), putdat);
  800569:	8b 45 14             	mov    0x14(%ebp),%eax
  80056c:	83 c0 04             	add    $0x4,%eax
  80056f:	89 45 14             	mov    %eax,0x14(%ebp)
  800572:	8b 45 14             	mov    0x14(%ebp),%eax
  800575:	83 e8 04             	sub    $0x4,%eax
  800578:	8b 00                	mov    (%eax),%eax
  80057a:	83 ec 08             	sub    $0x8,%esp
  80057d:	ff 75 0c             	pushl  0xc(%ebp)
  800580:	50                   	push   %eax
  800581:	8b 45 08             	mov    0x8(%ebp),%eax
  800584:	ff d0                	call   *%eax
  800586:	83 c4 10             	add    $0x10,%esp
			break;
  800589:	e9 9b 02 00 00       	jmp    800829 <vprintfmt+0x3ce>

		// error message
		case 'e':
			err = va_arg(ap, int);
  80058e:	8b 45 14             	mov    0x14(%ebp),%eax
  800591:	83 c0 04             	add    $0x4,%eax
  800594:	89 45 14             	mov    %eax,0x14(%ebp)
  800597:	8b 45 14             	mov    0x14(%ebp),%eax
  80059a:	83 e8 04             	sub    $0x4,%eax
  80059d:	8b 18                	mov    (%eax),%ebx
			if (err < 0)
  80059f:	85 db                	test   %ebx,%ebx
  8005a1:	79 02                	jns    8005a5 <vprintfmt+0x14a>
				err = -err;
  8005a3:	f7 db                	neg    %ebx
			if (err > MAXERROR || (p = error_string[err]) == NULL)
  8005a5:	83 fb 64             	cmp    $0x64,%ebx
  8005a8:	7f 0b                	jg     8005b5 <vprintfmt+0x15a>
  8005aa:	8b 34 9d 00 1c 80 00 	mov    0x801c00(,%ebx,4),%esi
  8005b1:	85 f6                	test   %esi,%esi
  8005b3:	75 19                	jne    8005ce <vprintfmt+0x173>
				printfmt(putch, putdat, "error %d", err);
  8005b5:	53                   	push   %ebx
  8005b6:	68 a5 1d 80 00       	push   $0x801da5
  8005bb:	ff 75 0c             	pushl  0xc(%ebp)
  8005be:	ff 75 08             	pushl  0x8(%ebp)
  8005c1:	e8 70 02 00 00       	call   800836 <printfmt>
  8005c6:	83 c4 10             	add    $0x10,%esp
			else
				printfmt(putch, putdat, "%s", p);
			break;
  8005c9:	e9 5b 02 00 00       	jmp    800829 <vprintfmt+0x3ce>
			if (err < 0)
				err = -err;
			if (err > MAXERROR || (p = error_string[err]) == NULL)
				printfmt(putch, putdat, "error %d", err);
			else
				printfmt(putch, putdat, "%s", p);
  8005ce:	56                   	push   %esi
  8005cf:	68 ae 1d 80 00       	push   $0x801dae
  8005d4:	ff 75 0c             	pushl  0xc(%ebp)
  8005d7:	ff 75 08             	pushl  0x8(%ebp)
  8005da:	e8 57 02 00 00       	call   800836 <printfmt>
  8005df:	83 c4 10             	add    $0x10,%esp
			break;
  8005e2:	e9 42 02 00 00       	jmp    800829 <vprintfmt+0x3ce>

		// string
		case 's':
			if ((p = va_arg(ap, char *)) == NULL)
  8005e7:	8b 45 14             	mov    0x14(%ebp),%eax
  8005ea:	83 c0 04             	add    $0x4,%eax
  8005ed:	89 45 14             	mov    %eax,0x14(%ebp)
  8005f0:	8b 45 14             	mov    0x14(%ebp),%eax
  8005f3:	83 e8 04             	sub    $0x4,%eax
  8005f6:	8b 30                	mov    (%eax),%esi
  8005f8:	85 f6                	test   %esi,%esi
  8005fa:	75 05                	jne    800601 <vprintfmt+0x1a6>
				p = "(null)";
  8005fc:	be b1 1d 80 00       	mov    $0x801db1,%esi
			if (width > 0 && padc != '-')
  800601:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800605:	7e 6d                	jle    800674 <vprintfmt+0x219>
  800607:	80 7d db 2d          	cmpb   $0x2d,-0x25(%ebp)
  80060b:	74 67                	je     800674 <vprintfmt+0x219>
				for (width -= strnlen(p, precision); width > 0; width--)
  80060d:	8b 45 e0             	mov    -0x20(%ebp),%eax
  800610:	83 ec 08             	sub    $0x8,%esp
  800613:	50                   	push   %eax
  800614:	56                   	push   %esi
  800615:	e8 1e 03 00 00       	call   800938 <strnlen>
  80061a:	83 c4 10             	add    $0x10,%esp
  80061d:	29 45 e4             	sub    %eax,-0x1c(%ebp)
  800620:	eb 16                	jmp    800638 <vprintfmt+0x1dd>
					putch(padc, putdat);
  800622:	0f be 45 db          	movsbl -0x25(%ebp),%eax
  800626:	83 ec 08             	sub    $0x8,%esp
  800629:	ff 75 0c             	pushl  0xc(%ebp)
  80062c:	50                   	push   %eax
  80062d:	8b 45 08             	mov    0x8(%ebp),%eax
  800630:	ff d0                	call   *%eax
  800632:	83 c4 10             	add    $0x10,%esp
		// string
		case 's':
			if ((p = va_arg(ap, char *)) == NULL)
				p = "(null)";
			if (width > 0 && padc != '-')
				for (width -= strnlen(p, precision); width > 0; width--)
  800635:	ff 4d e4             	decl   -0x1c(%ebp)
  800638:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  80063c:	7f e4                	jg     800622 <vprintfmt+0x1c7>
					putch(padc, putdat);
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
  80063e:	eb 34                	jmp    800674 <vprintfmt+0x219>
				if (altflag && (ch < ' ' || ch > '~'))
  800640:	83 7d dc 00          	cmpl   $0x0,-0x24(%ebp)
  800644:	74 1c                	je     800662 <vprintfmt+0x207>
  800646:	83 fb 1f             	cmp    $0x1f,%ebx
  800649:	7e 05                	jle    800650 <vprintfmt+0x1f5>
  80064b:	83 fb 7e             	cmp    $0x7e,%ebx
  80064e:	7e 12                	jle    800662 <vprintfmt+0x207>
					putch('?', putdat);
  800650:	83 ec 08             	sub    $0x8,%esp
  800653:	ff 75 0c             	pushl  0xc(%ebp)
  800656:	6a 3f                	push   $0x3f
  800658:	8b 45 08             	mov    0x8(%ebp),%eax
  80065b:	ff d0                	call   *%eax
  80065d:	83 c4 10             	add    $0x10,%esp
  800660:	eb 0f                	jmp    800671 <vprintfmt+0x216>
				else
					putch(ch, putdat);
  800662:	83 ec 08             	sub    $0x8,%esp
  800665:	ff 75 0c             	pushl  0xc(%ebp)
  800668:	53                   	push   %ebx
  800669:	8b 45 08             	mov    0x8(%ebp),%eax
  80066c:	ff d0                	call   *%eax
  80066e:	83 c4 10             	add    $0x10,%esp
			if ((p = va_arg(ap, char *)) == NULL)
				p = "(null)";
			if (width > 0 && padc != '-')
				for (width -= strnlen(p, precision); width > 0; width--)
					putch(padc, putdat);
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
  800671:	ff 4d e4             	decl   -0x1c(%ebp)
  800674:	89 f0                	mov    %esi,%eax
  800676:	8d 70 01             	lea    0x1(%eax),%esi
  800679:	8a 00                	mov    (%eax),%al
  80067b:	0f be d8             	movsbl %al,%ebx
  80067e:	85 db                	test   %ebx,%ebx
  800680:	74 24                	je     8006a6 <vprintfmt+0x24b>
  800682:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  800686:	78 b8                	js     800640 <vprintfmt+0x1e5>
  800688:	ff 4d e0             	decl   -0x20(%ebp)
  80068b:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  80068f:	79 af                	jns    800640 <vprintfmt+0x1e5>
				if (altflag && (ch < ' ' || ch > '~'))
					putch('?', putdat);
				else
					putch(ch, putdat);
			for (; width > 0; width--)
  800691:	eb 13                	jmp    8006a6 <vprintfmt+0x24b>
				putch(' ', putdat);
  800693:	83 ec 08             	sub    $0x8,%esp
  800696:	ff 75 0c             	pushl  0xc(%ebp)
  800699:	6a 20                	push   $0x20
  80069b:	8b 45 08             	mov    0x8(%ebp),%eax
  80069e:	ff d0                	call   *%eax
  8006a0:	83 c4 10             	add    $0x10,%esp
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
				if (altflag && (ch < ' ' || ch > '~'))
					putch('?', putdat);
				else
					putch(ch, putdat);
			for (; width > 0; width--)
  8006a3:	ff 4d e4             	decl   -0x1c(%ebp)
  8006a6:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  8006aa:	7f e7                	jg     800693 <vprintfmt+0x238>
				putch(' ', putdat);
			break;
  8006ac:	e9 78 01 00 00       	jmp    800829 <vprintfmt+0x3ce>

		// (signed) decimal
		case 'd':
			num = getint(&ap, lflag);
  8006b1:	83 ec 08             	sub    $0x8,%esp
  8006b4:	ff 75 e8             	pushl  -0x18(%ebp)
  8006b7:	8d 45 14             	lea    0x14(%ebp),%eax
  8006ba:	50                   	push   %eax
  8006bb:	e8 3c fd ff ff       	call   8003fc <getint>
  8006c0:	83 c4 10             	add    $0x10,%esp
  8006c3:	89 45 f0             	mov    %eax,-0x10(%ebp)
  8006c6:	89 55 f4             	mov    %edx,-0xc(%ebp)
			if ((long long) num < 0) {
  8006c9:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8006cc:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8006cf:	85 d2                	test   %edx,%edx
  8006d1:	79 23                	jns    8006f6 <vprintfmt+0x29b>
				putch('-', putdat);
  8006d3:	83 ec 08             	sub    $0x8,%esp
  8006d6:	ff 75 0c             	pushl  0xc(%ebp)
  8006d9:	6a 2d                	push   $0x2d
  8006db:	8b 45 08             	mov    0x8(%ebp),%eax
  8006de:	ff d0                	call   *%eax
  8006e0:	83 c4 10             	add    $0x10,%esp
				num = -(long long) num;
  8006e3:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8006e6:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8006e9:	f7 d8                	neg    %eax
  8006eb:	83 d2 00             	adc    $0x0,%edx
  8006ee:	f7 da                	neg    %edx
  8006f0:	89 45 f0             	mov    %eax,-0x10(%ebp)
  8006f3:	89 55 f4             	mov    %edx,-0xc(%ebp)
			}
			base = 10;
  8006f6:	c7 45 ec 0a 00 00 00 	movl   $0xa,-0x14(%ebp)
			goto number;
  8006fd:	e9 bc 00 00 00       	jmp    8007be <vprintfmt+0x363>

		// unsigned decimal
		case 'u':
			num = getuint(&ap, lflag);
  800702:	83 ec 08             	sub    $0x8,%esp
  800705:	ff 75 e8             	pushl  -0x18(%ebp)
  800708:	8d 45 14             	lea    0x14(%ebp),%eax
  80070b:	50                   	push   %eax
  80070c:	e8 84 fc ff ff       	call   800395 <getuint>
  800711:	83 c4 10             	add    $0x10,%esp
  800714:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800717:	89 55 f4             	mov    %edx,-0xc(%ebp)
			base = 10;
  80071a:	c7 45 ec 0a 00 00 00 	movl   $0xa,-0x14(%ebp)
			goto number;
  800721:	e9 98 00 00 00       	jmp    8007be <vprintfmt+0x363>

		// (unsigned) octal
		case 'o':
			// Replace this with your code.
			putch('X', putdat);
  800726:	83 ec 08             	sub    $0x8,%esp
  800729:	ff 75 0c             	pushl  0xc(%ebp)
  80072c:	6a 58                	push   $0x58
  80072e:	8b 45 08             	mov    0x8(%ebp),%eax
  800731:	ff d0                	call   *%eax
  800733:	83 c4 10             	add    $0x10,%esp
			putch('X', putdat);
  800736:	83 ec 08             	sub    $0x8,%esp
  800739:	ff 75 0c             	pushl  0xc(%ebp)
  80073c:	6a 58                	push   $0x58
  80073e:	8b 45 08             	mov    0x8(%ebp),%eax
  800741:	ff d0                	call   *%eax
  800743:	83 c4 10             	add    $0x10,%esp
			putch('X', putdat);
  800746:	83 ec 08             	sub    $0x8,%esp
  800749:	ff 75 0c             	pushl  0xc(%ebp)
  80074c:	6a 58                	push   $0x58
  80074e:	8b 45 08             	mov    0x8(%ebp),%eax
  800751:	ff d0                	call   *%eax
  800753:	83 c4 10             	add    $0x10,%esp
			break;
  800756:	e9 ce 00 00 00       	jmp    800829 <vprintfmt+0x3ce>

		// pointer
		case 'p':
			putch('0', putdat);
  80075b:	83 ec 08             	sub    $0x8,%esp
  80075e:	ff 75 0c             	pushl  0xc(%ebp)
  800761:	6a 30                	push   $0x30
  800763:	8b 45 08             	mov    0x8(%ebp),%eax
  800766:	ff d0                	call   *%eax
  800768:	83 c4 10             	add    $0x10,%esp
			putch('x', putdat);
  80076b:	83 ec 08             	sub    $0x8,%esp
  80076e:	ff 75 0c             	pushl  0xc(%ebp)
  800771:	6a 78                	push   $0x78
  800773:	8b 45 08             	mov    0x8(%ebp),%eax
  800776:	ff d0                	call   *%eax
  800778:	83 c4 10             	add    $0x10,%esp
			num = (unsigned long long)
				(uint32) va_arg(ap, void *);
  80077b:	8b 45 14             	mov    0x14(%ebp),%eax
  80077e:	83 c0 04             	add    $0x4,%eax
  800781:	89 45 14             	mov    %eax,0x14(%ebp)
  800784:	8b 45 14             	mov    0x14(%ebp),%eax
  800787:	83 e8 04             	sub    $0x4,%eax
  80078a:	8b 00                	mov    (%eax),%eax

		// pointer
		case 'p':
			putch('0', putdat);
			putch('x', putdat);
			num = (unsigned long long)
  80078c:	89 45 f0             	mov    %eax,-0x10(%ebp)
  80078f:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
				(uint32) va_arg(ap, void *);
			base = 16;
  800796:	c7 45 ec 10 00 00 00 	movl   $0x10,-0x14(%ebp)
			goto number;
  80079d:	eb 1f                	jmp    8007be <vprintfmt+0x363>

		// (unsigned) hexadecimal
		case 'x':
			num = getuint(&ap, lflag);
  80079f:	83 ec 08             	sub    $0x8,%esp
  8007a2:	ff 75 e8             	pushl  -0x18(%ebp)
  8007a5:	8d 45 14             	lea    0x14(%ebp),%eax
  8007a8:	50                   	push   %eax
  8007a9:	e8 e7 fb ff ff       	call   800395 <getuint>
  8007ae:	83 c4 10             	add    $0x10,%esp
  8007b1:	89 45 f0             	mov    %eax,-0x10(%ebp)
  8007b4:	89 55 f4             	mov    %edx,-0xc(%ebp)
			base = 16;
  8007b7:	c7 45 ec 10 00 00 00 	movl   $0x10,-0x14(%ebp)
		number:
			printnum(putch, putdat, num, base, width, padc);
  8007be:	0f be 55 db          	movsbl -0x25(%ebp),%edx
  8007c2:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8007c5:	83 ec 04             	sub    $0x4,%esp
  8007c8:	52                   	push   %edx
  8007c9:	ff 75 e4             	pushl  -0x1c(%ebp)
  8007cc:	50                   	push   %eax
  8007cd:	ff 75 f4             	pushl  -0xc(%ebp)
  8007d0:	ff 75 f0             	pushl  -0x10(%ebp)
  8007d3:	ff 75 0c             	pushl  0xc(%ebp)
  8007d6:	ff 75 08             	pushl  0x8(%ebp)
  8007d9:	e8 00 fb ff ff       	call   8002de <printnum>
  8007de:	83 c4 20             	add    $0x20,%esp
			break;
  8007e1:	eb 46                	jmp    800829 <vprintfmt+0x3ce>

		// escaped '%' character
		case '%':
			putch(ch, putdat);
  8007e3:	83 ec 08             	sub    $0x8,%esp
  8007e6:	ff 75 0c             	pushl  0xc(%ebp)
  8007e9:	53                   	push   %ebx
  8007ea:	8b 45 08             	mov    0x8(%ebp),%eax
  8007ed:	ff d0                	call   *%eax
  8007ef:	83 c4 10             	add    $0x10,%esp
			break;
  8007f2:	eb 35                	jmp    800829 <vprintfmt+0x3ce>

		/**********************************/
		/*2023*/
		// DON'T Print Program Name & UD
		case '~':
			printProgName = 0;
  8007f4:	c6 05 08 30 80 00 00 	movb   $0x0,0x803008
			break;
  8007fb:	eb 2c                	jmp    800829 <vprintfmt+0x3ce>
		// Print Program Name & UD
		case '@':
			printProgName = 1;
  8007fd:	c6 05 08 30 80 00 01 	movb   $0x1,0x803008
			break;
  800804:	eb 23                	jmp    800829 <vprintfmt+0x3ce>
		/**********************************/

		// unrecognized escape sequence - just print it literally
		default:
			putch('%', putdat);
  800806:	83 ec 08             	sub    $0x8,%esp
  800809:	ff 75 0c             	pushl  0xc(%ebp)
  80080c:	6a 25                	push   $0x25
  80080e:	8b 45 08             	mov    0x8(%ebp),%eax
  800811:	ff d0                	call   *%eax
  800813:	83 c4 10             	add    $0x10,%esp
			for (fmt--; fmt[-1] != '%'; fmt--)
  800816:	ff 4d 10             	decl   0x10(%ebp)
  800819:	eb 03                	jmp    80081e <vprintfmt+0x3c3>
  80081b:	ff 4d 10             	decl   0x10(%ebp)
  80081e:	8b 45 10             	mov    0x10(%ebp),%eax
  800821:	48                   	dec    %eax
  800822:	8a 00                	mov    (%eax),%al
  800824:	3c 25                	cmp    $0x25,%al
  800826:	75 f3                	jne    80081b <vprintfmt+0x3c0>
				/* do nothing */;
			break;
  800828:	90                   	nop
		}
	}
  800829:	e9 35 fc ff ff       	jmp    800463 <vprintfmt+0x8>
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
			if (ch == '\0')
				return;
  80082e:	90                   	nop
			for (fmt--; fmt[-1] != '%'; fmt--)
				/* do nothing */;
			break;
		}
	}
}
  80082f:	8d 65 f8             	lea    -0x8(%ebp),%esp
  800832:	5b                   	pop    %ebx
  800833:	5e                   	pop    %esi
  800834:	5d                   	pop    %ebp
  800835:	c3                   	ret    

00800836 <printfmt>:

void
printfmt(void (*putch)(int, void*), void *putdat, const char *fmt, ...)
{
  800836:	55                   	push   %ebp
  800837:	89 e5                	mov    %esp,%ebp
  800839:	83 ec 18             	sub    $0x18,%esp
	va_list ap;

	va_start(ap, fmt);
  80083c:	8d 45 10             	lea    0x10(%ebp),%eax
  80083f:	83 c0 04             	add    $0x4,%eax
  800842:	89 45 f4             	mov    %eax,-0xc(%ebp)
	vprintfmt(putch, putdat, fmt, ap);
  800845:	8b 45 10             	mov    0x10(%ebp),%eax
  800848:	ff 75 f4             	pushl  -0xc(%ebp)
  80084b:	50                   	push   %eax
  80084c:	ff 75 0c             	pushl  0xc(%ebp)
  80084f:	ff 75 08             	pushl  0x8(%ebp)
  800852:	e8 04 fc ff ff       	call   80045b <vprintfmt>
  800857:	83 c4 10             	add    $0x10,%esp
	va_end(ap);
}
  80085a:	90                   	nop
  80085b:	c9                   	leave  
  80085c:	c3                   	ret    

0080085d <sprintputch>:
	int cnt;
};

static void
sprintputch(int ch, struct sprintbuf *b)
{
  80085d:	55                   	push   %ebp
  80085e:	89 e5                	mov    %esp,%ebp
	b->cnt++;
  800860:	8b 45 0c             	mov    0xc(%ebp),%eax
  800863:	8b 40 08             	mov    0x8(%eax),%eax
  800866:	8d 50 01             	lea    0x1(%eax),%edx
  800869:	8b 45 0c             	mov    0xc(%ebp),%eax
  80086c:	89 50 08             	mov    %edx,0x8(%eax)
	if (b->buf < b->ebuf)
  80086f:	8b 45 0c             	mov    0xc(%ebp),%eax
  800872:	8b 10                	mov    (%eax),%edx
  800874:	8b 45 0c             	mov    0xc(%ebp),%eax
  800877:	8b 40 04             	mov    0x4(%eax),%eax
  80087a:	39 c2                	cmp    %eax,%edx
  80087c:	73 12                	jae    800890 <sprintputch+0x33>
		*b->buf++ = ch;
  80087e:	8b 45 0c             	mov    0xc(%ebp),%eax
  800881:	8b 00                	mov    (%eax),%eax
  800883:	8d 48 01             	lea    0x1(%eax),%ecx
  800886:	8b 55 0c             	mov    0xc(%ebp),%edx
  800889:	89 0a                	mov    %ecx,(%edx)
  80088b:	8b 55 08             	mov    0x8(%ebp),%edx
  80088e:	88 10                	mov    %dl,(%eax)
}
  800890:	90                   	nop
  800891:	5d                   	pop    %ebp
  800892:	c3                   	ret    

00800893 <vsnprintf>:

int
vsnprintf(char *buf, int n, const char *fmt, va_list ap)
{
  800893:	55                   	push   %ebp
  800894:	89 e5                	mov    %esp,%ebp
  800896:	83 ec 18             	sub    $0x18,%esp
	struct sprintbuf b = {buf, buf+n-1, 0};
  800899:	8b 45 08             	mov    0x8(%ebp),%eax
  80089c:	89 45 ec             	mov    %eax,-0x14(%ebp)
  80089f:	8b 45 0c             	mov    0xc(%ebp),%eax
  8008a2:	8d 50 ff             	lea    -0x1(%eax),%edx
  8008a5:	8b 45 08             	mov    0x8(%ebp),%eax
  8008a8:	01 d0                	add    %edx,%eax
  8008aa:	89 45 f0             	mov    %eax,-0x10(%ebp)
  8008ad:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)

	if (buf == NULL || n < 1)
  8008b4:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  8008b8:	74 06                	je     8008c0 <vsnprintf+0x2d>
  8008ba:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  8008be:	7f 07                	jg     8008c7 <vsnprintf+0x34>
		return -E_INVAL;
  8008c0:	b8 03 00 00 00       	mov    $0x3,%eax
  8008c5:	eb 20                	jmp    8008e7 <vsnprintf+0x54>

	// print the string to the buffer
	vprintfmt((void*)sprintputch, &b, fmt, ap);
  8008c7:	ff 75 14             	pushl  0x14(%ebp)
  8008ca:	ff 75 10             	pushl  0x10(%ebp)
  8008cd:	8d 45 ec             	lea    -0x14(%ebp),%eax
  8008d0:	50                   	push   %eax
  8008d1:	68 5d 08 80 00       	push   $0x80085d
  8008d6:	e8 80 fb ff ff       	call   80045b <vprintfmt>
  8008db:	83 c4 10             	add    $0x10,%esp

	// null terminate the buffer
	*b.buf = '\0';
  8008de:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8008e1:	c6 00 00             	movb   $0x0,(%eax)

	return b.cnt;
  8008e4:	8b 45 f4             	mov    -0xc(%ebp),%eax
}
  8008e7:	c9                   	leave  
  8008e8:	c3                   	ret    

008008e9 <snprintf>:

int
snprintf(char *buf, int n, const char *fmt, ...)
{
  8008e9:	55                   	push   %ebp
  8008ea:	89 e5                	mov    %esp,%ebp
  8008ec:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int rc;

	va_start(ap, fmt);
  8008ef:	8d 45 10             	lea    0x10(%ebp),%eax
  8008f2:	83 c0 04             	add    $0x4,%eax
  8008f5:	89 45 f4             	mov    %eax,-0xc(%ebp)
	rc = vsnprintf(buf, n, fmt, ap);
  8008f8:	8b 45 10             	mov    0x10(%ebp),%eax
  8008fb:	ff 75 f4             	pushl  -0xc(%ebp)
  8008fe:	50                   	push   %eax
  8008ff:	ff 75 0c             	pushl  0xc(%ebp)
  800902:	ff 75 08             	pushl  0x8(%ebp)
  800905:	e8 89 ff ff ff       	call   800893 <vsnprintf>
  80090a:	83 c4 10             	add    $0x10,%esp
  80090d:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);

	return rc;
  800910:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  800913:	c9                   	leave  
  800914:	c3                   	ret    

00800915 <strlen>:
#include <inc/string.h>
#include <inc/assert.h>

int
strlen(const char *s)
{
  800915:	55                   	push   %ebp
  800916:	89 e5                	mov    %esp,%ebp
  800918:	83 ec 10             	sub    $0x10,%esp
	int n;

	for (n = 0; *s != '\0'; s++)
  80091b:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  800922:	eb 06                	jmp    80092a <strlen+0x15>
		n++;
  800924:	ff 45 fc             	incl   -0x4(%ebp)
int
strlen(const char *s)
{
	int n;

	for (n = 0; *s != '\0'; s++)
  800927:	ff 45 08             	incl   0x8(%ebp)
  80092a:	8b 45 08             	mov    0x8(%ebp),%eax
  80092d:	8a 00                	mov    (%eax),%al
  80092f:	84 c0                	test   %al,%al
  800931:	75 f1                	jne    800924 <strlen+0xf>
		n++;
	return n;
  800933:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  800936:	c9                   	leave  
  800937:	c3                   	ret    

00800938 <strnlen>:

int
strnlen(const char *s, uint32 size)
{
  800938:	55                   	push   %ebp
  800939:	89 e5                	mov    %esp,%ebp
  80093b:	83 ec 10             	sub    $0x10,%esp
	int n;

	for (n = 0; size > 0 && *s != '\0'; s++, size--)
  80093e:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  800945:	eb 09                	jmp    800950 <strnlen+0x18>
		n++;
  800947:	ff 45 fc             	incl   -0x4(%ebp)
int
strnlen(const char *s, uint32 size)
{
	int n;

	for (n = 0; size > 0 && *s != '\0'; s++, size--)
  80094a:	ff 45 08             	incl   0x8(%ebp)
  80094d:	ff 4d 0c             	decl   0xc(%ebp)
  800950:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800954:	74 09                	je     80095f <strnlen+0x27>
  800956:	8b 45 08             	mov    0x8(%ebp),%eax
  800959:	8a 00                	mov    (%eax),%al
  80095b:	84 c0                	test   %al,%al
  80095d:	75 e8                	jne    800947 <strnlen+0xf>
		n++;
	return n;
  80095f:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  800962:	c9                   	leave  
  800963:	c3                   	ret    

00800964 <strcpy>:

char *
strcpy(char *dst, const char *src)
{
  800964:	55                   	push   %ebp
  800965:	89 e5                	mov    %esp,%ebp
  800967:	83 ec 10             	sub    $0x10,%esp
	char *ret;

	ret = dst;
  80096a:	8b 45 08             	mov    0x8(%ebp),%eax
  80096d:	89 45 fc             	mov    %eax,-0x4(%ebp)
	while ((*dst++ = *src++) != '\0')
  800970:	90                   	nop
  800971:	8b 45 08             	mov    0x8(%ebp),%eax
  800974:	8d 50 01             	lea    0x1(%eax),%edx
  800977:	89 55 08             	mov    %edx,0x8(%ebp)
  80097a:	8b 55 0c             	mov    0xc(%ebp),%edx
  80097d:	8d 4a 01             	lea    0x1(%edx),%ecx
  800980:	89 4d 0c             	mov    %ecx,0xc(%ebp)
  800983:	8a 12                	mov    (%edx),%dl
  800985:	88 10                	mov    %dl,(%eax)
  800987:	8a 00                	mov    (%eax),%al
  800989:	84 c0                	test   %al,%al
  80098b:	75 e4                	jne    800971 <strcpy+0xd>
		/* do nothing */;
	return ret;
  80098d:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  800990:	c9                   	leave  
  800991:	c3                   	ret    

00800992 <strncpy>:

char *
strncpy(char *dst, const char *src, uint32 size) {
  800992:	55                   	push   %ebp
  800993:	89 e5                	mov    %esp,%ebp
  800995:	83 ec 10             	sub    $0x10,%esp
	uint32 i;
	char *ret;

	ret = dst;
  800998:	8b 45 08             	mov    0x8(%ebp),%eax
  80099b:	89 45 f8             	mov    %eax,-0x8(%ebp)
	for (i = 0; i < size; i++) {
  80099e:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  8009a5:	eb 1f                	jmp    8009c6 <strncpy+0x34>
		*dst++ = *src;
  8009a7:	8b 45 08             	mov    0x8(%ebp),%eax
  8009aa:	8d 50 01             	lea    0x1(%eax),%edx
  8009ad:	89 55 08             	mov    %edx,0x8(%ebp)
  8009b0:	8b 55 0c             	mov    0xc(%ebp),%edx
  8009b3:	8a 12                	mov    (%edx),%dl
  8009b5:	88 10                	mov    %dl,(%eax)
		// If strlen(src) < size, null-pad 'dst' out to 'size' chars
		if (*src != '\0')
  8009b7:	8b 45 0c             	mov    0xc(%ebp),%eax
  8009ba:	8a 00                	mov    (%eax),%al
  8009bc:	84 c0                	test   %al,%al
  8009be:	74 03                	je     8009c3 <strncpy+0x31>
			src++;
  8009c0:	ff 45 0c             	incl   0xc(%ebp)
strncpy(char *dst, const char *src, uint32 size) {
	uint32 i;
	char *ret;

	ret = dst;
	for (i = 0; i < size; i++) {
  8009c3:	ff 45 fc             	incl   -0x4(%ebp)
  8009c6:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8009c9:	3b 45 10             	cmp    0x10(%ebp),%eax
  8009cc:	72 d9                	jb     8009a7 <strncpy+0x15>
		*dst++ = *src;
		// If strlen(src) < size, null-pad 'dst' out to 'size' chars
		if (*src != '\0')
			src++;
	}
	return ret;
  8009ce:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  8009d1:	c9                   	leave  
  8009d2:	c3                   	ret    

008009d3 <strlcpy>:

uint32
strlcpy(char *dst, const char *src, uint32 size)
{
  8009d3:	55                   	push   %ebp
  8009d4:	89 e5                	mov    %esp,%ebp
  8009d6:	83 ec 10             	sub    $0x10,%esp
	char *dst_in;

	dst_in = dst;
  8009d9:	8b 45 08             	mov    0x8(%ebp),%eax
  8009dc:	89 45 fc             	mov    %eax,-0x4(%ebp)
	if (size > 0) {
  8009df:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  8009e3:	74 30                	je     800a15 <strlcpy+0x42>
		while (--size > 0 && *src != '\0')
  8009e5:	eb 16                	jmp    8009fd <strlcpy+0x2a>
			*dst++ = *src++;
  8009e7:	8b 45 08             	mov    0x8(%ebp),%eax
  8009ea:	8d 50 01             	lea    0x1(%eax),%edx
  8009ed:	89 55 08             	mov    %edx,0x8(%ebp)
  8009f0:	8b 55 0c             	mov    0xc(%ebp),%edx
  8009f3:	8d 4a 01             	lea    0x1(%edx),%ecx
  8009f6:	89 4d 0c             	mov    %ecx,0xc(%ebp)
  8009f9:	8a 12                	mov    (%edx),%dl
  8009fb:	88 10                	mov    %dl,(%eax)
{
	char *dst_in;

	dst_in = dst;
	if (size > 0) {
		while (--size > 0 && *src != '\0')
  8009fd:	ff 4d 10             	decl   0x10(%ebp)
  800a00:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800a04:	74 09                	je     800a0f <strlcpy+0x3c>
  800a06:	8b 45 0c             	mov    0xc(%ebp),%eax
  800a09:	8a 00                	mov    (%eax),%al
  800a0b:	84 c0                	test   %al,%al
  800a0d:	75 d8                	jne    8009e7 <strlcpy+0x14>
			*dst++ = *src++;
		*dst = '\0';
  800a0f:	8b 45 08             	mov    0x8(%ebp),%eax
  800a12:	c6 00 00             	movb   $0x0,(%eax)
	}
	return dst - dst_in;
  800a15:	8b 55 08             	mov    0x8(%ebp),%edx
  800a18:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800a1b:	29 c2                	sub    %eax,%edx
  800a1d:	89 d0                	mov    %edx,%eax
}
  800a1f:	c9                   	leave  
  800a20:	c3                   	ret    

00800a21 <strcmp>:

int
strcmp(const char *p, const char *q)
{
  800a21:	55                   	push   %ebp
  800a22:	89 e5                	mov    %esp,%ebp
	while (*p && *p == *q)
  800a24:	eb 06                	jmp    800a2c <strcmp+0xb>
		p++, q++;
  800a26:	ff 45 08             	incl   0x8(%ebp)
  800a29:	ff 45 0c             	incl   0xc(%ebp)
}

int
strcmp(const char *p, const char *q)
{
	while (*p && *p == *q)
  800a2c:	8b 45 08             	mov    0x8(%ebp),%eax
  800a2f:	8a 00                	mov    (%eax),%al
  800a31:	84 c0                	test   %al,%al
  800a33:	74 0e                	je     800a43 <strcmp+0x22>
  800a35:	8b 45 08             	mov    0x8(%ebp),%eax
  800a38:	8a 10                	mov    (%eax),%dl
  800a3a:	8b 45 0c             	mov    0xc(%ebp),%eax
  800a3d:	8a 00                	mov    (%eax),%al
  800a3f:	38 c2                	cmp    %al,%dl
  800a41:	74 e3                	je     800a26 <strcmp+0x5>
		p++, q++;
	return (int) ((unsigned char) *p - (unsigned char) *q);
  800a43:	8b 45 08             	mov    0x8(%ebp),%eax
  800a46:	8a 00                	mov    (%eax),%al
  800a48:	0f b6 d0             	movzbl %al,%edx
  800a4b:	8b 45 0c             	mov    0xc(%ebp),%eax
  800a4e:	8a 00                	mov    (%eax),%al
  800a50:	0f b6 c0             	movzbl %al,%eax
  800a53:	29 c2                	sub    %eax,%edx
  800a55:	89 d0                	mov    %edx,%eax
}
  800a57:	5d                   	pop    %ebp
  800a58:	c3                   	ret    

00800a59 <strncmp>:

int
strncmp(const char *p, const char *q, uint32 n)
{
  800a59:	55                   	push   %ebp
  800a5a:	89 e5                	mov    %esp,%ebp
	while (n > 0 && *p && *p == *q)
  800a5c:	eb 09                	jmp    800a67 <strncmp+0xe>
		n--, p++, q++;
  800a5e:	ff 4d 10             	decl   0x10(%ebp)
  800a61:	ff 45 08             	incl   0x8(%ebp)
  800a64:	ff 45 0c             	incl   0xc(%ebp)
}

int
strncmp(const char *p, const char *q, uint32 n)
{
	while (n > 0 && *p && *p == *q)
  800a67:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800a6b:	74 17                	je     800a84 <strncmp+0x2b>
  800a6d:	8b 45 08             	mov    0x8(%ebp),%eax
  800a70:	8a 00                	mov    (%eax),%al
  800a72:	84 c0                	test   %al,%al
  800a74:	74 0e                	je     800a84 <strncmp+0x2b>
  800a76:	8b 45 08             	mov    0x8(%ebp),%eax
  800a79:	8a 10                	mov    (%eax),%dl
  800a7b:	8b 45 0c             	mov    0xc(%ebp),%eax
  800a7e:	8a 00                	mov    (%eax),%al
  800a80:	38 c2                	cmp    %al,%dl
  800a82:	74 da                	je     800a5e <strncmp+0x5>
		n--, p++, q++;
	if (n == 0)
  800a84:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800a88:	75 07                	jne    800a91 <strncmp+0x38>
		return 0;
  800a8a:	b8 00 00 00 00       	mov    $0x0,%eax
  800a8f:	eb 14                	jmp    800aa5 <strncmp+0x4c>
	else
		return (int) ((unsigned char) *p - (unsigned char) *q);
  800a91:	8b 45 08             	mov    0x8(%ebp),%eax
  800a94:	8a 00                	mov    (%eax),%al
  800a96:	0f b6 d0             	movzbl %al,%edx
  800a99:	8b 45 0c             	mov    0xc(%ebp),%eax
  800a9c:	8a 00                	mov    (%eax),%al
  800a9e:	0f b6 c0             	movzbl %al,%eax
  800aa1:	29 c2                	sub    %eax,%edx
  800aa3:	89 d0                	mov    %edx,%eax
}
  800aa5:	5d                   	pop    %ebp
  800aa6:	c3                   	ret    

00800aa7 <strchr>:

// Return a pointer to the first occurrence of 'c' in 's',
// or a null pointer if the string has no 'c'.
char *
strchr(const char *s, char c)
{
  800aa7:	55                   	push   %ebp
  800aa8:	89 e5                	mov    %esp,%ebp
  800aaa:	83 ec 04             	sub    $0x4,%esp
  800aad:	8b 45 0c             	mov    0xc(%ebp),%eax
  800ab0:	88 45 fc             	mov    %al,-0x4(%ebp)
	for (; *s; s++)
  800ab3:	eb 12                	jmp    800ac7 <strchr+0x20>
		if (*s == c)
  800ab5:	8b 45 08             	mov    0x8(%ebp),%eax
  800ab8:	8a 00                	mov    (%eax),%al
  800aba:	3a 45 fc             	cmp    -0x4(%ebp),%al
  800abd:	75 05                	jne    800ac4 <strchr+0x1d>
			return (char *) s;
  800abf:	8b 45 08             	mov    0x8(%ebp),%eax
  800ac2:	eb 11                	jmp    800ad5 <strchr+0x2e>
// Return a pointer to the first occurrence of 'c' in 's',
// or a null pointer if the string has no 'c'.
char *
strchr(const char *s, char c)
{
	for (; *s; s++)
  800ac4:	ff 45 08             	incl   0x8(%ebp)
  800ac7:	8b 45 08             	mov    0x8(%ebp),%eax
  800aca:	8a 00                	mov    (%eax),%al
  800acc:	84 c0                	test   %al,%al
  800ace:	75 e5                	jne    800ab5 <strchr+0xe>
		if (*s == c)
			return (char *) s;
	return 0;
  800ad0:	b8 00 00 00 00       	mov    $0x0,%eax
}
  800ad5:	c9                   	leave  
  800ad6:	c3                   	ret    

00800ad7 <strfind>:

// Return a pointer to the first occurrence of 'c' in 's',
// or a pointer to the string-ending null character if the string has no 'c'.
char *
strfind(const char *s, char c)
{
  800ad7:	55                   	push   %ebp
  800ad8:	89 e5                	mov    %esp,%ebp
  800ada:	83 ec 04             	sub    $0x4,%esp
  800add:	8b 45 0c             	mov    0xc(%ebp),%eax
  800ae0:	88 45 fc             	mov    %al,-0x4(%ebp)
	for (; *s; s++)
  800ae3:	eb 0d                	jmp    800af2 <strfind+0x1b>
		if (*s == c)
  800ae5:	8b 45 08             	mov    0x8(%ebp),%eax
  800ae8:	8a 00                	mov    (%eax),%al
  800aea:	3a 45 fc             	cmp    -0x4(%ebp),%al
  800aed:	74 0e                	je     800afd <strfind+0x26>
// Return a pointer to the first occurrence of 'c' in 's',
// or a pointer to the string-ending null character if the string has no 'c'.
char *
strfind(const char *s, char c)
{
	for (; *s; s++)
  800aef:	ff 45 08             	incl   0x8(%ebp)
  800af2:	8b 45 08             	mov    0x8(%ebp),%eax
  800af5:	8a 00                	mov    (%eax),%al
  800af7:	84 c0                	test   %al,%al
  800af9:	75 ea                	jne    800ae5 <strfind+0xe>
  800afb:	eb 01                	jmp    800afe <strfind+0x27>
		if (*s == c)
			break;
  800afd:	90                   	nop
	return (char *) s;
  800afe:	8b 45 08             	mov    0x8(%ebp),%eax
}
  800b01:	c9                   	leave  
  800b02:	c3                   	ret    

00800b03 <memset>:


void *
memset(void *v, int c, uint32 n)
{
  800b03:	55                   	push   %ebp
  800b04:	89 e5                	mov    %esp,%ebp
  800b06:	83 ec 10             	sub    $0x10,%esp
	char *p;
	int m;

	p = v;
  800b09:	8b 45 08             	mov    0x8(%ebp),%eax
  800b0c:	89 45 fc             	mov    %eax,-0x4(%ebp)
	m = n;
  800b0f:	8b 45 10             	mov    0x10(%ebp),%eax
  800b12:	89 45 f8             	mov    %eax,-0x8(%ebp)
	while (--m >= 0)
  800b15:	eb 0e                	jmp    800b25 <memset+0x22>
		*p++ = c;
  800b17:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800b1a:	8d 50 01             	lea    0x1(%eax),%edx
  800b1d:	89 55 fc             	mov    %edx,-0x4(%ebp)
  800b20:	8b 55 0c             	mov    0xc(%ebp),%edx
  800b23:	88 10                	mov    %dl,(%eax)
	char *p;
	int m;

	p = v;
	m = n;
	while (--m >= 0)
  800b25:	ff 4d f8             	decl   -0x8(%ebp)
  800b28:	83 7d f8 00          	cmpl   $0x0,-0x8(%ebp)
  800b2c:	79 e9                	jns    800b17 <memset+0x14>
		*p++ = c;

	return v;
  800b2e:	8b 45 08             	mov    0x8(%ebp),%eax
}
  800b31:	c9                   	leave  
  800b32:	c3                   	ret    

00800b33 <memcpy>:

void *
memcpy(void *dst, const void *src, uint32 n)
{
  800b33:	55                   	push   %ebp
  800b34:	89 e5                	mov    %esp,%ebp
  800b36:	83 ec 10             	sub    $0x10,%esp
	const char *s;
	char *d;

	s = src;
  800b39:	8b 45 0c             	mov    0xc(%ebp),%eax
  800b3c:	89 45 fc             	mov    %eax,-0x4(%ebp)
	d = dst;
  800b3f:	8b 45 08             	mov    0x8(%ebp),%eax
  800b42:	89 45 f8             	mov    %eax,-0x8(%ebp)
	while (n-- > 0)
  800b45:	eb 16                	jmp    800b5d <memcpy+0x2a>
		*d++ = *s++;
  800b47:	8b 45 f8             	mov    -0x8(%ebp),%eax
  800b4a:	8d 50 01             	lea    0x1(%eax),%edx
  800b4d:	89 55 f8             	mov    %edx,-0x8(%ebp)
  800b50:	8b 55 fc             	mov    -0x4(%ebp),%edx
  800b53:	8d 4a 01             	lea    0x1(%edx),%ecx
  800b56:	89 4d fc             	mov    %ecx,-0x4(%ebp)
  800b59:	8a 12                	mov    (%edx),%dl
  800b5b:	88 10                	mov    %dl,(%eax)
	const char *s;
	char *d;

	s = src;
	d = dst;
	while (n-- > 0)
  800b5d:	8b 45 10             	mov    0x10(%ebp),%eax
  800b60:	8d 50 ff             	lea    -0x1(%eax),%edx
  800b63:	89 55 10             	mov    %edx,0x10(%ebp)
  800b66:	85 c0                	test   %eax,%eax
  800b68:	75 dd                	jne    800b47 <memcpy+0x14>
		*d++ = *s++;

	return dst;
  800b6a:	8b 45 08             	mov    0x8(%ebp),%eax
}
  800b6d:	c9                   	leave  
  800b6e:	c3                   	ret    

00800b6f <memmove>:

void *
memmove(void *dst, const void *src, uint32 n)
{
  800b6f:	55                   	push   %ebp
  800b70:	89 e5                	mov    %esp,%ebp
  800b72:	83 ec 10             	sub    $0x10,%esp
	const char *s;
	char *d;

	s = src;
  800b75:	8b 45 0c             	mov    0xc(%ebp),%eax
  800b78:	89 45 fc             	mov    %eax,-0x4(%ebp)
	d = dst;
  800b7b:	8b 45 08             	mov    0x8(%ebp),%eax
  800b7e:	89 45 f8             	mov    %eax,-0x8(%ebp)
	if (s < d && s + n > d) {
  800b81:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800b84:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  800b87:	73 50                	jae    800bd9 <memmove+0x6a>
  800b89:	8b 55 fc             	mov    -0x4(%ebp),%edx
  800b8c:	8b 45 10             	mov    0x10(%ebp),%eax
  800b8f:	01 d0                	add    %edx,%eax
  800b91:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  800b94:	76 43                	jbe    800bd9 <memmove+0x6a>
		s += n;
  800b96:	8b 45 10             	mov    0x10(%ebp),%eax
  800b99:	01 45 fc             	add    %eax,-0x4(%ebp)
		d += n;
  800b9c:	8b 45 10             	mov    0x10(%ebp),%eax
  800b9f:	01 45 f8             	add    %eax,-0x8(%ebp)
		while (n-- > 0)
  800ba2:	eb 10                	jmp    800bb4 <memmove+0x45>
			*--d = *--s;
  800ba4:	ff 4d f8             	decl   -0x8(%ebp)
  800ba7:	ff 4d fc             	decl   -0x4(%ebp)
  800baa:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800bad:	8a 10                	mov    (%eax),%dl
  800baf:	8b 45 f8             	mov    -0x8(%ebp),%eax
  800bb2:	88 10                	mov    %dl,(%eax)
	s = src;
	d = dst;
	if (s < d && s + n > d) {
		s += n;
		d += n;
		while (n-- > 0)
  800bb4:	8b 45 10             	mov    0x10(%ebp),%eax
  800bb7:	8d 50 ff             	lea    -0x1(%eax),%edx
  800bba:	89 55 10             	mov    %edx,0x10(%ebp)
  800bbd:	85 c0                	test   %eax,%eax
  800bbf:	75 e3                	jne    800ba4 <memmove+0x35>
	const char *s;
	char *d;

	s = src;
	d = dst;
	if (s < d && s + n > d) {
  800bc1:	eb 23                	jmp    800be6 <memmove+0x77>
		d += n;
		while (n-- > 0)
			*--d = *--s;
	} else
		while (n-- > 0)
			*d++ = *s++;
  800bc3:	8b 45 f8             	mov    -0x8(%ebp),%eax
  800bc6:	8d 50 01             	lea    0x1(%eax),%edx
  800bc9:	89 55 f8             	mov    %edx,-0x8(%ebp)
  800bcc:	8b 55 fc             	mov    -0x4(%ebp),%edx
  800bcf:	8d 4a 01             	lea    0x1(%edx),%ecx
  800bd2:	89 4d fc             	mov    %ecx,-0x4(%ebp)
  800bd5:	8a 12                	mov    (%edx),%dl
  800bd7:	88 10                	mov    %dl,(%eax)
		s += n;
		d += n;
		while (n-- > 0)
			*--d = *--s;
	} else
		while (n-- > 0)
  800bd9:	8b 45 10             	mov    0x10(%ebp),%eax
  800bdc:	8d 50 ff             	lea    -0x1(%eax),%edx
  800bdf:	89 55 10             	mov    %edx,0x10(%ebp)
  800be2:	85 c0                	test   %eax,%eax
  800be4:	75 dd                	jne    800bc3 <memmove+0x54>
			*d++ = *s++;

	return dst;
  800be6:	8b 45 08             	mov    0x8(%ebp),%eax
}
  800be9:	c9                   	leave  
  800bea:	c3                   	ret    

00800beb <memcmp>:

int
memcmp(const void *v1, const void *v2, uint32 n)
{
  800beb:	55                   	push   %ebp
  800bec:	89 e5                	mov    %esp,%ebp
  800bee:	83 ec 10             	sub    $0x10,%esp
	const uint8 *s1 = (const uint8 *) v1;
  800bf1:	8b 45 08             	mov    0x8(%ebp),%eax
  800bf4:	89 45 fc             	mov    %eax,-0x4(%ebp)
	const uint8 *s2 = (const uint8 *) v2;
  800bf7:	8b 45 0c             	mov    0xc(%ebp),%eax
  800bfa:	89 45 f8             	mov    %eax,-0x8(%ebp)

	while (n-- > 0) {
  800bfd:	eb 2a                	jmp    800c29 <memcmp+0x3e>
		if (*s1 != *s2)
  800bff:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800c02:	8a 10                	mov    (%eax),%dl
  800c04:	8b 45 f8             	mov    -0x8(%ebp),%eax
  800c07:	8a 00                	mov    (%eax),%al
  800c09:	38 c2                	cmp    %al,%dl
  800c0b:	74 16                	je     800c23 <memcmp+0x38>
			return (int) *s1 - (int) *s2;
  800c0d:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800c10:	8a 00                	mov    (%eax),%al
  800c12:	0f b6 d0             	movzbl %al,%edx
  800c15:	8b 45 f8             	mov    -0x8(%ebp),%eax
  800c18:	8a 00                	mov    (%eax),%al
  800c1a:	0f b6 c0             	movzbl %al,%eax
  800c1d:	29 c2                	sub    %eax,%edx
  800c1f:	89 d0                	mov    %edx,%eax
  800c21:	eb 18                	jmp    800c3b <memcmp+0x50>
		s1++, s2++;
  800c23:	ff 45 fc             	incl   -0x4(%ebp)
  800c26:	ff 45 f8             	incl   -0x8(%ebp)
memcmp(const void *v1, const void *v2, uint32 n)
{
	const uint8 *s1 = (const uint8 *) v1;
	const uint8 *s2 = (const uint8 *) v2;

	while (n-- > 0) {
  800c29:	8b 45 10             	mov    0x10(%ebp),%eax
  800c2c:	8d 50 ff             	lea    -0x1(%eax),%edx
  800c2f:	89 55 10             	mov    %edx,0x10(%ebp)
  800c32:	85 c0                	test   %eax,%eax
  800c34:	75 c9                	jne    800bff <memcmp+0x14>
		if (*s1 != *s2)
			return (int) *s1 - (int) *s2;
		s1++, s2++;
	}

	return 0;
  800c36:	b8 00 00 00 00       	mov    $0x0,%eax
}
  800c3b:	c9                   	leave  
  800c3c:	c3                   	ret    

00800c3d <memfind>:

void *
memfind(const void *s, int c, uint32 n)
{
  800c3d:	55                   	push   %ebp
  800c3e:	89 e5                	mov    %esp,%ebp
  800c40:	83 ec 10             	sub    $0x10,%esp
	const void *ends = (const char *) s + n;
  800c43:	8b 55 08             	mov    0x8(%ebp),%edx
  800c46:	8b 45 10             	mov    0x10(%ebp),%eax
  800c49:	01 d0                	add    %edx,%eax
  800c4b:	89 45 fc             	mov    %eax,-0x4(%ebp)
	for (; s < ends; s++)
  800c4e:	eb 15                	jmp    800c65 <memfind+0x28>
		if (*(const unsigned char *) s == (unsigned char) c)
  800c50:	8b 45 08             	mov    0x8(%ebp),%eax
  800c53:	8a 00                	mov    (%eax),%al
  800c55:	0f b6 d0             	movzbl %al,%edx
  800c58:	8b 45 0c             	mov    0xc(%ebp),%eax
  800c5b:	0f b6 c0             	movzbl %al,%eax
  800c5e:	39 c2                	cmp    %eax,%edx
  800c60:	74 0d                	je     800c6f <memfind+0x32>

void *
memfind(const void *s, int c, uint32 n)
{
	const void *ends = (const char *) s + n;
	for (; s < ends; s++)
  800c62:	ff 45 08             	incl   0x8(%ebp)
  800c65:	8b 45 08             	mov    0x8(%ebp),%eax
  800c68:	3b 45 fc             	cmp    -0x4(%ebp),%eax
  800c6b:	72 e3                	jb     800c50 <memfind+0x13>
  800c6d:	eb 01                	jmp    800c70 <memfind+0x33>
		if (*(const unsigned char *) s == (unsigned char) c)
			break;
  800c6f:	90                   	nop
	return (void *) s;
  800c70:	8b 45 08             	mov    0x8(%ebp),%eax
}
  800c73:	c9                   	leave  
  800c74:	c3                   	ret    

00800c75 <strtol>:

long
strtol(const char *s, char **endptr, int base)
{
  800c75:	55                   	push   %ebp
  800c76:	89 e5                	mov    %esp,%ebp
  800c78:	83 ec 10             	sub    $0x10,%esp
	int neg = 0;
  800c7b:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	long val = 0;
  800c82:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)

	// gobble initial whitespace
	while (*s == ' ' || *s == '\t')
  800c89:	eb 03                	jmp    800c8e <strtol+0x19>
		s++;
  800c8b:	ff 45 08             	incl   0x8(%ebp)
{
	int neg = 0;
	long val = 0;

	// gobble initial whitespace
	while (*s == ' ' || *s == '\t')
  800c8e:	8b 45 08             	mov    0x8(%ebp),%eax
  800c91:	8a 00                	mov    (%eax),%al
  800c93:	3c 20                	cmp    $0x20,%al
  800c95:	74 f4                	je     800c8b <strtol+0x16>
  800c97:	8b 45 08             	mov    0x8(%ebp),%eax
  800c9a:	8a 00                	mov    (%eax),%al
  800c9c:	3c 09                	cmp    $0x9,%al
  800c9e:	74 eb                	je     800c8b <strtol+0x16>
		s++;

	// plus/minus sign
	if (*s == '+')
  800ca0:	8b 45 08             	mov    0x8(%ebp),%eax
  800ca3:	8a 00                	mov    (%eax),%al
  800ca5:	3c 2b                	cmp    $0x2b,%al
  800ca7:	75 05                	jne    800cae <strtol+0x39>
		s++;
  800ca9:	ff 45 08             	incl   0x8(%ebp)
  800cac:	eb 13                	jmp    800cc1 <strtol+0x4c>
	else if (*s == '-')
  800cae:	8b 45 08             	mov    0x8(%ebp),%eax
  800cb1:	8a 00                	mov    (%eax),%al
  800cb3:	3c 2d                	cmp    $0x2d,%al
  800cb5:	75 0a                	jne    800cc1 <strtol+0x4c>
		s++, neg = 1;
  800cb7:	ff 45 08             	incl   0x8(%ebp)
  800cba:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)

	// hex or octal base prefix
	if ((base == 0 || base == 16) && (s[0] == '0' && s[1] == 'x'))
  800cc1:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800cc5:	74 06                	je     800ccd <strtol+0x58>
  800cc7:	83 7d 10 10          	cmpl   $0x10,0x10(%ebp)
  800ccb:	75 20                	jne    800ced <strtol+0x78>
  800ccd:	8b 45 08             	mov    0x8(%ebp),%eax
  800cd0:	8a 00                	mov    (%eax),%al
  800cd2:	3c 30                	cmp    $0x30,%al
  800cd4:	75 17                	jne    800ced <strtol+0x78>
  800cd6:	8b 45 08             	mov    0x8(%ebp),%eax
  800cd9:	40                   	inc    %eax
  800cda:	8a 00                	mov    (%eax),%al
  800cdc:	3c 78                	cmp    $0x78,%al
  800cde:	75 0d                	jne    800ced <strtol+0x78>
		s += 2, base = 16;
  800ce0:	83 45 08 02          	addl   $0x2,0x8(%ebp)
  800ce4:	c7 45 10 10 00 00 00 	movl   $0x10,0x10(%ebp)
  800ceb:	eb 28                	jmp    800d15 <strtol+0xa0>
	else if (base == 0 && s[0] == '0')
  800ced:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800cf1:	75 15                	jne    800d08 <strtol+0x93>
  800cf3:	8b 45 08             	mov    0x8(%ebp),%eax
  800cf6:	8a 00                	mov    (%eax),%al
  800cf8:	3c 30                	cmp    $0x30,%al
  800cfa:	75 0c                	jne    800d08 <strtol+0x93>
		s++, base = 8;
  800cfc:	ff 45 08             	incl   0x8(%ebp)
  800cff:	c7 45 10 08 00 00 00 	movl   $0x8,0x10(%ebp)
  800d06:	eb 0d                	jmp    800d15 <strtol+0xa0>
	else if (base == 0)
  800d08:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800d0c:	75 07                	jne    800d15 <strtol+0xa0>
		base = 10;
  800d0e:	c7 45 10 0a 00 00 00 	movl   $0xa,0x10(%ebp)

	// digits
	while (1) {
		int dig;

		if (*s >= '0' && *s <= '9')
  800d15:	8b 45 08             	mov    0x8(%ebp),%eax
  800d18:	8a 00                	mov    (%eax),%al
  800d1a:	3c 2f                	cmp    $0x2f,%al
  800d1c:	7e 19                	jle    800d37 <strtol+0xc2>
  800d1e:	8b 45 08             	mov    0x8(%ebp),%eax
  800d21:	8a 00                	mov    (%eax),%al
  800d23:	3c 39                	cmp    $0x39,%al
  800d25:	7f 10                	jg     800d37 <strtol+0xc2>
			dig = *s - '0';
  800d27:	8b 45 08             	mov    0x8(%ebp),%eax
  800d2a:	8a 00                	mov    (%eax),%al
  800d2c:	0f be c0             	movsbl %al,%eax
  800d2f:	83 e8 30             	sub    $0x30,%eax
  800d32:	89 45 f4             	mov    %eax,-0xc(%ebp)
  800d35:	eb 42                	jmp    800d79 <strtol+0x104>
		else if (*s >= 'a' && *s <= 'z')
  800d37:	8b 45 08             	mov    0x8(%ebp),%eax
  800d3a:	8a 00                	mov    (%eax),%al
  800d3c:	3c 60                	cmp    $0x60,%al
  800d3e:	7e 19                	jle    800d59 <strtol+0xe4>
  800d40:	8b 45 08             	mov    0x8(%ebp),%eax
  800d43:	8a 00                	mov    (%eax),%al
  800d45:	3c 7a                	cmp    $0x7a,%al
  800d47:	7f 10                	jg     800d59 <strtol+0xe4>
			dig = *s - 'a' + 10;
  800d49:	8b 45 08             	mov    0x8(%ebp),%eax
  800d4c:	8a 00                	mov    (%eax),%al
  800d4e:	0f be c0             	movsbl %al,%eax
  800d51:	83 e8 57             	sub    $0x57,%eax
  800d54:	89 45 f4             	mov    %eax,-0xc(%ebp)
  800d57:	eb 20                	jmp    800d79 <strtol+0x104>
		else if (*s >= 'A' && *s <= 'Z')
  800d59:	8b 45 08             	mov    0x8(%ebp),%eax
  800d5c:	8a 00                	mov    (%eax),%al
  800d5e:	3c 40                	cmp    $0x40,%al
  800d60:	7e 39                	jle    800d9b <strtol+0x126>
  800d62:	8b 45 08             	mov    0x8(%ebp),%eax
  800d65:	8a 00                	mov    (%eax),%al
  800d67:	3c 5a                	cmp    $0x5a,%al
  800d69:	7f 30                	jg     800d9b <strtol+0x126>
			dig = *s - 'A' + 10;
  800d6b:	8b 45 08             	mov    0x8(%ebp),%eax
  800d6e:	8a 00                	mov    (%eax),%al
  800d70:	0f be c0             	movsbl %al,%eax
  800d73:	83 e8 37             	sub    $0x37,%eax
  800d76:	89 45 f4             	mov    %eax,-0xc(%ebp)
		else
			break;
		if (dig >= base)
  800d79:	8b 45 f4             	mov    -0xc(%ebp),%eax
  800d7c:	3b 45 10             	cmp    0x10(%ebp),%eax
  800d7f:	7d 19                	jge    800d9a <strtol+0x125>
			break;
		s++, val = (val * base) + dig;
  800d81:	ff 45 08             	incl   0x8(%ebp)
  800d84:	8b 45 f8             	mov    -0x8(%ebp),%eax
  800d87:	0f af 45 10          	imul   0x10(%ebp),%eax
  800d8b:	89 c2                	mov    %eax,%edx
  800d8d:	8b 45 f4             	mov    -0xc(%ebp),%eax
  800d90:	01 d0                	add    %edx,%eax
  800d92:	89 45 f8             	mov    %eax,-0x8(%ebp)
		// we don't properly detect overflow!
	}
  800d95:	e9 7b ff ff ff       	jmp    800d15 <strtol+0xa0>
		else if (*s >= 'A' && *s <= 'Z')
			dig = *s - 'A' + 10;
		else
			break;
		if (dig >= base)
			break;
  800d9a:	90                   	nop
		s++, val = (val * base) + dig;
		// we don't properly detect overflow!
	}

	if (endptr)
  800d9b:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800d9f:	74 08                	je     800da9 <strtol+0x134>
		*endptr = (char *) s;
  800da1:	8b 45 0c             	mov    0xc(%ebp),%eax
  800da4:	8b 55 08             	mov    0x8(%ebp),%edx
  800da7:	89 10                	mov    %edx,(%eax)
	return (neg ? -val : val);
  800da9:	83 7d fc 00          	cmpl   $0x0,-0x4(%ebp)
  800dad:	74 07                	je     800db6 <strtol+0x141>
  800daf:	8b 45 f8             	mov    -0x8(%ebp),%eax
  800db2:	f7 d8                	neg    %eax
  800db4:	eb 03                	jmp    800db9 <strtol+0x144>
  800db6:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  800db9:	c9                   	leave  
  800dba:	c3                   	ret    

00800dbb <ltostr>:

void
ltostr(long value, char *str)
{
  800dbb:	55                   	push   %ebp
  800dbc:	89 e5                	mov    %esp,%ebp
  800dbe:	83 ec 20             	sub    $0x20,%esp
	int neg = 0;
  800dc1:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	int s = 0 ;
  800dc8:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)

	// plus/minus sign
	if (value < 0)
  800dcf:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  800dd3:	79 13                	jns    800de8 <ltostr+0x2d>
	{
		neg = 1;
  800dd5:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)
		str[0] = '-';
  800ddc:	8b 45 0c             	mov    0xc(%ebp),%eax
  800ddf:	c6 00 2d             	movb   $0x2d,(%eax)
		value = value * -1 ;
  800de2:	f7 5d 08             	negl   0x8(%ebp)
		s++ ;
  800de5:	ff 45 f8             	incl   -0x8(%ebp)
	}
	do
	{
		int mod = value % 10 ;
  800de8:	8b 45 08             	mov    0x8(%ebp),%eax
  800deb:	b9 0a 00 00 00       	mov    $0xa,%ecx
  800df0:	99                   	cltd   
  800df1:	f7 f9                	idiv   %ecx
  800df3:	89 55 ec             	mov    %edx,-0x14(%ebp)
		str[s++] = mod + '0' ;
  800df6:	8b 45 f8             	mov    -0x8(%ebp),%eax
  800df9:	8d 50 01             	lea    0x1(%eax),%edx
  800dfc:	89 55 f8             	mov    %edx,-0x8(%ebp)
  800dff:	89 c2                	mov    %eax,%edx
  800e01:	8b 45 0c             	mov    0xc(%ebp),%eax
  800e04:	01 d0                	add    %edx,%eax
  800e06:	8b 55 ec             	mov    -0x14(%ebp),%edx
  800e09:	83 c2 30             	add    $0x30,%edx
  800e0c:	88 10                	mov    %dl,(%eax)
		value = value / 10 ;
  800e0e:	8b 4d 08             	mov    0x8(%ebp),%ecx
  800e11:	b8 67 66 66 66       	mov    $0x66666667,%eax
  800e16:	f7 e9                	imul   %ecx
  800e18:	c1 fa 02             	sar    $0x2,%edx
  800e1b:	89 c8                	mov    %ecx,%eax
  800e1d:	c1 f8 1f             	sar    $0x1f,%eax
  800e20:	29 c2                	sub    %eax,%edx
  800e22:	89 d0                	mov    %edx,%eax
  800e24:	89 45 08             	mov    %eax,0x8(%ebp)
	/*2023 FIX el7 :)*/
	//} while (value % 10 != 0);
	} while (value != 0);
  800e27:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  800e2b:	75 bb                	jne    800de8 <ltostr+0x2d>

	//reverse the string
	int start = 0 ;
  800e2d:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	int end = s-1 ;
  800e34:	8b 45 f8             	mov    -0x8(%ebp),%eax
  800e37:	48                   	dec    %eax
  800e38:	89 45 f0             	mov    %eax,-0x10(%ebp)
	if (neg)
  800e3b:	83 7d fc 00          	cmpl   $0x0,-0x4(%ebp)
  800e3f:	74 3d                	je     800e7e <ltostr+0xc3>
		start = 1 ;
  800e41:	c7 45 f4 01 00 00 00 	movl   $0x1,-0xc(%ebp)
	while(start<end)
  800e48:	eb 34                	jmp    800e7e <ltostr+0xc3>
	{
		char tmp = str[start] ;
  800e4a:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800e4d:	8b 45 0c             	mov    0xc(%ebp),%eax
  800e50:	01 d0                	add    %edx,%eax
  800e52:	8a 00                	mov    (%eax),%al
  800e54:	88 45 eb             	mov    %al,-0x15(%ebp)
		str[start] = str[end] ;
  800e57:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800e5a:	8b 45 0c             	mov    0xc(%ebp),%eax
  800e5d:	01 c2                	add    %eax,%edx
  800e5f:	8b 4d f0             	mov    -0x10(%ebp),%ecx
  800e62:	8b 45 0c             	mov    0xc(%ebp),%eax
  800e65:	01 c8                	add    %ecx,%eax
  800e67:	8a 00                	mov    (%eax),%al
  800e69:	88 02                	mov    %al,(%edx)
		str[end] = tmp;
  800e6b:	8b 55 f0             	mov    -0x10(%ebp),%edx
  800e6e:	8b 45 0c             	mov    0xc(%ebp),%eax
  800e71:	01 c2                	add    %eax,%edx
  800e73:	8a 45 eb             	mov    -0x15(%ebp),%al
  800e76:	88 02                	mov    %al,(%edx)
		start++ ;
  800e78:	ff 45 f4             	incl   -0xc(%ebp)
		end-- ;
  800e7b:	ff 4d f0             	decl   -0x10(%ebp)
	//reverse the string
	int start = 0 ;
	int end = s-1 ;
	if (neg)
		start = 1 ;
	while(start<end)
  800e7e:	8b 45 f4             	mov    -0xc(%ebp),%eax
  800e81:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  800e84:	7c c4                	jl     800e4a <ltostr+0x8f>
		str[end] = tmp;
		start++ ;
		end-- ;
	}

	str[s] = 0 ;
  800e86:	8b 55 f8             	mov    -0x8(%ebp),%edx
  800e89:	8b 45 0c             	mov    0xc(%ebp),%eax
  800e8c:	01 d0                	add    %edx,%eax
  800e8e:	c6 00 00             	movb   $0x0,(%eax)
	// we don't properly detect overflow!

}
  800e91:	90                   	nop
  800e92:	c9                   	leave  
  800e93:	c3                   	ret    

00800e94 <strcconcat>:

void
strcconcat(const char *str1, const char *str2, char *final)
{
  800e94:	55                   	push   %ebp
  800e95:	89 e5                	mov    %esp,%ebp
  800e97:	83 ec 10             	sub    $0x10,%esp
	int len1 = strlen(str1);
  800e9a:	ff 75 08             	pushl  0x8(%ebp)
  800e9d:	e8 73 fa ff ff       	call   800915 <strlen>
  800ea2:	83 c4 04             	add    $0x4,%esp
  800ea5:	89 45 f4             	mov    %eax,-0xc(%ebp)
	int len2 = strlen(str2);
  800ea8:	ff 75 0c             	pushl  0xc(%ebp)
  800eab:	e8 65 fa ff ff       	call   800915 <strlen>
  800eb0:	83 c4 04             	add    $0x4,%esp
  800eb3:	89 45 f0             	mov    %eax,-0x10(%ebp)
	int s = 0 ;
  800eb6:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	for (s=0 ; s < len1 ; s++)
  800ebd:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  800ec4:	eb 17                	jmp    800edd <strcconcat+0x49>
		final[s] = str1[s] ;
  800ec6:	8b 55 fc             	mov    -0x4(%ebp),%edx
  800ec9:	8b 45 10             	mov    0x10(%ebp),%eax
  800ecc:	01 c2                	add    %eax,%edx
  800ece:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  800ed1:	8b 45 08             	mov    0x8(%ebp),%eax
  800ed4:	01 c8                	add    %ecx,%eax
  800ed6:	8a 00                	mov    (%eax),%al
  800ed8:	88 02                	mov    %al,(%edx)
strcconcat(const char *str1, const char *str2, char *final)
{
	int len1 = strlen(str1);
	int len2 = strlen(str2);
	int s = 0 ;
	for (s=0 ; s < len1 ; s++)
  800eda:	ff 45 fc             	incl   -0x4(%ebp)
  800edd:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800ee0:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  800ee3:	7c e1                	jl     800ec6 <strcconcat+0x32>
		final[s] = str1[s] ;

	int i = 0 ;
  800ee5:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
	for (i=0 ; i < len2 ; i++)
  800eec:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
  800ef3:	eb 1f                	jmp    800f14 <strcconcat+0x80>
		final[s++] = str2[i] ;
  800ef5:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800ef8:	8d 50 01             	lea    0x1(%eax),%edx
  800efb:	89 55 fc             	mov    %edx,-0x4(%ebp)
  800efe:	89 c2                	mov    %eax,%edx
  800f00:	8b 45 10             	mov    0x10(%ebp),%eax
  800f03:	01 c2                	add    %eax,%edx
  800f05:	8b 4d f8             	mov    -0x8(%ebp),%ecx
  800f08:	8b 45 0c             	mov    0xc(%ebp),%eax
  800f0b:	01 c8                	add    %ecx,%eax
  800f0d:	8a 00                	mov    (%eax),%al
  800f0f:	88 02                	mov    %al,(%edx)
	int s = 0 ;
	for (s=0 ; s < len1 ; s++)
		final[s] = str1[s] ;

	int i = 0 ;
	for (i=0 ; i < len2 ; i++)
  800f11:	ff 45 f8             	incl   -0x8(%ebp)
  800f14:	8b 45 f8             	mov    -0x8(%ebp),%eax
  800f17:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  800f1a:	7c d9                	jl     800ef5 <strcconcat+0x61>
		final[s++] = str2[i] ;

	final[s] = 0;
  800f1c:	8b 55 fc             	mov    -0x4(%ebp),%edx
  800f1f:	8b 45 10             	mov    0x10(%ebp),%eax
  800f22:	01 d0                	add    %edx,%eax
  800f24:	c6 00 00             	movb   $0x0,(%eax)
}
  800f27:	90                   	nop
  800f28:	c9                   	leave  
  800f29:	c3                   	ret    

00800f2a <strsplit>:
int strsplit(char *string, char *SPLIT_CHARS, char **argv, int * argc)
{
  800f2a:	55                   	push   %ebp
  800f2b:	89 e5                	mov    %esp,%ebp
	// Parse the command string into splitchars-separated arguments
	*argc = 0;
  800f2d:	8b 45 14             	mov    0x14(%ebp),%eax
  800f30:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	(argv)[*argc] = 0;
  800f36:	8b 45 14             	mov    0x14(%ebp),%eax
  800f39:	8b 00                	mov    (%eax),%eax
  800f3b:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  800f42:	8b 45 10             	mov    0x10(%ebp),%eax
  800f45:	01 d0                	add    %edx,%eax
  800f47:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	while (1)
	{
		// trim splitchars
		while (*string && strchr(SPLIT_CHARS, *string))
  800f4d:	eb 0c                	jmp    800f5b <strsplit+0x31>
			*string++ = 0;
  800f4f:	8b 45 08             	mov    0x8(%ebp),%eax
  800f52:	8d 50 01             	lea    0x1(%eax),%edx
  800f55:	89 55 08             	mov    %edx,0x8(%ebp)
  800f58:	c6 00 00             	movb   $0x0,(%eax)
	*argc = 0;
	(argv)[*argc] = 0;
	while (1)
	{
		// trim splitchars
		while (*string && strchr(SPLIT_CHARS, *string))
  800f5b:	8b 45 08             	mov    0x8(%ebp),%eax
  800f5e:	8a 00                	mov    (%eax),%al
  800f60:	84 c0                	test   %al,%al
  800f62:	74 18                	je     800f7c <strsplit+0x52>
  800f64:	8b 45 08             	mov    0x8(%ebp),%eax
  800f67:	8a 00                	mov    (%eax),%al
  800f69:	0f be c0             	movsbl %al,%eax
  800f6c:	50                   	push   %eax
  800f6d:	ff 75 0c             	pushl  0xc(%ebp)
  800f70:	e8 32 fb ff ff       	call   800aa7 <strchr>
  800f75:	83 c4 08             	add    $0x8,%esp
  800f78:	85 c0                	test   %eax,%eax
  800f7a:	75 d3                	jne    800f4f <strsplit+0x25>
			*string++ = 0;

		//if the command string is finished, then break the loop
		if (*string == 0)
  800f7c:	8b 45 08             	mov    0x8(%ebp),%eax
  800f7f:	8a 00                	mov    (%eax),%al
  800f81:	84 c0                	test   %al,%al
  800f83:	74 5a                	je     800fdf <strsplit+0xb5>
			break;

		//check current number of arguments
		if (*argc == MAX_ARGUMENTS-1)
  800f85:	8b 45 14             	mov    0x14(%ebp),%eax
  800f88:	8b 00                	mov    (%eax),%eax
  800f8a:	83 f8 0f             	cmp    $0xf,%eax
  800f8d:	75 07                	jne    800f96 <strsplit+0x6c>
		{
			return 0;
  800f8f:	b8 00 00 00 00       	mov    $0x0,%eax
  800f94:	eb 66                	jmp    800ffc <strsplit+0xd2>
		}

		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
  800f96:	8b 45 14             	mov    0x14(%ebp),%eax
  800f99:	8b 00                	mov    (%eax),%eax
  800f9b:	8d 48 01             	lea    0x1(%eax),%ecx
  800f9e:	8b 55 14             	mov    0x14(%ebp),%edx
  800fa1:	89 0a                	mov    %ecx,(%edx)
  800fa3:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  800faa:	8b 45 10             	mov    0x10(%ebp),%eax
  800fad:	01 c2                	add    %eax,%edx
  800faf:	8b 45 08             	mov    0x8(%ebp),%eax
  800fb2:	89 02                	mov    %eax,(%edx)
		while (*string && !strchr(SPLIT_CHARS, *string))
  800fb4:	eb 03                	jmp    800fb9 <strsplit+0x8f>
			string++;
  800fb6:	ff 45 08             	incl   0x8(%ebp)
			return 0;
		}

		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
		while (*string && !strchr(SPLIT_CHARS, *string))
  800fb9:	8b 45 08             	mov    0x8(%ebp),%eax
  800fbc:	8a 00                	mov    (%eax),%al
  800fbe:	84 c0                	test   %al,%al
  800fc0:	74 8b                	je     800f4d <strsplit+0x23>
  800fc2:	8b 45 08             	mov    0x8(%ebp),%eax
  800fc5:	8a 00                	mov    (%eax),%al
  800fc7:	0f be c0             	movsbl %al,%eax
  800fca:	50                   	push   %eax
  800fcb:	ff 75 0c             	pushl  0xc(%ebp)
  800fce:	e8 d4 fa ff ff       	call   800aa7 <strchr>
  800fd3:	83 c4 08             	add    $0x8,%esp
  800fd6:	85 c0                	test   %eax,%eax
  800fd8:	74 dc                	je     800fb6 <strsplit+0x8c>
			string++;
	}
  800fda:	e9 6e ff ff ff       	jmp    800f4d <strsplit+0x23>
		while (*string && strchr(SPLIT_CHARS, *string))
			*string++ = 0;

		//if the command string is finished, then break the loop
		if (*string == 0)
			break;
  800fdf:	90                   	nop
		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
		while (*string && !strchr(SPLIT_CHARS, *string))
			string++;
	}
	(argv)[*argc] = 0;
  800fe0:	8b 45 14             	mov    0x14(%ebp),%eax
  800fe3:	8b 00                	mov    (%eax),%eax
  800fe5:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  800fec:	8b 45 10             	mov    0x10(%ebp),%eax
  800fef:	01 d0                	add    %edx,%eax
  800ff1:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	return 1 ;
  800ff7:	b8 01 00 00 00       	mov    $0x1,%eax
}
  800ffc:	c9                   	leave  
  800ffd:	c3                   	ret    

00800ffe <str2lower>:


char* str2lower(char *dst, const char *src)
{
  800ffe:	55                   	push   %ebp
  800fff:	89 e5                	mov    %esp,%ebp
  801001:	83 ec 08             	sub    $0x8,%esp
	//[PROJECT]
	panic("str2lower is not implemented yet!");
  801004:	83 ec 04             	sub    $0x4,%esp
  801007:	68 28 1f 80 00       	push   $0x801f28
  80100c:	68 3f 01 00 00       	push   $0x13f
  801011:	68 4a 1f 80 00       	push   $0x801f4a
  801016:	e8 29 06 00 00       	call   801644 <_panic>

0080101b <syscall>:
#include <inc/syscall.h>
#include <inc/lib.h>

static inline uint32
syscall(int num, uint32 a1, uint32 a2, uint32 a3, uint32 a4, uint32 a5)
{
  80101b:	55                   	push   %ebp
  80101c:	89 e5                	mov    %esp,%ebp
  80101e:	57                   	push   %edi
  80101f:	56                   	push   %esi
  801020:	53                   	push   %ebx
  801021:	83 ec 10             	sub    $0x10,%esp
	//
	// The last clause tells the assembler that this can
	// potentially change the condition codes and arbitrary
	// memory locations.

	asm volatile("int %1\n"
  801024:	8b 45 08             	mov    0x8(%ebp),%eax
  801027:	8b 55 0c             	mov    0xc(%ebp),%edx
  80102a:	8b 4d 10             	mov    0x10(%ebp),%ecx
  80102d:	8b 5d 14             	mov    0x14(%ebp),%ebx
  801030:	8b 7d 18             	mov    0x18(%ebp),%edi
  801033:	8b 75 1c             	mov    0x1c(%ebp),%esi
  801036:	cd 30                	int    $0x30
  801038:	89 45 f0             	mov    %eax,-0x10(%ebp)
		  "b" (a3),
		  "D" (a4),
		  "S" (a5)
		: "cc", "memory");

	return ret;
  80103b:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  80103e:	83 c4 10             	add    $0x10,%esp
  801041:	5b                   	pop    %ebx
  801042:	5e                   	pop    %esi
  801043:	5f                   	pop    %edi
  801044:	5d                   	pop    %ebp
  801045:	c3                   	ret    

00801046 <sys_cputs>:

void
sys_cputs(const char *s, uint32 len, uint8 printProgName)
{
  801046:	55                   	push   %ebp
  801047:	89 e5                	mov    %esp,%ebp
  801049:	83 ec 04             	sub    $0x4,%esp
  80104c:	8b 45 10             	mov    0x10(%ebp),%eax
  80104f:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputs, (uint32) s, len, (uint32)printProgName, 0, 0);
  801052:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  801056:	8b 45 08             	mov    0x8(%ebp),%eax
  801059:	6a 00                	push   $0x0
  80105b:	6a 00                	push   $0x0
  80105d:	52                   	push   %edx
  80105e:	ff 75 0c             	pushl  0xc(%ebp)
  801061:	50                   	push   %eax
  801062:	6a 00                	push   $0x0
  801064:	e8 b2 ff ff ff       	call   80101b <syscall>
  801069:	83 c4 18             	add    $0x18,%esp
}
  80106c:	90                   	nop
  80106d:	c9                   	leave  
  80106e:	c3                   	ret    

0080106f <sys_cgetc>:

int
sys_cgetc(void)
{
  80106f:	55                   	push   %ebp
  801070:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_cgetc, 0, 0, 0, 0, 0);
  801072:	6a 00                	push   $0x0
  801074:	6a 00                	push   $0x0
  801076:	6a 00                	push   $0x0
  801078:	6a 00                	push   $0x0
  80107a:	6a 00                	push   $0x0
  80107c:	6a 02                	push   $0x2
  80107e:	e8 98 ff ff ff       	call   80101b <syscall>
  801083:	83 c4 18             	add    $0x18,%esp
}
  801086:	c9                   	leave  
  801087:	c3                   	ret    

00801088 <sys_lock_cons>:

void sys_lock_cons(void)
{
  801088:	55                   	push   %ebp
  801089:	89 e5                	mov    %esp,%ebp
	syscall(SYS_lock_cons, 0, 0, 0, 0, 0);
  80108b:	6a 00                	push   $0x0
  80108d:	6a 00                	push   $0x0
  80108f:	6a 00                	push   $0x0
  801091:	6a 00                	push   $0x0
  801093:	6a 00                	push   $0x0
  801095:	6a 03                	push   $0x3
  801097:	e8 7f ff ff ff       	call   80101b <syscall>
  80109c:	83 c4 18             	add    $0x18,%esp
}
  80109f:	90                   	nop
  8010a0:	c9                   	leave  
  8010a1:	c3                   	ret    

008010a2 <sys_unlock_cons>:
void sys_unlock_cons(void)
{
  8010a2:	55                   	push   %ebp
  8010a3:	89 e5                	mov    %esp,%ebp
	syscall(SYS_unlock_cons, 0, 0, 0, 0, 0);
  8010a5:	6a 00                	push   $0x0
  8010a7:	6a 00                	push   $0x0
  8010a9:	6a 00                	push   $0x0
  8010ab:	6a 00                	push   $0x0
  8010ad:	6a 00                	push   $0x0
  8010af:	6a 04                	push   $0x4
  8010b1:	e8 65 ff ff ff       	call   80101b <syscall>
  8010b6:	83 c4 18             	add    $0x18,%esp
}
  8010b9:	90                   	nop
  8010ba:	c9                   	leave  
  8010bb:	c3                   	ret    

008010bc <__sys_allocate_page>:

int __sys_allocate_page(void *va, int perm)
{
  8010bc:	55                   	push   %ebp
  8010bd:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_allocate_page, (uint32) va, perm, 0 , 0, 0);
  8010bf:	8b 55 0c             	mov    0xc(%ebp),%edx
  8010c2:	8b 45 08             	mov    0x8(%ebp),%eax
  8010c5:	6a 00                	push   $0x0
  8010c7:	6a 00                	push   $0x0
  8010c9:	6a 00                	push   $0x0
  8010cb:	52                   	push   %edx
  8010cc:	50                   	push   %eax
  8010cd:	6a 08                	push   $0x8
  8010cf:	e8 47 ff ff ff       	call   80101b <syscall>
  8010d4:	83 c4 18             	add    $0x18,%esp
}
  8010d7:	c9                   	leave  
  8010d8:	c3                   	ret    

008010d9 <__sys_map_frame>:

int __sys_map_frame(int32 srcenv, void *srcva, int32 dstenv, void *dstva, int perm)
{
  8010d9:	55                   	push   %ebp
  8010da:	89 e5                	mov    %esp,%ebp
  8010dc:	56                   	push   %esi
  8010dd:	53                   	push   %ebx
	return syscall(SYS_map_frame, srcenv, (uint32) srcva, dstenv, (uint32) dstva, perm);
  8010de:	8b 75 18             	mov    0x18(%ebp),%esi
  8010e1:	8b 5d 14             	mov    0x14(%ebp),%ebx
  8010e4:	8b 4d 10             	mov    0x10(%ebp),%ecx
  8010e7:	8b 55 0c             	mov    0xc(%ebp),%edx
  8010ea:	8b 45 08             	mov    0x8(%ebp),%eax
  8010ed:	56                   	push   %esi
  8010ee:	53                   	push   %ebx
  8010ef:	51                   	push   %ecx
  8010f0:	52                   	push   %edx
  8010f1:	50                   	push   %eax
  8010f2:	6a 09                	push   $0x9
  8010f4:	e8 22 ff ff ff       	call   80101b <syscall>
  8010f9:	83 c4 18             	add    $0x18,%esp
}
  8010fc:	8d 65 f8             	lea    -0x8(%ebp),%esp
  8010ff:	5b                   	pop    %ebx
  801100:	5e                   	pop    %esi
  801101:	5d                   	pop    %ebp
  801102:	c3                   	ret    

00801103 <__sys_unmap_frame>:

int __sys_unmap_frame(int32 envid, void *va)
{
  801103:	55                   	push   %ebp
  801104:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_unmap_frame, envid, (uint32) va, 0, 0, 0);
  801106:	8b 55 0c             	mov    0xc(%ebp),%edx
  801109:	8b 45 08             	mov    0x8(%ebp),%eax
  80110c:	6a 00                	push   $0x0
  80110e:	6a 00                	push   $0x0
  801110:	6a 00                	push   $0x0
  801112:	52                   	push   %edx
  801113:	50                   	push   %eax
  801114:	6a 0a                	push   $0xa
  801116:	e8 00 ff ff ff       	call   80101b <syscall>
  80111b:	83 c4 18             	add    $0x18,%esp
}
  80111e:	c9                   	leave  
  80111f:	c3                   	ret    

00801120 <sys_calculate_required_frames>:

uint32 sys_calculate_required_frames(uint32 start_virtual_address, uint32 size)
{
  801120:	55                   	push   %ebp
  801121:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_req_frames, start_virtual_address, (uint32) size, 0, 0, 0);
  801123:	6a 00                	push   $0x0
  801125:	6a 00                	push   $0x0
  801127:	6a 00                	push   $0x0
  801129:	ff 75 0c             	pushl  0xc(%ebp)
  80112c:	ff 75 08             	pushl  0x8(%ebp)
  80112f:	6a 0b                	push   $0xb
  801131:	e8 e5 fe ff ff       	call   80101b <syscall>
  801136:	83 c4 18             	add    $0x18,%esp
}
  801139:	c9                   	leave  
  80113a:	c3                   	ret    

0080113b <sys_calculate_free_frames>:

uint32 sys_calculate_free_frames()
{
  80113b:	55                   	push   %ebp
  80113c:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_free_frames, 0, 0, 0, 0, 0);
  80113e:	6a 00                	push   $0x0
  801140:	6a 00                	push   $0x0
  801142:	6a 00                	push   $0x0
  801144:	6a 00                	push   $0x0
  801146:	6a 00                	push   $0x0
  801148:	6a 0c                	push   $0xc
  80114a:	e8 cc fe ff ff       	call   80101b <syscall>
  80114f:	83 c4 18             	add    $0x18,%esp
}
  801152:	c9                   	leave  
  801153:	c3                   	ret    

00801154 <sys_calculate_modified_frames>:
uint32 sys_calculate_modified_frames()
{
  801154:	55                   	push   %ebp
  801155:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_modified_frames, 0, 0, 0, 0, 0);
  801157:	6a 00                	push   $0x0
  801159:	6a 00                	push   $0x0
  80115b:	6a 00                	push   $0x0
  80115d:	6a 00                	push   $0x0
  80115f:	6a 00                	push   $0x0
  801161:	6a 0d                	push   $0xd
  801163:	e8 b3 fe ff ff       	call   80101b <syscall>
  801168:	83 c4 18             	add    $0x18,%esp
}
  80116b:	c9                   	leave  
  80116c:	c3                   	ret    

0080116d <sys_calculate_notmod_frames>:

uint32 sys_calculate_notmod_frames()
{
  80116d:	55                   	push   %ebp
  80116e:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_notmod_frames, 0, 0, 0, 0, 0);
  801170:	6a 00                	push   $0x0
  801172:	6a 00                	push   $0x0
  801174:	6a 00                	push   $0x0
  801176:	6a 00                	push   $0x0
  801178:	6a 00                	push   $0x0
  80117a:	6a 0e                	push   $0xe
  80117c:	e8 9a fe ff ff       	call   80101b <syscall>
  801181:	83 c4 18             	add    $0x18,%esp
}
  801184:	c9                   	leave  
  801185:	c3                   	ret    

00801186 <sys_pf_calculate_allocated_pages>:

int sys_pf_calculate_allocated_pages()
{
  801186:	55                   	push   %ebp
  801187:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_pf_calc_allocated_pages, 0,0,0,0,0);
  801189:	6a 00                	push   $0x0
  80118b:	6a 00                	push   $0x0
  80118d:	6a 00                	push   $0x0
  80118f:	6a 00                	push   $0x0
  801191:	6a 00                	push   $0x0
  801193:	6a 0f                	push   $0xf
  801195:	e8 81 fe ff ff       	call   80101b <syscall>
  80119a:	83 c4 18             	add    $0x18,%esp
}
  80119d:	c9                   	leave  
  80119e:	c3                   	ret    

0080119f <sys_calculate_pages_tobe_removed_ready_exit>:

int sys_calculate_pages_tobe_removed_ready_exit(uint32 WS_or_MEMORY_flag)
{
  80119f:	55                   	push   %ebp
  8011a0:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calculate_pages_tobe_removed_ready_exit, WS_or_MEMORY_flag,0,0,0,0);
  8011a2:	6a 00                	push   $0x0
  8011a4:	6a 00                	push   $0x0
  8011a6:	6a 00                	push   $0x0
  8011a8:	6a 00                	push   $0x0
  8011aa:	ff 75 08             	pushl  0x8(%ebp)
  8011ad:	6a 10                	push   $0x10
  8011af:	e8 67 fe ff ff       	call   80101b <syscall>
  8011b4:	83 c4 18             	add    $0x18,%esp
}
  8011b7:	c9                   	leave  
  8011b8:	c3                   	ret    

008011b9 <sys_scarce_memory>:

void sys_scarce_memory()
{
  8011b9:	55                   	push   %ebp
  8011ba:	89 e5                	mov    %esp,%ebp
	syscall(SYS_scarce_memory,0,0,0,0,0);
  8011bc:	6a 00                	push   $0x0
  8011be:	6a 00                	push   $0x0
  8011c0:	6a 00                	push   $0x0
  8011c2:	6a 00                	push   $0x0
  8011c4:	6a 00                	push   $0x0
  8011c6:	6a 11                	push   $0x11
  8011c8:	e8 4e fe ff ff       	call   80101b <syscall>
  8011cd:	83 c4 18             	add    $0x18,%esp
}
  8011d0:	90                   	nop
  8011d1:	c9                   	leave  
  8011d2:	c3                   	ret    

008011d3 <sys_cputc>:

void
sys_cputc(const char c)
{
  8011d3:	55                   	push   %ebp
  8011d4:	89 e5                	mov    %esp,%ebp
  8011d6:	83 ec 04             	sub    $0x4,%esp
  8011d9:	8b 45 08             	mov    0x8(%ebp),%eax
  8011dc:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputc, (uint32) c, 0, 0, 0, 0);
  8011df:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  8011e3:	6a 00                	push   $0x0
  8011e5:	6a 00                	push   $0x0
  8011e7:	6a 00                	push   $0x0
  8011e9:	6a 00                	push   $0x0
  8011eb:	50                   	push   %eax
  8011ec:	6a 01                	push   $0x1
  8011ee:	e8 28 fe ff ff       	call   80101b <syscall>
  8011f3:	83 c4 18             	add    $0x18,%esp
}
  8011f6:	90                   	nop
  8011f7:	c9                   	leave  
  8011f8:	c3                   	ret    

008011f9 <sys_clear_ffl>:


//NEW'12: BONUS2 Testing
void
sys_clear_ffl()
{
  8011f9:	55                   	push   %ebp
  8011fa:	89 e5                	mov    %esp,%ebp
	syscall(SYS_clearFFL,0, 0, 0, 0, 0);
  8011fc:	6a 00                	push   $0x0
  8011fe:	6a 00                	push   $0x0
  801200:	6a 00                	push   $0x0
  801202:	6a 00                	push   $0x0
  801204:	6a 00                	push   $0x0
  801206:	6a 14                	push   $0x14
  801208:	e8 0e fe ff ff       	call   80101b <syscall>
  80120d:	83 c4 18             	add    $0x18,%esp
}
  801210:	90                   	nop
  801211:	c9                   	leave  
  801212:	c3                   	ret    

00801213 <sys_createSharedObject>:

int sys_createSharedObject(char* shareName, uint32 size, uint8 isWritable, void* virtual_address)
{
  801213:	55                   	push   %ebp
  801214:	89 e5                	mov    %esp,%ebp
  801216:	83 ec 04             	sub    $0x4,%esp
  801219:	8b 45 10             	mov    0x10(%ebp),%eax
  80121c:	88 45 fc             	mov    %al,-0x4(%ebp)
	return syscall(SYS_create_shared_object,(uint32)shareName, (uint32)size, isWritable, (uint32)virtual_address,  0);
  80121f:	8b 4d 14             	mov    0x14(%ebp),%ecx
  801222:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  801226:	8b 45 08             	mov    0x8(%ebp),%eax
  801229:	6a 00                	push   $0x0
  80122b:	51                   	push   %ecx
  80122c:	52                   	push   %edx
  80122d:	ff 75 0c             	pushl  0xc(%ebp)
  801230:	50                   	push   %eax
  801231:	6a 15                	push   $0x15
  801233:	e8 e3 fd ff ff       	call   80101b <syscall>
  801238:	83 c4 18             	add    $0x18,%esp
}
  80123b:	c9                   	leave  
  80123c:	c3                   	ret    

0080123d <sys_getSizeOfSharedObject>:

//2017:
int sys_getSizeOfSharedObject(int32 ownerID, char* shareName)
{
  80123d:	55                   	push   %ebp
  80123e:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_size_of_shared_object,(uint32) ownerID, (uint32)shareName, 0, 0, 0);
  801240:	8b 55 0c             	mov    0xc(%ebp),%edx
  801243:	8b 45 08             	mov    0x8(%ebp),%eax
  801246:	6a 00                	push   $0x0
  801248:	6a 00                	push   $0x0
  80124a:	6a 00                	push   $0x0
  80124c:	52                   	push   %edx
  80124d:	50                   	push   %eax
  80124e:	6a 16                	push   $0x16
  801250:	e8 c6 fd ff ff       	call   80101b <syscall>
  801255:	83 c4 18             	add    $0x18,%esp
}
  801258:	c9                   	leave  
  801259:	c3                   	ret    

0080125a <sys_getSharedObject>:
//==========

int sys_getSharedObject(int32 ownerID, char* shareName, void* virtual_address)
{
  80125a:	55                   	push   %ebp
  80125b:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_shared_object,(uint32) ownerID, (uint32)shareName, (uint32)virtual_address, 0, 0);
  80125d:	8b 4d 10             	mov    0x10(%ebp),%ecx
  801260:	8b 55 0c             	mov    0xc(%ebp),%edx
  801263:	8b 45 08             	mov    0x8(%ebp),%eax
  801266:	6a 00                	push   $0x0
  801268:	6a 00                	push   $0x0
  80126a:	51                   	push   %ecx
  80126b:	52                   	push   %edx
  80126c:	50                   	push   %eax
  80126d:	6a 17                	push   $0x17
  80126f:	e8 a7 fd ff ff       	call   80101b <syscall>
  801274:	83 c4 18             	add    $0x18,%esp
}
  801277:	c9                   	leave  
  801278:	c3                   	ret    

00801279 <sys_freeSharedObject>:

int sys_freeSharedObject(int32 sharedObjectID, void *startVA)
{
  801279:	55                   	push   %ebp
  80127a:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_free_shared_object,(uint32) sharedObjectID, (uint32) startVA, 0, 0, 0);
  80127c:	8b 55 0c             	mov    0xc(%ebp),%edx
  80127f:	8b 45 08             	mov    0x8(%ebp),%eax
  801282:	6a 00                	push   $0x0
  801284:	6a 00                	push   $0x0
  801286:	6a 00                	push   $0x0
  801288:	52                   	push   %edx
  801289:	50                   	push   %eax
  80128a:	6a 18                	push   $0x18
  80128c:	e8 8a fd ff ff       	call   80101b <syscall>
  801291:	83 c4 18             	add    $0x18,%esp
}
  801294:	c9                   	leave  
  801295:	c3                   	ret    

00801296 <sys_create_env>:

int sys_create_env(char* programName, unsigned int page_WS_size,unsigned int LRU_second_list_size,unsigned int percent_WS_pages_to_remove)
{
  801296:	55                   	push   %ebp
  801297:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_create_env,(uint32)programName, (uint32)page_WS_size,(uint32)LRU_second_list_size, (uint32)percent_WS_pages_to_remove, 0);
  801299:	8b 45 08             	mov    0x8(%ebp),%eax
  80129c:	6a 00                	push   $0x0
  80129e:	ff 75 14             	pushl  0x14(%ebp)
  8012a1:	ff 75 10             	pushl  0x10(%ebp)
  8012a4:	ff 75 0c             	pushl  0xc(%ebp)
  8012a7:	50                   	push   %eax
  8012a8:	6a 19                	push   $0x19
  8012aa:	e8 6c fd ff ff       	call   80101b <syscall>
  8012af:	83 c4 18             	add    $0x18,%esp
}
  8012b2:	c9                   	leave  
  8012b3:	c3                   	ret    

008012b4 <sys_run_env>:

void sys_run_env(int32 envId)
{
  8012b4:	55                   	push   %ebp
  8012b5:	89 e5                	mov    %esp,%ebp
	syscall(SYS_run_env, (int32)envId, 0, 0, 0, 0);
  8012b7:	8b 45 08             	mov    0x8(%ebp),%eax
  8012ba:	6a 00                	push   $0x0
  8012bc:	6a 00                	push   $0x0
  8012be:	6a 00                	push   $0x0
  8012c0:	6a 00                	push   $0x0
  8012c2:	50                   	push   %eax
  8012c3:	6a 1a                	push   $0x1a
  8012c5:	e8 51 fd ff ff       	call   80101b <syscall>
  8012ca:	83 c4 18             	add    $0x18,%esp
}
  8012cd:	90                   	nop
  8012ce:	c9                   	leave  
  8012cf:	c3                   	ret    

008012d0 <sys_destroy_env>:

int sys_destroy_env(int32  envid)
{
  8012d0:	55                   	push   %ebp
  8012d1:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_destroy_env, envid, 0, 0, 0, 0);
  8012d3:	8b 45 08             	mov    0x8(%ebp),%eax
  8012d6:	6a 00                	push   $0x0
  8012d8:	6a 00                	push   $0x0
  8012da:	6a 00                	push   $0x0
  8012dc:	6a 00                	push   $0x0
  8012de:	50                   	push   %eax
  8012df:	6a 1b                	push   $0x1b
  8012e1:	e8 35 fd ff ff       	call   80101b <syscall>
  8012e6:	83 c4 18             	add    $0x18,%esp
}
  8012e9:	c9                   	leave  
  8012ea:	c3                   	ret    

008012eb <sys_getenvid>:

int32 sys_getenvid(void)
{
  8012eb:	55                   	push   %ebp
  8012ec:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvid, 0, 0, 0, 0, 0);
  8012ee:	6a 00                	push   $0x0
  8012f0:	6a 00                	push   $0x0
  8012f2:	6a 00                	push   $0x0
  8012f4:	6a 00                	push   $0x0
  8012f6:	6a 00                	push   $0x0
  8012f8:	6a 05                	push   $0x5
  8012fa:	e8 1c fd ff ff       	call   80101b <syscall>
  8012ff:	83 c4 18             	add    $0x18,%esp
}
  801302:	c9                   	leave  
  801303:	c3                   	ret    

00801304 <sys_getenvindex>:

//2017
int32 sys_getenvindex(void)
{
  801304:	55                   	push   %ebp
  801305:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvindex, 0, 0, 0, 0, 0);
  801307:	6a 00                	push   $0x0
  801309:	6a 00                	push   $0x0
  80130b:	6a 00                	push   $0x0
  80130d:	6a 00                	push   $0x0
  80130f:	6a 00                	push   $0x0
  801311:	6a 06                	push   $0x6
  801313:	e8 03 fd ff ff       	call   80101b <syscall>
  801318:	83 c4 18             	add    $0x18,%esp
}
  80131b:	c9                   	leave  
  80131c:	c3                   	ret    

0080131d <sys_getparentenvid>:

int32 sys_getparentenvid(void)
{
  80131d:	55                   	push   %ebp
  80131e:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getparentenvid, 0, 0, 0, 0, 0);
  801320:	6a 00                	push   $0x0
  801322:	6a 00                	push   $0x0
  801324:	6a 00                	push   $0x0
  801326:	6a 00                	push   $0x0
  801328:	6a 00                	push   $0x0
  80132a:	6a 07                	push   $0x7
  80132c:	e8 ea fc ff ff       	call   80101b <syscall>
  801331:	83 c4 18             	add    $0x18,%esp
}
  801334:	c9                   	leave  
  801335:	c3                   	ret    

00801336 <sys_exit_env>:


void sys_exit_env(void)
{
  801336:	55                   	push   %ebp
  801337:	89 e5                	mov    %esp,%ebp
	syscall(SYS_exit_env, 0, 0, 0, 0, 0);
  801339:	6a 00                	push   $0x0
  80133b:	6a 00                	push   $0x0
  80133d:	6a 00                	push   $0x0
  80133f:	6a 00                	push   $0x0
  801341:	6a 00                	push   $0x0
  801343:	6a 1c                	push   $0x1c
  801345:	e8 d1 fc ff ff       	call   80101b <syscall>
  80134a:	83 c4 18             	add    $0x18,%esp
}
  80134d:	90                   	nop
  80134e:	c9                   	leave  
  80134f:	c3                   	ret    

00801350 <sys_get_virtual_time>:


struct uint64 sys_get_virtual_time()
{
  801350:	55                   	push   %ebp
  801351:	89 e5                	mov    %esp,%ebp
  801353:	83 ec 10             	sub    $0x10,%esp
	struct uint64 result;
	syscall(SYS_get_virtual_time, (uint32)&(result.low), (uint32)&(result.hi), 0, 0, 0);
  801356:	8d 45 f8             	lea    -0x8(%ebp),%eax
  801359:	8d 50 04             	lea    0x4(%eax),%edx
  80135c:	8d 45 f8             	lea    -0x8(%ebp),%eax
  80135f:	6a 00                	push   $0x0
  801361:	6a 00                	push   $0x0
  801363:	6a 00                	push   $0x0
  801365:	52                   	push   %edx
  801366:	50                   	push   %eax
  801367:	6a 1d                	push   $0x1d
  801369:	e8 ad fc ff ff       	call   80101b <syscall>
  80136e:	83 c4 18             	add    $0x18,%esp
	return result;
  801371:	8b 4d 08             	mov    0x8(%ebp),%ecx
  801374:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801377:	8b 55 fc             	mov    -0x4(%ebp),%edx
  80137a:	89 01                	mov    %eax,(%ecx)
  80137c:	89 51 04             	mov    %edx,0x4(%ecx)
}
  80137f:	8b 45 08             	mov    0x8(%ebp),%eax
  801382:	c9                   	leave  
  801383:	c2 04 00             	ret    $0x4

00801386 <sys_move_user_mem>:

// 2014
void sys_move_user_mem(uint32 src_virtual_address, uint32 dst_virtual_address, uint32 size)
{
  801386:	55                   	push   %ebp
  801387:	89 e5                	mov    %esp,%ebp
	syscall(SYS_move_user_mem, src_virtual_address, dst_virtual_address, size, 0, 0);
  801389:	6a 00                	push   $0x0
  80138b:	6a 00                	push   $0x0
  80138d:	ff 75 10             	pushl  0x10(%ebp)
  801390:	ff 75 0c             	pushl  0xc(%ebp)
  801393:	ff 75 08             	pushl  0x8(%ebp)
  801396:	6a 13                	push   $0x13
  801398:	e8 7e fc ff ff       	call   80101b <syscall>
  80139d:	83 c4 18             	add    $0x18,%esp
	return ;
  8013a0:	90                   	nop
}
  8013a1:	c9                   	leave  
  8013a2:	c3                   	ret    

008013a3 <sys_rcr2>:
uint32 sys_rcr2()
{
  8013a3:	55                   	push   %ebp
  8013a4:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_rcr2, 0, 0, 0, 0, 0);
  8013a6:	6a 00                	push   $0x0
  8013a8:	6a 00                	push   $0x0
  8013aa:	6a 00                	push   $0x0
  8013ac:	6a 00                	push   $0x0
  8013ae:	6a 00                	push   $0x0
  8013b0:	6a 1e                	push   $0x1e
  8013b2:	e8 64 fc ff ff       	call   80101b <syscall>
  8013b7:	83 c4 18             	add    $0x18,%esp
}
  8013ba:	c9                   	leave  
  8013bb:	c3                   	ret    

008013bc <sys_bypassPageFault>:

void sys_bypassPageFault(uint8 instrLength)
{
  8013bc:	55                   	push   %ebp
  8013bd:	89 e5                	mov    %esp,%ebp
  8013bf:	83 ec 04             	sub    $0x4,%esp
  8013c2:	8b 45 08             	mov    0x8(%ebp),%eax
  8013c5:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_bypassPageFault, instrLength, 0, 0, 0, 0);
  8013c8:	0f b6 45 fc          	movzbl -0x4(%ebp),%eax
  8013cc:	6a 00                	push   $0x0
  8013ce:	6a 00                	push   $0x0
  8013d0:	6a 00                	push   $0x0
  8013d2:	6a 00                	push   $0x0
  8013d4:	50                   	push   %eax
  8013d5:	6a 1f                	push   $0x1f
  8013d7:	e8 3f fc ff ff       	call   80101b <syscall>
  8013dc:	83 c4 18             	add    $0x18,%esp
	return ;
  8013df:	90                   	nop
}
  8013e0:	c9                   	leave  
  8013e1:	c3                   	ret    

008013e2 <rsttst>:
void rsttst()
{
  8013e2:	55                   	push   %ebp
  8013e3:	89 e5                	mov    %esp,%ebp
	syscall(SYS_rsttst, 0, 0, 0, 0, 0);
  8013e5:	6a 00                	push   $0x0
  8013e7:	6a 00                	push   $0x0
  8013e9:	6a 00                	push   $0x0
  8013eb:	6a 00                	push   $0x0
  8013ed:	6a 00                	push   $0x0
  8013ef:	6a 21                	push   $0x21
  8013f1:	e8 25 fc ff ff       	call   80101b <syscall>
  8013f6:	83 c4 18             	add    $0x18,%esp
	return ;
  8013f9:	90                   	nop
}
  8013fa:	c9                   	leave  
  8013fb:	c3                   	ret    

008013fc <tst>:
void tst(uint32 n, uint32 v1, uint32 v2, char c, int inv)
{
  8013fc:	55                   	push   %ebp
  8013fd:	89 e5                	mov    %esp,%ebp
  8013ff:	83 ec 04             	sub    $0x4,%esp
  801402:	8b 45 14             	mov    0x14(%ebp),%eax
  801405:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_testNum, n, v1, v2, c, inv);
  801408:	8b 55 18             	mov    0x18(%ebp),%edx
  80140b:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  80140f:	52                   	push   %edx
  801410:	50                   	push   %eax
  801411:	ff 75 10             	pushl  0x10(%ebp)
  801414:	ff 75 0c             	pushl  0xc(%ebp)
  801417:	ff 75 08             	pushl  0x8(%ebp)
  80141a:	6a 20                	push   $0x20
  80141c:	e8 fa fb ff ff       	call   80101b <syscall>
  801421:	83 c4 18             	add    $0x18,%esp
	return ;
  801424:	90                   	nop
}
  801425:	c9                   	leave  
  801426:	c3                   	ret    

00801427 <chktst>:
void chktst(uint32 n)
{
  801427:	55                   	push   %ebp
  801428:	89 e5                	mov    %esp,%ebp
	syscall(SYS_chktst, n, 0, 0, 0, 0);
  80142a:	6a 00                	push   $0x0
  80142c:	6a 00                	push   $0x0
  80142e:	6a 00                	push   $0x0
  801430:	6a 00                	push   $0x0
  801432:	ff 75 08             	pushl  0x8(%ebp)
  801435:	6a 22                	push   $0x22
  801437:	e8 df fb ff ff       	call   80101b <syscall>
  80143c:	83 c4 18             	add    $0x18,%esp
	return ;
  80143f:	90                   	nop
}
  801440:	c9                   	leave  
  801441:	c3                   	ret    

00801442 <inctst>:

void inctst()
{
  801442:	55                   	push   %ebp
  801443:	89 e5                	mov    %esp,%ebp
	syscall(SYS_inctst, 0, 0, 0, 0, 0);
  801445:	6a 00                	push   $0x0
  801447:	6a 00                	push   $0x0
  801449:	6a 00                	push   $0x0
  80144b:	6a 00                	push   $0x0
  80144d:	6a 00                	push   $0x0
  80144f:	6a 23                	push   $0x23
  801451:	e8 c5 fb ff ff       	call   80101b <syscall>
  801456:	83 c4 18             	add    $0x18,%esp
	return ;
  801459:	90                   	nop
}
  80145a:	c9                   	leave  
  80145b:	c3                   	ret    

0080145c <gettst>:
uint32 gettst()
{
  80145c:	55                   	push   %ebp
  80145d:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_gettst, 0, 0, 0, 0, 0);
  80145f:	6a 00                	push   $0x0
  801461:	6a 00                	push   $0x0
  801463:	6a 00                	push   $0x0
  801465:	6a 00                	push   $0x0
  801467:	6a 00                	push   $0x0
  801469:	6a 24                	push   $0x24
  80146b:	e8 ab fb ff ff       	call   80101b <syscall>
  801470:	83 c4 18             	add    $0x18,%esp
}
  801473:	c9                   	leave  
  801474:	c3                   	ret    

00801475 <sys_isUHeapPlacementStrategyFIRSTFIT>:


//2015
uint32 sys_isUHeapPlacementStrategyFIRSTFIT()
{
  801475:	55                   	push   %ebp
  801476:	89 e5                	mov    %esp,%ebp
  801478:	83 ec 10             	sub    $0x10,%esp
	uint32 ret = syscall(SYS_get_heap_strategy, 0, 0, 0, 0, 0);
  80147b:	6a 00                	push   $0x0
  80147d:	6a 00                	push   $0x0
  80147f:	6a 00                	push   $0x0
  801481:	6a 00                	push   $0x0
  801483:	6a 00                	push   $0x0
  801485:	6a 25                	push   $0x25
  801487:	e8 8f fb ff ff       	call   80101b <syscall>
  80148c:	83 c4 18             	add    $0x18,%esp
  80148f:	89 45 fc             	mov    %eax,-0x4(%ebp)
	if (ret == UHP_PLACE_FIRSTFIT)
  801492:	83 7d fc 01          	cmpl   $0x1,-0x4(%ebp)
  801496:	75 07                	jne    80149f <sys_isUHeapPlacementStrategyFIRSTFIT+0x2a>
		return 1;
  801498:	b8 01 00 00 00       	mov    $0x1,%eax
  80149d:	eb 05                	jmp    8014a4 <sys_isUHeapPlacementStrategyFIRSTFIT+0x2f>
	else
		return 0;
  80149f:	b8 00 00 00 00       	mov    $0x0,%eax
}
  8014a4:	c9                   	leave  
  8014a5:	c3                   	ret    

008014a6 <sys_isUHeapPlacementStrategyBESTFIT>:
uint32 sys_isUHeapPlacementStrategyBESTFIT()
{
  8014a6:	55                   	push   %ebp
  8014a7:	89 e5                	mov    %esp,%ebp
  8014a9:	83 ec 10             	sub    $0x10,%esp
	uint32 ret = syscall(SYS_get_heap_strategy, 0, 0, 0, 0, 0);
  8014ac:	6a 00                	push   $0x0
  8014ae:	6a 00                	push   $0x0
  8014b0:	6a 00                	push   $0x0
  8014b2:	6a 00                	push   $0x0
  8014b4:	6a 00                	push   $0x0
  8014b6:	6a 25                	push   $0x25
  8014b8:	e8 5e fb ff ff       	call   80101b <syscall>
  8014bd:	83 c4 18             	add    $0x18,%esp
  8014c0:	89 45 fc             	mov    %eax,-0x4(%ebp)
	if (ret == UHP_PLACE_BESTFIT)
  8014c3:	83 7d fc 02          	cmpl   $0x2,-0x4(%ebp)
  8014c7:	75 07                	jne    8014d0 <sys_isUHeapPlacementStrategyBESTFIT+0x2a>
		return 1;
  8014c9:	b8 01 00 00 00       	mov    $0x1,%eax
  8014ce:	eb 05                	jmp    8014d5 <sys_isUHeapPlacementStrategyBESTFIT+0x2f>
	else
		return 0;
  8014d0:	b8 00 00 00 00       	mov    $0x0,%eax
}
  8014d5:	c9                   	leave  
  8014d6:	c3                   	ret    

008014d7 <sys_isUHeapPlacementStrategyNEXTFIT>:
uint32 sys_isUHeapPlacementStrategyNEXTFIT()
{
  8014d7:	55                   	push   %ebp
  8014d8:	89 e5                	mov    %esp,%ebp
  8014da:	83 ec 10             	sub    $0x10,%esp
	uint32 ret = syscall(SYS_get_heap_strategy, 0, 0, 0, 0, 0);
  8014dd:	6a 00                	push   $0x0
  8014df:	6a 00                	push   $0x0
  8014e1:	6a 00                	push   $0x0
  8014e3:	6a 00                	push   $0x0
  8014e5:	6a 00                	push   $0x0
  8014e7:	6a 25                	push   $0x25
  8014e9:	e8 2d fb ff ff       	call   80101b <syscall>
  8014ee:	83 c4 18             	add    $0x18,%esp
  8014f1:	89 45 fc             	mov    %eax,-0x4(%ebp)
	if (ret == UHP_PLACE_NEXTFIT)
  8014f4:	83 7d fc 03          	cmpl   $0x3,-0x4(%ebp)
  8014f8:	75 07                	jne    801501 <sys_isUHeapPlacementStrategyNEXTFIT+0x2a>
		return 1;
  8014fa:	b8 01 00 00 00       	mov    $0x1,%eax
  8014ff:	eb 05                	jmp    801506 <sys_isUHeapPlacementStrategyNEXTFIT+0x2f>
	else
		return 0;
  801501:	b8 00 00 00 00       	mov    $0x0,%eax
}
  801506:	c9                   	leave  
  801507:	c3                   	ret    

00801508 <sys_isUHeapPlacementStrategyWORSTFIT>:
uint32 sys_isUHeapPlacementStrategyWORSTFIT()
{
  801508:	55                   	push   %ebp
  801509:	89 e5                	mov    %esp,%ebp
  80150b:	83 ec 10             	sub    $0x10,%esp
	uint32 ret = syscall(SYS_get_heap_strategy, 0, 0, 0, 0, 0);
  80150e:	6a 00                	push   $0x0
  801510:	6a 00                	push   $0x0
  801512:	6a 00                	push   $0x0
  801514:	6a 00                	push   $0x0
  801516:	6a 00                	push   $0x0
  801518:	6a 25                	push   $0x25
  80151a:	e8 fc fa ff ff       	call   80101b <syscall>
  80151f:	83 c4 18             	add    $0x18,%esp
  801522:	89 45 fc             	mov    %eax,-0x4(%ebp)
	if (ret == UHP_PLACE_WORSTFIT)
  801525:	83 7d fc 04          	cmpl   $0x4,-0x4(%ebp)
  801529:	75 07                	jne    801532 <sys_isUHeapPlacementStrategyWORSTFIT+0x2a>
		return 1;
  80152b:	b8 01 00 00 00       	mov    $0x1,%eax
  801530:	eb 05                	jmp    801537 <sys_isUHeapPlacementStrategyWORSTFIT+0x2f>
	else
		return 0;
  801532:	b8 00 00 00 00       	mov    $0x0,%eax
}
  801537:	c9                   	leave  
  801538:	c3                   	ret    

00801539 <sys_set_uheap_strategy>:

void sys_set_uheap_strategy(uint32 heapStrategy)
{
  801539:	55                   	push   %ebp
  80153a:	89 e5                	mov    %esp,%ebp
	syscall(SYS_set_heap_strategy, heapStrategy, 0, 0, 0, 0);
  80153c:	6a 00                	push   $0x0
  80153e:	6a 00                	push   $0x0
  801540:	6a 00                	push   $0x0
  801542:	6a 00                	push   $0x0
  801544:	ff 75 08             	pushl  0x8(%ebp)
  801547:	6a 26                	push   $0x26
  801549:	e8 cd fa ff ff       	call   80101b <syscall>
  80154e:	83 c4 18             	add    $0x18,%esp
	return ;
  801551:	90                   	nop
}
  801552:	c9                   	leave  
  801553:	c3                   	ret    

00801554 <sys_check_LRU_lists>:

//2020
int sys_check_LRU_lists(uint32* active_list_content, uint32* second_list_content, int actual_active_list_size, int actual_second_list_size)
{
  801554:	55                   	push   %ebp
  801555:	89 e5                	mov    %esp,%ebp
  801557:	53                   	push   %ebx
	return syscall(SYS_check_LRU_lists, (uint32)active_list_content, (uint32)second_list_content, (uint32)actual_active_list_size, (uint32)actual_second_list_size, 0);
  801558:	8b 5d 14             	mov    0x14(%ebp),%ebx
  80155b:	8b 4d 10             	mov    0x10(%ebp),%ecx
  80155e:	8b 55 0c             	mov    0xc(%ebp),%edx
  801561:	8b 45 08             	mov    0x8(%ebp),%eax
  801564:	6a 00                	push   $0x0
  801566:	53                   	push   %ebx
  801567:	51                   	push   %ecx
  801568:	52                   	push   %edx
  801569:	50                   	push   %eax
  80156a:	6a 27                	push   $0x27
  80156c:	e8 aa fa ff ff       	call   80101b <syscall>
  801571:	83 c4 18             	add    $0x18,%esp
}
  801574:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  801577:	c9                   	leave  
  801578:	c3                   	ret    

00801579 <sys_check_LRU_lists_free>:

int sys_check_LRU_lists_free(uint32* list_content, int list_size)
{
  801579:	55                   	push   %ebp
  80157a:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_LRU_lists_free, (uint32)list_content, (uint32)list_size , 0, 0, 0);
  80157c:	8b 55 0c             	mov    0xc(%ebp),%edx
  80157f:	8b 45 08             	mov    0x8(%ebp),%eax
  801582:	6a 00                	push   $0x0
  801584:	6a 00                	push   $0x0
  801586:	6a 00                	push   $0x0
  801588:	52                   	push   %edx
  801589:	50                   	push   %eax
  80158a:	6a 28                	push   $0x28
  80158c:	e8 8a fa ff ff       	call   80101b <syscall>
  801591:	83 c4 18             	add    $0x18,%esp
}
  801594:	c9                   	leave  
  801595:	c3                   	ret    

00801596 <sys_check_WS_list>:

int sys_check_WS_list(uint32* WS_list_content, int actual_WS_list_size, uint32 last_WS_element_content, bool chk_in_order)
{
  801596:	55                   	push   %ebp
  801597:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_WS_list, (uint32)WS_list_content, (uint32)actual_WS_list_size , last_WS_element_content, (uint32)chk_in_order, 0);
  801599:	8b 4d 14             	mov    0x14(%ebp),%ecx
  80159c:	8b 55 0c             	mov    0xc(%ebp),%edx
  80159f:	8b 45 08             	mov    0x8(%ebp),%eax
  8015a2:	6a 00                	push   $0x0
  8015a4:	51                   	push   %ecx
  8015a5:	ff 75 10             	pushl  0x10(%ebp)
  8015a8:	52                   	push   %edx
  8015a9:	50                   	push   %eax
  8015aa:	6a 29                	push   $0x29
  8015ac:	e8 6a fa ff ff       	call   80101b <syscall>
  8015b1:	83 c4 18             	add    $0x18,%esp
}
  8015b4:	c9                   	leave  
  8015b5:	c3                   	ret    

008015b6 <sys_allocate_chunk>:
void sys_allocate_chunk(uint32 virtual_address, uint32 size, uint32 perms)
{
  8015b6:	55                   	push   %ebp
  8015b7:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_chunk_in_mem, virtual_address, size, perms, 0, 0);
  8015b9:	6a 00                	push   $0x0
  8015bb:	6a 00                	push   $0x0
  8015bd:	ff 75 10             	pushl  0x10(%ebp)
  8015c0:	ff 75 0c             	pushl  0xc(%ebp)
  8015c3:	ff 75 08             	pushl  0x8(%ebp)
  8015c6:	6a 12                	push   $0x12
  8015c8:	e8 4e fa ff ff       	call   80101b <syscall>
  8015cd:	83 c4 18             	add    $0x18,%esp
	return ;
  8015d0:	90                   	nop
}
  8015d1:	c9                   	leave  
  8015d2:	c3                   	ret    

008015d3 <sys_utilities>:
void sys_utilities(char* utilityName, int value)
{
  8015d3:	55                   	push   %ebp
  8015d4:	89 e5                	mov    %esp,%ebp
	syscall(SYS_utilities, (uint32)utilityName, value, 0, 0, 0);
  8015d6:	8b 55 0c             	mov    0xc(%ebp),%edx
  8015d9:	8b 45 08             	mov    0x8(%ebp),%eax
  8015dc:	6a 00                	push   $0x0
  8015de:	6a 00                	push   $0x0
  8015e0:	6a 00                	push   $0x0
  8015e2:	52                   	push   %edx
  8015e3:	50                   	push   %eax
  8015e4:	6a 2a                	push   $0x2a
  8015e6:	e8 30 fa ff ff       	call   80101b <syscall>
  8015eb:	83 c4 18             	add    $0x18,%esp
	return;
  8015ee:	90                   	nop
}
  8015ef:	c9                   	leave  
  8015f0:	c3                   	ret    

008015f1 <sys_sbrk>:


//TODO: [PROJECT'24.MS1 - #02] [2] SYSTEM CALLS - Implement these system calls
void* sys_sbrk(int increment)
{
  8015f1:	55                   	push   %ebp
  8015f2:	89 e5                	mov    %esp,%ebp
	return (void *)syscall(SYS_SBRK, increment, 0, 0, 0, 0);
  8015f4:	8b 45 08             	mov    0x8(%ebp),%eax
  8015f7:	6a 00                	push   $0x0
  8015f9:	6a 00                	push   $0x0
  8015fb:	6a 00                	push   $0x0
  8015fd:	6a 00                	push   $0x0
  8015ff:	50                   	push   %eax
  801600:	6a 2b                	push   $0x2b
  801602:	e8 14 fa ff ff       	call   80101b <syscall>
  801607:	83 c4 18             	add    $0x18,%esp
}
  80160a:	c9                   	leave  
  80160b:	c3                   	ret    

0080160c <sys_free_user_mem>:

void sys_free_user_mem(uint32 virtual_address, uint32 size)
{
  80160c:	55                   	push   %ebp
  80160d:	89 e5                	mov    %esp,%ebp
	syscall(SYS_FREE_USER_MEM, virtual_address, size, 0, 0, 0);
  80160f:	6a 00                	push   $0x0
  801611:	6a 00                	push   $0x0
  801613:	6a 00                	push   $0x0
  801615:	ff 75 0c             	pushl  0xc(%ebp)
  801618:	ff 75 08             	pushl  0x8(%ebp)
  80161b:	6a 2c                	push   $0x2c
  80161d:	e8 f9 f9 ff ff       	call   80101b <syscall>
  801622:	83 c4 18             	add    $0x18,%esp
	return;
  801625:	90                   	nop
}
  801626:	c9                   	leave  
  801627:	c3                   	ret    

00801628 <sys_allocate_user_mem>:

void sys_allocate_user_mem(uint32 virtual_address, uint32 size)
{
  801628:	55                   	push   %ebp
  801629:	89 e5                	mov    %esp,%ebp
	syscall(SYS_ALLOCATE_USER_MEM, virtual_address, size, 0, 0, 0);
  80162b:	6a 00                	push   $0x0
  80162d:	6a 00                	push   $0x0
  80162f:	6a 00                	push   $0x0
  801631:	ff 75 0c             	pushl  0xc(%ebp)
  801634:	ff 75 08             	pushl  0x8(%ebp)
  801637:	6a 2d                	push   $0x2d
  801639:	e8 dd f9 ff ff       	call   80101b <syscall>
  80163e:	83 c4 18             	add    $0x18,%esp
	return;
  801641:	90                   	nop
}
  801642:	c9                   	leave  
  801643:	c3                   	ret    

00801644 <_panic>:
 * It prints "panic: <message>", then causes a breakpoint exception,
 * which causes FOS to enter the FOS kernel monitor.
 */
void
_panic(const char *file, int line, const char *fmt,...)
{
  801644:	55                   	push   %ebp
  801645:	89 e5                	mov    %esp,%ebp
  801647:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	va_start(ap, fmt);
  80164a:	8d 45 10             	lea    0x10(%ebp),%eax
  80164d:	83 c0 04             	add    $0x4,%eax
  801650:	89 45 f4             	mov    %eax,-0xc(%ebp)
	// Print the panic message
	if (argv0)
  801653:	a1 24 30 80 00       	mov    0x803024,%eax
  801658:	85 c0                	test   %eax,%eax
  80165a:	74 16                	je     801672 <_panic+0x2e>
		cprintf("%s: ", argv0);
  80165c:	a1 24 30 80 00       	mov    0x803024,%eax
  801661:	83 ec 08             	sub    $0x8,%esp
  801664:	50                   	push   %eax
  801665:	68 58 1f 80 00       	push   $0x801f58
  80166a:	e8 12 ec ff ff       	call   800281 <cprintf>
  80166f:	83 c4 10             	add    $0x10,%esp
	cprintf("user panic in %s at %s:%d: ", binaryname, file, line);
  801672:	a1 00 30 80 00       	mov    0x803000,%eax
  801677:	ff 75 0c             	pushl  0xc(%ebp)
  80167a:	ff 75 08             	pushl  0x8(%ebp)
  80167d:	50                   	push   %eax
  80167e:	68 5d 1f 80 00       	push   $0x801f5d
  801683:	e8 f9 eb ff ff       	call   800281 <cprintf>
  801688:	83 c4 10             	add    $0x10,%esp
	vcprintf(fmt, ap);
  80168b:	8b 45 10             	mov    0x10(%ebp),%eax
  80168e:	83 ec 08             	sub    $0x8,%esp
  801691:	ff 75 f4             	pushl  -0xc(%ebp)
  801694:	50                   	push   %eax
  801695:	e8 7c eb ff ff       	call   800216 <vcprintf>
  80169a:	83 c4 10             	add    $0x10,%esp
	vcprintf("\n", NULL);
  80169d:	83 ec 08             	sub    $0x8,%esp
  8016a0:	6a 00                	push   $0x0
  8016a2:	68 79 1f 80 00       	push   $0x801f79
  8016a7:	e8 6a eb ff ff       	call   800216 <vcprintf>
  8016ac:	83 c4 10             	add    $0x10,%esp
	// Cause a breakpoint exception
//	while (1);
//		asm volatile("int3");

	//2013: exit the panic env only
	exit() ;
  8016af:	e8 eb ea ff ff       	call   80019f <exit>

	// should not return here
	while (1) ;
  8016b4:	eb fe                	jmp    8016b4 <_panic+0x70>

008016b6 <CheckWSArrayWithoutLastIndex>:
}

void CheckWSArrayWithoutLastIndex(uint32 *expectedPages, int arraySize)
{
  8016b6:	55                   	push   %ebp
  8016b7:	89 e5                	mov    %esp,%ebp
  8016b9:	83 ec 28             	sub    $0x28,%esp
	if (arraySize != myEnv->page_WS_max_size)
  8016bc:	a1 04 30 80 00       	mov    0x803004,%eax
  8016c1:	8b 90 84 00 00 00    	mov    0x84(%eax),%edx
  8016c7:	8b 45 0c             	mov    0xc(%ebp),%eax
  8016ca:	39 c2                	cmp    %eax,%edx
  8016cc:	74 14                	je     8016e2 <CheckWSArrayWithoutLastIndex+0x2c>
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
  8016ce:	83 ec 04             	sub    $0x4,%esp
  8016d1:	68 7c 1f 80 00       	push   $0x801f7c
  8016d6:	6a 26                	push   $0x26
  8016d8:	68 c8 1f 80 00       	push   $0x801fc8
  8016dd:	e8 62 ff ff ff       	call   801644 <_panic>
	}
	int expectedNumOfEmptyLocs = 0;
  8016e2:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	for (int e = 0; e < arraySize; e++) {
  8016e9:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  8016f0:	e9 c5 00 00 00       	jmp    8017ba <CheckWSArrayWithoutLastIndex+0x104>
		if (expectedPages[e] == 0) {
  8016f5:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8016f8:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  8016ff:	8b 45 08             	mov    0x8(%ebp),%eax
  801702:	01 d0                	add    %edx,%eax
  801704:	8b 00                	mov    (%eax),%eax
  801706:	85 c0                	test   %eax,%eax
  801708:	75 08                	jne    801712 <CheckWSArrayWithoutLastIndex+0x5c>
			expectedNumOfEmptyLocs++;
  80170a:	ff 45 f4             	incl   -0xc(%ebp)
			continue;
  80170d:	e9 a5 00 00 00       	jmp    8017b7 <CheckWSArrayWithoutLastIndex+0x101>
		}
		int found = 0;
  801712:	c7 45 ec 00 00 00 00 	movl   $0x0,-0x14(%ebp)
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  801719:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
  801720:	eb 69                	jmp    80178b <CheckWSArrayWithoutLastIndex+0xd5>
			if (myEnv->__uptr_pws[w].empty == 0) {
  801722:	a1 04 30 80 00       	mov    0x803004,%eax
  801727:	8b 88 38 da 01 00    	mov    0x1da38(%eax),%ecx
  80172d:	8b 55 e8             	mov    -0x18(%ebp),%edx
  801730:	89 d0                	mov    %edx,%eax
  801732:	01 c0                	add    %eax,%eax
  801734:	01 d0                	add    %edx,%eax
  801736:	c1 e0 03             	shl    $0x3,%eax
  801739:	01 c8                	add    %ecx,%eax
  80173b:	8a 40 04             	mov    0x4(%eax),%al
  80173e:	84 c0                	test   %al,%al
  801740:	75 46                	jne    801788 <CheckWSArrayWithoutLastIndex+0xd2>
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  801742:	a1 04 30 80 00       	mov    0x803004,%eax
  801747:	8b 88 38 da 01 00    	mov    0x1da38(%eax),%ecx
  80174d:	8b 55 e8             	mov    -0x18(%ebp),%edx
  801750:	89 d0                	mov    %edx,%eax
  801752:	01 c0                	add    %eax,%eax
  801754:	01 d0                	add    %edx,%eax
  801756:	c1 e0 03             	shl    $0x3,%eax
  801759:	01 c8                	add    %ecx,%eax
  80175b:	8b 00                	mov    (%eax),%eax
  80175d:	89 45 dc             	mov    %eax,-0x24(%ebp)
  801760:	8b 45 dc             	mov    -0x24(%ebp),%eax
  801763:	25 00 f0 ff ff       	and    $0xfffff000,%eax
  801768:	89 c2                	mov    %eax,%edx
						== expectedPages[e]) {
  80176a:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80176d:	8d 0c 85 00 00 00 00 	lea    0x0(,%eax,4),%ecx
  801774:	8b 45 08             	mov    0x8(%ebp),%eax
  801777:	01 c8                	add    %ecx,%eax
  801779:	8b 00                	mov    (%eax),%eax
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
			if (myEnv->__uptr_pws[w].empty == 0) {
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  80177b:	39 c2                	cmp    %eax,%edx
  80177d:	75 09                	jne    801788 <CheckWSArrayWithoutLastIndex+0xd2>
						== expectedPages[e]) {
					found = 1;
  80177f:	c7 45 ec 01 00 00 00 	movl   $0x1,-0x14(%ebp)
					break;
  801786:	eb 15                	jmp    80179d <CheckWSArrayWithoutLastIndex+0xe7>
		if (expectedPages[e] == 0) {
			expectedNumOfEmptyLocs++;
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  801788:	ff 45 e8             	incl   -0x18(%ebp)
  80178b:	a1 04 30 80 00       	mov    0x803004,%eax
  801790:	8b 90 84 00 00 00    	mov    0x84(%eax),%edx
  801796:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801799:	39 c2                	cmp    %eax,%edx
  80179b:	77 85                	ja     801722 <CheckWSArrayWithoutLastIndex+0x6c>
					found = 1;
					break;
				}
			}
		}
		if (!found)
  80179d:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  8017a1:	75 14                	jne    8017b7 <CheckWSArrayWithoutLastIndex+0x101>
			panic(
  8017a3:	83 ec 04             	sub    $0x4,%esp
  8017a6:	68 d4 1f 80 00       	push   $0x801fd4
  8017ab:	6a 3a                	push   $0x3a
  8017ad:	68 c8 1f 80 00       	push   $0x801fc8
  8017b2:	e8 8d fe ff ff       	call   801644 <_panic>
	if (arraySize != myEnv->page_WS_max_size)
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
	}
	int expectedNumOfEmptyLocs = 0;
	for (int e = 0; e < arraySize; e++) {
  8017b7:	ff 45 f0             	incl   -0x10(%ebp)
  8017ba:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8017bd:	3b 45 0c             	cmp    0xc(%ebp),%eax
  8017c0:	0f 8c 2f ff ff ff    	jl     8016f5 <CheckWSArrayWithoutLastIndex+0x3f>
		}
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
  8017c6:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  8017cd:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
  8017d4:	eb 26                	jmp    8017fc <CheckWSArrayWithoutLastIndex+0x146>
		if (myEnv->__uptr_pws[w].empty == 1) {
  8017d6:	a1 04 30 80 00       	mov    0x803004,%eax
  8017db:	8b 88 38 da 01 00    	mov    0x1da38(%eax),%ecx
  8017e1:	8b 55 e0             	mov    -0x20(%ebp),%edx
  8017e4:	89 d0                	mov    %edx,%eax
  8017e6:	01 c0                	add    %eax,%eax
  8017e8:	01 d0                	add    %edx,%eax
  8017ea:	c1 e0 03             	shl    $0x3,%eax
  8017ed:	01 c8                	add    %ecx,%eax
  8017ef:	8a 40 04             	mov    0x4(%eax),%al
  8017f2:	3c 01                	cmp    $0x1,%al
  8017f4:	75 03                	jne    8017f9 <CheckWSArrayWithoutLastIndex+0x143>
			actualNumOfEmptyLocs++;
  8017f6:	ff 45 e4             	incl   -0x1c(%ebp)
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  8017f9:	ff 45 e0             	incl   -0x20(%ebp)
  8017fc:	a1 04 30 80 00       	mov    0x803004,%eax
  801801:	8b 90 84 00 00 00    	mov    0x84(%eax),%edx
  801807:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80180a:	39 c2                	cmp    %eax,%edx
  80180c:	77 c8                	ja     8017d6 <CheckWSArrayWithoutLastIndex+0x120>
		if (myEnv->__uptr_pws[w].empty == 1) {
			actualNumOfEmptyLocs++;
		}
	}
	if (expectedNumOfEmptyLocs != actualNumOfEmptyLocs)
  80180e:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801811:	3b 45 e4             	cmp    -0x1c(%ebp),%eax
  801814:	74 14                	je     80182a <CheckWSArrayWithoutLastIndex+0x174>
		panic(
  801816:	83 ec 04             	sub    $0x4,%esp
  801819:	68 28 20 80 00       	push   $0x802028
  80181e:	6a 44                	push   $0x44
  801820:	68 c8 1f 80 00       	push   $0x801fc8
  801825:	e8 1a fe ff ff       	call   801644 <_panic>
				"PAGE WS entry checking failed... number of empty locations is not correct");
}
  80182a:	90                   	nop
  80182b:	c9                   	leave  
  80182c:	c3                   	ret    
  80182d:	66 90                	xchg   %ax,%ax
  80182f:	90                   	nop

00801830 <__udivdi3>:
  801830:	55                   	push   %ebp
  801831:	57                   	push   %edi
  801832:	56                   	push   %esi
  801833:	53                   	push   %ebx
  801834:	83 ec 1c             	sub    $0x1c,%esp
  801837:	8b 5c 24 30          	mov    0x30(%esp),%ebx
  80183b:	8b 4c 24 34          	mov    0x34(%esp),%ecx
  80183f:	8b 7c 24 38          	mov    0x38(%esp),%edi
  801843:	89 5c 24 08          	mov    %ebx,0x8(%esp)
  801847:	89 ca                	mov    %ecx,%edx
  801849:	89 f8                	mov    %edi,%eax
  80184b:	8b 74 24 3c          	mov    0x3c(%esp),%esi
  80184f:	85 f6                	test   %esi,%esi
  801851:	75 2d                	jne    801880 <__udivdi3+0x50>
  801853:	39 cf                	cmp    %ecx,%edi
  801855:	77 65                	ja     8018bc <__udivdi3+0x8c>
  801857:	89 fd                	mov    %edi,%ebp
  801859:	85 ff                	test   %edi,%edi
  80185b:	75 0b                	jne    801868 <__udivdi3+0x38>
  80185d:	b8 01 00 00 00       	mov    $0x1,%eax
  801862:	31 d2                	xor    %edx,%edx
  801864:	f7 f7                	div    %edi
  801866:	89 c5                	mov    %eax,%ebp
  801868:	31 d2                	xor    %edx,%edx
  80186a:	89 c8                	mov    %ecx,%eax
  80186c:	f7 f5                	div    %ebp
  80186e:	89 c1                	mov    %eax,%ecx
  801870:	89 d8                	mov    %ebx,%eax
  801872:	f7 f5                	div    %ebp
  801874:	89 cf                	mov    %ecx,%edi
  801876:	89 fa                	mov    %edi,%edx
  801878:	83 c4 1c             	add    $0x1c,%esp
  80187b:	5b                   	pop    %ebx
  80187c:	5e                   	pop    %esi
  80187d:	5f                   	pop    %edi
  80187e:	5d                   	pop    %ebp
  80187f:	c3                   	ret    
  801880:	39 ce                	cmp    %ecx,%esi
  801882:	77 28                	ja     8018ac <__udivdi3+0x7c>
  801884:	0f bd fe             	bsr    %esi,%edi
  801887:	83 f7 1f             	xor    $0x1f,%edi
  80188a:	75 40                	jne    8018cc <__udivdi3+0x9c>
  80188c:	39 ce                	cmp    %ecx,%esi
  80188e:	72 0a                	jb     80189a <__udivdi3+0x6a>
  801890:	3b 44 24 08          	cmp    0x8(%esp),%eax
  801894:	0f 87 9e 00 00 00    	ja     801938 <__udivdi3+0x108>
  80189a:	b8 01 00 00 00       	mov    $0x1,%eax
  80189f:	89 fa                	mov    %edi,%edx
  8018a1:	83 c4 1c             	add    $0x1c,%esp
  8018a4:	5b                   	pop    %ebx
  8018a5:	5e                   	pop    %esi
  8018a6:	5f                   	pop    %edi
  8018a7:	5d                   	pop    %ebp
  8018a8:	c3                   	ret    
  8018a9:	8d 76 00             	lea    0x0(%esi),%esi
  8018ac:	31 ff                	xor    %edi,%edi
  8018ae:	31 c0                	xor    %eax,%eax
  8018b0:	89 fa                	mov    %edi,%edx
  8018b2:	83 c4 1c             	add    $0x1c,%esp
  8018b5:	5b                   	pop    %ebx
  8018b6:	5e                   	pop    %esi
  8018b7:	5f                   	pop    %edi
  8018b8:	5d                   	pop    %ebp
  8018b9:	c3                   	ret    
  8018ba:	66 90                	xchg   %ax,%ax
  8018bc:	89 d8                	mov    %ebx,%eax
  8018be:	f7 f7                	div    %edi
  8018c0:	31 ff                	xor    %edi,%edi
  8018c2:	89 fa                	mov    %edi,%edx
  8018c4:	83 c4 1c             	add    $0x1c,%esp
  8018c7:	5b                   	pop    %ebx
  8018c8:	5e                   	pop    %esi
  8018c9:	5f                   	pop    %edi
  8018ca:	5d                   	pop    %ebp
  8018cb:	c3                   	ret    
  8018cc:	bd 20 00 00 00       	mov    $0x20,%ebp
  8018d1:	89 eb                	mov    %ebp,%ebx
  8018d3:	29 fb                	sub    %edi,%ebx
  8018d5:	89 f9                	mov    %edi,%ecx
  8018d7:	d3 e6                	shl    %cl,%esi
  8018d9:	89 c5                	mov    %eax,%ebp
  8018db:	88 d9                	mov    %bl,%cl
  8018dd:	d3 ed                	shr    %cl,%ebp
  8018df:	89 e9                	mov    %ebp,%ecx
  8018e1:	09 f1                	or     %esi,%ecx
  8018e3:	89 4c 24 0c          	mov    %ecx,0xc(%esp)
  8018e7:	89 f9                	mov    %edi,%ecx
  8018e9:	d3 e0                	shl    %cl,%eax
  8018eb:	89 c5                	mov    %eax,%ebp
  8018ed:	89 d6                	mov    %edx,%esi
  8018ef:	88 d9                	mov    %bl,%cl
  8018f1:	d3 ee                	shr    %cl,%esi
  8018f3:	89 f9                	mov    %edi,%ecx
  8018f5:	d3 e2                	shl    %cl,%edx
  8018f7:	8b 44 24 08          	mov    0x8(%esp),%eax
  8018fb:	88 d9                	mov    %bl,%cl
  8018fd:	d3 e8                	shr    %cl,%eax
  8018ff:	09 c2                	or     %eax,%edx
  801901:	89 d0                	mov    %edx,%eax
  801903:	89 f2                	mov    %esi,%edx
  801905:	f7 74 24 0c          	divl   0xc(%esp)
  801909:	89 d6                	mov    %edx,%esi
  80190b:	89 c3                	mov    %eax,%ebx
  80190d:	f7 e5                	mul    %ebp
  80190f:	39 d6                	cmp    %edx,%esi
  801911:	72 19                	jb     80192c <__udivdi3+0xfc>
  801913:	74 0b                	je     801920 <__udivdi3+0xf0>
  801915:	89 d8                	mov    %ebx,%eax
  801917:	31 ff                	xor    %edi,%edi
  801919:	e9 58 ff ff ff       	jmp    801876 <__udivdi3+0x46>
  80191e:	66 90                	xchg   %ax,%ax
  801920:	8b 54 24 08          	mov    0x8(%esp),%edx
  801924:	89 f9                	mov    %edi,%ecx
  801926:	d3 e2                	shl    %cl,%edx
  801928:	39 c2                	cmp    %eax,%edx
  80192a:	73 e9                	jae    801915 <__udivdi3+0xe5>
  80192c:	8d 43 ff             	lea    -0x1(%ebx),%eax
  80192f:	31 ff                	xor    %edi,%edi
  801931:	e9 40 ff ff ff       	jmp    801876 <__udivdi3+0x46>
  801936:	66 90                	xchg   %ax,%ax
  801938:	31 c0                	xor    %eax,%eax
  80193a:	e9 37 ff ff ff       	jmp    801876 <__udivdi3+0x46>
  80193f:	90                   	nop

00801940 <__umoddi3>:
  801940:	55                   	push   %ebp
  801941:	57                   	push   %edi
  801942:	56                   	push   %esi
  801943:	53                   	push   %ebx
  801944:	83 ec 1c             	sub    $0x1c,%esp
  801947:	8b 4c 24 30          	mov    0x30(%esp),%ecx
  80194b:	8b 74 24 34          	mov    0x34(%esp),%esi
  80194f:	8b 7c 24 38          	mov    0x38(%esp),%edi
  801953:	8b 44 24 3c          	mov    0x3c(%esp),%eax
  801957:	89 44 24 0c          	mov    %eax,0xc(%esp)
  80195b:	89 4c 24 08          	mov    %ecx,0x8(%esp)
  80195f:	89 f3                	mov    %esi,%ebx
  801961:	89 fa                	mov    %edi,%edx
  801963:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  801967:	89 34 24             	mov    %esi,(%esp)
  80196a:	85 c0                	test   %eax,%eax
  80196c:	75 1a                	jne    801988 <__umoddi3+0x48>
  80196e:	39 f7                	cmp    %esi,%edi
  801970:	0f 86 a2 00 00 00    	jbe    801a18 <__umoddi3+0xd8>
  801976:	89 c8                	mov    %ecx,%eax
  801978:	89 f2                	mov    %esi,%edx
  80197a:	f7 f7                	div    %edi
  80197c:	89 d0                	mov    %edx,%eax
  80197e:	31 d2                	xor    %edx,%edx
  801980:	83 c4 1c             	add    $0x1c,%esp
  801983:	5b                   	pop    %ebx
  801984:	5e                   	pop    %esi
  801985:	5f                   	pop    %edi
  801986:	5d                   	pop    %ebp
  801987:	c3                   	ret    
  801988:	39 f0                	cmp    %esi,%eax
  80198a:	0f 87 ac 00 00 00    	ja     801a3c <__umoddi3+0xfc>
  801990:	0f bd e8             	bsr    %eax,%ebp
  801993:	83 f5 1f             	xor    $0x1f,%ebp
  801996:	0f 84 ac 00 00 00    	je     801a48 <__umoddi3+0x108>
  80199c:	bf 20 00 00 00       	mov    $0x20,%edi
  8019a1:	29 ef                	sub    %ebp,%edi
  8019a3:	89 fe                	mov    %edi,%esi
  8019a5:	89 7c 24 0c          	mov    %edi,0xc(%esp)
  8019a9:	89 e9                	mov    %ebp,%ecx
  8019ab:	d3 e0                	shl    %cl,%eax
  8019ad:	89 d7                	mov    %edx,%edi
  8019af:	89 f1                	mov    %esi,%ecx
  8019b1:	d3 ef                	shr    %cl,%edi
  8019b3:	09 c7                	or     %eax,%edi
  8019b5:	89 e9                	mov    %ebp,%ecx
  8019b7:	d3 e2                	shl    %cl,%edx
  8019b9:	89 14 24             	mov    %edx,(%esp)
  8019bc:	89 d8                	mov    %ebx,%eax
  8019be:	d3 e0                	shl    %cl,%eax
  8019c0:	89 c2                	mov    %eax,%edx
  8019c2:	8b 44 24 08          	mov    0x8(%esp),%eax
  8019c6:	d3 e0                	shl    %cl,%eax
  8019c8:	89 44 24 04          	mov    %eax,0x4(%esp)
  8019cc:	8b 44 24 08          	mov    0x8(%esp),%eax
  8019d0:	89 f1                	mov    %esi,%ecx
  8019d2:	d3 e8                	shr    %cl,%eax
  8019d4:	09 d0                	or     %edx,%eax
  8019d6:	d3 eb                	shr    %cl,%ebx
  8019d8:	89 da                	mov    %ebx,%edx
  8019da:	f7 f7                	div    %edi
  8019dc:	89 d3                	mov    %edx,%ebx
  8019de:	f7 24 24             	mull   (%esp)
  8019e1:	89 c6                	mov    %eax,%esi
  8019e3:	89 d1                	mov    %edx,%ecx
  8019e5:	39 d3                	cmp    %edx,%ebx
  8019e7:	0f 82 87 00 00 00    	jb     801a74 <__umoddi3+0x134>
  8019ed:	0f 84 91 00 00 00    	je     801a84 <__umoddi3+0x144>
  8019f3:	8b 54 24 04          	mov    0x4(%esp),%edx
  8019f7:	29 f2                	sub    %esi,%edx
  8019f9:	19 cb                	sbb    %ecx,%ebx
  8019fb:	89 d8                	mov    %ebx,%eax
  8019fd:	8a 4c 24 0c          	mov    0xc(%esp),%cl
  801a01:	d3 e0                	shl    %cl,%eax
  801a03:	89 e9                	mov    %ebp,%ecx
  801a05:	d3 ea                	shr    %cl,%edx
  801a07:	09 d0                	or     %edx,%eax
  801a09:	89 e9                	mov    %ebp,%ecx
  801a0b:	d3 eb                	shr    %cl,%ebx
  801a0d:	89 da                	mov    %ebx,%edx
  801a0f:	83 c4 1c             	add    $0x1c,%esp
  801a12:	5b                   	pop    %ebx
  801a13:	5e                   	pop    %esi
  801a14:	5f                   	pop    %edi
  801a15:	5d                   	pop    %ebp
  801a16:	c3                   	ret    
  801a17:	90                   	nop
  801a18:	89 fd                	mov    %edi,%ebp
  801a1a:	85 ff                	test   %edi,%edi
  801a1c:	75 0b                	jne    801a29 <__umoddi3+0xe9>
  801a1e:	b8 01 00 00 00       	mov    $0x1,%eax
  801a23:	31 d2                	xor    %edx,%edx
  801a25:	f7 f7                	div    %edi
  801a27:	89 c5                	mov    %eax,%ebp
  801a29:	89 f0                	mov    %esi,%eax
  801a2b:	31 d2                	xor    %edx,%edx
  801a2d:	f7 f5                	div    %ebp
  801a2f:	89 c8                	mov    %ecx,%eax
  801a31:	f7 f5                	div    %ebp
  801a33:	89 d0                	mov    %edx,%eax
  801a35:	e9 44 ff ff ff       	jmp    80197e <__umoddi3+0x3e>
  801a3a:	66 90                	xchg   %ax,%ax
  801a3c:	89 c8                	mov    %ecx,%eax
  801a3e:	89 f2                	mov    %esi,%edx
  801a40:	83 c4 1c             	add    $0x1c,%esp
  801a43:	5b                   	pop    %ebx
  801a44:	5e                   	pop    %esi
  801a45:	5f                   	pop    %edi
  801a46:	5d                   	pop    %ebp
  801a47:	c3                   	ret    
  801a48:	3b 04 24             	cmp    (%esp),%eax
  801a4b:	72 06                	jb     801a53 <__umoddi3+0x113>
  801a4d:	3b 7c 24 04          	cmp    0x4(%esp),%edi
  801a51:	77 0f                	ja     801a62 <__umoddi3+0x122>
  801a53:	89 f2                	mov    %esi,%edx
  801a55:	29 f9                	sub    %edi,%ecx
  801a57:	1b 54 24 0c          	sbb    0xc(%esp),%edx
  801a5b:	89 14 24             	mov    %edx,(%esp)
  801a5e:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  801a62:	8b 44 24 04          	mov    0x4(%esp),%eax
  801a66:	8b 14 24             	mov    (%esp),%edx
  801a69:	83 c4 1c             	add    $0x1c,%esp
  801a6c:	5b                   	pop    %ebx
  801a6d:	5e                   	pop    %esi
  801a6e:	5f                   	pop    %edi
  801a6f:	5d                   	pop    %ebp
  801a70:	c3                   	ret    
  801a71:	8d 76 00             	lea    0x0(%esi),%esi
  801a74:	2b 04 24             	sub    (%esp),%eax
  801a77:	19 fa                	sbb    %edi,%edx
  801a79:	89 d1                	mov    %edx,%ecx
  801a7b:	89 c6                	mov    %eax,%esi
  801a7d:	e9 71 ff ff ff       	jmp    8019f3 <__umoddi3+0xb3>
  801a82:	66 90                	xchg   %ax,%ax
  801a84:	39 44 24 04          	cmp    %eax,0x4(%esp)
  801a88:	72 ea                	jb     801a74 <__umoddi3+0x134>
  801a8a:	89 d9                	mov    %ebx,%ecx
  801a8c:	e9 62 ff ff ff       	jmp    8019f3 <__umoddi3+0xb3>
