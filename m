Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.225.139
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798278321;
	b=QA58JW3nqPosFcyVNszrdKzzWzSh7TQVtiU1F7CW1QOEzTzTlpWP2jprfVGqyhhGf6vl
	 pvE2IWDU5CUODn5ypx4yUmQkJ2oC6ylQx37E/ENKCcnmjCN2qFSm4HdumjSv/68jCKkex
	 /aNM30WBriG32Fsov4WY7xni7oRac4cjihbnhkcdIeLeljtI1/gEu1/PDvFNvJaMwLXbe
	 1Ze9IRL3f1OOVHF8pElm79pMWloOODpx2ihu1DmKhWcfy0eWh3hcz7X5UdGrkqSRqlCJt
	 m9WQLn+UlcmgGLdapjreBMXvlj8ueamUQF6j7FZurYo7KOtNB6/OsDg8SYkrYCvbgzA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798278321;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=vR/po20TeZlfwZlXKJo+cEzOwEowIl3GBihPN1rmG5c=;
	b=pjPe0RyP49AHGRriHBEZWvTll3rMTzVpHKGy9OwhH7ITRDo4e69LhcBmN0EXVlBWVQL0
	 xv+prJoUapbrx6RlPFRSVUDrjNgmhL6XlCuqyoc/JixObO8IwmIbkdgzk43PFPpYGjCYM
	 XISHQiB6ICAyX6y5oH/yQljPU/qtzqm32+tCfTH54GX1eE+ajSnci1I1MeMh9emWtBZ1O
	 4hTbmxRwk6DBFmdi9Awb+um3m5C8+ivbIP95H3Zn8t8ZxvL22ytZ1n+GYiOZrhz6ZiLMT
	 vN9V4a+QLgQolwK7Pem1mRpS1p904Jx1CRAHKiURjgc7wkM+HsQE1uWCXPvgCHrD+eQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SJGpMm8P;
	arc=none smtp.remote-ip=74.125.225.139
Received: from mail-wm2-f11.google.com (mail-wm2-f11.google.com [74.125.225.139])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 35DDB606A321
	for <linux-acpi@vger.kernel.org>; Sat, 26 Dec 2026 09:45:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 35DDB606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SJGpMm8P
Received: by mail-wm2-f11.google.com with SMTP id 5b1f17b1804b1-4bf309e4aa6so1928105e9.1
        for <linux-acpi@vger.kernel.org>; Sat, 26 Dec 2026 01:45:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798278319; x=1798883119; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=vR/po20TeZlfwZlXKJo+cEzOwEowIl3GBihPN1rmG5c=;
        b=SJGpMm8Pi+cqF8FGn5vvvPOkNgomaxeqVPCNAaaA6g7XekNC8bKPBXZUuUzYcbnYh8
         XC4VOj49ZIjG7Yf0JmzAJ6EAFj95RzsYmU47epsWwogPAhwg2yEF5m8hjrCyF9kTcJc1
         mPf6h1t8v1y3dzSidUFZ4uOx3X4mNECkKpr10iYz6l0CZSVX3kFXVtNI9Ck79TU2GE+H
         4CUgoe8pLlgM8FLEzA+iyznTRcOIYLj9GFUqBybbYSJGZ9SI6LtHRM3b8x4eVie0e+wW
         unCkP+C+SZQ1B3bdK+2u2y/LyW/YSWs/vOSkBkxjHLDjqjGgpdiD1zil0lYYZttzfQVn
         KkPQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798278319; x=1798883119;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vR/po20TeZlfwZlXKJo+cEzOwEowIl3GBihPN1rmG5c=;
        b=zOTmjn1tZamhFlVNxzXmc4YZO2tJ/uDqMg60FlOKGpja7frLgg+O83ZDj+GUENxY1h
         wsfByvVq1FC0chCCUGoOEyaFMirintaQxvAOMBFbZIunkl1HwlpgEzAGHJ/kSYyYRHfK
         bziW+LxZ1qnuagbxID4GrmL2lhX4UTWQYSviSEcjeupWQqScdrslJw3Q0ZxHyXbh/0Tu
         Uc4KMFoMH2BFifHPTuBv62KLRc7bmYe3UWfp+rtp3DWxYhwBNDy6+DQmJWX9Tm/XffDB
         tnGo+br2UwszzqlWcqqNxy4kLoaB0yWkZFcztdN0jvM78EcL87sXCspuCxVnmcECwTSi
         lXFg==
