Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796028909;
	b=zTRfQq3+T6yq+DlRLrDV/C7Cfk3nyouUsNJirMj+EX4FH2WmcRsR4PKuXf9YNxBzuTUB
	 9/VRjkyNU15nnW2R8T60likEZgCJRZR1InNCUDRmSmbggEXSvtw2ewLFgQnubu2C9pHqS
	 AdY9d0Y13iDGzGG9gQVGgQ27AbwF4dqtSfqrJ5EzvtdQFoWMFJxPS5kFRxjc/23rpLAWV
	 iS1jCVupubYm3HZf90znCrzPI4b4LNGOfWED1P3nLpAjO0drQFiYidBpJbG2rpQPILZT4
	 4TSss3MSa0OjbbV411XGPwEqP6Bg32OQf8dOh0Rq6spUPBu4/VqNkMqGpNYXsJkPpzQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796028909;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer;
	bh=VzUa2rpsRwt2+vX69vKoqie7bnXsDJa4H0egkBT4734=;
	b=EJ+ixESuqf05VVWkfqJZP/yrAHfRIevFJ2vEqf8n25iLiih9lIUwnU5peMM44S0S4Hv9
	 SPD9dzIQV1e4r9iZSiGXP47y9aTxmi0VHnBG8bKzJc/4RC5PV0u8G3CaeIn3Nj6qkIaX4
	 3j04tP3S0oRxaMSBq+HH7aCAiNLXsZ4rt+hb7J4FslYOtQ66Q5FSXhmEeTP86/i6+ZYUV
	 oPnxBZcwjaVy7AGsvNUKg1tb2hATGg7rZ2+YV5CtCuP3RAMEFjtYLeCahjteIppkSqLpb
	 LcqKS8IhvRmH4V4WSvPYr3z3TC7yBSoOcKuJbS46wYEFloB1YcYxnLxMccw9YuRjdYQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bj1yV8g2;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C3351606A33D;
	Mon, 30 Nov 2026 08:55:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bj1yV8g2
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 764DE1F00899;
	Mon, 30 Nov 2026 08:55:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796028909;
	bh=VzUa2rpsRwt2+vX69vKoqie7bnXsDJa4H0egkBT4734=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=bj1yV8g2SuhcBcdgbQ+amkZXyF9DKS8FIImpLfsKothDqG4UNSii67AD/3e95qoIH
	 /KRHifDbLMZnRkMcFxqYFFXn9OfQXw0e80aLglyA5Ns+pePxzQL7ap/ZsMKu58OfSC
	 EUtpXEbaJxBGY6J7bYKC82cZuq+tNJQHby/SuDvGVQ7Qs4P5Z7iPyTqmmbgTiy6Ofb
	 EAPdSa4+kp05J3YOfLz6aJ7PekdbrfZ46mZKF8xBggKqiR+HhuW1i2C2+e4YHGSSeZ
	 cRgctXeAfkO8U6GkNTxu41DtyFLVDVicIHEHd1Y5yziaRI6v6We6CWvQSTLIBtvSDc
	 8CWsGJFZM6WWQ==
From: Lorenzo Pieralisi <lpieralisi@kernel.org>
Date: Mon, 30 Nov 2026 09:54:33 +0100
Subject: [PATCH RFC v2 1/9] ACPI: irq: Return -EPROBE_DEFER on missing IRQ
 domain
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
Message-Id: <20261130-acpi-static-table-irq-probe-defer-v2-1-7e854fe7aecd@kernel.org>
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

acpi_register_gsi() might fail if the IRQ domain a GSI belongs to has
not been registered yet by the respective interrupt controller driver.

Return -EPROBE_DEFER in this case so that the mapping can be retried
later by deferring the probe for the driver that requested the IRQ
mapping.

Signed-off-by: Lorenzo Pieralisi <lpieralisi@kernel.org>
---
Cc: "Rafael J. Wysocki" <rafael@kernel.org>
Cc: Marc Zyngier <maz@kernel.org>
---
 drivers/acpi/irq.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/drivers/acpi/irq.c b/drivers/acpi/irq.c
index a670722ddd5a..24b0f5b42df0 100644
--- a/drivers/acpi/irq.c
+++ b/drivers/acpi/irq.c
@@ -52,11 +52,13 @@ EXPORT_SYMBOL_GPL(acpi_gsi_to_irq);
  * @polarity: polarity of the GSI to be mapped
  *
  * Returns: a valid linux IRQ number on success
+ *          -EPROBE_DEFER when the domain was not yet registered
  *          -EINVAL on failure
  */
 int acpi_register_gsi(struct device *dev, u32 gsi, int trigger,
 		      int polarity)
 {
+	struct irq_domain *domain;
 	struct irq_fwspec fwspec;
 	unsigned int irq;
 
@@ -66,6 +68,10 @@ int acpi_register_gsi(struct device *dev, u32 gsi, int trigger,
 		return -EINVAL;
 	}
 
+	domain = irq_find_matching_fwnode(fwspec.fwnode, DOMAIN_BUS_ANY);
+	if (!domain)
+		return -EPROBE_DEFER;
+
 	fwspec.param[0] = gsi;
 	fwspec.param[1] = acpi_dev_get_irq_type(trigger, polarity);
 	fwspec.param_count = 2;

-- 
2.53.0

