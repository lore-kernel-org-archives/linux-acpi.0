Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797545184;
	b=u5AWqwIk4JAb+x7jUrgM1AH3J235Vc7YfDWqP08SVy0Yv28dSPIRlvxSybPtQprWPnt6
	 kOkKl3awpGOXxtw9NEIlMd5hvvlBWNABNmNXwwCBFzQ6S6Ukh2uI6JPjBdJeyxVkZhm3P
	 OYnqwxlpUGKidE5n+0NkkedkIcWSxATlu9VFxFa8Ye07vm90sp8dVhwgvhqJECzxJAu9f
	 zTIu8MTyvU2qK0Xbwke86ymyVjAf9QTdfcsYa9nH4wMimgqS+w95Hs/+X6tTMcz1VDitA
	 xC2wrPT8tTbOOsZNfTagLMJXGydWS/erCj8EDI0HiBeQl/LEnScAjO7s/eMH3q6yrgw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797545184;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=ed/41Za1J1PFnpGnjv+CEZ4XIaTlO8Ulb1BawFU728k=;
	b=Svyjz/00aQtysWzZLQFHslYCwJFp5QaJLRCAR0s2S8rQZSNHI8SnWLv7bKEUvwCKo6Y1
	 Es0aOo9++F4YObEUzJ6IQHpRa8MSYyTjQB1EnVxKS5Iu41JLb5enyDZqOr5sp3BaWFkwP
	 UI+hczr42DPSfWqyHuHLW07hmWSenOPXAPz71k1/j5GwBWyUqjXeLgNLzvIHeeHTQjPfo
	 MHCPKcugEebpShPRT2XREVJuSOEgPgkX3dNVv7d3CdAdbszcf2fHidS/SrBwEhHUAWQuy
	 qRfW0WOofYV1cdZ1coU1JZ4stbyYvctDh+q/LvOcb9K/rGWzVTREjr9koss16pq6yPw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GV0zE3bK;
	arc=none smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8A750606A31D
	for <linux-acpi@vger.kernel.org>; Thu, 17 Dec 2026 22:06:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8A750606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GV0zE3bK
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4bc36889656so8479915e9.0
        for <linux-acpi@vger.kernel.org>; Thu, 17 Dec 2026 14:06:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797545183; x=1798149983; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=ed/41Za1J1PFnpGnjv+CEZ4XIaTlO8Ulb1BawFU728k=;
        b=GV0zE3bKi36MpiUrcT5sEd/XzIzqIpySW75fM4VtJRGgvHPLs4biCZCNPZpX4FGfdc
         uwNBQDqILMKrBb4M9dqEcPI52dtLlknQXtFE/X+r5aY1Q6e+jvPFBM9Fj2OSKkf5lC9D
         PfsApVsUCk7AmIAIY2JMKwD+3kVDOsWjJ0TRlwJ0tvbJpTcP9BkaYXWyONmTDFCAyH5j
         WFHe+jkbVOLwLaEeTQhXhBkv5o6PJkpJhPwoEyW1IMXz2LGNV8XPEmie31ToXowEqF4/
         hucEWCu4cV8q8DBCjrjPrUABJvs4M1v0RaiHOm26uNV8fuvb+sLIX4s8I2VYXH1rHeyQ
         BvEQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797545183; x=1798149983;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ed/41Za1J1PFnpGnjv+CEZ4XIaTlO8Ulb1BawFU728k=;
        b=yGBNz2xkRTEwN/pzHJGvDcaTotPr0r2VzozV4srxJrNJ/7IB73oGAHi3RAO74s7T3d
         IBScAWfYwFUZSq90hyH2lIn1PaUUtJKpjvRbZLOXZM3KOq8Usyz33iA+o+symjzUcpf4
         BTJGUiFyLbvaH37bz48lvnAPEtEbN1fdRmEYHAhO2crRkLpgyJFO6ISiCLNhk/oOECIV
         qwSA/C6lf361bJ+LHOdIEVvtg0rl033rX+nY9CescrHhhmpFPpvKVZpL1xnGULofWj7c
         E7koEnOdgmOVai20stBEbUkf4zgLCLEwMKLAmz2bow/qX+WNnzPpbTIrOXZRKzq1UR3A
         tn/Q==
