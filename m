Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798571704;
	b=b40B+ymE2U0yHVTwqpRLwkzwq5kgc6+DsJFGr8+6DwDCzgIsXX5OACMq96AUz5D7YySI
	 GaJLyKwwmjuX0lLeVTZ6paOiKdUeslbi0s6rHCy51iripCV497oU8s1aab9iTYUa0pVIc
	 zrNyQTQdBBliS1JsZo/gjsoVUrNyVwdi2HGxgf202Gfd8nFBarWwr2VRhgrLVumbfMx2+
	 LrMhf47i5PfX0FLryCz0uOTSRpSwPHmS0fvtv/r746tNgQA/Gf4u/DK6CTWEE1Kbq6Pj7
	 tqewKiFLZd7zHTcF1EKTjRa+zVq1WeGVudbmXgGDXQfROtWGW0HY1N30kgpwisrvPEg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798571704;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=NXju0y8CPFR+PMSP++ugakfTDexuyCQHbLTLWj36TlY=;
	b=XQVNmUFNfSE/m2c5rigAzQGy16QMNdw7NxxZ3tm6J1yQFgi58em88pHgcRBLF5htwik0
	 CG6iiFoR/N3KUMi3KO0s7LtqylJKxnyZpYKAsG0CAofUWBCDQ77xowJD5oMF7SAZDraje
	 ++GhpDeNFaKHHTc6kBqrQ+5nAS9sO5zf5unhbeOTySodGtHA19fecO213T6U6wSAihKU6
	 yK0k5gQvegIh1cvlpbMsntN2lznVBJ1tQhibi5E1Vu9WhWjn/AcjDcw2oU1En0t+jXa3q
	 ZgysDGyr1LURo4atgbJJGfmR4wdjvZ1hkkWuNjLrbH8Q/XPj9yccjlVJFqq1J7mgdBg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cZvTgWGH;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3047A606A31F;
	Tue, 29 Dec 2026 19:15:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cZvTgWGH
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798571703;
	b=eTUh5kTwWlhAQ0FVHfyJyeq1wq9sDCYWClWD790McHuzJJEHCEn4RjXIDh1nsJPYvMXy
	 q6TPsnAZGHlT1SB5erFCmtP5hDlyyazJZfcZndvVTUlDGq+qL3HMQ6LbWc81FBKQSzfnU
	 tflzGb4DNBWQamNdT/Iim8bX62Ga6xFU62h3w56aVUxDBZZPOJkWOGUek0t62HlOyB8eb
	 BiOppefLlJcwsZxOnNc+Z/DMFps3f3zkpQhBSARej4JbZg+qLu1EI+XO4u0Km8N9PFR49
	 hEF3tnEEAISydUXF64yWe+20xzT3j2B2MmD/RZmzFSGazROLGdPfnUhdkbHKz9wcyTQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798571703;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=NXju0y8CPFR+PMSP++ugakfTDexuyCQHbLTLWj36TlY=;
	b=nCcQ7H1EEZRglM/gHby718kTDuElF2F18mdvHyWwWk9Memkv8p/XVqXqIyJX79jN+Tum
	 IJWpmzRuBwOMCQLrPYf5kznrXnfGJZz7wW0RuYsNzeIZ4iI4rnfA2mn1c8ElScG0xMp8B
	 fi+zBNmKPBVGEmfoMdz/c9jYILdoYDEwJLrTE1nEtS0n/1nZ4InW5QhH5R3BQFBc5Cfm7
	 IBVvwiH/GCImubTndCWy9ui0SkyiXt4sJY2UrtYPNTXnU8TTF+8nt2ph+nnnhnv7e/CNM
	 bE576HnJ87wmyGwq5AiNxjnqYhE0uBsBknpBO2l0ldi1kb3DfT54cnCczsalcR+jn8g==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id F2FA91F000D9;
	Tue, 29 Dec 2026 19:15:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798571703;
	bh=NXju0y8CPFR+PMSP++ugakfTDexuyCQHbLTLWj36TlY=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=cZvTgWGHINNGp4w/o41ws54QuYmDXHJ4P9jX9mM4UUMToPplIhLLmWeMXMoPg641M
	 Q38mGhBPhggek1D4Nz7/7tBf5F1GW5ob3zIyARPXnxqjUFC0zE8WD9QYnP40dGCix1
	 V+9K2DBKK4DGysu2G9o4dZkZ7jEllPirWulCapwAzRHIMK0+6rXAbP38M92OcS5T9a
	 LbdiuTqqpFGVGPP6nIvG0F9c7WSw0Z0uexR5O42v9DW/pn9uId7RxkMdlEOBXURG61
	 9arOgBEeGjtxUPl0tLBX4CF0PvwnyKCnOxJcMMtV4sp9zc9jCWXAtueIchYxJovjC/
	 Lrzlts2CWQRPQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 3236F58870;
	Tue, 29 Dec 2026 19:15:02 +0000 (UTC)
