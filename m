Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=82.195.75.108
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796861825;
	b=jLv59A+5kmXshsysEx8QLhcFkQ10H3d60Ma73usM/HnKFke9EWuQAOFBGvu2r2/fgV/T
	 hcSmI+nC1Mcopagl8sbwKI+VC+Q2w4cMTh1uUXXm6NT+H2AGmQitT+xGJGIrBSmzlpJSh
	 UIBX2YBru46eqgbFSqxcn+74dUGOmDjNWDUcKGm30D7EyJM+K6C2D1XcwhF6tLETjXwTQ
	 naksD9bV4xngHkbaclvqj79QktudrjrKmeBPjMTVu0Wkt0DtgeT4UC1HuGk9QJopalfLn
	 IPEdTo3j1Mqf6is2T0rtAGw2VyPHHf0aJLSzpkpadTLo0vh9v7YFOSySooWAmQcZ5kg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796861825;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-Debian-User;
	bh=50eFmhOGoRAUN3jT3jKAmw7YOXf9pJGKBNChm4/LktY=;
	b=miLrguoFfL9EAPvRFtuYdxImefVJI2M1rtizQkveHc2wVBtcKytWjENT8hvxpHNjtBWe
	 B+TXuCRxpZrVij21r/yx3W1+eXw6QI2PIpGURMcI1aYgkwn1xndkcUf9HfrX+E9EDZh3H
	 VniQ5BePvgJyv/7/Ce8EJ/h5bPvHNfxrruqBoUhHzpAH8kVaZEcQD5LevFy78Tid4XbWy
	 yWaMIXBCMYwRR5egz6zVEzok1G8U3vYTiE1PWqJ5itSdeZixfxe4OWu19TIRaXrVSfYvH
	 ZFUuobbYvPYa5LRqnUNUW5JGLmdUnifpDZDxYhG8KHFGBi6Rq/rp6q0O1MusFg2JIXw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=debian.org;
	spf=pass smtp.mailfrom=debian.org;
	dkim=pass header.d=debian.org header.i=@debian.org header.a=rsa-sha256 header.s=smtpauto.stravinsky header.b=UuqwXhJL;
	arc=none smtp.remote-ip=82.195.75.108
Received: from stravinsky.debian.org (stravinsky.debian.org [82.195.75.108])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 77625606A327;
	Thu, 10 Dec 2026 00:17:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 77625606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=debian.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=debian.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=debian.org header.i=@debian.org header.a=rsa-sha256 header.s=smtpauto.stravinsky header.b=UuqwXhJL
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=debian.org;
	s=smtpauto.stravinsky; h=X-Debian-User:Content-Transfer-Encoding:MIME-Version
	:Message-Id:Date:Subject:Cc:To:From:Reply-To:Content-Type:Content-ID:
	Content-Description:In-Reply-To:References;
	bh=50eFmhOGoRAUN3jT3jKAmw7YOXf9pJGKBNChm4/LktY=; b=UuqwXhJLbEwuDk/5+jbLnXq2B1
	Tb5OOgoVzJ6CFSmIbOve5xaL4vd/EssWmlp06jQvT+h1rodAfdB+aPGxfmW1frFIaQsOaj3joMqXu
	vTQax12HD5yzlEGlDnGd4HSyih0LFbONR5H3Sw2Qp1GvdXhqnhdQw9e4jbsOwDTn5yIuaKNxVDRnc
	PxxAWyI+31OitIXJYkXchY87QtSJArjuKFG8zLGtG7pglVt8iYe2LpoAsHOILLru5fZVPcKsmchuR
	+Mu/Hyk3oDcZTaB31o7sZA9eZyU0qFdMzSQtv+iU1K0JofKdBpEtFNy3rzEzALRYQWzBp5RunmvtR
	XHoMomZw==;
Received: from authenticated-user
	by stravinsky.debian.org with esmtpsa (TLS1.3:ECDHE_X25519__RSA_PSS_RSAE_SHA256__AES_256_GCM:256)
	(Exim 4.96)
	(envelope-from <fourdollars@debian.org>)
	id 1xbRq7-0008OS-0n;
	Thu, 10 Dec 2026 00:16:51 +0000
From: Shih-Yuan Lee <fourdollars@debian.org>
To: Mark Brown <broonie@kernel.org>,
	Andy Shevchenko <andriy.shevchenko@linux.intel.com>,
	Mika Westerberg <mika.westerberg@linux.intel.com>,
	"Rafael J. Wysocki" <rafael@kernel.org>
