#include <inc/memlayout.h>
#include "shared_memory_manager.h"

#include <inc/mmu.h>
#include <inc/error.h>
#include <inc/string.h>
#include <inc/assert.h>
#include <inc/queue.h>
#include <inc/environment_definitions.h>

#include <kern/proc/user_environment.h>
#include <kern/trap/syscall.h>
#include "kheap.h"
#include "memory_manager.h"

//==================================================================================//
//============================== GIVEN FUNCTIONS ===================================//
//==================================================================================//
struct Share* get_share(int32 ownerID, char* name);

//===========================
// [1] INITIALIZE SHARES:
//===========================
//Initialize the list and the corresponding lock
void sharing_init()
{
#if USE_KHEAP
	LIST_INIT(&AllShares.shares_list) ;
	init_spinlock(&AllShares.shareslock, "shares lock");
#else
	panic("not handled when KERN HEAP is disabled");
#endif
}

//==============================
// [2] Get Size of Share Object:
//==============================
int getSizeOfSharedObject(int32 ownerID, char* shareName)
{
	//[PROJECT'24.MS2] DONE
	// This function should return the size of the given shared object
	// RETURN:
	//	a) If found, return size of shared object
	//	b) Else, return E_SHARED_MEM_NOT_EXISTS
	//
	struct Share* ptr_share = get_share(ownerID, shareName);
	if (ptr_share == NULL)
		return E_SHARED_MEM_NOT_EXISTS;
	else
		return ptr_share->size;

	return 0;
}

//===========================================================


//==================================================================================//
//============================ REQUIRED FUNCTIONS ==================================//
//==================================================================================//
//===========================
// [1] Create frames_storage:
//===========================
// Create the frames_storage and initialize it by 0
inline struct FrameInfo** create_frames_storage(int numOfFrames)
{
	//TODO: [PROJECT'24.MS2 - #16] [4] SHARED MEMORY - create_frames_storage()
	//COMMENT THE FOLLOWING LINE BEFORE START CODING
	//panic("create_frames_storage is not implemented yet");
	//Your Code is Here...

	if(numOfFrames==0) return NULL;

	struct FrameInfo** arrofframes=(struct FrameInfo**)kmalloc(sizeof(struct FrameInfo*) * numOfFrames);
	if (arrofframes==NULL){
		return NULL;
	}
//	for(int i=0;i<numOfFrames;i++){
//		arrofframes[i] =0;
//	}
	return arrofframes;
}

//=====================================
// [2] Alloc & Initialize Share Object:
//=====================================
//Allocates a new shared object and initialize its member
//It dynamically creates the "framesStorage"
//Return: allocatedObject (pointer to struct Share) passed by reference
struct Share* create_share(int32 ownerID, char* shareName, uint32 size, uint8 isWritable)
{
	//TODO: [PROJECT'24.MS2 - #16] [4] SHARED MEMORY - create_share()
	//COMMENT THE FOLLOWING LINE BEFORE START CODING
	//panic("create_share is not implemented yet");
	//Your Code is Here...
	ownerID &= (0x7FFFFFFF);

	//cprintf("before struct " );
	struct Share* new_shareobj=(struct Share*)kmalloc(sizeof(struct Share));
	//cprintf("after struct " );
	uint32 fixedsize = ROUNDUP(size, PAGE_SIZE);

	if (new_shareobj == NULL) {
		        return NULL;
	}

	//cprintf("undo  " );
	strcpy(new_shareobj->name, shareName);
	new_shareobj->size=size;
	new_shareobj->isWritable=isWritable;
	new_shareobj->references=1;
	//cprintf("undo  " );
	//new_shareobj->ID = (new_shareobj->ID & 0x7FFFFFFF);
	new_shareobj->ID = ownerID;
	//cprintf("access  " );
	new_shareobj->framesStorage=create_frames_storage(fixedsize /PAGE_SIZE);

	//cprintf("undo  " );
	if(new_shareobj->framesStorage==NULL){
		kfree(new_shareobj);
		return NULL;
	}
	return new_shareobj;
}


//=============================
// [3] Search for Share Object:
//=============================
//Search for the given shared object in the "shares_list"
//Return:
//	a) if found: ptr to Share object
//	b) else: NULL
struct Share* get_share(int32 ownerID, char* name)
{
//	//TODO: [PROJECT'24.MS2 - #17] [4] SHARED MEMORY - get_share()
//	//COMMENT THE FOLLOWING LINE BEFORE START CODING
//	panic("get_share is not implemented yet");
//	//Your Code is Here...
	ownerID &= (0x7FFFFFFF);
	struct Share* it = NULL;
	  acquire_spinlock(&AllShares.shareslock);
	  LIST_FOREACH(it, &AllShares.shares_list)
	  {
		if (it->ID == ownerID && strcmp(it->name, name) == 0) {
			 break;
		}

	   }
	    release_spinlock(&AllShares.shareslock);

		return it;

}