X-Forwarded-Encrypted: i=1; AL+hErGp/FetT0yPG0HASZ2KolJmme/893+Gi1rXvwfbos0rT3Bekwp/vUKTNryRDNbh3Z6A33AeiUz6ZmC2@vger.kernel.org
X-Gm-Message-State: AB4q+uGO45KuLOCayAcDVeCQYIUzckWVXHwAm1xugzWHKlSCcq0UCtx1
	S4eHetRfLPJEmId2BGceRMexIlSksw3Ko1q1z8mHM67bWCt06yeJLRYB
X-Gm-Gg: AZFdTZeOYE93KcMJHCJo5FtU1WTfk7Lp57UKnjInRBWp0s8HOAw2OmEenm33TlfJ30X
	ujWNNjtjWDA0tE+L+uFm6gglnv3P0ANJLxo6a7H0l2HTJBlEq0h0pcq4sO2KzQAUjq8z1Y9msBJ
	iOtxcLKNKzQgwNCEjmU/w6MAvzCdPTKrUyPUFRTsTpHaK1TpZtG25Dv8YojiXLNmTovJ3Uutc0K
	52pku3lS1b5Qoc1wjhoDZ1Yq97knrvtZ9wylLVF+dIvvSiixEJ8jyDbMMA0ctwy6nuTOUsrI1B9
	8iJ225bbvFS2+3wwUl76hBoRQ3kbnhD71cTtRaKHeDkwlaV2ZGI3uL1oqQ8/Shgka0tHlV1LZd5
	VlCdcBb97fOTOmgfcBJTa0LPvCQHE4/BM819XPSUspFgCE3jk6pfMkMYg8wjljm+RKDFNyOA29r
	t0XaUHMXCsslw9Xv5b7QYQ8DtUjP2C+i4pou+ZwBn9u3pGLMb4tXiKEUdAeyTI3hlOkkpIhlHmI
	5WPpgWyNnTjVxWaYcOaS2wxp/KpScWnRuRulVZrg2ZTiw83yrzYaeJVlffyJi4wTPjL6eBsUB4S
	W9xhbOZQRry2BJZH0eC9gVNaXE2FjDJYUcMEJWI7kEXEpcqluJB9SKlc2obcmebLQdyJKsn51Ud
	zXPvWfQT5KcIYB8gkRyEX5NNDZ943CzfLwt5RMtOkBAQCjSeJHq4RI4w35jM7SCclAvD1O2ivgy
	XLZO0B+Rkc2V+30gE=
X-Received: by 2002:a05:600c:c115:b0:4bc:3a74:5cd7 with SMTP id 5b1f17b1804b1-4bd9e0bf375mr51788885e9.15.1797545182664;
        Thu, 17 Dec 2026 14:06:22 -0800 (PST)
Received: from cachyos (p200300d56f0406f8b415306f1d311801.dip0.t-ipconnect.de. [2003:d5:6f04:6f8:b415:306f:1d31:1801])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda46c0163sm6718465e9.3.2026.12.17.14.06.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 14:06:22 -0800 (PST)
From: exteraluna <exteraluna@gmail.com>
To: rafael@kernel.org
Cc: lenb@kernel.org,
	linux-acpi@vger.kernel.org,
	exteraluna <exteraluna@gmail.com>
Subject: [RFC PATCH] ACPI: sleep: Power off dGPU before S5 on HP OMEN 16-ap0xxx (8E35)
Date: Thu, 17 Dec 2026 23:06:20 +0100
Message-ID: <20261217220620.9787-1-exteraluna@gmail.com>
X-Mailer: git-send-email 2.56.1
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

On HP OMEN 16-ap0xxx laptops (board 8E35), shutting down from Linux
leaves the NVIDIA dGPU rail powered (~20W continuous drain), causing
the chassis to heat up and drain the battery while powered off.

Evaluate \_SB.PCI0.GPP0.PG00._OFF() in a
SYS_OFF_MODE_POWER_OFF_PREPARE handler after acpi_power_off_prepare()
when matched via DMI so the dGPU power rail is cut before entering S5.

