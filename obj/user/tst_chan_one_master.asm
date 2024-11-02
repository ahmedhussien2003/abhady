
obj/user/tst_chan_one_master:     file format elf32-i386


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
  800031:	e8 99 01 00 00       	call   8001cf <libmain>
1:      jmp 1b
  800036:	eb fe                	jmp    800036 <args_exist+0x5>

00800038 <_main>:
// Master program: create and run slaves, wait them to finish
#include <inc/lib.h>

void
_main(void)
{
  800038:	55                   	push   %ebp
  800039:	89 e5                	mov    %esp,%ebp
  80003b:	83 ec 38             	sub    $0x38,%esp
	int envID = sys_getenvid();
  80003e:	e8 08 18 00 00       	call   80184b <sys_getenvid>
  800043:	89 45 e8             	mov    %eax,-0x18(%ebp)
	char slavesCnt[10];
	readline("Enter the number of Slave Programs: ", slavesCnt);
  800046:	83 ec 08             	sub    $0x8,%esp
  800049:	8d 45 da             	lea    -0x26(%ebp),%eax
  80004c:	50                   	push   %eax
  80004d:	68 00 1f 80 00       	push   $0x801f00
  800052:	e8 16 0c 00 00       	call   800c6d <readline>
  800057:	83 c4 10             	add    $0x10,%esp
	int numOfSlaves = strtol(slavesCnt, NULL, 10);
  80005a:	83 ec 04             	sub    $0x4,%esp
  80005d:	6a 0a                	push   $0xa
  80005f:	6a 00                	push   $0x0
  800061:	8d 45 da             	lea    -0x26(%ebp),%eax
  800064:	50                   	push   %eax
  800065:	e8 6b 11 00 00       	call   8011d5 <strtol>
  80006a:	83 c4 10             	add    $0x10,%esp
  80006d:	89 45 f4             	mov    %eax,-0xc(%ebp)

	//Create and run slave programs that should sleep
	int id;
	for (int i = 0; i < numOfSlaves; ++i)
  800070:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  800077:	eb 68                	jmp    8000e1 <_main+0xa9>
	{
		id = sys_create_env("tstChanOneSlave", (myEnv->page_WS_max_size),(myEnv->SecondListSize), (myEnv->percentage_of_WS_pages_to_be_removed));
  800079:	a1 04 30 80 00       	mov    0x803004,%eax
  80007e:	8b 90 3c da 01 00    	mov    0x1da3c(%eax),%edx
  800084:	a1 04 30 80 00       	mov    0x803004,%eax
  800089:	8b 80 34 da 01 00    	mov    0x1da34(%eax),%eax
  80008f:	89 c1                	mov    %eax,%ecx
  800091:	a1 04 30 80 00       	mov    0x803004,%eax
  800096:	8b 80 84 00 00 00    	mov    0x84(%eax),%eax
  80009c:	52                   	push   %edx
  80009d:	51                   	push   %ecx
  80009e:	50                   	push   %eax
  80009f:	68 25 1f 80 00       	push   $0x801f25
  8000a4:	e8 4d 17 00 00       	call   8017f6 <sys_create_env>
  8000a9:	83 c4 10             	add    $0x10,%esp
  8000ac:	89 45 e4             	mov    %eax,-0x1c(%ebp)
		if (id== E_ENV_CREATION_ERROR)
  8000af:	83 7d e4 ef          	cmpl   $0xffffffef,-0x1c(%ebp)
  8000b3:	75 1b                	jne    8000d0 <_main+0x98>
		{
			cprintf("\n%~insufficient number of processes in the system! only %d slave processes are created\n", i);
  8000b5:	83 ec 08             	sub    $0x8,%esp
  8000b8:	ff 75 f0             	pushl  -0x10(%ebp)
  8000bb:	68 38 1f 80 00       	push   $0x801f38
  8000c0:	e8 14 05 00 00       	call   8005d9 <cprintf>
  8000c5:	83 c4 10             	add    $0x10,%esp
			numOfSlaves = i;
  8000c8:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8000cb:	89 45 f4             	mov    %eax,-0xc(%ebp)
			break;
  8000ce:	eb 19                	jmp    8000e9 <_main+0xb1>
		}
		sys_run_env(id);
  8000d0:	83 ec 0c             	sub    $0xc,%esp
  8000d3:	ff 75 e4             	pushl  -0x1c(%ebp)
  8000d6:	e8 39 17 00 00       	call   801814 <sys_run_env>
  8000db:	83 c4 10             	add    $0x10,%esp
	readline("Enter the number of Slave Programs: ", slavesCnt);
	int numOfSlaves = strtol(slavesCnt, NULL, 10);

	//Create and run slave programs that should sleep
	int id;
	for (int i = 0; i < numOfSlaves; ++i)
  8000de:	ff 45 f0             	incl   -0x10(%ebp)
  8000e1:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8000e4:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  8000e7:	7c 90                	jl     800079 <_main+0x41>
		}
		sys_run_env(id);
	}

	//Wait until all slaves are blocked
	int numOfBlockedProcesses = 0;
  8000e9:	c7 45 d4 00 00 00 00 	movl   $0x0,-0x2c(%ebp)
	sys_utilities("__GetChanQueueSize__", (uint32)(&numOfBlockedProcesses));
  8000f0:	8d 45 d4             	lea    -0x2c(%ebp),%eax
  8000f3:	83 ec 08             	sub    $0x8,%esp
  8000f6:	50                   	push   %eax
  8000f7:	68 90 1f 80 00       	push   $0x801f90
  8000fc:	e8 32 1a 00 00       	call   801b33 <sys_utilities>
  800101:	83 c4 10             	add    $0x10,%esp
	int cnt = 0;
  800104:	c7 45 ec 00 00 00 00 	movl   $0x0,-0x14(%ebp)
	while (numOfBlockedProcesses != numOfSlaves)
  80010b:	eb 4a                	jmp    800157 <_main+0x11f>
	{
		env_sleep(1000);
  80010d:	83 ec 0c             	sub    $0xc,%esp
  800110:	68 e8 03 00 00       	push   $0x3e8
  800115:	e8 8a 1a 00 00       	call   801ba4 <env_sleep>
  80011a:	83 c4 10             	add    $0x10,%esp
		cnt++ ;
  80011d:	ff 45 ec             	incl   -0x14(%ebp)
		if (cnt == numOfSlaves)
  800120:	8b 45 ec             	mov    -0x14(%ebp),%eax
  800123:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  800126:	75 1b                	jne    800143 <_main+0x10b>
		{
			panic("%~test channels failed! unexpected number of blocked slaves. Expected = %d, Current = %d", numOfSlaves, numOfBlockedProcesses);
  800128:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  80012b:	83 ec 0c             	sub    $0xc,%esp
  80012e:	50                   	push   %eax
  80012f:	ff 75 f4             	pushl  -0xc(%ebp)
  800132:	68 a8 1f 80 00       	push   $0x801fa8
  800137:	6a 25                	push   $0x25
  800139:	68 01 20 80 00       	push   $0x802001
  80013e:	e8 d9 01 00 00       	call   80031c <_panic>
		}
		sys_utilities("__GetChanQueueSize__", (uint32)(&numOfBlockedProcesses));
  800143:	8d 45 d4             	lea    -0x2c(%ebp),%eax
  800146:	83 ec 08             	sub    $0x8,%esp
  800149:	50                   	push   %eax
  80014a:	68 90 1f 80 00       	push   $0x801f90
  80014f:	e8 df 19 00 00       	call   801b33 <sys_utilities>
  800154:	83 c4 10             	add    $0x10,%esp

	//Wait until all slaves are blocked
	int numOfBlockedProcesses = 0;
	sys_utilities("__GetChanQueueSize__", (uint32)(&numOfBlockedProcesses));
	int cnt = 0;
	while (numOfBlockedProcesses != numOfSlaves)
  800157:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  80015a:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  80015d:	75 ae                	jne    80010d <_main+0xd5>
			panic("%~test channels failed! unexpected number of blocked slaves. Expected = %d, Current = %d", numOfSlaves, numOfBlockedProcesses);
		}
		sys_utilities("__GetChanQueueSize__", (uint32)(&numOfBlockedProcesses));
	}

	rsttst();
  80015f:	e8 de 17 00 00       	call   801942 <rsttst>

	//Wakeup one
	sys_utilities("__WakeupOne__", 0);
  800164:	83 ec 08             	sub    $0x8,%esp
  800167:	6a 00                	push   $0x0
  800169:	68 1c 20 80 00       	push   $0x80201c
  80016e:	e8 c0 19 00 00       	call   801b33 <sys_utilities>
  800173:	83 c4 10             	add    $0x10,%esp

	//Wait until all slave finished
	cnt = 0;
  800176:	c7 45 ec 00 00 00 00 	movl   $0x0,-0x14(%ebp)
	while (gettst() != numOfSlaves)
  80017d:	eb 2f                	jmp    8001ae <_main+0x176>
	{
		env_sleep(5000);
  80017f:	83 ec 0c             	sub    $0xc,%esp
  800182:	68 88 13 00 00       	push   $0x1388
  800187:	e8 18 1a 00 00       	call   801ba4 <env_sleep>
  80018c:	83 c4 10             	add    $0x10,%esp
		cnt++ ;
  80018f:	ff 45 ec             	incl   -0x14(%ebp)
		if (cnt == numOfSlaves)
  800192:	8b 45 ec             	mov    -0x14(%ebp),%eax
  800195:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  800198:	75 14                	jne    8001ae <_main+0x176>
		{
			panic("%~test channels failed! not all slaves finished");
  80019a:	83 ec 04             	sub    $0x4,%esp
  80019d:	68 2c 20 80 00       	push   $0x80202c
  8001a2:	6a 37                	push   $0x37
  8001a4:	68 01 20 80 00       	push   $0x802001
  8001a9:	e8 6e 01 00 00       	call   80031c <_panic>
	//Wakeup one
	sys_utilities("__WakeupOne__", 0);

	//Wait until all slave finished
	cnt = 0;
	while (gettst() != numOfSlaves)
  8001ae:	e8 09 18 00 00       	call   8019bc <gettst>
  8001b3:	89 c2                	mov    %eax,%edx
  8001b5:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8001b8:	39 c2                	cmp    %eax,%edx
  8001ba:	75 c3                	jne    80017f <_main+0x147>
		{
			panic("%~test channels failed! not all slaves finished");
		}
	}

	cprintf("Congratulations!! Test of Channel (sleep & wakeup ONE) completed successfully!!\n\n\n");
  8001bc:	83 ec 0c             	sub    $0xc,%esp
  8001bf:	68 5c 20 80 00       	push   $0x80205c
  8001c4:	e8 10 04 00 00       	call   8005d9 <cprintf>
  8001c9:	83 c4 10             	add    $0x10,%esp

	return;
  8001cc:	90                   	nop
}
  8001cd:	c9                   	leave  
  8001ce:	c3                   	ret    

008001cf <libmain>:

volatile struct Env *myEnv = NULL;
volatile char *binaryname = "(PROGRAM NAME UNKNOWN)";
void
libmain(int argc, char **argv)
{
  8001cf:	55                   	push   %ebp
  8001d0:	89 e5                	mov    %esp,%ebp
  8001d2:	83 ec 18             	sub    $0x18,%esp
	int envIndex = sys_getenvindex();
  8001d5:	e8 8a 16 00 00       	call   801864 <sys_getenvindex>
  8001da:	89 45 f4             	mov    %eax,-0xc(%ebp)

	myEnv = &(envs[envIndex]);
  8001dd:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8001e0:	89 d0                	mov    %edx,%eax
  8001e2:	c1 e0 06             	shl    $0x6,%eax
  8001e5:	29 d0                	sub    %edx,%eax
  8001e7:	c1 e0 02             	shl    $0x2,%eax
  8001ea:	01 d0                	add    %edx,%eax
  8001ec:	8d 0c 85 00 00 00 00 	lea    0x0(,%eax,4),%ecx
  8001f3:	01 c8                	add    %ecx,%eax
  8001f5:	c1 e0 03             	shl    $0x3,%eax
  8001f8:	01 d0                	add    %edx,%eax
  8001fa:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  800201:	29 c2                	sub    %eax,%edx
  800203:	8d 04 95 00 00 00 00 	lea    0x0(,%edx,4),%eax
  80020a:	89 c2                	mov    %eax,%edx
  80020c:	8d 82 00 00 c0 ee    	lea    -0x11400000(%edx),%eax
  800212:	a3 04 30 80 00       	mov    %eax,0x803004

	//SET THE PROGRAM NAME
	if (myEnv->prog_name[0] != '\0')
  800217:	a1 04 30 80 00       	mov    0x803004,%eax
  80021c:	8a 40 20             	mov    0x20(%eax),%al
  80021f:	84 c0                	test   %al,%al
  800221:	74 0d                	je     800230 <libmain+0x61>
		binaryname = myEnv->prog_name;
  800223:	a1 04 30 80 00       	mov    0x803004,%eax
  800228:	83 c0 20             	add    $0x20,%eax
  80022b:	a3 00 30 80 00       	mov    %eax,0x803000

	// set env to point at our env structure in envs[].
	// env = envs;

	// save the name of the program so that panic() can use it
	if (argc > 0)
  800230:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  800234:	7e 0a                	jle    800240 <libmain+0x71>
		binaryname = argv[0];
  800236:	8b 45 0c             	mov    0xc(%ebp),%eax
  800239:	8b 00                	mov    (%eax),%eax
  80023b:	a3 00 30 80 00       	mov    %eax,0x803000

	// call user main routine
	_main(argc, argv);
  800240:	83 ec 08             	sub    $0x8,%esp
  800243:	ff 75 0c             	pushl  0xc(%ebp)
  800246:	ff 75 08             	pushl  0x8(%ebp)
  800249:	e8 ea fd ff ff       	call   800038 <_main>
  80024e:	83 c4 10             	add    $0x10,%esp



	//	sys_lock_cons();
	sys_lock_cons();
  800251:	e8 92 13 00 00       	call   8015e8 <sys_lock_cons>
	{
		cprintf("**************************************\n");
  800256:	83 ec 0c             	sub    $0xc,%esp
  800259:	68 c8 20 80 00       	push   $0x8020c8
  80025e:	e8 76 03 00 00       	call   8005d9 <cprintf>
  800263:	83 c4 10             	add    $0x10,%esp
		cprintf("Num of PAGE faults = %d, modif = %d\n", myEnv->pageFaultsCounter, myEnv->nModifiedPages);
  800266:	a1 04 30 80 00       	mov    0x803004,%eax
  80026b:	8b 90 50 da 01 00    	mov    0x1da50(%eax),%edx
  800271:	a1 04 30 80 00       	mov    0x803004,%eax
  800276:	8b 80 40 da 01 00    	mov    0x1da40(%eax),%eax
  80027c:	83 ec 04             	sub    $0x4,%esp
  80027f:	52                   	push   %edx
  800280:	50                   	push   %eax
  800281:	68 f0 20 80 00       	push   $0x8020f0
  800286:	e8 4e 03 00 00       	call   8005d9 <cprintf>
  80028b:	83 c4 10             	add    $0x10,%esp
		cprintf("# PAGE IN (from disk) = %d, # PAGE OUT (on disk) = %d, # NEW PAGE ADDED (on disk) = %d\n", myEnv->nPageIn, myEnv->nPageOut,myEnv->nNewPageAdded);
  80028e:	a1 04 30 80 00       	mov    0x803004,%eax
  800293:	8b 88 64 da 01 00    	mov    0x1da64(%eax),%ecx
  800299:	a1 04 30 80 00       	mov    0x803004,%eax
  80029e:	8b 90 60 da 01 00    	mov    0x1da60(%eax),%edx
  8002a4:	a1 04 30 80 00       	mov    0x803004,%eax
  8002a9:	8b 80 5c da 01 00    	mov    0x1da5c(%eax),%eax
  8002af:	51                   	push   %ecx
  8002b0:	52                   	push   %edx
  8002b1:	50                   	push   %eax
  8002b2:	68 18 21 80 00       	push   $0x802118
  8002b7:	e8 1d 03 00 00       	call   8005d9 <cprintf>
  8002bc:	83 c4 10             	add    $0x10,%esp
		//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
		cprintf("Num of clocks = %d\n", myEnv->nClocks);
  8002bf:	a1 04 30 80 00       	mov    0x803004,%eax
  8002c4:	8b 80 68 da 01 00    	mov    0x1da68(%eax),%eax
  8002ca:	83 ec 08             	sub    $0x8,%esp
  8002cd:	50                   	push   %eax
  8002ce:	68 70 21 80 00       	push   $0x802170
  8002d3:	e8 01 03 00 00       	call   8005d9 <cprintf>
  8002d8:	83 c4 10             	add    $0x10,%esp
		cprintf("**************************************\n");
  8002db:	83 ec 0c             	sub    $0xc,%esp
  8002de:	68 c8 20 80 00       	push   $0x8020c8
  8002e3:	e8 f1 02 00 00       	call   8005d9 <cprintf>
  8002e8:	83 c4 10             	add    $0x10,%esp
	}
	sys_unlock_cons();
  8002eb:	e8 12 13 00 00       	call   801602 <sys_unlock_cons>
//	sys_unlock_cons();

	// exit gracefully
	exit();
  8002f0:	e8 19 00 00 00       	call   80030e <exit>
}
  8002f5:	90                   	nop
  8002f6:	c9                   	leave  
  8002f7:	c3                   	ret    

008002f8 <destroy>:

#include <inc/lib.h>

void
destroy(void)
{
  8002f8:	55                   	push   %ebp
  8002f9:	89 e5                	mov    %esp,%ebp
  8002fb:	83 ec 08             	sub    $0x8,%esp
	sys_destroy_env(0);
  8002fe:	83 ec 0c             	sub    $0xc,%esp
  800301:	6a 00                	push   $0x0
  800303:	e8 28 15 00 00       	call   801830 <sys_destroy_env>
  800308:	83 c4 10             	add    $0x10,%esp
}
  80030b:	90                   	nop
  80030c:	c9                   	leave  
  80030d:	c3                   	ret    

0080030e <exit>:

void
exit(void)
{
  80030e:	55                   	push   %ebp
  80030f:	89 e5                	mov    %esp,%ebp
  800311:	83 ec 08             	sub    $0x8,%esp
	sys_exit_env();
  800314:	e8 7d 15 00 00       	call   801896 <sys_exit_env>
}
  800319:	90                   	nop
  80031a:	c9                   	leave  
  80031b:	c3                   	ret    

0080031c <_panic>:
 * It prints "panic: <message>", then causes a breakpoint exception,
 * which causes FOS to enter the FOS kernel monitor.
 */
void
_panic(const char *file, int line, const char *fmt,...)
{
  80031c:	55                   	push   %ebp
  80031d:	89 e5                	mov    %esp,%ebp
  80031f:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	va_start(ap, fmt);
  800322:	8d 45 10             	lea    0x10(%ebp),%eax
  800325:	83 c0 04             	add    $0x4,%eax
  800328:	89 45 f4             	mov    %eax,-0xc(%ebp)
	// Print the panic message
	if (argv0)
  80032b:	a1 24 30 80 00       	mov    0x803024,%eax
  800330:	85 c0                	test   %eax,%eax
  800332:	74 16                	je     80034a <_panic+0x2e>
		cprintf("%s: ", argv0);
  800334:	a1 24 30 80 00       	mov    0x803024,%eax
  800339:	83 ec 08             	sub    $0x8,%esp
  80033c:	50                   	push   %eax
  80033d:	68 84 21 80 00       	push   $0x802184
  800342:	e8 92 02 00 00       	call   8005d9 <cprintf>
  800347:	83 c4 10             	add    $0x10,%esp
	cprintf("user panic in %s at %s:%d: ", binaryname, file, line);
  80034a:	a1 00 30 80 00       	mov    0x803000,%eax
  80034f:	ff 75 0c             	pushl  0xc(%ebp)
  800352:	ff 75 08             	pushl  0x8(%ebp)
  800355:	50                   	push   %eax
  800356:	68 89 21 80 00       	push   $0x802189
  80035b:	e8 79 02 00 00       	call   8005d9 <cprintf>
  800360:	83 c4 10             	add    $0x10,%esp
	vcprintf(fmt, ap);
  800363:	8b 45 10             	mov    0x10(%ebp),%eax
  800366:	83 ec 08             	sub    $0x8,%esp
  800369:	ff 75 f4             	pushl  -0xc(%ebp)
  80036c:	50                   	push   %eax
  80036d:	e8 fc 01 00 00       	call   80056e <vcprintf>
  800372:	83 c4 10             	add    $0x10,%esp
	vcprintf("\n", NULL);
  800375:	83 ec 08             	sub    $0x8,%esp
  800378:	6a 00                	push   $0x0
  80037a:	68 a5 21 80 00       	push   $0x8021a5
  80037f:	e8 ea 01 00 00       	call   80056e <vcprintf>
  800384:	83 c4 10             	add    $0x10,%esp
	// Cause a breakpoint exception
//	while (1);
//		asm volatile("int3");

	//2013: exit the panic env only
	exit() ;
  800387:	e8 82 ff ff ff       	call   80030e <exit>

	// should not return here
	while (1) ;
  80038c:	eb fe                	jmp    80038c <_panic+0x70>

0080038e <CheckWSArrayWithoutLastIndex>:
}

void CheckWSArrayWithoutLastIndex(uint32 *expectedPages, int arraySize)
{
  80038e:	55                   	push   %ebp
  80038f:	89 e5                	mov    %esp,%ebp
  800391:	83 ec 28             	sub    $0x28,%esp
	if (arraySize != myEnv->page_WS_max_size)
  800394:	a1 04 30 80 00       	mov    0x803004,%eax
  800399:	8b 90 84 00 00 00    	mov    0x84(%eax),%edx
  80039f:	8b 45 0c             	mov    0xc(%ebp),%eax
  8003a2:	39 c2                	cmp    %eax,%edx
  8003a4:	74 14                	je     8003ba <CheckWSArrayWithoutLastIndex+0x2c>
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
  8003a6:	83 ec 04             	sub    $0x4,%esp
  8003a9:	68 a8 21 80 00       	push   $0x8021a8
  8003ae:	6a 26                	push   $0x26
  8003b0:	68 f4 21 80 00       	push   $0x8021f4
  8003b5:	e8 62 ff ff ff       	call   80031c <_panic>
	}
	int expectedNumOfEmptyLocs = 0;
  8003ba:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	for (int e = 0; e < arraySize; e++) {
  8003c1:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  8003c8:	e9 c5 00 00 00       	jmp    800492 <CheckWSArrayWithoutLastIndex+0x104>
		if (expectedPages[e] == 0) {
  8003cd:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8003d0:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  8003d7:	8b 45 08             	mov    0x8(%ebp),%eax
  8003da:	01 d0                	add    %edx,%eax
  8003dc:	8b 00                	mov    (%eax),%eax
  8003de:	85 c0                	test   %eax,%eax
  8003e0:	75 08                	jne    8003ea <CheckWSArrayWithoutLastIndex+0x5c>
			expectedNumOfEmptyLocs++;
  8003e2:	ff 45 f4             	incl   -0xc(%ebp)
			continue;
  8003e5:	e9 a5 00 00 00       	jmp    80048f <CheckWSArrayWithoutLastIndex+0x101>
		}
		int found = 0;
  8003ea:	c7 45 ec 00 00 00 00 	movl   $0x0,-0x14(%ebp)
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  8003f1:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
  8003f8:	eb 69                	jmp    800463 <CheckWSArrayWithoutLastIndex+0xd5>
			if (myEnv->__uptr_pws[w].empty == 0) {
  8003fa:	a1 04 30 80 00       	mov    0x803004,%eax
  8003ff:	8b 88 38 da 01 00    	mov    0x1da38(%eax),%ecx
  800405:	8b 55 e8             	mov    -0x18(%ebp),%edx
  800408:	89 d0                	mov    %edx,%eax
  80040a:	01 c0                	add    %eax,%eax
  80040c:	01 d0                	add    %edx,%eax
  80040e:	c1 e0 03             	shl    $0x3,%eax
  800411:	01 c8                	add    %ecx,%eax
  800413:	8a 40 04             	mov    0x4(%eax),%al
  800416:	84 c0                	test   %al,%al
  800418:	75 46                	jne    800460 <CheckWSArrayWithoutLastIndex+0xd2>
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  80041a:	a1 04 30 80 00       	mov    0x803004,%eax
  80041f:	8b 88 38 da 01 00    	mov    0x1da38(%eax),%ecx
  800425:	8b 55 e8             	mov    -0x18(%ebp),%edx
  800428:	89 d0                	mov    %edx,%eax
  80042a:	01 c0                	add    %eax,%eax
  80042c:	01 d0                	add    %edx,%eax
  80042e:	c1 e0 03             	shl    $0x3,%eax
  800431:	01 c8                	add    %ecx,%eax
  800433:	8b 00                	mov    (%eax),%eax
  800435:	89 45 dc             	mov    %eax,-0x24(%ebp)
  800438:	8b 45 dc             	mov    -0x24(%ebp),%eax
  80043b:	25 00 f0 ff ff       	and    $0xfffff000,%eax
  800440:	89 c2                	mov    %eax,%edx
						== expectedPages[e]) {
  800442:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800445:	8d 0c 85 00 00 00 00 	lea    0x0(,%eax,4),%ecx
  80044c:	8b 45 08             	mov    0x8(%ebp),%eax
  80044f:	01 c8                	add    %ecx,%eax
  800451:	8b 00                	mov    (%eax),%eax
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
			if (myEnv->__uptr_pws[w].empty == 0) {
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  800453:	39 c2                	cmp    %eax,%edx
  800455:	75 09                	jne    800460 <CheckWSArrayWithoutLastIndex+0xd2>
						== expectedPages[e]) {
					found = 1;
  800457:	c7 45 ec 01 00 00 00 	movl   $0x1,-0x14(%ebp)
					break;
  80045e:	eb 15                	jmp    800475 <CheckWSArrayWithoutLastIndex+0xe7>
		if (expectedPages[e] == 0) {
			expectedNumOfEmptyLocs++;
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  800460:	ff 45 e8             	incl   -0x18(%ebp)
  800463:	a1 04 30 80 00       	mov    0x803004,%eax
  800468:	8b 90 84 00 00 00    	mov    0x84(%eax),%edx
  80046e:	8b 45 e8             	mov    -0x18(%ebp),%eax
  800471:	39 c2                	cmp    %eax,%edx
  800473:	77 85                	ja     8003fa <CheckWSArrayWithoutLastIndex+0x6c>
					found = 1;
					break;
				}
			}
		}
		if (!found)
  800475:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  800479:	75 14                	jne    80048f <CheckWSArrayWithoutLastIndex+0x101>
			panic(
  80047b:	83 ec 04             	sub    $0x4,%esp
  80047e:	68 00 22 80 00       	push   $0x802200
  800483:	6a 3a                	push   $0x3a
  800485:	68 f4 21 80 00       	push   $0x8021f4
  80048a:	e8 8d fe ff ff       	call   80031c <_panic>
	if (arraySize != myEnv->page_WS_max_size)
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
	}
	int expectedNumOfEmptyLocs = 0;
	for (int e = 0; e < arraySize; e++) {
  80048f:	ff 45 f0             	incl   -0x10(%ebp)
  800492:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800495:	3b 45 0c             	cmp    0xc(%ebp),%eax
  800498:	0f 8c 2f ff ff ff    	jl     8003cd <CheckWSArrayWithoutLastIndex+0x3f>
		}
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
  80049e:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  8004a5:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
  8004ac:	eb 26                	jmp    8004d4 <CheckWSArrayWithoutLastIndex+0x146>
		if (myEnv->__uptr_pws[w].empty == 1) {
  8004ae:	a1 04 30 80 00       	mov    0x803004,%eax
  8004b3:	8b 88 38 da 01 00    	mov    0x1da38(%eax),%ecx
  8004b9:	8b 55 e0             	mov    -0x20(%ebp),%edx
  8004bc:	89 d0                	mov    %edx,%eax
  8004be:	01 c0                	add    %eax,%eax
  8004c0:	01 d0                	add    %edx,%eax
  8004c2:	c1 e0 03             	shl    $0x3,%eax
  8004c5:	01 c8                	add    %ecx,%eax
  8004c7:	8a 40 04             	mov    0x4(%eax),%al
  8004ca:	3c 01                	cmp    $0x1,%al
  8004cc:	75 03                	jne    8004d1 <CheckWSArrayWithoutLastIndex+0x143>
			actualNumOfEmptyLocs++;
  8004ce:	ff 45 e4             	incl   -0x1c(%ebp)
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  8004d1:	ff 45 e0             	incl   -0x20(%ebp)
  8004d4:	a1 04 30 80 00       	mov    0x803004,%eax
  8004d9:	8b 90 84 00 00 00    	mov    0x84(%eax),%edx
  8004df:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8004e2:	39 c2                	cmp    %eax,%edx
  8004e4:	77 c8                	ja     8004ae <CheckWSArrayWithoutLastIndex+0x120>
		if (myEnv->__uptr_pws[w].empty == 1) {
			actualNumOfEmptyLocs++;
		}
	}
	if (expectedNumOfEmptyLocs != actualNumOfEmptyLocs)
  8004e6:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8004e9:	3b 45 e4             	cmp    -0x1c(%ebp),%eax
  8004ec:	74 14                	je     800502 <CheckWSArrayWithoutLastIndex+0x174>
		panic(
  8004ee:	83 ec 04             	sub    $0x4,%esp
  8004f1:	68 54 22 80 00       	push   $0x802254
  8004f6:	6a 44                	push   $0x44
  8004f8:	68 f4 21 80 00       	push   $0x8021f4
  8004fd:	e8 1a fe ff ff       	call   80031c <_panic>
				"PAGE WS entry checking failed... number of empty locations is not correct");
}
  800502:	90                   	nop
  800503:	c9                   	leave  
  800504:	c3                   	ret    

