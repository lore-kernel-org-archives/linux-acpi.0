Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797811307;
	b=JnkhGx5K8sYcTaa5ZDXJE3Sd+XeYQwVwrhfaJkkGyhxFdFBVOdMXIbZ+qqeGa2MmCR6i
	 +soTPr0vKHni2a+JKG1jMzs/M3XKzhEt64HDXt/EE0TRoNI6DoOeXAxkUZKGb9NcDykba
	 Uu8xU+vn3+MmQQuHIrdOpK0P+gAfsaGOFCtJcue50nnbJ8KReR1IK6FsW7nC6VAHUVc9r
	 ZoCHFqID+TlLUp/36bo9NNLogctINO5FVcN+f5lR64USvavTPrrFe7+HzQ2FWafTFkYkN
	 w4FXZnRMBV5gqUK+lcliiSkWB4AX1y5l8VyS98hHOMZ9ZTw5/0Yvpu3ekmJFal2XakQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797811307;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=zqUGZi++R0/T3grUHPBhVBfg9g17RQlcaHkzp2ex+5g=;
	b=f8U0mjrBhuPuUx16Cx0aSrU3bAPrPUBaU7qhYalbKURepG3xlJLTWsSYR6gtXLdsx6sc
	 w8lYyLRI3sbMzUhwgkLakQtVN89Kp6n94GH1M1U7RoOslACO4fsOYnjTA1KCvh3zkOT7b
	 +fqI87TF9niMbMv4OoRmM6iEHBmDgzK7sWomrDXEweNZqK6tbpwECFaj3A9v2X4AOCHOj
	 dQ7xcj3oqWAF2q/mghGZ8xEfpE1ebNEep0bKNqq7njwTM9grsyQWCZebIaH+41SA4G1mG
	 OaR0bOGeQjdDIhy/aaZAv5Rdg29XkvP2M/YLGSCi+xuc3+XyFOLp/NRlgcbKVhvD4wg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=l7bD1O97;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 08EA8606A32F;
	Mon, 21 Dec 2026 00:01:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=l7bD1O97
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797811306;
	b=o7mtwWh0uHGXmDrsvIqdQCKTfM1obr3u6j7buP/xKlwjavhNOKAm1zRcB5R46wRrnoKk
	 e061HqMq6ROrCv0IpTNgAIMfnngadu++a0feEAEq5V42OfstGD2uX5QGL65nZo9lx8981
	 lDb2iVQQ9m2bbAI85Qg//yRJvO1XGJlxc5aLIa9L1PeeRHHtmdMgs4VVzgaj0f2y9R8Xz
	 W3w48X7zzHsTzYNeUHk3pdCSkHR8IBDPw7MnDAAe/x3hvx2y1jDgEbSVnoA3sUM5Qjmrf
	 68lHiOZpHMGGQhVOq5eGt2u0aDb52FX2oHv+1Q2mEOzBhfXS5bOedlmztKEjKmbO3bg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797811306;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=zqUGZi++R0/T3grUHPBhVBfg9g17RQlcaHkzp2ex+5g=;
	b=bGXfF84Ts1k9oWQ0wXmA9inGUvbh/KxJqO+qW9F4R09q1DAdltZFwXtqnIafa7W+YtCU
	 CoqDDKqVQNojtQqIgZ/Si/zize2B7zY5WwFh0q3YR8h4eYO/RZjzOFNcCoK7NbdlkRWon
	 tNtfLQVupMWHy4nvqG/eLsqWORpxEdZ2o/PQsKnHpFBhXkOPLx58TTX0VDVXY5EeEkUvL
	 uuBz9JLaqAKzQe3rx+fyvefvW78YSxRfLMTJxb4THTEl9UtmMIyzWlTszagrvbq/HVGI+
	 wKM63s6Pymlekdf+SBqLpJ8i4fSn4KlwYgI3nDJkljGCLwLxFkySYKGqy+4c+O30A0A==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 1E0281F000D9;
	Mon, 21 Dec 2026 00:01:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797811306;
	bh=zqUGZi++R0/T3grUHPBhVBfg9g17RQlcaHkzp2ex+5g=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=l7bD1O97M4OiJ7aOa939XT4j8mYms2GBNWfRLhWoMFuoz+Yn9Xy/eXWXrKgvgvjI5
	 Rv6JSpQgU2pzLxbyOdo4iPeVFc8Fsx1ZC026hen0L61gQypnJR+Tba4+4CxfxZeiM+
	 Ht6M6oe6l9hIGGUX8rZeBpJ6mBb84weBVTtGQzyFNKLPgxTdoK6YCs8UajDKXvRylC
	 y/Xuv9048AGk5Q7FP+87l+FagZHaHTuL5KzDHkFgVRdKdenWhiFDP5bsyxWj4wZtJC
	 tx3Lz3QpJlaYxzgZUpIo9aPzeyCFgJxoOcvIrOeGhaF4NusdNH4n/2v7tpnvo3VO54
	 XiOe3AGIch6EQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 643F055E26;
	Mon, 21 Dec 2026 00:01:45 +0000 (UTC)
