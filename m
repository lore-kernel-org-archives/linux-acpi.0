Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.12
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796294317;
	b=rcMx8rd35lMtKUMj0Ah9CEfG2dSXT3DvWFBcR237tP/uKvDpCEep+rrjb6XPWCCNCBet
	 MSexZu5JaFfXRDqUdbNoaPKEZXFV7ZRza+vPgCAr+/8FFMNDj/R+c0Sy3pd7WyePSmEM6
	 UtJ0kyQm/1uI7XcsC+iBeSElRAr3sJAsmhTseqsSa9++256bTyjAsoUxI7QqSxNTCKL00
	 u2zr4xdDQ/2jz22KvS0oBGtQaoNQSUAZXwsS1Hl2sJAfk0O99p5tUp22xJYfWZGBvILQ3
	 SjbkGJXntVcQC2cOZeMzu0Dg7tIzqYRo88A+RBBgLIilimO2tEfiemNfZMoXbSFXp+A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796294317;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:Organization;
	bh=GfPBbFVXqwlKs3vPPsKMNoD7fo+DpIxe9JIaD34nS5U=;
	b=OHuya7eBaORgdoDHIsMsiCQHT6SuWmdfsMjP7fhZgXNubCEPEsZ9AtAhKf5siguUMRxE
	 2WYnNs8Fo1VrNGSg2xcQS6aZT8GGqo2fLRRun18D8tn/6cHiI+jZcv+B3tOYlywGS2a6N
	 moE8zrhNTbj36D8b265W1rj6ofi1xLj4DBeIy04IIlSwEjayR799ABqrh96Ih7L2tFant
	 1tspQzeUDACTs2fc+oDWTQTzUvfUiEtgphfxr5aEVHu7ptaexvuEo9n1iOP74g61JVhtp
	 aCgz/gK3u2xBBG6ywzbr6BAt871pvg6exFFTg2ulkpGm0h7wd3BOQR95UD0CJeT0N4g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=azTZCvXx;
	arc=none smtp.remote-ip=192.198.163.12
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.12])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A974E606A322;
	Thu,  3 Dec 2026 10:38:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A974E606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=azTZCvXx
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796294316; x=1827830316;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=GfPBbFVXqwlKs3vPPsKMNoD7fo+DpIxe9JIaD34nS5U=;
  b=azTZCvXx88SvEGPrm+4vDNAcZVaQD+Akw4Qt2z5YLT9puslIfhrn/aCr
   W+TvsagqFimAGPk+M6JwP3Lkzi9LuprgNdvcX7jhMJv1XYM7mtEd+P24q
   7VYtqPMVxjuQraLuxxtFHZvOegZG022FZBBiXClxyl25KZo4qoYSPLTua
   oCI4lf0PTx8v+yOg4voSwoDwJaX/rmeXvehWPDvySoNBdpeLxechvebrb
   VQI7ZmaBTxKcCAdY/U4jdKVytGiPEXhMqzrN3X6wu7sQleGka52DxCVum
   IvwZqRbf6dw0ljlpyQxqvTQGWOlzzdYbd2qsdJ5dIwOecT1EppEYdPeGa
   A==;
X-CSE-ConnectionGUID: WeW5bFb9S4WGi2yutADXWg==
X-CSE-MsgGUID: f2JhobabRfuILbXK9jWRUw==
X-IronPort-AV: E=McAfee;i="6800,10657,11984"; a="5151982"
X-IronPort-AV: E=Sophos;i="6.27,248,1787036400"; 
   d="scan'208";a="5151982"
Received: from fmviesa008.fm.intel.com ([10.60.135.148])
  by fmvoesa106.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 03 Dec 2026 02:38:36 -0800
X-CSE-ConnectionGUID: p1UropXfQQuecYypZ01tZQ==
X-CSE-MsgGUID: fcuoGsv9SUmSZOS68FGyKQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,248,1787036400"; 
   d="scan'208";a="13913601"
Received: from inaky-mobl1.amr.corp.intel.com (HELO localhost) ([10.245.244.115])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 03 Dec 2026 02:38:34 -0800
Date: Thu, 3 Dec 2026 12:38:32 +0200
From: Andy Shevchenko <andriy.shevchenko@intel.com>
To: Danny Kaehn <danny.kaehn@plexus.com>
Cc: "Rafael J. Wysocki" <rafael@kernel.org>, Len Brown <lenb@kernel.org>,
	linux-acpi@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH 1/2] Documentation: ACPI: Move i2c-muxes to i2c/
 subdirectory
Message-ID: <axFGqPWO2Nwa7YsK@ashevche-desk.local>
References: <20261201-cp2112-docs-v1-0-92156113ac84@plexus.com>
 <20261201-cp2112-docs-v1-1-92156113ac84@plexus.com>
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
In-Reply-To: <20261201-cp2112-docs-v1-1-92156113ac84@plexus.com>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo

On Tue, Dec 01, 2026 at 12:35:03PM -0600, Danny Kaehn wrote:
> Move the ACPI I2C muxes document into a new i2c/ subdirectory of the ACPI
> firmware guide, and update the index accordingly. This provides a place
> for upcoming documents describing how to enumerate specific I2C-related
> hardware via ACPI, which will follow the DeviceTree naming scheme.
> 
> No content changes.

Reviewed-by: Andy Shevchenko <andriy.shevchenko@intel.com>

But see one question below.

> Link: https://lore.kernel.org/linux-input/avN2zfSvXs3OOFX4@ashevche-desk.local/

Drop this. Suggested-by implies that it was somewhere announced.

...

> +++ b/Documentation/firmware-guide/acpi/index.rst

>     apei/output_format
>     apei/einj
>     gpio-properties
> -   i2c-muxes
> +   i2c/i2c-muxes

I see that apei does the same approach, but I'm wondering if we can have
a separate index.rst for each of the subfolders. In any case it might be
material for the separate changes, this one is good (and I gave a tag above).

-- 
With Best Regards,
Andy Shevchenko


