Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=80.241.56.151
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796856981;
	b=v228C+Bb5PHEbFegJtcQ6HlpDpYJv9Gqacq+mwLVAHR8EJ+u3fHnwrZXMI+c/Ajjnyfk
	 F1gCz24oqnJeJAe5GWDMFK91zfco8KNNISbA6y0nmKv7JDnnjWfDwBjO753OhObGsp7wN
	 YdYshRLJCgBhUx/1C1mOt70gFollCF4TopMCkPm+WXpeb3/JtI0vUcaALVzp7CcQzJvRV
	 +sP6Co7Anv9ThZFvrJ/A+PMwgri0seybEy1EnQ0BnCiY5HC0wb/bzcP5koacaNC77Qkye
	 gbFrNpCxiDFR8NhrIyQ+PgzbK1nfOEHLKNsg9iXv/CcaMWl/AsU0lABMnUx+/bN/bew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796856981;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-Rspamd-Queue-Id;
	bh=Ux4WdiHTgPWvJiqKhgLBgzp85BkvFRV4FwqNW15xBQI=;
	b=adpCfkuHCgCBLVMcwP4p7QwCaSAmbOxJbbuBPQOSbrE5ZfI98pAGsbKyhLn1Jiz0GFqy
	 8IKUT1QNrTwNDjXliyFra4LqIZpdblEDvDotAimpH/IxyDpKspmVLxn9SagzG0e5r0UmA
	 Mj+WmLg07end8eSDV2F2peQOQy9Z5dvYKSrCYx83+3tHimkC04va7e2L8Cpta2S8ZkscX
	 996WWqK9tGI3wRy3+b4OirUtCgZpuSUtm1X2gNmX6VUBve/5U9NWMeta9nE9nbsoqFqeM
	 jOkMr5nC8Ez5d+bZHFyfB3vpX7FBxjAKYQ6rf0Hn8YubNpDevnA/bIiSmsWyATrIHEA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=slensky.com;
	spf=pass smtp.mailfrom=slensky.com;
	dkim=pass header.d=slensky.com header.i=@slensky.com header.a=rsa-sha256 header.s=MBO0001 header.b=mP0oL2fU;
	arc=none smtp.remote-ip=80.241.56.151
Received: from mout-p-101.mailbox.org (mout-p-101.mailbox.org [80.241.56.151])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AFD04606A31A;
	Wed,  9 Dec 2026 22:56:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AFD04606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=slensky.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=slensky.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=slensky.com header.i=@slensky.com header.a=rsa-sha256 header.s=MBO0001 header.b=mP0oL2fU
Received: from smtp102.mailbox.org (smtp102.mailbox.org [IPv6:2001:67c:2050:b231:465::102])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by mout-p-101.mailbox.org (Postfix) with ESMTPS id 4jlB5r436kz8vZQ;
	Wed, 09 Dec 2026 23:56:16 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=slensky.com; s=MBO0001;
	t=1796856976;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding;
	bh=Ux4WdiHTgPWvJiqKhgLBgzp85BkvFRV4FwqNW15xBQI=;
	b=mP0oL2fUKGauL4oBe5LgYt6KT+c5rfQh96CHj2Nb0IkrVWQRVqRfGkU9iaaJ1LQ3aCHeou
	/yNQxif9H8u6KEZ3poxz/pWSfVG3q1TrnL+Il3+t/WQLo6HIryGvyDZUi3DRavhaWN6CW9
	mkD7zBTBU19kOlepkHRHp1Y3Xv2oRRwVruCoPhVcezCsSlbr0AbBc9WpYDOa+PZyMvT4GZ
	VEiPE2MRRk2UnxF86dLrfCqz7xMXBw91HvrO9MxNLM3GgV4boy0avgkRW8QMrb4X0zBt+3
	YpRHvzWWsVvNBd5OCVLzYiPyZ/9jCo0BU6wqCWKKiqAkZITMHQUM6VKxpToyDA==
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
Subject: [PATCH v2 0/5] ALSA: hda: Add MAX98390 side codec support for Samsung Galaxy Book4 Pro 360
Date: Wed,  9 Dec 2026 17:55:34 -0500
Message-ID: <20261209225539.41646-1-linux@slensky.com>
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
X-Rspamd-Queue-Id: 4jlB5r436kz8vZQ

Hi!

This is my first kernel contribution. It fixes the internal speakers
on my laptop, a Samsung Galaxy Book4 Pro 360 (NP960QGK), which produce
no sound on Linux. The laptop pairs a Realtek ALC298 HDA codec with four
MAX98390 boosted class-D amplifiers on I2C, a woofer and a tweeter per
channel, which the platform firmware leaves unconfigured.

This series adds an HDA side codec driver for the MAX98390, modeled on
the existing CS35L41, TAS2781 and AW88399 side codec drivers, and
enables it on the NP960QGK and the Galaxy Book5 Pro (NP940XHA).

Patch 1 touches the ASoC max98390 driver, and patch 2 touches
drivers/acpi and drivers/platform/x86. I would like the whole series to
go through the sound tree, as the serial-multi-instantiate changes for
the TAS2781 and AW88399 HDA drivers did. Patch 2 still needs an ack
from the platform/x86 maintainers.

