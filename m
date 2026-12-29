Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798586258;
	b=LrI1YcOrePJypPB17lGnwo5Tr5x9UrdaDUaJ7kqzWus39CIKPcyZgPldtD/24m9gy2FL
	 O0HA674EQ3jWwN8Xfh66QRdDO6EIlF21KuSIAI3sdGZb78hU7+MBEvhCpCrBny6YDquKM
	 F5ioP5KS6cOcxk+22hFsBeh7xmxIzrXy8VgiJWjyvs/HQcVpAJBtaVdSEUUH0VEA23Os7
	 pyQLJGDjGHLKS+Q2kDFlRS3xHmI/GOUkMB1gqrzXEx0vN+efmmzf/pPJJQWyKP3l3FuZ6
	 S4nQsh9wK2frW26nx7mlYSmYEpqv4KNuqlHF7lsOQChDX8TnbrdNuzHoKandh5iNAXw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798586258;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=sNPuDK2mQ2/3Uhu2TE6lj4unNOtHZUFAyhqQP//yXdA=;
	b=ibaAnjItejypGcg1yNywV9oxmD73EIf+mea6vahNJVdwRUeO9sp0sji0RCQo6m4dPjph
	 RE1Ub4tBdUacpnneDQg13rcnLScqHCl4jofUxf28C4/FZYkCza+7Yi5/wXIsDP/ma7Wl3
	 yH9t61P0NtX5ceNqdOAY4FNxten63KW19/BVnd0VI168OzCiucyeu3WUrezySABNYwtDW
	 4cH6qazYpHVCHIT8vqkdYNBB4OqTf1IZW55vWAx0kCeS3tOeViWcPbrQ5pcJZX4q7fjUE
	 wwFvUVp1FHXzdNu2c5/5nLBlgbbjcNcCDaBFTLhcyJLKHSMspCnr+Hr6PjdBF8AGd1Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OQnvQAyY;
	arc=none smtp.remote-ip=209.85.128.42
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 146F9606A335
	for <linux-acpi@vger.kernel.org>; Tue, 29 Dec 2026 23:17:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 146F9606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OQnvQAyY
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4bd84544573so44223665e9.0
        for <linux-acpi@vger.kernel.org>; Tue, 29 Dec 2026 15:17:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798586256; x=1799191056; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=sNPuDK2mQ2/3Uhu2TE6lj4unNOtHZUFAyhqQP//yXdA=;
        b=OQnvQAyYnCO3e6RkAAkdbJ6VetiRzfbhwaqtLBQTmU3py31yoSaJSAXawppRD9JsS6
         vmtSwdA1PeyhPSNj9CUMkKhPKW4pCQ1TcVLevMURXZI0zZuxPNmH+jE4T3FmGLzC7DN1
         GBCrPERYl01QZCSjMQesQvExyywmZe4RRizSVivJ3l+NMON23JQBbMLbSchW1bxGP6NX
         WD+BFFC3g/EuE1QTgpCSv4BVXnburUaOSrZzarb9fkNzSEBwiIYKCf713UZhADXVN2uJ
         XKoHg/sKTv40xyXW9PPqPj4WuUVYm8gRSUQ7l3Hfiw3RiSx3xeW6vXCvW1ivlfpB/vwY
         OU5w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798586256; x=1799191056;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=sNPuDK2mQ2/3Uhu2TE6lj4unNOtHZUFAyhqQP//yXdA=;
        b=rVIA51o9yE5zw3YBJ4znAMWQgF8PI+5cwFUlvNXrXLhzJTi53bS4BFDGxe4o0+DVXm
         S+Xx2T+rP3F0ic7qaR+kWoyW45bIJDeEkXD+XReMjdR7+ndsqiqZrZP0+g01HuG95blE
         0d1UcxGoyG9Bnf5YUTYB6LU64Jh+N+Fh+mGyifWmb5yf7PRnKj+LRH3ZlAqb7g2BsnJo
         DbOeyPOljgBpdKkmarnDh3k84zhBObQTzr+sWPMnpmQvA2BKrQ7JDl/2uGwk4YDy5vk5
         +mLgqgUjRo54dFByanAGlbWMeaWnbTFjazWqmP8GG4IQzTbag30dWKEw3ITpzvP5A5rK
         1QqQ==
