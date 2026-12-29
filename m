Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798545564;
	b=efd5ANC+KMno9klJLnlG2PnXmHYNYga81D1Wm1uzdb6/mAZHQa1XIw91ADX05Jvuo5BY
	 F2cKBpadMmFHzNT8c09rx8pMDTpURvM7hEWM90VO3e8apozWDdu1xtmTCkFICfqbPia0c
	 n6XQIVUHiOfv5nzyZD5YxR2uoMMEp43AA40KN1i7zsL9SU3kNcRSfltxmrB8iODmPNiUH
	 w/YYHovMuIi9GWgvKtq253VbkjBSK56K8Iz+5PFqs3worY3b42M1yM8oW54NowxIO/eZz
	 NF993+30X1nw4Hsyrp5ty4O7wkMBEP42e8hFyW3J+HQl8x5p/c/IW4KfLKyqtuc1nsg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798545564;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=wrmhz9oZ52mTun3B5u+/Lng3gbLfD1Ot8KAikhS9jkI=;
	b=NWNVfACcCsSALxu7jWFU3ACqrH1EAxwi2sqhqWgFJ1RGnhvpzcUYh2zWlIsyRNQIEOYn
	 dbr5hKKlpJv02XWj7fffY6rbwl9Hsxu4FKm7pkTysUyztRivq4zm/5QKKvMxiyuwxg7MF
	 ZPNZlMd2WwKK2ugCAE93E/5MXIOHyOrwLxdjeGJyRUxuI6wmqvN3j0OgKFUk79pHgRa2J
	 djKYWY4FKasdvsi2eWysOQ/scc0uN4EBNBdFVWqVM0IBG36IYswqh+JjmVXHioueAcC2O
	 j8+y9D+e3L52yGvYBJeh9EMwUFDNgO/oxw4VW43pfKZJdR7iOfPlhMn12x858HfQ5Pw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="w68vUM1/";
	arc=none smtp.remote-ip=209.85.128.42
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 79F16606A330
	for <linux-acpi@vger.kernel.org>; Tue, 29 Dec 2026 11:59:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 79F16606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=w68vUM1/
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4bb64ef5a00so40948995e9.3
        for <linux-acpi@vger.kernel.org>; Tue, 29 Dec 2026 03:59:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798545563; x=1799150363; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=wrmhz9oZ52mTun3B5u+/Lng3gbLfD1Ot8KAikhS9jkI=;
        b=w68vUM1/1BCuXIFSOCuZx6mTqDoKR7JE1wqfKnUU1X5/yl593h5eax4alzSsHX4gUZ
         2s84XahBcDdQSCrVLlcQ+ymVZFguIYEfxIXnXbN87o/Sm+kVLX2dZLm4ET2HoEcYgvg7
         t+mByJrfmpTIieok7N7HMeqBLRuCBtKVIo2480xoCXtJmlzbSbzN5MI+gKDJGQKThkvj
         lyQ7CLAwzrve/lSC/ByVGFxVDUbEPfed7er6XjLRGVcEFxsnIFMctmt9FqyDU+Xfr5gm
         h0TLoI6lCX9IASmx9+KDjqN7uajiSiUpxi6kGCOnwGgy9a89ml8pu9FHpX31ur7/BuAK
         3okw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798545563; x=1799150363;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wrmhz9oZ52mTun3B5u+/Lng3gbLfD1Ot8KAikhS9jkI=;
        b=L/yHIjGf5zK6ndbVeMANl2iXLpIQJ809E0QqQno+Fd1nKmnCbCbRqHplAQkgWWrWIl
         lj7YJYCxvOa8wsME8o7nFsVqTCvXycupxYPnhztMp/RkcroWD9MpnEpTY6FS8DrLkzHB
         saKx4mzIPRUlmiWKVKu81H7ojOOofc2drNN4NzTM2qoA1Dy6x4O/8qMoluhb7f4GYNGZ
         oe3QWw/h5S7JsnH6gT5k8AL2K9zX3n5KWuAmVsPR4aI3DsqkZM+iQ9EoZdccK2bDD38w
         KsXoHG5LBphRn7mYNA/3lmb8OWEj24VIl8cD9mxO9Ed3eIRezcsiZCIBx1XBCcibIAfS
         WVgQ==
X-Forwarded-Encrypted: i=1; AL+hErE1IVePFU6m+WejVOolP2dLWtv/2aS9BDko8YFmh+C/HPfYjps0ZUZZvSRkB9oTpBlmshDYRbPir8ku@vger.kernel.org
X-Gm-Message-State: AB4q+uGm8lay+hxGlw5J1SbmcgBl92yx0oEunp6o9LGZ/YJyJeblfk7Z
	f8ggV1p2sMI1aLWRVLolfjFsu1gHufe3Rsl0vhBJpQ052ltTDZdg0ZGz
