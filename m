Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796808241;
	b=hHDu7qL4SephCShR849ZyMs/UG2nueNb0wHYPxbRs9lxSPKHVv2cD1UMSV3QLy5Xekcg
	 qxfk7DFI8fLEw7RegXlGs7zhVdH0qSR9q/R2FNDTX2vGVWcWumG9N5+kLm1uTGMdti/Ht
	 WR3PEra0jTKYuvealiVUDogPSL1xtPjWj3VoD9kZvGfivTC5QY2HzYxNQX2GG3k5QKyXT
	 oK1YSZRd6cXFWT/Nlb5coyUjhO3YE8Qo07QpdjdiGGg0SRmfrjaki9AJRHbuWs0bHHgVZ
	 AExRCK9BlQcKE+J8xxmgLBOHNcVk1IPNPusBhWfuiya4bknzlJhqGWuVjLiaG986AaQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796808241;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=0Pb8Z6Uzz3dg/qcivtMFOT2EofESOCPqjBRRQSWBSDI=;
	b=KJWXJ7FPhWqDbF1IWz6rNPZhdKit0wD1Dlgc3HFcMCxn9LwOGlhHtYff5yBEaaxlHJyF
	 mKqkbWlhldgnh5SNVYZF+WndkXw3itN7aWLbEW98H4j4kPCiRlj9DtxygE1vk+5hm4QIk
	 VgU/J5g/UXuzVG9qDdN7yp/j7itz5bp862kgDRqC0UgHXBY0U99Hb3U2zjH9U6rUnL/Y3
	 cbOdIJnymSAOD2r/qA0cNPC3PfWmOUZcmFfTUcD69QTB0eHHGpNHRMkLnWRJYdd1NQDbL
	 9p9w+X1pbdmG3zs6j/4j26SAAoktS+q6B8+jL4Tf41qk+gu0ME/P3/y8Lo496KiQWtw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=emK3aFlH;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A9C04606A330;
	Wed,  9 Dec 2026 09:24:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=emK3aFlH
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D95A01F0092B;
	Wed,  9 Dec 2026 09:23:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796808241;
	bh=0Pb8Z6Uzz3dg/qcivtMFOT2EofESOCPqjBRRQSWBSDI=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=emK3aFlHVpXJ0XmMIFf2Fo3kDA/c3i7H+1kBYExuRWctApsiYG/MtFxZ7lZmdDQPf
	 apBJoqnjw4n41P8DHcJxIkTvAtT/SzPBfnirOvJiJAzJDC7RW2RRNld1uRum+dpcWb
	 oTn7zJFMnflyj5/enmMBu/5oxCuEOpSabAqxsdN2uZ0trzRtw6rRQLf/4Pt2BgHKY6
	 a1xlrlbBaX7v84izrFP5v2zH2Lee3KZ439tjHrCRCsWmirY502GUt7APn6SwBSYXYa
	 r+LbJTvdxdxrGemmVgXvGbdZhNayru7ug0ZqqfR9bqYZcOc8tqPhkDzkpgtbLCmTFD
	 d4zr07rhhYk7w==
Date: Wed, 9 Dec 2026 10:23:54 +0100
From: Lorenzo Pieralisi <lpieralisi@kernel.org>
To: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
Cc: "Rafael J. Wysocki" <rafael@kernel.org>,
	Mark Rutland <mark.rutland@arm.com>, Marc Zyngier <maz@kernel.org>,
	Daniel Lezcano <daniel.lezcano@kernel.org>,
	Thomas Gleixner <tglx@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Danilo Krummrich <dakr@kernel.org>,
	Hanjun Guo <guohanjun@huawei.com>,
	Sudeep Holla <sudeep.holla@kernel.org>,
	Robin Murphy <robin.murphy@arm.com>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Will Deacon <will@kernel.org>,
	Bartosz Golaszewski <brgl@kernel.org>, Leo Yan <leo.yan@arm.com>,
	linux-acpi@vger.kernel.org, linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org, driver-core@lists.linux.dev
Subject: Re: [PATCH RFC v2 5/9] clocksource/drivers/arm_arch_timer_mmio:
 Implement arch mem timer deferred probe
Message-ID: <axkeKlWUmWW3LOeC@red-moon>
References: <20261130-acpi-static-table-irq-probe-defer-v2-0-7e854fe7aecd@kernel.org>
 <20261130-acpi-static-table-irq-probe-defer-v2-5-7e854fe7aecd@kernel.org>
 <axMDsQTXprYMTO7e@ashevche-desk.local>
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
In-Reply-To: <axMDsQTXprYMTO7e@ashevche-desk.local>

On Fri, Dec 04, 2026 at 08:17:21PM +0200, Andy Shevchenko wrote:
> On Mon, Nov 30, 2026 at 09:54:37AM +0100, Lorenzo Pieralisi wrote:
> > Resolving the arch mem timer IRQ on ACPI systems might require
> > two-steps if the IRQ is wired to an interrupt controller whose
> > driver has not probed yet at the time the IRQ mapping is carried
> > out through acpi_register_gsi(), which would result in an
> > -EPROBE_DEFER return value that in turn should trigger a
> > driver probe deferral.
> > 
> > Instead of trying to map an IRQ when the arch mem timer device is
> > created, stash the GSIs number and flag values in the arch_timer_mem_frame
> > data structure and use it at driver probe time to map the GSIs.
> > 
> > Add -EPROBE_DEFER handling to the arch mem timer driver so
> > that it can cope with GSIs that are routed to interrupt controllers
> > whose driver has not yet probed at the time acpi_register_gsi() is
> > invoked.
> 
> ...
> 
> > +#ifdef CONFIG_ACPI
> > +static int arch_timer_mmio_map_gsi(struct platform_device *pdev, u32 gsi,
> > +				   u32 flags, int *irq)
> > +{
> > +	int trigger, polarity, ret;
> > +
> > +	if (!gsi || *irq)
> > +		return 0;
> > +
> > +	trigger = (flags & ACPI_GTDT_INTERRUPT_MODE) ? ACPI_EDGE_SENSITIVE
> > +						     : ACPI_LEVEL_SENSITIVE;
> > +	polarity = (flags & ACPI_GTDT_INTERRUPT_POLARITY) ? ACPI_ACTIVE_LOW
> > +							  : ACPI_ACTIVE_HIGH;
> > +
> > +	ret = acpi_register_gsi(&pdev->dev, gsi, trigger, polarity);
> > +	if (ret < 0)
> > +		return ret;
> > +
> > +	*irq = ret;
> > +
> > +	return 0;
> > +}
> 
> This is almost a dup of map_gt_gsi(). Can you deduplicate?

Do you mean make it global ? I can do that though it will require a
!CONFIG_ACPI stub as well - not sure it will clean things up much.

First I'd like to know whether I should move the MMIO timer to the
fwnode approach, which would remove the need for this GSI mapping
completely in this compilation unit.

Thanks,
Lorenzo
