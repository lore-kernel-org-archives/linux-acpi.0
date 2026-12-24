Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=160.30.148.34
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798118891;
	b=dJyFb/Ds23cWo8JYSrQsW1gyoo6Wr+w240C/ebUhKZUONNubqCwEe0cC0bDjghBCaIp9
	 vr3GiaZwwPSnAC6td6XAnToOsZDL+4jfqIpjULqUY0VLSfQDeTbbHMu9wxy1A0EpWd3ZW
	 tNaOhjOWYVXNt2NBOfWVI9iOoJ8kGhook71EWq0FwaGhQesH6Lq4xQjbZK1JdhZbQjG05
	 nO3DX4GeMctK/ytUvKxUbbNuCqDp049tuvDRYJHnLilBUjqylU42KCi1bztIgujvU9OBx
	 MTYOQQnG/Bi8YS0bSN8hHuaZuwbdg2EFKH1gLkKDg9ct9aHY81YK4KHQbJXOxDs+WGQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798118891;
	h=DMARC-Filter:Received:Received:DKIM-Signature:Received:Received:
	 X-Zmail-TransId:X-Zmail-LocalSMTP:X-ZMAIL-USEORIGINALEMLTOOUTBOUND:
	 X-Zmail-RealSender:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-MAIL:X-TLS:X-ENVELOPE-SENDER:X-SOURCE-IP:
	 X-CLEAN:X-Fangmail-Anti-Spam-Filtered:X-Fangmail-MID-QID;
	bh=0VGZxgiZsgm+ZPLHcRCumbcW2Rc8hBuZn+zr9hZ5pcU=;
	b=ju3CuXSt/L2PVbSYA6hkqu1+FiTMLAJ9To6djyIuwrIdS7ad97gAqPmXjZENgBpKluDu
	 772F5zfJnM9dGf2kuhK03K8W7eF5ZRuMqbD+pjbZTiPD/Xk/plXLr9U/JlMbgLf3IHwoP
	 BmPH+Dht2afXNQl4fRNADeyyOuE1RPR8GnP7UDhpXkhXzwKyTws4cOaGAWz5kXyz0RYie
	 6ySKLY0exgJgnnfLbTdkR20osdfofYAUYz2pQ9QNCTDTzT+eIjLb+Noye37gZodauQy0o
	 IyR4/lacF5WsoEbyeqcmcHH2w/bPNuepf27+6wD1ASa7s122PjVHkW6QiW8MQsI4Wbw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=zte.com.cn;
	spf=pass smtp.mailfrom=zte.com.cn;
	dkim=pass header.d=zte.com.cn header.i=@zte.com.cn header.a=rsa-sha256 header.s=z202610 header.b=YfOmPeoe;
	arc=none smtp.remote-ip=160.30.148.34
Received: from mxhk.zte.com.cn (mxhk.zte.com.cn [160.30.148.34])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 536FC606A31A;
	Thu, 24 Dec 2026 13:28:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 536FC606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=zte.com.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=zte.com.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=zte.com.cn header.i=@zte.com.cn header.a=rsa-sha256 header.s=z202610 header.b=YfOmPeoe
