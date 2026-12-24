Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798107742;
	b=AtJ5I55YwXnQL9pBrfLWE5NN1uOCCvcNkhTG+DIFiSG/cLv/9cgOTuVa3mu45FELCoJM
	 +wCNW51MMCURNbNEltYMHBWHpGXQLCA2Ot5QLVyPHXSXsS0loDaTzBPY3Ee9WMsKIJA+d
	 kJaB2ZGuhwxyP+LFpNj092fOTOn5Z+5IBTk3sx6x2jWtgPFVgL2NyWWdZ/vgdu2dUDOf1
	 QOo4orBalA/GJ8hCx8SoHJVC4tOgacRT/6qyjWyUdaXQV7u0qNXOO6nIsP/Hxe6YCWkpz
	 Hceb/t77QUikKVqwYLhR3+lsrHLtXop2sWptu+kkGzbqIevTEQ/7bKTFnJGibaalgWQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798107742;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=FxiHxR0rvt0HKwoU/HBieEq9XipcM8d0BkeHtLKWbFU=;
	b=OXvjLM6Fs0NjyUE9quZt9fZL4XO4ZuarxX0eiGcPkllNFqcPeXIq3zmZsfvAvsq7cNZN
	 GBuOg27Fw9ZokuXgF7nj+LOKAuX0WjS1K5VeVPkeJ/D1Q1rAHBmcZxg8I/VRQnzc8+tQa
	 ZLste2s46cN4pwmoqMsgDsO1NOy9JxB+3x8DCT04HV+hKqXsZAVZoBIl7k5EmJQ8xxsj2
	 lC08beOEdHP9sX7hWPd/n+n1LrGBl0w8a1RohjeQ8oQVNc7hL5JSFsbmYi1YvEdqUpT/4
	 cywMZD1FrzAYDv2qVWRZlBq7QDO+arTw3/ZhM4Ro5VBCyid3dAeDPo491mXnyPP/Mvw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="Y5Uk/DZd";
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D4B5F606A31A
	for <linux-acpi@vger.kernel.org>; Thu, 24 Dec 2026 10:22:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Y5Uk/DZd
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798107742;
	b=HvYsBPkbb2hnHFMBSs0EvLgi3SMqTk6Tkv3r2vXOV5R3Yn2TCPexpMFpj7eRFDsD6S7M
	 qNFwD4fANXLCw91NWF6bC9vyKlTqkw3yjJvemEmAO+tz3XpzR+YmEg7Hn25YE3HyGzUoI
	 ERQr2moAYkc9R8lU1nN1hbQ1p/9gh/HIVfqwlTei2/CE3IoBrW/rvzhvBumHNcZa1yZ6e
	 BL+9Uv7gwVv/mIHUjevZHtzwi93kdKeJkVpOr/xKFcpgKe67qJi6VNgMqSKnYzxONYOWv
	 XEB0czuBFDVQyeBQ195z+gcY6L9YJzKLey2xYu/MKM1c+GTICO/Ori99vaz2feMbOKQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798107742;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=FxiHxR0rvt0HKwoU/HBieEq9XipcM8d0BkeHtLKWbFU=;
	b=nP4Hg8PD24cp/BNoynCQD9HKN+d38gKtlwns/BLocwlcWJjU7z7qCtJfkVNzMHeEdi2M
	 PGKmluhyH5oz1Zt2YFRUsmZwnyvBdRAdw/UV/6BabHVl87a1nRntl4IaoWCOHcNANsGEa
	 U5cq/aw7lmruXqvYAZklVulv8VuMH9+0m0FMxGkOIwt9CEK/xAA6AzSDOWJFvNzzT2Fxn
	 EgtQ6ndgTJ/ThYlfuomRRV9n6gDy47K3xz576iz28KHsjP1frr9uV3D1NAYgK6ZD3pMii
	 us31PyVXAmaoXTLzps6zPbRqEHeUxdEtql7Mh/vUOk/Xq/zz74t9QLFi3IRE0NKjFZQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 3B3201F000D9;
	Thu, 24 Dec 2026 10:22:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798107742;
	bh=FxiHxR0rvt0HKwoU/HBieEq9XipcM8d0BkeHtLKWbFU=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=Y5Uk/DZdhuXn0Q75PfPcnwBC7rqtDeU0054nAzAwz1AekaSAvzWqTy1xHY16ndbn/
	 bY13DA510eRcVzOnh53NfhOvLXH1lLcyQSMhV6J9jYGXt2bCCnU/tp81ab1gAmI+cs
	 DoJqJaOD/2PLaRYVgVuwpGzPMzxDiZR+lEurQ28fRR0f9mkVlYYhCS4kTea6HaONfi
	 zLzUEbw34v4MLhPG3q4H58aeW2auEQg1q0K2WSbsSsLuvM0Y++N4LUiTBw8yWuAITi
	 6T/AEU2Z6uOHNEQtXQuvrEDIIQjjDOfc7heVTkKMP/KHxgOJ9ktP0JAbThC3Qc0pIg
	 07BoQJ2gabnjw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 895CB574AF;
	Thu, 24 Dec 2026 10:22:21 +0000 (UTC)
