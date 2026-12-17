Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797535423;
	b=qFX+io6cgRndgZ+TiA6HOVbZEYui8eQN9U/fSXhKPclP8znQ850yQ+cFsWOor9BczkSi
	 M4J1UeZr5Q3TeccGCfO6zNXc0fV5xQ8xzZsgpteoIBIJ19DOgQm6//CZ4XMmfv3Dt1NUl
	 CSO2VhFhweNi7Tm7pe9IDTkgPnxoePrur6MxzbdYnjAuzBeyMZYu2+lr9fkjY+gItJztJ
	 87d2NcAaM+JOjb4gdvUWSieCZfwlrxVoCjJpfeBwY8N0qGyY36rGHjpFC0/ZxYRRDWgob
	 Ul1RW3p0BT0v5GQ12SXLBmi7m+bFQwdIpaz/uUK7XBJfgecLnJHRxw8DH6zsVkc//6Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797535423;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=BGhKy/AJ3W8FwKQMrtscgTld2r7l6aB8ivXjoERpmSs=;
	b=aKhTpVAaox+/JcGBEpyU/hLMiXhajwvgJEenvTA4k2d3qf3bzNSXw/2RvLmrhrK+nrel
	 TlLxpSDVJP1s+ZWNxlRfB13WnwTX8/xPNZj0JVEi83HNs6SEe5W0iNkE9YVwxLo9Pbbyq
	 vyw79SECHPczq8TOt3Z+38r5HAfiWlAhx/+gfO6+Cw5zPLnuh2X57Utq7OcIPjTWBiK/R
	 GzZkQu2/BUWd6I6YaKiEBfGwxu8loMlZDvogWKq1h50/wgrflmwML0mS8Pybm/q+PjVCn
	 esJC40zcQIdBcDmmU1gQDJbkhtWxkRYDLxvvjI1aK0eBkqTsc0DwO/mkTiivE1ZofoQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chromium.org;
	spf=pass smtp.mailfrom=chromium.org;
	dkim=pass header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=NKkEjji5;
	arc=none smtp.remote-ip=74.125.82.171
