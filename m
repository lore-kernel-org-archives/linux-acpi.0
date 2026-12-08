Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796737102;
	b=2DSdEG4G/21p4SN9ZtzWvrluvca5qSN9CZwmIkV4mXgwWrXAPgZUJyobvLisqGJqEKRy
	 CQ9Ko+vD+e8IBNpD578+JUhm+BenMyxUiMSa/dMEdoqMrU3TRSn4R3wKt0y8Gx1+xoD3E
	 llJbbbMbx11tNYZbAQyCnpPihDSAB9O5DEkTeuKbRENINV6N5iYPvDLTcb++xFghezAnd
	 FwfcIVtx9m4DriFb4fx32Vnl3Hcc2tW3JWCcgUhIMJ+695tiND3p6XDElNn5JLMGOzS85
	 S1xXh/Qo53XDuSHjsgApuZXAVdDkcZmNHq6KLO4YO/zugws5bE/97iPsF5h8Sdiq3yQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796737102;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 X-Developer-Signature:X-Developer-Key:Content-Transfer-Encoding;
	bh=JbXGO6l6lP6BPFMDVbTkeTftECUZAndIdB17Ewr5wEs=;
	b=D2m9cVqvbMeVpgPtW2wv7kbyo5/Mf+e/G23m82XIEpa9WumJQ6qgM0QWow0LYCwqjn/r
	 f517sfCHF0a1sxe1fmv5H3UYlG4f7RFXPQ2qr01kbUDArT3Lq4d7MP/dMWOqrwP1iz9VT
	 TQpjrU1gXGw64tec29dEgP86PdQkTT0J3mDf6n2EyefG0g7cr0KVzQ6w4v5NrAADAZddA
	 MMOlSG639eaTFam6+84wyD4c4uBG+Gekp4rdhNnncvuK9YbPUom5wKy4BDtQKNORTOwZa
	 DWSoPM6CLSi6DpsdGJaCZvtrvk94G4Ela7JMtyVzSA9thAZ1YjcH05XLvk/kLi9WisQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=EFKpcJnZ;
	arc=none smtp.remote-ip=209.85.128.43
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 95D9E606A32D
	for <linux-acpi@vger.kernel.org>; Tue,  8 Dec 2026 13:38:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 95D9E606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=EFKpcJnZ
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4bb69f5b161so28546075e9.0
        for <linux-acpi@vger.kernel.org>; Tue, 08 Dec 2026 05:38:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796737100; x=1797341900; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=JbXGO6l6lP6BPFMDVbTkeTftECUZAndIdB17Ewr5wEs=;
        b=EFKpcJnZ/9Y38Q9juFT19K1eRhFwgdDYzNFyBWoDyqCf78rF732MRd7Ls7FLvHILCU
         S/Q7XTsXYipe0XE5+qGAr4fKU2LYmgmxF+wFBwaCpzql16v13ctQEyRZt6CsT8ETokq6
         XmJjWBMkNZ5RzRgz/xEtVI5GPeRDgBTdUPX/z6nKYSMMMtlLfstlbL7NKc7hswzqxvkZ
         JEudfkb7nD0nJzVsy9ZvvwecVadF6MjuiXGA4E6z+2WsmgM+T6qmRK1AwIOitmO06nOP
         x7fosFQQUPbwkTbZKAhRYzit12u+Cxf6YMKIi/2wW1WHDXrxLAaCi9oIP4EwCa2u3LBz
         PoxA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796737100; x=1797341900;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=JbXGO6l6lP6BPFMDVbTkeTftECUZAndIdB17Ewr5wEs=;
        b=XAS3+GaE5ikgnWtvZ1WqOG10S+20R0EGMMaYcOIM99Nad4L6XY294+LVAbYR+5aOnL
         h7Y6vEbl/w71gK3zV4pUGAENpe5DSxalRrBBLfGEjm+t4rxckAm2b0Xc0w+vfFXyp8Xk
         P+dRVP5Ks0J08rcRoX4fGk0C2opGmuJtXK/B7svU+0ihKj/sWLu/yMG/5MUjbJ9ns2r7
         +ry+7dR87Mb+4pswPilQg48PgPIctjHecF7zdhS/9EoknlV4ce61cYQjisu+hOj/TL2E
         88fbVEu78xsuuKgAvnjtHjRaI1qo7mKPDUo7AIfRSqiK+Rc76QaOX0QiHDiXJT9oIGAF
         24Bw==
