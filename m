Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798840293;
	b=fIgJcFFs96/za4JtK+Bgzb+Uv2A9KZy3OX9+b6xQxwWPi9HAnosPYHf2FnsrdZl5mqgg
	 DIlK1+TlWQFeHG2DXA5qMi3u9U81io8FXsM3AOgJt7eICl4Am+AJ96rAu2VAR8A/Olw1Q
	 Ze9Q3/TlDlrSDrFdHIhVjIAIiyMkwiu8OueLCZLjQ3H9MzyO5cLCARHS8fw6gcctI21B/
	 4FsdFPRXV6PDYFoa6WgB+ASYp4pAo/UWVaopp4QQigoy5oKwTxSRBB2hdueiCRfNoLIWI
	 uk3qxpV/wy2p3h/PP4e5XtXMF1I23lusJAOdYKL7BcBjjyVEjxTpqcSB38D3GKlp7HQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798840293;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=phOTPP62JmfFwVRFsE7hMMJ7sbplC1zJkV3RmilfzII=;
	b=iCtpf3doRH84I2wYe/Eusnbu5+OLScanLpm2Jx6CwcES9765FAhZZd5uSubNr9lZ2/m0
	 UuHABYw7R/8YfLZj4PrCRSQQJTI3EE1aqr7MwIxUteauPnY6/woyc9NM+cFyZXdlBv5+p
	 WXFw+fXAV7uEH80wwZyJXttC4D6ZjOqJ/eGINQ+EdVyoaumU5fEVgXwLO6UIJXxPkqiNo
	 1InCB2JkPaEiNehpkWbAu5ljK8oYnJa+2wqZBTKVI4FzgdjItVi5KfgfzRsF2TmyanMt8
	 WjP14hY13WxP3Au0+8zmEk7awYoff3Zr1p53O0RGEjmCHCjmqcawl5s/6ee1Zi3PXgA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=d7P+cEdX;
	arc=none smtp.remote-ip=209.85.221.53
