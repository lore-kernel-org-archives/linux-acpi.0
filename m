Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797589027;
	b=jVWJQcKiPs6T7QTfNxCb5uFxyyLoDf81zz4bK1ooZLxKB2cXbln42UIQpnr2emDc+If1
	 al9WWHhT/3Day/hUAG7hy6Q3k7vR9FnB9jNzoyIywaHqi6iVuILXu2QNAMScGg9MGE7rj
	 tgkyicOSYHlRI9WUCmlw2Zg6x2xQq1ZpVxnpqn6YZ8LQxbqOqNJDpZVmDtxGeJs4mSPdE
	 o4ehjF690THbqc5TnVjgZvxO77rZee6B+fPmmVoU8IIyEKtGpqmU510tJuwgzDgmWIhbx
	 36fMbRQwqMXy9W6J63fMbXW1u5+etdQmvPU64s5Vm9Yj8ympivImUKcgE9Xb+gIOZYg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797589027;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=f6fkTOpWdLwM1F3Xobhjzni90xOM2ZImYE66cox7JB0=;
	b=eLSRvFytEtClWfzvu1qUB9dH386pMBKupH3ol318JkpzgJr6HG/VRtEyY6aWfWBbCkn6
	 Ro377udb/aBaD3IITwpgEAAPfqDz4p57NetnbWoSCEsvm6T9Z1YgupTvNTf0B5O2X5AW0
	 Kaf+t61vNUDd8l4iakMbz4AeuDsZwzaW91mOV61df1YHpvm8QPvSR0nM0wHJlsDr/g5D4
	 my9ZkXU11uxAgrXAKPiVDhOWomjE1ZNy3/PsBcTBSOyiBCfyltliNjT3WRAsNofaeBKgL
	 dOg979RgEbY3SG3jYRc3IvHuVzCBwYTik582OI8LxLdyjDZlANq2xdC3ES5rgPvoOrA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oVCCRR4I;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 21DD3606A688;
	Fri, 18 Dec 2026 10:17:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oVCCRR4I
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797589026;
	b=Vwnoasy0d/AMyPAaBTAp61uIv/GGXnAukfDaYiDGOvP3EK4FxlG10tI4yzu2Bde53wDF
	 gS5a+d/KgPSjX5y2nUNwGacl9rIFvv2e88UKxy2C/rqrHdguJ3d1Nnn5RNW0PcAiAFZL+
	 tNp7GvlVkKTdlimYJObbLkXrvpx4N2bdFgcgg6VRdNk65XEEMcE2gBQBB2BoLeh2Phxao
	 dBtQcATzvbWocCcelBD8K0/Ddwb9K4cfB6WANwzcgMRsI7gnUkAstA5jsLnQun6EHRtjf
	 D7TxsC7EDBH9zWHarQGkkVCYjLM2bmbAQ+rfcgnocUGuEx1iazheMqz6CodU8ExTdfw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797589026;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=f6fkTOpWdLwM1F3Xobhjzni90xOM2ZImYE66cox7JB0=;
	b=fCl1CJtLAjrr4J5bXa/ddf2cGiqIJCfNBY/UCLEBIHjBtMxNv2QT9cL6sxso1npg5jy8
	 D6Bp7DrumeQiz9a7B9bkYMeyFT7t2WrQ4m0bIiidKoWHWXEjvqgWdBJmNaL7DYFu2ZLFv
	 wnKJg/yun6oSBgLVrR4ZWL8qOWVF7H196qpER1Ve2MD9pw2lndbkIWqqMCpAbkB9gCCbb
	 bGK03IbMvjD32xqZTucgLNnXCeCTgCkTBLe0WMpCGNSBrqN6idPO109USRAC5EofeHimT
	 tu87zD96HCBLjtoIWOvU2R0ntj/W3zkupvWPGCg3m5WTQWskJZSZ1kp5X2NGGstkSBg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 159CD1F000DD;
	Fri, 18 Dec 2026 10:17:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797589026;
	bh=f6fkTOpWdLwM1F3Xobhjzni90xOM2ZImYE66cox7JB0=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=oVCCRR4IKU/GY1gayEX/UG76siprHp7ysszYOuYP6FReIWX+fyull6+uL52Wm7uBY
	 4dlYyNmaXASlNeRqj70/2oUIcPnhuJj6qPTbof9DxOvVKVw6bvsmE9ru+GKqaePB13
	 meV6PeELBqyclkI9GY2VvCU4Z09Jj04nryM3tHl0j/38F85m0ElrtV1Ligv0PbKJJY
	 qA717TCSg5GojzwQMZ2yMdBVSxH603fg0rS0u7Hzn83bXRygwuCHGYyoOucOGpZdax
	 xWBwwPDI6DgDsJyVVqmbf/ZU3D/DbFWdTTZI3EnLSuHRhJtqc0fxCohZfv6E6+l8va
	 8S7LOWL3+ea+A==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 90E9755217;
	Fri, 18 Dec 2026 10:17:05 +0000 (UTC)
