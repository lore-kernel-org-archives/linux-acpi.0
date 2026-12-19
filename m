Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797658010;
	b=YAutmyHi3m2l6r7yY9/a+xMxJKSK94G+JAzrpZOuOcMHRhSz8HsOk12JUeU8HgIKnM2W
	 H0uLkptfJ5LwD6jmtmVJfSqSUoABrdfw9zv4zWg70yXrPz8cVsLI9NEIFSpmnlt8aVEg6
	 735NEDi6GZzHHTrebtB8ljctF+rQTov3qDbiHyIiqIkeeqIDLaHOJfpH3bC3GSWRsJmDQ
	 5KfUe5ToEbLt1NtgGXRRpClynqrjkPr8r3nZWIvxVWZOMtamoxYmnMdwaWttZ3BTV5HsB
	 3HEkZmux+M5neUKEz+zr/gtGU2WX1UVg2HSAN92vesCfYHaTs6zqFDgP304joroVwnA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797658010;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=f+cwm2KeNtdOMjoa4D/BOiuSGirusEgFS42EovNJNQ4=;
	b=1p2OVWfFuBuvaWB0rZaRD54kub1vt7fSGia+F17EEmgOVe4sRXGTL9345jfmcqRUPzYW
	 OVNpTk6YI543rWxdWiSGUfUW/LfEdoVZR4yU2nvirGOusv+MdgdQeEaBMrpMr9wRpFeDt
	 eX73RIfmtnN4SwUCy6oOQrR27Pl15nzs6lEBf7dcxz9wb4dUN8pXaG1Vjk65l++OsG4mb
	 M+xRECHUoZB7ljWgB0c0YPHpV6jNPNpDbpX2WkBudcwYXaftSPNrow/ArixveeaO73hJc
	 bHjIkHmJLMRvMWE/bDDesc6RQUo5OeIQulXHpZupjOC8p83c6JY/8O+D1Q8WrB/5nCA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="ko/8pM0W";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EE5F0606A32D;
	Sat, 19 Dec 2026 05:26:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ko/8pM0W
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 83F421F000D9;
	Sat, 19 Dec 2026 05:26:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797658009;
	bh=f+cwm2KeNtdOMjoa4D/BOiuSGirusEgFS42EovNJNQ4=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=ko/8pM0WWYwtjuruYm7WvoFEOc1HnNm75GkbBXIRU6Mt84RBib/eyLQzSy3KKUSBl
	 NzjpJ2ENoMsM+NuO1aQhul66A87ha8SIxuWoiv5YfyXmp3jzIwvadMHM7K7un7x1Sk
	 AqIimalrDBklelz+t4wP9Mm+d7y997d6QffE69sWYU2X2WBu1BThpzbOqMpAnmASLm
	 mZbwCDek6tN+gqk6uJwiw/nMTQzsER05mZaqd2He0Y91YCuyd8HQ4h1aHYHrqVwGGR
	 mUKtTh0RtTqs5Z99YegzfSKGyn38X+MhFXdylM6jSWNTBGa2ac/UJSGjKOQ+na7UgS
	 LJFtPg4FbD9QQ==
Date: Fri, 18 Dec 2026 21:26:49 -0800
From: Kees Cook <kees@kernel.org>
To: Laxman Acharya Padhya <acharyalaxman8848@gmail.com>
Cc: tony.luck@intel.com, gpiccoli@igalia.com, rafael@kernel.org,
	bp@alien8.de, guohanjun@huawei.com, lenb@kernel.org,
	linux-acpi@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] ACPI: APEI: reject ERST records beyond the address range
Message-ID: <1797489673.498421efe49fed87@kernel.org>
References: <20260728171856.60833-1-acharyalaxman8848@gmail.com>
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
In-Reply-To: <20260728171856.60833-1-acharyalaxman8848@gmail.com>

On Tue, Jul 28, 2026 at 11:03:56PM +0545, Laxman Acharya Padhya wrote:
> Reject records whose reported length extends beyond the ERST range before
> returning the length to callers.

Sorry for the slow reply!

This checks "offset" only after record_length has been read from there, so
a bad offset from the firmware still reads out of bounds. Can you check
first that the whole header fits, and only then read the length?

	if (offset > erst_erange.size ||
	    erst_erange.size - offset < sizeof(*rcd_tmp))
		return -EIO;

	rcd_tmp = erst_erange.vaddr + offset;
	len = rcd_tmp->record_length;
	if (len > erst_erange.size - offset)
		return -EIO;

-Kees

-- 
Kees Cook
