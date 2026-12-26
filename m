Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798262677;
	b=C22A4T5BRbXN1haiRtKbY2q5JgLxw6aakrz3X+vx3Sz+0rkmgyGS597umhGajlD97Txs
	 KriuiWID+n4JGd2Di06X6V/M3hmwJ4LoiUkLjx+hz0exkvV7BaccM6orriCiakZG1BQue
	 J8JIBg6NEHSU4z5sLjbouMk/ulFHf3wwFLxqAHkdjd9pJkrs8mQaIgrldWkPKivRQ54aN
	 ttwzM5oWkU9LS3SQOkeAbUTs/z1lKqj+khyMWvkLTm02XqCrryRiCF8EaN6XltkGJ20yN
	 lItcpg9yjFG95DTfgeXPdmFVSuBocUgOPNbbz0Oidg4DN0tIXkgD3uDWYdBUh1Xqwrw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798262677;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=7oJTG0P+LhutRhGmjCdSWyJyMyntC3YOXOwQ14jlcPA=;
	b=5Y2x9PFdlJeROJU2JCTh4TtEZnM7g298QN8JLUwvohRP8FSSUN1g3PwwJIe/wom0T9X9
	 S4i512bQBr4mVVuo1HKL+fwYuXRwAdg1Vq1L8zH4o34H160jz6xyjsOAxn7R9DEJNIlOk
	 4NWctbN/qoi1u69Ey3jRVYi7n8OAERMcYM/NP8/UchgxerKI1xCUimVTYSqvB5Vi+7aXf
	 DaPHS8OKp4HGUpRdABd/9DgcD6hTb1ZyXlBbUKClpRBSZqheEnIbBxR12ACACIBp/9jYI
	 tx5R/wyxKjx0gdKpO3EascYvzkv0VkfR26kJDaQP4dfLzFDrTTlL11BcGY6M7zRPqpA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YPHa9InT;
	arc=none smtp.remote-ip=209.85.214.180
