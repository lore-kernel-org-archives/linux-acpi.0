Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.28.98
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798009106;
	b=tTLNIkugyzszAas46pC2XuRLi3nCJlxGHAJJuc8lQdQwa2wDrMo9S/mIyRtQ7Lh0YQ10
	 yFejtOI0mSHkRRcOLlWluxOoy9EKAUPK6UJbxoCR0j8QoNWJYzvbVmWmns7HsjTvHb894
	 QAZMel6EDIoe8t22o8NpsS5HaW27K9h0UDJUhvTJ4WYv9cV0GKOCCXHsxHs7DoE2X5aal
	 uzHC++q9gR9eLb1yQv3+JWt/GCdE/Uq/28ZGNbiiStUOSrYuJspuKmcpPuI+r57S5x4bN
	 C0dhDCOsI2rbd8jjWzVt53224WEFOy4/a40NJXGyFNuEtjardObJcyVpgAnvhQwcnJg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798009106;
	h=DMARC-Filter:X-Alimail-AntiSpam:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=QcpPwN3U/Q//znO5VeGZSSNHtSNd6xY3MD0SivDBijU=;
	b=HdX3vu9uxTudxFe8WFIkFZ5baDDIR0gTlNMRfvKJijKVPoKQ92lNdSvAhsByuPYKXB4O
	 gN0bwGSL7BLOuYyg+eHXo20qkGOsnPp+vNjimALB7E3tVjrubReZQanonU069seGt5HU2
	 rLLw5D93+Ea00tEpR7+KEERielY2xKV9hRZRGXTzx4FOzlhC5hmbH+UfLKO1WXw6NYQZr
	 Hn5ZiVwu65Jsot4mGwBh7sop0uxebwOUHEH3GbduH+8W7yNdxWUha6cwj0o3C/BqTFw1a
	 i8n5g07Yy+RdGMLXxZ539UV1vusuMHlbTo6w9EQ8s5T/Hy59y2iboXV1SSHWsVQhWHg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=open-hieco.net;
	spf=pass smtp.mailfrom=open-hieco.net;
	arc=none smtp.remote-ip=115.124.28.98
Received: from out28-98.mail.aliyun.com (out28-98.mail.aliyun.com [115.124.28.98])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D4DED60A2606;
	Wed, 23 Dec 2026 06:58:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D4DED60A2606
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=open-hieco.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=open-hieco.net
X-Alimail-AntiSpam:AC=CONTINUE;BC=0.409682|-1;CH=green;DM=|CONTINUE|false|;DS=CONTINUE|ham_regular_dialog|0.00323995-0.00153095-0.995229;FP=2849780470243755067|0|0|0|0|-1|-1|-1;HT=maildocker-contentspam033037071049;MF=wanglin@open-hieco.net;NM=1;PH=DS;RN=21;RT=21;SR=0;TI=SMTPD_---.kU9uOzY_1798009094;
Received: from localhost.localdomain(mailfrom:wanglin@open-hieco.net fp:SMTPD_---.kU9uOzY_1798009094 cluster:ay29)
          by smtp.aliyun-inc.com;
          Wed, 23 Dec 2026 14:58:15 +0800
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
Subject: [PATCH 03/11] ACPI: Preserve existing policies on Hygon
Date: Wed, 23 Dec 2026 14:57:52 +0800
Message-ID: <20261223065800.470334-4-wanglin@open-hieco.net>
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

On Hygon, ACPI uses the Zen flag to select C3 bus-master handling and
the PS/2 IRQ override policy. It also uses the flag to force storage D3
when the FADT advertises low-power S0 idle.

Match Hygon explicitly so these policies no longer depend on Hygon
setting the Zen flag.

Signed-off-by: Lin Wang <wanglin@open-hieco.net>
---
 arch/x86/kernel/acpi/cstate.c | 3 ++-
 drivers/acpi/resource.c       | 2 +-
 drivers/acpi/x86/utils.c      | 3 ++-
 3 files changed, 5 insertions(+), 3 deletions(-)

diff --git a/arch/x86/kernel/acpi/cstate.c b/arch/x86/kernel/acpi/cstate.c
index 0281703da5e2..99d8ac5c31f3 100644
--- a/arch/x86/kernel/acpi/cstate.c
+++ b/arch/x86/kernel/acpi/cstate.c
@@ -89,7 +89,8 @@ void acpi_processor_power_init_bm_check(struct acpi_processor_flags *flags,
 		 */
 		flags->bm_control = 0;
 	}
-	if (cpu_feature_enabled(X86_FEATURE_ZEN)) {
+	if (cpu_feature_enabled(X86_FEATURE_ZEN) ||
+	    cpu_feature_enabled(X86_FEATURE_HYGON)) {
 		/*
 		 * For all AMD Zen or newer CPUs that support C3, caches
 		 * should not be flushed by software while entering C3
diff --git a/drivers/acpi/resource.c b/drivers/acpi/resource.c
index 2df99406a420..f6a61b003719 100644
--- a/drivers/acpi/resource.c
+++ b/drivers/acpi/resource.c
@@ -770,7 +770,7 @@ static bool acpi_dev_irq_override(u32 gsi, u8 triggering, u8 polarity,
 	 * this override breaks active low IRQs on AMD Ryzen 6000 and
 	 * newer systems. Skip it.
 	 */
-	if (boot_cpu_has(X86_FEATURE_ZEN))
+	if (boot_cpu_has(X86_FEATURE_ZEN) || boot_cpu_has(X86_FEATURE_HYGON))
 		return false;
 #endif
 
diff --git a/drivers/acpi/x86/utils.c b/drivers/acpi/x86/utils.c
index b6ef5dfb662a..56350ae0cf11 100644
--- a/drivers/acpi/x86/utils.c
+++ b/drivers/acpi/x86/utils.c
@@ -247,7 +247,8 @@ bool acpi_device_override_status(struct acpi_device *adev, unsigned long long *s
  */
 bool force_storage_d3(void)
 {
-	if (!cpu_feature_enabled(X86_FEATURE_ZEN))
+	if (!cpu_feature_enabled(X86_FEATURE_ZEN) &&
+	    !cpu_feature_enabled(X86_FEATURE_HYGON))
 		return false;
 	return acpi_gbl_FADT.flags & ACPI_FADT_LOW_POWER_S0;
 }
-- 
2.43.0

