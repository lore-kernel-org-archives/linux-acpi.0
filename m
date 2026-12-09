Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=80.241.56.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796857009;
	b=pUB/TyysC716HOpAlE4vZXfM10tBaBYA32kPiuWRkghNAYV7V5VJqsDXvWK7ZoBQPuSe
	 5jG+61trVkqZ0zeG4CNbYZex/c/aLi9z+RFsZ9GEdLeDeHa4J0n9pIK8s0gQkLb4Ouczn
	 dv7T5c9YAb+/mSD2U4tjuGXVuVx79IbHA1+egzXpXIoKPS0vNVwRlkF+LVBRZZ6SpPrjK
	 eVktohHbj7qMJ4c2ec9hUEyIP8fFfTztW3/cbEwGOMha6l28jp8prlM+5l1+5QzxEFNwl
	 1QjG+Sd0X4qBRpp4graXViMN9Dmk5K63IJzmzrblIfD0nBgDNwbXyonsQfM21mOSZNA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796857009;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Rspamd-Queue-Id;
	bh=Z4eaCC0qlr3IdsCsBIkSDh7za81+epObH3MAZhW/wDE=;
	b=U2rUCzNcYYbYCdQEvVIRv2tl1G9/nNNdEHXeH9mLlsU1USjFcBzI2WNIdyqzuQUL7kD9
	 /Qvt7aqoqjQJzIC5c+ocK0YHIiy2VmYh9vMt2nB1l5DreNwXvARMP9Xqv3uM5uh52cGS6
	 RxCT6I2EBsbWGQrLtI5yBA9UHggERo4BtZ1jMzKtd8y4KSYMDjJRsyAa0ILzItRB/rcJO
	 O5ntEbYlqthmKj3EzJp4OFjKj1ChREzj/IftqvPSuhAQd1Hf8u/kiLmK0nvT9g0vol1aC
	 2cefeWx2yV7M1Wo/9cAFEdvkhRxtsOROtKE4XYyWctRDSCDhNSjt2vrPnB3hOQ3Y8tg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=slensky.com;
	spf=pass smtp.mailfrom=slensky.com;
	dkim=pass header.d=slensky.com header.i=@slensky.com header.a=rsa-sha256 header.s=MBO0001 header.b=06kbU0PO;
	arc=none smtp.remote-ip=80.241.56.172
Received: from mout-p-202.mailbox.org (mout-p-202.mailbox.org [80.241.56.172])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 845C0606A31D;
	Wed,  9 Dec 2026 22:56:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 845C0606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=slensky.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=slensky.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=slensky.com header.i=@slensky.com header.a=rsa-sha256 header.s=MBO0001 header.b=06kbU0PO
Received: from smtp102.mailbox.org (smtp102.mailbox.org [IPv6:2001:67c:2050:b231:465::102])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by mout-p-202.mailbox.org (Postfix) with ESMTPS id 4jlB6N3200zMm5g;
	Wed, 09 Dec 2026 23:56:44 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=slensky.com; s=MBO0001;
	t=1796857004;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=Z4eaCC0qlr3IdsCsBIkSDh7za81+epObH3MAZhW/wDE=;
	b=06kbU0POtmc3rd4V7e7e/tAZG+MSELylb0MKPtC/9m1qHi8JjaS6Hb1Dz0ubAgnU0Cn6aJ
	e9Co4nlKG2H8BRA6DXYvZqxt9M3UiQMLo6hVU0rfj3Cp9rMaftgL1dt/rzpI+lGlOjDUvc
	eJVq4Kjf160HJ8CBOewU4pm45HNI5ZXlo+wBSF4z5J9FMnvr7VGIuAbIRgJYe0zp7relKV
	ImoCswjKTXhu23h1EPX7Yk9dOvMNFHw1OyRpn6a/aIoDC/nbzIzS514MJiwxnKIaw07sFo
	dT3v9yeWkz/Xup8iPU2AVsz0DHVFBNBtH0LoGG1jJUPXksz2H8fqYP2mhzKJTw==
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
	Stephan Lensky <linux@slensky.com>,
	David Bartlett <david.bartlett73@gmail.com>
Subject: [PATCH v2 5/5] ALSA: hda/realtek: Add MAX98390 fixup for Samsung Galaxy Book5 Pro
Date: Wed,  9 Dec 2026 17:55:39 -0500
Message-ID: <20261209225539.41646-6-linux@slensky.com>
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
X-Rspamd-Queue-Id: 4jlB6N3200zMm5g

The Samsung Galaxy Book5 Pro (NP940XHA, PCI SSID 144d:ca08) has the
same four MAX98390 amplifiers as the Galaxy Book4 Pro 360, and its
internal speakers are silent for the same reason. Apply
ALC298_FIXUP_SAMSUNG_MAX98390_4_AMPS to it.

Link: https://github.com/thesofproject/linux/pull/5616#issuecomment-7513731729
Tested-by: David Bartlett <david.bartlett73@gmail.com>
Signed-off-by: Stephan Lensky <linux@slensky.com>
---
 sound/hda/codecs/realtek/alc269.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/sound/hda/codecs/realtek/alc269.c b/sound/hda/codecs/realtek/alc269.c
index 624cb882fa4a..f98bc18afe56 100644
--- a/sound/hda/codecs/realtek/alc269.c
+++ b/sound/hda/codecs/realtek/alc269.c
@@ -8499,6 +8499,7 @@ static const struct hda_quirk alc269_fixup_tbl[] = {
 	SND_PCI_QUIRK(0x144d, 0xc876, "Samsung 730QED (NP730QED-KA2US)", ALC256_FIXUP_SAMSUNG_HEADPHONE_VERY_QUIET),
 	SND_PCI_QUIRK(0x144d, 0xca03, "Samsung Galaxy Book2 Pro 360 (NP930QED)", ALC298_FIXUP_SAMSUNG_AMP),
 	SND_PCI_QUIRK(0x144d, 0xca06, "Samsung Galaxy Book3 360 (NP730QFG)", ALC298_FIXUP_SAMSUNG_HEADPHONE_VERY_QUIET),
+	SND_PCI_QUIRK(0x144d, 0xca08, "Samsung Galaxy Book5 Pro (NP940XHA)", ALC298_FIXUP_SAMSUNG_MAX98390_4_AMPS),
 	SND_PCI_QUIRK(0x144d, 0xc868, "Samsung Galaxy Book2 Pro (NP930XED)", ALC298_FIXUP_SAMSUNG_AMP),
 	SND_PCI_QUIRK(0x144d, 0xc870, "Samsung Galaxy Book2 Pro (NP950XED)", ALC298_FIXUP_SAMSUNG_AMP_V2_2_AMPS),
 	SND_PCI_QUIRK(0x144d, 0xc872, "Samsung Galaxy Book2 Pro (NP950XEE)", ALC298_FIXUP_SAMSUNG_AMP_V2_2_AMPS),
-- 
2.56.1

