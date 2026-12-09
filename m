Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796809397;
	b=ydVN+Na61i2aKDJvJl96pNqLS3h4bo6HZMwvBVM192R+kVWdYdnq2rKD0BqrcxDh/K6y
	 MrXJCIjUFoD5FKUbigKhyotmaQGHCFP9VY4AXEHkRtdaqVKaQsObnCk6clELhh1rppAAJ
	 U7CmyIyNxJj34cv1UlBwOvgh+ncYYRMu/0RB02MntQOEzBLnPZYnYFDM+xNAt71FbqNG8
	 sjraHaqTwRluulchUj1z7N/qlo1M2K6yz6pEl7JfKOPxXAEMcwxVIH6NtVXzMv32VIETT
	 urLS86T8VrLqSOspe5kXfIMPwt80SudNYAgKAFauiiv0juebmTaDFUt6g4qXSw6QM6w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796809397;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=oSsYXEoevlgvX9Z24zkiI7WL4Pg/y2Q2Uev86skZ1/0=;
	b=j9xePFFQ2lC/M4yfuexaD0DvQKA9LBNfqZypANqsPmUrhmVZwRF6lDHvPJu3fF0P7pDK
	 nk4QMfeamBa2iheJdd0eRglnfS/lXxjYOi1aMWSk+PFmcVLDJuxgd4MzXkgjTMwzWif4y
	 bzIe0ueNYnQqB9wncZRJLwfGBsOiaM4ZXt3aRGWX6HCBEIFFY3NamBMYW9NCIkloRKaP0
	 vxe1BZe80TYtmDgMjhO1x8SBLcf33KKsYcmPdghNs5trV3oGA1njiY1xsrqVfePBrydo/
	 JSIJnHVkwcVCcothKmUhw+Cf2YxSifLecTXawXgaH04IwC0gZ2UYnainXY+SPbQYyUA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=j4DkF3hY;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C3BA6606A32D;
	Wed,  9 Dec 2026 09:43:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=j4DkF3hY
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EDCED1F0092B;
	Wed,  9 Dec 2026 09:43:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796809397;
	bh=oSsYXEoevlgvX9Z24zkiI7WL4Pg/y2Q2Uev86skZ1/0=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=j4DkF3hYCACApJpq9wsMBHwmYlh7hpTasTQf3PRUuHAslULqlGALblEOb8a9oXRa+
	 uzNED9BxROnLSSVhJ37afLdSLnSBA+sv78X9t7TcVJZAWwGn59IT595aWcDLdagaTz
	 RAsBvLw+vVspsxcGRaURAioM9k7PPwLpOX2l2Q+DX9omf7VDUWYMd3oR6Y4ovDuKoj
	 Fs2Y3jwZoem3CqYejuqJnbdbmt4atG/XZlaS3HkzPY+RJsUTS3pYX13Nb0K5/aSD9R
	 FZIodFuR3p4OyJMZ/9o2hbr34u46DXtoJ4aAglO2IrKyh3H7+aM5AvvZCarwzereI7
	 waxcTTViHEouQ==
Date: Wed, 9 Dec 2026 10:43:10 +0100
From: Lorenzo Pieralisi <lpieralisi@kernel.org>
To: "Rafael J. Wysocki (Intel)" <rafael@kernel.org>
Cc: Andy Shevchenko <andriy.shevchenko@linux.intel.com>,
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
Subject: Re: [PATCH RFC v2 0/9] ACPI: ARM64: Implement IRQ mapping probe
 deferral for static table devices
Message-ID: <axkirgQ_938Y48Kv@red-moon>
References: <20261130-acpi-static-table-irq-probe-defer-v2-0-7e854fe7aecd@kernel.org>
 <axMETGgCJy3ivXda@ashevche-desk.local>
 <CAJZ5v0ich6wdKr1+JjSLCXO9a5=tofSMbJwDyut+j4BiKBsosg@mail.gmail.com>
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
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <CAJZ5v0ich6wdKr1+JjSLCXO9a5=tofSMbJwDyut+j4BiKBsosg@mail.gmail.com>

