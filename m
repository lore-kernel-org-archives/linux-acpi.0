Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=82.195.75.108
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796861828;
	b=XKkReovEogOiAk08rX1cPrXrAwWvGVMUAYkzurxcU0MLwVXl926i5+5er8G7v7vq49Y7
	 RYZie6g+QCmEaI2diihZGmyUW3ABOb19xSSSkWctbOCAlaGDmVkkrG9cZsNCThumMm0NA
	 smMI82Jueq57yEvwVSgjzFpzMfzXcxqgPrAjJ4lT66/VBd3OtITavdT0LroEJEHwcwLXf
	 +ylTRzSpiXwu9hh+MKU0DEgSIHvDzO8rcs8mn9ttU1XfvWJlWPWk8s4nvZuLC69BDX7lx
	 /C0QLhQk//6ww3UgbnEtIOm/fY9U2Doog7ekh8bCnNSHdJx6dr8iwQvaUv42lfkAGSw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796861828;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Debian-User;
	bh=pkU0ddhy1wVdJiKuO/EJpwG2n6ifhCLxorULV1Ho0bY=;
	b=WzUBYalkcsAKoR9NH+jSEmaRc2RoFLR+UFmRHlQTEb0MhSIMuvrxvVXxihKkVqjdxsd3
	 Nf+2WbDk8HqxKrCTDuwk9sySMUXR8dbcUQDyAAcuVl99GQIqjCUa6iFyJUm/hu4G/kxAn
	 9ECGXJmTmAAth9nGgCetJzVo+j4rx/WyHqOl/dp4eQlqoTSQ9y6MHHBlh6ecz/NX79S9H
	 AQRpLfuhHWtNd+S11Gqg6EnSnw+OBKN1ksOTZpQul9hV54lZ5fcE+Dq8Kct4MfoEt2Hdt
	 RSjBN4krRhSGK9RWQuy4bwswJQ+4VIbvNGCu6clN/rD0Me8Cr0TPu4ZIt69Hbx+Aeqg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=debian.org;
	spf=pass smtp.mailfrom=debian.org;
	dkim=pass header.d=debian.org header.i=@debian.org header.a=rsa-sha256 header.s=smtpauto.stravinsky header.b=Vp1t6FpR;
	arc=none smtp.remote-ip=82.195.75.108
Received: from stravinsky.debian.org (stravinsky.debian.org [82.195.75.108])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DD968606A69B;
	Thu, 10 Dec 2026 00:17:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DD968606A69B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=debian.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=debian.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=debian.org header.i=@debian.org header.a=rsa-sha256 header.s=smtpauto.stravinsky header.b=Vp1t6FpR
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=debian.org;
	s=smtpauto.stravinsky; h=X-Debian-User:Content-Transfer-Encoding:MIME-Version
	:References:In-Reply-To:Message-Id:Date:Subject:Cc:To:From:Reply-To:
	Content-Type:Content-ID:Content-Description;
	bh=pkU0ddhy1wVdJiKuO/EJpwG2n6ifhCLxorULV1Ho0bY=; b=Vp1t6FpRvYLzAp2A6qt4AGTV9m
	ozse50OnXztjsVEVhEKGGNPe22okNpA2xtNcyOMXHIIrSPoB6k95hRwHSPIWC94QI/fpHiYl0LySU
	ILmo8mhgijv17o+2UKmhYVlZyNFpt1vr8UO+fFHbrwPgkGg1Hxn3T3WhmxxY8OGdmAg1PRt/0+QEG
	iCvMdRM+uhkvHsOlZiiRFDsaHHPJEPvy5mxO10EGchbYv/DjykY1KMuuB02gf19BI19ZUqishyF7d
	nDf/3c/mp+zs6q4YNwe8oxKtg7ihlaQGvW6fa6F4Ed/EZIWEdZSFdwFVwzxUs8HfYg877DZciCGTW
	e76x5OGQ==;
