Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798262661;
	b=XuFY4qssZtBiuvZfoG+sC1tRZ29VhlukMbfFG5P3KQUnKYKmG6uRsfLahkZaJy7sRsPy
	 wjnasjhhO2DjJWcbGDCXMy3XyUueeBdwOzIstMApORHHukDVP2lyRc8esLmZe0DOf4HMB
	 8RJ9+TwcD2UlkXDP5WmZpx4wzXWoEm7S4noXkMnNsYNiEIsDISY2XAH/3xjOWT7kZqu+r
	 KQvem73wiC/JVa76HXq7hHI0+TCfKA2GWAgS19DXa/nLaBSIKCoqDBjeFMMaQ4YX3LtXn
	 SgQS/dM6iUIorXOpy2quN/KnhK1arMxT4DZMQsYoUj3BnCz3OG3jTcVc5HGJfx7T1vg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798262661;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=oE9V7eoP2oe6HXwos/YViETjCRvWVmrT+xIqeEHeYng=;
	b=RBu3d5QNfigxzMDRc5XRE33FYVGuxKGpGnh+oyv4vhOHIEkSwbJjYxS90ERulZEjBtkV
	 b7461wfje5oHHcnDpm14IwV2K0uD+9VvsooJqfHvnDP2iRny0aWgYkwoi8XgVZhhyup6t
	 XB4X8IcMwMMA761S50zjcwuizXJ6WuWV0ycKr+lw6gn0gsb7eLXtmMZUJEWcwBj3kFo7y
	 8wv93fJo1P52KnWZiD/HCdzBVMRBweESrKFGiiAjHZI5W+DE4fbc4Upfc2XRKNa+4kLMD
	 DujaHdpGEl/Q4/Bdpll3N7rSMu88Pax7Y7ZXJ2IOeYLogq7f0hr8BPKKd5uDJVW29OQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ff0mBAGe;
	arc=none smtp.remote-ip=74.125.82.178
