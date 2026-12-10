Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796875399;
	b=h1qFT9oRZIGG5CDAJLsYWeayxdEC/Yj9PMvmKfFJxHThGH1j4i4Mc5L3PVmzhXX9I3F+
	 aIk+a5clnWNymUU+oLsV61Pl0qzpIvv5BWyDpGXRtL8YsHWlKOwXHnNJDcxJIrMssSSUT
	 /PAL/jRyZhfNcUpL1V26c+aXt8icBHnsAU0i85sf4Gl8KhIomNtAmtlmoJTNw2DdeOXjU
	 KM8OMYANszHTGRxTzOTAgDPGw32Gd3LgVpnrVkziY0H/8xLtlxXnoH1vjKzYac3G7vNUX
	 NPTRvM1NQlYc8PXNAV7t5p5O5fzR3muFhIw3sV8pi7xnkD45R+Ypi0L1hXuCTf/P8Ug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796875399;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=lxbQ+MwxZhkUMJfAPfBj+B0hNa7L+JjmUflDVx8Bh7s=;
	b=5KW5E28cZ/weE9LYxd6TN6lwlyBIzxDG6yyT0s4/oOKwQw7leiTMQiqw+jmJmEubauCO
	 /FNFDu2PsYwyBaa5k2scOg9xy9YgP8+ptfQUBX5VNe8bnP2DWok86BPp0BD6sToQWdtJE
	 iY6EmzxLP6TUpm8nRA168N3HmcwxrPgr31aN6lIgbHiX6Tjv/ug+1JEKT5VbV/HUey5Qb
	 TnAa5NPldqn3pyWv2R3xuTUGW4yB9Sz4Bb+btngn1iKJt8YZjbnbh/XebBfyTbvGYaLjK
	 DtqFyUY9sQyogvaGNJsiAh6eE6mRU6h1ZpNu/9wCI+VnAJa9bFkuetW3fbUu/1S3dxQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=exp2Z4+D;
	arc=none smtp.remote-ip=74.125.82.170