00800505 <putch>:
	int idx; // current buffer index
	int cnt; // total bytes printed so far
	char buf[256];
};

static void putch(int ch, struct printbuf *b) {
  800505:	55                   	push   %ebp
  800506:	89 e5                	mov    %esp,%ebp
  800508:	83 ec 08             	sub    $0x8,%esp
	b->buf[b->idx++] = ch;
  80050b:	8b 45 0c             	mov    0xc(%ebp),%eax
  80050e:	8b 00                	mov    (%eax),%eax
  800510:	8d 48 01             	lea    0x1(%eax),%ecx
  800513:	8b 55 0c             	mov    0xc(%ebp),%edx
  800516:	89 0a                	mov    %ecx,(%edx)
  800518:	8b 55 08             	mov    0x8(%ebp),%edx
  80051b:	88 d1                	mov    %dl,%cl
  80051d:	8b 55 0c             	mov    0xc(%ebp),%edx
  800520:	88 4c 02 08          	mov    %cl,0x8(%edx,%eax,1)
	if (b->idx == 256 - 1) {
  800524:	8b 45 0c             	mov    0xc(%ebp),%eax
  800527:	8b 00                	mov    (%eax),%eax
  800529:	3d ff 00 00 00       	cmp    $0xff,%eax
  80052e:	75 2c                	jne    80055c <putch+0x57>
		sys_cputs(b->buf, b->idx, printProgName);
  800530:	a0 08 30 80 00       	mov    0x803008,%al
  800535:	0f b6 c0             	movzbl %al,%eax
  800538:	8b 55 0c             	mov    0xc(%ebp),%edx
  80053b:	8b 12                	mov    (%edx),%edx
  80053d:	89 d1                	mov    %edx,%ecx
  80053f:	8b 55 0c             	mov    0xc(%ebp),%edx
  800542:	83 c2 08             	add    $0x8,%edx
  800545:	83 ec 04             	sub    $0x4,%esp
  800548:	50                   	push   %eax
  800549:	51                   	push   %ecx
  80054a:	52                   	push   %edx
  80054b:	e8 56 10 00 00       	call   8015a6 <sys_cputs>
  800550:	83 c4 10             	add    $0x10,%esp
		b->idx = 0;
  800553:	8b 45 0c             	mov    0xc(%ebp),%eax
  800556:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	}
	b->cnt++;
  80055c:	8b 45 0c             	mov    0xc(%ebp),%eax
  80055f:	8b 40 04             	mov    0x4(%eax),%eax
  800562:	8d 50 01             	lea    0x1(%eax),%edx
  800565:	8b 45 0c             	mov    0xc(%ebp),%eax
  800568:	89 50 04             	mov    %edx,0x4(%eax)
}
  80056b:	90                   	nop
  80056c:	c9                   	leave  
  80056d:	c3                   	ret    

0080056e <vcprintf>:

int vcprintf(const char *fmt, va_list ap) {
  80056e:	55                   	push   %ebp
  80056f:	89 e5                	mov    %esp,%ebp
  800571:	81 ec 18 01 00 00    	sub    $0x118,%esp
	struct printbuf b;

	b.idx = 0;
  800577:	c7 85 f0 fe ff ff 00 	movl   $0x0,-0x110(%ebp)
  80057e:	00 00 00 
	b.cnt = 0;
  800581:	c7 85 f4 fe ff ff 00 	movl   $0x0,-0x10c(%ebp)
  800588:	00 00 00 
	vprintfmt((void*) putch, &b, fmt, ap);
  80058b:	ff 75 0c             	pushl  0xc(%ebp)
  80058e:	ff 75 08             	pushl  0x8(%ebp)
  800591:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  800597:	50                   	push   %eax
  800598:	68 05 05 80 00       	push   $0x800505
  80059d:	e8 11 02 00 00       	call   8007b3 <vprintfmt>
  8005a2:	83 c4 10             	add    $0x10,%esp
	sys_cputs(b.buf, b.idx, printProgName);
  8005a5:	a0 08 30 80 00       	mov    0x803008,%al
  8005aa:	0f b6 c0             	movzbl %al,%eax
  8005ad:	8b 95 f0 fe ff ff    	mov    -0x110(%ebp),%edx
  8005b3:	83 ec 04             	sub    $0x4,%esp
  8005b6:	50                   	push   %eax
  8005b7:	52                   	push   %edx
  8005b8:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  8005be:	83 c0 08             	add    $0x8,%eax
  8005c1:	50                   	push   %eax
  8005c2:	e8 df 0f 00 00       	call   8015a6 <sys_cputs>
  8005c7:	83 c4 10             	add    $0x10,%esp

	printProgName = 0;
  8005ca:	c6 05 08 30 80 00 00 	movb   $0x0,0x803008
	return b.cnt;
  8005d1:	8b 85 f4 fe ff ff    	mov    -0x10c(%ebp),%eax
}
  8005d7:	c9                   	leave  
  8005d8:	c3                   	ret    

008005d9 <cprintf>:

//%@: to print the program name and ID before the message
//%~: to print the message directly
int cprintf(const char *fmt, ...) {
  8005d9:	55                   	push   %ebp
  8005da:	89 e5                	mov    %esp,%ebp
  8005dc:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int cnt;
	printProgName = 1 ;
  8005df:	c6 05 08 30 80 00 01 	movb   $0x1,0x803008
	va_start(ap, fmt);
  8005e6:	8d 45 0c             	lea    0xc(%ebp),%eax
  8005e9:	89 45 f4             	mov    %eax,-0xc(%ebp)
	cnt = vcprintf(fmt, ap);
  8005ec:	8b 45 08             	mov    0x8(%ebp),%eax
  8005ef:	83 ec 08             	sub    $0x8,%esp
  8005f2:	ff 75 f4             	pushl  -0xc(%ebp)
  8005f5:	50                   	push   %eax
  8005f6:	e8 73 ff ff ff       	call   80056e <vcprintf>
  8005fb:	83 c4 10             	add    $0x10,%esp
  8005fe:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);

	return cnt;
  800601:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  800604:	c9                   	leave  
  800605:	c3                   	ret    

00800606 <atomic_cprintf>:

//%@: to print the program name and ID before the message
//%~: to print the message directly
int atomic_cprintf(const char *fmt, ...)
{
  800606:	55                   	push   %ebp
  800607:	89 e5                	mov    %esp,%ebp
  800609:	83 ec 18             	sub    $0x18,%esp
	int cnt;
	sys_lock_cons();
  80060c:	e8 d7 0f 00 00       	call   8015e8 <sys_lock_cons>
	{
		va_list ap;
		va_start(ap, fmt);
  800611:	8d 45 0c             	lea    0xc(%ebp),%eax
  800614:	89 45 f4             	mov    %eax,-0xc(%ebp)
		cnt = vcprintf(fmt, ap);
  800617:	8b 45 08             	mov    0x8(%ebp),%eax
  80061a:	83 ec 08             	sub    $0x8,%esp
  80061d:	ff 75 f4             	pushl  -0xc(%ebp)
  800620:	50                   	push   %eax
  800621:	e8 48 ff ff ff       	call   80056e <vcprintf>
  800626:	83 c4 10             	add    $0x10,%esp
  800629:	89 45 f0             	mov    %eax,-0x10(%ebp)
		va_end(ap);
	}
	sys_unlock_cons();
  80062c:	e8 d1 0f 00 00       	call   801602 <sys_unlock_cons>
	return cnt;
  800631:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  800634:	c9                   	leave  
  800635:	c3                   	ret    

00800636 <printnum>:
 * using specified putch function and associated pointer putdat.
 */
static void
printnum(void (*putch)(int, void*), void *putdat,
	 unsigned long long num, unsigned base, int width, int padc)
{
  800636:	55                   	push   %ebp
  800637:	89 e5                	mov    %esp,%ebp
  800639:	53                   	push   %ebx
  80063a:	83 ec 14             	sub    $0x14,%esp
  80063d:	8b 45 10             	mov    0x10(%ebp),%eax
  800640:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800643:	8b 45 14             	mov    0x14(%ebp),%eax
  800646:	89 45 f4             	mov    %eax,-0xc(%ebp)
	// first recursively print all preceding (more significant) digits
	if (num >= base) {
  800649:	8b 45 18             	mov    0x18(%ebp),%eax
  80064c:	ba 00 00 00 00       	mov    $0x0,%edx
  800651:	3b 55 f4             	cmp    -0xc(%ebp),%edx
  800654:	77 55                	ja     8006ab <printnum+0x75>
  800656:	3b 55 f4             	cmp    -0xc(%ebp),%edx
  800659:	72 05                	jb     800660 <printnum+0x2a>
  80065b:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  80065e:	77 4b                	ja     8006ab <printnum+0x75>
		printnum(putch, putdat, num / base, base, width - 1, padc);
  800660:	8b 45 1c             	mov    0x1c(%ebp),%eax
  800663:	8d 58 ff             	lea    -0x1(%eax),%ebx
  800666:	8b 45 18             	mov    0x18(%ebp),%eax
  800669:	ba 00 00 00 00       	mov    $0x0,%edx
  80066e:	52                   	push   %edx
  80066f:	50                   	push   %eax
  800670:	ff 75 f4             	pushl  -0xc(%ebp)
  800673:	ff 75 f0             	pushl  -0x10(%ebp)
  800676:	e8 19 16 00 00       	call   801c94 <__udivdi3>
  80067b:	83 c4 10             	add    $0x10,%esp
  80067e:	83 ec 04             	sub    $0x4,%esp
  800681:	ff 75 20             	pushl  0x20(%ebp)
  800684:	53                   	push   %ebx
  800685:	ff 75 18             	pushl  0x18(%ebp)
  800688:	52                   	push   %edx
  800689:	50                   	push   %eax
  80068a:	ff 75 0c             	pushl  0xc(%ebp)
  80068d:	ff 75 08             	pushl  0x8(%ebp)
  800690:	e8 a1 ff ff ff       	call   800636 <printnum>
  800695:	83 c4 20             	add    $0x20,%esp
  800698:	eb 1a                	jmp    8006b4 <printnum+0x7e>
	} else {
		// print any needed pad characters before first digit
		while (--width > 0)
			putch(padc, putdat);
  80069a:	83 ec 08             	sub    $0x8,%esp
  80069d:	ff 75 0c             	pushl  0xc(%ebp)
  8006a0:	ff 75 20             	pushl  0x20(%ebp)
  8006a3:	8b 45 08             	mov    0x8(%ebp),%eax
  8006a6:	ff d0                	call   *%eax
  8006a8:	83 c4 10             	add    $0x10,%esp
	// first recursively print all preceding (more significant) digits
	if (num >= base) {
		printnum(putch, putdat, num / base, base, width - 1, padc);
	} else {
		// print any needed pad characters before first digit
		while (--width > 0)
  8006ab:	ff 4d 1c             	decl   0x1c(%ebp)
  8006ae:	83 7d 1c 00          	cmpl   $0x0,0x1c(%ebp)
  8006b2:	7f e6                	jg     80069a <printnum+0x64>
			putch(padc, putdat);
	}

	// then print this (the least significant) digit
	putch("0123456789abcdef"[num % base], putdat);
  8006b4:	8b 4d 18             	mov    0x18(%ebp),%ecx
  8006b7:	bb 00 00 00 00       	mov    $0x0,%ebx
  8006bc:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8006bf:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8006c2:	53                   	push   %ebx
  8006c3:	51                   	push   %ecx
  8006c4:	52                   	push   %edx
  8006c5:	50                   	push   %eax
  8006c6:	e8 d9 16 00 00       	call   801da4 <__umoddi3>
  8006cb:	83 c4 10             	add    $0x10,%esp
  8006ce:	05 b4 24 80 00       	add    $0x8024b4,%eax
  8006d3:	8a 00                	mov    (%eax),%al
  8006d5:	0f be c0             	movsbl %al,%eax
  8006d8:	83 ec 08             	sub    $0x8,%esp
  8006db:	ff 75 0c             	pushl  0xc(%ebp)
  8006de:	50                   	push   %eax
  8006df:	8b 45 08             	mov    0x8(%ebp),%eax
  8006e2:	ff d0                	call   *%eax
  8006e4:	83 c4 10             	add    $0x10,%esp
}
  8006e7:	90                   	nop
  8006e8:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  8006eb:	c9                   	leave  
  8006ec:	c3                   	ret    

008006ed <getuint>:

// Get an unsigned int of various possible sizes from a varargs list,
// depending on the lflag parameter.
static unsigned long long
getuint(va_list *ap, int lflag)
{
  8006ed:	55                   	push   %ebp
  8006ee:	89 e5                	mov    %esp,%ebp
	if (lflag >= 2)
  8006f0:	83 7d 0c 01          	cmpl   $0x1,0xc(%ebp)
  8006f4:	7e 1c                	jle    800712 <getuint+0x25>
		return va_arg(*ap, unsigned long long);
  8006f6:	8b 45 08             	mov    0x8(%ebp),%eax
  8006f9:	8b 00                	mov    (%eax),%eax
  8006fb:	8d 50 08             	lea    0x8(%eax),%edx
  8006fe:	8b 45 08             	mov    0x8(%ebp),%eax
  800701:	89 10                	mov    %edx,(%eax)
  800703:	8b 45 08             	mov    0x8(%ebp),%eax
  800706:	8b 00                	mov    (%eax),%eax
  800708:	83 e8 08             	sub    $0x8,%eax
  80070b:	8b 50 04             	mov    0x4(%eax),%edx
  80070e:	8b 00                	mov    (%eax),%eax
  800710:	eb 40                	jmp    800752 <getuint+0x65>
	else if (lflag)
  800712:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800716:	74 1e                	je     800736 <getuint+0x49>
		return va_arg(*ap, unsigned long);
  800718:	8b 45 08             	mov    0x8(%ebp),%eax
  80071b:	8b 00                	mov    (%eax),%eax
  80071d:	8d 50 04             	lea    0x4(%eax),%edx
  800720:	8b 45 08             	mov    0x8(%ebp),%eax
  800723:	89 10                	mov    %edx,(%eax)
  800725:	8b 45 08             	mov    0x8(%ebp),%eax
  800728:	8b 00                	mov    (%eax),%eax
  80072a:	83 e8 04             	sub    $0x4,%eax
  80072d:	8b 00                	mov    (%eax),%eax
  80072f:	ba 00 00 00 00       	mov    $0x0,%edx
  800734:	eb 1c                	jmp    800752 <getuint+0x65>
	else
		return va_arg(*ap, unsigned int);
  800736:	8b 45 08             	mov    0x8(%ebp),%eax
  800739:	8b 00                	mov    (%eax),%eax
  80073b:	8d 50 04             	lea    0x4(%eax),%edx
  80073e:	8b 45 08             	mov    0x8(%ebp),%eax
  800741:	89 10                	mov    %edx,(%eax)
  800743:	8b 45 08             	mov    0x8(%ebp),%eax
  800746:	8b 00                	mov    (%eax),%eax
  800748:	83 e8 04             	sub    $0x4,%eax
  80074b:	8b 00                	mov    (%eax),%eax
  80074d:	ba 00 00 00 00       	mov    $0x0,%edx
}
  800752:	5d                   	pop    %ebp
  800753:	c3                   	ret    

00800754 <getint>:

// Same as getuint but signed - can't use getuint
// because of sign extension
static long long
getint(va_list *ap, int lflag)
{
  800754:	55                   	push   %ebp
  800755:	89 e5                	mov    %esp,%ebp
	if (lflag >= 2)
  800757:	83 7d 0c 01          	cmpl   $0x1,0xc(%ebp)
  80075b:	7e 1c                	jle    800779 <getint+0x25>
		return va_arg(*ap, long long);
  80075d:	8b 45 08             	mov    0x8(%ebp),%eax
  800760:	8b 00                	mov    (%eax),%eax
  800762:	8d 50 08             	lea    0x8(%eax),%edx
  800765:	8b 45 08             	mov    0x8(%ebp),%eax
  800768:	89 10                	mov    %edx,(%eax)
  80076a:	8b 45 08             	mov    0x8(%ebp),%eax
  80076d:	8b 00                	mov    (%eax),%eax
  80076f:	83 e8 08             	sub    $0x8,%eax
  800772:	8b 50 04             	mov    0x4(%eax),%edx
  800775:	8b 00                	mov    (%eax),%eax
  800777:	eb 38                	jmp    8007b1 <getint+0x5d>
	else if (lflag)
  800779:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  80077d:	74 1a                	je     800799 <getint+0x45>
		return va_arg(*ap, long);
  80077f:	8b 45 08             	mov    0x8(%ebp),%eax
  800782:	8b 00                	mov    (%eax),%eax
  800784:	8d 50 04             	lea    0x4(%eax),%edx
  800787:	8b 45 08             	mov    0x8(%ebp),%eax
  80078a:	89 10                	mov    %edx,(%eax)
  80078c:	8b 45 08             	mov    0x8(%ebp),%eax
  80078f:	8b 00                	mov    (%eax),%eax
  800791:	83 e8 04             	sub    $0x4,%eax
  800794:	8b 00                	mov    (%eax),%eax
  800796:	99                   	cltd   
  800797:	eb 18                	jmp    8007b1 <getint+0x5d>
	else
		return va_arg(*ap, int);
  800799:	8b 45 08             	mov    0x8(%ebp),%eax
  80079c:	8b 00                	mov    (%eax),%eax
  80079e:	8d 50 04             	lea    0x4(%eax),%edx
  8007a1:	8b 45 08             	mov    0x8(%ebp),%eax
  8007a4:	89 10                	mov    %edx,(%eax)
  8007a6:	8b 45 08             	mov    0x8(%ebp),%eax
  8007a9:	8b 00                	mov    (%eax),%eax
  8007ab:	83 e8 04             	sub    $0x4,%eax
  8007ae:	8b 00                	mov    (%eax),%eax
  8007b0:	99                   	cltd   
}
  8007b1:	5d                   	pop    %ebp
  8007b2:	c3                   	ret    

008007b3 <vprintfmt>:
// Main function to format and print a string.
void printfmt(void (*putch)(int, void*), void *putdat, const char *fmt, ...);

void
vprintfmt(void (*putch)(int, void*), void *putdat, const char *fmt, va_list ap)
{
  8007b3:	55                   	push   %ebp
  8007b4:	89 e5                	mov    %esp,%ebp
  8007b6:	56                   	push   %esi
  8007b7:	53                   	push   %ebx
  8007b8:	83 ec 20             	sub    $0x20,%esp
	unsigned long long num;
	int base, lflag, width, precision, altflag;
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
  8007bb:	eb 17                	jmp    8007d4 <vprintfmt+0x21>
			if (ch == '\0')
  8007bd:	85 db                	test   %ebx,%ebx
  8007bf:	0f 84 c1 03 00 00    	je     800b86 <vprintfmt+0x3d3>
				return;
			putch(ch, putdat);
  8007c5:	83 ec 08             	sub    $0x8,%esp
  8007c8:	ff 75 0c             	pushl  0xc(%ebp)
  8007cb:	53                   	push   %ebx
  8007cc:	8b 45 08             	mov    0x8(%ebp),%eax
  8007cf:	ff d0                	call   *%eax
  8007d1:	83 c4 10             	add    $0x10,%esp
	unsigned long long num;
	int base, lflag, width, precision, altflag;
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
  8007d4:	8b 45 10             	mov    0x10(%ebp),%eax
  8007d7:	8d 50 01             	lea    0x1(%eax),%edx
  8007da:	89 55 10             	mov    %edx,0x10(%ebp)
  8007dd:	8a 00                	mov    (%eax),%al
  8007df:	0f b6 d8             	movzbl %al,%ebx
  8007e2:	83 fb 25             	cmp    $0x25,%ebx
  8007e5:	75 d6                	jne    8007bd <vprintfmt+0xa>
				return;
			putch(ch, putdat);
		}

		// Process a %-escape sequence
		padc = ' ';
  8007e7:	c6 45 db 20          	movb   $0x20,-0x25(%ebp)
		width = -1;
  8007eb:	c7 45 e4 ff ff ff ff 	movl   $0xffffffff,-0x1c(%ebp)
		precision = -1;
  8007f2:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
		lflag = 0;
  8007f9:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
		altflag = 0;
  800800:	c7 45 dc 00 00 00 00 	movl   $0x0,-0x24(%ebp)
	reswitch:
		switch (ch = *(unsigned char *) fmt++) {
  800807:	8b 45 10             	mov    0x10(%ebp),%eax
  80080a:	8d 50 01             	lea    0x1(%eax),%edx
  80080d:	89 55 10             	mov    %edx,0x10(%ebp)
  800810:	8a 00                	mov    (%eax),%al
  800812:	0f b6 d8             	movzbl %al,%ebx
  800815:	8d 43 dd             	lea    -0x23(%ebx),%eax
  800818:	83 f8 5b             	cmp    $0x5b,%eax
  80081b:	0f 87 3d 03 00 00    	ja     800b5e <vprintfmt+0x3ab>
  800821:	8b 04 85 d8 24 80 00 	mov    0x8024d8(,%eax,4),%eax
  800828:	ff e0                	jmp    *%eax

		// flag to pad on the right
		case '-':
			padc = '-';
  80082a:	c6 45 db 2d          	movb   $0x2d,-0x25(%ebp)
			goto reswitch;
  80082e:	eb d7                	jmp    800807 <vprintfmt+0x54>

		// flag to pad with 0's instead of spaces
		case '0':
			padc = '0';
  800830:	c6 45 db 30          	movb   $0x30,-0x25(%ebp)
			goto reswitch;
  800834:	eb d1                	jmp    800807 <vprintfmt+0x54>
		case '5':
		case '6':
		case '7':
		case '8':
		case '9':
			for (precision = 0; ; ++fmt) {
  800836:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
				precision = precision * 10 + ch - '0';
  80083d:	8b 55 e0             	mov    -0x20(%ebp),%edx
  800840:	89 d0                	mov    %edx,%eax
  800842:	c1 e0 02             	shl    $0x2,%eax
  800845:	01 d0                	add    %edx,%eax
  800847:	01 c0                	add    %eax,%eax
  800849:	01 d8                	add    %ebx,%eax
  80084b:	83 e8 30             	sub    $0x30,%eax
  80084e:	89 45 e0             	mov    %eax,-0x20(%ebp)
				ch = *fmt;
  800851:	8b 45 10             	mov    0x10(%ebp),%eax
  800854:	8a 00                	mov    (%eax),%al
  800856:	0f be d8             	movsbl %al,%ebx
				if (ch < '0' || ch > '9')
  800859:	83 fb 2f             	cmp    $0x2f,%ebx
  80085c:	7e 3e                	jle    80089c <vprintfmt+0xe9>
  80085e:	83 fb 39             	cmp    $0x39,%ebx
  800861:	7f 39                	jg     80089c <vprintfmt+0xe9>
		case '5':
		case '6':
		case '7':
		case '8':
		case '9':
			for (precision = 0; ; ++fmt) {
  800863:	ff 45 10             	incl   0x10(%ebp)
				precision = precision * 10 + ch - '0';
				ch = *fmt;
				if (ch < '0' || ch > '9')
					break;
			}
  800866:	eb d5                	jmp    80083d <vprintfmt+0x8a>
			goto process_precision;

		case '*':
			precision = va_arg(ap, int);
  800868:	8b 45 14             	mov    0x14(%ebp),%eax
  80086b:	83 c0 04             	add    $0x4,%eax
  80086e:	89 45 14             	mov    %eax,0x14(%ebp)
  800871:	8b 45 14             	mov    0x14(%ebp),%eax
  800874:	83 e8 04             	sub    $0x4,%eax
  800877:	8b 00                	mov    (%eax),%eax
  800879:	89 45 e0             	mov    %eax,-0x20(%ebp)
			goto process_precision;
  80087c:	eb 1f                	jmp    80089d <vprintfmt+0xea>

		case '.':
			if (width < 0)
  80087e:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800882:	79 83                	jns    800807 <vprintfmt+0x54>
				width = 0;
  800884:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
			goto reswitch;
  80088b:	e9 77 ff ff ff       	jmp    800807 <vprintfmt+0x54>

		case '#':
			altflag = 1;
  800890:	c7 45 dc 01 00 00 00 	movl   $0x1,-0x24(%ebp)
			goto reswitch;
  800897:	e9 6b ff ff ff       	jmp    800807 <vprintfmt+0x54>
				precision = precision * 10 + ch - '0';
				ch = *fmt;
				if (ch < '0' || ch > '9')
					break;
			}
			goto process_precision;
  80089c:	90                   	nop
		case '#':
			altflag = 1;
			goto reswitch;

		process_precision:
			if (width < 0)
  80089d:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  8008a1:	0f 89 60 ff ff ff    	jns    800807 <vprintfmt+0x54>
				width = precision, precision = -1;
  8008a7:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8008aa:	89 45 e4             	mov    %eax,-0x1c(%ebp)
  8008ad:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
			goto reswitch;
  8008b4:	e9 4e ff ff ff       	jmp    800807 <vprintfmt+0x54>

		// long flag (doubled for long long)
		case 'l':
			lflag++;
  8008b9:	ff 45 e8             	incl   -0x18(%ebp)
			goto reswitch;
  8008bc:	e9 46 ff ff ff       	jmp    800807 <vprintfmt+0x54>

		// character
		case 'c':
			putch(va_arg(ap, int), putdat);
  8008c1:	8b 45 14             	mov    0x14(%ebp),%eax
  8008c4:	83 c0 04             	add    $0x4,%eax
  8008c7:	89 45 14             	mov    %eax,0x14(%ebp)
  8008ca:	8b 45 14             	mov    0x14(%ebp),%eax
  8008cd:	83 e8 04             	sub    $0x4,%eax
  8008d0:	8b 00                	mov    (%eax),%eax
  8008d2:	83 ec 08             	sub    $0x8,%esp
  8008d5:	ff 75 0c             	pushl  0xc(%ebp)
  8008d8:	50                   	push   %eax
  8008d9:	8b 45 08             	mov    0x8(%ebp),%eax
  8008dc:	ff d0                	call   *%eax
  8008de:	83 c4 10             	add    $0x10,%esp
			break;
  8008e1:	e9 9b 02 00 00       	jmp    800b81 <vprintfmt+0x3ce>

		// error message
		case 'e':
			err = va_arg(ap, int);
  8008e6:	8b 45 14             	mov    0x14(%ebp),%eax
  8008e9:	83 c0 04             	add    $0x4,%eax
  8008ec:	89 45 14             	mov    %eax,0x14(%ebp)
  8008ef:	8b 45 14             	mov    0x14(%ebp),%eax
  8008f2:	83 e8 04             	sub    $0x4,%eax
  8008f5:	8b 18                	mov    (%eax),%ebx
			if (err < 0)
  8008f7:	85 db                	test   %ebx,%ebx
  8008f9:	79 02                	jns    8008fd <vprintfmt+0x14a>
				err = -err;
  8008fb:	f7 db                	neg    %ebx
			if (err > MAXERROR || (p = error_string[err]) == NULL)
  8008fd:	83 fb 64             	cmp    $0x64,%ebx
  800900:	7f 0b                	jg     80090d <vprintfmt+0x15a>
  800902:	8b 34 9d 20 23 80 00 	mov    0x802320(,%ebx,4),%esi
  800909:	85 f6                	test   %esi,%esi
  80090b:	75 19                	jne    800926 <vprintfmt+0x173>
				printfmt(putch, putdat, "error %d", err);
  80090d:	53                   	push   %ebx
  80090e:	68 c5 24 80 00       	push   $0x8024c5
  800913:	ff 75 0c             	pushl  0xc(%ebp)
  800916:	ff 75 08             	pushl  0x8(%ebp)
  800919:	e8 70 02 00 00       	call   800b8e <printfmt>
  80091e:	83 c4 10             	add    $0x10,%esp
			else
				printfmt(putch, putdat, "%s", p);
			break;
  800921:	e9 5b 02 00 00       	jmp    800b81 <vprintfmt+0x3ce>
			if (err < 0)
				err = -err;
			if (err > MAXERROR || (p = error_string[err]) == NULL)
				printfmt(putch, putdat, "error %d", err);
			else
				printfmt(putch, putdat, "%s", p);
  800926:	56                   	push   %esi
  800927:	68 ce 24 80 00       	push   $0x8024ce
  80092c:	ff 75 0c             	pushl  0xc(%ebp)
  80092f:	ff 75 08             	pushl  0x8(%ebp)
  800932:	e8 57 02 00 00       	call   800b8e <printfmt>
  800937:	83 c4 10             	add    $0x10,%esp
			break;
  80093a:	e9 42 02 00 00       	jmp    800b81 <vprintfmt+0x3ce>

		// string
		case 's':
			if ((p = va_arg(ap, char *)) == NULL)
  80093f:	8b 45 14             	mov    0x14(%ebp),%eax
  800942:	83 c0 04             	add    $0x4,%eax
  800945:	89 45 14             	mov    %eax,0x14(%ebp)
  800948:	8b 45 14             	mov    0x14(%ebp),%eax
  80094b:	83 e8 04             	sub    $0x4,%eax
  80094e:	8b 30                	mov    (%eax),%esi
  800950:	85 f6                	test   %esi,%esi
  800952:	75 05                	jne    800959 <vprintfmt+0x1a6>
				p = "(null)";
  800954:	be d1 24 80 00       	mov    $0x8024d1,%esi
			if (width > 0 && padc != '-')
  800959:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  80095d:	7e 6d                	jle    8009cc <vprintfmt+0x219>
  80095f:	80 7d db 2d          	cmpb   $0x2d,-0x25(%ebp)
  800963:	74 67                	je     8009cc <vprintfmt+0x219>
				for (width -= strnlen(p, precision); width > 0; width--)
  800965:	8b 45 e0             	mov    -0x20(%ebp),%eax
  800968:	83 ec 08             	sub    $0x8,%esp
  80096b:	50                   	push   %eax
  80096c:	56                   	push   %esi
  80096d:	e8 26 05 00 00       	call   800e98 <strnlen>
  800972:	83 c4 10             	add    $0x10,%esp
  800975:	29 45 e4             	sub    %eax,-0x1c(%ebp)
  800978:	eb 16                	jmp    800990 <vprintfmt+0x1dd>
					putch(padc, putdat);
  80097a:	0f be 45 db          	movsbl -0x25(%ebp),%eax
  80097e:	83 ec 08             	sub    $0x8,%esp
  800981:	ff 75 0c             	pushl  0xc(%ebp)
  800984:	50                   	push   %eax
  800985:	8b 45 08             	mov    0x8(%ebp),%eax
  800988:	ff d0                	call   *%eax
  80098a:	83 c4 10             	add    $0x10,%esp
		// string
		case 's':
			if ((p = va_arg(ap, char *)) == NULL)
				p = "(null)";
			if (width > 0 && padc != '-')
				for (width -= strnlen(p, precision); width > 0; width--)
  80098d:	ff 4d e4             	decl   -0x1c(%ebp)
  800990:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800994:	7f e4                	jg     80097a <vprintfmt+0x1c7>
					putch(padc, putdat);
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
  800996:	eb 34                	jmp    8009cc <vprintfmt+0x219>
				if (altflag && (ch < ' ' || ch > '~'))
  800998:	83 7d dc 00          	cmpl   $0x0,-0x24(%ebp)
  80099c:	74 1c                	je     8009ba <vprintfmt+0x207>
  80099e:	83 fb 1f             	cmp    $0x1f,%ebx
  8009a1:	7e 05                	jle    8009a8 <vprintfmt+0x1f5>
  8009a3:	83 fb 7e             	cmp    $0x7e,%ebx
  8009a6:	7e 12                	jle    8009ba <vprintfmt+0x207>
					putch('?', putdat);
  8009a8:	83 ec 08             	sub    $0x8,%esp
  8009ab:	ff 75 0c             	pushl  0xc(%ebp)
  8009ae:	6a 3f                	push   $0x3f
  8009b0:	8b 45 08             	mov    0x8(%ebp),%eax
  8009b3:	ff d0                	call   *%eax
  8009b5:	83 c4 10             	add    $0x10,%esp
  8009b8:	eb 0f                	jmp    8009c9 <vprintfmt+0x216>
				else
					putch(ch, putdat);
  8009ba:	83 ec 08             	sub    $0x8,%esp
  8009bd:	ff 75 0c             	pushl  0xc(%ebp)
  8009c0:	53                   	push   %ebx
  8009c1:	8b 45 08             	mov    0x8(%ebp),%eax
  8009c4:	ff d0                	call   *%eax
  8009c6:	83 c4 10             	add    $0x10,%esp
			if ((p = va_arg(ap, char *)) == NULL)
				p = "(null)";
			if (width > 0 && padc != '-')
				for (width -= strnlen(p, precision); width > 0; width--)
					putch(padc, putdat);
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
  8009c9:	ff 4d e4             	decl   -0x1c(%ebp)
  8009cc:	89 f0                	mov    %esi,%eax
  8009ce:	8d 70 01             	lea    0x1(%eax),%esi
  8009d1:	8a 00                	mov    (%eax),%al
  8009d3:	0f be d8             	movsbl %al,%ebx
  8009d6:	85 db                	test   %ebx,%ebx
  8009d8:	74 24                	je     8009fe <vprintfmt+0x24b>
  8009da:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  8009de:	78 b8                	js     800998 <vprintfmt+0x1e5>
  8009e0:	ff 4d e0             	decl   -0x20(%ebp)
  8009e3:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  8009e7:	79 af                	jns    800998 <vprintfmt+0x1e5>
				if (altflag && (ch < ' ' || ch > '~'))
					putch('?', putdat);
				else
					putch(ch, putdat);
			for (; width > 0; width--)
  8009e9:	eb 13                	jmp    8009fe <vprintfmt+0x24b>
				putch(' ', putdat);
  8009eb:	83 ec 08             	sub    $0x8,%esp
  8009ee:	ff 75 0c             	pushl  0xc(%ebp)
  8009f1:	6a 20                	push   $0x20
  8009f3:	8b 45 08             	mov    0x8(%ebp),%eax
  8009f6:	ff d0                	call   *%eax
  8009f8:	83 c4 10             	add    $0x10,%esp
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
				if (altflag && (ch < ' ' || ch > '~'))
					putch('?', putdat);
				else
					putch(ch, putdat);
			for (; width > 0; width--)
  8009fb:	ff 4d e4             	decl   -0x1c(%ebp)
  8009fe:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800a02:	7f e7                	jg     8009eb <vprintfmt+0x238>
				putch(' ', putdat);
			break;
  800a04:	e9 78 01 00 00       	jmp    800b81 <vprintfmt+0x3ce>

		// (signed) decimal
		case 'd':
			num = getint(&ap, lflag);
  800a09:	83 ec 08             	sub    $0x8,%esp
  800a0c:	ff 75 e8             	pushl  -0x18(%ebp)
  800a0f:	8d 45 14             	lea    0x14(%ebp),%eax
  800a12:	50                   	push   %eax
  800a13:	e8 3c fd ff ff       	call   800754 <getint>
  800a18:	83 c4 10             	add    $0x10,%esp
  800a1b:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800a1e:	89 55 f4             	mov    %edx,-0xc(%ebp)
			if ((long long) num < 0) {
  800a21:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800a24:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800a27:	85 d2                	test   %edx,%edx
  800a29:	79 23                	jns    800a4e <vprintfmt+0x29b>
				putch('-', putdat);
  800a2b:	83 ec 08             	sub    $0x8,%esp
  800a2e:	ff 75 0c             	pushl  0xc(%ebp)
  800a31:	6a 2d                	push   $0x2d
  800a33:	8b 45 08             	mov    0x8(%ebp),%eax
  800a36:	ff d0                	call   *%eax
  800a38:	83 c4 10             	add    $0x10,%esp
				num = -(long long) num;
  800a3b:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800a3e:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800a41:	f7 d8                	neg    %eax
  800a43:	83 d2 00             	adc    $0x0,%edx
  800a46:	f7 da                	neg    %edx
  800a48:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800a4b:	89 55 f4             	mov    %edx,-0xc(%ebp)
			}
			base = 10;
  800a4e:	c7 45 ec 0a 00 00 00 	movl   $0xa,-0x14(%ebp)
			goto number;
  800a55:	e9 bc 00 00 00       	jmp    800b16 <vprintfmt+0x363>

		// unsigned decimal
		case 'u':
			num = getuint(&ap, lflag);
  800a5a:	83 ec 08             	sub    $0x8,%esp
  800a5d:	ff 75 e8             	pushl  -0x18(%ebp)
  800a60:	8d 45 14             	lea    0x14(%ebp),%eax
  800a63:	50                   	push   %eax
  800a64:	e8 84 fc ff ff       	call   8006ed <getuint>
  800a69:	83 c4 10             	add    $0x10,%esp
  800a6c:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800a6f:	89 55 f4             	mov    %edx,-0xc(%ebp)
			base = 10;
  800a72:	c7 45 ec 0a 00 00 00 	movl   $0xa,-0x14(%ebp)
			goto number;
  800a79:	e9 98 00 00 00       	jmp    800b16 <vprintfmt+0x363>

		// (unsigned) octal
		case 'o':
			// Replace this with your code.
			putch('X', putdat);
  800a7e:	83 ec 08             	sub    $0x8,%esp
  800a81:	ff 75 0c             	pushl  0xc(%ebp)
  800a84:	6a 58                	push   $0x58
  800a86:	8b 45 08             	mov    0x8(%ebp),%eax
  800a89:	ff d0                	call   *%eax
  800a8b:	83 c4 10             	add    $0x10,%esp
			putch('X', putdat);
  800a8e:	83 ec 08             	sub    $0x8,%esp
  800a91:	ff 75 0c             	pushl  0xc(%ebp)
  800a94:	6a 58                	push   $0x58
  800a96:	8b 45 08             	mov    0x8(%ebp),%eax
  800a99:	ff d0                	call   *%eax
  800a9b:	83 c4 10             	add    $0x10,%esp
			putch('X', putdat);
  800a9e:	83 ec 08             	sub    $0x8,%esp
  800aa1:	ff 75 0c             	pushl  0xc(%ebp)
  800aa4:	6a 58                	push   $0x58
  800aa6:	8b 45 08             	mov    0x8(%ebp),%eax
  800aa9:	ff d0                	call   *%eax
  800aab:	83 c4 10             	add    $0x10,%esp
			break;
  800aae:	e9 ce 00 00 00       	jmp    800b81 <vprintfmt+0x3ce>

		// pointer
		case 'p':
			putch('0', putdat);
  800ab3:	83 ec 08             	sub    $0x8,%esp
  800ab6:	ff 75 0c             	pushl  0xc(%ebp)
  800ab9:	6a 30                	push   $0x30
  800abb:	8b 45 08             	mov    0x8(%ebp),%eax
  800abe:	ff d0                	call   *%eax
  800ac0:	83 c4 10             	add    $0x10,%esp
			putch('x', putdat);
  800ac3:	83 ec 08             	sub    $0x8,%esp
  800ac6:	ff 75 0c             	pushl  0xc(%ebp)
  800ac9:	6a 78                	push   $0x78
  800acb:	8b 45 08             	mov    0x8(%ebp),%eax
  800ace:	ff d0                	call   *%eax
  800ad0:	83 c4 10             	add    $0x10,%esp
			num = (unsigned long long)
				(uint32) va_arg(ap, void *);
  800ad3:	8b 45 14             	mov    0x14(%ebp),%eax
  800ad6:	83 c0 04             	add    $0x4,%eax
  800ad9:	89 45 14             	mov    %eax,0x14(%ebp)
  800adc:	8b 45 14             	mov    0x14(%ebp),%eax
  800adf:	83 e8 04             	sub    $0x4,%eax
  800ae2:	8b 00                	mov    (%eax),%eax

		// pointer
		case 'p':
			putch('0', putdat);
			putch('x', putdat);
			num = (unsigned long long)
  800ae4:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800ae7:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
				(uint32) va_arg(ap, void *);
			base = 16;
  800aee:	c7 45 ec 10 00 00 00 	movl   $0x10,-0x14(%ebp)
			goto number;
  800af5:	eb 1f                	jmp    800b16 <vprintfmt+0x363>

		// (unsigned) hexadecimal
		case 'x':
			num = getuint(&ap, lflag);
  800af7:	83 ec 08             	sub    $0x8,%esp
  800afa:	ff 75 e8             	pushl  -0x18(%ebp)
  800afd:	8d 45 14             	lea    0x14(%ebp),%eax
  800b00:	50                   	push   %eax
  800b01:	e8 e7 fb ff ff       	call   8006ed <getuint>
  800b06:	83 c4 10             	add    $0x10,%esp
  800b09:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800b0c:	89 55 f4             	mov    %edx,-0xc(%ebp)
			base = 16;
  800b0f:	c7 45 ec 10 00 00 00 	movl   $0x10,-0x14(%ebp)
		number:
			printnum(putch, putdat, num, base, width, padc);
  800b16:	0f be 55 db          	movsbl -0x25(%ebp),%edx
  800b1a:	8b 45 ec             	mov    -0x14(%ebp),%eax
  800b1d:	83 ec 04             	sub    $0x4,%esp
  800b20:	52                   	push   %edx
  800b21:	ff 75 e4             	pushl  -0x1c(%ebp)
  800b24:	50                   	push   %eax
  800b25:	ff 75 f4             	pushl  -0xc(%ebp)
  800b28:	ff 75 f0             	pushl  -0x10(%ebp)
  800b2b:	ff 75 0c             	pushl  0xc(%ebp)
  800b2e:	ff 75 08             	pushl  0x8(%ebp)
  800b31:	e8 00 fb ff ff       	call   800636 <printnum>
  800b36:	83 c4 20             	add    $0x20,%esp
			break;
  800b39:	eb 46                	jmp    800b81 <vprintfmt+0x3ce>

		// escaped '%' character
		case '%':
			putch(ch, putdat);
  800b3b:	83 ec 08             	sub    $0x8,%esp
  800b3e:	ff 75 0c             	pushl  0xc(%ebp)
  800b41:	53                   	push   %ebx
  800b42:	8b 45 08             	mov    0x8(%ebp),%eax
  800b45:	ff d0                	call   *%eax
  800b47:	83 c4 10             	add    $0x10,%esp
			break;
  800b4a:	eb 35                	jmp    800b81 <vprintfmt+0x3ce>

		/**********************************/
		/*2023*/
		// DON'T Print Program Name & UD
		case '~':
			printProgName = 0;
  800b4c:	c6 05 08 30 80 00 00 	movb   $0x0,0x803008
			break;
  800b53:	eb 2c                	jmp    800b81 <vprintfmt+0x3ce>
		// Print Program Name & UD
		case '@':
			printProgName = 1;
  800b55:	c6 05 08 30 80 00 01 	movb   $0x1,0x803008
			break;
  800b5c:	eb 23                	jmp    800b81 <vprintfmt+0x3ce>
		/**********************************/

		// unrecognized escape sequence - just print it literally
		default:
			putch('%', putdat);
  800b5e:	83 ec 08             	sub    $0x8,%esp
  800b61:	ff 75 0c             	pushl  0xc(%ebp)
  800b64:	6a 25                	push   $0x25
  800b66:	8b 45 08             	mov    0x8(%ebp),%eax
  800b69:	ff d0                	call   *%eax
  800b6b:	83 c4 10             	add    $0x10,%esp
			for (fmt--; fmt[-1] != '%'; fmt--)
  800b6e:	ff 4d 10             	decl   0x10(%ebp)
  800b71:	eb 03                	jmp    800b76 <vprintfmt+0x3c3>
  800b73:	ff 4d 10             	decl   0x10(%ebp)
  800b76:	8b 45 10             	mov    0x10(%ebp),%eax
  800b79:	48                   	dec    %eax
  800b7a:	8a 00                	mov    (%eax),%al
  800b7c:	3c 25                	cmp    $0x25,%al
  800b7e:	75 f3                	jne    800b73 <vprintfmt+0x3c0>
				/* do nothing */;
			break;
  800b80:	90                   	nop
		}
	}
  800b81:	e9 35 fc ff ff       	jmp    8007bb <vprintfmt+0x8>
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
			if (ch == '\0')
				return;
  800b86:	90                   	nop
			for (fmt--; fmt[-1] != '%'; fmt--)
				/* do nothing */;
			break;
		}
	}
}
  800b87:	8d 65 f8             	lea    -0x8(%ebp),%esp
  800b8a:	5b                   	pop    %ebx
  800b8b:	5e                   	pop    %esi
  800b8c:	5d                   	pop    %ebp
  800b8d:	c3                   	ret    

00800b8e <printfmt>:

void
printfmt(void (*putch)(int, void*), void *putdat, const char *fmt, ...)
{
  800b8e:	55                   	push   %ebp
  800b8f:	89 e5                	mov    %esp,%ebp
  800b91:	83 ec 18             	sub    $0x18,%esp
	va_list ap;

	va_start(ap, fmt);
  800b94:	8d 45 10             	lea    0x10(%ebp),%eax
  800b97:	83 c0 04             	add    $0x4,%eax
  800b9a:	89 45 f4             	mov    %eax,-0xc(%ebp)
	vprintfmt(putch, putdat, fmt, ap);
  800b9d:	8b 45 10             	mov    0x10(%ebp),%eax
  800ba0:	ff 75 f4             	pushl  -0xc(%ebp)
  800ba3:	50                   	push   %eax
  800ba4:	ff 75 0c             	pushl  0xc(%ebp)
  800ba7:	ff 75 08             	pushl  0x8(%ebp)
  800baa:	e8 04 fc ff ff       	call   8007b3 <vprintfmt>
  800baf:	83 c4 10             	add    $0x10,%esp
	va_end(ap);
}
  800bb2:	90                   	nop
  800bb3:	c9                   	leave  
  800bb4:	c3                   	ret    

00800bb5 <sprintputch>:
	int cnt;
};

static void
sprintputch(int ch, struct sprintbuf *b)
{
  800bb5:	55                   	push   %ebp
  800bb6:	89 e5                	mov    %esp,%ebp
	b->cnt++;
  800bb8:	8b 45 0c             	mov    0xc(%ebp),%eax
  800bbb:	8b 40 08             	mov    0x8(%eax),%eax
  800bbe:	8d 50 01             	lea    0x1(%eax),%edx
  800bc1:	8b 45 0c             	mov    0xc(%ebp),%eax
  800bc4:	89 50 08             	mov    %edx,0x8(%eax)
	if (b->buf < b->ebuf)
  800bc7:	8b 45 0c             	mov    0xc(%ebp),%eax
  800bca:	8b 10                	mov    (%eax),%edx
  800bcc:	8b 45 0c             	mov    0xc(%ebp),%eax
  800bcf:	8b 40 04             	mov    0x4(%eax),%eax
  800bd2:	39 c2                	cmp    %eax,%edx
  800bd4:	73 12                	jae    800be8 <sprintputch+0x33>
		*b->buf++ = ch;
  800bd6:	8b 45 0c             	mov    0xc(%ebp),%eax
  800bd9:	8b 00                	mov    (%eax),%eax
  800bdb:	8d 48 01             	lea    0x1(%eax),%ecx
  800bde:	8b 55 0c             	mov    0xc(%ebp),%edx
  800be1:	89 0a                	mov    %ecx,(%edx)
  800be3:	8b 55 08             	mov    0x8(%ebp),%edx
  800be6:	88 10                	mov    %dl,(%eax)
}
  800be8:	90                   	nop
  800be9:	5d                   	pop    %ebp
  800bea:	c3                   	ret    

00800beb <vsnprintf>:

int
vsnprintf(char *buf, int n, const char *fmt, va_list ap)
{
  800beb:	55                   	push   %ebp
  800bec:	89 e5                	mov    %esp,%ebp
  800bee:	83 ec 18             	sub    $0x18,%esp
	struct sprintbuf b = {buf, buf+n-1, 0};
  800bf1:	8b 45 08             	mov    0x8(%ebp),%eax
  800bf4:	89 45 ec             	mov    %eax,-0x14(%ebp)
  800bf7:	8b 45 0c             	mov    0xc(%ebp),%eax
  800bfa:	8d 50 ff             	lea    -0x1(%eax),%edx
  800bfd:	8b 45 08             	mov    0x8(%ebp),%eax
  800c00:	01 d0                	add    %edx,%eax
  800c02:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800c05:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)

	if (buf == NULL || n < 1)
  800c0c:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  800c10:	74 06                	je     800c18 <vsnprintf+0x2d>
  800c12:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800c16:	7f 07                	jg     800c1f <vsnprintf+0x34>
		return -E_INVAL;
  800c18:	b8 03 00 00 00       	mov    $0x3,%eax
  800c1d:	eb 20                	jmp    800c3f <vsnprintf+0x54>

	// print the string to the buffer
	vprintfmt((void*)sprintputch, &b, fmt, ap);
  800c1f:	ff 75 14             	pushl  0x14(%ebp)
  800c22:	ff 75 10             	pushl  0x10(%ebp)
  800c25:	8d 45 ec             	lea    -0x14(%ebp),%eax
  800c28:	50                   	push   %eax
  800c29:	68 b5 0b 80 00       	push   $0x800bb5
  800c2e:	e8 80 fb ff ff       	call   8007b3 <vprintfmt>
  800c33:	83 c4 10             	add    $0x10,%esp

	// null terminate the buffer
	*b.buf = '\0';
  800c36:	8b 45 ec             	mov    -0x14(%ebp),%eax
  800c39:	c6 00 00             	movb   $0x0,(%eax)

	return b.cnt;
  800c3c:	8b 45 f4             	mov    -0xc(%ebp),%eax
}
  800c3f:	c9                   	leave  
  800c40:	c3                   	ret    

00800c41 <snprintf>:

int
snprintf(char *buf, int n, const char *fmt, ...)
{
  800c41:	55                   	push   %ebp
  800c42:	89 e5                	mov    %esp,%ebp
  800c44:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int rc;

	va_start(ap, fmt);
  800c47:	8d 45 10             	lea    0x10(%ebp),%eax
  800c4a:	83 c0 04             	add    $0x4,%eax
  800c4d:	89 45 f4             	mov    %eax,-0xc(%ebp)
	rc = vsnprintf(buf, n, fmt, ap);
  800c50:	8b 45 10             	mov    0x10(%ebp),%eax
  800c53:	ff 75 f4             	pushl  -0xc(%ebp)
  800c56:	50                   	push   %eax
  800c57:	ff 75 0c             	pushl  0xc(%ebp)
  800c5a:	ff 75 08             	pushl  0x8(%ebp)
  800c5d:	e8 89 ff ff ff       	call   800beb <vsnprintf>
  800c62:	83 c4 10             	add    $0x10,%esp
  800c65:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);

	return rc;
  800c68:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  800c6b:	c9                   	leave  
  800c6c:	c3                   	ret    

00800c6d <readline>:
#include <inc/lib.h>