Received: from mail-dy1-f178.google.com (mail-dy1-f178.google.com [74.125.82.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 86F79606A31A
	for <linux-acpi@vger.kernel.org>; Sat, 26 Dec 2026 05:24:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 86F79606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ff0mBAGe
Received: by mail-dy1-f178.google.com with SMTP id 5a478bee46e88-387486ad5abso7079293eec.0
        for <linux-acpi@vger.kernel.org>; Fri, 25 Dec 2026 21:24:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798262661; x=1798867461; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=oE9V7eoP2oe6HXwos/YViETjCRvWVmrT+xIqeEHeYng=;
        b=Ff0mBAGe1PF3WJUc6PozXYj3kDGflBcfQ4JraguSUQ2BKeGj9fVy6nmSsMIpiPhFEg
         uz20XJ3VL1mCKeRqo9AD5GiP1Wn3SYRyhyxOjTuFGsxzYyx3pmCng0NC8Jfkooq7qLyT
         cttmFYKEe7uFuWnRENQr9Nkz3dJa90D5LqtsD5a+z9+uW6kxY3letEEUQPYBj3o4nQG3
         BjbeH6xvs7k1FOEJOPu/qIw2hJIYya7TPwYt6KZsmiKiPspnZZ5u1fnyVGl8mtw1NYg6
         TMWhWlLnFIFOQo5ZVSNVo92G7uicwr6UwbPpX3V/0QDELNxxIbnWwp2lO1C16AU6nXE8
         JSwQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798262661; x=1798867461;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=oE9V7eoP2oe6HXwos/YViETjCRvWVmrT+xIqeEHeYng=;
        b=KoXwY7bfTGxvDGzVywvzODhd970am32hrxCTPi9KXtqOpkZyJQrPb+UDt7M+6t2gUw
         QM04suxuCfw5WTuicnK90b8ORT9Ijk71wxYW7SSXSQ8z8x8BI+/zy4tgAE6GIy0f8nPI
         MUBo/0+Lk2nfZRWAnVkQKMrfKYaXg3pmIDWgc4sCCqYlXWLHWmWcqLaxij4GEQiF4Rij
         SZQvxnIUSOi4f2BYwYJN1mWTmSA6hPhdnjTW8LMFmOaY4bUOm7r6oXDPEr5Qhm4DSqrd
         kmT1O0Wn/Ac48hksHwb8J88DsHWs+HyLxPhk/2mNw5M6/82lSI+ZHwzOj5qRvLl9rd/O
         ClRg==
X-Forwarded-Encrypted: i=1; AL+hErFCeX4I41vkAs96l5NvW+7rrBrfuNnv2EI85LVI680JEvxPbTQZeLWn4fDvZatmqfbk3ULwyiPQ1Df5@vger.kernel.org
X-Gm-Message-State: AB4q+uHiAReAWphcYGGd7YeoUVVg/7ZRXiHj7POhPJqwgnh6uVjsWPQ2
	zP4TQNvYeYsZWdQOpyuJq3H2XJsW6NzwjPDMRVWhbGAaS72hppTN4p/OfAJFFg==
X-Gm-Gg: AZFdTZdmi9nGYkQvseEdShcFekKIhLvcJgO1WTfqXJoQZMBESXgIR6+IAS/Zdlj/oCX
	zL3FiXnAMjcDV5FKog50+14XSPf4VcNIC4saZ9tFnrr46La36tnig8BBfh7VGKtSFU9XJo2xrN4
	MVYb6Y3qwPM1MNvj1TAMIDKrlEctBpQPdVVn7+pAZRQU6ctqCkEgD0ze1AL0JJbLsFjqS0wduS8
	Jp2nejp6/7IQmoetHesroK7Mpi4uSqQZX2avEcIPiHNIqIKexdFAkr9GNTh8qfhWtaQUuMcVZwY
	sRjgmNdJUv3kKmls0C82x08/mR8qXdofapCaSWgw2eCGKDfJOTS00zh6lFgtUaXgIhTReuBg6hj
	0gP2pPxAbL9YQNe+/eL7OFEVMz12WQYon59s7Kf+VNrl70I3gRltkriM3wlNVZwvGUHSaHfsIFT
	/gz7TSK6x0Jkgz/R//Xsk6/NwnskJQfHZLl0CcvBAdlUOPwk4sF2/QE6co0osNzz4iZ/7qnK71O
	KD1XAWIj1NwJVzJ2FMAsdBIFp8V2NEjdjDO9Re2Lv0xLWc9i+/p2Mr2yPSBc/rIkWtFIT6knSsK
	KU0SUveRCtJ5xL/g2sFPVr6MpCWz5Orhf4HV6ImZtUdmRJSfd1o/5cghNuJiigmGgtY/q7eqy0W
	mG+l8/w9KV4JPsFE9C0Pej+GRPr8fBIZC7A==
X-Received: by 2002:a05:7300:80d6:b0:387:43db:4d6 with SMTP id 5a478bee46e88-38b18345ef5mr21829972eec.5.1798262660688;
        Fri, 25 Dec 2026 21:24:20 -0800 (PST)
Received: from localhost (144.34.225.111.16clouds.com. [144.34.225.111])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d032063cdsm33305343eec.29.2026.12.25.21.24.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 21:24:20 -0800 (PST)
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
Subject: [PATCH 0/6] locking: Use compact lists for lock waiters
Date: Sat, 26 Dec 2026 13:24:10 +0800
Message-Id: <20261226052416.87131-1-jiangshanlai@gmail.com>
X-Mailer: git-send-email 2.39.5 (Apple Git-154)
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

Mutexes, rwsems and semaphores each keep a pointer to the first waiter.
The waiters form a circular doubly linked list, so the first waiter's
prev pointer gives direct access to the tail. This saves one pointer
per lock while keeping FIFO insertion cheap.

Each lock has its own code to handle an empty queue and advance the
first pointer on removal. Walking the queue in either direction also
requires detecting wraparound. Commit 0adc92b910b3 ("locking/mutex:
Fix ww_mutex wait_list operations") illustrates how easy it is to get
these details wrong.

Share that code in a compact list (clist). Its head contains a single
pointer and each entry still uses struct list_head. The sizes of the
three lock structures stay the same.

Patch 1 adds list_entry_safe() and a KUnit test. Like hlist_entry_safe()
and rb_entry_safe(), it returns NULL for a NULL node pointer. Patches
2 and 3 add clist and its tests. Patches 4 through 6 convert semaphore,
rwsem and mutex. In the mutex slow path, check whether the waiter is
first after reacquiring wait_lock, before deciding whether to request
handoff or spin.

Lai Jiangshan (6):
  list: Add list_entry_safe()
  list: Add compact lists (clist)
  list: test: Add KUnit tests for clists
  locking/semaphore: Use a clist for the waiters
  locking/rwsem: Use a clist for the waiters
  locking/mutex: Use a clist for the waiters

 Documentation/core-api/list.rst |   9 ++
 drivers/acpi/osl.c              |   2 +-
 include/linux/clist.h           | 223 ++++++++++++++++++++++++++
 include/linux/list.h            |  13 ++
 include/linux/mutex.h           |   4 +-
 include/linux/mutex_types.h     |   2 +-
 include/linux/rwsem.h           |   8 +-
 include/linux/semaphore.h       |   6 +-
 include/linux/types.h           |   4 +
 kernel/locking/mutex-debug.c    |   2 +-
 kernel/locking/mutex.c          |  51 +++---
 kernel/locking/rwsem.c          |  85 ++++------
 kernel/locking/semaphore.c      |  39 ++---
 kernel/locking/ww_mutex.h       |  27 +---
 lib/tests/list-test.c           | 266 +++++++++++++++++++++++++++++++-
 15 files changed, 586 insertions(+), 155 deletions(-)
 create mode 100644 include/linux/clist.h

-- 
2.39.5 (Apple Git-154)

