Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796410766;
	b=GEjfHz/Bza18FG77dO8Z4KP+NMv9+MykPJEabwkFJ4Res710ctfcDORLI1azpVPqrnWN
	 AxNub3PcNwqy7ysNfwrozvF/2LQrssryN8b0cqLxmsAeNUznLZoQpIASyRU/iKTp7+0Km
	 9zDWHak/H1lg4Sgpr2rCmh7v7avAfe0z3qM1iW5F9Khhy7yKeIgTAIO2wov6eGpMneBu7
	 4oelSoUbJfD6gsFxNKxBC+EpLfQQiSGb3038M7dKtqg1tJeTvEo/h+UWfrulMzI7cSE/Y
	 +qfZwP5m6mF/V7elcopz3EXavHj/H0hoKjhvbjAUXa2C0vEDCESEhW2Vwvj8okM2UFQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796410766;
	h=DMARC-Filter:Received:Received:DKIM-Signature:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=t2iqR6Ey6a+r8PN7YM+w9RXLDOloF0estjIDEjwntFk=;
	b=VpSw/nJ237+nEBL2xfuBgYuxeIYLRJXVVZUsqTqKjaSdm1h3q4A3w0SskllfgZj9r9XS
	 1Z6srawL8h6bIYMHC/4xuRxT0ahE+RwmrzOttIUBIYZuYMH7LWEGUkBi8GhQ+25rErHZW
	 4T9zu+325rfY5WN0TxFDafS2oAjcfl1nvqwbXqaeUGLneK/v0azS4fZpqLBeaq3S7gTCK
	 srpt+E0XQkQxXorwU4RROSGBcjSK9nAwieMGNypHF6mpzdP6Ij3xOiQlVOImWL9g3eMa/
	 IWXVoAWeq6gT0J/pA1idluJrmuEwe+OtrEMpkqelxU66UFEww6WWfxbMzpw6yydHyYA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=thLjX3Lx;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id D1EE4606A684;
	Fri,  4 Dec 2026 18:59:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D1EE4606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=thLjX3Lx
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 1AD9A14BF;
	Fri,  4 Dec 2026 10:59:20 -0800 (PST)
Received: from [10.2.212.23] (e121345-lin.cambridge.arm.com [10.2.212.23])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id A15A33F7D8;
	Fri,  4 Dec 2026 10:59:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796410762; bh=iGSM77hJYiDa3OvM5bZndkjGTKDQg3C0r5UQwMBME84=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=thLjX3LxYNbl5twBkDSJiwDUUUitjn+E9F2k76dIKiNItnu539x2D5ZPwFuXrEWL1
	 p0IVe1ing1oaVHwtF4yZ7SFkbdHvSYecfZGwnQjRDhatL9RjSEpznNRkZNdatTjLnv
	 srvY5djI0Sa3aFMps+rF9Q/EEMCaFLABfFOxJfC0=
Message-ID: <77b863a4-0809-4e67-832c-d8aca811c3cd@arm.com>
Date: Fri, 4 Dec 2026 18:59:18 +0000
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
Subject: Re: [PATCH RFC v2 8/9] iommu/arm-smmu-v3: Add IRQ mapping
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
 <20261130-acpi-static-table-irq-probe-defer-v2-8-7e854fe7aecd@kernel.org>
From: Robin Murphy <robin.murphy@arm.com>
Content-Language: en-GB
In-Reply-To: <20261130-acpi-static-table-irq-probe-defer-v2-8-7e854fe7aecd@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 30/11/2026 8:54 am, Lorenzo Pieralisi wrote:
> With the advent of GICv5, IRQs mapping can fail if the interrupt
> controller the wired SMMU interrupts are routed to has not probed
> yet when the SMMU driver probes.
> 
> Handle -EPROBE_DEFER gracefully for IRQ mappings failures.
> 
> Signed-off-by: Lorenzo Pieralisi <lpieralisi@kernel.org>
> ---
> Cc: Will Deacon <will@kernel.org>
> Cc: Robin Murphy <robin.murphy@arm.com>
> ---
>   drivers/iommu/arm/arm-smmu-v3/arm-smmu-v3.c | 43 +++++++++++++++++++----------
>   1 file changed, 28 insertions(+), 15 deletions(-)
> 
> diff --git a/drivers/iommu/arm/arm-smmu-v3/arm-smmu-v3.c b/drivers/iommu/arm/arm-smmu-v3/arm-smmu-v3.c
> index 6d4520c47308..602a31ea3bd1 100644
> --- a/drivers/iommu/arm/arm-smmu-v3/arm-smmu-v3.c
> +++ b/drivers/iommu/arm/arm-smmu-v3/arm-smmu-v3.c
> @@ -5779,13 +5779,26 @@ static struct arm_smmu_device *arm_smmu_impl_probe(struct arm_smmu_device *smmu)
>   	return ERR_PTR(ret);
>   }
>   
> +static int arm_smmu_get_irq(struct platform_device *pdev, const char *name,
> +			    int *irq_out)
> +{
> +	int irq = platform_get_irq_byname_optional(pdev, name);
> +
> +	if (irq == -EPROBE_DEFER)
> +		return dev_err_probe(&pdev->dev, irq, "failed to get %s IRQ\n", name);
> +	if (irq > 0)
> +		*irq_out = irq;
> +
> +	return 0;

Might it be simpler to just return max(irq,0) by value here? Such that:

	smmu->irq = arm_smmu_get_irq(dev, name);
	if (smmu->irq < 0) // can only be -EPROBE_DEFER
		return smmu->irq;

Or perhaps it's just me and the fact that I'm never particularly fond of 
output arguments...

Cheers,
Robin.

> +}
> +
>   static int arm_smmu_device_probe(struct platform_device *pdev)
>   {
> -	int irq, ret;
>   	struct resource *res;
>   	resource_size_t ioaddr;
>   	struct arm_smmu_device *smmu;
>   	struct device *dev = &pdev->dev;
> +	int ret;
>   
>   	smmu = devm_kzalloc(dev, sizeof(*smmu), GFP_KERNEL);
>   	if (!smmu)
> @@ -5833,22 +5846,22 @@ static int arm_smmu_device_probe(struct platform_device *pdev)
>   
>   	/* Interrupt lines */
>   
> -	irq = platform_get_irq_byname_optional(pdev, "combined");
> -	if (irq > 0)
> -		smmu->combined_irq = irq;
> -	else {
> -		irq = platform_get_irq_byname_optional(pdev, "eventq");
> -		if (irq > 0)
> -			smmu->evtq.q.irq = irq;
> +	ret = arm_smmu_get_irq(pdev, "combined", &smmu->combined_irq);
> +	if (ret)
> +		return ret;
>   
> -		irq = platform_get_irq_byname_optional(pdev, "priq");
> -		if (irq > 0)
> -			smmu->priq.q.irq = irq;
> -
> -		irq = platform_get_irq_byname_optional(pdev, "gerror");
> -		if (irq > 0)
> -			smmu->gerr_irq = irq;
> +	if (!smmu->combined_irq) {
> +		ret = arm_smmu_get_irq(pdev, "eventq", &smmu->evtq.q.irq);
> +		if (ret)
> +			return ret;
> +		ret = arm_smmu_get_irq(pdev, "priq", &smmu->priq.q.irq);
> +		if (ret)
> +			return ret;
> +		ret = arm_smmu_get_irq(pdev, "gerror", &smmu->gerr_irq);
> +		if (ret)
> +			return ret;
>   	}
> +
>   	/* Probe the h/w */
>   	ret = arm_smmu_device_hw_probe(smmu);
>   	if (ret)
> 

