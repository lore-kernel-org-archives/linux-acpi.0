Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796261748;
	b=A1yySG+diuWiGY9aLstTv/5xMB5ui3Xxmth5WTq5jDQyElKx3SAzeeUVuBnWayheDpg5
	 wh8OXd/+S4Wpd0bLF5FrArZoHue02aTgrEy0O1U+PKvCRO2QVlslsOKMicH73rNGZufe3
	 q9hqJKWgk0v/BbG+kvX4+a/+bkCqXZJITzkHEWhwbTAC1UTomK1QMSSc9eFl7nTkYcUo4
	 ieeSeOoI4oOYsRB6hTubCJqNqRJTb1b9eXTcXlwFFEKRYfguwWcq4wROpCwZNM3o4eZis
	 Rqw9uHQFEAoEVMVc8/28J6PgvOplLCHnGa1fXnoQmkpsvp+SA2x6Q78SuvUJinHdC4A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796261748;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=psYQWNwUTENNGK40UZb4mgDeMskIL2PEQW8mlkrw3Hg=;
	b=N691o50Mt+rZSwjGMNcxyKSOgDkxtHlkntaRgfpsqeTQ3WnCl9Ed+KgKyTupVZcMbXzX
	 zt/92js9FXuugw30AbEJowmvSVTs/RTfIYk2fdXG5DUPoqwxatp8gsHstSzxv1ohCZNfK
	 xjkVgocS46F39MhOBEhKSwR9/RCNJT0Xlc7YUobeBGzxlOlWQQwgloEH0jVJsy0n60JQc
	 PsbmZ5bXASQRP5Xob3DTrj8WFMR+XJq8k2K/KJY215f6PLr23X4qje1h+OFralEHTY9QX
	 FKwGAm7WB3/ULuJcsOpjQBn60TlM4kbPNJdHFQ4/gdPNXxk7taIRg9bhOKS4TIfkKgw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=u81Cw+NO;
	arc=none smtp.remote-ip=74.125.82.172
