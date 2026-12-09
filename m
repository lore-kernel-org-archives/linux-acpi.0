Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=80.241.56.151
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796857006;
	b=Y9C4wxSMejz9PmXb9r/6ZDRzIm9NTYp2tHvPpeYnAVpjzLycHCAMPcqqOVWMNM31U/et
	 tKPbPmVZc79UgL7zkJm+uMHc8P7uS0M481XvGTqlULmIVOlLjbPtRuzvHkIvx80awRWtJ
	 OYzVzkX57u+/oLiGxlx/mF+hGVN5Cm/G356NG6SONj9rP0Hg7OTyRpoOXlArk5NlO21DS
	 GZdT4ifwpLs9PdnBJFC5fhiw/XVljkcYcVIIFZxiZ0svihMgxxg1mzKM9ThGXuEQ+BK30
	 8d5sKKSk21UIqhAxsqqWJKl5W7fvnDP02pgWl/dj6uM2/gJxlDoqR+tu2O+KmBKycEA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796857006;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Rspamd-Queue-Id;
	bh=bYhmBbwsfUSfvXEtjOG7Lpi7houFZQah7BqC1m4v9KQ=;
	b=sqI2CkkNMTHR0vnqkpzViIwr+QGdKrkz7Ae9HmH/LZAH1tqLRDJMrsaXcYs6g2gMfIFQ
	 aRjAhia1kZ2kMEcHazOmsJkugR6cWY/sWCbz7C5FYBHCnAdJKHC/j2kpxjyEjtcwfuKFa
	 /2abVG8tvAIDZWfYMjjuRuGLlHBeDeCA2wOp2sx5VvTA1CdHk4+131hR+mUJN7kelyby0
	 CF0ez5Qb1EntZ8qQeIwg9iGDJK7f2fWa4TvuvOrQSaGHer7fv7FG9m5HejGHqL0h0gOLI
	 8XJIvfI0Yp7RpHC+UUpDsKX0UuIR+YoLJvKhGpmhI18zELEQiacXLVjRWxpTVoHWATQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=slensky.com;
	spf=pass smtp.mailfrom=slensky.com;
	dkim=pass header.d=slensky.com header.i=@slensky.com header.a=rsa-sha256 header.s=MBO0001 header.b=WVjprXs4;
	arc=none smtp.remote-ip=80.241.56.151
Received: from mout-p-101.mailbox.org (mout-p-101.mailbox.org [80.241.56.151])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CCF57606A31A;
	Wed,  9 Dec 2026 22:56:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CCF57606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=slensky.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=slensky.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=slensky.com header.i=@slensky.com header.a=rsa-sha256 header.s=MBO0001 header.b=WVjprXs4
Received: from smtp102.mailbox.org (smtp102.mailbox.org [IPv6:2001:67c:2050:b231:465::102])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by mout-p-101.mailbox.org (Postfix) with ESMTPS id 4jlB6L161hz8v7m;
	Wed, 09 Dec 2026 23:56:42 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=slensky.com; s=MBO0001;
	t=1796857002;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=bYhmBbwsfUSfvXEtjOG7Lpi7houFZQah7BqC1m4v9KQ=;
	b=WVjprXs4Rtqzvaac9K+jNKySlkOpQwCCZ5czesV3Ilk/QuI11GJ65IAcScYUgQ+aE8E/pA
	a/tnurZf8zcZ5pVwoe/Yb6mw89vMSHv7V0Ay837bGAHe/REUTKhbUd9TVC3JWRx0N7B7Li
	wRekTh4nzs3Y00NFOZ0Gs9nbmEsDrZu3jrJesLR1BngIGxqB2C1h5EKb6dy3qzisFQi4nb
	ShjpVmUw6Uwdz/xImo+O7IiQJtdnt0sKnscJEqrDQF6ER+QkTFP6LmaxmM8l/2/WlFZ87z
	/qDksUZdW3E05WbMW+1c+4tkXAeU2IyEGLoouAatIVtRvFp0EPjLIODERU06Xg==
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
Subject: [PATCH v2 4/5] ALSA: hda/realtek: Add MAX98390 fixup for Samsung Galaxy Book4 Pro 360
Date: Wed,  9 Dec 2026 17:55:38 -0500
Message-ID: <20261209225539.41646-5-linux@slensky.com>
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
X-Rspamd-Queue-Id: 4jlB6L161hz8v7m

From: Kevin Cuperus <cuperus.kevin@hotmail.com>

The internal speakers of the Samsung Galaxy Book4 Pro 360 (NP960QGK,
PCI SSID 144d:c892) produce no sound. The laptop pairs an ALC298 codec
with four MAX98390 amplifiers on I2C, which need to be configured by
the host.

Add ALC298_FIXUP_SAMSUNG_MAX98390_4_AMPS, which registers the four
"max98390-hda" instances created by serial-multi-instantiate as HDA
components using comp_generic_fixup, and apply it to the NP960QGK. The
fixup is also selectable as the "alc298-samsung-max98390-4-amps"
model.

Other Galaxy Book4 and Book5 models are reported to use the same
amplifier configuration and will be added once they have been tested.

