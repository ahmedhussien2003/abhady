
obj/user/tst_chan_one_slave:     file format elf32-i386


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
  800031:	e8 6d 00 00 00       	call   8000a3 <libmain>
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
  80003e:	e8 eb 12 00 00       	call   80132e <sys_getenvid>
  800043:	89 45 f4             	mov    %eax,-0xc(%ebp)

	//Sleep on the channel
	sys_utilities("__Sleep__", 0);
  800046:	83 ec 08             	sub    $0x8,%esp
  800049:	6a 00                	push   $0x0
  80004b:	68 a0 1b 80 00       	push   $0x801ba0
  800050:	e8 c1 15 00 00       	call   801616 <sys_utilities>
  800055:	83 c4 10             	add    $0x10,%esp

	//wait for a while
	env_sleep(RAND(1000, 5000));
  800058:	8d 45 ec             	lea    -0x14(%ebp),%eax
  80005b:	83 ec 0c             	sub    $0xc,%esp
  80005e:	50                   	push   %eax
  80005f:	e8 2f 13 00 00       	call   801393 <sys_get_virtual_time>
  800064:	83 c4 0c             	add    $0xc,%esp
  800067:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80006a:	b9 a0 0f 00 00       	mov    $0xfa0,%ecx
  80006f:	ba 00 00 00 00       	mov    $0x0,%edx
  800074:	f7 f1                	div    %ecx
  800076:	89 d0                	mov    %edx,%eax
  800078:	05 e8 03 00 00       	add    $0x3e8,%eax
  80007d:	83 ec 0c             	sub    $0xc,%esp
  800080:	50                   	push   %eax
  800081:	e8 01 16 00 00       	call   801687 <env_sleep>
  800086:	83 c4 10             	add    $0x10,%esp

	//wakeup another one
	sys_utilities("__WakeupOne__", 0);
  800089:	83 ec 08             	sub    $0x8,%esp
  80008c:	6a 00                	push   $0x0
  80008e:	68 aa 1b 80 00       	push   $0x801baa
  800093:	e8 7e 15 00 00       	call   801616 <sys_utilities>
  800098:	83 c4 10             	add    $0x10,%esp

	//indicates wakenup
	inctst();
  80009b:	e8 e5 13 00 00       	call   801485 <inctst>

	return;
  8000a0:	90                   	nop
}
  8000a1:	c9                   	leave  
  8000a2:	c3                   	ret    

008000a3 <libmain>:

volatile struct Env *myEnv = NULL;
volatile char *binaryname = "(PROGRAM NAME UNKNOWN)";
void
libmain(int argc, char **argv)
{
  8000a3:	55                   	push   %ebp
  8000a4:	89 e5                	mov    %esp,%ebp
  8000a6:	83 ec 18             	sub    $0x18,%esp
	int envIndex = sys_getenvindex();
  8000a9:	e8 99 12 00 00       	call   801347 <sys_getenvindex>
  8000ae:	89 45 f4             	mov    %eax,-0xc(%ebp)

	myEnv = &(envs[envIndex]);
  8000b1:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8000b4:	89 d0                	mov    %edx,%eax
  8000b6:	c1 e0 06             	shl    $0x6,%eax
  8000b9:	29 d0                	sub    %edx,%eax
  8000bb:	c1 e0 02             	shl    $0x2,%eax
  8000be:	01 d0                	add    %edx,%eax
  8000c0:	8d 0c 85 00 00 00 00 	lea    0x0(,%eax,4),%ecx
  8000c7:	01 c8                	add    %ecx,%eax
  8000c9:	c1 e0 03             	shl    $0x3,%eax
  8000cc:	01 d0                	add    %edx,%eax
  8000ce:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  8000d5:	29 c2                	sub    %eax,%edx
  8000d7:	8d 04 95 00 00 00 00 	lea    0x0(,%edx,4),%eax
  8000de:	89 c2                	mov    %eax,%edx
  8000e0:	8d 82 00 00 c0 ee    	lea    -0x11400000(%edx),%eax
  8000e6:	a3 04 30 80 00       	mov    %eax,0x803004

	//SET THE PROGRAM NAME
	if (myEnv->prog_name[0] != '\0')
  8000eb:	a1 04 30 80 00       	mov    0x803004,%eax
  8000f0:	8a 40 20             	mov    0x20(%eax),%al
  8000f3:	84 c0                	test   %al,%al
  8000f5:	74 0d                	je     800104 <libmain+0x61>
		binaryname = myEnv->prog_name;
  8000f7:	a1 04 30 80 00       	mov    0x803004,%eax
  8000fc:	83 c0 20             	add    $0x20,%eax
  8000ff:	a3 00 30 80 00       	mov    %eax,0x803000

	// set env to point at our env structure in envs[].
	// env = envs;

	// save the name of the program so that panic() can use it
	if (argc > 0)
  800104:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  800108:	7e 0a                	jle    800114 <libmain+0x71>
		binaryname = argv[0];
  80010a:	8b 45 0c             	mov    0xc(%ebp),%eax
  80010d:	8b 00                	mov    (%eax),%eax
  80010f:	a3 00 30 80 00       	mov    %eax,0x803000

	// call user main routine
	_main(argc, argv);
  800114:	83 ec 08             	sub    $0x8,%esp
  800117:	ff 75 0c             	pushl  0xc(%ebp)
  80011a:	ff 75 08             	pushl  0x8(%ebp)
  80011d:	e8 16 ff ff ff       	call   800038 <_main>
  800122:	83 c4 10             	add    $0x10,%esp



	//	sys_lock_cons();
	sys_lock_cons();
  800125:	e8 a1 0f 00 00       	call   8010cb <sys_lock_cons>
	{
		cprintf("**************************************\n");
  80012a:	83 ec 0c             	sub    $0xc,%esp
  80012d:	68 d0 1b 80 00       	push   $0x801bd0
  800132:	e8 8d 01 00 00       	call   8002c4 <cprintf>
  800137:	83 c4 10             	add    $0x10,%esp
		cprintf("Num of PAGE faults = %d, modif = %d\n", myEnv->pageFaultsCounter, myEnv->nModifiedPages);
  80013a:	a1 04 30 80 00       	mov    0x803004,%eax
  80013f:	8b 90 50 da 01 00    	mov    0x1da50(%eax),%edx
  800145:	a1 04 30 80 00       	mov    0x803004,%eax
  80014a:	8b 80 40 da 01 00    	mov    0x1da40(%eax),%eax
  800150:	83 ec 04             	sub    $0x4,%esp
  800153:	52                   	push   %edx
  800154:	50                   	push   %eax
  800155:	68 f8 1b 80 00       	push   $0x801bf8
  80015a:	e8 65 01 00 00       	call   8002c4 <cprintf>
  80015f:	83 c4 10             	add    $0x10,%esp
		cprintf("# PAGE IN (from disk) = %d, # PAGE OUT (on disk) = %d, # NEW PAGE ADDED (on disk) = %d\n", myEnv->nPageIn, myEnv->nPageOut,myEnv->nNewPageAdded);
  800162:	a1 04 30 80 00       	mov    0x803004,%eax
  800167:	8b 88 64 da 01 00    	mov    0x1da64(%eax),%ecx
  80016d:	a1 04 30 80 00       	mov    0x803004,%eax
  800172:	8b 90 60 da 01 00    	mov    0x1da60(%eax),%edx
  800178:	a1 04 30 80 00       	mov    0x803004,%eax
  80017d:	8b 80 5c da 01 00    	mov    0x1da5c(%eax),%eax
  800183:	51                   	push   %ecx
  800184:	52                   	push   %edx
  800185:	50                   	push   %eax
  800186:	68 20 1c 80 00       	push   $0x801c20
  80018b:	e8 34 01 00 00       	call   8002c4 <cprintf>
  800190:	83 c4 10             	add    $0x10,%esp
		//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
		cprintf("Num of clocks = %d\n", myEnv->nClocks);
  800193:	a1 04 30 80 00       	mov    0x803004,%eax
  800198:	8b 80 68 da 01 00    	mov    0x1da68(%eax),%eax
  80019e:	83 ec 08             	sub    $0x8,%esp
  8001a1:	50                   	push   %eax
  8001a2:	68 78 1c 80 00       	push   $0x801c78
  8001a7:	e8 18 01 00 00       	call   8002c4 <cprintf>
  8001ac:	83 c4 10             	add    $0x10,%esp
		cprintf("**************************************\n");
  8001af:	83 ec 0c             	sub    $0xc,%esp
  8001b2:	68 d0 1b 80 00       	push   $0x801bd0
  8001b7:	e8 08 01 00 00       	call   8002c4 <cprintf>
  8001bc:	83 c4 10             	add    $0x10,%esp
	}
	sys_unlock_cons();
  8001bf:	e8 21 0f 00 00       	call   8010e5 <sys_unlock_cons>
//	sys_unlock_cons();

	// exit gracefully
	exit();
  8001c4:	e8 19 00 00 00       	call   8001e2 <exit>
}
  8001c9:	90                   	nop
  8001ca:	c9                   	leave  
  8001cb:	c3                   	ret    

008001cc <destroy>:

#include <inc/lib.h>

void
destroy(void)
{
  8001cc:	55                   	push   %ebp
  8001cd:	89 e5                	mov    %esp,%ebp
  8001cf:	83 ec 08             	sub    $0x8,%esp
	sys_destroy_env(0);
  8001d2:	83 ec 0c             	sub    $0xc,%esp
  8001d5:	6a 00                	push   $0x0
  8001d7:	e8 37 11 00 00       	call   801313 <sys_destroy_env>
  8001dc:	83 c4 10             	add    $0x10,%esp
}
  8001df:	90                   	nop
  8001e0:	c9                   	leave  
  8001e1:	c3                   	ret    

008001e2 <exit>:

void
exit(void)
{
  8001e2:	55                   	push   %ebp
  8001e3:	89 e5                	mov    %esp,%ebp
  8001e5:	83 ec 08             	sub    $0x8,%esp
	sys_exit_env();
  8001e8:	e8 8c 11 00 00       	call   801379 <sys_exit_env>
}
  8001ed:	90                   	nop
  8001ee:	c9                   	leave  
  8001ef:	c3                   	ret    

008001f0 <putch>:
	int idx; // current buffer index
	int cnt; // total bytes printed so far
	char buf[256];
};

static void putch(int ch, struct printbuf *b) {
  8001f0:	55                   	push   %ebp
  8001f1:	89 e5                	mov    %esp,%ebp
  8001f3:	83 ec 08             	sub    $0x8,%esp
	b->buf[b->idx++] = ch;
  8001f6:	8b 45 0c             	mov    0xc(%ebp),%eax
  8001f9:	8b 00                	mov    (%eax),%eax
  8001fb:	8d 48 01             	lea    0x1(%eax),%ecx
  8001fe:	8b 55 0c             	mov    0xc(%ebp),%edx
  800201:	89 0a                	mov    %ecx,(%edx)
  800203:	8b 55 08             	mov    0x8(%ebp),%edx
  800206:	88 d1                	mov    %dl,%cl
  800208:	8b 55 0c             	mov    0xc(%ebp),%edx
  80020b:	88 4c 02 08          	mov    %cl,0x8(%edx,%eax,1)
	if (b->idx == 256 - 1) {
  80020f:	8b 45 0c             	mov    0xc(%ebp),%eax
  800212:	8b 00                	mov    (%eax),%eax
  800214:	3d ff 00 00 00       	cmp    $0xff,%eax
  800219:	75 2c                	jne    800247 <putch+0x57>
		sys_cputs(b->buf, b->idx, printProgName);
  80021b:	a0 08 30 80 00       	mov    0x803008,%al
  800220:	0f b6 c0             	movzbl %al,%eax
  800223:	8b 55 0c             	mov    0xc(%ebp),%edx
  800226:	8b 12                	mov    (%edx),%edx
  800228:	89 d1                	mov    %edx,%ecx
  80022a:	8b 55 0c             	mov    0xc(%ebp),%edx
  80022d:	83 c2 08             	add    $0x8,%edx
  800230:	83 ec 04             	sub    $0x4,%esp
  800233:	50                   	push   %eax
  800234:	51                   	push   %ecx
  800235:	52                   	push   %edx
  800236:	e8 4e 0e 00 00       	call   801089 <sys_cputs>
  80023b:	83 c4 10             	add    $0x10,%esp
		b->idx = 0;
  80023e:	8b 45 0c             	mov    0xc(%ebp),%eax
  800241:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	}
	b->cnt++;
  800247:	8b 45 0c             	mov    0xc(%ebp),%eax
  80024a:	8b 40 04             	mov    0x4(%eax),%eax
  80024d:	8d 50 01             	lea    0x1(%eax),%edx
  800250:	8b 45 0c             	mov    0xc(%ebp),%eax
  800253:	89 50 04             	mov    %edx,0x4(%eax)
}
  800256:	90                   	nop
  800257:	c9                   	leave  
  800258:	c3                   	ret    

00800259 <vcprintf>:

int vcprintf(const char *fmt, va_list ap) {
  800259:	55                   	push   %ebp
  80025a:	89 e5                	mov    %esp,%ebp
  80025c:	81 ec 18 01 00 00    	sub    $0x118,%esp
	struct printbuf b;

	b.idx = 0;
  800262:	c7 85 f0 fe ff ff 00 	movl   $0x0,-0x110(%ebp)
  800269:	00 00 00 
	b.cnt = 0;
  80026c:	c7 85 f4 fe ff ff 00 	movl   $0x0,-0x10c(%ebp)
  800273:	00 00 00 
	vprintfmt((void*) putch, &b, fmt, ap);
  800276:	ff 75 0c             	pushl  0xc(%ebp)
  800279:	ff 75 08             	pushl  0x8(%ebp)
  80027c:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  800282:	50                   	push   %eax
  800283:	68 f0 01 80 00       	push   $0x8001f0
  800288:	e8 11 02 00 00       	call   80049e <vprintfmt>
  80028d:	83 c4 10             	add    $0x10,%esp
	sys_cputs(b.buf, b.idx, printProgName);
  800290:	a0 08 30 80 00       	mov    0x803008,%al
  800295:	0f b6 c0             	movzbl %al,%eax
  800298:	8b 95 f0 fe ff ff    	mov    -0x110(%ebp),%edx
  80029e:	83 ec 04             	sub    $0x4,%esp
  8002a1:	50                   	push   %eax
  8002a2:	52                   	push   %edx
  8002a3:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  8002a9:	83 c0 08             	add    $0x8,%eax
  8002ac:	50                   	push   %eax
  8002ad:	e8 d7 0d 00 00       	call   801089 <sys_cputs>
  8002b2:	83 c4 10             	add    $0x10,%esp

	printProgName = 0;
  8002b5:	c6 05 08 30 80 00 00 	movb   $0x0,0x803008
	return b.cnt;
  8002bc:	8b 85 f4 fe ff ff    	mov    -0x10c(%ebp),%eax
}
  8002c2:	c9                   	leave  
  8002c3:	c3                   	ret    

008002c4 <cprintf>:

//%@: to print the program name and ID before the message
//%~: to print the message directly
int cprintf(const char *fmt, ...) {
  8002c4:	55                   	push   %ebp
  8002c5:	89 e5                	mov    %esp,%ebp
  8002c7:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int cnt;
	printProgName = 1 ;
  8002ca:	c6 05 08 30 80 00 01 	movb   $0x1,0x803008
	va_start(ap, fmt);
  8002d1:	8d 45 0c             	lea    0xc(%ebp),%eax
  8002d4:	89 45 f4             	mov    %eax,-0xc(%ebp)
	cnt = vcprintf(fmt, ap);
  8002d7:	8b 45 08             	mov    0x8(%ebp),%eax
  8002da:	83 ec 08             	sub    $0x8,%esp
  8002dd:	ff 75 f4             	pushl  -0xc(%ebp)
  8002e0:	50                   	push   %eax
  8002e1:	e8 73 ff ff ff       	call   800259 <vcprintf>
  8002e6:	83 c4 10             	add    $0x10,%esp
  8002e9:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);

	return cnt;
  8002ec:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  8002ef:	c9                   	leave  
  8002f0:	c3                   	ret    

008002f1 <atomic_cprintf>:

