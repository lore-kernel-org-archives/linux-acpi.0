Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.199
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797354461;
	b=aynBxUKK4hPqE9i1OS+5UgQS+avkmZDlGT/zTUY3geZ1QulVIUA4xDQRfxlzLkg4nmIw
	 DGhErQ2nsZQRtcukbrmLbqc6Uax1xeMkAwKjdr/PlE6xhK9rESJlBvkJn9NuMLTW2SV4w
	 FKHhsh1wgRaRCKBzlX2hbHpnDd7lo6pDZ1yppIjh6/6AU0iqjNXq8deHO/gUSnBjBIbcN
	 /ARgbcuBy1F3iJg0vmFfY10URk5wEu4xOT50KTamyIMGMaMaeehmyNq8u5UKYv92eVeuH
	 6czZ3TbLk/te8KDy1is+RixatX4H35/Bss4bbuvdzkfl3XR7Eb0P6u9RBFQG8IJIUIQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797354461;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=49bYqyVkMmPKMApbjuj2EAgtB/o3wduvYU4L5nlTajw=;
	b=WdOE9uI/5Is7Y/x0jQCz0/To4fJENNMdncQy71Tk5Hm3y00MjFyH/MbdE09BF94QhyQ/
	 9me9NoQgC+TMO1ri2NU33oXpo/KeRBXDrum27wQFMRfwt1RioC7VaClLT8IDECZofR7/B
	 4GSJElFTl3Tro4C08P/lqY8bTeWeY5gbBJr/P1Q12bGrQiL3GScTYlBYB5FAPLnhFC97L
	 kzaUnS7BneBjmmOP5oj+HCrXhXDHfOXf+ylPtZilZ4zsCHgHo3L6CeCJ6E8si8bin6oDJ
	 sl4RENSrIJl8vIp2WS9DH3EmlNusZsVlmJcZWO7eV5QrXQStuwDiSGm+ORbD/ZdoCzw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--asemjonovs.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=d8zp6gE+;
	arc=none smtp.remote-ip=209.85.167.199
Received: from mail-oi1-f199.google.com (mail-oi1-f199.google.com [209.85.167.199])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9520E606A321
	for <linux-acpi@vger.kernel.org>; Tue, 15 Dec 2026 17:07:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9520E606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--asemjonovs.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=d8zp6gE+
Received: by mail-oi1-f199.google.com with SMTP id 5614622812f47-57489477aabso915672b6e.1
        for <linux-acpi@vger.kernel.org>; Tue, 15 Dec 2026 09:07:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797354460; x=1797959260; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=49bYqyVkMmPKMApbjuj2EAgtB/o3wduvYU4L5nlTajw=;
        b=d8zp6gE+VphhjOomQSrVlof8qOfUk27QyDxZ6BKZW5xaFA3E70vwqg8f69yUhhFCzZ
         3ymF02/nVkZlqEPEO5HsNwaDAYRAIQmEZJAFW7Ozfs3HmkYyk5LtgN96g0hGVPBA9HE/
         Qo4uHkn15rzsrmevuj4k2w5HDdWZJxysvkQUH/3J1T9KO93PsKNpBL93Ab+Lj6K618Pm
         XXqZtVNhwJHdlt8dXlcufHsCIwuKg6n/LVPedtEVVjQEV009kEGCNq/7TYjPfRe9TKjp
         9jkPaQKmXqMU7ttnTHcazQW/0ITpllCFaX9Oci0N6gDpVEcLDiifsNFKcRDqB2RktBLJ
         X/lQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797354460; x=1797959260;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=49bYqyVkMmPKMApbjuj2EAgtB/o3wduvYU4L5nlTajw=;
        b=kP4C5U9PSiidpH9JUHWjg2pje5b/3/vKwb45kWDCCRRB59i9PMjMEbaKsphR3b2RNv
         7tL0sB+R4C3kvXwLe1MtLHDx07BuaYEHyzQtvEr6TuLqn9xP2LtFLfETVZkrRD3YQ6ip
         5/OisR8mTvwoVDRWUDWyUs9iTkBysXNv6jQDrAs7rNDysJ8LkNdDzqnEHMY1Or8LGwvf
         eAocdHx4jd7Eh6G3WKXxWaFxq1mCsgEp4AOxOX2aqfUay9yrmZfvQsUlhCBOdeT0fLZK
         JL+rqUvoRz1Zy2VAJem2RNzbopRrW/ZJyCeYUCs4O76wv3AN0fms2tKpdIDPSRPwpxgN
         1yfA==
