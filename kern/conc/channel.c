/*
 * channel.c
 *
 *  Created on: Sep 22, 2024
 *      Author: HP
 */
#include "channel.h"
#include <kern/proc/user_environment.h>
#include <kern/cpu/sched.h>
#include <inc/string.h>
#include <inc/disk.h>

//===============================
// 1) INITIALIZE THE CHANNEL:
//===============================
// initialize its lock & queue
void init_channel(struct Channel *chan, char *name)
{
	strcpy(chan->name, name);
	init_queue(&(chan->queue));
}

//===============================
// 2) SLEEP ON A GIVEN CHANNEL:
//===============================
// Atomically release lock and sleep on chan.
// Reacquires lock when awakened.
// Ref: xv6-x86 OS code
void sleep(struct Channel *chan, struct spinlock *lk)
{
	acquire_spinlock(&ProcessQueues.qlock);
	//**38 close process queue to organize the exiting processes it is a must
	release_spinlock(lk);
	//**38 open lock to get the current process and take another
	struct Env* get_cpu_proc();
	//**38 get current process on cpu
	enqueue(&(chan->queue),get_cpu_proc());
	//**38 add the current process in waiting queue on channel
	get_cpu_proc()->env_status=ENV_BLOCKED;
	//**38 state current process to be blocked

	sched();
	//**38 sched the next process in ready queue to be excuted

	acquire_spinlock(lk);
	//**38 close lock after entering the next process to the cpu
	release_spinlock(&ProcessQueues.qlock);
	//**38 open the process queue lock after completing
}

//==================================================
// 3) WAKEUP ONE BLOCKED PROCESS ON A GIVEN CHANNEL:
//==================================================
// Wake up ONE process sleeping on chan.
// The qlock must be held.
// Ref: xv6-x86 OS code
// chan MUST be of type "struct Env_Queue" to hold the blocked processes
void wakeup_one(struct Channel *chan)

{
 	acquire_spinlock(&ProcessQueues.qlock);
 	//**38 close process queue to organize the exiting processes it is a must
	struct Env_Queue *var=&(chan->queue);
	//**38 access the waiting queue on channel
	struct Env *firstprocess =dequeue(var);
//**38 return the first process in waiting queue on channel and store it in firstprocess
	if(firstprocess!=NULL){
		sched_insert_ready0(firstprocess);
		//**38 this func add the process in the ready queue
		release_spinlock(&ProcessQueues.qlock);
		//**38 we must open process queue after the operation ended
	}

}

//====================================================
// 4) WAKEUP ALL BLOCKED PROCESSES ON A GIVEN CHANNEL:
//====================================================
// Wake up all processes sleeping on chan.
// The queues lock must be held.
// Ref: xv6-x86 OS code
// chan MUST be of type "struct Env_Queue" to hold the blocked processes

void wakeup_all(struct Channel *chan)
{
	//**38 access the waiting queue on channel
	struct Env_Queue *waiting_queue=&(chan->queue);
    //**38 loop on queue size and wakeup all processes
	while(queue_size(waiting_queue)!=0){
		wakeup_one(chan);
	}
	//	for (int i = 1; i < queue_size(waiting_queue); i++){
	//		wakeup_one(chan);
	//	}

}

