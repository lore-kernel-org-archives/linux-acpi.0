Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796261749;
	b=SM1J/RiK0H/qi9hByiSeBIvW042mauUnPIdOqyUuUSGsRz4hJ/R7+S/1pFfwfWqGxR7K
	 pcYoFPiXFrzjm+eQwiAt3CXfkXkA/7xPWL1PQSMdxTzTfF46uW9VUtJ2kBCAISqVv/NWl
	 GT/WObceRshv6uD4pzvVwx5CdOEw0wL+KqmPvcZ4C74CEtLmvPOufCkBBqPt/Svp57MLo
	 ACgeZnKKHOlU7k47sotObanb+gwaQxajkKFKMmLf95ZjRfhG9GR8DHsOOMcrYCjgUY6Eh
	 5nUqiKrfNiZvXrKUR4H/wvH1BavXJ+VGbTOSzitRroCojmrRGxDl9Lx9FhrkcD78sRg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796261749;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=uye8W+9sirzXkvZvJ3KQiN7nW2zmuq0BxWQIX77KVpM=;
	b=StkjMEv/VkUv3jNNGHR6u6hW7Tuz4EhQS5V7EkTECVycVfPMQ6DDgqximN/nW58i5UZx
	 hu0kKBYf1hwtzqdfrW6ZgqghajO2e1iF5S3xNDrhxdoHxKnv6fNpZOUwEb6OJ69ZGVlDz
	 2qzaQqGmXNqRQ8PllxtV5f776eqAIFA8REc3ds9TNt5SOuqOGPGG4aGNC0iK0i3/AziMD
	 fHronjEYHRBtp+XMIL3H0tj1IYXWW8MWYhYyT/j2GQKCAvulcIjIIrkbZyJWRYfDc8SWN
	 dujLDVqpJnfbCv7XuUTnX2nA/+HAFmsKncqM3pD2B57re4BtrrTkeJi4o68YIcN3opQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wvy1UOKU;
	arc=none smtp.remote-ip=74.125.82.181