Received: from mail-wr1-f53.google.com (mail-wr1-f53.google.com [209.85.221.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 28830606A683
	for <linux-acpi@vger.kernel.org>; Fri,  1 Jan 2027 21:51:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 28830606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=d7P+cEdX
Received: by mail-wr1-f53.google.com with SMTP id ffacd0b85a97d-4f13c94e364so4028872f8f.0
        for <linux-acpi@vger.kernel.org>; Fri, 01 Jan 2027 13:51:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798840291; x=1799445091; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=phOTPP62JmfFwVRFsE7hMMJ7sbplC1zJkV3RmilfzII=;
        b=d7P+cEdXz9CyHKVxCfQfSxv5t9Z+nGkTx7uHwI6P4bRRNN/KegY5KEHO2OaenO+bAO
         LCcZM7JURsNntOP3lHoBOPVdC7uMQjUUyxsLZIwEN4QGlkHbJVvJg8lSc4ZP2b3ZU3D/
         h/1m8zhzh1THty+/Tak8+eSdImGU1qoefnC+7zY1LFokGHAVuFHZTE4U+AhYUV5uba3t
         P3rlGIZaPtNmrnqMxYrFjdLUcIXLbeoWAQ9BO6U+QVPQNUsfQp9T9ps0wMIa+22ubfn2
         rmXICgN/5PNtsKMiSF+YHU8zYZR7ozfvBQ2vcZjdDx2q2dxJZ202ieTNr5NSzy3KcXs5
         q+YQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798840291; x=1799445091;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=phOTPP62JmfFwVRFsE7hMMJ7sbplC1zJkV3RmilfzII=;
        b=jwOzphjYkP4VWVtr/YFanBMvEt/iPUMuFVhoVac/aVUYnwhQgC/2sEOM2gvpNBp5Cm
         dX+wD1ghUUr/Qpz9d9Nk30ZE8O0GTOkxZeaO2c1/sHQQ8BIshtc05D1Cpz7Jjxy/28dP
         oUBeUuWbDfG+NDKSIKijgPwuCjhyvhQ8s0cbDyZ923U6DGPA5U9KKn/lxihiCc4eXao0
         35skCs/2QBvko+IGDAVlhEAhYZ0BrbNBVkuVSn/wCSHskKNKrsA4XHcZmLBdumxqvV8Y
         ZhjwnrcUbY/amZgb0UlftONpRxXRtcjxhlP/01nznfoHU/ejf3aP0DgegrjCQMdgGheM
         u8rg==
X-Gm-Message-State: AB4q+uEn0a84xQws4gclof48Z7Nj+t2Fjt/AgquJkWMhIu4ZHs2rDs7k
	pqVfofRKzjNerHlmlVx/xxV9yuGUsQJ8kkaJTwbJ/3LQurEMYhl0/SQ5
X-Gm-Gg: AZFdTZd7ePw1Ksn1T6HztkyrfUjXa7dhzeEiyJ6qypVQSwoZBR/x4fPCHmaQBb9tHFO
	udxENqOkxxA4Gv6PRuJA7RnhrrSSOy1VpPNqmzfoZdp+2TJAQ7dxsRsy+jtvv5T0SXS50uUcaNq
	m14gxvDAyIPITRmDPg2c+iEaUpLbQAL4I2DUrVBDTQI1SJyXvkLV/9Unmvln+4t4Y1agMge5F9c
	Ehdm5yJq80Y/WleshWtEWZfVC+dKxq00J8/3TwSMz04zMfxaJMeiDLWUGcndld2/pjmQsAw7A+q
	nlIoUYP0JJ20P/DP90OOXEwI9G1ubUVfcy+//7N0gSEj/9OJSnkO5VKHv9YTr2UVJTJgv7o8jg1
	6F3qbW18RzNEHQyuESyf52ZfC1HQj9O8qstr0ihilzEarRivi/FjujoFmgQhqaJfi/HlhYgafAx
	kJKoHDqPhcI2Ov42WvcWwTh8Ls4aH7f91U3fFlLRy0ar33eJ/HSdbGQHAa3Sb7nw3yJH6R9U76n
	OmxhDi0Hg0Gdkgd3D35O326lSTUk8FW3PvrAG4WN2GqNEtr4oXyg+2Ns/ohDNrh85cUZqavKfXy
	Az3xL54rBEdq1AMIiTuHxsIrozCIrOelzQu6B3/O5SqsW1aVa1wa5pqzYJAKYSVpdjoCiRVoDBy
	HEmCS46QkEaDpFK+uJLHEoL+/xgVfgna8XAw=
X-Received: by 2002:a05:600d:82c4:b0:4bd:b66a:f585 with SMTP id 5b1f17b1804b1-4bdcf8cc7famr550236375e9.18.1798840291543;
        Fri, 01 Jan 2027 13:51:31 -0800 (PST)
Received: from 1Z10 ([2a02:b123:8013:8f63:31aa:646a:d6be:36ad])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb102b098sm872161115e9.7.2027.01.01.13.51.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 13:51:31 -0800 (PST)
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
Subject: [PATCH v10 2/3] ACPI: x86: Skip DRV2604 I2C client enumeration on Lenovo Yogabook YB1-X91
Date: Fri,  1 Jan 2027 22:51:23 +0100
Message-ID: <20270101215120.1106701-7-mauriziocasciano7@gmail.com>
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

From: Hans de Goede <johannes.goede@oss.qualcomm.com>

The drv260x driver for the TI DRV2604L haptics chip needs some
platform-data which is not provided by the ACPI tables.

Add a new ACPI_QUIRK_SKIP_SOME_I2C_CLIENTS quirk flag for devices where
skipping the enumeration of all I2C clients is undesirable and add
a new i2c_acpi_known_bad_ids[] acpi-device-id array with ACPI device-ids
for I2C clients where the platform code needs to add extra platform data.

And finally use this to add a new quirk for the Lenovo Yogabook YB1-X91
skipping instantiation of the DRV2604 I2C clients. These clients will
instead be instantiated by the x86-android-tablets code, with
the necessary platform data added. The x86-android-tablets code already
instantiates the missing fuel-gauge on these tablets.

Signed-off-by: Hans de Goede <johannes.goede@oss.qualcomm.com>
Signed-off-by: Maurizio Casciano <mauriziocasciano7@gmail.com>
---
OpenAI Codex assisted with adapting the initializer and testing.

 drivers/acpi/x86/utils.c | 26 +++++++++++++++++++++++++-
 1 file changed, 25 insertions(+), 1 deletion(-)

diff --git a/drivers/acpi/x86/utils.c b/drivers/acpi/x86/utils.c
index b6ef5dfb662a6..5b1e8b274d8a6 100644
--- a/drivers/acpi/x86/utils.c
+++ b/drivers/acpi/x86/utils.c
@@ -282,6 +282,7 @@ bool force_storage_d3(void)
 #define ACPI_QUIRK_SKIP_ACPI_AC_AND_BATTERY			BIT(4)
 #define ACPI_QUIRK_USE_ACPI_AC_AND_BATTERY			BIT(5)
 #define ACPI_QUIRK_SKIP_GPIO_EVENT_HANDLERS			BIT(6)
+#define ACPI_QUIRK_SKIP_SOME_I2C_CLIENTS			BIT(7)
 
 static const struct dmi_system_id acpi_quirk_skip_dmi_ids[] = {
 	/*
@@ -355,7 +356,7 @@ static const struct dmi_system_id acpi_quirk_skip_dmi_ids[] = {
 					ACPI_QUIRK_SKIP_GPIO_EVENT_HANDLERS),
 	},
 	{
-		/* Lenovo Yoga Book X90F/L */
+		/* Lenovo Yoga Book X90F/L (Android BIOS / ACPI tables) */
 		.matches = {
 			DMI_EXACT_MATCH(DMI_SYS_VENDOR, "Intel Corporation"),
 			DMI_EXACT_MATCH(DMI_PRODUCT_NAME, "CHERRYVIEW D1 PLATFORM"),
@@ -366,6 +367,15 @@ static const struct dmi_system_id acpi_quirk_skip_dmi_ids[] = {
 					ACPI_QUIRK_SKIP_ACPI_AC_AND_BATTERY |
 					ACPI_QUIRK_SKIP_GPIO_EVENT_HANDLERS),
 	},
+	{
+		/* Lenovo Yoga Book X91F/L (Windows BIOS / ACPI tables) */
+		.matches = {
+			DMI_MATCH(DMI_SYS_VENDOR, "LENOVO"),
+			/* Exclude the ending F/L to match both variants */
+			DMI_MATCH(DMI_PRODUCT_NAME, "Lenovo YB1-X91"),
+		},
+		.driver_data = (void *)(ACPI_QUIRK_SKIP_SOME_I2C_CLIENTS),
+	},
 	{
 		/* Lenovo Yoga Tablet 2 1050F/L */
 		.matches = {
@@ -473,6 +483,16 @@ static const struct acpi_device_id i2c_acpi_known_good_ids[] = {
 	{ }
 };
 
+/*
+ * On some devices the tables are mostly ok and instantiating i2c-clients
+ * should only be skipped for some devices because the drivers require extra
+ * platform data which will be provided by the x86-android-tablets code.
+ */
+static const struct acpi_device_id i2c_acpi_known_bad_ids[] = {
+	{ .id = "DRV2604" }, /* TI DRV2604L haptics */
+	{ }
+};
+
 bool acpi_quirk_skip_i2c_client_enumeration(struct acpi_device *adev)
 {
 	const struct dmi_system_id *dmi_id;
@@ -483,6 +503,10 @@ bool acpi_quirk_skip_i2c_client_enumeration(struct acpi_device *adev)
 		return false;
 
 	quirks = (unsigned long)dmi_id->driver_data;
+
+	if (quirks & ACPI_QUIRK_SKIP_SOME_I2C_CLIENTS)
+		return !acpi_match_device_ids(adev, i2c_acpi_known_bad_ids);
+
 	if (!(quirks & ACPI_QUIRK_SKIP_I2C_CLIENTS))
 		return false;
 
