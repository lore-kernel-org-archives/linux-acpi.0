Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796028920;
	b=cfGJZpl7c5RF/rkleJ/yBytTMtJ/ys6OB5vYZE59RMusgAAteLRXbpIWO7m7yaOQMSPG
	 HsHOSwbZULjf8Eh39i5wARgVQAgtSe4Hf7iG+j+d12X4zdBgLUJFNis2iucgSiSDEh713
	 Ao5eyhJGQKOfkXdKnwd8JXpXGThAT12X9I7sGQFGCC2YTy6I+swgB4Iy6KX0q+GTkMYRd
	 xQ7zsabNx1o+W8l87IpCFCgYc2FMahzCSmqDtm8Svdtd6pInXkN84SYX1ivdG6jO9qPDs
	 lYvjG9iczp5iFe22HUvDFbftFT4VgKPXO5IUJcqA+Nbq+QPOOY2nwTARkWvNlibRQFQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796028920;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer;
	bh=5hZAg0nkElTv3Neq6ihUus6haw6JhnQFKsAwOUgeuBE=;
	b=IF7ReBZXUaK7m4JIVD2Qk8WjfMaNYzaJZZyAjVHrvuC+oXeKHAqwa8E0JSkdyt8xO18C
	 fa7XL9YK6oUgxdCXfYqS/hjGITmZVr/lswCRn9+m35esN1bLofaiMaVL0dNcXS5eK1RmK
	 gk5GgIikV9l0A5fRgxTRlS9XSoclyqWMtZmCqTRFAwLOCzHK5/LxFGpxqP6ITs1reeTfm
	 YyCwmaJ3jOXQXGKRirPLlDJKGkW5nzTUhot8epdAsMs5Pl31kCaRBebpfUrGgGtSf3Tg8
	 1+0ZepgPCl6hSWQSxCQqeOILvNPaQru/GhaYRwnnZStJsgjCqVTe+1rhrrKopsowhNg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TUn28by4;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 820B0606A33D;
	Mon, 30 Nov 2026 08:55:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TUn28by4
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 743081F0092B;
	Mon, 30 Nov 2026 08:55:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796028920;
	bh=5hZAg0nkElTv3Neq6ihUus6haw6JhnQFKsAwOUgeuBE=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=TUn28by4HjBn+49tCBbjGQLDuSU3t5Ak5xxZguY7rF/E2zQFra/9MAKvMZ0ev6gxw
	 IX/HBNS5LXLMNMXcX/k3+nbICMfIbaUTkBAJ+T+M0FB1BbxYg4HXa9VeEz8SP9YOrf
	 75UARq2PFZbKLLaZnHOu8u8N2fiffBUyiSsmjE2auhKVQwRvrwONulDh5rPKI7/7NJ
	 RA0OIJqSxHXeRWw1jEZDMtzVO1uoBggnwvhPlr/lF3bAZMlJAn+ppTQ9xLMFeLEzCn
	 0RJ/U4TLZQI161PqvxFf4//6Jh+aq8URtFQ8+f3AO+sCogLTkSwdsDAxrfuIhpHvH+
	 qFZwDUTzf1zfQ==
From: Lorenzo Pieralisi <lpieralisi@kernel.org>
Date: Mon, 30 Nov 2026 09:54:35 +0100
Subject: [PATCH RFC v2 3/9] driver core: platform: Add static ACPI nodes
 IRQ retrieval/mapping code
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
Message-Id: <20261130-acpi-static-table-irq-probe-defer-v2-3-7e854fe7aecd@kernel.org>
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

ACPI static fwnodes types are not contemplated in the current

platform_get_irq_affinity()

implementation that is there to retrieve and map IRQs for a device.

Add acpi_static_fwnode_irq_get() to platform_get_irq_affinity() for static
ACPI fwnodes to overcome this shortcoming, enabling IRQ retrieval and
mapping for the ACPI static fwnode type in the generic platform IRQ
retrieval API.

Signed-off-by: Lorenzo Pieralisi <lpieralisi@kernel.org>
---
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: "Rafael J. Wysocki" <rafael@kernel.org>
Cc: Danilo Krummrich <dakr@kernel.org>
---
 drivers/base/platform.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/drivers/base/platform.c b/drivers/base/platform.c
index 3593d45f4a7a..08a53e44ee26 100644
--- a/drivers/base/platform.c
+++ b/drivers/base/platform.c
@@ -228,6 +228,12 @@ int platform_get_irq_affinity(struct platform_device *dev, unsigned int num,
 		goto out;
 	}
 
+	if (is_acpi_static_node(fwnode)) {
+		ret = acpi_static_fwnode_irq_get(fwnode, num);
+		if (ret > 0 || ret == -EPROBE_DEFER)
+			goto out;
+	}
+
 	/*
 	 * For the index 0 interrupt, allow falling back to GpioInt
 	 * resources. While a device could have both Interrupt and GpioInt

-- 
2.53.0

