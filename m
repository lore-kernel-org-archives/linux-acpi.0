Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797533297;
	b=3BV95/icEj+MDFqrq50PvX+xC7qG38tp65ThwKtNUOAVzeL8E1y4UK89WFm+mxCCIfXg
	 11omJrRUgAiqr1jhV2tAxzc6xxO0mm6thxcMk93HnEYE+RTNUeY/gK3+eRndx10mmqNZg
	 xKtdJx27rhEzTauk9YbvbMpeMSwHJ7Ubxy8KuQdd4JXFX+az0bDSqYlOP9tRpsap8A91l
	 Oy5jq/cHt8ykw89eBk9uusZ1ba0bYHvYnjKLn3/4TnA0mjcaOqKa3cQEeZja18+beWTZ1
	 kSb8Cz3lhdm/M8s+FkU1eRLUbaqf/Caxafgny3PVCvNbUUyQfFDpyNE3rgqcaf3nHgw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797533297;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Message-ID:Subject:
	 From:To:Cc:Date:In-Reply-To:References:Content-Type:
	 Content-Transfer-Encoding:User-Agent:MIME-Version;
	bh=4AWjrMb+jivNVT/2+xrtjJ5oUbBHnI2lJkCqfS/Bd3I=;
	b=oDNSntxf42G074PYLidRtNzoA5LjzFvW1QGqt5N09FJBRTs9lnGQhdNXdVIEQqXO7uNO
	 SYlXfUqkqn21ccMyrmJi2qJoTkC1rESOt0xdrHCRKdoWSU/wyHzdwxcDXATTaWj7AHllC
	 JP5KmUl6JEHk05naZ7vfT3StGEbRh2gxCwucA8v/lDfZZ5gkXO/MYewjwNNJOZbfKM3Yi
	 /gSN7tx4OBEfYC3NhUK8QDCsbodSGzfxpOJdSb9Qc53qB9hlbQMPMHmpUMcUsU0CXcEwP
	 VQ/47xG3zAH7G/Z1AlQG5yD6HPjlNhgCFDj/eKqifQO4wzlrel+v7kOBLIp6v3H1Rtw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=WhJpOb5Q;
	arc=none smtp.remote-ip=192.198.163.5
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.5])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CA543606A6AF;
	Thu, 17 Dec 2026 18:48:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CA543606A6AF
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=WhJpOb5Q
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797533297; x=1829069297;
  h=message-id:subject:from:to:cc:date:in-reply-to:
   references:content-transfer-encoding:mime-version;
  bh=4AWjrMb+jivNVT/2+xrtjJ5oUbBHnI2lJkCqfS/Bd3I=;
  b=WhJpOb5Qh0mOhRD8D2V4pQbQS+PXTF/v4jYE2Up9FP+aVpqCysRkba/k
   FCn+/3pZLkBm5t+EGGsbXmWZ7AvFCqdHsUOoj9TIqj6ZfIw2/sL+Eo0jK
   6XAf9AN+OsXe70C4LeaWDYZmDljOTHa6nLQ/+EX5HIXqYv/ui33fkLBwB
   suyjzDFGXScVAMZDmLM4AV+u3vrzNdga57AKUDGPzjvl/ahfM8N1HNWW2
   is2U2o38cZ6XJ1I4QyY9ZhGesV1ZVuuOGSsYFw0nR4H4aENV5Ruf9W7yi
   0qN7yr90JWzhEALKjp8w+wQwjEgxcTW7EjIPSois7xTANFrLTG+xkiSAs
   Q==;
X-CSE-ConnectionGUID: 6zJUcl1GR/mP3EhRytOdbw==
X-CSE-MsgGUID: dZc6hYzxQ1Gq3mNaHXYgIg==
X-IronPort-AV: E=McAfee;i="6800,10657,11999"; a="808409"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="808409"
Received: from fmviesa004.fm.intel.com ([10.60.135.144])
  by fmvoesa115.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 17 Dec 2026 10:48:16 -0800
X-CSE-ConnectionGUID: uYasOKqrRjukzzvSEPGWeg==
X-CSE-MsgGUID: X8zjHV4VTWOf+8SjL/OwIw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="17749120"
Received: from aborzesz-mobl3.igk.intel.com ([10.237.140.42])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 17 Dec 2026 10:48:14 -0800
Message-ID: <665a283a5516217a16ece64849aa05908e276d12.camel@linux.intel.com>
Subject: Re: [BUG] ACPI: Persistent GPE 0x6F interrupt storm on ASUS N6506MJ
 (Meteor Lake), two pending GPIO SCI sources
