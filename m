Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.85.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796992034;
	b=bY62UfHz64WS2nCHWt3O2wJ7FOi7TVCtBhN1EAP7PJNIuClJwcPXMuv44uGAI9YhourS
	 2d+kgVs3Or6HPjZSV+f/+4tmR1PWVLXNOqu/oWxu2L3HX2T9pBJcslMKlFe4nx7Onm4ZV
	 kc+AaEocD1w59VmrRte/rAvM/w9NEIJmmPP/SLzbCLib5WfJae6shrucIUAom+LpaB0SX
	 8yI9jKIsqTCF1U9LuR2t3TibvJpylemIkoIGRqG+tFlQeEFq/M1DRFU9p0znkHh6yOt7Y
	 YwFYMJLfT0tNIyRqdq5zOdqqGtNgwXBmeEOTJ1f92BB6ahyHqHc0duxNorbFbWANNHg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796992034;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Last-TLS-Session-Version;
	bh=JYSVzJyJXX/NQcXrHOZ70eoPYN2qIf1Uu8uPfQYJ8s8=;
	b=n4Cgqs+ambwTPFioLDlP8RIxxStxMWl/SHTSPWK0ihxqe7JHtHNzldpZZ6P8UtPLjIzh
	 g50zUJVbE85a1Ski70hzq7yzDprFVhycgDDSh5GGSTIINhS4C4AQDigGZqQZjmaKwae00
	 TJufbrfALuUKrK/JXEeQ8ugzxjW4ErzD7L62tmFTmUNOJuC5Kp/XeAYGNYxKuVLGlwFYK
	 U0rxbxCrDwu5Y9Vv9+w+lWocGOqKFPE4SJB7tqPn/TKMrr8gopRUnuqtSFcuDxk/sN60e
	 slc1yvdnKDwtd5LsmexU3265CQlwN0eZk0tUWCKUka06dPj7UgH/MyoJQ7fm5FnQcpA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=j0aZusi1;
	arc=none smtp.remote-ip=185.246.85.4
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DC2E7606A325
	for <linux-acpi@vger.kernel.org>; Fri, 11 Dec 2026 12:27:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DC2E7606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=j0aZusi1
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-03.galae.net (Postfix) with ESMTPS id 96D6D4E41968;
	Fri, 11 Dec 2026 12:27:11 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 6BD8B60223;
	Fri, 11 Dec 2026 12:27:11 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 4CC4811ED0066;
	Fri, 11 Dec 2026 13:27:04 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796992026; h=from:subject:date:message-id:to:cc:mime-version:
	 content-transfer-encoding:in-reply-to:references;
	bh=JYSVzJyJXX/NQcXrHOZ70eoPYN2qIf1Uu8uPfQYJ8s8=;
	b=j0aZusi1u1KXpFvOdhIxcxIoLD9mOlvWDR+MLCqQYPmeB3DDRAgq79+cwnAJ1RiQxX+1Wh
	WqIdJtQEZ0dxtTK/9o492ywPLWY0WiOzo766kiOaF6KjBE/z/Nlmc9tVaj95GghZJUzaX4
	TBX17UJusCRfU11axR1tD3Fr9MROeC0hmlipIEXq+SCaZw2BRl5Txdfy3+SSxyeFzhkf2e
	UtXPy8mDLHtGoWHi4LZjL3vOjeJutcIQQ1u8AWNAOQfaKEZrqGUy/pxYZPHeFqdr30ioJc
	u9WqZ7paidsComF5U0FoVDscvBxsmGEj3iHYGYoli2qcYYrabInqvOOemG5WvA==
From: Paul Cercueil <paul.cercueil@bootlin.com>
To: "Rafael J. Wysocki" <rafael@kernel.org>,
	Len Brown <lenb@kernel.org>,
	Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	Russell King <linux@armlinux.org.uk>,
	Maciej Wieczor-Retman <maciej.wieczor-retman@intel.com>,
	Pawel Chmielewski <pawel.chmielewski@intel.com>
