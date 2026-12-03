Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796331374;
	b=OC7pDbdgMypfWR1XKn877CGwiiJOjIwNo6DqKPhI4Ut8nDauj90duPeCIhLPVQjxQcDb
	 A5izpxksb6KYg593DA//dKNFI6HdW+JFlKPNj0aMSAGbJ1kN7+0I+lg54hLeNC8PJaPIr
	 AQt3NbTgpIqEF240WcBe1mYbw7nTqghH0ThDtm4lp6m/2+JrlI1PNx80s1gcwGs/e6Yhs
	 KJe6MTiI7oF9iBpEAhwdBdTEYUVEhARUVMd1ektwnhyqfpRI9MwFnUAda+3NhN7m8Hg58
	 JoD3PZF04lhRr7uU2K+KelDMOhkLeg8s3kAL0oYpCL2UwfL52QldmAp0QlwF5IWDmpw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796331374;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=xfv4J4DM2aQHpaVLsQ38G17ta+mbC69bYJ+d5XW+P7M=;
	b=Zka9m1GgzQhUAI3GyE+vc//IIOpsDNse2dgn/m8B6jKb3iXPSMJr9ppFaYZ1yCd9DtZF
	 jVjGv08dwzRgmwUss/FXKFlTpmLkm8MUL3KC5IYH+r6ddJbD9lW6ImF/BXTUdDz2q/bGS
	 +R9vNOAyhwSE/4O1Bb4PDmDFww3InHNHEUQCXMj1VOID/KuxYma8R6W2J5u5PH02gojKc
	 gJHeT+kaYImX1cd6gilHwl3/EepUNCmJGKddYcOyJMwMs6GywrNZwvlUJbB2tJFGWUhQG
	 aHfw/InwleT6uXyLMr3N3DBJNXxchFFeNXo1lCyCOPPyMuS0u//wvbUlXeJIrTVO8dQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hxXPKCGY;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5BB35606A32C;
	Thu,  3 Dec 2026 20:56:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hxXPKCGY
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 348FF1F000C2;
	Thu,  3 Dec 2026 20:56:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796331374;
	bh=xfv4J4DM2aQHpaVLsQ38G17ta+mbC69bYJ+d5XW+P7M=;
	h=From:To:Cc:Subject:Date;
	b=hxXPKCGYvFzJ+JJ4EqleZu7VBNTwhFmZotcnbfMVicgV1tqpVI7Gold8J+8cMJYct
	 +gXzZynSoijLWXZG0PtPaDB5YbKfkkF3aZhGLzkGDy1IdltyaUmghlZ9Gq7c/fAKze
	 ob8IWOYo91PWPwHu43fOKgEYRWUBn5p76jj+LdwBKd/2vySsliM2P1EPlhxdtWafHb
	 N5/nv2r2h9INwNJqAS3wpsoQnq9VH/MUJynCrVqcmKIPLZHH9eJuN/Zr2eg06h2sTE
	 0TRnUzH4tF1X6hxyYDepbMFut2Thj/eB6vjplAneWyJiA4AFIhcV7SUG+VsiFf2JIk
	 U818d5pNHDy7A==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org,
	Heiko Stuebner <heiko@sntech.de>,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org
Cc: linux-kernel@vger.kernel.org,
	Alex Marginean <alexandru.marginean@nxp.com>,
	Andrew Lunn <andrew@lunn.ch>,
	Andy Shevchenko <andriy.shevchenko@linux.intel.com>,
	Arnd Bergmann <arnd@arndb.de>,
	Asmaa Mnebhi <asmaa@nvidia.com>,
	Bartosz Golaszewski <brgl@kernel.org>,
	Grygorii Strashko <grygorii.strashko@ti.com>,
	Guangshuo Li <liguangshuo@mail.sdu.edu.cn>,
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
	Mathieu Dubois-Briand <mathieu.dubois-briand@bootlin.com>,
	Michael Walle <mwalle@kernel.org>,
	Mika Westerberg <westeri@kernel.org>,
	Peter Korsgaard <jacmet@sunsite.dk>,
	Rosen Penev <rosenp@gmail.com>,
	Sebastian Hesselbarth <sebastian.hesselbarth@gmail.com>,
	Song Hui <hui.song_1@nxp.com>,
	Thomas Petazzoni <thomas.petazzoni@free-electrons.com>,
	William Breathitt Gray <wbg@kernel.org>
Subject: [PATCH 00/10] gpio: Fix Critical and High issues reported by Sashiko
Date: Thu,  3 Dec 2026 20:54:58 +0000
Message-ID: <20261203205606.3905705-1-lee@kernel.org>
X-Mailer: git-send-email 2.56.1.915.g69d5ec7298-goog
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

Cc: Alex Marginean <alexandru.marginean@nxp.com>
Cc: Andrew Lunn <andrew@lunn.ch>
Cc: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
Cc: Arnd Bergmann <arnd@arndb.de>
Cc: Asmaa Mnebhi <asmaa@nvidia.com>
Cc: Bartosz Golaszewski <brgl@kernel.org>
Cc: Grygorii Strashko <grygorii.strashko@ti.com>
Cc: Guangshuo Li <liguangshuo@mail.sdu.edu.cn>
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
Cc: Mathieu Dubois-Briand <mathieu.dubois-briand@bootlin.com>
Cc: Michael Walle <mwalle@kernel.org>
Cc: Mika Westerberg <westeri@kernel.org>
Cc: Peter Korsgaard <jacmet@sunsite.dk>
Cc: Rosen Penev <rosenp@gmail.com>
Cc: Sebastian Hesselbarth <sebastian.hesselbarth@gmail.com>
Cc: Song Hui <hui.song_1@nxp.com>
Cc: Thomas Petazzoni <thomas.petazzoni@free-electrons.com>
Cc: William Breathitt Gray <wbg@kernel.org>

Lee Jones (10):
  gpio: davinci: Validate ngpio against MAX_REGS_BANKS in
    davinci_gpio_probe()
  gpiolib: acpi: Hold gpio_device reference in
    acpi_dev_gpio_irq_wake_get_by()
  gpio: mvebu: Clear chained IRQ handlers on unbind
  gpio: rockchip: Unregister gpiochip on pin-range lookup errors
  gpiolib: Avoid undersized array bitmap in set fastpath
  gpio: mlxbf2: Embed context save registers to prevent suspend NULL
    dereference
  gpio: regmap: Use resolved chip->ngpio for default ngpio_per_reg
  gpio: mpc8xxx: Drop stale remove callback clearing chained handler
  gpio: mpsse: Allocate DMA-safe buffer in mpsse_write()
  gpio: pcie-idio-24: Fix COS_ENABLE_RISING bit definition

 drivers/gpio/gpio-davinci.c      |  6 +++++-
 drivers/gpio/gpio-mlxbf2.c       | 14 +++++---------
 drivers/gpio/gpio-mpc8xxx.c      |  9 ---------
 drivers/gpio/gpio-mpsse.c        | 12 +++++++-----
 drivers/gpio/gpio-mvebu.c        | 15 ++++++++++++++-
 drivers/gpio/gpio-pcie-idio-24.c |  2 +-
 drivers/gpio/gpio-regmap.c       |  2 +-
 drivers/gpio/gpio-rockchip.c     | 12 ++++++++----
 drivers/gpio/gpiolib-acpi-core.c |  9 +++++++--
 drivers/gpio/gpiolib.c           |  5 +++--
 drivers/gpio/gpiolib.h           |  2 ++
 11 files changed, 53 insertions(+), 35 deletions(-)

-- 
2.56.1.911.g883d8bcb20-goog

