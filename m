Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796059283;
	b=RtScnz+p87/noeJ0kp5xZW6aMw3QoELKg5Uf41XbRn3L/Yte9a53+scvuqZkoixzt1au
	 YdfElRYwoC3yt6k4irLlsKlxledzgrHaUkCH6OoImplRWDyLBOO7Xry5v1x/jeSdkMObQ
	 yxJc3QRP7zMa1rCpzHkkjuBK2iuq/QmqrAHMmK/Urgvbs8D/f0MqpNqC9ndiOidM25R7+
	 MyPcH4D4kY88I6415u3/DFQPbKtK9O1wbPhrUG+SfHw4SClIkxGcKpdbNoLpWnE/C6EkP
	 Y7FCyyzdDHaHi3Tg/vX51ZEl1Kova9BhQeF7Mt1J317h29ATy9SAVnjzC6JrtXeILGg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796059283;
	h=DMARC-Filter:Received:Received:DKIM-Signature:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=WdfzMA+RbyPF32CbEFynDqrd94FMWQdDdoUaODvdpzY=;
	b=yBrlMn4Xp6/5TKaFCJVe4xbGhBrzzEtbyLAhjM0tP94RHayY2/x6yrY23vOO++TtK7lD
	 DHtAGNWkhZl4meXBPUIof4TMNiCV+2d5ff1wOMY0r5yp1kf0CchPhn8RD1f26G0KCDbkd
	 4FFYUp4QafNpi3cmaMcs6+PuChNtxWj73vaRuYQlEmmKrSu6UCs65XtvnZRrUXKJ5fg7y
	 K6VLvFcKQi0ww1jNpsFFEhVRxVT7aOkHTee3X+IY4XhZgnyDfGvhDnf8J7q7bMuPCKr6e
	 R/y//8SA2TRU8gF7RbWBCtx1CCr+rX5UWbXXvOsohm7a9Zgw+BQJ4gMJDWL+n15ELCg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=ejtralso;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 5397D606A686;
	Mon, 30 Nov 2026 17:21:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5397D606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=ejtralso
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id F39CF169C;
	Mon, 30 Nov 2026 09:21:19 -0800 (PST)
Received: from e135073.nice.arm.com (e135073.arm.com [10.34.84.51])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPA id 199F53F871;
	Mon, 30 Nov 2026 09:21:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796059282; bh=fiPv2h0NoDbfU4Oaa9ziPwOVW5ueCtjrA+DcthQDb1A=;
	h=From:To:Cc:Subject:Date:From;
	b=ejtralsov0LKFU4mepRRNbpMcvICjtLmoPEf6sgg2lZH+Uf5zs733hHBh1NFDuTQi
	 LOu362K4Mz8PzTXqLhiwGSg7R7jHVeumt+mv8pWZwdzopfg+YmIh6Tt0UIxzTGERce
	 gjb6CRZHizqtXv3NXblnZb5CN1+iHziYMv6TQqOI=
From: Pierre Gondois <pierre.gondois@arm.com>
To: linux-kernel@vger.kernel.org
Cc: Pierre Gondois <pierre.gondois@arm.com>,
	"Rafael J. Wysocki" <rafael@kernel.org>,
	Len Brown <lenb@kernel.org>,
	Tony Luck <tony.luck@intel.com>,
	Borislav Petkov <bp@alien8.de>,
	Hanjun Guo <guohanjun@huawei.com>,
	Mauro Carvalho Chehab <mchehab@kernel.org>,
	Shuai Xue <xueshuai@linux.alibaba.com>,
	Maciej Wieczor-Retman <maciej.wieczor-retman@intel.com>,
	Pawel Chmielewski <pawel.chmielewski@intel.com>,
	Dave Jiang <dave.jiang@intel.com>,
	Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>,
	Breno Leitao <leitao@debian.org>,
	"Fabio M. De Francesco" <fabio.m.de.francesco@linux.intel.com>,
	Terry Bowman <terry.bowman@amd.com>,
	Dan Williams <djbw@kernel.org>,
	Kuppuswamy Sathyanarayanan <sathyanarayanan.kuppuswamy@linux.intel.com>,
	linux-acpi@vger.kernel.org,
	acpica-devel@lists.linux.dev
