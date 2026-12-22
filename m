Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.2
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797924046;
	b=DaxZK8UAlrLoh2CVs1TPueaBFX8qIFLNDJ1kkLPHncZ+moHAQZcMWDZ4wj51xiuEHwnX
	 dOWxwMGeGgQEbQZkCELzIK25LcdgPWfcJnBHLJ36mVDt7HKoaQ8Gwp1DtVVX4WxyTRnu2
	 sL2qx3McqVzO1Hpd/WOISWjGCs6Mc6qX+/FBnaUC8US2q5oY2pv0T/ErBlmVnTjI1NyCn
	 Nht5tL/M3BwjyeFcJ5xG/i1JF/ijuauzBkqTHh4ChbreeXHbMVB2RySnJZumVelY+9ZTk
	 sKycjSfwxnKU0hex6OCVNgDAizpUjZBbjaeYfXoBbwGkue9ugoJTqW1LHQelxpPT2Cg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797924046;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=KfLQp4lQe3uUJN4I//EcM6RnikYmEsfnNT2U7b4RDrg=;
	b=0/a/dQmP67MIc+9TvkAnE28GC2PT+mwzoGs4bY4P9ROgAPQI7PqI6MQBiTt/BATU25/F
	 znlWHSqv3SZJ8JAPnzGXB4J/aCr8TIsHZRUZtONbv7iSgsVqzkPyv4JDd5e0BpGTV/lL8
	 YXJhzALQq0MIkGb6vx8PNySDwNkNWeMDbZVD8jngTgGUkNucjcPTFQ2nwNCWUUwTckBch
	 KLhIv+b1WfrSTL1CqoQ2woC8SQcXmsPuCj4GPLB69Y0Y8daktXIm+W9WxiudH+oAGZtAn
	 Cl5MwVJHRk16P0gBY0cvkSja/GK7me5++V+Ms/pOphS6xx2GlLtdDxxdB0L+YFMxRmQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=R0L1jQC5;
	arc=none smtp.remote-ip=220.197.31.2
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3807A606A31A;
	Tue, 22 Dec 2026 07:20:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3807A606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=R0L1jQC5
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=Kf
	LQp4lQe3uUJN4I//EcM6RnikYmEsfnNT2U7b4RDrg=; b=R0L1jQC5rZ3pw8+liH
	q6+PPF8m2cFNHO/IUuHqDtNJQRqf5IwwvtzDN5mbkMkQ/uNVQy1qTSvQfj/43ysS
	Td1ccphhAaqZKVbNFDmnocEf3+/7sWCPjDuUI2wKp8ZIR3DTjrCD+t1h9+vserty
	1QSFR6cR7a+UlxvTy6arVdOMQ=
Received: from localhost.localdomain (unknown [])
	by gzga-smtp-mtada-g0-4 (Coremail) with SMTP id _____wD3l8u5JCprp42ARg--.8207S2;
	Tue, 22 Dec 2026 15:20:26 +0800 (CST)
From: Qunqin Zhao <zhaoqunqin@163.com>
To: rafael@kernel.org
Cc: lenb@kernel.org,
	tglx@kernel.org,
	radu@rendec.net,
	chenhuacai@kernel.org,
	linux-acpi@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Qunqin Zhao <zhaoqunqin@loongson.cn>,
	stable@vger.kernel.org
Subject: [PATCH] ACPI: irq: Fix GSI-to-hwirq translation in acpi_gsi_to_irq()/acpi_unregister_gsi()
Date: Tue, 22 Dec 2026 15:20:23 +0800
Message-Id: <20261222072023.30699-1-zhaoqunqin@163.com>
X-Mailer: git-send-email 2.20.1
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
X-CM-TRANSID:_____wD3l8u5JCprp42ARg--.8207S2
X-Coremail-Antispam: 1Uf129KBjvJXoWxZw1kWry3Xw4fuFWkuF1xXwb_yoWrZF4UpF
	45Jw13Wr4Dtr17Zr1fCw4ku343Ka4rtayjy393GasxJrykJF9akF109F90kFW5ZF1ruF4U
	AFn2qrWkuF1UJaDanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07UTCJdUUUUU=
X-CM-SenderInfo: 52kd01pxqtx0i6rwjhhfrp/xtbC7hqc22sqJLrn8AAA37

From: Qunqin Zhao <zhaoqunqin@loongson.cn>

acpi_gsi_to_irq() and acpi_unregister_gsi() pass the raw GSI as the
hwirq argument to irq_find_mapping().  That is only valid when a
controller maps hwirq == GSI.  On LoongArch with the LPIC model, the
LIOINTC domain translates GSI to hwirq as

	hwirq = GSI - GSI_MIN_CPU_IRQ	(GSI_MIN_CPU_IRQ == 16)

so looking up the raw GSI hits the wrong, unrelated mapping.

For example, acpi_unregister_gsi(22) looks up hwirq 22 instead of
hwirq 6 and, if hwirq 22 is mapped by another device, frees that
device's interrupt instead of the intended one. This was observed on a
Loongson 3C6000 machine where ls2k-bmc unregistered GSI 22 and thereby
freed the security engine's IRQ (GSI 38, hwirq 22).

