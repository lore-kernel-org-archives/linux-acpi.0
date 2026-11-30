Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796028931;
	b=0vuoT+sN6+H7JmhamMN998Ubymle2s6pSfbIgpDj7/V9aUjyaJqm3Hn2S3aFk3yGevJq
	 cfX+AcL407BbN5KIue6sOqqq9cM9CWk24pG63ioyY5o5M+N5HAkQg5XsuGtS2GIlbPxR2
	 RtaA5XeLXA1PqAblyBX7HLNwDpMY/o1QkKn3OpP28gRtViIUn9hGOS76PWSanJpIDJTL7
	 KhMggk/n+OpoRzptzoisMDM3ByVIPBNytZqsg4FS6FUBRjvebRrvGTG8EYslnG324HSp2
	 iexm493Zw0W0y3GGB178gAH11dI3ReW3v5NFKyfO9sBhv431QUuEGQTnzipy0vkZ3fA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796028931;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer;
	bh=+j1e505NKGh/1OLxS0qo0PBrV5URz7NbcMI2/mv9dEo=;
	b=tnJVBIiUn9A8pumM5ZlIqIw/6UKSuupa6CHV+37+lt8ZbnHBWFIj7PNly+tZKfKoUiMG
	 H2dIXq7tdR+k10pvqTAC8NgkGVRlKrYs8rUYz1fNtt4QT2LhdZgGrcrD1GhJ2qCOr4sEv
	 ntKRlwbbkFAiD1MnMTXR+rf/KxcwjLlFvjdzeBNaIblWHup/XFiCZ8Dfh6K1KMHMtlUa0
	 nilcZsP0sruFgAgcKRMyE9eXhRYC2hM1XFAh77qhm5THSDreWolY03A+6NkGVcmQqAL4r
	 5/gzykcm/wDB2cL5pcKGyRfocfgibEKijf3Bgld8Umvg/68h8QFRYngadIRxV6xDRIg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GeFAGwkO;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E4607606A33A;
	Mon, 30 Nov 2026 08:55:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GeFAGwkO
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B79D11F00897;
	Mon, 30 Nov 2026 08:55:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796028930;
	bh=+j1e505NKGh/1OLxS0qo0PBrV5URz7NbcMI2/mv9dEo=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=GeFAGwkO7wjmmnZvFIAn/yDWlFExaz5ATuaL5J6jA5XE0vru4/ZaivtlL4dGwQUvJ
	 IqriQoS8/d9S70CZZWRPTvxvhV4/RWMFQAoQgv4kdUlf16K4fzs/l1rzdEzRyH8jGA
	 KTnQ0wKnin+lCcTEdParL6RKZ/j+V54uotxWav9PQtx7QunQ1YMXfxqiGZtJJBOnZX
	 Z1WXgXfk1yieb8mVdQo3OWfY3cqCw7cU190Jkk/vYWtCDgEKDcZlBV1jjOL+2iFuOG
	 T+BwwLdxayvNbjctvEeIOwpff2Keb13A8FmpmvT8U2Ksa0gzSxyemgzgioQeCl9xhi
	 DnkNIvFkIZYjA==
From: Lorenzo Pieralisi <lpieralisi@kernel.org>
Date: Mon, 30 Nov 2026 09:54:37 +0100
Subject: [PATCH RFC v2 5/9] clocksource/drivers/arm_arch_timer_mmio:
 Implement arch mem timer deferred probe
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
Message-Id: <20261130-acpi-static-table-irq-probe-defer-v2-5-7e854fe7aecd@kernel.org>
References: <20261130-acpi-static-table-irq-probe-defer-v2-0-7e854fe7aecd@kernel.org>
In-Reply-To: <20261130-acpi-static-table-irq-probe-defer-v2-0-7e854fe7aecd@kernel.org>
To: "Rafael J. Wysocki" <rafael@kernel.org>, 
 Mark Rutland <mark.rutland@arm.com>, Marc Zyngier <maz@kernel.org>, 
 Daniel Lezcano <daniel.lezcano@kernel.org>, 
 Thomas Gleixner <tglx@kernel.org>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Danilo Krummrich <dakr@kernel.org>, Hanjun Guo <guohanjun@huawei.com>, 
 Sudeep Holla <sudeep.holla@kernel.org>, Robin Murphy <robin.murphy@arm.com>, 
 Catalin Marinas <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>, 
 Bartosz Golaszewski <brgl@kernel.org>, 
 Andy Shevchenko <andriy.shevchenko@linux.intel.com>, 
 Leo Yan <leo.yan@arm.com>
Cc: linux-acpi@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, driver-core@lists.linux.dev, 
 Lorenzo Pieralisi <lpieralisi@kernel.org>
