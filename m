Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.127.231.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796873320;
	b=AA4CrSgJ/WWb+bIdyWH2DyGoSm6w9SUaYWc7ffJN8HaLdRULfxqvRVz4doYuUZDK0mSS
	 UXeiMbiG3o144xqJkLPUe8jNkJR6qXWWggbJgBnUZ6XxyriynqDN3iflK2zrFkGbC4trh
	 LEhLQvvbxjRt1UIl5d4QLfW8Q5h7eByfOFOYeNqIkD4eE3x/+6nCk1jcl2lh1GSxEsFFN
	 dQ/XavD09cGut435CW6RuGByKXZCLYTwYm5q/iMlkDk8LYiwqu6XQCKZ3Y09K9EeyXJcP
	 n3IrSBUwgVncznin36Hnm1TYIwgWfc+2xSnPPqcs7IaejBypRwg16JXnwnTGSoiqzRw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796873320;
	h=DMARC-Filter:DKIM-Signature:Date:Content-Language:Subject:
	 X-Original-From:From:Content-Type:X-Lms-Return-Path:References:
	 In-Reply-To:User-Agent:To:Cc:Message-Id:Mime-Version:Received:
	 Content-Transfer-Encoding;
	bh=XY8mUzlUIkGp907P4yX3nNzVS2YC9zZVdEez9eVKhpE=;
	b=hk7vcqNCFd0eW21jZa5KKcT9grZwxHrV4Vqe5LA18xR9ObPYL9xQJLDUZJ4lBpaDjF+C
	 nGzVt5u7jIg6xq9K60VhdsJ4NIBw/JN+YXVDSqPbrDmdzvtJe1/y1/kYsC5Z/if3zdQv2
	 OpGo31bs5s7GMCLCdWterjXjuIk63BgZU2Aho+ceSWWsnwyxASpPwrVi5ktvdVPPTzCa1
	 XdeXi3PVIwHtWarNH3IFfJvNFD8HHkD1UiPc0c8wygZf7GStNX+hud51wc7D6YtrvAk1d
	 fHZc33yR0fumTtUB+Pw5DfVn7oEphDRs6CAa76kBgFSSr1/hI+chlQMnu1kKUHQmNOw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=picoheart.com;
	spf=pass smtp.mailfrom=picoheart.com;
	dkim=pass header.d=picoheart.com header.i=@picoheart.com header.a=rsa-sha256 header.s=feishu2604151535 header.b=llbtUpKg;
	arc=none smtp.remote-ip=209.127.231.51
