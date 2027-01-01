Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798840290;
	b=EPSOd4vBjo+Yn5En1hveXy6dR+78QQKISufjDmVx9/u4wZH3Ba4PrGld67TrjXFi/8Um
	 Uo4vju184ZR3ciZS8lEfH36k3HHm+l0Yd0zN7Lep4jFnnGtJReVaqbsWWtVlp1LjeUXdt
	 s6lgeq/3Mfc64s7KQfs/YN/c7QXaOMrrGFxGYDXKySmn9hlrG+i6C0nJCL08K7JlnZOKb
	 jrQ4RWjt0Nq3RgaJhIcZjMQdNXcemtLTvW5L2dAIlx4mSwhohxKroMoDERsSoRpkN0xU/
	 8dBpNGRNMwcqABl0cEGA0MHT/IqNsbGJSk0pu8hZ89Bido6Rfu2sZEaUyuuXY7ah/yA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798840290;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=cDzTj8rmbHz1JNFZS+3zl+5YqAFDRyoF88tv5HEAguk=;
	b=aGvH8M9qyERgZ8978+NFkvJzdKW5Uh3gF5dl/ayJ2SkDYCXEIYSAUjIKY5hB9Ucet3Kz
	 eeShwOUREk7u7T6MkpVRYCCufS4yrrV7mrbHQmEQxjZrbx048M/3ILpZwgq9keew32ZEG
	 ji1OmH4xeU1R9v1oxVz3saiviDSWRIYFeFVxSI6U8BASDXvvomgsDLNgJlpqL8Yy21zx0
	 7KUDdsw1r4qbS5WDEOga4xZ4SJg9WhSVQ03Crmhndykv++YlKJJc4Z7bLlNXJ0ePYeYhI
	 dApVLb2w4Z18TyjvFrfyOyndDCuX+Mfr3KfZWRjHeor4SHKzfAR69MoMzOijbyGLnbw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=crW0mgl8;
	arc=none smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F1F0F606A683
	for <linux-acpi@vger.kernel.org>; Fri,  1 Jan 2027 21:51:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F1F0F606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=crW0mgl8
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4bf379eea15so30793315e9.2
        for <linux-acpi@vger.kernel.org>; Fri, 01 Jan 2027 13:51:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798840288; x=1799445088; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=cDzTj8rmbHz1JNFZS+3zl+5YqAFDRyoF88tv5HEAguk=;
        b=crW0mgl81TgGMg3akYIktfk3kIKLA935hTcvabSRpH6S+q2nYswaxwjhwW6u6zzIN9
         sc5+6rBcYehIdfGMFzeEL1lGdsrxKR4liGeHx9eh2E+F1HyFdTeTf5lkZz61cC+DS2Vw
         Ff3yedvgtjYGzFnlkhnnyFHEuvZuRv6AMnXm9DEyglNW7EEK3DJoDRQBu5qZ6jPUfmGP
         NEFex5fn8FQ2GIs1iFNZgEgO3i4JfjtpSgOxdrDyM9Pvrawm/LGCMchJqqlwpwjS6WUY
         TQJGCmgDbFg6ZOicP5+jkTCJZaQzHoGPEO/2AU1bX7OVpKvSYXdF7dcvQfOs/PbFaamN
         q1HA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798840288; x=1799445088;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cDzTj8rmbHz1JNFZS+3zl+5YqAFDRyoF88tv5HEAguk=;
        b=HRA7QpgFujNTZGK1m5nsXc7zXvfmb+2tsVH37yOlce8slUbSsq4Td6AVrNrSVx2HDj
         IyO/3CLodjhFNjQcEPB5l4aFJ+FpR0UENWXAvqt5cRb0kh0txxMel6rhPBaesv3EGFtH
         MSodoYWHcq4I6DOZfhdhMW9sJaf3Kw6d1YyuWIRhWiVAKbOReUuW0Cy24iwWZ53vLAuf
         2o9CxEc1myx6QjDuZmLDmK9Y2PTzQweEklx5saqEPO+F7PspHJ01uvQQBXhpplA660Pk
         M9XE46U3I+Rqi742M9a/ypi67odOYht3Ffipq9ubqGCotw11rhgihCNx3ekyNs+YGHLZ
         r2JQ==
X-Gm-Message-State: AB4q+uHWYovsA4iypSGYJJY4K/ITsTnNICvMzYzVbiJap0w0x0HRU+fP
	KW8xMvAMfKPozdpKb+prIB7KdXtEdwhEwWDS/lo9y9XLgAwyfE7BMPrp
