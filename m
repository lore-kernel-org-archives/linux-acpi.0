Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.144
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797998123;
	b=FHn9Drx2ez9sB9qiw/VO/4dTVPcYH8bxKRmgCrBz7t/3czBu1EsP08y+gWAux/9uBfvT
	 tHFDhaAKCCGAkt54LiN0vdUuPie5pyUPagvuDhNE4YEuM6HasOpn+dsf2lRsZdLj0/nYT
	 6LTTxYm+M13eANMIJZUucJ5l7ACdrpHRX6wCOftzIMAnepBhcBwvKkqX6bhFFz21ud5cW
	 5mMQ1itXdVobnnkXAHfcexpArwkgQQrvnZdzGzevKrUWiZnmX41fnyU3LHxTBoYONdsA0
	 lsYhcdspldTULbIMXw0x0QzHi47b2UbCh8oGYyMF1CmIhsxMCIaRvqDuXTM9INOGFFA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797998123;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:
	 X-Mailer;
	bh=SFiF/1rca4RUktrXBVW+oC5fbwKkyulkCXIrFrN6tXQ=;
	b=MXUsk2LkU18i323coWmDrSKgt6s3WIK2DtCsKiATuDwPRS0EPK0VU5Vr+rgVm8l9tQmQ
	 87G67nQXEwL2OmS1sY7/Nob8ppVD1V2bR1JxjQnd5pvsGKGl7Ri+E0eS9r+dZ2DbDqgkN
	 inTEZasNs4la8Cjolkl8HPdBI7FTe8AlTT0cJFlRrcHvNFWwcJrfnPIGg2ejLyzDhG5dc
	 7eAwbUXyBOmn5q2UyPDLic6tgWXXc1YOYylm3hvD8YxFb8b/f1jayVb+ln1wDhsrX/ulb
	 mbRRZz0/5hUBtkzD3EO9ZwRIvqM/iu3Z19OIazDSORM15diPRu1JXwAd2rdZcv6QLBA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=marym.dev;
	spf=pass smtp.mailfrom=marym.dev;
	dkim=pass header.d=marym.dev header.i=@marym.dev header.a=rsa-sha256 header.s=fm1 header.b=biZX4X9P;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=z5+aQWjB;
	arc=none smtp.remote-ip=202.12.124.144
Received: from fout-b1-smtp.messagingengine.com (fout-b1-smtp.messagingengine.com [202.12.124.144])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 37B4A606A31A
	for <linux-acpi@vger.kernel.org>; Wed, 23 Dec 2026 03:55:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 37B4A606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=marym.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=marym.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=marym.dev header.i=@marym.dev header.a=rsa-sha256 header.s=fm1 header.b=biZX4X9P;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=z5+aQWjB
Received: from phl-compute-04.internal (phl-compute-04.internal [10.202.2.44])
	by mailfout.stl.internal (Postfix) with ESMTP id 51F9C1D00313
	for <linux-acpi@vger.kernel.org>; Tue, 22 Dec 2026 22:55:22 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
  by phl-compute-04.internal (MEProxy); Tue, 22 Dec 2026 22:55:22 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=marym.dev; h=cc
	:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:message-id:mime-version:reply-to
	:subject:subject:to:to; s=fm1; t=1797998121; x=1798084521; bh=SF
	iF/1rca4RUktrXBVW+oC5fbwKkyulkCXIrFrN6tXQ=; b=biZX4X9PYUnrwP2Mt0
	EQdQQd5RcWoyB6Pj5+RYpGgiAC23bf4NYz/5mdIRBPmzAWjAD2WwkIZAAPGOS/+c
	mTD5BH6PavjBcUYhmmblV+ERPm4FLfrRkTBbl+Q9uRevELcAze4ZoetQYm+HRmfP
	0KdpTKWXAEu2n+yYPQnQrbbfNn3hDhsuuVx2iX/JoAE1710Sa//PRoBIFJiyCSol
	IMGdXbo3s2xH+1g6sD0hrJH/mD3JoDxCpScUF51NaG0B0AgxsZMmpov5aAiMG91k
	qn8QbRtABDEfa/Q0JISNufFDgxT5fCaXGPC6DN3JZwNWBoga+Idh9nRBMLVy0MFn
	6LiA==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:message-id:mime-version:reply-to:subject
	:subject:to:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=
	fm1; t=1797998121; x=1798084521; bh=SFiF/1rca4RUktrXBVW+oC5fbwKk
	yulkCXIrFrN6tXQ=; b=z5+aQWjBWpDSxOeKOKHL/bUJmjqEKEjjFtUD4YMhRlbR
	V/sKx0RXtA6KC1gtSnXIommfIXQVpwVXEw3sd6Tc/T557yfl/AvDH1QaYR82Xbgm
	TISPO9F7+R94sLxRS8QAK553vmwykzdtJkPRlAHFKOCp6kvPVl2i4V2JMhPrGngd
	3XGPbqkBPlcq2vG1k0S159d9RMCMJqHlZpFnia6zh8Hf447eAbOZ2Cb8/EZJN3QH
	nXy6mIs/+mkChrMhc8fGaXLHtd9fXsvYjHD8dgNfa7muG9JZhlPAG/H9EIhLyEfR
	WPPeF5u56/QT3jQL/bJ7r9d1tRmEB/odW4VMqDR+lA==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=marym.dev a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797998121; d=marym.dev;
	mf=PG1haWxAbWFyeW0uZGV2Pg==;
	rt=PGxpbnV4LWFjcGlAdmdlci5rZXJuZWwub3JnPg==;
	s=fm1:rsa-sha256:Bo23doYTGvbAtjzPoQM4mIDDgUJ4+pyyRXKc1D02UH6Adv2
	qVw3Uuu/B3BFo9c9q1HOqB0j1YjkVABwAcONNVkfxZlq3vbvRqhaaDBI1iDswE6r
	o69ULAAz/Hh4KcKGLQmMtioTvX6W8YZWcYGCp1DSrv4OKGywpb+fZRrFglnRJXO0
	5+qKYEIzbjUjWXLzU4BC/RbPcmecNVqRNcxCDiTXUmVU0QcjcFEFcBIzrRF0Eqc+
	L+1uJZ+my01T3s6bUY5pSIij/VctrwjCbklxenkV1M456ffP1gN0u6XYkD+OEDXL
	F8XOiGzyZRyaDBRSZW4AR/SbZA8nE+/+Aodsu7w==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=10;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,message-id,mime-version,subject,to;
