Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.85.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796911533;
	b=GmEQGrzkiD4zbu8aIT7Dfix38F2D/qElkNNJChuYt5JEONIYYl8vhuWkbqgFdqDZ+qvM
	 s30nyeYO+e9RLJMg2Arja7fs1pWZEyXwWenw1Z0MLST9kQU6kaDVCUA5v9UQlxsh4KQC9
	 qOi86BXl1CQcPpIiYW5aUmzKkIiLDNjIlS4HVrzdM8BnXpAYSbVISckbOQvwEELPBe0Y8
	 Ark3M1K8TIGztcErtBYVU3PWo8+t9OMnLqUAGNgiVevDJybxPqzrLRJ2z+BO6JvH6Xfw3
	 JZFArlIlhCPgPkOdpkkrAjepS//811gUz7puN8hev6L0qIZxJEAtabIldAMdK0zGlFA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796911533;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Last-TLS-Session-Version;
	bh=h0iBSbBHUCAJQhCkLS6CJ2FB+hehkGwj7LmzPtoOFH8=;
	b=kvfxqcg3jq2TT9AktNFS4Xly8Mdn/67l/hg4+MI/HCH5/JAiMuc1IjZ2lKA0+IjcxD5x
	 sajuOLI78OLL1s5Ay+maPTJy+QLb7FpmEAkUKL2D/fpjpCd5Ln7MtllOsTZXtXVo3LejL
	 7CjHJZnqDxtapWSBldIt2ka6R4MQI29VXUJ3Yg/4ZxL2VnVqmMNubW2/Bdn8mEtpqcNpg
	 nVJu1Itw1+WmwST2NxjHXpCpKmZZOdITHvGt4u8wDiEXjndAMqPMOzhcbJObailTWCt2B
	 Yf85g0a+p3MV24rduXBCJ7AoCTQCm9Bgsz1RNNdWrsmrhmOzyt3DxXMqjkj83LVvqCA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=x6GlKBvs;
	arc=none smtp.remote-ip=185.246.85.4
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DA93A606A6A4;
	Thu, 10 Dec 2026 14:05:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DA93A606A6A4
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=x6GlKBvs
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-03.galae.net (Postfix) with ESMTPS id 7899F4E4194F;
	Thu, 10 Dec 2026 14:05:31 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 46AD0604ED;
	Thu, 10 Dec 2026 14:05:31 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 411F911ED0DFE;
	Thu, 10 Dec 2026 15:05:23 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796911525; h=from:subject:date:message-id:to:cc:mime-version:
	 content-transfer-encoding:in-reply-to:references;
	bh=h0iBSbBHUCAJQhCkLS6CJ2FB+hehkGwj7LmzPtoOFH8=;
	b=x6GlKBvsfNyOz0G1TyrG+DFJniTyx4kqqRAiYCU3/uAQkqFS0U72tJs0LriAn3r7v6hUJN
	DkXgvlqNE1Vn+tsaY12+n4Jp72ay9qs/sxSF1QenAq7ul4occMbbjq3XbS9WcZGuCoGy6C
	WQecRK1R27+I6OkRAvslYOOZcy7c45AGU/qVz1zCloJtOi+NMuZVWPcPrHcr4x+IgEa8W3
	+00YSviqx0LMhST0svVf6mji3pTEy46ZzjXB/Oho81a2yyUiLoeUlccCbb2U3qRAxHSdEM
	1ACuK9fw7Jk5FdSCIox0Rpbo5vR3h7Cd4VvpQqlQZSk8jlTUJz8hXAocOHmxPg==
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
Subject: [PATCH v10 2/4] clk: Add helper function clk_find_hw_dev()
Date: Thu, 10 Dec 2026 15:04:54 +0100
Message-ID: <20261210140456.147872-3-paul.cercueil@bootlin.com>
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

This helper function works like clk_find_hw() but takes an extra
"struct device" pointer as a parameter.

This new parameter is unused for now, but this helper function will be
extended later to support ACPI clocks.

Signed-off-by: Paul Cercueil <paul.cercueil@bootlin.com>
---

v10: New patch
---
 drivers/clk/clk.c    | 2 +-
 drivers/clk/clk.h    | 8 +++++++-
 drivers/clk/clkdev.c | 4 ++--
 3 files changed, 10 insertions(+), 4 deletions(-)

diff --git a/drivers/clk/clk.c b/drivers/clk/clk.c
index 4d2cc86bfbeb..95c98d57d88d 100644
--- a/drivers/clk/clk.c
+++ b/drivers/clk/clk.c
@@ -547,7 +547,7 @@ static struct clk_core *clk_core_get(struct clk_core *core, u8 p_index)
 		 * If the DT search above couldn't find the provider fallback to
 		 * looking up via clkdev based clk_lookups.
 		 */
-		hw = clk_find_hw(dev_id, name);
+		hw = clk_find_hw_dev(dev, dev_id, name);
 	}
 
 	if (IS_ERR(hw))
diff --git a/drivers/clk/clk.h b/drivers/clk/clk.h
index 5009380863a9..bdb48ab333a5 100644
--- a/drivers/clk/clk.h
+++ b/drivers/clk/clk.h
@@ -19,7 +19,13 @@ static inline struct clk_hw *of_clk_get_hw(struct device_node *np,
 }
 #endif
 
-struct clk_hw *clk_find_hw(const char *dev_id, const char *con_id);
+struct clk_hw *clk_find_hw_dev(struct device *dev, const char *dev_id,
+			       const char *con_id);
+
+static inline struct clk_hw *clk_find_hw(const char *dev_id, const char *con_id)
+{
+	return clk_find_hw_dev(NULL, dev_id, con_id);
+}
 
 #ifdef CONFIG_COMMON_CLK
 struct clk *clk_hw_create_clk(struct device *dev, struct clk_hw *hw,
diff --git a/drivers/clk/clkdev.c b/drivers/clk/clkdev.c
index 919fc680ae4d..a09c32bf8207 100644
--- a/drivers/clk/clkdev.c
+++ b/drivers/clk/clkdev.c
@@ -69,7 +69,7 @@ static struct clk_lookup *clk_find(const char *dev_id, const char *con_id)
 	return cl;
 }
 
-struct clk_hw *clk_find_hw(const char *dev_id, const char *con_id)
+struct clk_hw *clk_find_hw_dev(struct device *dev, const char *dev_id, const char *con_id)
 {
 	struct clk_lookup *cl;
 	struct clk_hw *hw = ERR_PTR(-ENOENT);
@@ -86,7 +86,7 @@ struct clk_hw *clk_find_hw(const char *dev_id, const char *con_id)
 static struct clk *__clk_get_sys(struct device *dev, const char *dev_id,
 				 const char *con_id)
 {
-	struct clk_hw *hw = clk_find_hw(dev_id, con_id);
+	struct clk_hw *hw = clk_find_hw_dev(dev, dev_id, con_id);
 
 	return clk_hw_create_clk(dev, hw, dev_id, con_id, NULL);
 }
-- 
2.47.3

