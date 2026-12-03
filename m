Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.19
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796294640;
	b=Fap/7ao9uJqROB8BYSrAPClolp2/DMx0T3FG9g3o5W2C+xcEhYVkKqPlf8V60b03+42X
	 QnvyxtmcZCvu6p3IvuRLnbcwWnBybXHg4y6MsqGS2UO0+M/FHJCF9gPkszIC+U8VjqaiS
	 71efQtQFkgfBjrVUiFmutkhwhcFkMYUpGERQRMiawSsK1WXjvVxH7c5YwwfdIskzcjE6b
	 FQ2+zP8ogB7UZuZSn0KC5ikjhD/Q16ckPr7e55eg82Zz6qmd+hDoWaURyedXvCwS1MQen
	 Jj9LU1YpiOYeQzW/jwsZFdg29HwvHK6UjxwT6cqULW1biAPtfxcBDOSy1XVcWnnmu9A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796294640;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:Organization;
	bh=Utc98cytKCGH0eDHLXOv/oWJKOkq4Q5TzUqh5Ey6U0w=;
	b=j3q68+Lq2oNcU404FnZtvIZZrLoS6+zfIcJxsAmZQysMXuXaKKC/XiVCePznpz82Xwhd
	 Me6XawQwh72A/0XlKItcVznUQ4WyFc1RyaWM5mfKDb2dSi5AjZ+wo18c9JjMMbqEv7YUe
	 ElnXSKTC0q+vVQDFUvM7e2UCaXrQtEcnaavMOFXtMGYpQxeDu8TmUDdkMG/eFeMyHWP1d
	 dcXiWBiKI1utj+wBWEz57rSHqf/o6z+BS5XpMDF78K5qinfmKl/S9PAyrI7rcFrx0K8VZ
	 v/PqtutSK0KDhDadmYho9ZZNW/YF9gDt+C/o6/i4E7xrnkWIO4UpIlhrfI6s10C9IcQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=WLBsxUZo;
	arc=none smtp.remote-ip=198.175.65.19
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.19])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ED20C606A322;
	Thu,  3 Dec 2026 10:43:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ED20C606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=WLBsxUZo
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796294640; x=1827830640;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=Utc98cytKCGH0eDHLXOv/oWJKOkq4Q5TzUqh5Ey6U0w=;
  b=WLBsxUZoj/WapexEEl25/jXOt/HzUBRhD5peBiIRCDWkS0j9JFhUcgMo
   2XzzcFtq5Mx1uaXxpslqCGi82TdmOSb6NnUuzMetJQc4FUhchKYYTIK8j
   hXjVurcvYe6At3e5l9cafYZ2H5C8i3vzELp5MMAk5Z23kF9aYP6A5pxHh
   eAflhjMlcp5/C6atiUqMXMmsm2CUU3ACZQH3ar1FAkcH/OSGX38ijDAaG
   93FVxhrHEi1p/rPcA9YCbGnCyoqp81q3hAnMFeL9jrxm4agd4g1GY2ioG
   3zIoH5jgSRAS9vJoUjgPszI2jG9TTvXG+xs+XczGL+2liIddYTj8Zjf6s
   A==;
X-CSE-ConnectionGUID: u+QrFemHSomMn63O+Rz0bg==
X-CSE-MsgGUID: tfZRpSS5TBerQ/4XKBPjlw==
X-IronPort-AV: E=McAfee;i="6800,10657,11984"; a="5329485"
X-IronPort-AV: E=Sophos;i="6.27,248,1787036400"; 
   d="scan'208";a="5329485"
Received: from fmviesa004.fm.intel.com ([10.60.135.144])
  by orvoesa111.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 03 Dec 2026 02:43:59 -0800
X-CSE-ConnectionGUID: i+qUsPIGTUizVe2qD/vH1A==
X-CSE-MsgGUID: rc7iATU1R0qbD4YNquA24A==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,248,1787036400"; 
   d="scan'208";a="13713923"
Received: from inaky-mobl1.amr.corp.intel.com (HELO localhost) ([10.245.244.115])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 03 Dec 2026 02:43:58 -0800
Date: Thu, 3 Dec 2026 12:43:55 +0200
From: Andy Shevchenko <andriy.shevchenko@intel.com>
To: Danny Kaehn <danny.kaehn@plexus.com>
Cc: "Rafael J. Wysocki" <rafael@kernel.org>, Len Brown <lenb@kernel.org>,
	linux-acpi@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH 2/2] Documentation: ACPI: Add Silicon Labs CP2112
 enumeration document
Message-ID: <axFH65u-XlxugiGf@ashevche-desk.local>
References: <20261201-cp2112-docs-v1-0-92156113ac84@plexus.com>
 <20261201-cp2112-docs-v1-2-92156113ac84@plexus.com>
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
In-Reply-To: <20261201-cp2112-docs-v1-2-92156113ac84@plexus.com>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo

On Tue, Dec 01, 2026 at 12:35:04PM -0600, Danny Kaehn wrote:
> The hid-cp2112 driver supports describing the CP2112 and its I2C and GPIO
> functions via ACPI, but there is no documentation of how the device is
> expected to be described.
> 
> Document that the CP2112 is described as a child of the USB port it is
> attached to, with child device nodes for its I2C controller (_ADR 0) and
> GPIO controller (_ADR 1), and that the I2C bus speed can be set with the
> "clock-frequency" property. Include an example ASL showing an LM75
> temperature sensor on the CP2112 I2C bus and a hog on a CP2112 GPIO.

Reviewed-by: Andy Shevchenko <andriy.shevchenko@intel.com>

> Link: https://lore.kernel.org/linux-input/autpMnQT8t0Ecu-m@ashevche-desk.local/

Drop this.

And thanks for this one! I always appreciate documentation and test cases updates.

...

> +
> +                        Device (TMP0)
> +                        {
> +                            Name (_HID, "PRP0001")
> +                            Name (_CRS, ResourceTemplate () {
> +                                I2cSerialBusV2 (0x48, ControllerInitiated,
> +                                                400000, AddressingMode7Bit,
> +                                                "\\_SB.PCI0.SE9.RHUB.CP2.I2C0")
> +                            })
> +                            Name (_DSD, Package () {
> +                                ToUUID ("daffd814-6eba-4d8c-8a91-bc9bbf4aa301"),
> +                                Package () {
> +                                    Package () { "compatible", "national,lm75" },
> +                                }
> +                            })
> +                        }

Not sure if we need this, but since there are not too many examples of how to
cook PRP0001 in the kernel, I'm fine with this additional piece.

-- 
With Best Regards,
Andy Shevchenko


