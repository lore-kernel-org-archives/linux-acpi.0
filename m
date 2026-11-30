Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796058521;
	b=zNvhys6Ky9q3cEo6R357NhuTI47WkSrmt23NmL6CUKnQcF6lywbinv5WpUwcolhgTcN5
	 2JAGlUNOeKW+k3qXTZ56/Z3S/feLiATQ1VQ+NxAnGA9Jjek0tFizzps8cCZ1MM60WVPJ2
	 GeYD6iQjQaz3o2dd6hNZa/HpyNM5w6y0Y2P6eB3Nq3MZzQKVwluqwrfrEpUdcwAQiUOvx
	 FDhV85QmBpqoKJzlTO41Wkl0PLkZgXLEiCq2gGz+MW2KMzjr87Plx1Nz+6trJbcrqbh2C
	 bB6+T0BURjrc85qgXbf4CKD/cORoiJlPAzKaPJmQ8V3lijE5bnrfBJGejEvumfKkryA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796058521;
	h=DMARC-Filter:Received:Received:DKIM-Signature:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=YP0vuahxHoG/EuFsLloDU4do4+YjdsFWtoygIOcseU4=;
	b=K7cVV1pEgfBP5TAKAulrnBXPPC2bhS8k7SPQpcbA0to45/l6Kd5koIZoevsnn6bL4Rli
	 VOlD+K15XTK7/skwTBHYvJliH7qeqDq57y5RXbI9Jw0Krh5nt4SkrIsB/DhcHp2yLXOF8
	 u0+o11ckeTYDINHvypcSxmwAj+Me5og1TtLJ9c9djZ4wS4LRqaWutgdL9EZSRsKZ8rShm
	 cyFVc2CJBT5KYk2xW9lq0yTfexSAVBJbqRPmQb0Jk8vlW9PXzusiQqzNkGIGsM0zAxb2P
	 zFQYrAXB2GOXqoToQP5vrrTrc7TtVYkjzr8k6TpEg1skCTlfOWL6PyYzzzVTqxQhUIg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=GQaZ3hCo;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 7569C606A33A;
	Mon, 30 Nov 2026 17:08:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7569C606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=GQaZ3hCo
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id E959C1595;
	Mon, 30 Nov 2026 09:08:37 -0800 (PST)
Received: from e135073.nice.arm.com (e135073.arm.com [10.34.84.51])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPA id 7020A3F86F;
	Mon, 30 Nov 2026 09:08:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796058520; bh=JmC63XkypchlCUjnZnf9H9iL23la4jUyHkInNNtThms=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=GQaZ3hCoURed08Q0KH+6ybEEmj6ZjrdMyl1WtQ+EMb3Fpv8wPvJ7cenPjQemSOpNe
	 rHQ0W68S2MBggPB3KDDGT3KBDmx+DIQiURJXUUJt8ysEv9rJdGlciMid23498ScXIO
	 chGGVUj9Rjqe+wN5WfZPlZ7X/YvnREm1FyLiApeY=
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
	"Fabio M. De Francesco" <fabio.m.de.francesco@linux.intel.com>,
	Terry Bowman <terry.bowman@amd.com>,
	Dan Williams <djbw@kernel.org>,
	Ard Biesheuvel <ardb@kernel.org>,
	Morduan Zang <zhangdandan@uniontech.com>,
	linux-acpi@vger.kernel.org,
	linux-edac@vger.kernel.org,
	acpica-devel@lists.linux.dev
Subject: [PATCH v5 03/13] EDAC/ghes: Rationalize buffer usage in for mem other_detail helper
Date: Mon, 30 Nov 2026 18:03:12 +0100
Message-ID: <20261130170438.323355-4-pierre.gondois@arm.com>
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

scnprintf() already reserves space for the terminating NULL,
leaving one byte unused and under-flowing the capacity when len=0.
Callers also remove the last character unconditionally, which
can discard valid text after truncation.

Update print_mem_error_other_detail() to fix the above issues.

Signed-off-by: Pierre Gondois <pierre.gondois@arm.com>
---
 drivers/edac/ghes_edac.c | 9 ++++-----
 1 file changed, 4 insertions(+), 5 deletions(-)

diff --git a/drivers/edac/ghes_edac.c b/drivers/edac/ghes_edac.c
index e23a80fbdb7c..c274d295221d 100644
--- a/drivers/edac/ghes_edac.c
+++ b/drivers/edac/ghes_edac.c
@@ -243,15 +243,14 @@ static void ghes_scan_system(void)
 }
 
 static int print_mem_error_other_detail(const struct cper_sec_mem_err *mem, char *msg,
-					const char *location, unsigned int len)
+					const char *location, size_t len)
 {
 	u32 n;
 
-	if (!msg)
+	if (!msg || !len)
 		return 0;
 
 	n = 0;
-	len -= 1;
 
 	n += scnprintf(msg + n, len - n, "APEI location: %s ", location);
 
@@ -372,8 +371,8 @@ static int ghes_edac_report_mem_error(struct notifier_block *nb,
 
 	/* All other fields are mapped on e->other_detail */
 	p = pvt->other_detail;
-	p += print_mem_error_other_detail(mem_err, p, e->location, OTHER_DETAIL_LEN);
-	if (p > pvt->other_detail)
+	p += print_mem_error_other_detail(mem_err, p, e->location, sizeof(pvt->other_detail));
+	if (p > pvt->other_detail && p[-1] == ' ')
 		*(p - 1) = '\0';
 
 	edac_raw_mc_handle_error(e);
-- 
2.43.0