From: Peter Favrholdt via B4 Relay <devnull+linux.how.dk@kernel.org>
Date: Thu, 24 Dec 2026 11:22:21 +0100
Subject: [PATCH] ACPI: thermal: Skip NVIDIA N1x power telemetry zones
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
Message-Id: <20261224-acpi-thermal-skip-n1x-power-zones-v1-1-429fdfd2159b@how.dk>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXNyw7CIBBG4VdpZu0kgE1jfBXjgtJfO16AMFUbm
 767qMtvc85CiiJQ2jcLFTxFJcUKu2kojD6ewTJUkzOus8617EMWnkaUu7+xXiVztDPn9ELhd4p
 Qxs4a323bIRhDtZMLTjL/Hofj3/roLwjTN0zr+gHYNLrfhQAAAA==
X-Change-ID: 20261224-acpi-thermal-skip-n1x-power-zones-e810a634dc00
To: "Rafael J. Wysocki" <rafael@kernel.org>, 
 Zhang Rui <rui.zhang@intel.com>, Len Brown <lenb@kernel.org>
Cc: linux-acpi@vger.kernel.org, Peter Favrholdt <linux@how.dk>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798107741; l=2415;
 i=linux@how.dk; s=20261224; h=from:subject:message-id;
 bh=IuI2IkIBhhw1zXpk1E9xZJDLFv81wiHDw5ZiJYCDy6Q=;
 b=6+B4nEdZF6I0dLKxMUxXdPvzzvIJ2/ZbU5onZAFj8wphzXp/4qurPO0ZUEsRiqicaqE+o0f8N
 VTVEbLkQ4xLDcl5tr/C+CAE3RPf0gCa81+QzlDPQsFQevF6inaG9Y1F
X-Developer-Key: i=linux@how.dk; a=ed25519;
 pk=cbkfs6tFdODedO7bUx/BY9J8nSjRKU9ajNzIcwblsC8=
X-Endpoint-Received: by B4 Relay for linux@how.dk/20261224 with
 auth_id=1987
X-Original-From: Peter Favrholdt <linux@how.dk>
Reply-To: linux@how.dk
Content-Transfer-Encoding: 7bit

From: Peter Favrholdt <linux@how.dk>

NVIDIA N1x laptop firmware exposes system and SoC average power in
milliwatts through ACPI thermal zones \_TZ.PSYS and \_TZ.PSOC, with _CRT
set to 0x7fffffff.  Because acpi-thermal treats _TMP as decidegrees
Kelvin, these zones report bogus temperatures of hundreds of degrees
Celsius to user space (e.g. 13618 mW -> 1088 C on a Lenovo Yoga Pro 9
15N1X11 at idle), while the eight real thermal zones report normal SoC
temperatures.

Skip PSYS and PSOC in acpi_thermal_probe() when the NVIDIA N1x power
telemetry device (ACPI HID NVDA8810 with PLID == 2) is present and _CRT
returns 0x7fffffff.

Signed-off-by: Peter Favrholdt <linux@how.dk>
---
 drivers/acpi/thermal.c | 30 ++++++++++++++++++++++++++++++
 1 file changed, 30 insertions(+)

diff --git a/drivers/acpi/thermal.c b/drivers/acpi/thermal.c
index 3d0674492..493ad16bc 100644
--- a/drivers/acpi/thermal.c
+++ b/drivers/acpi/thermal.c
@@ -786,6 +786,33 @@ static void acpi_thermal_zone_free(void *data)
 	kfree(tz);
 }
 
+/*
+ * NVIDIA N1x (NVDA8810, PLID == 2) firmware reports system and SoC power
+ * in milliwatts via \_TZ.PSYS and \_TZ.PSOC with _CRT == 0x7fffffff.
+ */
+static bool acpi_thermal_is_n1x_power_zone(struct acpi_device *device)
+{
+	const char *bid = acpi_device_bid(device);
+	unsigned long long plid, crt;
+	struct acpi_device *mtel;
+	acpi_status status;
+
+	if (strcmp(bid, "PSYS") && strcmp(bid, "PSOC"))
+		return false;
+
+	mtel = acpi_dev_get_first_match_dev("NVDA8810", NULL, -1);
+	if (!mtel)
+		return false;
+
+	status = acpi_evaluate_integer(mtel->handle, "PLID", NULL, &plid);
+	acpi_dev_put(mtel);
+	if (ACPI_FAILURE(status) || plid != 2)
+		return false;
+
+	status = acpi_evaluate_integer(device->handle, "_CRT", NULL, &crt);
+	return ACPI_SUCCESS(status) && crt == 0x7fffffff;
+}
+
 static int acpi_thermal_probe(struct platform_device *pdev)
 {
 	struct thermal_trip trip_table[ACPI_THERMAL_MAX_NR_TRIPS] = { 0 };
@@ -802,6 +829,9 @@ static int acpi_thermal_probe(struct platform_device *pdev)
 	if (!device)
 		return -ENODEV;
 
+	if (acpi_thermal_is_n1x_power_zone(device))
+		return -ENODEV;
+
 	tz = kzalloc_obj(struct acpi_thermal);
 	if (!tz)
 		return -ENOMEM;

---
base-commit: 7161004595a766697526af856704f9cebad77ff6
change-id: 20261224-acpi-thermal-skip-n1x-power-zones-e810a634dc00

Best regards,
--  
Peter Favrholdt <linux@how.dk>


