Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797411996;
	b=IEhoEurpczOp/4zBJ3Xqgzjw+15Uo+Wia8IJR1Tbg5gI1bkeGqLXHXrjKY5jI+blZAoU
	 K8C3hadZmJfYNHVoyoGE4tQeLESYZ++F5yOtR9uZf6IMctKa4tUQl3dfx+OZII3JzgPjr
	 jzfZ5mT9bZPUJTJ6Cj2s7/5NDxK3jubQyISNrdcZjSPIQrsZrIczjaZ3rVr7CdYpnH1np
	 rRt0lOzeq0QCStJR0tVKBp5nNS6Z5BfTmtrFyF5HLsARcmHx5prCQvHfdKAgt/89Y3BJK
	 FIuV+4pqR7wnahXJ9aXV6fra4uerMPUkoCOeWFnUGeld6sdFlP+f9uJGUjytrtSAwJg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797411996;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:
	 Organization:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=l9E5AXk+GWcOA7nCD8RsXFcXZA+t01RvCFCX0mmODgg=;
	b=y2bg5gjxZjtZOYgltNntwyvIZJBvbzOtdILGL7m68WrWX2m9/vSa4HiuG90k0+mdfL+K
	 ZA0iHE4T9VdCHpeq96X/hlj47J6wHElpFytv8DghxdDhm1FQGNHdSLbgYVoV8PxBifhxQ
	 mq0CgmAzcUUtBlDPad90+3JdDh7fpFnvUMgnvd+YJ3A2WB3HHQqu+IJNY7wP0SQxijn0C
	 3eDE4IB9yDM/98ZT1qSOkQz049bcCMUmhW/yNEfqhCV8+0HwdvGqMr42YrsoHTp2UHfGR
	 MhgHUcjJquALSFC14cj9/TqMO2BlWnkFJv4wqt33z4H3TpH2q4lNRCMv/qmTdBlbdRQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=DsHgJMU2;
	arc=none smtp.remote-ip=198.175.65.18
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.18])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CA68E606A31F
	for <linux-acpi@vger.kernel.org>; Wed, 16 Dec 2026 09:06:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CA68E606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=DsHgJMU2
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797411996; x=1828947996;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=l9E5AXk+GWcOA7nCD8RsXFcXZA+t01RvCFCX0mmODgg=;
  b=DsHgJMU2o8VYGXex8i7lneroGlXXHPHt1L4t5iiNtpDOBJNhA46SNDG7
   y5jJr8wljYRfuPiytsjIAobaH1Wb0K/cezR63T25EfqQsZ9Gufi4dnZMA
   UwYUdhxLFZzNmNQLHY4LkVU5WXYNeSkI6IRiwI6V3KiBWyWhEjceLg6UG
   Q1YCM0Ou21CsZ/KMi40nrZx54xxYiXYni5ODyDGpUFg0zNKLU99bTZmBw
   +clfxoAYYNmfPbxfgG2wNEoNythzX3fjEg4lLaP5UW3+RmykLgaD2NYYg
   QD32FdP/53RM7UORYgqGSWriojghA4VgGzGzF5v5LgdCgY/0Pt/kfW9uf
   g==;
X-CSE-ConnectionGUID: hxr2hMCSSGC5yMlkTuSaKA==
X-CSE-MsgGUID: NL2Nfqi+TfOJB0W1L5WFZQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11997"; a="6514339"
X-IronPort-AV: E=Sophos;i="6.29,106,1794902400"; 
   d="scan'208";a="6514339"
Received: from fmviesa007.fm.intel.com ([10.60.135.147])
  by orvoesa110.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 16 Dec 2026 01:06:36 -0800
X-CSE-ConnectionGUID: skFnBxXnR0K97F1+7Htr4A==
X-CSE-MsgGUID: Qfik73XZSVOw3GfK0SuwBg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,106,1794902400"; 
   d="scan'208";a="17503212"
Received: from ettammin-mobl2.ger.corp.intel.com (HELO kekkonen.fi.intel.com) ([10.245.244.238])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 16 Dec 2026 01:06:35 -0800
Received: from kekkonen.localdomain (localhost [IPv6:::1])
	by kekkonen.fi.intel.com (Postfix) with SMTP id 98B7111F934;
	Wed, 16 Dec 2026 11:06:31 +0200 (EET)
Date: Wed, 16 Dec 2026 11:06:31 +0200
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6 krs, Bertel Jungin Aukio 5, 02600 Espoo
From: Sakari Ailus <sakari.ailus@linux.intel.com>
To: "Rafael J. Wysocki" <rafael@kernel.org>
Cc: Linux ACPI <linux-acpi@vger.kernel.org>,
	Andy Shevchenko <andriy.shevchenko@linux.intel.com>
Subject: Re: [PATCH v1] ACPI: property: Only extract _DSD properties for
 device objects
Message-ID: <ayJUl-clHCC0x3fJ@kekkonen.localdomain>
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

Hi Rafael,

On Tue, Dec 15, 2026 at 08:48:10PM +0100, Rafael J. Wysocki wrote:
> From: "Rafael J. Wysocki" <rafael.j.wysocki@intel.com>
> 
> _DSD properties are only meaningful for ACPI namespace objects that
> represent devices, but they are currently also extracted for power
> resource objects, for example, in which case they may be leaked
> because acpi_release_power_resource() does not free them.
> 
> Add a device_type check to acpi_init_properties() to prevent it from
> extracting _DSD properties for objects that do not represent devices.
> 
> Fixes: ffdcd955c307 ("ACPI: Add support for device specific properties")
> Signed-off-by: Rafael J. Wysocki <rafael.j.wysocki@intel.com>

Reviewed-by: Sakari Ailus <sakari.ailus@linux.intel.com>

-- 
Sakari Ailus
