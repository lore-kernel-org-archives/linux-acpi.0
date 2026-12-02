Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=160.30.148.34
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796178134;
	b=e7mJC+mCgLNge48XNsIHeMFL3BzLfQlbqJPwI3+tiQbp6IuNainRnQgTv+qVNDMJj3P7
	 MwWggaC6+dJUuQnGMNOTbJTgQhun7RV/LeY04YppJ2ftmsOM/eOS7+T5hJMPigdDIzH+m
	 WSFrzUn6ftTRAMACB+ld9BcKumdt3A1BDvMmpRi/ooXzM6rahzc3kyqTjGvtA8OI3BBHc
	 4LR5a68DstobOSe/Bqz0FP+QXlOS0cEpHMg84G1EXhVfySkp0ELFOp7WdVFvkYrcFmrmV
	 fgTBRQtLqBLkPew9zhr2N+WGFk1scKumhsGLGLoh9NHMpqA5OnYSwgOSijcXFOw655Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796178134;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 X-Zmail-TransId:X-Zmail-LocalSMTP:X-ZMAIL-USEORIGINALEMLTOOUTBOUND:
	 X-Zmail-RealSender:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-MAIL:X-TLS:X-ENVELOPE-SENDER:X-SOURCE-IP:
	 X-CLEAN:X-Fangmail-Anti-Spam-Filtered:X-Fangmail-MID-QID;
	bh=VyAxsQgCgqKVvc0rDQLF3b+ueym3WldtcAOKdwtX9F4=;
	b=FE3N84YZhb1OZ9zkavvbq+Erbn1vQH9AU3J9PmbhkuIoZspWdXRbNmgfk4xG2+dx3Oos
	 aQ7HhbTAjWE2oPIyQzbM7s8ij3OCyt94FtYDipDN1zSn9He8T1DfSpf7vACI69sv/rKzN
	 iaz7lphzNY2de3GAP3PO0LZf5SmA9/AhN/8Gie14VAlPqf1/0uZ20EOSRr5qLO/AeiSQo
	 +XubwhPk0I1wnT/pUFkGBXv0WmHnC9WOm1fva8FKgSuAS803eLpcpua8eu5y0NIvn0v4b
	 FC2ffOqxI7PhIhukfyFNuNgbEpwPYH8vHGRZdmBm018VZPPYJbjxnHPXUoqoxudVohQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=zte.com.cn;
	spf=pass smtp.mailfrom=zte.com.cn;
	dkim=pass header.d=zte.com.cn header.i=@zte.com.cn header.a=rsa-sha256 header.s=z202610 header.b=hUT4Ghij;
	arc=none smtp.remote-ip=160.30.148.34
Received: from mxhk.zte.com.cn (mxhk.zte.com.cn [160.30.148.34])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BB421606A31A;
	Wed,  2 Dec 2026 02:22:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BB421606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=zte.com.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=zte.com.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=zte.com.cn header.i=@zte.com.cn header.a=rsa-sha256 header.s=z202610 header.b=hUT4Ghij
