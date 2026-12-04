Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796406081;
	b=ukGcGP/QchBxutatavwaYEoxajas0JwPa8sko3E8mIaIcQfPZVNysK68zXp9DdIJ5MEV
	 b8QySTrjcT9c1fkSwcRj4ydum8BlOvuF1JunKa1JsT53y3SuJ4LnaOHJQZW45VBad2MZd
	 JUr6xRF3o9tEZpapKIlsZSNJljwB2OMoVxbAWDf7ExLXZJ4iOzzYIJarl5goUbwf9bYmT
	 xCV1qDwJWXoeqMw6PBHp8Tp2u7d1tRhF9Z6zaTj7swyx9221NtGWjzGb4Qwf+hIyuYFoP
	 RRw3JsNOK86YNKf6i50xtCgQJ22MPscvxjfFmmIWra3sV5nYn/Ruwao4LzDD8kAnnsQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796406081;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:Organization;
	bh=6e98C0uv5P8vk+iUW4bSvdXKu3M1Ltg1m0xK9mvqRps=;
	b=lJ1Wv8/j5p2fqW7IWL8nZMCWRPt51oLYjK/YEM5Q+aFwSCdDfCUE3mI2UMyxe1vqAIZL
	 +Pp7/cv5foDhCtrd6kjMR+oTp8cykAUUJwMUOKa8XC3sl89XS1Y9rTXnc5TdYh0qy/U2Z
	 ehWnLMOls+KEaLDBIXKjXFHS1zNmvFNMpvLQaiQDgL69NDQ60HZ82ULCplzcgP7BE8aQE
	 7vShW0QmeGVWIhrgZXOl9lQDrS5sxOjO6KyST2jHbzBKW50L5RKDVo0/QWydJ7XE99uyd
	 v5Uj5iVX/6g8Wjh1WzyfzFQO2o+xn8vSb+XNqFAfv2TrE2UHh+wjzLrdBKJxfzlH4Zg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=OBIEahnA;
	arc=none smtp.remote-ip=192.198.163.5
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.5])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE353606A322
	for <linux-acpi@vger.kernel.org>; Fri,  4 Dec 2026 17:41:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AE353606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=OBIEahnA
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796406080; x=1827942080;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=mke3qF5YUlfCsfEwucdtHbJqNN7XOSScqUXsG2v5c0c=;
  b=OBIEahnAM9oodF8g6GrM16t29fq57r6NDGnatucCh7XDhvL+U9NCTEpM
   U4ZxDdJcF0LDGfktuv1IQFJTUATkr+0aVBc+vX81tFV7Uv6tpo8o4TQ9X
   LXDDEf7GYlU/eRyMeBycI7xd2E6O1a10dgLgFQpKFUL5CFSS+SEDmuUxU
   Oyu0xIYt6lzB31boHJqIpxM33l7MECDeLVSzSYm0R34IGS96p9tR2qnxn
   5KT3Z3JK1zDUj0/adHqky4CnyAnRjK2u9/p5yO606v1XOqZ+jga3MvkWk
   2oSKaIqzQoHYF0RE021B9DQDfG3bnEUdO8Vu2dX8KVBCBHrm4oz4BqFuE
   Q==;
X-CSE-ConnectionGUID: iZFMfr3oQvK+0SoZjCD63Q==
X-CSE-MsgGUID: 1IkaIxWBQ2qzXntxWQFmPQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11986"; a="83751"
X-IronPort-AV: E=Sophos;i="6.29,78,1794902400"; 
   d="scan'208";a="83751"
Received: from orviesa008.jf.intel.com ([10.64.159.148])
  by fmvoesa115.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 04 Dec 2026 09:41:20 -0800
X-CSE-ConnectionGUID: uLTznQqJRISxemCAtBV8wA==
X-CSE-MsgGUID: v+8e6oWhTcS+JHRCRqMRsg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,78,1794902400"; 
   d="scan'208";a="13915506"
Received: from alekseim-mobl.ger.corp.intel.com (HELO localhost) ([10.245.245.10])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 04 Dec 2026 09:41:19 -0800
Date: Fri, 4 Dec 2026 19:41:16 +0200
From: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
To: "Rafael J. Wysocki" <rafael@kernel.org>
Cc: Linux ACPI <linux-acpi@vger.kernel.org>,
	Zhang Rui <rui.zhang@intel.com>,
	Sakari Ailus <sakari.ailus@linux.intel.com>
Subject: Re: [PATCH v1 0/2] ACPI: sysfs/utils: Fix and simplification related
 to object paths
Message-ID: <axL7PLSvaJh60pFe@ashevche-desk.local>
References: <2290486.irdbgypaU6@rafael.j.wysocki>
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
In-Reply-To: <2290486.irdbgypaU6@rafael.j.wysocki>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo

On Fri, Dec 04, 2026 at 05:17:15PM +0100, Rafael J. Wysocki wrote:
> 
> This fixes a possible issue with returning an acpi_status value to
> sysfs callers on errors which would then take it mistakenly as the
> number of bytes written into the buffer (patch [1/2]) and introduces
> a __free for ACPI object paths and uses it to simplify code in a few
> places (patch [2/2]).
> 
> Thanks!

Good catches!
Reviewed-by: Andy Shevchenko <andriy.shevchenko@linux.intel.com>

-- 
With Best Regards,
Andy Shevchenko


