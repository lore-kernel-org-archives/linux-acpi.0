Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.10
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797246402;
	b=28c33Oo1HjRaO4pwUNBSH6jjOARxl+ZeIiJWeCkE+w7nhXe5uHX0wCYA/2cenn7dSHY7
	 QU4bpxj25up74bfqYfm4NC+bsRo3xM/lwF9ENRfug2WISgMTYc5FYoxhpntNFeq9znfIb
	 KTAXxj+Sndl74wfss+xiTJW++kxCqh0BpsiI58RynBsq004KdnKVmt4odG4Z7/3/ne+3D
	 1qsy05FoYUsUDmh8WQ2dvo1mHysy2d/ATdpNihFOsbSxLefUbNnb9Gw29PDctFYPMnXa2
	 WGEaQkMm3+2OsI7muzeJppYwQXpUMJ2IsN+VrcpZ/8CPjHAWxxPGTeL1BhPFPyg9urg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797246402;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:Organization;
	bh=p355zg5dXvGhSXwnTxdahs86wZnpfzq/lUH4PhX8fzU=;
	b=vIkd1n9HeuTR09dy73sdmHcl1/4NkLtaBIUuK/rc78y9P6AlBkdJZoyqZEqKBf0kP9nW
	 vuaj//I0Z1I8nsCzFCcSBAFcJwYzidEqDVi/gpau3zwAVk/Zo7kIl7XcnE/pN4SyduCzQ
	 BZhlN4R4IMHzdRCYrR4EpakNEImVcZw2KRGAZ4at/ueK5MbLROdQwjQuxLrh2NuCkVIuJ
	 ++nPmaonRFAMInFLuTKEQIkBAPzzxExoJHWDSgswjSx+jaT3XOCmQ3W564SKZIoJVRuAr
	 zZQzk0RiWz4fcdWnCz/j9BXN/Klurkbg63+Mf4iwYzYH5wMWu0odp2xPzcwf0S6VEig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=IAbfMdvH;
	arc=none smtp.remote-ip=192.198.163.10
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.10])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF6E5606A31D;
	Mon, 14 Dec 2026 11:06:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BF6E5606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=IAbfMdvH
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797246402; x=1828782402;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=p355zg5dXvGhSXwnTxdahs86wZnpfzq/lUH4PhX8fzU=;
  b=IAbfMdvHFLeMhnR01vWEfYsaImORL7wjTmij05n+zccGZdhy39R9QPa3
   206Cm+K684iCyoa3tLuSEBXl/4z+e4mG5+ZY1L/nZMBFDV+vpCtEI1qhj
   CMsNvjmwTfPszwPmhVSxll+8fUvX5IMGXhnb9I9URz10H7VoYkZRn1kgZ
   IhXfUL/WxikYY7XwnWygTbkwydTSSnSwE8rRtGEsO3Yr5bJnREYpBnEt7
   tsQwDEbjH6BoU2ZJxf1xctqvBkvWKvmnProbdRcOXjig8p7Rqlirr/hit
   BV0+FHF5Cs3glEcMRZhCG28OVaruTSy+sh4UE80cbXzjWov23j36nQ+aO
   Q==;
X-CSE-ConnectionGUID: Nti3TlgfS2Kkh0Nt7yyigw==
X-CSE-MsgGUID: UbXuvFJuSdikd5nad/A6YQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11995"; a="6154876"
X-IronPort-AV: E=Sophos;i="6.29,98,1794902400"; 
   d="scan'208";a="6154876"
Received: from orviesa007.jf.intel.com ([10.64.159.147])
  by fmvoesa104.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 14 Dec 2026 03:06:41 -0800
X-CSE-ConnectionGUID: WFgGklW2S0+bJ1Xn0oBiJg==
X-CSE-MsgGUID: S+FYd4fAS1OTW9FcWzFdVQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,98,1794902400"; 
   d="scan'208";a="16618487"
Received: from conormcd-mobl2.ger.corp.intel.com (HELO localhost) ([10.245.245.206])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 14 Dec 2026 03:06:39 -0800
Date: Mon, 14 Dec 2026 13:06:36 +0200
From: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
To: Lee Jones <lee@kernel.org>
Cc: Mika Westerberg <westeri@kernel.org>, Linus Walleij <linusw@kernel.org>,
	Bartosz Golaszewski <brgl@kernel.org>,
	Mathias Nyman <mathias.nyman@linux.intel.com>,
	linux-gpio@vger.kernel.org, linux-acpi@vger.kernel.org,
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH v3 2/9] gpiolib: acpi: Hold gpio_device reference in
 acpi_dev_gpio_irq_wake_get_by()
Message-ID: <ax_NvN8KPaMSS1lQ@ashevche-desk.local>
References: <20261213164134.3360665-1-lee@kernel.org>
 <20261213164134.3360665-3-lee@kernel.org>
 <ax_HK_ojbaaqByW8@ashevche-desk.local>
 <20261214104739.GC4353@kernel.org>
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
In-Reply-To: <20261214104739.GC4353@kernel.org>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo

On Mon, Dec 14, 2026 at 10:47:39AM +0000, Lee Jones wrote:
> On Mon, 14 Dec 2026, Andy Shevchenko wrote:
> > On Sun, Dec 13, 2026 at 04:40:29PM +0000, Lee Jones wrote:
> > > acpi_dev_gpio_irq_wake_get_by() obtains a descriptor from
> > > __acpi_find_gpio() without holding gpio_devices_srcu or acquiring a
> > > reference to desc->gdev.  Because acpi_get_gpiod() releases its
> > > gpio_device reference before returning, a concurrent GPIO controller
> > > unbind can free gdev and gdev->descs before gpiod_to_irq() and the
> > > subsequent descriptor configuration helpers run.
> > > 
> > > Expose gpio_devices_srcu internally within gpiolib, guard the
> > > __acpi_find_gpio() lookup with gpio_devices_srcu, and acquire a scoped
> > > gpio_device reference via gpio_device_get() before leaving the SRCU
> > > read-side critical section.
> > 
> > Hadn't I given a tag?
> 
> Yes, you had.  Sorry Andy, I missed it.
> 
> Would you be kind enough to add it again, so b4 can pick it up please?

`b4` is able to pick from previous series, no need to repeat, but
Reviewed-by: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
for everybody's convenience.

OTOH, if Bart gives his tag, I can supply it via my tree.

-- 
With Best Regards,
Andy Shevchenko


