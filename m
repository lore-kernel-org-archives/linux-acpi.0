Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=65.109.113.108
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796766752;
	b=0lp1DtigEDBCU9CcTAvMQF8T7wDo3i73t0lsK2DmNVLnNDCzcGhsI6kowWa/N3cjZ9pN
	 d3HYStsw85obgDn+VWYBcBLdjOxZp+T4VniTRn8782+D3ThohCQHfGVTfoSfk4Di62RfK
	 elnCEHRq4pO3veTpXU0yl51neN7gw/10Od5PRUQTwUi4sTZ2liMoVQXWEWpeUI92d19b/
	 qLJ1jhVd/ioE1gD2Wwo+NyyvZcMQMHLTH0hZ12d7ySv7hNf4lDfF3y3wPF/0lquxfDS5N
	 i691ojpaEu/zxGvgw5+Yk0+80W1ytBWXwxlM8WHv/DSkEP+tAsrrfzY2c4XbrY9A9ug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796766752;
	h=DMARC-Filter:Received:X-Virus-Scanned:Received:DKIM-Signature:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=gqoslAL2nwUE2Ye2uRS742nzXgXoKgRddqZoqHzHNAI=;
	b=Ehpt7yjLYCVQfeXvW9OKxhhQ1IS8mt20Z4X4ou3ss9wfQmfMUW4cbQ5LI7gPOiqoD62W
	 1avFQBZsDp4IDU8wflZiJ1jtpdnoYB2EZgO5judf3V+g6PJQipTlbeC+0fUVNHnY76hW7
	 BoZIXpMtBckMUnT06Y0FopW17qFStskBpTbv8JsRn/hYG85DxVRT7bqpp8SJM+dvO0LTq
	 CMuLNqhKO0X1cmHLhpAJ1p9GHJ40hKulXATi/15fIjPaTX4DAuM5/RBetaPmAqeFBS43T
	 pAgXkgDJKnvU+ljG5yKsMsAf1fbR/X7Nv+tSRKyzeoDOnkzz5UdzRzNjklTU/woz/PQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=alien8.de;
	spf=pass smtp.mailfrom=alien8.de;
	dkim=pass header.d=alien8.de header.i=@alien8.de header.a=rsa-sha256 header.s=alien8 header.b=Lqpakpd2;
	arc=none smtp.remote-ip=65.109.113.108
Received: from mail.alien8.de (mail.alien8.de [65.109.113.108])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A64B3606A31D;
	Tue,  8 Dec 2026 21:52:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A64B3606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=alien8.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=alien8.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (4096-bit key, unprotected) header.d=alien8.de header.i=@alien8.de header.a=rsa-sha256 header.s=alien8 header.b=Lqpakpd2
Received: from localhost (localhost.localdomain [127.0.0.1])
	by mail.alien8.de (SuperMail on ZX Spectrum 128k) with ESMTP id D1BD140E020D;
	Tue,  8 Dec 2026 21:52:23 +0000 (UTC)
X-Virus-Scanned: Debian amavisd-new at mail.alien8.de
Authentication-Results: mail.alien8.de (amavisd-new); dkim=pass (4096-bit key)
	header.d=alien8.de
Received: from mail.alien8.de ([127.0.0.1])
	by localhost (mail.alien8.de [127.0.0.1]) (amavisd-new, port 10024)
	with ESMTP id Xq4PsVFcT33f; Tue,  8 Dec 2026 21:52:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=alien8.de; s=alien8;
	t=1796766740; bh=gqoslAL2nwUE2Ye2uRS742nzXgXoKgRddqZoqHzHNAI=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=Lqpakpd2jGDjxlsnbc525w0UHu39T9FOt7CBz3XLP9/5ZTuwx1Hn7SHDfnvBoMg7r
	 Vu8XVze2dAg0gMLGdoyOe5It+W0jrdSe/xYPDKXZcinIKLkpXlf/VKKOLlM0D+Ie7F
	 s7vPKmgTEDpBCdiIda/I3EWV1L5HrPoZx/PjRbzv0xk2/Ilh1huM/gIsn3PtGpV03/
	 OFWF6Tc8sbjnHG8061RyUPuB+YAJYJ7Ir3IzH01NLetH0sg/SMsFo5Reo11y/8SIaR
	 PPBvBhbc5fbf25BCeooX+Uuqr70jPMH3IiFcaKXaAVPLMThxln7fKs18/XOMLI9Bbl
	 Ha3QutZSpOIel/n9ChmxxXxZWtlXiGpt0m7IgHN/i26PPXnsUE5dMsb97tbcUK5LPx
	 0/a/bUtV9R4W851p5WpBli+ulx8gNosYIskxkQtFYZlhh1/b78Zz2qfOvMF3/ppbCS
	 1UwmpmzQuUbobNpYYfKtlMt2andtXTQwMFnqDGgwMP4QBcnLaYFdHyH7cDS/4Lar0E
	 cmi1/6Dr3a1tyaZDSzdyRjfy7ruY7fUGmcSHegFsjebwk80G2Mnu6vACUYNSUYsjxY
	 7tKpZwdRvgFYtzQ8o+p5jN2Fl25Bghn3l7L0mvu9xG/Z6ijOlKpScM+vWA8nEMea7v
	 SuzVDMhEHNc6euuq1cl+Z0to=
Received: by mail.alien8.de (SuperMail on ZX Spectrum 128k, from userid 1005)
	id 786B540E0268; Tue,  8 Dec 2026 21:52:20 +0000 (UTC)
Date: Tue, 8 Dec 2026 21:52:20 +0000
From: Borislav Petkov <bp@alien8.de>
To: Lee Jones <lee@kernel.org>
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
Message-ID: <20261208215220.GAaxh8FGTQZpAQVcC4@fat_crate.local>
References: <20261207191843.1919506-1-lee@kernel.org>
 <20261207211648.GAaxciQLL8GrIjIwok@fat_crate.local>
 <20261208080345.GI12361@kernel.org>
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
In-Reply-To: <20261208080345.GI12361@kernel.org>

On Tue, Dec 08, 2026 at 08:03:45AM +0000, Lee Jones wrote:
> Sorry which Sashiko issues are being fixed by Versalnet?

https://lore.kernel.org/all/20261208124624.460000-1-shubhrajyoti.datta@amd.com
