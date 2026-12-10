Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=82.195.75.108
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796861832;
	b=xEpoKiGT/mvuoEdIlsNVOibcCua3cuepVJ83uV8PLBpeNzFUX8Xx0g1FWWJh4dcjubca
	 +e2Szkecqhs6itaahUUk5hbrqN0Ns6115DDyLazpGU7dnzGKqsh5FVatT7PXH3lrDh9/h
	 fn0B5jJUjQpXNH34jySlgcwfC8UUDXV99IccBziNaZS+bbQTQ3HJat8T+24pRShnoEXES
	 GABo6vJ9rq3DLZp/0AsorK88qEshWkqTA9yXjJJFQsmtBaW2wSBV3Xc59ozEUEyt0rz+O
	 pC3sSxpkzRzyNv1J6C94SPKrZ3JToIc3QxLIwYtwTOLpLFGIjfopWzdgSbFFX1SRxSQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796861832;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Debian-User;
	bh=+AMYsHO/0m1CJkzTCtzE0CWEQVGX9q8JJwFYM4Gkpc4=;
	b=Ef4LjIhbtxGzD36EKlEBzgVl1BkQOmxCX1jzw4Xxafs2GxMTUc49JApFDpv8LKW3OR4J
	 RzP07dAaC0IKXFiPbTMeYfiJtJ5qRnBaj7HzLtHTUmqd1r2GyZ7nWKr+/4Xx971UShLBY
	 B1+ttqKxasiOVDOAMDCxbRerJfimjcdmkQgVuVxoOrpbQVmZkkVulIQfn22juVzGGfmn5
	 eRLtpTx0AeLNJ+plqYtUQBQzof35xRUBKGVGgOkK8qasjX05Wloqbg8uNlGGqqkq2fnan
	 eSyttWkhOTzazB/DmGGjwQD+fqoUfTBubhcQi0B1REiyxZsUzzG6KeIKissVX/sr+/w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=debian.org;
	spf=pass smtp.mailfrom=debian.org;
	dkim=pass header.d=debian.org header.i=@debian.org header.a=rsa-sha256 header.s=smtpauto.stravinsky header.b=jEOg6fBM;
	arc=none smtp.remote-ip=82.195.75.108
Received: from stravinsky.debian.org (stravinsky.debian.org [82.195.75.108])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 90091606A33C;
	Thu, 10 Dec 2026 00:17:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 90091606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=debian.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=debian.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=debian.org header.i=@debian.org header.a=rsa-sha256 header.s=smtpauto.stravinsky header.b=jEOg6fBM
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=debian.org;
	s=smtpauto.stravinsky; h=X-Debian-User:Content-Transfer-Encoding:MIME-Version
	:References:In-Reply-To:Message-Id:Date:Subject:Cc:To:From:Reply-To:
	Content-Type:Content-ID:Content-Description;
	bh=+AMYsHO/0m1CJkzTCtzE0CWEQVGX9q8JJwFYM4Gkpc4=; b=jEOg6fBMOLzVQF6i0zqPr5GlX9
	sbpUnW6r0wazX7ad2wQltJkfafgWAWBKd1Y+MuLoHR4k7rA8FDqcHHMJopwgo7gMi94x/blJje6NV
	iSsj7mFgbc0idE1RQr2On1WipyyvkiumwL2FyVF5HvHvjSRUrI/LWXLDC9lNyHrg1IjRfo+XHuqJg
	Xmh6sTa2jncZVrILz62sI+8ZysVeIcOb4/IGfRV+Y9GgUwf84XNA98ma91GrFdvNktBI9aRiCNna6
	P/BHZEUdEAo1QPwPDEz6V0/4cc/BdtEwRDUPefRPnAVyreAOOffMu0EctIRvYD5TZAvXmhC/0c9nP
	QbzlL9dw==;
Received: from authenticated-user
	by stravinsky.debian.org with esmtpsa (TLS1.3:ECDHE_X25519__RSA_PSS_RSAE_SHA256__AES_256_GCM:256)
	(Exim 4.96)
	(envelope-from <fourdollars@debian.org>)
	id 1xbRqL-0008OS-0B;
	Thu, 10 Dec 2026 00:17:05 +0000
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
Subject: [PATCH v18 3/6] spi: pxa2xx: overhaul teardown and suspend sequence to synchronize IRQ before clock gating
Date: Thu, 10 Dec 2026 08:11:52 +0800
Message-Id: <20261210001155.12001-4-fourdollars@debian.org>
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

When removing the driver or suspending the device, the SoC clock must
not be gated while shared interrupt handlers may still be running.
Disabling the clock before draining in-flight handlers results in race
conditions where ssp_int() performs unclocked MMIO reads, causing PCIe
Completion Timeouts.

