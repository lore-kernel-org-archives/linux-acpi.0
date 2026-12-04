Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=65.109.113.108
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796421940;
	b=XGhP8dj85l+uTKBazEblZqonGvjmKw6rEh9hCq2k9zRk/93oI9IuXkeibopj3VM8ql38
	 zfHYSeajIMm/p3cBFXBfgugRgS8bw+TNjc9XEgy5i+tdoc68ILlGL4Fqpha1cXgpqfq+O
	 GlrJx/d3bogoj55jQBvEpA0afPu3bSmuuQj/uAMZBGMLeNTsFAdnarHvPcKNvGqc0aD8i
	 ly5ryRazCJfZZxoWf4VBoujFR7Uevw7eirnhJUpOMxDjPOgqcPTFN3SoXZv8xUc1JXx6G
	 rhvFq+YSkoGaoTY72d6S/YuEQyQMn4MZ7/BPX0H06MMK1pXEcylLcOvAlQ3G46WhE1A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796421940;
	h=DMARC-Filter:Received:X-Virus-Scanned:Received:DKIM-Signature:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=iRopk0C9lZaFzdYDQJSfJD6Pm0sDOcbKGs3fqRRrxak=;
	b=1KFWSP+A3jYxbY9pFzEIBW0pA8GWNEKVfqnXFXlxA1FbRVEBdjmTqVCLYfL7tEaNm5xv
	 v8WjB0XyyLQHr6ebWhcvB3LTrX3AbUYDH2G8gdP2HfnUMZ4xXxuLjuC+ekDFvShgpFGPc
	 zzxf3pDtNBFGg0oX/6mMrjcG/raVhchCCCIipnsjX///49R3LzfIBXAv7jPT7B8irYEFw
	 cWEsKQGI5tYfjrA+asUh/6VFpq6ZDG2bqFObcZ4tqlnGhnFUAsJCUZ8ffaEGjCHNqE5zC
	 VrI6KISFcZO5ALsuhFdYVV6jZHJRfYPXLNTe6YXzyzC/JCr9lLfPw8/czLve6DC9n/w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=alien8.de;
	spf=pass smtp.mailfrom=alien8.de;
	dkim=pass header.d=alien8.de header.i=@alien8.de header.a=rsa-sha256 header.s=alien8 header.b=D0OLLXSb;
	arc=none smtp.remote-ip=65.109.113.108
Received: from mail.alien8.de (mail.alien8.de [65.109.113.108])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BA03A606A322;
	Fri,  4 Dec 2026 22:05:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BA03A606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=alien8.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=alien8.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (4096-bit key) header.d=alien8.de header.i=@alien8.de header.a=rsa-sha256 header.s=alien8 header.b=D0OLLXSb
Received: from localhost (localhost.localdomain [127.0.0.1])
	by mail.alien8.de (SuperMail on ZX Spectrum 128k) with ESMTP id 7A00A40E024D;
	Fri,  4 Dec 2026 22:05:30 +0000 (UTC)
X-Virus-Scanned: Debian amavisd-new at mail.alien8.de
Authentication-Results: mail.alien8.de (amavisd-new); dkim=pass (4096-bit key)
	header.d=alien8.de
Received: from mail.alien8.de ([127.0.0.1])
	by localhost (mail.alien8.de [127.0.0.1]) (amavisd-new, port 10026)
	with ESMTP id TWfULsHggEAd; Fri,  4 Dec 2026 22:05:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=alien8.de; s=alien8;
	t=1796421927; bh=iRopk0C9lZaFzdYDQJSfJD6Pm0sDOcbKGs3fqRRrxak=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=D0OLLXSb54K62f5uc1MW/O1vr5itsCPOnVDgXVkMhZfVZLz+i0NqEEGnPX5m/GU/0
	 OYeQI9oYU+9KzA+f1qJyxcMGcGX+HtxlAG3U5GEa7qDAJA4F8XxmhSd0VAhESFQDYi
	 LY60p2sKrAKubg+YggHVuM+55bJJwyDQCVy9xPnB2zGEJQQxzbzfcVwnr/0EEby+g3
	 dZHzXwDriW5hWSd4CSA+PdQbf/AXGWiyQTfh0QUBhYhbRQuAqIBeHQTGJWnbEsLKUn
	 DQPVpYF9/tm1iebWOf34RkM05zhqF+VZf4fIqpqlendCFdvZcbc02hRIKLXFDBe2qK
	 5JAylQY0i+/09Dnt4ikV/kstaevcni5/s5jP1YVLloQA2Zo7YsELJxu0Xnw2CLv637
	 wwksxvT8b8WwJsXuMTqpbCYj93ao/zsH2kpQSHcFIy10UJa+QJwC3hA2UzBJNa0iO0
	 hr0CGiS2iAMMSU3zhRUPuoMGLzyILUO5M9Al6jT2x/7OXAhveNwdQglRgGeoVjmm3a
	 OI694A28IPgAurLRVp9FeT2VK7lO7MEmO9PUHV+PVu+3YpvyQ9I1tYheOpyqflZh9O
	 h9Ig5wCfF82IOwoL/I6dmjjjg9NQRt7dg7z54Ge2FNW06pGeWmAuMd5GeQNUJj6/Vo
	 OmVHdmenrogL5zuVpthTA83Q=