Subject: [PATCH] ACPI: extlog: Report error severity using GHES bindings in MCE
Date: Mon, 30 Nov 2026 18:21:09 +0100
Message-ID: <20261130172112.348520-1-pierre.gondois@arm.com>
X-Mailer: git-send-email 2.43.0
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

MCE extended logs report raw CPER severity values to
log_non_standard_event(). GHES relies on the GHES bindings in
ghes_do_proc(). The rasdaemon interprets the severity
as a GHES_SEV_* value.

Translate the CPER severity with ghes_severity() before reporting
the event.

Fixes: a2995f7dab51 ("ACPI: extlog: Trace CPER Non-standard Section Body")
Signed-off-by: Pierre Gondois <pierre.gondois@arm.com>
---
 drivers/acpi/acpi_extlog.c |  2 +-
 drivers/acpi/apei/ghes.c   | 17 -----------------
 include/acpi/ghes.h        | 17 +++++++++++++++++
 3 files changed, 18 insertions(+), 18 deletions(-)

diff --git a/drivers/acpi/acpi_extlog.c b/drivers/acpi/acpi_extlog.c
index bf5f7b1a9aea..45efc10b51fb 100644
--- a/drivers/acpi/acpi_extlog.c
+++ b/drivers/acpi/acpi_extlog.c
@@ -247,7 +247,7 @@ static int extlog_print(struct notifier_block *nb, unsigned long val,
 			void *err = acpi_hest_get_payload(gdata);
 
 			log_non_standard_event(sec_type, fru_id, fru_text,
-					       gdata->error_severity, err,
+					       ghes_severity(gdata->error_severity), err,
 					       gdata->error_data_length);
 		}
 	}
diff --git a/drivers/acpi/apei/ghes.c b/drivers/acpi/apei/ghes.c
index 5d888c82efea..1d98368d9f78 100644
--- a/drivers/acpi/apei/ghes.c
+++ b/drivers/acpi/apei/ghes.c
@@ -321,23 +321,6 @@ static void ghes_fini(struct ghes *ghes)
 		unmap_gen_v2(ghes);
 }
 
-static inline int ghes_severity(int severity)
-{
-	switch (severity) {
-	case CPER_SEV_INFORMATIONAL:
-		return GHES_SEV_NO;
-	case CPER_SEV_CORRECTED:
-		return GHES_SEV_CORRECTED;
-	case CPER_SEV_RECOVERABLE:
-		return GHES_SEV_RECOVERABLE;
-	case CPER_SEV_FATAL:
-		return GHES_SEV_PANIC;
-	default:
-		/* Unknown, go panic */
-		return GHES_SEV_PANIC;
-	}
-}
-
 static void ghes_copy_tofrom_phys(void *buffer, u64 paddr, u32 len,
 				  int from_phys,
 				  enum fixed_addresses fixmap_idx)
diff --git a/include/acpi/ghes.h b/include/acpi/ghes.h
index 7acf209061ea..dec7eaf9f651 100644
--- a/include/acpi/ghes.h
+++ b/include/acpi/ghes.h
@@ -54,6 +54,23 @@ enum {
 	GHES_SEV_PANIC = 0x3,
 };
 
+static inline int ghes_severity(int severity)
+{
+	switch (severity) {
+	case CPER_SEV_INFORMATIONAL:
+		return GHES_SEV_NO;
+	case CPER_SEV_CORRECTED:
+		return GHES_SEV_CORRECTED;
+	case CPER_SEV_RECOVERABLE:
+		return GHES_SEV_RECOVERABLE;
+	case CPER_SEV_FATAL:
+		return GHES_SEV_PANIC;
+	default:
+		/* Unknown, go panic */
+		return GHES_SEV_PANIC;
+	}
+}
+
 #ifdef CONFIG_ACPI_APEI_GHES
 /**
  * ghes_register_vendor_record_notifier - register a notifier for vendor
-- 
2.43.0

