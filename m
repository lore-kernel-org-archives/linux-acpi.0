Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=82.195.75.108
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796861837;
	b=suIbkVuqt8mAkF68a/hc5F5WM7G+V3xLWWw3PgHQ+fq+R5TRzGOqsZJPB2j29KGDT/aK
	 mTlVUpjUwX37yHzMyCIZadKpoHRvG6jJ+1UlGgm/+zYsS6W6guwiALOpmGqARvHsaJWH+
	 +WECJe0YMExvhaD0wlfD8EWf8HMWjC6EMtIozn3NCEVD3PKIiCZmoUbczVQpEPouI8hb1
	 c9WS8SQlgoWRIEatJ54OzAqxHxZ4jm0B1PnMOvoCkVtCE0LYwhlJ88SwJUW8vUiS9p0rI
	 rDMepek/K3Bd6lRMWhVvzI2N4rSbI5RAJdY+0TpgFPqJn9SJGlc74VYIRoPvSWQUtxg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796861837;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Debian-User;
	bh=H4sCXIZsjnl309VXCJhf13XsXpGG7G1LG2iEuQtZrfY=;
	b=Umlq3iKIhSdK83yTZA8IykNnU8eYtHWC3BhLfxolRPeFl2vj55SxJe/TJLHwPtJ6HiRR
	 7zoCXEiG2BTYV2vtXAssIAgISc/z1uC+A4HM9V84MJfmj9EVY9LvOPdmgYhwuleoBLLe2
	 ydqBh4nTabUGPwKVGuPpRvCtu8j/DnOYzUKiI3BhfSpCAGbTwmC9HFN2N6aEKcIlYd6rf
	 8T7TszpYzNBXckhdP4H7Sy5cWDLdDvDkml4IOatrB6zjZKUv2nCsH5efdhxCUchs5gCYl
	 Y8fPomKe1/qFkB00BPtGLSR7wiw0wSCXsyKo5QAIBiW1J1rD6PyTlv1Fe1kwglM3VBg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=debian.org;
	spf=pass smtp.mailfrom=debian.org;
	dkim=pass header.d=debian.org header.i=@debian.org header.a=rsa-sha256 header.s=smtpauto.stravinsky header.b=WPeKSL18;
	arc=none smtp.remote-ip=82.195.75.108
Received: from stravinsky.debian.org (stravinsky.debian.org [82.195.75.108])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1FB6A606A689;
	Thu, 10 Dec 2026 00:17:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1FB6A606A689
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=debian.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=debian.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=debian.org header.i=@debian.org header.a=rsa-sha256 header.s=smtpauto.stravinsky header.b=WPeKSL18
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=debian.org;
	s=smtpauto.stravinsky; h=X-Debian-User:Content-Transfer-Encoding:MIME-Version
	:References:In-Reply-To:Message-Id:Date:Subject:Cc:To:From:Reply-To:
	Content-Type:Content-ID:Content-Description;
	bh=H4sCXIZsjnl309VXCJhf13XsXpGG7G1LG2iEuQtZrfY=; b=WPeKSL18pWYPlLYPAcdDXfRFck
	4D9uTFBjzLUycVRbdWm1R0peWjXcvMyDaH6CuP5F3yDzBbn1ZSC99niY7TyRRA/YD2XOahF5hddXW
	zLPm6Xf+oLtLlzXM6X0krAdicYKNj7fVJAPuFch0/1tGpFT1QXMFujVS3ura19uMUztRgSxjH4V9j
	XQs+NeXhDuYOsnUzUEXisxni06rnLip3hsWPMoRjMu+QB+DSZiqsTRhzD1kzLwJig/BzWJXyb1595
	XbPJJ1fsW4QPPjj4xI/XshD+mJxhtIH8w27sCPgcURqgTVUKjifbBsW/6lmqucKj46BMZTk2M+CRj
	ruZyiDGw==;
Received: from authenticated-user
	by stravinsky.debian.org with esmtpsa (TLS1.3:ECDHE_X25519__RSA_PSS_RSAE_SHA256__AES_256_GCM:256)
	(Exim 4.96)
	(envelope-from <fourdollars@debian.org>)
	id 1xbRqP-0008OS-25;
	Thu, 10 Dec 2026 00:17:10 +0000
From: Shih-Yuan Lee <fourdollars@debian.org>
To: Mark Brown <broonie@kernel.org>,
	Andy Shevchenko <andriy.shevchenko@linux.intel.com>,
	Mika Westerberg <mika.westerberg@linux.intel.com>,
	"Rafael J. Wysocki" <rafael@kernel.org>
