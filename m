Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798545567;
	b=pKukMSV9pz8dbGbH0xlAAes0T8UkyNpPF1UogmvfG4VRdBxQ2ux0ZpKdSiNxKHAwYiuh
	 x79eV9j/8tiQfBzSDb6bfhgztRKIjL8twpOOzCq4kJr0u1myT38bhUyFwtcReXaONSy2k
	 o5PxK6fP7EDVAzMnJErO1viPT4LchIcj9ohTPJJ60WInpDyncXlzDtp/qhljzFMnZTKVu
	 qKKEMWoaRdUT2QM8SdRD61icyDQywDbLrx2fEWBfmVYjqKDXIbk+TXCx0GlxwYacZ1ZRk
	 UY6+KY2Z3xL/XphEEUSNeYEIwEOsx4QXulJGjcdX86J6DXF2KlK+ubDy8OoWvJgLF7A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798545567;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=T9RNyo5Esvi30tKSGOmezMPbuVuMH3ak/JWLaKZFx/I=;
	b=Exyy5gB0uEXgLfLwyyYB/5TJ64s4H6t+WhnltqQYhxNlPzypjjs3S6WkbQFFKHur/+G+
	 vdpDtNT3eBfaSUgojoIMVgEI6fyWlG/XzpsatYTAnDkHrJDEWvxV0PXuLJdTYIsf9jU8d
	 DmjICIjGY/AaKZpOJx3T1fovWeQ7kqgLMwgmPepIxGOZUoIszv+2ZZ8yORLeUC8BGWJ9D
	 wpn+WmkHVjhcZGhfuOmzWR/Cj8MdLO+NH4UJD6HR8zMaL7/xsaNCjBJehAwJJapFoqsz9
	 CaVi+O92BMk/p4eCl/6VUU1WH+UgfBifT0ZrSp0kGNPMgGP0cDt9GOPthvQcbzzG5Xg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="EDnhic/l";
	arc=none smtp.remote-ip=209.85.221.47
