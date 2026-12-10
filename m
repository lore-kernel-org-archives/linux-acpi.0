Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796906313;
	b=nyTzVM/UOu8nAHg0ilU1b/Gend8cjkBR2JyOqaPurYPIHZt4mg8raG1mDsriXuAFa/Pm
	 26eWuJYZVCzpJcVFXepU06aBlccLNjFBMb9dEyty5Zvij5Tbkmt+Vl8pPbH3xszkhnuBw
	 SQZ44dylg1AJsxGflR1v4D2AfitT+IERvlrMZ8em3x0j2h2HN/3/hPjxa4A9ePLfZyIw8
	 NQyVVBoUrJ3jMz1x1cIiKIS2NFsqvN3+3bPFfJWJ9PEiy0DHj1duSQZyNEiuQUNgOo1u9
	 3viEAP7QYxhDf5MhD64HZvwkC3pbwxSj8ij7py0g7zQNR9hZKSEgQYcygiuhq1t8TIg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796906313;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=TPEyFGo2zw6gulpjDjD2bSet908gWoGmLsiJ5Hvhogw=;
	b=b6C4kacVjNSkU5Xe7iZ1OfaQWf+rkeM2GE1nJzqeBaMYO0ynAe2nChT2TQbmUDn3C9fm
	 zMwerXhOX842x1jF6WcKX+HTNhawqoG0KMsrHxGJ+6haFuo9LT3e6/nU1aUuzaRkqUs4j
	 ZMMaPlX+y5NeqmXfRUP9ggva/Z+3w42YHVTk4TTbig1pl1IIGyYnQ/tDQgHZi72MPemQI
	 +AdoH5CXQG0+caffvJd4l3r2/oZrAZv+AtBw1sFOoMMnJhPLh9RsKNzK/rXNBhobFnPGk
	 TSvrA2D8er95oYJsHUN9aAGT9EbjRX5lp6RgRfEXDaBsLWhj5Mc17KZIeA5pvkvCkag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LKInAy2Q;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 119A8606A31A;
	Thu, 10 Dec 2026 12:38:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LKInAy2Q
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 95BF81F00936;
	Thu, 10 Dec 2026 12:38:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796906312;
	bh=TPEyFGo2zw6gulpjDjD2bSet908gWoGmLsiJ5Hvhogw=;
	h=From:To:Cc:Subject:Date;
	b=LKInAy2Qrq0lJwuLByBHMg1JpQxw9pA659vGLQ0aTSuX0eKiEUc+KrGtBaeBawN+1
	 zrgbY1v7fRFRcxkPzv9wprOkzoNCT9JMm+cSRuqGIm3hSKc+poUXhqdUi6ZEfRpLcy
	 X8FhzEjkgtfH8p6cdWpx2xsn0PE+5lekpENd8fUGU6iLAOWrNOxTBP55W6HJ+tMk0o
	 CT4ZdR0NOsaxTJh5K4yZHpQ5zYSHNmUS2NfVo+S4IZevWQuAI5u2KOTyYYSjuyukpV
	 saGOzdE2B+/WRvBuw8jCx+rqbg3ol6wVA44HkHLU1Snhq2/6S64TaQzXt4WtyR8qXj
	 ZssmvtyQ9GJMg==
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
	Qiuxu Zhuo <qzhuo@nvidia.com>,
	Shuai Xue <xueshuai@linux.alibaba.com>,
	Thor Thayer <tthayer@opensource.altera.com>,
	Tony Luck <tony.luck@intel.com>,
	Yazen Ghannam <yazen.ghannam@amd.com>,
	Ying Huang <huang.ying.caritas@gmail.com>
Subject: [PATCH v2 0/5] EDAC: Fix Critical and High issues reported by Sashiko
Date: Thu, 10 Dec 2026 12:37:45 +0000
Message-ID: <20261210123827.2271330-1-lee@kernel.org>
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

This series addresses five Critical and High severity reports across
EDAC and EFI CPER, rebased onto ras/edac-for-next.  The fixes cover
cper_dimm_err_location() buffer bounds, EDAC PCI kobject lifecycle and
pvt_info release, Altera Arria10 SDMMC Port B devm teardown, and AMD64
ECC error reporting unwind.

v1 => v2:
 - Drop orphaned driver patches (thunderx, i82875p) and versalnet
   patches (already being addressed in Shubhrajyoti's series) per
   Borislav Petkov
 - Drop the EDAC/i10nm patch already applied by Tony Luck
 - Collect Reviewed-by tags from Qiuxu Zhuo on EDAC/pci and Acked-by
   from Dinh Nguyen on EDAC/altera
 - Rebase onto ras/edac-for-next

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
Cc: Qiuxu Zhuo <qzhuo@nvidia.com>
Cc: Shuai Xue <xueshuai@linux.alibaba.com>
Cc: Thor Thayer <tthayer@opensource.altera.com>
Cc: Tony Luck <tony.luck@intel.com>
Cc: Yazen Ghannam <yazen.ghannam@amd.com>
Cc: Ying Huang <huang.ying.caritas@gmail.com>

Lee Jones (5):
  efi/cper, EDAC/ghes: Pass remaining buffer size to
    cper_dimm_err_location()
  EDAC/pci: Fix kobject lifecycle and cleanup on sysfs creation failure
  EDAC/pci: Free pci->pvt_info on instance release
  EDAC/altera: Tear down SDMMC Port B via devm action on Port A failure
  EDAC/amd64: Restore ECC state if enable_ecc_error_reporting() fails

 drivers/edac/altera_edac.c    | 32 +++++++++++++++++----
 drivers/edac/amd64_edac.c     |  4 ++-
 drivers/edac/edac_pci.c       |  1 +
 drivers/edac/edac_pci.h       |  3 ++
 drivers/edac/edac_pci_sysfs.c | 52 +++++++++++++++++++++--------------
 drivers/edac/ghes_edac.c      |  3 +-
 drivers/firmware/efi/cper.c   | 21 ++++++--------
 include/linux/cper.h          |  3 +-
 8 files changed, 77 insertions(+), 42 deletions(-)

-- 
2.56.1.987.g2ec0ab4260-goog

