Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.84.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796992007;
	b=zKQ63rvVOC9sNunqBRqkUyNcl2g9iHIOcoGwjbVC1NFFVDm7YcIO5/HXeh8GaTIV1yRm
	 9TVdMPSbPBglkOPq/yYaN/dGqZgXYsY0WtqyOenQdNKEFWJy3A1OPMqItMqmUVPGIDcjX
	 4Ocmt8VeQ0u6/15QRcpPovbkNiMGdCbCMiN1yeqfM39XSYUUhNDTNLia6OzUOBLFWV7PP
	 zLo5Rp8WHBeMRiBERFBFgcetm9qILmn+dIbwsRxhl5R8txHLEQYQmys7+d6n7hkXYSBIe
	 ricCw0SPoTX3b9Djo/L/F3mQnl0FsPrXZ2THgJHTAflgCNozVwNfbD8+vxUPZM5XUMA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796992007;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-Last-TLS-Session-Version;
	bh=oxoNF5ukyLf+98BiwIOM2HjsFJtg6V8rS/wfHAqwYdI=;
	b=LEJo1z6pWTOTBIMk7pnIVB0Z+jF8Np0/IYnZ0zteOq4TexcFl1xaCgaRadpIaJf47Zz0
	 6ICEDLghg8AN52zipGcZyzMmuS7E1+17E3GxvdIMMf9KwLuaed83tNzXpds3slffT9Q36
	 4S4tEj4yYT9VXjhDqyhIfzaOYeECEUY4L5sxzMzNKS7R/Cj3p00bBi2BuiyeqVjC9ZkPX
	 vPVlN+LONqn3XAdcsAogkxkjClxAE+hWI+6CnT/EqZB7XN1iyk+R2zwX4cBMCsu04Yl5/
	 NocE/Yfv8l33dUlfrumHoHGoOOU+f3t6TxFL2mqi81k5Co6pq03rXxR5316pvKCe5rw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=y8fsVeaF;
	arc=none smtp.remote-ip=185.246.84.56
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8C206606A31A
	for <linux-acpi@vger.kernel.org>; Fri, 11 Dec 2026 12:26:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8C206606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=y8fsVeaF
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-02.galae.net (Postfix) with ESMTPS id D9D1D1A1A4D;
	Fri, 11 Dec 2026 12:26:44 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id AE6E160223;
	Fri, 11 Dec 2026 12:26:44 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 6D02311ED0066;
	Fri, 11 Dec 2026 13:26:30 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796991999; h=from:subject:date:message-id:to:cc:mime-version:
	 content-transfer-encoding; bh=oxoNF5ukyLf+98BiwIOM2HjsFJtg6V8rS/wfHAqwYdI=;
	b=y8fsVeaFd7V7kuk9H8HHDv/JqgW14dLSnVUys4k5Q7lTWcSDrb7DL9/80wEBhHgfqDBrwz
	PC/Jv1+uzwRctd+aJq2e+QCosZlD8mrXVU/S6OyfKUDKCbLGtMJArP1m/HH/WWS7kB8DZT
	+2/YYvpAflp6hJHVv8AK6syjLZ5KhDZfP8zNSO/E2SR5uNdH+ZVWGMvwwevyFsq9o79nJZ
	1PjADAw4QTxK6cfKyVSaTx1SwJ6W5mG2pAgxb/nnA5uMST49UjuUS+EyNa3KBC/pqfMpNO
	0XaOyNtC6eCvAF7reYSiontXND5W11AjIPXvfjU/NnGBoc767ts51QBHFSCyhg==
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
Subject: [PATCH v11 0/4] ACPI: Add ACPI 6.5 fixed clock support
Date: Fri, 11 Dec 2026 13:26:16 +0100
Message-ID: <20261211122620.106367-1-paul.cercueil@bootlin.com>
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

Here's the v11 of my patchset that adds partial support for ACPI 6.5
clock resources.

It addresses comments from the never-happy Sashiko.

The two parts (clk and ACPI) are needed for client code to just
clk_get() the ACPI clocks, but there is no dependency between the two,
which means that they can go through different trees if you think it's
better this way.

Changelog in v11:

[2/4]:
  Instead of adding a new helper clk_find_hw_dev(), reuse
  clk_find_hw() and pass it a new parameter.

[4/4]:
  Reword commit message

Cheers,
-Paul

Paul Cercueil (4):
  ACPI: Add basic support for ACPI 6.5 fixed clock resources
  clk: Pass struct device to clk_find_hw()
  clk: Update clk_find() to support an alt device name
  clk: Search clocks of ACPI device with its companion device

 drivers/acpi/internal.h |   3 +
 drivers/acpi/resource.c | 157 ++++++++++++++++++++++++++++++++++++++++
 drivers/acpi/scan.c     |   6 ++
 drivers/clk/clk.c       |   2 +-
 drivers/clk/clk.h       |   3 +-
 drivers/clk/clkdev.c    |  48 ++++++++----
 include/acpi/acpi_bus.h |   1 +
 7 files changed, 205 insertions(+), 15 deletions(-)

-- 
2.47.3

