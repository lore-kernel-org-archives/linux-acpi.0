Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796906327;
	b=I/vDWGx0XNKPgKS8qGGaawoqjEh+HjlHZ5iXtoUjZ4bPXnMQVwufhtuA7akxl7iYc6EO
	 3HZjnhLGTUpxvAz+kslgtJR5nMPOAkItoVQqt3RtDl5FEfAGJ83cB67Aks6wVYwcc9vtX
	 9W8/ym5lzzy2STiCUcf2nyds75Tims2yCBAno/Ss5QuuMeUhKZMNgXUiCBRrZetTCfV3b
	 T6xRuU09O064lva3I2KDXR73NrecUHr1DpF6ZWyCOAQxgxNs60zsKbmwZLubLGZ9GHtU8
	 uevPLCqsOAARWsG4qrX2u7Fs24A8PZwK+2oYKHZH3qS1mTBevKXcYoBsrtAJW1+AJ+w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796906327;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=0M9TplyhOZ+XmgTEh/j00EfRy/X9JKrL980Wox9b1+I=;
	b=4rNF5GJRxwlquAUrYuOhKH0u9cYpqzLZRNyF7AFOclxCl7ny14Tb9FDw0NeIYw73HeVg
	 mlgS8fte/sNM+vsQT67pIxoF4D0k7BUp+OIGWz723JsCOuNezcNTjJLGGsic/2ULbuW6b
	 r9mdkOJWVqe+/X6orK+RnCEdrVV3q69cufiF7Qdmjn9GmdWdXLsWEIVN9c8jExBbKsRJs
	 TCrAFcvB4RlpubmqONRKQ2zFFqYy5/w8ymzhAJ5Q1m0D4JzfnzYhqoy4ylZJgBDDs10VS
	 DWM5gHzY+zSwNoRPArbVOcbLfT75tokH6tEyJDMr5ceHCpFJkFFwLUo6Vm//Y9Pqa4A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=m1vC1Ayt;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 32BC7606A31A;
	Thu, 10 Dec 2026 12:38:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=m1vC1Ayt
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 02D871F00A04;
	Thu, 10 Dec 2026 12:38:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796906327;
	bh=0M9TplyhOZ+XmgTEh/j00EfRy/X9JKrL980Wox9b1+I=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=m1vC1AytaXIMXnJTHEqVJetFJ6w9biGJiws2tK639ukAdYq9EDZRx7r4j9H67RHzh
	 n3vBWgHP5CnMP6tmUybSkvQstX89R+GZuNP2SzhX1lBrqKhgrINFlx7KD7NbBFWw9m
	 7dd7Bl4Pe8SwThSpqzgk0R8Q0z2ZGuhk6qL0q4V7b6lNQO3HFngaCSpxtYFX1NdNaQ
	 kA5i8PDYXSN2CLeqoI0j5woFStIlsUFqXWXhuxHCmvC/r6EzW7ikkF6LFtjsdnrV9C
	 HcwRzM20QESNdtytMx4wQ+TyhrmtqyMTZoWFiQj4HwViOJ7+hwLnYo+xeIZXQx6WBf
	 sUf/X24CC6LVQ==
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
	linux-kernel@vger.kernel.org,
	linux-acpi@vger.kernel.org
Cc: stable@vger.kernel.org
Subject: [PATCH v2 1/5] efi/cper, EDAC/ghes: Pass remaining buffer size to cper_dimm_err_location()
Date: Thu, 10 Dec 2026 12:37:46 +0000
Message-ID: <20261210123827.2271330-2-lee@kernel.org>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
In-Reply-To: <20261210123827.2271330-1-lee@kernel.org>
References: <20261210123827.2271330-1-lee@kernel.org>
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
2.56.1.987.g2ec0ab4260-goog

