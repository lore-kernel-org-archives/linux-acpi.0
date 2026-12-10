Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.9
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796918069;
	b=TOwHI+s+rBlbpFUVcwWEbdtdOlsQOwpwkQcOi+aSg0xzjVNB/bcKJZnfBkjcjnuvJmDw
	 fo0dE1XNd8yWKu/amSarQ6uqcvuCA+45dS4KkfwWVRmMT3GyhZMKmsNjyCt5EjGwAZJz7
	 MZtnlHLGgQyjJFicwVDAJ9BY+k7lIw2GdjJnEOFN68FExHA61WCtyhGGnVgmB2rUJBW7W
	 yLdN5Yr81Z/ELT3oHBMmz54FM/HcntPCQDPuLpoBZ56jLRiv0inybR0P5cCniGa/MtFZ0
	 ikzFGu1zeaFXoLle4FwpSydjMgGOBBIQty7xgbwtEZ4FppAXe/n/PfewDTUynwUOuxA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796918069;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:Content-Transfer-Encoding:In-Reply-To:
	 Organization;
	bh=CJr1ORsfmMeE0oS6yab8qyOAjSj6h0eE/UIw5+XTspU=;
	b=WACrBHsL7kmqraXU4MMVnG55T1cZrOz8lwv0JrZZ1XyQfvWvwbk1rETGPxVrMkSah9lg
	 Q1IGj4ndPVcReNrer4mj3XRwdA7zd93147V7s7BRDLO0r/17Hfv5lfgRyx5A9BQrmTnDn
	 zRhefyxhCMPWvK+0KfX9LafsFpbo1rvxSRbdDdCppdikf3yZ9/t9UNvLZ8N+WhGnk6yHO
	 79q2LyVbteRbY8eEV+c6TF3FOmX0BeGYVHUq/u6v3bXikHYMTnNUZguXubzHgk5dV4tga
	 tomrYAB0N/exFhz5MBai/4mLUHYbSfHuMrD/3RduCvg8a1kiaCxxGBsQ6nNrV0cpzrg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=S20X4Jbx;
	arc=none smtp.remote-ip=198.175.65.9
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.9])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 998C5606A31A;
	Thu, 10 Dec 2026 15:54:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 998C5606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=S20X4Jbx
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796918069; x=1828454069;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:content-transfer-encoding:in-reply-to;
  bh=CJr1ORsfmMeE0oS6yab8qyOAjSj6h0eE/UIw5+XTspU=;
  b=S20X4JbxSllssbg91uyQ1Xz/ulMdcKxc9R9eWEcG4kCOEw/boCvfmGLx
   OkJ0vlzofhiSXOUlS/XQVSObedUap6w1jRakj6lIO3lXPz8FkKMWcSns8
   pGZNIyadwOE+4yNFkwJIAspCOw9uuBax4pyIIXdcGyZpV6WHE6rPTIoyX
   15UN6sadjxvGV/wG11ia4cCjpBUHHgBnxg/Znv1eqWJsIWIV77sAQEHhA
   oQR6e2R7EnlQbc2Ww/T4ykfswl0LNcdVyii4vWv3cmNvN73ER/7KYCqCZ
   XK20KcNtnto3U0jYOrEzBkBGBMidzRXk60B5kMRvp3V8nLu+KtSZt8tex
   Q==;
X-CSE-ConnectionGUID: WyZ38/SfRbauPbu31CgaGg==
X-CSE-MsgGUID: 79BZ8O5tRO2akfduKW86JA==
X-IronPort-AV: E=McAfee;i="6800,10657,11992"; a="5843676"
X-IronPort-AV: E=Sophos;i="6.29,90,1794902400"; 
   d="scan'208";a="5843676"
Received: from fmviesa007.fm.intel.com ([10.60.135.147])
  by orvoesa101.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 10 Dec 2026 07:54:28 -0800
