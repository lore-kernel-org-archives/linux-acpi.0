Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796028947;
	b=wfllbIz/5xAbh/iAX00+B7OfOCvDEtckB25RUKCLQePsFDJo4mVeennywl09NGX+pSNS
	 VFcObNqAFnIEBnDy+LUSV/awH+a5OJkLVEeoJNg6rd5PLYznb5ntO46VUsYGQf2KK3d20
	 Hyhgqy8g0XaiXMG23qqsYygzbHutoEhcFL1qyBlQc43KK4K1DS5h7CAtVaIhiWfV/A6bu
	 cRZ69aShYxSl3jghSKlH8RKrm72QSay8UgSFl7Em4p0Ls2xZ6XR+wuCE5IKndjdGB7JYI
	 oAsXkhUFLmUyWxt15/VFpqhnApz7HgrTofPzySR1+C1FjeVqmmUWPNI0reWkR/JQW1w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796028947;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer;
	bh=ZNek5US7rjk7po14wR0r7OmmNnVw3/wz6rksGAfq+5g=;
	b=qa05f8BSmgeCExC0fhbjv6Q7W2QeKwDQQ6uunlphfGTmOy+U/Iv8z/zFQX5hBCp7Yi9Z
	 ADSbkDCa2888gNFXe8xSM9WsDsROOryWBdMFbcgsOFmKTucp0qt4vqN8zWf4ihnAMM2Ii
	 qtXnMrdcH5kdNjUvZsHQjc4vOp4ZYE+XYUwW8aPJ9KV/BYnQZu6VbiXgYQ/rFy0kFWuqE
	 cKaFE1AYPS2Ixt34vhmW1+p72FIOHqMwJUbKQWOBUB8lE5mmMubj9smmf1UNVLmLG76V4
	 uCyHIPmKm8KUGk6m8LcLgfiTmD+0rAeySv/rG6hMkrblE2lDKJgr0o5jxzB+GhMLrMA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JlYHMUo4;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 79D90606A320;
	Mon, 30 Nov 2026 08:55:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JlYHMUo4
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8560B1F0089C;
	Mon, 30 Nov 2026 08:55:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796028947;
	bh=ZNek5US7rjk7po14wR0r7OmmNnVw3/wz6rksGAfq+5g=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=JlYHMUo4LDiONrFLxHotEvYTHWiW7eO5oeZHSp+e3K8q7hymefwauJ8xhwcaFodm+
	 aaIWa21swwT0gKbbLoPuWY88Qcp8ddJ8ycowuV019S/vMeX1pJ0/p9KrdSyjVwLVzj
	 xjOFIntsQj8tv4DEkjr/IB2eF9OXOYO3eapqVOVhbvxhHdwS1VBdJm+qKdXiayKsLE
	 DyrplC8RSS8WZIzK5pZztiJo/tivrW3/lTX3k0hNSDVjuX81kDCxn190/1GRodruhB
	 h4O7ihZccxrl5az0o3kDKW+wd6kApXn/DdJxMmN6Sou82FFbTqQLksNCK2XQdPtETA
	 JUVe6IOb2Ga5Q==
From: Lorenzo Pieralisi <lpieralisi@kernel.org>
Date: Mon, 30 Nov 2026 09:54:40 +0100
Subject: [PATCH RFC v2 8/9] iommu/arm-smmu-v3: Add IRQ mapping
 -EPROBE_DEFER handling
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
Message-Id: <20261130-acpi-static-table-irq-probe-defer-v2-8-7e854fe7aecd@kernel.org>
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

With the advent of GICv5, IRQs mapping can fail if the interrupt
controller the wired SMMU interrupts are routed to has not probed
yet when the SMMU driver probes.

Handle -EPROBE_DEFER gracefully for IRQ mappings failures.

Signed-off-by: Lorenzo Pieralisi <lpieralisi@kernel.org>
---
Cc: Will Deacon <will@kernel.org>
Cc: Robin Murphy <robin.murphy@arm.com>
---
 drivers/iommu/arm/arm-smmu-v3/arm-smmu-v3.c | 43 +++++++++++++++++++----------
 1 file changed, 28 insertions(+), 15 deletions(-)

diff --git a/drivers/iommu/arm/arm-smmu-v3/arm-smmu-v3.c b/drivers/iommu/arm/arm-smmu-v3/arm-smmu-v3.c
index 6d4520c47308..602a31ea3bd1 100644
--- a/drivers/iommu/arm/arm-smmu-v3/arm-smmu-v3.c
+++ b/drivers/iommu/arm/arm-smmu-v3/arm-smmu-v3.c
@@ -5779,13 +5779,26 @@ static struct arm_smmu_device *arm_smmu_impl_probe(struct arm_smmu_device *smmu)
 	return ERR_PTR(ret);
 }
 
+static int arm_smmu_get_irq(struct platform_device *pdev, const char *name,
+			    int *irq_out)
+{
+	int irq = platform_get_irq_byname_optional(pdev, name);
+
+	if (irq == -EPROBE_DEFER)
+		return dev_err_probe(&pdev->dev, irq, "failed to get %s IRQ\n", name);
+	if (irq > 0)
+		*irq_out = irq;
+
+	return 0;
+}
+
 static int arm_smmu_device_probe(struct platform_device *pdev)
 {
-	int irq, ret;
 	struct resource *res;
 	resource_size_t ioaddr;
 	struct arm_smmu_device *smmu;
 	struct device *dev = &pdev->dev;
+	int ret;
 
 	smmu = devm_kzalloc(dev, sizeof(*smmu), GFP_KERNEL);
 	if (!smmu)
@@ -5833,22 +5846,22 @@ static int arm_smmu_device_probe(struct platform_device *pdev)
 
 	/* Interrupt lines */
 
-	irq = platform_get_irq_byname_optional(pdev, "combined");
-	if (irq > 0)
-		smmu->combined_irq = irq;
-	else {
-		irq = platform_get_irq_byname_optional(pdev, "eventq");
-		if (irq > 0)
-			smmu->evtq.q.irq = irq;
+	ret = arm_smmu_get_irq(pdev, "combined", &smmu->combined_irq);
+	if (ret)
+		return ret;
 
-		irq = platform_get_irq_byname_optional(pdev, "priq");
-		if (irq > 0)
-			smmu->priq.q.irq = irq;
-
-		irq = platform_get_irq_byname_optional(pdev, "gerror");
-		if (irq > 0)
-			smmu->gerr_irq = irq;
+	if (!smmu->combined_irq) {
+		ret = arm_smmu_get_irq(pdev, "eventq", &smmu->evtq.q.irq);
+		if (ret)
+			return ret;
+		ret = arm_smmu_get_irq(pdev, "priq", &smmu->priq.q.irq);
+		if (ret)
+			return ret;
+		ret = arm_smmu_get_irq(pdev, "gerror", &smmu->gerr_irq);
+		if (ret)
+			return ret;
 	}
+
 	/* Probe the h/w */
 	ret = arm_smmu_device_hw_probe(smmu);
 	if (ret)

-- 
2.53.0

