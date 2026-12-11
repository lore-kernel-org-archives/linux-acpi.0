Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=45.254.49.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796981566;
	b=igSArUTx+7oxyQtyMiNYWKwoikYxzLyyJA5ERVAnC2cyQvibif/kdzGtDiDiXOYPDfRj
	 U1+TQjgBAxSmVSVOsnWjxqnoSMKJseTCBR0lZcPW5EV1zbBSjIkHDi+wwwQw6zQgLrqvW
	 w0i7b1ggslImHLbBByJwBFy6E95hKlGwlIPxUohI0UNztOduDUj3rumTzqh+oe1Oo14hS
	 sPHmHpiRfBrvNwJFop1Qx4X8TiJ/9HExjBOAjxX0F7DiWSlcPow/p1Zcam4FmPOiCKz05
	 N7aSRuVMFZplmkBEsLQxIAZoxcR6JJTHFFNUgyf88QjDVIzxaJe3/fA7wzfVY/BTDmA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796981566;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-HM-Tid:X-HM-MType:
	 X-HM-Spam-Status:DKIM-Signature;
	bh=dmn3dDSO6k+6D6CbmrRPmbplFISWeBlunm4HRr2lFTg=;
	b=BhF0M2DR4DidFob3iT07+Pq7z+2nbuMiOnzWrxfUS+SQZ0cgpOBPtoPFNhpnKNNarMQV
	 8riw0j0CYX8rbrm4r86maEbeG1L3uC7Xo62oHW1bykx1JtnO5LP5pRheF27vUpU662ZLX
	 rJ0bYMfbcrEOqGwe47N6XzyXllwQDZ1DX5gQoKY333tyKEYHMQopxcusJXr37YvfVfCPd
	 pgTNzWTSbbytbcgDUIIFJgU+x5aIu4FiQGZScTs3z03bcWBRJfBbr6ThvfqHx7LU0fuVN
	 LVjuiJP+nxNPQhVVAOo7Wkx/piy+qDyD1SYgfMDp1oiY1IRd3MsV63zjqJGT0yLBrEQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=stu.pku.edu.cn;
	spf=pass smtp.mailfrom=stu.pku.edu.cn;
	dkim=pass header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=A1v4qdZv;
	arc=none smtp.remote-ip=45.254.49.197
Received: from mail-m49197.qiye.163.com (mail-m49197.qiye.163.com [45.254.49.197])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 605EF606A329;
	Fri, 11 Dec 2026 09:32:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 605EF606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=stu.pku.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=stu.pku.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=A1v4qdZv
Received: from AAStation.lan (unknown [58.206.232.49])
	by smtp.qiye.163.com (Hmail) with ESMTP id 7096e9b76;
	Fri, 11 Dec 2026 17:32:42 +0800 (GMT+08:00)
From: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
To: "Rafael J . Wysocki" <rafael@kernel.org>,
	linux-acpi@vger.kernel.org
Cc: Tony Luck <tony.luck@intel.com>,
	Borislav Petkov <bp@alien8.de>,
	Hanjun Guo <guohanjun@huawei.com>,
	Mauro Carvalho Chehab <mchehab@kernel.org>,
	Shuai Xue <xueshuai@linux.alibaba.com>,
	Len Brown <lenb@kernel.org>,
	stable@vger.kernel.org
Subject: [PATCH] ACPI: APEI: EINJ: create error injection files after resource setup
Date: Fri, 11 Dec 2026 17:32:40 +0800
Message-ID: <20261211093240.596219-1-yuanfuxie@stu.pku.edu.cn>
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
X-HM-Tid: 0aa264729b2503a1kunmd9b09fe5d0f59
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUtXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVkaSkoaVhhKGExCTxlPHUwfGVYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlOQ1VJS01VSUhJVU9CWVdZFhoPEhUdFFlBWUtVS1VLVUtZBg
	++
