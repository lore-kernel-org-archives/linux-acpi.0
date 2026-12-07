Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796671130;
	b=5fvAygPxbJGzCuNgt0zPaymDcYSijHqjSWN4i/DVJL6l5a6ywtoN7nhgaM1ED8C7oQzh
	 s9sbJCLSPsX3YrP+Y4i1qInZBDX4LJng/kLexKLJZsm1r5jKGwk/v1MsHujupeyTrC+8Y
	 CSrxAgwu2f2hKtmaxVZx89GnZHAnePO+v2mtqRKu+wY9mX5MfdRxq4Ie6KF1Ku1T8rFqy
	 J+Y1SsooFY1cKBnJ59VmFgbofX2OorS3pRMJClN5Hpd/KynSVWXMb1mI9bmo/N1/8CoQl
	 JLR5Fx7Q3uto819SGRZmNc6cE4MsZX9CrbfwkQIJFF9JgLEHMFk4RLj/psFHl21zdeA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796671130;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=LYpD807jZq3EEsfqpsNnjPBR4627SkYJ9tSzApC5TSo=;
	b=EQCgBiOu/ldmGwGRJsLKYbuagHxcCdSnXwNw6keveV4aLEhDHToKUrmOXPJsoim/V/TY
	 y9KgoN7vPm/XplZiu6s+Mndc8e5E9U2O9dNENGWw1PCvmwH3Urh1g8H3dsPxD1dd8FN9W
	 HOMa6T2xK5wtwCFsyo/FLT2gAu1es/u+7M+bEdaQgmD6U1/ABvgKze7RNpArCVvSbmCpM
	 HlxIobaBaZLSRyp+Hfu4bu7YRwdd6bxq2GYbZeF6/c5v2CeGjeOeZjqZ0M+k5bSuL/YZG
	 rRNFtsufQADWDWVEYFCasZdapkNASxMpecKkllOX5y678KCodJQPSCXhnJPx5EJK7kA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="m9seWj/E";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5154E606A31D;
	Mon,  7 Dec 2026 19:18:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=m9seWj/E
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8F6661F00936;
	Mon,  7 Dec 2026 19:18:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796671130;
	bh=LYpD807jZq3EEsfqpsNnjPBR4627SkYJ9tSzApC5TSo=;
	h=From:To:Cc:Subject:Date;
	b=m9seWj/EjjjAHnoPmF/D9AVCF02rvdbd784xCNggZ9jYorZ51llODA8oPFGrXBJ3i
	 0PQNMAf9U1mFQFRQh2AUbNLPRmUiZMAfmasPwChhBOwdn3xjEUj1MajTw3sDgZQi29
	 H+e7UzjO2f4/60+1HBFs0S4VYishGWDbj9iPjCG+j9kIXc+C7xWx2pG9hOtqi1DT1n
	 G8F6DtZGFAOZW/wAJbiQ7YheCkRW7MBgXdmoi9yMMHIZuKr8jU5/zjBV0Mj0G1F3Og
	 CTIb4sLZ4LAIOzY07FiHxyZuJYLrT7pZBVAiBHHfIKJCaxgf5FAZI/cZIVMBQECDbW
	 M+gqsNE/9UNZQ==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org
Cc: linux-kernel@vger.kernel.org,
	"Rafael J. Wysocki" <rafael@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>,
	Borislav Petkov <bp@alien8.de>,
	Dave Jiang <djiang@mvista.com>,
	Dave Peterson <dsp@llnl.gov>,
	dave_peterson@pobox.com,
	Dinh Nguyen <dinguyen@kernel.org>,
	Doug Thompson <norsk5@xmission.com>,
	Hanjun Guo <guohanjun@huawei.com>,
	linux-acpi@vger.kernel.org,
	linux-edac@vger.kernel.org,
	Mauro Carvalho Chehab <mchehab@kernel.org>,
	Qiuxu Zhuo <qiuxu.zhuo@intel.com>,
	Radhey Shyam Pandey <radhey.shyam.pandey@amd.com>,
	Sergey Temerkhanov <s.temerkhanov@gmail.com>,
	Shuai Xue <xueshuai@linux.alibaba.com>,
	Shubhrajyoti Datta <shubhrajyoti.datta@amd.com>,
	Thor Thayer <tthayer@opensource.altera.com>,
	Tony Luck <tony.luck@intel.com>,
	Yazen Ghannam <yazen.ghannam@amd.com>,
	Ying Huang <huang.ying.caritas@gmail.com>
