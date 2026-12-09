Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.14
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796814855;
	b=CPDmMeds9j5zvnyLWCctjPwaArt2dqWZ4XiFeY4D59GH8NqLgT9Mflh9+26eEK5LF2r4
	 8STmBHENy9RhXgTZucUAuj3X2HUtK+BWDVyd4lSZSrWlFpYofoag5oVUDzx23WB7LN6Fl
	 +ik+C1Is7JxZ7yWP54yKRIiH7voQuL7wmQvKlzSDITDLT2kvfgLHNQm1MG4S5eiwIt62h
	 yH6zDbp6hoigO3MfYBv1iBNIpIF6+OEYMy5Nhh1kt6a9slDJhP/ONYuaDLDoh2TtN9dAh
	 axiYOGJv6Av1ylTUuDl4HhjDrcT3MYjiP8VukdWgPyX3biM9dbz7RQa0YtZ1/CRRBiw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796814855;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:Organization;
	bh=9NGPKXxUvhfKlPVBZi7wyRvoPR9nhTSKJi1xu9i7M1w=;
	b=qQI45ajxSJIqzw4d1yBSu0cq5vCa6rURzpuriH/m36oYxlLS1Fnez4KcgC2RgnOPuP9N
	 VIOAD9DWuXxAQcRd18yti3WO5X2NT3dFXThygsINmGKQnxJd4lb46QoEnV9sc0xzcyFHX
	 B7D7xI/l05jjTZuBRd+FIclkw4C1YPKbaHGBqQVppO12b8vij2zjA9+LHYrhZjpHgE+Ql
	 nTFccFiITtea/CCeuOi2SXl2GYsSncuutUJ6fACK27GLRz8F/7OTjEG/7QJEGemOlgGIW
	 zV80zbaehiYrrfnvqSoYlPGNhwuoxLvVcBvJbdtZcdk6z7v8x5+8Rztqp2213W0LaEQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=L41R2TTN;
	arc=none smtp.remote-ip=192.198.163.14
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.14])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D49E2606A32D;
	Wed,  9 Dec 2026 11:14:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D49E2606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=L41R2TTN
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796814855; x=1828350855;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=9NGPKXxUvhfKlPVBZi7wyRvoPR9nhTSKJi1xu9i7M1w=;
  b=L41R2TTN3sY3GiLi7OuNv7sT2ZjqPeLUMUHdS7BOKeIsiusytu/xYMyy
   sOPFfTy1TeqiH+jBw7lH+T+0nb5MOTpFOnRRgz3HIrfK/lW8wM1GSRRuM
   8PoT77nwxyTr3utd/vOKgwr9GJH8LJShfjPfvqnYcmdNzDX3Hc9n0AlDV
   vh50vDcy+2h6I2+Xw8LeSHOWHhso+ez6iSzlUJLzxjzEt3AaRgP14d7uW
   5SMKhakMoYClEHGxAfg2yQOdSDpevuSEx1WHegkcOxOSi4XxsuuV5etSo
   JjawW5g7pZp+S7uq3LIJw/V0fABKz686NG6ame4HamlvcyYog0KZB2p7i
   g==;
X-CSE-ConnectionGUID: 2H2u7BMBSC6aAPzfIseTHg==
X-CSE-MsgGUID: TmJ7FT6BQAicnlFevCB4wg==
X-IronPort-AV: E=McAfee;i="6800,10657,11990"; a="5764190"
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="5764190"
Received: from fmviesa010.fm.intel.com ([10.60.135.150])
  by fmvoesa108.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 09 Dec 2026 03:14:14 -0800
X-CSE-ConnectionGUID: ZkcTvK4wRI2HP0754PpM8w==
X-CSE-MsgGUID: B40GhPLJRNeES6DKDlBy9g==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="15843647"
Received: from pgcooper-mobl3.ger.corp.intel.com (HELO localhost) ([10.245.245.67])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 09 Dec 2026 03:14:10 -0800
Date: Wed, 9 Dec 2026 13:14:07 +0200
From: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
To: Lorenzo Pieralisi <lpieralisi@kernel.org>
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
Message-ID: <axk3_9xffzGkqBn_@ashevche-desk.local>
References: <20261130-acpi-static-table-irq-probe-defer-v2-0-7e854fe7aecd@kernel.org>
 <20261130-acpi-static-table-irq-probe-defer-v2-5-7e854fe7aecd@kernel.org>
 <axMDsQTXprYMTO7e@ashevche-desk.local>
 <axkeKlWUmWW3LOeC@red-moon>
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
In-Reply-To: <axkeKlWUmWW3LOeC@red-moon>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo

On Wed, Dec 09, 2026 at 10:23:54AM +0100, Lorenzo Pieralisi wrote:
> On Fri, Dec 04, 2026 at 08:17:21PM +0200, Andy Shevchenko wrote:
> > On Mon, Nov 30, 2026 at 09:54:37AM +0100, Lorenzo Pieralisi wrote:

...

> > > +#ifdef CONFIG_ACPI
> > > +static int arch_timer_mmio_map_gsi(struct platform_device *pdev, u32 gsi,
> > > +				   u32 flags, int *irq)
> > > +{
> > > +	int trigger, polarity, ret;
> > > +
> > > +	if (!gsi || *irq)
> > > +		return 0;
> > > +
> > > +	trigger = (flags & ACPI_GTDT_INTERRUPT_MODE) ? ACPI_EDGE_SENSITIVE
> > > +						     : ACPI_LEVEL_SENSITIVE;
> > > +	polarity = (flags & ACPI_GTDT_INTERRUPT_POLARITY) ? ACPI_ACTIVE_LOW
> > > +							  : ACPI_ACTIVE_HIGH;
> > > +
> > > +	ret = acpi_register_gsi(&pdev->dev, gsi, trigger, polarity);
> > > +	if (ret < 0)
> > > +		return ret;
> > > +
> > > +	*irq = ret;
> > > +
> > > +	return 0;
> > > +}
> > 
> > This is almost a dup of map_gt_gsi(). Can you deduplicate?
> 
> Do you mean make it global ? I can do that though it will require a
> !CONFIG_ACPI stub as well - not sure it will clean things up much.

Yes, make it available for your code and the existing users.

> First I'd like to know whether I should move the MMIO timer to the
> fwnode approach, which would remove the need for this GSI mapping
> completely in this compilation unit.

Okay, but if you still need it, make sure it's only a single implementation.

-- 
With Best Regards,
Andy Shevchenko


