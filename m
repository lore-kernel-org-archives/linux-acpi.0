Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.12
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797873734;
	b=iZe/hRq224QRhpvfRsQdOPOmBsUe7nyf1+zpdu9RPt2/Us66VfkSjHu83R/m/XVqcBcT
	 vFltNgj60TnRbl/5WO2qxWGuRdFz8VfykXj7/h1CpWGaAuJRFtRxIxHgwYHunDst+4sZb
	 q6ZbE1LYAm0bv5SEzS2x8EKw8Mj9uEczsFzp0FqbENerQlhidQoE/wgSGmzKQ7GZJiheL
	 IPe/haWDb33wbsgU02FslbTat4a1NQlxrluIOb5A8eGr7s9nc9HwfFHkiTQU9gp20do9O
	 lf7oqTlTUfJYVupL+cvbSFv0fRE51MEer39q5I24Uk3i2Fn9gLIcn69pCDrUhKMn66g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797873734;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Message-ID:Subject:
	 From:To:Cc:Date:In-Reply-To:References:Content-Type:
	 Content-Transfer-Encoding:User-Agent:MIME-Version;
	bh=F4YJerAb2m9BN6COQQ6IlHRwqv92Sy9TYfHpNgy1I44=;
	b=i6C7Hy5//YOYW+MfukMP+BCWXzY+AKSaf+8HhBrYUPtS/zYgpaE69gAloO16cfoNEahS
	 f8/uhw2T/Euk/tizTw7yQxo4vetdBB1gn5hcxUO3OzKBGlwegxnEfAvaXNDkqFdNx5B4v
	 tmJfH93zarDGlOA9iSkFGO0a/LyI++Nb/Nq3xbXtuZGitCYK8IGmKmddFUJJfV6BXbeRL
	 l7wsDN/FyXAQBxuNIBHwDBwWZbmdvQwlxy82Ly+OXI7+iiDlvijM6L6dBnnAuzgf+6uwI
	 xxRk/3iakjiNLHaA2NJQDPS68Eek+V5ODRQiQkIWgQaJnSaCqcAphVeq6eQ+Zzk81mA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b="ma8qE8+/";
	arc=none smtp.remote-ip=192.198.163.12
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.12])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 886F5606A636;
	Mon, 21 Dec 2026 17:22:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 886F5606A636
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ma8qE8+/
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797873734; x=1829409734;
  h=message-id:subject:from:to:cc:date:in-reply-to:
   references:content-transfer-encoding:mime-version;
  bh=F4YJerAb2m9BN6COQQ6IlHRwqv92Sy9TYfHpNgy1I44=;
  b=ma8qE8+/8/u4OjaRfUCZk25RjtZQBk8KhHZ9iBgHKhQv0aLBMBhnVO0B
   cUwOWY0nnUo4/v10bAn6o2iD6VZjsIlHQYtKurl7KokjVKL7Q+nbXUa7r
   MHLbUymP+UIdrGpVximwwprZOQYLef6FyU2d3xIx9/FhnVelO5plpbDR7
   Q419yF0s3ZLL7XXAR+ebypP2byrZwbLaUEpVrevh9O7AnKmAVEYrXcqlz
   mc4xFI5uJkGXx/TqAYtfbZhPTiR0+MGR5hGx8ov3GojFV2/tYLUBXKpis
   tSOHpdbR3cIIPddgjehDBdjZkqeBEReAFWHmiLusQG3qrDwTabGEvK5J7
   w==;
X-CSE-ConnectionGUID: UyePZZIbTy+20FaQrGQhqw==
X-CSE-MsgGUID: RgEa4uH8RgmI9wQoz0/ISw==
X-IronPort-AV: E=McAfee;i="6800,10657,12003"; a="6870661"
X-IronPort-AV: E=Sophos;i="6.29,118,1794902400"; 
   d="scan'208";a="6870661"
Received: from orviesa003.jf.intel.com ([10.64.159.143])
  by fmvoesa106.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 21 Dec 2026 09:22:13 -0800