Received: from mail-dy1-f181.google.com (mail-dy1-f181.google.com [74.125.82.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CE4D5606A333
	for <linux-acpi@vger.kernel.org>; Thu,  3 Dec 2026 01:35:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CE4D5606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wvy1UOKU
Received: by mail-dy1-f181.google.com with SMTP id 5a478bee46e88-380c28f9e35so440151eec.1
        for <linux-acpi@vger.kernel.org>; Wed, 02 Dec 2026 17:35:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796261748; x=1796866548; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=uye8W+9sirzXkvZvJ3KQiN7nW2zmuq0BxWQIX77KVpM=;
        b=wvy1UOKU2LkVtDQF8PsofukRy1QOZAcDYg3rUagff4CMyIBEhItRJeFPG6KT9q25Zw
         TJjlA8996LngRI3l+ZXQnWjSUpK2IjF1M3kCna77zrrK/PFm7aY0qGu/ivHXJH/Qusfy
         vnSd1AXpFG6+4fSGqYZmL7YBVZJ64o8uAbKHzCxhzLQNMmUg5ldKbBi7xG6DyfXFxe92
         jwUTDuLeevkzrl+A7DCIrkWfVc+2DShT2BduE4mVZRXpubpyk793GHv+ki2yT88dCh2H
         6k8zlFgJRMS8OCRId149ABdLbQPNWq/GAHgPJhqq7FH/uQIud1ApdQ2aq47hLi+HQlTc
         dWzA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796261748; x=1796866548;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=uye8W+9sirzXkvZvJ3KQiN7nW2zmuq0BxWQIX77KVpM=;
        b=niInmyekG3SS+4qieod55NdIbeWGYpHIEUwup91f9/Hqb1ipCiS0eDIlQkZKgpiYEo
         4QaLGVPt9Ba0jsMFkNlnISC8ZjHkoBpYiHoK2u4Hlvds5H6WXtqjxkOc8aqnGbF/Wpxv
         wtQxJ2mhZXoyKQqpT/DlW+Kp8GZPI2khtotxC16r3La53EUR+PddOWdUNZ0ifHurkXTu
         2LY9+uA3HAOEYTfMVaA5ogW47wceXuw3NEanrbFNPQR+g04tQWW2ih1P2ie5FyoufjKV
         +VWzahEObIJvKhkueF7rgBjAZfR3EIGahKpEivCINRSBUuu61RKapM6Z0UViRstpqN5t
         ZMgw==
X-Forwarded-Encrypted: i=1; AL+hErFTcxiMfGvVQ9mU8dw01wlesHM2h2kpOxxKy397DclKCP9ldt9yLmImr0WMUHWN/2NGSHDoLmNcCksZ@vger.kernel.org
X-Gm-Message-State: APuU4Z+wTDGHJqcV3buTXwfQnE6tpsA8mEJgiXHmF899ruqEjeVCf05d
	D3hRPnJgxzVhY3sOCJq0EGEq7gHshXKX1NMf4YOlsKsjCgOxTZw+cPke
X-Gm-Gg: AZFdTZemCU4fo15ue4cx8WiVrpKBfI9dEvuOHv1sf3INo85yxSnpQU+bg7iHqHIuML3
	Phqe+lIj6BEv2BzxV/+sJoX7pn+tEZ3xBcK/JRtU7BnsiLMf3CKAz5EHeSI9jm+SEs/KGMgZVzz
	oe4qr2xfhtf0YNx+sidkLS7ZZ5K84sSVoQ0K/N3cLizv2yJw/OSLLIji9s0huY0IOtgfjEOXh44
	hxuGtzHH6876fe/BFFItl6IrT2uvBZU6Ulk+M6cTKaTepTt8am95Njpm70Pab1zBYv0TZ0OofeF
	ajjKKO+rwdmg+11wkaBPojYhrrA0y49/rFZD0oAiPQ874BNJRU8/wrUULNw81+9pxuzMAh6lVtI
	xvPb/J/WiwHjWvIWm2CFUQjq8oJCMnKhatpFgzTXZ3bkjWO+FHmhai6JHdpgJ0OHU7AV0mGxnUu
	nhHB4vf7t5/eJdiqsItbj/ASTiuWbRahuj71SUPEFIl4WCxsmD4hhMDA+WbHF0ZR/XwVFBGetG2
	ow1xbeOssTM4YKKq47ors3r+ZRLajlGrxfl9gK1otwTXNdZPWztptPwDKSg1CrECrL4OLp1MHvG
	ilWz1fQre/w/f0uoNceb93bImLfjVL0DPjF1FsLh6w+WMslfx4Auqo4fkDR0oyqku02yKRyIrl/
	VxBOY3l8BkSGHVDmp
X-Received: by 2002:a05:7300:81:b0:386:b4f1:dab0 with SMTP id 5a478bee46e88-38742bbf464mr578002eec.1.1796261747411;
        Wed, 02 Dec 2026 17:35:47 -0800 (PST)
Received: from dtor-ws.sjc.corp.google.com ([2a00:79e0:2ebe:8:5b9e:6509:7a57:220])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38566cd46c5sm155432860eec.11.2026.12.02.17.35.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 17:35:46 -0800 (PST)
From: Dmitry Torokhov <dmitry.torokhov@gmail.com>
Date: Wed, 02 Dec 2026 17:34:51 -0800
Subject: [PATCH 3/3] driver core: platform: tests: add shared primary
 fwnode swnode tests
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
Message-Id: <20261202-swnode-shared-primary-fix-v1-3-7ff23caaa1ed@gmail.com>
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

Add KUnit regression tests covering child platform devices that share a
parent's primary firmware node with a secondary software node, including
both unmanaged and managed software nodes, detachment via
set_primary_fwnode() before release, child-owned secondary software
nodes on a shared primary node, release of unregistered devices with a
managed software node, and removal via device_remove_software_node() on
a registered managed device.

Signed-off-by: Dmitry Torokhov <dmitry.torokhov@gmail.com>
---
 drivers/base/test/platform-device-test.c | 328 +++++++++++++++++++++++++++++++
 1 file changed, 328 insertions(+)

diff --git a/drivers/base/test/platform-device-test.c b/drivers/base/test/platform-device-test.c
index b0cc37d166ff..fd4f0e449089 100644
--- a/drivers/base/test/platform-device-test.c
+++ b/drivers/base/test/platform-device-test.c
@@ -421,10 +421,338 @@ static void platform_device_two_swnodes(struct kunit *test)
 			    "Expected errno == -EINVAL, got: %pe", pdev);
 }
 
