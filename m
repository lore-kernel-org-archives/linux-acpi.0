Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798262665;
	b=qXyhg2jzZwM9EgnioZxRJpcHqR5qq4+kF9PLMRin2elkGFwEd7bb7uvNweFRhka5BKxb
	 U8o0CUQOlAtHreS665Z93hEj1pILz8QzWM4A0e+fOzq0ZKj45f7O8pc6T1vtLrWj3jgaC
	 clDb+li3o3IxXxYwY1k9tUipZnEBWntU2vE5lcMy3Ww18H+nVglKEH0IJRaqm2Hm61mmH
	 vjvgMb7CAdOzu096OwSjHz+IXcNTA4a9MmPCSh3Nn9ji0hZTaJQ60v6FxF0oGPpdFCIQj
	 ukqAHTnYW+DoV1MzNejAAQ6Xn4Z5Qon5hOi8EHGWrff1Uypv7Alkn+7iOPTs/15QQnA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798262665;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=T4hvroXDSdBlDkZOEtRIaog+EhrA6TLrrpako2YKym8=;
	b=cRZNhRxJy0anTUewZwuN5UQjzYRIyioga9fUhV+TV4Xj4Y2ljS/2GZcmqb/AMTZbOY8M
	 y28NVNz1fkd0N7FTtA5SBRPBJUWOhkxsdDDKaHOzl9uAxwMlLc3NvPkwHgQ8hN8XkCkC0
	 aB9dksO+HMjnmB3E+WwApwyXRW6EHLMIEDxMK0ER3GEIJbxfxvgAf05B3PpW8S2YfmJ60
	 BIxhGNb39kWJfsa32E9PjS8f+VgvSni9PZQAfkyeUZg1L0JWzfaiQjjTD1/fmp3sMmRRf
	 kM5y8BLjOPEOofTBLPEbFPUOQ6+MVcHx352l0pUzzHgQNlMjwqHXozdj4f/W0ANKHFQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=J4+6actQ;
	arc=none smtp.remote-ip=209.85.215.177
