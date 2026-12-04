Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.19
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796406048;
	b=oHQcgdVPbzIfjc0rqiwR7SVUOnNQXFLM4tYzze2CwE9VUJH0sLRK23biWJ9KCmAL7wuI
	 nomD/6aoYfgtAAWwz8kygcjIO9NCVTFEEEAnGEibQVXFzUJFYDjTvNGm2kj6bNBQKJ0/C
	 xMdw2SP4m4tfbeFbRKHPjmgqGWCk6eNI2d+IAWJpOtYm5dVl5KJfiw2+cx+Q9rA5t/7hn
	 t6vxdGo0oUF1YIWfldlViqB/aiB1WtfUwRM5Q2DxM/V//dKrEpwpP98mPQq02iOhNQCM4
	 z3+sDC7IHNZ+MXNJVghGmdU13Voj0WG6a6hrHPdS888S2mNqsULPaTjxuVYUQThkf1w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796406048;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:Organization;
	bh=u7HxF/SNpGMQSIcKUxHY+q0HbzuujiAjTpKK+LvA12A=;
	b=hdYqvxGS1ZWAZmimLZC2fKIKSwTbwvOCKLXtXh7ZNm5SLn2AUqtJl9IB8kLYXViQX9EV
	 mm2tiYIhBapB6cfKzkpqh3xpDAIM5WAdxCdvBb7l+AnRDxPz78tlCg1Yrv7eae3fJ3+Fh
	 IowAF414Mtwl7De7/iWa+RLeDe2+9nYAKf+ScUSvXvaVOvwfKuUZx5wsj3Mu2yHA0CycC
	 imr/w6t5FulM+CTjdqmHmnmRx4Y4faO6sSr+KPt31fgX2nmj9NnGFWuy/9vJQRrH5l9Ib
	 6AepOWFba5f9I7EFPJJ0EFDgC/kF8I95xk0yl+Y5VQocrJllnLvjXBigAi6NMeDuE7Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b="Qkxgo/XG";
	arc=none smtp.remote-ip=192.198.163.19
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.19])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0E36C606A322
	for <linux-acpi@vger.kernel.org>; Fri,  4 Dec 2026 17:40:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0E36C606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Qkxgo/XG
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796406048; x=1827942048;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=u7HxF/SNpGMQSIcKUxHY+q0HbzuujiAjTpKK+LvA12A=;
  b=Qkxgo/XGgjZL1KbWDEvFO+pzZ76bHJdY2yF8hK08WvWInDkn7Jw3OvNS
   Z8qZ17DajgPkCqGZhVccXMhRHvFz+xODYTIoLs3lcFDpRBqUOGGBl25oQ
   DcJjtL9A+j4hAH53ARUajKDdkUYxSLOKm5WKeECorGFDc8AgXAnnzjBoI
   PBeMKgBCdxeK/i5R7KnF8zTDm3yM1C05DIArQHiqqQRXKlfZkECeySKih
   Bgp6aLVn3DdTh8lCVXnM1VYizQnjyxltp4RYZ4X6/w0XN0IAcAG/YdlxZ
   +sO2HwOUOFzneqgy5fJqKNUzyjFjlUQTwjZU+kIevuL0QO5YIa/qJsKRO
   g==;
X-CSE-ConnectionGUID: wyZXGBF6SDeD6WLaAJAg+Q==
X-CSE-MsgGUID: 9WKgGta5SZWKE1iRQsa4yw==
X-IronPort-AV: E=McAfee;i="6800,10657,11986"; a="5412710"
X-IronPort-AV: E=Sophos;i="6.29,78,1794902400"; 
   d="scan'208";a="5412710"
Received: from fmviesa008.fm.intel.com ([10.60.135.148])
  by fmvoesa113.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 04 Dec 2026 09:40:47 -0800
X-CSE-ConnectionGUID: bMpZW1oqTMqLp0v+jTjpqQ==
X-CSE-MsgGUID: G1dR4G5sRXqufSGKM9nzWw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,78,1794902400"; 
   d="scan'208";a="14252207"
Received: from alekseim-mobl.ger.corp.intel.com (HELO localhost) ([10.245.245.10])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 04 Dec 2026 09:40:46 -0800
Date: Fri, 4 Dec 2026 19:40:44 +0200
From: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
To: "Rafael J. Wysocki" <rafael@kernel.org>
Cc: Linux ACPI <linux-acpi@vger.kernel.org>,
	Zhang Rui <rui.zhang@intel.com>,
	Sakari Ailus <sakari.ailus@linux.intel.com>
Subject: Re: [PATCH v1 2/2] ACPI: utils: Add acpi_path_free and adjust
 acpi_handle_path()
Message-ID: <axL7HCqonWIlQYz3@ashevche-desk.local>
References: <2290486.irdbgypaU6@rafael.j.wysocki>
 <3455879.44csPzL39Z@rafael.j.wysocki>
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
In-Reply-To: <3455879.44csPzL39Z@rafael.j.wysocki>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo

On Fri, Dec 04, 2026 at 05:20:13PM +0100, Rafael J. Wysocki wrote:
> 
> Introduce acpi_path_free for auto-freeing ACPI object paths returned
> by acpi_handle_path() and adjust the latter to return a const char
> pointer because that's what all of its users assign it to.  While at
> it, clean up the acpi_handle_path() function body a bit.
> 
> Use acpi_path_free in acpi_handle_printk() and __acpi_handle_debug()
> that already call acpi_handle_path() and make acpi_object_path()
> call acpi_handle_path() and use acpi_path_free to reduce code
> duplication.

...

>  static ssize_t acpi_object_path(acpi_handle handle, char *buf)
>  {
> -	struct acpi_buffer path = {ACPI_ALLOCATE_BUFFER, NULL};
> -	int result;
> -
> -	if (ACPI_FAILURE(acpi_get_name(handle, ACPI_FULL_PATHNAME, &path)))
> +	const char *path __free(acpi_path_free) = acpi_handle_path(handle);
> +	if (!path)
>  		return -ENODATA;

Ah, the same error code is already in use. Okay for the first patch then!

> -	result = sysfs_emit(buf, "%s\n", (char *)path.pointer);
> -	kfree(path.pointer);
> -	return result;
> +	return sysfs_emit(buf, "%s\n", path);
>  }

...

> - * Caller must free the returned buffer
> + * Caller must free the returned buffer or use acpi_path_free.

 * Caller must free the returned buffer or use acpi_path_free().

-- 
With Best Regards,
Andy Shevchenko