From: Alex Knop via B4 Relay <devnull+alexknoptech.protonmail.com@kernel.org>
Date: Tue, 29 Dec 2026 14:14:52 -0500
Subject: [PATCH v2] ACPI: video: Use native backlight on Razer Blade 15
 (2022)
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
Message-Id: <20261229-master-v2-1-b9c4c4f0c6a9@protonmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/2XMQQrCMBCF4auUWRvJjLa2rryHdBGS0Q7YpiQhK
 CV3N3br8n88vg0iB+EI12aDwFmi+KUGHRqwk1merMTVBtLUIZFWs4mJg+rYuYGMbftzC/W8Bn7
 Ie4fuY+1JYvLhs7sZf+sfkVGhIkSj+xPyoC+3Nfjkl9nI62j9DGMp5QslRib2oQAAAA==
X-Change-ID: 20261220-master-6edd92ac5845
To: "Rafael J. Wysocki" <rafael@kernel.org>, Len Brown <lenb@kernel.org>, 
 Hans de Goede <hansg@kernel.org>, 
 =?utf-8?q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>
Cc: Daniel Dadap <ddadap@nvidia.com>, platform-driver-x86@vger.kernel.org, 
 linux-acpi@vger.kernel.org, Alex Knop <alexknoptech@protonmail.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=openpgp-sha256; l=9159;
 i=alexknoptech@protonmail.com; h=from:subject:message-id;
 bh=6yyaO7PMRfTDc9dXGlvwwApqn2l5n9nUqfa9jMuxJNg=;
 b=owGbwMvMwCVWdqXVolfr9V7G02pJDNkmbFs/ffNJZp23MrgxWiqK7chc2R9Ce5e/3Xrpfwa3y
 IHXzx0edpSyMIhxMciKKbK8+fGS+Y2F91Yep3vXYeawMoEMYeDiFICJNBkz/HdufBKo90BzxreY
 ZI2Xsnc5yxKcGb61NqjWuuZIbOdTusHI8P7Xqqv/7Sb3dYYuKLMwWMhfbT2da96T+2uXnvB+5Hl
 hGTMA
X-Developer-Key: i=alexknoptech@protonmail.com; a=openpgp;
 fpr=ECF8E903EC384BB50C42DED776D485388D2AEBBD
X-Endpoint-Received: by B4 Relay for alexknoptech@protonmail.com/default
 with auth_id=1945
X-Original-From: Alex Knop <alexknoptech@protonmail.com>
Reply-To: alexknoptech@protonmail.com
Content-Transfer-Encoding: 7bit

From: Alex Knop <alexknoptech@protonmail.com>

The Razer Blade 15 (2022) has a BIOS setting to drive the internal panel
from either the Intel iGPU (hybrid mode) or the NVIDIA dGPU (discrete
mode). Its firmware implements the nvidia-wmi-ec brightness interface,
and the backlight type detection selects nvidia-wmi-ec-backlight in both
modes. That causes two problems:

 - In hybrid mode the panel goes dark during early boot after a cold
   boot, as soon as the GPU driver loads, and stays dark until userspace
   (systemd-backlight) restores a brightness level. With i915 in the
   initramfs this hides the LUKS passphrase prompt. Warm reboots are not
   affected.

 - In discrete mode the EC brightness level has no effect on the panel,
   so brightness control does not work at all.

