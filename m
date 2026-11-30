Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796058502;
	b=U9JMjMhPSOGH7lNRtulosBEI80oZHlPAgydiSUTbQucOIp6Ye4cilZEZH0v5A1D9ydNV
	 MoWRczEqK5uH5n65/3jqazGNLHG61+wqbHxa5hG86R1y3gEEgj7Xulzzy5JBfNcpgTrLy
	 hRyB0YOsZVW0WDVA9qEi5AEexeSTYKJik9wblsMWj0iBRkIqzRLCbSay6hdHG5CaeacIU
	 9+ZviSK4wAeE86z2fMvtQCcZVWWsEIpWt27MuVr+Av2N67oV9CwO8pys8ePsQTd3EvIyR
	 yeVCGgX44fvpGn/TAuv6C1Ia4iL0R5LT9B8+UvnrSqxTVi/iMTyxYgeX/q2Z1618NWQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796058502;
	h=DMARC-Filter:Received:Received:DKIM-Signature:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Cj9R/yBRutNdH8vbM2e8JXHH2kuGzKqS+rhy0YFKjy8=;
	b=KNbpVujzaUSEUIdgRCC+U+QdXMH7DieuLPZRjsyKAO4BxNnVs3cGWAWyZZ6/UtKFgwr9
	 1xENRgye05yVxanF9HStbZebo/M2TKWBmSM/aiwXdfNmdSQP8FF5Wzi6e/k8t+Mod8qx8
	 sHz960rWs3DQV40bqRNyNftrOwLPVVq43g9Gpa96lMl4suU60CgRm6BKv8RBTJsta2sEk
	 4a9El/r4kGabYed9rfrAFB2Ly9sOHibBgm6kkV/iNyXFYx2tZ0WYNWiLaeS/xGVKF5Buh
	 HMh4qk9Yzfr9/VqpVB/tg4iweR9XR2M+lr0Dvjq9ItZM+4evzeq5UnBy0dkjJzoppXg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=FBEduXc9;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id D4893606A33A;
	Mon, 30 Nov 2026 17:08:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D4893606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=FBEduXc9
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 69E091595;
	Mon, 30 Nov 2026 09:08:18 -0800 (PST)
Received: from e135073.nice.arm.com (e135073.arm.com [10.34.84.51])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPA id 9A23E3F86F;
	Mon, 30 Nov 2026 09:08:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796058500; bh=aDlzt9v5Nz9jJ0C7WEDU0gLP+zkNEnjaPhRmBhyXLqY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=FBEduXc9KWQsDsGxQyX3Esu/gvJEa7T0l7+X37JopfCvpOFMBITQuDYD+zxZRSxYY
	 wK7t0CJFdBk1Ldt6ft6nyRjtNQhDb2mkYEvzDn5hERWZJAhPEqQZOTlwbm3lbOHQGG
	 R660aIPEhLz2MyJYTyRyAAKEV7njme835vI6LZ4Q=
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
Subject: [PATCH v5 01/13] efi/cper: Prevent buffer overflows in cper_dimm_err_location()
Date: Mon, 30 Nov 2026 18:03:10 +0100
Message-ID: <20261130170438.323355-2-pierre.gondois@arm.com>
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
cper_dimm_err_location(). To prevent them, add a length parameter to
cper_dimm_err_location() and use scnprintf() instead of snprintf()
to return the actual chars written to the buffer.

Fixes: ed27b5df3877 ("EDAC/ghes: Unify CPER memory error location reporting")
Signed-off-by: Pierre Gondois <pierre.gondois@arm.com>
---
 drivers/edac/ghes_edac.c    |  9 ++++++---
 drivers/firmware/efi/cper.c | 19 +++++++++----------
 include/linux/cper.h        |  2 +-
 3 files changed, 16 insertions(+), 14 deletions(-)