Received: from authenticated-user
	by stravinsky.debian.org with esmtpsa (TLS1.3:ECDHE_X25519__RSA_PSS_RSAE_SHA256__AES_256_GCM:256)
	(Exim 4.96)
	(envelope-from <fourdollars@debian.org>)
	id 1xbRqG-0008OS-1Y;
	Thu, 10 Dec 2026 00:17:00 +0000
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
Subject: [PATCH v18 2/6] spi: pxa2xx: acquire active PM runtime reference in interrupt handler
Date: Thu, 10 Dec 2026 08:11:51 +0800
Message-Id: <20261210001155.12001-3-fourdollars@debian.org>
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

On a shared interrupt line, ssp_int() can be invoked while the SPI
controller is suspended or transitioning power states. Checking
pm_runtime_suspended() without acquiring a reference before accessing
MMIO registers is not atomic: another thread executing runtime suspend
can drop the last reference and gate the clock immediately after the
check passes. Accessing unclocked registers then leads to PCIe
Completion Timeouts and system hangs.

In addition, request_irq() is called in pxa2xx_spi_probe() before the
clock is enabled, controller registers are initialized, and driver data
is attached, allowing shared interrupts to fire against partially
configured hardware.

Ensure the interrupt handler runs only when the hardware is clocked and
active:
1. Call pm_runtime_get_if_active(dev) in ssp_int() to atomically check
   that the device is active and acquire a PM runtime reference. When
   CONFIG_PM is enabled and the device is not active (return value 0) or
   runtime PM is disabled (return value -EINVAL, e.g. during system
   sleep), return IRQ_NONE immediately without touching MMIO registers.
   When CONFIG_PM is disabled, proceed with servicing the interrupt.
2. On exit, if an active PM reference was acquired (> 0), release it
   via pm_runtime_put_autosuspend() when an interrupt was handled
   (IRQ_HANDLED) to preserve the autosuspend delay, or via
   pm_runtime_put() on IRQ_NONE to avoid refreshing the autosuspend
   timer on foreign interrupts.
3. In pxa2xx_spi_probe(), attach driver data with dev_set_drvdata() and
   move request_irq() after the clock is enabled and hardware registers
   are initialized, right before spi_register_controller(), ensuring
   driver data is available to runtime PM callbacks and no interrupt can
   run against unconfigured hardware. Update error unwinding to match
   the strict LIFO order.

Signed-off-by: Shih-Yuan Lee <fourdollars@debian.org>
---
 drivers/spi/spi-pxa2xx.c | 62 ++++++++++++++++++++++++++++------------
 1 file changed, 43 insertions(+), 19 deletions(-)