From: Alex Knop via B4 Relay <devnull+alexknoptech.protonmail.com@kernel.org>
Date: Sun, 20 Dec 2026 19:01:38 -0500
Subject: [PATCH] ACPI: video: Fix dark panel after cold boot on Razer Blade
 15 (2022)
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
Message-Id: <20261220-master-v1-1-211a0831e907@protonmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/6tWKk4tykwtVrJSqFYqSi3LLM7MzwNyDHUUlJIzE
 vPSU3UzU4B8JSMDIzNDIyMD3dzE4pLUIl2z1JQUS6PEZFMLE1MloOKCotS0zAqwQdGxtbUAe/j
 fL1gAAAA=
X-Change-ID: 20261220-master-6edd92ac5845
To: "Rafael J. Wysocki" <rafael@kernel.org>, Len Brown <lenb@kernel.org>
Cc: linux-acpi@vger.kernel.org, platform-driver-x86@vger.kernel.org, 
 ddadap@nvidia.com, Alex Knop <alexknoptech@protonmail.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=openpgp-sha256; l=5022;
 i=alexknoptech@protonmail.com; h=from:subject:message-id;
 bh=4jp6hSckmIQq1tBvS2HvFPpaU+g30NCvwVN/eDV9tUE=;
 b=owGbwMvMwCVWdqXVolfr9V7G02pJDNkaOZmqcyVtly9itODTDGZ2fnBkg+EW81kTe1cLOsqHb
 WfQv8TeUcrCIMbFICumyPLmx0vmNxbeW3mc7l2HmcPKBDKEgYtTACaSf5rhN+uf82VVDQfbfe+t
 fNwjJMcgyVW5aWnvT5uzk7ojWUSmb2RkmJfsKrom+MSZpuYPd+/zb3uT8P7bbWO1K5tb41t4tny
 YxwMA
X-Developer-Key: i=alexknoptech@protonmail.com; a=openpgp;
 fpr=ECF8E903EC384BB50C42DED776D485388D2AEBBD
X-Endpoint-Received: by B4 Relay for alexknoptech@protonmail.com/default
 with auth_id=1945
X-Original-From: Alex Knop <alexknoptech@protonmail.com>
Reply-To: alexknoptech@protonmail.com
Content-Transfer-Encoding: 7bit

From: Alex Knop <alexknoptech@protonmail.com>

On the Razer Blade 15 (2022) the internal panel goes dark during early
boot after a cold boot, as soon as the GPU driver loads, and stays dark
until userspace (systemd-backlight) restores a brightness level. With
i915 in the initramfs this hides the LUKS passphrase prompt. Warm
reboots are not affected.

The cause is the firmware's WMI brightness method (\_SB.PC00.AWMI.WMAA).
Querying the brightness source, which nvidia_wmi_ec_supported() does on
the first acpi_video_get_backlight_type() call, is not side-effect free:
the GET also switches the EC to EC brightness control:

    Case (0x02)
    {
        If ((MODF == Zero))
        {
            \_SB.PC00.LPCB.EC0.SCPS |= 0x40
            Return (0x02)
        }

After a cold boot the EC brightness level (EC0.PWMV) is still 0 at this
point, so the backlight turns off. After a warm reboot the EC keeps its
mode and level from the previous boot, so nothing visible happens.

Add a DMI quirk which, once the source query has reported EC control,
sets the EC brightness level to the maximum if it reads back as 0.
Userspace still restores its saved brightness level later as before.

Signed-off-by: Alex Knop <alexknoptech@protonmail.com>
---
Tested on a Razer Blade 15 (2022), BIOS 2.06, with a Fedora 7.3.9
kernel. The LUKS prompt is visible after cold boots, and the EC level
is still restored by systemd-backlight afterwards. ACPI dump and boot
logs available on request.
---
 drivers/acpi/video_detect.c | 71 ++++++++++++++++++++++++++++++++++++++++++++-
 1 file changed, 70 insertions(+), 1 deletion(-)

diff --git a/drivers/acpi/video_detect.c b/drivers/acpi/video_detect.c
index 2050b8ff5..6049a07d8 100644
--- a/drivers/acpi/video_detect.c
+++ b/drivers/acpi/video_detect.c
@@ -77,6 +77,49 @@ find_video(acpi_handle handle, u32 lvl, void *context, void **rv)
 	return AE_OK;
 }
 
