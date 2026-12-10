Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.9
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796918265;
	b=LEfJH9ANDgbBoyytCDFL7PfMDPfMaGkcRlRwsNqNJlME6TorYYQr7+4dOlfyj2sBMZ3o
	 /rd7fdF7eZLyr1vPTkRF1Ervn4xUWvlbr9TL3XQWaHGUg92/NK2B64kv1fd2DKHULsDuO
	 gAah8206MlU0DscQmaqNxJzo18Tio+JOeqLY+iKtKAuo8FTg3fFANORiYrGrNOS2Tu1GH
	 aYAsoDbHFGeDl99VA9NCBhS5YKcCUd3ewYPILZ6ZIBK+98iujdvM96uHt30cnx74zKSIH
	 m08BUtHlHWdzPXwigWcB/+hRhNeVEuoucPrY9blFMpI9jXdbqKvyTZubAVJdj3gcU3A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796918265;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:Organization;
	bh=BvcV0LOBk0FXChT4EY77SBHpDUO7iG2xS5/Xu0yE6/o=;
	b=ymIyyeXUB9zDFpxnt2AQt3zDjoxL8VTlpx+L/zJ3RFbSti+6rlSUnkHseDetE4Z/Gw93
	 UhUD33AWEyXo+/jOhEZKGqcGCWd0VpYoLI797mktN9waOVVmoqTGAZ2dwtOAlmRoUFiNX
	 JcfRXq60ws9tRPCjzUMg9Q8TLKzGNgc2QpTiN1nH7JjhA5g3lIrFmQy9mnwJaINWiVLaU
	 8UBr8lDS9m8Di9nPMdPNtMUDOSGuWzk6/t58MZnsCnbjDd8rgDKaasah/teUYHeMz6EGG
	 yKeM7wwbIjqYq4FXRfmCacwWb7lesAEKJRp1rGfSjaQRh+yI8dVqDG+qQLNCuZxI10A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=BBvFvUpE;
	arc=none smtp.remote-ip=198.175.65.9
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.9])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 16ECB606A31D;
	Thu, 10 Dec 2026 15:57:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 16ECB606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=BBvFvUpE
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796918266; x=1828454266;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=BvcV0LOBk0FXChT4EY77SBHpDUO7iG2xS5/Xu0yE6/o=;
  b=BBvFvUpE8R8+IMsZHozFIvYNFit7IMjH3CzheH7Jl/108tqi8xsrVsbP
   voToI8kxZHN2Owly705jRCvOFFuDRyUTcsbmqvhfLUGrgUryms7SReLtc
   FLtEGVYOWrFc8r0xVJiH1Av3AZFfniPa3vUayNGjHau95xK4PY1yFo/9Q
   qPDIzeoO2tToVCbzuLRwwLnomfLxcQ99Rr2i5WvDRetam7JL2UuAGj3C6
   ZcP5eFHz17l7Ch9MxraLHgYXgDT4RJa1enX1EUzwK4GnxpGs023IxeSZF
   menr43jKOOGoDoZaYr2i0li/rfUEw6RR9q+AJEJqntbbVTZCZcs5LMK7U
   g==;
X-CSE-ConnectionGUID: dRV0Bd/MR96/foBHknoq8w==
X-CSE-MsgGUID: 3PW9wq95Rmq8KQAxU5fkPw==
X-IronPort-AV: E=McAfee;i="6800,10657,11992"; a="5844166"
X-IronPort-AV: E=Sophos;i="6.29,90,1794902400"; 
   d="scan'208";a="5844166"
Received: from fmviesa011.fm.intel.com ([10.60.135.151])
  by orvoesa101.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 10 Dec 2026 07:57:45 -0800
X-CSE-ConnectionGUID: P6VGI+VSRG2UpB39s8ctiw==
X-CSE-MsgGUID: qyDDrEFmTpykDdk1M7/m0A==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,90,1794902400"; 
   d="scan'208";a="17340147"
Received: from alekseim-mobl.ger.corp.intel.com (HELO localhost) ([10.245.245.253])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 10 Dec 2026 07:57:41 -0800
Date: Thu, 10 Dec 2026 17:57:38 +0200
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
Subject: Re: [PATCH v18 4/6] ACPI: LPSS: extract shared LPSS private register
 context helpers
Message-ID: <axrL8hzGvc-15t3v@ashevche-desk.local>
References: <20261210001155.12001-1-fourdollars@debian.org>
 <20261210001155.12001-5-fourdollars@debian.org>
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
In-Reply-To: <20261210001155.12001-5-fourdollars@debian.org>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo

On Thu, Dec 10, 2026 at 08:11:53AM +0800, Shih-Yuan Lee wrote:
> Move the Intel Lynxpoint / Wildcat Point / Baytrail / Braswell LPSS
> private register reset definitions, register count, and save/restore
> helpers out of drivers/acpi/x86/lpss.c into a shared header
> include/linux/platform_data/x86/lpss.h.
> 
> This allows PCI-mode LPSS drivers such as spi-pxa2xx-pci to reuse the
> same reset deassertion and private register context save/restore logic
> across system sleep without duplicating the definitions or loops.

Why are the new helpers in the header? Use namespaced exports and keep those
functions hidden. What you will need is stubs for then the LPSS is not
compiled (in).

-- 
With Best Regards,
Andy Shevchenko