Overhaul the remove, suspend, resume, and .runtime_suspend() paths to
use a synchronized teardown order relying on the runtime PM core rather
than custom state flags:
1. In pxa2xx_spi_remove(), callers (pxa2xx_spi_platform_remove() and
   PCI core pci_device_remove()) already resume the device via
   pm_runtime_get_sync() so the clock is active. Disable the SSP
   peripheral, call free_irq() (which synchronizes any in-flight
   handlers) while the clock is still enabled, and then disable the
   clock before releasing DMA.
2. In pxa2xx_spi_runtime_suspend(), disable the SSP peripheral via
   pxa_ssp_disable(), drain any in-flight handlers via synchronize_irq()
   while the clock is still active, and then gate the clock with
   clk_disable_unprepare(). Because the PM core has already transitioned
   the device out of RPM_ACTIVE (or disabled runtime PM in
   pm_runtime_force_suspend()), any new ssp_int() invocation returns
   IRQ_NONE immediately via pm_runtime_get_if_active().
3. In pxa2xx_spi_suspend(), suspend the controller queue and call
   pm_runtime_force_suspend() so in-flight interrupts are drained before
   clock gating. Resume the controller queue if
   pm_runtime_force_suspend() fails.
4. In pxa2xx_spi_resume(), call pm_runtime_force_resume() before
   restarting the controller queue. If pm_runtime_force_resume() fails,
   return immediately without calling spi_controller_resume(), keeping
   the queue stopped rather than issuing transfers to unclocked
   hardware.

Signed-off-by: Shih-Yuan Lee <fourdollars@debian.org>
---
 drivers/spi/spi-pxa2xx.c | 37 +++++++++++++++++++------------------
 1 file changed, 19 insertions(+), 18 deletions(-)

diff --git a/drivers/spi/spi-pxa2xx.c b/drivers/spi/spi-pxa2xx.c
index 4c8e39055e02..eb8c726232bb 100644
--- a/drivers/spi/spi-pxa2xx.c
+++ b/drivers/spi/spi-pxa2xx.c
@@ -1488,33 +1488,35 @@ void pxa2xx_spi_remove(struct device *dev)
 
 	spi_unregister_controller(drv_data->controller);
 
-	/* Disable the SSP at the peripheral and SOC level */
+	/* Disable the SSP at the peripheral level */
 	pxa_ssp_disable(ssp);
+
+	/* Release IRQ before gating the SoC clock */
+	free_irq(ssp->irq, drv_data);
+
+	/* Disable the SSP at the SoC level */
 	clk_disable_unprepare(ssp->clk);
 
 	/* Release DMA */
 	if (drv_data->controller_info->enable_dma)
 		pxa2xx_spi_dma_release(drv_data);
-
-	/* Release IRQ */
-	free_irq(ssp->irq, drv_data);
 }
 EXPORT_SYMBOL_NS_GPL(pxa2xx_spi_remove, "SPI_PXA2xx");
 
 static int pxa2xx_spi_suspend(struct device *dev)
 {
 	struct driver_data *drv_data = dev_get_drvdata(dev);
-	struct ssp_device *ssp = drv_data->ssp;
 	int ret;
 
 	ret = spi_controller_suspend(drv_data->controller);
 	if (ret)
 		return ret;
 
-	pxa_ssp_disable(ssp);
-
-	if (!pm_runtime_suspended(dev))
-		clk_disable_unprepare(ssp->clk);
+	ret = pm_runtime_force_suspend(dev);
+	if (ret) {
+		spi_controller_resume(drv_data->controller);
+		return ret;
+	}
 
 	return 0;
 }
@@ -1522,25 +1524,24 @@ static int pxa2xx_spi_suspend(struct device *dev)
 static int pxa2xx_spi_resume(struct device *dev)
 {
 	struct driver_data *drv_data = dev_get_drvdata(dev);
-	struct ssp_device *ssp = drv_data->ssp;
 	int ret;
 
-	/* Enable the SSP clock */
-	if (!pm_runtime_suspended(dev)) {
-		ret = clk_prepare_enable(ssp->clk);
-		if (ret)
-			return ret;
-	}
+	ret = pm_runtime_force_resume(dev);
+	if (ret)
+		return ret;
 
-	/* Start the queue running */
 	return spi_controller_resume(drv_data->controller);
 }
 
 static int pxa2xx_spi_runtime_suspend(struct device *dev)
 {
 	struct driver_data *drv_data = dev_get_drvdata(dev);
+	struct ssp_device *ssp = drv_data->ssp;
+
+	pxa_ssp_disable(ssp);
+	synchronize_irq(ssp->irq);
+	clk_disable_unprepare(ssp->clk);
 
-	clk_disable_unprepare(drv_data->ssp->clk);
 	return 0;
 }
 
-- 
2.39.5

