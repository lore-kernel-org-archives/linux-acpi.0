Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.171.202.116
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796127374;
	b=yHKk77KMsAmdZc65cn7EGnbkf2IT2vu3XeZmxPYHzYGiAiJmvYDK0wGcnDLDlggWERv5
	 +eWPTZTCTTK1p6ytsuGiwLsMRx1QPx7egZFLIIYPL7aK7TiwitNGu3x0/Gfq5utia9qb+
	 neE9cuzO860m+PIZuUu6X0XJUwfkVhVMX8AUOxe0zESIpBbEcP9nTc5r8voLl0fX4+hYP
	 yAgHADeSy90r6aYnIdDwCwPhn5AY6JpzXPeP/QYK8iAn54bw4Jt+kNBaiqIAhd3CLdVxO
	 SxW/+1bFnwlOamyfxHzhW/mNdtWvybSpuAcu5PZ7qE6GPJiW/6dOJThMcpCS4SzgXNw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796127374;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Last-TLS-Session-Version;
	bh=H+Gh2+sjwSU2eskGP4wDMoPwcf/YGQ47EZKZtnDqHjc=;
	b=iNrofWH5fXH1PfsjI1dghsMjq5YMVosMrQQSagwabfmmP7vEshkr8cJ43szxz9KfW97o
	 UiGO1nNj8uhtGqQe56yPW9sk+6aEXdcTtl6avoUyQZMNFiUFpqxQqGbz/nAKokOq91m1X
	 gnUkNkCg8Yd1KpB9RHISFv27xfxYAk65ck/72RQDxsYQgHkK0QsbWee2YO8mpCGOat1uB
	 KiVkiXlX6B6yigwvQq5/iVohRMXmlnh3CuZW/3rqlH8/ahQkHWe2piR1bHb3HPAlOfdgu
	 N3j07hzkSgF+VnN8GkdUZBHA+a8YNr4pXvOKZcgt1QJhw49kGYMzjqN1ChFwsv2gTNQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=EFSAry7c;
	arc=none smtp.remote-ip=185.171.202.116
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D1A0C606A325
	for <linux-acpi@vger.kernel.org>; Tue,  1 Dec 2026 12:16:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D1A0C606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=EFSAry7c
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-04.galae.net (Postfix) with ESMTPS id 44AD8C2B9C7;
	Tue,  1 Dec 2026 12:16:22 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id BBBE2603CB;
	Tue,  1 Dec 2026 12:16:11 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 4837811EA2476;
	Tue, 01 Dec 2026 13:15:56 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796127367; h=from:subject:date:message-id:to:cc:mime-version:
	 content-transfer-encoding:in-reply-to:references;
	bh=H+Gh2+sjwSU2eskGP4wDMoPwcf/YGQ47EZKZtnDqHjc=;
	b=EFSAry7cewP+J6m3oKaEfRTm7n67ESs9pcbZ0OV9nRurN70nofPaccIRQS6lgNDdIdEHXK
	yWgwTVVzrex9nymaYQevYGhFHbFReu4WmJjwndL/uN41EfQBBAp9Vg+e8gHihUZD/f/QKs
	dIOk98/A0JvvCYsAXCvyLTWJCNHrRNNWKpIQu8zLAVmKkIWd/ZBacrjflLCCkbhnzU/bsZ
	O09XFIDerUrs1m4uCPNsq8ILHUxCq0raMGgOWqjWvxOew8O80bV2zjUG/Dpi/tEdpKLyXw
	scsxY0848/CtiDdY9Gj1httIu6HAyGv+IrbqzFgXUd4dZaEyZNL09ZLZswtWFw==
From: Paul Cercueil <paul.cercueil@bootlin.com>
To: "Rafael J . Wysocki" <rafael@kernel.org>,
	Len Brown <lenb@kernel.org>,
	Russell King <linux@armlinux.org.uk>,
	Maciej Wieczor-Retman <maciej.wieczor-retman@intel.com>,
	Pawel Chmielewski <pawel.chmielewski@intel.com>
Cc: linux-acpi@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	acpica-devel@lists.linux.dev,
	Thomas Petazzoni <thomas.petazzoni@bootlin.com>,
	Paul Cercueil <paul.cercueil@bootlin.com>
Subject: [PATCH v7 2/2] clk: Search clocks of ACPI device with its companion device
Date: Tue,  1 Dec 2026 13:15:31 +0100
Message-ID: <20261201121531.111633-2-paul.cercueil@bootlin.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261201121531.111633-1-paul.cercueil@bootlin.com>
References: <20261201121531.111633-1-paul.cercueil@bootlin.com>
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
X-Last-TLS-Session-Version: TLSv1.3

If the device passed as argument to clk_get() has a companion ACPI
device, use it to search the clocks. If we can't find our clock there,
fall back to the regular path.

The argument for this, is that ACPI clocks are registered to clkdev
using the companion ACPI device's name, before the regular device object
is created.

Signed-off-by: Paul Cercueil <paul.cercueil@bootlin.com>
---

v7:
- Search for the ACPI clock after the regular path.
- Do not recurse with the ACPI device, as we want to create the clk with
  the regular device and not the ACPI companion device.
- Only search clocks with the ACPI companion device if its name differs
  from the main device

v6: New patch
---
 drivers/clk/clkdev.c | 16 +++++++++++++++-
 1 file changed, 15 insertions(+), 1 deletion(-)

diff --git a/drivers/clk/clkdev.c b/drivers/clk/clkdev.c
index 919fc680ae4d..8bd7cd9b25e0 100644
--- a/drivers/clk/clkdev.c
+++ b/drivers/clk/clkdev.c
@@ -6,6 +6,7 @@
  *
  * Helper for the clk API to assist looking up a struct clk.
  */
+#include <linux/acpi.h>
 #include <linux/module.h>
 #include <linux/kernel.h>
 #include <linux/device.h>
@@ -100,7 +101,10 @@ EXPORT_SYMBOL(clk_get_sys);
 struct clk *clk_get(struct device *dev, const char *con_id)
 {
 	const char *dev_id = dev ? dev_name(dev) : NULL;
+	struct acpi_device *adev;
+	const char *acpi_dev_id;
 	struct clk_hw *hw;
+	struct clk *clk;
 
 	if (dev && dev->of_node) {
 		hw = of_clk_get_hw(dev->of_node, 0, con_id);
@@ -108,7 +112,17 @@ struct clk *clk_get(struct device *dev, const char *con_id)
 			return clk_hw_create_clk(dev, hw, dev_id, con_id, NULL);
 	}
 
-	return __clk_get_sys(dev, dev_id, con_id);
+	clk = __clk_get_sys(dev, dev_id, con_id);
+
+	if (PTR_ERR(clk) == -ENOENT && dev && has_acpi_companion(dev)) {
+		adev = ACPI_COMPANION(dev);
+		acpi_dev_id = acpi_dev_name(adev);
+
+		if (strcmp(dev_id, acpi_dev_id))
+			clk = __clk_get_sys(dev, acpi_dev_id, con_id);
+	}
+
+	return clk;
 }
 EXPORT_SYMBOL(clk_get);
 
-- 
2.47.3

