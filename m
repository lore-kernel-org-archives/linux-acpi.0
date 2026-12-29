Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798586264;
	b=p9A3Jb36Eu/UtLpa1PBC4h+NJgdFshHMrx1B1c8Pt2dsWFfWc5SPc4xU0bVdP3iBp6WO
	 IIHeRIp6ikYrI7cNTJfxmoJzmG3I9CKds7Dx7hwJmzNoIBxUoeq/Tjd8TNPYY8jwGYUWa
	 nJdahN65IDz9h9Jz0AAqeU9ggcw02RC9lRbF4nAiVxZ0gsopvPAeaMeXDOWyYX14NKlVj
	 gT5UCFd2SXWfWZ7LSxssXxzUEqaqaQepzS+eqSqVr55YpKd3AQfFWDeL1QYKa2loAZo04
	 kJ2R7j1X5Z6IWgqrjTTIWYDhVDGCFjInYkh8K1mMzUtcoXtWpun3mJVKQ45gfZMftHA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798586264;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=FzxgTtoUhM1mh3m7lntNuEGsRxedbiSWXRGlQqyw6l4=;
	b=LoAB7IiirIE4De5hhvxzljOszxpV757zG/rRBz+cqCoeS74lGXTJdG3ZKRvQn8pNrtHi
	 JQt1ZezM/jaHPrLa1bRRv3e/ytHAjJKSWNo25d+Wm6Hr3euK9wqY6wS7vOHIZU/F+c2ro
	 Xtf0NnsyVKpfeeU+TytN/ZTijj07ZM00fBh16PnLpfKTMatJwyWCJTP7XgSODJkhHHNDk
	 9DoXzzAgwHTWcs2IvAcE8PPpMJbkSe82NLFA/J1uQyOu/+FrhdLOn979wf0C8/aNlSDqq
	 ut16kZujtDMzeODU49Cukmpi7P9ZvNtzFB5eKr/pEHvICiOWlUq77oB9cCEY85e+mwA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IObfTgVW;
	arc=none smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AFE79606A335
	for <linux-acpi@vger.kernel.org>; Tue, 29 Dec 2026 23:17:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AFE79606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IObfTgVW
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4bdbc3dd062so46152555e9.0
        for <linux-acpi@vger.kernel.org>; Tue, 29 Dec 2026 15:17:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798586262; x=1799191062; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FzxgTtoUhM1mh3m7lntNuEGsRxedbiSWXRGlQqyw6l4=;
        b=IObfTgVWCfRlWjq5z0CaXhhGpsCQgrM3TA5BW4wtZywxEGD0H3SFKFEiAu+uQm10SM
         jvWnAzlmO3Pvvjt8J1PJZeqfo94DcmTHR12eBF/9VBpKaeVJhApJzGkcFP87Irk15bZT
         l3qRw4mY1pFreth78xTiRBV9PEqF63HhzTO8g0QkVSdfQQwcz3buFUils5FhZcixQnRA
         I+5Yp2YcpLTrMhBfcMIKqgm+j1M39m1aBvF3s/ECW4KHZotG4ioSxoCiQH5WZtVmUa4I
         bt3eL0O4sETmD7NayzqY2cAvlFwMkUwOFMPLG3CzY4uuNLTDL1iCnRKoqaUNeELVO/O8
         P+1w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798586262; x=1799191062;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=FzxgTtoUhM1mh3m7lntNuEGsRxedbiSWXRGlQqyw6l4=;
        b=jn9YUtsiwpZv/jC1QuLfvbK2PLXT5XuHxrP5/JBfvoWMUSKRSK/vk2KOx/THPEaQ8M
         SGPX12sFgp0pcB2/g9fmq2gkLvncFYzKQWCNI08/ScYkLRXIzfvvL+H1AZaskgiz4Vz8
         srd0ivcI75JNwDjWzKxL5TlSDuAIwgwotDwx0FM/fW+d/fU4u+CdqwcCHaP7uUuvQM5J
         qbu2WTo/mO8MZvUxlUYWF6MVVh1KUi5KTF5MxgGrobVg4OpAz5yyv1jkBqrRzJIwyLSr
         n/EZGh045/N/LpvETfn21TjDEExAGNlBdw/Pa3188YpyLMN0C8wzlWC/TL3KSxXN9J7r
         rxWw==
