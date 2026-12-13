Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797180102;
	b=ANoWz+MTFCKqZGnzdcMWqDBv/s5syguNRo1qQQJwuruzNI1G47YH788tvgsuyxIlE0aH
	 U3jifDG288otFhiGox0+eT14p9713cZXQUpM8KxkZVRn9P5Sp8BssmezttSTBmJzI+v2h
	 kUvOUfFlKNpYggd32qdol4JBNgfzNtBloKlR4OLNp18F99tUIya1PaKIwR02vnt3S+GG2
	 zgPSFeg0+lXUGnm7oc25BhYirKx4IwKC2U+OyJrGFK9oVTfwBn0WWBEMUTPlIJd5yzK4C
	 0wwerKVgemWCKo6FP7XsreDLHM7Y6Dq3qTmZy1gvil1KxjH/iPI4A6WH2OmvGE2MGeg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797180102;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=mTmNb33MZXzYGskwlPWTr2V//g+uHosgcNKmCLEXz7w=;
	b=JL5x7yV63/5GwaY68EHvV7DsS6GlOjzl6/qVEJjvTDTJ+YBs/VpFxOUWmB03FcrBmEnC
	 pEdJVljLcE78WfhIAGrqCkbagcy7yc/tfHL3EN6dy/UZEPeaxjeUwXWFL+Rdu/vCgrPCa
	 Bq8BlWt+W1kQsfi3oMKo4y7nMIqefttbj/52SCVGuXnMD7r9tEWvEGs96wmFpkXQIBPrl
	 T5usuxIUe7Y5/FSh+DCuE0H2mqBaRXDM530w9zHfOWoZik5zkMZ7Vgezq8XlImptXRGXt
	 jubyfxV59jj9jsOB0BIG9wTFTDrVU+qXvhsgIia3Ae78ftsQSR8oeC4qRKastb2muhA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hflk9G6K;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 87BB9606A31D;
	Sun, 13 Dec 2026 16:41:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hflk9G6K
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3A47A1F00936;
	Sun, 13 Dec 2026 16:41:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797180102;
	bh=mTmNb33MZXzYGskwlPWTr2V//g+uHosgcNKmCLEXz7w=;
	h=From:To:Cc:Subject:Date;
	b=hflk9G6K2zFfaY2T0/kFN2AHL2uba4g8ygx0z/NDw6J8uacWw5pD9lHsrhvlN9KUc
	 uPJzXJugVgzaztONYAY0bPALvkG57aUgrJ2xLapghuiZN5AXdaOGYebLagXp0Kovg4
	 nR4hXQSGG8S3z46/XHC9Bfba0zwCP2ioS5VLHP1JJAuWUTuSPA/gH/UQRtwbRTwisf
	 tViF8yQC4c57Za5lvdRunn68YQ9GD7BEbN4qCwbkLh/ySdybYtgOCsnUT9nFCUSqgt
	 RhsHjuxkU7s97lVIIy4TQN8u3tMpXxgylTlwjuJSWsD47rB7A3lFEwUCiRn3uRRPyA
	 rKM/YsX4lUzNQ==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org,
	Heiko Stuebner <heiko@sntech.de>,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org
Cc: linux-kernel@vger.kernel.org,
	"Software, Inc" <source@mvista.com>,
	Alex Marginean <alexandru.marginean@nxp.com>,
	Andrew Lunn <andrew@lunn.ch>,
	Andy Shevchenko <andriy.shevchenko@linux.intel.com>,
	Arnd Bergmann <arnd@arndb.de>,
	Asmaa Mnebhi <asmaa@nvidia.com>,
	Bartosz Golaszewski <brgl@kernel.org>,
	Breathitt Gray <vilhelm.gray@gmail.com>,
	Grygorii Strashko <grygorii.strashko@ti.com>,
	Jan Kotas <jank@cadence.com>,
	Janusz Krzysztofik <jmkrzyszt@gmail.com>,
	Jason Cooper <jason@lakedaemon.net>,
	Jianqun Xu <jay.xu@rock-chips.com>,
	Keerthy <j-keerthy@ti.com>,
	Laurentiu Tudor <Laurentiu.Tudor@nxp.com>,
	Linus Walleij <linusw@kernel.org>,
	linux-acpi@vger.kernel.org,
	linux-gpio@vger.kernel.org,
	Mary Strodl <mstrodl@csh.rit.edu>,
	Mathias Nyman <mathias.nyman@linux.intel.com>,
	Michael Walle <michael@walle.cc>,
	Mika Westerberg <westeri@kernel.org>,
	Peter Korsgaard <jacmet@sunsite.dk>,
	Rosen Penev <rosenp@gmail.com>,
	Sebastian Hesselbarth <sebastian.hesselbarth@gmail.com>,
	Song Hui <hui.song_1@nxp.com>,
	Thomas Petazzoni <thomas.petazzoni@free-electrons.com>,
	William Breathitt Gray <wbg@kernel.org>