X-Gm-Gg: AZFdTZckroJahOOv1g7U6UyX78tOoqLjZKXEZ3ddK30jQfepCugoe/q5JfBarIFe1Dl
	fREHQha2ABJMQqn2qpEPoWIJtkEf5Om8nBnjNH1DTyu9RkN4XwI8d7m4uXTloPiobj995IFeLoj
	nw6E1qaZ9kFU7rd2We1dnJEhrZWTF6f3KvWPoEB9LTDMOA20/HTLTlIHmar56RX3zRUFWOHsLlI
	gNlKcyUoD2zJTPyHyYBmlfUqQmBaofyekkvN7MSoBiIZUng5UXuH7UqikwPnZWbawDAfKARgW1f
	3pXsVSq0Rk1C9O4obu5DAquGzlBw+Os8Bf2bIvc4uZQz8fb/TBdGtKOuGanTH75e4f4hby/3dDN
	dBmSiFT7Jgq9YhR6cee5e4tZDhu8JwjxPe4JYrj1Hkb8r2mjmPsgMQ+a3iNgUoNg/ugtXAKMSAF
	gEoVxi4KKyynyac/stdkDqlSYptdvHIDTTg5GaFQS8n+UHvOiFUksdytBWLQcrHc3DkFnM6Levv
	Kp9hqlhzwmzY3/+U0XlY2jsXGhM0H7RXEJidUiWt2un7R3WjZYjRI5DJh/S82lcuUyhJdTMBh5K
	ubSIpCKSEhcsmKtcZ/Eflg5fzP5eBQaNid/d2L4g9lgIv951wnKUB1ZSV6+eAfPUouvXXrZIuOw
	dxxRN9iVQdzROJlYRjmr37yYk/ziaQj36WKA=
X-Received: by 2002:a05:600c:8b74:b0:4bd:be32:98a2 with SMTP id 5b1f17b1804b1-4bdcf8924f0mr351484115e9.11.1798545562790;
        Tue, 29 Dec 2026 03:59:22 -0800 (PST)
Received: from 1Z10 ([2a02:b123:8010:c32a:b9be:3c1b:5ce4:5220])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef02241455sm63870006f8f.23.2026.12.29.03.59.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 03:59:22 -0800 (PST)
From: Maurizio Casciano <mauriziocasciano7@gmail.com>
To: hansg@kernel.org,
	ilpo.jarvinen@linux.intel.com
Cc: platform-driver-x86@vger.kernel.org,
	i@rong.moe,
	dmitry.torokhov@gmail.com,
	jekhor@gmail.com,
	rafael@kernel.org,
	lenb@kernel.org,
	linux-acpi@vger.kernel.org
Subject: [PATCH v8 0/2] ACPI / platform/x86: Add Lenovo Yoga Book X91 haptics support
Date: Tue, 29 Dec 2026 12:58:14 +0100
Message-ID: <20261229115813.791807-4-mauriziocasciano7@gmail.com>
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

The X91F/L firmware describes two DRV2604 actuators without the
properties needed by drv260x. Following Dmitry and Hans's advice,
leave those addresses for x86-android-tablets and describe both
clients there. On the X91L the firmware power methods are empty.

Please take the two changes together. The first leaves the devices
uninstantiated until the second provides the board information.
The series also needs the separate patch
"platform/x86: x86-android-tablets: Associate GPIO nodes with suppliers".
Without it both consumers remain deferred under fw_devlink on the
X91L and in KVM. There is no dependency on the TS3A227E submission.

Both clients bound to drv260x on an X91L with the prerequisite.
Both reported GO clear, rated code 0x51 and clamp 0x90. After
loading the modules in a controlled order and restarting the Halo
service, the two Shift keys drove their respective actuators after
resume. I also tested registration and removal with synthetic ACPI
devices under KVM. The X91F has only been simulated. This series
does not enable the Android X90.

The exact DMI match excludes any product with an extra suffix from
the whole board entry, including the fuel gauge. I know of no such
shipping variant. A synthetic suffix matched the old board entry
without matching the ACPI quirk and caused an address collision.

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

Maurizio Casciano (2):
  ACPI: x86: Skip DRV2604 enumeration on Lenovo Yoga Book X91
  platform/x86: x86-android-tablets: Add Yoga Book haptics

 drivers/acpi/x86/utils.c                      |  6 +++
 .../platform/x86/x86-android-tablets/dmi.c    | 12 ++++--
 .../platform/x86/x86-android-tablets/lenovo.c | 43 +++++++++++++++++++
 3 files changed, 58 insertions(+), 3 deletions(-)


base-commit: 47c288728a64eb14e1a8f739bcb6309dcb0173e7
prerequisite-patch-id: 32f51069965a5c89338bf988d5e5f3cab00377b0