//%@: to print the program name and ID before the message
//%~: to print the message directly
int atomic_cprintf(const char *fmt, ...)
{
  8002f1:	55                   	push   %ebp
  8002f2:	89 e5                	mov    %esp,%ebp
  8002f4:	83 ec 18             	sub    $0x18,%esp
	int cnt;
	sys_lock_cons();
  8002f7:	e8 cf 0d 00 00       	call   8010cb <sys_lock_cons>
	{
		va_list ap;
		va_start(ap, fmt);
  8002fc:	8d 45 0c             	lea    0xc(%ebp),%eax
  8002ff:	89 45 f4             	mov    %eax,-0xc(%ebp)
		cnt = vcprintf(fmt, ap);
  800302:	8b 45 08             	mov    0x8(%ebp),%eax
  800305:	83 ec 08             	sub    $0x8,%esp
  800308:	ff 75 f4             	pushl  -0xc(%ebp)
  80030b:	50                   	push   %eax
  80030c:	e8 48 ff ff ff       	call   800259 <vcprintf>
  800311:	83 c4 10             	add    $0x10,%esp
  800314:	89 45 f0             	mov    %eax,-0x10(%ebp)
		va_end(ap);
	}
	sys_unlock_cons();
  800317:	e8 c9 0d 00 00       	call   8010e5 <sys_unlock_cons>
	return cnt;
  80031c:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  80031f:	c9                   	leave  
  800320:	c3                   	ret    

00800321 <printnum>:
 * using specified putch function and associated pointer putdat.
 */
static void
printnum(void (*putch)(int, void*), void *putdat,
	 unsigned long long num, unsigned base, int width, int padc)
{
  800321:	55                   	push   %ebp
  800322:	89 e5                	mov    %esp,%ebp
  800324:	53                   	push   %ebx
  800325:	83 ec 14             	sub    $0x14,%esp
  800328:	8b 45 10             	mov    0x10(%ebp),%eax
  80032b:	89 45 f0             	mov    %eax,-0x10(%ebp)
  80032e:	8b 45 14             	mov    0x14(%ebp),%eax
  800331:	89 45 f4             	mov    %eax,-0xc(%ebp)
	// first recursively print all preceding (more significant) digits
	if (num >= base) {
  800334:	8b 45 18             	mov    0x18(%ebp),%eax
  800337:	ba 00 00 00 00       	mov    $0x0,%edx
  80033c:	3b 55 f4             	cmp    -0xc(%ebp),%edx
  80033f:	77 55                	ja     800396 <printnum+0x75>
  800341:	3b 55 f4             	cmp    -0xc(%ebp),%edx
  800344:	72 05                	jb     80034b <printnum+0x2a>
  800346:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  800349:	77 4b                	ja     800396 <printnum+0x75>
		printnum(putch, putdat, num / base, base, width - 1, padc);
  80034b:	8b 45 1c             	mov    0x1c(%ebp),%eax
  80034e:	8d 58 ff             	lea    -0x1(%eax),%ebx
  800351:	8b 45 18             	mov    0x18(%ebp),%eax
  800354:	ba 00 00 00 00       	mov    $0x0,%edx
  800359:	52                   	push   %edx
  80035a:	50                   	push   %eax
  80035b:	ff 75 f4             	pushl  -0xc(%ebp)
  80035e:	ff 75 f0             	pushl  -0x10(%ebp)
  800361:	e8 be 15 00 00       	call   801924 <__udivdi3>
  800366:	83 c4 10             	add    $0x10,%esp
  800369:	83 ec 04             	sub    $0x4,%esp
  80036c:	ff 75 20             	pushl  0x20(%ebp)
  80036f:	53                   	push   %ebx
  800370:	ff 75 18             	pushl  0x18(%ebp)
  800373:	52                   	push   %edx
  800374:	50                   	push   %eax
  800375:	ff 75 0c             	pushl  0xc(%ebp)
  800378:	ff 75 08             	pushl  0x8(%ebp)
  80037b:	e8 a1 ff ff ff       	call   800321 <printnum>
  800380:	83 c4 20             	add    $0x20,%esp
  800383:	eb 1a                	jmp    80039f <printnum+0x7e>
	} else {
		// print any needed pad characters before first digit
		while (--width > 0)
			putch(padc, putdat);
  800385:	83 ec 08             	sub    $0x8,%esp
  800388:	ff 75 0c             	pushl  0xc(%ebp)
  80038b:	ff 75 20             	pushl  0x20(%ebp)
  80038e:	8b 45 08             	mov    0x8(%ebp),%eax
  800391:	ff d0                	call   *%eax
  800393:	83 c4 10             	add    $0x10,%esp
	// first recursively print all preceding (more significant) digits
	if (num >= base) {
		printnum(putch, putdat, num / base, base, width - 1, padc);
	} else {
		// print any needed pad characters before first digit
		while (--width > 0)
  800396:	ff 4d 1c             	decl   0x1c(%ebp)
  800399:	83 7d 1c 00          	cmpl   $0x0,0x1c(%ebp)
  80039d:	7f e6                	jg     800385 <printnum+0x64>
			putch(padc, putdat);
	}

	// then print this (the least significant) digit
	putch("0123456789abcdef"[num % base], putdat);
  80039f:	8b 4d 18             	mov    0x18(%ebp),%ecx
  8003a2:	bb 00 00 00 00       	mov    $0x0,%ebx
  8003a7:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8003aa:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8003ad:	53                   	push   %ebx
  8003ae:	51                   	push   %ecx
  8003af:	52                   	push   %edx
  8003b0:	50                   	push   %eax
  8003b1:	e8 7e 16 00 00       	call   801a34 <__umoddi3>
  8003b6:	83 c4 10             	add    $0x10,%esp
  8003b9:	05 b4 1e 80 00       	add    $0x801eb4,%eax
  8003be:	8a 00                	mov    (%eax),%al
  8003c0:	0f be c0             	movsbl %al,%eax
  8003c3:	83 ec 08             	sub    $0x8,%esp
  8003c6:	ff 75 0c             	pushl  0xc(%ebp)
  8003c9:	50                   	push   %eax
  8003ca:	8b 45 08             	mov    0x8(%ebp),%eax
  8003cd:	ff d0                	call   *%eax
  8003cf:	83 c4 10             	add    $0x10,%esp
}
  8003d2:	90                   	nop
  8003d3:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  8003d6:	c9                   	leave  
  8003d7:	c3                   	ret    

008003d8 <getuint>:

// Get an unsigned int of various possible sizes from a varargs list,
// depending on the lflag parameter.
static unsigned long long
getuint(va_list *ap, int lflag)
{
  8003d8:	55                   	push   %ebp
  8003d9:	89 e5                	mov    %esp,%ebp
	if (lflag >= 2)
  8003db:	83 7d 0c 01          	cmpl   $0x1,0xc(%ebp)
  8003df:	7e 1c                	jle    8003fd <getuint+0x25>
		return va_arg(*ap, unsigned long long);
  8003e1:	8b 45 08             	mov    0x8(%ebp),%eax
  8003e4:	8b 00                	mov    (%eax),%eax
  8003e6:	8d 50 08             	lea    0x8(%eax),%edx
  8003e9:	8b 45 08             	mov    0x8(%ebp),%eax
  8003ec:	89 10                	mov    %edx,(%eax)
  8003ee:	8b 45 08             	mov    0x8(%ebp),%eax
  8003f1:	8b 00                	mov    (%eax),%eax
  8003f3:	83 e8 08             	sub    $0x8,%eax
  8003f6:	8b 50 04             	mov    0x4(%eax),%edx
  8003f9:	8b 00                	mov    (%eax),%eax
  8003fb:	eb 40                	jmp    80043d <getuint+0x65>
	else if (lflag)
  8003fd:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800401:	74 1e                	je     800421 <getuint+0x49>
		return va_arg(*ap, unsigned long);
  800403:	8b 45 08             	mov    0x8(%ebp),%eax
  800406:	8b 00                	mov    (%eax),%eax
  800408:	8d 50 04             	lea    0x4(%eax),%edx
  80040b:	8b 45 08             	mov    0x8(%ebp),%eax
  80040e:	89 10                	mov    %edx,(%eax)
  800410:	8b 45 08             	mov    0x8(%ebp),%eax
  800413:	8b 00                	mov    (%eax),%eax
  800415:	83 e8 04             	sub    $0x4,%eax
  800418:	8b 00                	mov    (%eax),%eax
  80041a:	ba 00 00 00 00       	mov    $0x0,%edx
  80041f:	eb 1c                	jmp    80043d <getuint+0x65>
	else
		return va_arg(*ap, unsigned int);
  800421:	8b 45 08             	mov    0x8(%ebp),%eax
  800424:	8b 00                	mov    (%eax),%eax
  800426:	8d 50 04             	lea    0x4(%eax),%edx
  800429:	8b 45 08             	mov    0x8(%ebp),%eax
  80042c:	89 10                	mov    %edx,(%eax)
  80042e:	8b 45 08             	mov    0x8(%ebp),%eax
  800431:	8b 00                	mov    (%eax),%eax
  800433:	83 e8 04             	sub    $0x4,%eax
  800436:	8b 00                	mov    (%eax),%eax
  800438:	ba 00 00 00 00       	mov    $0x0,%edx
}
  80043d:	5d                   	pop    %ebp
  80043e:	c3                   	ret    

0080043f <getint>:

// Same as getuint but signed - can't use getuint
// because of sign extension
static long long
getint(va_list *ap, int lflag)
{
  80043f:	55                   	push   %ebp
  800440:	89 e5                	mov    %esp,%ebp
	if (lflag >= 2)
  800442:	83 7d 0c 01          	cmpl   $0x1,0xc(%ebp)
  800446:	7e 1c                	jle    800464 <getint+0x25>
		return va_arg(*ap, long long);
  800448:	8b 45 08             	mov    0x8(%ebp),%eax
  80044b:	8b 00                	mov    (%eax),%eax
  80044d:	8d 50 08             	lea    0x8(%eax),%edx
  800450:	8b 45 08             	mov    0x8(%ebp),%eax
  800453:	89 10                	mov    %edx,(%eax)
  800455:	8b 45 08             	mov    0x8(%ebp),%eax
  800458:	8b 00                	mov    (%eax),%eax
  80045a:	83 e8 08             	sub    $0x8,%eax
  80045d:	8b 50 04             	mov    0x4(%eax),%edx
  800460:	8b 00                	mov    (%eax),%eax
  800462:	eb 38                	jmp    80049c <getint+0x5d>
	else if (lflag)
  800464:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800468:	74 1a                	je     800484 <getint+0x45>
		return va_arg(*ap, long);
  80046a:	8b 45 08             	mov    0x8(%ebp),%eax
  80046d:	8b 00                	mov    (%eax),%eax
  80046f:	8d 50 04             	lea    0x4(%eax),%edx
  800472:	8b 45 08             	mov    0x8(%ebp),%eax
  800475:	89 10                	mov    %edx,(%eax)
  800477:	8b 45 08             	mov    0x8(%ebp),%eax
  80047a:	8b 00                	mov    (%eax),%eax
  80047c:	83 e8 04             	sub    $0x4,%eax
  80047f:	8b 00                	mov    (%eax),%eax
  800481:	99                   	cltd   
  800482:	eb 18                	jmp    80049c <getint+0x5d>
	else
		return va_arg(*ap, int);
  800484:	8b 45 08             	mov    0x8(%ebp),%eax
  800487:	8b 00                	mov    (%eax),%eax
  800489:	8d 50 04             	lea    0x4(%eax),%edx
  80048c:	8b 45 08             	mov    0x8(%ebp),%eax
  80048f:	89 10                	mov    %edx,(%eax)
  800491:	8b 45 08             	mov    0x8(%ebp),%eax
  800494:	8b 00                	mov    (%eax),%eax
  800496:	83 e8 04             	sub    $0x4,%eax
  800499:	8b 00                	mov    (%eax),%eax
  80049b:	99                   	cltd   
}
  80049c:	5d                   	pop    %ebp
  80049d:	c3                   	ret    

0080049e <vprintfmt>:
// Main function to format and print a string.
void printfmt(void (*putch)(int, void*), void *putdat, const char *fmt, ...);

void
vprintfmt(void (*putch)(int, void*), void *putdat, const char *fmt, va_list ap)
{
  80049e:	55                   	push   %ebp
  80049f:	89 e5                	mov    %esp,%ebp
  8004a1:	56                   	push   %esi
  8004a2:	53                   	push   %ebx
  8004a3:	83 ec 20             	sub    $0x20,%esp
	unsigned long long num;
	int base, lflag, width, precision, altflag;
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
  8004a6:	eb 17                	jmp    8004bf <vprintfmt+0x21>
			if (ch == '\0')
  8004a8:	85 db                	test   %ebx,%ebx
  8004aa:	0f 84 c1 03 00 00    	je     800871 <vprintfmt+0x3d3>
				return;
			putch(ch, putdat);
  8004b0:	83 ec 08             	sub    $0x8,%esp
  8004b3:	ff 75 0c             	pushl  0xc(%ebp)
  8004b6:	53                   	push   %ebx
  8004b7:	8b 45 08             	mov    0x8(%ebp),%eax
  8004ba:	ff d0                	call   *%eax
  8004bc:	83 c4 10             	add    $0x10,%esp
	unsigned long long num;
	int base, lflag, width, precision, altflag;
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
  8004bf:	8b 45 10             	mov    0x10(%ebp),%eax
  8004c2:	8d 50 01             	lea    0x1(%eax),%edx
  8004c5:	89 55 10             	mov    %edx,0x10(%ebp)
  8004c8:	8a 00                	mov    (%eax),%al
  8004ca:	0f b6 d8             	movzbl %al,%ebx
  8004cd:	83 fb 25             	cmp    $0x25,%ebx
  8004d0:	75 d6                	jne    8004a8 <vprintfmt+0xa>
				return;
			putch(ch, putdat);
		}

		// Process a %-escape sequence
		padc = ' ';
  8004d2:	c6 45 db 20          	movb   $0x20,-0x25(%ebp)
		width = -1;
  8004d6:	c7 45 e4 ff ff ff ff 	movl   $0xffffffff,-0x1c(%ebp)
		precision = -1;
  8004dd:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
		lflag = 0;
  8004e4:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
		altflag = 0;
  8004eb:	c7 45 dc 00 00 00 00 	movl   $0x0,-0x24(%ebp)
	reswitch:
		switch (ch = *(unsigned char *) fmt++) {
  8004f2:	8b 45 10             	mov    0x10(%ebp),%eax
  8004f5:	8d 50 01             	lea    0x1(%eax),%edx
  8004f8:	89 55 10             	mov    %edx,0x10(%ebp)
  8004fb:	8a 00                	mov    (%eax),%al
  8004fd:	0f b6 d8             	movzbl %al,%ebx
  800500:	8d 43 dd             	lea    -0x23(%ebx),%eax
  800503:	83 f8 5b             	cmp    $0x5b,%eax
  800506:	0f 87 3d 03 00 00    	ja     800849 <vprintfmt+0x3ab>
  80050c:	8b 04 85 d8 1e 80 00 	mov    0x801ed8(,%eax,4),%eax
  800513:	ff e0                	jmp    *%eax

		// flag to pad on the right
		case '-':
			padc = '-';
  800515:	c6 45 db 2d          	movb   $0x2d,-0x25(%ebp)
			goto reswitch;
  800519:	eb d7                	jmp    8004f2 <vprintfmt+0x54>

		// flag to pad with 0's instead of spaces
		case '0':
			padc = '0';
  80051b:	c6 45 db 30          	movb   $0x30,-0x25(%ebp)
			goto reswitch;
  80051f:	eb d1                	jmp    8004f2 <vprintfmt+0x54>
		case '5':
		case '6':
		case '7':
		case '8':
		case '9':
			for (precision = 0; ; ++fmt) {
  800521:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
				precision = precision * 10 + ch - '0';
  800528:	8b 55 e0             	mov    -0x20(%ebp),%edx
  80052b:	89 d0                	mov    %edx,%eax
  80052d:	c1 e0 02             	shl    $0x2,%eax
  800530:	01 d0                	add    %edx,%eax
  800532:	01 c0                	add    %eax,%eax
  800534:	01 d8                	add    %ebx,%eax
  800536:	83 e8 30             	sub    $0x30,%eax
  800539:	89 45 e0             	mov    %eax,-0x20(%ebp)
				ch = *fmt;
  80053c:	8b 45 10             	mov    0x10(%ebp),%eax
  80053f:	8a 00                	mov    (%eax),%al
  800541:	0f be d8             	movsbl %al,%ebx
				if (ch < '0' || ch > '9')
  800544:	83 fb 2f             	cmp    $0x2f,%ebx
  800547:	7e 3e                	jle    800587 <vprintfmt+0xe9>
  800549:	83 fb 39             	cmp    $0x39,%ebx
  80054c:	7f 39                	jg     800587 <vprintfmt+0xe9>
		case '5':
		case '6':
		case '7':
		case '8':
		case '9':
			for (precision = 0; ; ++fmt) {
  80054e:	ff 45 10             	incl   0x10(%ebp)
				precision = precision * 10 + ch - '0';
				ch = *fmt;
				if (ch < '0' || ch > '9')
					break;
			}
  800551:	eb d5                	jmp    800528 <vprintfmt+0x8a>
			goto process_precision;

		case '*':
			precision = va_arg(ap, int);
  800553:	8b 45 14             	mov    0x14(%ebp),%eax
  800556:	83 c0 04             	add    $0x4,%eax
  800559:	89 45 14             	mov    %eax,0x14(%ebp)
  80055c:	8b 45 14             	mov    0x14(%ebp),%eax
  80055f:	83 e8 04             	sub    $0x4,%eax
  800562:	8b 00                	mov    (%eax),%eax
  800564:	89 45 e0             	mov    %eax,-0x20(%ebp)
			goto process_precision;
  800567:	eb 1f                	jmp    800588 <vprintfmt+0xea>

		case '.':
			if (width < 0)
  800569:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  80056d:	79 83                	jns    8004f2 <vprintfmt+0x54>
				width = 0;
  80056f:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
			goto reswitch;
  800576:	e9 77 ff ff ff       	jmp    8004f2 <vprintfmt+0x54>

		case '#':
			altflag = 1;
  80057b:	c7 45 dc 01 00 00 00 	movl   $0x1,-0x24(%ebp)
			goto reswitch;
  800582:	e9 6b ff ff ff       	jmp    8004f2 <vprintfmt+0x54>
				precision = precision * 10 + ch - '0';
				ch = *fmt;
				if (ch < '0' || ch > '9')
					break;
			}
			goto process_precision;
  800587:	90                   	nop
		case '#':
			altflag = 1;
			goto reswitch;

		process_precision:
			if (width < 0)
  800588:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  80058c:	0f 89 60 ff ff ff    	jns    8004f2 <vprintfmt+0x54>
				width = precision, precision = -1;
  800592:	8b 45 e0             	mov    -0x20(%ebp),%eax
  800595:	89 45 e4             	mov    %eax,-0x1c(%ebp)
  800598:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
			goto reswitch;
  80059f:	e9 4e ff ff ff       	jmp    8004f2 <vprintfmt+0x54>

		// long flag (doubled for long long)
		case 'l':
			lflag++;
  8005a4:	ff 45 e8             	incl   -0x18(%ebp)
			goto reswitch;
  8005a7:	e9 46 ff ff ff       	jmp    8004f2 <vprintfmt+0x54>

		// character
		case 'c':
			putch(va_arg(ap, int), putdat);
  8005ac:	8b 45 14             	mov    0x14(%ebp),%eax
  8005af:	83 c0 04             	add    $0x4,%eax
  8005b2:	89 45 14             	mov    %eax,0x14(%ebp)
  8005b5:	8b 45 14             	mov    0x14(%ebp),%eax
  8005b8:	83 e8 04             	sub    $0x4,%eax
  8005bb:	8b 00                	mov    (%eax),%eax
  8005bd:	83 ec 08             	sub    $0x8,%esp
  8005c0:	ff 75 0c             	pushl  0xc(%ebp)
  8005c3:	50                   	push   %eax
  8005c4:	8b 45 08             	mov    0x8(%ebp),%eax
  8005c7:	ff d0                	call   *%eax
  8005c9:	83 c4 10             	add    $0x10,%esp
			break;
  8005cc:	e9 9b 02 00 00       	jmp    80086c <vprintfmt+0x3ce>

		// error message
		case 'e':
			err = va_arg(ap, int);
  8005d1:	8b 45 14             	mov    0x14(%ebp),%eax
  8005d4:	83 c0 04             	add    $0x4,%eax
  8005d7:	89 45 14             	mov    %eax,0x14(%ebp)
  8005da:	8b 45 14             	mov    0x14(%ebp),%eax
  8005dd:	83 e8 04             	sub    $0x4,%eax
  8005e0:	8b 18                	mov    (%eax),%ebx
			if (err < 0)
  8005e2:	85 db                	test   %ebx,%ebx
  8005e4:	79 02                	jns    8005e8 <vprintfmt+0x14a>
				err = -err;
  8005e6:	f7 db                	neg    %ebx
			if (err > MAXERROR || (p = error_string[err]) == NULL)
  8005e8:	83 fb 64             	cmp    $0x64,%ebx
  8005eb:	7f 0b                	jg     8005f8 <vprintfmt+0x15a>
  8005ed:	8b 34 9d 20 1d 80 00 	mov    0x801d20(,%ebx,4),%esi
  8005f4:	85 f6                	test   %esi,%esi
  8005f6:	75 19                	jne    800611 <vprintfmt+0x173>
				printfmt(putch, putdat, "error %d", err);
  8005f8:	53                   	push   %ebx
  8005f9:	68 c5 1e 80 00       	push   $0x801ec5
  8005fe:	ff 75 0c             	pushl  0xc(%ebp)
  800601:	ff 75 08             	pushl  0x8(%ebp)
  800604:	e8 70 02 00 00       	call   800879 <printfmt>
  800609:	83 c4 10             	add    $0x10,%esp
			else
				printfmt(putch, putdat, "%s", p);
			break;
  80060c:	e9 5b 02 00 00       	jmp    80086c <vprintfmt+0x3ce>
			if (err < 0)
				err = -err;
			if (err > MAXERROR || (p = error_string[err]) == NULL)
				printfmt(putch, putdat, "error %d", err);
			else
				printfmt(putch, putdat, "%s", p);
  800611:	56                   	push   %esi
  800612:	68 ce 1e 80 00       	push   $0x801ece
  800617:	ff 75 0c             	pushl  0xc(%ebp)
  80061a:	ff 75 08             	pushl  0x8(%ebp)
  80061d:	e8 57 02 00 00       	call   800879 <printfmt>
  800622:	83 c4 10             	add    $0x10,%esp
			break;
  800625:	e9 42 02 00 00       	jmp    80086c <vprintfmt+0x3ce>

		// string
		case 's':
			if ((p = va_arg(ap, char *)) == NULL)
  80062a:	8b 45 14             	mov    0x14(%ebp),%eax
  80062d:	83 c0 04             	add    $0x4,%eax
  800630:	89 45 14             	mov    %eax,0x14(%ebp)
  800633:	8b 45 14             	mov    0x14(%ebp),%eax
  800636:	83 e8 04             	sub    $0x4,%eax
  800639:	8b 30                	mov    (%eax),%esi
  80063b:	85 f6                	test   %esi,%esi
  80063d:	75 05                	jne    800644 <vprintfmt+0x1a6>
				p = "(null)";
  80063f:	be d1 1e 80 00       	mov    $0x801ed1,%esi
			if (width > 0 && padc != '-')
  800644:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800648:	7e 6d                	jle    8006b7 <vprintfmt+0x219>
  80064a:	80 7d db 2d          	cmpb   $0x2d,-0x25(%ebp)
  80064e:	74 67                	je     8006b7 <vprintfmt+0x219>
				for (width -= strnlen(p, precision); width > 0; width--)
  800650:	8b 45 e0             	mov    -0x20(%ebp),%eax
  800653:	83 ec 08             	sub    $0x8,%esp
  800656:	50                   	push   %eax
  800657:	56                   	push   %esi
  800658:	e8 1e 03 00 00       	call   80097b <strnlen>
  80065d:	83 c4 10             	add    $0x10,%esp
  800660:	29 45 e4             	sub    %eax,-0x1c(%ebp)
  800663:	eb 16                	jmp    80067b <vprintfmt+0x1dd>
					putch(padc, putdat);
  800665:	0f be 45 db          	movsbl -0x25(%ebp),%eax
  800669:	83 ec 08             	sub    $0x8,%esp
  80066c:	ff 75 0c             	pushl  0xc(%ebp)
  80066f:	50                   	push   %eax
  800670:	8b 45 08             	mov    0x8(%ebp),%eax
  800673:	ff d0                	call   *%eax
  800675:	83 c4 10             	add    $0x10,%esp
		// string
		case 's':
			if ((p = va_arg(ap, char *)) == NULL)
				p = "(null)";
			if (width > 0 && padc != '-')
				for (width -= strnlen(p, precision); width > 0; width--)
  800678:	ff 4d e4             	decl   -0x1c(%ebp)
  80067b:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  80067f:	7f e4                	jg     800665 <vprintfmt+0x1c7>
					putch(padc, putdat);
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
  800681:	eb 34                	jmp    8006b7 <vprintfmt+0x219>
				if (altflag && (ch < ' ' || ch > '~'))
  800683:	83 7d dc 00          	cmpl   $0x0,-0x24(%ebp)
  800687:	74 1c                	je     8006a5 <vprintfmt+0x207>
  800689:	83 fb 1f             	cmp    $0x1f,%ebx
  80068c:	7e 05                	jle    800693 <vprintfmt+0x1f5>
  80068e:	83 fb 7e             	cmp    $0x7e,%ebx
  800691:	7e 12                	jle    8006a5 <vprintfmt+0x207>
					putch('?', putdat);
  800693:	83 ec 08             	sub    $0x8,%esp
  800696:	ff 75 0c             	pushl  0xc(%ebp)
  800699:	6a 3f                	push   $0x3f
  80069b:	8b 45 08             	mov    0x8(%ebp),%eax
  80069e:	ff d0                	call   *%eax
  8006a0:	83 c4 10             	add    $0x10,%esp
  8006a3:	eb 0f                	jmp    8006b4 <vprintfmt+0x216>
				else
					putch(ch, putdat);
  8006a5:	83 ec 08             	sub    $0x8,%esp
  8006a8:	ff 75 0c             	pushl  0xc(%ebp)
  8006ab:	53                   	push   %ebx
  8006ac:	8b 45 08             	mov    0x8(%ebp),%eax
  8006af:	ff d0                	call   *%eax
  8006b1:	83 c4 10             	add    $0x10,%esp
			if ((p = va_arg(ap, char *)) == NULL)
				p = "(null)";
			if (width > 0 && padc != '-')
				for (width -= strnlen(p, precision); width > 0; width--)
					putch(padc, putdat);
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
  8006b4:	ff 4d e4             	decl   -0x1c(%ebp)
  8006b7:	89 f0                	mov    %esi,%eax
  8006b9:	8d 70 01             	lea    0x1(%eax),%esi
  8006bc:	8a 00                	mov    (%eax),%al
  8006be:	0f be d8             	movsbl %al,%ebx
  8006c1:	85 db                	test   %ebx,%ebx
  8006c3:	74 24                	je     8006e9 <vprintfmt+0x24b>
  8006c5:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  8006c9:	78 b8                	js     800683 <vprintfmt+0x1e5>
  8006cb:	ff 4d e0             	decl   -0x20(%ebp)
  8006ce:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  8006d2:	79 af                	jns    800683 <vprintfmt+0x1e5>
				if (altflag && (ch < ' ' || ch > '~'))
					putch('?', putdat);
				else
					putch(ch, putdat);
			for (; width > 0; width--)
  8006d4:	eb 13                	jmp    8006e9 <vprintfmt+0x24b>
				putch(' ', putdat);
  8006d6:	83 ec 08             	sub    $0x8,%esp
  8006d9:	ff 75 0c             	pushl  0xc(%ebp)
  8006dc:	6a 20                	push   $0x20
  8006de:	8b 45 08             	mov    0x8(%ebp),%eax
  8006e1:	ff d0                	call   *%eax
  8006e3:	83 c4 10             	add    $0x10,%esp
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
				if (altflag && (ch < ' ' || ch > '~'))
					putch('?', putdat);
				else
					putch(ch, putdat);
			for (; width > 0; width--)
  8006e6:	ff 4d e4             	decl   -0x1c(%ebp)
  8006e9:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  8006ed:	7f e7                	jg     8006d6 <vprintfmt+0x238>
				putch(' ', putdat);
			break;
  8006ef:	e9 78 01 00 00       	jmp    80086c <vprintfmt+0x3ce>

		// (signed) decimal
		case 'd':
			num = getint(&ap, lflag);
  8006f4:	83 ec 08             	sub    $0x8,%esp
  8006f7:	ff 75 e8             	pushl  -0x18(%ebp)
  8006fa:	8d 45 14             	lea    0x14(%ebp),%eax
  8006fd:	50                   	push   %eax
  8006fe:	e8 3c fd ff ff       	call   80043f <getint>
  800703:	83 c4 10             	add    $0x10,%esp
  800706:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800709:	89 55 f4             	mov    %edx,-0xc(%ebp)
			if ((long long) num < 0) {
  80070c:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80070f:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800712:	85 d2                	test   %edx,%edx
  800714:	79 23                	jns    800739 <vprintfmt+0x29b>
				putch('-', putdat);
  800716:	83 ec 08             	sub    $0x8,%esp
  800719:	ff 75 0c             	pushl  0xc(%ebp)
  80071c:	6a 2d                	push   $0x2d
  80071e:	8b 45 08             	mov    0x8(%ebp),%eax
  800721:	ff d0                	call   *%eax
  800723:	83 c4 10             	add    $0x10,%esp
				num = -(long long) num;
  800726:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800729:	8b 55 f4             	mov    -0xc(%ebp),%edx
  80072c:	f7 d8                	neg    %eax
  80072e:	83 d2 00             	adc    $0x0,%edx
  800731:	f7 da                	neg    %edx
  800733:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800736:	89 55 f4             	mov    %edx,-0xc(%ebp)
			}
			base = 10;
  800739:	c7 45 ec 0a 00 00 00 	movl   $0xa,-0x14(%ebp)
			goto number;
  800740:	e9 bc 00 00 00       	jmp    800801 <vprintfmt+0x363>

		// unsigned decimal
		case 'u':
			num = getuint(&ap, lflag);
  800745:	83 ec 08             	sub    $0x8,%esp
  800748:	ff 75 e8             	pushl  -0x18(%ebp)
  80074b:	8d 45 14             	lea    0x14(%ebp),%eax
  80074e:	50                   	push   %eax
  80074f:	e8 84 fc ff ff       	call   8003d8 <getuint>
  800754:	83 c4 10             	add    $0x10,%esp
  800757:	89 45 f0             	mov    %eax,-0x10(%ebp)
  80075a:	89 55 f4             	mov    %edx,-0xc(%ebp)
			base = 10;
  80075d:	c7 45 ec 0a 00 00 00 	movl   $0xa,-0x14(%ebp)
			goto number;
  800764:	e9 98 00 00 00       	jmp    800801 <vprintfmt+0x363>

		// (unsigned) octal
		case 'o':
			// Replace this with your code.
			putch('X', putdat);
  800769:	83 ec 08             	sub    $0x8,%esp
  80076c:	ff 75 0c             	pushl  0xc(%ebp)
  80076f:	6a 58                	push   $0x58
  800771:	8b 45 08             	mov    0x8(%ebp),%eax
  800774:	ff d0                	call   *%eax
  800776:	83 c4 10             	add    $0x10,%esp
			putch('X', putdat);
  800779:	83 ec 08             	sub    $0x8,%esp
  80077c:	ff 75 0c             	pushl  0xc(%ebp)
  80077f:	6a 58                	push   $0x58
  800781:	8b 45 08             	mov    0x8(%ebp),%eax
  800784:	ff d0                	call   *%eax
  800786:	83 c4 10             	add    $0x10,%esp
			putch('X', putdat);
  800789:	83 ec 08             	sub    $0x8,%esp
  80078c:	ff 75 0c             	pushl  0xc(%ebp)
  80078f:	6a 58                	push   $0x58
  800791:	8b 45 08             	mov    0x8(%ebp),%eax
  800794:	ff d0                	call   *%eax
  800796:	83 c4 10             	add    $0x10,%esp
			break;
  800799:	e9 ce 00 00 00       	jmp    80086c <vprintfmt+0x3ce>

		// pointer
		case 'p':
			putch('0', putdat);
  80079e:	83 ec 08             	sub    $0x8,%esp
  8007a1:	ff 75 0c             	pushl  0xc(%ebp)
  8007a4:	6a 30                	push   $0x30
  8007a6:	8b 45 08             	mov    0x8(%ebp),%eax
  8007a9:	ff d0                	call   *%eax
  8007ab:	83 c4 10             	add    $0x10,%esp
			putch('x', putdat);
  8007ae:	83 ec 08             	sub    $0x8,%esp
  8007b1:	ff 75 0c             	pushl  0xc(%ebp)
  8007b4:	6a 78                	push   $0x78
  8007b6:	8b 45 08             	mov    0x8(%ebp),%eax
  8007b9:	ff d0                	call   *%eax
  8007bb:	83 c4 10             	add    $0x10,%esp
			num = (unsigned long long)
				(uint32) va_arg(ap, void *);
  8007be:	8b 45 14             	mov    0x14(%ebp),%eax
  8007c1:	83 c0 04             	add    $0x4,%eax
  8007c4:	89 45 14             	mov    %eax,0x14(%ebp)
  8007c7:	8b 45 14             	mov    0x14(%ebp),%eax
  8007ca:	83 e8 04             	sub    $0x4,%eax
  8007cd:	8b 00                	mov    (%eax),%eax

		// pointer
		case 'p':
			putch('0', putdat);
			putch('x', putdat);
			num = (unsigned long long)
  8007cf:	89 45 f0             	mov    %eax,-0x10(%ebp)
  8007d2:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
				(uint32) va_arg(ap, void *);
			base = 16;
  8007d9:	c7 45 ec 10 00 00 00 	movl   $0x10,-0x14(%ebp)
			goto number;
  8007e0:	eb 1f                	jmp    800801 <vprintfmt+0x363>

		// (unsigned) hexadecimal
		case 'x':
			num = getuint(&ap, lflag);
  8007e2:	83 ec 08             	sub    $0x8,%esp
  8007e5:	ff 75 e8             	pushl  -0x18(%ebp)
  8007e8:	8d 45 14             	lea    0x14(%ebp),%eax
  8007eb:	50                   	push   %eax
  8007ec:	e8 e7 fb ff ff       	call   8003d8 <getuint>
  8007f1:	83 c4 10             	add    $0x10,%esp
  8007f4:	89 45 f0             	mov    %eax,-0x10(%ebp)
  8007f7:	89 55 f4             	mov    %edx,-0xc(%ebp)
			base = 16;
  8007fa:	c7 45 ec 10 00 00 00 	movl   $0x10,-0x14(%ebp)
		number:
			printnum(putch, putdat, num, base, width, padc);
  800801:	0f be 55 db          	movsbl -0x25(%ebp),%edx
  800805:	8b 45 ec             	mov    -0x14(%ebp),%eax
  800808:	83 ec 04             	sub    $0x4,%esp
  80080b:	52                   	push   %edx
  80080c:	ff 75 e4             	pushl  -0x1c(%ebp)
  80080f:	50                   	push   %eax
  800810:	ff 75 f4             	pushl  -0xc(%ebp)
  800813:	ff 75 f0             	pushl  -0x10(%ebp)
  800816:	ff 75 0c             	pushl  0xc(%ebp)
  800819:	ff 75 08             	pushl  0x8(%ebp)
  80081c:	e8 00 fb ff ff       	call   800321 <printnum>
  800821:	83 c4 20             	add    $0x20,%esp
			break;
  800824:	eb 46                	jmp    80086c <vprintfmt+0x3ce>

		// escaped '%' character
		case '%':
			putch(ch, putdat);
  800826:	83 ec 08             	sub    $0x8,%esp
  800829:	ff 75 0c             	pushl  0xc(%ebp)
  80082c:	53                   	push   %ebx
  80082d:	8b 45 08             	mov    0x8(%ebp),%eax
  800830:	ff d0                	call   *%eax
  800832:	83 c4 10             	add    $0x10,%esp
			break;
  800835:	eb 35                	jmp    80086c <vprintfmt+0x3ce>

		/**********************************/
		/*2023*/
		// DON'T Print Program Name & UD
		case '~':
			printProgName = 0;
  800837:	c6 05 08 30 80 00 00 	movb   $0x0,0x803008
			break;
  80083e:	eb 2c                	jmp    80086c <vprintfmt+0x3ce>
		// Print Program Name & UD
		case '@':
			printProgName = 1;
  800840:	c6 05 08 30 80 00 01 	movb   $0x1,0x803008
			break;
  800847:	eb 23                	jmp    80086c <vprintfmt+0x3ce>
		/**********************************/

		// unrecognized escape sequence - just print it literally
		default:
			putch('%', putdat);
  800849:	83 ec 08             	sub    $0x8,%esp
  80084c:	ff 75 0c             	pushl  0xc(%ebp)
  80084f:	6a 25                	push   $0x25
  800851:	8b 45 08             	mov    0x8(%ebp),%eax
  800854:	ff d0                	call   *%eax
  800856:	83 c4 10             	add    $0x10,%esp
			for (fmt--; fmt[-1] != '%'; fmt--)
  800859:	ff 4d 10             	decl   0x10(%ebp)
  80085c:	eb 03                	jmp    800861 <vprintfmt+0x3c3>
  80085e:	ff 4d 10             	decl   0x10(%ebp)
  800861:	8b 45 10             	mov    0x10(%ebp),%eax
  800864:	48                   	dec    %eax
  800865:	8a 00                	mov    (%eax),%al
  800867:	3c 25                	cmp    $0x25,%al
  800869:	75 f3                	jne    80085e <vprintfmt+0x3c0>
				/* do nothing */;
			break;
  80086b:	90                   	nop
		}
	}
  80086c:	e9 35 fc ff ff       	jmp    8004a6 <vprintfmt+0x8>
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
			if (ch == '\0')
				return;
  800871:	90                   	nop
			for (fmt--; fmt[-1] != '%'; fmt--)
				/* do nothing */;
			break;
		}
	}
}
  800872:	8d 65 f8             	lea    -0x8(%ebp),%esp
  800875:	5b                   	pop    %ebx
  800876:	5e                   	pop    %esi
  800877:	5d                   	pop    %ebp
  800878:	c3                   	ret    