Received: from mail-dy1-f172.google.com (mail-dy1-f172.google.com [74.125.82.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 48787606A33F
	for <linux-acpi@vger.kernel.org>; Thu,  3 Dec 2026 01:35:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 48787606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=u81Cw+NO
Received: by mail-dy1-f172.google.com with SMTP id 5a478bee46e88-38699cf08dfso19253932eec.1
        for <linux-acpi@vger.kernel.org>; Wed, 02 Dec 2026 17:35:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796261746; x=1796866546; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=psYQWNwUTENNGK40UZb4mgDeMskIL2PEQW8mlkrw3Hg=;
        b=u81Cw+NOyFP8KZecNvbBGrTi65q5+z37uCDsiq3a40Q7lsK4ZeqS84o8Ch66hICkZI
         8LlEWp9RbAYeelh27kB5bYgbLzGALLYOnEbXhBa7xzKTqwZCx7R5Z9+OXOfQVxLokCSM
         arnGX3sYDd1wfQRDmTCdNupSJB+ov5X7YLgO5xWrvlUtRG0hifWrNuORbTgqpq45013V
         KqqyjbWWUc1/hdrPbPJAfnhzklr9WADtg2OTt4fAN7JmzKBMKBrt4jKUDvVkfkS5mBtz
         Eic8mt7CXjDKzNH6AG5+4umg5rmxS50k3WGnm1fZAoU9A/MTUWPCAUWGqNwdfff/f/cb
         Z6qA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796261746; x=1796866546;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=psYQWNwUTENNGK40UZb4mgDeMskIL2PEQW8mlkrw3Hg=;
        b=QfhjmpxQEqhchqhQQSW2GUP14tSEeJ7FZ9xLXPO0XUgTvJiGgPjx4BX8my45Ffqc+5
         kCl/WyQYP6Ga3oZ/pvN3X5R4TI56pnzNO5KTp2L0m5BgebYC82nwPl3Nl3HJ7TZ5d66N
         rbKGKyB/7S1N4pcXBE05CKPLOzlt3b+FpVa57USI29enbw86eZsG9uA60/vUQ9+TRFDg
         bDMXQwhq8S3YBx+b4vJIb687+o6TzJCiJCIjuf3Sl94YL3tQnBLaR9OlME9kC0800ifj
         eGjl7B+UOL2gPLdajdUxa+rlBYW9r6y0O02sZaMVW4ljwoyLLkEWmXf9RblGAjOSGLY2
         bumQ==
X-Forwarded-Encrypted: i=1; AL+hErFZSlfwPO3xAhc5IvgaRyZiMoXQeE2ATRQh1WzWI956349lstxc2TCDasnbakQYZoHpeTn1axh5YWfW@vger.kernel.org
X-Gm-Message-State: APuU4Z+WEAH7hQddyH35dLAPiRwD4P+y4c4Sc8QpXNxgVqGq+r2s+qF6
	d/p5wdJq3xqCjK79WaI8Mz3RF/SuobCTIRiO0GZznbXOQudDOa5QCJGX
X-Gm-Gg: AZFdTZfYX1poW/2HDQ1BNqZRwWwzFzAzQMtL+FTH1U0sN0zIfWVG824TK81GCPBHCPA
	oZui1R9ZSm0/qkCLntUnNuhCK7vsET7GtjhhPYyTSrV2NZkN0cZczQZSvL7vC2NlRcNdcSJxln+
	l1F45g/AvFw8Gp7PZx+SGYWTJWzj477bdlx+9l8IpcuuD5ZR287MSmQAl0Du73OHbd9xZq8/4L7
	pytRTnKhWPvz1Nn7VzOi8RrDqjoGJs0Z/FfnyqDJsdTGEGr++X05DtjZi6cmFhDubYbLp73n+ZU
	k7Evuf33CidGEyk3qV+83qaKiCB+0FgWn94fUpyJt71/itSOx4mMQCtZIS6jYcThEJgbH+OXmWc
	0wghiCZHQV1WJskPUOsrCcyQnN/sMHoU7hf+UbT//pHpyRfs0ZiTPcrs23tiRW/QROsuosomVnH
	Eb3Hmf7teDKjZhqzGKF8o/m/6fU7Dhse31oj32M/07UX74ryQ5XrmFMIZt6QL9hSATJPTneTh3g
	AfCCAbUa1cIK9n7EFOO0+KGlfyTdpH9tfXYjmryxuyUwTZSzYNZvXrfuEJarJBkjqGqyqQDOoov
	SSHK6HnmN28Kz7YqrdpeFUeZTznJw2uBz2+vL9A1C21KsKYWbvF+LPk3EBMwGwg4bTtumCvLNiJ
	xxYcGCJnpZu5gj8vI
X-Received: by 2002:a05:693c:41c5:20b0:387:44b0:947c with SMTP id 5a478bee46e88-38744b09b1bmr220745eec.42.1796261745997;
        Wed, 02 Dec 2026 17:35:45 -0800 (PST)
Received: from dtor-ws.sjc.corp.google.com ([2a00:79e0:2ebe:8:5b9e:6509:7a57:220])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38566cd46c5sm155432860eec.11.2026.12.02.17.35.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 17:35:45 -0800 (PST)
From: Dmitry Torokhov <dmitry.torokhov@gmail.com>
Date: Wed, 02 Dec 2026 17:34:50 -0800
Subject: [PATCH 2/3] software node: replace owner pointer with managed
 bitfield
X-Mailing-List: linux-acpi@vger.kernel.org
List-Id: <linux-acpi.vger.kernel.org>
List-Post: <mailto:linux-acpi@vger.kernel.org>
List-Help: <mailto:linux-acpi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-acpi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-acpi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-acpi+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261202-swnode-shared-primary-fix-v1-2-7ff23caaa1ed@gmail.com>
References: <20261202-swnode-shared-primary-fix-v1-0-7ff23caaa1ed@gmail.com>
In-Reply-To: <20261202-swnode-shared-primary-fix-v1-0-7ff23caaa1ed@gmail.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 "Rafael J. Wysocki" <rafael@kernel.org>, Danilo Krummrich <dakr@kernel.org>
Cc: Johan Hovold <johan@kernel.org>, 
 Andy Shevchenko <andriy.shevchenko@linux.intel.com>, 
 Daniel Scally <djrscally@gmail.com>, 
 Heikki Krogerus <heikki.krogerus@linux.intel.com>, 
 Sakari Ailus <sakari.ailus@linux.intel.com>, 
 Bartosz Golaszewski <brgl@kernel.org>, driver-core@lists.linux.dev, 
 linux-acpi@vger.kernel.org, linux-kernel@vger.kernel.org
X-Mailer: b4 0.17-dev

Per-device secondary software node ownership is now tracked uniformly
with DEV_FLAG_SWNODE_ADDED, which also covers shared firmware nodes as
addressed by commit f8623ce59649 ("software node: only let the owner
release a managed node").

Replace the redundant, un-refcounted, never-cleared owner pointer in
struct swnode with a single managed bitfield packed alongside the
existing allocated flag.

Signed-off-by: Dmitry Torokhov <dmitry.torokhov@gmail.com>
---
 drivers/base/swnode.c | 7 +++----
 1 file changed, 3 insertions(+), 4 deletions(-)

diff --git a/drivers/base/swnode.c b/drivers/base/swnode.c
index da36f91f6434..f9ef8f40d760 100644
--- a/drivers/base/swnode.c
+++ b/drivers/base/swnode.c
@@ -29,8 +29,6 @@ struct swnode {
 	struct fwnode_handle fwnode;
 	const struct software_node *node;
 	int id;
-	/* Device the managed node's lifetime is tied to. */
-	struct device *owner;
 
 	/* hierarchy */
 	struct ida child_ids;
@@ -39,6 +37,7 @@ struct swnode {
 	struct swnode *parent;
 
 	unsigned int allocated:1;
+	unsigned int managed:1;
 };
 
 static DEFINE_IDA(swnode_root_ids);
@@ -1148,7 +1147,7 @@ int device_create_managed_software_node(struct device *dev,
 	if (IS_ERR(fwnode))
 		return PTR_ERR(fwnode);
 
-	to_swnode(fwnode)->owner = dev;
+	to_swnode(fwnode)->managed = 1;
 	set_secondary_fwnode(dev, fwnode);
 	dev_set_swnode_added(dev);
 
@@ -1214,7 +1213,7 @@ void software_node_notify_remove(struct device *dev)
 	if (dev_test_and_clear_swnode_notified(dev))
 		swnode_put(swnode);
 
-	if (swnode->owner == dev && dev_test_and_clear_swnode_added(dev)) {
+	if (swnode->managed && dev_test_and_clear_swnode_added(dev)) {
 		set_secondary_fwnode(dev, NULL);
 		swnode_put(swnode);
 	}

-- 
2.56.1.915.g69d5ec7298-goog