Cc: linux-acpi@vger.kernel.org,
	linux-clk@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	acpica-devel@lists.linux.dev,
	Thomas Petazzoni <thomas.petazzoni@bootlin.com>,
	gregory.clement@bootlin.com,
	maxime.chevallier@bootlin.com,
	thomas.richard@bootlin.com,
	Paul Cercueil <paul.cercueil@bootlin.com>
Subject: [PATCH v11 4/4] clk: Search clocks of ACPI device with its companion device
Date: Fri, 11 Dec 2026 13:26:20 +0100
Message-ID: <20261211122620.106367-5-paul.cercueil@bootlin.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261211122620.106367-1-paul.cercueil@bootlin.com>
References: <20261211122620.106367-1-paul.cercueil@bootlin.com>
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
device, use it too to search the clocks.

The argument for this, is that ACPI clocks are registered to clkdev
using the companion ACPI device's name, before the regular device object
is created.

Note that the first ACPI clock is always registered with a wildcard
con_id, and the other ACPI clocks are registered with the name
"acpi-clkX" (where X starts at 1 for the 2nd clock). To avoid the first
clock being returned when searching for a "acpi-clkX" clock, wildcards
are ignored when a clock name with this pattern is requested.

Signed-off-by: Paul Cercueil <paul.cercueil@bootlin.com>
---

v11:
  Reword commit message

v10:
- Move code to clk_find_hw_dev() and pass the alt_dev_id to clk_find().
- Prevent ACPI clock #0 being returned when requesting the other ACPI
  clocks.

v9:
- Search for the ACPI clock *before* the regular path. As we now search
  the clock with the ACPI companion device only if its name differs, we
  won't be shadowing an entry with the same con_id provided elsewhere.
  This makes sure that we respect the precedence of an entry's dev_id
  over con_id.
- Only use the ACPI companion's name to find the hw_clk, then create
  the clock using the regular device name.

v8: Reword commit message

v7:
- Search for the ACPI clock after the regular path.
- Do not recurse with the ACPI device, as we want to create the clk with
  the regular device and not the ACPI companion device.
- Only search clocks with the ACPI companion device if its name differs
  from the main device

v6: New patch
---
 drivers/clk/clkdev.c | 19 +++++++++++++++++--
 1 file changed, 17 insertions(+), 2 deletions(-)

diff --git a/drivers/clk/clkdev.c b/drivers/clk/clkdev.c
index 8e0afe03f7be..acc5af8e8dab 100644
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
@@ -37,6 +38,7 @@ static DEFINE_MUTEX(clocks_mutex);
 static struct clk_lookup *clk_find(const char *dev_id, const char *alt_dev_id,
 				   const char *con_id)
 {
+	bool acpi_clock = con_id && strstarts(con_id, "acpi-clk");
 	struct clk_lookup *p, *cl = NULL;
 	int match, best_found = 0, best_possible = 0;
 
@@ -63,6 +65,12 @@ static struct clk_lookup *clk_find(const char *dev_id, const char *alt_dev_id,
 			if (!con_id || strcmp(p->con_id, con_id))
 				continue;
 			match += 2;
+		} else if (acpi_clock) {
+			/*
+			 * ACPI clock #0 always use a wildcard con_id, avoid
+			 * returning it when requesting the other ACPI clocks.
+			 */
+			continue;
 		}
 
 		if (match > best_found) {
@@ -78,11 +86,18 @@ static struct clk_lookup *clk_find(const char *dev_id, const char *alt_dev_id,
 
 struct clk_hw *clk_find_hw(struct device *dev, const char *dev_id, const char *con_id)
 {
-	struct clk_lookup *cl;
 	struct clk_hw *hw = ERR_PTR(-ENOENT);
+	const char *alt_dev_id = NULL;
+	struct clk_lookup *cl;
+
+	if (dev && has_acpi_companion(dev)) {
+		alt_dev_id = acpi_dev_name(ACPI_COMPANION(dev));
+		if (!strcmp(dev_id, alt_dev_id))
+			alt_dev_id = NULL;
+	}
 
 	mutex_lock(&clocks_mutex);
-	cl = clk_find(dev_id, NULL, con_id);
+	cl = clk_find(dev_id, alt_dev_id, con_id);
 	if (cl)
 		hw = cl->clk_hw;
 	mutex_unlock(&clocks_mutex);
-- 
2.47.3