Received: from stx.tnic (unknown [IPv6:2600:1700:38ca:c00::2b])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (P-256) server-signature ECDSA (P-256) server-digest SHA256)
	(No client certificate requested)
	by mail.alien8.de (SuperMail on ZX Spectrum 128k) with ESMTPSA id 4C4BD40E0219;
	Fri,  4 Dec 2026 22:04:50 +0000 (UTC)
Date: Fri, 4 Dec 2026 14:04:46 -0800
From: Borislav Petkov <bp@alien8.de>
To: Shiju Jose <shijujose2008@gmail.com>
Cc: rafael@kernel.org, akpm@linux-foundation.org, rppt@kernel.org,
	dferguson@amperecomputing.com, linux-edac@vger.kernel.org,
	linux-acpi@vger.kernel.org, linux-mm@kvack.org,
	linux-doc@vger.kernel.org, tony.luck@intel.com, lenb@kernel.org,
	Yazen.Ghannam@amd.com, mchehab@kernel.org,
	ashok.raj@oss.qualcomm.com, jic23@kernel.org, linuxarm@huawei.com,
	rientjes@google.com, jiaqiyan@google.com, Jon.Grimm@amd.com,
	dave.hansen@linux.intel.com, naoya.horiguchi@nec.com,
	james.morse@arm.com, jthoughton@google.com, somasundaram.a@hpe.com,
	erdemaktas@google.com, pgonda@google.com, duenwen@google.com,
	gthelen@google.com, wschwartz@amperecomputing.com,
	wbs@os.amperecomputing.com, nifan.cxl@gmail.com,
	tanxiaofei@huawei.com, prime.zeng@hisilicon.com,
	roberto.sassu@huawei.com, kangkang.shen@futurewei.com,
	wanghuiqiang@huawei.com
Subject: Re: [PATCH v23 2/2] ras: mem: Add ACPI RAS2 memory driver
Message-ID: <20261204220446.GBaxM4_pbBnrQGJM5N@fat_crate.local>
References: <20260726212812.89266-1-shijujose2008@gmail.com>
 <20260726212812.89266-3-shijujose2008@gmail.com>
 <20261203063345.GBaxENSUIBMDf1JfvL@fat_crate.local>
 <CAG4KcRLnr1ULtpoP+1SiEBZYfj71aMxjbGdM9+24f3ZNtufPjg@mail.gmail.com>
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
In-Reply-To: <CAG4KcRLnr1ULtpoP+1SiEBZYfj71aMxjbGdM9+24f3ZNtufPjg@mail.gmail.com>

On Thu, Dec 03, 2026 at 10:02:07AM +0000, Shiju Jose wrote:
> > Why is it so important to restart background scrub when demand scrub is over?
> The restart background scrub was added log time ago based on the
> feedback/requirement from the
> Jonathan/community.

That doesn't answer my question.

> > What is that unnecessarily complicated synchronization even needed for here?

> These synchronizations were added in the kthread scrub monitor function to
> fix the corner cases reported by the AI based code review in the previous
> versions, especially during/after simultaneous cleanup in the
> ras2_mem_drv_remove().

Sounds overengineered and not really necessary. Lemme take a stab at
simplifying it.

-- 
Regards/Gruss,
    Boris.

https://people.kernel.org/tglx/notes-about-netiquette
