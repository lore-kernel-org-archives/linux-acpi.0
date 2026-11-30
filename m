Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796028936;
	b=EgPfcCCPQG7gZnXqdrJqgXsOVek9vZZib/mkqCdPK+s+Sccy9x52I+rYau0TT5J38hK5
	 L0WX7WxpT7n2+kmKCn2IaaTuWr6wkU5zdPdNmDjmsQjblVk/7RPiwSbbEJ4RIttApNOyf
	 N49ekJzGpDrAMIfIgUBwBSRgcfSeLp7Wf2PegkKvse9KhxyDRjx3DBzWFKAgP64kBJdoj
	 6fQh4QIvUYo6yULgQ/en68F5xNRjGQeKuLSaqlUj6FZcOnZAh7Va249OOa8H76vOp2IoN
	 iLEHrfLcTK9F6JbA2pBlXHjmVwR300IGQb1XKKYc9wzHCP9CP0jLRJcT/ZOq9u/qzMQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796028936;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer;
	bh=J2gC5v4fQWPIGcKDfItIS+mHu3BLZo1Hdce6ILvR6WU=;
	b=MGHqv2RhJglZHCzpzjLQwBQJJkahFgMf9aEmjFxRNzEh7tvVtMWBrwtLIwOl6dPW1WLv
	 Eehf6OIxIbq0jsZAMi+F9P3qW4j7LmIp/ChjONbimC9ZHVwLnhf+gg4Vr8Pyhkn2RsxHp
	 ya9BS5KZAG0LG6kzS4linIO5J7FuauL/Lm/X/gJOjiAqp/A8CHAoYzkAlhT5p1Zi4Di//
	 1QmpByN0p7RhjIZ1f2PkyO1HqqUHP8wFMvYqRbDsjIuT1knTD02oz4JuBUfh7IsmREcmL
	 BfOio+Dhd4RE6NyiSxKhksYrsK6L4+0tTXsV/qcqO72dOa5rA6T4hDbn8XCZrAfuIUA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TOOQr8Eh;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A12AD606A33E;
	Mon, 30 Nov 2026 08:55:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TOOQr8Eh
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3506E1F0092B;
	Mon, 30 Nov 2026 08:55:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796028935;
	bh=J2gC5v4fQWPIGcKDfItIS+mHu3BLZo1Hdce6ILvR6WU=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=TOOQr8Eh9G72LoKcz3eQcQd9P7slnfYdLIIRLRsjck88DwvbGZsy5dGocUAEzllfr
	 j8t3R1EQMt97bQ6wJNsWq2+2fmIUTdoESArHI6U72IfrVrCJ0V7w2R7We1/wFo4WVv
	 p3NKFGD8aG9J7H8qmfD7LDVxkHygByLvNSzIkzzss1rFDMgkoyfnvoY/rpEvhyuAd8
	 G1pjrKooyhxxuXSPOCPoM1oxQDm2/Znf93OFp4UAWLTtDJbiKHf06JZzv5HqxrG/DI
	 Jw528QcSQ7PwZ3l7vfbQoH3AF+C7Pi7Io36eq1xcpMo1W/Ui4BmWlkBmaakQBWUI5F
	 QSQg+ZIdh0yPA==
From: Lorenzo Pieralisi <lpieralisi@kernel.org>
Date: Mon, 30 Nov 2026 09:54:38 +0100
Subject: [PATCH RFC v2 6/9] ACPI/IORT: Convert IORT devices to use the ACPI
 static fwnode IRQs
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
Message-Id: <20261130-acpi-static-table-irq-probe-defer-v2-6-7e854fe7aecd@kernel.org>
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

Static devices created out of IORT nodes might require GSI interrupts that
are routed to interrupt controllers that have not yet probed (so their
respective IRQ domain is not registered yet and therefore the GSI
mapping would fail if tried) to be mapped in current IORT code.

Instead of trying to map the GSIs at platform device creation time and
save them in the platform device IRQ resource, stash standard GSIs numbers,
trigger/polarity and names data into the IORT ACPI static fwnode using the
acpi_static_fwnode_add_irq() helper so that they can be later retrieved
(and mapped into a virtual IRQ), in a uniform fashion, by the device
drivers requesting them.

Signed-off-by: Lorenzo Pieralisi <lpieralisi@kernel.org>
---
Cc: Hanjun Guo <guohanjun@huawei.com>
Cc: Sudeep Holla <sudeep.holla@kernel.org>
Cc: "Rafael J. Wysocki" <rafael@kernel.org>
---
 drivers/acpi/arm64/iort.c | 206 ++++++++++++++++++----------------------------
 1 file changed, 80 insertions(+), 126 deletions(-)