//static char buf[BUFLEN];

void readline(const char *prompt, char* buf)
{
  800c6d:	55                   	push   %ebp
  800c6e:	89 e5                	mov    %esp,%ebp
  800c70:	83 ec 18             	sub    $0x18,%esp
	int i, c, echoing;

	if (prompt != NULL)
  800c73:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  800c77:	74 13                	je     800c8c <readline+0x1f>
		cprintf("%s", prompt);
  800c79:	83 ec 08             	sub    $0x8,%esp
  800c7c:	ff 75 08             	pushl  0x8(%ebp)
  800c7f:	68 48 26 80 00       	push   $0x802648
  800c84:	e8 50 f9 ff ff       	call   8005d9 <cprintf>
  800c89:	83 c4 10             	add    $0x10,%esp

	i = 0;
  800c8c:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	echoing = iscons(0);
  800c93:	83 ec 0c             	sub    $0xc,%esp
  800c96:	6a 00                	push   $0x0
  800c98:	e8 ed 0f 00 00       	call   801c8a <iscons>
  800c9d:	83 c4 10             	add    $0x10,%esp
  800ca0:	89 45 f0             	mov    %eax,-0x10(%ebp)
	while (1) {
		c = getchar();
  800ca3:	e8 cf 0f 00 00       	call   801c77 <getchar>
  800ca8:	89 45 ec             	mov    %eax,-0x14(%ebp)
		if (c < 0) {
  800cab:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  800caf:	79 22                	jns    800cd3 <readline+0x66>
			if (c != -E_EOF)
  800cb1:	83 7d ec 07          	cmpl   $0x7,-0x14(%ebp)
  800cb5:	0f 84 ad 00 00 00    	je     800d68 <readline+0xfb>
				cprintf("read error: %e\n", c);
  800cbb:	83 ec 08             	sub    $0x8,%esp
  800cbe:	ff 75 ec             	pushl  -0x14(%ebp)
  800cc1:	68 4b 26 80 00       	push   $0x80264b
  800cc6:	e8 0e f9 ff ff       	call   8005d9 <cprintf>
  800ccb:	83 c4 10             	add    $0x10,%esp
			break;
  800cce:	e9 95 00 00 00       	jmp    800d68 <readline+0xfb>
		} else if (c >= ' ' && i < BUFLEN-1) {
  800cd3:	83 7d ec 1f          	cmpl   $0x1f,-0x14(%ebp)
  800cd7:	7e 34                	jle    800d0d <readline+0xa0>
  800cd9:	81 7d f4 fe 03 00 00 	cmpl   $0x3fe,-0xc(%ebp)
  800ce0:	7f 2b                	jg     800d0d <readline+0xa0>
			if (echoing)
  800ce2:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  800ce6:	74 0e                	je     800cf6 <readline+0x89>
				cputchar(c);
  800ce8:	83 ec 0c             	sub    $0xc,%esp
  800ceb:	ff 75 ec             	pushl  -0x14(%ebp)
  800cee:	e8 65 0f 00 00       	call   801c58 <cputchar>
  800cf3:	83 c4 10             	add    $0x10,%esp
			buf[i++] = c;
  800cf6:	8b 45 f4             	mov    -0xc(%ebp),%eax
  800cf9:	8d 50 01             	lea    0x1(%eax),%edx
  800cfc:	89 55 f4             	mov    %edx,-0xc(%ebp)
  800cff:	89 c2                	mov    %eax,%edx
  800d01:	8b 45 0c             	mov    0xc(%ebp),%eax
  800d04:	01 d0                	add    %edx,%eax
  800d06:	8b 55 ec             	mov    -0x14(%ebp),%edx
  800d09:	88 10                	mov    %dl,(%eax)
  800d0b:	eb 56                	jmp    800d63 <readline+0xf6>
		} else if (c == '\b' && i > 0) {
  800d0d:	83 7d ec 08          	cmpl   $0x8,-0x14(%ebp)
  800d11:	75 1f                	jne    800d32 <readline+0xc5>
  800d13:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  800d17:	7e 19                	jle    800d32 <readline+0xc5>
			if (echoing)
  800d19:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  800d1d:	74 0e                	je     800d2d <readline+0xc0>
				cputchar(c);
  800d1f:	83 ec 0c             	sub    $0xc,%esp
  800d22:	ff 75 ec             	pushl  -0x14(%ebp)
  800d25:	e8 2e 0f 00 00       	call   801c58 <cputchar>
  800d2a:	83 c4 10             	add    $0x10,%esp

			i--;
  800d2d:	ff 4d f4             	decl   -0xc(%ebp)
  800d30:	eb 31                	jmp    800d63 <readline+0xf6>
		} else if (c == '\n' || c == '\r') {
  800d32:	83 7d ec 0a          	cmpl   $0xa,-0x14(%ebp)
  800d36:	74 0a                	je     800d42 <readline+0xd5>
  800d38:	83 7d ec 0d          	cmpl   $0xd,-0x14(%ebp)
  800d3c:	0f 85 61 ff ff ff    	jne    800ca3 <readline+0x36>
			if (echoing)
  800d42:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  800d46:	74 0e                	je     800d56 <readline+0xe9>
				cputchar(c);
  800d48:	83 ec 0c             	sub    $0xc,%esp
  800d4b:	ff 75 ec             	pushl  -0x14(%ebp)
  800d4e:	e8 05 0f 00 00       	call   801c58 <cputchar>
  800d53:	83 c4 10             	add    $0x10,%esp

			buf[i] = 0;
  800d56:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800d59:	8b 45 0c             	mov    0xc(%ebp),%eax
  800d5c:	01 d0                	add    %edx,%eax
  800d5e:	c6 00 00             	movb   $0x0,(%eax)
			break;
  800d61:	eb 06                	jmp    800d69 <readline+0xfc>
		}
	}
  800d63:	e9 3b ff ff ff       	jmp    800ca3 <readline+0x36>
	while (1) {
		c = getchar();
		if (c < 0) {
			if (c != -E_EOF)
				cprintf("read error: %e\n", c);
			break;
  800d68:	90                   	nop

			buf[i] = 0;
			break;
		}
	}
}
  800d69:	90                   	nop
  800d6a:	c9                   	leave  
  800d6b:	c3                   	ret    

00800d6c <atomic_readline>:

void atomic_readline(const char *prompt, char* buf)
{
  800d6c:	55                   	push   %ebp
  800d6d:	89 e5                	mov    %esp,%ebp
  800d6f:	83 ec 18             	sub    $0x18,%esp
	sys_lock_cons();
  800d72:	e8 71 08 00 00       	call   8015e8 <sys_lock_cons>
	{
		int i, c, echoing;

		if (prompt != NULL)
  800d77:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  800d7b:	74 13                	je     800d90 <atomic_readline+0x24>
			cprintf("%s", prompt);
  800d7d:	83 ec 08             	sub    $0x8,%esp
  800d80:	ff 75 08             	pushl  0x8(%ebp)
  800d83:	68 48 26 80 00       	push   $0x802648
  800d88:	e8 4c f8 ff ff       	call   8005d9 <cprintf>
  800d8d:	83 c4 10             	add    $0x10,%esp

		i = 0;
  800d90:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
		echoing = iscons(0);
  800d97:	83 ec 0c             	sub    $0xc,%esp
  800d9a:	6a 00                	push   $0x0
  800d9c:	e8 e9 0e 00 00       	call   801c8a <iscons>
  800da1:	83 c4 10             	add    $0x10,%esp
  800da4:	89 45 f0             	mov    %eax,-0x10(%ebp)
		while (1) {
			c = getchar();
  800da7:	e8 cb 0e 00 00       	call   801c77 <getchar>
  800dac:	89 45 ec             	mov    %eax,-0x14(%ebp)
			if (c < 0) {
  800daf:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  800db3:	79 22                	jns    800dd7 <atomic_readline+0x6b>
				if (c != -E_EOF)
  800db5:	83 7d ec 07          	cmpl   $0x7,-0x14(%ebp)
  800db9:	0f 84 ad 00 00 00    	je     800e6c <atomic_readline+0x100>
					cprintf("read error: %e\n", c);
  800dbf:	83 ec 08             	sub    $0x8,%esp
  800dc2:	ff 75 ec             	pushl  -0x14(%ebp)
  800dc5:	68 4b 26 80 00       	push   $0x80264b
  800dca:	e8 0a f8 ff ff       	call   8005d9 <cprintf>
  800dcf:	83 c4 10             	add    $0x10,%esp
				break;
  800dd2:	e9 95 00 00 00       	jmp    800e6c <atomic_readline+0x100>
			} else if (c >= ' ' && i < BUFLEN-1) {
  800dd7:	83 7d ec 1f          	cmpl   $0x1f,-0x14(%ebp)
  800ddb:	7e 34                	jle    800e11 <atomic_readline+0xa5>
  800ddd:	81 7d f4 fe 03 00 00 	cmpl   $0x3fe,-0xc(%ebp)
  800de4:	7f 2b                	jg     800e11 <atomic_readline+0xa5>
				if (echoing)
  800de6:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  800dea:	74 0e                	je     800dfa <atomic_readline+0x8e>
					cputchar(c);
  800dec:	83 ec 0c             	sub    $0xc,%esp
  800def:	ff 75 ec             	pushl  -0x14(%ebp)
  800df2:	e8 61 0e 00 00       	call   801c58 <cputchar>
  800df7:	83 c4 10             	add    $0x10,%esp
				buf[i++] = c;
  800dfa:	8b 45 f4             	mov    -0xc(%ebp),%eax
  800dfd:	8d 50 01             	lea    0x1(%eax),%edx
  800e00:	89 55 f4             	mov    %edx,-0xc(%ebp)
  800e03:	89 c2                	mov    %eax,%edx
  800e05:	8b 45 0c             	mov    0xc(%ebp),%eax
  800e08:	01 d0                	add    %edx,%eax
  800e0a:	8b 55 ec             	mov    -0x14(%ebp),%edx
  800e0d:	88 10                	mov    %dl,(%eax)
  800e0f:	eb 56                	jmp    800e67 <atomic_readline+0xfb>
			} else if (c == '\b' && i > 0) {
  800e11:	83 7d ec 08          	cmpl   $0x8,-0x14(%ebp)
  800e15:	75 1f                	jne    800e36 <atomic_readline+0xca>
  800e17:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  800e1b:	7e 19                	jle    800e36 <atomic_readline+0xca>
				if (echoing)
  800e1d:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  800e21:	74 0e                	je     800e31 <atomic_readline+0xc5>
					cputchar(c);
  800e23:	83 ec 0c             	sub    $0xc,%esp
  800e26:	ff 75 ec             	pushl  -0x14(%ebp)
  800e29:	e8 2a 0e 00 00       	call   801c58 <cputchar>
  800e2e:	83 c4 10             	add    $0x10,%esp
				i--;
  800e31:	ff 4d f4             	decl   -0xc(%ebp)
  800e34:	eb 31                	jmp    800e67 <atomic_readline+0xfb>
			} else if (c == '\n' || c == '\r') {
  800e36:	83 7d ec 0a          	cmpl   $0xa,-0x14(%ebp)
  800e3a:	74 0a                	je     800e46 <atomic_readline+0xda>
  800e3c:	83 7d ec 0d          	cmpl   $0xd,-0x14(%ebp)
  800e40:	0f 85 61 ff ff ff    	jne    800da7 <atomic_readline+0x3b>
				if (echoing)
  800e46:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  800e4a:	74 0e                	je     800e5a <atomic_readline+0xee>
					cputchar(c);
  800e4c:	83 ec 0c             	sub    $0xc,%esp
  800e4f:	ff 75 ec             	pushl  -0x14(%ebp)
  800e52:	e8 01 0e 00 00       	call   801c58 <cputchar>
  800e57:	83 c4 10             	add    $0x10,%esp
				buf[i] = 0;
  800e5a:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800e5d:	8b 45 0c             	mov    0xc(%ebp),%eax
  800e60:	01 d0                	add    %edx,%eax
  800e62:	c6 00 00             	movb   $0x0,(%eax)
				break;
  800e65:	eb 06                	jmp    800e6d <atomic_readline+0x101>
			}
		}
  800e67:	e9 3b ff ff ff       	jmp    800da7 <atomic_readline+0x3b>
		while (1) {
			c = getchar();
			if (c < 0) {
				if (c != -E_EOF)
					cprintf("read error: %e\n", c);
				break;
  800e6c:	90                   	nop
				buf[i] = 0;
				break;
			}
		}
	}
	sys_unlock_cons();
  800e6d:	e8 90 07 00 00       	call   801602 <sys_unlock_cons>
}
  800e72:	90                   	nop
  800e73:	c9                   	leave  
  800e74:	c3                   	ret    

00800e75 <strlen>:
#include <inc/string.h>
#include <inc/assert.h>

