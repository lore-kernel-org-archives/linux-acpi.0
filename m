Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798262673;
	b=GkstlP87qW8DK0efY/4iZ7FC7Hvj+kPMkTPLRbMddeqKJISNpYCH3DOtsezb2RMzi+r4
	 IsAKdeVdjnhsQQuVUJtkV1/T6f7AAsV8pj45H1q8UBdJRQNBpo231KIuTJ+hKJDrut/yx
	 MOeyueaXdwvsk+hYJvnCkPQsy3Nc3mJwl1NWmLULAtQTFhB9oEl62p0/ECHzuLzmATWj2
	 0rRdH1spskJ4CsduseMYwLrqhzPhAQAz0QUTZDgrCB8x9PKGVpmGSoIW8S/cL7pUV3xNw
	 dhvp8wFbpCmXwgJgrnhzOm4MSJklYZEhha/yshM1taFRtGHaAmKTYuJT7ciAKE+bemQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798262673;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=IzeCOhpB6VkkWja3AQF4eH5TTVAueL0syG51fe0WSuw=;
	b=rCGaEGJkxSrT/ErfHoTUVUSwVUeEl4gaTHHnN/kIwvyg/Ekwl7bAwfBT4f1EX+xgJswf
	 z0xFUb7huCZ+QeyRvwjmoTD4II3vZIxJSgGKsR1764HNU6Q5Q0EVQLbc5hluiDLC4xUeh
	 kcdmEZFIz7uf7SI9J88bpIVJifSGQKM56HCo8RqFURuNs2v9l/hLBgmqAQ+MDYAAMO8yZ
	 cC992zrxKRXrg1v2Y1gl0EeQCTkQZGxki2+tmYbZtsZdkqN/xDbZQLXiASSOwW2dB9wgK
	 yIpRNHM8jXAMOovSqoQNshZsm6Q7p/YIBq1OdeIPWXMjeL2NG92XwSHzo+N0K2P9ueg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qGzkTo+9;
	arc=none smtp.remote-ip=209.85.216.50