Subject: [PATCH v3 0/9] gpio: Fix lifetime, bounds, DMA buffer, and IRQ teardown bugs
Date: Sun, 13 Dec 2026 16:40:27 +0000
Message-ID: <20261213164134.3360665-1-lee@kernel.org>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
X-Mailing-List: linux-acpi@vger.kernel.org
List-Id: <linux-acpi.vger.kernel.org>
List-Post: <mailto:linux-acpi@vger.kernel.org>
List-Help: <mailto:linux-acpi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-acpi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-acpi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-acpi+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

These issues were reported by Sashiko.

This series addresses nine Critical and High severity reports across
gpiolib and GPIO drivers, rebased onto linux-next.  The fixes cover
bank-count validation in davinci, gpio_device refcounting in
gpiolib-acpi, chained IRQ teardown in mvebu, pin-range error unwind in
rockchip, fastpath bitmap sizing in gpiolib, suspend context embedding
in mlxbf2, IRQ masking on remove in mpc8xxx, DMA-safe write buffers in
mpsse, and COS_ENABLE_RISING bit definition in pcie-idio-24.

v2 => v3:
 - Rebase onto latest linux-next
 - Fold Reviewed-by tags from Linus Walleij on rockchip (patch 4),
   mlxbf2 (patch 6), and mpsse (patch 8)
 - gpiolib (patch 5): extract the five fastpath checks into a shared
   gpio_array_fastpath_valid() helper used by both get and set array
   paths, as suggested by Bartosz Golaszewski

v1 => v2:
 - Rebase onto latest linux-next
 - Address v1 review feedback across mvebu, gpiolib-acpi, and mpc8xxx

Cc: "Software, Inc" <source@mvista.com>
Cc: Alex Marginean <alexandru.marginean@nxp.com>
Cc: Andrew Lunn <andrew@lunn.ch>
Cc: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
Cc: Arnd Bergmann <arnd@arndb.de>
Cc: Asmaa Mnebhi <asmaa@nvidia.com>
Cc: Bartosz Golaszewski <brgl@kernel.org>
Cc: Breathitt Gray <vilhelm.gray@gmail.com>
Cc: Grygorii Strashko <grygorii.strashko@ti.com>
Cc: Heiko Stuebner <heiko@sntech.de>
Cc: Jan Kotas <jank@cadence.com>
Cc: Janusz Krzysztofik <jmkrzyszt@gmail.com>
Cc: Jason Cooper <jason@lakedaemon.net>
Cc: Jianqun Xu <jay.xu@rock-chips.com>
Cc: Keerthy <j-keerthy@ti.com>
Cc: Laurentiu Tudor <Laurentiu.Tudor@nxp.com>
Cc: Linus Walleij <linusw@kernel.org>
Cc: linux-acpi@vger.kernel.org
Cc: linux-arm-kernel@lists.infradead.org
Cc: linux-gpio@vger.kernel.org
Cc: linux-rockchip@lists.infradead.org
Cc: Mary Strodl <mstrodl@csh.rit.edu>
Cc: Mathias Nyman <mathias.nyman@linux.intel.com>
Cc: Michael Walle <michael@walle.cc>
Cc: Mika Westerberg <westeri@kernel.org>
Cc: Peter Korsgaard <jacmet@sunsite.dk>
Cc: Rosen Penev <rosenp@gmail.com>
Cc: Sebastian Hesselbarth <sebastian.hesselbarth@gmail.com>
Cc: Song Hui <hui.song_1@nxp.com>
Cc: Thomas Petazzoni <thomas.petazzoni@free-electrons.com>
Cc: William Breathitt Gray <wbg@kernel.org>

Lee Jones (9):
  gpio: davinci: Validate ngpio against MAX_REGS_BANKS in
    davinci_gpio_probe()
  gpiolib: acpi: Hold gpio_device reference in
    acpi_dev_gpio_irq_wake_get_by()
  gpio: mvebu: Clear and synchronise chained IRQ handlers on unbind
  gpio: rockchip: Unregister gpiochip on pin-range lookup errors
  gpiolib: Avoid undersized array bitmap in set fastpath
  gpio: mlxbf2: Embed context save registers to prevent suspend NULL
    dereference
  gpio: mpc8xxx: Drop stale remove callback and mask IRQs before
    free_irq()
  gpio: mpsse: Allocate DMA-safe buffer in mpsse_write()
  gpio: pcie-idio-24: Fix COS_ENABLE_RISING bit definition

 drivers/gpio/gpio-davinci.c      |   6 +-
 drivers/gpio/gpio-mlxbf2.c       |  14 ++--
 drivers/gpio/gpio-mpc8xxx.c      |  54 ++++++++++------
 drivers/gpio/gpio-mpsse.c        |  12 ++--
 drivers/gpio/gpio-mvebu.c        | 108 ++++++++++++++++++++-----------
 drivers/gpio/gpio-pcie-idio-24.c |   2 +-
 drivers/gpio/gpio-rockchip.c     |  12 ++--
 drivers/gpio/gpiolib-acpi-core.c |  15 +++--
 drivers/gpio/gpiolib.c           |  48 ++++++++------
 drivers/gpio/gpiolib.h           |   2 +
 10 files changed, 174 insertions(+), 99 deletions(-)

-- 
2.56.1.987.g2ec0ab4260-goog