Received: from mail-pl1-f180.google.com (mail-pl1-f180.google.com [209.85.214.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A9DBF606A690
	for <linux-acpi@vger.kernel.org>; Sat, 26 Dec 2026 05:24:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A9DBF606A690
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YPHa9InT
Received: by mail-pl1-f180.google.com with SMTP id d9443c01a7336-2f59f770a06so21928465ad.1
        for <linux-acpi@vger.kernel.org>; Fri, 25 Dec 2026 21:24:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798262676; x=1798867476; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7oJTG0P+LhutRhGmjCdSWyJyMyntC3YOXOwQ14jlcPA=;
        b=YPHa9InTGmVSUit+E7MGbHq7R1UCsMZi6X5Kh7ytki8ZRz1YXpUtxiKf0yc55IA7gt
         LJzXjXwIWdh2ss9caWFirYJXaOf8AoQN90snQSfJxumC5S+DoJIVTwCXPN4k5nYcLd0f
         l9wQgzxjhVj/+0WAVC51etwPTHGT1lsA0m8mdc733GNroVPTKtuCibkZMDjjj2YMz/oT
         fZwAev0EM/Hy8OHrR2awLleSVAS3+zWLPurjnbbG8XzgFxu1t1l5anvtbpXIo8Gc4k46
         hSzWgxq22J26lPUivDmvkiRhDa4mdSZYixYD8E1s+ZdumvDElWe0f7fYex4A9CYVJdhO
         WVhw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798262676; x=1798867476;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=7oJTG0P+LhutRhGmjCdSWyJyMyntC3YOXOwQ14jlcPA=;
        b=f6MWMbOQX+lhsQaWrf0D0/jXxafqzJNP+kG5avXXD4Yl5qIbkvTRx+nqEIwiM/A7Hj
         OJYBMjMZJDHvrzsx5l7qtOVbVx3ErKB9fdpns+vchlQf0YTH/eUIcEW8FpmLNYLK/qLZ
         M0zpJmiDiXqeB7BfK7Tl6QMUUoJQWJCfrel2sekMMb01lOkG8BJeGOk1oOvZqXtQcc19
         w8KyCeAM4MtTd+1/lz0I1G5Oq7hM5LdNx6f2O3wniXMsekfADpkymJhpIyy5vY16JNoo
         tEgWPDz8JnEXb+4FLq9mlXy1ZaXtNQaIcGwOdVjahFzn+IaGTuXkqR7WLbw30VfLNv2L
         l45Q==
X-Forwarded-Encrypted: i=1; AL+hErHPjVuUe8KzPrkKGswwUqURk95ljAnUHe+2qjb7ns9oDR7dJxvWOTx/J0MDUscEkoimLFB0t0/KY7+d@vger.kernel.org
X-Gm-Message-State: AB4q+uEAt2W3Lao10Y0bPRLoqNdLcqQkjUiR+T3az2fokJxcMdce+8da
	cXhCZSRlDCwHPb0+Zrva5ROnRrxQ+ojrcpfuor988eP1k/8OVht4slue
X-Gm-Gg: AZFdTZcEUqusbPoQm6SQkuy3I817RRV94jiBHq3TVbz8oQhg03nCsK1tAGxI3c5x69w
	8SlCM0IrhQAt3qwRBEL6uoiWtvMqV+uBWvdm0qJEZp600T+gVgowvIvnqD2r3sKOhoslmBHVgyW
	8rhNiQaREyiDHmt355JKUS9UI9830oKa8Dge2FqpPrIgUTKDJZmjy1ljQuDBJzjyC2eiFGsadLu
	1ODNpckiJTnr8ls1VVvXJOe5kge1ya/2BqAxE0BBmVfJqbdR+Fne0jwdQ9ZOoNLhkp+Whjwe/y1
	3r9EM9VzhAYpP2zIFAnCkSWOhBteGT4jHSUQakYb+jNKQk5vWNrxsJ1N9sv9ig/mhhIgAoq0WHF
	ej8MbvIEI+WDWYkCC00NdteRXJbjA2IWu/tOyio4q7SIOpV0Pq+jSHvqvfDXqLoQ/tMEnQ/Ra2T
	5xJWEZSVUFvFKMmOo2D6lfzOoyD/fL0BaTtcoRhLAvtOuR0KCYK/P9yxU/3pNu2n3bn2d8jXe9T
	HXfQx5uLxNdjsVlE5TqmMFl1VOKXi/tZ2taFoimBPrIV6hMKEnhBBvFp4E8A57OoC/LaAkTKvmx
	UYyZkVgr8t3WkXI4V4ig9JcCuiRaekjKS1NXtDDAcgL38ZxCMPZ89y5R2wwzlnLXC7Tvu3mkWyp
	TsDaD3wLzpm9faD5HuShWP4D/B7k+P7RWlzBolVvKG7tacpjDYy6sR3Y=
X-Received: by 2002:a17:903:298b:b0:2f7:2ea6:e6f2 with SMTP id d9443c01a7336-2f77215df75mr114950775ad.54.1798262675879;
        Fri, 25 Dec 2026 21:24:35 -0800 (PST)
Received: from localhost (144.34.225.111.16clouds.com. [144.34.225.111])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f75509fb9bsm108555025ad.34.2026.12.25.21.24.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 21:24:35 -0800 (PST)
From: Lai Jiangshan <jiangshanlai@gmail.com>
To: Peter Zijlstra <peterz@infradead.org>,
	Ingo Molnar <mingo@redhat.com>,
	Will Deacon <will@kernel.org>,
	Boqun Feng <boqun@kernel.org>
Cc: Waiman Long <longman@redhat.com>,
	Matthew Wilcox <willy@infradead.org>,
	David Gow <david@davidgow.net>,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	"Rafael J. Wysocki" <rafael@kernel.org>,
	Len Brown <lenb@kernel.org>,
	linux-kernel@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	kunit-dev@googlegroups.com,
	linux-doc@vger.kernel.org,
	linux-acpi@vger.kernel.org,
	Lai Jiangshan <jiangshan.ljs@antgroup.com>
Subject: [PATCH 5/6] locking/rwsem: Use a clist for the waiters
Date: Sat, 26 Dec 2026 13:24:15 +0800
Message-Id: <20261226052416.87131-6-jiangshanlai@gmail.com>
X-Mailer: git-send-email 2.39.5 (Apple Git-154)
In-Reply-To: <20261226052416.87131-1-jiangshanlai@gmail.com>
References: <20261226052416.87131-1-jiangshanlai@gmail.com>
X-Mailing-List: linux-acpi@vger.kernel.org
List-Id: <linux-acpi.vger.kernel.org>
List-Post: <mailto:linux-acpi@vger.kernel.org>
List-Help: <mailto:linux-acpi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-acpi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-acpi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-acpi+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

From: Lai Jiangshan <jiangshan.ljs@antgroup.com>

struct rw_semaphore points to its first waiter, and the waiters are
linked into a circular list without a head. The slow paths open code the
handling of that list.

This is the layout of a compact list (clist). Replace the first_waiter
pointer with a struct clist_head and use the clist functions instead of
the open coded list handling. The list head gets back the name wait_list
which it had before commit 1ea4b473504b ("locking/rwsem: Remove the
list_head from struct rw_semaphore"), and rwsem_first_waiter() comes
back as well. __rwsem_del_waiter() and next_waiter() are no longer
needed. The size of struct rw_semaphore does not change.

rwsem_mark_wake() moved a reader to the local wake list with
list_move_tail() and then fixed up sem->first_waiter. It now removes the
reader with clist_del(), which does that fixup, and adds it to the wake
list with list_add_tail().

rwsem_down_write_slowpath() now queues the waiter first and then checks
whether it became the first waiter, as it did before that commit.

clist_del() poisons the list pointers of every waiter it removes, while
the open coded version left the last waiter linked to itself. Nothing
uses the list pointers of a waiter after it has been removed from the
wait list, other than to link it into the local wake list.

No functional change intended.

Signed-off-by: Lai Jiangshan <jiangshan.ljs@antgroup.com>
---
 include/linux/rwsem.h  |  8 ++--
 kernel/locking/rwsem.c | 85 ++++++++++++++----------------------------
 2 files changed, 31 insertions(+), 62 deletions(-)

diff --git a/include/linux/rwsem.h b/include/linux/rwsem.h
index 6a1a7bae5f811..db133b82ada5e 100644
--- a/include/linux/rwsem.h
+++ b/include/linux/rwsem.h
@@ -11,7 +11,7 @@
 #include <linux/linkage.h>
 
 #include <linux/types.h>
-#include <linux/list.h>
+#include <linux/clist.h>
 #include <linux/spinlock.h>
 #include <linux/atomic.h>
 #include <linux/err.h>
@@ -57,7 +57,7 @@ context_lock_struct(rw_semaphore) {
 	struct optimistic_spin_queue osq; /* spinner MCS lock */
 #endif
 	raw_spinlock_t wait_lock;
-	struct rwsem_waiter *first_waiter __guarded_by(&wait_lock);
+	struct clist_head wait_list __guarded_by(&wait_lock);
 #ifdef CONFIG_DEBUG_RWSEMS
 	void *magic;
 #endif
@@ -106,7 +106,7 @@ static inline void rwsem_assert_held_write_nolockdep(const struct rw_semaphore *
 	  .owner = ATOMIC_LONG_INIT(0),				\
 	  __RWSEM_OPT_INIT(name)				\
 	  .wait_lock = __RAW_SPIN_LOCK_UNLOCKED(name.wait_lock),\
-	  .first_waiter = NULL,					\
+	  .wait_list = CLIST_HEAD_INIT,			\
 	  __RWSEM_DEBUG_INIT(name)				\
 	  __RWSEM_DEP_MAP_INIT(name) }
 
@@ -131,7 +131,7 @@ do {								\
  */
 static inline bool rwsem_is_contended(struct rw_semaphore *sem)
 {
-	return data_race(sem->first_waiter != NULL);
+	return data_race(!clist_empty(&sem->wait_list));
 }
 
 #if defined(CONFIG_DEBUG_RWSEMS) || defined(CONFIG_DETECT_HUNG_TASK_BLOCKER)
diff --git a/kernel/locking/rwsem.c b/kernel/locking/rwsem.c
index 828b271f8b5d3..329932f97d505 100644
--- a/kernel/locking/rwsem.c
+++ b/kernel/locking/rwsem.c
@@ -324,7 +324,7 @@ void __init_rwsem(struct rw_semaphore *sem, const char *name,
 	atomic_long_set(&sem->count, RWSEM_UNLOCKED_VALUE);
 	atomic_long_set(&sem->owner, 0L);
 	scoped_guard (raw_spinlock_init, &sem->wait_lock) {
-		sem->first_waiter = NULL;
+		INIT_CLIST_HEAD(&sem->wait_list);
 	}
 #ifdef CONFIG_RWSEM_SPIN_ON_OWNER
 	osq_lock_init(&sem->osq);
@@ -345,6 +345,12 @@ struct rwsem_waiter {
 	bool handoff_set;
 };
 
+static inline struct rwsem_waiter *rwsem_first_waiter(struct rw_semaphore *sem)
+	__must_hold(&sem->wait_lock)
+{
+	return clist_first_entry(&sem->wait_list, struct rwsem_waiter, list);
+}
+
 enum rwsem_wake_type {
 	RWSEM_WAKE_ANY,		/* Wake whatever's at head of wait list */
 	RWSEM_WAKE_READERS,	/* Wake readers only */
@@ -366,24 +372,6 @@ enum rwsem_wake_type {
  */
 #define MAX_READERS_WAKEUP	0x100
 
-static inline
-bool __rwsem_del_waiter(struct rw_semaphore *sem, struct rwsem_waiter *waiter)
-	__must_hold(&sem->wait_lock)
-{
-	if (list_empty(&waiter->list)) {
-		sem->first_waiter = NULL;
-		return false;
-	}
-
-	if (sem->first_waiter == waiter) {
-		sem->first_waiter = list_first_entry(&waiter->list,
-						     struct rwsem_waiter, list);
-	}
-	list_del(&waiter->list);
-
-	return true;
-}
-
 /*
  * Remove a waiter from the wait_list and clear flags.
  *
@@ -396,24 +384,13 @@ static inline bool
 rwsem_del_waiter(struct rw_semaphore *sem, struct rwsem_waiter *waiter)
 {
 	lockdep_assert_held(&sem->wait_lock);
-	if (__rwsem_del_waiter(sem, waiter))
+	clist_del(&waiter->list, &sem->wait_list);
+	if (!clist_empty(&sem->wait_list))
 		return true;
 	atomic_long_andnot(RWSEM_FLAG_HANDOFF | RWSEM_FLAG_WAITERS, &sem->count);
 	return false;
 }
 
-static inline
-struct rwsem_waiter *next_waiter(const struct rw_semaphore *sem,
-				 const struct rwsem_waiter *waiter)
-	__must_hold(&sem->wait_lock)
-{
-	struct rwsem_waiter *next = list_first_entry(&waiter->list,
-						     struct rwsem_waiter, list);
-	if (next == sem->first_waiter)
-		return NULL;
-	return next;
-}
-
 /*
  * handle the lock release when processes blocked on it that can now run
  * - if we come here from up_xxxx(), then the RWSEM_FLAG_WAITERS bit must
@@ -442,7 +419,7 @@ static void rwsem_mark_wake(struct rw_semaphore *sem,
 	 * Take a peek at the queue head waiter such that we can determine
 	 * the wakeup(s) to perform.
 	 */
-	waiter = sem->first_waiter;
+	waiter = rwsem_first_waiter(sem);
 
 	if (waiter->type == RWSEM_WAITING_FOR_WRITE) {
 		if (wake_type == RWSEM_WAKE_ANY) {
@@ -528,14 +505,13 @@ static void rwsem_mark_wake(struct rw_semaphore *sem,
 	 */
 	INIT_LIST_HEAD(&wlist);
 	do {
-		next = next_waiter(sem, waiter);
+		next = clist_next_entry(waiter, &sem->wait_list, list);
 		if (waiter->type == RWSEM_WAITING_FOR_WRITE)
 			continue;
 
 		woken++;
-		list_move_tail(&waiter->list, &wlist);
-		if (sem->first_waiter == waiter)
-			sem->first_waiter = next;
+		clist_del(&waiter->list, &sem->wait_list);
+		list_add_tail(&waiter->list, &wlist);
 
 		/*
 		 * Limit # of readers that can be woken up per wakeup call.
@@ -548,9 +524,9 @@ static void rwsem_mark_wake(struct rw_semaphore *sem,
 	lockevent_cond_inc(rwsem_wake_reader, woken);
 
 	oldcount = atomic_long_read(&sem->count);
-	if (!sem->first_waiter) {
+	if (clist_empty(&sem->wait_list)) {
 		/*
-		 * Combined with list_move_tail() above, this implies
+		 * Combined with clist_del() above, this implies
 		 * rwsem_del_waiter().
 		 */
 		adjustment -= RWSEM_FLAG_WAITERS;
@@ -601,7 +577,7 @@ rwsem_del_wake_waiter(struct rw_semaphore *sem, struct rwsem_waiter *waiter,
 		      struct wake_q_head *wake_q)
 		      __releases(&sem->wait_lock)
 {
-	bool first = sem->first_waiter == waiter;
+	bool first = clist_is_first(&waiter->list, &sem->wait_list);
 
 	wake_q_init(wake_q);
 
@@ -628,7 +604,7 @@ static inline bool rwsem_try_write_lock(struct rw_semaphore *sem,
 					struct rwsem_waiter *waiter)
 	__must_hold(&sem->wait_lock)
 {
-	struct rwsem_waiter *first = sem->first_waiter;
+	struct rwsem_waiter *first = rwsem_first_waiter(sem);
 	long count, new;
 
 	lockdep_assert_held(&sem->wait_lock);
@@ -664,7 +640,7 @@ static inline bool rwsem_try_write_lock(struct rw_semaphore *sem,
 			new |= RWSEM_WRITER_LOCKED;
 			new &= ~RWSEM_FLAG_HANDOFF;
 
-			if (list_empty(&first->list))
+			if (clist_is_singular(&sem->wait_list))
 				new &= ~RWSEM_FLAG_WAITERS;
 		}
 	} while (!atomic_long_try_cmpxchg_acquire(&sem->count, &count, new));
@@ -684,7 +660,7 @@ static inline bool rwsem_try_write_lock(struct rw_semaphore *sem,
 	 * Have rwsem_try_write_lock() fully imply rwsem_del_waiter() on
 	 * success.
 	 */
-	__rwsem_del_waiter(sem, waiter);
+	clist_del(&waiter->list, &sem->wait_list);
 
 	rwsem_set_owner(sem);
 	return true;
@@ -1038,7 +1014,7 @@ rwsem_down_read_slowpath(struct rw_semaphore *sem, long count, unsigned int stat
 
 		if ((rcnt == 1) && (count & RWSEM_FLAG_WAITERS)) {
 			raw_spin_lock_irq(&sem->wait_lock);
-			first = sem->first_waiter;
+			first = rwsem_first_waiter(sem);
 			/*
 			 * If a reader last held this lock, let a queued writer
 			 * take precedence to avoid writer starvation.
@@ -1069,8 +1045,7 @@ rwsem_down_read_slowpath(struct rw_semaphore *sem, long count, unsigned int stat
 	waiter.timeout = jiffies + RWSEM_WAIT_TIMEOUT;
 	waiter.handoff_set = false;
 
-	first = sem->first_waiter;
-	if (!first) {
+	if (clist_empty(&sem->wait_list)) {
 		/*
 		 * In case the wait queue is empty and the lock isn't owned
 		 * by a writer, this reader can exit the slowpath and return
@@ -1086,11 +1061,8 @@ rwsem_down_read_slowpath(struct rw_semaphore *sem, long count, unsigned int stat
 			return sem;
 		}
 		adjustment += RWSEM_FLAG_WAITERS;
-		INIT_LIST_HEAD(&waiter.list);
-		sem->first_waiter = &waiter;
-	} else {
-		list_add_tail(&waiter.list, &first->list);
 	}
+	clist_add_tail(&waiter.list, &sem->wait_list);
 
 	/* we're now waiting on the lock, but no longer actively locking */
 	count = atomic_long_add_return(adjustment, &sem->count);
@@ -1148,7 +1120,7 @@ rwsem_down_read_slowpath(struct rw_semaphore *sem, long count, unsigned int stat
 static struct rw_semaphore __sched *
 rwsem_down_write_slowpath(struct rw_semaphore *sem, int state)
 {
-	struct rwsem_waiter waiter, *first;
+	struct rwsem_waiter waiter;
 	DEFINE_WAKE_Q(wake_q);
 
 	/* do optimistic spinning and steal lock if possible */
@@ -1168,9 +1140,8 @@ rwsem_down_write_slowpath(struct rw_semaphore *sem, int state)
 
 	raw_spin_lock_irq(&sem->wait_lock);
 
-	first = sem->first_waiter;
-	if (first) {
-		list_add_tail(&waiter.list, &first->list);
+	clist_add_tail(&waiter.list, &sem->wait_list);
+	if (!clist_is_first(&waiter.list, &sem->wait_list)) {
 		rwsem_cond_wake_waiter(sem, atomic_long_read(&sem->count),
 				       &wake_q);
 		if (!wake_q_empty(&wake_q)) {
@@ -1183,8 +1154,6 @@ rwsem_down_write_slowpath(struct rw_semaphore *sem, int state)
 			raw_spin_lock_irq(&sem->wait_lock);
 		}
 	} else {
-		INIT_LIST_HEAD(&waiter.list);
-		sem->first_waiter = &waiter;
 		atomic_long_or(RWSEM_FLAG_WAITERS, &sem->count);
 	}
 
@@ -1258,7 +1227,7 @@ static struct rw_semaphore *rwsem_wake(struct rw_semaphore *sem)
 
 	raw_spin_lock_irqsave(&sem->wait_lock, flags);
 
-	if (sem->first_waiter)
+	if (!clist_empty(&sem->wait_list))
 		rwsem_mark_wake(sem, RWSEM_WAKE_ANY, &wake_q);
 
 	raw_spin_unlock_irqrestore(&sem->wait_lock, flags);
@@ -1279,7 +1248,7 @@ static struct rw_semaphore *rwsem_downgrade_wake(struct rw_semaphore *sem)
 
 	raw_spin_lock_irqsave(&sem->wait_lock, flags);
 
-	if (sem->first_waiter)
+	if (!clist_empty(&sem->wait_list))
 		rwsem_mark_wake(sem, RWSEM_WAKE_READ_OWNED, &wake_q);
 
 	raw_spin_unlock_irqrestore(&sem->wait_lock, flags);
-- 
2.39.5 (Apple Git-154)