Cc: Len Brown <lenb@kernel.org>,
	Hans de Goede <hansg@kernel.org>,
	=?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
	Daniel Mack <daniel@zonque.org>,
	Haojian Zhuang <haojian.zhuang@gmail.com>,
	Robert Jarzmik <robert.jarzmik@free.fr>,
	Lukas Wunner <lukas@wunner.de>,
	linux-spi@vger.kernel.org,
	linux-acpi@vger.kernel.org,
	platform-driver-x86@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Shih-Yuan Lee <fourdollars@debian.org>
Subject: [PATCH v18 4/6] ACPI: LPSS: extract shared LPSS private register context helpers
Date: Thu, 10 Dec 2026 08:11:53 +0800
Message-Id: <20261210001155.12001-5-fourdollars@debian.org>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261210001155.12001-1-fourdollars@debian.org>
References: <20261210001155.12001-1-fourdollars@debian.org>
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
X-Debian-User: fourdollars

Move the Intel Lynxpoint / Wildcat Point / Baytrail / Braswell LPSS
private register reset definitions, register count, and save/restore
helpers out of drivers/acpi/x86/lpss.c into a shared header
include/linux/platform_data/x86/lpss.h.

This allows PCI-mode LPSS drivers such as spi-pxa2xx-pci to reuse the
same reset deassertion and private register context save/restore logic
across system sleep without duplicating the definitions or loops.

Signed-off-by: Shih-Yuan Lee <fourdollars@debian.org>
---
 drivers/acpi/x86/lpss.c                | 44 +++++--------------
 include/linux/platform_data/x86/lpss.h | 60 ++++++++++++++++++++++++++
 2 files changed, 70 insertions(+), 34 deletions(-)
 create mode 100644 include/linux/platform_data/x86/lpss.h

diff --git a/drivers/acpi/x86/lpss.c b/drivers/acpi/x86/lpss.c
index 0171eef00484..e7aa333643e9 100644
--- a/drivers/acpi/x86/lpss.c
+++ b/drivers/acpi/x86/lpss.c
@@ -17,6 +17,7 @@
 #include <linux/pci.h>
 #include <linux/platform_device.h>
 #include <linux/platform_data/x86/clk-lpss.h>
+#include <linux/platform_data/x86/lpss.h>
 #include <linux/platform_data/x86/pmc_atom.h>
 #include <linux/pm_domain.h>
 #include <linux/pm_runtime.h>
@@ -40,9 +41,6 @@
 
 /* Offsets relative to LPSS_PRIVATE_OFFSET */
 #define LPSS_CLK_DIVIDER_DEF_MASK	(BIT(1) | BIT(16))
-#define LPSS_RESETS			0x04
-#define LPSS_RESETS_RESET_FUNC		BIT(0)
-#define LPSS_RESETS_RESET_APB		BIT(1)
 #define LPSS_GENERAL			0x08
 #define LPSS_GENERAL_LTR_MODE_SW	BIT(2)
 #define LPSS_GENERAL_UART_RTS_OVRD	BIT(3)
@@ -58,8 +56,6 @@
 #define LPSS_TX_INT			0x20
 #define LPSS_TX_INT_MASK		BIT(1)
 
-#define LPSS_PRV_REG_COUNT		9
-
 /* LPSS Flags */
 #define LPSS_CLK			BIT(0)
 #define LPSS_CLK_GATE			BIT(1)
@@ -144,15 +140,9 @@ static void lpss_uart_setup(struct lpss_private_data *pdata)
 	}
 }
 