From: Alan Borzeszkowski <alan.borzeszkowski@linux.intel.com>
To: Theodore Winterbottom <TheodoreWinterbottom20661@outlook.com>, Andy
 Shevchenko <andriy.shevchenko@intel.com>
Cc: Andy Shevchenko <andy.shevchenko@gmail.com>,
 "linux-acpi@vger.kernel.org"	 <linux-acpi@vger.kernel.org>,
 "linux-gpio@vger.kernel.org"	 <linux-gpio@vger.kernel.org>,
 "rafael@kernel.org" <rafael@kernel.org>,  "lenb@kernel.org"	
 <lenb@kernel.org>, "mika.westerberg@linux.intel.com"	
 <mika.westerberg@linux.intel.com>, "andy@kernel.org" <andy@kernel.org>
Date: Thu, 17 Dec 2026 19:48:11 +0100
In-Reply-To: <BY5PR12MB5511B1195A42117233A2CBAEF95F2@BY5PR12MB5511.namprd12.prod.outlook.com>
References:
			 	<BY5PR12MB5511DCDA81590EB57E7F9F40F9512@BY5PR12MB5511.namprd12.prod.outlook.com>
				 <ax6sDfTWg6xmFj29@ashevche-desk.local>
				 <CAHp75VdUwPzTNmL7_+7JxZzuMi1WS+0RcPti0Yjm9eg75aHr7Q@mail.gmail.com>
				 <BY5PR12MB551130360898CD468C689067F9502@BY5PR12MB5511.namprd12.prod.outlook.com>
				 <ax_ff6gjLQy88GgA@ashevche-desk.local>
				 <BY5PR12MB55111AE82D3AA69EB7ACBA72F9502@BY5PR12MB5511.namprd12.prod.outlook.com>
				 <BY5PR12MB5511B1195A42117233A2CBAEF95F2@BY5PR12MB5511.namprd12.prod.outlook.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.56.2-9 
X-Mailing-List: linux-acpi@vger.kernel.org
List-Id: <linux-acpi.vger.kernel.org>
List-Post: <mailto:linux-acpi@vger.kernel.org>
List-Help: <mailto:linux-acpi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-acpi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-acpi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-acpi+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Hi Theodore,

Thank you for the extensive report, this really helps in diagnosing
issues.

Based on your evidence, it looks like wrong firmware configuration, at
least for Linux. The GPP_B_20, GPP_D_23 pads are always pending and
look like they belong in tier-2 GPEs, so they end up triggering SCI
once the 0x6F GPE is enabled but firmware offers essentially empty
control method (_L06F). This causes interrupt storm because pads are
not really serviced and OS only clears the 'aggregate' GPE status.

The runtime-suspend of RP12 only triggers this storm because kernel
enables specified 0x6F GPE during transition.

This begs the question if 0x6F GPE should be enabled at all, or is the
proper control method missing. Checking Windows behavior would give us
another perspective, although I'm inclined to think its not an issue
there.

Also I found related issue but on Lenovo laptops. Might be worth a
look:
https://github.com/NVIDIA/open-gpu-kernel-modules/issues/905

Regardless of the cause, I would like to look into ACPI tables. Can you
provide full ACPI dump?


On Tue, 2026-12-15 at 10:59 +0000, Theodore Winterbottom wrote:
> Hi Andy and Alan,
>=20
> I have some additional experimental results to share following Andy's
> suggestions.

[...]

>=20
> **5. Questions and further investigation**
>=20
> Alan, I would particularly appreciate your perspective on the
> following:
>=20
> - What would be the preferred method of directly identifying the GPE
> responsible for the non-EC ACPI wakeup during s2idle?

Usually checking /sys/firmware/acpi/interrupts is enough. But I think
your test already proves its 0x6F.=C2=A0If I understand correctly, disablin=
g
RP12 wakeup makes 0x6F GPE EN bit not set during suspend which prevents
instant resume, regardless of pads config.

> - Could the shared GPE mapping between GPP_B_20, GPP_D_22 and
> GPP_D_23 explain why enabling RP12 system wakeup results in immediate
> resume?

yes as above

> - Given that selectively disabling the GPE routing of GPP_B_20 and
> GPP_D_23 eliminates the runtime interrupt storm while retaining
> GPP_D_22, would a platform-specific workaround be appropriate, or
> should this be handled differently?

I would check with ASUS folks first. And check behavior on Windows.

> - Are there additional ACPI or PMC diagnostics that would help
> distinguish the remaining S0ix failure from the GPE-related problems?

The S0ix issue you mention is unrelated IMO. I would investigate it
separately.

[...]
>=20

Thanks,
Alan
