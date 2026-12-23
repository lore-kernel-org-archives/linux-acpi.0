Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.28.123
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798009110;
	b=t0uYGbi/2y7DrQcbyDktjC8l8oAyCj5aSa68QLZKdgnuydzJOipZSXFIZfDckkYPUFfk
	 IoxO0bIiF0YRSdPGilFAeqL/WqdGCmStsvFIYNjJd/0zONipKQ49BCAR19rJHoqb8ydsM
	 v8n6PWP6qb+RNcWUzEUG/I7Spr84/JQ2wVDBD3q4Wa1PHHJLXYqOblI04A13IkYUKYtrm
	 tcL5O3pJIIGexqmwMmbQI6uM0aexQ4+Nx3F+wqgsFy6+MguY6FL2Rj/Ufo05bzSIXUenx
	 H7TRMfZbDOSS8tajUCno242xwHh/CTbr6+/oBApYIvTl0t6wQXPdyFxdbagpeUfBwzA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798009110;
	h=DMARC-Filter:X-Alimail-AntiSpam:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=NN5audpNRD1o/rLNKoCWN1sKYuB6wvwOuYLeClsbxek=;
	b=TjqURioHxOVTuATftS2/VFvQPnSG/cG3FFvwWNcXFMs7lSTDqxxDxwFJJpUitkyTSh2D
	 JOSxLWs7PppA8bafWNuUf7xASgx/lKzfZ+gFPvQv28iQO4nEllJowLLJexKtLvdCtN+1x
	 MEFERoLfHrOKa3Zg43jrKnfXR2+5UO13f/HKYyCJYRdlVZ09aOEm4yneqSwCYUtPl9rZL
	 w2ubKCqEUNfEO12yflH/A6v2k3Jpvd6V+isx4yveQY7CnKdQmiuq1BJrdMY07N6ieVxVG
	 JIsa5S7iRZXd/3wTaeyouOaXx+ZrkGVAWEMVMv+VPG6D+gTmtnk97pzuS2wJmgK0mDw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=open-hieco.net;
	spf=pass smtp.mailfrom=open-hieco.net;
	arc=none smtp.remote-ip=115.124.28.123
Received: from out28-123.mail.aliyun.com (out28-123.mail.aliyun.com [115.124.28.123])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 71839606A681;
	Wed, 23 Dec 2026 06:58:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 71839606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=open-hieco.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=open-hieco.net
X-Alimail-AntiSpam:AC=CONTINUE;BC=0.1930451|-1;CH=green;DM=|CONTINUE|false|;DS=CONTINUE|ham_system_inform|0.0130309-0.00110684-0.985862;FP=2560692389811946959|0|0|0|0|-1|-1|-1;HT=maildocker-contentspam033024159255;MF=wanglin@open-hieco.net;NM=1;PH=DS;RN=21;RT=21;SR=0;TI=SMTPD_---.kU9uP6T_1798009103;
Received: from localhost.localdomain(mailfrom:wanglin@open-hieco.net fp:SMTPD_---.kU9uP6T_1798009103 cluster:ay29)
          by smtp.aliyun-inc.com;
          Wed, 23 Dec 2026 14:58:24 +0800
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
Subject: [PATCH 10/11] x86/cpu/hygon: Use X86_FEATURE_HYGON instead of X86_FEATURE_ZEN
Date: Wed, 23 Dec 2026 14:57:59 +0800
Message-ID: <20261223065800.470334-11-wanglin@open-hieco.net>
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

The shared CPU and driver paths now recognize Hygon explicitly.
Neither amd64_edac nor AMD ATL matches Hygon any more.

Set X86_FEATURE_HYGON in place of X86_FEATURE_ZEN. This selects the
Hygon reset decoder and keeps Hygon out of AMD SMN initialization.

Signed-off-by: Lin Wang <wanglin@open-hieco.net>
---

Notes (hygon-node-deps):
    Apply after the EDAC, ATL and AMD northbridge changes in this series.
    The switch also disables AMD SMN access on older Hygon systems.

 arch/x86/kernel/cpu/hygon.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/arch/x86/kernel/cpu/hygon.c b/arch/x86/kernel/cpu/hygon.c
index 0e0ada26947f..4b133d3c7d3f 100644
--- a/arch/x86/kernel/cpu/hygon.c
+++ b/arch/x86/kernel/cpu/hygon.c
@@ -214,7 +214,7 @@ static void init_hygon(struct cpuinfo_x86 *c)
 	init_spectral_chicken(c);
 	 */
 
-	set_cpu_cap(c, X86_FEATURE_ZEN);
+	set_cpu_cap(c, X86_FEATURE_HYGON);
 	set_cpu_cap(c, X86_FEATURE_CPB);
 
 	cpu_detect_cache_sizes(c);
-- 
2.43.0

