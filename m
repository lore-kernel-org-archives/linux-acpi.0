Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=69.72.42.10
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796698830;
	b=Rg0KIOW1+m+0vcArLfMXf9jKqvOZI8YApNSSlNSVuCy/LHAqJxBnVQHZNuIm3EWcreEd
	 BM75PzGRqw9VaXYdsqjCrn6NVO3WTalV/7xX60nXaWFMEh78hLQyP85KM/m3sFaxjjaIQ
	 bS4H5wLiyUtmKTwKZwuD2kxOUPdHHkiJ3X83kf17VN4BVIfqG3Z1K55tnqcabKvP/A2lG
	 ewA/Fkoa4e/DOSAFaGJexhp2dqgSVG9Aztt/kbTiwRisvBzJreGDI3xRUgX3J9X0B/C9L
	 HWPrBHvu+PfvGneQ3Yvd9Tc7ypF8KJzzuZ+cLNTQThI3a3CtP2NmdoKGnvpJk6fzbOQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796698830;
	h=DMARC-Filter:DKIM-Signature:X-Mailgun-Sid:Received:
	 X-Mailgun-Sending-Ip:Sender:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=f9Ehe7GIv/LkPEioFp3G7eR+cBRT13hIjQc6vGo3j50=;
	b=AlZCyENjPKYjmzs9yu1LUGxdA1RbmQi9XE+tiGXYhvFh58UigFbkrzaqnZ/tew59u5FA
	 VbQJcciyym0zxwrR0ndXc3e7zE4zPLgK21vfUmPcMljIiM4gW8BYNC05qV8j2JWRx4eSy
	 zCmsrju0W/skuxFRcFP12chq0HUsr7+K0Z1KfShrVVQmbugxPXyeLFo2xQsTSbuXM1LfR
	 TCBHSgrJJeediJLzuhptpXuUDEdC3c86pDofwpm+6AW2XUXyPRhuBua+OjmzaW9upEes9
	 zJnnSEcyLolNB0x1kBpfSewM9p9OvMwG9AN7IwcIb9DqHEh45AyqyfCSAxM0lsC4RXw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=elijahmock.com;
	spf=pass smtp.mailfrom=elijahmock.com;
	dkim=pass header.d=elijahmock.com header.i=@elijahmock.com header.a=rsa-sha256 header.s=k1 header.b=0QwqmU60;
	arc=none smtp.remote-ip=69.72.42.10
