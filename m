Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=80.241.56.152
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796857000;
	b=2leTh01VFTbmgzlIIEnuAylkUTHs49xLui7i8o6Q2GTG61Vf9fQvfemswPh4Tmly5NO4
	 4eYWQbchBd7qfA2DU2lukElw9E1oAgj23qpKGhJOvvn1g2d1aY8e7l9by+HycGOsIHQlw
	 9riZCFxreiRzDhiG2Tnmg9r37o69hhP0wud3n9QUkzUz7uafrYmNlVyX2vMMr6oiWQ/D2
	 Qd3V9tlsSTo4z02fSAGUz5bw3y/dAPq4tV/0uNm4SCmnEdHTSuKZ1leGN9cnv5E/OnpiL
	 PBIpoGj5oRgdHN4c9x//YPSr5Gx8mG9aTAN/2rl+ApGVQPNKNr/gtAywZpArUXJ3rtw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796857000;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Rspamd-Queue-Id;
	bh=+h6enCID5N50pP5ffacFfuR/w7t2FacMc/oAm4s2vQA=;
	b=lgB93uOo1wNOLOLUuBqM2VMQI2slGxORkhE2Ge2z6WFWfJD8ZywbhmCegKQTLm0Zjhh3
	 vxu4IpPxXLGopj6mUr2/NbWykCT6RzbGnOdCeHUrQChwxaAbABLYBwMETxd2te51GAIgM
	 QT+ZAJAu9nx9PSZUbxh7i3mPn8bhuAMtl37j6YlYNXBjFvNiIgZJSCs6OAf8D5+QDZ7k/
	 YFIhxmrWITKR3KtFHWDAL7++SEOR9RCI+dt7AB4lRqF2NCojwwPXtjYf+hdR14u1SiB5S
	 vAXqVFEiU2NLAZZDJW5+/evwtorlnC7q79aVBOBEni5d3+Cnh/UAi/W6aj1+vxbZmcQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=slensky.com;
	spf=pass smtp.mailfrom=slensky.com;
	dkim=pass header.d=slensky.com header.i=@slensky.com header.a=rsa-sha256 header.s=MBO0001 header.b=eqQfrGTR;
	arc=none smtp.remote-ip=80.241.56.152
Received: from mout-p-102.mailbox.org (mout-p-102.mailbox.org [80.241.56.152])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D3C98606A327;
	Wed,  9 Dec 2026 22:56:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D3C98606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=slensky.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=slensky.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=slensky.com header.i=@slensky.com header.a=rsa-sha256 header.s=MBO0001 header.b=eqQfrGTR
Received: from smtp102.mailbox.org (smtp102.mailbox.org [IPv6:2001:67c:2050:b231:465::102])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by mout-p-102.mailbox.org (Postfix) with ESMTPS id 4jlB6F5NG0zKnNJ;
	Wed, 09 Dec 2026 23:56:37 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=slensky.com; s=MBO0001;
	t=1796856997;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=+h6enCID5N50pP5ffacFfuR/w7t2FacMc/oAm4s2vQA=;
	b=eqQfrGTRW6s2A6MGV+ZZa6cXvjJet87D4xv+UjoLJSy0+1Tw7e9tiF3S5/LLdN9h67KIfZ
	uwJDOv8nSb0PyXIVf4SsRDNVzAHgmb64yKRRvuUUWy5fVXefleH0qJ0fdo0LHHI8bgzZ3p
	koqQL3P+uDb7xPdwhGwTmmOI6rDM8AMrBQ1LNTjGrQ/8rRVTMTkFA9kRUvdfhi/XHk+vv3
	qXvmbAUfSMytqeYw8/rfs6/3hyvD8DXV8QlxrvibY9/lRnB25ROKPgQk3FRoUuOhj4qBs5
	E99TZJZvjb1oy35mj7PiklJ+7P8OoU8JuH1eXEXhqVL66rCNUZS1cfOMimTBUg==
Authentication-Results: outgoing_mbo_mout;
	dkim=none;
	spf=pass (outgoing_mbo_mout: domain of linux@slensky.com designates 2001:67c:2050:b231:465::102 as permitted sender) smtp.mailfrom=linux@slensky.com
From: Stephan Lensky <linux@slensky.com>
To: Takashi Iwai <tiwai@suse.com>
Cc: Jaroslav Kysela <perex@perex.cz>,
	linux-sound@vger.kernel.org,
	Kevin Cuperus <cuperus.kevin@hotmail.com>,
	Mark Brown <broonie@kernel.org>,
	Liam Girdwood <lgirdwood@gmail.com>,
	"Rafael J. Wysocki" <rafael@kernel.org>,
	=?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
	Hans de Goede <hansg@kernel.org>,
	Len Brown <lenb@kernel.org>,
	linux-acpi@vger.kernel.org,
	platform-driver-x86@vger.kernel.org,
	=?UTF-8?q?Uwe=20Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>,
	Stephan Lensky <linux@slensky.com>