-static void lpss_deassert_reset(struct lpss_private_data *pdata)
+static void acpi_lpss_deassert_reset(struct lpss_private_data *pdata)
 {
-	unsigned int offset;
-	u32 val;
-
-	offset = pdata->dev_desc->prv_offset + LPSS_RESETS;
-	val = readl(pdata->mmio_base + offset);
-	val |= LPSS_RESETS_RESET_APB | LPSS_RESETS_RESET_FUNC;
-	writel(val, pdata->mmio_base + offset);
+	lpss_deassert_reset(pdata->mmio_base + pdata->dev_desc->prv_offset);
 }
 
 /*
@@ -189,7 +179,7 @@ static void byt_i2c_setup(struct lpss_private_data *pdata)
 			pmc_atom_d3_mask &= ~(BIT_LPSS2_F1_I2C1 << (uid - 1));
 	}
 
-	lpss_deassert_reset(pdata);
+	acpi_lpss_deassert_reset(pdata);
 
 	if (readl(pdata->mmio_base + pdata->dev_desc->prv_offset))
 		pdata->fixed_clk_rate = 133000000;
@@ -333,7 +323,7 @@ static const struct lpss_device_desc bsw_spi_dev_desc = {
 	.flags = LPSS_CLK | LPSS_CLK_GATE | LPSS_CLK_DIVIDER | LPSS_SAVE_CTX
 			| LPSS_NO_D3_DELAY,
 	.prv_offset = 0x400,
-	.setup = lpss_deassert_reset,
+	.setup = acpi_lpss_deassert_reset,
 	.properties = bsw_spi_properties,
 };
 
@@ -816,15 +806,8 @@ static void acpi_lpss_set_ltr(struct device *dev, s32 val)
 static void acpi_lpss_save_ctx(struct device *dev,
 			       struct lpss_private_data *pdata)
 {
-	unsigned int i;
-
-	for (i = 0; i < LPSS_PRV_REG_COUNT; i++) {
-		unsigned long offset = i * sizeof(u32);
-
-		pdata->prv_reg_ctx[i] = __lpss_reg_read(pdata, offset);
-		dev_dbg(dev, "saving 0x%08x from LPSS reg at offset 0x%02lx\n",
-			pdata->prv_reg_ctx[i], offset);
-	}
+	lpss_save_ctx(dev, pdata->mmio_base + pdata->dev_desc->prv_offset,
+		      pdata->prv_reg_ctx);
 }
 
 /**
@@ -837,15 +820,8 @@ static void acpi_lpss_save_ctx(struct device *dev,
 static void acpi_lpss_restore_ctx(struct device *dev,
 				  struct lpss_private_data *pdata)
 {
-	unsigned int i;
-
-	for (i = 0; i < LPSS_PRV_REG_COUNT; i++) {
-		unsigned long offset = i * sizeof(u32);
-
-		__lpss_reg_write(pdata->prv_reg_ctx[i], pdata, offset);
-		dev_dbg(dev, "restoring 0x%08x to LPSS reg at offset 0x%02lx\n",
-			pdata->prv_reg_ctx[i], offset);
-	}
+	lpss_restore_ctx(dev, pdata->mmio_base + pdata->dev_desc->prv_offset,
+			 pdata->prv_reg_ctx);
 }
 
 static void acpi_lpss_d3_to_d0_delay(struct lpss_private_data *pdata)
@@ -882,7 +858,7 @@ static int acpi_lpss_activate(struct device *dev)
 	 * recognize the device.
 	 */
 	if (pdata->dev_desc->flags & (LPSS_SAVE_CTX | LPSS_SAVE_CTX_ONCE))
-		lpss_deassert_reset(pdata);
+		acpi_lpss_deassert_reset(pdata);
 
 	if (pdata->dev_desc->flags & LPSS_SAVE_CTX_ONCE)
 		acpi_lpss_save_ctx(dev, pdata);
diff --git a/include/linux/platform_data/x86/lpss.h b/include/linux/platform_data/x86/lpss.h
new file mode 100644
index 000000000000..3bbe26108343
--- /dev/null
+++ b/include/linux/platform_data/x86/lpss.h
@@ -0,0 +1,60 @@
+/* SPDX-License-Identifier: GPL-2.0-only */
+/*
+ * Intel Low Power Subsystem private register definitions and helpers.
+ *
+ * Copyright (C) 2014-2015, Intel Corporation
+ */
+
+#ifndef __PLATFORM_DATA_X86_LPSS_H
+#define __PLATFORM_DATA_X86_LPSS_H
+
+#include <linux/bits.h>
+#include <linux/dev_printk.h>
+#include <linux/io.h>
+#include <linux/types.h>
+
+/* Offsets relative to LPSS private register base */
+#define LPSS_RESETS			0x04
+#define LPSS_RESETS_RESET_FUNC		BIT(0)
+#define LPSS_RESETS_RESET_APB		BIT(1)
+
+#define LPSS_PRV_REG_COUNT		9
+
+static inline void lpss_deassert_reset(void __iomem *prv_base)
+{
+	u32 val;
+
+	val = readl(prv_base + LPSS_RESETS);
+	val |= LPSS_RESETS_RESET_APB | LPSS_RESETS_RESET_FUNC;
+	writel(val, prv_base + LPSS_RESETS);
+}
+
+static inline void lpss_save_ctx(struct device *dev, void __iomem *prv_base,
+				 u32 *ctx)
+{
+	unsigned int i;
+
+	for (i = 0; i < LPSS_PRV_REG_COUNT; i++) {
+		unsigned long offset = i * sizeof(u32);
+
+		ctx[i] = readl(prv_base + offset);
+		dev_dbg(dev, "saving 0x%08x from LPSS reg at offset 0x%02lx\n",
+			ctx[i], offset);
+	}
+}
+
+static inline void lpss_restore_ctx(struct device *dev, void __iomem *prv_base,
+				    const u32 *ctx)
+{
+	unsigned int i;
+
+	for (i = 0; i < LPSS_PRV_REG_COUNT; i++) {
+		unsigned long offset = i * sizeof(u32);
+
+		writel(ctx[i], prv_base + offset);
+		dev_dbg(dev, "restoring 0x%08x to LPSS reg at offset 0x%02lx\n",
+			ctx[i], offset);
+	}
+}
+
+#endif /* __PLATFORM_DATA_X86_LPSS_H */
-- 
2.39.5