00800879 <printfmt>:

void
printfmt(void (*putch)(int, void*), void *putdat, const char *fmt, ...)
{
  800879:	55                   	push   %ebp
  80087a:	89 e5                	mov    %esp,%ebp
  80087c:	83 ec 18             	sub    $0x18,%esp
	va_list ap;

	va_start(ap, fmt);
  80087f:	8d 45 10             	lea    0x10(%ebp),%eax
  800882:	83 c0 04             	add    $0x4,%eax
  800885:	89 45 f4             	mov    %eax,-0xc(%ebp)
	vprintfmt(putch, putdat, fmt, ap);
  800888:	8b 45 10             	mov    0x10(%ebp),%eax
  80088b:	ff 75 f4             	pushl  -0xc(%ebp)
  80088e:	50                   	push   %eax
  80088f:	ff 75 0c             	pushl  0xc(%ebp)
  800892:	ff 75 08             	pushl  0x8(%ebp)
  800895:	e8 04 fc ff ff       	call   80049e <vprintfmt>
  80089a:	83 c4 10             	add    $0x10,%esp
	va_end(ap);
}
  80089d:	90                   	nop
  80089e:	c9                   	leave  
  80089f:	c3                   	ret    

008008a0 <sprintputch>:
	int cnt;
};

static void
sprintputch(int ch, struct sprintbuf *b)
{
  8008a0:	55                   	push   %ebp
  8008a1:	89 e5                	mov    %esp,%ebp
	b->cnt++;
  8008a3:	8b 45 0c             	mov    0xc(%ebp),%eax
  8008a6:	8b 40 08             	mov    0x8(%eax),%eax
  8008a9:	8d 50 01             	lea    0x1(%eax),%edx
  8008ac:	8b 45 0c             	mov    0xc(%ebp),%eax
  8008af:	89 50 08             	mov    %edx,0x8(%eax)
	if (b->buf < b->ebuf)
  8008b2:	8b 45 0c             	mov    0xc(%ebp),%eax
  8008b5:	8b 10                	mov    (%eax),%edx
  8008b7:	8b 45 0c             	mov    0xc(%ebp),%eax
  8008ba:	8b 40 04             	mov    0x4(%eax),%eax
  8008bd:	39 c2                	cmp    %eax,%edx
  8008bf:	73 12                	jae    8008d3 <sprintputch+0x33>
		*b->buf++ = ch;
  8008c1:	8b 45 0c             	mov    0xc(%ebp),%eax
  8008c4:	8b 00                	mov    (%eax),%eax
  8008c6:	8d 48 01             	lea    0x1(%eax),%ecx
  8008c9:	8b 55 0c             	mov    0xc(%ebp),%edx
  8008cc:	89 0a                	mov    %ecx,(%edx)
  8008ce:	8b 55 08             	mov    0x8(%ebp),%edx
  8008d1:	88 10                	mov    %dl,(%eax)
}
  8008d3:	90                   	nop
  8008d4:	5d                   	pop    %ebp
  8008d5:	c3                   	ret    

008008d6 <vsnprintf>:

int
vsnprintf(char *buf, int n, const char *fmt, va_list ap)
{
  8008d6:	55                   	push   %ebp
  8008d7:	89 e5                	mov    %esp,%ebp
  8008d9:	83 ec 18             	sub    $0x18,%esp
	struct sprintbuf b = {buf, buf+n-1, 0};
  8008dc:	8b 45 08             	mov    0x8(%ebp),%eax
  8008df:	89 45 ec             	mov    %eax,-0x14(%ebp)
  8008e2:	8b 45 0c             	mov    0xc(%ebp),%eax
  8008e5:	8d 50 ff             	lea    -0x1(%eax),%edx
  8008e8:	8b 45 08             	mov    0x8(%ebp),%eax
  8008eb:	01 d0                	add    %edx,%eax
  8008ed:	89 45 f0             	mov    %eax,-0x10(%ebp)
  8008f0:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)

	if (buf == NULL || n < 1)
  8008f7:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  8008fb:	74 06                	je     800903 <vsnprintf+0x2d>
  8008fd:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800901:	7f 07                	jg     80090a <vsnprintf+0x34>
		return -E_INVAL;
  800903:	b8 03 00 00 00       	mov    $0x3,%eax
  800908:	eb 20                	jmp    80092a <vsnprintf+0x54>

	// print the string to the buffer
	vprintfmt((void*)sprintputch, &b, fmt, ap);
  80090a:	ff 75 14             	pushl  0x14(%ebp)
  80090d:	ff 75 10             	pushl  0x10(%ebp)
  800910:	8d 45 ec             	lea    -0x14(%ebp),%eax
  800913:	50                   	push   %eax
  800914:	68 a0 08 80 00       	push   $0x8008a0
  800919:	e8 80 fb ff ff       	call   80049e <vprintfmt>
  80091e:	83 c4 10             	add    $0x10,%esp

	// null terminate the buffer
	*b.buf = '\0';
  800921:	8b 45 ec             	mov    -0x14(%ebp),%eax
  800924:	c6 00 00             	movb   $0x0,(%eax)

	return b.cnt;
  800927:	8b 45 f4             	mov    -0xc(%ebp),%eax
}
  80092a:	c9                   	leave  
  80092b:	c3                   	ret    

0080092c <snprintf>:

int
snprintf(char *buf, int n, const char *fmt, ...)
{
  80092c:	55                   	push   %ebp
  80092d:	89 e5                	mov    %esp,%ebp
  80092f:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int rc;

	va_start(ap, fmt);
  800932:	8d 45 10             	lea    0x10(%ebp),%eax
  800935:	83 c0 04             	add    $0x4,%eax
  800938:	89 45 f4             	mov    %eax,-0xc(%ebp)
	rc = vsnprintf(buf, n, fmt, ap);
  80093b:	8b 45 10             	mov    0x10(%ebp),%eax
  80093e:	ff 75 f4             	pushl  -0xc(%ebp)
  800941:	50                   	push   %eax
  800942:	ff 75 0c             	pushl  0xc(%ebp)
  800945:	ff 75 08             	pushl  0x8(%ebp)
  800948:	e8 89 ff ff ff       	call   8008d6 <vsnprintf>
  80094d:	83 c4 10             	add    $0x10,%esp
  800950:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);

	return rc;
  800953:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  800956:	c9                   	leave  
  800957:	c3                   	ret    

00800958 <strlen>:
#include <inc/string.h>
#include <inc/assert.h>

