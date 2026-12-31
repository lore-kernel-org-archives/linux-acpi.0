Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798745500;
	b=RAOe+9cc8b5secEy+pA+utfUXM0URFqUUbXONZ9JEqtKTxEnCS9PXZa9dqW0ZIFNnZKe
	 biJkMh0BZ4BddfO18KQ0RmQk+NLl1HIlof9IDWIMmGpzI+S3djNQ+IgapDZkunpfWKCZJ
	 jFGhjJZeUKcdoBVYCflMUO9MQj8kLWn30uOQyrcD2Dr1hga/v6zWbO+MGPTyTLUNW9xh+
	 UdIj8WskDNnoFoEuXeIPdGhqq/rAYp/3b1IDplXl9Fd23hm08creoYFmBQcglx/bIx1if
	 BXokgi4WIum7wxoRNvIcvKGoYhEBFieSOrlOEQf9SSeN3Ex3DFxvcLoFo2S66ltdCTg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798745500;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 Organization:MIME-Version:Content-Transfer-Encoding:Content-Type;
	bh=kJBPxYIbxlSN8qktRHKFkTvxG1gvR/qn7ZcbickD+5M=;
	b=OumDR0hYBEbhQ+Z729JEuGlfZVK7EfXymA6AKi51nI8MXKidSi0+0kmB4uwikDC5dt1M
	 KhDJOqhNs66tZC5VuID+S7WMLWYXm+FqNQrr7WU8NeQZ0yXkbRt9vExwHvyEs74KINpkO
	 asir7hw+Ne6IWQCad1BXv2F6KU3Ez72K0gLMWdVk2lA1muWCyTYcspASlxxPecq+ClPL1
	 ZK4fuJVTUu8612lSf+sAOt6TJv5stR5mbI7aJbZDPi9Vv/+idcj3BxYMi8e/B9ivJca0g
	 Z0QSXymML4CDNA08jgoutm51J3ctsvemYjCjiZX+M6uxNy0/KJqcX2PU1zon78QUSTw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="f9apLks/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C92E9606A31F;
	Thu, 31 Dec 2026 19:31:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=f9apLks/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6F4F31F000C4;
	Thu, 31 Dec 2026 19:31:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798745500;
	bh=kJBPxYIbxlSN8qktRHKFkTvxG1gvR/qn7ZcbickD+5M=;
	h=From:To:Cc:Subject:Date;
	b=f9apLks/kti0JoNELYckYaBewVHeNovvSpZxOyLXp9t6d4sjv3NC3J0djiinVh7IF
	 bULfL/OOWvQ6JF+s1w4y6JWv0FMJyU33iGwd9QQXwuSUFMSGB3Tt6iPwbHekz/NbKm
	 9xO/H8CpIeiwlds7BIF6j0H7nLRLWIMH3nhlrNqRVc2Me5sA8pVAMZiFGhsxq+L4Bf
	 bVE0WvhkDzLzI9FmBs0+yZwz4WURBT0A7TgyxfnsHfqiV2S8q+I7Ie2zuDF7sB+AOg
	 rBCb8TOiaUZa5J59Uy8va0w55mVnv6pvHwM3Tqkyio8hLN0hY6bp0VU/OQYjO43gLl
	 lSwDEqO8+WO3g==
From: "Rafael J. Wysocki" <rafael@kernel.org>
To: Linux ACPI <linux-acpi@vger.kernel.org>
Cc: LKML <linux-kernel@vger.kernel.org>, Jarkko Sakkinen <jarkko@kernel.org>,
 Brian Cardozo Unrein <cardozounreinbrian@gmail.com>
Subject: [PATCH v1] ACPI: PNP: Do not use acpi_pnp_handler unnecessarily
Date: Thu, 31 Dec 2026 20:31:36 +0100
Message-ID: <13049360.O9o76ZdvQC@rafael.j.wysocki>
Organization: Linux Kernel Development - Intel
X-Mailing-List: linux-acpi@vger.kernel.org
List-Id: <linux-acpi.vger.kernel.org>
List-Post: <mailto:linux-acpi@vger.kernel.org>
List-Help: <mailto:linux-acpi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-acpi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-acpi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-acpi+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 7Bit
Content-Type: text/plain; charset="utf-8"

From: "Rafael J. Wysocki" <rafael.j.wysocki@intel.com>

Do not build acpi_pnp.c if CONFIG_PNP is unset and do not add
acpi_pnp_handler in acpi_pnp_init() if pnpacpi_disabled is set.

Link: https://lore.kernel.org/linux-acpi/CAJZ5v0ipvau+qJ-ievph_+rGDstAn5X_tbcwqU0tebFWh9L1Xw@mail.gmail.com/
Signed-off-by: Rafael J. Wysocki <rafael.j.wysocki@intel.com>
---
 drivers/acpi/Makefile   |    2 +-
 drivers/acpi/acpi_pnp.c |    3 +++
 2 files changed, 4 insertions(+), 1 deletion(-)

--- a/drivers/acpi/Makefile
+++ b/drivers/acpi/Makefile
@@ -51,7 +51,7 @@ acpi-$(CONFIG_PCI)		+= pci_root.o pci_li
 obj-$(CONFIG_ACPI_MCFG)		+= pci_mcfg.o
 acpi-y				+= acpi_apd.o
 acpi-y				+= acpi_platform.o
-acpi-y				+= acpi_pnp.o
+acpi-$(CONFIG_PNP)		+= acpi_pnp.o
 acpi-y				+= power.o
 acpi-y				+= event.o
 acpi-y				+= evged.o
--- a/drivers/acpi/acpi_pnp.c
+++ b/drivers/acpi/acpi_pnp.c
@@ -359,5 +359,8 @@ EXPORT_SYMBOL_GPL(acpi_is_pnp_device);
 
 void __init acpi_pnp_init(void)
 {
+	if (pnpacpi_disabled)
+		return;
+
 	acpi_scan_add_handler(&acpi_pnp_handler);
 }