Cc: Len Brown <lenb@kernel.org>,
	Hans de Goede <hansg@kernel.org>,
	=?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
	Daniel Mack <daniel@zonque.org>,
	Haojian Zhuang <haojian.zhuang@gmail.com>,
	Robert Jarzmik <robert.jarzmik@free.fr>,
	Lukas Wunner <lukas@wunner.de>,
	linux-spi@vger.kernel.org,
	linux-acpi@vger.kernel.org,
	platform-driver-x86@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Shih-Yuan Lee <fourdollars@debian.org>
Subject: [PATCH v18 0/6] spi: pxa2xx: PM fixes, teardown overhaul, and LPSS restore for MacBook8,1
Date: Thu, 10 Dec 2026 08:11:49 +0800
Message-Id: <20261210001155.12001-1-fourdollars@debian.org>
X-Mailer: git-send-email 2.39.5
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
X-Debian-User: fourdollars

This series fixes interrupt/clock teardown races, adds LPSS private
register context save/restore across S3 for PCI-mode Intel Lynxpoint-LP /
Wildcat Point-LP controllers, and enables the internal SPI keyboard and
touchpad (applespi) on Apple MacBook8,1.

Changes since v17:
- Dropped v17 Patch 2 ("introduce clock enable and disable helper
  functions") completely per Mark Brown and Andy Shevchenko. Both
  pxa2xx_spi_platform_remove() and pci_device_remove() already invoke
  pm_runtime_get_sync() before pxa2xx_spi_remove(), so relying on the
  runtime PM core and CCF reference counts avoids any custom clk_enabled
  flag or mutex.
- Fixed pxa2xx_spi_probe() ordering per Mark Brown: call
  dev_set_drvdata() before request_irq() so shared interrupts arriving
  during probe cannot observe NULL drvdata in runtime PM callbacks.
- Added Patch 4 ("ACPI: LPSS: extract shared LPSS private register
  context helpers") per discussion with Andy Shevchenko and Mika
  Westerberg to eliminate code duplication between
  drivers/acpi/x86/lpss.c and drivers/spi/spi-pxa2xx-pci.c by moving
  LPSS_RESETS*, LPSS_PRV_REG_COUNT, lpss_deassert_reset(),
  lpss_save_ctx(), and lpss_restore_ctx() into
  <linux/platform_data/x86/lpss.h>. Further unification at the PCI PM
  layer can be evaluated after reviewing this baseline.
- Clarified the Wildcat Point-LP hardware topology in Patch 5 per Mika
  Westerberg (independent PCI function 00:15.4 [8086:9ce6] with ACPI
  companion INT33C1 skipped by drivers/acpi/x86/lpss.c because it uses
  PCI BAR0 on pci_bus_type, rather than Skylake+ intel-lpss-pci).
- Applied Andy Shevchenko's style cleanups (single-line request_irq(),
  PTR_ERR_OR_ZERO() for gpiod_ready, SoC capitalization, explicit
  <linux/container_of.h> and <linux/bits.h> includes) and removed all
  Assisted-by trailer tags.
- Corrected the Windows 10 Boot Camp MMIO observation wording in Patch 6
  commit message to accurately reference 00:15.4 BAR0 FIFO registers.

Testing:
- Compile-tested with W=1 (CONFIG_PM=y with CONFIG_X86_INTEL_LPSS=y,
  and CONFIG_PM=n).
- Verified struct layouts with pahole and style with checkpatch.pl
  --strict.
- Verified on Apple MacBook8,1 hardware across module reload cycles and
  5/5 consecutive S3 suspend/resume cycles without transfer timeouts,
  PCIe Completion Timeouts, or CCF warnings.

Note on tooling: AI coding assistants were used to help review PM/IRQ
interaction paths and draft refactoring/commit text; all changes were
manually reviewed, compile-checked, and hardware-tested by the author.

Shih-Yuan Lee (6):
  spi: pxa2xx: rename local status variable to ret
  spi: pxa2xx: acquire active PM runtime reference in interrupt handler
  spi: pxa2xx: overhaul teardown and suspend sequence to synchronize IRQ
    before clock gating
  ACPI: LPSS: extract shared LPSS private register context helpers
  spi: pxa2xx-pci: restore LPSS private register state across S3 resume
  spi: pxa2xx-pci: disable DMA and runtime autosuspend for Apple
    MacBook8,1

 drivers/acpi/x86/lpss.c                |  44 ++----
 drivers/spi/spi-pxa2xx-pci.c           | 192 ++++++++++++++++++++++++-
 drivers/spi/spi-pxa2xx.c               | 142 ++++++++++--------
 drivers/spi/spi-pxa2xx.h               |   4 +
 include/linux/platform_data/x86/lpss.h |  60 ++++++++
 5 files changed, 345 insertions(+), 97 deletions(-)
 create mode 100644 include/linux/platform_data/x86/lpss.h


base-commit: b83b037f934ea2bca81cc159e11e6814bb435ac7
-- 
2.39.5

