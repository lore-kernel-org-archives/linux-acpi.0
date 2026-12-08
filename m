Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796740657;
	b=WNHmPsdtp9CSzNDmHA7D2NtVf6TEYCf8tAweW/2ZePvxXgQi7e7b4LzXlLI1uF/ncK7q
	 +x5i3nHveY9PuJquF9brwS9ppJHjuQEldu9nrvFEhalyp43I/MrvsMVT75By2a981bQwm
	 sq25GgE7aCn231fE3ZYQ52WuWIpfzGenPzZMlPrE++yqjMCYsFzHMrzhP3oAwj14penF3
	 F5L5pZGi4BwRTNkUTxVzOXxjDotaCcxUqt/idgfotyO3qWYsfqD2wxviTr0LuFwa+gsrj
	 hKU7S4MGISCpC4cuOqHTiQU8txk5cBYRPG7yQWbU7diEYM9KjJEXRwgzJ8EnZcFcFaw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796740657;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=SokaykeNd2q0FwcfC3iKGW+VuksJhpC7+c6+v2ly65c=;
	b=fH9qNG8pV6F/Prmk224KcT4hT/QFj71GdCVrAI+SBKrwItFXXzXUsP6yzr8HnzjPxHTN
	 bDDxEgIAmP9vs2w4xPQim9Xekbc9zqB3riPKxYyXLd8GU0FnRkXmkZw+duN0hZG4lCITE
	 leSpvNCILopfLu2h8hg9YADIzmBda/I90tMK9igiEiKDERuwlJw8Gu2wpaJgE2iVFnBqW
	 rqpHGj6ATmNMzg5TgGn3q+NVgSFpbXELPlowZPovPgh1xTJeibUABVMmKSFfCD5Ih/4GS
	 jaKo+fmcFRS+EOTQJtI0Tn9GGRMOE2YkYfwU82NPWNaAOREfOuhGdgxUd17H+uEQzEA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kDF9hqGb;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EEB2B606A330;
	Tue,  8 Dec 2026 14:37:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kDF9hqGb
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C9A141F0092B;
	Tue,  8 Dec 2026 14:37:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796740656;
	bh=SokaykeNd2q0FwcfC3iKGW+VuksJhpC7+c6+v2ly65c=;
	h=From:To:Cc:Subject:Date;
	b=kDF9hqGbsPoYW63+Mdj7pAFspC7TC3kimyeJpAkE75JIQsf0AdbarBYxmf4+ZCrcH
	 ObXTtHPsflbw5j7CO/XVAc9DhCm/yBLT7Gcpz8LgdDBvybEMTtXKMzEtREVJi5oGdG
	 sPt7H+TktQSPe53XuaFrZYYtuieH2gxLyYskFxCoLXpwqM+05WLS3TqPP+lj2n31Kb
	 59uZaVUbhZpSKNnXKl+9Hwx6Ms3mHeg0j+N29yIw8NY7tZ1WlOkmDuQPc1AfTgHc3M
	 fH/8HLCl7pvC8v58dCVBVnCE5ZvC8CA1WmJVvtxf+70FhNvV4gL1hXKQVMgHIozA8V
	 cy5B+n6+AbrlQ==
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
Subject: [PATCH v2 0/9] gpio: Fix 9 critical and high bugs across GPIO drivers and gpiolib
Date: Tue,  8 Dec 2026 14:36:20 +0000
Message-ID: <20261208143729.732005-1-lee@kernel.org>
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

v1 => v2:
 - Rebase onto next-20261207
 - Drop gpio-regmap patch (duplicate of Michael Walle's earlier submission)
 - Rewrite gpiolib: acpi fix using scoped_guard(srcu, &gpio_devices_srcu) and __free(gpio_device_put) per Andy Shevchenko
 - Rework gpio: mvebu chained IRQ teardown and drop Stable tag per Andrew Lunn
 - Rework gpio: mpc8xxx to mask GPIO_IMR and guard mpc8xxx_irq_unmask() before free_irq()
 - Collect Acked-by tag from William Breathitt Gray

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
 drivers/gpio/gpiolib.c           |   5 +-
 drivers/gpio/gpiolib.h           |   2 +
 10 files changed, 147 insertions(+), 83 deletions(-)

-- 
2.56.1.987.g2ec0ab4260-goog

