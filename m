Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796058512;
	b=PmOjLM4Y6ZrJYD5VG20Lp2xFYBvpKALP2Vjn6LIwO29VjPgyhRDEPn/Jexx8fCIgckMd
	 RNZNUADX88v4Rtj725a4dvkUuVodcfWlqi2X5hp3ionlPlGNtrYsLWLPVfUmqD/2EBt+6
	 ZxfQEk5U9C7aoW9bkr7T2mGjo8eUD54V66m8pwAJ6bqCmNWdfRAbtbMH3AYF9883C96Fl
	 ytp5ePC8FRgnxN5clxaGh1hfItn8BDTYdHRxj7GbuMBnGeScY+seVqMctsocl5S6jTwQB
	 g+zvL77lZXWsEaU/q40+IgQ4jRGvQPUsMXCnb0oqTHSTDjYbsqgSz4iCw5VYYLEmG7Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796058512;
	h=DMARC-Filter:Received:Received:DKIM-Signature:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=+9gLUX4n744JqZNUc/xu9p80edqnX+9d/1pqd36U74w=;
	b=K1PhvFW8V2uPveyh3xRkGyMn+8b2qKYTahP1YL89XfEgzN/9klZIK3aBRk4uu21TXmbS
	 DEBABWC25x6RfXcaryMr2R6L00fYG5kBjXv3lPBwod+ilB+MChIGZG8EQ94F3xESmyUyX
	 ACkoVBEWF+52xXO0bNbUgMgWimtMxCJgDtZzG+rj+JBCkT/GoEcoY8sBe/M5dM+ywkPtD
	 0A5QOO5JhU0reMBlQkWJQWkNjn1jMoNQRSjrd61dwgu2VlNeeBAsgogjNNRC710ScMMTU
	 T4X707gj5hNlCNjJdE4N1I4pPnSVB5dyjm54w16w+yvJZMpkFlq548FrHAKivhmZ0TQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=O2ny+cvG;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 8090F606A33B;
	Mon, 30 Nov 2026 17:08:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8090F606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=O2ny+cvG
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 381B91650;
	Mon, 30 Nov 2026 09:08:28 -0800 (PST)
Received: from e135073.nice.arm.com (e135073.arm.com [10.34.84.51])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPA id AEE993F86F;
	Mon, 30 Nov 2026 09:08:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796058510; bh=2nPjkEz18iCMJkbazI8quJ22eM/HMn47oOKYfVhxHg8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=O2ny+cvGpCKJtNUR2YBjwU9wI98y5GHE3Flu+X7NW+Oug0N5yzw/ENzDUUIt+qgsz
	 Z8ybOHtz8DegKKIYTMTPEOuadnr1zjzUPEFupN55oPl9xlxr0T8sZHEOSOxDvJGklv
	 W/tmm87dhMHZxc8n2Lhix+xpH4hKyGsqhGMiMXJI=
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
	"Fabio M. De Francesco" <fabio.m.de.francesco@linux.intel.com>,
	Breno Leitao <leitao@debian.org>,
	Terry Bowman <terry.bowman@amd.com>,
	Dan Williams <djbw@kernel.org>,
	Morduan Zang <zhangdandan@uniontech.com>,
	Ard Biesheuvel <ardb@kernel.org>,
	linux-acpi@vger.kernel.org,
	linux-edac@vger.kernel.org,
	acpica-devel@lists.linux.dev
Subject: [PATCH v5 02/13] efi/cper: Prevent buffer overflows in cper_mem_err_location()
Date: Mon, 30 Nov 2026 18:03:11 +0100
Message-ID: <20261130170438.323355-3-pierre.gondois@arm.com>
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

Buffer overflows/truncated messages might happen in
cper_mem_err_location(). To prevent them, add a length parameter.

Signed-off-by: Pierre Gondois <pierre.gondois@arm.com>
---
 drivers/edac/ghes_edac.c    |  2 +-
 drivers/firmware/efi/cper.c | 11 +++++------
 include/linux/cper.h        |  2 +-
 3 files changed, 7 insertions(+), 8 deletions(-)