int
strlen(const char *s)
{
  800958:	55                   	push   %ebp
  800959:	89 e5                	mov    %esp,%ebp
  80095b:	83 ec 10             	sub    $0x10,%esp
	int n;

	for (n = 0; *s != '\0'; s++)
  80095e:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  800965:	eb 06                	jmp    80096d <strlen+0x15>
		n++;
  800967:	ff 45 fc             	incl   -0x4(%ebp)
int
strlen(const char *s)
{
	int n;

	for (n = 0; *s != '\0'; s++)
  80096a:	ff 45 08             	incl   0x8(%ebp)
  80096d:	8b 45 08             	mov    0x8(%ebp),%eax
  800970:	8a 00                	mov    (%eax),%al
  800972:	84 c0                	test   %al,%al
  800974:	75 f1                	jne    800967 <strlen+0xf>
		n++;
	return n;
  800976:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  800979:	c9                   	leave  
  80097a:	c3                   	ret    

0080097b <strnlen>:

int
strnlen(const char *s, uint32 size)
{
  80097b:	55                   	push   %ebp
  80097c:	89 e5                	mov    %esp,%ebp
  80097e:	83 ec 10             	sub    $0x10,%esp
	int n;

	for (n = 0; size > 0 && *s != '\0'; s++, size--)
  800981:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  800988:	eb 09                	jmp    800993 <strnlen+0x18>
		n++;
  80098a:	ff 45 fc             	incl   -0x4(%ebp)
int
strnlen(const char *s, uint32 size)
{
	int n;

	for (n = 0; size > 0 && *s != '\0'; s++, size--)
  80098d:	ff 45 08             	incl   0x8(%ebp)
  800990:	ff 4d 0c             	decl   0xc(%ebp)
  800993:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800997:	74 09                	je     8009a2 <strnlen+0x27>
  800999:	8b 45 08             	mov    0x8(%ebp),%eax
  80099c:	8a 00                	mov    (%eax),%al
  80099e:	84 c0                	test   %al,%al
  8009a0:	75 e8                	jne    80098a <strnlen+0xf>
		n++;
	return n;
  8009a2:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  8009a5:	c9                   	leave  
  8009a6:	c3                   	ret    

008009a7 <strcpy>:

char *
strcpy(char *dst, const char *src)
{
  8009a7:	55                   	push   %ebp
  8009a8:	89 e5                	mov    %esp,%ebp
  8009aa:	83 ec 10             	sub    $0x10,%esp
	char *ret;

	ret = dst;
  8009ad:	8b 45 08             	mov    0x8(%ebp),%eax
  8009b0:	89 45 fc             	mov    %eax,-0x4(%ebp)
	while ((*dst++ = *src++) != '\0')
  8009b3:	90                   	nop
  8009b4:	8b 45 08             	mov    0x8(%ebp),%eax
  8009b7:	8d 50 01             	lea    0x1(%eax),%edx
  8009ba:	89 55 08             	mov    %edx,0x8(%ebp)
  8009bd:	8b 55 0c             	mov    0xc(%ebp),%edx
  8009c0:	8d 4a 01             	lea    0x1(%edx),%ecx
  8009c3:	89 4d 0c             	mov    %ecx,0xc(%ebp)
  8009c6:	8a 12                	mov    (%edx),%dl
  8009c8:	88 10                	mov    %dl,(%eax)
  8009ca:	8a 00                	mov    (%eax),%al
  8009cc:	84 c0                	test   %al,%al
  8009ce:	75 e4                	jne    8009b4 <strcpy+0xd>
		/* do nothing */;
	return ret;
  8009d0:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  8009d3:	c9                   	leave  
  8009d4:	c3                   	ret    

008009d5 <strncpy>:

char *
strncpy(char *dst, const char *src, uint32 size) {
  8009d5:	55                   	push   %ebp
  8009d6:	89 e5                	mov    %esp,%ebp
  8009d8:	83 ec 10             	sub    $0x10,%esp
	uint32 i;
	char *ret;

	ret = dst;
  8009db:	8b 45 08             	mov    0x8(%ebp),%eax
  8009de:	89 45 f8             	mov    %eax,-0x8(%ebp)
	for (i = 0; i < size; i++) {
  8009e1:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  8009e8:	eb 1f                	jmp    800a09 <strncpy+0x34>
		*dst++ = *src;
  8009ea:	8b 45 08             	mov    0x8(%ebp),%eax
  8009ed:	8d 50 01             	lea    0x1(%eax),%edx
  8009f0:	89 55 08             	mov    %edx,0x8(%ebp)
  8009f3:	8b 55 0c             	mov    0xc(%ebp),%edx
  8009f6:	8a 12                	mov    (%edx),%dl
  8009f8:	88 10                	mov    %dl,(%eax)
		// If strlen(src) < size, null-pad 'dst' out to 'size' chars
		if (*src != '\0')
  8009fa:	8b 45 0c             	mov    0xc(%ebp),%eax
  8009fd:	8a 00                	mov    (%eax),%al
  8009ff:	84 c0                	test   %al,%al
  800a01:	74 03                	je     800a06 <strncpy+0x31>
			src++;
  800a03:	ff 45 0c             	incl   0xc(%ebp)
strncpy(char *dst, const char *src, uint32 size) {
	uint32 i;
	char *ret;

	ret = dst;
	for (i = 0; i < size; i++) {
  800a06:	ff 45 fc             	incl   -0x4(%ebp)
  800a09:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800a0c:	3b 45 10             	cmp    0x10(%ebp),%eax
  800a0f:	72 d9                	jb     8009ea <strncpy+0x15>
		*dst++ = *src;
		// If strlen(src) < size, null-pad 'dst' out to 'size' chars
		if (*src != '\0')
			src++;
	}
	return ret;
  800a11:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  800a14:	c9                   	leave  
  800a15:	c3                   	ret    

00800a16 <strlcpy>:

uint32
strlcpy(char *dst, const char *src, uint32 size)
{
  800a16:	55                   	push   %ebp
  800a17:	89 e5                	mov    %esp,%ebp
  800a19:	83 ec 10             	sub    $0x10,%esp
	char *dst_in;

	dst_in = dst;
  800a1c:	8b 45 08             	mov    0x8(%ebp),%eax
  800a1f:	89 45 fc             	mov    %eax,-0x4(%ebp)
	if (size > 0) {
  800a22:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800a26:	74 30                	je     800a58 <strlcpy+0x42>
		while (--size > 0 && *src != '\0')
  800a28:	eb 16                	jmp    800a40 <strlcpy+0x2a>
			*dst++ = *src++;
  800a2a:	8b 45 08             	mov    0x8(%ebp),%eax
  800a2d:	8d 50 01             	lea    0x1(%eax),%edx
  800a30:	89 55 08             	mov    %edx,0x8(%ebp)
  800a33:	8b 55 0c             	mov    0xc(%ebp),%edx
  800a36:	8d 4a 01             	lea    0x1(%edx),%ecx
  800a39:	89 4d 0c             	mov    %ecx,0xc(%ebp)
  800a3c:	8a 12                	mov    (%edx),%dl
  800a3e:	88 10                	mov    %dl,(%eax)
{
	char *dst_in;

	dst_in = dst;
	if (size > 0) {
		while (--size > 0 && *src != '\0')
  800a40:	ff 4d 10             	decl   0x10(%ebp)
  800a43:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800a47:	74 09                	je     800a52 <strlcpy+0x3c>
  800a49:	8b 45 0c             	mov    0xc(%ebp),%eax
  800a4c:	8a 00                	mov    (%eax),%al
  800a4e:	84 c0                	test   %al,%al
  800a50:	75 d8                	jne    800a2a <strlcpy+0x14>
			*dst++ = *src++;
		*dst = '\0';
  800a52:	8b 45 08             	mov    0x8(%ebp),%eax
  800a55:	c6 00 00             	movb   $0x0,(%eax)
	}
	return dst - dst_in;
  800a58:	8b 55 08             	mov    0x8(%ebp),%edx
  800a5b:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800a5e:	29 c2                	sub    %eax,%edx
  800a60:	89 d0                	mov    %edx,%eax
}
  800a62:	c9                   	leave  
  800a63:	c3                   	ret    

00800a64 <strcmp>:

int
strcmp(const char *p, const char *q)
{
  800a64:	55                   	push   %ebp
  800a65:	89 e5                	mov    %esp,%ebp
	while (*p && *p == *q)
  800a67:	eb 06                	jmp    800a6f <strcmp+0xb>
		p++, q++;
  800a69:	ff 45 08             	incl   0x8(%ebp)
  800a6c:	ff 45 0c             	incl   0xc(%ebp)
}

int
strcmp(const char *p, const char *q)
{
	while (*p && *p == *q)
  800a6f:	8b 45 08             	mov    0x8(%ebp),%eax
  800a72:	8a 00                	mov    (%eax),%al
  800a74:	84 c0                	test   %al,%al
  800a76:	74 0e                	je     800a86 <strcmp+0x22>
  800a78:	8b 45 08             	mov    0x8(%ebp),%eax
  800a7b:	8a 10                	mov    (%eax),%dl
  800a7d:	8b 45 0c             	mov    0xc(%ebp),%eax
  800a80:	8a 00                	mov    (%eax),%al
  800a82:	38 c2                	cmp    %al,%dl
  800a84:	74 e3                	je     800a69 <strcmp+0x5>
		p++, q++;
	return (int) ((unsigned char) *p - (unsigned char) *q);
  800a86:	8b 45 08             	mov    0x8(%ebp),%eax
  800a89:	8a 00                	mov    (%eax),%al
  800a8b:	0f b6 d0             	movzbl %al,%edx
  800a8e:	8b 45 0c             	mov    0xc(%ebp),%eax
  800a91:	8a 00                	mov    (%eax),%al
  800a93:	0f b6 c0             	movzbl %al,%eax
  800a96:	29 c2                	sub    %eax,%edx
  800a98:	89 d0                	mov    %edx,%eax
}
  800a9a:	5d                   	pop    %ebp
  800a9b:	c3                   	ret    

00800a9c <strncmp>:

int
strncmp(const char *p, const char *q, uint32 n)
{
  800a9c:	55                   	push   %ebp
  800a9d:	89 e5                	mov    %esp,%ebp
	while (n > 0 && *p && *p == *q)
  800a9f:	eb 09                	jmp    800aaa <strncmp+0xe>
		n--, p++, q++;
  800aa1:	ff 4d 10             	decl   0x10(%ebp)
  800aa4:	ff 45 08             	incl   0x8(%ebp)
  800aa7:	ff 45 0c             	incl   0xc(%ebp)
}

int
strncmp(const char *p, const char *q, uint32 n)
{
	while (n > 0 && *p && *p == *q)
  800aaa:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800aae:	74 17                	je     800ac7 <strncmp+0x2b>
  800ab0:	8b 45 08             	mov    0x8(%ebp),%eax
  800ab3:	8a 00                	mov    (%eax),%al
  800ab5:	84 c0                	test   %al,%al
  800ab7:	74 0e                	je     800ac7 <strncmp+0x2b>
  800ab9:	8b 45 08             	mov    0x8(%ebp),%eax
  800abc:	8a 10                	mov    (%eax),%dl
  800abe:	8b 45 0c             	mov    0xc(%ebp),%eax
  800ac1:	8a 00                	mov    (%eax),%al
  800ac3:	38 c2                	cmp    %al,%dl
  800ac5:	74 da                	je     800aa1 <strncmp+0x5>
		n--, p++, q++;
	if (n == 0)
  800ac7:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800acb:	75 07                	jne    800ad4 <strncmp+0x38>
		return 0;
  800acd:	b8 00 00 00 00       	mov    $0x0,%eax
  800ad2:	eb 14                	jmp    800ae8 <strncmp+0x4c>
	else
		return (int) ((unsigned char) *p - (unsigned char) *q);
  800ad4:	8b 45 08             	mov    0x8(%ebp),%eax
  800ad7:	8a 00                	mov    (%eax),%al
  800ad9:	0f b6 d0             	movzbl %al,%edx
  800adc:	8b 45 0c             	mov    0xc(%ebp),%eax
  800adf:	8a 00                	mov    (%eax),%al
  800ae1:	0f b6 c0             	movzbl %al,%eax
  800ae4:	29 c2                	sub    %eax,%edx
  800ae6:	89 d0                	mov    %edx,%eax
}
  800ae8:	5d                   	pop    %ebp
  800ae9:	c3                   	ret    

00800aea <strchr>:

// Return a pointer to the first occurrence of 'c' in 's',
// or a null pointer if the string has no 'c'.
char *
strchr(const char *s, char c)
{
  800aea:	55                   	push   %ebp
  800aeb:	89 e5                	mov    %esp,%ebp
  800aed:	83 ec 04             	sub    $0x4,%esp
  800af0:	8b 45 0c             	mov    0xc(%ebp),%eax
  800af3:	88 45 fc             	mov    %al,-0x4(%ebp)
	for (; *s; s++)
  800af6:	eb 12                	jmp    800b0a <strchr+0x20>
		if (*s == c)
  800af8:	8b 45 08             	mov    0x8(%ebp),%eax
  800afb:	8a 00                	mov    (%eax),%al
  800afd:	3a 45 fc             	cmp    -0x4(%ebp),%al
  800b00:	75 05                	jne    800b07 <strchr+0x1d>
			return (char *) s;
  800b02:	8b 45 08             	mov    0x8(%ebp),%eax
  800b05:	eb 11                	jmp    800b18 <strchr+0x2e>
// Return a pointer to the first occurrence of 'c' in 's',
// or a null pointer if the string has no 'c'.
char *
strchr(const char *s, char c)
{
	for (; *s; s++)
  800b07:	ff 45 08             	incl   0x8(%ebp)
  800b0a:	8b 45 08             	mov    0x8(%ebp),%eax
  800b0d:	8a 00                	mov    (%eax),%al
  800b0f:	84 c0                	test   %al,%al
  800b11:	75 e5                	jne    800af8 <strchr+0xe>
		if (*s == c)
			return (char *) s;
	return 0;
  800b13:	b8 00 00 00 00       	mov    $0x0,%eax
}
  800b18:	c9                   	leave  
  800b19:	c3                   	ret    

00800b1a <strfind>:

// Return a pointer to the first occurrence of 'c' in 's',
// or a pointer to the string-ending null character if the string has no 'c'.
char *
strfind(const char *s, char c)
{
  800b1a:	55                   	push   %ebp
  800b1b:	89 e5                	mov    %esp,%ebp
  800b1d:	83 ec 04             	sub    $0x4,%esp
  800b20:	8b 45 0c             	mov    0xc(%ebp),%eax
  800b23:	88 45 fc             	mov    %al,-0x4(%ebp)
	for (; *s; s++)
  800b26:	eb 0d                	jmp    800b35 <strfind+0x1b>
		if (*s == c)
  800b28:	8b 45 08             	mov    0x8(%ebp),%eax
  800b2b:	8a 00                	mov    (%eax),%al
  800b2d:	3a 45 fc             	cmp    -0x4(%ebp),%al
  800b30:	74 0e                	je     800b40 <strfind+0x26>
// Return a pointer to the first occurrence of 'c' in 's',
// or a pointer to the string-ending null character if the string has no 'c'.
char *
strfind(const char *s, char c)
{
	for (; *s; s++)
  800b32:	ff 45 08             	incl   0x8(%ebp)
  800b35:	8b 45 08             	mov    0x8(%ebp),%eax
  800b38:	8a 00                	mov    (%eax),%al
  800b3a:	84 c0                	test   %al,%al
  800b3c:	75 ea                	jne    800b28 <strfind+0xe>
  800b3e:	eb 01                	jmp    800b41 <strfind+0x27>
		if (*s == c)
			break;
  800b40:	90                   	nop
	return (char *) s;
  800b41:	8b 45 08             	mov    0x8(%ebp),%eax
}
  800b44:	c9                   	leave  
  800b45:	c3                   	ret    

00800b46 <memset>:


void *
memset(void *v, int c, uint32 n)
{
  800b46:	55                   	push   %ebp
  800b47:	89 e5                	mov    %esp,%ebp
  800b49:	83 ec 10             	sub    $0x10,%esp
	char *p;
	int m;

	p = v;
  800b4c:	8b 45 08             	mov    0x8(%ebp),%eax
  800b4f:	89 45 fc             	mov    %eax,-0x4(%ebp)
	m = n;
  800b52:	8b 45 10             	mov    0x10(%ebp),%eax
  800b55:	89 45 f8             	mov    %eax,-0x8(%ebp)
	while (--m >= 0)
  800b58:	eb 0e                	jmp    800b68 <memset+0x22>
		*p++ = c;
  800b5a:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800b5d:	8d 50 01             	lea    0x1(%eax),%edx
  800b60:	89 55 fc             	mov    %edx,-0x4(%ebp)
  800b63:	8b 55 0c             	mov    0xc(%ebp),%edx
  800b66:	88 10                	mov    %dl,(%eax)
	char *p;
	int m;

	p = v;
	m = n;
	while (--m >= 0)
  800b68:	ff 4d f8             	decl   -0x8(%ebp)
  800b6b:	83 7d f8 00          	cmpl   $0x0,-0x8(%ebp)
  800b6f:	79 e9                	jns    800b5a <memset+0x14>
		*p++ = c;

	return v;
  800b71:	8b 45 08             	mov    0x8(%ebp),%eax
}
  800b74:	c9                   	leave  
  800b75:	c3                   	ret    

00800b76 <memcpy>:

void *
memcpy(void *dst, const void *src, uint32 n)
{
  800b76:	55                   	push   %ebp
  800b77:	89 e5                	mov    %esp,%ebp
  800b79:	83 ec 10             	sub    $0x10,%esp
	const char *s;
	char *d;

	s = src;
  800b7c:	8b 45 0c             	mov    0xc(%ebp),%eax
  800b7f:	89 45 fc             	mov    %eax,-0x4(%ebp)
	d = dst;
  800b82:	8b 45 08             	mov    0x8(%ebp),%eax
  800b85:	89 45 f8             	mov    %eax,-0x8(%ebp)
	while (n-- > 0)
  800b88:	eb 16                	jmp    800ba0 <memcpy+0x2a>
		*d++ = *s++;
  800b8a:	8b 45 f8             	mov    -0x8(%ebp),%eax
  800b8d:	8d 50 01             	lea    0x1(%eax),%edx
  800b90:	89 55 f8             	mov    %edx,-0x8(%ebp)
  800b93:	8b 55 fc             	mov    -0x4(%ebp),%edx
  800b96:	8d 4a 01             	lea    0x1(%edx),%ecx
  800b99:	89 4d fc             	mov    %ecx,-0x4(%ebp)
  800b9c:	8a 12                	mov    (%edx),%dl
  800b9e:	88 10                	mov    %dl,(%eax)
	const char *s;
	char *d;

	s = src;
	d = dst;
	while (n-- > 0)
  800ba0:	8b 45 10             	mov    0x10(%ebp),%eax
  800ba3:	8d 50 ff             	lea    -0x1(%eax),%edx
  800ba6:	89 55 10             	mov    %edx,0x10(%ebp)
  800ba9:	85 c0                	test   %eax,%eax
  800bab:	75 dd                	jne    800b8a <memcpy+0x14>
		*d++ = *s++;

	return dst;
  800bad:	8b 45 08             	mov    0x8(%ebp),%eax
}
  800bb0:	c9                   	leave  
  800bb1:	c3                   	ret    

00800bb2 <memmove>:

void *
memmove(void *dst, const void *src, uint32 n)
{
  800bb2:	55                   	push   %ebp
  800bb3:	89 e5                	mov    %esp,%ebp
  800bb5:	83 ec 10             	sub    $0x10,%esp
	const char *s;
	char *d;

	s = src;
  800bb8:	8b 45 0c             	mov    0xc(%ebp),%eax
  800bbb:	89 45 fc             	mov    %eax,-0x4(%ebp)
	d = dst;
  800bbe:	8b 45 08             	mov    0x8(%ebp),%eax
  800bc1:	89 45 f8             	mov    %eax,-0x8(%ebp)
	if (s < d && s + n > d) {
  800bc4:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800bc7:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  800bca:	73 50                	jae    800c1c <memmove+0x6a>
  800bcc:	8b 55 fc             	mov    -0x4(%ebp),%edx
  800bcf:	8b 45 10             	mov    0x10(%ebp),%eax
  800bd2:	01 d0                	add    %edx,%eax
  800bd4:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  800bd7:	76 43                	jbe    800c1c <memmove+0x6a>
		s += n;
  800bd9:	8b 45 10             	mov    0x10(%ebp),%eax
  800bdc:	01 45 fc             	add    %eax,-0x4(%ebp)
		d += n;
  800bdf:	8b 45 10             	mov    0x10(%ebp),%eax
  800be2:	01 45 f8             	add    %eax,-0x8(%ebp)
		while (n-- > 0)
  800be5:	eb 10                	jmp    800bf7 <memmove+0x45>
			*--d = *--s;
  800be7:	ff 4d f8             	decl   -0x8(%ebp)
  800bea:	ff 4d fc             	decl   -0x4(%ebp)
  800bed:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800bf0:	8a 10                	mov    (%eax),%dl
  800bf2:	8b 45 f8             	mov    -0x8(%ebp),%eax
  800bf5:	88 10                	mov    %dl,(%eax)
	s = src;
	d = dst;
	if (s < d && s + n > d) {
		s += n;
		d += n;
		while (n-- > 0)
  800bf7:	8b 45 10             	mov    0x10(%ebp),%eax
  800bfa:	8d 50 ff             	lea    -0x1(%eax),%edx
  800bfd:	89 55 10             	mov    %edx,0x10(%ebp)
  800c00:	85 c0                	test   %eax,%eax
  800c02:	75 e3                	jne    800be7 <memmove+0x35>
	const char *s;
	char *d;

	s = src;
	d = dst;
	if (s < d && s + n > d) {
  800c04:	eb 23                	jmp    800c29 <memmove+0x77>
		d += n;
		while (n-- > 0)
			*--d = *--s;
	} else
		while (n-- > 0)
			*d++ = *s++;
  800c06:	8b 45 f8             	mov    -0x8(%ebp),%eax
  800c09:	8d 50 01             	lea    0x1(%eax),%edx
  800c0c:	89 55 f8             	mov    %edx,-0x8(%ebp)
  800c0f:	8b 55 fc             	mov    -0x4(%ebp),%edx
  800c12:	8d 4a 01             	lea    0x1(%edx),%ecx
  800c15:	89 4d fc             	mov    %ecx,-0x4(%ebp)
  800c18:	8a 12                	mov    (%edx),%dl
  800c1a:	88 10                	mov    %dl,(%eax)
		s += n;
		d += n;
		while (n-- > 0)
			*--d = *--s;
	} else
		while (n-- > 0)
  800c1c:	8b 45 10             	mov    0x10(%ebp),%eax
  800c1f:	8d 50 ff             	lea    -0x1(%eax),%edx
  800c22:	89 55 10             	mov    %edx,0x10(%ebp)
  800c25:	85 c0                	test   %eax,%eax
  800c27:	75 dd                	jne    800c06 <memmove+0x54>
			*d++ = *s++;

	return dst;
  800c29:	8b 45 08             	mov    0x8(%ebp),%eax
}
  800c2c:	c9                   	leave  
  800c2d:	c3                   	ret    

00800c2e <memcmp>:

int
memcmp(const void *v1, const void *v2, uint32 n)
{
  800c2e:	55                   	push   %ebp
  800c2f:	89 e5                	mov    %esp,%ebp
  800c31:	83 ec 10             	sub    $0x10,%esp
	const uint8 *s1 = (const uint8 *) v1;
  800c34:	8b 45 08             	mov    0x8(%ebp),%eax
  800c37:	89 45 fc             	mov    %eax,-0x4(%ebp)
	const uint8 *s2 = (const uint8 *) v2;
  800c3a:	8b 45 0c             	mov    0xc(%ebp),%eax
  800c3d:	89 45 f8             	mov    %eax,-0x8(%ebp)

	while (n-- > 0) {
  800c40:	eb 2a                	jmp    800c6c <memcmp+0x3e>
		if (*s1 != *s2)
  800c42:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800c45:	8a 10                	mov    (%eax),%dl
  800c47:	8b 45 f8             	mov    -0x8(%ebp),%eax
  800c4a:	8a 00                	mov    (%eax),%al
  800c4c:	38 c2                	cmp    %al,%dl
  800c4e:	74 16                	je     800c66 <memcmp+0x38>
			return (int) *s1 - (int) *s2;
  800c50:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800c53:	8a 00                	mov    (%eax),%al
  800c55:	0f b6 d0             	movzbl %al,%edx
  800c58:	8b 45 f8             	mov    -0x8(%ebp),%eax
  800c5b:	8a 00                	mov    (%eax),%al
  800c5d:	0f b6 c0             	movzbl %al,%eax
  800c60:	29 c2                	sub    %eax,%edx
  800c62:	89 d0                	mov    %edx,%eax
  800c64:	eb 18                	jmp    800c7e <memcmp+0x50>
		s1++, s2++;
  800c66:	ff 45 fc             	incl   -0x4(%ebp)
  800c69:	ff 45 f8             	incl   -0x8(%ebp)
memcmp(const void *v1, const void *v2, uint32 n)
{
	const uint8 *s1 = (const uint8 *) v1;
	const uint8 *s2 = (const uint8 *) v2;

	while (n-- > 0) {
  800c6c:	8b 45 10             	mov    0x10(%ebp),%eax
  800c6f:	8d 50 ff             	lea    -0x1(%eax),%edx
  800c72:	89 55 10             	mov    %edx,0x10(%ebp)
  800c75:	85 c0                	test   %eax,%eax
  800c77:	75 c9                	jne    800c42 <memcmp+0x14>
		if (*s1 != *s2)
			return (int) *s1 - (int) *s2;
		s1++, s2++;
	}

	return 0;
  800c79:	b8 00 00 00 00       	mov    $0x0,%eax
}
  800c7e:	c9                   	leave  
  800c7f:	c3                   	ret    

00800c80 <memfind>:

void *
memfind(const void *s, int c, uint32 n)
{
  800c80:	55                   	push   %ebp
  800c81:	89 e5                	mov    %esp,%ebp
  800c83:	83 ec 10             	sub    $0x10,%esp
	const void *ends = (const char *) s + n;
  800c86:	8b 55 08             	mov    0x8(%ebp),%edx
  800c89:	8b 45 10             	mov    0x10(%ebp),%eax
  800c8c:	01 d0                	add    %edx,%eax
  800c8e:	89 45 fc             	mov    %eax,-0x4(%ebp)
	for (; s < ends; s++)
  800c91:	eb 15                	jmp    800ca8 <memfind+0x28>
		if (*(const unsigned char *) s == (unsigned char) c)
  800c93:	8b 45 08             	mov    0x8(%ebp),%eax
  800c96:	8a 00                	mov    (%eax),%al
  800c98:	0f b6 d0             	movzbl %al,%edx
  800c9b:	8b 45 0c             	mov    0xc(%ebp),%eax
  800c9e:	0f b6 c0             	movzbl %al,%eax
  800ca1:	39 c2                	cmp    %eax,%edx
  800ca3:	74 0d                	je     800cb2 <memfind+0x32>

void *
memfind(const void *s, int c, uint32 n)
{
	const void *ends = (const char *) s + n;
	for (; s < ends; s++)
  800ca5:	ff 45 08             	incl   0x8(%ebp)
  800ca8:	8b 45 08             	mov    0x8(%ebp),%eax
  800cab:	3b 45 fc             	cmp    -0x4(%ebp),%eax
  800cae:	72 e3                	jb     800c93 <memfind+0x13>
  800cb0:	eb 01                	jmp    800cb3 <memfind+0x33>
		if (*(const unsigned char *) s == (unsigned char) c)
			break;
  800cb2:	90                   	nop
	return (void *) s;
  800cb3:	8b 45 08             	mov    0x8(%ebp),%eax
}
  800cb6:	c9                   	leave  
  800cb7:	c3                   	ret    

00800cb8 <strtol>:

long
strtol(const char *s, char **endptr, int base)
{
  800cb8:	55                   	push   %ebp
  800cb9:	89 e5                	mov    %esp,%ebp
  800cbb:	83 ec 10             	sub    $0x10,%esp
	int neg = 0;
  800cbe:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	long val = 0;
  800cc5:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)

	// gobble initial whitespace
	while (*s == ' ' || *s == '\t')
  800ccc:	eb 03                	jmp    800cd1 <strtol+0x19>
		s++;
  800cce:	ff 45 08             	incl   0x8(%ebp)
{
	int neg = 0;
	long val = 0;

	// gobble initial whitespace
	while (*s == ' ' || *s == '\t')
  800cd1:	8b 45 08             	mov    0x8(%ebp),%eax
  800cd4:	8a 00                	mov    (%eax),%al
  800cd6:	3c 20                	cmp    $0x20,%al
  800cd8:	74 f4                	je     800cce <strtol+0x16>
  800cda:	8b 45 08             	mov    0x8(%ebp),%eax
  800cdd:	8a 00                	mov    (%eax),%al
  800cdf:	3c 09                	cmp    $0x9,%al
  800ce1:	74 eb                	je     800cce <strtol+0x16>
		s++;

	// plus/minus sign
	if (*s == '+')
  800ce3:	8b 45 08             	mov    0x8(%ebp),%eax
  800ce6:	8a 00                	mov    (%eax),%al
  800ce8:	3c 2b                	cmp    $0x2b,%al
  800cea:	75 05                	jne    800cf1 <strtol+0x39>
		s++;
  800cec:	ff 45 08             	incl   0x8(%ebp)
  800cef:	eb 13                	jmp    800d04 <strtol+0x4c>
	else if (*s == '-')
  800cf1:	8b 45 08             	mov    0x8(%ebp),%eax
  800cf4:	8a 00                	mov    (%eax),%al
  800cf6:	3c 2d                	cmp    $0x2d,%al
  800cf8:	75 0a                	jne    800d04 <strtol+0x4c>
		s++, neg = 1;
  800cfa:	ff 45 08             	incl   0x8(%ebp)
  800cfd:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)

	// hex or octal base prefix
	if ((base == 0 || base == 16) && (s[0] == '0' && s[1] == 'x'))
  800d04:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800d08:	74 06                	je     800d10 <strtol+0x58>
  800d0a:	83 7d 10 10          	cmpl   $0x10,0x10(%ebp)
  800d0e:	75 20                	jne    800d30 <strtol+0x78>
  800d10:	8b 45 08             	mov    0x8(%ebp),%eax
  800d13:	8a 00                	mov    (%eax),%al
  800d15:	3c 30                	cmp    $0x30,%al
  800d17:	75 17                	jne    800d30 <strtol+0x78>
  800d19:	8b 45 08             	mov    0x8(%ebp),%eax
  800d1c:	40                   	inc    %eax
  800d1d:	8a 00                	mov    (%eax),%al
  800d1f:	3c 78                	cmp    $0x78,%al
  800d21:	75 0d                	jne    800d30 <strtol+0x78>
		s += 2, base = 16;
  800d23:	83 45 08 02          	addl   $0x2,0x8(%ebp)
  800d27:	c7 45 10 10 00 00 00 	movl   $0x10,0x10(%ebp)
  800d2e:	eb 28                	jmp    800d58 <strtol+0xa0>
	else if (base == 0 && s[0] == '0')
  800d30:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800d34:	75 15                	jne    800d4b <strtol+0x93>
  800d36:	8b 45 08             	mov    0x8(%ebp),%eax
  800d39:	8a 00                	mov    (%eax),%al
  800d3b:	3c 30                	cmp    $0x30,%al
  800d3d:	75 0c                	jne    800d4b <strtol+0x93>
		s++, base = 8;
  800d3f:	ff 45 08             	incl   0x8(%ebp)
  800d42:	c7 45 10 08 00 00 00 	movl   $0x8,0x10(%ebp)
  800d49:	eb 0d                	jmp    800d58 <strtol+0xa0>
	else if (base == 0)
  800d4b:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800d4f:	75 07                	jne    800d58 <strtol+0xa0>
		base = 10;
  800d51:	c7 45 10 0a 00 00 00 	movl   $0xa,0x10(%ebp)

	// digits
	while (1) {
		int dig;

		if (*s >= '0' && *s <= '9')
  800d58:	8b 45 08             	mov    0x8(%ebp),%eax
  800d5b:	8a 00                	mov    (%eax),%al
  800d5d:	3c 2f                	cmp    $0x2f,%al
  800d5f:	7e 19                	jle    800d7a <strtol+0xc2>
  800d61:	8b 45 08             	mov    0x8(%ebp),%eax
  800d64:	8a 00                	mov    (%eax),%al
  800d66:	3c 39                	cmp    $0x39,%al
  800d68:	7f 10                	jg     800d7a <strtol+0xc2>
			dig = *s - '0';
  800d6a:	8b 45 08             	mov    0x8(%ebp),%eax
  800d6d:	8a 00                	mov    (%eax),%al
  800d6f:	0f be c0             	movsbl %al,%eax
  800d72:	83 e8 30             	sub    $0x30,%eax
  800d75:	89 45 f4             	mov    %eax,-0xc(%ebp)
  800d78:	eb 42                	jmp    800dbc <strtol+0x104>
		else if (*s >= 'a' && *s <= 'z')
  800d7a:	8b 45 08             	mov    0x8(%ebp),%eax
  800d7d:	8a 00                	mov    (%eax),%al
  800d7f:	3c 60                	cmp    $0x60,%al
  800d81:	7e 19                	jle    800d9c <strtol+0xe4>
  800d83:	8b 45 08             	mov    0x8(%ebp),%eax
  800d86:	8a 00                	mov    (%eax),%al
  800d88:	3c 7a                	cmp    $0x7a,%al
  800d8a:	7f 10                	jg     800d9c <strtol+0xe4>
			dig = *s - 'a' + 10;
  800d8c:	8b 45 08             	mov    0x8(%ebp),%eax
  800d8f:	8a 00                	mov    (%eax),%al
  800d91:	0f be c0             	movsbl %al,%eax
  800d94:	83 e8 57             	sub    $0x57,%eax
  800d97:	89 45 f4             	mov    %eax,-0xc(%ebp)
  800d9a:	eb 20                	jmp    800dbc <strtol+0x104>
		else if (*s >= 'A' && *s <= 'Z')
  800d9c:	8b 45 08             	mov    0x8(%ebp),%eax
  800d9f:	8a 00                	mov    (%eax),%al
  800da1:	3c 40                	cmp    $0x40,%al
  800da3:	7e 39                	jle    800dde <strtol+0x126>
  800da5:	8b 45 08             	mov    0x8(%ebp),%eax
  800da8:	8a 00                	mov    (%eax),%al
  800daa:	3c 5a                	cmp    $0x5a,%al
  800dac:	7f 30                	jg     800dde <strtol+0x126>
			dig = *s - 'A' + 10;
  800dae:	8b 45 08             	mov    0x8(%ebp),%eax
  800db1:	8a 00                	mov    (%eax),%al
  800db3:	0f be c0             	movsbl %al,%eax
  800db6:	83 e8 37             	sub    $0x37,%eax
  800db9:	89 45 f4             	mov    %eax,-0xc(%ebp)
		else
			break;
		if (dig >= base)
  800dbc:	8b 45 f4             	mov    -0xc(%ebp),%eax
  800dbf:	3b 45 10             	cmp    0x10(%ebp),%eax
  800dc2:	7d 19                	jge    800ddd <strtol+0x125>
			break;
		s++, val = (val * base) + dig;
  800dc4:	ff 45 08             	incl   0x8(%ebp)
  800dc7:	8b 45 f8             	mov    -0x8(%ebp),%eax
  800dca:	0f af 45 10          	imul   0x10(%ebp),%eax
  800dce:	89 c2                	mov    %eax,%edx
  800dd0:	8b 45 f4             	mov    -0xc(%ebp),%eax
  800dd3:	01 d0                	add    %edx,%eax
  800dd5:	89 45 f8             	mov    %eax,-0x8(%ebp)
		// we don't properly detect overflow!
	}
  800dd8:	e9 7b ff ff ff       	jmp    800d58 <strtol+0xa0>
		else if (*s >= 'A' && *s <= 'Z')
			dig = *s - 'A' + 10;
		else
			break;
		if (dig >= base)
			break;
  800ddd:	90                   	nop
		s++, val = (val * base) + dig;
		// we don't properly detect overflow!
	}

	if (endptr)
  800dde:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800de2:	74 08                	je     800dec <strtol+0x134>
		*endptr = (char *) s;
  800de4:	8b 45 0c             	mov    0xc(%ebp),%eax
  800de7:	8b 55 08             	mov    0x8(%ebp),%edx
  800dea:	89 10                	mov    %edx,(%eax)
	return (neg ? -val : val);
  800dec:	83 7d fc 00          	cmpl   $0x0,-0x4(%ebp)
  800df0:	74 07                	je     800df9 <strtol+0x141>
  800df2:	8b 45 f8             	mov    -0x8(%ebp),%eax
  800df5:	f7 d8                	neg    %eax
  800df7:	eb 03                	jmp    800dfc <strtol+0x144>
  800df9:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  800dfc:	c9                   	leave  
  800dfd:	c3                   	ret    

00800dfe <ltostr>:

void
ltostr(long value, char *str)
{
  800dfe:	55                   	push   %ebp
  800dff:	89 e5                	mov    %esp,%ebp
  800e01:	83 ec 20             	sub    $0x20,%esp
	int neg = 0;
  800e04:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	int s = 0 ;
  800e0b:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)

	// plus/minus sign
	if (value < 0)
  800e12:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  800e16:	79 13                	jns    800e2b <ltostr+0x2d>
	{
		neg = 1;
  800e18:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)
		str[0] = '-';
  800e1f:	8b 45 0c             	mov    0xc(%ebp),%eax
  800e22:	c6 00 2d             	movb   $0x2d,(%eax)
		value = value * -1 ;
  800e25:	f7 5d 08             	negl   0x8(%ebp)
		s++ ;
  800e28:	ff 45 f8             	incl   -0x8(%ebp)
	}
	do
	{
		int mod = value % 10 ;
  800e2b:	8b 45 08             	mov    0x8(%ebp),%eax
  800e2e:	b9 0a 00 00 00       	mov    $0xa,%ecx
  800e33:	99                   	cltd   
  800e34:	f7 f9                	idiv   %ecx
  800e36:	89 55 ec             	mov    %edx,-0x14(%ebp)
		str[s++] = mod + '0' ;
  800e39:	8b 45 f8             	mov    -0x8(%ebp),%eax
  800e3c:	8d 50 01             	lea    0x1(%eax),%edx
  800e3f:	89 55 f8             	mov    %edx,-0x8(%ebp)
  800e42:	89 c2                	mov    %eax,%edx
  800e44:	8b 45 0c             	mov    0xc(%ebp),%eax
  800e47:	01 d0                	add    %edx,%eax
  800e49:	8b 55 ec             	mov    -0x14(%ebp),%edx
  800e4c:	83 c2 30             	add    $0x30,%edx
  800e4f:	88 10                	mov    %dl,(%eax)
		value = value / 10 ;
  800e51:	8b 4d 08             	mov    0x8(%ebp),%ecx
  800e54:	b8 67 66 66 66       	mov    $0x66666667,%eax
  800e59:	f7 e9                	imul   %ecx
  800e5b:	c1 fa 02             	sar    $0x2,%edx
  800e5e:	89 c8                	mov    %ecx,%eax
  800e60:	c1 f8 1f             	sar    $0x1f,%eax
  800e63:	29 c2                	sub    %eax,%edx
  800e65:	89 d0                	mov    %edx,%eax
  800e67:	89 45 08             	mov    %eax,0x8(%ebp)
	/*2023 FIX el7 :)*/
	//} while (value % 10 != 0);
	} while (value != 0);
  800e6a:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  800e6e:	75 bb                	jne    800e2b <ltostr+0x2d>

	//reverse the string
	int start = 0 ;
  800e70:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	int end = s-1 ;
  800e77:	8b 45 f8             	mov    -0x8(%ebp),%eax
  800e7a:	48                   	dec    %eax
  800e7b:	89 45 f0             	mov    %eax,-0x10(%ebp)
	if (neg)
  800e7e:	83 7d fc 00          	cmpl   $0x0,-0x4(%ebp)
  800e82:	74 3d                	je     800ec1 <ltostr+0xc3>
		start = 1 ;
  800e84:	c7 45 f4 01 00 00 00 	movl   $0x1,-0xc(%ebp)
	while(start<end)
  800e8b:	eb 34                	jmp    800ec1 <ltostr+0xc3>
	{
		char tmp = str[start] ;
  800e8d:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800e90:	8b 45 0c             	mov    0xc(%ebp),%eax
  800e93:	01 d0                	add    %edx,%eax
  800e95:	8a 00                	mov    (%eax),%al
  800e97:	88 45 eb             	mov    %al,-0x15(%ebp)
		str[start] = str[end] ;
  800e9a:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800e9d:	8b 45 0c             	mov    0xc(%ebp),%eax
  800ea0:	01 c2                	add    %eax,%edx
  800ea2:	8b 4d f0             	mov    -0x10(%ebp),%ecx
  800ea5:	8b 45 0c             	mov    0xc(%ebp),%eax
  800ea8:	01 c8                	add    %ecx,%eax
  800eaa:	8a 00                	mov    (%eax),%al
  800eac:	88 02                	mov    %al,(%edx)
		str[end] = tmp;
  800eae:	8b 55 f0             	mov    -0x10(%ebp),%edx
  800eb1:	8b 45 0c             	mov    0xc(%ebp),%eax
  800eb4:	01 c2                	add    %eax,%edx
  800eb6:	8a 45 eb             	mov    -0x15(%ebp),%al
  800eb9:	88 02                	mov    %al,(%edx)
		start++ ;
  800ebb:	ff 45 f4             	incl   -0xc(%ebp)
		end-- ;
  800ebe:	ff 4d f0             	decl   -0x10(%ebp)
	//reverse the string
	int start = 0 ;
	int end = s-1 ;
	if (neg)
		start = 1 ;
	while(start<end)
  800ec1:	8b 45 f4             	mov    -0xc(%ebp),%eax
  800ec4:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  800ec7:	7c c4                	jl     800e8d <ltostr+0x8f>
		str[end] = tmp;
		start++ ;
		end-- ;
	}

	str[s] = 0 ;
  800ec9:	8b 55 f8             	mov    -0x8(%ebp),%edx
  800ecc:	8b 45 0c             	mov    0xc(%ebp),%eax
  800ecf:	01 d0                	add    %edx,%eax
  800ed1:	c6 00 00             	movb   $0x0,(%eax)
	// we don't properly detect overflow!

}
  800ed4:	90                   	nop
  800ed5:	c9                   	leave  
  800ed6:	c3                   	ret    

00800ed7 <strcconcat>:

void
strcconcat(const char *str1, const char *str2, char *final)
{
  800ed7:	55                   	push   %ebp
  800ed8:	89 e5                	mov    %esp,%ebp
  800eda:	83 ec 10             	sub    $0x10,%esp
	int len1 = strlen(str1);
  800edd:	ff 75 08             	pushl  0x8(%ebp)
  800ee0:	e8 73 fa ff ff       	call   800958 <strlen>
  800ee5:	83 c4 04             	add    $0x4,%esp
  800ee8:	89 45 f4             	mov    %eax,-0xc(%ebp)
	int len2 = strlen(str2);
  800eeb:	ff 75 0c             	pushl  0xc(%ebp)
  800eee:	e8 65 fa ff ff       	call   800958 <strlen>
  800ef3:	83 c4 04             	add    $0x4,%esp
  800ef6:	89 45 f0             	mov    %eax,-0x10(%ebp)
	int s = 0 ;
  800ef9:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	for (s=0 ; s < len1 ; s++)
  800f00:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  800f07:	eb 17                	jmp    800f20 <strcconcat+0x49>
		final[s] = str1[s] ;
  800f09:	8b 55 fc             	mov    -0x4(%ebp),%edx
  800f0c:	8b 45 10             	mov    0x10(%ebp),%eax
  800f0f:	01 c2                	add    %eax,%edx
  800f11:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  800f14:	8b 45 08             	mov    0x8(%ebp),%eax
  800f17:	01 c8                	add    %ecx,%eax
  800f19:	8a 00                	mov    (%eax),%al
  800f1b:	88 02                	mov    %al,(%edx)
strcconcat(const char *str1, const char *str2, char *final)
{
	int len1 = strlen(str1);
	int len2 = strlen(str2);
	int s = 0 ;
	for (s=0 ; s < len1 ; s++)
  800f1d:	ff 45 fc             	incl   -0x4(%ebp)
  800f20:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800f23:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  800f26:	7c e1                	jl     800f09 <strcconcat+0x32>
		final[s] = str1[s] ;

	int i = 0 ;
  800f28:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
	for (i=0 ; i < len2 ; i++)
  800f2f:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
  800f36:	eb 1f                	jmp    800f57 <strcconcat+0x80>
		final[s++] = str2[i] ;
  800f38:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800f3b:	8d 50 01             	lea    0x1(%eax),%edx
  800f3e:	89 55 fc             	mov    %edx,-0x4(%ebp)
  800f41:	89 c2                	mov    %eax,%edx
  800f43:	8b 45 10             	mov    0x10(%ebp),%eax
  800f46:	01 c2                	add    %eax,%edx
  800f48:	8b 4d f8             	mov    -0x8(%ebp),%ecx
  800f4b:	8b 45 0c             	mov    0xc(%ebp),%eax
  800f4e:	01 c8                	add    %ecx,%eax
  800f50:	8a 00                	mov    (%eax),%al
  800f52:	88 02                	mov    %al,(%edx)
	int s = 0 ;
	for (s=0 ; s < len1 ; s++)
		final[s] = str1[s] ;

	int i = 0 ;
	for (i=0 ; i < len2 ; i++)
  800f54:	ff 45 f8             	incl   -0x8(%ebp)
  800f57:	8b 45 f8             	mov    -0x8(%ebp),%eax
  800f5a:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  800f5d:	7c d9                	jl     800f38 <strcconcat+0x61>
		final[s++] = str2[i] ;

	final[s] = 0;
  800f5f:	8b 55 fc             	mov    -0x4(%ebp),%edx
  800f62:	8b 45 10             	mov    0x10(%ebp),%eax
  800f65:	01 d0                	add    %edx,%eax
  800f67:	c6 00 00             	movb   $0x0,(%eax)
}
  800f6a:	90                   	nop
  800f6b:	c9                   	leave  
  800f6c:	c3                   	ret    

00800f6d <strsplit>:
int strsplit(char *string, char *SPLIT_CHARS, char **argv, int * argc)
{
  800f6d:	55                   	push   %ebp
  800f6e:	89 e5                	mov    %esp,%ebp
	// Parse the command string into splitchars-separated arguments
	*argc = 0;
  800f70:	8b 45 14             	mov    0x14(%ebp),%eax
  800f73:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	(argv)[*argc] = 0;
  800f79:	8b 45 14             	mov    0x14(%ebp),%eax
  800f7c:	8b 00                	mov    (%eax),%eax
  800f7e:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  800f85:	8b 45 10             	mov    0x10(%ebp),%eax
  800f88:	01 d0                	add    %edx,%eax
  800f8a:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	while (1)
	{
		// trim splitchars
		while (*string && strchr(SPLIT_CHARS, *string))
  800f90:	eb 0c                	jmp    800f9e <strsplit+0x31>
			*string++ = 0;
  800f92:	8b 45 08             	mov    0x8(%ebp),%eax
  800f95:	8d 50 01             	lea    0x1(%eax),%edx
  800f98:	89 55 08             	mov    %edx,0x8(%ebp)
  800f9b:	c6 00 00             	movb   $0x0,(%eax)
	*argc = 0;
	(argv)[*argc] = 0;
	while (1)
	{
		// trim splitchars
		while (*string && strchr(SPLIT_CHARS, *string))
  800f9e:	8b 45 08             	mov    0x8(%ebp),%eax
  800fa1:	8a 00                	mov    (%eax),%al
  800fa3:	84 c0                	test   %al,%al
  800fa5:	74 18                	je     800fbf <strsplit+0x52>
  800fa7:	8b 45 08             	mov    0x8(%ebp),%eax
  800faa:	8a 00                	mov    (%eax),%al
  800fac:	0f be c0             	movsbl %al,%eax
  800faf:	50                   	push   %eax
  800fb0:	ff 75 0c             	pushl  0xc(%ebp)
  800fb3:	e8 32 fb ff ff       	call   800aea <strchr>
  800fb8:	83 c4 08             	add    $0x8,%esp
  800fbb:	85 c0                	test   %eax,%eax
  800fbd:	75 d3                	jne    800f92 <strsplit+0x25>
			*string++ = 0;

		//if the command string is finished, then break the loop
		if (*string == 0)
  800fbf:	8b 45 08             	mov    0x8(%ebp),%eax
  800fc2:	8a 00                	mov    (%eax),%al
  800fc4:	84 c0                	test   %al,%al
  800fc6:	74 5a                	je     801022 <strsplit+0xb5>
			break;

		//check current number of arguments
		if (*argc == MAX_ARGUMENTS-1)
  800fc8:	8b 45 14             	mov    0x14(%ebp),%eax
  800fcb:	8b 00                	mov    (%eax),%eax
  800fcd:	83 f8 0f             	cmp    $0xf,%eax
  800fd0:	75 07                	jne    800fd9 <strsplit+0x6c>
		{
			return 0;
  800fd2:	b8 00 00 00 00       	mov    $0x0,%eax
  800fd7:	eb 66                	jmp    80103f <strsplit+0xd2>
		}

		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
  800fd9:	8b 45 14             	mov    0x14(%ebp),%eax
  800fdc:	8b 00                	mov    (%eax),%eax
  800fde:	8d 48 01             	lea    0x1(%eax),%ecx
  800fe1:	8b 55 14             	mov    0x14(%ebp),%edx
  800fe4:	89 0a                	mov    %ecx,(%edx)
  800fe6:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  800fed:	8b 45 10             	mov    0x10(%ebp),%eax
  800ff0:	01 c2                	add    %eax,%edx
  800ff2:	8b 45 08             	mov    0x8(%ebp),%eax
  800ff5:	89 02                	mov    %eax,(%edx)
		while (*string && !strchr(SPLIT_CHARS, *string))
  800ff7:	eb 03                	jmp    800ffc <strsplit+0x8f>
			string++;
  800ff9:	ff 45 08             	incl   0x8(%ebp)
			return 0;
		}

		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
		while (*string && !strchr(SPLIT_CHARS, *string))
  800ffc:	8b 45 08             	mov    0x8(%ebp),%eax
  800fff:	8a 00                	mov    (%eax),%al
  801001:	84 c0                	test   %al,%al
  801003:	74 8b                	je     800f90 <strsplit+0x23>
  801005:	8b 45 08             	mov    0x8(%ebp),%eax
  801008:	8a 00                	mov    (%eax),%al
  80100a:	0f be c0             	movsbl %al,%eax
  80100d:	50                   	push   %eax
  80100e:	ff 75 0c             	pushl  0xc(%ebp)
  801011:	e8 d4 fa ff ff       	call   800aea <strchr>
  801016:	83 c4 08             	add    $0x8,%esp
  801019:	85 c0                	test   %eax,%eax
  80101b:	74 dc                	je     800ff9 <strsplit+0x8c>
			string++;
	}
  80101d:	e9 6e ff ff ff       	jmp    800f90 <strsplit+0x23>
		while (*string && strchr(SPLIT_CHARS, *string))
			*string++ = 0;

		//if the command string is finished, then break the loop
		if (*string == 0)
			break;
  801022:	90                   	nop
		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
		while (*string && !strchr(SPLIT_CHARS, *string))
			string++;
	}
	(argv)[*argc] = 0;
  801023:	8b 45 14             	mov    0x14(%ebp),%eax
  801026:	8b 00                	mov    (%eax),%eax
  801028:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  80102f:	8b 45 10             	mov    0x10(%ebp),%eax
  801032:	01 d0                	add    %edx,%eax
  801034:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	return 1 ;
  80103a:	b8 01 00 00 00       	mov    $0x1,%eax
}
  80103f:	c9                   	leave  
  801040:	c3                   	ret    

00801041 <str2lower>:


char* str2lower(char *dst, const char *src)
{
  801041:	55                   	push   %ebp
  801042:	89 e5                	mov    %esp,%ebp
  801044:	83 ec 08             	sub    $0x8,%esp
	//[PROJECT]
	panic("str2lower is not implemented yet!");
  801047:	83 ec 04             	sub    $0x4,%esp
  80104a:	68 48 20 80 00       	push   $0x802048
  80104f:	68 3f 01 00 00       	push   $0x13f
  801054:	68 6a 20 80 00       	push   $0x80206a
  801059:	e8 dd 06 00 00       	call   80173b <_panic>

0080105e <syscall>:
#include <inc/syscall.h>
#include <inc/lib.h>

static inline uint32
syscall(int num, uint32 a1, uint32 a2, uint32 a3, uint32 a4, uint32 a5)
{
  80105e:	55                   	push   %ebp
  80105f:	89 e5                	mov    %esp,%ebp
  801061:	57                   	push   %edi
  801062:	56                   	push   %esi
  801063:	53                   	push   %ebx
  801064:	83 ec 10             	sub    $0x10,%esp
	//
	// The last clause tells the assembler that this can
	// potentially change the condition codes and arbitrary
	// memory locations.

	asm volatile("int %1\n"
  801067:	8b 45 08             	mov    0x8(%ebp),%eax
  80106a:	8b 55 0c             	mov    0xc(%ebp),%edx
  80106d:	8b 4d 10             	mov    0x10(%ebp),%ecx
  801070:	8b 5d 14             	mov    0x14(%ebp),%ebx
  801073:	8b 7d 18             	mov    0x18(%ebp),%edi
  801076:	8b 75 1c             	mov    0x1c(%ebp),%esi
  801079:	cd 30                	int    $0x30
  80107b:	89 45 f0             	mov    %eax,-0x10(%ebp)
		  "b" (a3),
		  "D" (a4),
		  "S" (a5)
		: "cc", "memory");

	return ret;
  80107e:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  801081:	83 c4 10             	add    $0x10,%esp
  801084:	5b                   	pop    %ebx
  801085:	5e                   	pop    %esi
  801086:	5f                   	pop    %edi
  801087:	5d                   	pop    %ebp
  801088:	c3                   	ret    

00801089 <sys_cputs>:

void
sys_cputs(const char *s, uint32 len, uint8 printProgName)
{
  801089:	55                   	push   %ebp
  80108a:	89 e5                	mov    %esp,%ebp
  80108c:	83 ec 04             	sub    $0x4,%esp
  80108f:	8b 45 10             	mov    0x10(%ebp),%eax
  801092:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputs, (uint32) s, len, (uint32)printProgName, 0, 0);
  801095:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  801099:	8b 45 08             	mov    0x8(%ebp),%eax
  80109c:	6a 00                	push   $0x0
  80109e:	6a 00                	push   $0x0
  8010a0:	52                   	push   %edx
  8010a1:	ff 75 0c             	pushl  0xc(%ebp)
  8010a4:	50                   	push   %eax
  8010a5:	6a 00                	push   $0x0
  8010a7:	e8 b2 ff ff ff       	call   80105e <syscall>
  8010ac:	83 c4 18             	add    $0x18,%esp
}
  8010af:	90                   	nop
  8010b0:	c9                   	leave  
  8010b1:	c3                   	ret    

008010b2 <sys_cgetc>:

int
sys_cgetc(void)
{
  8010b2:	55                   	push   %ebp
  8010b3:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_cgetc, 0, 0, 0, 0, 0);
  8010b5:	6a 00                	push   $0x0
  8010b7:	6a 00                	push   $0x0
  8010b9:	6a 00                	push   $0x0
  8010bb:	6a 00                	push   $0x0
  8010bd:	6a 00                	push   $0x0
  8010bf:	6a 02                	push   $0x2
  8010c1:	e8 98 ff ff ff       	call   80105e <syscall>
  8010c6:	83 c4 18             	add    $0x18,%esp
}
  8010c9:	c9                   	leave  
  8010ca:	c3                   	ret    

008010cb <sys_lock_cons>:

void sys_lock_cons(void)
{
  8010cb:	55                   	push   %ebp
  8010cc:	89 e5                	mov    %esp,%ebp
	syscall(SYS_lock_cons, 0, 0, 0, 0, 0);
  8010ce:	6a 00                	push   $0x0
  8010d0:	6a 00                	push   $0x0
  8010d2:	6a 00                	push   $0x0
  8010d4:	6a 00                	push   $0x0
  8010d6:	6a 00                	push   $0x0
  8010d8:	6a 03                	push   $0x3
  8010da:	e8 7f ff ff ff       	call   80105e <syscall>
  8010df:	83 c4 18             	add    $0x18,%esp
}
  8010e2:	90                   	nop
  8010e3:	c9                   	leave  
  8010e4:	c3                   	ret    

008010e5 <sys_unlock_cons>:
void sys_unlock_cons(void)
{
  8010e5:	55                   	push   %ebp
  8010e6:	89 e5                	mov    %esp,%ebp
	syscall(SYS_unlock_cons, 0, 0, 0, 0, 0);
  8010e8:	6a 00                	push   $0x0
  8010ea:	6a 00                	push   $0x0
  8010ec:	6a 00                	push   $0x0
  8010ee:	6a 00                	push   $0x0
  8010f0:	6a 00                	push   $0x0
  8010f2:	6a 04                	push   $0x4
  8010f4:	e8 65 ff ff ff       	call   80105e <syscall>
  8010f9:	83 c4 18             	add    $0x18,%esp
}
  8010fc:	90                   	nop
  8010fd:	c9                   	leave  
  8010fe:	c3                   	ret    

008010ff <__sys_allocate_page>:

int __sys_allocate_page(void *va, int perm)
{
  8010ff:	55                   	push   %ebp
  801100:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_allocate_page, (uint32) va, perm, 0 , 0, 0);
  801102:	8b 55 0c             	mov    0xc(%ebp),%edx
  801105:	8b 45 08             	mov    0x8(%ebp),%eax
  801108:	6a 00                	push   $0x0
  80110a:	6a 00                	push   $0x0
  80110c:	6a 00                	push   $0x0
  80110e:	52                   	push   %edx
  80110f:	50                   	push   %eax
  801110:	6a 08                	push   $0x8
  801112:	e8 47 ff ff ff       	call   80105e <syscall>
  801117:	83 c4 18             	add    $0x18,%esp
}
  80111a:	c9                   	leave  
  80111b:	c3                   	ret    

0080111c <__sys_map_frame>:

int __sys_map_frame(int32 srcenv, void *srcva, int32 dstenv, void *dstva, int perm)
{
  80111c:	55                   	push   %ebp
  80111d:	89 e5                	mov    %esp,%ebp
  80111f:	56                   	push   %esi
  801120:	53                   	push   %ebx
	return syscall(SYS_map_frame, srcenv, (uint32) srcva, dstenv, (uint32) dstva, perm);
  801121:	8b 75 18             	mov    0x18(%ebp),%esi
  801124:	8b 5d 14             	mov    0x14(%ebp),%ebx
  801127:	8b 4d 10             	mov    0x10(%ebp),%ecx
  80112a:	8b 55 0c             	mov    0xc(%ebp),%edx
  80112d:	8b 45 08             	mov    0x8(%ebp),%eax
  801130:	56                   	push   %esi
  801131:	53                   	push   %ebx
  801132:	51                   	push   %ecx
  801133:	52                   	push   %edx
  801134:	50                   	push   %eax
  801135:	6a 09                	push   $0x9
  801137:	e8 22 ff ff ff       	call   80105e <syscall>
  80113c:	83 c4 18             	add    $0x18,%esp
}
  80113f:	8d 65 f8             	lea    -0x8(%ebp),%esp
  801142:	5b                   	pop    %ebx
  801143:	5e                   	pop    %esi
  801144:	5d                   	pop    %ebp
  801145:	c3                   	ret    

00801146 <__sys_unmap_frame>:

int __sys_unmap_frame(int32 envid, void *va)
{
  801146:	55                   	push   %ebp
  801147:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_unmap_frame, envid, (uint32) va, 0, 0, 0);
  801149:	8b 55 0c             	mov    0xc(%ebp),%edx
  80114c:	8b 45 08             	mov    0x8(%ebp),%eax
  80114f:	6a 00                	push   $0x0
  801151:	6a 00                	push   $0x0
  801153:	6a 00                	push   $0x0
  801155:	52                   	push   %edx
  801156:	50                   	push   %eax
  801157:	6a 0a                	push   $0xa
  801159:	e8 00 ff ff ff       	call   80105e <syscall>
  80115e:	83 c4 18             	add    $0x18,%esp
}
  801161:	c9                   	leave  
  801162:	c3                   	ret    

00801163 <sys_calculate_required_frames>:

uint32 sys_calculate_required_frames(uint32 start_virtual_address, uint32 size)
{
  801163:	55                   	push   %ebp
  801164:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_req_frames, start_virtual_address, (uint32) size, 0, 0, 0);
  801166:	6a 00                	push   $0x0
  801168:	6a 00                	push   $0x0
  80116a:	6a 00                	push   $0x0
  80116c:	ff 75 0c             	pushl  0xc(%ebp)
  80116f:	ff 75 08             	pushl  0x8(%ebp)
  801172:	6a 0b                	push   $0xb
  801174:	e8 e5 fe ff ff       	call   80105e <syscall>
  801179:	83 c4 18             	add    $0x18,%esp
}
  80117c:	c9                   	leave  
  80117d:	c3                   	ret    

0080117e <sys_calculate_free_frames>:

uint32 sys_calculate_free_frames()
{
  80117e:	55                   	push   %ebp
  80117f:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_free_frames, 0, 0, 0, 0, 0);
  801181:	6a 00                	push   $0x0
  801183:	6a 00                	push   $0x0
  801185:	6a 00                	push   $0x0
  801187:	6a 00                	push   $0x0
  801189:	6a 00                	push   $0x0
  80118b:	6a 0c                	push   $0xc
  80118d:	e8 cc fe ff ff       	call   80105e <syscall>
  801192:	83 c4 18             	add    $0x18,%esp
}
  801195:	c9                   	leave  
  801196:	c3                   	ret    

00801197 <sys_calculate_modified_frames>:
uint32 sys_calculate_modified_frames()
{
  801197:	55                   	push   %ebp
  801198:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_modified_frames, 0, 0, 0, 0, 0);
  80119a:	6a 00                	push   $0x0
  80119c:	6a 00                	push   $0x0
  80119e:	6a 00                	push   $0x0
  8011a0:	6a 00                	push   $0x0
  8011a2:	6a 00                	push   $0x0
  8011a4:	6a 0d                	push   $0xd
  8011a6:	e8 b3 fe ff ff       	call   80105e <syscall>
  8011ab:	83 c4 18             	add    $0x18,%esp
}
  8011ae:	c9                   	leave  
  8011af:	c3                   	ret    

008011b0 <sys_calculate_notmod_frames>:

uint32 sys_calculate_notmod_frames()
{
  8011b0:	55                   	push   %ebp
  8011b1:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_notmod_frames, 0, 0, 0, 0, 0);
  8011b3:	6a 00                	push   $0x0
  8011b5:	6a 00                	push   $0x0
  8011b7:	6a 00                	push   $0x0
  8011b9:	6a 00                	push   $0x0
  8011bb:	6a 00                	push   $0x0
  8011bd:	6a 0e                	push   $0xe
  8011bf:	e8 9a fe ff ff       	call   80105e <syscall>
  8011c4:	83 c4 18             	add    $0x18,%esp
}
  8011c7:	c9                   	leave  
  8011c8:	c3                   	ret    

008011c9 <sys_pf_calculate_allocated_pages>:

int sys_pf_calculate_allocated_pages()
{
  8011c9:	55                   	push   %ebp
  8011ca:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_pf_calc_allocated_pages, 0,0,0,0,0);
  8011cc:	6a 00                	push   $0x0
  8011ce:	6a 00                	push   $0x0
  8011d0:	6a 00                	push   $0x0
  8011d2:	6a 00                	push   $0x0
  8011d4:	6a 00                	push   $0x0
  8011d6:	6a 0f                	push   $0xf
  8011d8:	e8 81 fe ff ff       	call   80105e <syscall>
  8011dd:	83 c4 18             	add    $0x18,%esp
}
  8011e0:	c9                   	leave  
  8011e1:	c3                   	ret    

008011e2 <sys_calculate_pages_tobe_removed_ready_exit>:

int sys_calculate_pages_tobe_removed_ready_exit(uint32 WS_or_MEMORY_flag)
{
  8011e2:	55                   	push   %ebp
  8011e3:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calculate_pages_tobe_removed_ready_exit, WS_or_MEMORY_flag,0,0,0,0);
  8011e5:	6a 00                	push   $0x0
  8011e7:	6a 00                	push   $0x0
  8011e9:	6a 00                	push   $0x0
  8011eb:	6a 00                	push   $0x0
  8011ed:	ff 75 08             	pushl  0x8(%ebp)
  8011f0:	6a 10                	push   $0x10
  8011f2:	e8 67 fe ff ff       	call   80105e <syscall>
  8011f7:	83 c4 18             	add    $0x18,%esp
}
  8011fa:	c9                   	leave  
  8011fb:	c3                   	ret    

008011fc <sys_scarce_memory>:

void sys_scarce_memory()
{
  8011fc:	55                   	push   %ebp
  8011fd:	89 e5                	mov    %esp,%ebp
	syscall(SYS_scarce_memory,0,0,0,0,0);
  8011ff:	6a 00                	push   $0x0
  801201:	6a 00                	push   $0x0
  801203:	6a 00                	push   $0x0
  801205:	6a 00                	push   $0x0
  801207:	6a 00                	push   $0x0
  801209:	6a 11                	push   $0x11
  80120b:	e8 4e fe ff ff       	call   80105e <syscall>
  801210:	83 c4 18             	add    $0x18,%esp
}
  801213:	90                   	nop
  801214:	c9                   	leave  
  801215:	c3                   	ret    

00801216 <sys_cputc>:

void
sys_cputc(const char c)
{
  801216:	55                   	push   %ebp
  801217:	89 e5                	mov    %esp,%ebp
  801219:	83 ec 04             	sub    $0x4,%esp
  80121c:	8b 45 08             	mov    0x8(%ebp),%eax
  80121f:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputc, (uint32) c, 0, 0, 0, 0);
  801222:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  801226:	6a 00                	push   $0x0
  801228:	6a 00                	push   $0x0
  80122a:	6a 00                	push   $0x0
  80122c:	6a 00                	push   $0x0
  80122e:	50                   	push   %eax
  80122f:	6a 01                	push   $0x1
  801231:	e8 28 fe ff ff       	call   80105e <syscall>
  801236:	83 c4 18             	add    $0x18,%esp
}
  801239:	90                   	nop
  80123a:	c9                   	leave  
  80123b:	c3                   	ret    

0080123c <sys_clear_ffl>:


//NEW'12: BONUS2 Testing
void
sys_clear_ffl()
{
  80123c:	55                   	push   %ebp
  80123d:	89 e5                	mov    %esp,%ebp
	syscall(SYS_clearFFL,0, 0, 0, 0, 0);
  80123f:	6a 00                	push   $0x0
  801241:	6a 00                	push   $0x0
  801243:	6a 00                	push   $0x0
  801245:	6a 00                	push   $0x0
  801247:	6a 00                	push   $0x0
  801249:	6a 14                	push   $0x14
  80124b:	e8 0e fe ff ff       	call   80105e <syscall>
  801250:	83 c4 18             	add    $0x18,%esp
}
  801253:	90                   	nop
  801254:	c9                   	leave  
  801255:	c3                   	ret    

00801256 <sys_createSharedObject>:

int sys_createSharedObject(char* shareName, uint32 size, uint8 isWritable, void* virtual_address)
{
  801256:	55                   	push   %ebp
  801257:	89 e5                	mov    %esp,%ebp
  801259:	83 ec 04             	sub    $0x4,%esp
  80125c:	8b 45 10             	mov    0x10(%ebp),%eax
  80125f:	88 45 fc             	mov    %al,-0x4(%ebp)
	return syscall(SYS_create_shared_object,(uint32)shareName, (uint32)size, isWritable, (uint32)virtual_address,  0);
  801262:	8b 4d 14             	mov    0x14(%ebp),%ecx
  801265:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  801269:	8b 45 08             	mov    0x8(%ebp),%eax
  80126c:	6a 00                	push   $0x0
  80126e:	51                   	push   %ecx
  80126f:	52                   	push   %edx
  801270:	ff 75 0c             	pushl  0xc(%ebp)
  801273:	50                   	push   %eax
  801274:	6a 15                	push   $0x15
  801276:	e8 e3 fd ff ff       	call   80105e <syscall>
  80127b:	83 c4 18             	add    $0x18,%esp
}
  80127e:	c9                   	leave  
  80127f:	c3                   	ret    

00801280 <sys_getSizeOfSharedObject>:

//2017:
int sys_getSizeOfSharedObject(int32 ownerID, char* shareName)
{
  801280:	55                   	push   %ebp
  801281:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_size_of_shared_object,(uint32) ownerID, (uint32)shareName, 0, 0, 0);
  801283:	8b 55 0c             	mov    0xc(%ebp),%edx
  801286:	8b 45 08             	mov    0x8(%ebp),%eax
  801289:	6a 00                	push   $0x0
  80128b:	6a 00                	push   $0x0
  80128d:	6a 00                	push   $0x0
  80128f:	52                   	push   %edx
  801290:	50                   	push   %eax
  801291:	6a 16                	push   $0x16
  801293:	e8 c6 fd ff ff       	call   80105e <syscall>
  801298:	83 c4 18             	add    $0x18,%esp
}
  80129b:	c9                   	leave  
  80129c:	c3                   	ret    

0080129d <sys_getSharedObject>:
//==========

int sys_getSharedObject(int32 ownerID, char* shareName, void* virtual_address)
{
  80129d:	55                   	push   %ebp
  80129e:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_shared_object,(uint32) ownerID, (uint32)shareName, (uint32)virtual_address, 0, 0);
  8012a0:	8b 4d 10             	mov    0x10(%ebp),%ecx
  8012a3:	8b 55 0c             	mov    0xc(%ebp),%edx
  8012a6:	8b 45 08             	mov    0x8(%ebp),%eax
  8012a9:	6a 00                	push   $0x0
  8012ab:	6a 00                	push   $0x0
  8012ad:	51                   	push   %ecx
  8012ae:	52                   	push   %edx
  8012af:	50                   	push   %eax
  8012b0:	6a 17                	push   $0x17
  8012b2:	e8 a7 fd ff ff       	call   80105e <syscall>
  8012b7:	83 c4 18             	add    $0x18,%esp
}
  8012ba:	c9                   	leave  
  8012bb:	c3                   	ret    

008012bc <sys_freeSharedObject>:

int sys_freeSharedObject(int32 sharedObjectID, void *startVA)
{
  8012bc:	55                   	push   %ebp
  8012bd:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_free_shared_object,(uint32) sharedObjectID, (uint32) startVA, 0, 0, 0);
  8012bf:	8b 55 0c             	mov    0xc(%ebp),%edx
  8012c2:	8b 45 08             	mov    0x8(%ebp),%eax
  8012c5:	6a 00                	push   $0x0
  8012c7:	6a 00                	push   $0x0
  8012c9:	6a 00                	push   $0x0
  8012cb:	52                   	push   %edx
  8012cc:	50                   	push   %eax
  8012cd:	6a 18                	push   $0x18
  8012cf:	e8 8a fd ff ff       	call   80105e <syscall>
  8012d4:	83 c4 18             	add    $0x18,%esp
}
  8012d7:	c9                   	leave  
  8012d8:	c3                   	ret    

008012d9 <sys_create_env>:

int sys_create_env(char* programName, unsigned int page_WS_size,unsigned int LRU_second_list_size,unsigned int percent_WS_pages_to_remove)
{
  8012d9:	55                   	push   %ebp
  8012da:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_create_env,(uint32)programName, (uint32)page_WS_size,(uint32)LRU_second_list_size, (uint32)percent_WS_pages_to_remove, 0);
  8012dc:	8b 45 08             	mov    0x8(%ebp),%eax
  8012df:	6a 00                	push   $0x0
  8012e1:	ff 75 14             	pushl  0x14(%ebp)
  8012e4:	ff 75 10             	pushl  0x10(%ebp)
  8012e7:	ff 75 0c             	pushl  0xc(%ebp)
  8012ea:	50                   	push   %eax
  8012eb:	6a 19                	push   $0x19
  8012ed:	e8 6c fd ff ff       	call   80105e <syscall>
  8012f2:	83 c4 18             	add    $0x18,%esp
}
  8012f5:	c9                   	leave  
  8012f6:	c3                   	ret    

