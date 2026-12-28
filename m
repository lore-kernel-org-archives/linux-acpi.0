Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=203.205.221.190
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798437568;
	b=OHojvoVkpI5R69vuWXKjGAuocG23n7f9IN/KTX2fe3cxbsaMxBb45Mk0RwqOM3N+Kjco
	 CNekn/q+R4B+c7pmRpxKf2H98HNQyXV8kmJiDyovUu/qCgLr5NYt364FleX9ITrU5mTrQ
	 m+Dcj1zjcP1sp3J85cVNC4Ol3YeaWKWHDYo7+3hyU5XXjD79riNImcFe+zYhaLembd6bQ
	 Uk8Kz+mHE6z1boMo9qfnMxvPBFksLq3DMK3k6b0El8E6FKIPU7RnBYHZjaO54zGfpBtLJ
	 4Ezj2hP+dH7PuKu1q0YOr/uj1FEWtq/eYo1GglUMCJ4SDsNrPgrXMrRwLxuZxDn3J7w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798437568;
	h=DMARC-Filter:DKIM-Signature:Received:X-QQ-mid:Message-ID:
	 X-QQ-XMAILINFO:X-QQ-XMRINFO:From:To:Cc:Subject:Date:X-OQ-MSGID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=MChagrg5rQqFzlopZFb10r5ESlJqeZr88wDUyvGqsh4=;
	b=R0ejkb3aBbs10Z+UzUgwNKS3UYTaTIW6EaMcCw2Cbvu2ATtQRZGh5xlxmvVIJhFL2i6c
	 Ku4O7tJ1tpnkwgGXzbgjdaZBJhVbKqzNmnh8CqVs35UepaoVkX/ucSM5+loKK401p5jP1
	 FAsMJ6P5MK7dphxHj8oXFygWVhfkV2tB1TotYvXdKkGPZKJF1ESApd3oBiJsLAobqWROo
	 cSzpiYm9hKgLZOAyU0Nv1syFXGWaXss+ahQ5FtiUczVDo3Ktn6F8NlKLxDFVA/yDL4qbL
	 qVfEqTpMU606/rveFILNk38HVJYkziA7/G6OeXEMkyxsjdE1DsTbAB2kjiALAVXLExA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=qq.com;
	spf=pass smtp.mailfrom=qq.com;
	dkim=pass header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=YswLN+H2;
	arc=none smtp.remote-ip=203.205.221.190
Received: from out203-205-221-190.mail.qq.com (out203-205-221-190.mail.qq.com [203.205.221.190])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1D6FB606A31F
	for <linux-acpi@vger.kernel.org>; Mon, 28 Dec 2026 05:59:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1D6FB606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=qq.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=qq.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=YswLN+H2
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qq.com; s=s201512;
	t=1798437559; bh=MChagrg5rQqFzlopZFb10r5ESlJqeZr88wDUyvGqsh4=;
	h=From:To:Cc:Subject:Date;
	b=YswLN+H2ndW2yODtgE3d+fX0K/fm8lf9674SURVbwzOTfkw6EwS1i+vT2wRLn7BAZ
	 3x39AOTeKz1TE+vjbkeqCKCgnCoj7+xS9iVrpySdBviCEPfMdMA+r/bdaOUv4UGff3
	 ipOsyjziogua6BcszpDk5Lh52phnb7BRR4t1AyHY=
Received: from localhost.localdomain ([157.119.172.167])
	by newxmesmtplogicsvrsza53-0.qq.com (NewEsmtp) with SMTP
	id ED08F49C; Mon, 28 Dec 2026 13:59:16 +0800
