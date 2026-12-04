Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796409484;
	b=HeADz5KszsnMPZDDUM608V5BKhbuVAItpCIbUpXdJ3mrRGZyNycSUxvqO9vT+eEElLay
	 O0Q9xUgfvt46FfpFsAgFTaa+QlG4gKygojm/uRhaplevz0ofprwGfbC5iATIGoKaWfxhm
	 nYBMnRGvZT0gYDGQpaYTQXd00jVMjErW/Wi84dY+NE5XrL+TcYsnTXBvs+MWLUyT+Jvpo
	 tp+WpMjJ5sLcGdHztlANL+GlbQdqbYrT9DdYusKSzRM2Qk3Y1ZdislQHdmTQke6NNYS2t
	 1Dj4wW166e30gY0i0/AKfgVaKHOYlJ/SsieooijAIS+Ho7PdPpgpoKyHV7Y8Rb0OMwQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796409484;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:Content-Transfer-Encoding:In-Reply-To:
	 Organization;
	bh=3f3DWu+kBjRhBUeL3DmNVIkXDTU6J9nubbFkrSNugQQ=;
	b=VuiiNtM+WP/eRui06lEbtJb9WKQaxVNh7W+A9w+Trgq8kgdjTWs/6Uu7CZ5p+WN7iswq
	 iTY8v9lsKlxZL+2jLitfDPfPYi63K6eyQYF+5iP9Xf+Kv5DNfMo11/yXVpMPWGbykYEWG
	 WrWpuib0xnAzKjNbgV8nsAr9PHJ22nBPQQf4ftKTyvOPQACawuxCVhK9IrFEJpkJntQVQ
	 47Wt/fsjSkFZPH3hrYOe+bO6Ff7u2g5E8VZfQ2MdcejDsOuHZYfDgePhrtnMBVnJxMm/A
	 JqhBLAgMfmzqj7U6lcE5c+qbfeRP0tVkegX8fFt45tFSrsBe0G9+9y2sjfiUBjy8RNw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b="QIQH+j/9";
	arc=none smtp.remote-ip=192.198.163.11
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.11])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BC822606A32D;
	Fri,  4 Dec 2026 18:38:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BC822606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=QIQH+j/9
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796409483; x=1827945483;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:content-transfer-encoding:in-reply-to;
  bh=3f3DWu+kBjRhBUeL3DmNVIkXDTU6J9nubbFkrSNugQQ=;
  b=QIQH+j/9fGLK83XP2FDTUmfft6luvnL3ssfNhGRPmlKRcFEgclaWdVyI
   mjNBc5DfJV06xOiUzzM/rKtr4QJSGPY0+zeYILcUB+ouuuw9rAQLYRXSX
   fbemIpE5e7DVpZdJCm1TEzjkeP6R6QkxAzoHYOeKiAmVqoAa+DAnFi/KM
   D3cxhmLM3JzPO/SmkIJoXwTIj+1sRoDnYKquRUxZssQWh06s+vdBiC3EZ
   UWi95cm+z2OReNH8b+KoRC8+G01HVgBMcvRvsQAdNgcLT6QJcBLIHXdIb
   TP7bzPzVc4tgk+ma+UD3BygnjznK4kOCwwY7a619IlpveviMt7IiC2ToK
   A==;
X-CSE-ConnectionGUID: SAQiSeo+SkqsqBcXb2r6jg==
X-CSE-MsgGUID: eV40gDwpQlukeqccHYbsIw==
X-IronPort-AV: E=McAfee;i="6800,10657,11986"; a="5304949"
X-IronPort-AV: E=Sophos;i="6.29,78,1794902400"; 
   d="scan'208";a="5304949"
Received: from fmviesa010.fm.intel.com ([10.60.135.150])
  by fmvoesa105.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 04 Dec 2026 10:38:03 -0800
X-CSE-ConnectionGUID: 2a6z4CCyQrStTqMfO9HClQ==
X-CSE-MsgGUID: mpMUwJHiR8COd3xrrdryqA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,78,1794902400"; 
   d="scan'208";a="14713385"
Received: from alekseim-mobl.ger.corp.intel.com (HELO localhost) ([10.245.245.10])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 04 Dec 2026 10:37:59 -0800
Date: Fri, 4 Dec 2026 20:37:56 +0200
From: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
To: "Rafael J. Wysocki (Intel)" <rafael@kernel.org>
Cc: Lorenzo Pieralisi <lpieralisi@kernel.org>,
	Mark Rutland <mark.rutland@arm.com>, Marc Zyngier <maz@kernel.org>,
	Daniel Lezcano <daniel.lezcano@kernel.org>,
	Thomas Gleixner <tglx@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Danilo Krummrich <dakr@kernel.org>,
	Hanjun Guo <guohanjun@huawei.com>,
	Sudeep Holla <sudeep.holla@kernel.org>,
	Robin Murphy <robin.murphy@arm.com>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Will Deacon <will@kernel.org>,
	Bartosz Golaszewski <brgl@kernel.org>, Leo Yan <leo.yan@arm.com>,
	linux-acpi@vger.kernel.org, linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org, driver-core@lists.linux.dev
Subject: Re: [PATCH RFC v2 2/9] ACPI: Introduce IRQ methods for static fwnodes
Message-ID: <axMIhPa77FGt1eA-@ashevche-desk.local>
References: <20261130-acpi-static-table-irq-probe-defer-v2-0-7e854fe7aecd@kernel.org>
 <20261130-acpi-static-table-irq-probe-defer-v2-2-7e854fe7aecd@kernel.org>
 <axMB-AftnQYL0-e6@ashevche-desk.local>
 <CAJZ5v0gF8kUmdECNfvQNqr0sy3i=+rvEXr14LQz4eC=n-PLZYg@mail.gmail.com>
X-Mailing-List: linux-acpi@vger.kernel.org
List-Id: <linux-acpi.vger.kernel.org>
List-Post: <mailto:linux-acpi@vger.kernel.org>
List-Help: <mailto:linux-acpi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-acpi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-acpi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-acpi+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <CAJZ5v0gF8kUmdECNfvQNqr0sy3i=+rvEXr14LQz4eC=n-PLZYg@mail.gmail.com>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo

On Fri, Dec 04, 2026 at 07:21:05PM +0100, Rafael J. Wysocki (Intel) wrote:
> On Fri, Dec 4, 2026 at 7:10 PM Andy Shevchenko
> <andriy.shevchenko@linux.intel.com> wrote:
> > On Mon, Nov 30, 2026 at 09:54:34AM +0100, Lorenzo Pieralisi wrote:

...

> > > +struct acpi_static_irq {
> > > +     u32 gsi;
> > > +     u8 trigger;
> > > +     u8 polarity;
> > > +     const char *name;
> > > +};
> >
> > I see a big potential of reusing this data type elsewhere in the kernel. Can we
> > have it somewhere in acpi.h or close enough and name like struct acpi_gsi?
> 
> It is defined in acpi.h AFAICS.

Oh, Friday — time for relaxation :-) Too much of the patches lately to look at.

> I like your suggestion for the name change though.

-- 
With Best Regards,
Andy Shevchenko


