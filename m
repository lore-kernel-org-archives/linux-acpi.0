Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.10
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798701945;
	b=S/g+SXx9JHqVsYTgH6l5LK2useVJ5L8wwPl/h5OzAue1oNJkB610jgWwXCMSAC5CZ0vh
	 TtkXtwqFlpQv509gQipRKrsxXLrMo0wUxCghVcabIAm7ergZdY/0nv0rnSVx+SKGPl7hU
	 12x70r07px47wiUvexkPntzCXyHmRpfD1x85k4VfYZcSFw56ows4Qyf2CooKNIEWm5931
	 Rtr/SGxsTkXshswap/38rppddes2VLn2W5iVedArVWs6bonuqVMz2rTv+uxqJysscSRWq
	 pEowLuPmc/C9b6QxKAYMhfu5l+FBiR1q29dX0pkVOO1X1nQq892/1kcTfG2U9Bcj4Vw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798701945;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:Content-Transfer-Encoding:In-Reply-To:
	 Organization;
	bh=Rjt2O59SGIDw04fXszgD/AupI4s399f9hS4gO/Q7HZU=;
	b=RL997GjbjH5+VmR2ZygfEgngVHo8MUqAXEWMA8f9BZEKOvK/pOumSqg2xVq4YjY/hku4
	 5oD58ymlJ+NYOJEtIQakzEmCr9swbRifrEV67jf7Kj53B5//KZEApWAUw6QituFOPOnV/
	 YmMY7+w2bjS6g0C9Fm3MiCLUePmUht+DWqDFv4fi3nfKDCgPcr3Ceh7WN7N6yy6FqMBmY
	 jkRm5xxdtBeH2GKLt/gTMWQI3GTlvRX+RxhQNM4waD5t6ZdvYK/QiaRHABeuk88UkpSYR
	 RIGL/5mK7W6RbZkoAzc/NJp51+8VeNiKtgstqPC6a78YrzkKERPbnN4yu+DouPjH0Nw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b="H9xNWx/U";
	arc=none smtp.remote-ip=198.175.65.10
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.10])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9A934606A31F;
	Thu, 31 Dec 2026 07:25:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9A934606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=H9xNWx/U
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798701945; x=1830237945;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:content-transfer-encoding:in-reply-to;
  bh=Rjt2O59SGIDw04fXszgD/AupI4s399f9hS4gO/Q7HZU=;
  b=H9xNWx/UJ1wMjwoM26w0DW8b2RcQo/U1yxKfJwiCYNIbRn5Oycz7FJe3
   8BYugaFe/c55lvTBxpJb9ZjZ2tpuNYbFtKiW/bdOnF1eRukvyAWq4Q0yu
   t319XIypa4Fp794jRT1wnCB6BWtGGc1DTZB+BKmF2l/WionkdpmAjD8fB
   jV49BH+2jMzHZADtaRNENZT8GvAN8QCnYjg9X9LKzwaGClSgO5cEOiPuA
   cFheb87Q8Ka15FYYCmHchjsYRLumUP/0ppVlcTKRGW2ubAetMyN62OXuu
   44VSMrvDiFLeRwYFjw6gFq18nmTxPw/y97tiKUiueKx3i6BE7PjThpC7F
   w==;
X-CSE-ConnectionGUID: t/ciqBTKTau7l7E5xN6R0A==
X-CSE-MsgGUID: l4zjL4/zS7KvY+6nkUvJuQ==
X-IronPort-AV: E=McAfee;i="6800,10657,12011"; a="7575727"
X-IronPort-AV: E=Sophos;i="6.29,136,1794902400"; 
   d="scan'208";a="7575727"
Received: from orviesa005.jf.intel.com ([10.64.159.145])
  by orvoesa102.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 30 Dec 2026 23:25:45 -0800
X-CSE-ConnectionGUID: UwW/F+i5QEqzM9qj1hiqzw==
X-CSE-MsgGUID: i9/JVsj7T2Wzx89c8ZCNTA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,136,1794902400"; 
   d="scan'208";a="20507531"
Received: from ettammin-mobl3.ger.corp.intel.com (HELO localhost) ([10.245.244.114])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 30 Dec 2026 23:25:42 -0800
Date: Thu, 31 Dec 2026 09:25:40 +0200
From: "andriy.shevchenko@linux.intel.com" <andriy.shevchenko@linux.intel.com>
To: leonid@tretyakov.cloud
Cc: "westeri@kernel.org" <westeri@kernel.org>,
	"linux-gpio@vger.kernel.org" <linux-gpio@vger.kernel.org>,
	"linux-acpi@vger.kernel.org" <linux-acpi@vger.kernel.org>
Subject: Re: [BUG] gpio: ACPI: ASUS UM3402YAR AX210 Bluetooth needs GPIO 17
 ignored
Message-ID: <azYDdBmzt-WN-lZn@ashevche-desk.local>
References: <MPF82k20j0V58Pa3cLNQaCclZ8wmiwUlYIAzLqAgu-EysJVijM845aS4Lq--zRgFFDGb5n6KTrGpn-QcyLXUfFSwXfPtEacl_gnW08HuRVg=@tretyakov.cloud>
X-Mailing-List: linux-acpi@vger.kernel.org
List-Id: <linux-acpi.vger.kernel.org>
List-Post: <mailto:linux-acpi@vger.kernel.org>
List-Help: <mailto:linux-acpi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-acpi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-acpi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-acpi+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <MPF82k20j0V58Pa3cLNQaCclZ8wmiwUlYIAzLqAgu-EysJVijM845aS4Lq--zRgFFDGb5n6KTrGpn-QcyLXUfFSwXfPtEacl_gnW08HuRVg=@tretyakov.cloud>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo

On Wed, Dec 30, 2026 at 11:27:14PM +0000, leonid@tretyakov.cloud wrote:

> After replacing the stock MediaTek MT7922 with an Intel AX210NGW on an
> ASUS Zenbook UM3402YAR, Wi-Fi works but Bluetooth disappears from USB.
> Adding just this kernel parameter restores Bluetooth on the same kernel:
> 
>     gpiolib_acpi.ignore_interrupt=AMDI0030:00@17
> 
> Could you advise whether an ignore_interrupt quirk for this model
> would be appropriate, and what ACPI excerpts or wake tests would help
> determine whether it would also be safe with the factory card?

You can create a quirk as done for many other AMD cases in
drivers/gpio/gpiolib-acpi-quirks.c.

-- 
With Best Regards,
Andy Shevchenko


