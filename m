Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796409269;
	b=zk1tgoKvFXskD3n0g/6K39Ut59TSmYnxo6CmsDcE3NU7f6ZeergMMls3TWMaFG3Ypd0R
	 +4Y0OZUL9P8NeC05MWWvNn+R5jnAiLuZepkA0z6rTNhCebWm8l9eYFSKHWUh247OpE70h
	 JkiXOyVAUrSYKGbvSu600G1O+tM7cUVdV9yAYpgqRLDqyYxGFFfJeQBB96+a9lrNSpaOb
	 1+oasNe2hb8Q39YP0hHaTamc6+5q6oIVW0mfA+PNu9aDR2tntXoMLTz8pMp9+OvqYWt9A
	 c+T0EKuuIcog+KsYnxK9oYsM9Y1M52T1g00YjMk5GCpG7T6K+iNYHex/KHZ6GMvjxCA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796409269;
	h=DMARC-Filter:Received:Received:DKIM-Signature:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=cI/2g8el5wsMsIz+UXmmMEKOCmN2n5UOCaQmFMmkdDA=;
	b=Q0rrqi9QihDdvkO2INQL3/hiJEeZ3ou6alvwMNIjM0i7exUI9MBr5QV9d+tvrkLtns6N
	 2dkrLTPbsjFVf0uSs6qexrd1wLNg8MQJikk+FmPOhsF3OJ3/0gd67kmm5TkOD1SDLuZlW
	 Z5JH7yJHRIVykzhtjGdutVaHCzQ91X9idh0RO4gdRg8N81LyeIR7h3o3IskHTnZqaY0Od
	 GgLfaziutCTXKQngxJjbxwMc6wk1g6UcRlVe10N5BPvMpxHhLp8gKs2aalazhe7foiYfl
	 sXojeSNWQEObQQ0eMzuDX4hU5ChfmJIrIBQUg2tMkbhE8gbqAYeG3GmR473vkSbfS3w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=T77sTwHo;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 2DAA4606A322;
	Fri,  4 Dec 2026 18:34:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2DAA4606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=T77sTwHo
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 9A89D14BF;
	Fri,  4 Dec 2026 10:34:25 -0800 (PST)
Received: from [10.2.212.23] (e121345-lin.cambridge.arm.com [10.2.212.23])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id D29A63F7D8;
	Fri,  4 Dec 2026 10:34:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796409268; bh=gplxaa2oId2hev+04uI40XwqDm2RvWlczNBTRViitHw=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=T77sTwHozY3CAbki60e9PRp7n9Hw23hcz70EYjzbf6iW6eDFVcatWf4S9yHWkIKYY
	 NrL4yDD7ku2emzs99WvaFrfJzdE5zYnq+k4t+qFf9huONtygvIQMze3B4eZmSh4A8a
	 DqDLarGGImmZtu/nqYb8bkrRopFSSGKjjDxuK7iE=
Message-ID: <2fcf9fe6-a42e-4c26-a501-9a63bd745f6d@arm.com>
Date: Fri, 4 Dec 2026 18:34:23 +0000
X-Mailing-List: linux-acpi@vger.kernel.org
List-Id: <linux-acpi.vger.kernel.org>
List-Post: <mailto:linux-acpi@vger.kernel.org>
List-Help: <mailto:linux-acpi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-acpi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-acpi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-acpi+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH RFC v2 7/9] iommu/arm-smmu: Add arm-smmu IRQ mapping
 -EPROBE_DEFER handling
To: Lorenzo Pieralisi <lpieralisi@kernel.org>,
 "Rafael J. Wysocki" <rafael@kernel.org>, Mark Rutland
 <mark.rutland@arm.com>, Marc Zyngier <maz@kernel.org>,
 Daniel Lezcano <daniel.lezcano@kernel.org>, Thomas Gleixner
 <tglx@kernel.org>, Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
 Danilo Krummrich <dakr@kernel.org>, Hanjun Guo <guohanjun@huawei.com>,
 Sudeep Holla <sudeep.holla@kernel.org>,
 Catalin Marinas <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>,
 Bartosz Golaszewski <brgl@kernel.org>,
 Andy Shevchenko <andriy.shevchenko@linux.intel.com>,
 Leo Yan <leo.yan@arm.com>
Cc: linux-acpi@vger.kernel.org, linux-kernel@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, driver-core@lists.linux.dev
References: <20261130-acpi-static-table-irq-probe-defer-v2-0-7e854fe7aecd@kernel.org>
 <20261130-acpi-static-table-irq-probe-defer-v2-7-7e854fe7aecd@kernel.org>
From: Robin Murphy <robin.murphy@arm.com>
Content-Language: en-GB
In-Reply-To: <20261130-acpi-static-table-irq-probe-defer-v2-7-7e854fe7aecd@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 30/11/2026 8:54 am, Lorenzo Pieralisi wrote:
> With the advent of GICv5, IRQs mapping can fail if the interrupt
> controller the wired SMMU interrupts are routed to has not probed
> yet when the SMMU driver probes.
> 
> Handle -EPROBE_DEFER gracefully for IRQ mappings failures.

Reviewed-by: Robin Murphy <robin.murphy@arm.com>

> Signed-off-by: Lorenzo Pieralisi <lpieralisi@kernel.org>
> ---
> Cc: Will Deacon <will@kernel.org>
> Cc: Robin Murphy <robin.murphy@arm.com>
> ---
>   drivers/iommu/arm/arm-smmu/arm-smmu.c | 2 ++
>   1 file changed, 2 insertions(+)
> 
> diff --git a/drivers/iommu/arm/arm-smmu/arm-smmu.c b/drivers/iommu/arm/arm-smmu/arm-smmu.c
> index 889a0966d36c..fe85c3e17eeb 100644
> --- a/drivers/iommu/arm/arm-smmu/arm-smmu.c
> +++ b/drivers/iommu/arm/arm-smmu/arm-smmu.c
> @@ -2154,6 +2154,8 @@ static int arm_smmu_device_probe(struct platform_device *pdev)
>   		return PTR_ERR(smmu);
>   
>   	num_irqs = platform_irq_count(pdev);
> +	if (num_irqs < 0)
> +		return dev_err_probe(dev, num_irqs, "IRQ count failed\n");
>   
>   	smmu->num_context_irqs = num_irqs - global_irqs - pmu_irqs;
>   	if (smmu->num_context_irqs <= 0)
> 