X-CSE-ConnectionGUID: mEkE52d6T/Gh4vqCvVPSvQ==
X-CSE-MsgGUID: yK3k9kuESOO+qliaWujjPQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,118,1794902400"; 
   d="scan'208";a="18690366"
Received: from ettammin-mobl3.ger.corp.intel.com ([10.245.245.197])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 21 Dec 2026 09:22:10 -0800
Message-ID: <89d15fb1644725ab1fd6d1b1dbe007ec013ae476.camel@linux.intel.com>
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
Date: Mon, 21 Dec 2026 18:22:07 +0100
In-Reply-To: <BY5PR12MB5511761EB0252A5BE1F41448F95D2@BY5PR12MB5511.namprd12.prod.outlook.com>
References:
	 	<BY5PR12MB5511DCDA81590EB57E7F9F40F9512@BY5PR12MB5511.namprd12.prod.outlook.com>
						 <ax6sDfTWg6xmFj29@ashevche-desk.local>
						 <CAHp75VdUwPzTNmL7_+7JxZzuMi1WS+0RcPti0Yjm9eg75aHr7Q@mail.gmail.com>
						 <BY5PR12MB551130360898CD468C689067F9502@BY5PR12MB5511.namprd12.prod.outlook.com>
						 <ax_ff6gjLQy88GgA@ashevche-desk.local>
						 <BY5PR12MB55111AE82D3AA69EB7ACBA72F9502@BY5PR12MB5511.namprd12.prod.outlook.com>
						 <BY5PR12MB5511B1195A42117233A2CBAEF95F2@BY5PR12MB5511.namprd12.prod.outlook.com>
		 <665a283a5516217a16ece64849aa05908e276d12.camel@linux.intel.com>
		 <BY5PR12MB5511761EB0252A5BE1F41448F95D2@BY5PR12MB5511.namprd12.prod.outlook.com>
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

Thanks for uploading.

This dump pretty much confirms its firmware issue. To sum up:
1. RP12 (the dGPU slot) has specified GPE 0x6F in its _PRW() method,
yet this GPE has nothing to service RP12 wake - see _L6F in 'dsdt.dsl'.
2. Two pads, GPP_B_20 and GPP_D_23 linked to GPE 0x6F, are constantly
asserted but nothing can service them (_L6F method again). They cause
interrupt storm once corresponding GPE is enabled by the OS.

I found more related issues, three of them on N6506 laptop family:
https://discussion.fedoraproject.org/t/nvidia-gpu-not-detected-on-laptop-fe=
dora-42-dmesg-shows-nvrm-no-nvidia-gpu-found/154696/19
https://bugzilla.kernel.org/show_bug.cgi?id=3D221668
https://discussion.fedoraproject.org/t/vivobook-pro-15-oled-issues-with-sle=
ep-on-fedora-41-and-40/133875/9
https://bugs.launchpad.net/ubuntu/+source/linux/+bug/2126636

But, to be fair, I don't see vendor stating Linux support for these
laptops. IMO, a proper fix belongs in the firmware itself but its up to
OEM.

As a workaround, I recommend adding 'acpi_mask_gpe=3D0x6F' kernel
parameter and disabling RP12 wakeup, so interrupt storm and instant
s2idle resume respectively no longer appear.
Given your config, side-effects are unlikely but something might break.

Thanks,
Alan

