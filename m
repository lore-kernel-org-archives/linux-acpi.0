Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797195186;
	b=iMJ+kY0yVieJehlrwjIVOCRzH6uTlG7lgBeYa2a26xaB2Dk6SHQCwTU6WUbBHC3fXNX5
	 iWG9oLV00SUZDxjlC91bBl8oGVmAaSxzWPxtOHDNKST8kSy9AUB9dm3v+jYFh6A1KpToD
	 TuBCvhTTi1Uud9uzg9laGgGic0sVrKfCag6+/Av8XF1HJFtfEkmbDAx7VwGGAc5QmMDBV
	 9fTL0seK3gxZU3BRU3xQHB5SklB/RKKuh3/I9TVHP1bIVQ91MStBg3Rsmu9T9Exk+AkNB
	 29kFJqQG4qTHax/H154ZGB8RdHvPa0TZcopB0mZ1aUTZGwryOvwaCnhmg5nRpx6VvQA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797195186;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=o7gfv/cuefMeOhVLlor5Bt35MX8OViJPt4ZGrSYNgxw=;
	b=E0t9JsGf46EGOrQOtfdmtliJaHujPwRSGNQ4+ieMNNu11RRPEChyFhw9MU4oXJY7XrLm
	 JC14h/34Tnvj0R528Ce+6yoraPKWwjmC5KgyKkqX644Qu11aDVauj7yGsHdLW7hLKP+66
	 caLwVm6sD3jG24/cSdExgICBH6H/llA3XXoshD3d0pChMO0BqhdH2yFRxkbhRsTn5xqwB
	 fG7eAowzPP2HJ65m3aUrSNRPlHUNXGNL91YwFaxKCy0tUx4NSbixcnsaH5N1YZAe3nrhS
	 u8TfwIfbxHN1Yc+wY5zshiUu8c+Q8Y3fmw4/7gO2o1ezMn2HEFPU3I4p/1gc9YszPNQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bJl4ELiH;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 70D58606A31D;
	Sun, 13 Dec 2026 20:53:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bJl4ELiH
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EAF071F00936;
	Sun, 13 Dec 2026 20:53:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797195186;
	bh=o7gfv/cuefMeOhVLlor5Bt35MX8OViJPt4ZGrSYNgxw=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=bJl4ELiHforvP0/JJsnFWwx5HnRxe33GC9sRQZH+MQxQTGwbOmcsPddo/4HF0q+wM
	 KE+W3lJqTm6/PzaBhHkfwE5Sm8mIXTfAXnAFcknw7nt12HOKYXPB6jGzhFtS15a6Yy
	 qULeBLKht2NUdoFtCxnYbZOOHMfRFzUOL/g0sAb/TI19O+M23Wk+Q9Vjtzshgu9V1X
	 Crc2o2MIEFSUyJw8tr5QPu2mCUb0ZL3rSH3b9OMu+cSVEiv3BO4LLUE5+716iGFzpv
	 ujz2sMseoVaxy74pqiOVkVChopNchgMaX4WzaZ6e84Ib3ygmTzRe4mNkH4lZJ+i/mP
	 6mEj/KxcgNDmw==
Date: Sun, 13 Dec 2026 13:53:00 -0700
From: Nathan Chancellor <nathan@kernel.org>
To: Paul Walmsley <pjw@kernel.org>
Cc: wang.yechao255@zte.com.cn, linux-acpi@vger.kernel.org,
	linux-riscv@lists.infradead.org, linux-kernel@vger.kernel.org,
	zhanjie9@hisilicon.com, aou@eecs.berkeley.edu, alex@ghiti.fr,
	rafael@kernel.org, viresh.kumar@linaro.org, zhenglifeng1@huawei.com,
	pierre.gondois@arm.com, palmer@dabbelt.com, lenb@kernel.org
Subject: Re: [PATCH] ACPI: RISC-V: Fix false warning in cppc_read_ffh() for
 same-CPU reads
Message-ID: <20261213205300.GA3779338@ax162>
References: <20260609192856874Y8AaPpKL5TnmbgiWI8DI3@zte.com.cn>
 <b73841de-e818-a783-ac03-ed80feaf0903@kernel.org>
 <20261201205809.GA1860806@ax162>
X-Mailing-List: linux-acpi@vger.kernel.org
List-Id: <linux-acpi.vger.kernel.org>
List-Post: <mailto:linux-acpi@vger.kernel.org>
List-Help: <mailto:linux-acpi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-acpi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-acpi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-acpi+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261201205809.GA1860806@ax162>