+static bool nvidia_wmi_ec_init_level;
+
+static acpi_status nvidia_wmi_ec_level_call(enum wmi_brightness_mode mode,
+					    u32 val, u32 *ret)
+{
+	struct wmi_brightness_args args = {
+		.mode = mode,
+		.val = val,
+	};
+	struct acpi_buffer buf = { (acpi_size)sizeof(args), &args };
+	acpi_status status;
+
+	status = wmi_evaluate_method(WMI_BRIGHTNESS_GUID, 0,
+				     WMI_BRIGHTNESS_METHOD_LEVEL, &buf, &buf);
+	if (ACPI_SUCCESS(status) && ret)
+		*ret = args.ret;
+
+	return status;
+}
+
+/*
+ * On some models querying the brightness source switches the EC to EC
+ * brightness control, while after a cold boot the EC brightness level is
+ * still 0. This turns the panel backlight off until userspace restores a
+ * brightness level, hiding early boot output such as a disk unlock prompt.
+ * Set the level to the maximum when it is 0, as the backlight was on before.
+ */
+static void nvidia_wmi_ec_set_initial_level(void)
+{
+	u32 level, max;
+
+	if (ACPI_FAILURE(nvidia_wmi_ec_level_call(WMI_BRIGHTNESS_MODE_GET, 0,
+						  &level)) || level)
+		return;
+
+	if (ACPI_FAILURE(nvidia_wmi_ec_level_call(WMI_BRIGHTNESS_MODE_GET_MAX_LEVEL,
+						  0, &max)) || !max)
+		return;
+
+	pr_info("ACPI: video: EC backlight level is 0, setting it to %u\n", max);
+	nvidia_wmi_ec_level_call(WMI_BRIGHTNESS_MODE_SET, max, NULL);
+}
+
 static bool nvidia_wmi_ec_supported(void)
 {
 	struct wmi_brightness_args args = {
@@ -96,7 +139,13 @@ static bool nvidia_wmi_ec_supported(void)
 	 * If brightness is handled by the EC then nvidia-wmi-ec-backlight
 	 * should be used, else the GPU driver(s) should be used.
 	 */
-	return args.ret == WMI_BRIGHTNESS_SOURCE_EC;
+	if (args.ret != WMI_BRIGHTNESS_SOURCE_EC)
+		return false;
+
+	if (nvidia_wmi_ec_init_level)
+		nvidia_wmi_ec_set_initial_level();
+
+	return true;
 }
 
 /* Force to use vendor driver when the ACPI device is known to be
@@ -119,6 +168,12 @@ static int video_detect_force_native(const struct dmi_system_id *d)
 	return 0;
 }
 
+static int video_detect_nvidia_wmi_ec_init_level(const struct dmi_system_id *d)
+{
+	nvidia_wmi_ec_init_level = true;
+	return 0;
+}
+
 static int video_detect_portege_r100(const struct dmi_system_id *d)
 {
 	struct pci_dev *dev;
@@ -884,6 +939,20 @@ static const struct dmi_system_id video_detect_dmi_table[] = {
 		},
 	},
 
+	/*
+	 * Models where querying the nvidia-wmi-ec brightness source switches
+	 * the EC to EC brightness control while the EC level is still 0 after
+	 * a cold boot, turning the backlight off.
+	 */
+	{
+	 .callback = video_detect_nvidia_wmi_ec_init_level,
+	 /* Razer Blade 15 (2022) */
+	 .matches = {
+		DMI_MATCH(DMI_SYS_VENDOR, "Razer"),
+		DMI_MATCH(DMI_PRODUCT_NAME, "RZ09-0421"),
+		},
+	},
+
 	/*
 	 * Models which have nvidia-ec-wmi support, but should not use it.
 	 * Note this indicates a likely firmware bug on these models and should

---
base-commit: 87b69755cfd30f028f8f8822a7f1ea88036f7d88
change-id: 20261220-master-6edd92ac5845

Best regards,
-- 
Alex Knop <alexknoptech@protonmail.com>


