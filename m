Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.19
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796641585;
	b=spxfsBGQOAd8EPjWkFbwp7f/QNSo2/K+dcjLR3Trtf7OxvXeJkeDidb1luemUWpv6J3W
	 K6V6ml0+o8Rn5p/UBVuu1I1NgcxtniuDP7DFd6OhNhGt1c1yCqBpUQ9fTDfLfVQJ7S+cb
	 P7n727rBsZ+H8g+gTjmJMP0/V861zz4WlGPIsUfS1jrDJeCKcdiyY37hToJwGCQdeXhde
	 Dw8J5EQ/cUvH90VQo9WbSuAqpT5ME0KsgOmrYQIOOXBl+/WTRVQNCmpAKEXY5vZctzlOE
	 di96XjBd88ZH97tJ820r0nXjbjfDrtU9bv2OLcukwUHKYJAN2UQzUKjlc/0f84c9A2A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796641585;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:Organization;
	bh=+ya+F18GTI7tL4KMvCNqOXbfhA5Y3Qbsc8u3hrpwck4=;
	b=UAwHEhlHI0KjSQmDYzWz4PY9qABhT4QhhSdCU00bpYfUP3Bk27cnwdau4K3d8VuhKBgQ
	 d56IWp27MSlN/4nmyagPWr2ZpmSlSu3aOuvy2IC5tz6XIEYb636qG1M2rv90YD2KZpFs2
	 rgRcy00Ytp/3+2lsfZjYolQ8kopnwGvY3bGiuYmB9VrVG1XgM2FXL6d/02w9WSm94Ar4U
	 wtEJlLa0cCMFKsFPVtt5djlCXoG5a46oWYNPe1ReVJ4m8gpQQ+mxeK9VP5DBQKziIUmCe
	 dfhPBZT7wjHV1Cpp3d2tpxntz5Bg4YfejOmCSw64Zj866cCmZcTUgnAntjZknkhxcKQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=JGHUlesL;
	arc=none smtp.remote-ip=198.175.65.19
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.19])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1F44E606A31D;
	Mon,  7 Dec 2026 11:06:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1F44E606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=JGHUlesL
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796641585; x=1828177585;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=+ya+F18GTI7tL4KMvCNqOXbfhA5Y3Qbsc8u3hrpwck4=;
  b=JGHUlesLLV81MtZsNYr3Tz5Jjh8HesJ6TPzYN0F1U58QItzsuj8AUw/x
   pe/DxLJKNbNIktMirvU9AQxsCO7f8eJUgcdXfuvAqE/2JNBJ7D9Wl2GUT
   YG8d7Zp6yRUHUP0nBtBmx0LX698mbwOgXsQ1VZkc7rqidSYHph1dQZJW0
   zIo23CgiZ7CQ52OMYez4GD3IWxgFDd9em6BzN/wYLx8sGJrSZ6ujjtTt6
   r8PAF2KpqwA1lx+3gehXcKQFQNJ8El5ghQq/l+fclyHoqry3oKX3iVRuj
   F3rJoM+Za4V6M7946XRQU1VicX6TVPTpGMNLUb+KE20Q+1oIhXEVHnVsy
   A==;
X-CSE-ConnectionGUID: urDGS7irRCaaW0Kn18fX/A==
X-CSE-MsgGUID: Qq3nq5VjTWmNFQSxxb1HFA==
X-IronPort-AV: E=McAfee;i="6800,10657,11988"; a="5623730"
X-IronPort-AV: E=Sophos;i="6.29,83,1794902400"; 
   d="scan'208";a="5623730"
Received: from orviesa005.jf.intel.com ([10.64.159.145])
  by orvoesa111.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 07 Dec 2026 03:06:25 -0800
X-CSE-ConnectionGUID: mf9nRWJRT9Gk/oYYAU7TUw==
X-CSE-MsgGUID: nr76gHFmSsuHLAmc/yIGpw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,83,1794902400"; 
   d="scan'208";a="14482636"
Received: from carterle-desk.ger.corp.intel.com (HELO localhost) ([10.245.245.251])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 07 Dec 2026 03:06:22 -0800
Date: Mon, 7 Dec 2026 13:06:20 +0200
From: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
To: Lee Jones <lee@kernel.org>
Cc: Mika Westerberg <westeri@kernel.org>, Linus Walleij <linusw@kernel.org>,
	Bartosz Golaszewski <brgl@kernel.org>,
	Mathias Nyman <mathias.nyman@linux.intel.com>,
	linux-gpio@vger.kernel.org, linux-acpi@vger.kernel.org,
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH 02/10] gpiolib: acpi: Hold gpio_device reference in
 acpi_dev_gpio_irq_wake_get_by()
Message-ID: <axaTLPTNHejbcBn5@ashevche-desk.local>
References: <20261203205606.3905705-1-lee@kernel.org>
 <20261203205606.3905705-3-lee@kernel.org>
 <axKlkxrjjDD509_s@ashevche-desk.local>
 <20261207103504.GD12361@kernel.org>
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
In-Reply-To: <20261207103504.GD12361@kernel.org>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo

On Mon, Dec 07, 2026 at 10:35:04AM +0000, Lee Jones wrote:
> On Fri, 04 Dec 2026, Andy Shevchenko wrote:
> > On Thu, Dec 03, 2026 at 08:55:00PM +0000, Lee Jones wrote:

...

> > >  	for (i = 0, idx = 0; idx <= index; i++) {
> > >  		struct acpi_gpio_info info = {};
> > > +		struct gpio_device *gdev __free(gpio_device_put) = NULL;
> > >  		struct gpio_desc *desc;
> > >  
> > > -		/* Ignore -EPROBE_DEFER, it only matters if idx matches */
> > > -		desc = __acpi_find_gpio(fwnode, con_id, i, true, &info);
> > > +		scoped_guard(srcu, &gpio_devices_srcu) {
> > > +			/* Ignore -EPROBE_DEFER, it only matters if idx matches */
> > > +			desc = __acpi_find_gpio(fwnode, con_id, i, true, &info);
> > > +			if (!IS_ERR(desc))
> > > +				gdev = gpio_device_get(desc->gdev);
> > > +		}
> > >  		if (IS_ERR(desc) && PTR_ERR(desc) != -EPROBE_DEFER)
> > >  			return PTR_ERR(desc);
> > 
> > I would rewrite this as
> > 
> > 		struct acpi_gpio_info info = {};
> > 		struct gpio_desc *desc;
> > 
> > 		struct gpio_device *gdev __free(gpio_device_put) = NULL;
> > 		scoped_guard(srcu, &gpio_devices_srcu) {
> > 			desc = __acpi_find_gpio(fwnode, con_id, i, true, &info);
> > 			if (IS_ERR(desc)) {
> > 				/* Ignore -EPROBE_DEFER, it only matters if idx matches */
> > 				if (PTR_ERR(desc) != -EPROBE_DEFER)
> > 					return PTR_ERR(desc);
> > 			} else {
> > 				gdev = gpio_device_get(desc->gdev);
> > 			}
> > 		}
> 
> This is just a re-jig, right?  No functional changes?

I hope so, but if you can check on your side, would be great!
Basically the check is moved inside the scoped_guard() which
makes no difference followed by deduplication.

-- 
With Best Regards,
Andy Shevchenko