Changes in v2
-------------

  - Patch 3: disable the amplifiers in the component unbind callback
    instead of remove(), so that all four turn off when one of them is
    unbound during playback (reported by Sashiko)
  - Patch 3: drop the <linux/mod_devicetable.h> include (Uwe)
  - Patch 5 (new): enable the Galaxy Book5 Pro (NP940XHA)
  - Added acks from Mark and Rafael

v1: https://lore.kernel.org/all/20261202031233.171555-1-linux@slensky.com/

Speaker tuning
--------------

Samsung's Windows tuning for the MAX98390's DSM block is not available
under a license that would allow distributing it. The driver instead
loads optional per-amplifier tuning files keyed by the codec subsystem
ID, in the format the ASoC driver uses for dsm_param.bin.

No tuning files exist yet, so the driver always programs a conservative
default that I wrote from scratch and writes a tuning file on top of
it: a high-pass filter on each speaker and a -7.5 dB volume cap, since
speaker protection stays off without measured parameters. A measured
tuning with protection for this model can follow as a firmware file.

Testing
-------

Tested on a Galaxy Book4 Pro 360 (NP960QGK, SSID 144d:c892, BIOS
P14RHB.460.250425.04) on top of sound.git for-next. Checked:

  - all four amplifiers bind and play
  - stereo and woofer/tweeter split
  - switching between speakers and headphones
  - no pops or clicks when streams start and stop
  - s2idle suspend/resume while idle and during playback
  - loading tuning files, both full-range and partial-range, and
    reapplying them after resume
  - reloading the module

David Bartlett tested v1 with the quirk from patch 5 on a Galaxy Book5
Pro (NP940XHA, SSID 144d:ca08), backported to 7.3, and confirmed the
first five items above [3].

Tools
-----

I used an AI coding assistant, Claude Code (Anthropic), throughout this
series, including for the commit messages and this cover letter. The
default EQ coefficients come from a small Python script implementing
the Audio EQ Cookbook formulas, which I can share on request. I
reviewed every change and tested each version on the laptop.

Other models
------------

The Galaxy Book4 Pro (NP940XGK, 144d:ca07; NP960XGK, 144d:c890), Galaxy
Book4 Ultra (NP960XGL, 144d:c1d8) and Galaxy Book5 Pro 360 (NP960QHA,
144d:c1da) are reported to use the same configuration. I left them out
until owners of those models confirm this series works. I will send
follow-up quirks once they have been tested.

History
-------

The driver is based on Kevin Cuperus' (BreadJS on GitHub) work in an
SOF pull request [1], which got these speakers working for the first
time. Kevin has agreed to my reworking and submitting it [2] (given to
my previous address). The main changes are that the DSM register data,
which was derived from other vendors' tuning, is replaced by firmware
loading and the default above, and that the driver no longer depends on
the ASoC driver or on I2C addresses.

Thanks also to slaschinski, Lyapsus and Emilian Miron for the testing
and debugging that led to the original patch.

[1] https://github.com/thesofproject/linux/pull/5616
[2] https://github.com/thesofproject/linux/pull/5616#issuecomment-7329189152
    (archived: https://web.archive.org/web/20261202024420/https://github.com/thesofproject/linux/pull/5616)
[3] https://github.com/thesofproject/linux/pull/5616#issuecomment-7513731729

Kevin Cuperus (2):
  ACPI/platform: Add MAX98390 to serial-multi-instantiate
  ALSA: hda/realtek: Add MAX98390 fixup for Samsung Galaxy Book4 Pro 360

Stephan Lensky (3):
  ASoC: max98390: Move register definitions to include/sound
  ALSA: hda: Add MAX98390 side codec driver
  ALSA: hda/realtek: Add MAX98390 fixup for Samsung Galaxy Book5 Pro

 MAINTAINERS                                   |   6 +
 drivers/acpi/scan.c                           |   2 +
 .../platform/x86/serial-multi-instantiate.c   |  13 +
 include/sound/max98390.h                      | 656 ++++++++++++++++++
 sound/hda/codecs/realtek/alc269.c             |  14 +
 sound/hda/codecs/side-codecs/Kconfig          |  18 +
 sound/hda/codecs/side-codecs/Makefile         |   4 +
 sound/hda/codecs/side-codecs/max98390_hda.c   | 433 ++++++++++++
 sound/hda/codecs/side-codecs/max98390_hda.h   |  18 +
 .../hda/codecs/side-codecs/max98390_hda_i2c.c |  79 +++
 sound/soc/codecs/max98390.h                   | 647 +----------------
 11 files changed, 1244 insertions(+), 646 deletions(-)
 create mode 100644 include/sound/max98390.h
 create mode 100644 sound/hda/codecs/side-codecs/max98390_hda.c
 create mode 100644 sound/hda/codecs/side-codecs/max98390_hda.h
 create mode 100644 sound/hda/codecs/side-codecs/max98390_hda_i2c.c


base-commit: 250eb16dcd515b1f03601828c316bda9e1dd5f8e
-- 
2.56.1