diff --git a/drivers/spi/spi-pxa2xx.c b/drivers/spi/spi-pxa2xx.c
index a7c16587f112..4c8e39055e02 100644
--- a/drivers/spi/spi-pxa2xx.c
+++ b/drivers/spi/spi-pxa2xx.c
@@ -716,17 +716,22 @@ static void handle_bad_msg(struct driver_data *drv_data)
 static irqreturn_t ssp_int(int irq, void *dev_id)
 {
 	struct driver_data *drv_data = dev_id;
+	struct device *dev = drv_data->ssp->dev;
 	u32 sccr1_reg;
 	u32 mask = drv_data->mask_sr;
 	u32 status;
+	irqreturn_t ret;
+	int active;
 
 	/*
-	 * The IRQ might be shared with other peripherals so we must first
-	 * check that are we RPM suspended or not. If we are we assume that
-	 * the IRQ was not for us (we shouldn't be RPM suspended when the
-	 * interrupt is enabled).
+	 * The IRQ might be shared with other peripherals or trigger during
+	 * power state transitions. Acquire an active PM runtime reference
+	 * while ssp_int() runs. When CONFIG_PM is enabled and the device is
+	 * not active or runtime PM is disabled (active <= 0), return IRQ_NONE
+	 * immediately without touching MMIO registers.
 	 */
-	if (pm_runtime_suspended(drv_data->ssp->dev))
+	active = pm_runtime_get_if_active(dev);
+	if (IS_ENABLED(CONFIG_PM) && active <= 0)
 		return IRQ_NONE;
 
 	/*
@@ -737,7 +742,7 @@ static irqreturn_t ssp_int(int irq, void *dev_id)
 	 */
 	status = pxa2xx_spi_read(drv_data, SSSR);
 	if (status == ~0)
-		return IRQ_NONE;
+		goto out_put;
 
 	sccr1_reg = pxa2xx_spi_read(drv_data, SSCR1);
 
@@ -750,18 +755,32 @@ static irqreturn_t ssp_int(int irq, void *dev_id)
 		mask &= ~SSSR_TINT;
 
 	if (!(status & mask))
-		return IRQ_NONE;
+		goto out_put;
 
 	pxa2xx_spi_write(drv_data, SSCR1, sccr1_reg & ~drv_data->int_cr1);
 	pxa2xx_spi_write(drv_data, SSCR1, sccr1_reg);
 
 	if (!drv_data->controller->cur_msg) {
 		handle_bad_msg(drv_data);
-		/* Never fail */
-		return IRQ_HANDLED;
+		ret = IRQ_HANDLED;
+		goto out;
 	}
 
-	return drv_data->transfer_handler(drv_data);
+	ret = drv_data->transfer_handler(drv_data);
+	goto out;
+
+out_put:
+	ret = IRQ_NONE;
+
+out:
+	if (active > 0) {
+		if (ret == IRQ_HANDLED)
+			pm_runtime_put_autosuspend(dev);
+		else
+			pm_runtime_put(dev);
+	}
+
+	return ret;
 }
 
 /*
@@ -1330,10 +1349,6 @@ int pxa2xx_spi_probe(struct device *dev, struct ssp_device *ssp,
 						| SSSR_ROR | SSSR_TUR;
 	}
 
-	ret = request_irq(ssp->irq, ssp_int, IRQF_SHARED, dev_name(dev), drv_data);
-	if (ret < 0)
-		return dev_err_probe(dev, ret, "cannot get IRQ %d\n", ssp->irq);
-
 	/* Setup DMA if requested */
 	if (platform_info->enable_dma) {
 		ret = pxa2xx_spi_dma_setup(drv_data);
@@ -1353,7 +1368,7 @@ int pxa2xx_spi_probe(struct device *dev, struct ssp_device *ssp,
 	/* Enable SOC clock */
 	ret = clk_prepare_enable(ssp->clk);
 	if (ret)
-		goto out_error_dma_irq_alloc;
+		goto out_error_dma_alloc;
 
 	controller->max_speed_hz = clk_get_rate(ssp->clk);
 	/*
@@ -1436,22 +1451,31 @@ int pxa2xx_spi_probe(struct device *dev, struct ssp_device *ssp,
 			goto out_error_clock_enabled;
 	}
 
-	/* Register with the SPI framework */
 	dev_set_drvdata(dev, drv_data);
+
+	ret = request_irq(ssp->irq, ssp_int, IRQF_SHARED, dev_name(dev), drv_data);
+	if (ret < 0) {
+		ret = dev_err_probe(dev, ret, "cannot get IRQ %d\n", ssp->irq);
+		goto out_error_clock_enabled;
+	}
+
+	/* Register with the SPI framework */
 	ret = spi_register_controller(controller);
 	if (ret) {
 		dev_err_probe(dev, ret, "problem registering SPI controller\n");
-		goto out_error_clock_enabled;
+		goto out_error_irq_alloc;
 	}
 
 	return ret;
 
+out_error_irq_alloc:
+	free_irq(ssp->irq, drv_data);
+
 out_error_clock_enabled:
 	clk_disable_unprepare(ssp->clk);
 
-out_error_dma_irq_alloc:
+out_error_dma_alloc:
 	pxa2xx_spi_dma_release(drv_data);
-	free_irq(ssp->irq, drv_data);
 
 	return ret;
 }
-- 
2.39.5

