Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.30.98
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796176394;
	b=NfBZRa/LI9hZ15UD6hVmQxicKfRxIgNDMD3dxVwptuerfg9UIohuJYUmuM7xA3Jivsfn
	 sMb1ejoB26Iynzr5CtjyWZs86JY8f6M2LuLLRefINELuhTxXr4VXnBbD9bexRqtWrIEoZ
	 jk+S3CsRZi4biXrQKFVdkCXn9NMx+dja1DeH/JO2T+O3HspV/zduOvbHjy4ktef4ZA3iA
	 trfSevwashlAEyKS1L0hVz6zbAYNWb8YAsww0wI7Icd3xUnKAVF8DzFy0Is1o6yzpw4xm
	 DcjCR4XyvYOS9gpJ8g5YFsZ7ujWa9RVfyUzS9/j+Xk25GfSgnI3sfVBxw81DWQAtdxg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796176394;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=mWXNOvhboE28uuw8KmsuRmOH/B4uUZFEHKsYuEYtdWM=;
	b=bzPXVg4rmI+mItbDVogDBwNWaau2SXE3xmzaKVXw3UJbVHMIe2szue8REbe6aWgGy3tc
	 eoEzmh1OUaPLjXZrb+TS1ccJLiEbWRQtZBA2+BF1GgsK2p5yi00fryPBROCWtx3/hDr6g
	 c2Slbl1bGYOhPABC/EjNNQzabCq9f5qCx+l6OM0pvrPi69I3lRsEOi3t8uYDxlYB44V8h
	 8VVwFSTm5yAAKmogx48ziD76KKyDl17Ht0JWTfCUlm6FwhcztZaHO1cDql1A3yrrgmbe5
	 gVpySl1QI85gG2mqEomIaRIE9JdVa/hWcrgxqHYsYgxi8kNad4jZ+uaRl/8gq7xc+Sg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.alibaba.com;
	spf=pass smtp.mailfrom=linux.alibaba.com;
	dkim=pass header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=Y5I6hodG;
	arc=none smtp.remote-ip=115.124.30.98
Received: from out30-98.freemail.mail.aliyun.com (out30-98.freemail.mail.aliyun.com [115.124.30.98])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 83F09606A337;
	Wed,  2 Dec 2026 01:53:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 83F09606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=Y5I6hodG
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1796176388; h=From:To:Subject:Date:Message-ID:MIME-Version;
	bh=mWXNOvhboE28uuw8KmsuRmOH/B4uUZFEHKsYuEYtdWM=;
	b=Y5I6hodGMnfdBP4w6dv5xhivlmVXVZPbNCfP3CzijYLwvgAQz3pzSKo5EbaE39V9LzkSQBF3tA44qsM/wYSAsRvqLJamH04XdLl8TM4HXlHVmYl9rBZf7zsPmQqefr7gZjgG8h+OznLbaOLF2oXtz7JoE47JFoWsA37dDUPN8MU=
X-Alimail-AntiSpam:AC=PASS;BC=-1|-1;BR=01201311R111e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033037033178;MF=jianjun.wang@linux.alibaba.com;NM=1;PH=DS;RN=12;SR=0;TI=SMTPD_---0XG53H4O_1796176386;
Received: from L-F9NL024XF6(mailfrom:jianjun.wang@linux.alibaba.com fp:SMTPD_---0XG53H4O_1796176386 cluster:ay36)
          by smtp.aliyun-inc.com;
          Wed, 02 Dec 2026 09:53:07 +0800
From: Jianjun Wang <jianjun.wang@linux.alibaba.com>
To: Sunil V L <sunilvl@ventanamicro.com>
Cc: "Rafael J . Wysocki" <rafael@kernel.org>,
	Len Brown <lenb@kernel.org>,
	Paul Walmsley <pjw@kernel.org>,
	Palmer Dabbelt <palmer@dabbelt.com>,
	Albert Ou <aou@eecs.berkeley.edu>,
	Alexandre Ghiti <alex@ghiti.fr>,
	linux-acpi@vger.kernel.org,
	linux-riscv@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	jianjun.wang@linux.alibaba.com,
	yanhui.wjj@alibaba-inc.com