008012f7 <sys_run_env>:

void sys_run_env(int32 envId)
{
  8012f7:	55                   	push   %ebp
  8012f8:	89 e5                	mov    %esp,%ebp
	syscall(SYS_run_env, (int32)envId, 0, 0, 0, 0);
  8012fa:	8b 45 08             	mov    0x8(%ebp),%eax
  8012fd:	6a 00                	push   $0x0
  8012ff:	6a 00                	push   $0x0
  801301:	6a 00                	push   $0x0
  801303:	6a 00                	push   $0x0
  801305:	50                   	push   %eax
  801306:	6a 1a                	push   $0x1a
  801308:	e8 51 fd ff ff       	call   80105e <syscall>
  80130d:	83 c4 18             	add    $0x18,%esp
}
  801310:	90                   	nop
  801311:	c9                   	leave  
  801312:	c3                   	ret    

00801313 <sys_destroy_env>:

int sys_destroy_env(int32  envid)
{
  801313:	55                   	push   %ebp
  801314:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_destroy_env, envid, 0, 0, 0, 0);
  801316:	8b 45 08             	mov    0x8(%ebp),%eax
  801319:	6a 00                	push   $0x0
  80131b:	6a 00                	push   $0x0
  80131d:	6a 00                	push   $0x0
  80131f:	6a 00                	push   $0x0
  801321:	50                   	push   %eax
  801322:	6a 1b                	push   $0x1b
  801324:	e8 35 fd ff ff       	call   80105e <syscall>
  801329:	83 c4 18             	add    $0x18,%esp
}
  80132c:	c9                   	leave  
  80132d:	c3                   	ret    

