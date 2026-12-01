Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796087902;
	b=Va/FOhKw6c2qEfjnUOV7uSk3vpkZcYnICOLP87shNFlfBqlVULx2hu1VtinSQtupiQLZ
	 xm7U26gjfFgBBSGe7+gAtRXE9ucVx9IKPL78z5oKhsYDYYS+LEFMCsGWE+GX54ShbJIIK
	 n+Zo3wJreze2DZ/Zq4SDMjx8f0OPjiwgQTFA+u+FwruBVT6WoqVUOLP7IzSW1zK9KCFLU
	 BHNA5GBBEAksrca90W0KPYUlQV2r8EBykfAL9oinOpK23HnHRhb/dRENmhhKP9ZPGuthl
	 l/L9EyMw8YZxQZVc79YLF0LX3GsP6LRdWH98NWyccEqBcDKInY0Mr37Sdz6gE3uYgHw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796087902;
	h=Received:DKIM-Signature:Date:From:To:cc:Subject:In-Reply-To:
	 Message-ID:References:MIME-Version:Content-Type;
	bh=Vajjx3G917y+HHOGikE6IhwGkB8uCe3+8YFHrzHdWA8=;
	b=V+rFNei5QepiOQxkQdDxH3NRWzlSfSKMeZ6FimfIM0eWmBlezeG/co0VCLPApnPIY6r3
	 cHkpmDZJs11xK+I2uXRMbAmmJpsCPssQePGj///Xbi4AJuN1NpNBV9ud51RAA2sNrIN2r
	 7VoZicDp5boO+vCE/k3uZDMUkZVpAhpmWUgnk2rX5yvMDqb/38MwXE9ocJ6yExruRUBO5
	 orKML8E660OAqAQOmagwhqs0FFR2JmabRNTiyCnCTOcIp5rYWDIxZd5tr+TT24NHM9CWY
	 cTcgULblMP400vXbSlRfD4Ii6Gk5XzQlEzf7XWTEtdIHciMiNvGrdaoKx8lHnjua14g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VlPTjs7R;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B790E606A31A;
	Tue,  1 Dec 2026 01:18:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VlPTjs7R
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 599171F0089A;
	Tue,  1 Dec 2026 01:18:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796087902;
	bh=Vajjx3G917y+HHOGikE6IhwGkB8uCe3+8YFHrzHdWA8=;
	h=Date:From:To:cc:Subject:In-Reply-To:References;
	b=VlPTjs7RWf2R1vL1z1g8anEaTXGCEC8nKZrcuHGpdV+n2C+OM+JEFiTuhJJxDFDpu
	 x6DlesJmbEbwismjFgG1r2iNUK6ia3hMDhGH0tsLBj0+E/Ha+rPn94W3Y5F86w/b1Y
	 WewwBkC7X0RM9PAxSw1yMZzTjpZ64BSht4XpCwqxyxsziqNF5sium+0of+4vB0MH7O
	 lTSBMeRvPAT5FHzntAFcmmvciZB1pHwUdUGTNSkXiK424Ef7P3bmeF1Xbigs3XhC+v
	 baOBnvK8f5TnQNklX6+HlPR+RPwIlB2g2otczGFmaqFYC4RCxm7Fw9VHRZbeD831Y9
	 L6uYzh7Ap8XWQ==
Date: Mon, 30 Nov 2026 18:18:16 -0700 (MST)
From: Paul Walmsley <pjw@kernel.org>
To: wang.yechao255@zte.com.cn
cc: linux-acpi@vger.kernel.org, linux-riscv@lists.infradead.org, 
    linux-kernel@vger.kernel.org, zhanjie9@hisilicon.com, 
    aou@eecs.berkeley.edu, alex@ghiti.fr, rafael@kernel.org, 
    viresh.kumar@linaro.org, zhenglifeng1@huawei.com, pierre.gondois@arm.com, 
    palmer@dabbelt.com, pjw@kernel.org, lenb@kernel.org
Subject: Re: [PATCH] ACPI: RISC-V: Fix false warning in cppc_read_ffh() for
 same-CPU reads
In-Reply-To: <20260609192856874Y8AaPpKL5TnmbgiWI8DI3@zte.com.cn>
Message-ID: <b73841de-e818-a783-ac03-ed80feaf0903@kernel.org>
References: <20260609192856874Y8AaPpKL5TnmbgiWI8DI3@zte.com.cn>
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

On Tue, 9 Jun 2026, wang.yechao255@zte.com.cn wrote:

> Commit 997c021abc6e ("cpufreq: CPPC: Update FIE arch_freq_scale in
> ticks for non-PCC regs") changed the CPPC Frequency Invariance Engine
> to read AMU counters directly from the scheduler tick for non-PCC
> register spaces (like FFH), instead of deferring to a kthread. This
> means cppc_read_ffh() is now called with IRQs disabled from the tick
> handler, triggering the warning.
> 
> This is the same fix as commit df6e4ab654dc ("arm64: topology: Fix
> false warning in counters_read_on_cpu() for same-CPU reads").
> 
> Fixes: 997c021abc6e ("cpufreq: CPPC: Update FIE arch_freq_scale in ticks for non-PCC regs")
> Signed-off-by: Wang Yechao <wang.yechao255@zte.com.cn>

Thanks, queued for v7.4-rc.


- Paul
