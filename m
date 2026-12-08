Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796695265;
	b=W8JN1SNWjC/a//CTDBXqE1jK0uX3n3DMndDk0XzdWtwjz6iCgXzKI8BBCO2NIe27rSlP
	 66INrRMK5DnvgQ9uk/CR5r6duY0Ow1IZwCKGcTtKqvHglyLYXqR8T+Oj+EqiZYi7e+xHa
	 vmyH2GEkWzTQZvJznpjVUs0gqGk67zPe2HUwndsMb9SSZICcZerwB/y7i6tX4aMxjreXK
	 qZ1L6v0QkUExzBwcTzeclvcsxhkRpFdrl7Bsp1v/JWAQgZnEVDuRrHoIVaPyeSKMdgp+Z
	 TEP1qM0ZQm29DS8pJnQ7dFGZoSqTQORWqZpGa9FbLkZwYB2E5Ogj+AyNw/3OjWr+tZQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796695265;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=5kK9w2qOO8E3c8uCKYPSU5cTAN1QFOgeZE/JsjrA45w=;
	b=LbT4ovKfUsirVLsFQa9qdJu72HWVOwQ02XOtQw9pIpTSjMXoe1G3wj3GT1xfvWEAg0QL
	 8j4Lwlu0lw2L7cNqp2JmiLfqyNDj2kZcY7LzbeMwofIjMxTwD6rLxWW4wDG5hBnVMfb0R
	 NAfNW6o9PNL3sAau9o/vfcjL33oXZgI9lf9GmkTEdaj2nUZIP1hRcXOPOVoa3tD9ZaaqJ
	 x9698R91C+hnFwEkV6pmme04f7gRqVFmMVhWxk6NKZQFfShExMTRQ7QejYj6YfrfUlJ16
	 AIM6mmQUe+VB8SD7Vb7KhtN2TXyIbuLdSSEBTtH/EynAbNR9iGu7xkM64rG0+nPeqnw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=N8ve61F4;
	arc=none smtp.remote-ip=209.85.210.181
