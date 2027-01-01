Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798808266;
	b=O4FDLZHrdONGCqplRnHl+N8IrZgJZlSm9DSgeCV5EEi5yZ69N7tEcI1iTtF3bQ4GiIyr
	 FDe1YCcfCBSxD3lDH6d7QeojR2U9xVqVlI5MUzkcUKPIP3A+95XbD3q28tCtdbZtxNcsB
	 M+CFooHkrzRjHMwtq+/3mwCLRbqWKLICE/PUiknHct3hfJcKUFvY2LBrfSThFEdW21vkh
	 idk/lR2OkvOF/VBIwzkB0MclG330yqWzwtDzEJ8aMlWtH10Qg14wW48MFO1aGQ3g0Dq/i
	 PCCs8Wc0QnjlgbbryJnFolrwwOC6YC56iu4Xbs43OPHiDj08+WN/yi5YzkG71yltjHw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798808266;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=07Q+Z99IALQbKrOy29bQFr4FxVf70ZAdeTEKSVHS77s=;
	b=AaIcsitYczSXui1Cfm75STU/JXzivt9Z6IjtwfLGiRz24IhbUK7bJsiD64osFiN5axV8
	 3fXA0G4u4dA+hWQ3pwrUV2NiXgiAUQ6zLE0lmo9aZU398w6+KFZMIVhKnnf5R3yymWkOH
	 ZqlRoB4FmWPkkqWVjVkPQeijKtS4jCSMHPYEMMaXvx+1rkscjbyM8Ra5kdeXmlOCezR5o
	 yLLGvOKOt2+ac7T2Wczu87qf9Ir5tneLWOjdfpVjHEFAAr9WKXWKdtP0w83MdjV1Q8zax
	 zFoGrABNDVEV4xHxC3NE1DOse0TXDfglaEloZMZypMGgxcO1qQpRj30qDmtqNxh8GKg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=niEytztq;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 95999606A31F;
	Fri,  1 Jan 2027 12:57:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=niEytztq
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798808266;
	b=0L1dC4B4DxeS+jsbxqHUZ5kuL+7pZKpwpnT8RriW7CicLhS1IDx/JG7Mh2Ue8H4gmHHt
	 02GXyW7ym1WFu71BcazC9fSApIOcinhBGS1GalehkcZsAX7rR7f6fq3jCL+ain0jM+V1M
	 piDja4yjAq6ftbQeXxbrC7dcV/4lIK62No49Y7n0JkkHsxnyXI5bP2++5sh7duCUQqktu
	 KSONggKm/V4ky/h/213v+27VTzSTV0tzXScaVvn7zPd07YuxFNfY6bBOLUl8kDrfq4hVr
	 Zys7xpWUo+hIdIjB4pReUglqOD2D5QVtDBoF8D0hZ5lyIaHdvUPVMV6mDh5kS/k3JnQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798808266;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=07Q+Z99IALQbKrOy29bQFr4FxVf70ZAdeTEKSVHS77s=;
	b=rc2ehObGJM9wo8vBYkpzWPX+76H5/YeAnw15MDiWcqWAt9+GKBPKSjkGxiaWJPHeij82
	 NwIk65+vUd9b4+BKKQEPlC1iX20BrQGQH3vHqf4LljeEWlDGHsLWp1EMfYQTUNLMvUp3C
	 HReHPogH4/rZ7oPQTc4vJFtX5UwYowpWn+ZPafe0y+VLeAQ1eJcYP1fLY6cHP3PJnxL3T
	 RHCmbGC7yWn7KeuH/JTD/jXsYOBAFG61pmeBWQgiXhy/obBdzuG5ia6pAUWiCSLnZFAlD
	 2iHcjCkcPxLn0Ww++XI4fd6EJx534YlLxZzaAn4ylRkEVdzwbUddRYzP7DItDnREA/g==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id BD4DB1F000C4;
	Fri,  1 Jan 2027 12:57:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798808266;
	bh=07Q+Z99IALQbKrOy29bQFr4FxVf70ZAdeTEKSVHS77s=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=niEytztqNWjoFdnaoK+p6u1PEnWbjWoE5zmJKnaVC2WKCME9bNp09UPcKukGs7UGd
	 UAmYMepmVTjfNPXg8x8io4mS0qrl9HjqBeX1exGHARlZbZLKxz8M6fkWlnnSFNS2wf
	 E+SywS4bMGk3KIzq16Q5gSBF4Lf9JnmMYkZXxcEwcCxenOUNI4mhDc3tjM2CLTPB2D
	 iFO39AdRQwM5ejmSHrqL/zuN+1WKeV3KxfGsAMBiqaNxUNNeGjSZGcMwItcHINtENM
	 StIDwr/rrw+Rq3/DoudiT+vBqSIM1/i7aNXnRG3CO6PBysODQJqafeFATnImDhBVZW
	 7/xWYcRq8MLOg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 42BEA55090;
	Fri,  1 Jan 2027 12:57:45 +0000 (UTC)
