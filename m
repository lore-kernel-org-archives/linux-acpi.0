Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796109192;
	b=nrDxmICnqaDSvRhgkvbyizVNmn8TcCSedyoR6SZGhBGnfakz4d88/e/68iHCLPnRX8+t
	 AE+ha+T8HOjGZXD913FUJX69+JdD0zHKYbE/hFujxExTMOg0zsiucc5OaghbcvNgRWOs6
	 bYtylmHX9Kcf+FwwHldgLshLn5Xwk62qZunRmD1g0dDm9apGZi2+cBcDh9yOeBtk9HLpt
	 ACe+/gPZgh6wN0nfX9D+xTT2DjRnlGluendrliqrLGttkQxshGAI/GSZVlISl/pJi9m4o
	 9a746DHw17oeTlw9x5jiiEhM2hujuDnV0/9fbm5q3LNCBNpvu2RaupdrGNscacWD5Jw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796109192;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=n3IcRWB0zxX+ARf2EBe2/izo3htc6Xoh7H5jqIVv7TM=;
	b=fGSzRm2bY6QPwk+eSwQmUYULwKg3NlDuTIXnNQq8ysVPUI+vvV+CupTjjg42WMCv32AB
	 01DQYddtP3v24wyhR5NkFrXWBgK3Wj70vDGtD8WrJcDOZTDcnpu+SnfRY/rzAquhzsqEW
	 W2BmWBGnz3JPE/jxSLbjxviFpUynij/nJVPDkI31JCaRtSAIX7OdioS8NRqm0EeHYKTfj
	 yWUtomiphr2gMj802DYXMrE00xkeAhMFmyJdfkDKiPlRaFCGLWe0M5MYze+DjAMzVgb1K
	 J8wIbpQ8MRZY5Fnh/QfdYWsTv37RBd5fw7emq3FVbAG/IkoHJyUI8dL7gzO8eo3eHOA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Yiz6oZou;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D3E46606A688;
	Tue,  1 Dec 2026 07:13:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Yiz6oZou
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796109192;
	b=qCqtpnFKG21dXnlkDHEObM/nVhbz6wfpm2dnrZ+PiwMakeThVfOGVCPa8E6+onkgRUxX
	 lm93aDt0vMxBBBAHWB3V8Srja33/51lEQFQZuyXPKdEz6x8U1gAj12B0/XJt6fABn4swf
	 6Vqsh6tB26ou53ILLamSHoaN6by0r3kdz+Ih82n6o5s4mqCNgQKSXrhDpZQz/pV6uTk5h
	 odU4159AB6TmI25KlpSZkV2gAGpK4Mom3bSJ+MFNDNl06EDURTkVA1PLLR994cuB6MYS8
	 W6aWKv4pxcCmBKfmL8apQnamXWRxgYwhkgmLTFalh6fx+VsLTQx/lTAF9T3c0YFsbiQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796109192;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=n3IcRWB0zxX+ARf2EBe2/izo3htc6Xoh7H5jqIVv7TM=;
	b=rJL9+VDl73kJS/rlX55rmVxAKHrh0kUst5rABvh98htC3oGb+tZ526JdbiSaus39rQFy
	 L+3P7CdCLElCOodWjQYWukrVf5rOeX2yyalz/Ci2SB9isVwlFErR/KuNISddx+hVqn/hY
	 5Opjfka0uTlB9SdyIVKfaYlvgckzuY4LQ86z/gsc+gpQrKVBbYf5svCD1T4dU1GGVhIGs
	 17pkWQ30CjI31GgsET3DbnfkIe896GaYiDyGiEAEt753YklbIkYxXHw5GQ21aqB9XL9zn
	 ax63J6lHfVkitMlDuh+h3Vb6WpjoGIGXExZ1wdaiqmi6zLYJVkAatZaomQ/6u2kBgNA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id F21EF1F00893;
	Tue,  1 Dec 2026 07:13:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796109192;
	bh=n3IcRWB0zxX+ARf2EBe2/izo3htc6Xoh7H5jqIVv7TM=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=Yiz6oZouexzQ1M5N/e7BXE1i/rKJkUgJrMdo91GbxeaxsESPxLltNMEHUIfvkqQdR
	 aSio+Uu7oG+kE/fvK7NrY5FtXUixB5lA042ENSljshkzNsi9efvciEgkWAL5gGc8wf
	 dMJSd+tTsC8wHxTL7PyMqAup+zI1Oa73NoJ7GV9VpI5osJ7AsS9YGOEAOPdvkRf1cV
	 NpDD3ypOMVt1XNPjtRmE9tPLZeEOTKCYMW0SRL3U/D9ItXp/GAROaKwoZlO9uuNy1F
	 wM11Aj2VVl2IZfQtDqQ3diiXvZiA7yc/skWSwVf1jc0xhsImbSp1eDLInwz7GeF+1Z
	 gQfJp8e2YsB/Q==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 5B9814EC31;
	Tue,  1 Dec 2026 07:13:11 +0000 (UTC)