Received: from mail-wr1-f47.google.com (mail-wr1-f47.google.com [209.85.221.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 58BC7606A689
	for <linux-acpi@vger.kernel.org>; Tue, 29 Dec 2026 11:59:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 58BC7606A689
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EDnhic/l
Received: by mail-wr1-f47.google.com with SMTP id ffacd0b85a97d-4f16b07fb09so1193212f8f.3
        for <linux-acpi@vger.kernel.org>; Tue, 29 Dec 2026 03:59:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798545566; x=1799150366; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=T9RNyo5Esvi30tKSGOmezMPbuVuMH3ak/JWLaKZFx/I=;
        b=EDnhic/lqsFvXtrKzqcBoifnQVofEteAIsBi/FeDt+3ZCJ9RgvwexARonj4S4Wx5EW
         umCzEsvNDHGw7+kyrxWUnRXGdlJ2F4sRXCpkqv8arLfgEuY83G0iKxYIZH/khHgm8xAc
         T831zV496vIdZ/Xx2Mackp/BsCP5bPozVPue4NQgsO6dVRi/ARpFeeJrTfsv6/Eh518Y
         ApjOo7WFBhIOLwFc6wj9CykJLv8rFIqIN/dSN/5/uN6UkM6qrOOSGEoMA35I+GPiOI60
         b7swP3LCApjf5fveDUChVlDebunyCi60DPhtRIRPKWl0tTOJhZu6HNr43wGhTH9ps1dZ
         5uZg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798545566; x=1799150366;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=T9RNyo5Esvi30tKSGOmezMPbuVuMH3ak/JWLaKZFx/I=;
        b=XPoHh+poge49dsiDLoTYHeu29Nvgq7uNXQOLpDLXLSAOZ0RZIjp3lUDbyUI1vpq80b
         bZWZ1GrRsMOsjQlN3UW/pHqfY4Ao8334Dl1NixoGBy4I8XCvSpj2DwN4Djz6PbMcRnZW
         TJX7Ib5gar9cfY/DZx4b9kelwuAWh50OQSlXhfBO1VgoTiWN+icSb4NrObbbowX7Frgu
         cXdNYeVAy/eSHKeuFK13YAbUkDJfb7p95Ow8ThGYapyG9dB65KiYPa90UGownIFrG2tZ
         gzdxlYF9IDmeuB9zFI+TQF3zceGg1piVuHBkdWZFsNOrSOEEqGKwESHAzztULrejxAoV
         nLJQ==
X-Forwarded-Encrypted: i=1; AL+hErEj6VrZ27hTaMYAMq9ZBfVbCTMDcftoKYpu1O91q2e+p8/RZ4jV4K7o1H04ZALjZGfFeXXPnRnBhQWK@vger.kernel.org
X-Gm-Message-State: AB4q+uE8TWpK+s//fVJVjPggIzKEoxDAulueEnr+8ib1q6HT8qlahXYE
	B9LLUg56u99lvr5us0eQGC8X7VaFOIIcBSBPdQSQmVnelLU/myU5OAiC
X-Gm-Gg: AZFdTZeTcZp9c2uCkj7TCns3ESg/ouHiWOJ80mxqlc4hwypvh4JkXVNlmPhmJrKPTFc
	xaJifd5SaX50ht0f8HZc8rad2QLgHV0NzDA2U3Z5ydRf2nMdaxhvH+JuH7cpwHZL3TjXywIFRZ7
	Ss69B8Fqyb6TsAxj/pj/Pi5LR2FrLsaUjWMYFm54tIFRVSeJ9/5Un1Q8NbOirhGLAt1+qVpWJED
	ETXR/y/JxqW9qtVRZ0KiERtcxXXVj5tk2VCVv9gWWpcIPzMKj0e7vqHKguJhYxqDNjK+NuQh6ZQ
	XGmIl3y/bc6Ga/Zmz35Si06j5vJap5UyTNiEyjsukF/EtHNn2Ueouy7YJzSv0NqZdUXgIDllCdb
	QpK8kVd4HehLRP0TO4fUIQG/YvL/m2gLHA3yAXxct6HQT5MBI0A2P/f0KEFyhAiE2ID4f+hrH5j
	0bq9ACDxlHSRK3VxXK6Lhcdos0JScSDq4Eb0q61s93C/Rsr44zdTxazVff1oUIgZyZcmUQ/eKcb
	/C1mGWANPmjUwLyTlQzzIXZ9dAwW3ETnIz29iwJeg0Zpf0Y85G7uh0HkN1TNC4Eu6NrqNwNi4Q/
	8N4IDDrewSXulj10Ildxc572tddOfO+oF3tKSEkV28kSVotGCjxz80VmN3LuQpGdalkIYBdetEi
	NBsb/CTNRA+yBh5B/zyMs4yjmUWs/V9M2SYc=
X-Received: by 2002:a05:6000:186f:b0:4f1:5b9e:9270 with SMTP id ffacd0b85a97d-4f15b9e9a49mr20496247f8f.13.1798545565662;
        Tue, 29 Dec 2026 03:59:25 -0800 (PST)
Received: from 1Z10 ([2a02:b123:8010:c32a:b9be:3c1b:5ce4:5220])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef02241455sm63870006f8f.23.2026.12.29.03.59.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 03:59:25 -0800 (PST)
From: Maurizio Casciano <mauriziocasciano7@gmail.com>
To: hansg@kernel.org,
	ilpo.jarvinen@linux.intel.com
Cc: platform-driver-x86@vger.kernel.org,
	i@rong.moe,
	dmitry.torokhov@gmail.com,
	jekhor@gmail.com,
	rafael@kernel.org,
	lenb@kernel.org,
	linux-acpi@vger.kernel.org
Subject: [PATCH v8 2/2] platform/x86: x86-android-tablets: Add Yoga Book haptics
Date: Tue, 29 Dec 2026 12:58:16 +0100
Message-ID: <20261229115813.791807-6-mauriziocasciano7@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261229115813.791807-4-mauriziocasciano7@gmail.com>
References: <20261229115813.791807-4-mauriziocasciano7@gmail.com>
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

Describe the two DRV2604L controllers under the Halo keyboard as
I2C clients with their enable GPIOs, LRA calibration mode and rated
voltage. This supplies the missing properties before drv260x probes.

Match the X91F and X91L product names exactly as in the ACPI quirk.
A substring match can also select a machine where ACPI still owns
the addresses, making client registration fail and rolling back
the fuel gauge.

Yauhen Kharuzhy previously described the actuator wiring and client
names for the Yoga Book. Use the 1800 mV setting tested on the X91L
and leave the overdrive clamp at the driver default.

Suggested-by: Dmitry Torokhov <dmitry.torokhov@gmail.com>
Link: https://lore.kernel.org/r/20260611-x86-tablets-yogabook-v3-1-de407672e4df@gmail.com/
Link: https://lore.kernel.org/r/b92b6bf7-a4ad-4c72-82ba-d96a84f2b38a@kernel.org/
Signed-off-by: Maurizio Casciano <mauriziocasciano7@gmail.com>
---
This change belongs to the two-patch X91 actuator series.

I asked OpenAI Codex to simplify the board changes following review,
verify firmware assumptions and test in KVM and on an X91L. It
helped write the code, tests and descriptions and analyze traces.

 .../platform/x86/x86-android-tablets/dmi.c    | 12 ++++--
 .../platform/x86/x86-android-tablets/lenovo.c | 43 +++++++++++++++++++
 2 files changed, 52 insertions(+), 3 deletions(-)

diff --git a/drivers/platform/x86/x86-android-tablets/dmi.c b/drivers/platform/x86/x86-android-tablets/dmi.c
index 2ab53030e5a40..d4c241937f34c 100644
--- a/drivers/platform/x86/x86-android-tablets/dmi.c
+++ b/drivers/platform/x86/x86-android-tablets/dmi.c
@@ -106,10 +106,16 @@ const struct dmi_system_id x86_android_tablet_ids[] __initconst = {
 		.driver_data = (void *)&lenovo_yogabook_x90_info,
 	},
 	{
-		/* Lenovo Yoga Book X91F / X91L */
+		/* Lenovo Yoga Book X91F */
 		.matches = {
-			/* Inexact match to match F + L versions */
-			DMI_MATCH(DMI_PRODUCT_NAME, "Lenovo YB1-X91"),
+			DMI_EXACT_MATCH(DMI_PRODUCT_NAME, "Lenovo YB1-X91F"),
+		},
+		.driver_data = (void *)&lenovo_yogabook_x91_info,
+	},
+	{
+		/* Lenovo Yoga Book X91L */
+		.matches = {
+			DMI_EXACT_MATCH(DMI_PRODUCT_NAME, "Lenovo YB1-X91L"),
 		},
 		.driver_data = (void *)&lenovo_yogabook_x91_info,
 	},
diff --git a/drivers/platform/x86/x86-android-tablets/lenovo.c b/drivers/platform/x86/x86-android-tablets/lenovo.c
index e45188094f030..ec33c4cc4e6b1 100644
--- a/drivers/platform/x86/x86-android-tablets/lenovo.c
+++ b/drivers/platform/x86/x86-android-tablets/lenovo.c
@@ -26,6 +26,8 @@
 #include <linux/rmi.h>
 #include <linux/spi/spi.h>
 
+#include <dt-bindings/input/ti-drv260x.h>
+
 #include "shared-psy-info.h"
 #include "x86-android-tablets.h"
 
@@ -107,6 +109,30 @@ static const struct software_node lenovo_yb1_x90_hideep_ts_node = {
 	.properties = lenovo_yb1_x90_hideep_ts_props,
 };
 
+static const struct property_entry lenovo_yb1_right_vibrator_props[] = {
+	PROPERTY_ENTRY_U32("mode", DRV260X_LRA_MODE),
+	PROPERTY_ENTRY_U32("library-sel", DRV260X_LIB_EMPTY),
+	PROPERTY_ENTRY_U32("vib-rated-mv", 1800),
+	PROPERTY_ENTRY_GPIO("enable-gpios", &cherryview_gpiochip_nodes[0], 79, GPIO_ACTIVE_HIGH),
+	{ }
+};
+
+static const struct software_node lenovo_yb1_right_vibrator_node = {
+	.properties = lenovo_yb1_right_vibrator_props,
+};
+
+static const struct property_entry lenovo_yb1_left_vibrator_props[] = {
+	PROPERTY_ENTRY_U32("mode", DRV260X_LRA_MODE),
+	PROPERTY_ENTRY_U32("library-sel", DRV260X_LIB_EMPTY),
+	PROPERTY_ENTRY_U32("vib-rated-mv", 1800),
+	PROPERTY_ENTRY_GPIO("enable-gpios", &cherryview_gpiochip_nodes[1], 47, GPIO_ACTIVE_HIGH),
+	{ }
+};
+
+static const struct software_node lenovo_yb1_left_vibrator_node = {
+	.properties = lenovo_yb1_left_vibrator_props,
+};
+
 static const struct x86_i2c_client_info lenovo_yb1_x90_i2c_clients[] __initconst = {
 	{
 		/* BQ27542 fuel-gauge */
@@ -273,12 +299,29 @@ static const struct x86_i2c_client_info lenovo_yogabook_x91_i2c_clients[] __init
 			.swnode = &fg_bq25890_supply_node,
 		},
 		.adapter_path = "\\_SB_.PCI0.I2C1",
+	}, {
+		.board_info = {
+			.type = "drv2604l",
+			.addr = 0x5a,
+			.dev_name = "drv2604l.0",
+			.swnode = &lenovo_yb1_right_vibrator_node,
+		},
+		.adapter_path = "\\_SB_.PCI0.I2C1",
+	}, {
+		.board_info = {
+			.type = "drv2604l",
+			.addr = 0x5a,
+			.dev_name = "drv2604l.1",
+			.swnode = &lenovo_yb1_left_vibrator_node,
+		},
+		.adapter_path = "\\_SB_.PCI0.I2C4",
 	},
 };
 
 const struct x86_dev_info lenovo_yogabook_x91_info __initconst = {
 	.i2c_client_info = lenovo_yogabook_x91_i2c_clients,
 	.i2c_client_count = ARRAY_SIZE(lenovo_yogabook_x91_i2c_clients),
+	.gpiochip_type = X86_GPIOCHIP_CHERRYVIEW,
 };
 
 /* Lenovo Yoga Tablet 2 1050F/L's Android factory image has everything hardcoded */
