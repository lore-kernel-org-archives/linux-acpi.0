Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.30.113
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796300921;
	b=QwgdZyZkuUPeCmwFYf4a059mJ5TKFq31hR5webiEtXnrXd//YoM0OmrAnYdpDgXimXaJ
	 ZeL4DKI0wQjNQJD4vW6ot/Pu0XSfl+eqc8WVhc1Mwne/NvhCibTLQmnVXpwdHLfjfLSK1
	 yhV7tjSd/5C/yNmGyVjTNjoWD0m+Ic9BuOJ2N6jB5XHA8b34mBq/Sejvr16GVwIf5Ca1H
	 A0zoeSzo6xzX7P2Tx0x23t9LW8Tnpond+mYD7+PSgJMgEx6ags9HTttaYpR8M/hMpIrRg
	 x4eimP9UOGKsIc++jo/8Rn6t1L/PtfWFGHTxNbNsymmR3U6KOdQa+y8C/8VKND4GyAA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796300921;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=UfxqccNuO7ogsiCTnVhRwr4esiLzCJBvyvGNK84w/70=;
	b=rH/pkx/Obqrvxbony8wIaYwFjwLEMbcP/Ft9WsOWcbkhPUoGzGSiAFA4zfhTSUnoyHmg
	 YKe1fr7lP8zCO70zPFgvG/qFJGtfRJYZtgIGXrfqkE+PDgN2qOJQWVT2eYoEQJ8IyW7s7
	 mdrqZrJ5VK0JnuALDWnrHeeKkgS2h2UU6Ife8+i/lghY4TMyULtXebYc67okQ9PkBO6Vo
	 5PzMmIpDHcy2oQIqK0rzpGRXBEdkCkD0OOvzuU0d5KCPhBYTOE7aGk0onMy/7JqS3Vd1y
	 EH49iqDrTHWqT7l09iO9BReG5mczj1CmEAQL6Vq9tQwyXWVEjhmT0lqoF3TM/yjl+DA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.alibaba.com;
	spf=pass smtp.mailfrom=linux.alibaba.com;
	dkim=pass header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=RQcdmWUN;
	arc=none smtp.remote-ip=115.124.30.113
Received: from out30-113.freemail.mail.aliyun.com (out30-113.freemail.mail.aliyun.com [115.124.30.113])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6AA06606A32D
	for <linux-acpi@vger.kernel.org>; Thu,  3 Dec 2026 12:28:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6AA06606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=RQcdmWUN
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1796300907; h=From:To:Subject:Date:Message-ID:MIME-Version;
	bh=UfxqccNuO7ogsiCTnVhRwr4esiLzCJBvyvGNK84w/70=;
	b=RQcdmWUNd6JebCu2QzkQ2hFDzTvZHk2+XDIhEKTvs8J/xaunQQddDnLqdrM8rhmGAvX7cmfvaQ482JCBZWzwE0JCIFrWg6PI9q/eh04wgcb6IfCI1KtRCR4MYKTDDs/lxiuGAMv6VJaU4JKcsBCfk3FYtdEmrQo1nKu9s+dOhb4=
X-Alimail-AntiSpam:AC=PASS;BC=-1|-1;BR=01201311R151e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033037009110;MF=guanghuifeng@linux.alibaba.com;NM=1;PH=DS;RN=3;SR=0;TI=SMTPD_---0XGEHYoQ_1796300897;
Received: from VM20241011-104.tbsite.net(mailfrom:guanghuifeng@linux.alibaba.com fp:SMTPD_---0XGEHYoQ_1796300897 cluster:ay36)
          by smtp.aliyun-inc.com;
          Thu, 03 Dec 2026 20:28:26 +0800
From: Guanghui Feng <guanghuifeng@linux.alibaba.com>
To: rafael@kernel.org,
	lenb@kernel.org
Cc: linux-acpi@vger.kernel.org
Subject: [PATCH] ACPI: FPDT: Fix ioremap leak in fpdt_process_subtable() error path
Date: Thu,  3 Dec 2026 20:28:17 +0800
Message-ID: <20261203122817.2151291-1-guanghuifeng@linux.alibaba.com>
X-Mailer: git-send-email 2.43.7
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

fpdt_process_subtable() maps the entire FPDT subtable with
acpi_os_map_memory() in order to walk the records it contains and to
hand the mapping over to the FBPT/S3PT sysfs binary attributes
afterwards.

Every error exit from the record walking loop jumps to the err label,
which only removes the sysfs attributes and groups created so far and
never drops that mapping.  All of the error paths are taken before the
mapping is stored in bin_attr_*.private, so it is still owned by
fpdt_process_subtable() alone at that point and leaks, wasting kernel
address space on every boot of a system with a malformed FPDT.

Fix this by releasing the mapping in the error path, after the sysfs
attributes and groups that may point into it have been removed.  The
mapping is published in bin_attr_*.private only once the whole record
list has been walked successfully, so it can never be equal to a
pointer stored there when the error path is reached and no double
unmap is possible.

The success path is intentionally left untouched: it keeps the mapping
alive for the sysfs binary attributes by design.

Fixes: a83c68a3bf7c ("ACPI: FPDT: properly handle invalid FPDT subtables")
Signed-off-by: Guanghui Feng <guanghuifeng@linux.alibaba.com>
---
 drivers/acpi/acpi_fpdt.c | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/drivers/acpi/acpi_fpdt.c b/drivers/acpi/acpi_fpdt.c
index 79191ed20f76..f7d3e42f33a4 100644
--- a/drivers/acpi/acpi_fpdt.c
+++ b/drivers/acpi/acpi_fpdt.c
@@ -321,6 +321,14 @@ static int fpdt_process_subtable(u64 address, u32 subtable_type)
 	if (record_resume)
 		sysfs_remove_group(fpdt_kobj, &resume_attr_group);
 
+	/*
+	 * The subtable mapping is handed over to the sysfs binary attributes
+	 * only after all the records have been walked successfully, so it is
+	 * still owned by this function here.  Drop it once the attributes
+	 * that may point into it are gone.
+	 */
+	acpi_os_unmap_memory(subtable_header, length);
+
 	return result;
 }
 
-- 
2.43.7

