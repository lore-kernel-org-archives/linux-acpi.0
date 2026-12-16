Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.20
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797382208;
	b=LGGqaDpdJ05ykeQrFS1vTEzHuDmYRN/6zSJ31ZfB90amAlApT9FbwgrShFczLH2Vzwf9
	 rbA32LRnSTj54sEwJh2ZyzzgKYktlfHLYRo7Q3gEu573dGCKmskQsAZQs7Kvvcbov+Krl
	 Jp/+qz0AeMJ1jWB2K6lXqXrJPoKypej3XQEQtRmLtmnK7+pjRfWNeEwrtdRx82BOox6cy
	 oF8R5yOJQj5BFPJrYmGKW5ro72iElYGEuUqin8RJ+vm9pVWv7HCJCvMeNAwZY8W6yuLVO
	 U2Lsv4nxWsEyGelwwhuJ5F0b67DS7W9XPdD4UG5gUUVxl0i82OAmz5U+sdkAncIDJuQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797382208;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:Organization;
	bh=x/iISpW2GP2dVnczIXL+pzBD9l+hiGvIFpvLSn/fbUE=;
	b=e1Dk7zvqw2AL05YNn3GgtoN/jIar8iXy0Zg3LbPnTQemNWFFVSxwrhirMJE0+YjhEGS+
	 9ds6MKia/Buo/EMMUSw314sfJpjvIsjKNO2tKYg+O9Tdl9E42nXqMme+OdKal+epd/VIy
	 F3gfV6d1OPk8JLsxguWgobMguIHPxZsjFI5HNkI0FgriMYLLQDiHD34ijaT3bNHTAuRko
	 NiBEtVYEC7EWbbm2BSBCbTYSB/idt+gkvPHYPEjcyV4u1f3zIOYnyJM6eaP8wHmt8Q/uf
	 ZerK+KOtbRxoImTxSFa1dE5e0INMymO9iaEMNPS/S2z3Pf4xncCE7pNqOmgjr7wv9Ug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=TQXx3y4w;
	arc=none smtp.remote-ip=198.175.65.20
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.20])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 60302606A31D
	for <linux-acpi@vger.kernel.org>; Wed, 16 Dec 2026 00:50:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 60302606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=TQXx3y4w
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797382208; x=1828918208;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=x/iISpW2GP2dVnczIXL+pzBD9l+hiGvIFpvLSn/fbUE=;
  b=TQXx3y4wmgAWS+g/nLxSG12/iCNCUSD1Tnpij4tGQFNF1XBkTQLiTuKD
   mOCgK4Xr+w0om+Qso4IcM/do+WjCMce/KfQzIbaipwOqOkNaDZUxljwnb
   g/17ZgeZ0ExOFTjOqh4j5u0trqcuUs8h6duDvnUZX9sE7gXZJzR2jI4zr
   OQ/8/xL8C24I4+L+c/RfU0J4GmBbBEGst6xw1mvD1ihR+o7vqh74Sd73V
   BRJRvkyC3FFRqO5B8y5itz6+KxE4aVP7FjgUTPDMusVI3GaPkSDXlRwZl
   9/hOKYkPJsTGlJlTz1cv+TBJ29IP8qWGTUtn+7HcjEbwyTbp6lLtDI/ck
   A==;
X-CSE-ConnectionGUID: OwyHZ6BlREi5i0jdOg21wg==
X-CSE-MsgGUID: F5e6jjeQTlG9J9B4y6/V2g==
X-IronPort-AV: E=McAfee;i="6800,10657,11997"; a="6494655"
X-IronPort-AV: E=Sophos;i="6.29,104,1794902400"; 
   d="scan'208";a="6494655"
Received: from fmviesa004.fm.intel.com ([10.60.135.144])
  by orvoesa112.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 15 Dec 2026 16:50:08 -0800
X-CSE-ConnectionGUID: 1QsXeYyATQuWoXQ5W7Saxg==
X-CSE-MsgGUID: EBhyrhGSTjK+nTA+ShplvA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,104,1794902400"; 
   d="scan'208";a="17126057"
Received: from ettammin-mobl2.ger.corp.intel.com (HELO localhost) ([10.245.244.129])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 15 Dec 2026 16:50:07 -0800
Date: Wed, 16 Dec 2026 02:50:04 +0200
From: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
To: "Rafael J. Wysocki" <rafael@kernel.org>
Cc: Linux ACPI <linux-acpi@vger.kernel.org>,
	Sakari Ailus <sakari.ailus@linux.intel.com>
Subject: Re: [PATCH v1] ACPI: property: Only extract _DSD properties for
 device objects
Message-ID: <ayHgPOxNZchzDq-g@ashevche-desk.local>
References: <1952499.atdPhlSkOF@rafael.j.wysocki>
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
In-Reply-To: <1952499.atdPhlSkOF@rafael.j.wysocki>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo

On Tue, Dec 15, 2026 at 08:48:10PM +0100, Rafael J. Wysocki wrote:
> 
> _DSD properties are only meaningful for ACPI namespace objects that
> represent devices, but they are currently also extracted for power
> resource objects, for example, in which case they may be leaked
> because acpi_release_power_resource() does not free them.
> 
> Add a device_type check to acpi_init_properties() to prevent it from
> extracting _DSD properties for objects that do not represent devices.

Hmm... Do we have code that uses those properties?
Or in other word, how power resources even got _DSD in the firs place?

The fix looks good (assuming there is a case IRL for platform in a wild),
Reviewed-by: Andy Shevchenko <andriy.shevchenko@linux.intel.com>

-- 
With Best Regards,
Andy Shevchenko


