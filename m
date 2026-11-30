Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796028942;
	b=jb3TKcNFSA2u1YwpLr7KFJML41kxW3cM/jnCOFGALu0NAdhwbofG+GHSeXF3oVri10Fg
	 8QidzkDDEjzFn0EcnVx/fq9XgndZwS87kDLPIdX8liw4dBGBPocu9TMr2x0cPF9gfcdD9
	 qCE3Ifaj24bRU+cBW0avjl1abHLWqUvlVWsrH8DFLm5HSzZgW5NcmdsNpNKhZ0BMAtC7m
	 eLg1K9Wo1/qpw/q5mIdUcDfUnrJd3laqE6fZWknTCbsi6QsAX6DWxShq2y6RDN4xzCrIH
	 WFez9yTkCVIAJnY3vgkLxLq/aek0ZAx5DA4dc77aZLS4lkJMckk0QwJlDVknIcZBPvQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796028942;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer;
	bh=47ymNFHbn//o1Zj/Wlg5mWC4SdAK74c4vrG2sw0ld5s=;
	b=4SuO77NBc8/xZ/Zrk/a5DR9TMw3qkZnI1pxaNF1V6gXrPLpnX+7xZd8631Xjgfl9Gxon
	 gy3IGb8ZBE9L9hEjvOQdxYHTRFaSxG/W2tYSP1G8oA5jr2m84Pbp9UMmOaqoBJJvJe2mo
	 by+zSlUZfUpEuHNR9hJtDYbRNgzGYpafjY/nOhml/NfqeDXZd3tW4jS41O2PC+zuJO8xN
	 WMUpt+Av2UpegH0IUXHXQ4nUn9psw1NpavFUGpd4kMBY6zybZ7lpUBzlr0x9/bpzxZ0bn
	 nfegOKBMNTS0affs5/2hafm2lAcUanu4yMvfi/I+BCYi/NxwDtcoGoWv+73kdnAoXWg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="fKQcX4/O";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4C05A606A320;
	Mon, 30 Nov 2026 08:55:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fKQcX4/O
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EFBCE1F00897;
	Mon, 30 Nov 2026 08:55:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796028941;
	bh=47ymNFHbn//o1Zj/Wlg5mWC4SdAK74c4vrG2sw0ld5s=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=fKQcX4/O+WChDNhYpyf4eAHYH80j31rWjE9agCq55coi1VT2V08PSoevhXg7uo08+
	 UE0r4UGU/6SinvPtJwKJMnBRDFmHOX7eyypvEaAMEp1/1eB0f1tnSGv0re4NPhGC3F
	 HSeFEwBV1D5MvSYdI4fsZqfni5Db6b4zCYhzaVvRjc/E8w+PliqI0VjNtmzOErkZqK
	 Xgaq9QUeMNyQuXumaeIwsHA0cusdHjwRc7NvFRgFoMl0Gns1EEVSKQuRzfpOatr1HX
	 Jinmoqo4zXxUg5qvihzgLyJDIzI27MSQnMvPS5zD4I96eNbcpZ8Ic2SrhUsLjVHtoe
	 SeBtfrAnf15Bw==
From: Lorenzo Pieralisi <lpieralisi@kernel.org>
Date: Mon, 30 Nov 2026 09:54:39 +0100
Subject: [PATCH RFC v2 7/9] iommu/arm-smmu: Add arm-smmu IRQ mapping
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
Message-Id: <20261130-acpi-static-table-irq-probe-defer-v2-7-7e854fe7aecd@kernel.org>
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
 drivers/iommu/arm/arm-smmu/arm-smmu.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/iommu/arm/arm-smmu/arm-smmu.c b/drivers/iommu/arm/arm-smmu/arm-smmu.c
index 889a0966d36c..fe85c3e17eeb 100644
--- a/drivers/iommu/arm/arm-smmu/arm-smmu.c
+++ b/drivers/iommu/arm/arm-smmu/arm-smmu.c
@@ -2154,6 +2154,8 @@ static int arm_smmu_device_probe(struct platform_device *pdev)
 		return PTR_ERR(smmu);
 
 	num_irqs = platform_irq_count(pdev);
+	if (num_irqs < 0)
+		return dev_err_probe(dev, num_irqs, "IRQ count failed\n");
 
 	smmu->num_context_irqs = num_irqs - global_irqs - pmu_irqs;
 	if (smmu->num_context_irqs <= 0)

-- 
2.53.0