Subject: [PATCH] ACPI: RISC-V: Set up DMA ranges from _DMA
Date: Wed,  2 Dec 2026 09:53:03 +0800
Message-ID: <20261202015303.5695-1-jianjun.wang@linux.alibaba.com>
X-Mailer: git-send-email 2.50.1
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

RISC-V uses the empty acpi_arch_dma_setup() stub and does not install
DMA range maps from _DMA. On systems where a host bridge translates
DMA addresses, dma-direct therefore lacks the translation between
CPU physical addresses and device-visible DMA addresses.

Implement the RISC-V hook using acpi_dma_get_range(). Install the
returned map, set bus_dma_limit to the highest DMA address covered
by the windows, and constrain the existing streaming and coherent
DMA masks without widening them.

Preserve an existing map across repeated DMA configuration calls.
Leave the addressing configuration unchanged when no map is returned.

Signed-off-by: Jianjun Wang <jianjun.wang@linux.alibaba.com>
---
 drivers/acpi/riscv/Makefile |  2 +-
 drivers/acpi/riscv/dma.c    | 32 ++++++++++++++++++++++++++++++++
 include/linux/acpi.h        |  2 +-
 3 files changed, 34 insertions(+), 2 deletions(-)
 create mode 100644 drivers/acpi/riscv/dma.c

diff --git a/drivers/acpi/riscv/Makefile b/drivers/acpi/riscv/Makefile
index 1284a076fa88..779d654bb0ee 100644
--- a/drivers/acpi/riscv/Makefile
+++ b/drivers/acpi/riscv/Makefile
@@ -1,5 +1,5 @@
 # SPDX-License-Identifier: GPL-2.0-only
-obj-y					+= rhct.o init.o irq.o
+obj-y					+= rhct.o init.o irq.o dma.o
 obj-$(CONFIG_ACPI_PROCESSOR_IDLE)	+= cpuidle.o
 obj-$(CONFIG_ACPI_CPPC_LIB)		+= cppc.o
 obj-$(CONFIG_ACPI_RIMT)			+= rimt.o
diff --git a/drivers/acpi/riscv/dma.c b/drivers/acpi/riscv/dma.c
new file mode 100644
index 000000000000..7caac6f56fe4
--- /dev/null
+++ b/drivers/acpi/riscv/dma.c
@@ -0,0 +1,32 @@
+// SPDX-License-Identifier: GPL-2.0-only
+#include <linux/acpi.h>
+#include <linux/device.h>
+#include <linux/dma-direct.h>
+
+void acpi_arch_dma_setup(struct device *dev)
+{
+	const struct bus_dma_region *map = NULL;
+	u64 end, mask;
+	int ret;
+
+	if (dev->dma_range_map) {
+		dev_dbg(dev, "dma_range_map already set\n");
+		return;
+	}
+
+	ret = acpi_dma_get_range(dev, &map);
+	if (ret || !map)
+		return;
+
+	if (!dev->dma_mask) {
+		dev_warn(dev, "DMA mask not set\n");
+		dev->dma_mask = &dev->coherent_dma_mask;
+	}
+
+	end = dma_range_map_max(map);
+	mask = DMA_BIT_MASK(ilog2(end) + 1);
+	dev->bus_dma_limit = end;
+	dev->dma_range_map = map;
+	dev->coherent_dma_mask = min(dev->coherent_dma_mask, mask);
+	*dev->dma_mask = min(*dev->dma_mask, mask);
+}
diff --git a/include/linux/acpi.h b/include/linux/acpi.h
index 9d3f039ebd94..ecca64f2cdd4 100644
--- a/include/linux/acpi.h
+++ b/include/linux/acpi.h
@@ -266,7 +266,7 @@ acpi_numa_processor_affinity_init(struct acpi_srat_cpu_affinity *pa) { }
 
 void acpi_numa_x2apic_affinity_init(struct acpi_srat_x2apic_cpu_affinity *pa);
 
-#if defined(CONFIG_ARM64) || defined(CONFIG_LOONGARCH)
+#if defined(CONFIG_ARM64) || defined(CONFIG_LOONGARCH) || defined(CONFIG_RISCV)
 void acpi_arch_dma_setup(struct device *dev);
 #else
 static inline void acpi_arch_dma_setup(struct device *dev) { }
-- 
2.25.1