X-Forwarded-Encrypted: i=1; AL+hErHxSFQ1wzusJ32yV3VrOK79/X1RgpNKtT1hy7e0cELRScLAecZv0PpvZF2EDCyD4DW7CUX+wq2GLroF@vger.kernel.org
X-Gm-Message-State: APuU4Z9W0s2jlESiJAXYsJHRbZF5tPJBavgZ2bFF/jKsovuo6+x1MJAB
	w1abw3S7it5k9OFVasYAtxSAiJQOiw2baYiEzUG+Dlzc6wxL488gqpExWv7KWev+U296hW8+Qhu
	T+7nulq+4No5p3lR+B0O9fQ==
X-Received: from oicub1-n2.prod.google.com ([2002:a05:6809:881:20b0:535:ea48:225c])
 (user=asemjonovs job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6808:c165:b0:55c:856:8216 with SMTP id 5614622812f47-581e54c6265mr194974b6e.37.1797354459907;
 Tue, 15 Dec 2026 09:07:39 -0800 (PST)
Date: Tue, 15 Dec 2026 10:07:29 -0700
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
Message-ID: <20261215170731.1515649-2-asemjonovs@google.com>
Subject: [PATCH 1/3] ACPI: EC: Add acpi_ec_drain_work() helper
From: Al Semjonovs <asemjonovs@google.com>
To: rafael@kernel.org, lenb@kernel.org, bleung@chromium.org, 
	tzungbi@kernel.org
Cc: groeck@chromium.org, linux-acpi@vger.kernel.org, 
	chrome-platform@lists.linux.dev, linux-kernel@vger.kernel.org, 
	Al Semjonovs <asemjonovs@google.com>
Content-Type: text/plain; charset="UTF-8"

Export acpi_ec_drain_work() so platform drivers that unmask EC SCI
events during late/complete resume (after acpi_s2idle_restore() has
already run) can synchronously drain pending EC events and queries.

Kick advance_transaction(first_ec, false) under first_ec->lock to
immediately detect any pending ACPI_EC_FLAG_SCI without waiting on GPE
IRQ delivery, then loop __acpi_ec_flush_work() until events_in_progress
+ queries_in_progress reaches zero, bounded by ACPI_EC_CLEAR_MAX.

Signed-off-by: Al Semjonovs <asemjonovs@google.com>
---
 drivers/acpi/ec.c    | 26 ++++++++++++++++++++++++++
 include/linux/acpi.h |  2 ++
 2 files changed, 28 insertions(+)

diff --git a/drivers/acpi/ec.c b/drivers/acpi/ec.c
index 25399f6dde7e2..e08c1106b236b 100644
--- a/drivers/acpi/ec.c
+++ b/drivers/acpi/ec.c
@@ -2139,6 +2139,32 @@ static bool acpi_ec_work_in_progress(struct acpi_ec *ec)
 	return ec->events_in_progress + ec->queries_in_progress > 0;
 }
 
+void acpi_ec_drain_work(void)
+{
+	bool work_in_progress;
+	int i;
+
+	if (!first_ec || !ec_wq)
+		return;
+
+	spin_lock_irq(&first_ec->lock);
+	advance_transaction(first_ec, false);
+	work_in_progress = acpi_ec_work_in_progress(first_ec);
+	spin_unlock_irq(&first_ec->lock);
+
+	for (i = 0; work_in_progress && i < ACPI_EC_CLEAR_MAX; i++) {
+		__acpi_ec_flush_work();
+
+		spin_lock_irq(&first_ec->lock);
+		work_in_progress = acpi_ec_work_in_progress(first_ec);
+		spin_unlock_irq(&first_ec->lock);
+	}
+
+	if (unlikely(work_in_progress))
+		pr_warn("Warning: Maximum of %d EC events drained\n", i);
+}
+EXPORT_SYMBOL_GPL(acpi_ec_drain_work);
+
 bool acpi_ec_dispatch_gpe(void)
 {
 	bool work_in_progress = false;
diff --git a/include/linux/acpi.h b/include/linux/acpi.h
index 4d5ee84c468ba..9a78bb54e964c 100644
--- a/include/linux/acpi.h
+++ b/include/linux/acpi.h
@@ -1166,6 +1166,7 @@ int acpi_subsys_freeze(struct device *dev);
 int acpi_subsys_poweroff(struct device *dev);
 void acpi_ec_mark_gpe_for_wake(void);
 void acpi_ec_set_gpe_wake_mask(u8 action);
+void acpi_ec_drain_work(void);
 int acpi_subsys_restore_early(struct device *dev);
 #else
 static inline int acpi_subsys_prepare(struct device *dev) { return 0; }
@@ -1178,6 +1179,7 @@ static inline int acpi_subsys_poweroff(struct device *dev) { return 0; }
 static inline int acpi_subsys_restore_early(struct device *dev) { return 0; }
 static inline void acpi_ec_mark_gpe_for_wake(void) {}
 static inline void acpi_ec_set_gpe_wake_mask(u8 action) {}
+static inline void acpi_ec_drain_work(void) {}
 #endif
 
 #ifdef CONFIG_ACPI
-- 
2.56.1.987.g2ec0ab4260-goog

