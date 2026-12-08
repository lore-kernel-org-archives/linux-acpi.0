Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.14
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796718513;
	b=oEXBtceyyGPqnEe99rjFPr2A1xeczanLr51GA/kTR4g7G7tJYzlgFJxa6k1B97U82gOT
	 O5fxQpyQQFEl6+jATb1MtKx0MLNFa4boo67IeOd3ATz6LyFlE2jaygWw7mxyYf6UldCK6
	 9h3K8J4r5NJHKmFP5Hvx5g3DWGUUW7owVyJM0laQnmBnbSOtmmpGFvdLJlDPOcFom4p0r
	 JsOynfW97AjStzIES2UGhHFpmKwzk4XzuB3E4QWJ/x9XF9W4XIEtZ9k4DgUmYkwq0r41y
	 BaF+Qpk5U4q22bdtWOlOd675gwUbcQ7ksYfvhmYb3Up4GNs1tzGFbJAlW/iG3NQRg6g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796718513;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:Organization;
	bh=RkBzZJMiD5jCdXNJavkuWS8woj3BPDoAYJ51nrLZSEk=;
	b=Q/P8Vh95ruIIS/Yu47hlCcpdK5IT56/yVj9fSHBlYKrPt+UB2kfk+lNtOW7r9rDzt3Fh
	 Tz4QgG86/3V0KuFpOu/JdbhMTP7pwmDDH/el3Cu3Dq4Ubx7kzd/Oge2vuo5jwuGXJ3TcF
	 VZW8sxgwM63z6+5Pcg0pQl6JqTsIyIvI15phiHV01OL9qtl+pxbRPGpQEtgwtumoZCc7d
	 oBES0G1yTsA4eNTvXhcOxf6E66rZajZmiMfiUIS7yd9tRzoHWWB6/B4BBfuOFuyDTn/V8
	 GmF8/C2NN/PmHZ8UeL1B2sQ9JRlKBieYQUcFzEj76lWgvxbcD22GmrZJfedXEPDntBA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=fa4ZgsPi;
	arc=none smtp.remote-ip=198.175.65.14
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.14])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 933F6606A334;
	Tue,  8 Dec 2026 08:28:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 933F6606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=fa4ZgsPi
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796718513; x=1828254513;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=RkBzZJMiD5jCdXNJavkuWS8woj3BPDoAYJ51nrLZSEk=;
  b=fa4ZgsPiWRuh+WaII2+iLPqd81CZqnXVxUCKm+Yi4AcUb6jRWYcoYo4e
   1mkdDxYIXEi8gSZpjvE6b3TqXFlk4mTQHKtQ3uDYUjMWPc3qHZAIdvXJ5
   j5Q/PFIOelRG3HTmRgaHTXjDJh3hN8+DXpSv5cX2KNamKE7i5fykwxn9V
   9mbay4eEdVQSa/FSkuf9WVB0KINu2f3vwgnuqpD8p6ZW+mi2Qe4qCIQUe
   egtWPZKA+zB2MgcHQMNhwNtvo6WdB8CXWvzlV8BMuErG5GJStxfkDTUtr
   TbrEH38UO2PgfUzSclqhZv+zdnYCMtyYK7SVyTJ5GUjJm4IipoDIb1sv8
   A==;
X-CSE-ConnectionGUID: Bu2XxwG0SdqDg1MZHQberw==
X-CSE-MsgGUID: 0L6bZns3Txui3P2LaJc5NA==
X-IronPort-AV: E=McAfee;i="6800,10657,11989"; a="5576310"
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="5576310"
Received: from orviesa005.jf.intel.com ([10.64.159.145])
  by orvoesa106.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 08 Dec 2026 00:28:33 -0800
X-CSE-ConnectionGUID: IsIpJ98XQXackz65jFBYyg==
X-CSE-MsgGUID: hWQTUR9aQPams0dKAq1Ntg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="14722034"
Received: from klitkey1-mobl1.ger.corp.intel.com (HELO localhost) ([10.245.244.95])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 08 Dec 2026 00:28:31 -0800
Date: Tue, 8 Dec 2026 10:28:29 +0200
From: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
To: Mingyou Chen <qby140326@gmail.com>
Cc: Mika Westerberg <westeri@kernel.org>, Linus Walleij <linusw@kernel.org>,
	Bartosz Golaszewski <brgl@kernel.org>, linux-gpio@vger.kernel.org,
	linux-acpi@vger.kernel.org
Subject: Re: [PATCH] gpiolib: acpi: Ignore wakeup on pin 4 for Lecoo Bellator
 N176
Message-ID: <axe_raK6uKKsDGKA@ashevche-desk.local>
References: <20261208-fix-lecoo-n176-gpio-wake-v1-1-0925d86a2f5d@gmail.com>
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
In-Reply-To: <20261208-fix-lecoo-n176-gpio-wake-v1-1-0925d86a2f5d@gmail.com>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo

On Tue, Dec 08, 2026 at 10:00:51AM +0800, Mingyou Chen wrote:
> On the Lecoo Bellator N176, ACPI GPIO pin 4 (AMDI0030:00) triggers
> spurious wakeups from S3 suspend when an HDMI/DP cable is plugged in.
> 
> Add a DMI quirk to ignore wakeup events on AMDI0030:00 pin 4 for this
> model.

See discussion in
https://lore.kernel.org/r/20261125-legion-gpio-wake-v1-1-8d49be040868@proton.me
and act accordingly.

-- 
With Best Regards,
Andy Shevchenko