int
strlen(const char *s)
{
  800e75:	55                   	push   %ebp
  800e76:	89 e5                	mov    %esp,%ebp
  800e78:	83 ec 10             	sub    $0x10,%esp
	int n;

	for (n = 0; *s != '\0'; s++)
  800e7b:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  800e82:	eb 06                	jmp    800e8a <strlen+0x15>
		n++;
  800e84:	ff 45 fc             	incl   -0x4(%ebp)
int
strlen(const char *s)
{
	int n;

	for (n = 0; *s != '\0'; s++)
  800e87:	ff 45 08             	incl   0x8(%ebp)
  800e8a:	8b 45 08             	mov    0x8(%ebp),%eax
  800e8d:	8a 00                	mov    (%eax),%al
  800e8f:	84 c0                	test   %al,%al
  800e91:	75 f1                	jne    800e84 <strlen+0xf>
		n++;
	return n;
  800e93:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  800e96:	c9                   	leave  
  800e97:	c3                   	ret    

00800e98 <strnlen>:

int
strnlen(const char *s, uint32 size)
{
  800e98:	55                   	push   %ebp
  800e99:	89 e5                	mov    %esp,%ebp
  800e9b:	83 ec 10             	sub    $0x10,%esp
	int n;

	for (n = 0; size > 0 && *s != '\0'; s++, size--)
  800e9e:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  800ea5:	eb 09                	jmp    800eb0 <strnlen+0x18>
		n++;
  800ea7:	ff 45 fc             	incl   -0x4(%ebp)
int
strnlen(const char *s, uint32 size)
{
	int n;

	for (n = 0; size > 0 && *s != '\0'; s++, size--)
  800eaa:	ff 45 08             	incl   0x8(%ebp)
  800ead:	ff 4d 0c             	decl   0xc(%ebp)
  800eb0:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800eb4:	74 09                	je     800ebf <strnlen+0x27>
  800eb6:	8b 45 08             	mov    0x8(%ebp),%eax
  800eb9:	8a 00                	mov    (%eax),%al
  800ebb:	84 c0                	test   %al,%al
  800ebd:	75 e8                	jne    800ea7 <strnlen+0xf>
		n++;
	return n;
  800ebf:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  800ec2:	c9                   	leave  
  800ec3:	c3                   	ret    

00800ec4 <strcpy>:

char *
strcpy(char *dst, const char *src)
{
  800ec4:	55                   	push   %ebp
  800ec5:	89 e5                	mov    %esp,%ebp
  800ec7:	83 ec 10             	sub    $0x10,%esp
	char *ret;

	ret = dst;
  800eca:	8b 45 08             	mov    0x8(%ebp),%eax
  800ecd:	89 45 fc             	mov    %eax,-0x4(%ebp)
	while ((*dst++ = *src++) != '\0')
  800ed0:	90                   	nop
  800ed1:	8b 45 08             	mov    0x8(%ebp),%eax
  800ed4:	8d 50 01             	lea    0x1(%eax),%edx
  800ed7:	89 55 08             	mov    %edx,0x8(%ebp)
  800eda:	8b 55 0c             	mov    0xc(%ebp),%edx
  800edd:	8d 4a 01             	lea    0x1(%edx),%ecx
  800ee0:	89 4d 0c             	mov    %ecx,0xc(%ebp)
  800ee3:	8a 12                	mov    (%edx),%dl
  800ee5:	88 10                	mov    %dl,(%eax)
  800ee7:	8a 00                	mov    (%eax),%al
  800ee9:	84 c0                	test   %al,%al
  800eeb:	75 e4                	jne    800ed1 <strcpy+0xd>
		/* do nothing */;
	return ret;
  800eed:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  800ef0:	c9                   	leave  
  800ef1:	c3                   	ret    

00800ef2 <strncpy>:

char *
strncpy(char *dst, const char *src, uint32 size) {
  800ef2:	55                   	push   %ebp
  800ef3:	89 e5                	mov    %esp,%ebp
  800ef5:	83 ec 10             	sub    $0x10,%esp
	uint32 i;
	char *ret;

	ret = dst;
  800ef8:	8b 45 08             	mov    0x8(%ebp),%eax
  800efb:	89 45 f8             	mov    %eax,-0x8(%ebp)
	for (i = 0; i < size; i++) {
  800efe:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  800f05:	eb 1f                	jmp    800f26 <strncpy+0x34>
		*dst++ = *src;
  800f07:	8b 45 08             	mov    0x8(%ebp),%eax
  800f0a:	8d 50 01             	lea    0x1(%eax),%edx
  800f0d:	89 55 08             	mov    %edx,0x8(%ebp)
  800f10:	8b 55 0c             	mov    0xc(%ebp),%edx
  800f13:	8a 12                	mov    (%edx),%dl
  800f15:	88 10                	mov    %dl,(%eax)
		// If strlen(src) < size, null-pad 'dst' out to 'size' chars
		if (*src != '\0')
  800f17:	8b 45 0c             	mov    0xc(%ebp),%eax
  800f1a:	8a 00                	mov    (%eax),%al
  800f1c:	84 c0                	test   %al,%al
  800f1e:	74 03                	je     800f23 <strncpy+0x31>
			src++;
  800f20:	ff 45 0c             	incl   0xc(%ebp)
strncpy(char *dst, const char *src, uint32 size) {
	uint32 i;
	char *ret;

	ret = dst;
	for (i = 0; i < size; i++) {
  800f23:	ff 45 fc             	incl   -0x4(%ebp)
  800f26:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800f29:	3b 45 10             	cmp    0x10(%ebp),%eax
  800f2c:	72 d9                	jb     800f07 <strncpy+0x15>
		*dst++ = *src;
		// If strlen(src) < size, null-pad 'dst' out to 'size' chars
		if (*src != '\0')
			src++;
	}
	return ret;
  800f2e:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  800f31:	c9                   	leave  
  800f32:	c3                   	ret    

00800f33 <strlcpy>:

uint32
strlcpy(char *dst, const char *src, uint32 size)
{
  800f33:	55                   	push   %ebp
  800f34:	89 e5                	mov    %esp,%ebp
  800f36:	83 ec 10             	sub    $0x10,%esp
	char *dst_in;

	dst_in = dst;
  800f39:	8b 45 08             	mov    0x8(%ebp),%eax
  800f3c:	89 45 fc             	mov    %eax,-0x4(%ebp)
	if (size > 0) {
  800f3f:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800f43:	74 30                	je     800f75 <strlcpy+0x42>
		while (--size > 0 && *src != '\0')
  800f45:	eb 16                	jmp    800f5d <strlcpy+0x2a>
			*dst++ = *src++;
  800f47:	8b 45 08             	mov    0x8(%ebp),%eax
  800f4a:	8d 50 01             	lea    0x1(%eax),%edx
  800f4d:	89 55 08             	mov    %edx,0x8(%ebp)
  800f50:	8b 55 0c             	mov    0xc(%ebp),%edx
  800f53:	8d 4a 01             	lea    0x1(%edx),%ecx
  800f56:	89 4d 0c             	mov    %ecx,0xc(%ebp)
  800f59:	8a 12                	mov    (%edx),%dl
  800f5b:	88 10                	mov    %dl,(%eax)
{
	char *dst_in;

	dst_in = dst;
	if (size > 0) {
		while (--size > 0 && *src != '\0')
  800f5d:	ff 4d 10             	decl   0x10(%ebp)
  800f60:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800f64:	74 09                	je     800f6f <strlcpy+0x3c>
  800f66:	8b 45 0c             	mov    0xc(%ebp),%eax
  800f69:	8a 00                	mov    (%eax),%al
  800f6b:	84 c0                	test   %al,%al
  800f6d:	75 d8                	jne    800f47 <strlcpy+0x14>
			*dst++ = *src++;
		*dst = '\0';
  800f6f:	8b 45 08             	mov    0x8(%ebp),%eax
  800f72:	c6 00 00             	movb   $0x0,(%eax)
	}
	return dst - dst_in;
  800f75:	8b 55 08             	mov    0x8(%ebp),%edx
  800f78:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800f7b:	29 c2                	sub    %eax,%edx
  800f7d:	89 d0                	mov    %edx,%eax
}
  800f7f:	c9                   	leave  
  800f80:	c3                   	ret    

00800f81 <strcmp>:

int
strcmp(const char *p, const char *q)
{
  800f81:	55                   	push   %ebp
  800f82:	89 e5                	mov    %esp,%ebp
	while (*p && *p == *q)
  800f84:	eb 06                	jmp    800f8c <strcmp+0xb>
		p++, q++;
  800f86:	ff 45 08             	incl   0x8(%ebp)
  800f89:	ff 45 0c             	incl   0xc(%ebp)
}

int
strcmp(const char *p, const char *q)
{
	while (*p && *p == *q)
  800f8c:	8b 45 08             	mov    0x8(%ebp),%eax
  800f8f:	8a 00                	mov    (%eax),%al
  800f91:	84 c0                	test   %al,%al
  800f93:	74 0e                	je     800fa3 <strcmp+0x22>
  800f95:	8b 45 08             	mov    0x8(%ebp),%eax
  800f98:	8a 10                	mov    (%eax),%dl
  800f9a:	8b 45 0c             	mov    0xc(%ebp),%eax
  800f9d:	8a 00                	mov    (%eax),%al
  800f9f:	38 c2                	cmp    %al,%dl
  800fa1:	74 e3                	je     800f86 <strcmp+0x5>
		p++, q++;
	return (int) ((unsigned char) *p - (unsigned char) *q);
  800fa3:	8b 45 08             	mov    0x8(%ebp),%eax
  800fa6:	8a 00                	mov    (%eax),%al
  800fa8:	0f b6 d0             	movzbl %al,%edx
  800fab:	8b 45 0c             	mov    0xc(%ebp),%eax
  800fae:	8a 00                	mov    (%eax),%al
  800fb0:	0f b6 c0             	movzbl %al,%eax
  800fb3:	29 c2                	sub    %eax,%edx
  800fb5:	89 d0                	mov    %edx,%eax
}
  800fb7:	5d                   	pop    %ebp
  800fb8:	c3                   	ret    

00800fb9 <strncmp>:

int
strncmp(const char *p, const char *q, uint32 n)
{
  800fb9:	55                   	push   %ebp
  800fba:	89 e5                	mov    %esp,%ebp
	while (n > 0 && *p && *p == *q)
  800fbc:	eb 09                	jmp    800fc7 <strncmp+0xe>
		n--, p++, q++;
  800fbe:	ff 4d 10             	decl   0x10(%ebp)
  800fc1:	ff 45 08             	incl   0x8(%ebp)
  800fc4:	ff 45 0c             	incl   0xc(%ebp)
}

int
strncmp(const char *p, const char *q, uint32 n)
{
	while (n > 0 && *p && *p == *q)
  800fc7:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800fcb:	74 17                	je     800fe4 <strncmp+0x2b>
  800fcd:	8b 45 08             	mov    0x8(%ebp),%eax
  800fd0:	8a 00                	mov    (%eax),%al
  800fd2:	84 c0                	test   %al,%al
  800fd4:	74 0e                	je     800fe4 <strncmp+0x2b>
  800fd6:	8b 45 08             	mov    0x8(%ebp),%eax
  800fd9:	8a 10                	mov    (%eax),%dl
  800fdb:	8b 45 0c             	mov    0xc(%ebp),%eax
  800fde:	8a 00                	mov    (%eax),%al
  800fe0:	38 c2                	cmp    %al,%dl
  800fe2:	74 da                	je     800fbe <strncmp+0x5>
		n--, p++, q++;
	if (n == 0)
  800fe4:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800fe8:	75 07                	jne    800ff1 <strncmp+0x38>
		return 0;
  800fea:	b8 00 00 00 00       	mov    $0x0,%eax
  800fef:	eb 14                	jmp    801005 <strncmp+0x4c>
	else
		return (int) ((unsigned char) *p - (unsigned char) *q);
  800ff1:	8b 45 08             	mov    0x8(%ebp),%eax
  800ff4:	8a 00                	mov    (%eax),%al
  800ff6:	0f b6 d0             	movzbl %al,%edx
  800ff9:	8b 45 0c             	mov    0xc(%ebp),%eax
  800ffc:	8a 00                	mov    (%eax),%al
  800ffe:	0f b6 c0             	movzbl %al,%eax
  801001:	29 c2                	sub    %eax,%edx
  801003:	89 d0                	mov    %edx,%eax
}
  801005:	5d                   	pop    %ebp
  801006:	c3                   	ret    

00801007 <strchr>:

// Return a pointer to the first occurrence of 'c' in 's',
// or a null pointer if the string has no 'c'.
char *
strchr(const char *s, char c)
{
  801007:	55                   	push   %ebp
  801008:	89 e5                	mov    %esp,%ebp
  80100a:	83 ec 04             	sub    $0x4,%esp
  80100d:	8b 45 0c             	mov    0xc(%ebp),%eax
  801010:	88 45 fc             	mov    %al,-0x4(%ebp)
	for (; *s; s++)
  801013:	eb 12                	jmp    801027 <strchr+0x20>
		if (*s == c)
  801015:	8b 45 08             	mov    0x8(%ebp),%eax
  801018:	8a 00                	mov    (%eax),%al
  80101a:	3a 45 fc             	cmp    -0x4(%ebp),%al
  80101d:	75 05                	jne    801024 <strchr+0x1d>
			return (char *) s;
  80101f:	8b 45 08             	mov    0x8(%ebp),%eax
  801022:	eb 11                	jmp    801035 <strchr+0x2e>
// Return a pointer to the first occurrence of 'c' in 's',
// or a null pointer if the string has no 'c'.
char *
strchr(const char *s, char c)
{
	for (; *s; s++)
  801024:	ff 45 08             	incl   0x8(%ebp)
  801027:	8b 45 08             	mov    0x8(%ebp),%eax
  80102a:	8a 00                	mov    (%eax),%al
  80102c:	84 c0                	test   %al,%al
  80102e:	75 e5                	jne    801015 <strchr+0xe>
		if (*s == c)
			return (char *) s;
	return 0;
  801030:	b8 00 00 00 00       	mov    $0x0,%eax
}
  801035:	c9                   	leave  
  801036:	c3                   	ret    

00801037 <strfind>:

// Return a pointer to the first occurrence of 'c' in 's',
// or a pointer to the string-ending null character if the string has no 'c'.
char *
strfind(const char *s, char c)
{
  801037:	55                   	push   %ebp
  801038:	89 e5                	mov    %esp,%ebp
  80103a:	83 ec 04             	sub    $0x4,%esp
  80103d:	8b 45 0c             	mov    0xc(%ebp),%eax
  801040:	88 45 fc             	mov    %al,-0x4(%ebp)
	for (; *s; s++)
  801043:	eb 0d                	jmp    801052 <strfind+0x1b>
		if (*s == c)
  801045:	8b 45 08             	mov    0x8(%ebp),%eax
  801048:	8a 00                	mov    (%eax),%al
  80104a:	3a 45 fc             	cmp    -0x4(%ebp),%al
  80104d:	74 0e                	je     80105d <strfind+0x26>
// Return a pointer to the first occurrence of 'c' in 's',
// or a pointer to the string-ending null character if the string has no 'c'.
char *
strfind(const char *s, char c)
{
	for (; *s; s++)
  80104f:	ff 45 08             	incl   0x8(%ebp)
  801052:	8b 45 08             	mov    0x8(%ebp),%eax
  801055:	8a 00                	mov    (%eax),%al
  801057:	84 c0                	test   %al,%al
  801059:	75 ea                	jne    801045 <strfind+0xe>
  80105b:	eb 01                	jmp    80105e <strfind+0x27>
		if (*s == c)
			break;
  80105d:	90                   	nop
	return (char *) s;
  80105e:	8b 45 08             	mov    0x8(%ebp),%eax
}
  801061:	c9                   	leave  
  801062:	c3                   	ret    

00801063 <memset>:


void *
memset(void *v, int c, uint32 n)
{
  801063:	55                   	push   %ebp
  801064:	89 e5                	mov    %esp,%ebp
  801066:	83 ec 10             	sub    $0x10,%esp
	char *p;
	int m;

	p = v;
  801069:	8b 45 08             	mov    0x8(%ebp),%eax
  80106c:	89 45 fc             	mov    %eax,-0x4(%ebp)
	m = n;
  80106f:	8b 45 10             	mov    0x10(%ebp),%eax
  801072:	89 45 f8             	mov    %eax,-0x8(%ebp)
	while (--m >= 0)
  801075:	eb 0e                	jmp    801085 <memset+0x22>
		*p++ = c;
  801077:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80107a:	8d 50 01             	lea    0x1(%eax),%edx
  80107d:	89 55 fc             	mov    %edx,-0x4(%ebp)
  801080:	8b 55 0c             	mov    0xc(%ebp),%edx
  801083:	88 10                	mov    %dl,(%eax)
	char *p;
	int m;

	p = v;
	m = n;
	while (--m >= 0)
  801085:	ff 4d f8             	decl   -0x8(%ebp)
  801088:	83 7d f8 00          	cmpl   $0x0,-0x8(%ebp)
  80108c:	79 e9                	jns    801077 <memset+0x14>
		*p++ = c;

	return v;
  80108e:	8b 45 08             	mov    0x8(%ebp),%eax
}
  801091:	c9                   	leave  
  801092:	c3                   	ret    

00801093 <memcpy>:

void *
memcpy(void *dst, const void *src, uint32 n)
{
  801093:	55                   	push   %ebp
  801094:	89 e5                	mov    %esp,%ebp
  801096:	83 ec 10             	sub    $0x10,%esp
	const char *s;
	char *d;

	s = src;
  801099:	8b 45 0c             	mov    0xc(%ebp),%eax
  80109c:	89 45 fc             	mov    %eax,-0x4(%ebp)
	d = dst;
  80109f:	8b 45 08             	mov    0x8(%ebp),%eax
  8010a2:	89 45 f8             	mov    %eax,-0x8(%ebp)
	while (n-- > 0)
  8010a5:	eb 16                	jmp    8010bd <memcpy+0x2a>
		*d++ = *s++;
  8010a7:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8010aa:	8d 50 01             	lea    0x1(%eax),%edx
  8010ad:	89 55 f8             	mov    %edx,-0x8(%ebp)
  8010b0:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8010b3:	8d 4a 01             	lea    0x1(%edx),%ecx
  8010b6:	89 4d fc             	mov    %ecx,-0x4(%ebp)
  8010b9:	8a 12                	mov    (%edx),%dl
  8010bb:	88 10                	mov    %dl,(%eax)
	const char *s;
	char *d;

	s = src;
	d = dst;
	while (n-- > 0)
  8010bd:	8b 45 10             	mov    0x10(%ebp),%eax
  8010c0:	8d 50 ff             	lea    -0x1(%eax),%edx
  8010c3:	89 55 10             	mov    %edx,0x10(%ebp)
  8010c6:	85 c0                	test   %eax,%eax
  8010c8:	75 dd                	jne    8010a7 <memcpy+0x14>
		*d++ = *s++;

	return dst;
  8010ca:	8b 45 08             	mov    0x8(%ebp),%eax
}
  8010cd:	c9                   	leave  
  8010ce:	c3                   	ret    

008010cf <memmove>:

void *
memmove(void *dst, const void *src, uint32 n)
{
  8010cf:	55                   	push   %ebp
  8010d0:	89 e5                	mov    %esp,%ebp
  8010d2:	83 ec 10             	sub    $0x10,%esp
	const char *s;
	char *d;

	s = src;
  8010d5:	8b 45 0c             	mov    0xc(%ebp),%eax
  8010d8:	89 45 fc             	mov    %eax,-0x4(%ebp)
	d = dst;
  8010db:	8b 45 08             	mov    0x8(%ebp),%eax
  8010de:	89 45 f8             	mov    %eax,-0x8(%ebp)
	if (s < d && s + n > d) {
  8010e1:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8010e4:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  8010e7:	73 50                	jae    801139 <memmove+0x6a>
  8010e9:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8010ec:	8b 45 10             	mov    0x10(%ebp),%eax
  8010ef:	01 d0                	add    %edx,%eax
  8010f1:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  8010f4:	76 43                	jbe    801139 <memmove+0x6a>
		s += n;
  8010f6:	8b 45 10             	mov    0x10(%ebp),%eax
  8010f9:	01 45 fc             	add    %eax,-0x4(%ebp)
		d += n;
  8010fc:	8b 45 10             	mov    0x10(%ebp),%eax
  8010ff:	01 45 f8             	add    %eax,-0x8(%ebp)
		while (n-- > 0)
  801102:	eb 10                	jmp    801114 <memmove+0x45>
			*--d = *--s;
  801104:	ff 4d f8             	decl   -0x8(%ebp)
  801107:	ff 4d fc             	decl   -0x4(%ebp)
  80110a:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80110d:	8a 10                	mov    (%eax),%dl
  80110f:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801112:	88 10                	mov    %dl,(%eax)
	s = src;
	d = dst;
	if (s < d && s + n > d) {
		s += n;
		d += n;
		while (n-- > 0)
  801114:	8b 45 10             	mov    0x10(%ebp),%eax
  801117:	8d 50 ff             	lea    -0x1(%eax),%edx
  80111a:	89 55 10             	mov    %edx,0x10(%ebp)
  80111d:	85 c0                	test   %eax,%eax
  80111f:	75 e3                	jne    801104 <memmove+0x35>
	const char *s;
	char *d;

	s = src;
	d = dst;
	if (s < d && s + n > d) {
  801121:	eb 23                	jmp    801146 <memmove+0x77>
		d += n;
		while (n-- > 0)
			*--d = *--s;
	} else
		while (n-- > 0)
			*d++ = *s++;
  801123:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801126:	8d 50 01             	lea    0x1(%eax),%edx
  801129:	89 55 f8             	mov    %edx,-0x8(%ebp)
  80112c:	8b 55 fc             	mov    -0x4(%ebp),%edx
  80112f:	8d 4a 01             	lea    0x1(%edx),%ecx
  801132:	89 4d fc             	mov    %ecx,-0x4(%ebp)
  801135:	8a 12                	mov    (%edx),%dl
  801137:	88 10                	mov    %dl,(%eax)
		s += n;
		d += n;
		while (n-- > 0)
			*--d = *--s;
	} else
		while (n-- > 0)
  801139:	8b 45 10             	mov    0x10(%ebp),%eax
  80113c:	8d 50 ff             	lea    -0x1(%eax),%edx
  80113f:	89 55 10             	mov    %edx,0x10(%ebp)
  801142:	85 c0                	test   %eax,%eax
  801144:	75 dd                	jne    801123 <memmove+0x54>
			*d++ = *s++;

	return dst;
  801146:	8b 45 08             	mov    0x8(%ebp),%eax
}
  801149:	c9                   	leave  
  80114a:	c3                   	ret    

0080114b <memcmp>:

int
memcmp(const void *v1, const void *v2, uint32 n)
{
  80114b:	55                   	push   %ebp
  80114c:	89 e5                	mov    %esp,%ebp
  80114e:	83 ec 10             	sub    $0x10,%esp
	const uint8 *s1 = (const uint8 *) v1;
  801151:	8b 45 08             	mov    0x8(%ebp),%eax
  801154:	89 45 fc             	mov    %eax,-0x4(%ebp)
	const uint8 *s2 = (const uint8 *) v2;
  801157:	8b 45 0c             	mov    0xc(%ebp),%eax
  80115a:	89 45 f8             	mov    %eax,-0x8(%ebp)

	while (n-- > 0) {
  80115d:	eb 2a                	jmp    801189 <memcmp+0x3e>
		if (*s1 != *s2)
  80115f:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801162:	8a 10                	mov    (%eax),%dl
  801164:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801167:	8a 00                	mov    (%eax),%al
  801169:	38 c2                	cmp    %al,%dl
  80116b:	74 16                	je     801183 <memcmp+0x38>
			return (int) *s1 - (int) *s2;
  80116d:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801170:	8a 00                	mov    (%eax),%al
  801172:	0f b6 d0             	movzbl %al,%edx
  801175:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801178:	8a 00                	mov    (%eax),%al
  80117a:	0f b6 c0             	movzbl %al,%eax
  80117d:	29 c2                	sub    %eax,%edx
  80117f:	89 d0                	mov    %edx,%eax
  801181:	eb 18                	jmp    80119b <memcmp+0x50>
		s1++, s2++;
  801183:	ff 45 fc             	incl   -0x4(%ebp)
  801186:	ff 45 f8             	incl   -0x8(%ebp)
memcmp(const void *v1, const void *v2, uint32 n)
{
	const uint8 *s1 = (const uint8 *) v1;
	const uint8 *s2 = (const uint8 *) v2;

	while (n-- > 0) {
  801189:	8b 45 10             	mov    0x10(%ebp),%eax
  80118c:	8d 50 ff             	lea    -0x1(%eax),%edx
  80118f:	89 55 10             	mov    %edx,0x10(%ebp)
  801192:	85 c0                	test   %eax,%eax
  801194:	75 c9                	jne    80115f <memcmp+0x14>
		if (*s1 != *s2)
			return (int) *s1 - (int) *s2;
		s1++, s2++;
	}

	return 0;
  801196:	b8 00 00 00 00       	mov    $0x0,%eax
}
  80119b:	c9                   	leave  
  80119c:	c3                   	ret    

0080119d <memfind>:

void *
memfind(const void *s, int c, uint32 n)
{
  80119d:	55                   	push   %ebp
  80119e:	89 e5                	mov    %esp,%ebp
  8011a0:	83 ec 10             	sub    $0x10,%esp
	const void *ends = (const char *) s + n;
  8011a3:	8b 55 08             	mov    0x8(%ebp),%edx
  8011a6:	8b 45 10             	mov    0x10(%ebp),%eax
  8011a9:	01 d0                	add    %edx,%eax
  8011ab:	89 45 fc             	mov    %eax,-0x4(%ebp)
	for (; s < ends; s++)
  8011ae:	eb 15                	jmp    8011c5 <memfind+0x28>
		if (*(const unsigned char *) s == (unsigned char) c)
  8011b0:	8b 45 08             	mov    0x8(%ebp),%eax
  8011b3:	8a 00                	mov    (%eax),%al
  8011b5:	0f b6 d0             	movzbl %al,%edx
  8011b8:	8b 45 0c             	mov    0xc(%ebp),%eax
  8011bb:	0f b6 c0             	movzbl %al,%eax
  8011be:	39 c2                	cmp    %eax,%edx
  8011c0:	74 0d                	je     8011cf <memfind+0x32>

void *
memfind(const void *s, int c, uint32 n)
{
	const void *ends = (const char *) s + n;
	for (; s < ends; s++)
  8011c2:	ff 45 08             	incl   0x8(%ebp)
  8011c5:	8b 45 08             	mov    0x8(%ebp),%eax
  8011c8:	3b 45 fc             	cmp    -0x4(%ebp),%eax
  8011cb:	72 e3                	jb     8011b0 <memfind+0x13>
  8011cd:	eb 01                	jmp    8011d0 <memfind+0x33>
		if (*(const unsigned char *) s == (unsigned char) c)
			break;
  8011cf:	90                   	nop
	return (void *) s;
  8011d0:	8b 45 08             	mov    0x8(%ebp),%eax
}
  8011d3:	c9                   	leave  
  8011d4:	c3                   	ret    

008011d5 <strtol>:

long
strtol(const char *s, char **endptr, int base)
{
  8011d5:	55                   	push   %ebp
  8011d6:	89 e5                	mov    %esp,%ebp
  8011d8:	83 ec 10             	sub    $0x10,%esp
	int neg = 0;
  8011db:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	long val = 0;
  8011e2:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)

	// gobble initial whitespace
	while (*s == ' ' || *s == '\t')
  8011e9:	eb 03                	jmp    8011ee <strtol+0x19>
		s++;
  8011eb:	ff 45 08             	incl   0x8(%ebp)
{
	int neg = 0;
	long val = 0;

	// gobble initial whitespace
	while (*s == ' ' || *s == '\t')
  8011ee:	8b 45 08             	mov    0x8(%ebp),%eax
  8011f1:	8a 00                	mov    (%eax),%al
  8011f3:	3c 20                	cmp    $0x20,%al
  8011f5:	74 f4                	je     8011eb <strtol+0x16>
  8011f7:	8b 45 08             	mov    0x8(%ebp),%eax
  8011fa:	8a 00                	mov    (%eax),%al
  8011fc:	3c 09                	cmp    $0x9,%al
  8011fe:	74 eb                	je     8011eb <strtol+0x16>
		s++;

	// plus/minus sign
	if (*s == '+')
  801200:	8b 45 08             	mov    0x8(%ebp),%eax
  801203:	8a 00                	mov    (%eax),%al
  801205:	3c 2b                	cmp    $0x2b,%al
  801207:	75 05                	jne    80120e <strtol+0x39>
		s++;
  801209:	ff 45 08             	incl   0x8(%ebp)
  80120c:	eb 13                	jmp    801221 <strtol+0x4c>
	else if (*s == '-')
  80120e:	8b 45 08             	mov    0x8(%ebp),%eax
  801211:	8a 00                	mov    (%eax),%al
  801213:	3c 2d                	cmp    $0x2d,%al
  801215:	75 0a                	jne    801221 <strtol+0x4c>
		s++, neg = 1;
  801217:	ff 45 08             	incl   0x8(%ebp)
  80121a:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)

	// hex or octal base prefix
	if ((base == 0 || base == 16) && (s[0] == '0' && s[1] == 'x'))
  801221:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  801225:	74 06                	je     80122d <strtol+0x58>
  801227:	83 7d 10 10          	cmpl   $0x10,0x10(%ebp)
  80122b:	75 20                	jne    80124d <strtol+0x78>
  80122d:	8b 45 08             	mov    0x8(%ebp),%eax
  801230:	8a 00                	mov    (%eax),%al
  801232:	3c 30                	cmp    $0x30,%al
  801234:	75 17                	jne    80124d <strtol+0x78>
  801236:	8b 45 08             	mov    0x8(%ebp),%eax
  801239:	40                   	inc    %eax
  80123a:	8a 00                	mov    (%eax),%al
  80123c:	3c 78                	cmp    $0x78,%al
  80123e:	75 0d                	jne    80124d <strtol+0x78>
		s += 2, base = 16;
  801240:	83 45 08 02          	addl   $0x2,0x8(%ebp)
  801244:	c7 45 10 10 00 00 00 	movl   $0x10,0x10(%ebp)
  80124b:	eb 28                	jmp    801275 <strtol+0xa0>
	else if (base == 0 && s[0] == '0')
  80124d:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  801251:	75 15                	jne    801268 <strtol+0x93>
  801253:	8b 45 08             	mov    0x8(%ebp),%eax
  801256:	8a 00                	mov    (%eax),%al
  801258:	3c 30                	cmp    $0x30,%al
  80125a:	75 0c                	jne    801268 <strtol+0x93>
		s++, base = 8;
  80125c:	ff 45 08             	incl   0x8(%ebp)
  80125f:	c7 45 10 08 00 00 00 	movl   $0x8,0x10(%ebp)
  801266:	eb 0d                	jmp    801275 <strtol+0xa0>
	else if (base == 0)
  801268:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  80126c:	75 07                	jne    801275 <strtol+0xa0>
		base = 10;
  80126e:	c7 45 10 0a 00 00 00 	movl   $0xa,0x10(%ebp)

	// digits
	while (1) {
		int dig;

		if (*s >= '0' && *s <= '9')
  801275:	8b 45 08             	mov    0x8(%ebp),%eax
  801278:	8a 00                	mov    (%eax),%al
  80127a:	3c 2f                	cmp    $0x2f,%al
  80127c:	7e 19                	jle    801297 <strtol+0xc2>
  80127e:	8b 45 08             	mov    0x8(%ebp),%eax
  801281:	8a 00                	mov    (%eax),%al
  801283:	3c 39                	cmp    $0x39,%al
  801285:	7f 10                	jg     801297 <strtol+0xc2>
			dig = *s - '0';
  801287:	8b 45 08             	mov    0x8(%ebp),%eax
  80128a:	8a 00                	mov    (%eax),%al
  80128c:	0f be c0             	movsbl %al,%eax
  80128f:	83 e8 30             	sub    $0x30,%eax
  801292:	89 45 f4             	mov    %eax,-0xc(%ebp)
  801295:	eb 42                	jmp    8012d9 <strtol+0x104>
		else if (*s >= 'a' && *s <= 'z')
  801297:	8b 45 08             	mov    0x8(%ebp),%eax
  80129a:	8a 00                	mov    (%eax),%al
  80129c:	3c 60                	cmp    $0x60,%al
  80129e:	7e 19                	jle    8012b9 <strtol+0xe4>
  8012a0:	8b 45 08             	mov    0x8(%ebp),%eax
  8012a3:	8a 00                	mov    (%eax),%al
  8012a5:	3c 7a                	cmp    $0x7a,%al
  8012a7:	7f 10                	jg     8012b9 <strtol+0xe4>
			dig = *s - 'a' + 10;
  8012a9:	8b 45 08             	mov    0x8(%ebp),%eax
  8012ac:	8a 00                	mov    (%eax),%al
  8012ae:	0f be c0             	movsbl %al,%eax
  8012b1:	83 e8 57             	sub    $0x57,%eax
  8012b4:	89 45 f4             	mov    %eax,-0xc(%ebp)
  8012b7:	eb 20                	jmp    8012d9 <strtol+0x104>
		else if (*s >= 'A' && *s <= 'Z')
  8012b9:	8b 45 08             	mov    0x8(%ebp),%eax
  8012bc:	8a 00                	mov    (%eax),%al
  8012be:	3c 40                	cmp    $0x40,%al
  8012c0:	7e 39                	jle    8012fb <strtol+0x126>
  8012c2:	8b 45 08             	mov    0x8(%ebp),%eax
  8012c5:	8a 00                	mov    (%eax),%al
  8012c7:	3c 5a                	cmp    $0x5a,%al
  8012c9:	7f 30                	jg     8012fb <strtol+0x126>
			dig = *s - 'A' + 10;
  8012cb:	8b 45 08             	mov    0x8(%ebp),%eax
  8012ce:	8a 00                	mov    (%eax),%al
  8012d0:	0f be c0             	movsbl %al,%eax
  8012d3:	83 e8 37             	sub    $0x37,%eax
  8012d6:	89 45 f4             	mov    %eax,-0xc(%ebp)
		else
			break;
		if (dig >= base)
  8012d9:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8012dc:	3b 45 10             	cmp    0x10(%ebp),%eax
  8012df:	7d 19                	jge    8012fa <strtol+0x125>
			break;
		s++, val = (val * base) + dig;
  8012e1:	ff 45 08             	incl   0x8(%ebp)
  8012e4:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8012e7:	0f af 45 10          	imul   0x10(%ebp),%eax
  8012eb:	89 c2                	mov    %eax,%edx
  8012ed:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8012f0:	01 d0                	add    %edx,%eax
  8012f2:	89 45 f8             	mov    %eax,-0x8(%ebp)
		// we don't properly detect overflow!
	}
  8012f5:	e9 7b ff ff ff       	jmp    801275 <strtol+0xa0>
		else if (*s >= 'A' && *s <= 'Z')
			dig = *s - 'A' + 10;
		else
			break;
		if (dig >= base)
			break;
  8012fa:	90                   	nop
		s++, val = (val * base) + dig;
		// we don't properly detect overflow!
	}

	if (endptr)
  8012fb:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  8012ff:	74 08                	je     801309 <strtol+0x134>
		*endptr = (char *) s;
  801301:	8b 45 0c             	mov    0xc(%ebp),%eax
  801304:	8b 55 08             	mov    0x8(%ebp),%edx
  801307:	89 10                	mov    %edx,(%eax)
	return (neg ? -val : val);
  801309:	83 7d fc 00          	cmpl   $0x0,-0x4(%ebp)
  80130d:	74 07                	je     801316 <strtol+0x141>
  80130f:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801312:	f7 d8                	neg    %eax
  801314:	eb 03                	jmp    801319 <strtol+0x144>
  801316:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  801319:	c9                   	leave  
  80131a:	c3                   	ret    

0080131b <ltostr>:

void
ltostr(long value, char *str)
{
  80131b:	55                   	push   %ebp
  80131c:	89 e5                	mov    %esp,%ebp
  80131e:	83 ec 20             	sub    $0x20,%esp
	int neg = 0;
  801321:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	int s = 0 ;
  801328:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)

	// plus/minus sign
	if (value < 0)
  80132f:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  801333:	79 13                	jns    801348 <ltostr+0x2d>
	{
		neg = 1;
  801335:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)
		str[0] = '-';
  80133c:	8b 45 0c             	mov    0xc(%ebp),%eax
  80133f:	c6 00 2d             	movb   $0x2d,(%eax)
		value = value * -1 ;
  801342:	f7 5d 08             	negl   0x8(%ebp)
		s++ ;
  801345:	ff 45 f8             	incl   -0x8(%ebp)
	}
	do
	{
		int mod = value % 10 ;
  801348:	8b 45 08             	mov    0x8(%ebp),%eax
  80134b:	b9 0a 00 00 00       	mov    $0xa,%ecx
  801350:	99                   	cltd   
  801351:	f7 f9                	idiv   %ecx
  801353:	89 55 ec             	mov    %edx,-0x14(%ebp)
		str[s++] = mod + '0' ;
  801356:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801359:	8d 50 01             	lea    0x1(%eax),%edx
  80135c:	89 55 f8             	mov    %edx,-0x8(%ebp)
  80135f:	89 c2                	mov    %eax,%edx
  801361:	8b 45 0c             	mov    0xc(%ebp),%eax
  801364:	01 d0                	add    %edx,%eax
  801366:	8b 55 ec             	mov    -0x14(%ebp),%edx
  801369:	83 c2 30             	add    $0x30,%edx
  80136c:	88 10                	mov    %dl,(%eax)
		value = value / 10 ;
  80136e:	8b 4d 08             	mov    0x8(%ebp),%ecx
  801371:	b8 67 66 66 66       	mov    $0x66666667,%eax
  801376:	f7 e9                	imul   %ecx
  801378:	c1 fa 02             	sar    $0x2,%edx
  80137b:	89 c8                	mov    %ecx,%eax
  80137d:	c1 f8 1f             	sar    $0x1f,%eax
  801380:	29 c2                	sub    %eax,%edx
  801382:	89 d0                	mov    %edx,%eax
  801384:	89 45 08             	mov    %eax,0x8(%ebp)
	/*2023 FIX el7 :)*/
	//} while (value % 10 != 0);
	} while (value != 0);
  801387:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  80138b:	75 bb                	jne    801348 <ltostr+0x2d>

	//reverse the string
	int start = 0 ;
  80138d:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	int end = s-1 ;
  801394:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801397:	48                   	dec    %eax
  801398:	89 45 f0             	mov    %eax,-0x10(%ebp)
	if (neg)
  80139b:	83 7d fc 00          	cmpl   $0x0,-0x4(%ebp)
  80139f:	74 3d                	je     8013de <ltostr+0xc3>
		start = 1 ;
  8013a1:	c7 45 f4 01 00 00 00 	movl   $0x1,-0xc(%ebp)
	while(start<end)
  8013a8:	eb 34                	jmp    8013de <ltostr+0xc3>
	{
		char tmp = str[start] ;
  8013aa:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8013ad:	8b 45 0c             	mov    0xc(%ebp),%eax
  8013b0:	01 d0                	add    %edx,%eax
  8013b2:	8a 00                	mov    (%eax),%al
  8013b4:	88 45 eb             	mov    %al,-0x15(%ebp)
		str[start] = str[end] ;
  8013b7:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8013ba:	8b 45 0c             	mov    0xc(%ebp),%eax
  8013bd:	01 c2                	add    %eax,%edx
  8013bf:	8b 4d f0             	mov    -0x10(%ebp),%ecx
  8013c2:	8b 45 0c             	mov    0xc(%ebp),%eax
  8013c5:	01 c8                	add    %ecx,%eax
  8013c7:	8a 00                	mov    (%eax),%al
  8013c9:	88 02                	mov    %al,(%edx)
		str[end] = tmp;
  8013cb:	8b 55 f0             	mov    -0x10(%ebp),%edx
  8013ce:	8b 45 0c             	mov    0xc(%ebp),%eax
  8013d1:	01 c2                	add    %eax,%edx
  8013d3:	8a 45 eb             	mov    -0x15(%ebp),%al
  8013d6:	88 02                	mov    %al,(%edx)
		start++ ;
  8013d8:	ff 45 f4             	incl   -0xc(%ebp)
		end-- ;
  8013db:	ff 4d f0             	decl   -0x10(%ebp)
	//reverse the string
	int start = 0 ;
	int end = s-1 ;
	if (neg)
		start = 1 ;
	while(start<end)
  8013de:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8013e1:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  8013e4:	7c c4                	jl     8013aa <ltostr+0x8f>
		str[end] = tmp;
		start++ ;
		end-- ;
	}

	str[s] = 0 ;
  8013e6:	8b 55 f8             	mov    -0x8(%ebp),%edx
  8013e9:	8b 45 0c             	mov    0xc(%ebp),%eax
  8013ec:	01 d0                	add    %edx,%eax
  8013ee:	c6 00 00             	movb   $0x0,(%eax)
	// we don't properly detect overflow!

}
  8013f1:	90                   	nop
  8013f2:	c9                   	leave  
  8013f3:	c3                   	ret    

008013f4 <strcconcat>:

void
strcconcat(const char *str1, const char *str2, char *final)
{
  8013f4:	55                   	push   %ebp
  8013f5:	89 e5                	mov    %esp,%ebp
  8013f7:	83 ec 10             	sub    $0x10,%esp
	int len1 = strlen(str1);
  8013fa:	ff 75 08             	pushl  0x8(%ebp)
  8013fd:	e8 73 fa ff ff       	call   800e75 <strlen>
  801402:	83 c4 04             	add    $0x4,%esp
  801405:	89 45 f4             	mov    %eax,-0xc(%ebp)
	int len2 = strlen(str2);
  801408:	ff 75 0c             	pushl  0xc(%ebp)
  80140b:	e8 65 fa ff ff       	call   800e75 <strlen>
  801410:	83 c4 04             	add    $0x4,%esp
  801413:	89 45 f0             	mov    %eax,-0x10(%ebp)
	int s = 0 ;
  801416:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	for (s=0 ; s < len1 ; s++)
  80141d:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  801424:	eb 17                	jmp    80143d <strcconcat+0x49>
		final[s] = str1[s] ;
  801426:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801429:	8b 45 10             	mov    0x10(%ebp),%eax
  80142c:	01 c2                	add    %eax,%edx
  80142e:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  801431:	8b 45 08             	mov    0x8(%ebp),%eax
  801434:	01 c8                	add    %ecx,%eax
  801436:	8a 00                	mov    (%eax),%al
  801438:	88 02                	mov    %al,(%edx)
strcconcat(const char *str1, const char *str2, char *final)
{
	int len1 = strlen(str1);
	int len2 = strlen(str2);
	int s = 0 ;
	for (s=0 ; s < len1 ; s++)
  80143a:	ff 45 fc             	incl   -0x4(%ebp)
  80143d:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801440:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  801443:	7c e1                	jl     801426 <strcconcat+0x32>
		final[s] = str1[s] ;

	int i = 0 ;
  801445:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
	for (i=0 ; i < len2 ; i++)
  80144c:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
  801453:	eb 1f                	jmp    801474 <strcconcat+0x80>
		final[s++] = str2[i] ;
  801455:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801458:	8d 50 01             	lea    0x1(%eax),%edx
  80145b:	89 55 fc             	mov    %edx,-0x4(%ebp)
  80145e:	89 c2                	mov    %eax,%edx
  801460:	8b 45 10             	mov    0x10(%ebp),%eax
  801463:	01 c2                	add    %eax,%edx
  801465:	8b 4d f8             	mov    -0x8(%ebp),%ecx
  801468:	8b 45 0c             	mov    0xc(%ebp),%eax
  80146b:	01 c8                	add    %ecx,%eax
  80146d:	8a 00                	mov    (%eax),%al
  80146f:	88 02                	mov    %al,(%edx)
	int s = 0 ;
	for (s=0 ; s < len1 ; s++)
		final[s] = str1[s] ;

	int i = 0 ;
	for (i=0 ; i < len2 ; i++)
  801471:	ff 45 f8             	incl   -0x8(%ebp)
  801474:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801477:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  80147a:	7c d9                	jl     801455 <strcconcat+0x61>
		final[s++] = str2[i] ;

	final[s] = 0;
  80147c:	8b 55 fc             	mov    -0x4(%ebp),%edx
  80147f:	8b 45 10             	mov    0x10(%ebp),%eax
  801482:	01 d0                	add    %edx,%eax
  801484:	c6 00 00             	movb   $0x0,(%eax)
}
  801487:	90                   	nop
  801488:	c9                   	leave  
  801489:	c3                   	ret    

0080148a <strsplit>:
int strsplit(char *string, char *SPLIT_CHARS, char **argv, int * argc)
{
  80148a:	55                   	push   %ebp
  80148b:	89 e5                	mov    %esp,%ebp
	// Parse the command string into splitchars-separated arguments
	*argc = 0;
  80148d:	8b 45 14             	mov    0x14(%ebp),%eax
  801490:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	(argv)[*argc] = 0;
  801496:	8b 45 14             	mov    0x14(%ebp),%eax
  801499:	8b 00                	mov    (%eax),%eax
  80149b:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  8014a2:	8b 45 10             	mov    0x10(%ebp),%eax
  8014a5:	01 d0                	add    %edx,%eax
  8014a7:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	while (1)
	{
		// trim splitchars
		while (*string && strchr(SPLIT_CHARS, *string))
  8014ad:	eb 0c                	jmp    8014bb <strsplit+0x31>
			*string++ = 0;
  8014af:	8b 45 08             	mov    0x8(%ebp),%eax
  8014b2:	8d 50 01             	lea    0x1(%eax),%edx
  8014b5:	89 55 08             	mov    %edx,0x8(%ebp)
  8014b8:	c6 00 00             	movb   $0x0,(%eax)
	*argc = 0;
	(argv)[*argc] = 0;
	while (1)
	{
		// trim splitchars
		while (*string && strchr(SPLIT_CHARS, *string))
  8014bb:	8b 45 08             	mov    0x8(%ebp),%eax
  8014be:	8a 00                	mov    (%eax),%al
  8014c0:	84 c0                	test   %al,%al
  8014c2:	74 18                	je     8014dc <strsplit+0x52>
  8014c4:	8b 45 08             	mov    0x8(%ebp),%eax
  8014c7:	8a 00                	mov    (%eax),%al
  8014c9:	0f be c0             	movsbl %al,%eax
  8014cc:	50                   	push   %eax
  8014cd:	ff 75 0c             	pushl  0xc(%ebp)
  8014d0:	e8 32 fb ff ff       	call   801007 <strchr>
  8014d5:	83 c4 08             	add    $0x8,%esp
  8014d8:	85 c0                	test   %eax,%eax
  8014da:	75 d3                	jne    8014af <strsplit+0x25>
			*string++ = 0;

		//if the command string is finished, then break the loop
		if (*string == 0)
  8014dc:	8b 45 08             	mov    0x8(%ebp),%eax
  8014df:	8a 00                	mov    (%eax),%al
  8014e1:	84 c0                	test   %al,%al
  8014e3:	74 5a                	je     80153f <strsplit+0xb5>
			break;

		//check current number of arguments
		if (*argc == MAX_ARGUMENTS-1)
  8014e5:	8b 45 14             	mov    0x14(%ebp),%eax
  8014e8:	8b 00                	mov    (%eax),%eax
  8014ea:	83 f8 0f             	cmp    $0xf,%eax
  8014ed:	75 07                	jne    8014f6 <strsplit+0x6c>
		{
			return 0;
  8014ef:	b8 00 00 00 00       	mov    $0x0,%eax
  8014f4:	eb 66                	jmp    80155c <strsplit+0xd2>
		}

		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
  8014f6:	8b 45 14             	mov    0x14(%ebp),%eax
  8014f9:	8b 00                	mov    (%eax),%eax
  8014fb:	8d 48 01             	lea    0x1(%eax),%ecx
  8014fe:	8b 55 14             	mov    0x14(%ebp),%edx
  801501:	89 0a                	mov    %ecx,(%edx)
  801503:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  80150a:	8b 45 10             	mov    0x10(%ebp),%eax
  80150d:	01 c2                	add    %eax,%edx
  80150f:	8b 45 08             	mov    0x8(%ebp),%eax
  801512:	89 02                	mov    %eax,(%edx)
		while (*string && !strchr(SPLIT_CHARS, *string))
  801514:	eb 03                	jmp    801519 <strsplit+0x8f>
			string++;
  801516:	ff 45 08             	incl   0x8(%ebp)
			return 0;
		}

		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
		while (*string && !strchr(SPLIT_CHARS, *string))
  801519:	8b 45 08             	mov    0x8(%ebp),%eax
  80151c:	8a 00                	mov    (%eax),%al
  80151e:	84 c0                	test   %al,%al
  801520:	74 8b                	je     8014ad <strsplit+0x23>
  801522:	8b 45 08             	mov    0x8(%ebp),%eax
  801525:	8a 00                	mov    (%eax),%al
  801527:	0f be c0             	movsbl %al,%eax
  80152a:	50                   	push   %eax
  80152b:	ff 75 0c             	pushl  0xc(%ebp)
  80152e:	e8 d4 fa ff ff       	call   801007 <strchr>
  801533:	83 c4 08             	add    $0x8,%esp
  801536:	85 c0                	test   %eax,%eax
  801538:	74 dc                	je     801516 <strsplit+0x8c>
			string++;
	}
  80153a:	e9 6e ff ff ff       	jmp    8014ad <strsplit+0x23>
		while (*string && strchr(SPLIT_CHARS, *string))
			*string++ = 0;

		//if the command string is finished, then break the loop
		if (*string == 0)
			break;
  80153f:	90                   	nop
		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
		while (*string && !strchr(SPLIT_CHARS, *string))
			string++;
	}
	(argv)[*argc] = 0;
  801540:	8b 45 14             	mov    0x14(%ebp),%eax
  801543:	8b 00                	mov    (%eax),%eax
  801545:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  80154c:	8b 45 10             	mov    0x10(%ebp),%eax
  80154f:	01 d0                	add    %edx,%eax
  801551:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	return 1 ;
  801557:	b8 01 00 00 00       	mov    $0x1,%eax
}
  80155c:	c9                   	leave  
  80155d:	c3                   	ret    

0080155e <str2lower>:


char* str2lower(char *dst, const char *src)
{
  80155e:	55                   	push   %ebp
  80155f:	89 e5                	mov    %esp,%ebp
  801561:	83 ec 08             	sub    $0x8,%esp
	//[PROJECT]
	panic("str2lower is not implemented yet!");
  801564:	83 ec 04             	sub    $0x4,%esp
  801567:	68 5c 26 80 00       	push   $0x80265c
  80156c:	68 3f 01 00 00       	push   $0x13f
  801571:	68 7e 26 80 00       	push   $0x80267e
  801576:	e8 a1 ed ff ff       	call   80031c <_panic>

0080157b <syscall>:
#include <inc/syscall.h>
#include <inc/lib.h>

static inline uint32
syscall(int num, uint32 a1, uint32 a2, uint32 a3, uint32 a4, uint32 a5)
{
  80157b:	55                   	push   %ebp
  80157c:	89 e5                	mov    %esp,%ebp
  80157e:	57                   	push   %edi
  80157f:	56                   	push   %esi
  801580:	53                   	push   %ebx
  801581:	83 ec 10             	sub    $0x10,%esp
	//
	// The last clause tells the assembler that this can
	// potentially change the condition codes and arbitrary
	// memory locations.

	asm volatile("int %1\n"
  801584:	8b 45 08             	mov    0x8(%ebp),%eax
  801587:	8b 55 0c             	mov    0xc(%ebp),%edx
  80158a:	8b 4d 10             	mov    0x10(%ebp),%ecx
  80158d:	8b 5d 14             	mov    0x14(%ebp),%ebx
  801590:	8b 7d 18             	mov    0x18(%ebp),%edi
  801593:	8b 75 1c             	mov    0x1c(%ebp),%esi
  801596:	cd 30                	int    $0x30
  801598:	89 45 f0             	mov    %eax,-0x10(%ebp)
		  "b" (a3),
		  "D" (a4),
		  "S" (a5)
		: "cc", "memory");

	return ret;
  80159b:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  80159e:	83 c4 10             	add    $0x10,%esp
  8015a1:	5b                   	pop    %ebx
  8015a2:	5e                   	pop    %esi
  8015a3:	5f                   	pop    %edi
  8015a4:	5d                   	pop    %ebp
  8015a5:	c3                   	ret    

008015a6 <sys_cputs>:

void
sys_cputs(const char *s, uint32 len, uint8 printProgName)
{
  8015a6:	55                   	push   %ebp
  8015a7:	89 e5                	mov    %esp,%ebp
  8015a9:	83 ec 04             	sub    $0x4,%esp
  8015ac:	8b 45 10             	mov    0x10(%ebp),%eax
  8015af:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputs, (uint32) s, len, (uint32)printProgName, 0, 0);
  8015b2:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  8015b6:	8b 45 08             	mov    0x8(%ebp),%eax
  8015b9:	6a 00                	push   $0x0
  8015bb:	6a 00                	push   $0x0
  8015bd:	52                   	push   %edx
  8015be:	ff 75 0c             	pushl  0xc(%ebp)
  8015c1:	50                   	push   %eax
  8015c2:	6a 00                	push   $0x0
  8015c4:	e8 b2 ff ff ff       	call   80157b <syscall>
  8015c9:	83 c4 18             	add    $0x18,%esp
}
  8015cc:	90                   	nop
  8015cd:	c9                   	leave  
  8015ce:	c3                   	ret    

008015cf <sys_cgetc>:

int
sys_cgetc(void)
{
  8015cf:	55                   	push   %ebp
  8015d0:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_cgetc, 0, 0, 0, 0, 0);
  8015d2:	6a 00                	push   $0x0
  8015d4:	6a 00                	push   $0x0
  8015d6:	6a 00                	push   $0x0
  8015d8:	6a 00                	push   $0x0
  8015da:	6a 00                	push   $0x0
  8015dc:	6a 02                	push   $0x2
  8015de:	e8 98 ff ff ff       	call   80157b <syscall>
  8015e3:	83 c4 18             	add    $0x18,%esp
}
  8015e6:	c9                   	leave  
  8015e7:	c3                   	ret    

008015e8 <sys_lock_cons>:

void sys_lock_cons(void)
{
  8015e8:	55                   	push   %ebp
  8015e9:	89 e5                	mov    %esp,%ebp
	syscall(SYS_lock_cons, 0, 0, 0, 0, 0);
  8015eb:	6a 00                	push   $0x0
  8015ed:	6a 00                	push   $0x0
  8015ef:	6a 00                	push   $0x0
  8015f1:	6a 00                	push   $0x0
  8015f3:	6a 00                	push   $0x0
  8015f5:	6a 03                	push   $0x3
  8015f7:	e8 7f ff ff ff       	call   80157b <syscall>
  8015fc:	83 c4 18             	add    $0x18,%esp
}
  8015ff:	90                   	nop
  801600:	c9                   	leave  
  801601:	c3                   	ret    

00801602 <sys_unlock_cons>:
void sys_unlock_cons(void)
{
  801602:	55                   	push   %ebp
  801603:	89 e5                	mov    %esp,%ebp
	syscall(SYS_unlock_cons, 0, 0, 0, 0, 0);
  801605:	6a 00                	push   $0x0
  801607:	6a 00                	push   $0x0
  801609:	6a 00                	push   $0x0
  80160b:	6a 00                	push   $0x0
  80160d:	6a 00                	push   $0x0
  80160f:	6a 04                	push   $0x4
  801611:	e8 65 ff ff ff       	call   80157b <syscall>
  801616:	83 c4 18             	add    $0x18,%esp
}
  801619:	90                   	nop
  80161a:	c9                   	leave  
  80161b:	c3                   	ret    

0080161c <__sys_allocate_page>:

int __sys_allocate_page(void *va, int perm)
{
  80161c:	55                   	push   %ebp
  80161d:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_allocate_page, (uint32) va, perm, 0 , 0, 0);
  80161f:	8b 55 0c             	mov    0xc(%ebp),%edx
  801622:	8b 45 08             	mov    0x8(%ebp),%eax
  801625:	6a 00                	push   $0x0
  801627:	6a 00                	push   $0x0
  801629:	6a 00                	push   $0x0
  80162b:	52                   	push   %edx
  80162c:	50                   	push   %eax
  80162d:	6a 08                	push   $0x8
  80162f:	e8 47 ff ff ff       	call   80157b <syscall>
  801634:	83 c4 18             	add    $0x18,%esp
}
  801637:	c9                   	leave  
  801638:	c3                   	ret    

00801639 <__sys_map_frame>:

int __sys_map_frame(int32 srcenv, void *srcva, int32 dstenv, void *dstva, int perm)
{
  801639:	55                   	push   %ebp
  80163a:	89 e5                	mov    %esp,%ebp
  80163c:	56                   	push   %esi
  80163d:	53                   	push   %ebx
	return syscall(SYS_map_frame, srcenv, (uint32) srcva, dstenv, (uint32) dstva, perm);
  80163e:	8b 75 18             	mov    0x18(%ebp),%esi
  801641:	8b 5d 14             	mov    0x14(%ebp),%ebx
  801644:	8b 4d 10             	mov    0x10(%ebp),%ecx
  801647:	8b 55 0c             	mov    0xc(%ebp),%edx
  80164a:	8b 45 08             	mov    0x8(%ebp),%eax
  80164d:	56                   	push   %esi
  80164e:	53                   	push   %ebx
  80164f:	51                   	push   %ecx
  801650:	52                   	push   %edx
  801651:	50                   	push   %eax
  801652:	6a 09                	push   $0x9
  801654:	e8 22 ff ff ff       	call   80157b <syscall>
  801659:	83 c4 18             	add    $0x18,%esp
}
  80165c:	8d 65 f8             	lea    -0x8(%ebp),%esp
  80165f:	5b                   	pop    %ebx
  801660:	5e                   	pop    %esi
  801661:	5d                   	pop    %ebp
  801662:	c3                   	ret    

00801663 <__sys_unmap_frame>:

int __sys_unmap_frame(int32 envid, void *va)
{
  801663:	55                   	push   %ebp
  801664:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_unmap_frame, envid, (uint32) va, 0, 0, 0);
  801666:	8b 55 0c             	mov    0xc(%ebp),%edx
  801669:	8b 45 08             	mov    0x8(%ebp),%eax
  80166c:	6a 00                	push   $0x0
  80166e:	6a 00                	push   $0x0
  801670:	6a 00                	push   $0x0
  801672:	52                   	push   %edx
  801673:	50                   	push   %eax
  801674:	6a 0a                	push   $0xa
  801676:	e8 00 ff ff ff       	call   80157b <syscall>
  80167b:	83 c4 18             	add    $0x18,%esp
}
  80167e:	c9                   	leave  
  80167f:	c3                   	ret    

00801680 <sys_calculate_required_frames>:

uint32 sys_calculate_required_frames(uint32 start_virtual_address, uint32 size)
{
  801680:	55                   	push   %ebp
  801681:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_req_frames, start_virtual_address, (uint32) size, 0, 0, 0);
  801683:	6a 00                	push   $0x0
  801685:	6a 00                	push   $0x0
  801687:	6a 00                	push   $0x0
  801689:	ff 75 0c             	pushl  0xc(%ebp)
  80168c:	ff 75 08             	pushl  0x8(%ebp)
  80168f:	6a 0b                	push   $0xb
  801691:	e8 e5 fe ff ff       	call   80157b <syscall>
  801696:	83 c4 18             	add    $0x18,%esp
}
  801699:	c9                   	leave  
  80169a:	c3                   	ret    

0080169b <sys_calculate_free_frames>:

uint32 sys_calculate_free_frames()
{
  80169b:	55                   	push   %ebp
  80169c:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_free_frames, 0, 0, 0, 0, 0);
  80169e:	6a 00                	push   $0x0
  8016a0:	6a 00                	push   $0x0
  8016a2:	6a 00                	push   $0x0
  8016a4:	6a 00                	push   $0x0
  8016a6:	6a 00                	push   $0x0
  8016a8:	6a 0c                	push   $0xc
  8016aa:	e8 cc fe ff ff       	call   80157b <syscall>
  8016af:	83 c4 18             	add    $0x18,%esp
}
  8016b2:	c9                   	leave  
  8016b3:	c3                   	ret    

008016b4 <sys_calculate_modified_frames>:
uint32 sys_calculate_modified_frames()
{
  8016b4:	55                   	push   %ebp
  8016b5:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_modified_frames, 0, 0, 0, 0, 0);
  8016b7:	6a 00                	push   $0x0
  8016b9:	6a 00                	push   $0x0
  8016bb:	6a 00                	push   $0x0
  8016bd:	6a 00                	push   $0x0
  8016bf:	6a 00                	push   $0x0
  8016c1:	6a 0d                	push   $0xd
  8016c3:	e8 b3 fe ff ff       	call   80157b <syscall>
  8016c8:	83 c4 18             	add    $0x18,%esp
}
  8016cb:	c9                   	leave  
  8016cc:	c3                   	ret    

008016cd <sys_calculate_notmod_frames>:

uint32 sys_calculate_notmod_frames()
{
  8016cd:	55                   	push   %ebp
  8016ce:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_notmod_frames, 0, 0, 0, 0, 0);
  8016d0:	6a 00                	push   $0x0
  8016d2:	6a 00                	push   $0x0
  8016d4:	6a 00                	push   $0x0
  8016d6:	6a 00                	push   $0x0
  8016d8:	6a 00                	push   $0x0
  8016da:	6a 0e                	push   $0xe
  8016dc:	e8 9a fe ff ff       	call   80157b <syscall>
  8016e1:	83 c4 18             	add    $0x18,%esp
}
  8016e4:	c9                   	leave  
  8016e5:	c3                   	ret    

008016e6 <sys_pf_calculate_allocated_pages>:

int sys_pf_calculate_allocated_pages()
{
  8016e6:	55                   	push   %ebp
  8016e7:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_pf_calc_allocated_pages, 0,0,0,0,0);
  8016e9:	6a 00                	push   $0x0
  8016eb:	6a 00                	push   $0x0
  8016ed:	6a 00                	push   $0x0
  8016ef:	6a 00                	push   $0x0
  8016f1:	6a 00                	push   $0x0
  8016f3:	6a 0f                	push   $0xf
  8016f5:	e8 81 fe ff ff       	call   80157b <syscall>
  8016fa:	83 c4 18             	add    $0x18,%esp
}
  8016fd:	c9                   	leave  
  8016fe:	c3                   	ret    

008016ff <sys_calculate_pages_tobe_removed_ready_exit>:

int sys_calculate_pages_tobe_removed_ready_exit(uint32 WS_or_MEMORY_flag)
{
  8016ff:	55                   	push   %ebp
  801700:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calculate_pages_tobe_removed_ready_exit, WS_or_MEMORY_flag,0,0,0,0);
  801702:	6a 00                	push   $0x0
  801704:	6a 00                	push   $0x0
  801706:	6a 00                	push   $0x0
  801708:	6a 00                	push   $0x0
  80170a:	ff 75 08             	pushl  0x8(%ebp)
  80170d:	6a 10                	push   $0x10
  80170f:	e8 67 fe ff ff       	call   80157b <syscall>
  801714:	83 c4 18             	add    $0x18,%esp
}
  801717:	c9                   	leave  
  801718:	c3                   	ret    

00801719 <sys_scarce_memory>:

void sys_scarce_memory()
{
  801719:	55                   	push   %ebp
  80171a:	89 e5                	mov    %esp,%ebp
	syscall(SYS_scarce_memory,0,0,0,0,0);
  80171c:	6a 00                	push   $0x0
  80171e:	6a 00                	push   $0x0
  801720:	6a 00                	push   $0x0
  801722:	6a 00                	push   $0x0
  801724:	6a 00                	push   $0x0
  801726:	6a 11                	push   $0x11
  801728:	e8 4e fe ff ff       	call   80157b <syscall>
  80172d:	83 c4 18             	add    $0x18,%esp
}
  801730:	90                   	nop
  801731:	c9                   	leave  
  801732:	c3                   	ret    

00801733 <sys_cputc>:

void
sys_cputc(const char c)
{
  801733:	55                   	push   %ebp
  801734:	89 e5                	mov    %esp,%ebp
  801736:	83 ec 04             	sub    $0x4,%esp
  801739:	8b 45 08             	mov    0x8(%ebp),%eax
  80173c:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputc, (uint32) c, 0, 0, 0, 0);
  80173f:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  801743:	6a 00                	push   $0x0
  801745:	6a 00                	push   $0x0
  801747:	6a 00                	push   $0x0
  801749:	6a 00                	push   $0x0
  80174b:	50                   	push   %eax
  80174c:	6a 01                	push   $0x1
  80174e:	e8 28 fe ff ff       	call   80157b <syscall>
  801753:	83 c4 18             	add    $0x18,%esp
}
  801756:	90                   	nop
  801757:	c9                   	leave  
  801758:	c3                   	ret    

00801759 <sys_clear_ffl>:


//NEW'12: BONUS2 Testing
void
sys_clear_ffl()
{
  801759:	55                   	push   %ebp
  80175a:	89 e5                	mov    %esp,%ebp
	syscall(SYS_clearFFL,0, 0, 0, 0, 0);
  80175c:	6a 00                	push   $0x0
  80175e:	6a 00                	push   $0x0
  801760:	6a 00                	push   $0x0
  801762:	6a 00                	push   $0x0
  801764:	6a 00                	push   $0x0
  801766:	6a 14                	push   $0x14
  801768:	e8 0e fe ff ff       	call   80157b <syscall>
  80176d:	83 c4 18             	add    $0x18,%esp
}
  801770:	90                   	nop
  801771:	c9                   	leave  
  801772:	c3                   	ret    

00801773 <sys_createSharedObject>:

int sys_createSharedObject(char* shareName, uint32 size, uint8 isWritable, void* virtual_address)
{
  801773:	55                   	push   %ebp
  801774:	89 e5                	mov    %esp,%ebp
  801776:	83 ec 04             	sub    $0x4,%esp
  801779:	8b 45 10             	mov    0x10(%ebp),%eax
  80177c:	88 45 fc             	mov    %al,-0x4(%ebp)
	return syscall(SYS_create_shared_object,(uint32)shareName, (uint32)size, isWritable, (uint32)virtual_address,  0);
  80177f:	8b 4d 14             	mov    0x14(%ebp),%ecx
  801782:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  801786:	8b 45 08             	mov    0x8(%ebp),%eax
  801789:	6a 00                	push   $0x0
  80178b:	51                   	push   %ecx
  80178c:	52                   	push   %edx
  80178d:	ff 75 0c             	pushl  0xc(%ebp)
  801790:	50                   	push   %eax
  801791:	6a 15                	push   $0x15
  801793:	e8 e3 fd ff ff       	call   80157b <syscall>
  801798:	83 c4 18             	add    $0x18,%esp
}
  80179b:	c9                   	leave  
  80179c:	c3                   	ret    

0080179d <sys_getSizeOfSharedObject>:

//2017:
int sys_getSizeOfSharedObject(int32 ownerID, char* shareName)
{
  80179d:	55                   	push   %ebp
  80179e:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_size_of_shared_object,(uint32) ownerID, (uint32)shareName, 0, 0, 0);
  8017a0:	8b 55 0c             	mov    0xc(%ebp),%edx
  8017a3:	8b 45 08             	mov    0x8(%ebp),%eax
  8017a6:	6a 00                	push   $0x0
  8017a8:	6a 00                	push   $0x0
  8017aa:	6a 00                	push   $0x0
  8017ac:	52                   	push   %edx
  8017ad:	50                   	push   %eax
  8017ae:	6a 16                	push   $0x16
  8017b0:	e8 c6 fd ff ff       	call   80157b <syscall>
  8017b5:	83 c4 18             	add    $0x18,%esp
}
  8017b8:	c9                   	leave  
  8017b9:	c3                   	ret    

008017ba <sys_getSharedObject>:
//==========

int sys_getSharedObject(int32 ownerID, char* shareName, void* virtual_address)
{
  8017ba:	55                   	push   %ebp
  8017bb:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_shared_object,(uint32) ownerID, (uint32)shareName, (uint32)virtual_address, 0, 0);
  8017bd:	8b 4d 10             	mov    0x10(%ebp),%ecx
  8017c0:	8b 55 0c             	mov    0xc(%ebp),%edx
  8017c3:	8b 45 08             	mov    0x8(%ebp),%eax
  8017c6:	6a 00                	push   $0x0
  8017c8:	6a 00                	push   $0x0
  8017ca:	51                   	push   %ecx
  8017cb:	52                   	push   %edx
  8017cc:	50                   	push   %eax
  8017cd:	6a 17                	push   $0x17
  8017cf:	e8 a7 fd ff ff       	call   80157b <syscall>
  8017d4:	83 c4 18             	add    $0x18,%esp
}
  8017d7:	c9                   	leave  
  8017d8:	c3                   	ret    

008017d9 <sys_freeSharedObject>:

int sys_freeSharedObject(int32 sharedObjectID, void *startVA)
{
  8017d9:	55                   	push   %ebp
  8017da:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_free_shared_object,(uint32) sharedObjectID, (uint32) startVA, 0, 0, 0);
  8017dc:	8b 55 0c             	mov    0xc(%ebp),%edx
  8017df:	8b 45 08             	mov    0x8(%ebp),%eax
  8017e2:	6a 00                	push   $0x0
  8017e4:	6a 00                	push   $0x0
  8017e6:	6a 00                	push   $0x0
  8017e8:	52                   	push   %edx
  8017e9:	50                   	push   %eax
  8017ea:	6a 18                	push   $0x18
  8017ec:	e8 8a fd ff ff       	call   80157b <syscall>
  8017f1:	83 c4 18             	add    $0x18,%esp
}
  8017f4:	c9                   	leave  
  8017f5:	c3                   	ret    

008017f6 <sys_create_env>:

int sys_create_env(char* programName, unsigned int page_WS_size,unsigned int LRU_second_list_size,unsigned int percent_WS_pages_to_remove)
{
  8017f6:	55                   	push   %ebp
  8017f7:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_create_env,(uint32)programName, (uint32)page_WS_size,(uint32)LRU_second_list_size, (uint32)percent_WS_pages_to_remove, 0);
  8017f9:	8b 45 08             	mov    0x8(%ebp),%eax
  8017fc:	6a 00                	push   $0x0
  8017fe:	ff 75 14             	pushl  0x14(%ebp)
  801801:	ff 75 10             	pushl  0x10(%ebp)
  801804:	ff 75 0c             	pushl  0xc(%ebp)
  801807:	50                   	push   %eax
  801808:	6a 19                	push   $0x19
  80180a:	e8 6c fd ff ff       	call   80157b <syscall>
  80180f:	83 c4 18             	add    $0x18,%esp
}
  801812:	c9                   	leave  
  801813:	c3                   	ret    

