Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798530654;
	b=fqKOaIGm6XwYn0NPNtEZ+YlTztKxcC0+Ht19B5FJ5Obt3H3X6pjw8Y6n/+NCjs1t9/Vr
	 d5eEUBEkxqLA72gVyl76Z0C/M25mdiBAoYWg8Xktkmsa+7xWzs30bD+7nHCKr0aMfmVKd
	 90NKwicgQn49zzAOYwBwjAZBlUt33Bcpmn3riE5f8klI9gGB392IypxM+5rovK2phT8gd
	 iXBzmhxzVALtSh39oephkKjUOe34VmCJY1qik1f1dTV3onl2noxe0rOEkM0RbPwg5DHou
	 2zeG2Iy3cpwuleQLaXX6fAa4u/FLDSELobPJ40FYLnegqyl1fQ9XBxeXdJLx4QzlfoQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798530654;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=8C6J8lVb4tqMedKggMWUrqXeIu42xRNXFn1fw8ksf+E=;
	b=GQwDUIwBun8q4dkXv4Yu1QNe/PVFFVSaJhNKwdUsAzJ2Xx5E/oahrFyIXndyDUfOK2t2
	 ez0SrcxKRaON1NGfAvwum889b5lmYvSfZoq87hIxf290R3S8/1pyVUUOhBEuu/KOm4MuZ
	 Z5IX0PFUqkOC4c8atdTslQpRL855ukfZBIWtzZD9idSh7Aei6xI3Y9PB54u4nnX3MqqY0
	 n0H/cPAVAPlK8DXR2pdDshaGhH1mqmzxeF5AyW1DJY6G8uuVLIzFG/K6x1Vy698lCKqV1
	 HnaUyTG9DnbsEAT1A1Pymvs4rNen7ORhr9J3wKAvV0xq+CyLsu8cjfEHE61ENoKaY5g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="k2/wywSa";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE6B1606A31F;
	Tue, 29 Dec 2026 07:50:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=k2/wywSa
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B8FC41F000D9;
	Tue, 29 Dec 2026 07:50:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798530654;
	bh=8C6J8lVb4tqMedKggMWUrqXeIu42xRNXFn1fw8ksf+E=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=k2/wywSaQXfU/bgpz3ENFdOcjfhDilarruPx3LnsszWg3fcqoaYNJevfyPxC05d5l
	 iXUbMcGb82ltfGTpphWCBV+SD4EMwm3qoaN/pI/bB0kgzm3oiGbncs/mYtGQ89kfwi
	 DaavY7Hp/MKq2H8d8TIpckOiSEH1SQ2Sk5iX1XBX5M9ew45qW3YjRbXzBNJcRHulkQ
	 5e3vkybtzemgiwHHF+YRs86pfJVntk8qEBCgXJUvRBBaOwIPyTHBwN1xvXnbAyPU93
	 zzSEoMeZkJDzhFR24acmiqwDecbK+CvubIO0PRFbGUmEL/MDhRNyxBaIley+7j19ax
	 FO60P3yBEjxtA==
Date: Tue, 29 Dec 2026 09:50:49 +0200
From: Mika Westerberg <westeri@kernel.org>
To: Lenart Kos <koslenart@gmail.com>
Cc: Mika Westerberg <mika.westerberg@linux.intel.com>, shorezero@proton.me,
	Mingyou Chen <qby140326@gmail.com>,
	Andy Shevchenko <andriy.shevchenko@linux.intel.com>,
	Linus Walleij <linusw@kernel.org>,
	Mario Limonciello <mario.limonciello@amd.com>,
	Shyam Sundar S K <Shyam-sundar.S-k@amd.com>,
	"Rafael J. Wysocki" <rafael.j.wysocki@intel.com>,
	Bartosz Golaszewski <brgl@kernel.org>, linux-gpio@vger.kernel.org,
	linux-acpi@vger.kernel.org
Subject: Re: [PATCH] gpiolib: acpi: Add ignore_wake quirk for Lenovo Legion
 Pro 5 16ADR10
Message-ID: <20261229075049.GA2848@qnap.lan>
References: <20261126104936.GO191152@black.igk.intel.com>
 <20261228234641.6575-1-koslenart@gmail.com>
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
In-Reply-To: <20261228234641.6575-1-koslenart@gmail.com>

Hi,

On Tue, Dec 29, 2026 at 12:46:41AM +0100, Lenart Kos wrote:
> On Thu, Nov 26, 2026 at 11:49:36AM +0100, Mika Westerberg wrote:
> > Then when the system enters s2idle and
> > the pin 4 triggers this only sees the controller wake and brings the system
> > back without even running the second level handler.
> 
> Hi,
> 
> I have the same pin 4 problem on a Lenovo Legion Pro 5 16ARX8 (82WM,
> BIOS LPCN62WW), but with S3. The 16ADR10 and the Lecoo N176 reports are
> about S3 too, and as far as I can tell the draft only covers s2idle.

Yes, this is s2idle only. S3 is done by the firmware completely and
kernel does not have control over it.

> I traced the pin 4 register over one S3 cycle on 7.3.10, with an external
> display connected and without ignore_wake:
> 
>   acpi_suspend_enter() entry:   0x00057c00  (nothing pending)
>   acpi_suspend_enter() return:  0x30057c00  (interrupt and wake status set)
> 
> So the pin fires after the kernel has entered S3, and there is no event to
> handle before that. In June I also saw the wakeup with the nvidia and
> nouveau modules blocked.
> 
> With gpiolib_acpi.ignore_wake=AMDI0030:00@2,AMDI0030:00@4 the laptop stays
> asleep.
> 
> Would DMI quirks be acceptable for the machines that use S3? If so, I can
> send one for the 16ARX8.

If it fixes the issue I don't see why not. Although always better if
there is a way to avoid the quirk completely.