Hi Paul,

On Tue, Dec 01, 2026 at 01:58:09PM -0700, Nathan Chancellor wrote:
> On Mon, Nov 30, 2026 at 06:18:16PM -0700, Paul Walmsley wrote:
> > On Tue, 9 Jun 2026, wang.yechao255@zte.com.cn wrote:
> > 
> > > Commit 997c021abc6e ("cpufreq: CPPC: Update FIE arch_freq_scale in
> > > ticks for non-PCC regs") changed the CPPC Frequency Invariance Engine
> > > to read AMU counters directly from the scheduler tick for non-PCC
> > > register spaces (like FFH), instead of deferring to a kthread. This
> > > means cppc_read_ffh() is now called with IRQs disabled from the tick
> > > handler, triggering the warning.
> > > 
> > > This is the same fix as commit df6e4ab654dc ("arm64: topology: Fix
> > > false warning in counters_read_on_cpu() for same-CPU reads").
> > > 
> > > Fixes: 997c021abc6e ("cpufreq: CPPC: Update FIE arch_freq_scale in ticks for non-PCC regs")
> > > Signed-off-by: Wang Yechao <wang.yechao255@zte.com.cn>
> > 
> > Thanks, queued for v7.4-rc.
> 
> This patch breaks the -Werror clang build in -next with:
> 
>   drivers/acpi/riscv/cppc.c:112:8: error: variable 'ret' is used uninitialized whenever 'if' condition is false [-Werror,-Wsometimes-uninitialized]
>     112 |                         if (WARN_ON_ONCE(cpu != smp_processor_id()))
>         |                             ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
>   include/asm-generic/bug.h:119:33: note: expanded from macro 'WARN_ON_ONCE'
>     119 | #define WARN_ON_ONCE(condition) ({                                      \
>         |                                 ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
>     120 |         int __ret_warn_on = !!(condition);                              \
>         |         ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
>     121 |         if (unlikely(__ret_warn_on))                                    \
>         |         ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
>     122 |                 __WARN_FLAGS(#condition,                                \
>         |                 ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
>     123 |                              BUGFLAG_ONCE |                             \
>         |                              ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
>     124 |                              BUGFLAG_TAINT(TAINT_WARN));                \
>         |                              ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
>     125 |         unlikely(__ret_warn_on);                                        \
>         |         ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
>     126 | })
>         | ~~
>   drivers/acpi/riscv/cppc.c:120:7: note: uninitialized use occurs here
>     120 |                 if (ret)
>         |                     ^~~
>   drivers/acpi/riscv/cppc.c:112:4: note: remove the 'if' if its condition is always true
>     112 |                         if (WARN_ON_ONCE(cpu != smp_processor_id()))
>         |                         ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
>     113 |                                 return -EPERM;
>   drivers/acpi/riscv/cppc.c:100:9: note: initialize the variable 'ret' to silence this warning
>     100 |         int ret;
>         |                ^
>         |                 = 0
>   1 error generated.
> 
> Seems legitimate?

Ping? I am still seeing this build breakage in -next. Would you prefer a
separate patch or can you just fold in the following diff, which is Wang
Yechao's diff applied against current riscv-fixes? I figured since it is
marked for stable, it would better for this to be addressed within the
patch than having two separate patches that need to backported together.

diff --git a/drivers/acpi/riscv/cppc.c b/drivers/acpi/riscv/cppc.c
index 358efde5b293..f33724c1bb76 100644
--- a/drivers/acpi/riscv/cppc.c
+++ b/drivers/acpi/riscv/cppc.c
@@ -115,10 +115,10 @@ int cpc_read_ffh(int cpu, struct cpc_reg *reg, u64 *val)
 			sbi_cppc_read(&data);
 		} else {
 			ret = smp_call_function_single(cpu, sbi_cppc_read, &data, 1);
+			if (ret)
+				return ret;
 		}
 
-		if (ret)
-			return ret;
 		if (data.ret.error)
 			return sbi_err_map_linux_errno(data.ret.error);
 
@@ -135,10 +135,10 @@ int cpc_read_ffh(int cpu, struct cpc_reg *reg, u64 *val)
 			cppc_ffh_csr_read(&data);
 		} else {
 			ret = smp_call_function_single(cpu, cppc_ffh_csr_read, &data, 1);
+			if (ret)
+				return ret;
 		}
 
-		if (ret)
-			return ret;
 		if (data.ret.error)
 			return data.ret.error;
 
-- 
Cheers,
Nathan