+/*
+ * Check that unregistering a child platform device sharing its parent's
+ * primary firmware node leaves the parent's secondary software node intact
+ * and its reference count balanced.
+ */
+static void platform_device_swnode_shared_primary(struct kunit *test)
+{
+	struct platform_device_info parent_info, child_info;
+	struct platform_device *parent, *child;
+	struct fwnode_handle *fwnode, *swnode;
+
+	fwnode = kunit_kzalloc(test, sizeof(*fwnode), GFP_KERNEL);
+	KUNIT_ASSERT_NOT_ERR_OR_NULL(test, fwnode);
+	fwnode_init(fwnode, NULL);
+
+	parent_info = (struct platform_device_info){
+		.name = DEVICE_NAME,
+		.id = 0,
+		.fwnode = fwnode,
+		.swnode = &platform_device_test_swnode,
+	};
+
+	parent = kunit_platform_device_register_full(test, &parent_info);
+	KUNIT_ASSERT_NOT_ERR_OR_NULL(test, parent);
+
+	swnode = software_node_fwnode(&platform_device_test_swnode);
+	KUNIT_ASSERT_NOT_ERR_OR_NULL(test, swnode);
+	KUNIT_EXPECT_PTR_EQ(test, fwnode->secondary, swnode);
+
+	child_info = (struct platform_device_info){
+		.parent = &parent->dev,
+		.name = DEVICE_NAME,
+		.id = 1,
+		.fwnode = fwnode,
+	};
+
+	child = kunit_platform_device_register_full(test, &child_info);
+	KUNIT_ASSERT_NOT_ERR_OR_NULL(test, child);
+
+	kunit_platform_device_unregister(test, child);
+
+	KUNIT_EXPECT_PTR_EQ(test, fwnode->secondary, swnode);
+	KUNIT_EXPECT_PTR_EQ(test, software_node_fwnode(&platform_device_test_swnode),
+			    swnode);
+
+	kunit_platform_device_unregister(test, parent);
+
+	KUNIT_EXPECT_PTR_EQ(test, fwnode->secondary, NULL);
+	KUNIT_EXPECT_PTR_EQ(test, software_node_fwnode(&platform_device_test_swnode),
+			    NULL);
+
+	parent = kunit_platform_device_register_full(test, &parent_info);
+	KUNIT_ASSERT_NOT_ERR_OR_NULL(test, parent);
+	kunit_platform_device_unregister(test, parent);
+}
+
+/*
+ * Check that detaching a shared primary firmware node via set_primary_fwnode()
+ * before final release of a child device clears the child's fwnode without
+ * promoting or releasing the parent's secondary software node.
+ */
+static void platform_device_swnode_shared_primary_detached(struct kunit *test)
+{
+	struct platform_device_info parent_info, child_info;
+	struct platform_device *parent, *child;
+	struct fwnode_handle *fwnode, *swnode;
+
+	fwnode = kunit_kzalloc(test, sizeof(*fwnode), GFP_KERNEL);
+	KUNIT_ASSERT_NOT_ERR_OR_NULL(test, fwnode);
+	fwnode_init(fwnode, NULL);
+
+	parent_info = (struct platform_device_info){
+		.name = DEVICE_NAME,
+		.id = 0,
+		.fwnode = fwnode,
+		.swnode = &platform_device_test_swnode,
+	};
+
+	parent = kunit_platform_device_register_full(test, &parent_info);
+	KUNIT_ASSERT_NOT_ERR_OR_NULL(test, parent);
+
+	swnode = software_node_fwnode(&platform_device_test_swnode);
+	KUNIT_ASSERT_NOT_ERR_OR_NULL(test, swnode);
+
+	child_info = (struct platform_device_info){
+		.parent = &parent->dev,
+		.name = DEVICE_NAME,
+		.id = 1,
+		.fwnode = fwnode,
+	};
+
+	child = kunit_platform_device_register_full(test, &child_info);
+	KUNIT_ASSERT_NOT_ERR_OR_NULL(test, child);
+
+	/* Keep child alive past device_del() to simulate ACPI unbind before release. */
+	get_device(&child->dev);
+	kunit_platform_device_unregister(test, child);
+
+	set_primary_fwnode(&child->dev, NULL);
+	KUNIT_EXPECT_PTR_EQ(test, dev_fwnode(&child->dev), NULL);
+	KUNIT_EXPECT_PTR_EQ(test, fwnode->secondary, swnode);
+
+	put_device(&child->dev);
+
+	KUNIT_EXPECT_PTR_EQ(test, fwnode->secondary, swnode);
+	KUNIT_EXPECT_PTR_EQ(test, software_node_fwnode(&platform_device_test_swnode),
+			    swnode);
+
+	kunit_platform_device_unregister(test, parent);
+
+	KUNIT_EXPECT_PTR_EQ(test, fwnode->secondary, NULL);
+	KUNIT_EXPECT_PTR_EQ(test, software_node_fwnode(&platform_device_test_swnode),
+			    NULL);
+
+	parent = kunit_platform_device_register_full(test, &parent_info);
+	KUNIT_ASSERT_NOT_ERR_OR_NULL(test, parent);
+	kunit_platform_device_unregister(test, parent);
+}
+
+/*
+ * Check that unregistering a child platform device sharing a parent's primary
+ * firmware node with a managed secondary software node leaves the managed node
+ * attached and alive until the parent is unregistered.
+ */
+static void platform_device_managed_swnode_shared_primary(struct kunit *test)
+{
+	static const struct property_entry properties[] = {
+		PROPERTY_ENTRY_U32("foo", 42),
+		{ }
+	};
+	struct platform_device_info parent_info, child_info;
+	struct platform_device *parent, *child;
+	struct fwnode_handle *fwnode, *swnode;
+	u32 val = 0;
+	int ret;
+
+	fwnode = kunit_kzalloc(test, sizeof(*fwnode), GFP_KERNEL);
+	KUNIT_ASSERT_NOT_ERR_OR_NULL(test, fwnode);
+	fwnode_init(fwnode, NULL);
+
+	parent_info = (struct platform_device_info){
+		.name = DEVICE_NAME,
+		.id = 0,
+		.fwnode = fwnode,
+		.properties = properties,
+	};
+
+	parent = kunit_platform_device_register_full(test, &parent_info);
+	KUNIT_ASSERT_NOT_ERR_OR_NULL(test, parent);
+
+	swnode = fwnode->secondary;
+	KUNIT_ASSERT_TRUE(test, is_software_node(swnode));
+
+	child_info = (struct platform_device_info){
+		.parent = &parent->dev,
+		.name = DEVICE_NAME,
+		.id = 1,
+		.fwnode = fwnode,
+	};
+
+	child = kunit_platform_device_register_full(test, &child_info);
+	KUNIT_ASSERT_NOT_ERR_OR_NULL(test, child);
+
+	kunit_platform_device_unregister(test, child);
+
+	KUNIT_EXPECT_PTR_EQ(test, fwnode->secondary, swnode);
+	ret = fwnode_property_read_u32(swnode, "foo", &val);
+	KUNIT_EXPECT_EQ(test, ret, 0);
+	KUNIT_EXPECT_EQ(test, val, 42);
+
+	child_info.id = 2;
+	child = kunit_platform_device_register_full(test, &child_info);
+	KUNIT_ASSERT_NOT_ERR_OR_NULL(test, child);
+
+	get_device(&child->dev);
+	kunit_platform_device_unregister(test, child);
+
+	set_primary_fwnode(&child->dev, NULL);
+	KUNIT_EXPECT_PTR_EQ(test, dev_fwnode(&child->dev), NULL);
+	KUNIT_EXPECT_PTR_EQ(test, fwnode->secondary, swnode);
+
+	put_device(&child->dev);
+
+	val = 0;
+	KUNIT_EXPECT_PTR_EQ(test, fwnode->secondary, swnode);
+	ret = fwnode_property_read_u32(swnode, "foo", &val);
+	KUNIT_EXPECT_EQ(test, ret, 0);
+	KUNIT_EXPECT_EQ(test, val, 42);
+
+	kunit_platform_device_unregister(test, parent);
+
+	KUNIT_EXPECT_PTR_EQ(test, fwnode->secondary, NULL);
+}
+
+/*
+ * Check that a child platform device owning its own secondary software node on
+ * a shared parent primary firmware node detaches and releases that secondary
+ * software node when set_primary_fwnode(..., NULL) is called before release.
+ */
+static void platform_device_swnode_child_owned_on_shared_primary(struct kunit *test)
+{
+	struct platform_device_info parent_info, child_info;
+	struct platform_device *parent, *child;
+	struct fwnode_handle *fwnode, *swnode;
+
+	fwnode = kunit_kzalloc(test, sizeof(*fwnode), GFP_KERNEL);
+	KUNIT_ASSERT_NOT_ERR_OR_NULL(test, fwnode);
+	fwnode_init(fwnode, NULL);
+
+	parent_info = (struct platform_device_info){
+		.name = DEVICE_NAME,
+		.id = 0,
+		.fwnode = fwnode,
+	};
+
+	parent = kunit_platform_device_register_full(test, &parent_info);
+	KUNIT_ASSERT_NOT_ERR_OR_NULL(test, parent);
+
+	child_info = (struct platform_device_info){
+		.parent = &parent->dev,
+		.name = DEVICE_NAME,
+		.id = 1,
+		.fwnode = fwnode,
+		.swnode = &platform_device_test_swnode,
+	};
+
+	child = kunit_platform_device_register_full(test, &child_info);
+	KUNIT_ASSERT_NOT_ERR_OR_NULL(test, child);
+
+	swnode = software_node_fwnode(&platform_device_test_swnode);
+	KUNIT_ASSERT_NOT_ERR_OR_NULL(test, swnode);
+	KUNIT_EXPECT_PTR_EQ(test, fwnode->secondary, swnode);
+
+	get_device(&child->dev);
+	kunit_platform_device_unregister(test, child);
+
+	set_primary_fwnode(&child->dev, NULL);
+	KUNIT_EXPECT_PTR_EQ(test, fwnode->secondary, NULL);
+	KUNIT_EXPECT_PTR_EQ(test, dev_fwnode(&child->dev), swnode);
+
+	put_device(&child->dev);
+
+	KUNIT_EXPECT_PTR_EQ(test, software_node_fwnode(&platform_device_test_swnode),
+			    NULL);
+
+	child = kunit_platform_device_register_full(test, &child_info);
+	KUNIT_ASSERT_NOT_ERR_OR_NULL(test, child);
+
+	kunit_platform_device_unregister(test, child);
+	kunit_platform_device_unregister(test, parent);
+}
+
+/*
+ * Check that releasing an unregistered platform device with a managed
+ * secondary software node detaches and frees the managed node cleanly.
+ */
+static void platform_device_managed_swnode_unregistered_release(struct kunit *test)
+{
+	static const struct property_entry properties[] = {
+		PROPERTY_ENTRY_U32("foo", 42),
+		{ }
+	};
+	struct platform_device *pdev;
+	struct fwnode_handle *fwnode;
+	int ret;
+
+	fwnode = kunit_kzalloc(test, sizeof(*fwnode), GFP_KERNEL);
+	KUNIT_ASSERT_NOT_ERR_OR_NULL(test, fwnode);
+	fwnode_init(fwnode, NULL);
+
+	pdev = platform_device_alloc(DEVICE_NAME, PLATFORM_DEVID_NONE);
+	KUNIT_ASSERT_NOT_ERR_OR_NULL(test, pdev);
+
+	platform_device_set_fwnode(pdev, fwnode);
+	ret = device_create_managed_software_node(&pdev->dev, properties, NULL);
+	if (ret)
+		platform_device_put(pdev);
+	KUNIT_ASSERT_EQ(test, ret, 0);
+
+	KUNIT_EXPECT_TRUE(test, is_software_node(fwnode->secondary));
+
+	platform_device_put(pdev);
+
+	KUNIT_EXPECT_PTR_EQ(test, fwnode->secondary, NULL);
+}
+
+/*
+ * Check that calling device_remove_software_node() on a registered platform
+ * device with a managed secondary software node detaches the node cleanly and
+ * subsequent unregistration does not double-put it.
+ */
+static void platform_device_managed_swnode_registered_remove(struct kunit *test)
+{
+	static const struct property_entry properties[] = {
+		PROPERTY_ENTRY_U32("foo", 42),
+		{ }
+	};
+	struct platform_device_info pdevinfo;
+	struct platform_device *pdev;
+	struct fwnode_handle *fwnode;
+
+	fwnode = kunit_kzalloc(test, sizeof(*fwnode), GFP_KERNEL);
+	KUNIT_ASSERT_NOT_ERR_OR_NULL(test, fwnode);
+	fwnode_init(fwnode, NULL);
+
+	pdevinfo = (struct platform_device_info){
+		.name = DEVICE_NAME,
+		.id = PLATFORM_DEVID_NONE,
+		.fwnode = fwnode,
+		.properties = properties,
+	};
+
+	pdev = kunit_platform_device_register_full(test, &pdevinfo);
+	KUNIT_ASSERT_NOT_ERR_OR_NULL(test, pdev);
+	KUNIT_ASSERT_TRUE(test, is_software_node(fwnode->secondary));
+
+	device_remove_software_node(&pdev->dev);
+	KUNIT_EXPECT_PTR_EQ(test, fwnode->secondary, NULL);
+
+	kunit_platform_device_unregister(test, pdev);
+}
+
 static struct kunit_case platform_device_swnode_tests[] = {
 	KUNIT_CASE(platform_device_swnode_add_twice),
 	KUNIT_CASE(platform_device_swnode_as_primary),
 	KUNIT_CASE(platform_device_two_swnodes),
+	KUNIT_CASE(platform_device_swnode_shared_primary),
+	KUNIT_CASE(platform_device_swnode_shared_primary_detached),
+	KUNIT_CASE(platform_device_managed_swnode_shared_primary),
+	KUNIT_CASE(platform_device_swnode_child_owned_on_shared_primary),
+	KUNIT_CASE(platform_device_managed_swnode_unregistered_release),
+	KUNIT_CASE(platform_device_managed_swnode_registered_remove),
 	{}
 };
 

-- 
2.56.1.915.g69d5ec7298-goog

