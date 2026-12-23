Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.28.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798009099;
	b=VZ8B7m4oZDwEqDgCHtXMQODMTB6BOnEMLYuphZQJMQ53nRw1u2jxklOMhT/Z1sQV/x/i
	 tuOieIUnCxsgDukjXZtvb3a829Xmc74PIe8KKPnF/Hoyj1fmMclVS8z6Ivi/mo2lUxMlX
	 Lt57u4gQfHMyo/Dz43VIZXHPpx9Oa11fQ+Uu5dauE+aztIMxMKfFD7G0PJLpXTAbLzhIy
	 2JKcNwQIsARtWbK3mCyOljyRQZWi4TgLtghxgflPdM5gIcZdTbtKANlKuF53R8jwYIYYz
	 At1K3StCHRzXSu+6EYJhEP0cV/QsU0Q5qfylqHa4U89EAqlKO8C8ei+BCdw4RZlCnDA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798009099;
	h=DMARC-Filter:X-Alimail-AntiSpam:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=miQvB6V1elQDBCX6U44/idnqL9ykDsmo6fBEbIXlstw=;
	b=wI/pnReqPo7PUm6j262ssuXYbEXDWDlQzcxMni3L/9ru2B1wPHViWNu1VwQPmQReAe9+
	 2MO7c7VF5OnJXUFWVM1CMBm9vfMCqKTyrxXBdtIBMuerW7LIIwMXikhTnxdZLqDUzhtPq
	 aFHlzv7xa1kCGOYC0UNHJwsKGTbBSRo8wzHQw7Tzuy99Xez+kKSYRVchVL/b5PZe5Mye+
	 YmKqmG78ZCDGgMbBkvoK+d1hRWoxofu3tW481AK21xMFQz/xPkLEbinN0q+W49V9bSiGz
	 x3QU4FFMXv/MXauRMfQS3PCZbYYPKZyy/7d6DRRegxy4C+KhxB3EWsNU1VFP/iSrsTg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=open-hieco.net;
	spf=pass smtp.mailfrom=open-hieco.net;
	arc=none smtp.remote-ip=115.124.28.5
Received: from out28-5.mail.aliyun.com (out28-5.mail.aliyun.com [115.124.28.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 50551606A333;
	Wed, 23 Dec 2026 06:58:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 50551606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=open-hieco.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=open-hieco.net
X-Alimail-AntiSpam:AC=CONTINUE;BC=0.2993148|-1;CH=green;DM=|CONTINUE|false|;DS=CONTINUE|ham_system_inform|0.0794142-0.00623487-0.914351;FP=7432446025348744350|0|0|0|0|-1|-1|-1;HT=maildocker-contentspam033037006180;MF=wanglin@open-hieco.net;NM=1;PH=DS;RN=21;RT=21;SR=0;TI=SMTPD_---.kU9uOyN_1798009093;
Received: from localhost.localdomain(mailfrom:wanglin@open-hieco.net fp:SMTPD_---.kU9uOyN_1798009093 cluster:ay29)
          by smtp.aliyun-inc.com;
          Wed, 23 Dec 2026 14:58:14 +0800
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
Subject: [PATCH 02/11] x86/bugs: Preserve shared-core SSBD handling on Hygon
Date: Wed, 23 Dec 2026 14:57:51 +0800
Message-ID: <20261223065800.470334-3-wanglin@open-hieco.net>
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

When Hygon uses LS_CFG for SSBD, mitigation state is coordinated across
SMT siblings. Clearing the Zen flag without preserving that handling
would allow one sibling to clear the control while another needs it.

Check X86_FEATURE_HYGON as well as X86_FEATURE_ZEN when selecting the
shared-core SSBD path.

Signed-off-by: Lin Wang <wanglin@open-hieco.net>
---
 arch/x86/kernel/process.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/arch/x86/kernel/process.c b/arch/x86/kernel/process.c
index 85e6b076ef17..88f9f200f6a3 100644
--- a/arch/x86/kernel/process.c
+++ b/arch/x86/kernel/process.c
@@ -579,7 +579,8 @@ static __always_inline void amd_set_core_ssb_state(unsigned long tifn)
 	struct ssb_state *st = this_cpu_ptr(&ssb_state);
 	u64 msr = x86_amd_ls_cfg_base;
 
-	if (!cpu_feature_enabled(X86_FEATURE_ZEN)) {
+	if (!cpu_feature_enabled(X86_FEATURE_ZEN) &&
+	    !cpu_feature_enabled(X86_FEATURE_HYGON)) {
 		msr |= ssbd_tif_to_amd_ls_cfg(tifn);
 		wrmsrq(MSR_AMD64_LS_CFG, msr);
 		return;
-- 
2.43.0