X-Forwarded-Encrypted: i=1; AL+hErGKCI3cMRdppP5odVdlllpKZPmcTieIYQjhX2P9fUH+EU1QhDgam4elZWPc5OIdFJbC+BLAmA3j5zR2@vger.kernel.org
X-Gm-Message-State: AB4q+uHncBsiO5LWM+tXlGt7p+ehmPMdPVRPkdvOexWZzL0zsgtlZEqf
	/uuikHHI0H4NK5wxL4D7AesdfqPLlxYpdCNPGPb2p1FQGiIeh86KTAVS
X-Gm-Gg: AZFdTZeagpkHi/L8OUJzH4sehW6k4Nl2vVMgm9W0MdXU4J36WlAkWnOWIHKyeNOThQ+
	QTUiiAn1CiVulj4oo3LLJZSAERdWSa5zTavPd65rifgOjqWZGMa++BS05ifnBqztiNhCWuBEbKm
	9A6hQpk5ZbQ0AiTt1CXLhtESfC2VO3alwI/1friEoreXr1qfTsYVImoHYc5PB4pGrVAhlMEsrz7
	if/xz+NeURye5i6qjnBgIktyylBCdcdArWQ3EV7XV2LOY94e/9UwIdmc6qA3m7Q4l5rgkhSFlLx
	OwmnNIjflvr9CeFouKgsq1LLbUIFzcRwgeYGdzwwBK6MhJkaNv9YAVQxJq4p1+evFlcukFinGdy
	8LTI1CJYZqT5vU+Sx1PSN74aiFXBd+UlSbTTp9g/lvwWZiVfCixIeBZPtUfMnHij0FHGnNWKfRV
	ru6dey9vIc3TdY3RkX1qrY1cm+yDgt6HXoTpalA95ZhQLbCYFiK+rAhE38cX9EDd6L6ad7ZjREl
	8e/PgGhfzVLfjgj5MVfkzwXUrIDSI3euqH7fp0h26Z2NahP7+9/K9V7ssbSNXDpIFhx8tNxaQJU
	KDPFVkP04f1JJjXquozMbbFqMcTtZ3iKUsPjHhnm6jlkgEVx1l/Jb6pF37PkHlUrh7sI/yqsMqR
	qWzFGkRUQxd9jcSu0uQwJNAVCV3Wnan8MOoH994pl6w==
X-Received: by 2002:a05:600c:474a:b0:4bd:c09f:8d95 with SMTP id 5b1f17b1804b1-4bdcf891592mr244336285e9.8.1798278319358;
        Sat, 26 Dec 2026 01:45:19 -0800 (PST)
Received: from bullo-XPS.. ([154.73.242.114])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae4f74adsm542675825e9.14.2026.12.26.01.45.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 01:45:19 -0800 (PST)
From: Matteo Bulloni <matteo.bulloni.27@gmail.com>
To: Mika Westerberg <westeri@kernel.org>,
	Andy Shevchenko <andriy.shevchenko@linux.intel.com>
Cc: Linus Walleij <linusw@kernel.org>,
	Bartosz Golaszewski <brgl@kernel.org>,
	Mario Limonciello <mario.limonciello@amd.com>,
	linux-gpio@vger.kernel.org,
	linux-acpi@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Matteo Bulloni <matteo.bulloni.27@gmail.com>,
	Mark Pearson <mpearson-lenovo@squebb.ca>,
	Nitin Joshi <nitjoshi@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH] gpiolib: acpi: Ignore GPIO 68 interrupt on ThinkPad T14s Gen 2a
Date: Sat, 26 Dec 2026 11:45:09 +0200
Message-ID: <20261226094509.278691-1-matteo.bulloni.27@gmail.com>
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

The ThinkPad T14s Gen 2a firmware declares GPIO 68 as an edge-triggered
interrupt in _AEI, but it uses the same pin as an output to switch the
PrivacyGuard display filter: the HKEY SSSS method writes the output
value bit of pin 68 (field PLEN in the DSDT, bit 22 at 0xFED81610).
The _EVT handler for the pin only sends a Bus Check to a PCIe root
port.

When gpiolib registers the ACPI event, the pin is configured as an
input and firmware writes can no longer control the filter. On machines
with a PrivacyGuard panel the filter is then stuck on: Fn+D and
/proc/acpi/ibm/lcdshadow change the state that the firmware reports,
but not the panel.