X-CSE-ConnectionGUID: +4pNS61ASGafdhZjVEX/1w==
X-CSE-MsgGUID: UxrrNbIUTvKJPdF7B//krg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,90,1794902400"; 
   d="scan'208";a="15721942"
Received: from alekseim-mobl.ger.corp.intel.com (HELO localhost) ([10.245.245.253])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 10 Dec 2026 07:54:25 -0800
Date: Thu, 10 Dec 2026 17:54:22 +0200
From: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
To: Shih-Yuan Lee <fourdollars@debian.org>
Cc: Mark Brown <broonie@kernel.org>,
	Mika Westerberg <mika.westerberg@linux.intel.com>,
	"Rafael J. Wysocki" <rafael@kernel.org>,
	Len Brown <lenb@kernel.org>, Hans de Goede <hansg@kernel.org>,
	Ilpo =?iso-8859-1?Q?J=E4rvinen?= <ilpo.jarvinen@linux.intel.com>,
	Daniel Mack <daniel@zonque.org>,
	Haojian Zhuang <haojian.zhuang@gmail.com>,
	Robert Jarzmik <robert.jarzmik@free.fr>,
	Lukas Wunner <lukas@wunner.de>, linux-spi@vger.kernel.org,
	linux-acpi@vger.kernel.org, platform-driver-x86@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v18 2/6] spi: pxa2xx: acquire active PM runtime reference
 in interrupt handler
Message-ID: <axrLLqlKL-j7HeS-@ashevche-desk.local>
References: <20261210001155.12001-1-fourdollars@debian.org>
 <20261210001155.12001-3-fourdollars@debian.org>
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
In-Reply-To: <20261210001155.12001-3-fourdollars@debian.org>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo

On Thu, Dec 10, 2026 at 08:11:51AM +0800, Shih-Yuan Lee wrote:
> On a shared interrupt line, ssp_int() can be invoked while the SPI
> controller is suspended or transitioning power states. Checking
> pm_runtime_suspended() without acquiring a reference before accessing
> MMIO registers is not atomic: another thread executing runtime suspend
> can drop the last reference and gate the clock immediately after the
> check passes. Accessing unclocked registers then leads to PCIe
> Completion Timeouts and system hangs.
> 
> In addition, request_irq() is called in pxa2xx_spi_probe() before the
> clock is enabled, controller registers are initialized, and driver data
> is attached, allowing shared interrupts to fire against partially
> configured hardware.
> 
> Ensure the interrupt handler runs only when the hardware is clocked and
> active:
> 1. Call pm_runtime_get_if_active(dev) in ssp_int() to atomically check
>    that the device is active and acquire a PM runtime reference. When
>    CONFIG_PM is enabled and the device is not active (return value 0) or
>    runtime PM is disabled (return value -EINVAL, e.g. during system
>    sleep), return IRQ_NONE immediately without touching MMIO registers.
>    When CONFIG_PM is disabled, proceed with servicing the interrupt.
> 2. On exit, if an active PM reference was acquired (> 0), release it
>    via pm_runtime_put_autosuspend() when an interrupt was handled
>    (IRQ_HANDLED) to preserve the autosuspend delay, or via
>    pm_runtime_put() on IRQ_NONE to avoid refreshing the autosuspend
>    timer on foreign interrupts.
> 3. In pxa2xx_spi_probe(), attach driver data with dev_set_drvdata() and
>    move request_irq() after the clock is enabled and hardware registers
>    are initialized, right before spi_register_controller(), ensuring
>    driver data is available to runtime PM callbacks and no interrupt can
>    run against unconfigured hardware. Update error unwinding to match
>    the strict LIFO order.

It looks ugly. Just split the current IRQ handler to a body of it and wrap in
the new function (with old name) the PM handling. Actually, you can split the
helper first as we have already PM handling, but that handling is not fully
correct. That's what this patch tries to achieve — to fix it.

TL;DR: Split this to two:
- split out body of the handler to a new function
- amend PM handling

-- 
With Best Regards,
Andy Shevchenko