diff --git a/drivers/edac/ghes_edac.c b/drivers/edac/ghes_edac.c
index d80c88818691..78eb9dccbbbe 100644
--- a/drivers/edac/ghes_edac.c
+++ b/drivers/edac/ghes_edac.c
@@ -276,6 +276,7 @@ static int ghes_edac_report_mem_error(struct notifier_block *nb,
 	struct mem_ctl_info *mci;
 	unsigned long sev = val;
 	struct ghes_pvt *pvt;
+	size_t len;
 	unsigned long flags;
 	char *p;
 
@@ -347,21 +348,23 @@ static int ghes_edac_report_mem_error(struct notifier_block *nb,
 		e->grain = ~mem_err->physical_addr_mask + 1;
 
 	/* Memory error location, mapped on e->location */
-	p = e->location;
 	cper_mem_err_pack(mem_err, &cmem);
+
+	len = sizeof(e->location);
+	p = e->location;
 	p += cper_mem_err_location(&cmem, p);
 
 	if (mem_err->validation_bits & CPER_MEM_VALID_MODULE_HANDLE) {
 		struct dimm_info *dimm;
 
-		p += cper_dimm_err_location(&cmem, p);
+		p += cper_dimm_err_location(&cmem, p, len - (p - e->location));
 		dimm = find_dimm_by_handle(mci, mem_err->mem_dev_handle);
 		if (dimm) {
 			e->top_layer = dimm->idx;
 			strscpy(e->label, dimm->label);
 		}
 	}
-	if (p > e->location)
+	if (p > e->location && p[-1] == ' ')
 		*(p - 1) = '\0';
 
 	if (!*e->label)
diff --git a/drivers/firmware/efi/cper.c b/drivers/firmware/efi/cper.c
index 13b3e72c3b62..70df07a1c37d 100644
--- a/drivers/firmware/efi/cper.c
+++ b/drivers/firmware/efi/cper.c
@@ -353,22 +353,21 @@ int cper_mem_err_location(struct cper_mem_err_compact *mem, char *msg)
 }
 EXPORT_SYMBOL_GPL(cper_mem_err_location);
 
-int cper_dimm_err_location(struct cper_mem_err_compact *mem, char *msg)
+int cper_dimm_err_location(struct cper_mem_err_compact *mem, char *msg, size_t len)
 {
-	u32 len, n;
+	u32 n;
 	const char *bank = NULL, *device = NULL;
 
-	if (!msg || !(mem->validation_bits & CPER_MEM_VALID_MODULE_HANDLE))
+	if (!msg || !len || !(mem->validation_bits & CPER_MEM_VALID_MODULE_HANDLE))
 		return 0;
 
-	len = CPER_REC_LEN;
 	dmi_memdev_name(mem->mem_dev_handle, &bank, &device);
 	if (bank && device)
-		n = snprintf(msg, len, "DIMM location: %s %s ", bank, device);
+		n = scnprintf(msg, len, "DIMM location: %s %s ", bank, device);
 	else
-		n = snprintf(msg, len,
-			     "DIMM location: not present. DMI handle: 0x%.4x ",
-			     mem->mem_dev_handle);
+		n = scnprintf(msg, len,
+			      "DIMM location: not present. DMI handle: 0x%.4x ",
+			      mem->mem_dev_handle);
 
 	return n;
 }
@@ -422,7 +421,7 @@ const char *cper_mem_err_unpack(struct trace_seq *p,
 
 	if (cper_mem_err_location(cmem, rcd_decode_str))
 		trace_seq_printf(p, "%s", rcd_decode_str);
-	if (cper_dimm_err_location(cmem, rcd_decode_str))
+	if (cper_dimm_err_location(cmem, rcd_decode_str, sizeof(rcd_decode_str)))
 		trace_seq_printf(p, "%s", rcd_decode_str);
 	trace_seq_putc(p, '\0');
 
@@ -459,7 +458,7 @@ static void cper_print_mem(const char *pfx, const struct cper_sec_mem_err *mem,
 		printk("%s""error_type: %d, %s\n", pfx, etype,
 		       cper_mem_err_type_str(etype));
 	}
-	if (cper_dimm_err_location(&cmem, rcd_decode_str))
+	if (cper_dimm_err_location(&cmem, rcd_decode_str, sizeof(rcd_decode_str)))
 		printk("%s%s\n", pfx, rcd_decode_str);
 }
 
diff --git a/include/linux/cper.h b/include/linux/cper.h
index 440b35e459e5..c0b2c98ead45 100644
--- a/include/linux/cper.h
+++ b/include/linux/cper.h
@@ -600,7 +600,7 @@ void cper_print_proc_arm(const char *pfx,
 void cper_print_proc_ia(const char *pfx,
 			const struct cper_sec_proc_ia *proc);
 int cper_mem_err_location(struct cper_mem_err_compact *mem, char *msg);
-int cper_dimm_err_location(struct cper_mem_err_compact *mem, char *msg);
+int cper_dimm_err_location(struct cper_mem_err_compact *mem, char *msg, size_t len);
 
 struct acpi_hest_generic_status;
 void cper_estatus_print(const char *pfx,
-- 
2.43.0