From: Yaqoub Dabyaza via B4 Relay <devnull+24bit192khz.proton.me@kernel.org>
Date: Fri, 01 Jan 2027 12:57:40 +0000
Subject: [PATCH] ACPI: battery: Do not call a battery with unknown design
 capacity full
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
Message-Id: <20270101-battery-full-v1-1-11f53513a419@proton.me>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yWM0QrCMAxFf2Xk2UAzlIG/Ij40Xeois0rTDWXs3
 2318VzuORuYZBWDc7dBllVNn6kCHToIk083QR0rQ+/6wZEjZF+K5A/GZZ5RZDzSQCeOxFCVV5a
 o71/ucv2zLXyXUFqjPdibIGefwtSmh7dag33/AowRPFSJAAAA
X-Change-ID: 20270101-battery-full-eed41715bf1b
To: rafael@kernel.org
Cc: linux-kernel@vger.kernel.org, lenb@kernel.org, 
 linux-acpi@vger.kernel.org, Yaqoub Dabyaza <24bit192khz@proton.me>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798808264; l=1999;
 i=24bit192khz@proton.me; s=24bit; h=from:subject:message-id;
 bh=lvFojRzSICBe9wxEH0fQte8UlI4zz9H2lZnkrvsZkKQ=;
 b=qwFQRIsc231/BIi15ArzISH0+7gT4dyKk6+W67uIV66eIABYwvkOhszT0DP6xpnv46xCfa6oy
 3Mikpb6eo8FB+t5hBcIZI7mXHNpZ/8pinMPjEY6IGP+FNvBpdgcksg9
X-Developer-Key: i=24bit192khz@proton.me; a=ed25519;
 pk=s2P2PdTm+lEwqqr+WIyy3Z8WFGguaY7NAOn0x8bVLy8=
X-Endpoint-Received: by B4 Relay for 24bit192khz@proton.me/24bit with
 auth_id=2074
X-Original-From: Yaqoub Dabyaza <24bit192khz@proton.me>
Reply-To: 24bit192khz@proton.me
Content-Transfer-Encoding: 7bit

From: Yaqoub Dabyaza <24bit192khz@proton.me>

If the charge is not equal to the last full charge, acpi_battery_is_full()
falls back to "design capacity <= current capacity". A design capacity
that the firmware does not know is 0xffffffff, which is -1 in the int it
is stored in and thus less than any charge. A design capacity of 0 is
less than any charge as well. The battery is then reported as "Full" at
every charge level as soon as it is idle.

Use the fallback only with a valid design capacity.

Seen on a ThinkPad X380 Yoga with coreboot. Reproduced in QEMU with an
SSDT that describes an idle battery at 49 %: if the design capacity is
0xffffffff or 0, the status is "Full" without this patch and "Not
charging" with it. The status of batteries with a valid design capacity
does not change, also if the charge is over the design capacity.

The problem was found, and the fix, the test and this text were written,
with the help of an AI coding assistant (Claude Code).

Fixes: 2835f327bd12 ("ACPI: battery: Accept charges over the design capacity as full")
Signed-off-by: Yaqoub Dabyaza <24bit192khz@proton.me>
---
The patch is based on Linus' tree of 1 January 2027.
---
 drivers/acpi/battery.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/acpi/battery.c b/drivers/acpi/battery.c
index ab1a7a0db..cac9e7c53 100644
--- a/drivers/acpi/battery.c
+++ b/drivers/acpi/battery.c
@@ -175,7 +175,8 @@ static bool acpi_battery_is_full(struct acpi_battery *battery)
 		return true;
 
 	/* fallback to using design values for broken batteries */
-	return battery->design_capacity <= battery->capacity_now;
+	return ACPI_BATTERY_CAPACITY_VALID(battery->design_capacity) &&
+	       battery->design_capacity <= battery->capacity_now;
 }
 
 static int acpi_battery_is_charged(struct acpi_battery *battery)

---
base-commit: 4282ca8931bb8199f569bb2bb46752b22b6b31f4
change-id: 20270101-battery-full-eed41715bf1b

Best regards,
--  
Yaqoub Dabyaza <24bit192khz@proton.me>