00801814 <sys_run_env>:

void sys_run_env(int32 envId)
{
  801814:	55                   	push   %ebp
  801815:	89 e5                	mov    %esp,%ebp
	syscall(SYS_run_env, (int32)envId, 0, 0, 0, 0);
  801817:	8b 45 08             	mov    0x8(%ebp),%eax
  80181a:	6a 00                	push   $0x0
  80181c:	6a 00                	push   $0x0
  80181e:	6a 00                	push   $0x0
  801820:	6a 00                	push   $0x0
  801822:	50                   	push   %eax
  801823:	6a 1a                	push   $0x1a
  801825:	e8 51 fd ff ff       	call   80157b <syscall>
  80182a:	83 c4 18             	add    $0x18,%esp
}
  80182d:	90                   	nop
  80182e:	c9                   	leave  
  80182f:	c3                   	ret    

00801830 <sys_destroy_env>:

int sys_destroy_env(int32  envid)
{
  801830:	55                   	push   %ebp
  801831:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_destroy_env, envid, 0, 0, 0, 0);
  801833:	8b 45 08             	mov    0x8(%ebp),%eax
  801836:	6a 00                	push   $0x0
  801838:	6a 00                	push   $0x0
  80183a:	6a 00                	push   $0x0
  80183c:	6a 00                	push   $0x0
  80183e:	50                   	push   %eax
  80183f:	6a 1b                	push   $0x1b
  801841:	e8 35 fd ff ff       	call   80157b <syscall>
  801846:	83 c4 18             	add    $0x18,%esp
}
  801849:	c9                   	leave  
  80184a:	c3                   	ret    

