// User-level Semaphore

#include "inc/lib.h"

struct semaphore create_semaphore(char *semaphoreName, uint32 value)
{
struct semaphore wrapper_semaphore;

struct __semdata* semdataPtr = (struct __semdata *)smalloc(semaphoreName, sizeof(struct __semdata), 1);
wrapper_semaphore.semdata  = semdataPtr;
semdataPtr->count = value;
semdataPtr->lock = 0;
strcpy(semdataPtr->name, semaphoreName);
sys_init_queue(&(semdataPtr->queue));

        return wrapper_semaphore;
    //TODO: [PROJECT'24.MS3 - #02] [2] USER-LEVEL SEMAPHORE - create_semaphore
    	//COMMENT THE FOLLOWING LINE BEFORE START CODING
    	//panic("create_semaphore is not implemented yet");
    	//Your Code is Here...
}

struct semaphore get_semaphore(int32 ownerEnvID, char* semaphoreName)
{
void* sharedSemData = sget(ownerEnvID, semaphoreName);
struct semaphore wrapper_semaphore;
wrapper_semaphore.semdata = (struct __semdata*)sharedSemData;
return wrapper_semaphore;
    //TODO: [PROJECT'24.MS3 - #03] [2] USER-LEVEL SEMAPHORE - get_semaphore
    	//COMMENT THE FOLLOWING LINE BEFORE START CODING
    	//panic("get_semaphore is not implemented yet");

	//Your Code is Here...
}
void wait_semaphore(struct semaphore sem)
{
	sys_kwait_sem(sem);
//**38
//	//TODO: [PROJECT'24.MS3 - #04] [2] USER-LEVEL SEMAPHORE - wait_semaphore
//	//COMMENT THE FOLLOWING LINE BEFORE START CODING
//	//panic("wait_semaphore is not implemented yet");
//	//Your Code is Here...
}


void signal_semaphore(struct semaphore sem)
{
	sys_ksignal_sem(sem);
//	//sys_unlock_cons();
//	//TODO: [PROJECT'24.MS3 - #05] [2] USER-LEVEL SEMAPHORE - signal_semaphore
//	//COMMENT THE FOLLOWING LINE BEFORE START CODING
//	//panic("signal_semaphore is not implemented yet");
//	//Your Code is Here...
}


int semaphore_count(struct semaphore sem)
{
	return sem.semdata->count;
}