Verified on HP OMEN 16-ap0xxx (board 8E35, BIOS F.13) with
nvidia-open 620.85.02: calling PG00._OFF() alone cleanly cools down the
dGPU during S5 without loading any custom SSDT/AML table.

Closes: https://bugzilla.kernel.org/show_bug.cgi?id=222445
Signed-off-by: exteraluna <exteraluna@gmail.com>
---
 drivers/acpi/sleep.c | 42 ++++++++++++++++++++++++++++++++++++++++++
 1 file changed, 42 insertions(+)

diff --git a/drivers/acpi/sleep.c b/drivers/acpi/sleep.c
index 641056e02..43d5e1f28 100644
--- a/drivers/acpi/sleep.c
+++ b/drivers/acpi/sleep.c
@@ -95,6 +95,8 @@ bool acpi_sleep_state_supported(u8 sleep_state)
 			&& acpi_gbl_FADT.sleep_status.address));
 }
 
+static bool s5_poweroff_pegp;
+
 #ifdef CONFIG_ACPI_SLEEP
 static u32 acpi_target_sleep_state = ACPI_STATE_S0;
 
@@ -173,6 +175,12 @@ static int __init init_default_s3(const struct dmi_system_id *d)
 	return 0;
 }
 
+static int __init init_s5_poweroff_pegp(const struct dmi_system_id *d)
+{
+	s5_poweroff_pegp = true;
+	return 0;
+}
+
 static const struct dmi_system_id acpisleep_dmi_table[] __initconst = {
 	{
 	.callback = init_old_suspend_ordering,
@@ -407,6 +415,19 @@ static const struct dmi_system_id acpisleep_dmi_table[] __initconst = {
 		DMI_MATCH(DMI_PRODUCT_NAME, "20GGA00L00"),
 		},
 	},
+	/*
+	 * https://bugzilla.kernel.org/show_bug.cgi?id=222445
+	 * HP OMEN 16-ap0xxx (board 8E35) leaves the NVIDIA dGPU rail powered
+	 * on S5 shutdown unless \_SB.PCI0.GPP0.PG00._OFF is evaluated.
+	 */
+	{
+	.callback = init_s5_poweroff_pegp,
+	.ident = "HP OMEN 16-ap0xxx (8E35)",
+	.matches = {
+		DMI_MATCH(DMI_SYS_VENDOR, "HP"),
+		DMI_MATCH(DMI_BOARD_NAME, "8E35"),
+		},
+	},
 	{},
 };
 
@@ -1097,6 +1118,22 @@ static int acpi_power_off_prepare(struct sys_off_data *data)
 	return NOTIFY_DONE;
 }
 
+static int acpi_s5_poweroff_pegp(struct sys_off_data *data)
+{
+	acpi_handle handle;
+	acpi_status status;
+
+	if (ACPI_FAILURE(acpi_get_handle(NULL, "\\_SB.PCI0.GPP0.PG00._OFF",
+					 &handle)))
+		return NOTIFY_DONE;
+
+	status = acpi_evaluate_object(handle, NULL, NULL, NULL);
+	if (ACPI_FAILURE(status))
+		pr_warn("Failed to power off PEGP before S5: %s\n",
+			acpi_format_exception(status));
+	return NOTIFY_DONE;
+}
+
 static int acpi_power_off(struct sys_off_data *data)
 {
 	/* acpi_sleep_prepare(ACPI_STATE_S5) should have already been called */
@@ -1127,6 +1164,11 @@ int __init acpi_sleep_init(void)
 					 SYS_OFF_PRIO_FIRMWARE,
 					 acpi_power_off_prepare, NULL);
 
+		if (s5_poweroff_pegp)
+			register_sys_off_handler(SYS_OFF_MODE_POWER_OFF_PREPARE,
+						 SYS_OFF_PRIO_DEFAULT,
+						 acpi_s5_poweroff_pegp, NULL);
+
 		register_sys_off_handler(SYS_OFF_MODE_POWER_OFF,
 					 SYS_OFF_PRIO_FIRMWARE,
 					 acpi_power_off, NULL);
-- 
2.56.1