Received: from mail-pj1-f50.google.com (mail-pj1-f50.google.com [209.85.216.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 54DA8606A334
	for <linux-acpi@vger.kernel.org>; Sat, 26 Dec 2026 05:24:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 54DA8606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qGzkTo+9
Received: by mail-pj1-f50.google.com with SMTP id 98e67ed59e1d1-3bbd771b6edso1392924a91.3
        for <linux-acpi@vger.kernel.org>; Fri, 25 Dec 2026 21:24:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798262673; x=1798867473; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IzeCOhpB6VkkWja3AQF4eH5TTVAueL0syG51fe0WSuw=;
        b=qGzkTo+9I6+JH126kMMicXt2xll2u60Hn3E6wRHlzdERz47CHnF+UGluH+NXwnA2pt
         jkFRSJkEsKYPVLlPMk9nihHwytkkPiP5PUSdARouahqx1kaMFp2W7WF79p0yS0/lwULM
         x82Ir9UX1gaqGQ58RU4E382NdMQGAWiY1Dq8Ps9w5KVhYaSumRlmLzpIJOi+5J+fMQAx
         aVCuN3PWFHlq9L885a3jVNqg9OBRxUZHKW+nkrNh+MR77rZLcBwHByCKM/1p87tlMYa8
         nZa4MHCqa8vyysnc4WNO/wfqNJRRR1K5M7rrfQsQJrGl4Uu+vVHPMfEuvWiRb6MKrToT
         HsEw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798262673; x=1798867473;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=IzeCOhpB6VkkWja3AQF4eH5TTVAueL0syG51fe0WSuw=;
        b=l5TuiAL2QN7LUinFI4s+rg+41U61ePSjr/ooR5FZ0DoHJKqbU3ItPC/O2BhAFrLy4c
         9Qp4aWLjUPBxcUGU+diYmwdG45TrYjUgHjrD7hvMK2rOIPPHXycR+R08bXuSVzjePGfJ
         dpVz//VnmKUdB70UKJZ2cJ4NsafRXLPJk3eMb0gaY7ZYJWx+4dQ09bb1YtBI2HibLb0v
         KiFS0dVXrCXbNDMSsV9XF69Z8Uen/Ju9xwvSHtqDoo3ly0vU762zjZ8ldtWKRwEyjLdK
         saqAxcqMIYR+IoEyWATZ6oVXssWmY4UGaz6yfEuwW8qyywQjeKyVhisLzclP06atWT7X
         cOtg==
X-Forwarded-Encrypted: i=1; AL+hErFpguNqgbJcMz51RSP2ju9uEKFl6IwC6qFd8GISYhFikQrFitH4kXlj4MAwI8BR4SKBnHQtGJ3+QsfD@vger.kernel.org
X-Gm-Message-State: AB4q+uGN9KY/FSD7VmacUyVFC3i0vLf2q15Wnmlth48M597LJ41U4hCE
	sRKJEDZTEywZQ+wBg1/4lUQBG0X9VgasqUNc/mHcUp2p/jbRgGAvVgFY
X-Gm-Gg: AZFdTZdODywo8OCoARWgKJ7Cko/dm5LXOSs5/Kn8p87vSRVKoUUvLQroYVOZ+0WXH7m
	pURipkOhiaQrNAcfLzM6wZj5MQzwuGPjATR5+XAT/wXyXYzFEWGPGDYQCQCSfQetZzN0jDeb3NZ
	7V0LxF229S7U6LDciigbFBHRLW/Mp0XJQoBO4TZzZAB14C/4iqB7dfXIaVpe3uBJC3vyJg5o8R2
	vo7Par9+qco6a0cOE4/gZzF/OYAfy3e4qiCMPJf9bGW7qjpm1N759BgENfYXRmixYFShYZFs9j4
	52IJaclxyvXmWaviQhnURnW4sNqoMMtcEbYjPZKfhuYeDlrSOAQ1Hiz1DZwlBtdX3Re2J9tGwts
	2sz2aysIVsMZKK0Fs4cSClSMPqsTAaoskzObKK9vBSQd0EoRZ0xM073vFEb++lxjppXDk6k2lsf
	AdevirljaIs7eIlYGnxB5GGbWFfju0sdWvmZSOC/swD9Wk2dlE7AhIvgp6kv7fvnicg9LujCtmN
	/vBKMFAezEJf8UlJHOMi+weSzs3QXELuetRSFvVFN2qV+7Q6h1rXiN0OFmV5/F3hu5XsXGQ+Hgw
	7BLsTLm6BKD8rp9hNJ8V67ERH1xYYniCUkyD6sp4ftlqCV4L+raoTYrgTkfWdAjIqlEmuEQ0CKo
	eBbGXJ4xcWOuGZM6I1HY+cumlmGyH2r6oPA==
X-Received: by 2002:a17:90a:d88c:b0:3b9:5cd4:1ecd with SMTP id 98e67ed59e1d1-3bbbb456e37mr10641593a91.37.1798262672779;
        Fri, 25 Dec 2026 21:24:32 -0800 (PST)
Received: from localhost (144.34.225.111.16clouds.com. [144.34.225.111])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb6f38fab0sm30627990a91.1.2026.12.25.21.24.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 21:24:32 -0800 (PST)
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
Subject: [PATCH 4/6] locking/semaphore: Use a clist for the waiters
Date: Sat, 26 Dec 2026 13:24:14 +0800
Message-Id: <20261226052416.87131-5-jiangshanlai@gmail.com>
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

struct semaphore points to its first waiter, and the waiters are linked
into a circular list without a head. down() and up() open code the
handling of that list.

This is the layout of a compact list (clist). Replace the first_waiter
pointer with a struct clist_head and use the clist functions instead of
the open coded list handling. The list head gets back the name wait_list
which it had before commit b9bdd4b68404 ("locking/semaphore: Remove the
list_head from struct semaphore"). The size of struct semaphore does not
change.

clist_del() poisons the list pointers of every waiter it removes, while
the open coded version left the last waiter linked to itself. Nothing
uses the list pointers of a waiter after it has been removed.

No functional change intended.

Signed-off-by: Lai Jiangshan <jiangshan.ljs@antgroup.com>
---
 drivers/acpi/osl.c         |  2 +-
 include/linux/semaphore.h  |  6 +++---
 kernel/locking/semaphore.c | 39 ++++++++++----------------------------
 3 files changed, 14 insertions(+), 33 deletions(-)

diff --git a/drivers/acpi/osl.c b/drivers/acpi/osl.c
index 5b7aefb48eeb0..0ee5f222fe862 100644
--- a/drivers/acpi/osl.c
+++ b/drivers/acpi/osl.c
@@ -1263,7 +1263,7 @@ acpi_status acpi_os_delete_semaphore(acpi_handle handle)
 
 	ACPI_DEBUG_PRINT((ACPI_DB_MUTEX, "Deleting semaphore[%p].\n", handle));
 
-	BUG_ON(sem->first_waiter);
+	BUG_ON(!clist_empty(&sem->wait_list));
 	kfree(sem);
 	sem = NULL;
 
diff --git a/include/linux/semaphore.h b/include/linux/semaphore.h
index a4c8651ef0217..012b1839a7512 100644
--- a/include/linux/semaphore.h
+++ b/include/linux/semaphore.h
@@ -8,14 +8,14 @@
 #ifndef __LINUX_SEMAPHORE_H
 #define __LINUX_SEMAPHORE_H
 
-#include <linux/list.h>
+#include <linux/clist.h>
 #include <linux/spinlock.h>
 
 /* Please don't access any members of this structure directly */
 struct semaphore {
 	raw_spinlock_t		lock;
 	unsigned int		count;
-	struct semaphore_waiter *first_waiter;
+	struct clist_head	wait_list;
 
 #ifdef CONFIG_DETECT_HUNG_TASK_BLOCKER
 	unsigned long		last_holder;
@@ -33,7 +33,7 @@ struct semaphore {
 {									\
 	.lock		= __RAW_SPIN_LOCK_UNLOCKED((name).lock),	\
 	.count		= n,						\
-	.first_waiter	= NULL						\
+	.wait_list	= CLIST_HEAD_INIT				\
 	__LAST_HOLDER_SEMAPHORE_INITIALIZER				\
 }
 
diff --git a/kernel/locking/semaphore.c b/kernel/locking/semaphore.c
index 233730c259330..43bf319122f69 100644
--- a/kernel/locking/semaphore.c
+++ b/kernel/locking/semaphore.c
@@ -226,7 +226,7 @@ void __sched up(struct semaphore *sem)
 
 	hung_task_sem_clear_if_holder(sem);
 
-	if (likely(!sem->first_waiter))
+	if (likely(clist_empty(&sem->wait_list)))
 		sem->count++;
 	else
 		__up(sem, &wake_q);
@@ -248,21 +248,6 @@ struct semaphore_waiter {
 	bool up;
 };
 
-static inline
-void sem_del_waiter(struct semaphore *sem, struct semaphore_waiter *waiter)
-{
-	if (list_empty(&waiter->list)) {
-		sem->first_waiter = NULL;
-		return;
-	}
-
-	if (sem->first_waiter == waiter) {
-		sem->first_waiter = list_first_entry(&waiter->list,
-						     struct semaphore_waiter, list);
-	}
-	list_del(&waiter->list);
-}
-
 /*
  * Because this function is inlined, the 'state' parameter will be
  * constant, and thus optimised away by the compiler.  Likewise the
@@ -271,15 +256,9 @@ void sem_del_waiter(struct semaphore *sem, struct semaphore_waiter *waiter)
 static inline int __sched ___down_common(struct semaphore *sem, long state,
 								long timeout)
 {
-	struct semaphore_waiter waiter, *first;
-
-	first = sem->first_waiter;
-	if (first) {
-		list_add_tail(&waiter.list, &first->list);
-	} else {
-		INIT_LIST_HEAD(&waiter.list);
-		sem->first_waiter = &waiter;
-	}
+	struct semaphore_waiter waiter;
+
+	clist_add_tail(&waiter.list, &sem->wait_list);
 	waiter.task = current;
 	waiter.up = false;
 
@@ -299,11 +278,11 @@ static inline int __sched ___down_common(struct semaphore *sem, long state,
 	}
 
  timed_out:
-	sem_del_waiter(sem, &waiter);
+	clist_del(&waiter.list, &sem->wait_list);
 	return -ETIME;
 
  interrupted:
-	sem_del_waiter(sem, &waiter);
+	clist_del(&waiter.list, &sem->wait_list);
 	return -EINTR;
 }
 
@@ -346,9 +325,11 @@ static noinline int __sched __down_timeout(struct semaphore *sem, long timeout)
 static noinline void __sched __up(struct semaphore *sem,
 				  struct wake_q_head *wake_q)
 {
-	struct semaphore_waiter *waiter = sem->first_waiter;
+	struct semaphore_waiter *waiter;
 
-	sem_del_waiter(sem, waiter);
+	waiter = clist_first_entry(&sem->wait_list, struct semaphore_waiter,
+				   list);
+	clist_del(&waiter->list, &sem->wait_list);
 	waiter->up = true;
 	wake_q_add(wake_q, waiter->task);
 }
-- 
2.39.5 (Apple Git-154)