Received: from v510.v51e342bd.use4.send.mailgun.net (v510.v51e342bd.use4.send.mailgun.net [69.72.42.10])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES128-GCM-SHA256 (128/128 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 21DA9606A31D
	for <linux-acpi@vger.kernel.org>; Tue,  8 Dec 2026 03:00:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 21DA9606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=elijahmock.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=elijahmock.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=elijahmock.com header.i=@elijahmock.com header.a=rsa-sha256 header.s=k1 header.b=0QwqmU60
DKIM-Signature: a=rsa-sha256; v=1; c=relaxed/relaxed; d=elijahmock.com; q=dns/txt; s=k1; t=1796698828; x=1796706028;
 h=Content-Transfer-Encoding: MIME-Version: Message-ID: Date: Subject: Subject: Cc: To: To: From: From: Sender: Sender;
 bh=f9Ehe7GIv/LkPEioFp3G7eR+cBRT13hIjQc6vGo3j50=;
 b=0QwqmU60uKKKyJvDJV6GCi7yUP2HE6h7rQuIvyQcZqnPkikcOjVL8LfL0w5/cjEyGU9oN5NvdrTKsPaqPoCPSaqa8kNiEuQXSewusKmVgBB3HvdV0UywQhUseym6F5jWeVZkug3os0t6v9Qj6LImGwbDQyfV5nYGnXc3QGTtItY=
X-Mailgun-Sid: WyJkMjhkYyIsImxpbnV4LWFjcGlAdmdlci5rZXJuZWwub3JnIiwiMzdlMTdhYyJd
Received: from MENTATL04-3 (syn-065-025-192-120.res.spectrum.com [65.25.192.120]) by
 e908c6ec835750ca0c115899b65da5bc40fa64860411c1673df3de8e78e96758 with SMTP id
 6b1772cc8e5c94f699f73811 (version=TLS1.3, cipher=TLS_AES_128_GCM_SHA256);
 Tue, 08 Dec 2026 03:00:28 GMT
X-Mailgun-Sending-Ip: 69.72.42.10
Sender: elijah@elijahmock.com
From: Elijah Mock <elijah@elijahmock.com>
To: "Rafael J . Wysocki" <rafael@kernel.org>,
	Len Brown <lenb@kernel.org>
Cc: linux-acpi@vger.kernel.org
Subject: [PATCH v3] ACPI: button: Disable ACPI lid wakeup on MSI MS-15FK
Date: Mon,  7 Dec 2026 20:59:51 -0600
Message-ID: <20261208025951.15685-1-elijah@elijahmock.com>
X-Mailer: git-send-email 2.56.1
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

On the MSI Creator A16 AI+ A3HVFG (board MS-15FK), the system fails to
enter s2idle hardware sleep due to a firmware quirk exposed in v7.0.

ACPI behavior of the device: LID0 (PNP0C0D) defines a _PRW package
referencing GPE 0x03 with wake state S0 and no AML handler (_L03/_E03);
the status bit for GPE 0x03 remains 1 regardless of the physical lid
state. Lid open/close detection via the Embedded Controller (GPE 0x0A)
functions correctly.

Following commit 52d864019636 ("ACPI: button: Convert the driver to a
platform one") and commit 57c31e6d620f ("ACPI: scan: Use
acpi_setup_gpe_for_wake() for buttons"), GPE 0x03 is armed for wakeup
during suspend, which immediately causes a spurious wakeup (regardless
of whether the lid is open or closed) [1].

To prevent this issue, add a new DMI quirk for board MS-15FK that clears
wakeup.flags.valid on the LID0 ACPI companion device in
devm_acpi_button_init_wakeup(). This prevents acpi_dev_suspend() from
arming the broken _PRW GPE (0x03) while preserving the device's
wakeup_source so EC lid-open notifications can still wake the system
from s2idle and normal lid state reporting continues to function.

Fixes: 52d864019636 ("ACPI: button: Convert the driver to a platform one")
Fixes: 57c31e6d620f ("ACPI: scan: Use acpi_setup_gpe_for_wake() for buttons")
Closes: https://gitlab.freedesktop.org/drm/amd/-/work_items/5283 [1]
Cc: stable@vger.kernel.org
Signed-off-by: Elijah Mock <elijah@elijahmock.com>
---
v2 -> v3: Clear adev->wakeup.flags.valid on the LID0 ACPI companion
device and keep call to device_init_wakeup(dev, true).
v1 -> v2: Added new quirk into existing quirk array, using a struct to
specify lid init state and wakeup overrides. Only one DMI check via a
static var to track lid_no_wakeup. (Per review feedback.)

v2: https://lore.kernel.org/linux-acpi/20261127171801.5814-1-elijah@elijahmock.com/
v1: https://lore.kernel.org/linux-acpi/20261124182046.33252-1-elijah@elijahmock.com/

Testing:
- Tested on MSI Creator A16 AI+ A3HVFG (BIOS E15FKAMS.321, 09/17/2026)
  on top of mainline (v7.4-rc4+)
- Verified hardware sleep with lid open and lid closed via amd-s2idle
- Verified awake lid state reporting (/proc/acpi/button/lid/LID0/state)
- Verified waking from s2idle by opening the lid

 drivers/acpi/button.c | 81 +++++++++++++++++++++++++++++++++----------
 1 file changed, 63 insertions(+), 18 deletions(-)

diff --git a/drivers/acpi/button.c b/drivers/acpi/button.c
index 91a4e9698f7..8465241cb26 100644
--- a/drivers/acpi/button.c
+++ b/drivers/acpi/button.c
@@ -48,6 +48,24 @@ enum {
 	ACPI_BUTTON_LID_INIT_DISABLED,
 };
 
+struct acpi_lid_quirk {
+	long init_state;
+	bool no_wakeup;
+};
+
+static const struct acpi_lid_quirk lid_quirk_disabled = {
+	.init_state = ACPI_BUTTON_LID_INIT_DISABLED,
+};
+
+static const struct acpi_lid_quirk lid_quirk_open = {
+	.init_state = ACPI_BUTTON_LID_INIT_OPEN,
+};
+
+static const struct acpi_lid_quirk lid_quirk_no_wakeup = {
+	.init_state = ACPI_BUTTON_LID_INIT_METHOD,
+	.no_wakeup = true,
+};
+
 static const char * const lid_init_state_str[] = {
 	[ACPI_BUTTON_LID_INIT_IGNORE]		= "ignore",
 	[ACPI_BUTTON_LID_INIT_OPEN]		= "open",
@@ -78,7 +96,7 @@ static const struct dmi_system_id dmi_lid_quirks[] = {
 			DMI_MATCH(DMI_PRODUCT_NAME, "T701"),
 			DMI_MATCH(DMI_BIOS_VERSION, "BYT70A.YNCHENG.WIN.007"),
 		},
-		.driver_data = (void *)(long)ACPI_BUTTON_LID_INIT_DISABLED,
+		.driver_data = (void *)&lid_quirk_disabled,
 	},
 	{
 		/* Nextbook Ares 8A tablet, _LID device always reports lid closed */
@@ -87,7 +105,7 @@ static const struct dmi_system_id dmi_lid_quirks[] = {
 			DMI_MATCH(DMI_PRODUCT_NAME, "CherryTrail"),
 			DMI_MATCH(DMI_BIOS_VERSION, "M882"),
 		},
-		.driver_data = (void *)(long)ACPI_BUTTON_LID_INIT_DISABLED,
+		.driver_data = (void *)&lid_quirk_disabled,
 	},
 	{
 		/*
@@ -98,7 +116,7 @@ static const struct dmi_system_id dmi_lid_quirks[] = {
 			DMI_MATCH(DMI_SYS_VENDOR, "LENOVO"),
 			DMI_MATCH(DMI_PRODUCT_NAME, "82BG"),
 		},
-		.driver_data = (void *)(long)ACPI_BUTTON_LID_INIT_OPEN,
+		.driver_data = (void *)&lid_quirk_open,
 	},
 	{
 		/*
@@ -109,7 +127,7 @@ static const struct dmi_system_id dmi_lid_quirks[] = {
 			DMI_MATCH(DMI_SYS_VENDOR, "MEDION"),
 			DMI_MATCH(DMI_PRODUCT_NAME, "E2215T"),
 		},
-		.driver_data = (void *)(long)ACPI_BUTTON_LID_INIT_OPEN,
+		.driver_data = (void *)&lid_quirk_open,
 	},
 	{
 		/*
@@ -120,7 +138,21 @@ static const struct dmi_system_id dmi_lid_quirks[] = {
 			DMI_MATCH(DMI_SYS_VENDOR, "MEDION"),
 			DMI_MATCH(DMI_PRODUCT_NAME, "E2228T"),
 		},
-		.driver_data = (void *)(long)ACPI_BUTTON_LID_INIT_OPEN,
+		.driver_data = (void *)&lid_quirk_open,
+	},
+	{
+		/*
+		 * MSI Creator A16 AI+ A3HVFG (MS-15FK): LID0 declares a
+		 * handlerless _PRW GPE (0x03) with S0 wake state whose status
+		 * bit stays asserted regardless of lid state, aborting s2idle
+		 * immediately when armed for wakeup.
+		 */
+		.matches = {
+			DMI_MATCH(DMI_BOARD_VENDOR,
+				  "Micro-Star International Co., Ltd."),
+			DMI_MATCH(DMI_BOARD_NAME, "MS-15FK"),
+		},
+		.driver_data = (void *)&lid_quirk_no_wakeup,
 	},
 	{
 		/*
@@ -131,7 +163,7 @@ static const struct dmi_system_id dmi_lid_quirks[] = {
 			DMI_MATCH(DMI_SYS_VENDOR, "Razer"),
 			DMI_MATCH(DMI_PRODUCT_NAME, "Razer Blade Stealth 13 Late 2019"),
 		},
-		.driver_data = (void *)(long)ACPI_BUTTON_LID_INIT_OPEN,
+		.driver_data = (void *)&lid_quirk_open,
 	},
 	{
 		/*
@@ -142,7 +174,7 @@ static const struct dmi_system_id dmi_lid_quirks[] = {
 			DMI_MATCH(DMI_SYS_VENDOR, "Razer"),
 			DMI_MATCH(DMI_PRODUCT_NAME, "Blade Pro 17 (Early 2020) - RZ09-0329"),
 		},
-		.driver_data = (void *)(long)ACPI_BUTTON_LID_INIT_OPEN,
+		.driver_data = (void *)&lid_quirk_open,
 	},
 	{
 		/*
@@ -154,7 +186,7 @@ static const struct dmi_system_id dmi_lid_quirks[] = {
 			DMI_MATCH(DMI_SYS_VENDOR, "Razer"),
 			DMI_MATCH(DMI_PRODUCT_NAME, "Blade Stealth 13 (Early 2020) - RZ09-0310"),
 		},
-		.driver_data = (void *)(long)ACPI_BUTTON_LID_INIT_OPEN,
+		.driver_data = (void *)&lid_quirk_open,
 	},
 	{
 		/*
@@ -165,7 +197,7 @@ static const struct dmi_system_id dmi_lid_quirks[] = {
 			DMI_MATCH(DMI_SYS_VENDOR, "SAMSUNG ELECTRONICS CO., LTD."),
 			DMI_MATCH(DMI_PRODUCT_NAME, "750XED"),
 		},
-		.driver_data = (void *)(long)ACPI_BUTTON_LID_INIT_OPEN,
+		.driver_data = (void *)&lid_quirk_open,
 	},
 	{}
 };
@@ -209,6 +241,8 @@ struct acpi_button {
 
 static long lid_init_state = -1;
 
+static bool lid_no_wakeup;
+
 static unsigned long lid_report_interval __read_mostly = 500;
 module_param(lid_report_interval, ulong, 0644);
 MODULE_PARM_DESC(lid_report_interval, "Interval (ms) between lid key events");
@@ -570,8 +604,15 @@ static void acpi_button_wakeup_cleanup(void *data)
 	device_init_wakeup(data, false);
 }
 
-static int devm_acpi_button_init_wakeup(struct device *dev)
+static int devm_acpi_button_init_wakeup(struct device *dev, u8 button_type)
 {
+	if (lid_no_wakeup && button_type == ACPI_BUTTON_TYPE_LID) {
+		struct acpi_device *adev = ACPI_COMPANION(dev);
+
+		dev_info(dev, "Disabling ACPI wakeup due to DMI quirk\n");
+		if (adev)
+			adev->wakeup.flags.valid = 0;
+	}
 	device_init_wakeup(dev, true);
 	return devm_add_action_or_reset(dev, acpi_button_wakeup_cleanup, dev);
 }
@@ -747,7 +788,7 @@ static int acpi_button_probe(struct platform_device *pdev)
 	if (error)
 		return error;
 
-	error = devm_acpi_button_init_wakeup(dev);
+	error = devm_acpi_button_init_wakeup(dev, button_type);
 	if (error)
 		return error;
 
@@ -812,14 +853,18 @@ MODULE_PARM_DESC(lid_init_state, "Behavior for reporting LID initial state");
 
 static int __init acpi_button_init(void)
 {
-	const struct dmi_system_id *dmi_id;
+	const struct dmi_system_id *dmi_id = dmi_first_match(dmi_lid_quirks);
 
-	if (lid_init_state == -1) {
-		dmi_id = dmi_first_match(dmi_lid_quirks);
-		if (dmi_id)
-			lid_init_state = (long)dmi_id->driver_data;
-		else
-			lid_init_state = ACPI_BUTTON_LID_INIT_METHOD;
+	if (dmi_id) {
+		const struct acpi_lid_quirk *quirk = dmi_id->driver_data;
+
+		if (quirk->no_wakeup)
+			lid_no_wakeup = true;
+
+		if (lid_init_state == -1)
+			lid_init_state = quirk->init_state;
+	} else if (lid_init_state == -1) {
+		lid_init_state = ACPI_BUTTON_LID_INIT_METHOD;
 	}
 
 	/*

base-commit: b6a9fa34ce4187cb69d3c588a4bbffc31ce5db8f
-- 
2.56.1