diff --git a/drivers/acpi/arm64/iort.c b/drivers/acpi/arm64/iort.c
index 1020ac953e42..478aa2802cc9 100644
--- a/drivers/acpi/arm64/iort.c
+++ b/drivers/acpi/arm64/iort.c
@@ -1567,47 +1567,14 @@ int iort_dma_get_ranges(struct device *dev, u64 *limit)
 		return nc_dma_get_range(dev, limit);
 }
 
-static void __init acpi_iort_register_irq(int hwirq, const char *name,
-					  int trigger,
-					  struct resource *res)
+static void __init acpi_iort_add_irq(u32 hwirq, const char *name, unsigned int trigger_val,
+				     struct fwnode_handle *fwnode)
 {
-	int irq = acpi_register_gsi(NULL, hwirq, trigger,
-				    ACPI_ACTIVE_HIGH);
-
-	if (irq <= 0) {
-		pr_err("could not register gsi hwirq %d name [%s]\n", hwirq,
-								      name);
+	if (!hwirq)
 		return;
-	}
 
-	res->start = irq;
-	res->end = irq;
-	res->flags = IORESOURCE_IRQ;
-	res->name = name;
-}
-
-static int __init arm_smmu_v3_count_resources(struct acpi_iort_node *node)
-{
-	struct acpi_iort_smmu_v3 *smmu;
-	/* Always present mem resource */
-	int num_res = 1;
-
-	/* Retrieve SMMUv3 specific data */
-	smmu = (struct acpi_iort_smmu_v3 *)node->node_data;
-
-	if (smmu->event_gsiv)
-		num_res++;
-
-	if (smmu->pri_gsiv)
-		num_res++;
-
-	if (smmu->gerr_gsiv)
-		num_res++;
-
-	if (smmu->sync_gsiv)
-		num_res++;
-
-	return num_res;
+	acpi_static_fwnode_add_irq(fwnode, hwirq, trigger_val, ACPI_ACTIVE_HIGH,
+				   name);
 }
 
 static bool arm_smmu_v3_is_combined_irq(struct acpi_iort_smmu_v3 *smmu)
@@ -1644,43 +1611,35 @@ static void __init arm_smmu_v3_init_resources(struct resource *res,
 					      struct acpi_iort_node *node)
 {
 	struct acpi_iort_smmu_v3 *smmu;
-	int num_res = 0;
 
 	/* Retrieve SMMUv3 specific data */
 	smmu = (struct acpi_iort_smmu_v3 *)node->node_data;
 
-	res[num_res].start = smmu->base_address;
-	res[num_res].end = smmu->base_address +
-				arm_smmu_v3_resource_size(smmu) - 1;
-	res[num_res].flags = IORESOURCE_MEM;
+	res[0].start = smmu->base_address;
+	res[0].end = smmu->base_address + arm_smmu_v3_resource_size(smmu) - 1;
+	res[0].flags = IORESOURCE_MEM;
+}
+
+static void __init arm_smmu_v3_init_irqs(struct fwnode_handle *fwnode,
+					struct acpi_iort_node *node)
+{
+	struct acpi_iort_smmu_v3 *smmu;
+
+	smmu = (struct acpi_iort_smmu_v3 *)node->node_data;
 
-	num_res++;
 	if (arm_smmu_v3_is_combined_irq(smmu)) {
-		if (smmu->event_gsiv)
-			acpi_iort_register_irq(smmu->event_gsiv, "combined",
-					       ACPI_EDGE_SENSITIVE,
-					       &res[num_res++]);
+		acpi_iort_add_irq(smmu->event_gsiv, "combined",
+				  ACPI_EDGE_SENSITIVE, fwnode);
 	} else {
+		acpi_iort_add_irq(smmu->event_gsiv, "eventq",
+				  ACPI_EDGE_SENSITIVE, fwnode);
 
-		if (smmu->event_gsiv)
-			acpi_iort_register_irq(smmu->event_gsiv, "eventq",
-					       ACPI_EDGE_SENSITIVE,
-					       &res[num_res++]);
-
-		if (smmu->pri_gsiv)
-			acpi_iort_register_irq(smmu->pri_gsiv, "priq",
-					       ACPI_EDGE_SENSITIVE,
-					       &res[num_res++]);
-
-		if (smmu->gerr_gsiv)
-			acpi_iort_register_irq(smmu->gerr_gsiv, "gerror",
-					       ACPI_EDGE_SENSITIVE,
-					       &res[num_res++]);
-
-		if (smmu->sync_gsiv)
-			acpi_iort_register_irq(smmu->sync_gsiv, "cmdq-sync",
-					       ACPI_EDGE_SENSITIVE,
-					       &res[num_res++]);
+		acpi_iort_add_irq(smmu->pri_gsiv, "priq",
+				  ACPI_EDGE_SENSITIVE, fwnode);
+		acpi_iort_add_irq(smmu->gerr_gsiv, "gerror",
+				  ACPI_EDGE_SENSITIVE, fwnode);
+		acpi_iort_add_irq(smmu->sync_gsiv, "cmdq-sync",
+				  ACPI_EDGE_SENSITIVE, fwnode);
 	}
 }
 