Received: from mail-dy1-f170.google.com (mail-dy1-f170.google.com [74.125.82.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 29E4D606A31A
	for <linux-acpi@vger.kernel.org>; Thu, 10 Dec 2026 04:03:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 29E4D606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=exp2Z4+D
Received: by mail-dy1-f170.google.com with SMTP id 5a478bee46e88-3874cf36e63so337401eec.0
        for <linux-acpi@vger.kernel.org>; Wed, 09 Dec 2026 20:03:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796875398; x=1797480198; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=lxbQ+MwxZhkUMJfAPfBj+B0hNa7L+JjmUflDVx8Bh7s=;
        b=exp2Z4+D/OmMJDuy5ZGxnOI7imXkkDbgghT9oh0YB9q6eSNXHlogKPqpDCIH8zVh+1
         MI3zFBjh9CkLXuVCNTz79QuDeZbGRM8g2LsoYTlwb2KXJSjwz95BBdVk+32nQdrADCqz
         Pvm4nIqAxsOA4+cx0FeOSNsFbDOQhSVBRVeR1CGi2IASo32znYH9qeC+iZgTYcAS+Fr3
         51TwxNSjxSVgs2Yph6dq6pj9VKeouqNgvgd7hkGq7K7Uo/avoxDmQTagq4D48h9MOobH
         uncP0tZPwiu69tR54iIwWnlkNvBGJRiGqwMqOA8XaFiG6zwtGXn5YNhCqLrkuCpHBZ8G
         7olg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796875398; x=1797480198;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=lxbQ+MwxZhkUMJfAPfBj+B0hNa7L+JjmUflDVx8Bh7s=;
        b=n4Gg6/BnhP8/7H4GWgQZeVsrCVZf8HdilgROjXVCwF/62fHWU6YTLG+xOuaXj113j6
         anKOR1HwriHgIA+QfrMfY464591kZVkRZFoDVMUO3JywFV0j/aU/web7ZPdHG4wQWPC/
         Do5GCn0Qf+0w2T19CPMyWyXLLzxwSxuQ6AKXG96a6fC4KvSHJcvfkiKIVKy0NezFOo0o
         4vw36S7D4WwUScVYvlLNsWL9XzV+D597lc8qr44EGEC1UGftyVzubD9Wx/tlp6DdB/0p
         12vzMIqd8cUjtFCXPGLF/Bb7HzDXZEcZged3Xg1w0Qjy/PApyYnCly9P6JDmmEoMZ9Ai
         TVSw==
X-Forwarded-Encrypted: i=1; AL+hErFkq/6+Gn5PW8Wws9sdKu9eFDAScY62oDkBdedIXlvPdWU8FurUhCO6zaydhJzVpQiyZ9/ZKj0ryZfG@vger.kernel.org
X-Gm-Message-State: AB4q+uHAuVorG+01raJuaXXU2hz2f3tppqT8Imj+OY/nW3P2bC1xxwfY
	duRuu6K6qIrDyG8UbLajqR77uMWjotga+ZAUJTOPyS0pkE2HMycrI3ur
X-Gm-Gg: AZFdTZfzvjKrFhvzj+Gb/tiPJXG16jihuoge8ZeQadJp2brcHEZDVgdESnH9GVv8in1
	xN1Ue3sDZdHwbZpd7eqlAJYlRoT+MZi556/0UCgVFfC3LZQcru0XGanf5mxCoENm7x8ivN8tOwJ
	6HD8AHddErEqCHjKkQhPSj7N+QMU/4kJfXAFp1x6hXkLwrVbln9rsTF6OdpNrSYPIkdJj8Oyx+n
	xxI/2pK5ZgsARNT1ypkVeIbaprN9p6oqa6/04PDHT416ERTu+1X+VaQbvaUeql89Z+xKdEP3ggD
	k907DK/IUVh8KSayx71yRYawS39A0MZrukz31N9L/Hd2hpk9vt+ae3IfJqK0IPrC9lwk0kdr8W9
	h5EDdrFJkZwsRaetmNuuVAFQKwAoSdfn5ZO87opQrebL5mMGM91bn9zBilLgL6TrHRft4EtpfM7
	tmflIPgFohm8V8dmoyYQWckIewoITmwIhJa4O2Pe8h+rRI2moWbweM/Jyx5Xb3ZDl4pn0uglBF9
	hSzJQiJ/1rB0Rd7GdeXDou7vfWjUe2F1cngka9v5yNH/MS8DzyMLJj2Bq69J8Q5+qlGLUG6tc8G
	1zQt4vMhAiNX870i1ND0Q83moWJB1VTwHCY=
X-Received: by 2002:a05:7301:2926:b0:387:435c:c223 with SMTP id 5a478bee46e88-389bc3df88cmr6245938eec.32.1796875398097;
        Wed, 09 Dec 2026 20:03:18 -0800 (PST)
Received: from embed-PC.. ([2406:b400:d4:1831:8236:b6e3:a47b:e3ea])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389befc42f3sm12900090eec.24.2026.12.09.20.03.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 20:03:17 -0800 (PST)
From: Abhishek Tamboli <abhishektamboli9@gmail.com>
To: rafael@kernel.org
Cc: lenb@kernel.org,
	linux-acpi@vger.kernel.org
Subject: [PATCH] ACPI: EC: Add quirk for the HP Pavilion Gaming 15-dk0xxx
Date: Thu, 10 Dec 2026 09:33:11 +0530
Message-Id: <20261210040311.46742-1-abhishektamboli9@gmail.com>
X-Mailer: git-send-email 2.34.1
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

Add a GPE quirk entry for the HP Pavilion Gaming Laptop
15-dk0xxx.

This fixes the brightness keys, lid and AC adapter events.

Link: https://bugzilla.kernel.org/show_bug.cgi?id=222408

Signed-off-by: Abhishek Tamboli <abhishektamboli9@gmail.com>
---
 drivers/acpi/ec.c | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/drivers/acpi/ec.c b/drivers/acpi/ec.c
index db24a9a252a8..4a296b037d36 100644
--- a/drivers/acpi/ec.c
+++ b/drivers/acpi/ec.c
@@ -1997,6 +1997,17 @@ static const struct dmi_system_id ec_dmi_table[] __initconst = {
 			DMI_MATCH(DMI_PRODUCT_NAME, "HP Pavilion Gaming Laptop 15-dk1xxx"),
 		},
 	},
+	{
+		/*
+		 * HP Pavilion Gaming Laptop 15-dk0xxx
+		 * https://bugzilla.kernel.org/show_bug.cgi?id=222408
+		 */
+		.callback = ec_honor_dsdt_gpe,
+		.matches = {
+			DMI_MATCH(DMI_SYS_VENDOR, "HP"),
+			DMI_MATCH(DMI_PRODUCT_NAME, "HP Pavilion Gaming Laptop 15-dk0xxx"),
+		},
+	},
 	{
 		/*
 		 * HP 250 G7 Notebook PC
--
2.34.1

