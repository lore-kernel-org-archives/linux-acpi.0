Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.28.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798009107;
	b=HpLr7AT/wyiBoFgs5i0/rQY7eB5a892jR8vxXamz8YQa2TfxHNJZzsKxs472QG/Hlbyi
	 uQDbmFbb08G+nj5bF5D77ZSELAjfBIviL0twppKuEEVcvxe/MHMn6IHJRCr8mfPdJx9/T
	 K7JWvJW2ELoRzjVCSeiV0MPcLUpRN5svBrUEapFL+AFOAlVanxQCoEaqizJZRIyf9aGm1
	 btFIW2HAlCjZRIOPBwAxikPZfvFL4vFao/uIYe6l1UixUGJTp0c+f1AM9m+Fy33R1/Z4Q
	 sctvET8LL3Tjh2+oH/f5BuvOPqMmDoI1hhICYM1euy5vg38Mg86IQ8nrJTkKxCDlWaQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798009107;
	h=DMARC-Filter:X-Alimail-AntiSpam:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=XSSYrFStnTFIE6g5lXfJeAdBBol8WtbeT2EiYWoMtlY=;
	b=4SWPNotR6GRp/wUp0GIKdumYETlrgofU4o07bQI1Km9DuvWEC1z4jPeJTeCE93QliGlm
	 WSJZpwGveEPJ3Y659k1UQoCp4lTqjpTiEqqydT7wNyzfA9GG8sNzFzxzICQxdATRaIB6T
	 5+ocvDz9Au0w6kmXh6kFNzHfc9BynK0AKma4gIoGripPooCyUHBTX2R5p6jeYib9jXGeJ
	 BK+nyKWCaVKp9symLsaGR4MHt6HecVSaxipHdSda+BpwSNUOfC0QUOgu3bwDSGilwK8nx
	 tKR3Z4odGfDNQijTtsXjA+CnF3qQxqOruZl+26qdJ+/ja43fDzMzd6c5OHIl822Pe4Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=open-hieco.net;
	spf=pass smtp.mailfrom=open-hieco.net;
	arc=none smtp.remote-ip=115.124.28.173
Received: from out28-173.mail.aliyun.com (out28-173.mail.aliyun.com [115.124.28.173])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 63550606A684;
	Wed, 23 Dec 2026 06:58:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 63550606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=open-hieco.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=open-hieco.net
X-Alimail-AntiSpam:AC=CONTINUE;BC=0.2321715|-1;CH=green;DM=|CONTINUE|false|;DS=CONTINUE|ham_system_inform|0.0222462-0.182102-0.795652;FP=3290154595661729665|0|0|0|0|-1|-1|-1;HT=maildocker-contentspam033068002237;MF=wanglin@open-hieco.net;NM=1;PH=DS;RN=21;RT=21;SR=0;TI=SMTPD_---.kU9uP40_1798009100;
Received: from localhost.localdomain(mailfrom:wanglin@open-hieco.net fp:SMTPD_---.kU9uP40_1798009100 cluster:ay29)
          by smtp.aliyun-inc.com;
          Wed, 23 Dec 2026 14:58:21 +0800
From: Lin Wang <wanglin@open-hieco.net>
To: Borislav Petkov <bp@alien8.de>,
	Yazen Ghannam <yazen.ghannam@amd.com>,
	Mario Limonciello <mario.limonciello@amd.com>
Cc: Pu Wen <puwen@hygon.cn>,
	Thomas Gleixner <tglx@kernel.org>,
	Ingo Molnar <mingo@redhat.com>,
	Dave Hansen <dave.hansen@linux.intel.com>,
	"H. Peter Anvin" <hpa@zytor.com>,
	Tony Luck <tony.luck@intel.com>,
	"Rafael J. Wysocki" <rafael@kernel.org>,
	Len Brown <lenb@kernel.org>,
	Marcel Holtmann <marcel@holtmann.org>,
	Luiz Augusto von Dentz <luiz.dentz@gmail.com>,
	Takashi Sakamoto <o-takashi@sakamocchi.jp>,
	Mouse Zhang <zhangzihao@hieco.com.cn>,
	x86@kernel.org,
	linux-acpi@vger.kernel.org,
	linux-bluetooth@vger.kernel.org,
	linux1394@lists.linux.dev,
	linux-edac@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 08/11] RAS/AMD/ATL: Match AMD CPUs only
Date: Wed, 23 Dec 2026 14:57:57 +0800
Message-ID: <20261223065800.470334-9-wanglin@open-hieco.net>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261223065800.470334-1-wanglin@open-hieco.net>
References: <20261223065800.470334-1-wanglin@open-hieco.net>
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

ATL matches CPUs with either X86_FEATURE_SMCA or X86_FEATURE_ZEN.
Clearing the Zen flag on Hygon would still leave the SMCA match.

Restrict both entries to AMD CPUs. ATL depends on the AMD northbridge
cache, which will no longer be initialized on Hygon.

Older Hygon systems with an AMD-compatible DF layout lose UMC address
translation through ATL.

Signed-off-by: Lin Wang <wanglin@open-hieco.net>
Reviewed-by: Yazen Ghannam <yazen.ghannam@amd.com>
---
 drivers/ras/amd/atl/core.c | 9 ++++-----
 1 file changed, 4 insertions(+), 5 deletions(-)

diff --git a/drivers/ras/amd/atl/core.c b/drivers/ras/amd/atl/core.c
index d77dacdd4f56..e116c9d61030 100644
--- a/drivers/ras/amd/atl/core.c
+++ b/drivers/ras/amd/atl/core.c
@@ -176,18 +176,17 @@ static void check_for_legacy_df_access(void)
 }
 
 /*
- * This library provides functionality for AMD-based systems with a Data Fabric.
+ * This library provides functionality for AMD systems with a Data Fabric.
  * The set of systems with a Data Fabric is equivalent to the set of Zen-based systems
  * and the set of systems with the Scalable MCA feature at this time. However, these
  * are technically independent things.
  *
  * It's possible to match on the PCI IDs of the Data Fabric devices, but this will be
- * an ever expanding list. Instead, match on the SMCA and Zen features to cover all
- * relevant systems.
+ * an ever expanding list. Instead, match AMD CPUs with either SMCA or Zen.
  */
 static const struct x86_cpu_id amd_atl_cpuids[] = {
-	X86_MATCH_FEATURE(X86_FEATURE_SMCA, NULL),
-	X86_MATCH_FEATURE(X86_FEATURE_ZEN, NULL),
+	X86_MATCH_VENDOR_FEATURE(AMD, X86_FEATURE_SMCA, NULL),
+	X86_MATCH_VENDOR_FEATURE(AMD, X86_FEATURE_ZEN, NULL),
 	{ }
 };
 
-- 
2.43.0