X-Gm-Message-State: AB4q+uFi7zm6q/zF+Y07j/atd02xGdoTUUDSEhmU9t307jbbAt91VG3u
	XVOsktPabDKJnTass9LiMdYFpPvuwUE0NbAW1l2o6GjO9UMXFmkeVAvS5lcOmQ==
X-Gm-Gg: AZFdTZegtBP9ytXF7GXyBgKvTYWrTP6DJEje6ND6VzWE2JuPEdZz+Iu+oH9KxvdvzL2
	ksDyuoqUObBMv+L1ALjssSNQnkLE2INhIb12/a7REOO+DcOyFgNpUexlkc+spODaR3Tz+0RidmO
	cpMNlOa+vjrmG1nuUTDmMKuSwAORQ0DB8nIIvvIYzvsANoX7vaXQKEAMKObHqU9Uo39usOKecoV
	wSlJRWB0zGxDB5btTOT+RuHbr3G35h88FVfqeVafu23p3eKW6AnTcWOs3mfonNohT3DxOalPAI9
	XcC1zgGaGH+WPTvjhlzb3dDoU+SmGo9QNUKnoAOkFfWdO49wkDPWRIJ2oZ2EwMkHbd+6vd93QpG
	8zurqqNNPZm2UPj4R1KSFrGvff5Vqa5h2EOsqxqDrOb0TmEDWAOyuzXNVGKsqwt5fcYm4w4Hr88
	d5Xz8ZR1M9dsJEmwxfZl3ehG6Bk35e8OXzXxagaz65XZZb4G+6QUALPlaJtGO+MaBa/sTOuoeqr
	NXIWv/0Lqj87zqN5S2/DR+hptgPlmB5RoFlsxoJPEMZCsilED/FiXRprnedN1DGNS/mufJlRak+
	yQO7aETUxIlObDPVURWSZUn/BShaCENZDU1KUW06XliDebAl5riucchRYpcWllAtxfK+csE6L7w
	9UfpHZxevDIz8W8RNb4cv7SrI/z5oYyxJ2u8lW6/Qu/jL4tCt6qB6QXLX
X-Received: by 2002:a05:600d:82e4:b0:4bd:a1a5:ec5e with SMTP id 5b1f17b1804b1-4bdcf8de21cmr389412155e9.29.1798586261967;
        Tue, 29 Dec 2026 15:17:41 -0800 (PST)
Received: from 1Z10 ([2a02:b123:8010:3806:90af:2475:93d7:991b])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae2f96d9sm1044406265e9.8.2026.12.29.15.17.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 15:17:41 -0800 (PST)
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
Subject: [PATCH v9 3/3] platform/x86: x86-android-tablets: Add Yoga Book haptics
Date: Wed, 30 Dec 2026 00:17:32 +0100
Message-ID: <20261229231729.1593026-8-mauriziocasciano7@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261229231729.1593026-5-mauriziocasciano7@gmail.com>
References: <20261229231729.1593026-5-mauriziocasciano7@gmail.com>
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

Match the X91F and X91L product names exactly as in the ACPI quirk
to avoid claiming addresses still owned by firmware on other models.

Register each actuator and its GPIO supplier in the board init hook.
Requiring every Cherryview controller or both I2C adapters would
prevent the fuel gauge on I2C1 from registering if one were missing.
Check the firmware UID because ACPI instance numbers can shift.
Serialize motor registration and removal with the DesignWare
controller driver. Take its device lock before looking up the
adapter or client so controller unbind cannot remove the same
client concurrently.

Yauhen Kharuzhy previously described the actuator wiring and client
names for the Yoga Book. Use the 1800 mV setting tested on the X91L
and leave the overdrive clamp at the driver default.