X-QQ-mid: xmsmtpt1798437556tnnnd8sv0
Message-ID: <tencent_AFD7F598BBC2C794E71F582C8C2725E6CE07@qq.com>
X-QQ-XMAILINFO: MMwjR1C73eIsTFL+zXIanW0v4cwWEyl6ma9A/PVfz5yG9lVyL3I7SMvndIr/2C
	 THvOyl4jXqSFIsk7BssFA+Kif7OdjnlvJ829pz2ZYVbaYfmcSREnbWGPEuhMVxdX8vbjrct95jSx
	 A9dLEYguXi2bj0Z8ryiN8RDa9/BA0F0ZCZXNscd5RmSd0VNaXUjwudFrSzTdTPO7KOpoGG762qyO
	 U0yXz5fcyd+eBgYby4tT5nryOq9/laDXds28MBs6OKNCOjHayX1hlqU6k3/x08GXqUrGBtoC0DB4
	 N6VPQpys0M66th7ZgpAPcGZ5QWhcoysisaBedefqfrU296vP8UsPMD63fTMLIgiRrMpR5C4yuMZA
	 oSH2EMgw9xD1ZTvw9O+fj6Sm9RxDq96k9X8CX/cPKCQpheTvb/BAKs++Bvi2R4TI3vxl7Pjourfa
	 uSs8lrTlyRfeBol6DecyEnFf0h+AtdBmLFz+pvtC2vBaa2AHTCbyw/ujsBk08W0/PWrmUBRICtAi
	 ERLfhMu9kysuq9mN8ilKUmQ8iGkgofFxXqEWYEjVu7UtpTPWDvEzbn1hrP202JkVqaeXo/9UN9bB
	 UgYoVyXzQNFi3xvaJ5nSSJNanz0u3sGMzk+QLwazsvbLoIu8DMi9WkYNQApPXOvtzCdbw36b80mk
	 20WwXEu1fAKrPFnTIfSj4KLhYOo4RhpaRHjZtXUsHrFbD61Vh64AeDnofJ1kQtR+5nZu93rChRdj
	 vZKIyFjDXGUveiB42fXgdbb/6kKnC5655oRxd69SBoIO9T+r5SXwAr0pnm5yIRaVKT26PXCBW9jR
	 TEv5zPkCPOLUeGLbtBkHwK7MqpRw7IvrHEW2Jj32Ip9YLXBy132x763aWQ3NwHaYJTltPd6iasQq
	 /WQbJmBVl2ZYJbisgmUIHlm9Y4HiyVGSVvFAGeZ7t2vTbz0VzG1xe4OpuL5RCpeSw2tXkqw/mzro
	 Dmxr7a19IxfSTCDjwyosi6VRHmtxs+0OMdr3bvr7tYViqJ550d7keq8dr9+ZOpLfJWMA9QO2aBtk
	 3HXN3kRU4gTAmPwOi6/kHLiLKYAhVwaDCbT0rhpGC5ytWSudwzMMBSdVmFHQHtaeMUxXRBHH5DEx
	 k2RVRF
X-QQ-XMRINFO: NyFYKkN4Ny6FuXrnB5Ye7Aabb3ujjtK+gg==
From: Xianzhao Yang <xzyangplus@qq.com>
To: "Rafael J . Wysocki" <rafael@kernel.org>,
	Len Brown <lenb@kernel.org>
Cc: linux-acpi@vger.kernel.org
Subject: [PATCH] ACPI: x86: s2idle: Use revision 0 for Microsoft LPS0 _DSM
Date: Mon, 28 Dec 2026 13:59:16 +0800
X-OQ-MSGID: <20261228055916.186438-1-xzyangplus@qq.com>
X-Mailer: git-send-email 2.25.1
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

lps0_device_attach() validates the Microsoft LPS0 _DSM UUID with
revision 0, but sets the global rev_id to 1 on Intel systems for the
vendor UUID. acpi_sleep_run_lps0_dsm() then reuses that revision for
both UUIDs, so the Microsoft UUID is evaluated with revision 1 during
suspend and resume. This disagrees with the validation path and the
Microsoft Modern Standby specification, and can cause firmware that
checks Arg1 to skip the Microsoft UUID entry and exit functions.

Pass the revision explicitly to acpi_sleep_run_lps0_dsm() and use 0 for
the Microsoft UUID, while keeping rev_id for the vendor UUID.

Link: https://bugzilla.kernel.org/show_bug.cgi?id=222420
Signed-off-by: Xianzhao Yang <xzyangplus@qq.com>
---
 drivers/acpi/x86/s2idle.c | 29 +++++++++++++++--------------
 1 file changed, 15 insertions(+), 14 deletions(-)

diff --git a/drivers/acpi/x86/s2idle.c b/drivers/acpi/x86/s2idle.c
index 51c9cbf5b..79d2e8b1e 100644
--- a/drivers/acpi/x86/s2idle.c
+++ b/drivers/acpi/x86/s2idle.c
@@ -463,7 +463,8 @@ static const char *acpi_sleep_dsm_state_to_str(unsigned int state)
 	return "unknown";
 }
 
