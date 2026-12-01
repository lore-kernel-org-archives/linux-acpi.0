Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=82.195.75.108
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796147828;
	b=5FrpZ0FXShCVUmdFAjfsrrvrutk+FEcsjQBORezzx8lD83/GM8XBqmZoZG2TtgVJ/SD4
	 LGJksumHcM0bhPHe8/55OYIBGxWV6W2maSRYFlWQ/iLGNJUbpIbovp/6VKt8j7ySDcc/J
	 0UEyKgslWhx9NGUn7ifxNEX3J6AVtyJBzR7LajxLxDdqa6Yjq2pz0eT5Jgo+ea0TYhap0
	 qevB/+Uz63XOETE8GiBvASDouUk827PYSHIWPTIAyQHInETnhIBNJyvHW/WiK2aOULQj1
	 PkmeV3WyEKjwDDd16MpOL00WpUBLbNI8rdddwErtvO2BEsKzkc+cBsd3p9nkQyYkkyw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796147828;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To:X-Debian-User;
	bh=EjgMqF4dX8neFX3AqGDX1hOeQAoNQrRU/4SSN/A2Czw=;
	b=aIk2m31iA7cqeNfPKAtDDGPeZcMes4yIlibFD6OnS1GxUJs1q9xc3rKY2qKdAbXxGN3/
	 7rAoE6mWIVZKUnxTHI0zMIt4vBwhiqc+9O1ubaspWsjmdytkbtaSWSxoCfKPrpJ9EW2Xq
	 eoWvPAXikWNAJTU/E56DvqtMTVk/VdH8DJxFRNu++I+nLQ8e31FNAr5xwWZB4UjOeRGRs
	 yZ1OsQgljnNnT7FxiHJKWMnhx3d3VwMLcP5P9aD2tPMsukzFDW/YLp6wtDWN6XMb4aQIc
	 IX9GkoOq+maBdvHEErj8DCCK6qR9u+6S1rJuJC2IQB9a7uy5CDgEjuvx8eAlTjnTaZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=debian.org;
	spf=pass smtp.mailfrom=debian.org;
	dkim=pass header.d=debian.org header.i=@debian.org header.a=rsa-sha256 header.s=smtpauto.stravinsky header.b=aLRI4XJG;
	arc=none smtp.remote-ip=82.195.75.108
Received: from stravinsky.debian.org (stravinsky.debian.org [82.195.75.108])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 24346606A31A;
	Tue,  1 Dec 2026 17:57:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 24346606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=debian.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=debian.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=debian.org header.i=@debian.org header.a=rsa-sha256 header.s=smtpauto.stravinsky header.b=aLRI4XJG
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=debian.org;
	s=smtpauto.stravinsky; h=X-Debian-User:In-Reply-To:Content-Type:MIME-Version:
	References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description;
	bh=EjgMqF4dX8neFX3AqGDX1hOeQAoNQrRU/4SSN/A2Czw=; b=aLRI4XJGHtdgh7atL4fV77Bkkv
	eLy9C/HQ/fJiKkhGq/8ybhcVyTD3T2Wk+iILPNz+DdvhH4aaQsue0bUUYEIiE5Ol6GXAP60hXnSZl
	S8vGqJE1ipuDPPLTJbwqzINisoHBMTH8qw60SSk4dxaT+70iYKQRILVYlJQ+likvKammcukyb5AAt
	y+wtOW6vpjM8wpKI0a8Qizilk5W6HXih0Ko408e1jSXmKXBys0zOv5+J/KE4b3kVZphhG1XeoXMfv
	zfc3poWaACLk5YUr7H295vw7TQHLvvyH3QpUl3mWjrSRfmSFzbCRPSG+Tv8wN2IZl8eT8FyA8ATda
	akd9AcPw==;
Received: from authenticated-user
	by stravinsky.debian.org with esmtpsa (TLS1.3:ECDHE_X25519__RSA_PSS_RSAE_SHA256__AES_256_GCM:256)
	(Exim 4.96)
	(envelope-from <leitao@debian.org>)
	id 1xYS62-000v10-1G;
	Tue, 01 Dec 2026 17:56:54 +0000
Date: Tue, 1 Dec 2026 09:56:48 -0800
From: Breno Leitao <leitao@debian.org>
To: Pierre Gondois <pierre.gondois@arm.com>
Cc: linux-kernel@vger.kernel.org, "Rafael J. Wysocki" <rafael@kernel.org>, 
	Len Brown <lenb@kernel.org>, Tony Luck <tony.luck@intel.com>, Borislav Petkov <bp@alien8.de>, 
	Hanjun Guo <guohanjun@huawei.com>, Mauro Carvalho Chehab <mchehab@kernel.org>, 
	Shuai Xue <xueshuai@linux.alibaba.com>, Maciej Wieczor-Retman <maciej.wieczor-retman@intel.com>, 
	Pawel Chmielewski <pawel.chmielewski@intel.com>, Dave Jiang <dave.jiang@intel.com>, 
	Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>, "Fabio M. De Francesco" <fabio.m.de.francesco@linux.intel.com>, 
	Terry Bowman <terry.bowman@amd.com>, Dan Williams <djbw@kernel.org>, 
	Kuppuswamy Sathyanarayanan <sathyanarayanan.kuppuswamy@linux.intel.com>, linux-acpi@vger.kernel.org, acpica-devel@lists.linux.dev
Subject: Re: [PATCH] ACPI: extlog: Report error severity using GHES bindings
 in MCE
Message-ID: <aw8KVxUXrLGXEI5B@gmail.com>
References: <20261130172112.348520-1-pierre.gondois@arm.com>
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
In-Reply-To: <20261130172112.348520-1-pierre.gondois@arm.com>
X-Debian-User: leitao

On Mon, Nov 30, 2026 at 06:21:09PM +0100, Pierre Gondois wrote:
> MCE extended logs report raw CPER severity values to
> log_non_standard_event(). GHES relies on the GHES bindings in
> ghes_do_proc(). The rasdaemon interprets the severity
> as a GHES_SEV_* value.
> 
> Translate the CPER severity with ghes_severity() before reporting
> the event.
> 
> Fixes: a2995f7dab51 ("ACPI: extlog: Trace CPER Non-standard Section Body")
> Signed-off-by: Pierre Gondois <pierre.gondois@arm.com>

Reviewed-by: Breno Leitao <leitao@debian.org>