On Thu, 2026-12-17 at 20:44 +0000, Theodore Winterbottom wrote:
> Hi Alan,
>=20
> Thank you for reviewing the findings and providing your
> interpretation.
>=20
> Your explanation regarding the underlying GPIO sources remaining
> pending while the aggregate GPE status is cleared is consistent with
> my experimental observations.
>=20
> I have uploaded the requested ACPI dump to the openSUSE Bugzilla
> report:
>=20
> https://bugzilla.suse.com/show_bug.cgi?id=3D1295382
>=20
> The dump contains 48 tables, including the DSDT and all 25 collected
> SSDTs. Only the MSDM table was excluded for privacy. All applicable
> table checksums have been verified.
>=20
> ASUS Executive Care has also agreed to consult its R&D team regarding
> the physical GPIO assignments and intended firmware configuration. I
> have submitted the relevant technical questions.
>=20
> Thank you for pointing me toward NVIDIA issue #905. I would be happy
> to test any relevant patches or perform additional diagnostics
> following your review of the ACPI tables.
>=20
> Best regards,
> Theodore Winterbottom
>=20
> ________________________________________
> From: Alan Borzeszkowski <alan.borzeszkowski@linux.intel.com>
> Sent: Thursday, December 17, 2026 13:48
> To: Theodore Winterbottom; Andy Shevchenko
> Cc: Andy Shevchenko; linux-acpi@vger.kernel.org;
> linux-gpio@vger.kernel.org; rafael@kernel.org; lenb@kernel.org;
> mika.westerberg@linux.intel.com; andy@kernel.org
> Subject: Re: [BUG] ACPI: Persistent GPE 0x6F interrupt storm on ASUS
> N6506MJ (Meteor Lake), two pending GPIO SCI sources
>=20
> Hi Theodore,
>=20
> Thank you for the extensive report, this really helps in diagnosing
> issues.
>=20
> Based on your evidence, it looks like wrong firmware configuration,
> at
> least for Linux. The GPP_B_20, GPP_D_23 pads are always pending and
> look like they belong in tier-2 GPEs, so they end up triggering SCI
> once the 0x6F GPE is enabled but firmware offers essentially empty
> control method (_L06F). This causes interrupt storm because pads are
> not really serviced and OS only clears the 'aggregate' GPE status.
>=20
> The runtime-suspend of RP12 only triggers this storm because kernel
> enables specified 0x6F GPE during transition.
>=20
> This begs the question if 0x6F GPE should be enabled at all, or is
> the
> proper control method missing. Checking Windows behavior would give
> us
> another perspective, although I'm inclined to think its not an issue
> there.
>=20
> Also I found related issue but on Lenovo laptops. Might be worth a
> look:
> https://github.com/NVIDIA/open-gpu-kernel-modules/issues/905
>=20
> Regardless of the cause, I would like to look into ACPI tables. Can
> you
> provide full ACPI dump?
>=20
>=20
> On Tue, 2026-12-15 at 10:59 +0000, Theodore Winterbottom wrote:
> > Hi Andy and Alan,
> >=20
> > I have some additional experimental results to share following
> > Andy's
> > suggestions.
>=20
> [...]
>=20
> >=20
> > **5. Questions and further investigation**
> >=20
> > Alan, I would particularly appreciate your perspective on the
> > following:
> >=20
> > - What would be the preferred method of directly identifying the
> > GPE
> > responsible for the non-EC ACPI wakeup during s2idle?
>=20
> Usually checking /sys/firmware/acpi/interrupts is enough. But I think
> your test already proves its 0x6F. If I understand correctly,
> disabling
> RP12 wakeup makes 0x6F GPE EN bit not set during suspend which
> prevents
> instant resume, regardless of pads config.
>=20
> > - Could the shared GPE mapping between GPP_B_20, GPP_D_22 and
> > GPP_D_23 explain why enabling RP12 system wakeup results in
> > immediate
> > resume?
>=20
> yes as above
>=20
> > - Given that selectively disabling the GPE routing of GPP_B_20 and
> > GPP_D_23 eliminates the runtime interrupt storm while retaining
> > GPP_D_22, would a platform-specific workaround be appropriate, or
> > should this be handled differently?
>=20
> I would check with ASUS folks first. And check behavior on Windows.
>=20
> > - Are there additional ACPI or PMC diagnostics that would help
> > distinguish the remaining S0ix failure from the GPE-related
> > problems?
>=20
> The S0ix issue you mention is unrelated IMO. I would investigate it
> separately.
>=20
> [...]
> >=20
>=20
> Thanks,
> Alan
