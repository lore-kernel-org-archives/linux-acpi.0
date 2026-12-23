Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.28.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798009103;
	b=UlF/VoszvUgLPxSfMEp9aoUrXpBQkoujQ2lyj2vpTEeft8JJN/C6yW86HaMBIis1YaUe
	 rbaRIGRnRGlTu3Apr6tckGuCIGKP3oJL7uhRc261HYSFj8duat2SMlaxvH/gpZvJHcVL2
	 pV6Y87a6HljJpDQ9OsExZgTGycG3AhSQQ25inre5z7Wmayit50ZXJAL0pleOz9pOt60zl
	 6ODDBAkkuy74fIlNrjdqtFmVQgeiyyhig+t44pCVhTUYzHVTOuw4ImUX98JwN71NramrM
	 9Lxp3APUD5lQx61/ua0XkMbechbnakGkVTdhUQDXqEtd+MrObtzsINjBRKFE3oA4W6Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798009103;
	h=DMARC-Filter:X-Alimail-AntiSpam:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=DkJucOUjOhEJ8hL+VbeEK1BxE8MQj5VmB/727TvF07I=;
	b=SZr/GmXAtHSD+cOHpXSovJIhuSF8wxa5fhsYtFdtvo8iCpsS8ZcBoZelyUuekUf4zJqS
	 xZKKoZQlp0vFwVUU7vxtJtgfAWB91v71fyA9vnG8B+3buF/D/CGxhPuTpMHQDGMV0tfk0
	 557FktFCwyqZrixEWUVWXt66Zu1HgAvq0+8jPwc3vA/6LB9aOqQFZ7ID1+4mSI1Yb5AFj
	 llXaRmsNOcLrNyn9SiJPyXrDao7whxyHNWew4mWv9y/SrY6/S2H32B6FQjwI4pZYY/9un
	 6y+SpPnxtugOVySnddYI8YP9v/rVpqOBzNMklZIKjVVeOE3dbNNWHHGoVKSg/niMTIg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=open-hieco.net;
	spf=pass smtp.mailfrom=open-hieco.net;
	arc=none smtp.remote-ip=115.124.28.53
Received: from out28-53.mail.aliyun.com (out28-53.mail.aliyun.com [115.124.28.53])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AAF4C606A33C;
	Wed, 23 Dec 2026 06:58:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AAF4C606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=open-hieco.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=open-hieco.net
X-Alimail-AntiSpam:AC=CONTINUE;BC=0.3265696|-1;CH=green;DM=|CONTINUE|false|;DS=CONTINUE|ham_system_inform|0.0784222-0.00544362-0.916134;FP=2561323680004573641|0|0|0|0|-1|-1|-1;HT=maildocker-contentspam033045139068;MF=wanglin@open-hieco.net;NM=1;PH=DS;RN=21;RT=21;SR=0;TI=SMTPD_---.kU9uOx-_1798009091;
Received: from localhost.localdomain(mailfrom:wanglin@open-hieco.net fp:SMTPD_---.kU9uOx-_1798009091 cluster:ay29)
          by smtp.aliyun-inc.com;
          Wed, 23 Dec 2026 14:58:12 +0800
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
Subject: [PATCH 01/11] x86/cpufeatures: Define X86_FEATURE_HYGON
Date: Wed, 23 Dec 2026 14:57:50 +0800
Message-ID: <20261223065800.470334-2-wanglin@open-hieco.net>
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

Hygon CPUs share the Zen flag with AMD CPUs. Some users of that flag
rely on CPU behavior common to both vendors, while others assume an
AMD platform.

Define a separate CPU flag so the shared code can identify Hygon
before init_hygon() stops setting X86_FEATURE_ZEN.

Signed-off-by: Lin Wang <wanglin@open-hieco.net>
---
 arch/x86/include/asm/cpufeatures.h | 1 +
 1 file changed, 1 insertion(+)

diff --git a/arch/x86/include/asm/cpufeatures.h b/arch/x86/include/asm/cpufeatures.h
index 303467a498b8..e087823f01c1 100644
--- a/arch/x86/include/asm/cpufeatures.h
+++ b/arch/x86/include/asm/cpufeatures.h
@@ -212,6 +212,7 @@
 #define X86_FEATURE_MBA			( 7*32+18) /* "mba" Memory Bandwidth Allocation */
 #define X86_FEATURE_RSB_CTXSW		( 7*32+19) /* Fill RSB on context switches */
 #define X86_FEATURE_PERFMON_V2		( 7*32+20) /* "perfmon_v2" AMD Performance Monitoring Version 2 */
+#define X86_FEATURE_HYGON		( 7*32+21) /* Hygon processor */
 #define X86_FEATURE_USE_IBRS_FW		( 7*32+22) /* Use IBRS during runtime firmware calls */
 #define X86_FEATURE_SPEC_STORE_BYPASS_DISABLE	( 7*32+23) /* Disable Speculative Store Bypass. */
 #define X86_FEATURE_LS_CFG_SSBD		( 7*32+24)  /* AMD SSBD implementation via LS_CFG MSR */
-- 
2.43.0