X-Forwarded-Encrypted: i=1; AL+hErH8ejebJiKr6I35EmTjwTTg1oomSKjg0X04iHmtEj4ktTNqT2q1Rpgq8EnTxWB2aqtpPxA3N/eaWZl0@vger.kernel.org
X-Gm-Message-State: APuU4Z/836EyKdEWhuNO2my6bogA3fp+kcrp4MP5oogb+6Q1AY+R+F4L
	uLCnFb5lJgVb9pkmSt9I+4OHXN4AzRGZDKM/j7A+EFmyYnd26LKnLNjCoLeEv6KXnt8=
X-Gm-Gg: AZFdTZclYz980RLUlgcXi+CnXTOLeNBvLlu3U4grcFeuMzylkWJg6Kezv4HVXyJZ6+K
	h+ngWh4aB0HXh5R1RMtYef0JkZauKQN+NRt35ZjkBfLdoC28PJ4/VzJ7NOqYF/Y6dF/du99nKxi
	69n6PTBJ8ODWjIFPwXKD5afK3ugjrDAwbh62oC0J8aauSD2RMPbyUaGeDXvXEpkR/h+pdaMtWk1
	O/AIsPDJ336MzwB5f1MEkg87a4dJJ+4/L1yDlKKVvHxgX5wN5MJhLJn9FVTx+WTt4He4nHuakzk
	d+8WTFUtAYDsZZzZXqVHExyhAkfC6p5MbOuv6FiLQ/7WoKLoOylMQVP86J6IZJUCFFWIJw4IUj9
	vniv2Oq6VlSWzlbGQM/A14AzgDfAQc49xtbklaEBmz+Euuo+ihwZjspfychHHx0fN7qwR2QyH/s
	rADb4cAWcKVpxX6DIQbAXnEWba2LCbovQiiz8fUUe18wrfp6EHOkQY0btiNBz3ziKv1JUpoipkC
	RLZ4yIgFcK0JOpr2z6P3P1fYfaw5or6YobSoYIbQy9QLlQ7pUlp+aLAZ5KbS8dtv9lNFlWLGF7L
	MK79an3CQQ+c5JEoD0pOY0Dl4j544maCGuWrvCUkjTZip0m69v34BSJFmjGaOnVjZbtAYYM2A/r
	d
X-Received: by 2002:a05:600c:1d1f:b0:4bb:68b9:f610 with SMTP id 5b1f17b1804b1-4bbeb850fb4mr271300855e9.9.1796737099956;
        Tue, 08 Dec 2026 05:38:19 -0800 (PST)
Received: from localhost (ip-005-146-085-079.um05.pools.vodafone-ip.de. [5.146.85.79])
        by smtp.gmail.com with UTF8SMTPSA id ffacd0b85a97d-4d1723b8b6fsm32600219f8f.10.2026.12.08.05.38.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 05:38:19 -0800 (PST)
From: =?UTF-8?q?Uwe=20Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>
To: "Rafael J. Wysocki" <rafael@kernel.org>
Cc: =?UTF-8?q?Uwe=20Kleine-K=C3=B6nig=20=28The=20Capable=20Hub=29?= <u.kleine-koenig@baylibre.com>,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	linux-doc@vger.kernel.org,
	linux-acpi@vger.kernel.org
Subject: [PATCH v2] pnp: Documentation improvements
Date: Tue,  8 Dec 2026 14:38:02 +0100
Message-ID: <20261208133802.3423627-2-u.kleine-koenig@baylibre.com>
X-Mailer: git-send-email 2.47.3
X-Mailing-List: linux-acpi@vger.kernel.org
List-Id: <linux-acpi.vger.kernel.org>
List-Post: <mailto:linux-acpi@vger.kernel.org>
List-Help: <mailto:linux-acpi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-acpi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-acpi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-acpi+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
X-Developer-Signature: v=1; a=openpgp-sha256; l=3314; i=u.kleine-koenig@baylibre.com; h=from:subject; bh=KUVr83BIesBkmAHv7Dsj3ol8cj6hXMr8PM0ztbrWuwQ=; b=owEBbQGS/pANAwAKAY+A+1h9Ev5OAcsmYgBrGAg6YmeH/jMB4t1V/QITojGhqD8SnkuZMP2f6 uXrJegLnuOJATMEAAEKAB0WIQQ/gaxpOnoeWYmt/tOPgPtYfRL+TgUCaxgIOgAKCRCPgPtYfRL+ Tsx2B/9XN0oldmnjrlhKLp34mJdOapGtxf4wVrQz2Ory9ZAdvFiS7jKZU+5ENu0tkZFTA1p/lJb le3i6wp+1N2bcUtD4r4zUPn7xJho2051WPpUQNQqrXFRTRx2f6mqs/o2QlXbK0l65VDku87nY2s VwIYrDuGUzD+3j98fQ8eX4usQhWQxUpgmSP3hP2os8RjsH107CpHQcDw5YIx+iVsJ6o0GykVIbE SKZfhhzi/6Fzgl7U77EBIzp57EK4UQuqtO2XSKJGunopA5A+AIClecWXs4mlRQ41W1EtY+yaQ1P T1V7dbvDL84xGtZUqxbKzUtRJ1dsr9S5zkF8Cx4gy+5VDaK8
X-Developer-Key: i=u.kleine-koenig@baylibre.com; a=openpgp; fpr=0D2511F322BFAB1C1580266BE2DCDD9132669BD6
Content-Transfer-Encoding: 8bit