diff --git a/drivers/edac/ghes_edac.c b/drivers/edac/ghes_edac.c
index 78eb9dccbbbe..e23a80fbdb7c 100644
--- a/drivers/edac/ghes_edac.c
+++ b/drivers/edac/ghes_edac.c
@@ -352,7 +352,7 @@ static int ghes_edac_report_mem_error(struct notifier_block *nb,
 
 	len = sizeof(e->location);
 	p = e->location;
-	p += cper_mem_err_location(&cmem, p);
+	p += cper_mem_err_location(&cmem, p, len);
 
 	if (mem_err->validation_bits & CPER_MEM_VALID_MODULE_HANDLE) {
 		struct dimm_info *dimm;
diff --git a/drivers/firmware/efi/cper.c b/drivers/firmware/efi/cper.c
index 70df07a1c37d..19bc36705bad 100644
--- a/drivers/firmware/efi/cper.c
+++ b/drivers/firmware/efi/cper.c
@@ -298,15 +298,14 @@ const char *cper_mem_err_status_str(u64 status)
 }
 EXPORT_SYMBOL_GPL(cper_mem_err_status_str);
 
-int cper_mem_err_location(struct cper_mem_err_compact *mem, char *msg)
+int cper_mem_err_location(struct cper_mem_err_compact *mem, char *msg, size_t len)
 {
-	u32 len, n;
+	u32 n;
 
-	if (!msg)
+	if (!msg || !len)
 		return 0;
 
 	n = 0;
-	len = CPER_REC_LEN;
 	if (mem->validation_bits & CPER_MEM_VALID_NODE)
 		n += scnprintf(msg + n, len - n, "node:%d ", mem->node);
 	if (mem->validation_bits & CPER_MEM_VALID_CARD)
@@ -419,7 +418,7 @@ const char *cper_mem_err_unpack(struct trace_seq *p,
 	const char *ret = trace_seq_buffer_ptr(p);
 	char rcd_decode_str[CPER_REC_LEN];
 
-	if (cper_mem_err_location(cmem, rcd_decode_str))
+	if (cper_mem_err_location(cmem, rcd_decode_str, sizeof(rcd_decode_str)))
 		trace_seq_printf(p, "%s", rcd_decode_str);
 	if (cper_dimm_err_location(cmem, rcd_decode_str, sizeof(rcd_decode_str)))
 		trace_seq_printf(p, "%s", rcd_decode_str);
@@ -451,7 +450,7 @@ static void cper_print_mem(const char *pfx, const struct cper_sec_mem_err *mem,
 		printk("%s""physical_address_mask: 0x%016llx\n",
 		       pfx, mem->physical_addr_mask);
 	cper_mem_err_pack(mem, &cmem);
-	if (cper_mem_err_location(&cmem, rcd_decode_str))
+	if (cper_mem_err_location(&cmem, rcd_decode_str, sizeof(rcd_decode_str)))
 		printk("%s%s\n", pfx, rcd_decode_str);
 	if (mem->validation_bits & CPER_MEM_VALID_ERROR_TYPE) {
 		u8 etype = mem->error_type;
diff --git a/include/linux/cper.h b/include/linux/cper.h
index c0b2c98ead45..bd3d9d3aa85d 100644
--- a/include/linux/cper.h
+++ b/include/linux/cper.h
@@ -599,7 +599,7 @@ void cper_print_proc_arm(const char *pfx,
 			 u32 length);
 void cper_print_proc_ia(const char *pfx,
 			const struct cper_sec_proc_ia *proc);
-int cper_mem_err_location(struct cper_mem_err_compact *mem, char *msg);
+int cper_mem_err_location(struct cper_mem_err_compact *mem, char *msg, size_t len);
 int cper_dimm_err_location(struct cper_mem_err_compact *mem, char *msg, size_t len);
 
 struct acpi_hest_generic_status;
-- 
2.43.0

