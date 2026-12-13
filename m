Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797170804;
	b=fFrVpRj0SppjKp0th28cEWvrfCXBNso/UY0y3vRq2TGM0mLbYZC9Uxn/vGsKS2jbplxN
	 A0ZkY4re5l057ZDOA9CD+JC7yQibyKi9x2sPjkSnH0oV9R0/yOmnvQbJFExZ041cvTwDm
	 2wReeUd+ogDeY1fy8slA6dH4ujI/R7E1xWUg8/9WepJrE4q5+jK0ZPW9IqLhsZaLBo+xX
	 yBpBMpKQ0jOMtprS6uSxC4A6mEzUOhFWQb3RQNceJ6ztkDnaRZJzaE30qOGl/4hkOZrkK
	 0wf9XfDQkR1AOL7WpWecTnZ9k0eLumxErbY7SKp/u2p0S7EOsNWSgfRq/zfIS1sW0jA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797170804;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=k75x/ajlE8W1JS3PRBAVzTQdJ/6cl97MxEH5RK6ZxHY=;
	b=pAjGJVni0D6qj57T+y6xZLAlLeWLSTli6z5YQriaoha0SwXZqPR8OXbK9StPxm5DZ3x+
	 9ve5hpyNh6mQOPMo/+Nbz0XkEP4aYf1JvIkSA96Cvl6NQ3JhpsT2BYgNEav1YyzKC3WJ9
	 7vEWAmq2mcX9+kJtWlL9y5DZFZodx/9ZX1DgBEzhCOcHcW/5dhN+7tAfeXKnXHZal1DMv
	 OGGrJUStKOCqy5BKhgrUtvZ3jP1BaB7tZqve2VrQoTGyowo1AYF7Z5tW+LpOaxzDseP/v
	 OSIx+rjAxxXH9pTj/c/JAuVDGjQOJdBzmoMp4jlSrM/cAd/9l2vl5NZCF1ij8xcMPFA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kyKmDkIH;
	arc=none smtp.remote-ip=209.85.208.178
