Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798262671;
	b=si3sQbQo0yBKvbVACxswIODbthTFrJwiwxT/chIXorg2A+7VXY1RfbdcogQLp0Kn/xtI
	 T3XyZYGZN22qZzBxuvv5Cp2kbGihxHnHxVCtu75zOAdgPHwjc5y8REURm7mWU43GVynZ3
	 GfHCDozAmaj90ucLkudwN8Ga6ITVwz2XjFiTpaEn8YNMTTEkOlP9ws4i65EX6uHlRHkb+
	 gqGGRlu+wXBvZjrMiGSPpXM49mugdh27DGBCo3I5ul6Bhstw4qfr4hlbAlVCVoJh1UZLu
	 6srz6Df+SoZ2oIOMLYXTnClB/5+t8ITqZxu2Rbji2ry5z6r50P4smiXpaalXyoXwgLA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798262671;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=SRRi5Iv/i35yVaR5P2u3KSsLYmizRkVU/g1H1Aj+Hb8=;
	b=Q34lhXtAx9es0g61s7yHMW6zdxUZppBLasxUPDr2qNbs4QqchdFf7WZPPchalA7XyzFX
	 7Cd4+G/Hx4+kLPeVFttRiG4Ornswk5Q/8XsjZyaPS5PjINhNAF104oHc1yf70tQamHm+5
	 V3zjuJrGdD0ixYeaqhFLG7QBSo0gMTB0jm5QQB8R8h6u2lZlxz/Urk9qBbnD8b8f9DZU1
	 /0/GH3kc/W5RUi60QFIuZ2zyMUlZd8gLELnE/b1Yo1E0Nd61fQnDlH8JrrBxsdEj+C1dQ
	 KSdqz72bzmMcaLtBAIaQcIzsyMjC3xY13poxUxqASFL/+MPBa8nOM79yX8n0HUHFC3g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AaLLTrJ9;
	arc=none smtp.remote-ip=209.85.216.49
