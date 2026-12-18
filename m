Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797589026;
	b=Yj0JGdJdNbSf/iOV6DjNflV9E1BJd5ty3E1HCl6OciF1G7qZQh63Sgnyl60Cd28UMkWe
	 nvemA2iJQHdZSC8mHjUv2kignn4Shb9GCm820Lgu+P9583zJ7SH5QfRKPo0GRtGORIENx
	 xf74GaniCfOAWnR9AOEXMk1HCMNSvGfqwih7wcZhNmvkkvyytZZUm/5T41uGae8/Ji1Jl
	 XRKh8nKwm9Vfq6srBcCEfkTvuczJ+9xiFiDWS8Nv7DQZQS9xXF5sQkvvCSfScMYtnxMlE
	 vpAeMyibW1I1w+xdlVsHzStgxvK4lxxiXdBS0mv6R5ONjxvdaxUTj3OxC9LUlGMNHxw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797589026;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=SWiNfZPE3XL9iqsSc6ZGEuB1QLLFxYP7TrHF+EDSZfA=;
	b=P1Mq7BBWv41lWHTKr7CwZnzvV0DlbEPa67oKtNCfPYqO2+yHLXDAtva57J0cCE4S7l3/
	 ujYW1OcUs7cwUuVt5zv4uFMqIQEVV1wzYlW//yxpube8qRkBspMyjWxmwN8Z8S/P3pcNs
	 IggHXEMLmL/FVwFxOgJeGwAzQ0IkbCHhldyDuDEN6DjPn/fqp/8HS2HTMsm8ouDMNhYFS
	 hgvt9R8qdhCI1nMNtmQ6lSqxY7QidX4sBV5bjWQE1K/0ScW0pWfsqXfjgBtDg+DzN0z+O
	 LghrE4hqdFf1RVaJHNaPrOh2hJ2Okz9Oepb8R6DziZWdEGaLq6hNH+9b9CvyCyZlgAA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Y3sDo1XA;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CF04A606A32F;
	Fri, 18 Dec 2026 10:17:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Y3sDo1XA
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797589026;
	b=cnkck5b5L2aPPLRqC+S9547THAim0bj1YS6CuZKw1zy6H0z+gXSL1ci70qDHSYikhkcP
	 teEo5BV+I3rDziIpjM9pL3/Vwmka8kyA66Gooaju0z79IeVMevUg+j5wTUR+Xh5rXbqQU
	 8CVR7TvxKyYqSxgKVfc3q+Lc7RxavhNWfnSywFZteMJ1zky16Fp/g49Fx7IVVhnkVWTMG
	 qEcX+JpcqnGxA53vu0MmSvvB7H5eqZS6+/RgH+RSOdiS9c70eLXjECTSHkHwULqMHUhxo
	 NCYF9EOn18MF+oRF1NQUNem5x4v7RN3DpMvM0eRoH+DkqmDmtTzgrpkPIpusQ9vbvgw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797589026;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=SWiNfZPE3XL9iqsSc6ZGEuB1QLLFxYP7TrHF+EDSZfA=;
	b=EIsGXvqTQMwRACvCexWJYC0/JNwHE7phKo8KDShrhR+bwKYqnw6sM4C5AI8Chnh5bKGs
	 OOhbmVLsYYr9utO+Y6epqRK7XzIDslhu1cjXNxLnxoaOM2vOBVWFwzkK6TvmvJJQFi5C7
	 Zh0KWKYKCzlPbzbOEuPKjt4wSUpovwXJExghzet9Oxk5Dt7um7KcJ7T7NR9tjsW2ra0KR
	 GS7f3WxLpem5DxS8nh/QLOCkgyrymD6oIWtPXCHhuu5fQ76Rdlpcp4QXnWwYKJqtEYLB9
	 QaxMSKw0mCjmeJOTu83l6b4UOmOKxsr0dTEXv7Sz9Cq1bFZEJgtyYQrSAfgdgw5wgHA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id CF4D51F000DC;
	Fri, 18 Dec 2026 10:17:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797589026;
	bh=SWiNfZPE3XL9iqsSc6ZGEuB1QLLFxYP7TrHF+EDSZfA=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=Y3sDo1XAMuYvYE9Rw2569QSwDJ7QDuFD5OOx3MhSYMu00e8vYsltpqMl6lIJKhaJQ
	 YbA/F0HVTkVnqi/B34Y6WTC66+VmMRg+Te+DFZNGAXwLL4P7RdUoSzFHviSfmv4Eql
	 o2NXkfPwbUe0bHSGG7n+QMraGUFSnLitPEORXNNpiMNZLSSTGJmprBEq9kYJ+PmKBW
	 GkGDrmLt86oXwrwkBRcByxK2eHz7UL6YKX09XcUliMhmFnKkM6HeRbTNVX2Hs63XLh
	 zVLF+6+ZTfSrwwkhDpiXYm+XvM2Ea66UAq4q4K7lifP9ppkTZMJjKyqYvx6bsbGxgP
	 lRMseBkBkKzGQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 58A3355210;
	Fri, 18 Dec 2026 10:17:05 +0000 (UTC)
