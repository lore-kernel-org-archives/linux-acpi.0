Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.71
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797354466;
	b=g1g5SqM73FK6Kt6h4fQyGwBpVD6jA1ORmxAq/Kw692V8OzPJRxIkTDvmh9060MZga1mT
	 7AFjoBhUyz3I14E3RFV6Gp2z1MUbFH+z049VdNU87R2LY4FhT8iNAl91ETONaEf6eeCY6
	 JHK/p+DT6pTGQZC3YGckpA1+KDot7gqQgzk0rJ72dALUPWGXxkfmtkO0RV3SUWn/eP/Dm
	 xjhDfAiWir2x+OPU384AxlOVZwYDYRMGh3YZNBRouLFNvyA6Dp8gLKJ8lNtYXapdzlaDv
	 rkV1Y8OXOIBQtboTwsTb9x6HtxqfF2Myz9AqayMdQQdcmaGL8sUBhqH81jfD4II8I6w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797354466;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=qlUs5lTfsssdG8xV2w1w4pY9rp3eKEb+olnD40W7LkI=;
	b=APf7gW1QzFdOIKDKSbogXhh2E0VNQHH6mrN6CpK1/NsVJAuE1fX/yotRqOZ6a24jzRDM
	 9ciq6ssIJ3jUkDXKyD+Va0LLh+1dH+sI9GNdOtkpgbUCFs5XWHR4ExvgDQpqzBs1i+eSt
	 9tTl3aYKgN4EBpOyMhU3l7APVCWNDA7wS/VDo3IFzAFau4WOQ7Pptk3wzAyUjnTv0gaoW
	 YkD9q206SZXiIppc97hQ1sMu2QRtzyQ/GorEwXl3Ca4UafP2xwoS6rBo8gSbz9R2KqAI3
	 RiXAZJF7oYikhuO1LI29Tff1MSJdxYP/XJ8FfuNL2l0aVZlYL53/qDl4Ft+uPz5yptg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--asemjonovs.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=cElI+d2S;
	arc=none smtp.remote-ip=209.85.210.71
Received: from mail-ot1-f71.google.com (mail-ot1-f71.google.com [209.85.210.71])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 318FD606A31D
	for <linux-acpi@vger.kernel.org>; Tue, 15 Dec 2026 17:07:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 318FD606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--asemjonovs.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=cElI+d2S
Received: by mail-ot1-f71.google.com with SMTP id 46e09a7af769-8651b60905fso1079448a34.3
        for <linux-acpi@vger.kernel.org>; Tue, 15 Dec 2026 09:07:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797354465; x=1797959265; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qlUs5lTfsssdG8xV2w1w4pY9rp3eKEb+olnD40W7LkI=;
        b=cElI+d2SIdau034CFNJv9nXFuhr2D3Gihga5fqzyZrYgT+drSMj2KV3QHBT9Cig4nx
         XnX7kKP98AIvtU9wxSO4pPqeMMjvWP/yatH2VD6lWfQQqh6aTuUo6e3f+ct63pEL+Fs0
         c7LKNdW+uvpjffdt0ZVQH/3e0cvk5Ewf5EWlfiJ/g7/bgipQ/57VeCwkwfynVSBDihZQ
         NZ2MM+MyV7f79szXvyOEzroAkH/6tvVon1ygnR2KXyWSQtPhCv+Zo2bUykKTD0E1RQiz
         PDesrt2XcMMcqZuVl6ASkU0CFSrAVQSkgVhCX3acdWDnLptHBa8x4fMjUgduhhY5FUXz
         aSdw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797354465; x=1797959265;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qlUs5lTfsssdG8xV2w1w4pY9rp3eKEb+olnD40W7LkI=;
        b=X88aLla0P7Hv+jYUaioSRi3QwRkOgBKFoOSi+9/pb9UJYOexyZE4iUnjBY7IxfCoY8
         WpDC968M8lK3C8SuntzXL4e1ySC96bJGJ/qTYa3YLCf22r8xEPgySnUjp4vRg2AvyQoT
         nyf/2/x83/Tr1PI4E+9LGWYdV6o55BPFysEWo8kN4Lwnqae7LvmJEKBpzS2DjseSK7bB
         qaog3CsQZURZdNDzRlQmTJw5DUC6e8U0x+rLmHVA5F+uj9Y2HjgQ+ru82aBY5he9mePw
         /A5L5kVNArbn2c9fHtOV1o7TVTD3cXFmFVMPlZiQfcaopCNNE9mRcFSxwmkLtsHWxaL7
         C5Qw==