Message-Instance: m=1; h=sha256:yPKJRbFyZ8gHFMoipzrh7jpn7Gw5tkaS7nR0Ii8EswA=:Gk0FiJpz9aNgcF5ustt6QMDIZKYVxDuuIUHr6rtLPLI=;
X-ME-Sender: <xms:KUYraxt2gno-VYLMe77lQxL6WDzeFmfAIQuosyM9UqMleWom9Vh-lw>
    <xme:KUYra-LM_aGrpgnIeQQRRZRpSLzOrJB79g4L9C5Y56ql0cfwKGqSxhqn7D6Xahz2q
    9ClzkpGzoRwS27gzqdORLYaPhQkDnVKwesJ4qpkALpyMRrJizKHPn54>
X-ME-Received: <xmr:KUYra-miPiRm8SfZpsA0qqZRDqaEn_CnA4bgePAiqPqa-tkLfHFpy9hbEE4ZVl3YYTFqedwnTv8dzXFGu9CxyyZcdpELCnIkDrfkmw>
X-ME-Proxy-Cause: dmFkZTFsJFBt+scDfq14DUgEwTgYcMyiAxaih/pc9gJAbLOesLLGb19gMivV8UZJRwBag/
    JZf8t9WK4yTQmKyGl0N7YqIdMaQ1pBjdkmL68Ly1E6ewESyWrY9GanVynjX6BZWf4fMEKt
    Fsa+4wMTqTe7F8peeeuV7Y/FpHNb1mYWlDKNoIdPOR5xIzFrKxHyYqr3bJtpFN8rf7/DRo
    SJ6R5leqCjT2Lyd6ed9Rv7u/ACTRuTs0zenimQEFaQxkKTB5+CCsaB0ZKTOtNBMA0/GUmM
    nflxzGKS81NrtxZ078uMpJS9i4POIUKB9O434Ail/5pUBK534CXTvFh+0zdIiSFIiA+iTi
    SBeiABkZVugPu1jeoTA5kt9im5io0xQxPr0jH/IeZUTsYCfBD3mKHLxtQaZ9p1UWjw/HS3
    W/bB45qtC1PtBlCohv+SG8dypDrUfYkQzOmUD5tkjX5cEfPV3uIv7uFvtMBI3Q9Qeq+8mO
    pzqGGsNcL2ClNNmdIB7jAyKQ13Kaxir0sGCyzPjmf5ijdCZ5Dkf07PCjsMp1inRCsZg2FD
    CghNn4eXWckguddzOZ1COsYYNQPtDUdU3FG2xq8wDii27+CPphqOux3rTzsXiAymzxMFOW
    m5toNPsjgZu1OzsNGtoFeTuU28Ixsz6oRe5EbOGvTVyScMbSFZhTGV/yUF0g
X-ME-Proxy: <xmx:KUYra_IiwtVVL6vw0QBmjg8KFA8oNRBs9S_mtxqy-2k3nScnnHxJ2Q>
    <xmx:KUYraz4cnOjnU290qjPfxZRdTYZ3DrkiUneMEq62PprVWiTFUdvv6A>
    <xmx:KUYraz3ZL6g5pYfF8t9e-_esgVDtazOcrCGJhhSb3qg6KbKdY1EUSg>
    <xmx:KUYra5fD0NG6-TIeT20XDNVlZUstkIqKD5xZy8THXV_ONxQFOnAbzQ>
    <xmx:KUYra_PWVay3bTvOWPdNyC91gUR10OHzbi9s8BfB0AoPvkpl-u_3HvzD>
