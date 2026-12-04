Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.20
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796405863;
	b=LaLJ8dDtYA9w1AYT4YG/UjZYXdEuC6PbFyq8Ly2+67ZTT9t//5V29jfCKRhi/0ryU9gH
	 6WxDvJLKTuao0cE5cVmkjTXZyngDcg/dnBaAEgyiytUnx7gnxZrCX+LIGA2uYywK3R5rw
	 tke5jAht9o6gl9FWW+rxKYUnwyuw/VITTvpaEMxvnqv/xGL+XfB+7j1noEoba+W0B5vM9
	 xpkTTjACHEp3B7ClPIsmzLx3ngGq+QhZ0j85AkRNqBKqa6rms+FlZbx345Mj59YRqym9u
	 DhsTbqXZD38d06ek2GX1RxXWECCdDMubT2VG166ez3VHPmeltqdyGNBAAx5/Otk8rQg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796405863;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:Organization;
	bh=f4bE4t8zm3P9BNgFNtb9BgbR7M6hsCyJbvRkRLf0GsA=;
	b=SiWXOXSeV4IuLxsBbMW93uukl4lSV/cAH872vvv41EGo53xqfDkGgA6T9RhRpgDZHtGQ
	 AYQ9fWwIPxbJzhtNvjHHmG/FXOPd2Th2o2hRhjpG6J8hpCVFxKFGJit0Osj/mCSFvGScK
	 0/fmjZSq9zQAHU4dq9OnPqngG2OGIFz7NCOKWDA7AMLmENstE63evw9pgFyQOA2FfYvr6
	 BVTdJbZyNsQYlG5l9OYVdR7ROfPiMfWxeIU02KATkKtvDDNL95g9IZ+JNmilHY9lRVXWX
	 20XZ12DSvPptRtHL7gPbrpxSt1IIhb9l6ae+J4OUrVgzdgmvx+FKxRv95yicC61+7Sw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=PG916aGT;
	arc=none smtp.remote-ip=198.175.65.20
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.20])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 17BFC606A322
	for <linux-acpi@vger.kernel.org>; Fri,  4 Dec 2026 17:37:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 17BFC606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=PG916aGT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796405863; x=1827941863;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=f4bE4t8zm3P9BNgFNtb9BgbR7M6hsCyJbvRkRLf0GsA=;
  b=PG916aGTvfnTr24SOr9tnHiKGxwJAixIx5escMutStTacF+G3h0n4Is+
   vVZ6gJzBTwm0WRLrAAG/C6FuKKiTfhFhQYnPrnUtDXH0tBWPuafM3scQV
   n2VIOgut/D/bhwoehiw0sXHg+wu5EFXKzJD8GVfZU8Yq9LAF/10hyYIgr
   G/peCcavsNnCVDCijKbFf6yhyt305X8uk4GbC8XrtQ4OJmyGZwt9Y5Pc9
   wv7q25CqGi2P+qputgYfv03OqCK5lOILrwabJbeataePpWhtsMdzN4F80
   OdKFYSrhuyqhKReWebWP/oJAhYOeAxhsNnxb1tOjNXhW0ZM5EJwj6H4XB
   g==;
X-CSE-ConnectionGUID: JMyWKcUHST6hnvKXGIu6QA==
X-CSE-MsgGUID: Q8U3L3NJSoSc4JyzLiIV6A==
X-IronPort-AV: E=McAfee;i="6800,10657,11986"; a="5441319"
X-IronPort-AV: E=Sophos;i="6.29,78,1794902400"; 
   d="scan'208";a="5441319"
Received: from fmviesa003.fm.intel.com ([10.60.135.143])
  by orvoesa112.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 04 Dec 2026 09:37:42 -0800
X-CSE-ConnectionGUID: VIhwILzYQpqkLREjeMa6lg==
X-CSE-MsgGUID: USvlSBepTK2OCTczH/yskQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,78,1794902400"; 
   d="scan'208";a="14326500"
Received: from alekseim-mobl.ger.corp.intel.com (HELO localhost) ([10.245.245.10])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 04 Dec 2026 09:37:41 -0800
Date: Fri, 4 Dec 2026 19:37:38 +0200
From: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
To: "Rafael J. Wysocki" <rafael@kernel.org>
Cc: Linux ACPI <linux-acpi@vger.kernel.org>,
	Zhang Rui <rui.zhang@intel.com>,
	Sakari Ailus <sakari.ailus@linux.intel.com>
Subject: Re: [PATCH v1 1/2] ACPI: sysfs: Fix acpi_object_path() return value
Message-ID: <axL6YtNlXSy5qPR4@ashevche-desk.local>
References: <2290486.irdbgypaU6@rafael.j.wysocki>
 <3078664.e9J7NaK4W3@rafael.j.wysocki>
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
In-Reply-To: <3078664.e9J7NaK4W3@rafael.j.wysocki>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo

On Fri, Dec 04, 2026 at 05:18:22PM +0100, Rafael J. Wysocki wrote:
> 
> Since acpi_get_name() returns an acpi_status which is a positive
> number on failure, its return value should not be returned to the
> caller by acpi_object_path().
> 
> Make acpi_object_path() return -ENODATA if acpi_get_name() fails.

Would ENOENT fit better?


-- 
With Best Regards,
Andy Shevchenko


