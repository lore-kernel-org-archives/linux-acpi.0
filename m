Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=54.206.34.216
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798109349;
	b=S745ov1o1DT34KcA/0aaANMl8FLtEpbGPNzClCucW+Xw+hQ7RmbKZc4P6T1kssHqSmyW
	 DwGDuLg12ZXwXZNFPjxaMbZwCSsbtursYULjsmzAKPWL/BAdRV7WB4m1lWE58JJeLVqxs
	 NmpcCB8AkYGa6jp13gv2Iwp46wO+2oLvRNM93QjV3C3zX/jliq0eJonq0haH/qanmwDs4
	 Z1Vu5gwfy/gu1TjPwHtBz9KkAzYZEOLwEsOW3TxDEh6Bdf0/wMgwyVrUp5q+cc7Kd8dGF
	 G+75wLCyRUdJfnDZKcu2XJqJFSklVBWNXNEk4JTTjYUwDNrbmfeWU1S07AI+R+M89zw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798109349;
	h=DMARC-Filter:DKIM-Signature:X-QQ-mid:X-QQ-Originating-IP:Received:
	 X-QQ-SSF:X-QQ-GoodBg:X-BIZMAIL-ID:EX-QQ-RecipientCnt:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-QQ-SENDSIZE:Feedback-ID:X-QQ-XMAILINFO:
	 X-QQ-XMRINFO:X-QQ-RECHKSPAM;
	bh=ns5vpVBTz02IywUSjNAzSba9MPYugVkrLiW2ZCRxLI0=;
	b=oT7zRh5xO9+1utO4mFuiLABm78RrPPAyQ1h1h9Z2atuIu/3cocMpeR5xp+x1ksHdJGJl
	 rjMUn+EBj2xzYwY2T6J30STbIl0FOqraK8/m19G84sGxGnCbL6TJ1Qd8KiKnVXOxL37NN
	 3nbKu/Gp06Aaz9j0f8X/+YD6Gf/4hjcEeIqhKrCCpl9lEc1nDJHlXAZN0gHeB4ThRn0UW
	 aETRRV50FSdREzgTEYWjbZ7GEpR2SRg+LTOSJCuqSUYony62ChNb2R6GMNdYLdIO23qIO
	 Eir5iFnMlRZfl/GRTDltHt0mBn4Y5QRS2qmp/g4mjjhcCIURW/CfOAG9nbW+wgkh0fg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=linux.spacemit.com;
	spf=none smtp.mailfrom=linux.spacemit.com;
	dkim=pass header.d=linux.spacemit.com header.i=@linux.spacemit.com header.a=rsa-sha256 header.s=mxsw2412 header.b="bdr/bswZ";
	arc=none smtp.remote-ip=54.206.34.216
Received: from smtpbgau2.qq.com (smtpbgau2.qq.com [54.206.34.216])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3D8AB606A31A
	for <linux-acpi@vger.kernel.org>; Thu, 24 Dec 2026 10:49:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3D8AB606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=linux.spacemit.com
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=linux.spacemit.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux.spacemit.com header.i=@linux.spacemit.com header.a=rsa-sha256 header.s=mxsw2412 header.b=bdr/bswZ
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linux.spacemit.com;
	s=mxsw2412; t=1798109280;
	bh=ns5vpVBTz02IywUSjNAzSba9MPYugVkrLiW2ZCRxLI0=;
	h=From:To:Subject:Date:Message-ID:MIME-Version;
	b=bdr/bswZAb2BI1of229EUHSoijT45crBYRWJHlpAh02wrJ8J52wMlTKk8K7koOx46
	 CH2MMhCuF/QbupjFC5ZiK2ZxCVAfz3cocoYywrlFYZqglMrNzyiuGCTkT/VMsqzIeC
	 DOMC1zQThX1EskTh9rQXwmkNobnq8IUOBFKzQQ0Q=
X-QQ-mid: zesmtpsz8t1798109272ta4a5fbb9
X-QQ-Originating-IP: FEaySuHO6uS01h/TDGWs/dtgRrZ3HVP5WgZPK7xRYFI=
Received: from snode2 ( [120.237.158.181])
	by bizesmtp.qq.com (ESMTP) with 
	id ; Thu, 24 Dec 2026 18:47:49 +0800 (CST)
X-QQ-SSF: 0000000000000000000000000000000
X-QQ-GoodBg: 0
X-BIZMAIL-ID: 14907187023779536828
EX-QQ-RecipientCnt: 15
From: Liwen Wu <liwen.wu@linux.spacemit.com>
To: sunilvl@oss.qualcomm.com,
	rafael@kernel.org
Cc: sunilvl@ventanamicro.com,
	lenb@kernel.org,
	pjw@kernel.org,
	palmer@dabbelt.com,
	aou@eecs.berkeley.edu,
	alex@ghiti.fr,
	wang.yechao255@zte.com.cn,
	zhanjie9@hisilicon.com,
	linux-acpi@vger.kernel.org,
	linux-riscv@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org,
	Liwen Wu <liwen.wu@linux.spacemit.com>