Received: from mail-pf1-f181.google.com (mail-pf1-f181.google.com [209.85.210.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4F9EF606A687
	for <linux-acpi@vger.kernel.org>; Tue,  8 Dec 2026 02:01:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4F9EF606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=N8ve61F4
Received: by mail-pf1-f181.google.com with SMTP id d2e1a72fcca58-8e1602a5d15so1013011b3a.2
        for <linux-acpi@vger.kernel.org>; Mon, 07 Dec 2026 18:01:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796695265; x=1797300065; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=5kK9w2qOO8E3c8uCKYPSU5cTAN1QFOgeZE/JsjrA45w=;
        b=N8ve61F4wlhe+QsZYLtGGX61XbaJeonyKU4/e/v40ZQYLZsOuXIBWCkuDribe+10zi
         VJjDO2uxswS+3u1J/L02YcDw4YUT6yzd5akLnAbFZknfyFus88ziCCnD8S6fbMH4LVp/
         D2h6X+Wtkqm3fuTHyVO6WIKR8iUQgqRKO1PkFNlJZl0bagQYrwamL+ImlazoG04UMBuZ
         Caak9AEQ8k8cG7mXcaqdqV3lFiZ62UbPyxwQeCKko0hEo2fCB55ACAClWqw1wRF+dpXW
         rDhsFW6kbLoi4vVygQHu9nE+bBmxvk6fhbcpymqCzmnSgfuZHKPSxPS9PgaGPSfMVKFc
         aN8w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796695265; x=1797300065;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=5kK9w2qOO8E3c8uCKYPSU5cTAN1QFOgeZE/JsjrA45w=;
        b=YrUhKVx7S5mRGTgyZofE1L3LBqxXPSnUycUNpen/Gj5rT5rQpZszRqRTseHbmyaORu
         ESOHSA+OeW2/yajCJbxrpIpCM1Klp6DHYWZ7y21rRYf+hnPmATdem3m4koUpv242bTFE
         hAkGJAqqnIpnudAsZyanDsORvgTksJJ4zbkTFkK0Mfs77jW4IjMLlNdbHCDHXyopwayT
         ie3IHN/MT+TMF29pwTRrU5go8ls/ZQVb521jxa1BIkpOz9jObRDIZj53/N1UwX7HOSiR
         WVAfxJdaMCnSSGcVy8wV4ppfAEaLehi/R/yEjRu3gzmbrtquVjZ7/w8Ksu59q3wG+JUw
         dBAw==
X-Forwarded-Encrypted: i=1; AL+hErHzwnZvBA7Kazmd3MS4ieee3AtHmXyVpyIXYoO+tMzs2P8+Ecyq0qbqIxZT9w8VW3jzWgO9Cw+M7usY@vger.kernel.org
X-Gm-Message-State: APuU4Z9NFvsdIXxlB3L8nr4TY1ZdDdirUdonamxY5AC1oVr7FPZ2UPvc
	aOrN3Q1Zq6AIU9nwP2rxyoRXhJNw1W+wOkQDFxjq5u8QxlN6WYgzTLOg
X-Gm-Gg: AZFdTZckeH4LbGxWloOcKTuq42H44JVWVxnL2+Btihdnx1mGZTwK2/0GsO4AkR+kbRv
	526+t7uEDe6IuSfzcGph1GE0gyH3g5ue4thNI9IyDG4GEzuztja5i+xYIpg1n5xawrGVw3llSMS
	Q6j1jbSxIkvKBddQv5FfV7iSjTUObc29JHf/S+GfAPNR4nI1ZG/nlcn4urlPfMmIHruu9BR592l
	K3+PzKjItOBSLFpuSunrnhQFHhc33EV2DgDXY46DyL7atP97f++RHaQ/mmvy25+tdCVSE6svFWr
	KhbnL794FlEawYM4/bAPH5f1qEeY7FLvKCGetB+Z1B7qgr5G6lB5vjcg309x3G26XKP+5xMw9z0
	XYTM+KTJcJ42DxAtvkrywnvbQ1nMxx47j6a2mn7uWLuqSH+A/NgzI4rn5Atwlxp7Q5KLIij2Pvy
	HZ9q3BLNz/LUpGQkfmZKYMMHz3K4mwh1rX6jvybnNQ0Bi6JkMDKsNLxIxd3olKdTrKEDHnKZERs
	1B5+DZmzOYQ+HKV2ARmKMv7tnG9VNQGA/6wxJN5+2OjPzYOH7Uwimtcdj6ANRv2NINlSGlw8jAh
	Phmryw==
X-Received: by 2002:aa7:888a:0:b0:8e1:6fcb:ebfc with SMTP id d2e1a72fcca58-8e16fcbeef2mr4809441b3a.60.1796695264570;
        Mon, 07 Dec 2026 18:01:04 -0800 (PST)
Received: from [127.0.0.2] ([2a13:edc0:18:16f::a])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e3b311ce4bsm451915b3a.50.2026.12.07.18.01.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 18:01:04 -0800 (PST)
From: Mingyou Chen <qby140326@gmail.com>
Date: Tue, 08 Dec 2026 10:00:51 +0800
Subject: [PATCH] gpiolib: acpi: Ignore wakeup on pin 4 for Lecoo Bellator
 N176
X-Mailing-List: linux-acpi@vger.kernel.org
List-Id: <linux-acpi.vger.kernel.org>
List-Post: <mailto:linux-acpi@vger.kernel.org>
List-Help: <mailto:linux-acpi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-acpi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-acpi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-acpi+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261208-fix-lecoo-n176-gpio-wake-v1-1-0925d86a2f5d@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMQQ6CMBCF4auQWTtJp0olXMWwKGXEEdKSFsSEc
 HcrLL/kvX+DxFE4QV1sEPkjSYLPoEsB7mV9zyhdNmilDWlV4VO+OLILAT3dDfaTBFztwNjdbEl
 WXalUBvJ9ipy3R/rRnE5L+2Y3/3uw7z/pXhyQfAAAAA==
X-Change-ID: 20261208-fix-lecoo-n176-gpio-wake-d4a51a031506
To: Mika Westerberg <westeri@kernel.org>, 
 Andy Shevchenko <andriy.shevchenko@linux.intel.com>, 
 Linus Walleij <linusw@kernel.org>, Bartosz Golaszewski <brgl@kernel.org>
Cc: linux-gpio@vger.kernel.org, linux-acpi@vger.kernel.org, 
 Mingyou Chen <qby140326@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openssh-sha256; t=1796695261; l=1365;
 i=qby140326@gmail.com; h=from:subject:message-id;
 bh=J9HNZji/9x8Ef91G5b3FizkSKBYDQxdftB/0LCK5q9M=;
 b=U1NIU0lHAAAAAQAAADMAAAALc3NoLWVkMjU1MTkAAAAgV+mSwXoWDlgTzUCkBVPk5rTnrkBxX
 AaXG/4MhUqjmGsAAAAGcGF0YXR0AAAAAAAAAAZzaGE1MTIAAABTAAAAC3NzaC1lZDI1NTE5AAAA
 QEZhihAGD8VMpvGPakLUkahYhkvK+5CK/HoSIRZvEwPI2UFMPOUbfs3C2qh9tyJBcPBIqc9PSQh
 EG5YrXbWyJwI=
X-Developer-Key: i=qby140326@gmail.com; a=openssh;
 fpr=SHA256:ZNUo4FBLp4jATUiJ6qXtz0NDITQMziedsNrIjosi+Bc

On the Lecoo Bellator N176, ACPI GPIO pin 4 (AMDI0030:00) triggers
spurious wakeups from S3 suspend when an HDMI/DP cable is plugged in.

Add a DMI quirk to ignore wakeup events on AMDI0030:00 pin 4 for this
model.

Signed-off-by: Mingyou Chen <qby140326@gmail.com>
---
 drivers/gpio/gpiolib-acpi-quirks.c | 13 +++++++++++++
 1 file changed, 13 insertions(+)

diff --git a/drivers/gpio/gpiolib-acpi-quirks.c b/drivers/gpio/gpiolib-acpi-quirks.c
index 3f89a87601c1..2954ee0b89a4 100644
--- a/drivers/gpio/gpiolib-acpi-quirks.c
+++ b/drivers/gpio/gpiolib-acpi-quirks.c
@@ -137,6 +137,19 @@ struct acpi_gpiolib_dmi_quirk {
 };
 
 static const struct dmi_system_id gpiolib_acpi_quirks[] __initconst = {
+	{
+		/*
+		 * On the Lecoo Bellator N176, ACPI GPIO pin 4 (AMDI0030:00) triggers
+		 * spurious wakeups from S3 suspend when an HDMI/DP cable is plugged in.
+		 */
+		.matches = {
+			DMI_MATCH(DMI_SYS_VENDOR, "Lecoo"),
+			DMI_MATCH(DMI_PRODUCT_NAME, "Bellator N176"),
+		},
+		.driver_data = &(struct acpi_gpiolib_dmi_quirk) {
+			.ignore_wake = "AMDI0030:00@4",
+		},
+	},
 	{
 		/*
 		 * The Minix Neo Z83-4 has a micro-USB-B id-pin handler for

---
base-commit: 36727e33dc6a7655d52370afb22696a0b418d70c
change-id: 20261208-fix-lecoo-n176-gpio-wake-d4a51a031506

Best regards,
--  
Mingyou Chen <qby140326@gmail.com>