Subject: [PATCH v2 2/5] ACPI/platform: Add MAX98390 to serial-multi-instantiate
Date: Wed,  9 Dec 2026 17:55:36 -0500
Message-ID: <20261209225539.41646-3-linux@slensky.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261209225539.41646-1-linux@slensky.com>
References: <20261209225539.41646-1-linux@slensky.com>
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
X-Rspamd-Queue-Id: 4jlB6F5NG0zKnNJ

From: Kevin Cuperus <cuperus.kevin@hotmail.com>

The Samsung Galaxy Book4 Pro 360 (NP960QGK) describes its four MAX98390
speaker amplifiers with a single ACPI device, _HID "MAX98390"
(\_SB.PC00.I2C2.MX98), which has one I2cSerialBusV2 resource per
amplifier at addresses 0x38, 0x39, 0x3c and 0x3d. "MAX98390" is not a
valid ACPI or PNP ID, but it ships in the laptop's firmware, so list it
with the other non-conforming IDs.

Register the "MAX98390" hardware ID with the serial-multi-instantiate
driver and add it to the ACPI scan ignore list so that the ACPI core
creates a platform device for serial-multi-instantiate, which
instantiates one I2C client named "max98390-hda" per amplifier, instead
of a single I2C client for the first resource. The amplifiers have no
interrupt lines, so the instances use IRQ_RESOURCE_NONE.

The ASoC max98390 driver matches the "MX98390" ID used on Chromebooks
and is not affected.

Signed-off-by: Kevin Cuperus <cuperus.kevin@hotmail.com>
[stephan: moved the ID to a non-conforming _HID section]
Acked-by: Rafael J. Wysocki (Intel) <rafael@kernel.org>
Signed-off-by: Stephan Lensky <linux@slensky.com>
---
The scan.c hunk conflicts with commit 7a3eb8c45ff1 ("ACPI: Use named
initializers for acpi_device_id arrays") in linux-pm's linux-next
branch. The resolution is to add the entry as { .id = "MAX98390" }.
---
 drivers/acpi/scan.c                             |  2 ++
 drivers/platform/x86/serial-multi-instantiate.c | 13 +++++++++++++
 2 files changed, 15 insertions(+)

diff --git a/drivers/acpi/scan.c b/drivers/acpi/scan.c
index 9218264f8da1..88fc8de61690 100644
--- a/drivers/acpi/scan.c
+++ b/drivers/acpi/scan.c
@@ -1835,6 +1835,8 @@ static bool acpi_device_enumeration_by_parent(struct acpi_device *device)
 		{"CLSA0100", },
 		{"CLSA0101", },
 		{"CLSA0102", },
+		/* Non-conforming _HID for MAX98390 already released by Samsung */
+		{"MAX98390", },
 	/*
 	 * Some ACPI devs contain SerialBus resources even though they are not
 	 * attached to a serial bus at all.
diff --git a/drivers/platform/x86/serial-multi-instantiate.c b/drivers/platform/x86/serial-multi-instantiate.c
index ffec4f0a4992..f958136beb16 100644
--- a/drivers/platform/x86/serial-multi-instantiate.c
+++ b/drivers/platform/x86/serial-multi-instantiate.c
@@ -409,6 +409,17 @@ static const struct smi_node tas2781_hda = {
 	.bus_type = SMI_AUTO_DETECT,
 };
 
+static const struct smi_node max98390_hda = {
+	.instances = {
+		{ "max98390-hda", IRQ_RESOURCE_NONE, 0 },
+		{ "max98390-hda", IRQ_RESOURCE_NONE, 0 },
+		{ "max98390-hda", IRQ_RESOURCE_NONE, 0 },
+		{ "max98390-hda", IRQ_RESOURCE_NONE, 0 },
+		{}
+	},
+	.bus_type = SMI_I2C,
+};
+
 /*
  * Note new device-ids must also be added to ignore_serial_bus_ids in
  * drivers/acpi/scan.c: acpi_device_enumeration_by_parent().
@@ -427,6 +438,8 @@ static const struct acpi_device_id smi_acpi_ids[] = {
 	{ "CLSA0100", (unsigned long)&cs35l41_hda },
 	{ "CLSA0101", (unsigned long)&cs35l41_hda },
 	{ "CLSA0102", (unsigned long)&cs35l41_hda },
+	/* Non-conforming _HID for MAX98390 already released by Samsung */
+	{ "MAX98390", (unsigned long)&max98390_hda },
 	{ }
 };
 MODULE_DEVICE_TABLE(acpi, smi_acpi_ids);
-- 
2.56.1