On Fri, Dec 04, 2026 at 07:33:52PM +0100, Rafael J. Wysocki (Intel) wrote:
> On Fri, Dec 4, 2026 at 7:20 PM Andy Shevchenko
> <andriy.shevchenko@linux.intel.com> wrote:
> >
> > On Mon, Nov 30, 2026 at 09:54:32AM +0100, Lorenzo Pieralisi wrote:
> > > On ACPI ARM64 some platform devices (ie SMMUs, MPAM, MMIO MEM timer) are
> > > created when the respective static ACPI table (GTDT, IORT, MPAM) entries
> > > are parsed and the platform device resources, inclusive of their
> > > IRQ number are stashed in the platform device resources to be used by
> > > device drivers at probe time to retrieve the resource values.
> > >
> > > For IRQs, this works well as long as interrupt controller drivers
> > > managing IRQs for those devices are probed before the code creating
> > > the  IRQ mapping out of static table GSI numbers is run, in that the
> > > interrupt controller drivers create the IRQ domain that allow the actual
> > > IRQ mappings.
> > >
> > > So far, that's always been the case on ACPI ARM64 systems given that
> > > IRQs were routed to the GICv<5 interrupt controllers (wired and MSI)
> > > and those controllers drivers probe earlier than any code creating
> > > GSI mappings out of static ACPI table entries.
> > >
> > > With the advent of GICv5 - wired IRQs (former GICv3 SPIs) can be routed
> > > to a GICv5 IWB; the IWB is modelled as a device and its IRQ domain
> > > is created when the IWB driver probes - that might be later than
> > > the device drivers for platform devices created out of static ACPI tables
> > > probe, resulting in failures to map the IRQs because the IRQ domain is not
> > > registered yet so the IRQ mapping cannot be resolved.
> > >
> > > This RFC series aims at solving this issue and should be used as
> > > a starting point to build a solution and hopefully get some feedback.
> > >
> > > PATCH 4 is a fixlet, I included with the series since I noticed
> > > while updating the arch MEM MMIO timer driver.
> > >
> > > Herein below, some technical details behind the patchset decisions
> > > and questions to be addressed.
> > >
> > > ================
> > > Misc design info
> > > ================
> > >
> > > The main idea behind the patchset relies in augmenting the ACPI
> > > static fwnode with a structure backing to stash GSI number,
> > > trigger and polarity (and possibly its "name") so that the device drivers
> > > can retrieve their values in a uniform manner when the device drivers
> > > probe, the same way it is done on OF.
> > >
> > > I converted IORT table platform devices to provide an example of
> > > what it looks like and check whether that's the right direction of travel.
> > >
> > > A question I have about this approach is that resources for a given
> > > device are stored in separate data, struct resource for MMIO address
> > > space and ACPI static fwnode for GSI data.
> > >
> > > I decided to handle the arch MMIO timer conversion differently as
> > > a point solution. Converting the arch MMIO timer to ACPI static fwnodes
> > > would require creating an ACPI static fwnode per-frame and would
> > > complicate things for not much. Instead, I just stash the GSI
> > > number and properties in static data per frame (that exists already,
> > > struct arch_timer_mem_frame) at GTDT parse time that can be
> > > used by the driver later to map the GSI when the MMIO timer driver
> > > probes.
> > >
> > > acpi_register_gsi() was augmented to return -EPROBE_DEFER to handle
> > > a missing IRQ domain and therefore enabling probe deferral.
> > >
> > > The fwnode API was augmented as well so that device drivers can actually
> > > retrieve IRQ numbers using standard platform device APIs:
> > >
> > > platform_get_irq*()
> > >
> > > when the fwnode itself is an ACPI static fwnode value.
> > >
> > > I tested this on a GICv5 FVP model by re-routing MMIO timer and SMMUv3
> > > IRQs to an IWB and checking that IRQ mappings and probe deferral work.
> > >
> > > Feedback more than welcome.
> >
> > It doesn't look awful in my opinion. But claiming them ACPI static nodes seems
> > too premature. These are for IRQ so far, perhaps name them accordingly?
> 
> I agree.
> 
> Making it clear that this is IRQ-specific would help and there are
> some details to iron out, but overall it doesn't look horrible to me.

ACPI static fwnodes are already in the kernel representing static ACPI table
firmware objects, though they don't have a structure backing them yet but just
ops differentiating them; this set is introducing IRQ ops to add storage
for GSIs. It is IRQ specific in that it is adding IRQ specific infrastructure
for static fwnodes, not sure what I can do differently to make it more
IRQ-specific, rename static fwnodes to IRQ fwnodes ? It would not be
necessarily correct either IMO.

Further thoughts ?

Thanks,
Lorenzo