//=========================
// [4] Create Share Object:
//=========================
int createSharedObject(int32 ownerID, char* shareName, uint32 size, uint8 isWritable, void* virtual_address)
{

	//TODO: [PROJECT'24.MS2 - #19] [4] SHARED MEMORY [KERNEL SIDE] - createSharedObject()
	//COMMENT THE FOLLOWING LINE BEFORE START CODING
	//panic("createSharedObject is not implemented yet");
	//Your Code is Here...
	struct Env* myenv = get_cpu_proc(); //The calling environment
	ownerID &= (0x7FFFFFFF);

	size = ROUNDUP(size,PAGE_SIZE);
//	cprintf("0\n");
	 if (get_share(ownerID,shareName) != NULL) {
//		 cprintf("1\n");
		 	 return E_SHARED_MEM_EXISTS;
		 }
//	 cprintf("2\n");
	 struct Share* new_shared_object = create_share(ownerID, shareName, size, isWritable);
	 if (new_shared_object== NULL) {
//		 cprintf("3\n");
		 return E_NO_SHARE;
	 }


	 uint32 numofpages = ROUNDUP(size, PAGE_SIZE) / PAGE_SIZE;

//	cprintf("4\n");

	for(uint32 i =(uint32) virtual_address ; i <(uint32) virtual_address+size; i += PAGE_SIZE){
		//[1] Check if the page exists or not?
		struct FrameInfo* ptr_frame_infoo;
		//[2] Allocate new frame
		int retur = allocate_frame(&ptr_frame_infoo);
		if (retur == E_NO_MEM)
		{
			return E_NO_SHARE ;
		}

		//[3] Map the given i to the allocated frame
		retur = map_frame(myenv->env_page_directory, ptr_frame_infoo, i, PERM_WRITEABLE | PERM_USER);
		if (retur == E_NO_MEM)
		{
			//free the allocated frame
			free_frame(ptr_frame_infoo) ;
			return E_NO_SHARE ;
		}
		ptr_frame_infoo->virtualAddress = (i & 0xFFFFF000);
		new_shared_object->framesStorage[(i-(int) virtual_address)/PAGE_SIZE]=ptr_frame_infoo;

	}
	 acquire_spinlock(&(AllShares.shareslock));
	 LIST_INSERT_TAIL(&(AllShares.shares_list),new_shared_object);
	 release_spinlock(&(AllShares.shareslock));

     return new_shared_object->ID;
}


//======================
// [5] Get Share Object:
//======================
int getSharedObject(int32 ownerID, char* shareName, void* virtual_address)
{
	//TODO: [PROJECT'24.MS2 - #21] [4] SHARED MEMORY [KERNEL SIDE] - getSharedObject()
	//COMMENT THE FOLLOWING LINE BEFORE START CODING
	//panic("getSharedObject is not implemented yet");
	//Your Code is Here...
	ownerID &= (0x7FFFFFFF);
	acquire_spinlock(&(AllShares.shareslock));
	struct Env* myenv = get_cpu_proc(); //The calling environment
//    if (virtual_address == NULL || (uint32)virtual_address % PAGE_SIZE != 0)
//        {
//            panic("Invalid virtual address");
//            return -1;
//        }

	struct Share* shared_ob = get_share(ownerID, shareName);
//	cprintf("----------------(1)----------------\n");

	if (shared_ob == NULL)
	{
		release_spinlock(&(AllShares.shareslock));
		return E_SHARED_MEM_NOT_EXISTS;
	}

	uint32 numFrames = ROUNDUP(shared_ob->size, PAGE_SIZE)/ PAGE_SIZE;

//	cprintf("----------------(1)----------------\n");

	if (shared_ob->framesStorage == NULL || numFrames == 0)
	   {
		release_spinlock(&(AllShares.shareslock));
		return E_SHARED_MEM_NOT_EXISTS;
	   }
//	cprintf("----------------(2)----------------\n");

	for (uint32 i = 0; i < numFrames; i++) {
//		cprintf("----------------(3)----------------\n");

		struct FrameInfo* frame = shared_ob->framesStorage[i];

		if (frame == NULL) {
			release_spinlock(&(AllShares.shareslock));
			return E_SHARED_MEM_NOT_EXISTS;
		}
		int perm = PERM_USER;
		if (shared_ob->isWritable) {
			perm = perm |PERM_WRITEABLE;
		  }

		int res = map_frame(myenv->env_page_directory, frame,  (uint32)virtual_address + (i*PAGE_SIZE), perm);
		if (res != 0) {
			release_spinlock(&(AllShares.shareslock));
			return E_SHARED_MEM_NOT_EXISTS;
		}
	  }
//	cprintf("----------------(4)----------------\n");

	shared_ob->references++;
//	cprintf("----------------(5)----------------\n");
	release_spinlock(&(AllShares.shareslock));
	return shared_ob->ID;
}

//==================================================================================//
//============================== BONUS FUNCTIONS ===================================//
//==================================================================================//

//==========================
// [B1] Delete Share Object:
//==========================
//delete the given shared object from the "shares_list"
//it should free its framesStorage and the share object itself
void free_share(struct Share* ptrShare)
{
	//TODO: [PROJECT'24.MS2 - BONUS#4] [4] SHARED MEMORY [KERNEL SIDE] - free_share()
	//COMMENT THE FOLLOWING LINE BEFORE START CODING
	panic("free_share is not implemented yet");
	//Your Code is Here...

}
//========================
// [B2] Free Share Object:
//========================
int freeSharedObject(int32 sharedObjectID, void *startVA)
{
	//TODO: [PROJECT'24.MS2 - BONUS#4] [4] SHARED MEMORY [KERNEL SIDE] - freeSharedObject()
	//COMMENT THE FOLLOWING LINE BEFORE START CODING
	panic("freeSharedObject is not implemented yet");
	//Your Code is Here...

}