@@ -1730,55 +1689,36 @@ static int  __init arm_smmu_v3_set_proximity(struct device *dev,
 #define arm_smmu_v3_set_proximity NULL
 #endif
 
-static int __init arm_smmu_count_resources(struct acpi_iort_node *node)
-{
-	struct acpi_iort_smmu *smmu;
-
-	/* Retrieve SMMU specific data */
-	smmu = (struct acpi_iort_smmu *)node->node_data;
-
-	/*
-	 * Only consider the global fault interrupt and ignore the
-	 * configuration access interrupt.
-	 *
-	 * MMIO address and global fault interrupt resources are always
-	 * present so add them to the context interrupt count as a static
-	 * value.
-	 */
-	return smmu->context_interrupt_count + 2;
-}
-
 static void __init arm_smmu_init_resources(struct resource *res,
 					   struct acpi_iort_node *node)
 {
 	struct acpi_iort_smmu *smmu;
-	int i, hw_irq, trigger, num_res = 0;
-	u64 *ctx_irq, *glb_irq;
 
 	/* Retrieve SMMU specific data */
 	smmu = (struct acpi_iort_smmu *)node->node_data;
 
-	res[num_res].start = smmu->base_address;
-	res[num_res].end = smmu->base_address + smmu->span - 1;
-	res[num_res].flags = IORESOURCE_MEM;
-	num_res++;
+	res[0].start = smmu->base_address;
+	res[0].end = smmu->base_address + smmu->span - 1;
+	res[0].flags = IORESOURCE_MEM;
+}
+
+static void __init arm_smmu_init_irqs(struct fwnode_handle *fwnode,
+				     struct acpi_iort_node *node)
+{
+	struct acpi_iort_smmu *smmu;
+	u64 *ctx_irq, *glb_irq;
+	int i;
+
+	smmu = (struct acpi_iort_smmu *)node->node_data;
 
 	glb_irq = ACPI_ADD_PTR(u64, node, smmu->global_interrupt_offset);
-	/* Global IRQs */
-	hw_irq = IORT_IRQ_MASK(glb_irq[0]);
-	trigger = IORT_IRQ_TRIGGER_MASK(glb_irq[0]);
+	acpi_iort_add_irq(IORT_IRQ_MASK(glb_irq[0]), NULL,
+			  IORT_IRQ_TRIGGER_MASK(glb_irq[0]), fwnode);
 
-	acpi_iort_register_irq(hw_irq, "arm-smmu-global", trigger,
-				     &res[num_res++]);
-
-	/* Context IRQs */
 	ctx_irq = ACPI_ADD_PTR(u64, node, smmu->context_interrupt_offset);
 	for (i = 0; i < smmu->context_interrupt_count; i++) {
-		hw_irq = IORT_IRQ_MASK(ctx_irq[i]);
-		trigger = IORT_IRQ_TRIGGER_MASK(ctx_irq[i]);
-
-		acpi_iort_register_irq(hw_irq, "arm-smmu-context", trigger,
-				       &res[num_res++]);
+		acpi_iort_add_irq(IORT_IRQ_MASK(ctx_irq[i]), NULL,
+				  IORT_IRQ_TRIGGER_MASK(ctx_irq[i]), fwnode);
 	}
 }
 
@@ -1801,20 +1741,6 @@ static void __init arm_smmu_dma_configure(struct device *dev,
 	acpi_dma_configure(dev, attr);
 }
 
-static int __init arm_smmu_v3_pmcg_count_resources(struct acpi_iort_node *node)
-{
-	struct acpi_iort_pmcg *pmcg;
-
-	/* Retrieve PMCG specific data */
-	pmcg = (struct acpi_iort_pmcg *)node->node_data;
-
-	/*
-	 * There are always 2 memory resources.
-	 * If the overflow_gsiv is present then add that for a total of 3.
-	 */
-	return pmcg->overflow_gsiv ? 3 : 2;
-}
-
 static void __init arm_smmu_v3_pmcg_init_resources(struct resource *res,
 						   struct acpi_iort_node *node)
 {
@@ -1837,10 +1763,17 @@ static void __init arm_smmu_v3_pmcg_init_resources(struct resource *res,
 		res[1].end = pmcg->page1_base_address + SZ_4K - 1;
 		res[1].flags = IORESOURCE_MEM;
 	}
+}
 
-	if (pmcg->overflow_gsiv)
-		acpi_iort_register_irq(pmcg->overflow_gsiv, "overflow",
-				       ACPI_EDGE_SENSITIVE, &res[2]);
+static void __init arm_smmu_v3_pmcg_init_irqs(struct fwnode_handle *fwnode,
+					      struct acpi_iort_node *node)
+{
+	struct acpi_iort_pmcg *pmcg;
+
+	pmcg = (struct acpi_iort_pmcg *)node->node_data;
+
+	acpi_iort_add_irq(pmcg->overflow_gsiv, "overflow", ACPI_EDGE_SENSITIVE,
+			  fwnode);
 }
 
 static struct acpi_platform_list pmcg_plat_info[] __initdata = {
@@ -1878,12 +1811,15 @@ static int __init arm_smmu_v3_pmcg_add_platdata(struct platform_device *pdev)
 
 struct iort_dev_config {
 	const char *name;
+	unsigned int nr_irqs;
+	unsigned int nr_res;
 	int (*dev_init)(struct acpi_iort_node *node);
 	void (*dev_dma_configure)(struct device *dev,
 				  struct acpi_iort_node *node);
-	int (*dev_count_resources)(struct acpi_iort_node *node);
 	void (*dev_init_resources)(struct resource *res,
 				     struct acpi_iort_node *node);
+	void (*dev_init_irqs)(struct fwnode_handle *fwnode,
+			      struct acpi_iort_node *node);
 	int (*dev_set_proximity)(struct device *dev,
 				    struct acpi_iort_node *node);
 	int (*dev_add_platdata)(struct platform_device *pdev);
@@ -1891,23 +1827,28 @@ struct iort_dev_config {
 
 static const struct iort_dev_config iort_arm_smmu_v3_cfg __initconst = {
 	.name = "arm-smmu-v3",
+	.nr_irqs = 4,
+	.nr_res = 1,
 	.dev_dma_configure = arm_smmu_v3_dma_configure,
-	.dev_count_resources = arm_smmu_v3_count_resources,
 	.dev_init_resources = arm_smmu_v3_init_resources,
+	.dev_init_irqs = arm_smmu_v3_init_irqs,
 	.dev_set_proximity = arm_smmu_v3_set_proximity,
 };
 
 static const struct iort_dev_config iort_arm_smmu_cfg __initconst = {
 	.name = "arm-smmu",
+	.nr_res = 1,
 	.dev_dma_configure = arm_smmu_dma_configure,
-	.dev_count_resources = arm_smmu_count_resources,
 	.dev_init_resources = arm_smmu_init_resources,
+	.dev_init_irqs = arm_smmu_init_irqs,
 };
 
 static const struct iort_dev_config iort_arm_smmu_v3_pmcg_cfg __initconst = {
 	.name = "arm-smmu-v3-pmcg",
-	.dev_count_resources = arm_smmu_v3_pmcg_count_resources,
+	.nr_irqs = 1,
+	.nr_res = 2,
 	.dev_init_resources = arm_smmu_v3_pmcg_init_resources,
+	.dev_init_irqs = arm_smmu_v3_pmcg_init_irqs,
 	.dev_add_platdata = arm_smmu_v3_pmcg_add_platdata,
 };
 
@@ -1951,7 +1892,7 @@ static int __init iort_add_platform_device(struct acpi_iort_node *node,
 			goto dev_put;
 	}
 
-	count = ops->dev_count_resources(node);
+	count = ops->nr_res;
 
 	r = kzalloc_objs(*r, count);
 	if (!r) {
@@ -1994,6 +1935,9 @@ static int __init iort_add_platform_device(struct acpi_iort_node *node,
 
 	platform_device_set_fwnode(pdev, fwnode);
 
+	if (ops->dev_init_irqs)
+		ops->dev_init_irqs(fwnode, node);
+
 	if (ops->dev_dma_configure)
 		ops->dev_dma_configure(&pdev->dev, node);
 
@@ -2007,6 +1951,7 @@ static int __init iort_add_platform_device(struct acpi_iort_node *node,
 
 dma_deconfigure:
 	arch_teardown_dma_ops(&pdev->dev);
+	platform_device_set_fwnode(pdev, NULL);
 dev_put:
 	platform_device_put(pdev);
 
@@ -2082,7 +2027,16 @@ static void __init iort_init_platform_devices(void)
 
 		ops = iort_get_dev_cfg(iort_node);
 		if (ops) {
-			fwnode = acpi_alloc_fwnode_static();
+			unsigned int nr_irqs = ops->nr_irqs;
+
+			if (iort_node->type == ACPI_IORT_NODE_SMMU) {
+				struct acpi_iort_smmu *smmu =
+					(struct acpi_iort_smmu *)iort_node->node_data;
+
+				nr_irqs = smmu->context_interrupt_count + 1;
+			}
+
+			fwnode = acpi_alloc_fwnode_static_irqs(nr_irqs);
 			if (!fwnode)
 				return;
 

-- 
2.53.0