0080184b <sys_getenvid>:

int32 sys_getenvid(void)
{
  80184b:	55                   	push   %ebp
  80184c:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvid, 0, 0, 0, 0, 0);
  80184e:	6a 00                	push   $0x0
  801850:	6a 00                	push   $0x0
  801852:	6a 00                	push   $0x0
  801854:	6a 00                	push   $0x0
  801856:	6a 00                	push   $0x0
  801858:	6a 05                	push   $0x5
  80185a:	e8 1c fd ff ff       	call   80157b <syscall>
  80185f:	83 c4 18             	add    $0x18,%esp
}
  801862:	c9                   	leave  
  801863:	c3                   	ret    

00801864 <sys_getenvindex>:

//2017
int32 sys_getenvindex(void)
{
  801864:	55                   	push   %ebp
  801865:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvindex, 0, 0, 0, 0, 0);
  801867:	6a 00                	push   $0x0
  801869:	6a 00                	push   $0x0
  80186b:	6a 00                	push   $0x0
  80186d:	6a 00                	push   $0x0
  80186f:	6a 00                	push   $0x0
  801871:	6a 06                	push   $0x6
  801873:	e8 03 fd ff ff       	call   80157b <syscall>
  801878:	83 c4 18             	add    $0x18,%esp
}
  80187b:	c9                   	leave  
  80187c:	c3                   	ret    

0080187d <sys_getparentenvid>:

int32 sys_getparentenvid(void)
{
  80187d:	55                   	push   %ebp
  80187e:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getparentenvid, 0, 0, 0, 0, 0);
  801880:	6a 00                	push   $0x0
  801882:	6a 00                	push   $0x0
  801884:	6a 00                	push   $0x0
  801886:	6a 00                	push   $0x0
  801888:	6a 00                	push   $0x0
  80188a:	6a 07                	push   $0x7
  80188c:	e8 ea fc ff ff       	call   80157b <syscall>
  801891:	83 c4 18             	add    $0x18,%esp
}
  801894:	c9                   	leave  
  801895:	c3                   	ret    

00801896 <sys_exit_env>:


void sys_exit_env(void)
{
  801896:	55                   	push   %ebp
  801897:	89 e5                	mov    %esp,%ebp
	syscall(SYS_exit_env, 0, 0, 0, 0, 0);
  801899:	6a 00                	push   $0x0
  80189b:	6a 00                	push   $0x0
  80189d:	6a 00                	push   $0x0
  80189f:	6a 00                	push   $0x0
  8018a1:	6a 00                	push   $0x0
  8018a3:	6a 1c                	push   $0x1c
  8018a5:	e8 d1 fc ff ff       	call   80157b <syscall>
  8018aa:	83 c4 18             	add    $0x18,%esp
}
  8018ad:	90                   	nop
  8018ae:	c9                   	leave  
  8018af:	c3                   	ret    

008018b0 <sys_get_virtual_time>:


struct uint64 sys_get_virtual_time()
{
  8018b0:	55                   	push   %ebp
  8018b1:	89 e5                	mov    %esp,%ebp
  8018b3:	83 ec 10             	sub    $0x10,%esp
	struct uint64 result;
	syscall(SYS_get_virtual_time, (uint32)&(result.low), (uint32)&(result.hi), 0, 0, 0);
  8018b6:	8d 45 f8             	lea    -0x8(%ebp),%eax
  8018b9:	8d 50 04             	lea    0x4(%eax),%edx
  8018bc:	8d 45 f8             	lea    -0x8(%ebp),%eax
  8018bf:	6a 00                	push   $0x0
  8018c1:	6a 00                	push   $0x0
  8018c3:	6a 00                	push   $0x0
  8018c5:	52                   	push   %edx
  8018c6:	50                   	push   %eax
  8018c7:	6a 1d                	push   $0x1d
  8018c9:	e8 ad fc ff ff       	call   80157b <syscall>
  8018ce:	83 c4 18             	add    $0x18,%esp
	return result;
  8018d1:	8b 4d 08             	mov    0x8(%ebp),%ecx
  8018d4:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8018d7:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8018da:	89 01                	mov    %eax,(%ecx)
  8018dc:	89 51 04             	mov    %edx,0x4(%ecx)
}
  8018df:	8b 45 08             	mov    0x8(%ebp),%eax
  8018e2:	c9                   	leave  
  8018e3:	c2 04 00             	ret    $0x4

008018e6 <sys_move_user_mem>:

// 2014
void sys_move_user_mem(uint32 src_virtual_address, uint32 dst_virtual_address, uint32 size)
{
  8018e6:	55                   	push   %ebp
  8018e7:	89 e5                	mov    %esp,%ebp
	syscall(SYS_move_user_mem, src_virtual_address, dst_virtual_address, size, 0, 0);
  8018e9:	6a 00                	push   $0x0
  8018eb:	6a 00                	push   $0x0
  8018ed:	ff 75 10             	pushl  0x10(%ebp)
  8018f0:	ff 75 0c             	pushl  0xc(%ebp)
  8018f3:	ff 75 08             	pushl  0x8(%ebp)
  8018f6:	6a 13                	push   $0x13
  8018f8:	e8 7e fc ff ff       	call   80157b <syscall>
  8018fd:	83 c4 18             	add    $0x18,%esp
	return ;
  801900:	90                   	nop
}
  801901:	c9                   	leave  
  801902:	c3                   	ret    

00801903 <sys_rcr2>:
uint32 sys_rcr2()
{
  801903:	55                   	push   %ebp
  801904:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_rcr2, 0, 0, 0, 0, 0);
  801906:	6a 00                	push   $0x0
  801908:	6a 00                	push   $0x0
  80190a:	6a 00                	push   $0x0
  80190c:	6a 00                	push   $0x0
  80190e:	6a 00                	push   $0x0
  801910:	6a 1e                	push   $0x1e
  801912:	e8 64 fc ff ff       	call   80157b <syscall>
  801917:	83 c4 18             	add    $0x18,%esp
}
  80191a:	c9                   	leave  
  80191b:	c3                   	ret    

0080191c <sys_bypassPageFault>:

void sys_bypassPageFault(uint8 instrLength)
{
  80191c:	55                   	push   %ebp
  80191d:	89 e5                	mov    %esp,%ebp
  80191f:	83 ec 04             	sub    $0x4,%esp
  801922:	8b 45 08             	mov    0x8(%ebp),%eax
  801925:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_bypassPageFault, instrLength, 0, 0, 0, 0);
  801928:	0f b6 45 fc          	movzbl -0x4(%ebp),%eax
  80192c:	6a 00                	push   $0x0
  80192e:	6a 00                	push   $0x0
  801930:	6a 00                	push   $0x0
  801932:	6a 00                	push   $0x0
  801934:	50                   	push   %eax
  801935:	6a 1f                	push   $0x1f
  801937:	e8 3f fc ff ff       	call   80157b <syscall>
  80193c:	83 c4 18             	add    $0x18,%esp
	return ;
  80193f:	90                   	nop
}
  801940:	c9                   	leave  
  801941:	c3                   	ret    

00801942 <rsttst>:
void rsttst()
{
  801942:	55                   	push   %ebp
  801943:	89 e5                	mov    %esp,%ebp
	syscall(SYS_rsttst, 0, 0, 0, 0, 0);
  801945:	6a 00                	push   $0x0
  801947:	6a 00                	push   $0x0
  801949:	6a 00                	push   $0x0
  80194b:	6a 00                	push   $0x0
  80194d:	6a 00                	push   $0x0
  80194f:	6a 21                	push   $0x21
  801951:	e8 25 fc ff ff       	call   80157b <syscall>
  801956:	83 c4 18             	add    $0x18,%esp
	return ;
  801959:	90                   	nop
}
  80195a:	c9                   	leave  
  80195b:	c3                   	ret    

0080195c <tst>:
void tst(uint32 n, uint32 v1, uint32 v2, char c, int inv)
{
  80195c:	55                   	push   %ebp
  80195d:	89 e5                	mov    %esp,%ebp
  80195f:	83 ec 04             	sub    $0x4,%esp
  801962:	8b 45 14             	mov    0x14(%ebp),%eax
  801965:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_testNum, n, v1, v2, c, inv);
  801968:	8b 55 18             	mov    0x18(%ebp),%edx
  80196b:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  80196f:	52                   	push   %edx
  801970:	50                   	push   %eax
  801971:	ff 75 10             	pushl  0x10(%ebp)
  801974:	ff 75 0c             	pushl  0xc(%ebp)
  801977:	ff 75 08             	pushl  0x8(%ebp)
  80197a:	6a 20                	push   $0x20
  80197c:	e8 fa fb ff ff       	call   80157b <syscall>
  801981:	83 c4 18             	add    $0x18,%esp
	return ;
  801984:	90                   	nop
}
  801985:	c9                   	leave  
  801986:	c3                   	ret    

00801987 <chktst>:
void chktst(uint32 n)
{
  801987:	55                   	push   %ebp
  801988:	89 e5                	mov    %esp,%ebp
	syscall(SYS_chktst, n, 0, 0, 0, 0);
  80198a:	6a 00                	push   $0x0
  80198c:	6a 00                	push   $0x0
  80198e:	6a 00                	push   $0x0
  801990:	6a 00                	push   $0x0
  801992:	ff 75 08             	pushl  0x8(%ebp)
  801995:	6a 22                	push   $0x22
  801997:	e8 df fb ff ff       	call   80157b <syscall>
  80199c:	83 c4 18             	add    $0x18,%esp
	return ;
  80199f:	90                   	nop
}
  8019a0:	c9                   	leave  
  8019a1:	c3                   	ret    

008019a2 <inctst>:

void inctst()
{
  8019a2:	55                   	push   %ebp
  8019a3:	89 e5                	mov    %esp,%ebp
	syscall(SYS_inctst, 0, 0, 0, 0, 0);
  8019a5:	6a 00                	push   $0x0
  8019a7:	6a 00                	push   $0x0
  8019a9:	6a 00                	push   $0x0
  8019ab:	6a 00                	push   $0x0
  8019ad:	6a 00                	push   $0x0
  8019af:	6a 23                	push   $0x23
  8019b1:	e8 c5 fb ff ff       	call   80157b <syscall>
  8019b6:	83 c4 18             	add    $0x18,%esp
	return ;
  8019b9:	90                   	nop
}
  8019ba:	c9                   	leave  
  8019bb:	c3                   	ret    

008019bc <gettst>:
uint32 gettst()
{
  8019bc:	55                   	push   %ebp
  8019bd:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_gettst, 0, 0, 0, 0, 0);
  8019bf:	6a 00                	push   $0x0
  8019c1:	6a 00                	push   $0x0
  8019c3:	6a 00                	push   $0x0
  8019c5:	6a 00                	push   $0x0
  8019c7:	6a 00                	push   $0x0
  8019c9:	6a 24                	push   $0x24
  8019cb:	e8 ab fb ff ff       	call   80157b <syscall>
  8019d0:	83 c4 18             	add    $0x18,%esp
}
  8019d3:	c9                   	leave  
  8019d4:	c3                   	ret    

008019d5 <sys_isUHeapPlacementStrategyFIRSTFIT>:


//2015
uint32 sys_isUHeapPlacementStrategyFIRSTFIT()
{
  8019d5:	55                   	push   %ebp
  8019d6:	89 e5                	mov    %esp,%ebp
  8019d8:	83 ec 10             	sub    $0x10,%esp
	uint32 ret = syscall(SYS_get_heap_strategy, 0, 0, 0, 0, 0);
  8019db:	6a 00                	push   $0x0
  8019dd:	6a 00                	push   $0x0
  8019df:	6a 00                	push   $0x0
  8019e1:	6a 00                	push   $0x0
  8019e3:	6a 00                	push   $0x0
  8019e5:	6a 25                	push   $0x25
  8019e7:	e8 8f fb ff ff       	call   80157b <syscall>
  8019ec:	83 c4 18             	add    $0x18,%esp
  8019ef:	89 45 fc             	mov    %eax,-0x4(%ebp)
	if (ret == UHP_PLACE_FIRSTFIT)
  8019f2:	83 7d fc 01          	cmpl   $0x1,-0x4(%ebp)
  8019f6:	75 07                	jne    8019ff <sys_isUHeapPlacementStrategyFIRSTFIT+0x2a>
		return 1;
  8019f8:	b8 01 00 00 00       	mov    $0x1,%eax
  8019fd:	eb 05                	jmp    801a04 <sys_isUHeapPlacementStrategyFIRSTFIT+0x2f>
	else
		return 0;
  8019ff:	b8 00 00 00 00       	mov    $0x0,%eax
}
  801a04:	c9                   	leave  
  801a05:	c3                   	ret    

00801a06 <sys_isUHeapPlacementStrategyBESTFIT>:
uint32 sys_isUHeapPlacementStrategyBESTFIT()
{
  801a06:	55                   	push   %ebp
  801a07:	89 e5                	mov    %esp,%ebp
  801a09:	83 ec 10             	sub    $0x10,%esp
	uint32 ret = syscall(SYS_get_heap_strategy, 0, 0, 0, 0, 0);
  801a0c:	6a 00                	push   $0x0
  801a0e:	6a 00                	push   $0x0
  801a10:	6a 00                	push   $0x0
  801a12:	6a 00                	push   $0x0
  801a14:	6a 00                	push   $0x0
  801a16:	6a 25                	push   $0x25
  801a18:	e8 5e fb ff ff       	call   80157b <syscall>
  801a1d:	83 c4 18             	add    $0x18,%esp
  801a20:	89 45 fc             	mov    %eax,-0x4(%ebp)
	if (ret == UHP_PLACE_BESTFIT)
  801a23:	83 7d fc 02          	cmpl   $0x2,-0x4(%ebp)
  801a27:	75 07                	jne    801a30 <sys_isUHeapPlacementStrategyBESTFIT+0x2a>
		return 1;
  801a29:	b8 01 00 00 00       	mov    $0x1,%eax
  801a2e:	eb 05                	jmp    801a35 <sys_isUHeapPlacementStrategyBESTFIT+0x2f>
	else
		return 0;
  801a30:	b8 00 00 00 00       	mov    $0x0,%eax
}
  801a35:	c9                   	leave  
  801a36:	c3                   	ret    

00801a37 <sys_isUHeapPlacementStrategyNEXTFIT>:
uint32 sys_isUHeapPlacementStrategyNEXTFIT()
{
  801a37:	55                   	push   %ebp
  801a38:	89 e5                	mov    %esp,%ebp
  801a3a:	83 ec 10             	sub    $0x10,%esp
	uint32 ret = syscall(SYS_get_heap_strategy, 0, 0, 0, 0, 0);
  801a3d:	6a 00                	push   $0x0
  801a3f:	6a 00                	push   $0x0
  801a41:	6a 00                	push   $0x0
  801a43:	6a 00                	push   $0x0
  801a45:	6a 00                	push   $0x0
  801a47:	6a 25                	push   $0x25
  801a49:	e8 2d fb ff ff       	call   80157b <syscall>
  801a4e:	83 c4 18             	add    $0x18,%esp
  801a51:	89 45 fc             	mov    %eax,-0x4(%ebp)
	if (ret == UHP_PLACE_NEXTFIT)
  801a54:	83 7d fc 03          	cmpl   $0x3,-0x4(%ebp)
  801a58:	75 07                	jne    801a61 <sys_isUHeapPlacementStrategyNEXTFIT+0x2a>
		return 1;
  801a5a:	b8 01 00 00 00       	mov    $0x1,%eax
  801a5f:	eb 05                	jmp    801a66 <sys_isUHeapPlacementStrategyNEXTFIT+0x2f>
	else
		return 0;
  801a61:	b8 00 00 00 00       	mov    $0x0,%eax
}
  801a66:	c9                   	leave  
  801a67:	c3                   	ret    

00801a68 <sys_isUHeapPlacementStrategyWORSTFIT>:
uint32 sys_isUHeapPlacementStrategyWORSTFIT()
{
  801a68:	55                   	push   %ebp
  801a69:	89 e5                	mov    %esp,%ebp
  801a6b:	83 ec 10             	sub    $0x10,%esp
	uint32 ret = syscall(SYS_get_heap_strategy, 0, 0, 0, 0, 0);
  801a6e:	6a 00                	push   $0x0
  801a70:	6a 00                	push   $0x0
  801a72:	6a 00                	push   $0x0
  801a74:	6a 00                	push   $0x0
  801a76:	6a 00                	push   $0x0
  801a78:	6a 25                	push   $0x25
  801a7a:	e8 fc fa ff ff       	call   80157b <syscall>
  801a7f:	83 c4 18             	add    $0x18,%esp
  801a82:	89 45 fc             	mov    %eax,-0x4(%ebp)
	if (ret == UHP_PLACE_WORSTFIT)
  801a85:	83 7d fc 04          	cmpl   $0x4,-0x4(%ebp)
  801a89:	75 07                	jne    801a92 <sys_isUHeapPlacementStrategyWORSTFIT+0x2a>
		return 1;
  801a8b:	b8 01 00 00 00       	mov    $0x1,%eax
  801a90:	eb 05                	jmp    801a97 <sys_isUHeapPlacementStrategyWORSTFIT+0x2f>
	else
		return 0;
  801a92:	b8 00 00 00 00       	mov    $0x0,%eax
}
  801a97:	c9                   	leave  
  801a98:	c3                   	ret    

00801a99 <sys_set_uheap_strategy>:

void sys_set_uheap_strategy(uint32 heapStrategy)
{
  801a99:	55                   	push   %ebp
  801a9a:	89 e5                	mov    %esp,%ebp
	syscall(SYS_set_heap_strategy, heapStrategy, 0, 0, 0, 0);
  801a9c:	6a 00                	push   $0x0
  801a9e:	6a 00                	push   $0x0
  801aa0:	6a 00                	push   $0x0
  801aa2:	6a 00                	push   $0x0
  801aa4:	ff 75 08             	pushl  0x8(%ebp)
  801aa7:	6a 26                	push   $0x26
  801aa9:	e8 cd fa ff ff       	call   80157b <syscall>
  801aae:	83 c4 18             	add    $0x18,%esp
	return ;
  801ab1:	90                   	nop
}
  801ab2:	c9                   	leave  
  801ab3:	c3                   	ret    

00801ab4 <sys_check_LRU_lists>:

//2020
int sys_check_LRU_lists(uint32* active_list_content, uint32* second_list_content, int actual_active_list_size, int actual_second_list_size)
{
  801ab4:	55                   	push   %ebp
  801ab5:	89 e5                	mov    %esp,%ebp
  801ab7:	53                   	push   %ebx
	return syscall(SYS_check_LRU_lists, (uint32)active_list_content, (uint32)second_list_content, (uint32)actual_active_list_size, (uint32)actual_second_list_size, 0);
  801ab8:	8b 5d 14             	mov    0x14(%ebp),%ebx
  801abb:	8b 4d 10             	mov    0x10(%ebp),%ecx
  801abe:	8b 55 0c             	mov    0xc(%ebp),%edx
  801ac1:	8b 45 08             	mov    0x8(%ebp),%eax
  801ac4:	6a 00                	push   $0x0
  801ac6:	53                   	push   %ebx
  801ac7:	51                   	push   %ecx
  801ac8:	52                   	push   %edx
  801ac9:	50                   	push   %eax
  801aca:	6a 27                	push   $0x27
  801acc:	e8 aa fa ff ff       	call   80157b <syscall>
  801ad1:	83 c4 18             	add    $0x18,%esp
}
  801ad4:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  801ad7:	c9                   	leave  
  801ad8:	c3                   	ret    

00801ad9 <sys_check_LRU_lists_free>:

int sys_check_LRU_lists_free(uint32* list_content, int list_size)
{
  801ad9:	55                   	push   %ebp
  801ada:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_LRU_lists_free, (uint32)list_content, (uint32)list_size , 0, 0, 0);
  801adc:	8b 55 0c             	mov    0xc(%ebp),%edx
  801adf:	8b 45 08             	mov    0x8(%ebp),%eax
  801ae2:	6a 00                	push   $0x0
  801ae4:	6a 00                	push   $0x0
  801ae6:	6a 00                	push   $0x0
  801ae8:	52                   	push   %edx
  801ae9:	50                   	push   %eax
  801aea:	6a 28                	push   $0x28
  801aec:	e8 8a fa ff ff       	call   80157b <syscall>
  801af1:	83 c4 18             	add    $0x18,%esp
}
  801af4:	c9                   	leave  
  801af5:	c3                   	ret    

00801af6 <sys_check_WS_list>:

int sys_check_WS_list(uint32* WS_list_content, int actual_WS_list_size, uint32 last_WS_element_content, bool chk_in_order)
{
  801af6:	55                   	push   %ebp
  801af7:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_WS_list, (uint32)WS_list_content, (uint32)actual_WS_list_size , last_WS_element_content, (uint32)chk_in_order, 0);
  801af9:	8b 4d 14             	mov    0x14(%ebp),%ecx
  801afc:	8b 55 0c             	mov    0xc(%ebp),%edx
  801aff:	8b 45 08             	mov    0x8(%ebp),%eax
  801b02:	6a 00                	push   $0x0
  801b04:	51                   	push   %ecx
  801b05:	ff 75 10             	pushl  0x10(%ebp)
  801b08:	52                   	push   %edx
  801b09:	50                   	push   %eax
  801b0a:	6a 29                	push   $0x29
  801b0c:	e8 6a fa ff ff       	call   80157b <syscall>
  801b11:	83 c4 18             	add    $0x18,%esp
}
  801b14:	c9                   	leave  
  801b15:	c3                   	ret    

00801b16 <sys_allocate_chunk>:
void sys_allocate_chunk(uint32 virtual_address, uint32 size, uint32 perms)
{
  801b16:	55                   	push   %ebp
  801b17:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_chunk_in_mem, virtual_address, size, perms, 0, 0);
  801b19:	6a 00                	push   $0x0
  801b1b:	6a 00                	push   $0x0
  801b1d:	ff 75 10             	pushl  0x10(%ebp)
  801b20:	ff 75 0c             	pushl  0xc(%ebp)
  801b23:	ff 75 08             	pushl  0x8(%ebp)
  801b26:	6a 12                	push   $0x12
  801b28:	e8 4e fa ff ff       	call   80157b <syscall>
  801b2d:	83 c4 18             	add    $0x18,%esp
	return ;
  801b30:	90                   	nop
}
  801b31:	c9                   	leave  
  801b32:	c3                   	ret    

