Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796671145;
	b=fRiqM53MZAbsXOtGKn5RVBczfhLnBLFFW4v8zwE/p5khTCVfHkfFrnDkpExnJZcKQlNZ
	 2AyLKEOPICuDoTDm2HDE+FPVSREu2p5ORua6veG/eb4rPtbTOLOcPo51edhmJTmyzwHQW
	 H2Ql53ue1Q9Scuvu8nTQX5mLM0HNdm8Ty70K8Xao2Ou6qAyMpCCu9hOTBLAW2ySHc3HzK
	 Vr8dBCsWOjE4bb1RNjBpGMU68eelM22SEUv+NyTJeqbxjro63+gTJfL1dAtWFjWLR2zcj
	 OtpCHOXR9R5SAlY1hAydGYTSKy77ZMXMCGQDhFPEjp/V7MVVYlf7aiEDbBVSyi8UoeA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796671145;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=r8kOJD7jOk8ubP8CvQccEC+bl1F+1cW2favwPwAyz4w=;
	b=aaI4wzGWlm17E6Hhte0gz+u3HGyJv+QSg/mdy/O6qQJK0G+3+pHyZ69VkXK4E2Fk/wm0
	 7sm8xlIfuEZ0lx1OieHJd4IJWENyvuf75cPPpZq8vUI5zahd5SO98TY4YnUW6cAuO3Sqn
	 99Sz9UZroaorp9ITuqsCtnQODnhJfaG8GlYvg2cL5K6eOg5duYd688JpoxVgWD5EM/TMP
	 ts8CwVK7haWnrf8vGdmY/wQyL391i+qC9dRAx2d2xLm2QiHH0ZQZkfTedUL2fB7emElUH
	 KeKQTIw6iVJAFG9d2XYvRxMJv2D8U4Tbwe5Zh4Xvml9ftGA/SPiEBnhNxeCjDkBobZw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RP11YkUA;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1082C606A31D;
	Mon,  7 Dec 2026 19:19:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RP11YkUA
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B4C981F00936;
	Mon,  7 Dec 2026 19:19:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796671144;
	bh=r8kOJD7jOk8ubP8CvQccEC+bl1F+1cW2favwPwAyz4w=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=RP11YkUAZmBlSvBrCKbSbGjvX6AIbd6l2xxpkHcHZfEkRbKpndqVwuduFzP+MRLNW
	 x0s7t4EpBMP37mW3o/BM9WpjwKFYRbwP9XtINle0ZQMLUHOcMLUYgI0K9Gl/bftET3
	 QF92YaZpkAoSe6m28NRMXym8B0wDO/tdUKZZhixDSdDWbvBhDGLcF0Zj54YkuLPv1r
	 p3pBn8eZVuChIFttJN+fwsMujgLM6XjC2Ka2aA1hwbG73wFXVSAl2NnFVZGmNQW7e4
	 7Mk8K16OuyJ5fubsCAZe2X/XhOUsugZOl5+Nnl9np7OB/OYRurLXsdGqh4ROjvaGI+
	 4xrZnxrjoddpw==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org,
	Mauro Carvalho Chehab <mchehab@kernel.org>,
	Borislav Petkov <bp@alien8.de>,
	Tony Luck <tony.luck@intel.com>,
	"Rafael J. Wysocki" <rafael@kernel.org>,
	Hanjun Guo <guohanjun@huawei.com>,
	Shuai Xue <xueshuai@linux.alibaba.com>,
	Ying Huang <huang.ying.caritas@gmail.com>,
	linux-edac@vger.kernel.org,
	linux-acpi@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: stable@vger.kernel.org
Subject: [PATCH 01/14] efi/cper, EDAC/ghes: Pass remaining buffer size to cper_dimm_err_location()
Date: Mon,  7 Dec 2026 19:17:13 +0000
Message-ID: <20261207191843.1919506-2-lee@kernel.org>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
In-Reply-To: <20261207191843.1919506-1-lee@kernel.org>
References: <20261207191843.1919506-1-lee@kernel.org>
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

cper_dimm_err_location() assumes its destination buffer always has
CPER_REC_LEN (256) bytes available and uses snprintf(), whose return
value can exceed the buffer size when truncated.  In
ghes_edac_report_mem_error(), cper_mem_err_location() first writes into
the LOCATION_SIZE (256-byte) e->location buffer and advances p before
calling cper_dimm_err_location(&cmem, p), overflowing e->location (and
adjacent struct edac_raw_error_desc fields) and allowing *(p - 1) = '\0'
to write out of bounds.

Pass the destination buffer length to cper_dimm_err_location(), switch
it from snprintf() to scnprintf(), and pass the remaining space in
e->location from ghes_edac_report_mem_error().

