Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.13
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796744511;
	b=k06BQ8a+eVnnUEx0HKaCjf3GZTYM/KUimkFQJm8pbEI16IH0qlxGOCXtSDgQcMEZFcZw
	 dqBGCq0W5FgNIvZ5syyXk4Z9ja/wicIvuf7Q93xVjYDydKphdgFOzI8bRR9WThMO4yYY4
	 kTfYOhU8TwSdyRTlHA9eYD1ToWoee7VbMXNcLggnU2QTpUnCy1pRnd5D3gCw+MWw0kKca
	 1khstjQAk7i2nolQJPgCqycqFZI46xBD4+9RhImdPXsQd/vnDSkB+uSUj35KUdBskdX4W
	 /qxy40ibbOKtI+E/j/zxDC56/hxbWBHA0/97POMREaKfm95qtAta4MZYuG9uV0+K25w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796744511;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:Organization;
	bh=SkcLf7iIfe+eGyipVIUVA038M7w6yXGs19V4+B+s56I=;
	b=p1yVOcYJPfRjY0qG9Fk54eG4aviMwCqNkt6eIY18isu5STu2k6NNPEFTl9HC7lxP0xNK
	 5uvCFiP5xbhIX2adqJL0vdIk1HugdPQ9i5pa10GLXzJI8hnFmS6Ob7Slp2HcBvgK0TtIC
	 rdeVuYapYYnyZfxCLjshbXvDAWWlmH5+ieEa/+dPONaGLGAJLqAjcBDr47Yr0FfyS1E7I
	 KFTpHVH7eASbzJaUaeLhcbi6boY1XnglSaMnxIm77ar+IYudaGyWHjC2QhhDg8ReItjtC
	 e6wacZTngJrXX1rf3JfjwPR+sd/ce82wLPtfWaHvXc2WNRxJXVz8ScxIDo9QGG2V2Qw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=kYSDWGgR;
	arc=none smtp.remote-ip=192.198.163.13
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.13])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E1EC3606A32D;
	Tue,  8 Dec 2026 15:41:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E1EC3606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=kYSDWGgR
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796744511; x=1828280511;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=SkcLf7iIfe+eGyipVIUVA038M7w6yXGs19V4+B+s56I=;
  b=kYSDWGgR3cMsXDn8YPl9OiOuEozKbItZrA20bPLR8zGd3iG4XCPPOEEW
   btl01b4rCtKyb8/PIRhVjob/vuYRUP8GWCjd5WZ5CgQ7xZ07a+AVyT/6V
   cjUWA8wRNCCCd0o0TghASfThq6n4EH0jWi3Y+T7OVtbH37LfvXGroEzI6
   ZHSiHM53yp94go8d9F/+pyNgjB3l651gm4omSajzqbVoDixB7LC8XBT6c
   XYKuQMDkNLQIaVJTJg8hzqAWJoEYNHncfMnqMJ2Zvw/SfmZbHm7Jr5A8p
   GK9T24eI8virYdz3X3+3Fkqxe1ouu5DPQ+9HqozqiFSFqeuEesYyk6tDG
   g==;
X-CSE-ConnectionGUID: 8VKD4MrKS0+h2SOm38C3Aw==
X-CSE-MsgGUID: OLA3uMfmSdC3U3GG+UnA0w==
X-IronPort-AV: E=McAfee;i="6800,10657,11990"; a="5670407"
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="5670407"
Received: from fmviesa010.fm.intel.com ([10.60.135.150])
  by fmvoesa107.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 08 Dec 2026 07:41:50 -0800
X-CSE-ConnectionGUID: uBF6u7zBSzKhuEbp1weaCQ==
X-CSE-MsgGUID: ynK6CcGqSWWLcDqOchVytg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="15619174"
Received: from ettammin-mobl2.ger.corp.intel.com (HELO localhost) ([10.245.244.199])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 08 Dec 2026 07:41:48 -0800
Date: Tue, 8 Dec 2026 17:41:45 +0200
From: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
To: Lee Jones <lee@kernel.org>
Cc: Mika Westerberg <westeri@kernel.org>, Linus Walleij <linusw@kernel.org>,
	Bartosz Golaszewski <brgl@kernel.org>,
	Mathias Nyman <mathias.nyman@linux.intel.com>,
	linux-gpio@vger.kernel.org, linux-acpi@vger.kernel.org,
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH v2 2/9] gpiolib: acpi: Hold gpio_device reference in
 acpi_dev_gpio_irq_wake_get_by()
Message-ID: <axglOcjj3OVFMJNV@ashevche-desk.local>
References: <20261208143729.732005-1-lee@kernel.org>
 <20261208143729.732005-3-lee@kernel.org>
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
In-Reply-To: <20261208143729.732005-3-lee@kernel.org>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo

On Tue, Dec 08, 2026 at 02:36:22PM +0000, Lee Jones wrote:
> acpi_dev_gpio_irq_wake_get_by() obtains a descriptor from
> __acpi_find_gpio() without holding gpio_devices_srcu or acquiring a
> reference to desc->gdev.  Because acpi_get_gpiod() releases its
> gpio_device reference before returning, a concurrent GPIO controller
> unbind can free gdev and gdev->descs before gpiod_to_irq() and the
> subsequent descriptor configuration helpers run.
> 
> Expose gpio_devices_srcu internally within gpiolib, guard the
> __acpi_find_gpio() lookup with gpio_devices_srcu, and acquire a scoped
> gpio_device reference via gpio_device_get() before leaving the SRCU
> read-side critical section.

Reviewed-by: Andy Shevchenko <andriy.shevchenko@linux.intel.com>

-- 
With Best Regards,
Andy Shevchenko


