Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797307191;
	b=OJo3EhZA8830vhzx6oRM8mlCK6wLC3avIMdmfaA8nIU2Xq9/VPbBUOF5ERTZ5nK5qJWA
	 ybkNkID6Yhs3awtYhFqjlF/nXr/KvloOIBxheCBU6xMxkBi78FNr4NYIsknO57l9M9eiK
	 r2qyBFWUd27ule1eSmLlNPGNfi99J4X7z1hguqAStWjP5BsKs/SMAui1ZIytAjPRISalQ
	 2TBoH4ONswJ15/RjSo4y3WAhuhBg6OT0eqJ/f/bFrmpmttB+OQw8n3gl+t7rtccS5een8
	 YEMFuCBiQ4W1UtXEnSIcFK96CeHvhhqs/Rr6nRuAk5EbIAkM6xD9oSyGyxg7g7YQEWw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797307191;
	h=Received:DKIM-Signature:Date:From:To:cc:Subject:In-Reply-To:
	 Message-ID:References:MIME-Version:Content-Type;
	bh=PNuP22Kd2JcKUxvyZ64sm/lC0PVdUNnZ0LjbZGUpO7M=;
	b=uYG8pc7iyEjIZGOEs8sdoRuKR2ix9NQx1qpmNoXKrI30SITwpx4JvxzNTiu4nYAM9f2S
	 EBdNqYnSqloWjGllTcpm28KeoXyvXicPmY43KDCb+rHsVksGK1W7C0eEwjIe096Cq2cjt
	 QngkCFoLMfjEPHFwjCu1jQ9VZu0CO05yXblQS7bA2WbR4ELk+XKsgGxf2DNVX6nKGbV/G
	 IK0f30al/JS3AgaeGQ8EMJLyvDwNdi6gndGVS0TKJz8Bo4LOR5HkuND87GTOZMl23EqTn
	 RTNnvmdWldQHb5tq7oAKkQXOMasGfuqyJaOyJkkNG07jc86x1A3y7iYfd3lUe6Ghcng==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="dp/wBE97";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8F898606A31D;
	Tue, 15 Dec 2026 03:59:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dp/wBE97
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 43D1B1F00936;
	Tue, 15 Dec 2026 03:59:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797307191;
	bh=PNuP22Kd2JcKUxvyZ64sm/lC0PVdUNnZ0LjbZGUpO7M=;
	h=Date:From:To:cc:Subject:In-Reply-To:References;
	b=dp/wBE97t7ze8C92wKdnSdtHMCyrsI/LLT40jGncY65XHfoUI2aNsBUac1hlnIL2u
	 xTwCij41KrdOQQih9jsz61RNtHZW7zylngFVtD/XhWtLpyLBlp2rEPqwqaCQ7LED9o
	 Y9nwTI4pqEOmiNB0ueA6hu3KZ7q/NzYWYehsKZfPq1Z44GiEqT6l95Q5qN2z0MORvb
	 foJfKmXz/qGvEZH22QMDKUYrSzdCbROORplwuthehuUyN8JMCkbNUeseaKjZdwRrJ/
	 P7gPwvZ9aDurPCw9bwWNYXJIt3W+/IASIG0ySAHkmmVSw+EkVU1kox/0Idgg3PuPgo
	 Ij8a5ZJwXvT0A==
Date: Mon, 14 Dec 2026 20:59:46 -0700 (MST)
From: Paul Walmsley <pjw@kernel.org>
To: Nathan Chancellor <nathan@kernel.org>
cc: Paul Walmsley <pjw@kernel.org>, wang.yechao255@zte.com.cn, 
    linux-acpi@vger.kernel.org, linux-riscv@lists.infradead.org, 
    linux-kernel@vger.kernel.org, zhanjie9@hisilicon.com, 
    aou@eecs.berkeley.edu, alex@ghiti.fr, rafael@kernel.org, 
    viresh.kumar@linaro.org, zhenglifeng1@huawei.com, pierre.gondois@arm.com, 
    palmer@dabbelt.com, lenb@kernel.org
Subject: Re: [PATCH] ACPI: RISC-V: Fix false warning in cppc_read_ffh() for
 same-CPU reads
In-Reply-To: <20261213205300.GA3779338@ax162>
Message-ID: <094f41ab-3a8d-2be4-404a-7a0f956ee2e3@kernel.org>
References: <20260609192856874Y8AaPpKL5TnmbgiWI8DI3@zte.com.cn> <b73841de-e818-a783-ac03-ed80feaf0903@kernel.org> <20261201205809.GA1860806@ax162> <20261213205300.GA3779338@ax162>
X-Mailing-List: linux-acpi@vger.kernel.org
List-Id: <linux-acpi.vger.kernel.org>
List-Post: <mailto:linux-acpi@vger.kernel.org>
List-Help: <mailto:linux-acpi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-acpi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-acpi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-acpi+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII

Hi Nathan,

sorry about the delay,

On Sun, 13 Dec 2026, Nathan Chancellor wrote:

> On Tue, Dec 01, 2026 at 01:58:09PM -0700, Nathan Chancellor wrote:
> > On Mon, Nov 30, 2026 at 06:18:16PM -0700, Paul Walmsley wrote:
> > > On Tue, 9 Jun 2026, wang.yechao255@zte.com.cn wrote:
> > > 
> > > > Commit 997c021abc6e ("cpufreq: CPPC: Update FIE arch_freq_scale in
> > > > ticks for non-PCC regs") changed the CPPC Frequency Invariance Engine
> > > > to read AMU counters directly from the scheduler tick for non-PCC
> > > > register spaces (like FFH), instead of deferring to a kthread. This
> > > > means cppc_read_ffh() is now called with IRQs disabled from the tick
> > > > handler, triggering the warning.
> > > > 
> > > > This is the same fix as commit df6e4ab654dc ("arm64: topology: Fix
> > > > false warning in counters_read_on_cpu() for same-CPU reads").
> > > > 
> > > > Fixes: 997c021abc6e ("cpufreq: CPPC: Update FIE arch_freq_scale in ticks for non-PCC regs")
> > > > Signed-off-by: Wang Yechao <wang.yechao255@zte.com.cn>
> > > 
> > > Thanks, queued for v7.4-rc.
> > 
> > This patch breaks the -Werror clang build in -next with:
> > 
> >   drivers/acpi/riscv/cppc.c:112:8: error: variable 'ret' is used uninitialized whenever 'if' condition is false [-Werror,-Wsometimes-uninitialized]
> >     112 |                         if (WARN_ON_ONCE(cpu != smp_processor_id()))
> >         |                             ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
> >   include/asm-generic/bug.h:119:33: note: expanded from macro 'WARN_ON_ONCE'
> >     119 | #define WARN_ON_ONCE(condition) ({                                      \
> >         |                                 ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
> >     120 |         int __ret_warn_on = !!(condition);                              \
> >         |         ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
> >     121 |         if (unlikely(__ret_warn_on))                                    \
> >         |         ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
> >     122 |                 __WARN_FLAGS(#condition,                                \
> >         |                 ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
> >     123 |                              BUGFLAG_ONCE |                             \
> >         |                              ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
> >     124 |                              BUGFLAG_TAINT(TAINT_WARN));                \
> >         |                              ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
> >     125 |         unlikely(__ret_warn_on);                                        \
> >         |         ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
> >     126 | })
> >         | ~~
> >   drivers/acpi/riscv/cppc.c:120:7: note: uninitialized use occurs here
> >     120 |                 if (ret)
> >         |                     ^~~
> >   drivers/acpi/riscv/cppc.c:112:4: note: remove the 'if' if its condition is always true
> >     112 |                         if (WARN_ON_ONCE(cpu != smp_processor_id()))
> >         |                         ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
> >     113 |                                 return -EPERM;
> >   drivers/acpi/riscv/cppc.c:100:9: note: initialize the variable 'ret' to silence this warning
> >     100 |         int ret;
> >         |                ^
> >         |                 = 0
> >   1 error generated.
> > 
> > Seems legitimate?
> 
> Ping? I am still seeing this build breakage in -next. Would you prefer a
> separate patch or can you just fold in the following diff, which is Wang
> Yechao's diff applied against current riscv-fixes? I figured since it is
> marked for stable, it would better for this to be addressed within the
> patch than having two separate patches that need to backported together.
> 
> diff --git a/drivers/acpi/riscv/cppc.c b/drivers/acpi/riscv/cppc.c
> index 358efde5b293..f33724c1bb76 100644
> --- a/drivers/acpi/riscv/cppc.c
> +++ b/drivers/acpi/riscv/cppc.c
> @@ -115,10 +115,10 @@ int cpc_read_ffh(int cpu, struct cpc_reg *reg, u64 *val)
>  			sbi_cppc_read(&data);
>  		} else {
>  			ret = smp_call_function_single(cpu, sbi_cppc_read, &data, 1);
> +			if (ret)
> +				return ret;
>  		}
>  
> -		if (ret)
> -			return ret;
>  		if (data.ret.error)
>  			return sbi_err_map_linux_errno(data.ret.error);
>  
> @@ -135,10 +135,10 @@ int cpc_read_ffh(int cpu, struct cpc_reg *reg, u64 *val)
>  			cppc_ffh_csr_read(&data);
>  		} else {
>  			ret = smp_call_function_single(cpu, cppc_ffh_csr_read, &data, 1);
> +			if (ret)
> +				return ret;
>  		}
>  
> -		if (ret)
> -			return ret;
>  		if (data.ret.error)
>  			return data.ret.error;

I'll fold this fix into the original patch.  

Thanks very much,


- Paul