X-Mailer: b4 0.15.2

Resolving the arch mem timer IRQ on ACPI systems might require
two-steps if the IRQ is wired to an interrupt controller whose
driver has not probed yet at the time the IRQ mapping is carried
out through acpi_register_gsi(), which would result in an
-EPROBE_DEFER return value that in turn should trigger a
driver probe deferral.

Instead of trying to map an IRQ when the arch mem timer device is
created, stash the GSIs number and flag values in the arch_timer_mem_frame
data structure and use it at driver probe time to map the GSIs.

Add -EPROBE_DEFER handling to the arch mem timer driver so
that it can cope with GSIs that are routed to interrupt controllers
whose driver has not yet probed at the time acpi_register_gsi() is
invoked.

Signed-off-by: Lorenzo Pieralisi <lpieralisi@kernel.org>
---
Cc: Mark Rutland <mark.rutland@arm.com>
Cc: Marc Zyngier <maz@kernel.org>
---
 drivers/acpi/arm64/gtdt.c                 | 42 +++------------
 drivers/clocksource/arm_arch_timer_mmio.c | 90 +++++++++++++++++++++++++++++++
 include/clocksource/arm_arch_timer.h      |  4 ++
 3 files changed, 100 insertions(+), 36 deletions(-)

diff --git a/drivers/acpi/arm64/gtdt.c b/drivers/acpi/arm64/gtdt.c
index 00158c8aa6d9..430016519e09 100644
--- a/drivers/acpi/arm64/gtdt.c
+++ b/drivers/acpi/arm64/gtdt.c
@@ -279,31 +279,20 @@ static int __init gtdt_parse_timer_block(struct acpi_gtdt_timer_block *block,
 			continue;
 		if (gtdt_frame->frame_number >= ARCH_TIMER_MEM_MAX_FRAMES ||
 		    !gtdt_frame->base_address || !gtdt_frame->timer_interrupt)
-			goto error;
+			return -EINVAL;
 
 		frame = &timer_mem->frame[gtdt_frame->frame_number];
 
 		/* duplicate frame */
 		if (frame->valid)
-			goto error;
+			return -EINVAL;
 
-		frame->phys_irq = map_gt_gsi(gtdt_frame->timer_interrupt,
-					     gtdt_frame->timer_flags);
-		if (frame->phys_irq <= 0) {
-			pr_warn("failed to map physical timer irq in frame %d.\n",
-				gtdt_frame->frame_number);
-			goto error;
-		}
+		frame->phys_gsi = gtdt_frame->timer_interrupt;
+		frame->phys_flags = gtdt_frame->timer_flags;
 
 		if (gtdt_frame->virtual_timer_interrupt) {
-			frame->virt_irq =
-				map_gt_gsi(gtdt_frame->virtual_timer_interrupt,
-					   gtdt_frame->virtual_timer_flags);
-			if (frame->virt_irq <= 0) {
-				pr_warn("failed to map virtual timer irq in frame %d.\n",
-					gtdt_frame->frame_number);
-				goto error;
-			}
+			frame->virt_gsi = gtdt_frame->virtual_timer_interrupt;
+			frame->virt_flags = gtdt_frame->virtual_timer_flags;
 		} else {
 			pr_debug("virtual timer in frame %d not implemented.\n",
 				 gtdt_frame->frame_number);
@@ -320,25 +309,6 @@ static int __init gtdt_parse_timer_block(struct acpi_gtdt_timer_block *block,
 	}
 
 	return 0;
-
-error:
-	do {
-		if (gtdt_frame->common_flags & ACPI_GTDT_GT_IS_SECURE_TIMER ||
-		    gtdt_frame->frame_number >= ARCH_TIMER_MEM_MAX_FRAMES)
-			continue;
-
-		frame = &timer_mem->frame[gtdt_frame->frame_number];
-
-		if (frame->phys_irq > 0)
-			acpi_unregister_gsi(gtdt_frame->timer_interrupt);
-		frame->phys_irq = 0;
-
-		if (frame->virt_irq > 0)
-			acpi_unregister_gsi(gtdt_frame->virtual_timer_interrupt);
-		frame->virt_irq = 0;
-	} while (i-- > 0 && gtdt_frame--);
-
-	return -EINVAL;
 }
 
 /*
diff --git a/drivers/clocksource/arm_arch_timer_mmio.c b/drivers/clocksource/arm_arch_timer_mmio.c
index 825f236d0c52..08d051adef67 100644
--- a/drivers/clocksource/arm_arch_timer_mmio.c
+++ b/drivers/clocksource/arm_arch_timer_mmio.c
@@ -10,6 +10,7 @@
 
 #define pr_fmt(fmt) 	"arch_timer_mmio: " fmt
 
+#include <linux/acpi.h>
 #include <linux/clockchips.h>
 #include <linux/interrupt.h>
 #include <linux/io-64-nonatomic-lo-hi.h>
@@ -206,6 +207,92 @@ static void arch_timer_mmio_unmap_frame_irqs(struct arch_timer_mem_frame *frame)
 	arch_timer_mmio_unmap_irq(&frame->virt_irq);
 }
 
+#ifdef CONFIG_ACPI
+static int arch_timer_mmio_map_gsi(struct platform_device *pdev, u32 gsi,
+				   u32 flags, int *irq)
+{
+	int trigger, polarity, ret;
+
+	if (!gsi || *irq)
+		return 0;
+
+	trigger = (flags & ACPI_GTDT_INTERRUPT_MODE) ? ACPI_EDGE_SENSITIVE
+						     : ACPI_LEVEL_SENSITIVE;
+	polarity = (flags & ACPI_GTDT_INTERRUPT_POLARITY) ? ACPI_ACTIVE_LOW
+							  : ACPI_ACTIVE_HIGH;
+
+	ret = acpi_register_gsi(&pdev->dev, gsi, trigger, polarity);
+	if (ret < 0)
+		return ret;
+
+	*irq = ret;
+
+	return 0;
+}
+
+static int arch_timer_mmio_map_frame_gsis(struct platform_device *pdev,
+					  struct arch_timer_mem_frame *frame)
+{
+	int ret;
+
+	ret = arch_timer_mmio_map_gsi(pdev, frame->phys_gsi, frame->phys_flags, &frame->phys_irq);
+	if (ret < 0) {
+		dev_err_probe(&pdev->dev, ret,
+			      "Failed to map physical timer GSI %u for frame @ %pa: %d\n",
+			      frame->phys_gsi, &frame->cntbase, ret);
+		return ret;
+	}
+
+	ret = arch_timer_mmio_map_gsi(pdev, frame->virt_gsi, frame->virt_flags, &frame->virt_irq);
+	if (ret < 0) {
+		dev_err_probe(&pdev->dev, ret,
+			      "Failed to map virtual timer GSI %u for frame @ %pa: %d\n",
+			      frame->virt_gsi, &frame->cntbase, ret);
+		arch_timer_mmio_unmap_irq(&frame->phys_irq);
+		return ret;
+	}
+
+	return 0;
+}
+
+static int arch_timer_mmio_map_gsis(struct platform_device *pdev,
+				    struct arch_timer_mem *gt_block)
+{
+	int i, ret;
+
+	for (i = 0; i < ARCH_TIMER_MEM_MAX_FRAMES; i++) {
+		struct arch_timer_mem_frame *frame = &gt_block->frame[i];
+
+		if (!frame->valid)
+			continue;
+
+		ret = arch_timer_mmio_map_frame_gsis(pdev, frame);
+		if (ret < 0)
+			goto unmap_err;
+	}
+
+	return 0;
+
+unmap_err:
+	for (i--; i >= 0; i--) {
+		struct arch_timer_mem_frame *frame = &gt_block->frame[i];
+
+		if (!frame->valid)
+			continue;
+
+		arch_timer_mmio_unmap_frame_irqs(frame);
+	}
+
+	return ret;
+}
+#else
+static inline int arch_timer_mmio_map_gsis(struct platform_device *pdev,
+					   struct arch_timer_mem *gt_block)
+{
+	return -ENODEV;
+}
+#endif
+
 static void arch_timer_mmio_unmap_irqs(struct arch_timer_mem *gt_block)
 {
 	for (unsigned int i = 0; i < ARCH_TIMER_MEM_MAX_FRAMES; i++) {
@@ -419,6 +506,9 @@ static int arch_timer_mmio_probe(struct platform_device *pdev)
 			return ret;
 	} else {
 		at->gt_block = dev_get_platdata(&pdev->dev);
+		ret = arch_timer_mmio_map_gsis(pdev, at->gt_block);
+		if (ret)
+			return ret;
 	}
 
 	platform_set_drvdata(pdev, at);
diff --git a/include/clocksource/arm_arch_timer.h b/include/clocksource/arm_arch_timer.h
index 2eda895f19f5..c14741519899 100644
--- a/include/clocksource/arm_arch_timer.h
+++ b/include/clocksource/arm_arch_timer.h
@@ -76,6 +76,10 @@ struct arch_timer_mem_frame {
 	size_t size;
 	int phys_irq;
 	int virt_irq;
+	u32 phys_gsi;
+	u32 phys_flags;
+	u32 virt_gsi;
+	u32 virt_flags;
 };
 
 struct arch_timer_mem {

-- 
2.53.0