Closes: https://bugzilla.kernel.org/show_bug.cgi?id=220808
Link: https://github.com/thesofproject/linux/issues/5606
Signed-off-by: Kevin Cuperus <cuperus.kevin@hotmail.com>
[stephan: limited the quirk to the tested NP960QGK]
Signed-off-by: Stephan Lensky <linux@slensky.com>
---
 sound/hda/codecs/realtek/alc269.c | 13 +++++++++++++
 1 file changed, 13 insertions(+)

diff --git a/sound/hda/codecs/realtek/alc269.c b/sound/hda/codecs/realtek/alc269.c
index a4b433387889..624cb882fa4a 100644
--- a/sound/hda/codecs/realtek/alc269.c
+++ b/sound/hda/codecs/realtek/alc269.c
@@ -3609,6 +3609,12 @@ static void cs35l41_fixup_spi_four(struct hda_codec *codec, const struct hda_fix
 	comp_generic_fixup(codec, action, "spi", "CSC3551", "-%s:00-cs35l41-hda.%d", 4);
 }
 
+static void max98390_fixup_i2c_four(struct hda_codec *codec, const struct hda_fixup *fix,
+				    int action)
+{
+	comp_generic_fixup(codec, action, "i2c", "MAX98390", "-%s:00-max98390-hda.%d", 4);
+}
+
 static void alc287_fixup_legion_16achg6_speakers(struct hda_codec *cdc, const struct hda_fixup *fix,
 						 int action)
 {
@@ -4505,6 +4511,7 @@ enum {
 	ALC298_FIXUP_MSI_GE66_ALC1316_AMP,
 	ALC298_FIXUP_SAMSUNG_AMP_V2_2_AMPS,
 	ALC298_FIXUP_SAMSUNG_AMP_V2_4_AMPS,
+	ALC298_FIXUP_SAMSUNG_MAX98390_4_AMPS,
 	ALC298_FIXUP_LG_GRAM_STYLE_14,
 	ALC298_FIXUP_RAZER_BLADE16_2025_PINS,
 	ALC298_FIXUP_RAZER_BLADE16_2025,
@@ -6460,6 +6467,10 @@ static const struct hda_fixup alc269_fixups[] = {
 		.type = HDA_FIXUP_FUNC,
 		.v.func = alc298_fixup_samsung_amp_v2_4_amps
 	},
+	[ALC298_FIXUP_SAMSUNG_MAX98390_4_AMPS] = {
+		.type = HDA_FIXUP_FUNC,
+		.v.func = max98390_fixup_i2c_four
+	},
 	[ALC298_FIXUP_LG_GRAM_STYLE_14] = {
 		.type = HDA_FIXUP_FUNC,
 		.v.func = alc298_fixup_lg_gram_style_14
@@ -8492,6 +8503,7 @@ static const struct hda_quirk alc269_fixup_tbl[] = {
 	SND_PCI_QUIRK(0x144d, 0xc870, "Samsung Galaxy Book2 Pro (NP950XED)", ALC298_FIXUP_SAMSUNG_AMP_V2_2_AMPS),
 	SND_PCI_QUIRK(0x144d, 0xc872, "Samsung Galaxy Book2 Pro (NP950XEE)", ALC298_FIXUP_SAMSUNG_AMP_V2_2_AMPS),
 	SND_PCI_QUIRK(0x144d, 0xc886, "Samsung Galaxy Book3 Pro (NP964XFG)", ALC298_FIXUP_SAMSUNG_AMP_V2_4_AMPS),
+	SND_PCI_QUIRK(0x144d, 0xc892, "Samsung Galaxy Book4 Pro 360 (NP960QGK)", ALC298_FIXUP_SAMSUNG_MAX98390_4_AMPS),
 	SND_PCI_QUIRK(0x144d, 0xc902, "Samsung Galaxy Book5 360 (NP750QHA)", ALC256_FIXUP_SAMSUNG_HEADPHONE_VERY_QUIET),
 	SND_PCI_QUIRK(0x144d, 0xc1ca, "Samsung Galaxy Book3 Pro 360 (NP960QFG)", ALC298_FIXUP_SAMSUNG_AMP_V2_4_AMPS),
 	SND_PCI_QUIRK(0x144d, 0xc1cb, "Samsung Galaxy Book3 Pro 360 (NP965QFG)", ALC298_FIXUP_SAMSUNG_AMP_V2_4_AMPS),
@@ -9120,6 +9132,7 @@ static const struct hda_model_fixup alc269_fixup_models[] = {
 	{.id = ALC298_FIXUP_MSI_GE66_ALC1316_AMP, .name = "alc298-alc1316-amp"},
 	{.id = ALC298_FIXUP_SAMSUNG_AMP_V2_2_AMPS, .name = "alc298-samsung-amp-v2-2-amps"},
 	{.id = ALC298_FIXUP_SAMSUNG_AMP_V2_4_AMPS, .name = "alc298-samsung-amp-v2-4-amps"},
+	{.id = ALC298_FIXUP_SAMSUNG_MAX98390_4_AMPS, .name = "alc298-samsung-max98390-4-amps"},
 	{.id = ALC256_FIXUP_SAMSUNG_HEADPHONE_VERY_QUIET, .name = "alc256-samsung-headphone"},
 	{.id = ALC255_FIXUP_XIAOMI_HEADSET_MIC, .name = "alc255-xiaomi-headset"},
 	{.id = ALC274_FIXUP_HP_MIC, .name = "alc274-hp-mic-detect"},
-- 
2.56.1