From: Logan Larsen via B4 Relay <devnull+logantolarsen.gmail.com@kernel.org>
Date: Tue, 01 Dec 2026 00:13:10 -0700
Subject: [PATCH] i2c: acpi: Force ELAN2514 touchscreens to 100 kHz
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
Message-Id: <20261201-i2c-acpi-elan2514-100khz-v1-1-6683009dadfc@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yWMyw7CIBBFf6WZtRMBxRh/xXQx4FDGB22gGmPTf
 xd0eW7uOQsUzsIFTt0CmV9SZEwV9KYDHykNjHKpDEaZgzZKoxiP5CdBvlMyVu9RK3WLH/TkXNg
 5ewxsoepT5iDvX/rc/7k83ZX93Hrt4agwukzJxzaNWQZJ2weVmTOs6xfh2gmanAAAAA==
X-Change-ID: 20261201-i2c-acpi-elan2514-100khz-cabbf3b58fe5
To: Andi Shyti <andi.shyti@kernel.org>, 
 Mika Westerberg <westeri@kernel.org>
Cc: linux-i2c@vger.kernel.org, linux-acpi@vger.kernel.org, 
 Logan Larsen <logantolarsen@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796109191; l=3051;
 i=logantolarsen@gmail.com; s=20261201; h=from:subject:message-id;
 bh=zUe4UuTRLOnFz7jzodAwSfprmzpTRUyWs/jZMzKgxUk=;
 b=4Xs/Lj3DehAkhP2CBgLPLp4K7Hr3/zAUki/5V84DsGcCTmxdzBWwqDUEAjDaarEgMJ74cyEgY
 Q/IFMCeYX3eCIBxnBhflmkgZVX8KjwPS42nFrPSskUcRuWVfs4FKsSI
X-Developer-Key: i=logantolarsen@gmail.com; a=ed25519;
 pk=isX9v/tHZlhs5LrkZzQEfSNbUXQN2ktAp/84vn1vVi8=
X-Endpoint-Received: by B4 Relay for logantolarsen@gmail.com/20261201 with
 auth_id=1709
X-Original-From: Logan Larsen <logantolarsen@gmail.com>
Reply-To: logantolarsen@gmail.com
Content-Transfer-Encoding: 7bit

From: Logan Larsen <logantolarsen@gmail.com>

The ELAN2514 touchscreen (HID ID 04F3:43EF) with pen support on the HP
OmniBook X Flip Laptop 16-as0xxx (BIOS F.20, 04/27/2026) is connected
to the Lunar Lake I2C #4 controller (8086:a850, \_SB.PC00.I2C4). The
DSDT picks the bus speed in TPL1._INI from a BIOS NVS variable, and the
BIOS selects 400 kHz.

At 400 kHz pen input is badly broken. i2c-hid frequently reads a
corrupted length header and drops the report:

  i2c-ELAN2514:00: i2c_hid_get_input: incomplete report (67/7167)

With Arch Linux's 7.3.6 kernel, during 45 seconds of continuous drawing
the pen delivered 22 reports/s, with 258 gaps longer than 50 ms, 273
position jumps of more than 4% of the screen diagonal and 102 of the
above errors. Forcing 1 MHz was no better than 400 kHz.

Add ELAN2514 to i2c_acpi_force_100khz_device_ids so that it operates at
100 kHz.

With this patch on v7.4-rc5 the kernel reports

  DSDT uses known not-working I2C bus speed 400000, forcing it to 100000

and the controller runs in Standard Mode (100 kHz). In the same test the
pen delivered 150 reports/s over 17 seconds in range, with 11 gaps
longer than 50 ms (at most 117 ms), no position jumps and none of the
above errors. Finger input is unaffected.

AI disclosure: this contribution is entirely AI-generated. The AI coding
assistant Claude Code (model Claude Opus 5.5) did all of the technical
work: it diagnosed the problem, wrote the test harness and an ACPI
override used during the investigation, found the existing quirk table,
wrote this patch, built and tested the patched kernel, analysed the
results and wrote this changelog. The submitter did not write any of
the code or text. They only prompted the assistant (roughly: "fix the
pen on this laptop", "finger touch stops working after using the pen",
"make this fix mergeable into the mainline kernel"), ran the commands
that needed root and used the pen and the touchscreen during the
measurements.

Signed-off-by: Logan Larsen <logantolarsen@gmail.com>
---
The 400 kHz and 100 kHz numbers in the changelog come from different
kernels (Arch Linux 7.3.6 and v7.4-rc5 with this patch). To rule out a
kernel-version effect: on CachyOS 7.3.6, with the bus forced to 100 kHz
through an ACPI table override instead of this patch, the same test gave
146 reports/s, no position jumps and 2 "incomplete report" errors over
39 seconds of pen use.
---
 drivers/i2c/i2c-core-acpi.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/i2c/i2c-core-acpi.c b/drivers/i2c/i2c-core-acpi.c
index 84841ed13..dc8ab57e6 100644
--- a/drivers/i2c/i2c-core-acpi.c
+++ b/drivers/i2c/i2c-core-acpi.c
@@ -377,6 +377,7 @@ static const struct acpi_device_id i2c_acpi_force_100khz_device_ids[] = {
 	{ .id = "ELAN0678" },
 	{ .id = "ELAN06FA" },
 	{ .id = "ELAN1300" },
+	{ .id = "ELAN2514" },
 	{ }
 };
 

---
base-commit: 19cc08c1a6a650f8e54c0461ff198be6448f425d
change-id: 20261201-i2c-acpi-elan2514-100khz-cabbf3b58fe5

Best regards,
--  
Logan Larsen <logantolarsen@gmail.com>