Fixes: ed27b5df3877 ("EDAC/ghes: Unify CPER memory error location reporting")
Closes: https://sashiko.dev/#/bug/linux-8ff31738-53ca-4e54-b907-536280c5e367
Cc: stable@vger.kernel.org
Signed-off-by: Lee Jones <lee@kernel.org>
---
 drivers/edac/ghes_edac.c    |  3 ++-
 drivers/firmware/efi/cper.c | 21 +++++++++------------
 include/linux/cper.h        |  3 ++-
 3 files changed, 13 insertions(+), 14 deletions(-)

diff --git a/drivers/edac/ghes_edac.c b/drivers/edac/ghes_edac.c
index d80c88818691..340c9a31835c 100644
--- a/drivers/edac/ghes_edac.c
+++ b/drivers/edac/ghes_edac.c
@@ -354,7 +354,8 @@ static int ghes_edac_report_mem_error(struct notifier_block *nb,
 	if (mem_err->validation_bits & CPER_MEM_VALID_MODULE_HANDLE) {
 		struct dimm_info *dimm;
 
-		p += cper_dimm_err_location(&cmem, p);
+		p += cper_dimm_err_location(&cmem, p,
+					    sizeof(e->location) - (p - e->location));
 		dimm = find_dimm_by_handle(mci, mem_err->mem_dev_handle);
 		if (dimm) {
 			e->top_layer = dimm->idx;
diff --git a/drivers/firmware/efi/cper.c b/drivers/firmware/efi/cper.c
index 13b3e72c3b62..c5b6c5650af1 100644
--- a/drivers/firmware/efi/cper.c
+++ b/drivers/firmware/efi/cper.c
@@ -353,24 +353,21 @@ int cper_mem_err_location(struct cper_mem_err_compact *mem, char *msg)
 }
 EXPORT_SYMBOL_GPL(cper_mem_err_location);
 
-int cper_dimm_err_location(struct cper_mem_err_compact *mem, char *msg)
+int cper_dimm_err_location(struct cper_mem_err_compact *mem, char *msg,
+			   size_t len)
 {
-	u32 len, n;
 	const char *bank = NULL, *device = NULL;
 
-	if (!msg || !(mem->validation_bits & CPER_MEM_VALID_MODULE_HANDLE))
+	if (!msg || !len || !(mem->validation_bits & CPER_MEM_VALID_MODULE_HANDLE))
 		return 0;
 
-	len = CPER_REC_LEN;
 	dmi_memdev_name(mem->mem_dev_handle, &bank, &device);
 	if (bank && device)
-		n = snprintf(msg, len, "DIMM location: %s %s ", bank, device);
-	else
-		n = snprintf(msg, len,
-			     "DIMM location: not present. DMI handle: 0x%.4x ",
-			     mem->mem_dev_handle);
+		return scnprintf(msg, len, "DIMM location: %s %s ", bank, device);
 
-	return n;
+	return scnprintf(msg, len,
+			 "DIMM location: not present. DMI handle: 0x%.4x ",
+			 mem->mem_dev_handle);
 }
 EXPORT_SYMBOL_GPL(cper_dimm_err_location);
 
@@ -422,7 +419,7 @@ const char *cper_mem_err_unpack(struct trace_seq *p,
 
 	if (cper_mem_err_location(cmem, rcd_decode_str))
 		trace_seq_printf(p, "%s", rcd_decode_str);
-	if (cper_dimm_err_location(cmem, rcd_decode_str))
+	if (cper_dimm_err_location(cmem, rcd_decode_str, sizeof(rcd_decode_str)))
 		trace_seq_printf(p, "%s", rcd_decode_str);
 	trace_seq_putc(p, '\0');
 
@@ -459,7 +456,7 @@ static void cper_print_mem(const char *pfx, const struct cper_sec_mem_err *mem,
 		printk("%s""error_type: %d, %s\n", pfx, etype,
 		       cper_mem_err_type_str(etype));
 	}
-	if (cper_dimm_err_location(&cmem, rcd_decode_str))
+	if (cper_dimm_err_location(&cmem, rcd_decode_str, sizeof(rcd_decode_str)))
 		printk("%s%s\n", pfx, rcd_decode_str);
 }
 
diff --git a/include/linux/cper.h b/include/linux/cper.h
index 440b35e459e5..7682c47926ca 100644
--- a/include/linux/cper.h
+++ b/include/linux/cper.h
@@ -600,7 +600,8 @@ void cper_print_proc_arm(const char *pfx,
 void cper_print_proc_ia(const char *pfx,
 			const struct cper_sec_proc_ia *proc);
 int cper_mem_err_location(struct cper_mem_err_compact *mem, char *msg);
-int cper_dimm_err_location(struct cper_mem_err_compact *mem, char *msg);
+int cper_dimm_err_location(struct cper_mem_err_compact *mem, char *msg,
+			   size_t len);
 
 struct acpi_hest_generic_status;
 void cper_estatus_print(const char *pfx,
-- 
2.56.1.915.g69d5ec7298-goog

