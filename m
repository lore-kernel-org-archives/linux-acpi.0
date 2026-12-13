Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=69.72.42.10
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797133644;
	b=ODpsasNVguhV8/Hum3ToTGxaqxBznOenuTSyJEcAOd4GZzrOjZ7+zqaSPfAcrGHXAIua
	 +cBiGln70MJv7AE/RLfvuYrffzyCkxrFjgbZSNl7UUh6RG4/7Md9Djyrr9nMQsfjiR5hi
	 Fq0X56Mxm7mxm/2CdipQc5ipNeuKTY62Va2Ud9D0q6ohzHW0qIen0yoxHzgln4JinsVmw
	 nO5nf09vPpw5HelnngT2cxAHDypd/6dUF3AFlXhDjcgq9GayUnc+pmjMY07drEu72mSco
	 yVjCNwjihs/WWSz5xRQPpA30PhFbxlc5/PiRCLW2l+JVmmzUvC7+6tddaShUJ0Txhbw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797133644;
	h=DMARC-Filter:DKIM-Signature:X-Mailgun-Sid:Received:
	 X-Mailgun-Sending-Ip:Sender:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=TXCAFQx5qc48Cg/dfen8ujXhou4f4vuBoebH2WyzJyY=;
	b=VuI0QLA2Zm0HMGV8zLhB6kcRSkAU8h0Rc8ElygQHTwI9cGpFkf00v3O/DuD8GJ6zJYnX
	 NveIA2BTIjaUoHIJBV9JlPDTwZfSzLtVHa/C66Tglwb2f2vC7Dh7HFIPtoySZAdF6ckmK
	 WBoudPQ98jCX7Vlj+M6Sd4JfsNgNrJLcFm+HREFqvjg0G2Vpr0eeGexqP9s5JHaAHZgqj
	 8hzkzgTb7w2s7rlecnNdGNsJbl7Z/CMLuEgPwc2LjRcnxO0dJiLDX+/XKe2fNQF0xadc7
	 iV839oe1fjWp5Wb0P0resp5BsVXKBNCLmWAyvcz9DZn++429lIrBKxqgywMCpi+OjLA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=elijahmock.com;
	spf=pass smtp.mailfrom=elijahmock.com;
	dkim=pass header.d=elijahmock.com header.i=@elijahmock.com header.a=rsa-sha256 header.s=k1 header.b=y6yKJjei;
	arc=none smtp.remote-ip=69.72.42.10