X-Forwarded-Encrypted: i=1; AL+hErHupg22SuWO7RosoJS1Sy3jGO+K9nxtB8jOXm5C12MtgxGuhnhYmMKpO1xWmaaKOhphkRaAoXD1iTjV@vger.kernel.org
X-Gm-Message-State: AB4q+uH9ceJ8h9NY73JdFCBcjwN2py2P/XotCwdxGK9hvX2JwS/nSfpj
	QnCp9rLjdrT5Y7k5jnWVHJXvZO2xpjwPEmxIBP/YXzATlnqYUl7u9mgAIWwVvbPzo3KWtHoWvJW
	Vho512kd+MEAfT73L3abm9w==
X-Received: from iocot32.prod.google.com ([2002:a05:6602:c2a0:b0:9c4:a4a1:b54d])
 (user=asemjonovs job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6820:c2c4:20b0:71d:a81d:7d63 with SMTP id 006d021491bc7-71df9d0ead1mr1473980eaf.0.1797354464959;
 Tue, 15 Dec 2026 09:07:44 -0800 (PST)
Date: Tue, 15 Dec 2026 10:07:31 -0700
In-Reply-To: <20261215170731.1515649-1-asemjonovs@google.com>
X-Mailing-List: linux-acpi@vger.kernel.org
List-Id: <linux-acpi.vger.kernel.org>
List-Post: <mailto:linux-acpi@vger.kernel.org>
List-Help: <mailto:linux-acpi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-acpi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-acpi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-acpi+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261215170731.1515649-1-asemjonovs@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261215170731.1515649-4-asemjonovs@google.com>
Subject: [PATCH 3/3] ACPI: EC: Add KUnit tests for acpi_ec_drain_work()
From: Al Semjonovs <asemjonovs@google.com>
To: rafael@kernel.org, lenb@kernel.org, bleung@chromium.org, 
	tzungbi@kernel.org
Cc: groeck@chromium.org, linux-acpi@vger.kernel.org, 
	chrome-platform@lists.linux.dev, linux-kernel@vger.kernel.org, 
	Al Semjonovs <asemjonovs@google.com>
Content-Type: text/plain; charset="UTF-8"

Add KUnit tests (CONFIG_ACPI_EC_KUNIT_TEST) covering
acpi_ec_drain_work():
- NULL first_ec guard
- Draining chained ec_wq -> ec_query_wq work until events_in_progress
  and queries_in_progress reach zero
- Bounding the drain loop at ACPI_EC_CLEAR_MAX when work remains pending

Signed-off-by: Al Semjonovs <asemjonovs@google.com>
---
 drivers/acpi/Kconfig   |  10 ++++
 drivers/acpi/ec.c      |   4 ++
 drivers/acpi/ec_test.c | 116 +++++++++++++++++++++++++++++++++++++++++
 3 files changed, 130 insertions(+)
 create mode 100644 drivers/acpi/ec_test.c

diff --git a/drivers/acpi/Kconfig b/drivers/acpi/Kconfig
index d67f63d93b2ab..444b573fa5d2f 100644
--- a/drivers/acpi/Kconfig
+++ b/drivers/acpi/Kconfig
@@ -587,6 +587,16 @@ config ACPI_PRMT
 	  substantially increase computational overhead related to the
 	  initialization of some server systems.
 
+config ACPI_EC_KUNIT_TEST
+	bool "KUnit tests for ACPI EC" if !KUNIT_ALL_TESTS
+	depends on KUNIT && PM_SLEEP
+	default KUNIT_ALL_TESTS
+	help
+	  Enable KUnit tests for the ACPI Embedded Controller driver.
+	  These tests verify acpi_ec_drain_work() behavior including
+	  the NULL EC guard, draining chained ec_wq/ec_query_wq work,
+	  and bounding the drain loop at ACPI_EC_CLEAR_MAX.
+
 endif	# ACPI
 
 config X86_PM_TIMER
diff --git a/drivers/acpi/ec.c b/drivers/acpi/ec.c
index e08c1106b236b..5d79a5e269a5e 100644
--- a/drivers/acpi/ec.c
+++ b/drivers/acpi/ec.c
@@ -2362,3 +2362,7 @@ static void __exit acpi_ec_exit(void)
 	acpi_ec_destroy_workqueues();
 }
 #endif	/* 0 */
