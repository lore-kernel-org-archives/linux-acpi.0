Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796807784;
	b=fSPKzYziFxWiB06InrBeDnQ++/q75Op3GEOLTEGBXGtTzaRA/mu8pavofvy9ddvIM2gs
	 gMYIb/bk8Nd8AuPsJn7weD04P+2gXdrBHmnS0kf4iHJFjM5k81HSJorZNLC3Q7ZKWLvc/
	 Ev/FQpy4HutS4TwgT55uU3cNB9uGDCqhHhPrX3UyUlI0sIBX/Zt1nrHLc7JF/QDF/50vj
	 hsCSHBHbZbnJmCblTx93MWS6oO3LbVcymJVGOuh1sLWx6krvj8Z1kiQM8xa2m0RATPbwQ
	 37chch9N39SfWkFAUbuFgc5xR7XNIK74wGJPgD+PSPHAugqOq1rZf4FFYuYnaNGXd+g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796807784;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=qI5R8rbOw+F0Rq1SyfIcsW6ack5TWOmZdvwXltl01VQ=;
	b=ybdSj/OmkJcSPnZDxWu0BCybkQoouiDdHFV3ZsY7cGugNpRvUOd5FQiSTHtL1HRhh5Ro
	 HiZCm7rCNRQ8WSWvI8sP4mqMVKKd2NZqto3dqyWxrvTTothWTBDHKZp1GYu8mnmxxksx+
	 AsAS00gKs4SrMDedgf+VB6xrpVLeHHWPK1zzKNmDqfOz/SHpXCFHS+4ueWCCTsKSsqISB
	 KA8zCxIXSnyY8gq3RC8/crSKyMRQPkDs82kTUi9Ssv3502NC6UlzcjjTUmxcUAPby4Hju
	 gONn4sSv7UwlWOnjgoaMP02NK86iDuN4BY0Ho8Utc8BFGWdo0siBY8GS4Mk2b3iHbuA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VO8fp+Ek;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4D984606A32D;
	Wed,  9 Dec 2026 09:16:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VO8fp+Ek
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AB8141F00936;
	Wed,  9 Dec 2026 09:16:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796807784;
	bh=qI5R8rbOw+F0Rq1SyfIcsW6ack5TWOmZdvwXltl01VQ=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=VO8fp+EkWHkm0aKAnsvccSdzunCe4CBxzAJ7n5ODo6Jrcv1vXgDzOLfvu9uk9Yca7
	 eoTNh/1inmlGdH7lksckRKQD2z53i1se7idT6ZjWwwYbLuR91rQiQkS4PFTx50P7um
	 MJW5MTG9VHs2rzLvIEsNZMi4pBriXY929Fj8eq2jjwpO1Ns5rBosDxGCj+Tgp4/SQ1
	 eafQTWfK42b3DHgL8yt9PdU09+R8AOx763rjawLomYtOT8L4DLbp+IugQNLV9TMycC
	 1XjnUef4VJ5vx3v8Qob+O3UfYn3u4rktOB7rSCu6ViOVoA0gNWWBj+cHAO3uX6pIgN
	 lNVmqkT6cfFBA==
Date: Wed, 9 Dec 2026 10:16:17 +0100
From: Lorenzo Pieralisi <lpieralisi@kernel.org>
To: Robin Murphy <robin.murphy@arm.com>
Cc: "Rafael J. Wysocki" <rafael@kernel.org>,
	Mark Rutland <mark.rutland@arm.com>, Marc Zyngier <maz@kernel.org>,
	Daniel Lezcano <daniel.lezcano@kernel.org>,
	Thomas Gleixner <tglx@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Danilo Krummrich <dakr@kernel.org>,
	Hanjun Guo <guohanjun@huawei.com>,
	Sudeep Holla <sudeep.holla@kernel.org>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Will Deacon <will@kernel.org>,
	Bartosz Golaszewski <brgl@kernel.org>,
	Andy Shevchenko <andriy.shevchenko@linux.intel.com>,
	Leo Yan <leo.yan@arm.com>, linux-acpi@vger.kernel.org,
	linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
	driver-core@lists.linux.dev
Subject: Re: [PATCH RFC v2 8/9] iommu/arm-smmu-v3: Add IRQ mapping
 -EPROBE_DEFER handling
Message-ID: <axkcYXOX1VRWE5Zp@red-moon>
References: <20261130-acpi-static-table-irq-probe-defer-v2-0-7e854fe7aecd@kernel.org>
 <20261130-acpi-static-table-irq-probe-defer-v2-8-7e854fe7aecd@kernel.org>
 <77b863a4-0809-4e67-832c-d8aca811c3cd@arm.com>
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
In-Reply-To: <77b863a4-0809-4e67-832c-d8aca811c3cd@arm.com>

