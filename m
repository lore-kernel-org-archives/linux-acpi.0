Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796058552;
	b=LvG99W+/rrwHhEJqWqdY1Y2d3Oz7cKvwu3b67q7hfhSNjDbFGdJNoreF8Llv65QVk+Px
	 9bMz+IDhdklEjbsm5gNRzfl+W/1qqPGJKusyr50AMbx8bqxzOw+RQnOU8xG1J0ebC9Z/c
	 pKlT93lb9XCMrhUAcdL6EooSRRI5xoWeaci7//tLDPUtWUTsaYEjxw5xl+RS5azvwQvhm
	 4mE5CNhnnUzqxa0gCVEkHlnreZyYECb9DPFAcFjHFICPN5ppaaLmzn599/CwTlbwoKgcY
	 hFyNJFfmN3RGPyOXnEDFx2vhapI3b/wOSfnDB1OSfXw13ejrhvD/vy7Wtx/G4fr3KwA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796058552;
	h=DMARC-Filter:Received:Received:DKIM-Signature:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Tz6igkPUMFhVGY4DaR8HaG+nMvUsrpBYNN/StUBsFxs=;
	b=wND6Ua4cmtKUXxixXwTFe1bfd1f7QG3J3fycEadAgJTBG3pRwVFPTLNvp8cVNRGN/fa8
	 adyg94QHgFnaYkzviq0RU23Uu6lMNi5Jfmq4pWkyk8kiXMcheYwDCMDO6NV6Qr/YadXec
	 cAkjUNMmXEYdUnPWICGtrh6nI39WLROZtBrIgBlSpbGspMEPPTBgUDhAdKC1QFgAleHxD
	 +Nm1AXHGoYfnu63LxsR6xHZ9LTdl8NC6/aJru+Nu6dYLbT1VGkt8nPbwQBcJgyvErZItD
	 xnZVGRb1qkFMrxJPaCCL3KNNgVSkzMjGpHPKlTrp9hVrz15GP7PJ17Ch3ykmfuVBZFQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=vGNKPPu1;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id C306A606A336;
	Mon, 30 Nov 2026 17:09:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C306A606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=vGNKPPu1
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 72B7E169C;
	Mon, 30 Nov 2026 09:09:08 -0800 (PST)
Received: from e135073.nice.arm.com (e135073.arm.com [10.34.84.51])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPA id 6BC373F86F;
	Mon, 30 Nov 2026 09:09:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796058550; bh=Kyz0eC7xYnne+CZ7KsK06h+0qsF9Foo0dgS0MfPB+0Q=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=vGNKPPu1WTGwVfNk6pfw4vKwX7M7l9iUzgBFVUivftiWjgqOBugJZ3qGf/iVZY2U0
	 eWs2QNGG+9bZlVAuM/cBqQXB6h4MC+ChjtfVqAL95RbwEbCb6GRrVnQI+M3mGk3ZlJ
	 EMV3rTMYl+MLXnBIle+NmTzvxA976om+JZ3T+Dn0=
From: Pierre Gondois <pierre.gondois@arm.com>
To: linux-kernel@vger.kernel.org
Cc: Ashok Raj <ashok.raj@oss.qualcomm.com>,
	James Morse <james.morse@arm.com>,
	Mark Brown <broonie@kernel.org>,
	Pierre Gondois <pierre.gondois@arm.com>,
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
	Terry Bowman <terry.bowman@amd.com>,
	"Fabio M. De Francesco" <fabio.m.de.francesco@linux.intel.com>,
	Dan Williams <djbw@kernel.org>,
	Ard Biesheuvel <ardb@kernel.org>,
	Morduan Zang <zhangdandan@uniontech.com>,
	linux-acpi@vger.kernel.org,
	linux-edac@vger.kernel.org,
	acpica-devel@lists.linux.dev
Subject: [PATCH v5 06/13] ACPI: APEI: Extract common memory failure handling
Date: Mon, 30 Nov 2026 18:03:15 +0100
Message-ID: <20261130170438.323355-7-pierre.gondois@arm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261130170438.323355-1-pierre.gondois@arm.com>
References: <20261130170438.323355-1-pierre.gondois@arm.com>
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

Extract ghes_handle_memory_failure_common() to share the severity checks
and memory failure dispatch with the upcoming Memory Error Section 2
handler.

No functional change.

Signed-off-by: Pierre Gondois <pierre.gondois@arm.com>
---
 drivers/acpi/apei/ghes.c | 21 ++++++++++++++-------
 1 file changed, 14 insertions(+), 7 deletions(-)

diff --git a/drivers/acpi/apei/ghes.c b/drivers/acpi/apei/ghes.c
index 5d888c82efea..713ce89268a9 100644
--- a/drivers/acpi/apei/ghes.c
+++ b/drivers/acpi/apei/ghes.c
@@ -528,15 +528,11 @@ static bool ghes_do_memory_failure(u64 physical_addr, int flags)
 	return true;
 }
 
-static bool ghes_handle_memory_failure(struct acpi_hest_generic_data *gdata,
-				       int sev, bool sync)
+static bool ghes_handle_memory_failure_common(struct acpi_hest_generic_data *gdata,
+					      int sev, bool sync, u64 physical_addr)
 {
 	int flags = -1;
 	int sec_sev = ghes_severity(gdata->error_severity);
-	struct cper_sec_mem_err *mem_err = acpi_hest_get_payload(gdata);
-
-	if (!(mem_err->validation_bits & CPER_MEM_VALID_PA))
-		return false;
 
 	/* iff following two events can be handled properly by now */
 	if (sec_sev == GHES_SEV_CORRECTED &&
@@ -546,11 +542,22 @@ static bool ghes_handle_memory_failure(struct acpi_hest_generic_data *gdata,
 		flags = sync ? MF_ACTION_REQUIRED : 0;
 
 	if (flags != -1)
-		return ghes_do_memory_failure(mem_err->physical_addr, flags);
+		return ghes_do_memory_failure(physical_addr, flags);
 
 	return false;
 }
 
+static bool ghes_handle_memory_failure(struct acpi_hest_generic_data *gdata,
+				       int sev, bool sync)
+{
+	struct cper_sec_mem_err *mem_err = acpi_hest_get_payload(gdata);
+
+	if (!(mem_err->validation_bits & CPER_MEM_VALID_PA))
+		return false;
+
+	return ghes_handle_memory_failure_common(gdata, sev, sync, mem_err->physical_addr);
+}
+
 static bool ghes_handle_arm_hw_error(struct acpi_hest_generic_data *gdata,
 				     int sev, bool sync)
 {
-- 
2.43.0