From: Alexandru Marc Serdeliuc via B4 Relay <devnull+serdeliuk.yahoo.com@kernel.org>
Date: Fri, 18 Dec 2026 11:18:09 +0100
Subject: [PATCH 1/2] platform: Move platform_profile out of drivers/acpi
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
Message-Id: <20261218-platform-profile-generic-v1-1-5740bee32e4c@yahoo.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797589088; l=4732;
 i=serdeliuk@yahoo.com; s=20240326; h=from:subject:message-id;
 bh=fdHsxSrLysgohf6STFQC3sFRjlo6MVz6klNjqhtI0fI=;
 b=axp8CdYnzYRb5N3bktafjJg9Vuy82mWLncWxi4qhJ4DnGZURZnjWKOJKXnQhpD1MAiWNuYxRb
 kw16V9AZ7MiBW/vOL/r+U4jj29vMXaXXE79xu/nYcq2y6TLkWJx8zCo
X-Developer-Key: i=serdeliuk@yahoo.com; a=ed25519;
 pk=aWyveUE11qfDOOlRIFayXukrNn39BvZ9k9uq94dAsgY=
X-Endpoint-Received: by B4 Relay for serdeliuk@yahoo.com/20240326 with
 auth_id=147
X-Original-From: Alexandru Marc Serdeliuc <serdeliuk@yahoo.com>
Reply-To: serdeliuk@yahoo.com
Content-Transfer-Encoding: 7bit

From: Alexandru Marc Serdeliuc <serdeliuk@yahoo.com>

platform_profile is used by laptop drivers on every architecture, and
apart from the legacy /sys/firmware/acpi/platform_profile file it does
not use ACPI. Laptops that boot with a devicetree, like the Snapdragon
based ones, cannot use it while it lives in drivers/acpi.

Move it to drivers/platform/, next to the platform drivers that use it,
under the new symbol PLATFORM_PROFILE. ACPI_PLATFORM_PROFILE stays and
selects it, so the drivers that select ACPI_PLATFORM_PROFILE need no
change. PLATFORM_PROFILE still depends on ACPI, the next patch removes
that. The file stays with the ACPI maintainers.

drivers/platform/ links after drivers/cpufreq/, and amd-pstate registers
a profile from a device_initcall when built in. Register the class from
a subsys_initcall, so it is there before any user. acpi_init() is a
subsys_initcall too and links first, so acpi_kobj is still set up in
time.

Signed-off-by: Alexandru Marc Serdeliuc <serdeliuk@yahoo.com>
---
 MAINTAINERS                                   | 2 ++
 drivers/acpi/Kconfig                          | 2 ++
 drivers/acpi/Makefile                         | 1 -
 drivers/platform/Kconfig                      | 4 ++++
 drivers/platform/Makefile                     | 1 +
 drivers/{acpi => platform}/platform_profile.c | 2 +-
 6 files changed, 10 insertions(+), 2 deletions(-)