Fixes: d44fa3d46079 ("ACPI: Add support for ResourceSource/IRQ domain mapping")
Cc: stable@vger.kernel.org
Signed-off-by: Qunqin Zhao <zhaoqunqin@loongson.cn>
---
 drivers/acpi/irq.c        | 30 +++++++++++++++++++++---------
 include/linux/irqdomain.h |  2 ++
 kernel/irq/irqdomain.c    |  7 ++++---
 3 files changed, 27 insertions(+), 12 deletions(-)

diff --git a/drivers/acpi/irq.c b/drivers/acpi/irq.c
index a670722ddd..6fef2bddee 100644
--- a/drivers/acpi/irq.c
+++ b/drivers/acpi/irq.c
@@ -28,11 +28,26 @@ static u32 (*acpi_gsi_to_irq_fallback)(u32 gsi);
  */
 int acpi_gsi_to_irq(u32 gsi, unsigned int *irq)
 {
+	unsigned int type = IRQ_TYPE_NONE;
+	struct irq_fwspec fwspec;
+	irq_hw_number_t hwirq;
 	struct irq_domain *d;
 
-	d = irq_find_matching_fwnode(acpi_get_gsi_domain_id(gsi),
-					DOMAIN_BUS_ANY);
-	*irq = irq_find_mapping(d, gsi);
+	fwspec.fwnode = acpi_get_gsi_domain_id(gsi);
+	if (!fwspec.fwnode)
+		return -EINVAL;
+
+	d = irq_find_matching_fwspec(&fwspec, DOMAIN_BUS_ANY);
+	if (!d)
+		return -EINVAL;
+
+	fwspec.param[0] = gsi;
+	fwspec.param_count = 1;
+
+	if (irq_domain_translate(d, &fwspec, &hwirq, &type))
+		return -EINVAL;
+
+	*irq = irq_find_mapping(d, hwirq);
 	/*
 	 * *irq == 0 means no mapping, that should be reported as a
 	 * failure, unless there is an arch-specific fallback handler.
@@ -84,16 +99,13 @@ EXPORT_SYMBOL_GPL(acpi_register_gsi);
  */
 void acpi_unregister_gsi(u32 gsi)
 {
-	struct irq_domain *d;
-	int irq;
+	unsigned int irq;
 
 	if (WARN_ON(acpi_irq_model == ACPI_IRQ_MODEL_GIC && gsi < 16))
 		return;
 
-	d = irq_find_matching_fwnode(acpi_get_gsi_domain_id(gsi),
-				     DOMAIN_BUS_ANY);
-	irq = irq_find_mapping(d, gsi);
-	irq_dispose_mapping(irq);
+	if (acpi_gsi_to_irq(gsi, &irq) == 0)
+		irq_dispose_mapping(irq);
 }
 EXPORT_SYMBOL_GPL(acpi_unregister_gsi);
 
diff --git a/include/linux/irqdomain.h b/include/linux/irqdomain.h
index 3ba75a4ed3..38c3a699dd 100644
--- a/include/linux/irqdomain.h
+++ b/include/linux/irqdomain.h
@@ -551,6 +551,8 @@ int irq_domain_xlate_twothreecell(struct irq_domain *d, struct device_node *ctrl
 				  const u32 *intspec, unsigned int intsize,
 				  irq_hw_number_t *out_hwirq, unsigned int *out_type);
 
+int irq_domain_translate(struct irq_domain *d, struct irq_fwspec *fwspec,
+			 irq_hw_number_t *hwirq, unsigned int *type);
 int irq_domain_translate_onecell(struct irq_domain *d, struct irq_fwspec *fwspec,
 				 unsigned long *out_hwirq, unsigned int *out_type);
 int irq_domain_translate_twocell(struct irq_domain *d, struct irq_fwspec *fwspec,
diff --git a/kernel/irq/irqdomain.c b/kernel/irq/irqdomain.c
index 4fdcb6df53..c9202505cc 100644
--- a/kernel/irq/irqdomain.c
+++ b/kernel/irq/irqdomain.c
@@ -851,9 +851,9 @@ unsigned int irq_create_mapping_affinity(struct irq_domain *domain,
 }
 EXPORT_SYMBOL_GPL(irq_create_mapping_affinity);
 
-static int irq_domain_translate(struct irq_domain *d,
-				struct irq_fwspec *fwspec,
-				irq_hw_number_t *hwirq, unsigned int *type)
+int irq_domain_translate(struct irq_domain *d,
+			struct irq_fwspec *fwspec,
+			irq_hw_number_t *hwirq, unsigned int *type)
 {
 #ifdef CONFIG_IRQ_DOMAIN_HIERARCHY
 	if (d->ops->translate)
@@ -868,6 +868,7 @@ static int irq_domain_translate(struct irq_domain *d,
 	*hwirq = fwspec->param[0];
 	return 0;
 }
+EXPORT_SYMBOL_GPL(irq_domain_translate);
 
 void of_phandle_args_to_fwspec(struct device_node *np, const u32 *args,
 			       unsigned int count, struct irq_fwspec *fwspec)

base-commit: 2e13bf5f7450a05370abd83c2518b83e6ff698b2
-- 
2.47.3

