Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798840297;
	b=xAdjFq/QpVR06kawvcrrye+kXfLV+9baLNWgGRe3b0w1b6txhXt14a5XfrHVXJ9QF+iK
	 ZZeXoN496RXmXWTF/5JQ/GppyEDA84fFRj8T6wyzfD3episTA9nzkr0/fElJkV/X2i1g/
	 Nbc9swHRd22EsCGKXgTp168e6h+Cie8jYQsLZSk1Z8loEWuX4XqKQZtZtheCuGDEpDpDi
	 lxgZOZSIpuuMOYhS0/SjRtezTRJqKWlNWAztTi+nAJQwJbU88yTqcpavEFUO9AFHBRokG
	 wEJF41ev2Y9K0YtjjNNhcKrU6EqsZa0S00FmTzET5Gv5zifmbQn0gN6Myt1060QMYQg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798840297;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=1bTuTE6v6t8eKl3Ch5uncYMDlKU1ExkyjMJZ46RRO08=;
	b=uUzNr9jG/Rt6T4ckDQr7qMDCDH+4aiQjRxzO61KMsDIcWq4i4jWmgpAxNzla+tIqOUOK
	 2UF5uv4qzng7MVh7GmC4enXLHYxDMNnNPB34oZI9VAh+aIMvV2nzzi9mRzpkKf5j7ZofP
	 E72sGlI9n4bew1I3RDYMxeAQ46bzqCkIZqCnDhKHGS9I7aBHeplMnloaj2p64xfd+gpFu
	 1j8gbHBaePssJDe1VRURVMzi5uIXRz2CtaIDyh16XEGx5edn/lIdfhM4v0Gp7GMq3Q0BK
	 fLVDpODCQNKSfybTymf0ydcOzE3nOI1TVMYsHOXfoIavs1NH/iuhfpwuwNhiL1F7aBA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aonVDPWu;
	arc=none smtp.remote-ip=209.85.128.47
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 58D47606A684
	for <linux-acpi@vger.kernel.org>; Fri,  1 Jan 2027 21:51:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 58D47606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aonVDPWu
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4bf4c2d96e1so10428265e9.3
        for <linux-acpi@vger.kernel.org>; Fri, 01 Jan 2027 13:51:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798840295; x=1799445095; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1bTuTE6v6t8eKl3Ch5uncYMDlKU1ExkyjMJZ46RRO08=;
        b=aonVDPWu7E2xf97xOi+nWPO1PA9CuuSnwNk39aEgE5ZT8VPj7HhGVGGuk+gYECvU1C
         svb1KsBXPWkNBXVyueNFbU2PbFaNBHDjUiYU/dxVOtwdL+nV5sxgLM9wpZ+33FrKBboZ
         E86ialbqAoqS79ZaNbNyLcPEoeypM09Ty48uHz12h/kwgrfefQ+Haiufm+ypZGyRP0T1
         hK1eEa7+sdWGtAxfVO+Ex9iBsfFYXplXsgBR+gSgYYrTguVs0ZIKT5aSHRWiAAzkFzlF
         jI4NkWovDa9tnsD0dSlt2QO5QKne9hXt4aFa71nsPubG24suK93ICXKbKRxRSFJxsS0s
         Sefw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798840295; x=1799445095;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=1bTuTE6v6t8eKl3Ch5uncYMDlKU1ExkyjMJZ46RRO08=;
        b=GGY5wBIr31NcCSbMof3zL4N1bFXu7fioLD4ja5LnsDLwDl21hZ0Yx69e3yNqDflgAk
         WWzW+hsqFCv3cPvOOX8Lhk1gV/TH7lxtHbg09UWK1jyGWh/U8J6CMReAH8FrYyX1eOm9
         PWua7c6UQAzo3DHCicD7FaZUmJEGeDIU55ppQawBqhM8/q/iWVOzyYutHiFTXgkSVolL
         VnrJJImEvkc7P2IIP8PpnO39xscglTsBL5MHtm09nNyFnRbwtsICCy1asV7EmqchzlYG
         c/1djWxam/Wjpy4UEJmDXoopazcItz75+XYW1YlV25vgdw4bKFtNEKttot+CeEtXujRq
         dMuQ==
X-Gm-Message-State: AB4q+uHW3dGMggoJHMDtD4ZeIWUxud/Ii3Ro/lY1yUU/UqqQTRN4oTrP
	W5q5xw7aNQ7n8bn/ShAUA2ni8QYMZOVkRod+5fcCMeZimuvYwx6aRh1S