From: Uwe Kleine-König (The Capable Hub) <u.kleine-koenig@baylibre.com>

 - Consistently use named initializers and simplify sentinel
 - Skip assignment to .driver_data if all are 0
 - Use consistent spacing to match Linux coding style
 - Fix prototype of probe function
 - s/pnp_id/pnp_device_id/
 - Drop non-existing .card_id_table and the respective pnp_card_table[]

Reviewed-by: Randy Dunlap <rdunlap@infradead.org>
Signed-off-by: Uwe Kleine-König <u.kleine-koenig@baylibre.com>
---
Hello,

there was feedback by Sashiko[1] on v1[2]. I understood the part

> Should the pnp_card_table[] example in step 1 also be dropped now that
> card_id and .card_id_table are removed from steps 2 and 3?

mostly (not sure what the steps refer to), and that's what changed since
v1 (i.e. pnp_card_table[] was dropped) but I fail to understand

> PnP card matching in include/linux/pnp.h uses struct pnp_card_driver
> and struct pnp_card_device_id rather than struct pnp_driver and struct
> pnp_device_id.

. There are still drivers using pnp_driver, so I guess keeping that is
fine?! And if not I'd let the improvement do someone else who has
expertise on PNP.

Best regards
Uwe

[1] https://sashiko.dev/#/patchset/20261123120920.2569882-2-u.kleine-koenig%40baylibre.com
[2] https://lore.kernel.org/all/20261123120920.2569882-2-u.kleine-koenig@baylibre.com

 Documentation/admin-guide/pnp.rst | 24 +++++++-----------------
 1 file changed, 7 insertions(+), 17 deletions(-)

diff --git a/Documentation/admin-guide/pnp.rst b/Documentation/admin-guide/pnp.rst
index 24d80e3eb309..476306ee7369 100644
--- a/Documentation/admin-guide/pnp.rst
+++ b/Documentation/admin-guide/pnp.rst
@@ -203,12 +203,12 @@ The New Way
 
    ex::
 
-	static const struct pnp_id pnp_dev_table[] = {
+	static const struct pnp_device_id pnp_dev_table[] = {
 		/* Standard LPT Printer Port */
-		{.id = "PNP0400", .driver_data = 0},
+		{ .id = "PNP0400" },
 		/* ECP Printer Port */
-		{.id = "PNP0401", .driver_data = 0},
-		{.id = ""}
+		{ .id = "PNP0401" },
+		{ }
 	};
 
    Please note that the character 'X' can be used as a wild card in the function
@@ -217,15 +217,7 @@ The New Way
    ex::
 
 	/* Unknown PnP modems */
-	{	"PNPCXXX",		UNKNOWN_DEV	},
-
-   Supported PnP card IDs can optionally be defined.
-   ex::
-
-	static const struct pnp_id pnp_card_table[] = {
-		{	"ANYDEVS",		0	},
-		{	"",			0	}
-	};
+	{ .id = "PNPCXXX", .driver_data = UNKNOWN_DEV },
 
 2. Optionally define probe and remove functions.  It may make sense not to
    define these functions if the driver already has a reliable method of detecting
@@ -234,14 +226,13 @@ The New Way
    ex::
 
 	static int
-	serial_pnp_probe(struct pnp_dev * dev, const struct pnp_id *card_id, const
-			struct pnp_id *dev_id)
+	serial_pnp_probe(struct pnp_dev *dev, const struct pnp_device_id *dev_id)
 	{
 	. . .
 
    ex::
 
-	static void serial_pnp_remove(struct pnp_dev * dev)
+	static void serial_pnp_remove(struct pnp_dev *dev)
 	{
 	. . .
 
@@ -253,7 +244,6 @@ The New Way
 
 	static struct pnp_driver serial_pnp_driver = {
 		.name		= "serial",
-		.card_id_table	= pnp_card_table,
 		.id_table	= pnp_dev_table,
 		.probe		= serial_pnp_probe,
 		.remove		= serial_pnp_remove,

base-commit: 29beb21c21ada7207692b2d69fc58dcd15dab6e9
-- 
2.56.0.rc1