Received: from mail-lj1-f178.google.com (mail-lj1-f178.google.com [209.85.208.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A512C606A31D
	for <linux-acpi@vger.kernel.org>; Sun, 13 Dec 2026 14:06:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A512C606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kyKmDkIH
Received: by mail-lj1-f178.google.com with SMTP id 38308e7fff4ca-3b0310a1be0so25685811fa.0
        for <linux-acpi@vger.kernel.org>; Sun, 13 Dec 2026 06:06:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797170802; x=1797775602; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=k75x/ajlE8W1JS3PRBAVzTQdJ/6cl97MxEH5RK6ZxHY=;
        b=kyKmDkIH6cHMzp9ZqrqLYVF2wmoviNNG8JclsRA/YxmPfBLUZZAWp5K2gdXNGh7XgR
         6hziw/WbGWKCdEIoNnVDPkUQYCfXCA2DwqkOssxOWJ/fWg0iSEHKABgRUGLhNu2y/hnj
         WkiDF61a83nvdNq7DE2Gq/cQRkR8mbb3a4qmISzXAC4haoMFZjMusoRP0kdjQMbJPv7d
         5uysS91RZeO+lCGhr2/RDIT1Un3WYeOjgnPeV0YViNc+OIIoXK54LZj2J1d84N/Xno6K
         ceJ3eJRJYEyFd+I6kxUZ+hhgSkPwTdmrpZsX65525IBcyYXoMgN85EJRVtiGaRzRNJyx
         Ae0A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797170802; x=1797775602;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=k75x/ajlE8W1JS3PRBAVzTQdJ/6cl97MxEH5RK6ZxHY=;
        b=VK78SQaa6JrpbgnGcK1U+sA6vUME1uSwK1Hryu2QIXMMvqdDKiJLJmGUt20XDJ1yer
         NE2iEwSlnHJaehk0efojqksWnxEC9qNXwlZBy3KM34srD7p8NjLYDUTSnm6+ytuPCSHw
         vDJH8HalUqP6agUB6MtH2SnogcH4mkpMwJ8MOKeROY5FK5faVCZraIJB2xU6LIlq+5jd
         6NVToObQVHTh23P/MkhbitbVyJVubgKzYmXcEPOvgQidnNFexJGjAXRUq77sld/KCYU5
         nPSt6wPe3JfxB5Wq/jBSOafGyQ6T+B/aAfw6cVI4oJtySoNIQLgmpHGBdg6kGNtA7UQE
         bjGg==
X-Forwarded-Encrypted: i=1; AL+hErHVHzmOTpXkCNKXUzOkOUZxdLPfDazBnLOCm5qiTdHm9SjtVOLQvFtW6y4dtTVwlpRSqr5rIAimCA28@vger.kernel.org
X-Gm-Message-State: AB4q+uHqpxvzfb+W2ZwZRYWTwtghi35CjrK5nnaG4n3gzXI52E3xaQzE
	ovIdlMLtTw5Zi+7pTQyy3Ihzw6UrMj9Xtes5oVSG4LRzfX5Arfy4Swj9
X-Gm-Gg: AZFdTZfMSDtV82EWL4K2c9k6eLsQNU2T5ejGMA+P1FVPjZssWWl8eGitSb7/Jzn0yG/
	M7+Z1lDOF1Me39o9k7vRjwSwTCufPAS7pDrhgZpp2/vwktmAEuJu9yrAMby5Peem7EI8KoOCRNF
	kag+0S375Mc55nVBjRU1Orsgojadr0ygh+RdnB1tKIU0Fux0DvTOqxpAI8z5IgJKnZ9NGeWJ1IV
	xh2bHTQeC5byD0B/xtiaMyE691zY+GcrfqFR9uDjnuZ5awHxbniok2+xywOdD+Efk36C/HlODLx
	oNqxvCc1s8DjycpQuZI6O3tEokrP2P1ig05zrn3H5Hc6NtALBQDlvBW3s7t8IhzbF8s55iX1Kzm
	3+A0L9uNvH1rOaiafBx9xpOV8GHP102/+0UBCN9HbDCbgcaOozNRl55/LfiTVGmlI4jk+MPC0j/
	Fl4MaVklCaWCT1Vz7RfRntujXE94EM/30VhiuGP3cp4bnT5YVYn36DdvL8UACS2k7pUk69aUrhb
	SLdrW9H82JZp+WUdRMMk7Gyxl00HiUoV09BBUmcuJeA3NN3Xep4GTFTXOpHq7U/FJrUgVj9gO4g
	mCMNRa5281DMc9xilm6zswBjPrAE4jil9Dy+taDrzyDyjqkp
X-Received: by 2002:a05:651c:1b97:b0:3ae:25c8:dc6e with SMTP id 38308e7fff4ca-3b459c8258dmr8603051fa.10.1797170801522;
        Sun, 13 Dec 2026 06:06:41 -0800 (PST)
Received: from omarchy ([85.143.146.216])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3b5bfb6bdb5sm3765081fa.35.2026.12.13.06.06.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 06:06:41 -0800 (PST)
From: Fedor Rodichev <fedorrodicev@gmail.com>
To: "Rafael J . Wysocki" <rafael@kernel.org>,
	Len Brown <lenb@kernel.org>
Cc: Saranya Gopal <saranya.gopal@intel.com>,
	linux-acpi@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Fedor Rodichev <fedorrodicev@gmail.com>
Subject: [PATCH] ACPI: x86: s2idle: Arm GPE 0x02 for wake on ASUS TUF Gaming F17 FX707VV
Date: Sun, 13 Dec 2026 17:06:33 +0300
Message-ID: <20261213140633.7889-1-fedorrodicev@gmail.com>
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

On the ASUS TUF Gaming F17 FX707VV (BIOS FX707VV.332, FADT declares
LOW_POWER_S0_IDLE and control-method PWR_BUTTON), both PNP0C09 EC
devices (H_EC and EC0) return _STA() == 0, so Linux has no active ACPI
EC instance (first_ec == NULL).

Instead, the firmware routes all Embedded Controller events through a
single shared level-triggered GPE, \_GPE._L02 -> \_SB.PC00.LPCB.ECLV()
-> LEVN() -> LGPA(), including power button (Notify(PWRB, 0x80)), lid
switch (EC0._Q80() -> Notify(LID0, 0x80)), keyboard wake, battery
(BAT0), thermal (SEN3), and UCSI (UBTC).  Neither LID0 nor PWRB nor any
other device lists GPE 0x02 in _PRW, and no ACPI 6.6 _I02 indicator
exists in the DSDT or any SSDT.

As a result, acpi_s2idle_prepare() disables GPE 0x02 on s2idle entry
and the laptop cannot wake from suspend-to-idle via the power button,
lid, or keyboard, requiring a hard power-off.

Factor out acpi_s2idle_arm_ixx_gpe() from acpi_setup_ixx_gpes() and,
when firmware does not provide any _Ixx wake indicator, fall back to a
DMI quirk table to arm GPE 0x02 on the FX707VV using the same _Ixx GPE
mechanism introduced by commits 46767b17fda3 ("ACPI: PM: s2idle: Add
_Ixx GPE wake indicator support") and 4fad962a6080 ("ACPI: s2idle:
Handle shared _Ixx GPEs without an EC").  This keeps GPE 0x02 armed for
wake during s2idle while letting acpi_x86_s2idle_check_ixx_gpes()
dispatch _L02 without causing spurious wakeups on background EC events.

Tested on an ASUS TUF Gaming F17 FX707VV (BIOS FX707VV.332) without any
ACPI SSDT override: GPE 0x02 is armed via the DMI quirk at boot, and
waking from s2idle via both the power button and the internal keyboard
now works cleanly via "ACPI _Ixx GPE 0x02 dispatched" followed by
"ACPI: PM: Wakeup after ACPI Notify sync".

The issue was diagnosed and this patch was drafted with the help of an
AI coding assistant (Gemini); I reviewed and tested the result on
hardware.

Signed-off-by: Fedor Rodichev <fedorrodicev@gmail.com>
---
 drivers/acpi/x86/s2idle.c | 69 ++++++++++++++++++++++++++++++---------
 1 file changed, 53 insertions(+), 16 deletions(-)

diff --git a/drivers/acpi/x86/s2idle.c b/drivers/acpi/x86/s2idle.c
index b79bf0fa9..45ccf48f5 100644
--- a/drivers/acpi/x86/s2idle.c
+++ b/drivers/acpi/x86/s2idle.c
@@ -25,14 +25,49 @@
 #ifdef CONFIG_SUSPEND
 
 /*
- * First GPE armed for wake via an _Ixx method, U32_MAX if none.  On
- * platforms without an ACPI-enumerated EC, this GPE plays the role of
+ * First GPE armed for wake via an _Ixx method (or DMI quirk), U32_MAX if none.
+ * On platforms without an ACPI-enumerated EC, this GPE plays the role of
  * the EC GPE in acpi_ec_dispatch_gpe().
  */
 static u32 acpi_s2idle_ixx_gpe = U32_MAX;
 
-static void acpi_setup_ixx_gpes(void)
+static const struct dmi_system_id s2idle_gpe_dmi_table[] __initconst = {
+	{
+		/*
+		 * ASUS TUF Gaming F17 FX707VV: EC events (power button, lid,
+		 * battery, UCSI) are delivered via \_GPE._L02 without an
+		 * active PNP0C09 EC, _PRW on LID0/PWRB, or an _I02 indicator.
+		 */
+		.ident = "ASUS TUF Gaming F17 FX707VV",
+		.matches = {
+			DMI_EXACT_MATCH(DMI_SYS_VENDOR, "ASUSTeK COMPUTER INC."),
+			DMI_EXACT_MATCH(DMI_BOARD_NAME, "FX707VV"),
+		},
+		.driver_data = (void *)0x02UL,
+	},
+	{}
+};
+
+static bool __init acpi_s2idle_arm_ixx_gpe(unsigned int gpe)
 {
+	/*
+	 * Enable the GPE if it has a handler method because marking it
+	 * as wake-capable causes acpi_update_all_gpes() to skip it.
+	 */
+	if (ACPI_FAILURE(acpi_enable_gpe_cond(NULL, gpe, ACPI_GPE_DISPATCH_METHOD)))
+		return false;
+
+	acpi_mark_gpe_for_wake(NULL, gpe);
+	acpi_set_gpe_wake_mask(NULL, gpe, ACPI_GPE_ENABLE);
+	if (acpi_s2idle_ixx_gpe == U32_MAX)
+		acpi_s2idle_ixx_gpe = gpe;
+
+	return true;
+}
+
+static void __init acpi_setup_ixx_gpes(void)
+{
+	const struct dmi_system_id *dmi_id;
 	acpi_handle gpe_root;
 	unsigned int i;
 	char gpe_nr_str[5];
@@ -45,20 +80,22 @@ static void acpi_setup_ixx_gpes(void)
 		if (!acpi_has_method(gpe_root, gpe_nr_str))
 			continue;
 
-		/*
-		 * Enable the GPE if it has a handler method because marking it
-		 * as wake-capable causes acpi_update_all_gpes() to skip it.
-		 */
-		if (ACPI_FAILURE(acpi_enable_gpe_cond(NULL, i, ACPI_GPE_DISPATCH_METHOD)))
-			continue;
-
-		acpi_mark_gpe_for_wake(NULL, i);
-		acpi_set_gpe_wake_mask(NULL, i, ACPI_GPE_ENABLE);
-		if (acpi_s2idle_ixx_gpe == U32_MAX)
-			acpi_s2idle_ixx_gpe = i;
-
-		pm_pr_dbg("ACPI: GPE0x%02x armed for wake via %s\n", i, gpe_nr_str);
+		if (acpi_s2idle_arm_ixx_gpe(i))
+			pm_pr_dbg("ACPI: GPE0x%02x armed for wake via %s\n",
+				  i, gpe_nr_str);
 	}
+
+	if (acpi_s2idle_ixx_gpe != U32_MAX)
+		return;
+
+	dmi_id = dmi_first_match(s2idle_gpe_dmi_table);
+	if (!dmi_id)
+		return;
+
+	i = (unsigned long)dmi_id->driver_data;
+	if (acpi_s2idle_arm_ixx_gpe(i))
+		pr_info("ACPI: GPE0x%02x armed for s2idle wake via DMI quirk (%s)\n",
+			i, dmi_id->ident);
 }
 
 /*
-- 
2.56.1