From: Alexandru Marc Serdeliuc via B4 Relay <devnull+serdeliuk.yahoo.com@kernel.org>
Date: Fri, 18 Dec 2026 11:18:10 +0100
Subject: [PATCH 2/2] platform: platform_profile: Work on systems without
 ACPI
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
Message-Id: <20261218-platform-profile-generic-v1-2-5740bee32e4c@yahoo.com>
References: <20261218-platform-profile-generic-v1-0-5740bee32e4c@yahoo.com>
In-Reply-To: <20261218-platform-profile-generic-v1-0-5740bee32e4c@yahoo.com>
To: "Rafael J. Wysocki" <rafael@kernel.org>, 
 Hans de Goede <hansg@kernel.org>, 
 =?utf-8?q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>
Cc: Len Brown <lenb@kernel.org>, Armin Wolf <W_Armin@gmx.de>, 
 Mario Limonciello <superm1@kernel.org>, Janne Grunau <j@jannau.net>, 
 linux-acpi@vger.kernel.org, platform-driver-x86@vger.kernel.org, 
 linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Alexandru Marc Serdeliuc <serdeliuk@yahoo.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797589088; l=6169;
 i=serdeliuk@yahoo.com; s=20240326; h=from:subject:message-id;
 bh=Uj4TscsaJ0ezyaT+vMdnCqn3EeaKpAsr98mrzTccv8k=;
 b=E8Aqf9NQrCqq9AEpi9knZ4l1zkZa63Ppg0r/XLM6/SPqLsIzF+Z5yTkiBJ9Vrxaf9qezytQLO
 elhmApVJqzLCfu7zSBO9GhiTNte/rkYbE3Golcb9plBKEkbPP3/oiN9
X-Developer-Key: i=serdeliuk@yahoo.com; a=ed25519;
 pk=aWyveUE11qfDOOlRIFayXukrNn39BvZ9k9uq94dAsgY=
X-Endpoint-Received: by B4 Relay for serdeliuk@yahoo.com/20240326 with
 auth_id=147
X-Original-From: Alexandru Marc Serdeliuc <serdeliuk@yahoo.com>
Reply-To: serdeliuk@yahoo.com
Content-Transfer-Encoding: 7bit

From: Alexandru Marc Serdeliuc <serdeliuk@yahoo.com>

Only the legacy interface in /sys/firmware/acpi/ needs ACPI. The class
devices in /sys/class/platform-profile/ do not. On a system without
ACPI, platform_profile still refuses to load since commit dd133162c9cf
("ACPI: platform_profile: Avoid initializing on non-ACPI platforms"),
so laptops that boot with a devicetree get no profiles at all, and
input drivers that call platform_profile_cycle() fail to load there.

Register the class always, and create the legacy interface only when
ACPI has set up /sys/firmware/acpi/. Drop the ACPI dependency.

Signed-off-by: Alexandru Marc Serdeliuc <serdeliuk@yahoo.com>
---
 .../userspace-api/sysfs-platform_profile.rst       |  3 ++
 drivers/platform/Kconfig                           |  1 -
 drivers/platform/platform_profile.c                | 54 ++++++++++++++++------
 3 files changed, 43 insertions(+), 15 deletions(-)

diff --git a/Documentation/userspace-api/sysfs-platform_profile.rst b/Documentation/userspace-api/sysfs-platform_profile.rst
index 6613e188242a85faf5c5a8776d0c9dcdc841da4f..f5f4c352e6d80fb9abd5fec825cba4c02b68c1c0 100644
--- a/Documentation/userspace-api/sysfs-platform_profile.rst
+++ b/Documentation/userspace-api/sysfs-platform_profile.rst
@@ -69,6 +69,9 @@ To discover available profiles from the class interface the user can read the
 If a user wants to select a profile for a specific driver, they can do so
 by writing to the ``profile`` attribute of the driver's class device.
 
+The ``/sys/firmware/acpi`` interfaces only exist on systems with ACPI.
+Systems that boot with a devicetree only have the class devices.
+
 This will allow users to set different profiles for different drivers on the
 same system. If the selected profile by individual drivers differs the
 platform profile handler core will display the profile 'custom' to indicate
diff --git a/drivers/platform/Kconfig b/drivers/platform/Kconfig
index b3c2ee948d24eec633a5847fdab9dab3bc0b6811..905a65ab46ff61ccb8a0359762a7e2779bbc6eb7 100644
--- a/drivers/platform/Kconfig
+++ b/drivers/platform/Kconfig
@@ -1,7 +1,6 @@
 # SPDX-License-Identifier: GPL-2.0-only
 config PLATFORM_PROFILE
 	tristate
-	depends on ACPI
 
 source "drivers/platform/mips/Kconfig"
 