Received: from v510.v51e342bd.use4.send.mailgun.net (v510.v51e342bd.use4.send.mailgun.net [69.72.42.10])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES128-GCM-SHA256 (128/128 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 826CC606A31D
	for <linux-acpi@vger.kernel.org>; Sun, 13 Dec 2026 03:47:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 826CC606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=elijahmock.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=elijahmock.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=elijahmock.com header.i=@elijahmock.com header.a=rsa-sha256 header.s=k1 header.b=y6yKJjei
DKIM-Signature: a=rsa-sha256; v=1; c=relaxed/relaxed; d=elijahmock.com; q=dns/txt; s=k1; t=1797133642; x=1797140842;
 h=Content-Transfer-Encoding: MIME-Version: Message-ID: Date: Subject: Subject: Cc: To: To: From: From: Sender: Sender;
 bh=TXCAFQx5qc48Cg/dfen8ujXhou4f4vuBoebH2WyzJyY=;
 b=y6yKJjeiioQkOQVYEetIzmPtS4GiTtd520jQPaktoL/DT0c2LL54OI1UMBgy5xzZ3S5JWXv+XdyWEr55B5XDTIAZQIq52tDomTnQrueTM1LI0n0rb1vUNhyPtitvBRtkK8hWKHNolrvQlZLnr/lZHGvz16Hcmg8dd+wTlPhMbVA=
X-Mailgun-Sid: WyJkMjhkYyIsImxpbnV4LWFjcGlAdmdlci5rZXJuZWwub3JnIiwiMzdlMTdhYyJd
Received: from MENTATL04-3 (syn-065-025-192-120.res.spectrum.com [65.25.192.120]) by
 fb571d2f69e66bc56e48436ed9c0766d4de76d1be495a342361e632efc6f3e00 with SMTP id
 6b1e154a7baea01cd05aec5e (version=TLS1.3, cipher=TLS_AES_128_GCM_SHA256);
 Sun, 13 Dec 2026 03:47:22 GMT
X-Mailgun-Sending-Ip: 69.72.42.10
Sender: elijah@elijahmock.com
From: Elijah Mock <elijah@elijahmock.com>
To: "Rafael J . Wysocki" <rafael@kernel.org>,
	Len Brown <lenb@kernel.org>
Cc: linux-acpi@vger.kernel.org
Subject: [PATCH v4] ACPI: scan: Disable ACPI lid wakeup on MSI MS-15FK
Date: Sat, 12 Dec 2026 21:47:13 -0600
Message-ID: <20261213034713.7552-1-elijah@elijahmock.com>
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
acpi_setup_gpe_for_wake() for buttons"), GPE 0x03 is configured as a
wakeup GPE during ACPI scan and armed during suspend, immediately
triggering a spurious wakeup (regardless of whether the lid is open or
closed) [1].

To prevent this issue, add a new DMI quirk in ACPI scan for board
MS-15FK that skips setting up the lid (PNP0C0D) as a wake device in
acpi_wakeup_gpe_init(), preventing LID0 from being registered on
acpi_wakeup_device_list. EC lid-open notifications can still wake the
system from s2idle and normal lid state reporting continues to function.

Fixes: 52d864019636 ("ACPI: button: Convert the driver to a platform one")
Fixes: 57c31e6d620f ("ACPI: scan: Use acpi_setup_gpe_for_wake() for buttons")
Closes: https://gitlab.freedesktop.org/drm/amd/-/work_items/5283 [1]
Cc: stable@vger.kernel.org
Signed-off-by: Elijah Mock <elijah@elijahmock.com>
---
v3 -> v4: Per Sashiko, move the DMI quirk from drivers/acpi/button.c to
drivers/acpi/scan.c (acpi_wakeup_gpe_init()). This avoids the unlocked
write to adev->wakeup.flags.valid race condition.
v2 -> v3: Clear adev->wakeup.flags.valid on the LID0 ACPI companion
device and keep call to device_init_wakeup(dev, true).
v1 -> v2: Added new quirk into existing quirk array, using a struct to
specify lid init state and wakeup overrides. Only one DMI check via a
static var to track lid_no_wakeup. (Per review feedback.)

v3: https://lore.kernel.org/linux-acpi/20261208025951.15685-1-elijah@elijahmock.com/
v2: https://lore.kernel.org/linux-acpi/20261127171801.5814-1-elijah@elijahmock.com/
v1: https://lore.kernel.org/linux-acpi/20261124182046.33252-1-elijah@elijahmock.com/

Testing:
- Tested on MSI Creator A16 AI+ A3HVFG (BIOS E15FKAMS.321, 09/17/2026)
  on top of mainline (v7.4-rc4+)
- Verified hardware sleep via amd-s2idle
- Verified waking from s2idle by opening the lid
- Verified awake lid state reporting (/proc/acpi/button/lid/LID0/state)

 drivers/acpi/scan.c | 37 +++++++++++++++++++++++++++++++++----
 1 file changed, 33 insertions(+), 4 deletions(-)

diff --git a/drivers/acpi/scan.c b/drivers/acpi/scan.c
index 9218264f8da..77611111a2e 100644
--- a/drivers/acpi/scan.c
+++ b/drivers/acpi/scan.c
@@ -1072,11 +1072,30 @@ static int acpi_bus_extract_wakeup_device_power_package(struct acpi_device *dev)
 	return err;
 }
 
+static const struct dmi_system_id acpi_lid_no_wakeup_dmi_table[] = {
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
+	},
+	{}
+};
+
+#define ACPI_BUTTON_LID		BIT(0)
+
 static bool acpi_wakeup_gpe_init(struct acpi_device *device)
 {
 	static const struct acpi_device_id button_device_ids[] = {
-		{"PNP0C0D", 0},	/* Lid */
-		{"PNP0C0E", 0},	/* Sleep button */
+		{"PNP0C0D", ACPI_BUTTON_LID},	/* Lid */
+		{"PNP0C0E", 0},			/* Sleep button */
 		{"", 0},
 	};
 	struct acpi_device_wakeup *wakeup = &device->wakeup;
@@ -1086,8 +1105,16 @@ static bool acpi_wakeup_gpe_init(struct acpi_device *device)
 	wakeup->flags.notifier_present = 0;
 
 	match = acpi_match_acpi_device(button_device_ids, device);
-	if (match && wakeup->sleep_state == ACPI_STATE_S5)
-		wakeup->sleep_state = ACPI_STATE_S4;
+	if (match) {
+		if ((match->driver_data & ACPI_BUTTON_LID) &&
+		    dmi_first_match(acpi_lid_no_wakeup_dmi_table)) {
+			acpi_handle_info(device->handle,
+					 "Disabling ACPI wakeup due to DMI quirk\n");
+			return false;
+		}
+		if (wakeup->sleep_state == ACPI_STATE_S5)
+			wakeup->sleep_state = ACPI_STATE_S4;
+	}
 
 	status = acpi_setup_gpe_for_wake(device->handle, wakeup->gpe_device,
 					 wakeup->gpe_number);
@@ -1109,6 +1136,8 @@ static void acpi_bus_get_wakeup_device_flags(struct acpi_device *device)
 	}
 
 	device->wakeup.flags.valid = acpi_wakeup_gpe_init(device);
+	if (!device->wakeup.flags.valid)
+		acpi_power_resources_list_free(&device->wakeup.resources);
 	device->wakeup.prepare_count = 0;
 	/*
 	 * Call _PSW/_DSW object to disable its ability to wake the sleeping

base-commit: b6a9fa34ce4187cb69d3c588a4bbffc31ce5db8f
-- 
2.56.1