Received: from mse-fl2.zte.com.cn (unknown [10.5.228.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mxhk.zte.com.cn (FangMail) with ESMTPS id 4jfM3013PCz4yjjB;
	Wed, 02 Dec 2026 10:22:04 +0800 (CST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=zte.com.cn;
	s=z202610; t=1796178124;
	bh=AWyHGe5tF1WTIJdzXCPfsKH6Ucbip1//D/fLCP27zCk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=hUT4Ghijw+xFu0++EG7/ztupbKbA9E1VtfDehhj9jmJeF4YuPgd/zTq557EC1Ziqw
	 DKHuHZNydvBcbm5/77fe7AisNNdIK/Pv2O2vvxHQuj5rA23KqVjVEkOu4QsQJlKqr5
	 S2zl4p8ZJaCejmTx91LbfVhM7SYIvnv0y9oHVk+9Mv1k8uaOGdT5wFtmOcBXj7RG50
	 a/PlUrpoeDCbOqHWKP0Jya+nBGQPDm9AgKh7VKlmOa2CJMkBVoBP7kTz701GTnbcXO
	 u+yGMAH2m0N08sBjR7P29DRvRila0p87CpRqAr9BwQ0QlWjNhoqgOd1rctjsr3YxXN
	 L4a7WHCqdcwCA==
Received: from szxlzmapp04.zte.com.cn ([10.5.231.166])
	by mse-fl2.zte.com.cn with SMTP id 6B22Lt3X034336;
	Wed, 2 Dec 2026 10:21:55 +0800 (+08)
	(envelope-from wang.yechao255@zte.com.cn)
Received: from localhost.localdomain (unknown [10.234.74.162])
	by smtp (Zmail) with SMTP;
	Wed, 2 Dec 2026 10:21:56 +0800
X-Zmail-TransId: 3e816b0f80c3033-e9ca2
X-Zmail-LocalSMTP: 1
X-ZMAIL-USEORIGINALEMLTOOUTBOUND: 1
X-Zmail-RealSender: wang.yechao255@zte.com.cn
From: Wang Yechao <wang.yechao255@zte.com.cn>
To: pjw@kernel.org, nathan@kernel.org
Cc: alex@ghiti.fr, aou@eecs.berkeley.edu, lenb@kernel.org,
        linux-acpi@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-riscv@lists.infradead.org, palmer@dabbelt.com,
        pierre.gondois@arm.com, rafael@kernel.org, viresh.kumar@linaro.org,
        wang.yechao255@zte.com.cn, zhanjie9@hisilicon.com,
        zhenglifeng1@huawei.com
Subject: Re: [PATCH] ACPI: RISC-V: Fix false warning in cppc_read_ffh() for same-CPU reads
Date: Wed,  2 Dec 2026 10:16:45 +0800
Message-ID: <20261202021653.1296890-1-wang.yechao255@zte.com.cn>
X-Mailer: git-send-email 2.41.0
In-Reply-To: <20261201205809.GA1860806@ax162>
References: <20261201205809.GA1860806@ax162>
X-Mailing-List: linux-acpi@vger.kernel.org
List-Id: <linux-acpi.vger.kernel.org>
List-Post: <mailto:linux-acpi@vger.kernel.org>
List-Help: <mailto:linux-acpi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-acpi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-acpi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-acpi+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: 8bit
X-MAIL:mse-fl2.zte.com.cn 6B22Lt3X034336
X-TLS: YES
X-ENVELOPE-SENDER: wang.yechao255@zte.com.cn
X-SOURCE-IP: 10.5.228.133 unknown Wed, 02 Dec 2026 10:22:04 +0800
X-CLEAN: YES
X-Fangmail-Anti-Spam-Filtered: true
X-Fangmail-MID-QID: 6B0F80CC.001/4jfM3013PCz4yjjB

Hi, Paul

This patch may need to be updated as follows (Put the ret check inside the else branch):

diff --git a/drivers/acpi/riscv/cppc.c b/drivers/acpi/riscv/cppc.c
index 74a5e484f809..f33724c1bb76 100644
--- a/drivers/acpi/riscv/cppc.c
+++ b/drivers/acpi/riscv/cppc.c
@@ -108,9 +108,17 @@ int cpc_read_ffh(int cpu, struct cpc_reg *reg, u64 *val)
 
                data.reg = FFH_CPPC_SBI_REG(reg->address);
 
-               ret = smp_call_function_single(cpu, sbi_cppc_read, &data, 1);
-               if (ret)
-                       return ret;
+               if (irqs_disabled()) {
+                       if (WARN_ON_ONCE(cpu != smp_processor_id()))
+                               return -EPERM;
+
+                       sbi_cppc_read(&data);
+               } else {
+                       ret = smp_call_function_single(cpu, sbi_cppc_read, &data, 1);
+                       if (ret)
+                               return ret;
+               }
+
                if (data.ret.error)
                        return sbi_err_map_linux_errno(data.ret.error);
 
@@ -120,9 +128,17 @@ int cpc_read_ffh(int cpu, struct cpc_reg *reg, u64 *val)
        } else if (FFH_CPPC_TYPE(reg->address) == FFH_CPPC_CSR) {
                data.reg = FFH_CPPC_CSR_NUM(reg->address);
 
-               ret = smp_call_function_single(cpu, cppc_ffh_csr_read, &data, 1);
-               if (ret)
-                       return ret;
+               if (irqs_disabled()) {
+                       if (WARN_ON_ONCE(cpu != smp_processor_id()))
+                               return -EPERM;
+
+                       cppc_ffh_csr_read(&data);
+               } else {
+                       ret = smp_call_function_single(cpu, cppc_ffh_csr_read, &data, 1);
+                       if (ret)
+                               return ret;
+               }
+
                if (data.ret.error)
                        return data.ret.error;