Suggested-by: Dmitry Torokhov <dmitry.torokhov@gmail.com>
Link: https://lore.kernel.org/r/20260611-x86-tablets-yogabook-v3-1-de407672e4df@gmail.com/
Link: https://lore.kernel.org/r/b92b6bf7-a4ad-4c72-82ba-d96a84f2b38a@kernel.org/
Signed-off-by: Maurizio Casciano <mauriziocasciano7@gmail.com>
---
I asked OpenAI Codex to simplify the board changes following review,
verify firmware assumptions and test in KVM and on an X91L. It
helped write the code, tests and descriptions and analyze traces.

 .../platform/x86/x86-android-tablets/core.c   |   8 +-
 .../platform/x86/x86-android-tablets/dmi.c    |  12 +-
 .../platform/x86/x86-android-tablets/lenovo.c | 142 ++++++++++++++++++
 .../x86-android-tablets/x86-android-tablets.h |   2 +
 4 files changed, 157 insertions(+), 7 deletions(-)

diff --git a/drivers/platform/x86/x86-android-tablets/core.c b/drivers/platform/x86/x86-android-tablets/core.c
index 54b75bdc60ff5..600a1b340d44b 100644
--- a/drivers/platform/x86/x86-android-tablets/core.c
+++ b/drivers/platform/x86/x86-android-tablets/core.c
@@ -389,8 +389,8 @@ static void gpio_secondary_unregister_node_group(void *data)
 	software_node_unregister_node_group(nodes);
 }
 
-static int gpio_secondary_fwnode_init(struct device *parent,
-				      const struct software_node * const *node_group)
+int x86_gpio_secondary_fwnode_init(struct device *parent,
+				   const struct software_node * const *node_group)
 {
 	const struct software_node *const *swnode;
 	struct fwnode_handle *fwnode;
@@ -507,14 +507,14 @@ static __init int x86_android_tablet_probe(struct platform_device *pdev)
 		break;
 	}
 
