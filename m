Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.171.202.116
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796911523;
	b=2VDK+s8OJxiQC/wwBy/eOGDw4JH5MvjZoBaC5ItSxunGz6g1ppsMFuATJQaBE56IyyKT
	 3mXBy3q/C2I4cwxcc1I6yCsb85WZBxuddGQ2Rkga4u2yIn+niU1iGtlDxXfV3HfKzt2xp
	 L1+QEFp04s7OO31YPB70dNZQ9NnzI8ws/hv8qQhTdMbTESYKVf1QU1zYsu0A2E0P4wF6g
	 Se/cdxnjDGgFD+v8AVxv32rO1xF6M7CRlrc/KZsz4SPxDzr3kICgIbtbMxLpaIg/khMJp
	 fqXsaG18z7vgwJDO0hR188gbS/EF4T9rC8OSD2CMZMRnZ0hwo8lJ6xCw0s55Qkou+7A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796911523;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-Last-TLS-Session-Version;
	bh=7dtduGQPm4O8Wc03IOdOroG2I4KXT2gTMqS5JSv3UUQ=;
	b=0EgunNVa81b8LzdWT7ZYFKqSyFGcuncvtMIpf8HsrpdJMksvUsbi0GFM1aHVi/tfXb9L
	 8nMl0hW4EVlkQ0O5b6640lQgHsCG2uVa0A5jUIwU/Ap/4X8eRhOGQm4tGG8i2VNNlQD/K
	 GwZpRmhxGOaHARsnPL4LdL7LpPTQBPuyXabFplfmDMNo8htOgZRYIIeyXh9sgnFMcdoiy
	 +Z0WWGECLCs9V55smieZX+HjAezkH4UG2ZDHZ0+nST30MY7lDzDOE168ghsF/kZ9tA/BE
	 UIKzb/HCDkK+v5efmHS5HhrJMEspf+t8yWfVgB0IefZuusEVLgmPAit36rArRu83o+w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=dvK7pjce;
	arc=none smtp.remote-ip=185.171.202.116
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4831E606A6A7
	for <linux-acpi@vger.kernel.org>; Thu, 10 Dec 2026 14:05:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4831E606A6A7
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=dvK7pjce
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-04.galae.net (Postfix) with ESMTPS id 53DF6C08CBC;
	Thu, 10 Dec 2026 14:05:35 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id C119D604ED;
	Thu, 10 Dec 2026 14:05:20 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 7E06811ED1283;
	Thu, 10 Dec 2026 15:05:09 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796911515; h=from:subject:date:message-id:to:cc:mime-version:
	 content-transfer-encoding; bh=7dtduGQPm4O8Wc03IOdOroG2I4KXT2gTMqS5JSv3UUQ=;
	b=dvK7pjce01y3OoCnV6UMrrvHORTibBSPeRo7D8Jbmr85ZLsVaVYzoCLuUnkH3tIEAUo4ro
	QTxm8bXiIoFqknZ0Lgvt7X+h91SSqalWabJg5JR1czHJSkZGjTb4c+ha/qZuN+qJezVqk9
	/zyIY3sZhqrGIWP5xH9t6iqcdfP3pl7A6dHqkgXv/znuNE/mJld/h6/+dI15RzNNgpy4fK
	69OXzsd8B96PicEn+HzGYSZNeVavU7MJrKHU4QVNozinrT22CwiH3ASYiIH0SJW5i97F+Q
	sKQCBu5707w00WXq2QEjejHJFrmWKFv/fxT8REtvBftYjAYk8sMkahDrEMUl3g==
From: Paul Cercueil <paul.cercueil@bootlin.com>
To: "Rafael J. Wysocki" <rafael@kernel.org>,
	Len Brown <lenb@kernel.org>,
	Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	Russell King <linux@armlinux.org.uk>,
	Maciej Wieczor-Retman <maciej.wieczor-retman@intel.com>,
	Pawel Chmielewski <pawel.chmielewski@intel.com>
Cc: linux-acpi@vger.kernel.org,
	linux-clk@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	acpica-devel@lists.linux.dev,
	Thomas Petazzoni <thomas.petazzoni@bootlin.com>,
	gregory.clement@bootlin.com,
	maxime.chevallier@bootlin.com,
	thomas.richard@bootlin.com,
	Paul Cercueil <paul.cercueil@bootlin.com>
Subject: [PATCH v10 0/4] ACPI: Add ACPI 6.5 fixed clock support
Date: Thu, 10 Dec 2026 15:04:52 +0100
Message-ID: <20261210140456.147872-1-paul.cercueil@bootlin.com>
X-Mailer: git-send-email 2.47.3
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
X-Last-TLS-Session-Version: TLSv1.3

Hi,

Here's the v10 of my patchset that adds partial support for ACPI 6.5
clock resources.

It tries to address the concerns that Sashiko had on my v9. The change
to the clk/clkdev was becoming quite big, so I split it into 3 small
commits.

This patchset was tested both for devices that are probed at boot, and
also through hot-plugging of ACPI tables using configfs. The ACPI
clocks are correctly probed when a new ACPI device is discovered, before
the driver probes, and are correctly unregistered when the hot-plugged
ACPI table is unloaded, after the driver is removed.

The two parts (clk and ACPI) are needed for client code to just
clk_get() the ACPI clocks, but there is no dependency between the two,
which means that they can go through different trees if you think it's
better this way.

Changelog in v10:

[1/4]:
- Fix deadlock occurring on the error path of acpi_dev_init_clocks()
- Move the list_empty() check inside acpi_dev_init_clocks(), now
  protected by the mutex
- Fix comment clk_get(NULL) -> clk_get(dev, NULL)

[2/4]: New patch

[3/4]: New patch

[4/4]: New patch
- Move code to clk_find_hw_dev() and pass the alt_dev_id to clk_find().
- Prevent ACPI clock #0 being returned when requesting the other ACPI
  clocks.

Cheers,
-Paul

Paul Cercueil (4):
  ACPI: Add basic support for ACPI 6.5 fixed clock resources
  clk: Add helper function clk_find_hw_dev()
  clk: Update clk_find() to support an alt device name
  clk: Search clocks of ACPI device with its companion device

 drivers/acpi/internal.h |   3 +
 drivers/acpi/resource.c | 157 ++++++++++++++++++++++++++++++++++++++++
 drivers/acpi/scan.c     |   6 ++
 drivers/clk/clk.c       |   2 +-
 drivers/clk/clk.h       |   8 +-
 drivers/clk/clkdev.c    |  48 ++++++++----
 include/acpi/acpi_bus.h |   1 +
 7 files changed, 210 insertions(+), 15 deletions(-)

-- 
2.47.3