Received: from mail-dy1-f171.google.com (mail-dy1-f171.google.com [74.125.82.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A94F5606A31D
	for <linux-acpi@vger.kernel.org>; Thu, 17 Dec 2026 19:23:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A94F5606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=chromium.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chromium.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=NKkEjji5
Received: by mail-dy1-f171.google.com with SMTP id 5a478bee46e88-38a18d15c4cso1756935eec.1
        for <linux-acpi@vger.kernel.org>; Thu, 17 Dec 2026 11:23:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1797535417; x=1798140217; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=BGhKy/AJ3W8FwKQMrtscgTld2r7l6aB8ivXjoERpmSs=;
        b=NKkEjji5XjWqmxjgeEHOgtUOeRVDOgdt+oRz9kX0NO65FVrIigtRbukYDvWsprM+kP
         z+n+YJpxqPFPvYUB4MuxUmtRQJZ3gzGmGoRAcmqYSMB9Hu7Mnhrn+b+9WZdMT8vrlFaM
         6MrtEHl7901ggNWTSark4XYqef2yqQVz1felE=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797535417; x=1798140217;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=BGhKy/AJ3W8FwKQMrtscgTld2r7l6aB8ivXjoERpmSs=;
        b=zaUPW/X7nqnjj7H4K9f3dIYHwPPMTIWBTubLoPiDLBa21CfI3kDCkKX6Z+OKLsJtsN
         W/4JXNZbVu3tpm5B446DpJ3wXLCi509A/kLIW6tHWSKH+ARibRfeyywhPYPAikugOf7u
         T5NQI7132rnhf2UoyR4Lcadv4e8JQuLQLpVJgaHeh5Vi6jNuCp9FxyBcsxvMBP/wlRl/
         qQ1eYaLmG0YtRQsMcbiiS/W2lPYloJQ3ORgMDcIL7Q3dBd77tFrxJENnk0xoXOOJJGT2
         XYmrlNDzQFkvVrPdMoOHDpJV52FbHJcj0Z0QdbaAs9gYyEb5GtqzYKUdF90YFHm1D2/B
         ze7Q==
X-Forwarded-Encrypted: i=1; AL+hErG3RP0xZ0+cEYZwRu1YA2t67YukJR14LJvOpgFYB5lOp3+7uxEo8gymu6oxw5tZNGCrXoLHAeDikrq5@vger.kernel.org
X-Gm-Message-State: AB4q+uHesod9Gz6fJpbSAFKw97DZfGWs3TbgDvAroIvv5MUyGu4SFsIn
	xhzBCPMchSwH1FmF7sWRPuEee2rtWFsZ4r5wVdO0dcunqgv0RT+h7g3tNIEzYpVjkw==
X-Gm-Gg: AZFdTZcZCiLcEF/mHKhpHwYzsLJ9j/YwLYS0ZT1H8gm56PDqSplMZxFgSiM+gug1rCN
	UCwCQ1KOEIRQY4y3Bg2O61kQa7GFSMTG5mdHpLLZBUFXOURcHfB+5ojL1rc8p+wgI2Y9KFA8jyy
	JYFLPPZCM5K6t8BpKT7NOZ6gyAjWJ626yCiRmMEXPeZ17rYCLctmbNdX/TCg0Be95jMJcuegWVd
	IUA7CKz3Cvs5traQPWs9mkbeV8ScAKAQkq2umrJorAkwucRGTfarDeettqWs1QosapvPOp+iYZp
	nMP3NzkDSOW2tThWQb7F1INZrbAI2InDaF0cYUnDzTzKHH15vVMZBdslj5+YNrS8VpyGrntPFaI
	O7CGhvwXIizryWftmwj+jmzOsx0HqLml79hVALKeJGWpTb3+ytd2DOKIkdgOsTpRG6q2dEhvNvG
	3k35Qkv3IrSWK1YOfqIRXDYAmDbYvAcqVAptU9rvZub/CGb4huKepvlHqY8YMcQ3/JHNFVJukXa
	9YWtXUH8sE2lCQIS1nxystm0CdEHRcrKjVx/kMbVTbe3exeru9ts9g/1E4j3em/w9UuhmBZNEpl
	PvHmqCO00qnqJ/SpynVfaDD9kEVFOzZhD+9ao+DRThCqFoo9cVSSW64XSlHmvXooRlkZXTiWVI0
	+T3QGwO012ufa8A==
X-Received: by 2002:a05:7300:a194:b0:386:b7d0:adb3 with SMTP id 5a478bee46e88-38a72668911mr3190995eec.30.1797535416767;
        Thu, 17 Dec 2026 11:23:36 -0800 (PST)
Received: from localhost ([2a00:79e0:2e7c:8:7cf1:48c7:e438:8765])
        by smtp.gmail.com with UTF8SMTPSA id 5a478bee46e88-38a419c9fa2sm24222410eec.9.2026.12.17.11.23.35
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 17 Dec 2026 11:23:36 -0800 (PST)
Date: Thu, 17 Dec 2026 11:23:34 -0800
From: Brian Norris <briannorris@chromium.org>
To: Heikki Krogerus <heikki.krogerus@linux.intel.com>
Cc: "Rafael J. Wysocki (Intel)" <rafael@kernel.org>,
	Augusto Caringi <acaringi@redhat.com>, linux-acpi@vger.kernel.org,
	christian.poetzsch@kernkonzept.com, mika.westerberg@linux.intel.com,
	sashal@kernel.org, linux-pm@vger.kernel.org,
	linux-i2c@vger.kernel.org, stable@vger.kernel.org,
	regressions@lists.linux.dev,
	Andy Shevchenko <andriy.shevchenko@linux.intel.com>,
	Andi Shyti <andi.shyti@kernel.org>
Subject: Re: [REGRESSION] 6.12.119+: USB-A ports on ThinkPad T480 lose power,
 EC.PUBS power resource left off
Message-ID: <ayQ2tl7VYXNDyyKu@google.com>
References: <CAJZ5v0htQdbmWBXgVsNeH3urtDsirtYVXxcn8CWxysz_0B+96Q@mail.gmail.com>
 <20261214035628.2306816-1-acaringi@redhat.com>
 <CAJZ5v0g5sZ9kL=k-QU2rJw6o=QM_WXE82mkopN=A0dYmOc88Gg@mail.gmail.com>
 <CAJZ5v0iTve0_1H4geQ=OkYdqKrAHX2Z1pDmYq-Rk0e79B9mf7Q@mail.gmail.com>
 <CAJZ5v0iF6e+3--mLy7xhfYQW0280cr+G-1EVB3BHYBBdMQeUwg@mail.gmail.com>
 <CAJZ5v0iHf2dpEuqLMVehiXv2p6woZJ3bLsztX8RxpyZjZrL6Tg@mail.gmail.com>
 <ayQyh-CFDAVJEjTz@black.igk.intel.com>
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
In-Reply-To: <ayQyh-CFDAVJEjTz@black.igk.intel.com>

On Thu, Dec 17, 2026 at 08:05:43PM +0100, Heikki Krogerus wrote:
> On Thu, Dec 17, 2026 at 04:21:55PM +0100, Rafael J. Wysocki (Intel) wrote:
> > I think that i2c_dw_probe() should just leave the device's runtime PM
> > counter at 1 until the above is addressed properly.
> 
> I only started looking at this issue, so no answers yet, but git-blame
> gives me a problematic commit beec6b0a30da ("i2c: designware: Use
> PM_RUNTIME_ACQUIRE()/PM_RUNTIME_ACQUIRE_ERR()").
> 
> I don't yet know if it has any effect to this issue, maybe not, but it
> changes the behaviour, and IMO should be just reverted.

Oh, definitely. It has no justification other than "straightfoward", and
it's obviously wrong about "no functional impact". It's also likely to
induce the very things Rafael is trying to reason about.

OTOH, Rafael also has a point, that it looks like this driver really
does not want to suspend here -- so it should hold a persistent (not
temporary / probe()-scoped) reference. Its state both pre-beec6b0a30da
and post-beec6b0a30da look very fragile.

Brian