Both come from the firmware's WMI brightness method
(\_SB.PC00.AWMI.WMAA). Querying the brightness source, which
nvidia_wmi_ec_supported() does on the first
acpi_video_get_backlight_type() call, is not side-effect free and always
reports EC control, whatever the BIOS GPU mode:

    Case (0x02)
    {
        If ((MODF == Zero))
        {
            \_SB.PC00.LPCB.EC0.SCPS |= 0x40
            Return (0x02)
        }

After a cold boot the EC brightness level is still 0 at this point, so
switching to EC control turns the backlight off. The EC keeps its mode
and level over a warm reboot, which is why only cold boots are affected.

The native backlight works in both modes: intel_backlight in hybrid mode
and the NVIDIA driver's backlight in discrete mode. Add a DMI quirk which
selects the native backlight and, instead of querying the brightness
source, sets it to GPU. Setting the source also clears EC control left
enabled by another OS before a warm reboot. Passing
acpi_backlight=nvidia_wmi_ec still queries the source as before.

Move the WMI brightness method call into a static inline helper in the
nvidia-wmi-ec-backlight header, shared by the source get and set calls,
and define pr_fmt for video_detect.c.

Tested on a Razer Blade 15 (RZ09-0421, BIOS 2.06): cold boots in hybrid
and discrete mode, and warm reboots from and to Windows in hybrid mode.
The panel stays lit through early boot, and brightness control works in
both modes and in Windows.

Suggested-by: Daniel Dadap <ddadap@nvidia.com>
Signed-off-by: Alex Knop <alexknoptech@protonmail.com>
---
Tested on a Razer Blade 15 (2022), BIOS 2.06, with a Fedora 7.3.11
kernel, with cold boots in hybrid and discrete GPU mode and warm
reboots to and from Windows. ACPI dump and boot logs available on
request.
---
Changes in v2:
- Instead of setting the EC brightness level when it reads 0 after the
  source query, select the native backlight and set the brightness
  source to GPU instead of querying it (suggested by Daniel Dadap). This
  also fixes brightness control in discrete GPU mode, where the EC level
  has no effect.
- Drop the video.nvidia_wmi_ec_initial_level parameter
- Move the WMI call into a static inline helper in the
  nvidia-wmi-ec-backlight header (Daniel Dadap)
- Define pr_fmt as "ACPI: video: " (Daniel Dadap)
- New subject; v1 was "ACPI: video: Fix dark panel after cold boot on
  Razer Blade 15 (2022)"
- Link to v1: https://lore.kernel.org/r/20261220-master-v1-1-211a0831e907@protonmail.com
---
 drivers/acpi/video_detect.c                        | 64 ++++++++++++++++++----
 .../platform_data/x86/nvidia-wmi-ec-backlight.h    | 33 +++++++++++
 2 files changed, 86 insertions(+), 11 deletions(-)

diff --git a/drivers/acpi/video_detect.c b/drivers/acpi/video_detect.c
index 2050b8ff5..53246085a 100644
--- a/drivers/acpi/video_detect.c
+++ b/drivers/acpi/video_detect.c
@@ -26,6 +26,8 @@
  * always return acpi_backlight_vendor.
  */
 
+#define pr_fmt(fmt) "ACPI: video: " fmt
+
 #include <linux/export.h>
 #include <linux/acpi.h>
 #include <linux/apple-gmux.h>
@@ -77,26 +79,41 @@ find_video(acpi_handle handle, u32 lvl, void *context, void **rv)
 	return AE_OK;
 }
 