Received: from mail-pg1-f177.google.com (mail-pg1-f177.google.com [209.85.215.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6E499606A33E
	for <linux-acpi@vger.kernel.org>; Sat, 26 Dec 2026 05:24:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6E499606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=J4+6actQ
Received: by mail-pg1-f177.google.com with SMTP id 41be03b00d2f7-cd61cef87f1so1606412a12.0
        for <linux-acpi@vger.kernel.org>; Fri, 25 Dec 2026 21:24:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798262664; x=1798867464; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=T4hvroXDSdBlDkZOEtRIaog+EhrA6TLrrpako2YKym8=;
        b=J4+6actQOir27dQxJfIsTJsaECaAzGSUAQXC//5GbZWk2ccFdXi9QlIP0HAI99ihn6
         r1nhV3jHSwNVvvWjD4AdUbAN5a5ZEiR0pkZWGB81CWj/yuFB94vnxRoQkcVzMkC2j7RA
         rQyuY/l9ZKd80GLOfzyzYAfBK2buj5CvSod/3Tz4sLVOt9qy4aWsR+c95OghGva2gh5+
         HupDNZx924vEmrAoGZKVyxn7+nTWMEbBAweAajJYOekhwqZqe0lwkM0VaXYleUBXJqao
         U88xWymGXPziYxqwVzMXxJ4/RQaWUmNFyEVDVVyQyy9FpSEFfCSaqHzC5lwqAgedFqru
         pPPA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798262664; x=1798867464;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=T4hvroXDSdBlDkZOEtRIaog+EhrA6TLrrpako2YKym8=;
        b=ls4qFTsSZzk9IcinWNKIk+WcCHHkDlrztqUNOm0U7VcxHYbpV/PEsEyey2gVq1htWo
         LoHs/BdyuADH4N+EpL8R0RZignt73x1kfTbw3otYz5D5Mcg4w59HHH+qbhsI009xtotz
         9qtmG3tLGYs4KPcrQEfgL4LdBDRILGKaMltcB0z5Yh2vFr5cTFm12C4Vdl/Fwo6bte2e
         Z+oty1q2s91K9WPBJps5WFKoWlLqUPzC5swcfUGdkimYcOgV9b4c2XnlyP/YZSXDeSXs
         C42tTJlkUVWZmut5xvx2QmQYg5zXpYXmE9BIMKWnNBA1sNphhSLjluPRbkkYHs7vuYkO
         N4lA==
X-Forwarded-Encrypted: i=1; AL+hErEy9/mnRS442TpZRRq80NAfO2N8KBmrvw8wx5Au5j9uEiFblbzAG3g/MX3zzBhvkAAaYYUJ+9mENlkT@vger.kernel.org
X-Gm-Message-State: AB4q+uHFvrk0VyvwrVAAmXC2dL4EDtM5Esj+9Ak/FH4BiqXeMLER6pHO
	XMrNlfV808qYT0YLNvhZBpwW6glaelbAJQWwTEINElU5o/mCin6EItjg
X-Gm-Gg: AZFdTZdDqN8+Rkw7zNbA0fkm9Pio68uM/9U+5WZ8L9ilHoYr5+VWqwYY39KL5ldiFPO
	Z7rqSa09Y4lleS7Y8WFpTm7OPNS2rIWQJs1/YxdBzmNKHRslKaLBEmhvOIZSgPZmTk+TE6m2FvC
	1WqihoELXWxwkTkXseozeEDPBgKceQTlsq4pCujDAdgvt6VCrj47K7PiusdMBTynPSASD7ZDAip
	BpHU3C23uF4QckFvdiir7iaTH6zZerNhI2juvbFi1+u9BFkAy3tfTW7j9tT2Kq9KZkWkRTABiE1
	Xt1r0Pb6XZN61UJ5geV6QMREtYr2/aIZlty3l20r7L1fRIRx3m1F5cHZD94FRIzq17jkUDLQNg6
	h3mroxzsJTI9qa4zpWjJhS6qdOzVcSglt04TIUHHwVGcuTBt3VGo4Va8v3DuPsvSqacYtqBYFj9
	cFLMX6es67Bj+tnHbJuGeI8pXtc8oWorY581Cn79//5lGggWnObWWhSfM2fP1n1fQ0GkfIclx3i
	QA+gkTCehOiI3TljfTYix7u/hSaiZrsv6pPxSwATF4Xmg60gXqzso1ILsyC1qwuCkpI3m+20sgo
	VVhWyT8IgIeMeOSvKvk4Lig8kxxVYXD7yOUiLnnVJ20kYeRQwddmKx8N6sWyvqNS/kiK305fMUc
	RQ+FsHL9VsciqHeoMNNH2GVhcoc8JCyu28A==
X-Received: by 2002:a17:90b:3c02:b0:3b9:736f:d6ed with SMTP id 98e67ed59e1d1-3bbbaed25acmr9287091a91.2.1798262663707;
        Fri, 25 Dec 2026 21:24:23 -0800 (PST)
Received: from localhost (144.34.225.111.16clouds.com. [144.34.225.111])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9a6afb7besm36519064a91.4.2026.12.25.21.24.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 21:24:23 -0800 (PST)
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
Subject: [PATCH 1/6] list: Add list_entry_safe()
Date: Sat, 26 Dec 2026 13:24:11 +0800
Message-Id: <20261226052416.87131-2-jiangshanlai@gmail.com>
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

list_entry() expects a pointer to an embedded list_head. Passing NULL
to it does not in general yield NULL, since container_of() subtracts
the offset of the member.

The compact list helpers in the next patch use NULL to indicate an
empty list or the end of a walk. Add list_entry_safe() to handle a
possibly NULL node pointer, following the convention of
hlist_entry_safe() and rb_entry_safe().

Test both cases with a list_head at a nonzero offset and check that
the pointer expression is evaluated only once.

Signed-off-by: Lai Jiangshan <jiangshan.ljs@antgroup.com>
---
 include/linux/list.h  | 13 +++++++++++++
 lib/tests/list-test.c | 16 ++++++++++++++++
 2 files changed, 29 insertions(+)

diff --git a/include/linux/list.h b/include/linux/list.h
index 90954c94f18ed..965d7979521ab 100644
--- a/include/linux/list.h
+++ b/include/linux/list.h
@@ -652,6 +652,19 @@ static inline void list_splice_tail_init(struct list_head *list,
 #define list_entry(ptr, type, member) \
 	container_of(ptr, type, member)
 
+/**
+ * list_entry_safe - get the struct for a possibly NULL entry
+ * @ptr:	the &struct list_head pointer or NULL.
+ * @type:	the type of the struct this is embedded in.
+ * @member:	the name of the list_head within the struct.
+ *
+ * Return: NULL if @ptr is NULL, otherwise the result of list_entry().
+ */
+#define list_entry_safe(ptr, type, member) ({ \
+	auto __list_ptr = (ptr); \
+	__list_ptr ? list_entry(__list_ptr, type, member) : NULL; \
+})
+
 /**
  * list_first_entry - get the first element from a list
  * @ptr:	the list head to take the element from.
diff --git a/lib/tests/list-test.c b/lib/tests/list-test.c
index f54facdb77ce7..fa70341aaaaef 100644
--- a/lib/tests/list-test.c
+++ b/lib/tests/list-test.c
@@ -575,6 +575,21 @@ static void list_test_list_entry(struct kunit *test)
 				struct list_test_struct, list));
 }
 
+static void list_test_list_entry_safe(struct kunit *test)
+{
+	struct list_test_struct item, *entry;
+	struct list_head *nodes[] = { &item.list, NULL };
+	int i = 0;
+
+	entry = list_entry_safe(nodes[i++], struct list_test_struct, list);
+	KUNIT_EXPECT_PTR_EQ(test, entry, &item);
+	KUNIT_ASSERT_EQ(test, i, 1);
+
+	entry = list_entry_safe(nodes[i++], struct list_test_struct, list);
+	KUNIT_EXPECT_NULL(test, entry);
+	KUNIT_EXPECT_EQ(test, i, 2);
+}
+
 static void list_test_list_entry_is_head(struct kunit *test)
 {
 	struct list_test_struct test_struct1, test_struct2, test_struct3;
@@ -811,6 +826,7 @@ static struct kunit_case list_test_cases[] = {
 	KUNIT_CASE(list_test_list_splice_init),
 	KUNIT_CASE(list_test_list_splice_tail_init),
 	KUNIT_CASE(list_test_list_entry),
+	KUNIT_CASE(list_test_list_entry_safe),
 	KUNIT_CASE(list_test_list_entry_is_head),
 	KUNIT_CASE(list_test_list_first_entry),
 	KUNIT_CASE(list_test_list_last_entry),
-- 
2.39.5 (Apple Git-154)