0080132e <sys_getenvid>:

int32 sys_getenvid(void)
{
  80132e:	55                   	push   %ebp
  80132f:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvid, 0, 0, 0, 0, 0);
  801331:	6a 00                	push   $0x0
  801333:	6a 00                	push   $0x0
  801335:	6a 00                	push   $0x0
  801337:	6a 00                	push   $0x0
  801339:	6a 00                	push   $0x0
  80133b:	6a 05                	push   $0x5
  80133d:	e8 1c fd ff ff       	call   80105e <syscall>
  801342:	83 c4 18             	add    $0x18,%esp
}
  801345:	c9                   	leave  
  801346:	c3                   	ret    

00801347 <sys_getenvindex>:

//2017
int32 sys_getenvindex(void)
{
  801347:	55                   	push   %ebp
  801348:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvindex, 0, 0, 0, 0, 0);
  80134a:	6a 00                	push   $0x0
  80134c:	6a 00                	push   $0x0
  80134e:	6a 00                	push   $0x0
  801350:	6a 00                	push   $0x0
  801352:	6a 00                	push   $0x0
  801354:	6a 06                	push   $0x6
  801356:	e8 03 fd ff ff       	call   80105e <syscall>
  80135b:	83 c4 18             	add    $0x18,%esp
}
  80135e:	c9                   	leave  
  80135f:	c3                   	ret    

00801360 <sys_getparentenvid>:

int32 sys_getparentenvid(void)
{
  801360:	55                   	push   %ebp
  801361:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getparentenvid, 0, 0, 0, 0, 0);
  801363:	6a 00                	push   $0x0
  801365:	6a 00                	push   $0x0
  801367:	6a 00                	push   $0x0
  801369:	6a 00                	push   $0x0
  80136b:	6a 00                	push   $0x0
  80136d:	6a 07                	push   $0x7
  80136f:	e8 ea fc ff ff       	call   80105e <syscall>
  801374:	83 c4 18             	add    $0x18,%esp
}
  801377:	c9                   	leave  
  801378:	c3                   	ret    

00801379 <sys_exit_env>:


void sys_exit_env(void)
{
  801379:	55                   	push   %ebp
  80137a:	89 e5                	mov    %esp,%ebp
	syscall(SYS_exit_env, 0, 0, 0, 0, 0);
  80137c:	6a 00                	push   $0x0
  80137e:	6a 00                	push   $0x0
  801380:	6a 00                	push   $0x0
  801382:	6a 00                	push   $0x0
  801384:	6a 00                	push   $0x0
  801386:	6a 1c                	push   $0x1c
  801388:	e8 d1 fc ff ff       	call   80105e <syscall>
  80138d:	83 c4 18             	add    $0x18,%esp
}
  801390:	90                   	nop
  801391:	c9                   	leave  
  801392:	c3                   	ret    

00801393 <sys_get_virtual_time>:


struct uint64 sys_get_virtual_time()
{
  801393:	55                   	push   %ebp
  801394:	89 e5                	mov    %esp,%ebp
  801396:	83 ec 10             	sub    $0x10,%esp
	struct uint64 result;
	syscall(SYS_get_virtual_time, (uint32)&(result.low), (uint32)&(result.hi), 0, 0, 0);
  801399:	8d 45 f8             	lea    -0x8(%ebp),%eax
  80139c:	8d 50 04             	lea    0x4(%eax),%edx
  80139f:	8d 45 f8             	lea    -0x8(%ebp),%eax
  8013a2:	6a 00                	push   $0x0
  8013a4:	6a 00                	push   $0x0
  8013a6:	6a 00                	push   $0x0
  8013a8:	52                   	push   %edx
  8013a9:	50                   	push   %eax
  8013aa:	6a 1d                	push   $0x1d
  8013ac:	e8 ad fc ff ff       	call   80105e <syscall>
  8013b1:	83 c4 18             	add    $0x18,%esp
	return result;
  8013b4:	8b 4d 08             	mov    0x8(%ebp),%ecx
  8013b7:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8013ba:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8013bd:	89 01                	mov    %eax,(%ecx)
  8013bf:	89 51 04             	mov    %edx,0x4(%ecx)
}
  8013c2:	8b 45 08             	mov    0x8(%ebp),%eax
  8013c5:	c9                   	leave  
  8013c6:	c2 04 00             	ret    $0x4

008013c9 <sys_move_user_mem>:

// 2014
void sys_move_user_mem(uint32 src_virtual_address, uint32 dst_virtual_address, uint32 size)
{
  8013c9:	55                   	push   %ebp
  8013ca:	89 e5                	mov    %esp,%ebp
	syscall(SYS_move_user_mem, src_virtual_address, dst_virtual_address, size, 0, 0);
  8013cc:	6a 00                	push   $0x0
  8013ce:	6a 00                	push   $0x0
  8013d0:	ff 75 10             	pushl  0x10(%ebp)
  8013d3:	ff 75 0c             	pushl  0xc(%ebp)
  8013d6:	ff 75 08             	pushl  0x8(%ebp)
  8013d9:	6a 13                	push   $0x13
  8013db:	e8 7e fc ff ff       	call   80105e <syscall>
  8013e0:	83 c4 18             	add    $0x18,%esp
	return ;
  8013e3:	90                   	nop
}
  8013e4:	c9                   	leave  
  8013e5:	c3                   	ret    

008013e6 <sys_rcr2>:
uint32 sys_rcr2()
{
  8013e6:	55                   	push   %ebp
  8013e7:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_rcr2, 0, 0, 0, 0, 0);
  8013e9:	6a 00                	push   $0x0
  8013eb:	6a 00                	push   $0x0
  8013ed:	6a 00                	push   $0x0
  8013ef:	6a 00                	push   $0x0
  8013f1:	6a 00                	push   $0x0
  8013f3:	6a 1e                	push   $0x1e
  8013f5:	e8 64 fc ff ff       	call   80105e <syscall>
  8013fa:	83 c4 18             	add    $0x18,%esp
}
  8013fd:	c9                   	leave  
  8013fe:	c3                   	ret    

008013ff <sys_bypassPageFault>:

void sys_bypassPageFault(uint8 instrLength)
{
  8013ff:	55                   	push   %ebp
  801400:	89 e5                	mov    %esp,%ebp
  801402:	83 ec 04             	sub    $0x4,%esp
  801405:	8b 45 08             	mov    0x8(%ebp),%eax
  801408:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_bypassPageFault, instrLength, 0, 0, 0, 0);
  80140b:	0f b6 45 fc          	movzbl -0x4(%ebp),%eax
  80140f:	6a 00                	push   $0x0
  801411:	6a 00                	push   $0x0
  801413:	6a 00                	push   $0x0
  801415:	6a 00                	push   $0x0
  801417:	50                   	push   %eax
  801418:	6a 1f                	push   $0x1f
  80141a:	e8 3f fc ff ff       	call   80105e <syscall>
  80141f:	83 c4 18             	add    $0x18,%esp
	return ;
  801422:	90                   	nop
}
  801423:	c9                   	leave  
  801424:	c3                   	ret    

00801425 <rsttst>:
void rsttst()
{
  801425:	55                   	push   %ebp
  801426:	89 e5                	mov    %esp,%ebp
	syscall(SYS_rsttst, 0, 0, 0, 0, 0);
  801428:	6a 00                	push   $0x0
  80142a:	6a 00                	push   $0x0
  80142c:	6a 00                	push   $0x0
  80142e:	6a 00                	push   $0x0
  801430:	6a 00                	push   $0x0
  801432:	6a 21                	push   $0x21
  801434:	e8 25 fc ff ff       	call   80105e <syscall>
  801439:	83 c4 18             	add    $0x18,%esp
	return ;
  80143c:	90                   	nop
}
  80143d:	c9                   	leave  
  80143e:	c3                   	ret    

0080143f <tst>:
void tst(uint32 n, uint32 v1, uint32 v2, char c, int inv)
{
  80143f:	55                   	push   %ebp
  801440:	89 e5                	mov    %esp,%ebp
  801442:	83 ec 04             	sub    $0x4,%esp
  801445:	8b 45 14             	mov    0x14(%ebp),%eax
  801448:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_testNum, n, v1, v2, c, inv);
  80144b:	8b 55 18             	mov    0x18(%ebp),%edx
  80144e:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  801452:	52                   	push   %edx
  801453:	50                   	push   %eax
  801454:	ff 75 10             	pushl  0x10(%ebp)
  801457:	ff 75 0c             	pushl  0xc(%ebp)
  80145a:	ff 75 08             	pushl  0x8(%ebp)
  80145d:	6a 20                	push   $0x20
  80145f:	e8 fa fb ff ff       	call   80105e <syscall>
  801464:	83 c4 18             	add    $0x18,%esp
	return ;
  801467:	90                   	nop
}
  801468:	c9                   	leave  
  801469:	c3                   	ret    

0080146a <chktst>:
void chktst(uint32 n)
{
  80146a:	55                   	push   %ebp
  80146b:	89 e5                	mov    %esp,%ebp
	syscall(SYS_chktst, n, 0, 0, 0, 0);
  80146d:	6a 00                	push   $0x0
  80146f:	6a 00                	push   $0x0
  801471:	6a 00                	push   $0x0
  801473:	6a 00                	push   $0x0
  801475:	ff 75 08             	pushl  0x8(%ebp)
  801478:	6a 22                	push   $0x22
  80147a:	e8 df fb ff ff       	call   80105e <syscall>
  80147f:	83 c4 18             	add    $0x18,%esp
	return ;
  801482:	90                   	nop
}
  801483:	c9                   	leave  
  801484:	c3                   	ret    

00801485 <inctst>:

