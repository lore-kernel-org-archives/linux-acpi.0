Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796301391;
	b=y/vi4u2Y9Uxa3FkPejhPZ28iwg8oqiCbZ2oyWGKKGrwJUy1X5Ylzj72JLRd4ZzZnGPFl
	 f5Rob03kBN31YLuq9rRqnfGGGSSYNg5MlDyPZtQqf2zFEb9hlY1uINkxhcXQfTq7PbITd
	 I21Ok/6R7G+4ZM2Yph1753eEPYfXEgp2+sRl8qufp+aSEiZNuHjnMoSIr4FDBMGtZd6As
	 opPSrA27meRpgObycZd7AeopRi/cg4HLEjP0YMk6Q6fPpu90bpo1LFgjr5EIgdazOXk+7
	 D1LnEucNnkpTsliewoJ3qMsdwIOe9/0ilhM4G0Yl0U1IY+K1LsjpDusbaFkttkGqq1w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796301391;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=anrsQdXYlfpHh3uRU2Y1pDUdLSX8M+sGWFp31DHrAvw=;
	b=oP1g62z3UwHRqeRfiT6fF1giJocxdEADdj8yqdq5/R8vTnQZOkUz51GYhEj9Ikg9tpEt
	 KCpty9nzO+fuLpu+im6BCvHxGQ2xcPiTg6JbN7nJ7KZ4HUICZFEmz3ufrlEVbiTl4oD4I
	 2mGPEUNKWyRZKuq7xamkJzjqXFZj7IEoBKSqmorANPfatKHlNhzKXlR7j2y1XTRTGFDwH
	 z8J8JZUs27jZqeWB/JNMW5TD1W+nRIXNlF0VUt4ipdED+S8PRllT+ToUkKcu0fOR2i1Xa
	 URF65SWqbGzAZiEqtZeb2Q4UsOktIJUmSgirGc/7hwV8DLx2qb6kS415FXTbfA6aqYA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mUQF0var;
	arc=none smtp.remote-ip=209.85.214.173