Subject: [PATCH] ACPI: RISC-V: Remove obsolete IRQ check in cpc_read_ffh()
Date: Thu, 24 Dec 2026 18:47:48 +0800
Message-ID: <015480A9144297EB+20261224104748.2349861-1-liwen.wu@linux.spacemit.com>
X-Mailer: git-send-email 2.55.0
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
X-QQ-SENDSIZE: 520
Feedback-ID: zesmtpsz:linux.spacemit.com:qybglogicsvrgz:qybglogicsvrgz3a-0
X-QQ-XMAILINFO: Mq4JDf7uqLpkHB36GJw3ajIztRg8GrcI+GXv7+bSOHgtATm2ZcKN8OrT
	oVkO6Zh+a4kezF0WWL2y0Uh3DcUepIoKIbY5KWbh0ZupbOzqcD6qs1qZ8b+/nlnBjEwsuYw
	fd40Yp2dKGGkN0nlQUdeOGfcJyBLGN2snaL3tw/4oHribTsFUe9ckoKz+tEKNdHb90Bf2m1
	aAaCXsb1Sgr2OMStXeBXB0vl42XeUAIrz6EqBKluWh4IG90oIE4H68/7AxOgqeBgO1nbblD
	g8Kf+JuHHbKdktVkMq+HUQTmfrKDhoPJ7v8bZHLhUzksYMd4YS25DjOczv7DWkYrNnkSpxc
	qQizitGGLOlZq2Yti7B5zlUQdfn8Mg2AVSTcdA8uGCkRIGXLhb7+Bc7gxJTZDpygOyozTGC
	4lRuEnqXGoDX8snDARP+kEVJrhSMVEkQoamJv3tepbptAh3WQJK2Et87IZSSWSBZxp7uvI6
	bgnm+tmiSriyc84myQlHmg/dsOuZQK3sCiZkBZCBjOX2Tu1wyjK9Ikv2qBjw/Ye7RSyWFeE
	uOp/JQNm+YTDwDz7BX4Ze5MjfOt7TqQMUDSXBj9jswQWCwsljDTbJIC65ddHU7zfGg0wK8G
	MExi9/VdF4vP6FmAcffaTLz5A4moaqdqhgOuWioQK7uYs/Vih/dgbPngESdppWVstaPBoxm
	pGMSOlVtJtX+u7V9ONZuheMVxU3SvpaduISA2i82fGQLpNh/2dXuWlaAIaJI9YY7+E+HAqh
	OafQsEhPg/tmqehlKRH+uNNEfyYNEr+EzlIf4giBx1Vm02rdeHyWU+gIKdVZmbjEhHYZ//P
	9DTF/xnJwyciVKA+BXvpgKovy6kRPZ5HgsHC5mZ9ZNz2l5U0N+TCmlB5aJsBAYSfuOY7tsf
	3u5ZbDpnwTrjmPayEHMpnFRPKw0PThcGgev2LggE+a1whApFs800+9VIWyBxP90AMnXL+xg
	ZxhfgDAldbiVA1Q7k/UKQ+mjRqi8SBJEi4ujiw3nnJmsOUt3TQ7CsynLwGVyOaRWJ+j4CYc
	/PGwNuu3zFtrkjaJGfacSyF1MrF3Lgxr0AxuvqTOtG6sLti6RY
X-QQ-XMRINFO: M/715EihBoGS47X28/vv4NpnfpeBLnr4Qg==
X-QQ-RECHKSPAM: 0

Commit fcd035659dae ("ACPI: RISC-V: Fix false warning in
cppc_read_ffh() for same-CPU reads") added support for local FFH
reads with IRQs disabled. However, the original IRQ check remains
in place, causing cpc_read_ffh() to return -EPERM before reaching
the new local read paths.

This prevents CPPC FIE from reading FFH feedback counters from the
scheduler tick. On a SpacemiT V100 server, the resulting warning
flood during poweroff prevents the system from shutting down.

Remove the obsolete check as both the SBI and CSR read paths
already reject cross-CPU accesses with IRQs disabled.

Fixes: fcd035659dae ("ACPI: RISC-V: Fix false warning in cppc_read_ffh() for same-CPU reads")
Cc: stable@vger.kernel.org
Signed-off-by: Liwen Wu <liwen.wu@linux.spacemit.com>
---
Tested on a SpacemiT V100 RISC-V server with 80 CPUs. With this
patch applied, CPPC FIE works correctly and the system powers off
normally.

 drivers/acpi/riscv/cppc.c | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/drivers/acpi/riscv/cppc.c b/drivers/acpi/riscv/cppc.c
index 6eff147..774816a 100644
--- a/drivers/acpi/riscv/cppc.c
+++ b/drivers/acpi/riscv/cppc.c
@@ -99,9 +99,6 @@ int cpc_read_ffh(int cpu, struct cpc_reg *reg, u64 *val)
 	struct sbi_cppc_data data;
 	int ret;
 
-	if (WARN_ON_ONCE(irqs_disabled()))
-		return -EPERM;
-
 	if (FFH_CPPC_TYPE(reg->address) == FFH_CPPC_SBI) {
 		if (!cppc_ext_present)
 			return -EINVAL;