On Fri, Dec 04, 2026 at 06:59:18PM +0000, Robin Murphy wrote:
> On 30/11/2026 8:54 am, Lorenzo Pieralisi wrote:
> > With the advent of GICv5, IRQs mapping can fail if the interrupt
> > controller the wired SMMU interrupts are routed to has not probed
> > yet when the SMMU driver probes.
> > 
> > Handle -EPROBE_DEFER gracefully for IRQ mappings failures.
> > 
> > Signed-off-by: Lorenzo Pieralisi <lpieralisi@kernel.org>
> > ---
> > Cc: Will Deacon <will@kernel.org>
> > Cc: Robin Murphy <robin.murphy@arm.com>
> > ---
> >   drivers/iommu/arm/arm-smmu-v3/arm-smmu-v3.c | 43 +++++++++++++++++++----------
> >   1 file changed, 28 insertions(+), 15 deletions(-)
> > 
> > diff --git a/drivers/iommu/arm/arm-smmu-v3/arm-smmu-v3.c b/drivers/iommu/arm/arm-smmu-v3/arm-smmu-v3.c
> > index 6d4520c47308..602a31ea3bd1 100644
> > --- a/drivers/iommu/arm/arm-smmu-v3/arm-smmu-v3.c
> > +++ b/drivers/iommu/arm/arm-smmu-v3/arm-smmu-v3.c
> > @@ -5779,13 +5779,26 @@ static struct arm_smmu_device *arm_smmu_impl_probe(struct arm_smmu_device *smmu)
> >   	return ERR_PTR(ret);
> >   }
> > +static int arm_smmu_get_irq(struct platform_device *pdev, const char *name,
> > +			    int *irq_out)
> > +{
> > +	int irq = platform_get_irq_byname_optional(pdev, name);
> > +
> > +	if (irq == -EPROBE_DEFER)
> > +		return dev_err_probe(&pdev->dev, irq, "failed to get %s IRQ\n", name);
> > +	if (irq > 0)
> > +		*irq_out = irq;
> > +
> > +	return 0;
> 
> Might it be simpler to just return max(irq,0) by value here? Such that:
> 
> 	smmu->irq = arm_smmu_get_irq(dev, name);
> 	if (smmu->irq < 0) // can only be -EPROBE_DEFER
> 		return smmu->irq;
> 
> Or perhaps it's just me and the fact that I'm never particularly fond of
> output arguments...

Sure I will do.

Thanks,
Lorenzo

> Cheers,
> Robin.
> 
> > +}
> > +
> >   static int arm_smmu_device_probe(struct platform_device *pdev)
> >   {
> > -	int irq, ret;
> >   	struct resource *res;
> >   	resource_size_t ioaddr;
> >   	struct arm_smmu_device *smmu;
> >   	struct device *dev = &pdev->dev;
> > +	int ret;
> >   	smmu = devm_kzalloc(dev, sizeof(*smmu), GFP_KERNEL);
> >   	if (!smmu)
> > @@ -5833,22 +5846,22 @@ static int arm_smmu_device_probe(struct platform_device *pdev)
> >   	/* Interrupt lines */
> > -	irq = platform_get_irq_byname_optional(pdev, "combined");
> > -	if (irq > 0)
> > -		smmu->combined_irq = irq;
> > -	else {
> > -		irq = platform_get_irq_byname_optional(pdev, "eventq");
> > -		if (irq > 0)
> > -			smmu->evtq.q.irq = irq;
> > +	ret = arm_smmu_get_irq(pdev, "combined", &smmu->combined_irq);
> > +	if (ret)
> > +		return ret;
> > -		irq = platform_get_irq_byname_optional(pdev, "priq");
> > -		if (irq > 0)
> > -			smmu->priq.q.irq = irq;
> > -
> > -		irq = platform_get_irq_byname_optional(pdev, "gerror");
> > -		if (irq > 0)
> > -			smmu->gerr_irq = irq;
> > +	if (!smmu->combined_irq) {
> > +		ret = arm_smmu_get_irq(pdev, "eventq", &smmu->evtq.q.irq);
> > +		if (ret)
> > +			return ret;
> > +		ret = arm_smmu_get_irq(pdev, "priq", &smmu->priq.q.irq);
> > +		if (ret)
> > +			return ret;
> > +		ret = arm_smmu_get_irq(pdev, "gerror", &smmu->gerr_irq);
> > +		if (ret)
> > +			return ret;
> >   	}
> > +
> >   	/* Probe the h/w */
> >   	ret = arm_smmu_device_hw_probe(smmu);
> >   	if (ret)
> > 
> 