diff --git a/drivers/platform/platform_profile.c b/drivers/platform/platform_profile.c
index 5212a5dea1433f629c73618c046f3d99cdb59a90..711f814c3fcb126a4321a81029dc8ed66406e6cb 100644
--- a/drivers/platform/platform_profile.c
+++ b/drivers/platform/platform_profile.c
@@ -25,6 +25,12 @@ static DEFINE_MUTEX(profile_lock);
 static DEFINE_MUTEX(profile_registration_lock);
 static LIST_HEAD(profile_handlers);
 
+/*
+ * The legacy interface is /sys/firmware/acpi/platform_profile, so it is
+ * only there on systems with ACPI
+ */
+static struct kobject *legacy_kobj;
+
 struct platform_profile_handler {
 	struct list_head node;
 	const char *name;
@@ -218,6 +224,12 @@ static ssize_t profile_show(struct device *dev,
 	return sysfs_emit(buf, "%s\n", profile_names[profile]);
 }
 
+static void legacy_notify(void)
+{
+	if (legacy_kobj)
+		sysfs_notify(legacy_kobj, NULL, "platform_profile");
+}
+
 /**
  * profile_store - Set the profile for a class device
  * @dev: The device
@@ -243,7 +255,7 @@ static ssize_t profile_store(struct device *dev,
 			return ret;
 	}
 
-	sysfs_notify(acpi_kobj, NULL, "platform_profile");
+	legacy_notify();
 
 	return count;
 }
@@ -458,7 +470,7 @@ static ssize_t platform_profile_store(struct kobject *kobj,
 			return ret;
 	}
 
-	sysfs_notify(acpi_kobj, NULL, "platform_profile");
+	legacy_notify();
 
 	return count;
 }
@@ -484,6 +496,14 @@ static const struct attribute_group platform_profile_group = {
 	.is_visible = profile_class_is_visible,
 };
 
+static int legacy_update(void)
+{
+	if (!legacy_kobj)
+		return 0;
+
+	return sysfs_update_group(legacy_kobj, &platform_profile_group);
+}
+
 /**
  * platform_profile_notify - Notify class device and legacy sysfs interface
  * @dev: The class device
@@ -493,7 +513,7 @@ void platform_profile_notify(struct device *dev)
 	scoped_cond_guard(mutex_intr, return, &profile_lock) {
 		_notify_class_profile(dev, NULL);
 	}
-	sysfs_notify(acpi_kobj, NULL, "platform_profile");
+	legacy_notify();
 }
 EXPORT_SYMBOL_GPL(platform_profile_notify);
 
@@ -540,7 +560,7 @@ int platform_profile_cycle(void)
 			return err;
 	}
 
-	sysfs_notify(acpi_kobj, NULL, "platform_profile");
+	legacy_notify();
 
 	return 0;
 }
@@ -615,9 +635,9 @@ struct device *platform_profile_register(struct device *dev, const char *name,
 	scoped_guard(mutex, &profile_lock)
 		list_add_tail(&to_pprof_handler(ppdev)->node, &profile_handlers);
 
-	sysfs_notify(acpi_kobj, NULL, "platform_profile");
+	legacy_notify();
 
-	err = sysfs_update_group(acpi_kobj, &platform_profile_group);
+	err = legacy_update();
 	if (err)
 		goto cleanup_cur;
 
@@ -657,8 +677,8 @@ void platform_profile_remove(struct device *dev)
 	ida_free(&platform_profile_ida, pprof->minor);
 	device_unregister(&pprof->dev);
 
-	sysfs_notify(acpi_kobj, NULL, "platform_profile");
-	sysfs_update_group(acpi_kobj, &platform_profile_group);
+	legacy_notify();
+	legacy_update();
 }
 EXPORT_SYMBOL_GPL(platform_profile_remove);
 
@@ -706,23 +726,29 @@ static int __init platform_profile_init(void)
 {
 	int err;
 
-	if (acpi_disabled)
-		return -EOPNOTSUPP;
-
 	err = class_register(&platform_profile_class);
 	if (err)
 		return err;
 
-	err = sysfs_create_group(acpi_kobj, &platform_profile_group);
-	if (err)
+#ifdef CONFIG_ACPI
+	legacy_kobj = acpi_kobj;
+#endif
+	if (!legacy_kobj)
+		return 0;
+
+	err = sysfs_create_group(legacy_kobj, &platform_profile_group);
+	if (err) {
+		legacy_kobj = NULL;
 		class_unregister(&platform_profile_class);
+	}
 
 	return err;
 }
 
 static void __exit platform_profile_exit(void)
 {
-	sysfs_remove_group(acpi_kobj, &platform_profile_group);
+	if (legacy_kobj)
+		sysfs_remove_group(legacy_kobj, &platform_profile_group);
 	class_unregister(&platform_profile_class);
 }
 subsys_initcall(platform_profile_init);

-- 
2.51.0