X-Gm-Message-State: AB4q+uFCAORKFgtgI162synN3SOQx9FXReAZ+ar8dcmh8Yhu1nmFWC8l
	DMYMqTra2qRiQDDeFS6uqBG6MIxZTUh31iqm/ZiXGVSB3TeROdBFpl0g
X-Gm-Gg: AZFdTZeTZm22UoB+4A07bjIJAYTLT+5t2MCSIixjHPB0wrg0+iA2h7Y97Y3BsdIEhsB
	Ob8ZrgJsS0+67DxbqjPizWmvg17RdmEIlxZxyvxrgXNgWBaW+vw8kFjKOHvZlyL0eTL8oNS9B+P
	ARIl7OLnjml3dEfMrYybQ20v4dbSaT/XJoEeb7C5eCPDzFwIausbUOk/h4z+Zk/n045Th1aZwDg
	k03+n4ve4Nolm4+3kr8hp3oVBkRb8+xuHUmXI04ld8vmeA6VsjOFbUaLj0IqISJmj5brXtU/g2m
	gTK95XsLgqNxWlkXTvoaD3RxsoeRoud2g3MzZFmaxKsuP/2OLzQvcGAOq515/ieuhrtbqqxmjMt
	bBpczYxTw/EnBzHMB2MMAByW5AlS6gF+f5kBNP9C9/kYjRMjt0Sa1r4H8K77K6kaPVCjFTSR9ne
	N3UDy83dzf97B8ekNNaFieZO/cO65HnEcBR1m4/OAzjuCf07fz/fHGLoOKZEZe/EVT2wzqO9KKD
	b6J2yhH2wfh9KH/CaPCj9f0+dce/chAj+nktNmdLNgibqLMl/AM8YX8AVeC6d8aDbx9GIym6KnE
	ewViMw/ymxRxOmczR3su/DWQqKFcJikyC57LSI9woOF5/3ub0BEW6bmZFThqSOAUu+QAs6OZ0Vz
	7zj7NTrjFyn7bHwii9bu+RUwzoViOUs2kt/g=
X-Received: by 2002:a05:600c:1390:b0:4bd:d632:42bc with SMTP id 5b1f17b1804b1-4bdd63245cemr352157535e9.17.1798586256194;
        Tue, 29 Dec 2026 15:17:36 -0800 (PST)
Received: from 1Z10 ([2a02:b123:8010:3806:90af:2475:93d7:991b])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae2f96d9sm1044406265e9.8.2026.12.29.15.17.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 15:17:35 -0800 (PST)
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
Subject: [PATCH v9 0/3] ACPI / platform/x86: Add Lenovo Yoga Book X91 haptics support
Date: Wed, 30 Dec 2026 00:17:29 +0100
Message-ID: <20261229231729.1593026-5-mauriziocasciano7@gmail.com>
X-Mailer: git-send-email 2.53.0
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

The Yoga Book X91F/L firmware describes two DRV2604 actuators but
omits the properties drv260x needs. The X91L firmware has empty
power methods for both devices.

Patch 1 fixes GPIO supplier resolution for existing GPIO controllers.
Without it, both actuators remain deferred under fw_devlink. It can
be applied independently and is the only patch intended for stable.

Please take patches 2 and 3 together after patch 1. They reserve the
two I2C addresses for x86-android-tablets and describe both actuators
using the existing drv260x driver. The independent TS3A227E patch
is unchanged and is not required.

Changes since v8
- Put the previously separate supplier fix first as requested by
  Rong Zhang. Add his Reviewed-by and Cc stable to that patch.
- Register the actuators in the X91 board callback so an unavailable
  I2C4 or occupied actuator address cannot remove the I2C1 fuel gauge.
- Attach only the GPIO supplier needed by each motor. Reuse the
  existing helper within the module and check the ACPI UID first.
- Serialize actuator registration and removal with controller unbind.

