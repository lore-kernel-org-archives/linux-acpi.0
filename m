Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.84.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796911541;
	b=ARwJSFMvUNyzqbdAHrGqciGNI3vpGaJGjBEC1EhVnRCr+lJquFACxD9mIhddGH9HBofW
	 q2fzGMzMk3XfP+ERJV0YLMMx1bnKpaVq4KO2b/nDeUqDN+iXvsr3G/onvM28kRc1Qnl+E
	 UeiHwDvQhfSqsiuu7CbEVcus1URH5zuAjFU4Ug8EjMOsafW5kNr84tIwyt9g2MZbUlKwq
	 MdPis+1LW/me5PKN1p9Z2GEs9WTmizV7dwyu142n/K2s2xwcAzhFJn9gHMKtspJpbJXOg
	 m8hjgD2ZfFtMS+DpIRAXakMkb2W8Q94RARuiG/SQ6f6Wdw7Ndiv7qBPHAv5TzKGxmLg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796911541;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Last-TLS-Session-Version;
	bh=3mxkskPdKIf//UWd+cL+fjWZmrvi+/y+zF320x35JBo=;
	b=IXcIfuZIAY1xRTVlHt3HILyqhWQV6hZSjEBPLkDUvoJLi6srFkFGidLtCaQHSeQLt5dV
	 +5RI1GVk+l++b266X83tvE3tASE9//AONtKUZNITYFjwNZusFLn8mtEBoF2qz5JC1YH7e
	 PpKN+SJUWLeDgnyUDFzzD2hKfOeHP+tbrfQijmRnI2n/ykxp/CB3/3ALx4VJjILxnBS7B
	 nYhdHBC2f/S//PBVTAzh7IZfrvfWc7GVaahnonXeEcAzxBar397IuZbUclxxzQVmyiXZ0
	 N/AlMhD38JMk5FA1ofZHV2OF1uH2xcYkzORmQiRV1TNni5Rg/u6UmvIRdU5WngUNSOA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=FaJLI7XG;
	arc=none smtp.remote-ip=185.246.84.56
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AAAB3606A6A4
	for <linux-acpi@vger.kernel.org>; Thu, 10 Dec 2026 14:05:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AAAB3606A6A4
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=FaJLI7XG
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-02.galae.net (Postfix) with ESMTPS id D08AF1A1A16;
	Thu, 10 Dec 2026 14:05:38 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id A0805604ED;
	Thu, 10 Dec 2026 14:05:38 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 7141D11ED1275;
	Thu, 10 Dec 2026 15:05:30 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796911533; h=from:subject:date:message-id:to:cc:mime-version:
	 content-transfer-encoding:in-reply-to:references;
	bh=3mxkskPdKIf//UWd+cL+fjWZmrvi+/y+zF320x35JBo=;
	b=FaJLI7XG47BKRHsPtuY2i11HQFi9x6FJhEbMh8oXaHth3Ba5/SkQhmgDk/URObFg85N61v
	ExU488OYBLCCaje+848ch9lTRM/OCwW9o6V4cUq0b828BEWE85xzGTV0WcWSFygH7HBxNp
	RtDw4ErBHriabXAiLD+O9M3Mf7HTpbdhQZ3L4jJaSczGM04fzuqLJh9HflyG+r94IYeLyI
	dP37hXawtZ33Ru1iOAnLyQjUPsdzNwalLUn9O511onkgVtnYijMXDmfGSlfayoaL1vw8Dl
	+w3y/u4C6lVan4xvgL6qsB1jPAC3nIzCAAd8X3cnpScQyimGOwFKifFHx4erLw==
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
Subject: [PATCH v10 3/4] clk: Update clk_find() to support an alt device name
Date: Thu, 10 Dec 2026 15:04:55 +0100
Message-ID: <20261210140456.147872-4-paul.cercueil@bootlin.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261210140456.147872-1-paul.cercueil@bootlin.com>
References: <20261210140456.147872-1-paul.cercueil@bootlin.com>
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

Prepare the introduction of ACPI clocks by updating clk_find() to
support an alternative device name.

If an entry has a device ID, it must match either the dev_id parameter,
or the alt_dev_id parameter (if non-NULL). The order of precedence is
now:

dev+con > alt+con > dev only > alt only > con only.

Signed-off-by: Paul Cercueil <paul.cercueil@bootlin.com>
---

v10: New patch
---
 drivers/clk/clkdev.c | 27 +++++++++++++++++----------
 1 file changed, 17 insertions(+), 10 deletions(-)

diff --git a/drivers/clk/clkdev.c b/drivers/clk/clkdev.c
index a09c32bf8207..edb0deb07107 100644
--- a/drivers/clk/clkdev.c
+++ b/drivers/clk/clkdev.c
@@ -28,34 +28,41 @@ static DEFINE_MUTEX(clocks_mutex);
  * Find the correct struct clk for the device and connection ID.
  * We do slightly fuzzy matching here:
  *  An entry with a NULL ID is assumed to be a wildcard.
- *  If an entry has a device ID, it must match
+ *  If an entry has a device ID, it must match either @dev_id or
+ *  @alt_dev_id (when non-NULL).
  *  If an entry has a connection ID, it must match
- * Then we take the most specific entry - with the following
- * order of precedence: dev+con > dev only > con only.
+ * Then we take the most specific entry - with the following order of
+ * precedence: dev+con > alt+con > dev only > alt only > con only.
  */
-static struct clk_lookup *clk_find(const char *dev_id, const char *con_id)
+static struct clk_lookup *clk_find(const char *dev_id, const char *alt_dev_id,
+				   const char *con_id)
 {
 	struct clk_lookup *p, *cl = NULL;
 	int match, best_found = 0, best_possible = 0;
 
 	if (dev_id)
-		best_possible += 2;
+		best_possible += 4;
+	else if (alt_dev_id)
+		best_possible += 3;
 	if (con_id)
-		best_possible += 1;
+		best_possible += 2;
 
 	lockdep_assert_held(&clocks_mutex);
 
 	list_for_each_entry(p, &clocks, node) {
 		match = 0;
 		if (p->dev_id) {
-			if (!dev_id || strcmp(p->dev_id, dev_id))
+			if (dev_id && !strcmp(p->dev_id, dev_id))
+				match += 4;
+			else if (alt_dev_id && !strcmp(p->dev_id, alt_dev_id))
+				match += 3;
+			else
 				continue;
-			match += 2;
 		}
 		if (p->con_id) {
 			if (!con_id || strcmp(p->con_id, con_id))
 				continue;
-			match += 1;
+			match += 2;
 		}
 
 		if (match > best_found) {
@@ -75,7 +82,7 @@ struct clk_hw *clk_find_hw_dev(struct device *dev, const char *dev_id, const cha
 	struct clk_hw *hw = ERR_PTR(-ENOENT);
 
 	mutex_lock(&clocks_mutex);
-	cl = clk_find(dev_id, con_id);
+	cl = clk_find(dev_id, NULL, con_id);
 	if (cl)
 		hw = cl->clk_hw;
 	mutex_unlock(&clocks_mutex);
-- 
2.47.3