Feedback-ID: i55ae48f1:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Tue,
 22 Dec 2026 22:55:20 -0500 (EST)
From: Mary Marchini <mail@marym.dev>
Date: Tue, 22 Dec 2026 19:55:15 -0800
Subject: [PATCH] ACPI: AC: send wakeup event on state change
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
Content-Transfer-Encoding: 7bit
Message-Id: <20261222-wake-onac-v1-1-4f4882160a7a@marym.dev>
X-B4-Tracking: v=1; b=H4sIAAAAAAAA/yXMQQrCMBAF0KsMf91AZ6ARchVxkaajjkIqiVah5
 O6ldfk2b0XVYloRaEXRxarNGYG4I6R7zDd1NiEQpBfPIuK+8aluzjG5aZDE0fOJxx4d4VX0ar/
 jOl/+rp/xoem9B2htA9N9R69tAAAA
X-Change-ID: 20261222-wake-onac-d52c1a6171b0
To: "Rafael J. Wysocki" <rafael@kernel.org>, Len Brown <lenb@kernel.org>
Cc: linux-acpi@vger.kernel.org, 
 Mario Limonciello <mario.limonciello@amd.com>, Armin Wolf <W_Armin@gmx.de>, 
 Mary Marchini <mail@marym.dev>
X-Mailer: b4 0.16.0

Plugging/unplugging a power adapter wakes the system from hardware sleep,
but the Linux kernel will immediately and unconditionally put it back to
sleep unless there's another interrupt active. In certain situations, fully
waking up on AC state change is desirable though. For example, a closed-lid
laptop turning on when plugged into a powered USB dock can be a better
experience than having to open the lid for the laptop to wake up.

Make the `ac` driver wakeup-capable, and then have it send a PM wakeup
event on state change. The default behavior is preserved by having the
device's `power/wakeup` set to `disabled` by default, so wakeup on
plug/unplug is opt-in.

Also add a `phys_dev` field to `struct acpi_ac` so that the device can be
accessed in `acpi_ac_notify`, following the pattern already present in
`drivers/acpi/battery.c` (where it's also used for wakeup events).

Signed-off-by: Mary Marchini <mail@marym.dev>
---
v1:
Different implementation of [1], following Armin's and Rafael's suggestion
to move the implementation to the ACPI power supply device and to use the
existing `power/wakeup` machinery.

[1]: https://lore.kernel.org/r/20250208162210.3929473-5-superm1@kernel.org
---
 drivers/acpi/ac.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/drivers/acpi/ac.c b/drivers/acpi/ac.c
index cac01b97f690..cce118924f49 100644
--- a/drivers/acpi/ac.c
+++ b/drivers/acpi/ac.c
@@ -44,6 +44,7 @@ struct acpi_ac {
 	struct power_supply *charger;
 	struct power_supply_desc charger_desc;
 	struct acpi_device *device;
+	struct device *phys_dev;
 	unsigned long long state;
 	struct notifier_block battery_nb;
 };
@@ -135,6 +136,7 @@ static void acpi_ac_notify(acpi_handle handle, u32 event, void *data)
 		acpi_notifier_call_chain(ACPI_AC_CLASS, acpi_device_bid(adev),
 					 event, ac->state);
 		power_supply_changed(ac->charger);
+		acpi_pm_wakeup_event(ac->phys_dev);
 	}
 }
 
@@ -218,6 +220,7 @@ static int acpi_ac_probe(struct platform_device *pdev)
 	if (!ac)
 		return -ENOMEM;
 
+	ac->phys_dev = dev;
 	ac->device = adev;
 
 	platform_set_drvdata(pdev, ac);
@@ -240,6 +243,8 @@ static int acpi_ac_probe(struct platform_device *pdev)
 	pr_info("AC Adapter [%s] (%s-line)\n", acpi_device_bid(adev),
 		str_on_off(ac->state));
 
+	device_set_wakeup_capable(ac->phys_dev, true);
+
 	result = devm_acpi_install_notify_handler(dev, ACPI_ALL_NOTIFY,
 						  acpi_ac_notify, ac);
 	if (result)
@@ -274,6 +279,8 @@ static void acpi_ac_remove(struct platform_device *pdev)
 	struct acpi_ac *ac = platform_get_drvdata(pdev);
 
 	unregister_acpi_notifier(&ac->battery_nb);
+
+	device_init_wakeup(ac->phys_dev, false);
 }
 
 static struct platform_driver acpi_ac_driver = {

---
base-commit: 7161004595a766697526af856704f9cebad77ff6
change-id: 20261222-wake-onac-d52c1a6171b0

Best regards,
--  
Mary Marchini <mail@marym.dev>

