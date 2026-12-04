Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.17
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796384154;
	b=c/gpHue5Re0G+2kAnfKoFxOqcNKERkdjR7blzaqaSWk5U4YePHwkPTC/r5k0jQLPbNew
	 1wlTfIdmZtzjs0sIiYbrUeKvO/jSNvG5RcKURneyj1oMTiN/JTKBg3zyR8oHn9kleziBQ
	 JwFBn3PCNqlK60bQ7UBgQcMKBYM9Tf6hSwdTZPIzp5cVpjKp/WaK1dSSCaKLfveE3JzN4
	 0gTrXo4h4jdHIdxcEu9PaiI8zmG0Kenn6RpI+XJ8ePsXBONcjkSiGdAS5sPhCe+DS0KqZ
	 FxrKHlnyqV20RkEYRFudC7o1LTwCFqL8IeLiIBtj9PBpOsGO86NgnMw5zANJR2Ukvdw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796384154;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:Organization;
	bh=G16iZg6MWI4r3Gcxtob8Y4bC0VLRK8kgqAccI+S5j+4=;
	b=piPyCojiIK8rw9Zf6kj98AFdlfZPWUXDTJcF32j1r0ul7EaF7hiENE9UHePdlbjC6GBN
	 J3Uf+gJPWznZK0PrkTw+dw4Oq/tP8DKcCTGSO+03x21h6c8PzmXYEdqUV1rIjbAVOj5yH
	 dZP54YoRT1w9vqfVfRQpZ0xs4Q32W/oF1vnC2SNUqIWIl4O+jub+FcsTcvfCCQVWm/uw8
	 rppsoktwo/D0QEOekrtZ31wdVLZmeiq+cFN32XqPcgekMUrP9dG4iBH+fDfU8NPLRYym6
	 NqS3ZhqEyGlwK1BtFSsNsq3aqWHoBqppppeMRzwIwDbSgkN/FyPUB+Os+hfBzo3KMLA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Fg4YV8g8;
	arc=none smtp.remote-ip=198.175.65.17
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D2891606A322;
	Fri,  4 Dec 2026 11:35:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D2891606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Fg4YV8g8
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796384153; x=1827920153;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=G16iZg6MWI4r3Gcxtob8Y4bC0VLRK8kgqAccI+S5j+4=;
  b=Fg4YV8g8M0m5tfJ1+mscyXY0KaY5gQUkbokPc9b6eUVELJX4hxvBbzjn
   TLz9cYUfsameIzBtOuEv8b92ufe97KriO41DRlrV+4AT0AgUnAo++CCxj
   nSOjkbGdyL9hC04EFkJZHXVe2JQU6cEMHCj3HnBr0vSvHiQL6r0N00ETB
   KN0Mf29sOiysSEfgX0gkHRZdXCxh4yhYUTZ4n7NiaHHYplfgZSMaUVDrb
   jCbf2lfJT2J83evUY8UHHGz1WNx2j/E+YEngRw7+Ypb7ioN6Ih5mXrqr/
   OSiwJ5COHqpdNLGn9OavUYetW5qrZOgthDlkBrsJInIEsNSu7afYT1EtX
   A==;
X-CSE-ConnectionGUID: qxSYumfZRCe4Bis9MvjiqA==
X-CSE-MsgGUID: gWdUAR5HRdiaKWfyfBxnWA==
X-IronPort-AV: E=McAfee;i="6800,10657,11985"; a="5374409"
X-IronPort-AV: E=Sophos;i="6.29,78,1794902400"; 
   d="scan'208";a="5374409"
Received: from fmviesa009.fm.intel.com ([10.60.135.149])
  by orvoesa109.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 04 Dec 2026 03:35:52 -0800
X-CSE-ConnectionGUID: jpV72N0PSsqLKjpihvBdyQ==
X-CSE-MsgGUID: U9rvxB4FSvO54MautiZJoQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,78,1794902400"; 
   d="scan'208";a="14223528"
Received: from alekseim-mobl.ger.corp.intel.com (HELO localhost) ([10.245.245.10])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 04 Dec 2026 03:35:49 -0800
Date: Fri, 4 Dec 2026 13:35:47 +0200
From: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
To: Lee Jones <lee@kernel.org>
Cc: Mika Westerberg <westeri@kernel.org>, Linus Walleij <linusw@kernel.org>,
	Bartosz Golaszewski <brgl@kernel.org>,
	Mathias Nyman <mathias.nyman@linux.intel.com>,
	linux-gpio@vger.kernel.org, linux-acpi@vger.kernel.org,
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH 02/10] gpiolib: acpi: Hold gpio_device reference in
 acpi_dev_gpio_irq_wake_get_by()
Message-ID: <axKlkxrjjDD509_s@ashevche-desk.local>
References: <20261203205606.3905705-1-lee@kernel.org>
 <20261203205606.3905705-3-lee@kernel.org>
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
In-Reply-To: <20261203205606.3905705-3-lee@kernel.org>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo

On Thu, Dec 03, 2026 at 08:55:00PM +0000, Lee Jones wrote:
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

Yep, it sounds possible scenario.

...

>  	for (i = 0, idx = 0; idx <= index; i++) {
>  		struct acpi_gpio_info info = {};
> +		struct gpio_device *gdev __free(gpio_device_put) = NULL;
>  		struct gpio_desc *desc;
>  
> -		/* Ignore -EPROBE_DEFER, it only matters if idx matches */
> -		desc = __acpi_find_gpio(fwnode, con_id, i, true, &info);
> +		scoped_guard(srcu, &gpio_devices_srcu) {
> +			/* Ignore -EPROBE_DEFER, it only matters if idx matches */
> +			desc = __acpi_find_gpio(fwnode, con_id, i, true, &info);
> +			if (!IS_ERR(desc))
> +				gdev = gpio_device_get(desc->gdev);
> +		}
>  		if (IS_ERR(desc) && PTR_ERR(desc) != -EPROBE_DEFER)
>  			return PTR_ERR(desc);

I would rewrite this as

		struct acpi_gpio_info info = {};
		struct gpio_desc *desc;

		struct gpio_device *gdev __free(gpio_device_put) = NULL;
		scoped_guard(srcu, &gpio_devices_srcu) {
			desc = __acpi_find_gpio(fwnode, con_id, i, true, &info);
			if (IS_ERR(desc)) {
				/* Ignore -EPROBE_DEFER, it only matters if idx matches */
				if (PTR_ERR(desc) != -EPROBE_DEFER)
					return PTR_ERR(desc);
			} else {
				gdev = gpio_device_get(desc->gdev);
			}
		}

-- 
With Best Regards,
Andy Shevchenko