diff --git a/MAINTAINERS b/MAINTAINERS
index 38fdab4554c68108289c910b8ba1d336a1d8237a..84f9a49c74b6ee39f300444ace580b77b5779515 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -291,11 +291,13 @@ F:	arch/x86/pci/acpi.c
 F:	drivers/acpi/
 F:	drivers/pci/*/*acpi*
 F:	drivers/pci/*acpi*
+F:	drivers/platform/platform_profile.c
 F:	drivers/pnp/pnpacpi/
 F:	include/acpi/
 F:	include/linux/acpi.h
 F:	include/linux/fwnode.h
 F:	include/linux/fw_table.h
+F:	include/linux/platform_profile.h
 F:	lib/fw_table.c
 F:	rust/kernel/acpi.rs
 F:	tools/power/acpi/
diff --git a/drivers/acpi/Kconfig b/drivers/acpi/Kconfig
index fa3eb52b22cd84045ceb1e305d99b7e600d2ab2e..8423165b9cca1969c4765111c4576f8e0bc7e006 100644
--- a/drivers/acpi/Kconfig
+++ b/drivers/acpi/Kconfig
@@ -351,8 +351,10 @@ config ACPI_THERMAL
 	  To compile this driver as a module, choose M here:
 	  the module will be called thermal.
 
+# The platform_profile drivers select this, it pulls in the generic code
 config ACPI_PLATFORM_PROFILE
 	tristate
+	select PLATFORM_PROFILE
 
 config ACPI_CUSTOM_DSDT_FILE
 	string "Custom DSDT Table file to include"
diff --git a/drivers/acpi/Makefile b/drivers/acpi/Makefile
index 91584a3c1e0169483b24e8b3682cdb6fb6e791b5..4cf9500830b2f162f7f073a6a34e5d4ff55c6fc5 100644
--- a/drivers/acpi/Makefile
+++ b/drivers/acpi/Makefile
@@ -91,7 +91,6 @@ obj-$(CONFIG_ACPI_PROCESSOR)	+= processor.o
 obj-$(CONFIG_ACPI)		+= container.o
 obj-$(CONFIG_ACPI_THERMAL_LIB)	+= thermal_lib.o
 obj-$(CONFIG_ACPI_THERMAL)	+= thermal.o
-obj-$(CONFIG_ACPI_PLATFORM_PROFILE) 	+= platform_profile.o
 obj-$(CONFIG_ACPI_NFIT)		+= nfit/
 obj-$(CONFIG_ACPI_NHLT)		+= nhlt.o
 obj-$(CONFIG_ACPI_NUMA)		+= numa/
diff --git a/drivers/platform/Kconfig b/drivers/platform/Kconfig
index 312788f249c950c1284b1d6beb3f1ac7a4c4bd54..b3c2ee948d24eec633a5847fdab9dab3bc0b6811 100644
--- a/drivers/platform/Kconfig
+++ b/drivers/platform/Kconfig
@@ -1,4 +1,8 @@
 # SPDX-License-Identifier: GPL-2.0-only
+config PLATFORM_PROFILE
+	tristate
+	depends on ACPI
+
 source "drivers/platform/mips/Kconfig"
 
 source "drivers/platform/loongarch/Kconfig"
diff --git a/drivers/platform/Makefile b/drivers/platform/Makefile
index fa322e7f8716561493aefcdbc344c9ab4a949e22..9327217400b74a7c3be334b4e637e878a427e8f3 100644
--- a/drivers/platform/Makefile
+++ b/drivers/platform/Makefile
@@ -3,6 +3,7 @@
 # Makefile for linux/drivers/platform
 #
 
+obj-$(CONFIG_PLATFORM_PROFILE)	+= platform_profile.o
 obj-$(CONFIG_X86)		+= x86/
 obj-$(CONFIG_LOONGARCH)		+= loongarch/
 obj-$(CONFIG_MELLANOX_PLATFORM)	+= mellanox/
diff --git a/drivers/acpi/platform_profile.c b/drivers/platform/platform_profile.c
similarity index 99%
rename from drivers/acpi/platform_profile.c
rename to drivers/platform/platform_profile.c
index b4c91d57f3d486508010293779c06ff6f153c0e7..5212a5dea1433f629c73618c046f3d99cdb59a90 100644
--- a/drivers/acpi/platform_profile.c
+++ b/drivers/platform/platform_profile.c
@@ -725,7 +725,7 @@ static void __exit platform_profile_exit(void)
 	sysfs_remove_group(acpi_kobj, &platform_profile_group);
 	class_unregister(&platform_profile_class);
 }
-module_init(platform_profile_init);
+subsys_initcall(platform_profile_init);
 module_exit(platform_profile_exit);
 
 MODULE_AUTHOR("Mark Pearson <markpearson@lenovo.com>");

-- 
2.51.0