00801b33 <sys_utilities>:
void sys_utilities(char* utilityName, int value)
{
  801b33:	55                   	push   %ebp
  801b34:	89 e5                	mov    %esp,%ebp
	syscall(SYS_utilities, (uint32)utilityName, value, 0, 0, 0);
  801b36:	8b 55 0c             	mov    0xc(%ebp),%edx
  801b39:	8b 45 08             	mov    0x8(%ebp),%eax
  801b3c:	6a 00                	push   $0x0
  801b3e:	6a 00                	push   $0x0
  801b40:	6a 00                	push   $0x0
  801b42:	52                   	push   %edx
  801b43:	50                   	push   %eax
  801b44:	6a 2a                	push   $0x2a
  801b46:	e8 30 fa ff ff       	call   80157b <syscall>
  801b4b:	83 c4 18             	add    $0x18,%esp
	return;
  801b4e:	90                   	nop
}
  801b4f:	c9                   	leave  
  801b50:	c3                   	ret    

00801b51 <sys_sbrk>:


//TODO: [PROJECT'24.MS1 - #02] [2] SYSTEM CALLS - Implement these system calls
void* sys_sbrk(int increment)
{
  801b51:	55                   	push   %ebp
  801b52:	89 e5                	mov    %esp,%ebp
	return (void *)syscall(SYS_SBRK, increment, 0, 0, 0, 0);
  801b54:	8b 45 08             	mov    0x8(%ebp),%eax
  801b57:	6a 00                	push   $0x0
  801b59:	6a 00                	push   $0x0
  801b5b:	6a 00                	push   $0x0
  801b5d:	6a 00                	push   $0x0
  801b5f:	50                   	push   %eax
  801b60:	6a 2b                	push   $0x2b
  801b62:	e8 14 fa ff ff       	call   80157b <syscall>
  801b67:	83 c4 18             	add    $0x18,%esp
}
  801b6a:	c9                   	leave  
  801b6b:	c3                   	ret    

00801b6c <sys_free_user_mem>:

void sys_free_user_mem(uint32 virtual_address, uint32 size)
{
  801b6c:	55                   	push   %ebp
  801b6d:	89 e5                	mov    %esp,%ebp
	syscall(SYS_FREE_USER_MEM, virtual_address, size, 0, 0, 0);
  801b6f:	6a 00                	push   $0x0
  801b71:	6a 00                	push   $0x0
  801b73:	6a 00                	push   $0x0
  801b75:	ff 75 0c             	pushl  0xc(%ebp)
  801b78:	ff 75 08             	pushl  0x8(%ebp)
  801b7b:	6a 2c                	push   $0x2c
  801b7d:	e8 f9 f9 ff ff       	call   80157b <syscall>
  801b82:	83 c4 18             	add    $0x18,%esp
	return;
  801b85:	90                   	nop
}
  801b86:	c9                   	leave  
  801b87:	c3                   	ret    

00801b88 <sys_allocate_user_mem>:

void sys_allocate_user_mem(uint32 virtual_address, uint32 size)
{
  801b88:	55                   	push   %ebp
  801b89:	89 e5                	mov    %esp,%ebp
	syscall(SYS_ALLOCATE_USER_MEM, virtual_address, size, 0, 0, 0);
  801b8b:	6a 00                	push   $0x0
  801b8d:	6a 00                	push   $0x0
  801b8f:	6a 00                	push   $0x0
  801b91:	ff 75 0c             	pushl  0xc(%ebp)
  801b94:	ff 75 08             	pushl  0x8(%ebp)
  801b97:	6a 2d                	push   $0x2d
  801b99:	e8 dd f9 ff ff       	call   80157b <syscall>
  801b9e:	83 c4 18             	add    $0x18,%esp
	return;
  801ba1:	90                   	nop
}
  801ba2:	c9                   	leave  
  801ba3:	c3                   	ret    

00801ba4 <env_sleep>:
#include <inc/lib.h>
#include <inc/timerreg.h>

void
env_sleep(uint32 approxMilliSeconds)
{
  801ba4:	55                   	push   %ebp
  801ba5:	89 e5                	mov    %esp,%ebp
  801ba7:	83 ec 28             	sub    $0x28,%esp
//	cprintf("%s go to sleep...\n", myEnv->prog_name);
	uint32 time_in_cycles=approxMilliSeconds*CYCLES_PER_MILLISEC;
  801baa:	8b 55 08             	mov    0x8(%ebp),%edx
  801bad:	89 d0                	mov    %edx,%eax
  801baf:	c1 e0 02             	shl    $0x2,%eax
  801bb2:	01 d0                	add    %edx,%eax
  801bb4:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  801bbb:	01 d0                	add    %edx,%eax
  801bbd:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  801bc4:	01 d0                	add    %edx,%eax
  801bc6:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  801bcd:	01 d0                	add    %edx,%eax
  801bcf:	c1 e0 04             	shl    $0x4,%eax
  801bd2:	89 45 f0             	mov    %eax,-0x10(%ebp)
	uint32 cycles_counter =0;
  801bd5:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)

	struct uint64 baseTime = sys_get_virtual_time() ;
  801bdc:	8d 45 e8             	lea    -0x18(%ebp),%eax
  801bdf:	83 ec 0c             	sub    $0xc,%esp
  801be2:	50                   	push   %eax
  801be3:	e8 c8 fc ff ff       	call   8018b0 <sys_get_virtual_time>
  801be8:	83 c4 0c             	add    $0xc,%esp
	while(cycles_counter<time_in_cycles)
  801beb:	eb 41                	jmp    801c2e <env_sleep+0x8a>
	{
		struct uint64 currentTime = sys_get_virtual_time() ;
  801bed:	8d 45 e0             	lea    -0x20(%ebp),%eax
  801bf0:	83 ec 0c             	sub    $0xc,%esp
  801bf3:	50                   	push   %eax
  801bf4:	e8 b7 fc ff ff       	call   8018b0 <sys_get_virtual_time>
  801bf9:	83 c4 0c             	add    $0xc,%esp

		// update the cycles_count
		#define M32 0xffffffff
		// subtract basetime from current time
		struct uint64 res;
		res.low = (currentTime.low - baseTime.low) & M32;
  801bfc:	8b 55 e0             	mov    -0x20(%ebp),%edx
  801bff:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801c02:	29 c2                	sub    %eax,%edx
  801c04:	89 d0                	mov    %edx,%eax
  801c06:	89 45 d8             	mov    %eax,-0x28(%ebp)
		res.hi = (currentTime.hi - baseTime.hi - (res.low > currentTime.low)) & M32;
  801c09:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  801c0c:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801c0f:	89 d1                	mov    %edx,%ecx
  801c11:	29 c1                	sub    %eax,%ecx
  801c13:	8b 55 d8             	mov    -0x28(%ebp),%edx
  801c16:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801c19:	39 c2                	cmp    %eax,%edx
  801c1b:	0f 97 c0             	seta   %al
  801c1e:	0f b6 c0             	movzbl %al,%eax
  801c21:	29 c1                	sub    %eax,%ecx
  801c23:	89 c8                	mov    %ecx,%eax
  801c25:	89 45 dc             	mov    %eax,-0x24(%ebp)

		//update cycles_count with result
		cycles_counter = res.low;
  801c28:	8b 45 d8             	mov    -0x28(%ebp),%eax
  801c2b:	89 45 f4             	mov    %eax,-0xc(%ebp)
//	cprintf("%s go to sleep...\n", myEnv->prog_name);
	uint32 time_in_cycles=approxMilliSeconds*CYCLES_PER_MILLISEC;
	uint32 cycles_counter =0;

	struct uint64 baseTime = sys_get_virtual_time() ;
	while(cycles_counter<time_in_cycles)
  801c2e:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801c31:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  801c34:	72 b7                	jb     801bed <env_sleep+0x49>
//				,cycles_counter
//				);
	}
	//cprintf("%s [%d] wake up now!\n", myEnv->prog_name, myEnv->env_id);

}
  801c36:	90                   	nop
  801c37:	c9                   	leave  
  801c38:	c3                   	ret    

00801c39 <busy_wait>:

//2017
uint32 busy_wait(uint32 loopMax)
{
  801c39:	55                   	push   %ebp
  801c3a:	89 e5                	mov    %esp,%ebp
  801c3c:	83 ec 10             	sub    $0x10,%esp
	uint32 i = 0 ;
  801c3f:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	while (i < loopMax) i++;
  801c46:	eb 03                	jmp    801c4b <busy_wait+0x12>
  801c48:	ff 45 fc             	incl   -0x4(%ebp)
  801c4b:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801c4e:	3b 45 08             	cmp    0x8(%ebp),%eax
  801c51:	72 f5                	jb     801c48 <busy_wait+0xf>
	return i;
  801c53:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  801c56:	c9                   	leave  
  801c57:	c3                   	ret    

00801c58 <cputchar>:
#include <inc/lib.h>


void
cputchar(int ch)
{
  801c58:	55                   	push   %ebp
  801c59:	89 e5                	mov    %esp,%ebp
  801c5b:	83 ec 18             	sub    $0x18,%esp
	char c = ch;
  801c5e:	8b 45 08             	mov    0x8(%ebp),%eax
  801c61:	88 45 f7             	mov    %al,-0x9(%ebp)

	// Unlike standard Unix's putchar,
	// the cputchar function _always_ outputs to the system console.
	//sys_cputs(&c, 1);

	sys_cputc(c);
  801c64:	0f be 45 f7          	movsbl -0x9(%ebp),%eax
  801c68:	83 ec 0c             	sub    $0xc,%esp
  801c6b:	50                   	push   %eax
  801c6c:	e8 c2 fa ff ff       	call   801733 <sys_cputc>
  801c71:	83 c4 10             	add    $0x10,%esp
}
  801c74:	90                   	nop
  801c75:	c9                   	leave  
  801c76:	c3                   	ret    

00801c77 <getchar>:


int
getchar(void)
{
  801c77:	55                   	push   %ebp
  801c78:	89 e5                	mov    %esp,%ebp
  801c7a:	83 ec 18             	sub    $0x18,%esp
	int c =sys_cgetc();
  801c7d:	e8 4d f9 ff ff       	call   8015cf <sys_cgetc>
  801c82:	89 45 f4             	mov    %eax,-0xc(%ebp)
	return c;
  801c85:	8b 45 f4             	mov    -0xc(%ebp),%eax
}
  801c88:	c9                   	leave  
  801c89:	c3                   	ret    

00801c8a <iscons>:

int iscons(int fdnum)
{
  801c8a:	55                   	push   %ebp
  801c8b:	89 e5                	mov    %esp,%ebp
	// used by readline
	return 1;
  801c8d:	b8 01 00 00 00       	mov    $0x1,%eax
}
  801c92:	5d                   	pop    %ebp
  801c93:	c3                   	ret    

00801c94 <__udivdi3>:
  801c94:	55                   	push   %ebp
  801c95:	57                   	push   %edi
  801c96:	56                   	push   %esi
  801c97:	53                   	push   %ebx
  801c98:	83 ec 1c             	sub    $0x1c,%esp
  801c9b:	8b 5c 24 30          	mov    0x30(%esp),%ebx
  801c9f:	8b 4c 24 34          	mov    0x34(%esp),%ecx
  801ca3:	8b 7c 24 38          	mov    0x38(%esp),%edi
  801ca7:	89 5c 24 08          	mov    %ebx,0x8(%esp)
  801cab:	89 ca                	mov    %ecx,%edx
  801cad:	89 f8                	mov    %edi,%eax
  801caf:	8b 74 24 3c          	mov    0x3c(%esp),%esi
  801cb3:	85 f6                	test   %esi,%esi
  801cb5:	75 2d                	jne    801ce4 <__udivdi3+0x50>
  801cb7:	39 cf                	cmp    %ecx,%edi
  801cb9:	77 65                	ja     801d20 <__udivdi3+0x8c>
  801cbb:	89 fd                	mov    %edi,%ebp
  801cbd:	85 ff                	test   %edi,%edi
  801cbf:	75 0b                	jne    801ccc <__udivdi3+0x38>
  801cc1:	b8 01 00 00 00       	mov    $0x1,%eax
  801cc6:	31 d2                	xor    %edx,%edx
  801cc8:	f7 f7                	div    %edi
  801cca:	89 c5                	mov    %eax,%ebp
  801ccc:	31 d2                	xor    %edx,%edx
  801cce:	89 c8                	mov    %ecx,%eax
  801cd0:	f7 f5                	div    %ebp
  801cd2:	89 c1                	mov    %eax,%ecx
  801cd4:	89 d8                	mov    %ebx,%eax
  801cd6:	f7 f5                	div    %ebp
  801cd8:	89 cf                	mov    %ecx,%edi
  801cda:	89 fa                	mov    %edi,%edx
  801cdc:	83 c4 1c             	add    $0x1c,%esp
  801cdf:	5b                   	pop    %ebx
  801ce0:	5e                   	pop    %esi
  801ce1:	5f                   	pop    %edi
  801ce2:	5d                   	pop    %ebp
  801ce3:	c3                   	ret    
  801ce4:	39 ce                	cmp    %ecx,%esi
  801ce6:	77 28                	ja     801d10 <__udivdi3+0x7c>
  801ce8:	0f bd fe             	bsr    %esi,%edi
  801ceb:	83 f7 1f             	xor    $0x1f,%edi
  801cee:	75 40                	jne    801d30 <__udivdi3+0x9c>
  801cf0:	39 ce                	cmp    %ecx,%esi
  801cf2:	72 0a                	jb     801cfe <__udivdi3+0x6a>
  801cf4:	3b 44 24 08          	cmp    0x8(%esp),%eax
  801cf8:	0f 87 9e 00 00 00    	ja     801d9c <__udivdi3+0x108>
  801cfe:	b8 01 00 00 00       	mov    $0x1,%eax
  801d03:	89 fa                	mov    %edi,%edx
  801d05:	83 c4 1c             	add    $0x1c,%esp
  801d08:	5b                   	pop    %ebx
  801d09:	5e                   	pop    %esi
  801d0a:	5f                   	pop    %edi
  801d0b:	5d                   	pop    %ebp
  801d0c:	c3                   	ret    
  801d0d:	8d 76 00             	lea    0x0(%esi),%esi
  801d10:	31 ff                	xor    %edi,%edi
  801d12:	31 c0                	xor    %eax,%eax
  801d14:	89 fa                	mov    %edi,%edx
  801d16:	83 c4 1c             	add    $0x1c,%esp
  801d19:	5b                   	pop    %ebx
  801d1a:	5e                   	pop    %esi
  801d1b:	5f                   	pop    %edi
  801d1c:	5d                   	pop    %ebp
  801d1d:	c3                   	ret    
  801d1e:	66 90                	xchg   %ax,%ax
  801d20:	89 d8                	mov    %ebx,%eax
  801d22:	f7 f7                	div    %edi
  801d24:	31 ff                	xor    %edi,%edi
  801d26:	89 fa                	mov    %edi,%edx
  801d28:	83 c4 1c             	add    $0x1c,%esp
  801d2b:	5b                   	pop    %ebx
  801d2c:	5e                   	pop    %esi
  801d2d:	5f                   	pop    %edi
  801d2e:	5d                   	pop    %ebp
  801d2f:	c3                   	ret    
  801d30:	bd 20 00 00 00       	mov    $0x20,%ebp
  801d35:	89 eb                	mov    %ebp,%ebx
  801d37:	29 fb                	sub    %edi,%ebx
  801d39:	89 f9                	mov    %edi,%ecx
  801d3b:	d3 e6                	shl    %cl,%esi
  801d3d:	89 c5                	mov    %eax,%ebp
  801d3f:	88 d9                	mov    %bl,%cl
  801d41:	d3 ed                	shr    %cl,%ebp
  801d43:	89 e9                	mov    %ebp,%ecx
  801d45:	09 f1                	or     %esi,%ecx
  801d47:	89 4c 24 0c          	mov    %ecx,0xc(%esp)
  801d4b:	89 f9                	mov    %edi,%ecx
  801d4d:	d3 e0                	shl    %cl,%eax
  801d4f:	89 c5                	mov    %eax,%ebp
  801d51:	89 d6                	mov    %edx,%esi
  801d53:	88 d9                	mov    %bl,%cl
  801d55:	d3 ee                	shr    %cl,%esi
  801d57:	89 f9                	mov    %edi,%ecx
  801d59:	d3 e2                	shl    %cl,%edx
  801d5b:	8b 44 24 08          	mov    0x8(%esp),%eax
  801d5f:	88 d9                	mov    %bl,%cl
  801d61:	d3 e8                	shr    %cl,%eax
  801d63:	09 c2                	or     %eax,%edx
  801d65:	89 d0                	mov    %edx,%eax
  801d67:	89 f2                	mov    %esi,%edx
  801d69:	f7 74 24 0c          	divl   0xc(%esp)
  801d6d:	89 d6                	mov    %edx,%esi
  801d6f:	89 c3                	mov    %eax,%ebx
  801d71:	f7 e5                	mul    %ebp
  801d73:	39 d6                	cmp    %edx,%esi
  801d75:	72 19                	jb     801d90 <__udivdi3+0xfc>
  801d77:	74 0b                	je     801d84 <__udivdi3+0xf0>
  801d79:	89 d8                	mov    %ebx,%eax
  801d7b:	31 ff                	xor    %edi,%edi
  801d7d:	e9 58 ff ff ff       	jmp    801cda <__udivdi3+0x46>
  801d82:	66 90                	xchg   %ax,%ax
  801d84:	8b 54 24 08          	mov    0x8(%esp),%edx
  801d88:	89 f9                	mov    %edi,%ecx
  801d8a:	d3 e2                	shl    %cl,%edx
  801d8c:	39 c2                	cmp    %eax,%edx
  801d8e:	73 e9                	jae    801d79 <__udivdi3+0xe5>
  801d90:	8d 43 ff             	lea    -0x1(%ebx),%eax
  801d93:	31 ff                	xor    %edi,%edi
  801d95:	e9 40 ff ff ff       	jmp    801cda <__udivdi3+0x46>
  801d9a:	66 90                	xchg   %ax,%ax
  801d9c:	31 c0                	xor    %eax,%eax
  801d9e:	e9 37 ff ff ff       	jmp    801cda <__udivdi3+0x46>
  801da3:	90                   	nop

00801da4 <__umoddi3>:
  801da4:	55                   	push   %ebp
  801da5:	57                   	push   %edi
  801da6:	56                   	push   %esi
  801da7:	53                   	push   %ebx
  801da8:	83 ec 1c             	sub    $0x1c,%esp
  801dab:	8b 4c 24 30          	mov    0x30(%esp),%ecx
  801daf:	8b 74 24 34          	mov    0x34(%esp),%esi
  801db3:	8b 7c 24 38          	mov    0x38(%esp),%edi
  801db7:	8b 44 24 3c          	mov    0x3c(%esp),%eax
  801dbb:	89 44 24 0c          	mov    %eax,0xc(%esp)
  801dbf:	89 4c 24 08          	mov    %ecx,0x8(%esp)
  801dc3:	89 f3                	mov    %esi,%ebx
  801dc5:	89 fa                	mov    %edi,%edx
  801dc7:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  801dcb:	89 34 24             	mov    %esi,(%esp)
  801dce:	85 c0                	test   %eax,%eax
  801dd0:	75 1a                	jne    801dec <__umoddi3+0x48>
  801dd2:	39 f7                	cmp    %esi,%edi
  801dd4:	0f 86 a2 00 00 00    	jbe    801e7c <__umoddi3+0xd8>
  801dda:	89 c8                	mov    %ecx,%eax
  801ddc:	89 f2                	mov    %esi,%edx
  801dde:	f7 f7                	div    %edi
  801de0:	89 d0                	mov    %edx,%eax
  801de2:	31 d2                	xor    %edx,%edx
  801de4:	83 c4 1c             	add    $0x1c,%esp
  801de7:	5b                   	pop    %ebx
  801de8:	5e                   	pop    %esi
  801de9:	5f                   	pop    %edi
  801dea:	5d                   	pop    %ebp
  801deb:	c3                   	ret    
  801dec:	39 f0                	cmp    %esi,%eax
  801dee:	0f 87 ac 00 00 00    	ja     801ea0 <__umoddi3+0xfc>
  801df4:	0f bd e8             	bsr    %eax,%ebp
  801df7:	83 f5 1f             	xor    $0x1f,%ebp
  801dfa:	0f 84 ac 00 00 00    	je     801eac <__umoddi3+0x108>
  801e00:	bf 20 00 00 00       	mov    $0x20,%edi
  801e05:	29 ef                	sub    %ebp,%edi
  801e07:	89 fe                	mov    %edi,%esi
  801e09:	89 7c 24 0c          	mov    %edi,0xc(%esp)
  801e0d:	89 e9                	mov    %ebp,%ecx
  801e0f:	d3 e0                	shl    %cl,%eax
  801e11:	89 d7                	mov    %edx,%edi
  801e13:	89 f1                	mov    %esi,%ecx
  801e15:	d3 ef                	shr    %cl,%edi
  801e17:	09 c7                	or     %eax,%edi
  801e19:	89 e9                	mov    %ebp,%ecx
  801e1b:	d3 e2                	shl    %cl,%edx
  801e1d:	89 14 24             	mov    %edx,(%esp)
  801e20:	89 d8                	mov    %ebx,%eax
  801e22:	d3 e0                	shl    %cl,%eax
  801e24:	89 c2                	mov    %eax,%edx
  801e26:	8b 44 24 08          	mov    0x8(%esp),%eax
  801e2a:	d3 e0                	shl    %cl,%eax
  801e2c:	89 44 24 04          	mov    %eax,0x4(%esp)
  801e30:	8b 44 24 08          	mov    0x8(%esp),%eax
  801e34:	89 f1                	mov    %esi,%ecx
  801e36:	d3 e8                	shr    %cl,%eax
  801e38:	09 d0                	or     %edx,%eax
  801e3a:	d3 eb                	shr    %cl,%ebx
  801e3c:	89 da                	mov    %ebx,%edx
  801e3e:	f7 f7                	div    %edi
  801e40:	89 d3                	mov    %edx,%ebx
  801e42:	f7 24 24             	mull   (%esp)
  801e45:	89 c6                	mov    %eax,%esi
  801e47:	89 d1                	mov    %edx,%ecx
  801e49:	39 d3                	cmp    %edx,%ebx
  801e4b:	0f 82 87 00 00 00    	jb     801ed8 <__umoddi3+0x134>
  801e51:	0f 84 91 00 00 00    	je     801ee8 <__umoddi3+0x144>
  801e57:	8b 54 24 04          	mov    0x4(%esp),%edx
  801e5b:	29 f2                	sub    %esi,%edx
  801e5d:	19 cb                	sbb    %ecx,%ebx
  801e5f:	89 d8                	mov    %ebx,%eax
  801e61:	8a 4c 24 0c          	mov    0xc(%esp),%cl
  801e65:	d3 e0                	shl    %cl,%eax
  801e67:	89 e9                	mov    %ebp,%ecx
  801e69:	d3 ea                	shr    %cl,%edx
  801e6b:	09 d0                	or     %edx,%eax
  801e6d:	89 e9                	mov    %ebp,%ecx
  801e6f:	d3 eb                	shr    %cl,%ebx
  801e71:	89 da                	mov    %ebx,%edx
  801e73:	83 c4 1c             	add    $0x1c,%esp
  801e76:	5b                   	pop    %ebx
  801e77:	5e                   	pop    %esi
  801e78:	5f                   	pop    %edi
  801e79:	5d                   	pop    %ebp
  801e7a:	c3                   	ret    
  801e7b:	90                   	nop
  801e7c:	89 fd                	mov    %edi,%ebp
  801e7e:	85 ff                	test   %edi,%edi
  801e80:	75 0b                	jne    801e8d <__umoddi3+0xe9>
  801e82:	b8 01 00 00 00       	mov    $0x1,%eax
  801e87:	31 d2                	xor    %edx,%edx
  801e89:	f7 f7                	div    %edi
  801e8b:	89 c5                	mov    %eax,%ebp
  801e8d:	89 f0                	mov    %esi,%eax
  801e8f:	31 d2                	xor    %edx,%edx
  801e91:	f7 f5                	div    %ebp
  801e93:	89 c8                	mov    %ecx,%eax
  801e95:	f7 f5                	div    %ebp
  801e97:	89 d0                	mov    %edx,%eax
  801e99:	e9 44 ff ff ff       	jmp    801de2 <__umoddi3+0x3e>
  801e9e:	66 90                	xchg   %ax,%ax
  801ea0:	89 c8                	mov    %ecx,%eax
  801ea2:	89 f2                	mov    %esi,%edx
  801ea4:	83 c4 1c             	add    $0x1c,%esp
  801ea7:	5b                   	pop    %ebx
  801ea8:	5e                   	pop    %esi
  801ea9:	5f                   	pop    %edi
  801eaa:	5d                   	pop    %ebp
  801eab:	c3                   	ret    
  801eac:	3b 04 24             	cmp    (%esp),%eax
  801eaf:	72 06                	jb     801eb7 <__umoddi3+0x113>
  801eb1:	3b 7c 24 04          	cmp    0x4(%esp),%edi
  801eb5:	77 0f                	ja     801ec6 <__umoddi3+0x122>
  801eb7:	89 f2                	mov    %esi,%edx
  801eb9:	29 f9                	sub    %edi,%ecx
  801ebb:	1b 54 24 0c          	sbb    0xc(%esp),%edx
  801ebf:	89 14 24             	mov    %edx,(%esp)
  801ec2:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  801ec6:	8b 44 24 04          	mov    0x4(%esp),%eax
  801eca:	8b 14 24             	mov    (%esp),%edx
  801ecd:	83 c4 1c             	add    $0x1c,%esp
  801ed0:	5b                   	pop    %ebx
  801ed1:	5e                   	pop    %esi
  801ed2:	5f                   	pop    %edi
  801ed3:	5d                   	pop    %ebp
  801ed4:	c3                   	ret    
  801ed5:	8d 76 00             	lea    0x0(%esi),%esi
  801ed8:	2b 04 24             	sub    (%esp),%eax
  801edb:	19 fa                	sbb    %edi,%edx
  801edd:	89 d1                	mov    %edx,%ecx
  801edf:	89 c6                	mov    %eax,%esi
  801ee1:	e9 71 ff ff ff       	jmp    801e57 <__umoddi3+0xb3>
  801ee6:	66 90                	xchg   %ax,%ax
  801ee8:	39 44 24 04          	cmp    %eax,0x4(%esp)
  801eec:	72 ea                	jb     801ed8 <__umoddi3+0x134>
  801eee:	89 d9                	mov    %ebx,%ecx
  801ef0:	e9 62 ff ff ff       	jmp    801e57 <__umoddi3+0xb3>