+
+#ifdef CONFIG_ACPI_EC_KUNIT_TEST
+#include "ec_test.c"
+#endif
diff --git a/drivers/acpi/ec_test.c b/drivers/acpi/ec_test.c
new file mode 100644
index 0000000000000..e6af720ae5067
--- /dev/null
+++ b/drivers/acpi/ec_test.c
@@ -0,0 +1,116 @@
+// SPDX-License-Identifier: GPL-2.0
+/*
+ * KUnit tests for ACPI EC workqueue draining.
+ */
+
+#include <kunit/test.h>
+
+struct acpi_ec_test_ctx {
+	struct acpi_ec *saved_first_ec;
+	struct acpi_ec ec;
+	struct work_struct event_work;
+	struct work_struct query_work;
+};
+
+static void acpi_ec_test_query_work(struct work_struct *work)
+{
+	struct acpi_ec_test_ctx *ctx =
+		container_of(work, struct acpi_ec_test_ctx, query_work);
+
+	spin_lock_irq(&ctx->ec.lock);
+	ctx->ec.queries_in_progress--;
+	spin_unlock_irq(&ctx->ec.lock);
+}
+
+static void acpi_ec_test_event_work(struct work_struct *work)
+{
+	struct acpi_ec_test_ctx *ctx =
+		container_of(work, struct acpi_ec_test_ctx, event_work);
+
+	spin_lock_irq(&ctx->ec.lock);
+	ctx->ec.events_in_progress--;
+	ctx->ec.queries_in_progress++;
+	queue_work(ec_query_wq, &ctx->query_work);
+	spin_unlock_irq(&ctx->ec.lock);
+}
+
+static int acpi_ec_test_init(struct kunit *test)
+{
+	struct acpi_ec_test_ctx *ctx;
+
+	ctx = kunit_kzalloc(test, sizeof(*ctx), GFP_KERNEL);
+	KUNIT_ASSERT_NOT_NULL(test, ctx);
+
+	if (!ec_wq || !ec_query_wq)
+		KUNIT_ASSERT_EQ(test, acpi_ec_init_workqueues(), 0);
+
+	ctx->saved_first_ec = first_ec;
+	spin_lock_init(&ctx->ec.lock);
+	/* Prevent advance_transaction() from submitting real QR_EC I/O. */
+	ctx->ec.event_state = EC_EVENT_IN_PROGRESS;
+	first_ec = &ctx->ec;
+
+	test->priv = ctx;
+	return 0;
+}
+
+static void acpi_ec_test_exit(struct kunit *test)
+{
+	struct acpi_ec_test_ctx *ctx = test->priv;
+
+	first_ec = ctx->saved_first_ec;
+}
+
+static void acpi_ec_drain_work_null_ec(struct kunit *test)
+{
+	first_ec = NULL;
+	acpi_ec_drain_work();
+	KUNIT_SUCCEED(test);
+}
+
+static void acpi_ec_drain_work_drains_pending(struct kunit *test)
+{
+	struct acpi_ec_test_ctx *ctx = test->priv;
+
+	INIT_WORK(&ctx->event_work, acpi_ec_test_event_work);
+	INIT_WORK(&ctx->query_work, acpi_ec_test_query_work);
+
+	spin_lock_irq(&ctx->ec.lock);
+	ctx->ec.events_in_progress = 1;
+	queue_work(ec_wq, &ctx->event_work);
+	spin_unlock_irq(&ctx->ec.lock);
+
+	acpi_ec_drain_work();
+
+	KUNIT_EXPECT_EQ(test, ctx->ec.events_in_progress, 0);
+	KUNIT_EXPECT_EQ(test, ctx->ec.queries_in_progress, 0);
+}
+
+static void acpi_ec_drain_work_bounded(struct kunit *test)
+{
+	struct acpi_ec_test_ctx *ctx = test->priv;
+
+	spin_lock_irq(&ctx->ec.lock);
+	ctx->ec.queries_in_progress = 1;
+	spin_unlock_irq(&ctx->ec.lock);
+
+	acpi_ec_drain_work();
+
+	KUNIT_EXPECT_EQ(test, ctx->ec.queries_in_progress, 1);
+}
+
+static struct kunit_case acpi_ec_test_cases[] = {
+	KUNIT_CASE(acpi_ec_drain_work_null_ec),
+	KUNIT_CASE(acpi_ec_drain_work_drains_pending),
+	KUNIT_CASE(acpi_ec_drain_work_bounded),
+	{}
+};
+
+static struct kunit_suite acpi_ec_test_suite = {
+	.name = "acpi_ec",
+	.init = acpi_ec_test_init,
+	.exit = acpi_ec_test_exit,
+	.test_cases = acpi_ec_test_cases,
+};
+
+kunit_test_suite(acpi_ec_test_suite);
-- 
2.56.1.987.g2ec0ab4260-goog