This replaces the standalone supplier patch and the v8 haptics series:
https://lore.kernel.org/r/20261229112119.738412-2-mauriziocasciano7@gmail.com/
https://lore.kernel.org/r/20261229115813.791807-4-mauriziocasciano7@gmail.com/

On an X91L I tested the tablet module with the ACPI change, Cherryview
built in and no TS3A227E board patch. Both actuators bound to drv260x,
with GO clear, rated code 0x51 and clamp 0x90. The gauge remained
available after rebinding both motor drivers and after suspend/resume.
I loaded the drivers in a controlled order and restarted Halo.
Both Shift keys produced tactile feedback after resume.

In KVM I checked 100 load/unload cycles and simulated both X91L and
X91F. With I2C4 absent, the gauge and right motor client stayed
registered. A late left actuator needs a fresh tablet module load.
In 16 KVM cases I removed or preclaimed each of the four GPIO
controllers in turn on both models. The gauge stayed registered
through three load/unload cycles per case. If ACPI renumbers the
controllers, the board skips motors whose supplier UID no longer
matches.
I also held the mock I2C4 controller in its remove callback during
board load and unload, 50 times each per model.

I have no physical X91F results. This does not enable X90 haptics.
The exact match excludes extra product suffixes from the whole board
entry, including the gauge. I know of no such shipping variant.

Revision history (platform series)

v8: Drop v7 1/3 and the pinctrl preload per Hans. Split the headset
    and haptics submissions. Use a level-low IRQ and declarative
    actuator clients instead of the notifier.
v7: Track GPIO providers by client identity in the notifier.
    https://lore.kernel.org/r/20261224232935.572695-1-mauriziocasciano7@gmail.com/
v6: Move actuator quirks out of Input and preload Cherryview pinctrl.
    https://lore.kernel.org/r/20261224213413.404893-1-mauriziocasciano7@gmail.com/
v5: Isolate optional IRQ failures and move haptics to a separate
    Input proposal. Drop live codec and actuator node attachment.
    https://lore.kernel.org/r/20261224015911.1697193-1-mauriziocasciano7@gmail.com/
    https://lore.kernel.org/r/20261224022339.1755098-1-mauriziocasciano7@gmail.com/
v4: Set the switch reference to 2.7 V and insertion delay to 1 s.
    https://lore.kernel.org/r/20261223231945.1332841-1-mauriziocasciano7@gmail.com/
v3: Replace codec GPIO lookups with a software node and reprobe.
    https://lore.kernel.org/r/20260829225729.395270-1-mauriziocasciano7@gmail.com/
v2: Move actuator GPIOs to board data. The revised three-patch set
    dropped the separate GPIO provider change and optional-vbat
    dependency of the first attempt.
    https://lore.kernel.org/r/20260827181627.2427880-1-mauriziocasciano7@gmail.com/
    https://lore.kernel.org/r/cover.platform-v2.1787872237.git.mauriziocasciano7@gmail.com/
v1: Describe haptics, headset detection and codec GPIOs.
    https://lore.kernel.org/r/20260826132233.3342481-1-mauriziocasciano7@gmail.com/

I asked OpenAI Codex to simplify the board changes following review,
verify firmware assumptions and test in KVM and on an X91L. It
helped write the code, tests and descriptions and analyze traces.

With Best Regards,
Maurizio Casciano

Maurizio Casciano (3):
  platform/x86: x86-android-tablets: Associate GPIO nodes with suppliers
  ACPI: x86: Skip DRV2604 enumeration on Lenovo Yoga Book X91
  platform/x86: x86-android-tablets: Add Yoga Book haptics

 drivers/acpi/x86/utils.c                           |   6 +
 drivers/platform/x86/x86-android-tablets/core.c    |  14 +-
 drivers/platform/x86/x86-android-tablets/dmi.c     |  12 +-
 drivers/platform/x86/x86-android-tablets/lenovo.c  | 142 +++++++++++++++++++++
 .../x86/x86-android-tablets/x86-android-tablets.h  |   2 +
 5 files changed, 167 insertions(+), 9 deletions(-)

base-commit: 47c288728a64eb14e1a8f739bcb6309dcb0173e7
