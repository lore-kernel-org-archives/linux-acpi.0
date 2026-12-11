Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.84.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796992021;
	b=2uWgEwXdpZ+DayBkRgGeN0nAyV0UTD9yWJaP/9VMkb7z/MnMqpLlKGCQrSvT+spIXyn3
	 O3rmltKm4b8yvy7T/O9YXqqgQ+PrOy648JPE7EsyB6nMsmmyX6q6CHKstmCHqGJvGAw98
	 FNbd1IgqmLvE9XAjljUT1SeVtfdyVLllJewpuOHk4Q2pOIyfatnqQhWWcnUJSGKmq76n8
	 GQ6GhekdGOg7jq/DsU8S08LJ9GEuNIoe2a2V/hoK9bBNwJcBu8t8T/AObs9D4Btdl9ZFA
	 aoUJJzzeh0Vc/Ty5fDSnRww4BaMRjYiBHY6MTA7puCILGuaYhVnV7POvQ3VrduNHKpw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796992021;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Last-TLS-Session-Version;
	bh=PQBOaa0Rtwz0iG/kCna2+oygGEHn9Q/Wk45tZ+pxtDw=;
	b=xAb6WJYQ975ZJ/QxQDtuhuC0T7L8zng4vy5pxmGDnSnK8zN5IzBYjjvxG3eW07Uspt7J
	 2eGtdQud/VwuAR6th/9F5vo0rhK9A3TcXCV8zsWu0lWjRUs2/zwc8zGh0t5tZ/3mqRM4t
	 R+uuytCPTwqW1gc1lL/TeAUVlJ3ZdMH+LgGxa2SJViMeZDQh0rk+kJ5VkPTwyodjJs/A2
	 /KZbp7e56E2CdKYhTCipD59NuumPRYNJ1V7BOkKRteedaSe8ncF0cuw8HQ1mlZ6jQJtl1
	 IofWm5oFJrRCR1J/3fggZVb6hZzunViuP6fHPjwMyi9gfUGgWDKPm7QG+qvZO3DGWEg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=TUv0D302;
	arc=none smtp.remote-ip=185.246.84.56
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8FA7A606A31D;
	Fri, 11 Dec 2026 12:27:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8FA7A606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=TUv0D302
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-02.galae.net (Postfix) with ESMTPS id D40BD1A1A4E;
	Fri, 11 Dec 2026 12:26:58 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 95C8760223;
	Fri, 11 Dec 2026 12:26:58 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id DBDF211ED0066;
	Fri, 11 Dec 2026 13:26:54 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796992017; h=from:subject:date:message-id:to:cc:mime-version:
	 content-transfer-encoding:in-reply-to:references;
	bh=PQBOaa0Rtwz0iG/kCna2+oygGEHn9Q/Wk45tZ+pxtDw=;
	b=TUv0D302cPA5DXUOnTuZM5ztVQLdDDxSyu+2DdrxMrv0imiuIk3yWJcaKJjaz1mxEGDfbd
	j1V7rYmAgC2beoid3IuHFev0aNCaJF8/5MPvN+m/j43Rzic+08rJkIDYZ0HgDW/DJiUMEh
	9p3m/mc4s+KeLfrGVyojxeg+8N5z8XTVuserKdklPHovBvfSkE3OKQf4XJpf+w9XpErXWW
	utSstEQ6e29cAmDKXEAuGZL5sWsDbEZQRYlpUBOx6jxvqPwyKyPO1KOMNP5V76IXWtzo+0
	QuUdv87/S3PNjMqxDnmKiYqTnsHK1hHp1AlghSc2z7TnrkACkIUDHhRkhppPAQ==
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
Subject: [PATCH v11 2/4] clk: Pass struct device to clk_find_hw()
Date: Fri, 11 Dec 2026 13:26:18 +0100
Message-ID: <20261211122620.106367-3-paul.cercueil@bootlin.com>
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

This new parameter is unused for now, but this helper function will be
extended later to support ACPI clocks.

Signed-off-by: Paul Cercueil <paul.cercueil@bootlin.com>
---

v11: Instead of adding a new helper clk_find_hw_dev(), reuse
     clk_find_hw() and pass it a new parameter.

v10: New patch
---
 drivers/clk/clk.c    | 2 +-
 drivers/clk/clk.h    | 3 ++-
 drivers/clk/clkdev.c | 4 ++--
 3 files changed, 5 insertions(+), 4 deletions(-)

diff --git a/drivers/clk/clk.c b/drivers/clk/clk.c
index 4d2cc86bfbeb..e2388210c47a 100644
--- a/drivers/clk/clk.c
+++ b/drivers/clk/clk.c
@@ -547,7 +547,7 @@ static struct clk_core *clk_core_get(struct clk_core *core, u8 p_index)
 		 * If the DT search above couldn't find the provider fallback to
 		 * looking up via clkdev based clk_lookups.
 		 */
-		hw = clk_find_hw(dev_id, name);
+		hw = clk_find_hw(dev, dev_id, name);
 	}
 
 	if (IS_ERR(hw))
diff --git a/drivers/clk/clk.h b/drivers/clk/clk.h
index 5009380863a9..a021bb7e862c 100644
--- a/drivers/clk/clk.h
+++ b/drivers/clk/clk.h
@@ -19,7 +19,8 @@ static inline struct clk_hw *of_clk_get_hw(struct device_node *np,
 }
 #endif
 
-struct clk_hw *clk_find_hw(const char *dev_id, const char *con_id);
+struct clk_hw *clk_find_hw(struct device *dev, const char *dev_id,
+			   const char *con_id);
 
 #ifdef CONFIG_COMMON_CLK
 struct clk *clk_hw_create_clk(struct device *dev, struct clk_hw *hw,
diff --git a/drivers/clk/clkdev.c b/drivers/clk/clkdev.c
index 919fc680ae4d..9f1cae139828 100644
--- a/drivers/clk/clkdev.c
+++ b/drivers/clk/clkdev.c
@@ -69,7 +69,7 @@ static struct clk_lookup *clk_find(const char *dev_id, const char *con_id)
 	return cl;
 }
 
-struct clk_hw *clk_find_hw(const char *dev_id, const char *con_id)
+struct clk_hw *clk_find_hw(struct device *dev, const char *dev_id, const char *con_id)
 {
 	struct clk_lookup *cl;
 	struct clk_hw *hw = ERR_PTR(-ENOENT);
@@ -86,7 +86,7 @@ struct clk_hw *clk_find_hw(const char *dev_id, const char *con_id)
 static struct clk *__clk_get_sys(struct device *dev, const char *dev_id,
 				 const char *con_id)
 {
-	struct clk_hw *hw = clk_find_hw(dev_id, con_id);
+	struct clk_hw *hw = clk_find_hw(dev, dev_id, con_id);
 
 	return clk_hw_create_clk(dev, hw, dev_id, con_id, NULL);
 }
-- 
2.47.3