Received: from mail-pl1-f173.google.com (mail-pl1-f173.google.com [209.85.214.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 89FA4606A32D
	for <linux-acpi@vger.kernel.org>; Thu,  3 Dec 2026 12:36:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 89FA4606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mUQF0var
Received: by mail-pl1-f173.google.com with SMTP id d9443c01a7336-2f0414c1062so86029535ad.2
        for <linux-acpi@vger.kernel.org>; Thu, 03 Dec 2026 04:36:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796301391; x=1796906191; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=anrsQdXYlfpHh3uRU2Y1pDUdLSX8M+sGWFp31DHrAvw=;
        b=mUQF0varVZktJjP6JFVq+TTZIlXS7S7QB8uBXUf0vTiInH3WHVfe5vYma88M5ao5To
         AvzKaKIx+byo4DHveU1psFS7kIVbrwa74W9VZW0uRHuvVMEach2pXSTpqNCIXOyeWTkq
         PsV0Tuy1srSk7W/sMLuzRsQ+Qw6tsWOiwwHTfDbIjR38pUNC6HIv+AMq4QKvO/4j0MIK
         KXOr9SBu9b3nk0dfGbg7XR/fMDaV4rjCquvYXUNJYyY9FIWUGo8wV1YfY2NssSBjhawy
         9fnY7DNGJBcHIPrnKU6b36Lluq+Q2LqFroMmPYapvUZNAiK4LuCPzCkvY1j2XAsANh9w
         C22A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796301391; x=1796906191;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=anrsQdXYlfpHh3uRU2Y1pDUdLSX8M+sGWFp31DHrAvw=;
        b=SVAZZCFtmD/IOskPTDXYxe136Xtd0brylJJ/c9rygFeP6Vhv4qo56EADzNW/vmWykS
         FS1CZFCB6KuhoWgHn3rEXPc2RNaW1f8jgxvDT8SQZgBnkYgvgRYguFUjRWlpCB/SaOX/
         4e5/gx2NJvL0fAvDl/zfpQeIxeOeNIKOdVFlOsReIdM5xihPCnzgQRI0lJsHVmfKYpsp
         fFju87KGa+xCUmuvua0TFb0gLi12QVED1lFY/mBrtz7vkKCsE6jn920bfpECUnO/9Pt8
         TaqkfUEcTdDkQWr2rF+3DlKouGQn3ikpaHFsIzMjUxlsNXT45OhDZemU1jOlKAj91xAR
         W66g==
X-Forwarded-Encrypted: i=1; AL+hErGQmS/LFqOOoKxbUeQwJ45FXB2mbuXrlogUB2R37QUIiLtworRvYSN61Pti2qiN0Uf6hhI2N255roCj@vger.kernel.org
X-Gm-Message-State: APuU4Z8hQzMLGo2ca01VrF39zCX56hoQjNkfHh4PFV6m3xYr+l9FNR5Y
	uIfearPZClmbzpfSYYyw4c9XXi1Lv39IAJbvJtU5bkqRBR5ShfVDkZsS
X-Gm-Gg: AZFdTZdM4S/uykEK3kmMrj8kl2RjAIGI0uCwps+TOnKJsxjJdqT7ynIM8LdP0CRLGYM
	OmgTZiCnLdvnPQY0VhyfUx3UjRoJ6M123Z2c+ec0hLZoeuWA6/mxKSywesYenpkur27LsNjzHd5
	GBqmYl0DSHt/7xEUXB9zeFuu2VCUIjVt9CKn0vxh6tOHHDB3Rhs3OC4NRngtaWMEJ+zuzX7MJLp
	gq1MVFIHQ0nDOAhpH/j4KaTchbNEHGEhMCzZD7Ej7+kr9rUmxYEKU6KMzh2OBPK63tORm3yQSKv
	+ywT6x6Er6NmSt4p/1gC+w50QipoEQYCRI8MnRnpl+xUd6VNchUN5vCt9DhJ9E+xkoOm6NsHHyz
	Q60g2zEnezzCaBt7CUHj0/TOYcS+3VefcfIcH8FzlPIUDBAiURcQFn36kdyqMXIKQhWUHPgWRyj
	KNgF2Z3C4If5wQhXzswgXJP8LZkj+dhzcJwql1br4FPJIMxsAjzXO3QHNQqonJ5meErAS5ltuUO
	lU36n7aore+GmMUzbp9X9pWLEEVnJWru+AUbNRQuo3isLkGhnhRjMdOf0c+dmKz74eenAZeQmX3
	ZE0cUCZkfDDm6b4vo0ZjFiensPsmeO2UVjVRZHWaVWPzK1GWjlJQAZwYNrMJ
X-Received: by 2002:a17:902:d54f:b0:2ed:21fb:e762 with SMTP id d9443c01a7336-2f03f118afdmr414305785ad.12.1796301390640;
        Thu, 03 Dec 2026 04:36:30 -0800 (PST)
Received: from HakuH1.localdomain ([113.161.179.122])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f03ee84285sm216519685ad.3.2026.12.03.04.36.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 04:36:30 -0800 (PST)
From: kagaminehaku <blomaway@gmail.com>
To: "Rafael J . Wysocki" <rafael@kernel.org>
Cc: Len Brown <lenb@kernel.org>,
	linux-acpi@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	kagaminehaku <blomaway@gmail.com>
Subject: [PATCH] ACPI: resource: Add IRQ1 override quirk for MECHREVO Jiaolong15 GM5RGEE
Date: Thu,  3 Dec 2026 19:36:07 +0700
Message-ID: <20261203123607.10945-1-blomaway@gmail.com>
X-Mailer: git-send-email 2.43.0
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

The MECHREVO Jiaolong15 Series (board name GM5RGEE, AMD Ryzen 5 6600H)
has a DSDT that describes the keyboard IRQ1 as Edge, ActiveLow, Shared.
Since the kernel skips the IRQ1 override on AMD Zen, this setting is
used as-is and the built-in keyboard does not work: atkbd reports
"Failed to deactivate keyboard" / "Failed to enable keyboard" and IRQ1
receives no interrupts.

Add the laptop to irq1_edge_low_force_override, like the similar
MECHREVO Jiaolong17KS and Infinity E15-5A305-1M (GM5RGEE0016COM)
boards. The sys_vendor match keeps the plain "GM5RGEE" substring from
matching other GM5RGEE-based boards.

Tested with a patched DSDT (IRQ1 changed to Edge, ActiveHigh) loaded via
ACPI table upgrade, which makes the internal keyboard work.

DMI info:
  sys_vendor:    MECHREVO
  product_name:  Jiaolong15 Series GM5RGEE
  board_name:    GM5RGEE
  bios_version:  N.1.21MRO18

Signed-off-by: kagaminehaku <blomaway@gmail.com>
---
 drivers/acpi/resource.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/drivers/acpi/resource.c b/drivers/acpi/resource.c
index 56df4599d..750571951 100644
--- a/drivers/acpi/resource.c
+++ b/drivers/acpi/resource.c
@@ -640,6 +640,13 @@ static const struct dmi_system_id irq1_edge_low_force_override[] = {
 			DMI_MATCH(DMI_BOARD_NAME, "GM5RGEE0016COM"),
 		},
 	},
+	{
+		/* MECHREVO Jiaolong15 Series GM5RGEE */
+		.matches = {
+			DMI_MATCH(DMI_SYS_VENDOR, "MECHREVO"),
+			DMI_MATCH(DMI_BOARD_NAME, "GM5RGEE"),
+		},
+	},
 	{
 		/* Lunnen Ground 15 / AMD Ryzen 5 5500U */
 		.matches = {
-- 
2.43.0