Subject: [PATCH 00/14] EDAC: Fix 14 critical and high bugs across EDAC core and drivers
Date: Mon,  7 Dec 2026 19:17:12 +0000
Message-ID: <20261207191843.1919506-1-lee@kernel.org>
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

This series addresses fourteen critical and high issues across GHES,
EDAC PCI core, ThunderX, Altera, Versal NET, i82875p, i10nm, and
AMD64, grouped by driver.  The fixes cover CPER location buffer
bounds, EDAC PCI kobject lifecycle and private data release, ThunderX
string bounds and IRQ teardown, Altera Port B unwinding, Versal NET
RPMsg validation, address decoding, logging, and teardown, PCI
refcounting, i10nm munit discovery, and AMD64 ECC state restoration.

Cc: "Rafael J. Wysocki" <rafael@kernel.org>
Cc: Andrew Morton <akpm@linux-foundation.org>
Cc: Borislav Petkov <bp@alien8.de>
Cc: Dave Jiang <djiang@mvista.com>
Cc: Dave Peterson <dsp@llnl.gov>
Cc: dave_peterson@pobox.com
Cc: Dinh Nguyen <dinguyen@kernel.org>
Cc: Doug Thompson <norsk5@xmission.com>
Cc: Hanjun Guo <guohanjun@huawei.com>
Cc: linux-acpi@vger.kernel.org
Cc: linux-edac@vger.kernel.org
Cc: Mauro Carvalho Chehab <mchehab@kernel.org>
Cc: Qiuxu Zhuo <qiuxu.zhuo@intel.com>
Cc: Radhey Shyam Pandey <radhey.shyam.pandey@amd.com>
Cc: Sergey Temerkhanov <s.temerkhanov@gmail.com>
Cc: Shuai Xue <xueshuai@linux.alibaba.com>
Cc: Shubhrajyoti Datta <shubhrajyoti.datta@amd.com>
Cc: Thor Thayer <tthayer@opensource.altera.com>
Cc: Tony Luck <tony.luck@intel.com>
Cc: Yazen Ghannam <yazen.ghannam@amd.com>
Cc: Ying Huang <huang.ying.caritas@gmail.com>

Lee Jones (14):
  efi/cper, EDAC/ghes: Pass remaining buffer size to
    cper_dimm_err_location()
  EDAC/pci: Fix kobject lifecycle and cleanup on sysfs creation failure
  EDAC/pci: Free pci->pvt_info on instance release
  EDAC/thunderx: Use scnprintf() in decode_register()
  EDAC/thunderx: Free threaded IRQs before freeing EDAC control
    structures
  EDAC/altera: Tear down SDMMC Port B via devm action on Port A failure
  EDAC/versalnet: Validate RPMsg message length and offsets in
    rpmsg_cb()
  EDAC/versalnet: Fix channel count calculation in init_one_mc()
  EDAC/versalnet: Fix bit shifts and 64-bit arithmetic in
    convert_to_physical()
  EDAC/versalnet: Avoid NULL cdx->rpdev dereference in mcdi_request()
  EDAC/versalnet: Guard against NULL mci in remove_one_mc()
  EDAC/i82875p: Balance overflow PCI device reference counting
  EDAC/i10nm: Acquire common PCI munits before DDR and HBM discovery
  EDAC/amd64: Restore ECC state if enable_ecc_error_reporting() fails

 drivers/edac/altera_edac.c    | 32 +++++++++++---
 drivers/edac/amd64_edac.c     |  4 +-
 drivers/edac/edac_pci.c       |  1 +
 drivers/edac/edac_pci.h       |  3 ++
 drivers/edac/edac_pci_sysfs.c | 52 +++++++++++++----------
 drivers/edac/ghes_edac.c      |  3 +-
 drivers/edac/i10nm_base.c     | 27 ++++++++----
 drivers/edac/i82875p_edac.c   |  9 ++--
 drivers/edac/thunderx_edac.c  | 79 +++++++++++++++++++++--------------
 drivers/edac/versalnet_edac.c | 54 +++++++++++++++---------
 drivers/firmware/efi/cper.c   | 21 ++++------
 include/linux/cper.h          |  3 +-
 12 files changed, 186 insertions(+), 102 deletions(-)

-- 
2.56.1.915.g69d5ec7298-goog