-	ret = gpio_secondary_fwnode_init(&pdev->dev, gpiochip_node_group);
+	ret = x86_gpio_secondary_fwnode_init(&pdev->dev, gpiochip_node_group);
 	if (ret) {
 		x86_android_tablet_remove(pdev);
 		return ret;
 	}
 
 	if (dev_info->has_crystalcove) {
-		ret = gpio_secondary_fwnode_init(&pdev->dev, crystalcove_gpiochip_node_group);
+		ret = x86_gpio_secondary_fwnode_init(&pdev->dev, crystalcove_gpiochip_node_group);
 		if (ret) {
 			x86_android_tablet_remove(pdev);
 			return ret;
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
index e45188094f030..3dfa6307d196d 100644
--- a/drivers/platform/x86/x86-android-tablets/lenovo.c
+++ b/drivers/platform/x86/x86-android-tablets/lenovo.c
@@ -10,9 +10,11 @@
 
 #define pr_fmt(fmt) KBUILD_MODNAME ": " fmt
 
+#include <linux/acpi.h>
 #include <linux/efi.h>
 #include <linux/gpio/machine.h>
 #include <linux/gpio/property.h>
+#include <linux/i2c.h>
 #include <linux/input-event-codes.h>
 #include <linux/mfd/arizona/pdata.h>
 #include <linux/mfd/arizona/registers.h>
@@ -26,6 +28,8 @@
 #include <linux/rmi.h>
 #include <linux/spi/spi.h>
 
+#include <dt-bindings/input/ti-drv260x.h>
+
 #include "shared-psy-info.h"
 #include "x86-android-tablets.h"
 
@@ -107,6 +111,30 @@ static const struct software_node lenovo_yb1_x90_hideep_ts_node = {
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
@@ -276,9 +304,123 @@ static const struct x86_i2c_client_info lenovo_yogabook_x91_i2c_clients[] __init
 	},
 };
 
+/* Keep each motor independent of the other GPIO controllers. */
+static const struct software_node * const lenovo_yb1_vibrator_gpios[][2] = {
+	{ &cherryview_gpiochip_nodes[0], NULL },
+	{ &cherryview_gpiochip_nodes[1], NULL },
+};
+
+static const struct x86_i2c_client_info lenovo_yb1_vibrators[] = {
+	{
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
+	},
+};
+
+static struct device *lenovo_yb1_controllers[ARRAY_SIZE(lenovo_yb1_vibrators)];
+
+/* A missing actuator adapter must not roll back the fuel gauge on I2C1. */
+static int __init lenovo_yb1_x91_init(struct device *dev)
+{
+	const struct x86_i2c_client_info *info;
+	struct i2c_adapter *adap;
+	struct i2c_client *client;
+	acpi_handle handle;
+	int i, ret;
+
+	for (i = 0; i < ARRAY_SIZE(lenovo_yb1_vibrators); i++) {
+		info = &lenovo_yb1_vibrators[i];
+		if (ACPI_FAILURE(acpi_get_handle(NULL, info->adapter_path, &handle)))
+			continue;
+
+		/* A missing controller can shift the INT33FF instance numbers. */
+		struct device *gpio __free(put_device) =
+			acpi_bus_find_device_by_name(lenovo_yb1_vibrator_gpios[i][0]->name);
+		if (!gpio || !acpi_dev_uid_match(to_acpi_device(gpio), i + 1))
+			continue;
+
+		ret = x86_gpio_secondary_fwnode_init(dev, lenovo_yb1_vibrator_gpios[i]);
+		if (ret) {
+			dev_warn(dev, "No enable GPIO for %s: %d\n",
+				 info->board_info.dev_name, ret);
+			continue;
+		}
+
+		struct device *controller __free(put_device) =
+			bus_find_device(&platform_bus_type, NULL, handle, device_match_acpi_handle);
+		if (!controller)
+			continue;
+
+		/* Controller removal waits for outstanding adapter references. */
+		guard(device)(controller);
+		adap = i2c_acpi_find_adapter_by_handle(handle);
+		if (!adap) {
+			dev_warn(dev, "No adapter for %s\n", info->board_info.dev_name);
+			continue;
+		}
+
+		if (adap->dev.parent != controller) {
+			put_device(&adap->dev);
+			continue;
+		}
+
+		client = i2c_new_client_device(adap, &info->board_info);
+		put_device(&adap->dev);
+		if (IS_ERR(client)) {
+			dev_warn(dev, "Failed to register %s: %pe\n",
+				 info->board_info.dev_name, client);
+			continue;
+		}
+
+		lenovo_yb1_controllers[i] = no_free_ptr(controller);
+	}
+
+	return 0;
+}
+
+static void lenovo_yb1_x91_exit(void)
+{
+	const struct software_node *node;
+	struct i2c_client *client;
+	int i;
+
+	for (i = 0; i < ARRAY_SIZE(lenovo_yb1_vibrators); i++) {
+		struct device *controller __free(put_device) = lenovo_yb1_controllers[i];
+
+		if (!controller)
+			continue;
+
+		lenovo_yb1_controllers[i] = NULL;
+
+		/* The controller may already have unregistered its clients. */
+		guard(device)(controller);
+		node = lenovo_yb1_vibrators[i].board_info.swnode;
+		client = i2c_find_device_by_fwnode(software_node_fwnode(node));
+		if (client) {
+			i2c_unregister_device(client);
+			put_device(&client->dev);
+		}
+	}
+}
+
 const struct x86_dev_info lenovo_yogabook_x91_info __initconst = {
 	.i2c_client_info = lenovo_yogabook_x91_i2c_clients,
 	.i2c_client_count = ARRAY_SIZE(lenovo_yogabook_x91_i2c_clients),
+	.init = lenovo_yb1_x91_init,
+	.exit = lenovo_yb1_x91_exit,
 };
 
 /* Lenovo Yoga Tablet 2 1050F/L's Android factory image has everything hardcoded */
diff --git a/drivers/platform/x86/x86-android-tablets/x86-android-tablets.h b/drivers/platform/x86/x86-android-tablets/x86-android-tablets.h
index 6e6534f8fa6cb..3e8143a321955 100644
--- a/drivers/platform/x86/x86-android-tablets/x86-android-tablets.h
+++ b/drivers/platform/x86/x86-android-tablets/x86-android-tablets.h
@@ -104,6 +104,8 @@ int x86_android_tablet_get_gpiod(const char *chip, int pin, const char *con_id,
 				 bool active_low, enum gpiod_flags dflags,
 				 struct gpio_desc **desc);
 int x86_acpi_irq_helper_get(const struct x86_acpi_irq_data *data);
+int x86_gpio_secondary_fwnode_init(struct device *parent,
+				   const struct software_node * const *node_group);
 
 /* Software nodes representing GPIO chips used by various tablets */
 extern const struct software_node baytrail_gpiochip_nodes[];