Received: from mail-pj1-f49.google.com (mail-pj1-f49.google.com [209.85.216.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4F9A5606A690
	for <linux-acpi@vger.kernel.org>; Sat, 26 Dec 2026 05:24:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4F9A5606A690
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AaLLTrJ9
Received: by mail-pj1-f49.google.com with SMTP id 98e67ed59e1d1-3bbf844da7dso1097373a91.3
        for <linux-acpi@vger.kernel.org>; Fri, 25 Dec 2026 21:24:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798262670; x=1798867470; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=SRRi5Iv/i35yVaR5P2u3KSsLYmizRkVU/g1H1Aj+Hb8=;
        b=AaLLTrJ9QmQKg6qJAoaxO0GLXoi3NmSg44WE1dc7pWPIThPihv/VtfiNWC+1o1xEJ6
         SZcnqOuyeA9u/0OS1WJ3HzI74mqZyry4O6rAnlj3t84G4/wR/yORibUMhTZx+7jH7l0Q
         lKMHjyjLXmo6+rg8KPRC8aTmTA0bbRiV/+mJVE5XmG8Kw2w6bpbIMK2ZQznPINv71EWq
         vbygGd4fo3zODM1Mob5DfMkW9+NPdgqqlI+OwrJvi200dGWazNQ4hY/nErbiQO0qCCUT
         gfqavzopC5vqr72tpK5S2rvq0/98WwX+tLgH5Yamcn04BOtlyjso2+sbhU7K2MUVcn0I
         Gxrw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798262670; x=1798867470;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=SRRi5Iv/i35yVaR5P2u3KSsLYmizRkVU/g1H1Aj+Hb8=;
        b=slQSlAhaPl69SoxhLE77101xnxfrCOGZel88TTqZLm1Ugq0C+sbYAGv9HNX4X5Y6pb
         K0aJBrcWnx4shuMLKy53E1RQ9hVpk8Dgw7KDTIGzfr/UMzoVXKDDK9TP3ZuOi79GM+Q6
         qROYdkQsXBOofC7HPO7NIg8ewUfKJo63Qw06oNr+FJ2iY7wqTXDEw5vps0rJGQek4ycM
         MChyGmkL2V04QHEKFslbpc8noJ8KjbMgM0xNP/AWTOLak3sJ7VZ/1moBaqrU+ynzZRYF
         AWTIsFZ6g4EeVzymwTHlyZfiwSS7B3MXcrzX1o4s1Vjowv4fZK6+/mnkOCrYXCF8uSPv
         H1hQ==
X-Forwarded-Encrypted: i=1; AL+hErFE5aIX3dHsYP4JGFIZM9spUTyX/r219S+NPUfBBgwv0iDKxuaA+Z9inYLyHYQax7GuJ0nN0z2NCLTL@vger.kernel.org
X-Gm-Message-State: AB4q+uEL6HUtBQ05g3JhHGNqAJlN5VOjkx7egWa/iUwCeuecC5Efk76l
	xx9YBvmMpYZIaL3tA7sRQ2eeLlZ1XpziYeJ3V9QIMu+bfOCk+DrDCt7g
X-Gm-Gg: AZFdTZe+IV3n49aaSzIPL0/qiXimMsWnaFr6z+ev/0/1XWPJ4Q1rolroNcXtjQ9AeiE
	zrlit4xcCSA4wBYVRvVTUTqYVk/He5CK5X51bdx8E5hC+BRl2gprdyPlV0QQQWLrL1SdrEMnEPg
	JrwMcjmSly6XLVHG5Woa3RLpcci6R61ztP9uurTcIf5ax2BgxnpfwyDHi/0tkbzUdYapVnbdzRB
	dj0PLYB6Ea7tscJhVjPYKQc0FCJecs70L2ieLfrLZRSHey2fIDoRBVP1+m2vd3UwjaXoHfbtD9N
	9x9R1CduBecUD6DJ8YCxt8HzR+tRWvxveRJNHjBi0jnZE/24UHScWynEBZ6SCGMJV0OpTtVdo/0
	tJ1FqgfF+1mqwWJjLRR8o/JigRix5gAkbJub/XL7tERyfCtMaIt0LZWiNhOBOZlP8H/fELVl2XJ
	d7TIybFluZotZbOBUSaXSg2NIxPwn9X78rPOl7sxaETaztBO0NrqhIA7yD9VfQRH5Tmx4g37Vyi
	eRQCXsJXgfKl8q9XmuI4NnIYnCfMr9Q62n6eqpHl4p1gKOAZTYGASber2LXz4fuzAbQXQLDq1jX
	WNloBLR/fKwVuqNSzxV8qQxQdNXcAqQhma6brIf76gl+1udp8q+KaQT2dJI/P+zKmot24qC4vPF
	6zFWPC8xstk3ldXVk/u4UNz70L3dAp3PNiQ==
X-Received: by 2002:a17:90a:d353:b0:3bb:e9f4:c9c3 with SMTP id 98e67ed59e1d1-3bbe9f4cbffmr6158258a91.54.1798262669612;
        Fri, 25 Dec 2026 21:24:29 -0800 (PST)
Received: from localhost (144.34.225.111.16clouds.com. [144.34.225.111])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24626cba8sm16201217b3a.35.2026.12.25.21.24.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 21:24:29 -0800 (PST)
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
Subject: [PATCH 3/6] list: test: Add KUnit tests for clists
Date: Sat, 26 Dec 2026 13:24:13 +0800
Message-Id: <20261226052416.87131-4-jiangshanlai@gmail.com>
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

Test initialization, insertion at either end and before a given entry,
and removal of the first, last, only and middle entries. Check the
order in both directions and bound the walks so a failure to stop at
the end of the list fails the test instead of looping forever.

Exercise the two cases in rwsem_mark_wake() by saving the next entry
before removing the current one. Move alternate entries to a regular
list in one test and remove every entry in another. The latter checks
that the first entry advances until the list is empty.

Signed-off-by: Lai Jiangshan <jiangshan.ljs@antgroup.com>
---
 lib/tests/list-test.c | 250 +++++++++++++++++++++++++++++++++++++++++-
 1 file changed, 249 insertions(+), 1 deletion(-)

diff --git a/lib/tests/list-test.c b/lib/tests/list-test.c
index fa70341aaaaef..ec6afa9fa2cdc 100644
--- a/lib/tests/list-test.c
+++ b/lib/tests/list-test.c
@@ -9,6 +9,7 @@
 
 #include <linux/list.h>
 #include <linux/klist.h>
+#include <linux/clist.h>
 
 struct list_test_struct {
 	int data;
@@ -1242,6 +1243,252 @@ static struct kunit_suite hlist_test_module = {
 	.test_cases = hlist_test_cases,
 };
 
+/* Check that @head has exactly the @n entries in @entries, in that order. */
+static void clist_test_expect(struct kunit *test, struct clist_head *head,
+			      struct list_head **entries, int n)
+{
+	struct list_head *cur;
+	int i;
+
+	KUNIT_EXPECT_EQ(test, clist_empty(head), n == 0);
+	KUNIT_EXPECT_EQ(test, clist_is_singular(head), n == 1);
+
+	i = 0;
+	for (cur = head->first; cur; cur = clist_next(cur, head)) {
+		KUNIT_ASSERT_LT(test, i, n);
+		KUNIT_EXPECT_PTR_EQ(test, cur, entries[i]);
+		KUNIT_EXPECT_EQ(test, clist_is_first(cur, head), i == 0);
+		i++;
+	}
+	KUNIT_EXPECT_EQ(test, i, n);
+
+	i = n;
+	for (cur = clist_last(head); cur; cur = clist_prev(cur, head)) {
+		KUNIT_ASSERT_GT(test, i, 0);
+		KUNIT_EXPECT_PTR_EQ(test, cur, entries[--i]);
+	}
+	KUNIT_EXPECT_EQ(test, i, 0);
+}
+
+static void clist_test_init(struct kunit *test)
+{
+	/* Test the different ways of initialising a list. */
+	CLIST_HEAD(list1);
+	struct clist_head list2 = CLIST_HEAD_INIT;
+	struct clist_head list3;
+
+	memset(&list3, 0xFF, sizeof(list3));
+	INIT_CLIST_HEAD(&list3);
+
+	KUNIT_EXPECT_TRUE(test, clist_empty(&list1));
+	KUNIT_EXPECT_TRUE(test, clist_empty(&list2));
+	KUNIT_EXPECT_TRUE(test, clist_empty(&list3));
+	KUNIT_EXPECT_FALSE(test, clist_is_singular(&list1));
+	KUNIT_EXPECT_NULL(test, clist_last(&list1));
+}
+
+static void clist_test_add_tail(struct kunit *test)
+{
+	CLIST_HEAD(list);
+	struct list_head a, b, c;
+
+	clist_add_tail(&a, &list);
+	clist_test_expect(test, &list, (struct list_head *[]){ &a }, 1);
+
+	clist_add_tail(&b, &list);
+	clist_add_tail(&c, &list);
+	clist_test_expect(test, &list, (struct list_head *[]){ &a, &b, &c }, 3);
+}
+
+static void clist_test_add(struct kunit *test)
+{
+	CLIST_HEAD(list);
+	struct list_head a, b, c;
+
+	clist_add(&a, &list);
+	clist_test_expect(test, &list, (struct list_head *[]){ &a }, 1);
+
+	clist_add(&b, &list);
+	clist_add(&c, &list);
+	clist_test_expect(test, &list, (struct list_head *[]){ &c, &b, &a }, 3);
+}
+
+static void clist_test_add_before(struct kunit *test)
+{
+	CLIST_HEAD(list);
+	struct list_head a, b, c, d;
+
+	clist_add_tail(&a, &list);
+	clist_add_tail(&b, &list);
+
+	/* Adding in the middle keeps the first entry. */
+	clist_add_before(&c, &b, &list);
+	clist_test_expect(test, &list, (struct list_head *[]){ &a, &c, &b }, 3);
+
+	/* Adding before the first entry makes a new first entry. */
+	clist_add_before(&d, &a, &list);
+	clist_test_expect(test, &list,
+			  (struct list_head *[]){ &d, &a, &c, &b }, 4);
+}
+
+static void clist_test_del(struct kunit *test)
+{
+	CLIST_HEAD(list);
+	struct list_head a, b, c, d;
+
+	clist_add_tail(&a, &list);
+	clist_add_tail(&b, &list);
+	clist_add_tail(&c, &list);
+	clist_add_tail(&d, &list);
+
+	/* an entry in the middle */
+	clist_del(&b, &list);
+	clist_test_expect(test, &list, (struct list_head *[]){ &a, &c, &d }, 3);
+
+	/* the first entry, the next one becomes the first */
+	clist_del(&a, &list);
+	clist_test_expect(test, &list, (struct list_head *[]){ &c, &d }, 2);
+
+	/* the last entry */
+	clist_del(&d, &list);
+	clist_test_expect(test, &list, (struct list_head *[]){ &c }, 1);
+
+	/* the only entry */
+	clist_del(&c, &list);
+	clist_test_expect(test, &list, NULL, 0);
+
+	/* The list can be used again after it became empty. */
+	clist_add_tail(&a, &list);
+	clist_test_expect(test, &list, (struct list_head *[]){ &a }, 1);
+}
+
+static void clist_test_entry(struct kunit *test)
+{
+	CLIST_HEAD(list);
+	struct list_test_struct entries[3], *cur;
+	int i;
+
+	cur = clist_first_entry(&list, struct list_test_struct, list);
+	KUNIT_EXPECT_NULL(test, cur);
+	cur = clist_last_entry(&list, struct list_test_struct, list);
+	KUNIT_EXPECT_NULL(test, cur);
+
+	/* The only entry is the first and the last, with no neighbours. */
+	entries[0].data = 0;
+	clist_add_tail(&entries[0].list, &list);
+	cur = clist_first_entry(&list, struct list_test_struct, list);
+	KUNIT_ASSERT_PTR_EQ(test, cur, &entries[0]);
+	cur = clist_last_entry(&list, struct list_test_struct, list);
+	KUNIT_ASSERT_PTR_EQ(test, cur, &entries[0]);
+	KUNIT_EXPECT_NULL(test, clist_next_entry(cur, &list, list));
+	KUNIT_EXPECT_NULL(test, clist_prev_entry(cur, &list, list));
+
+	for (i = 1; i < 3; i++) {
+		entries[i].data = i;
+		clist_add_tail(&entries[i].list, &list);
+	}
+
+	i = 0;
+	for (cur = clist_first_entry(&list, struct list_test_struct, list);
+	     cur; cur = clist_next_entry(cur, &list, list)) {
+		KUNIT_ASSERT_LT(test, i, 3);
+		KUNIT_EXPECT_EQ(test, cur->data, i++);
+	}
+	KUNIT_EXPECT_EQ(test, i, 3);
+
+	i = 3;
+	for (cur = clist_last_entry(&list, struct list_test_struct, list);
+	     cur; cur = clist_prev_entry(cur, &list, list)) {
+		KUNIT_ASSERT_GT(test, i, 0);
+		KUNIT_EXPECT_EQ(test, cur->data, --i);
+	}
+	KUNIT_EXPECT_EQ(test, i, 0);
+}
+
+/* Save the next entry before removing the first, as rwsem_mark_wake() does. */
+static void clist_test_drain(struct kunit *test)
+{
+	CLIST_HEAD(list);
+	struct list_test_struct entries[3], *cur, *next;
+	int i;
+
+	for (i = 0; i < 3; i++)
+		clist_add_tail(&entries[i].list, &list);
+
+	cur = clist_first_entry(&list, struct list_test_struct, list);
+	for (i = 0; i < 3; i++) {
+		KUNIT_ASSERT_PTR_EQ(test, cur, &entries[i]);
+		KUNIT_EXPECT_TRUE(test, clist_is_first(&cur->list, &list));
+		next = clist_next_entry(cur, &list, list);
+		clist_del(&cur->list, &list);
+		cur = next;
+	}
+	KUNIT_EXPECT_NULL(test, cur);
+	KUNIT_EXPECT_TRUE(test, clist_empty(&list));
+}
+
+static void clist_test_move_to_list(struct kunit *test)
+{
+	CLIST_HEAD(clist);
+	LIST_HEAD(list);
+	struct list_test_struct entries[5], *cur, *next;
+	int i;
+
+	for (i = 0; i < 5; i++) {
+		entries[i].data = i;
+		clist_add_tail(&entries[i].list, &clist);
+	}
+
+	/*
+	 * Move the even entries, which include the first and the last one,
+	 * to a regular list while walking the clist.
+	 */
+	cur = clist_first_entry(&clist, struct list_test_struct, list);
+	KUNIT_ASSERT_NOT_NULL(test, cur);
+	i = 0;
+	do {
+		KUNIT_ASSERT_LT(test, i, 5);
+		KUNIT_ASSERT_PTR_EQ(test, cur, &entries[i]);
+		i++;
+		next = clist_next_entry(cur, &clist, list);
+		if (cur->data % 2)
+			continue;
+
+		clist_del(&cur->list, &clist);
+		list_add_tail(&cur->list, &list);
+	} while ((cur = next) != NULL);
+	KUNIT_EXPECT_EQ(test, i, 5);
+
+	clist_test_expect(test, &clist,
+			  (struct list_head *[]){ &entries[1].list,
+						  &entries[3].list }, 2);
+
+	i = 0;
+	list_for_each_entry(cur, &list, list) {
+		KUNIT_ASSERT_LT(test, i, 6);
+		KUNIT_EXPECT_EQ(test, cur->data, i);
+		i += 2;
+	}
+	KUNIT_EXPECT_EQ(test, i, 6);
+}
+
+static struct kunit_case clist_test_cases[] = {
+	KUNIT_CASE(clist_test_init),
+	KUNIT_CASE(clist_test_add_tail),
+	KUNIT_CASE(clist_test_add),
+	KUNIT_CASE(clist_test_add_before),
+	KUNIT_CASE(clist_test_del),
+	KUNIT_CASE(clist_test_entry),
+	KUNIT_CASE(clist_test_drain),
+	KUNIT_CASE(clist_test_move_to_list),
+	{},
+};
+
+static struct kunit_suite clist_test_module = {
+	.name = "clist",
+	.test_cases = clist_test_cases,
+};
+
 
 static int node_count;
 static struct klist_node *last_node;
@@ -1533,7 +1780,8 @@ static struct kunit_suite klist_test_module = {
 	.test_cases = klist_test_cases,
 };
 
-kunit_test_suites(&list_test_module, &hlist_test_module, &klist_test_module);
+kunit_test_suites(&list_test_module, &hlist_test_module, &clist_test_module,
+		  &klist_test_module);
 
 MODULE_DESCRIPTION("KUnit test for the Kernel Linked-list structures");
 MODULE_LICENSE("GPL v2");
-- 
2.39.5 (Apple Git-154)

