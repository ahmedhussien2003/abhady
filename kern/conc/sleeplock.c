// Sleeping locks

#include "inc/types.h"
#include "inc/x86.h"
#include "inc/memlayout.h"
#include "inc/mmu.h"
#include "inc/environment_definitions.h"
#include "inc/assert.h"
#include "inc/string.h"
#include "sleeplock.h"
#include "channel.h"
#include "../cpu/cpu.h"
#include "../proc/user_environment.h"

void init_sleeplock(struct sleeplock *lk, char *name)
{
	init_channel(&(lk->chan), "sleep lock channel");
	init_spinlock(&(lk->lk), "lock of sleep lock");
	strcpy(lk->name, name);
	lk->locked = 0;
	lk->pid = 0;
}
int holding_sleeplock(struct sleeplock *lk)
{
	int r;
	acquire_spinlock(&(lk->lk));
	r = lk->locked && (lk->pid == get_cpu_proc()->env_id);
	release_spinlock(&(lk->lk));
	return r;
}
//==========================================================================

void acquire_sleeplock(struct sleeplock *lk)
{
	struct Channel *chan=&(lk->chan);
	//**38 access the channel from sleep lock
	acquire_spinlock(&(lk->lk));
	//**38 acquire gard of the lock
	while (lk->locked==1){
	sleep(chan,&(lk->lk));
	//**38 As long as the lock is locked==>sleep
	}
	lk->locked=1;
	//**38 release the gard of the lock
	release_spinlock(&(lk->lk));
}

void release_sleeplock(struct sleeplock *lk)
{
	 struct Channel *chan=&(lk->chan);
	 //**38 access the channel from sleep lock
	 struct Env_Queue *waiting_queue=&(chan->queue);
	 //**38 access the queue of channel from sleep lock
			acquire_spinlock(&(lk->lk));
			//**38 acquire gard of the lock
			lk->locked=0;
			//**38 open lock
			if(queue_size(waiting_queue)!=0)
			{
				//**38 wakeup all process on channel
						wakeup_all(chan);
			}
			//**38 release the gard of the lock
			release_spinlock(&(lk->lk));
}