-static void acpi_sleep_run_lps0_dsm(unsigned int func, unsigned int func_mask, guid_t dsm_guid)
+static void acpi_sleep_run_lps0_dsm(unsigned int func, unsigned int func_mask,
+				    guid_t dsm_guid, int rev)
 {
 	union acpi_object *out_obj;
 
@@ -471,7 +472,7 @@ static void acpi_sleep_run_lps0_dsm(unsigned int func, unsigned int func_mask, g
 		return;
 
 	out_obj = acpi_evaluate_dsm(lps0_device_handle, &dsm_guid,
-					rev_id, func, NULL);
+					rev, func, NULL);
 	ACPI_FREE(out_obj);
 
 	lps0_dsm_state = func;
@@ -639,28 +640,28 @@ static int acpi_s2idle_prepare_late_lps0(void)
 		acpi_sleep_run_lps0_dsm(acpi_s2idle_vendor_amd() ?
 					ACPI_LPS0_SCREEN_OFF_AMD :
 					ACPI_LPS0_SCREEN_OFF,
-					lps0_dsm_func_mask, lps0_dsm_guid);
+					lps0_dsm_func_mask, lps0_dsm_guid, rev_id);
 
 	if (lps0_dsm_func_mask_microsoft > 0)
 		acpi_sleep_run_lps0_dsm(ACPI_LPS0_SCREEN_OFF,
-				lps0_dsm_func_mask_microsoft, lps0_dsm_guid_microsoft);
+				lps0_dsm_func_mask_microsoft, lps0_dsm_guid_microsoft, 0);
 
 	/* LPS0 entry */
 	if (lps0_dsm_func_mask > 0 && acpi_s2idle_vendor_amd())
 		acpi_sleep_run_lps0_dsm(ACPI_LPS0_ENTRY_AMD,
-					lps0_dsm_func_mask, lps0_dsm_guid);
+					lps0_dsm_func_mask, lps0_dsm_guid, rev_id);
 
 	if (lps0_dsm_func_mask_microsoft > 0) {
 		/* Modern Standby entry */
 		acpi_sleep_run_lps0_dsm(ACPI_LPS0_MS_ENTRY,
-				lps0_dsm_func_mask_microsoft, lps0_dsm_guid_microsoft);
+				lps0_dsm_func_mask_microsoft, lps0_dsm_guid_microsoft, 0);
 		acpi_sleep_run_lps0_dsm(ACPI_LPS0_ENTRY,
-				lps0_dsm_func_mask_microsoft, lps0_dsm_guid_microsoft);
+				lps0_dsm_func_mask_microsoft, lps0_dsm_guid_microsoft, 0);
 	}
 
 	if (lps0_dsm_func_mask > 0 && !acpi_s2idle_vendor_amd())
 		acpi_sleep_run_lps0_dsm(ACPI_LPS0_ENTRY,
-					lps0_dsm_func_mask, lps0_dsm_guid);
+					lps0_dsm_func_mask, lps0_dsm_guid, rev_id);
 
 	list_for_each_entry(handler, &lps0_s2idle_devops_head, list_node) {
 		if (handler->prepare)
@@ -699,28 +700,28 @@ static void acpi_s2idle_restore_early_lps0(void)
 		acpi_sleep_run_lps0_dsm(acpi_s2idle_vendor_amd() ?
 					ACPI_LPS0_EXIT_AMD :
 					ACPI_LPS0_EXIT,
-					lps0_dsm_func_mask, lps0_dsm_guid);
+					lps0_dsm_func_mask, lps0_dsm_guid, rev_id);
 
 	if (lps0_dsm_func_mask_microsoft > 0) {
 		acpi_sleep_run_lps0_dsm(ACPI_LPS0_EXIT,
-				lps0_dsm_func_mask_microsoft, lps0_dsm_guid_microsoft);
+				lps0_dsm_func_mask_microsoft, lps0_dsm_guid_microsoft, 0);
 		/* Intent to turn on display */
 		acpi_sleep_run_lps0_dsm(ACPI_MS_TURN_ON_DISPLAY,
-				lps0_dsm_func_mask_microsoft, lps0_dsm_guid_microsoft);
+				lps0_dsm_func_mask_microsoft, lps0_dsm_guid_microsoft, 0);
 		/* Modern Standby exit */
 		acpi_sleep_run_lps0_dsm(ACPI_LPS0_MS_EXIT,
-				lps0_dsm_func_mask_microsoft, lps0_dsm_guid_microsoft);
+				lps0_dsm_func_mask_microsoft, lps0_dsm_guid_microsoft, 0);
 	}
 
 	/* Screen on */
 	if (lps0_dsm_func_mask_microsoft > 0)
 		acpi_sleep_run_lps0_dsm(ACPI_LPS0_SCREEN_ON,
-				lps0_dsm_func_mask_microsoft, lps0_dsm_guid_microsoft);
+				lps0_dsm_func_mask_microsoft, lps0_dsm_guid_microsoft, 0);
 	if (lps0_dsm_func_mask > 0)
 		acpi_sleep_run_lps0_dsm(acpi_s2idle_vendor_amd() ?
 					ACPI_LPS0_SCREEN_ON_AMD :
 					ACPI_LPS0_SCREEN_ON,
-					lps0_dsm_func_mask, lps0_dsm_guid);
+					lps0_dsm_func_mask, lps0_dsm_guid, rev_id);
 }
 
 static const struct platform_s2idle_ops acpi_s2idle_ops_lps0 = {
-- 
2.25.1

