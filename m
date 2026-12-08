Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796717032;
	b=1uMqKqgPq01JWMCAWTamGkK67a6Q+rCyCAPPBdUKzzu0IUWlbaVS+KQQ6jXRoWQCz+6E
	 O2k1M5ziM17go+dG4xE1Ium7kPEyThLg7KbKYnPmRahB5SWw0tOFYPX88BI9xM8D8BMW8
	 kX/adhSW5pX/bPF9XaTNcwkdv3cAFADX/HCv+4aYk4Uy0b+AOJmmD0R05g8jtbNJSr2N5
	 VD6gkmj072Ic+m9HPzVQwcsqMC6WuQH+fytdRvUJE59/Tt0BQz7pBm14TggkWJBkmk0fh
	 pW8wPU0iUsZg9QA8iU0NQ+02OWwoG0G0yt+Ytc+P4Voj3YUbe4d4Rqgx/5aUX9l0Dvw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796717032;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=lHbTTqGpsnw6Nj9WTcGQ/KE+rzHXTTJa5FjGMO/rxaE=;
	b=rI079iTK3hZ0RDijQxHDr/UlcDULjoeQF09Zjz4e6urXFPaXEMXtnZ666p99V3KBcggN
	 yZ9QYL4SgPG5RkFB2KHYTCVnG0aD2J95aOv4m2b6+dU4VQwzGam6vfLZ69xMbttTVYhbC
	 y3rV3Ox0tAlCniJSwbMeOjubw1anNBypXv4QeXsupqSQMp5+qMzyqhu60naH2/WNeIlK+
	 nUhYbl1NQcfdsOMVma6H+gOxAfDg54OCCeoHg/EvN9HeNynR+9HYVbn9Ve1UcaeAcKNOb
	 coRdrHKDdvKothVp3TGADc3BsDX3RXNmbYkGgZYrxREFfz22o/wJsOFkWT6bHFGR6Qg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Y99gGGF2;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A807F606A31D;
	Tue,  8 Dec 2026 08:03:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Y99gGGF2
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8E8101F0092B;
	Tue,  8 Dec 2026 08:03:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796717032;
	bh=lHbTTqGpsnw6Nj9WTcGQ/KE+rzHXTTJa5FjGMO/rxaE=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=Y99gGGF2Hhw2cnX8AG3JBKKBZQIE6AndvsxsBNIiHk8ZhynMPYR8PNdT5OoHIgso6
	 rVhGm4dIqo+YgkhlNk8ztevLSmA56J0/y66ScSTVM7+IhFyWMMFt3QKGjJdCjS3kEI
	 ZQf+U2uaAOSbDGkO5+HwgROvW2YW44eqsiFADIQwl47NLv4AOuWCKBERolQYLWlMQ6
	 G4FtMzdEujX8/SAZPJCEGTbSlLv+uPnmwukBL7EbReWQ5rGNFlWIgJC78AfjNZIeWz
	 +fcmAIdiqfZ9Hdac0E0MksygMCT08VoIfbIqQ7QVD77ygR6E2mWzoBabdxzriXooL8
	 8dox0/eZnksiw==
Date: Tue, 8 Dec 2026 08:03:45 +0000
From: Lee Jones <lee@kernel.org>
To: Borislav Petkov <bp@alien8.de>
Cc: linux-kernel@vger.kernel.org, "Rafael J. Wysocki" <rafael@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>,
	Dave Jiang <djiang@mvista.com>, Dave Peterson <dsp@llnl.gov>,
	dave_peterson@pobox.com, Dinh Nguyen <dinguyen@kernel.org>,
	Doug Thompson <norsk5@xmission.com>,
	Hanjun Guo <guohanjun@huawei.com>, linux-acpi@vger.kernel.org,
	linux-edac@vger.kernel.org,
	Mauro Carvalho Chehab <mchehab@kernel.org>,
	Qiuxu Zhuo <qiuxu.zhuo@intel.com>,
	Radhey Shyam Pandey <radhey.shyam.pandey@amd.com>,
	Sergey Temerkhanov <s.temerkhanov@gmail.com>,
	Shuai Xue <xueshuai@linux.alibaba.com>,
	Shubhrajyoti Datta <shubhrajyoti.datta@amd.com>,
	Thor Thayer <tthayer@opensource.altera.com>,
	Tony Luck <tony.luck@intel.com>,
	Yazen Ghannam <yazen.ghannam@amd.com>,
	Ying Huang <huang.ying.caritas@gmail.com>
Subject: Re: [PATCH 00/14] EDAC: Fix 14 critical and high bugs across EDAC
 core and drivers
Message-ID: <20261208080345.GI12361@kernel.org>
References: <20261207191843.1919506-1-lee@kernel.org>
 <20261207211648.GAaxciQLL8GrIjIwok@fat_crate.local>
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
In-Reply-To: <20261207211648.GAaxciQLL8GrIjIwok@fat_crate.local>

On Mon, 07 Dec 2026, Borislav Petkov wrote:

> On Mon, Dec 07, 2026 at 07:17:12PM +0000, Lee Jones wrote:
> >  drivers/edac/i82875p_edac.c   |  9 ++--
> >  drivers/edac/thunderx_edac.c  | 79 +++++++++++++++++++++--------------
> 
> Those two are orphaned, you can ignore them. Versalnet has a set in flight
> which should be fixing all Sashiko complaints, and the others have
> maintainers who I'm hoping will holler.

Sorry which Sashiko issues are being fixed by Versalnet?

-- 
Lee Jones