X-Gm-Gg: AZFdTZcugZ4TKGOVzDQs7bpqM4JkdIA9BX/uBMKT4wXWrcJ/LD+ETXOt0BvyQEoIxx9
	u34z4iMAzxHbGfe9pJpOaTWdtjorimmQM8zuip7ggX+zkKou0sm1mHGmnsE1ONf7oYTCUY8ZWd8
	S1pFg3aZsip2MiYNQQXRbxrIhOtcd1rAssIeRGZkmcqe6IOZT30UFvvuIJTnuqoVgyt2upjiwV5
	o7stblnFX1lUOGS680kxD3k513I5klXFi6/eo7DwUfPwmVjZIYW3BoUpuy8mfrENfsd1tkZKVrC
	QuZGslXnBuJTJifOZsRYVQbDQd3Th0keDj6Z2aVql6pUwnZM+KwdCPe7vujzyKF7ouRdwXSggmy
	gd6u8nTTv1Gn8zf+mjUYLjZUmPwdqEFQwZ80XdqDBlgGphaq7RM8i/7qpFcsXKT9+vOvia4uhrc
	scK8b7194m+/O56Ex4f+MYs2BEeLuqfmZelYm87fOFhDN0FYUVwvxKkMBAQm+CvNDnEPp/hKPp/
	XagPaTV9HdGBMHT3sA253zeUP/XnArft/LRp8jLvZeMbR+P+HCSpMGEbljNiuTa+Bzyof6oAYna
	JXsdeV/778OhrMXIZbZXstzh8Tc8CxekE7uOOfFdMM6jHMFYZ/3LcVvpjUq3RaiymZ5XGYU9z8Q
	T1ERkZ946OMMNFrwVCdlBGWN+xDYNJkJKQ2M=
X-Received: by 2002:a05:600c:a06:b0:4bc:8888:bf00 with SMTP id 5b1f17b1804b1-4bdcf8b5dc6mr490187845e9.24.1798840294651;
        Fri, 01 Jan 2027 13:51:34 -0800 (PST)
Received: from 1Z10 ([2a02:b123:8013:8f63:31aa:646a:d6be:36ad])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb102b098sm872161115e9.7.2027.01.01.13.51.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 13:51:33 -0800 (PST)
From: Maurizio Casciano <mauriziocasciano7@gmail.com>
To: hansg@kernel.org,
	ilpo.jarvinen@linux.intel.com,
	rafael@kernel.org
Cc: linux-acpi@vger.kernel.org,
	platform-driver-x86@vger.kernel.org,
	lenb@kernel.org,
	i@rong.moe,
	dmitry.torokhov@gmail.com,
	jekhor@gmail.com,
	andriy.shevchenko@linux.intel.com,
	bartosz.golaszewski@oss.qualcomm.com,
	dakr@kernel.org
Subject: [PATCH v10 3/3] platform/x86: x86-android-tablets: Add Yoga Book haptics
Date: Fri,  1 Jan 2027 22:51:24 +0100
Message-ID: <20270101215120.1106701-8-mauriziocasciano7@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20270101215120.1106701-5-mauriziocasciano7@gmail.com>
References: <20270101215120.1106701-5-mauriziocasciano7@gmail.com>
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

The Windows Yoga Book firmware omits the actuator properties needed
by drv260x. Add both DRV2604L clients to the X91 board data and use
the Cherryview GPIO nodes for their enable lines.

Use the wiring and client names described by Yauhen Kharuzhy [1].
Select LRA calibration with a rated voltage of 1800 mV as tested
on the X91L and keep the default overdrive clamp.

Suggested-by: Dmitry Torokhov <dmitry.torokhov@gmail.com>
Link: https://lore.kernel.org/r/20260611-x86-tablets-yogabook-v3-1-de407672e4df@gmail.com/ [1]
Signed-off-by: Maurizio Casciano <mauriziocasciano7@gmail.com>
---
OpenAI Codex assisted with the code, validation and description.

 .../platform/x86/x86-android-tablets/lenovo.c | 45 ++++++++++++++++++-
 1 file changed, 44 insertions(+), 1 deletion(-)

diff --git a/drivers/platform/x86/x86-android-tablets/lenovo.c b/drivers/platform/x86/x86-android-tablets/lenovo.c
index e45188094f030..8e1c3b48e25bb 100644
--- a/drivers/platform/x86/x86-android-tablets/lenovo.c
+++ b/drivers/platform/x86/x86-android-tablets/lenovo.c
@@ -26,6 +26,8 @@
 #include <linux/rmi.h>
 #include <linux/spi/spi.h>
 
+#include <dt-bindings/input/ti-drv260x.h>
+
 #include "shared-psy-info.h"
 #include "x86-android-tablets.h"
 
@@ -262,7 +264,31 @@ const struct x86_dev_info lenovo_yogabook_x90_info __initconst = {
 	.init = lenovo_yb1_x90_init,
 };
 
-/* Lenovo Yoga Book X91F/L Windows tablet needs manual instantiation of the fuel-gauge client */
+/* Lenovo Yoga Book X91F/L (Windows) */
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
 static const struct x86_i2c_client_info lenovo_yogabook_x91_i2c_clients[] __initconst = {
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