Received: from va-2-51.ptr.blmpb.com (va-2-51.ptr.blmpb.com [209.127.231.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3D7DB606A31A
	for <linux-acpi@vger.kernel.org>; Thu, 10 Dec 2026 03:28:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3D7DB606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=picoheart.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=picoheart.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=picoheart.com header.i=@picoheart.com header.a=rsa-sha256 header.s=feishu2604151535 header.b=llbtUpKg
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 s=feishu2604151535; d=picoheart.com; t=1796873310; h=from:subject:
 mime-version:from:date:message-id:subject:to:cc:reply-to:content-type:
 mime-version:in-reply-to:message-id;
 bh=XY8mUzlUIkGp907P4yX3nNzVS2YC9zZVdEez9eVKhpE=;
 b=llbtUpKgQ9FfTtrrYDjO+18anLJmuhh85JO3gIcylUlsi1Gz5FrsR//4gMiuSFR8ywJf9o
 JdoNGRJn5Mc/N6aWh9tWrXxLx/u0Hj3Q+6ts6dt/70pQSUrJRh3lJ9s+afNCbagDkAUwif
 tSSDlRLplcv9UCZGkHnxbA7rr5OxXywBFCUFzXxz2/T8kNzCZ8NrmmJQGJWu9/bQR+pscz
 QQJUxwaFunJEzwLmxsiSjw0P2LcSPD34/BHdcI7oEtMR8f89VpvUrFz3rCPhpD0dJiwNa7
 e+rEAJSFflLCcib/hvzd8DdyRCyZ6ChbyPa/EeZKnRqb9LXYD4EO+Fw+NWEbFg==
Date: Thu, 10 Dec 2026 11:28:23 +0800
Content-Language: en-US
Subject: Re: [PATCH v8 1/1] RISC-V: Add common csr_read_num() and csr_write_num() functions
X-Original-From: Huisong Li <lihuisong@picoheart.com>
From: "Huisong Li" <lihuisong@picoheart.com>
Content-Type: text/plain; charset=UTF-8
X-Lms-Return-Path: <lba+26b1a1c5c+ee2db1+vger.kernel.org+lihuisong@picoheart.com>
References: <20261115084218.951411-1-anup.patel@oss.qualcomm.com> <20261115084218.951411-2-anup.patel@oss.qualcomm.com>
In-Reply-To: <20261115084218.951411-2-anup.patel@oss.qualcomm.com>
User-Agent: Mozilla Thunderbird
To: "Anup Patel" <anup.patel@oss.qualcomm.com>, 
	"Sunil V L" <sunilvl@oss.qualcomm.com>, 
	"Rafael J . Wysocki" <rafael@kernel.org>, 
	"Atish Patra" <atish.patra@linux.dev>
Cc: "Palmer Dabbelt" <palmer@dabbelt.com>, 
	"Paul Walmsley" <paul.walmsley@sifive.com>, 
	"Alexandre Ghiti" <alex@ghiti.fr>, "Len Brown" <lenb@kernel.org>, 
	"Anup Patel" <anup@brainfault.org>, "Will Deacon" <will@kernel.org>, 
	"Mark Rutland" <mark.rutland@arm.com>, <linux-acpi@vger.kernel.org>, 
	<linux-riscv@lists.infradead.org>, <linux-kernel@vger.kernel.org>, 
	"Anup Patel" <apatel@ventanamicro.com>, 
	"Sunil V L" <sunilvl@ventanamicro.com>, 
	"Andrew Jones" <ajones@ventanamicro.com>, 
	"Atish Patra" <atishp@rivosinc.com>, "Nutty Liu" <nutty.liu@hotmail.com>
Message-Id: <7e356202-a39d-4e12-b275-6969fe7afcb6@picoheart.com>
X-Mailing-List: linux-acpi@vger.kernel.org
List-Id: <linux-acpi.vger.kernel.org>
List-Post: <mailto:linux-acpi@vger.kernel.org>
List-Help: <mailto:linux-acpi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-acpi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-acpi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-acpi+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Received: from [100.86.208.25] ([58.250.106.103]) by smtp.feishu.cn with ESMTPS; Thu, 10 Dec 2026 11:28:27 +0800
Content-Transfer-Encoding: quoted-printable

=E5=9C=A8 2026/11/15 16:42, Anup Patel =E5=86=99=E9=81=93:
> From: Anup Patel <apatel@ventanamicro.com>
>
> In RISC-V, there is no CSR read/write instruction which takes CSR
> number via register so add common csr_read_num() and csr_write_num()
> functions which allow accessing certain CSRs by passing CSR number
> as parameter. These common functions will be first used by the
> ACPI CPPC driver and RISC-V PMU driver.
>
> Also, the RISC-V ACPI FFH specification allows arbitrary CSR number
> as CPPC register and the RISC-V SBI specification allows arbitrary
> CSR number as PMU hardware counter. This means ACPI CPPC driver and
> RISC-V PMU driver no longer need to do sanity checks on CSR number
> which are now done by the common csr_read_num() and csr_write_num()
> functions.
>
> Signed-off-by: Anup Patel <apatel@ventanamicro.com>
> Reviewed-by: Sunil V L <sunilvl@ventanamicro.com>
> Reviewed-by: Andrew Jones <ajones@ventanamicro.com>
> Reviewed-by: Atish Patra <atishp@rivosinc.com>
> Reviewed-by: Nutty Liu <nutty.liu@hotmail.com>
> ---

LGTM,

Acked-by: Huisong Li <lihuisong@picoheart.com>
