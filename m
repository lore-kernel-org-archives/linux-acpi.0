Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.9
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797272553;
	b=rZjJ2pOJUjSs0CVWOh356E43U5me3ZckiRxOybY9wQjT5DEIitDROeLEdDA4upistTSZ
	 0pwF5LkO7x0//XTgoivcg4hTjRDnTOjgblqgUXWzXG+VRQ1WAJJmNSSNsqovd50BQc9mk
	 Kmv8yKvuJG99jzrBuUIRCS3IhXR6SBOCcvpxqoZYEqfovBzXAl2H+qSQjsjFRLTX89KjP
	 gV755juYWzeYH1Sv9hJvXsey0b3CazDs61+xid4B3v+77Sv41uhMEgNDL9Jjux0MIG8Uw
	 RClUm3B8NSTeB7eeyTNULRHf6bKMqUh3iOOub8hAVXLGEyzEdDfmL98mZfgUHTPbWJA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797272553;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:Organization;
	bh=RAuOHD1+Dl1HmgIpxWdavNuOqPn5Gf0e9tfBAGDs0fs=;
	b=0p56eB6T0U/hHbDSRHPq+KA7T3WmLl6QZM+C6agD5aBRlYI95YhCmRGJX8fE8PMRdXzs
	 KXEL8m1J9oXQKIOGGSIjxRvLKdBJ3NNAWqx+4vIv2E7DCrZPTQljcAJ9tiXrmBz2bsUJ/
	 LwyS8/m4H/hnpBrbCyfga2bS/3JFkOWG7rjdhYTBdqFuy1/AINyHJxs3pWior1nFLm1BE
	 HRt3usGdj0TD2O+WAiBnWoK02U5g3gE1U5XWEHb2U7aFPRFIPrPCg6Zuwc+22dsPQdYdW
	 c9UNbf8gO1wRtrL1H4ZnlXmNnItAOXMsn72LBTaFP1s5Ib9rhcOobHtaaxCSpujuEmQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=UaT6r5wy;
	arc=none smtp.remote-ip=198.175.65.9
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.9])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DAB6C606A32C
	for <linux-acpi@vger.kernel.org>; Mon, 14 Dec 2026 18:22:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DAB6C606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=UaT6r5wy
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797272553; x=1828808553;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=RAuOHD1+Dl1HmgIpxWdavNuOqPn5Gf0e9tfBAGDs0fs=;
  b=UaT6r5wyfZbTyf1c8FtF3/C6QuO4QhTmRxOnr6oJ3E3Atppf9JxQiCro
   BwU6X96r4tWE0bg8Eh5J8ZT3FSzhiLCtpVNO7HwPPUBK8w5l0Cxl8y98i
   kt2fz9rVaa6ZeQMmLl4Lxo6V0bQ+mT1vklNhyA2QPt+4e4BsurDLPNGxP
   LeuL7orAQQ0DbLheE4/u48u0tIi3ff2OFyg0/zyzQxf1hOI7sLnqoH004
   VZ2nJkNuA0cpvl94bLKKKWN7tBxvk+SPqALX55k9u9LvP8vydo1bANKan
   6U/2GZp7XtOzSTkdKUDSK4zx3/b8V/AwWpRXyEobYn+BLyEc+NlIT5knT
   w==;
X-CSE-ConnectionGUID: 9R8d1doLTVKinSIFTtFpcA==
X-CSE-MsgGUID: tbOyXie9SXyaV3CZ/xBXWw==
X-IronPort-AV: E=McAfee;i="6800,10657,11996"; a="6244751"
X-IronPort-AV: E=Sophos;i="6.29,100,1794902400"; 
   d="scan'208";a="6244751"
Received: from fmviesa006.fm.intel.com ([10.60.135.146])
  by orvoesa101.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 14 Dec 2026 10:22:32 -0800
X-CSE-ConnectionGUID: 6JdfiOegQCi7zIArteAvyA==
X-CSE-MsgGUID: GCKk0UVyQMigUTgRRCkJFQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,100,1794902400"; 
   d="scan'208";a="17175023"
Received: from conormcd-mobl2.ger.corp.intel.com (HELO localhost) ([10.245.245.206])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 14 Dec 2026 10:22:31 -0800
Date: Mon, 14 Dec 2026 20:22:28 +0200
From: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
To: "Rafael J. Wysocki" <rafael@kernel.org>
Cc: Linux ACPI <linux-acpi@vger.kernel.org>,
	ACPICA develompment <acpica-devel@lists.linux.dev>,
	Maciej Wieczor-Retman <maciej.wieczor-retman@intel.com>,
	"Chmielewski, Pawel" <pawel.chmielewski@intel.com>
Subject: Re: [PATCH v1] ACPICA: Make acpi_evaluate_object() free buffer on
 copy failure
Message-ID: <ayAz5HY7gNuRXCIM@ashevche-desk.local>
References: <5137545.GXAFRqVoOG@rafael.j.wysocki>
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
In-Reply-To: <5137545.GXAFRqVoOG@rafael.j.wysocki>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo

On Mon, Dec 14, 2026 at 03:31:15PM +0100, Rafael J. Wysocki wrote:
> 
> If an acpi_evaluate_object() caller requests return buffer allocation
> by passing a buffer with the length set to ACPI_ALLOCATE_BUFFER to it,
> and the buffer is allocated successfully, but the subsequent
> acpi_ut_copy_iobject_to_eobject() call fails, the buffer is not
> freed.
> 
> However, many callers assume that they need not free the return buffer
> when acpi_evaluate_object() returns an error and the buffer memory may
> be leaked.
> 
> Even though the above scenario is quite unlikely to occur in practice,
> update acpi_evaluate_object() to free the buffer and clear its pointer
> in that situation.
> 
> Note that acpi_evaluate_object_typed() frees the dynamically allocated
> buffer on failure, but only if the return object type does not match
> the requested one.  On other errors it returns without freeing the
> return buffer and the acpi_evaluate_object() change above makes it be
> more consistent in that respect.
> 
> Also note that acpi_evaluate_object() callers need to check the
> return buffer pointer for dynamically allocated buffers even on
> success, so clearing its pointer on failure should not be problematic.

This makes a lot of sense!
Reviewed-by: Andy Shevchenko <andriy.shevchenko@linux.intel.com>

Especially I like the commit message as it's obviously written by a human :-)

-- 
With Best Regards,
Andy Shevchenko