-static bool nvidia_wmi_ec_supported(void)
+/*
+ * On some models the firmware's brightness source query is not side-effect
+ * free: it switches the EC to EC brightness control and reports EC control
+ * regardless of the GPU mode set in the BIOS. Instead of querying it, tell the
+ * firmware that the GPU controls the backlight, so the native GPU backlight
+ * (selected by the DMI quirk) controls the panel.
+ */
+static bool nvidia_wmi_ec_use_gpu;
+
+static void nvidia_wmi_ec_set_gpu_source(void)
 {
-	struct wmi_brightness_args args = {
-		.mode = WMI_BRIGHTNESS_MODE_GET,
-		.val = 0,
-		.ret = 0,
-	};
-	struct acpi_buffer buf = { (acpi_size)sizeof(args), &args };
 	acpi_status status;
 
-	status = wmi_evaluate_method(WMI_BRIGHTNESS_GUID, 0,
-				     WMI_BRIGHTNESS_METHOD_SOURCE, &buf, &buf);
+	status = nvidia_wmi_ec_brightness_call(WMI_BRIGHTNESS_METHOD_SOURCE,
+					       WMI_BRIGHTNESS_MODE_SET,
+					       WMI_BRIGHTNESS_SOURCE_GPU, NULL);
 	if (ACPI_FAILURE(status))
+		pr_warn("Failed to set the EC brightness source to GPU: %s\n",
+			acpi_format_exception(status));
+}
+
+static bool nvidia_wmi_ec_supported(void)
+{
+	u32 source;
+
+	if (ACPI_FAILURE(nvidia_wmi_ec_brightness_call(WMI_BRIGHTNESS_METHOD_SOURCE,
+						       WMI_BRIGHTNESS_MODE_GET,
+						       0, &source)))
 		return false;
 
 	/*
 	 * If brightness is handled by the EC then nvidia-wmi-ec-backlight
 	 * should be used, else the GPU driver(s) should be used.
 	 */
-	return args.ret == WMI_BRIGHTNESS_SOURCE_EC;
+	return source == WMI_BRIGHTNESS_SOURCE_EC;
 }
 
 /* Force to use vendor driver when the ACPI device is known to be
@@ -119,6 +136,13 @@ static int video_detect_force_native(const struct dmi_system_id *d)
 	return 0;
 }
 
+static int video_detect_nvidia_wmi_ec_use_gpu(const struct dmi_system_id *d)
+{
+	nvidia_wmi_ec_use_gpu = true;
+	acpi_backlight_dmi = acpi_backlight_native;
+	return 0;
+}
+
 static int video_detect_portege_r100(const struct dmi_system_id *d)
 {
 	struct pci_dev *dev;
@@ -884,6 +908,20 @@ static const struct dmi_system_id video_detect_dmi_table[] = {
 		},
 	},
 
+	/*
+	 * Models where querying the nvidia-wmi-ec brightness source switches
+	 * the EC to EC brightness control, and reports EC control even when
+	 * the panel is driven by a GPU whose native backlight should be used.
+	 */
+	{
+	 .callback = video_detect_nvidia_wmi_ec_use_gpu,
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
@@ -1026,7 +1064,11 @@ enum acpi_backlight_type __acpi_video_get_backlight_type(bool native, bool *auto
 		acpi_walk_namespace(ACPI_TYPE_DEVICE, ACPI_ROOT_OBJECT,
 				    ACPI_UINT32_MAX, find_video, NULL,
 				    &video_caps, NULL);
-		nvidia_wmi_ec_present = nvidia_wmi_ec_supported();
+		if (nvidia_wmi_ec_use_gpu &&
+		    acpi_backlight_cmdline != acpi_backlight_nvidia_wmi_ec)
+			nvidia_wmi_ec_set_gpu_source();
+		else
+			nvidia_wmi_ec_present = nvidia_wmi_ec_supported();
 		apple_gmux_present = apple_gmux_detect(NULL, NULL);
 		dell_uart_present = acpi_dev_present("DELL0501", NULL, -1);
 		init_done = true;
diff --git a/include/linux/platform_data/x86/nvidia-wmi-ec-backlight.h b/include/linux/platform_data/x86/nvidia-wmi-ec-backlight.h
index 23d601302..245cab86d 100644
--- a/include/linux/platform_data/x86/nvidia-wmi-ec-backlight.h
+++ b/include/linux/platform_data/x86/nvidia-wmi-ec-backlight.h
@@ -6,6 +6,9 @@
 #ifndef __PLATFORM_DATA_X86_NVIDIA_WMI_EC_BACKLIGHT_H
 #define __PLATFORM_DATA_X86_NVIDIA_WMI_EC_BACKLIGHT_H
 
+#include <linux/acpi.h>
+#include <linux/types.h>
+
 #define WMI_BRIGHTNESS_GUID "603E9613-EF25-4338-A3D0-C46177516DB7"
 
 /**
@@ -73,4 +76,34 @@ struct wmi_brightness_args {
 	u32 ignored[3];
 };
 
+/**
+ * nvidia_wmi_ec_brightness_call() - evaluate a WMI brightness method
+ * @method: the WMI method to call
+ * @mode:   the operation to perform on the method
+ * @val:    the value to write, for set operations
+ * @ret:    where to store the returned value, may be NULL
+ *
+ * For callers without a struct wmi_device, such as the ACPI video backlight
+ * type detection code.
+ *
+ * Return: the ACPI status of the method evaluation.
+ */
+static inline acpi_status
+nvidia_wmi_ec_brightness_call(enum wmi_brightness_method method,
+			      enum wmi_brightness_mode mode, u32 val, u32 *ret)
+{
+	struct wmi_brightness_args args = {
+		.mode = mode,
+		.val = val,
+	};
+	struct acpi_buffer buf = { (acpi_size)sizeof(args), &args };
+	acpi_status status;
+
+	status = wmi_evaluate_method(WMI_BRIGHTNESS_GUID, 0, method, &buf, &buf);
+	if (ACPI_SUCCESS(status) && ret)
+		*ret = args.ret;
+
+	return status;
+}
+
 #endif

---
base-commit: 87b69755cfd30f028f8f8822a7f1ea88036f7d88
change-id: 20261220-master-6edd92ac5845

Best regards,
-- 
Alex Knop <alexknoptech@protonmail.com>