Booting with gpiolib_acpi.ignore_interrupt=AMDI0030:00@68 fixes it on a
20XGS08D00 with BIOS R1NET68W (1.38): the filter is off after boot and
Fn+D toggles it. Add a DMI quirk for the two machine types of this
model, 20XG and 20XF, which use the same BIOS.

Cc: Mark Pearson <mpearson-lenovo@squebb.ca>
Cc: Nitin Joshi <nitjoshi@gmail.com>
Cc: stable@vger.kernel.org
Link: https://lore.kernel.org/platform-driver-x86/CAH1PsxNGVup1STj4+ZNSOP-2pruTTmQv7PwhM-i7oabpF50bgQ@mail.gmail.com/
Link: https://bugs.launchpad.net/bugs/2044377
Assisted-by: Claude Code (claude-fable-5-2)
Signed-off-by: Matteo Bulloni <matteo.bulloni.27@gmail.com>
---

Notes:
    Testing and limits:
    - Tested on a 20XGS08D00 running Ubuntu's 6.8 kernel with the equivalent
      gpiolib_acpi.ignore_interrupt=AMDI0030:00@68 parameter. I have not
      built or booted a kernel with these quirk entries; the modified table
      was only syntax-checked.
    - 20XF is untested. Lenovo ships one BIOS image (R1NET) for 20XF and
      20XG.
    - The same BIOS image also covers the ThinkPad X13 Gen 2a (20XH, 20XJ),
      and the same symptom is reported for it in the Launchpad bug. I left
      it out until someone confirms the parameter on that model.
    - Nitin Joshi has opened a Lenovo-internal ticket for a BIOS fix (see
      the linked thread).
    
    Use of AI: the ACPI table analysis, this patch and its changelog were
    prepared with an AI assistant (Claude Code) from an acpidump of my
    machine. I reviewed the result and ran the tests on the hardware myself.

 drivers/gpio/gpiolib-acpi-quirks.c | 32 ++++++++++++++++++++++++++++++
 1 file changed, 32 insertions(+)

diff --git a/drivers/gpio/gpiolib-acpi-quirks.c b/drivers/gpio/gpiolib-acpi-quirks.c
index 53bc3150a4bb..af0bb95d4d0d 100644
--- a/drivers/gpio/gpiolib-acpi-quirks.c
+++ b/drivers/gpio/gpiolib-acpi-quirks.c
@@ -403,6 +403,38 @@ static const struct dmi_system_id gpiolib_acpi_quirks[] __initconst = {
 			.ignore_interrupt = "AMDI0030:00@11",
 		},
 	},
+	{
+		/*
+		 * ACPI incorrectly declares GPIO 68 as an interrupt in _AEI,
+		 * although the firmware uses the pin as an output to switch
+		 * the PrivacyGuard display filter. Requesting the interrupt
+		 * configures the pin as an input and leaves the filter stuck
+		 * on.
+		 * Found in BIOS R1NET68W (1.38).
+		 * https://lore.kernel.org/platform-driver-x86/CAH1PsxNGVup1STj4+ZNSOP-2pruTTmQv7PwhM-i7oabpF50bgQ@mail.gmail.com/
+		 */
+		.matches = {
+			DMI_MATCH(DMI_SYS_VENDOR, "LENOVO"),
+			DMI_MATCH(DMI_PRODUCT_NAME, "20XG"),
+		},
+		.driver_data = &(struct acpi_gpiolib_dmi_quirk) {
+			.ignore_interrupt = "AMDI0030:00@68",
+		},
+	},
+	{
+		/*
+		 * Same PrivacyGuard control pin on GPIO 68 as the 20XG above.
+		 * 20XF is the other machine type of the ThinkPad T14s Gen 2a
+		 * and uses the same BIOS.
+		 */
+		.matches = {
+			DMI_MATCH(DMI_SYS_VENDOR, "LENOVO"),
+			DMI_MATCH(DMI_PRODUCT_NAME, "20XF"),
+		},
+		.driver_data = &(struct acpi_gpiolib_dmi_quirk) {
+			.ignore_interrupt = "AMDI0030:00@68",
+		},
+	},
 	{
 		/*
 		 * Spurious wakeups from TP_ATTN# pin
-- 
2.43.0