Received: from mxct.zte.com.cn (unknown [192.168.251.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mxhk.zte.com.cn (FangMail) with ESMTPS id 4jw8nN1vFNz57DCf;
	Thu, 24 Dec 2026 21:28:08 +0800 (CST)
Received: from mse-fl2.zte.com.cn (unknown [10.5.228.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mxct.zte.com.cn (FangMail) with ESMTPS id 4jw8n36h5Vz4x6DP;
	Thu, 24 Dec 2026 21:27:51 +0800 (CST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=zte.com.cn;
	s=z202610; t=1798118871;
	bh=86AKkcGAqNaQ4cNeifWiHawyTrP4H2J4lqwI/++SPiA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=YfOmPeoeAjG9aOmedLi2dZGzpyn4ITYzy3l+2zHatL/213Uvs+htCcnCuFIHut9Yv
	 Z3uFSOFpG9wOsS7yzPNfTKA+8epXs4EytKcqI1wKq2AyNwUSK73hbzMLaUIW4quTnY
	 CW67PMw1++mJ/ZZZ9bneL1gzchi8ghFxgsNXUpVsr/sIvv86/D2cU6w6fOrzFt5Qeq
	 tXsnzTBcGdQp5IzyKvEjypjkmREblpcxQax8rePD3scvLjcljzwCCdEGl/VPaSEx5D
	 q1UkPxuNPOjmBebg13myQQApnbvWHofa2lx6equPpoU66n7bC+QEuGUL2P6dsrrbEz
	 2C5GjymGfN/3A==
Received: from szxl2zmapp06.zte.com.cn ([10.1.32.108])
	by mse-fl2.zte.com.cn with SMTP id 6BODRoxg093924;
	Thu, 24 Dec 2026 21:27:50 +0800 (+08)
	(envelope-from wang.yechao255@zte.com.cn)
Received: from localhost.localdomain (unknown [10.234.74.162])
	by smtp (Zmail) with SMTP;
	Thu, 24 Dec 2026 21:27:53 +0800
X-Zmail-TransId: 3e816b2d1dd803b-dbb31
X-Zmail-LocalSMTP: 1
X-ZMAIL-USEORIGINALEMLTOOUTBOUND: 1
X-Zmail-RealSender: wang.yechao255@zte.com.cn
From: Wang Yechao <wang.yechao255@zte.com.cn>
To: liwen.wu@linux.spacemit.com
Cc: alex@ghiti.fr, aou@eecs.berkeley.edu, lenb@kernel.org,
        linux-acpi@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-riscv@lists.infradead.org, palmer@dabbelt.com, pjw@kernel.org,
        rafael@kernel.org, stable@vger.kernel.org, sunilvl@oss.qualcomm.com,
        sunilvl@ventanamicro.com, wang.yechao255@zte.com.cn,
        zhanjie9@hisilicon.com
Subject: Re: [PATCH] ACPI: RISC-V: Remove obsolete IRQ check in cpc_read_ffh()
Date: Thu, 24 Dec 2026 21:20:35 +0800
Message-ID: <20261224132041.4133798-1-wang.yechao255@zte.com.cn>
X-Mailer: git-send-email 2.41.0
In-Reply-To: <015480A9144297EB+20261224104748.2349861-1-liwen.wu@linux.spacemit.com>
References: <015480A9144297EB+20261224104748.2349861-1-liwen.wu@linux.spacemit.com>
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
X-MAIL:mse-fl2.zte.com.cn 6BODRoxg093924
X-TLS: YES
X-ENVELOPE-SENDER: wang.yechao255@zte.com.cn
X-SOURCE-IP: 192.168.251.13 unknown Thu, 24 Dec 2026 21:28:08 +0800
X-CLEAN: YES
X-Fangmail-Anti-Spam-Filtered: true
X-Fangmail-MID-QID: 6B2D1DE8.000/4jw8nN1vFNz57DCf


> Commit fcd035659dae ("ACPI: RISC-V: Fix false warning in
> cppc_read_ffh() for same-CPU reads") added support for local FFH
> reads with IRQs disabled. However, the original IRQ check remains
> in place, causing cpc_read_ffh() to return -EPERM before reaching
> the new local read paths.
> 
> This prevents CPPC FIE from reading FFH feedback counters from the
> scheduler tick. On a SpacemiT V100 server, the resulting warning
> flood during poweroff prevents the system from shutting down.
> 
> Remove the obsolete check as both the SBI and CSR read paths
> already reject cross-CPU accesses with IRQs disabled.
> 
> Fixes: fcd035659dae ("ACPI: RISC-V: Fix false warning in cppc_read_ffh() for same-CPU reads")
> Cc: stable@vger.kernel.org
> Signed-off-by: Liwen Wu <liwen.wu@linux.spacemit.com>
> ---
> Tested on a SpacemiT V100 RISC-V server with 80 CPUs. With this
> patch applied, CPPC FIE works correctly and the system powers off
> normally.
> 
>  drivers/acpi/riscv/cppc.c | 3 ---
>  1 file changed, 3 deletions(-)
> 
> diff --git a/drivers/acpi/riscv/cppc.c b/drivers/acpi/riscv/cppc.c
> index 6eff147..774816a 100644
> --- a/drivers/acpi/riscv/cppc.c
> +++ b/drivers/acpi/riscv/cppc.c
> @@ -99,9 +99,6 @@ int cpc_read_ffh(int cpu, struct cpc_reg *reg, u64 *val)
>      struct sbi_cppc_data data;
>      int ret;
>  
> -    if (WARN_ON_ONCE(irqs_disabled()))
> -        return -EPERM;
> -
>      if (FFH_CPPC_TYPE(reg->address) == FFH_CPPC_SBI) {
>          if (!cppc_ext_present)
>              return -EINVAL;

The original patch[1] I submitted removed the IRQ check, but it was modified
during apply, so this needs to be fixed.

[1] https://lore.kernel.org/all/20260609192856874Y8AaPpKL5TnmbgiWI8DI3@zte.com.cn/

Otherwise:
Reviewed-by: Wang Yechao <wang.yechao255@zte.com.cn>