DKIM-Signature: a=rsa-sha256;
	b=A1v4qdZv3eE6vjv3/ggj9Z7iX7VFi/ombiLSs04zhddCVjtGGTAgS9kPgoyQy9+v5yTo8Mlq/DFHJCWZPPo3Hz878N3/9HiXCWeMpOkhQrrW8KFkM89VP644t4oikzj600VuR1R8O4DT0A+863sugVpwg+0y48Fh5HruKJ2WNMQ=; s=default; c=relaxed/relaxed; d=stu.pku.edu.cn; v=1;
	bh=dmn3dDSO6k+6D6CbmrRPmbplFISWeBlunm4HRr2lFTg=;
	h=date:mime-version:subject:message-id:from;

einj_probe() publishes the error_type and error_inject debugfs files
before einj_resources is initialized and before the EINJ parameter
block is mapped. The files are usable immediately, so a task that
writes error_inject while probe() is still running reaches
__einj_error_trigger(), which calls apei_resources_sub() with the
zeroed einj_resources lists. apei_res_sub() treats the NULL list head
as a list entry and dereferences it, oopsing the writing task.

Create the two callback files together with the remaining debugfs
entries, after apei_resources_init() and einj_get_parameter_address().
available_error_type only exposes a read-only bitmap that is already
valid at that point, so it stays where it is.

The crash seen when error injection is triggered during the window:

 BUG: KASAN: null-ptr-deref in apei_res_sub+0xb1/0x2b0 [apei_einj]
 Read of size 8 at addr 0000000000000018 by task sh/80
 Call Trace:
  <TASK>
  apei_res_sub+0xb1/0x2b0 [apei_einj]
  __einj_error_trigger+0x2dc/0x5d0 [apei_einj]
  __einj_error_inject+0x5c8/0x6a0 [apei_einj]
  einj_error_inject+0xb9/0x1b0 [apei_einj]
  debugfs_attr_write+0x55/0x80
  vfs_write+0x1b1/0x7d0
  ksys_write+0xc9/0x160
  </TASK>

Fixes: e40213450b53 ("ACPI, APEI, EINJ support")
Cc: stable@vger.kernel.org
Signed-off-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
---

The window was reproduced on v7.3 with KASAN and lockdep: an emulated
EINJ table was loaded through QEMU, a kretprobe delay was placed after
debugfs_create_file_unsafe(), and a writer on the other CPU stored "1"
into error_inject while probe() was still running. The unmodified
driver produced "BUG: KASAN: null-ptr-deref in apei_res_sub" (Read of
size 8 at addr 0x18) in 3 of 3 runs. With this patch on the same setup
the write returns 0 and no splat is logged. The same ordering is on
v7.4-rc6 (292ac9b693fa) and master (b3b75d4f18c4); this patch applies
to both. Builds with W=1 and default options add no warnings;
checkpatch.pl --strict is clean. The reproducer can be provided
privately.

 drivers/acpi/apei/einj-core.c | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/drivers/acpi/apei/einj-core.c b/drivers/acpi/apei/einj-core.c
index 1f3fa2278584..19d989108001 100644
--- a/drivers/acpi/apei/einj-core.c
+++ b/drivers/acpi/apei/einj-core.c
@@ -1074,10 +1074,6 @@ static int __init einj_probe(struct faux_device *fdev)
 
 	debugfs_create_file("available_error_type", S_IRUSR, einj_debug_dir,
 			    NULL, &available_error_type_fops);
-	debugfs_create_file_unsafe("error_type", 0600, einj_debug_dir,
-				   NULL, &error_type_fops);
-	debugfs_create_file_unsafe("error_inject", 0200, einj_debug_dir,
-				   NULL, &error_inject_fops);
 
 	apei_resources_init(&einj_resources);
 	einj_exec_ctx_init(&ctx);
@@ -1100,6 +1096,12 @@ static int __init einj_probe(struct faux_device *fdev)
 	}
 
 	einj_param = einj_get_parameter_address();
+
+	debugfs_create_file_unsafe("error_type", 0600, einj_debug_dir,
+				   NULL, &error_type_fops);
+	debugfs_create_file_unsafe("error_inject", 0200, einj_debug_dir,
+				   NULL, &error_inject_fops);
+
 	if ((param_extension || acpi5) && einj_param) {
 		debugfs_create_x32("flags", S_IRUSR | S_IWUSR, einj_debug_dir,
 				   &error_flags);