void inctst()
{
  801485:	55                   	push   %ebp
  801486:	89 e5                	mov    %esp,%ebp
	syscall(SYS_inctst, 0, 0, 0, 0, 0);
  801488:	6a 00                	push   $0x0
  80148a:	6a 00                	push   $0x0
  80148c:	6a 00                	push   $0x0
  80148e:	6a 00                	push   $0x0
  801490:	6a 00                	push   $0x0
  801492:	6a 23                	push   $0x23
  801494:	e8 c5 fb ff ff       	call   80105e <syscall>
  801499:	83 c4 18             	add    $0x18,%esp
	return ;
  80149c:	90                   	nop
}
  80149d:	c9                   	leave  
  80149e:	c3                   	ret    

0080149f <gettst>:
uint32 gettst()
{
  80149f:	55                   	push   %ebp
  8014a0:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_gettst, 0, 0, 0, 0, 0);
  8014a2:	6a 00                	push   $0x0
  8014a4:	6a 00                	push   $0x0
  8014a6:	6a 00                	push   $0x0
  8014a8:	6a 00                	push   $0x0
  8014aa:	6a 00                	push   $0x0
  8014ac:	6a 24                	push   $0x24
  8014ae:	e8 ab fb ff ff       	call   80105e <syscall>
  8014b3:	83 c4 18             	add    $0x18,%esp
}
  8014b6:	c9                   	leave  
  8014b7:	c3                   	ret    

008014b8 <sys_isUHeapPlacementStrategyFIRSTFIT>:


//2015
uint32 sys_isUHeapPlacementStrategyFIRSTFIT()
{
  8014b8:	55                   	push   %ebp
  8014b9:	89 e5                	mov    %esp,%ebp
  8014bb:	83 ec 10             	sub    $0x10,%esp
	uint32 ret = syscall(SYS_get_heap_strategy, 0, 0, 0, 0, 0);
  8014be:	6a 00                	push   $0x0
  8014c0:	6a 00                	push   $0x0
  8014c2:	6a 00                	push   $0x0
  8014c4:	6a 00                	push   $0x0
  8014c6:	6a 00                	push   $0x0
  8014c8:	6a 25                	push   $0x25
  8014ca:	e8 8f fb ff ff       	call   80105e <syscall>
  8014cf:	83 c4 18             	add    $0x18,%esp
  8014d2:	89 45 fc             	mov    %eax,-0x4(%ebp)
	if (ret == UHP_PLACE_FIRSTFIT)
  8014d5:	83 7d fc 01          	cmpl   $0x1,-0x4(%ebp)
  8014d9:	75 07                	jne    8014e2 <sys_isUHeapPlacementStrategyFIRSTFIT+0x2a>
		return 1;
  8014db:	b8 01 00 00 00       	mov    $0x1,%eax
  8014e0:	eb 05                	jmp    8014e7 <sys_isUHeapPlacementStrategyFIRSTFIT+0x2f>
	else
		return 0;
  8014e2:	b8 00 00 00 00       	mov    $0x0,%eax
}
  8014e7:	c9                   	leave  
  8014e8:	c3                   	ret    

008014e9 <sys_isUHeapPlacementStrategyBESTFIT>:
uint32 sys_isUHeapPlacementStrategyBESTFIT()
{
  8014e9:	55                   	push   %ebp
  8014ea:	89 e5                	mov    %esp,%ebp
  8014ec:	83 ec 10             	sub    $0x10,%esp
	uint32 ret = syscall(SYS_get_heap_strategy, 0, 0, 0, 0, 0);
  8014ef:	6a 00                	push   $0x0
  8014f1:	6a 00                	push   $0x0
  8014f3:	6a 00                	push   $0x0
  8014f5:	6a 00                	push   $0x0
  8014f7:	6a 00                	push   $0x0
  8014f9:	6a 25                	push   $0x25
  8014fb:	e8 5e fb ff ff       	call   80105e <syscall>
  801500:	83 c4 18             	add    $0x18,%esp
  801503:	89 45 fc             	mov    %eax,-0x4(%ebp)
	if (ret == UHP_PLACE_BESTFIT)
  801506:	83 7d fc 02          	cmpl   $0x2,-0x4(%ebp)
  80150a:	75 07                	jne    801513 <sys_isUHeapPlacementStrategyBESTFIT+0x2a>
		return 1;
  80150c:	b8 01 00 00 00       	mov    $0x1,%eax
  801511:	eb 05                	jmp    801518 <sys_isUHeapPlacementStrategyBESTFIT+0x2f>
	else
		return 0;
  801513:	b8 00 00 00 00       	mov    $0x0,%eax
}
  801518:	c9                   	leave  
  801519:	c3                   	ret    

0080151a <sys_isUHeapPlacementStrategyNEXTFIT>:
uint32 sys_isUHeapPlacementStrategyNEXTFIT()
{
  80151a:	55                   	push   %ebp
  80151b:	89 e5                	mov    %esp,%ebp
  80151d:	83 ec 10             	sub    $0x10,%esp
	uint32 ret = syscall(SYS_get_heap_strategy, 0, 0, 0, 0, 0);
  801520:	6a 00                	push   $0x0
  801522:	6a 00                	push   $0x0
  801524:	6a 00                	push   $0x0
  801526:	6a 00                	push   $0x0
  801528:	6a 00                	push   $0x0
  80152a:	6a 25                	push   $0x25
  80152c:	e8 2d fb ff ff       	call   80105e <syscall>
  801531:	83 c4 18             	add    $0x18,%esp
  801534:	89 45 fc             	mov    %eax,-0x4(%ebp)
	if (ret == UHP_PLACE_NEXTFIT)
  801537:	83 7d fc 03          	cmpl   $0x3,-0x4(%ebp)
  80153b:	75 07                	jne    801544 <sys_isUHeapPlacementStrategyNEXTFIT+0x2a>
		return 1;
  80153d:	b8 01 00 00 00       	mov    $0x1,%eax
  801542:	eb 05                	jmp    801549 <sys_isUHeapPlacementStrategyNEXTFIT+0x2f>
	else
		return 0;
  801544:	b8 00 00 00 00       	mov    $0x0,%eax
}
  801549:	c9                   	leave  
  80154a:	c3                   	ret    

0080154b <sys_isUHeapPlacementStrategyWORSTFIT>:
uint32 sys_isUHeapPlacementStrategyWORSTFIT()
{
  80154b:	55                   	push   %ebp
  80154c:	89 e5                	mov    %esp,%ebp
  80154e:	83 ec 10             	sub    $0x10,%esp
	uint32 ret = syscall(SYS_get_heap_strategy, 0, 0, 0, 0, 0);
  801551:	6a 00                	push   $0x0
  801553:	6a 00                	push   $0x0
  801555:	6a 00                	push   $0x0
  801557:	6a 00                	push   $0x0
  801559:	6a 00                	push   $0x0
  80155b:	6a 25                	push   $0x25
  80155d:	e8 fc fa ff ff       	call   80105e <syscall>
  801562:	83 c4 18             	add    $0x18,%esp
  801565:	89 45 fc             	mov    %eax,-0x4(%ebp)
	if (ret == UHP_PLACE_WORSTFIT)
  801568:	83 7d fc 04          	cmpl   $0x4,-0x4(%ebp)
  80156c:	75 07                	jne    801575 <sys_isUHeapPlacementStrategyWORSTFIT+0x2a>
		return 1;
  80156e:	b8 01 00 00 00       	mov    $0x1,%eax
  801573:	eb 05                	jmp    80157a <sys_isUHeapPlacementStrategyWORSTFIT+0x2f>
	else
		return 0;
  801575:	b8 00 00 00 00       	mov    $0x0,%eax
}
  80157a:	c9                   	leave  
  80157b:	c3                   	ret    

0080157c <sys_set_uheap_strategy>:

void sys_set_uheap_strategy(uint32 heapStrategy)
{
  80157c:	55                   	push   %ebp
  80157d:	89 e5                	mov    %esp,%ebp
	syscall(SYS_set_heap_strategy, heapStrategy, 0, 0, 0, 0);
  80157f:	6a 00                	push   $0x0
  801581:	6a 00                	push   $0x0
  801583:	6a 00                	push   $0x0
  801585:	6a 00                	push   $0x0
  801587:	ff 75 08             	pushl  0x8(%ebp)
  80158a:	6a 26                	push   $0x26
  80158c:	e8 cd fa ff ff       	call   80105e <syscall>
  801591:	83 c4 18             	add    $0x18,%esp
	return ;
  801594:	90                   	nop
}
  801595:	c9                   	leave  
  801596:	c3                   	ret    

00801597 <sys_check_LRU_lists>:

//2020
int sys_check_LRU_lists(uint32* active_list_content, uint32* second_list_content, int actual_active_list_size, int actual_second_list_size)
{
  801597:	55                   	push   %ebp
  801598:	89 e5                	mov    %esp,%ebp
  80159a:	53                   	push   %ebx
	return syscall(SYS_check_LRU_lists, (uint32)active_list_content, (uint32)second_list_content, (uint32)actual_active_list_size, (uint32)actual_second_list_size, 0);
  80159b:	8b 5d 14             	mov    0x14(%ebp),%ebx
  80159e:	8b 4d 10             	mov    0x10(%ebp),%ecx
  8015a1:	8b 55 0c             	mov    0xc(%ebp),%edx
  8015a4:	8b 45 08             	mov    0x8(%ebp),%eax
  8015a7:	6a 00                	push   $0x0
  8015a9:	53                   	push   %ebx
  8015aa:	51                   	push   %ecx
  8015ab:	52                   	push   %edx
  8015ac:	50                   	push   %eax
  8015ad:	6a 27                	push   $0x27
  8015af:	e8 aa fa ff ff       	call   80105e <syscall>
  8015b4:	83 c4 18             	add    $0x18,%esp
}
  8015b7:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  8015ba:	c9                   	leave  
  8015bb:	c3                   	ret    

008015bc <sys_check_LRU_lists_free>:

int sys_check_LRU_lists_free(uint32* list_content, int list_size)
{
  8015bc:	55                   	push   %ebp
  8015bd:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_LRU_lists_free, (uint32)list_content, (uint32)list_size , 0, 0, 0);
  8015bf:	8b 55 0c             	mov    0xc(%ebp),%edx
  8015c2:	8b 45 08             	mov    0x8(%ebp),%eax
  8015c5:	6a 00                	push   $0x0
  8015c7:	6a 00                	push   $0x0
  8015c9:	6a 00                	push   $0x0
  8015cb:	52                   	push   %edx
  8015cc:	50                   	push   %eax
  8015cd:	6a 28                	push   $0x28
  8015cf:	e8 8a fa ff ff       	call   80105e <syscall>
  8015d4:	83 c4 18             	add    $0x18,%esp
}
  8015d7:	c9                   	leave  
  8015d8:	c3                   	ret    

008015d9 <sys_check_WS_list>:

int sys_check_WS_list(uint32* WS_list_content, int actual_WS_list_size, uint32 last_WS_element_content, bool chk_in_order)
{
  8015d9:	55                   	push   %ebp
  8015da:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_WS_list, (uint32)WS_list_content, (uint32)actual_WS_list_size , last_WS_element_content, (uint32)chk_in_order, 0);
  8015dc:	8b 4d 14             	mov    0x14(%ebp),%ecx
  8015df:	8b 55 0c             	mov    0xc(%ebp),%edx
  8015e2:	8b 45 08             	mov    0x8(%ebp),%eax
  8015e5:	6a 00                	push   $0x0
  8015e7:	51                   	push   %ecx
  8015e8:	ff 75 10             	pushl  0x10(%ebp)
  8015eb:	52                   	push   %edx
  8015ec:	50                   	push   %eax
  8015ed:	6a 29                	push   $0x29
  8015ef:	e8 6a fa ff ff       	call   80105e <syscall>
  8015f4:	83 c4 18             	add    $0x18,%esp
}
  8015f7:	c9                   	leave  
  8015f8:	c3                   	ret    

008015f9 <sys_allocate_chunk>:
void sys_allocate_chunk(uint32 virtual_address, uint32 size, uint32 perms)
{
  8015f9:	55                   	push   %ebp
  8015fa:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_chunk_in_mem, virtual_address, size, perms, 0, 0);
  8015fc:	6a 00                	push   $0x0
  8015fe:	6a 00                	push   $0x0
  801600:	ff 75 10             	pushl  0x10(%ebp)
  801603:	ff 75 0c             	pushl  0xc(%ebp)
  801606:	ff 75 08             	pushl  0x8(%ebp)
  801609:	6a 12                	push   $0x12
  80160b:	e8 4e fa ff ff       	call   80105e <syscall>
  801610:	83 c4 18             	add    $0x18,%esp
	return ;
  801613:	90                   	nop
}
  801614:	c9                   	leave  
  801615:	c3                   	ret    

00801616 <sys_utilities>:
void sys_utilities(char* utilityName, int value)
{
  801616:	55                   	push   %ebp
  801617:	89 e5                	mov    %esp,%ebp
	syscall(SYS_utilities, (uint32)utilityName, value, 0, 0, 0);
  801619:	8b 55 0c             	mov    0xc(%ebp),%edx
  80161c:	8b 45 08             	mov    0x8(%ebp),%eax
  80161f:	6a 00                	push   $0x0
  801621:	6a 00                	push   $0x0
  801623:	6a 00                	push   $0x0
  801625:	52                   	push   %edx
  801626:	50                   	push   %eax
  801627:	6a 2a                	push   $0x2a
  801629:	e8 30 fa ff ff       	call   80105e <syscall>
  80162e:	83 c4 18             	add    $0x18,%esp
	return;
  801631:	90                   	nop
}
  801632:	c9                   	leave  
  801633:	c3                   	ret    

00801634 <sys_sbrk>:


//TODO: [PROJECT'24.MS1 - #02] [2] SYSTEM CALLS - Implement these system calls
void* sys_sbrk(int increment)
{
  801634:	55                   	push   %ebp
  801635:	89 e5                	mov    %esp,%ebp
	return (void *)syscall(SYS_SBRK, increment, 0, 0, 0, 0);
  801637:	8b 45 08             	mov    0x8(%ebp),%eax
  80163a:	6a 00                	push   $0x0
  80163c:	6a 00                	push   $0x0
  80163e:	6a 00                	push   $0x0
  801640:	6a 00                	push   $0x0
  801642:	50                   	push   %eax
  801643:	6a 2b                	push   $0x2b
  801645:	e8 14 fa ff ff       	call   80105e <syscall>
  80164a:	83 c4 18             	add    $0x18,%esp
}
  80164d:	c9                   	leave  
  80164e:	c3                   	ret    

0080164f <sys_free_user_mem>:

void sys_free_user_mem(uint32 virtual_address, uint32 size)
{
  80164f:	55                   	push   %ebp
  801650:	89 e5                	mov    %esp,%ebp
	syscall(SYS_FREE_USER_MEM, virtual_address, size, 0, 0, 0);
  801652:	6a 00                	push   $0x0
  801654:	6a 00                	push   $0x0
  801656:	6a 00                	push   $0x0
  801658:	ff 75 0c             	pushl  0xc(%ebp)
  80165b:	ff 75 08             	pushl  0x8(%ebp)
  80165e:	6a 2c                	push   $0x2c
  801660:	e8 f9 f9 ff ff       	call   80105e <syscall>
  801665:	83 c4 18             	add    $0x18,%esp
	return;
  801668:	90                   	nop
}
  801669:	c9                   	leave  
  80166a:	c3                   	ret    

0080166b <sys_allocate_user_mem>:

void sys_allocate_user_mem(uint32 virtual_address, uint32 size)
{
  80166b:	55                   	push   %ebp
  80166c:	89 e5                	mov    %esp,%ebp
	syscall(SYS_ALLOCATE_USER_MEM, virtual_address, size, 0, 0, 0);
  80166e:	6a 00                	push   $0x0
  801670:	6a 00                	push   $0x0
  801672:	6a 00                	push   $0x0
  801674:	ff 75 0c             	pushl  0xc(%ebp)
  801677:	ff 75 08             	pushl  0x8(%ebp)
  80167a:	6a 2d                	push   $0x2d
  80167c:	e8 dd f9 ff ff       	call   80105e <syscall>
  801681:	83 c4 18             	add    $0x18,%esp
	return;
  801684:	90                   	nop
}
  801685:	c9                   	leave  
  801686:	c3                   	ret    

00801687 <env_sleep>:
#include <inc/lib.h>
#include <inc/timerreg.h>

void
env_sleep(uint32 approxMilliSeconds)
{
  801687:	55                   	push   %ebp
  801688:	89 e5                	mov    %esp,%ebp
  80168a:	83 ec 28             	sub    $0x28,%esp
//	cprintf("%s go to sleep...\n", myEnv->prog_name);
	uint32 time_in_cycles=approxMilliSeconds*CYCLES_PER_MILLISEC;
  80168d:	8b 55 08             	mov    0x8(%ebp),%edx
  801690:	89 d0                	mov    %edx,%eax
  801692:	c1 e0 02             	shl    $0x2,%eax
  801695:	01 d0                	add    %edx,%eax
  801697:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  80169e:	01 d0                	add    %edx,%eax
  8016a0:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  8016a7:	01 d0                	add    %edx,%eax
  8016a9:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  8016b0:	01 d0                	add    %edx,%eax
  8016b2:	c1 e0 04             	shl    $0x4,%eax
  8016b5:	89 45 f0             	mov    %eax,-0x10(%ebp)
	uint32 cycles_counter =0;
  8016b8:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)

	struct uint64 baseTime = sys_get_virtual_time() ;
  8016bf:	8d 45 e8             	lea    -0x18(%ebp),%eax
  8016c2:	83 ec 0c             	sub    $0xc,%esp
  8016c5:	50                   	push   %eax
  8016c6:	e8 c8 fc ff ff       	call   801393 <sys_get_virtual_time>
  8016cb:	83 c4 0c             	add    $0xc,%esp
	while(cycles_counter<time_in_cycles)
  8016ce:	eb 41                	jmp    801711 <env_sleep+0x8a>
	{
		struct uint64 currentTime = sys_get_virtual_time() ;
  8016d0:	8d 45 e0             	lea    -0x20(%ebp),%eax
  8016d3:	83 ec 0c             	sub    $0xc,%esp
  8016d6:	50                   	push   %eax
  8016d7:	e8 b7 fc ff ff       	call   801393 <sys_get_virtual_time>
  8016dc:	83 c4 0c             	add    $0xc,%esp

		// update the cycles_count
		#define M32 0xffffffff
		// subtract basetime from current time
		struct uint64 res;
		res.low = (currentTime.low - baseTime.low) & M32;
  8016df:	8b 55 e0             	mov    -0x20(%ebp),%edx
  8016e2:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8016e5:	29 c2                	sub    %eax,%edx
  8016e7:	89 d0                	mov    %edx,%eax
  8016e9:	89 45 d8             	mov    %eax,-0x28(%ebp)
		res.hi = (currentTime.hi - baseTime.hi - (res.low > currentTime.low)) & M32;
  8016ec:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  8016ef:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8016f2:	89 d1                	mov    %edx,%ecx
  8016f4:	29 c1                	sub    %eax,%ecx
  8016f6:	8b 55 d8             	mov    -0x28(%ebp),%edx
  8016f9:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8016fc:	39 c2                	cmp    %eax,%edx
  8016fe:	0f 97 c0             	seta   %al
  801701:	0f b6 c0             	movzbl %al,%eax
  801704:	29 c1                	sub    %eax,%ecx
  801706:	89 c8                	mov    %ecx,%eax
  801708:	89 45 dc             	mov    %eax,-0x24(%ebp)

		//update cycles_count with result
		cycles_counter = res.low;
  80170b:	8b 45 d8             	mov    -0x28(%ebp),%eax
  80170e:	89 45 f4             	mov    %eax,-0xc(%ebp)
//	cprintf("%s go to sleep...\n", myEnv->prog_name);
	uint32 time_in_cycles=approxMilliSeconds*CYCLES_PER_MILLISEC;
	uint32 cycles_counter =0;

	struct uint64 baseTime = sys_get_virtual_time() ;
	while(cycles_counter<time_in_cycles)
  801711:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801714:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  801717:	72 b7                	jb     8016d0 <env_sleep+0x49>
//				,cycles_counter
//				);
	}
	//cprintf("%s [%d] wake up now!\n", myEnv->prog_name, myEnv->env_id);

}
  801719:	90                   	nop
  80171a:	c9                   	leave  
  80171b:	c3                   	ret    

0080171c <busy_wait>:

//2017
uint32 busy_wait(uint32 loopMax)
{
  80171c:	55                   	push   %ebp
  80171d:	89 e5                	mov    %esp,%ebp
  80171f:	83 ec 10             	sub    $0x10,%esp
	uint32 i = 0 ;
  801722:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	while (i < loopMax) i++;
  801729:	eb 03                	jmp    80172e <busy_wait+0x12>
  80172b:	ff 45 fc             	incl   -0x4(%ebp)
  80172e:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801731:	3b 45 08             	cmp    0x8(%ebp),%eax
  801734:	72 f5                	jb     80172b <busy_wait+0xf>
	return i;
  801736:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  801739:	c9                   	leave  
  80173a:	c3                   	ret    

0080173b <_panic>:
 * It prints "panic: <message>", then causes a breakpoint exception,
 * which causes FOS to enter the FOS kernel monitor.
 */
void
_panic(const char *file, int line, const char *fmt,...)
{
  80173b:	55                   	push   %ebp
  80173c:	89 e5                	mov    %esp,%ebp
  80173e:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	va_start(ap, fmt);
  801741:	8d 45 10             	lea    0x10(%ebp),%eax
  801744:	83 c0 04             	add    $0x4,%eax
  801747:	89 45 f4             	mov    %eax,-0xc(%ebp)
	// Print the panic message
	if (argv0)
  80174a:	a1 24 30 80 00       	mov    0x803024,%eax
  80174f:	85 c0                	test   %eax,%eax
  801751:	74 16                	je     801769 <_panic+0x2e>
		cprintf("%s: ", argv0);
  801753:	a1 24 30 80 00       	mov    0x803024,%eax
  801758:	83 ec 08             	sub    $0x8,%esp
  80175b:	50                   	push   %eax
  80175c:	68 78 20 80 00       	push   $0x802078
  801761:	e8 5e eb ff ff       	call   8002c4 <cprintf>
  801766:	83 c4 10             	add    $0x10,%esp
	cprintf("user panic in %s at %s:%d: ", binaryname, file, line);
  801769:	a1 00 30 80 00       	mov    0x803000,%eax
  80176e:	ff 75 0c             	pushl  0xc(%ebp)
  801771:	ff 75 08             	pushl  0x8(%ebp)
  801774:	50                   	push   %eax
  801775:	68 7d 20 80 00       	push   $0x80207d
  80177a:	e8 45 eb ff ff       	call   8002c4 <cprintf>
  80177f:	83 c4 10             	add    $0x10,%esp
	vcprintf(fmt, ap);
  801782:	8b 45 10             	mov    0x10(%ebp),%eax
  801785:	83 ec 08             	sub    $0x8,%esp
  801788:	ff 75 f4             	pushl  -0xc(%ebp)
  80178b:	50                   	push   %eax
  80178c:	e8 c8 ea ff ff       	call   800259 <vcprintf>
  801791:	83 c4 10             	add    $0x10,%esp
	vcprintf("\n", NULL);
  801794:	83 ec 08             	sub    $0x8,%esp
  801797:	6a 00                	push   $0x0
  801799:	68 99 20 80 00       	push   $0x802099
  80179e:	e8 b6 ea ff ff       	call   800259 <vcprintf>
  8017a3:	83 c4 10             	add    $0x10,%esp
	// Cause a breakpoint exception
//	while (1);
//		asm volatile("int3");

	//2013: exit the panic env only
	exit() ;
  8017a6:	e8 37 ea ff ff       	call   8001e2 <exit>

	// should not return here
	while (1) ;
  8017ab:	eb fe                	jmp    8017ab <_panic+0x70>

008017ad <CheckWSArrayWithoutLastIndex>:
}

void CheckWSArrayWithoutLastIndex(uint32 *expectedPages, int arraySize)
{
  8017ad:	55                   	push   %ebp
  8017ae:	89 e5                	mov    %esp,%ebp
  8017b0:	83 ec 28             	sub    $0x28,%esp
	if (arraySize != myEnv->page_WS_max_size)
  8017b3:	a1 04 30 80 00       	mov    0x803004,%eax
  8017b8:	8b 90 84 00 00 00    	mov    0x84(%eax),%edx
  8017be:	8b 45 0c             	mov    0xc(%ebp),%eax
  8017c1:	39 c2                	cmp    %eax,%edx
  8017c3:	74 14                	je     8017d9 <CheckWSArrayWithoutLastIndex+0x2c>
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
  8017c5:	83 ec 04             	sub    $0x4,%esp
  8017c8:	68 9c 20 80 00       	push   $0x80209c
  8017cd:	6a 26                	push   $0x26
  8017cf:	68 e8 20 80 00       	push   $0x8020e8
  8017d4:	e8 62 ff ff ff       	call   80173b <_panic>
	}
	int expectedNumOfEmptyLocs = 0;
  8017d9:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	for (int e = 0; e < arraySize; e++) {
  8017e0:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  8017e7:	e9 c5 00 00 00       	jmp    8018b1 <CheckWSArrayWithoutLastIndex+0x104>
		if (expectedPages[e] == 0) {
  8017ec:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8017ef:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  8017f6:	8b 45 08             	mov    0x8(%ebp),%eax
  8017f9:	01 d0                	add    %edx,%eax
  8017fb:	8b 00                	mov    (%eax),%eax
  8017fd:	85 c0                	test   %eax,%eax
  8017ff:	75 08                	jne    801809 <CheckWSArrayWithoutLastIndex+0x5c>
			expectedNumOfEmptyLocs++;
  801801:	ff 45 f4             	incl   -0xc(%ebp)
			continue;
  801804:	e9 a5 00 00 00       	jmp    8018ae <CheckWSArrayWithoutLastIndex+0x101>
		}
		int found = 0;
  801809:	c7 45 ec 00 00 00 00 	movl   $0x0,-0x14(%ebp)
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  801810:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
  801817:	eb 69                	jmp    801882 <CheckWSArrayWithoutLastIndex+0xd5>
			if (myEnv->__uptr_pws[w].empty == 0) {
  801819:	a1 04 30 80 00       	mov    0x803004,%eax
  80181e:	8b 88 38 da 01 00    	mov    0x1da38(%eax),%ecx
  801824:	8b 55 e8             	mov    -0x18(%ebp),%edx
  801827:	89 d0                	mov    %edx,%eax
  801829:	01 c0                	add    %eax,%eax
  80182b:	01 d0                	add    %edx,%eax
  80182d:	c1 e0 03             	shl    $0x3,%eax
  801830:	01 c8                	add    %ecx,%eax
  801832:	8a 40 04             	mov    0x4(%eax),%al
  801835:	84 c0                	test   %al,%al
  801837:	75 46                	jne    80187f <CheckWSArrayWithoutLastIndex+0xd2>
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  801839:	a1 04 30 80 00       	mov    0x803004,%eax
  80183e:	8b 88 38 da 01 00    	mov    0x1da38(%eax),%ecx
  801844:	8b 55 e8             	mov    -0x18(%ebp),%edx
  801847:	89 d0                	mov    %edx,%eax
  801849:	01 c0                	add    %eax,%eax
  80184b:	01 d0                	add    %edx,%eax
  80184d:	c1 e0 03             	shl    $0x3,%eax
  801850:	01 c8                	add    %ecx,%eax
  801852:	8b 00                	mov    (%eax),%eax
  801854:	89 45 dc             	mov    %eax,-0x24(%ebp)
  801857:	8b 45 dc             	mov    -0x24(%ebp),%eax
  80185a:	25 00 f0 ff ff       	and    $0xfffff000,%eax
  80185f:	89 c2                	mov    %eax,%edx
						== expectedPages[e]) {
  801861:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801864:	8d 0c 85 00 00 00 00 	lea    0x0(,%eax,4),%ecx
  80186b:	8b 45 08             	mov    0x8(%ebp),%eax
  80186e:	01 c8                	add    %ecx,%eax
  801870:	8b 00                	mov    (%eax),%eax
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
			if (myEnv->__uptr_pws[w].empty == 0) {
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  801872:	39 c2                	cmp    %eax,%edx
  801874:	75 09                	jne    80187f <CheckWSArrayWithoutLastIndex+0xd2>
						== expectedPages[e]) {
					found = 1;
  801876:	c7 45 ec 01 00 00 00 	movl   $0x1,-0x14(%ebp)
					break;
  80187d:	eb 15                	jmp    801894 <CheckWSArrayWithoutLastIndex+0xe7>
		if (expectedPages[e] == 0) {
			expectedNumOfEmptyLocs++;
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  80187f:	ff 45 e8             	incl   -0x18(%ebp)
  801882:	a1 04 30 80 00       	mov    0x803004,%eax
  801887:	8b 90 84 00 00 00    	mov    0x84(%eax),%edx
  80188d:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801890:	39 c2                	cmp    %eax,%edx
  801892:	77 85                	ja     801819 <CheckWSArrayWithoutLastIndex+0x6c>
					found = 1;
					break;
				}
			}
		}
		if (!found)
  801894:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  801898:	75 14                	jne    8018ae <CheckWSArrayWithoutLastIndex+0x101>
			panic(
  80189a:	83 ec 04             	sub    $0x4,%esp
  80189d:	68 f4 20 80 00       	push   $0x8020f4
  8018a2:	6a 3a                	push   $0x3a
  8018a4:	68 e8 20 80 00       	push   $0x8020e8
  8018a9:	e8 8d fe ff ff       	call   80173b <_panic>
	if (arraySize != myEnv->page_WS_max_size)
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
	}
	int expectedNumOfEmptyLocs = 0;
	for (int e = 0; e < arraySize; e++) {
  8018ae:	ff 45 f0             	incl   -0x10(%ebp)
  8018b1:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8018b4:	3b 45 0c             	cmp    0xc(%ebp),%eax
  8018b7:	0f 8c 2f ff ff ff    	jl     8017ec <CheckWSArrayWithoutLastIndex+0x3f>
		}
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
  8018bd:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  8018c4:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
  8018cb:	eb 26                	jmp    8018f3 <CheckWSArrayWithoutLastIndex+0x146>
		if (myEnv->__uptr_pws[w].empty == 1) {
  8018cd:	a1 04 30 80 00       	mov    0x803004,%eax
  8018d2:	8b 88 38 da 01 00    	mov    0x1da38(%eax),%ecx
  8018d8:	8b 55 e0             	mov    -0x20(%ebp),%edx
  8018db:	89 d0                	mov    %edx,%eax
  8018dd:	01 c0                	add    %eax,%eax
  8018df:	01 d0                	add    %edx,%eax
  8018e1:	c1 e0 03             	shl    $0x3,%eax
  8018e4:	01 c8                	add    %ecx,%eax
  8018e6:	8a 40 04             	mov    0x4(%eax),%al
  8018e9:	3c 01                	cmp    $0x1,%al
  8018eb:	75 03                	jne    8018f0 <CheckWSArrayWithoutLastIndex+0x143>
			actualNumOfEmptyLocs++;
  8018ed:	ff 45 e4             	incl   -0x1c(%ebp)
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  8018f0:	ff 45 e0             	incl   -0x20(%ebp)
  8018f3:	a1 04 30 80 00       	mov    0x803004,%eax
  8018f8:	8b 90 84 00 00 00    	mov    0x84(%eax),%edx
  8018fe:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801901:	39 c2                	cmp    %eax,%edx
  801903:	77 c8                	ja     8018cd <CheckWSArrayWithoutLastIndex+0x120>
		if (myEnv->__uptr_pws[w].empty == 1) {
			actualNumOfEmptyLocs++;
		}
	}
	if (expectedNumOfEmptyLocs != actualNumOfEmptyLocs)
  801905:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801908:	3b 45 e4             	cmp    -0x1c(%ebp),%eax
  80190b:	74 14                	je     801921 <CheckWSArrayWithoutLastIndex+0x174>
		panic(
  80190d:	83 ec 04             	sub    $0x4,%esp
  801910:	68 48 21 80 00       	push   $0x802148
  801915:	6a 44                	push   $0x44
  801917:	68 e8 20 80 00       	push   $0x8020e8
  80191c:	e8 1a fe ff ff       	call   80173b <_panic>
				"PAGE WS entry checking failed... number of empty locations is not correct");
}
  801921:	90                   	nop
  801922:	c9                   	leave  
  801923:	c3                   	ret    

00801924 <__udivdi3>:
  801924:	55                   	push   %ebp
  801925:	57                   	push   %edi
  801926:	56                   	push   %esi
  801927:	53                   	push   %ebx
  801928:	83 ec 1c             	sub    $0x1c,%esp
  80192b:	8b 5c 24 30          	mov    0x30(%esp),%ebx
  80192f:	8b 4c 24 34          	mov    0x34(%esp),%ecx
  801933:	8b 7c 24 38          	mov    0x38(%esp),%edi
  801937:	89 5c 24 08          	mov    %ebx,0x8(%esp)
  80193b:	89 ca                	mov    %ecx,%edx
  80193d:	89 f8                	mov    %edi,%eax
  80193f:	8b 74 24 3c          	mov    0x3c(%esp),%esi
  801943:	85 f6                	test   %esi,%esi
  801945:	75 2d                	jne    801974 <__udivdi3+0x50>
  801947:	39 cf                	cmp    %ecx,%edi
  801949:	77 65                	ja     8019b0 <__udivdi3+0x8c>
  80194b:	89 fd                	mov    %edi,%ebp
  80194d:	85 ff                	test   %edi,%edi
  80194f:	75 0b                	jne    80195c <__udivdi3+0x38>
  801951:	b8 01 00 00 00       	mov    $0x1,%eax
  801956:	31 d2                	xor    %edx,%edx
  801958:	f7 f7                	div    %edi
  80195a:	89 c5                	mov    %eax,%ebp
  80195c:	31 d2                	xor    %edx,%edx
  80195e:	89 c8                	mov    %ecx,%eax
  801960:	f7 f5                	div    %ebp
  801962:	89 c1                	mov    %eax,%ecx
  801964:	89 d8                	mov    %ebx,%eax
  801966:	f7 f5                	div    %ebp
  801968:	89 cf                	mov    %ecx,%edi
  80196a:	89 fa                	mov    %edi,%edx
  80196c:	83 c4 1c             	add    $0x1c,%esp
  80196f:	5b                   	pop    %ebx
  801970:	5e                   	pop    %esi
  801971:	5f                   	pop    %edi
  801972:	5d                   	pop    %ebp
  801973:	c3                   	ret    
  801974:	39 ce                	cmp    %ecx,%esi
  801976:	77 28                	ja     8019a0 <__udivdi3+0x7c>
  801978:	0f bd fe             	bsr    %esi,%edi
  80197b:	83 f7 1f             	xor    $0x1f,%edi
  80197e:	75 40                	jne    8019c0 <__udivdi3+0x9c>
  801980:	39 ce                	cmp    %ecx,%esi
  801982:	72 0a                	jb     80198e <__udivdi3+0x6a>
  801984:	3b 44 24 08          	cmp    0x8(%esp),%eax
  801988:	0f 87 9e 00 00 00    	ja     801a2c <__udivdi3+0x108>
  80198e:	b8 01 00 00 00       	mov    $0x1,%eax
  801993:	89 fa                	mov    %edi,%edx
  801995:	83 c4 1c             	add    $0x1c,%esp
  801998:	5b                   	pop    %ebx
  801999:	5e                   	pop    %esi
  80199a:	5f                   	pop    %edi
  80199b:	5d                   	pop    %ebp
  80199c:	c3                   	ret    
  80199d:	8d 76 00             	lea    0x0(%esi),%esi
  8019a0:	31 ff                	xor    %edi,%edi
  8019a2:	31 c0                	xor    %eax,%eax
  8019a4:	89 fa                	mov    %edi,%edx
  8019a6:	83 c4 1c             	add    $0x1c,%esp
  8019a9:	5b                   	pop    %ebx
  8019aa:	5e                   	pop    %esi
  8019ab:	5f                   	pop    %edi
  8019ac:	5d                   	pop    %ebp
  8019ad:	c3                   	ret    
  8019ae:	66 90                	xchg   %ax,%ax
  8019b0:	89 d8                	mov    %ebx,%eax
  8019b2:	f7 f7                	div    %edi
  8019b4:	31 ff                	xor    %edi,%edi
  8019b6:	89 fa                	mov    %edi,%edx
  8019b8:	83 c4 1c             	add    $0x1c,%esp
  8019bb:	5b                   	pop    %ebx
  8019bc:	5e                   	pop    %esi
  8019bd:	5f                   	pop    %edi
  8019be:	5d                   	pop    %ebp
  8019bf:	c3                   	ret    
  8019c0:	bd 20 00 00 00       	mov    $0x20,%ebp
  8019c5:	89 eb                	mov    %ebp,%ebx
  8019c7:	29 fb                	sub    %edi,%ebx
  8019c9:	89 f9                	mov    %edi,%ecx
  8019cb:	d3 e6                	shl    %cl,%esi
  8019cd:	89 c5                	mov    %eax,%ebp
  8019cf:	88 d9                	mov    %bl,%cl
  8019d1:	d3 ed                	shr    %cl,%ebp
  8019d3:	89 e9                	mov    %ebp,%ecx
  8019d5:	09 f1                	or     %esi,%ecx
  8019d7:	89 4c 24 0c          	mov    %ecx,0xc(%esp)
  8019db:	89 f9                	mov    %edi,%ecx
  8019dd:	d3 e0                	shl    %cl,%eax
  8019df:	89 c5                	mov    %eax,%ebp
  8019e1:	89 d6                	mov    %edx,%esi
  8019e3:	88 d9                	mov    %bl,%cl
  8019e5:	d3 ee                	shr    %cl,%esi
  8019e7:	89 f9                	mov    %edi,%ecx
  8019e9:	d3 e2                	shl    %cl,%edx
  8019eb:	8b 44 24 08          	mov    0x8(%esp),%eax
  8019ef:	88 d9                	mov    %bl,%cl
  8019f1:	d3 e8                	shr    %cl,%eax
  8019f3:	09 c2                	or     %eax,%edx
  8019f5:	89 d0                	mov    %edx,%eax
  8019f7:	89 f2                	mov    %esi,%edx
  8019f9:	f7 74 24 0c          	divl   0xc(%esp)
  8019fd:	89 d6                	mov    %edx,%esi
  8019ff:	89 c3                	mov    %eax,%ebx
  801a01:	f7 e5                	mul    %ebp
  801a03:	39 d6                	cmp    %edx,%esi
  801a05:	72 19                	jb     801a20 <__udivdi3+0xfc>
  801a07:	74 0b                	je     801a14 <__udivdi3+0xf0>
  801a09:	89 d8                	mov    %ebx,%eax
  801a0b:	31 ff                	xor    %edi,%edi
  801a0d:	e9 58 ff ff ff       	jmp    80196a <__udivdi3+0x46>
  801a12:	66 90                	xchg   %ax,%ax
  801a14:	8b 54 24 08          	mov    0x8(%esp),%edx
  801a18:	89 f9                	mov    %edi,%ecx
  801a1a:	d3 e2                	shl    %cl,%edx
  801a1c:	39 c2                	cmp    %eax,%edx
  801a1e:	73 e9                	jae    801a09 <__udivdi3+0xe5>
  801a20:	8d 43 ff             	lea    -0x1(%ebx),%eax
  801a23:	31 ff                	xor    %edi,%edi
  801a25:	e9 40 ff ff ff       	jmp    80196a <__udivdi3+0x46>
  801a2a:	66 90                	xchg   %ax,%ax
  801a2c:	31 c0                	xor    %eax,%eax
  801a2e:	e9 37 ff ff ff       	jmp    80196a <__udivdi3+0x46>
  801a33:	90                   	nop

00801a34 <__umoddi3>:
  801a34:	55                   	push   %ebp
  801a35:	57                   	push   %edi
  801a36:	56                   	push   %esi
  801a37:	53                   	push   %ebx
  801a38:	83 ec 1c             	sub    $0x1c,%esp
  801a3b:	8b 4c 24 30          	mov    0x30(%esp),%ecx
  801a3f:	8b 74 24 34          	mov    0x34(%esp),%esi
  801a43:	8b 7c 24 38          	mov    0x38(%esp),%edi
  801a47:	8b 44 24 3c          	mov    0x3c(%esp),%eax
  801a4b:	89 44 24 0c          	mov    %eax,0xc(%esp)
  801a4f:	89 4c 24 08          	mov    %ecx,0x8(%esp)
  801a53:	89 f3                	mov    %esi,%ebx
  801a55:	89 fa                	mov    %edi,%edx
  801a57:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  801a5b:	89 34 24             	mov    %esi,(%esp)
  801a5e:	85 c0                	test   %eax,%eax
  801a60:	75 1a                	jne    801a7c <__umoddi3+0x48>
  801a62:	39 f7                	cmp    %esi,%edi
  801a64:	0f 86 a2 00 00 00    	jbe    801b0c <__umoddi3+0xd8>
  801a6a:	89 c8                	mov    %ecx,%eax
  801a6c:	89 f2                	mov    %esi,%edx
  801a6e:	f7 f7                	div    %edi
  801a70:	89 d0                	mov    %edx,%eax
  801a72:	31 d2                	xor    %edx,%edx
  801a74:	83 c4 1c             	add    $0x1c,%esp
  801a77:	5b                   	pop    %ebx
  801a78:	5e                   	pop    %esi
  801a79:	5f                   	pop    %edi
  801a7a:	5d                   	pop    %ebp
  801a7b:	c3                   	ret    
  801a7c:	39 f0                	cmp    %esi,%eax
  801a7e:	0f 87 ac 00 00 00    	ja     801b30 <__umoddi3+0xfc>
  801a84:	0f bd e8             	bsr    %eax,%ebp
  801a87:	83 f5 1f             	xor    $0x1f,%ebp
  801a8a:	0f 84 ac 00 00 00    	je     801b3c <__umoddi3+0x108>
  801a90:	bf 20 00 00 00       	mov    $0x20,%edi
  801a95:	29 ef                	sub    %ebp,%edi
  801a97:	89 fe                	mov    %edi,%esi
  801a99:	89 7c 24 0c          	mov    %edi,0xc(%esp)
  801a9d:	89 e9                	mov    %ebp,%ecx
  801a9f:	d3 e0                	shl    %cl,%eax
  801aa1:	89 d7                	mov    %edx,%edi
  801aa3:	89 f1                	mov    %esi,%ecx
  801aa5:	d3 ef                	shr    %cl,%edi
  801aa7:	09 c7                	or     %eax,%edi
  801aa9:	89 e9                	mov    %ebp,%ecx
  801aab:	d3 e2                	shl    %cl,%edx
  801aad:	89 14 24             	mov    %edx,(%esp)
  801ab0:	89 d8                	mov    %ebx,%eax
  801ab2:	d3 e0                	shl    %cl,%eax
  801ab4:	89 c2                	mov    %eax,%edx
  801ab6:	8b 44 24 08          	mov    0x8(%esp),%eax
  801aba:	d3 e0                	shl    %cl,%eax
  801abc:	89 44 24 04          	mov    %eax,0x4(%esp)
  801ac0:	8b 44 24 08          	mov    0x8(%esp),%eax
  801ac4:	89 f1                	mov    %esi,%ecx
  801ac6:	d3 e8                	shr    %cl,%eax
  801ac8:	09 d0                	or     %edx,%eax
  801aca:	d3 eb                	shr    %cl,%ebx
  801acc:	89 da                	mov    %ebx,%edx
  801ace:	f7 f7                	div    %edi
  801ad0:	89 d3                	mov    %edx,%ebx
  801ad2:	f7 24 24             	mull   (%esp)
  801ad5:	89 c6                	mov    %eax,%esi
  801ad7:	89 d1                	mov    %edx,%ecx
  801ad9:	39 d3                	cmp    %edx,%ebx
  801adb:	0f 82 87 00 00 00    	jb     801b68 <__umoddi3+0x134>
  801ae1:	0f 84 91 00 00 00    	je     801b78 <__umoddi3+0x144>
  801ae7:	8b 54 24 04          	mov    0x4(%esp),%edx
  801aeb:	29 f2                	sub    %esi,%edx
  801aed:	19 cb                	sbb    %ecx,%ebx
  801aef:	89 d8                	mov    %ebx,%eax
  801af1:	8a 4c 24 0c          	mov    0xc(%esp),%cl
  801af5:	d3 e0                	shl    %cl,%eax
  801af7:	89 e9                	mov    %ebp,%ecx
  801af9:	d3 ea                	shr    %cl,%edx
  801afb:	09 d0                	or     %edx,%eax
  801afd:	89 e9                	mov    %ebp,%ecx
  801aff:	d3 eb                	shr    %cl,%ebx
  801b01:	89 da                	mov    %ebx,%edx
  801b03:	83 c4 1c             	add    $0x1c,%esp
  801b06:	5b                   	pop    %ebx
  801b07:	5e                   	pop    %esi
  801b08:	5f                   	pop    %edi
  801b09:	5d                   	pop    %ebp
  801b0a:	c3                   	ret    
  801b0b:	90                   	nop
  801b0c:	89 fd                	mov    %edi,%ebp
  801b0e:	85 ff                	test   %edi,%edi
  801b10:	75 0b                	jne    801b1d <__umoddi3+0xe9>
  801b12:	b8 01 00 00 00       	mov    $0x1,%eax
  801b17:	31 d2                	xor    %edx,%edx
  801b19:	f7 f7                	div    %edi
  801b1b:	89 c5                	mov    %eax,%ebp
  801b1d:	89 f0                	mov    %esi,%eax
  801b1f:	31 d2                	xor    %edx,%edx
  801b21:	f7 f5                	div    %ebp
  801b23:	89 c8                	mov    %ecx,%eax
  801b25:	f7 f5                	div    %ebp
  801b27:	89 d0                	mov    %edx,%eax
  801b29:	e9 44 ff ff ff       	jmp    801a72 <__umoddi3+0x3e>
  801b2e:	66 90                	xchg   %ax,%ax
  801b30:	89 c8                	mov    %ecx,%eax
  801b32:	89 f2                	mov    %esi,%edx
  801b34:	83 c4 1c             	add    $0x1c,%esp
  801b37:	5b                   	pop    %ebx
  801b38:	5e                   	pop    %esi
  801b39:	5f                   	pop    %edi
  801b3a:	5d                   	pop    %ebp
  801b3b:	c3                   	ret    
  801b3c:	3b 04 24             	cmp    (%esp),%eax
  801b3f:	72 06                	jb     801b47 <__umoddi3+0x113>
  801b41:	3b 7c 24 04          	cmp    0x4(%esp),%edi
  801b45:	77 0f                	ja     801b56 <__umoddi3+0x122>
  801b47:	89 f2                	mov    %esi,%edx
  801b49:	29 f9                	sub    %edi,%ecx
  801b4b:	1b 54 24 0c          	sbb    0xc(%esp),%edx
  801b4f:	89 14 24             	mov    %edx,(%esp)
  801b52:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  801b56:	8b 44 24 04          	mov    0x4(%esp),%eax
  801b5a:	8b 14 24             	mov    (%esp),%edx
  801b5d:	83 c4 1c             	add    $0x1c,%esp
  801b60:	5b                   	pop    %ebx
  801b61:	5e                   	pop    %esi
  801b62:	5f                   	pop    %edi
  801b63:	5d                   	pop    %ebp
  801b64:	c3                   	ret    
  801b65:	8d 76 00             	lea    0x0(%esi),%esi
  801b68:	2b 04 24             	sub    (%esp),%eax
  801b6b:	19 fa                	sbb    %edi,%edx
  801b6d:	89 d1                	mov    %edx,%ecx
  801b6f:	89 c6                	mov    %eax,%esi
  801b71:	e9 71 ff ff ff       	jmp    801ae7 <__umoddi3+0xb3>
  801b76:	66 90                	xchg   %ax,%ax
  801b78:	39 44 24 04          	cmp    %eax,0x4(%esp)
  801b7c:	72 ea                	jb     801b68 <__umoddi3+0x134>
  801b7e:	89 d9                	mov    %ebx,%ecx
  801b80:	e9 62 ff ff ff       	jmp    801ae7 <__umoddi3+0xb3>