X-Gm-Gg: AZFdTZcWUuXMdkSynjIwmCKe0veWcWsm8JmvpkAD6kiFhL2PFfSrlYcetAScT/XCRkT
	f0N0v2Kkfb6HZ4M6+azebc2Bh3w28oX27LhrQGEH3Av23Vclrp1qf7nbHcWcfL7NSvaFvBb5Jjy
	i2Nbto0+QrrITYTXhWbZGvO9FOcp2bllXoTPhseD36WOj4TM2VhEMJGPai77LJgINBSNAp74cqo
	W87riDb4zxnWXmDdQvqtVd3yM3Dn9dr6cRfrVMyU+MpJzcCrQTphcb7i1y8SJDyJ5YHrLEd9o3C
	9pQRcPvGG5zRkHDXUTUt4OIaICSq6GZA1PVM5spImrL3mKseXTIzUd8aEPOoArszpQg7Ry4wqUN
	hzNTBD4klLtgaiNYMP/xs7IIGbIP10BuuAuYsikca74iszvYVgMYla5bBwj0+ve07e2xjc4YT2j
	ZJ21W4l59bpFzINsx/nmxunHPOyBYBrwzeiJJD3OR4Ib51Kot4PMTgYQAKPGFIZ670Vd5+lV1OE
	X/dVZKYqqNuiq/I26zXNncZRCEm3EsBuE6HCxPGbV5HQGl11UoCgkD4VArBxbnzE3uQ5Knmxqkc
	90b2Q5sRUq+6tDTQwSzHiUIsI5wbAuCLFkx1MCcT6yzCcmDbBLADhJb8bHzmNmt2pqi1g5Qeufv
	4h2+gYUeLOjBmY8ZcVTAXpUhGi0mmZ+Yl4aQVs8HiU9qQNxQxhHpOsjjE
X-Received: by 2002:a05:600c:45c3:b0:4bd:ab80:92f5 with SMTP id 5b1f17b1804b1-4bdcf8aa30bmr494822785e9.15.1798840288111;
        Fri, 01 Jan 2027 13:51:28 -0800 (PST)
Received: from 1Z10 ([2a02:b123:8013:8f63:31aa:646a:d6be:36ad])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb102b098sm872161115e9.7.2027.01.01.13.51.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 13:51:27 -0800 (PST)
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
Subject: [PATCH v10 0/3] ACPI / platform/x86: Add Lenovo Yoga Book X91 haptics support
Date: Fri,  1 Jan 2027 22:51:21 +0100
Message-ID: <20270101215120.1106701-5-mauriziocasciano7@gmail.com>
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

The Windows Yoga Book firmware lacks the properties needed by drv260x.
Use the existing X91 board data to describe the two actuators.

Changes since v9 [1]

- Keep the supplier fix unchanged and add Hans's Reviewed-by.
- Use Hans's selective ACPI quirk [2] with the ID initializer style
  used in this tree.
- As requested by Hans [3], leave platform DMI matching unchanged,
  select the Cherryview GPIO group and put both motors in the
  existing I2C array. Drop the private registration and exit paths.

On an X91L with controlled module loading and a Halo service restart,
both Shift keys triggered their respective motors after suspend and
resume. In a separate boot, I reloaded x86-android-tablets once
with Halo stopped. Both motors responded again after restarting
Halo. The first right tap felt weaker. The BQ27542 returned a live
voltage reading before and after the reload.

In KVM with the Cherryview driver built in, the tablet module
reloaded 50 times on each simulated X91F and X91L. Both motors and
the battery returned each time. On a simulated X90, patch 1 let
three test consumers bind instead of waiting for their GPIO suppliers.

As discussed with Hans [4], this assumes the I2C buses and GPIO
providers are present at probe. In KVM, a missing I2C4 or a busy
motor address also removed the gauge. Forcing a GPIO provider to
bind late caused -EEXIST on board reload.

[1] https://lore.kernel.org/r/20261229231729.1593026-5-mauriziocasciano7@gmail.com/
[2] https://lore.kernel.org/r/1d182635-6f6d-4cc7-9fb8-a804713c9879@kernel.org/
[3] https://lore.kernel.org/r/7535d3ca-39c7-45a3-9d86-a91298a0edca@kernel.org/
[4] https://lore.kernel.org/r/fda2be1c-28a2-4de7-afa5-6e6b9679fbda@kernel.org/

Previous revisions

v9: Group the supplier fix with the ACPI and haptics patches.
    Keep the fuel gauge independent of motor setup failures.
v8: Drop v7 1/3 and the pinctrl preload per Hans. Split the headset
    and haptics submissions. Use a level-low IRQ and declarative
    actuator clients instead of the notifier.
    https://lore.kernel.org/r/20261229115813.791807-4-mauriziocasciano7@gmail.com/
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

OpenAI Codex assisted with the board code, test harnesses, analysis
and patch descriptions.

With Best Regards,
Maurizio Casciano

Hans de Goede (1):
  ACPI: x86: Skip DRV2604 I2C client enumeration on Lenovo Yogabook
    YB1-X91

Maurizio Casciano (2):
  platform/x86: x86-android-tablets: Associate GPIO nodes with suppliers
  platform/x86: x86-android-tablets: Add Yoga Book haptics

 drivers/acpi/x86/utils.c                      | 26 ++++++++++-
 .../platform/x86/x86-android-tablets/core.c   |  6 ++-
 .../platform/x86/x86-android-tablets/lenovo.c | 45 ++++++++++++++++++-
 3 files changed, 73 insertions(+), 4 deletions(-)


base-commit: 47c288728a64eb14e1a8f739bcb6309dcb0173e7
