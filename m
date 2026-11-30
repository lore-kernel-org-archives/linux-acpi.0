Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796066038;
	b=qPLqpdscwoV940mIq+9Jzs9xP2oCgZd7pDmzm4jjxZOv6vujsYStSATt8i8vOBxkRHRq
	 giNIbzwQgC6qbOxv4r/DbthVAReK05RqrPeDoTAjlEkC2W3LMSLIsdVbk3I7Akb5ekbuR
	 N+HL4rF3/tAlIM+gHeH91UmXsW0MOpEIOaCHN/Nd2RXqMkri/QCJXSu0EAFh2mG5smC9f
	 QVA/i1qiARbJDdmza8PxeDdfn5JPKaAMDxO5i3uKX6pIadHIh5FB5oMuPWakpnS7RLBhq
	 Vd8CbgbZUr8FkfiJXSuEnLvWBwzvVkYt4xFfkX0gSXXsqWqhJet5AlivXuRMuRu5CWw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796066038;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=wGbeg3JtNRGTvCElInaj1XqLtksqpAly6tSlLltJqcc=;
	b=wdCpD40Pwzrn+xAnrUXutRUv3I2xWqthzwdivzpTlbmAncVQH/bqfvYDBUM6Qh75sWrd
	 DpiSvFqrlfnUuExEumLsawJr+oTxNfnCb3e/1ttjiqwfNBotK8sgyCSjmUHx43g+cMFxO
	 50EyuGEZt/3OVjVrqqxvIlBkNbrF7V5B6uwsJF4OlWPwxiqeOTd6sz+Z2N/It16j3N5C+
	 K6oGZVbzIXjrlAkDdXSA8Mub5NYMTCiG78HtEgIwZQcBr54LJowiJEbIFD06s5BWCAh1+
	 m/yHJyC3kMn2lwuyEbvjkaEApsEq9577KXICj367yE9t3Uu9Hp72d+I7ouH0W56khgw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chromium.org;
	spf=pass smtp.mailfrom=chromium.org;
	dkim=pass header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=UdVtOkfv;
	arc=none smtp.remote-ip=74.125.82.175
Received: from mail-dy1-f175.google.com (mail-dy1-f175.google.com [74.125.82.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 20D30606A320
	for <linux-acpi@vger.kernel.org>; Mon, 30 Nov 2026 19:13:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 20D30606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=chromium.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chromium.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=UdVtOkfv
Received: by mail-dy1-f175.google.com with SMTP id 5a478bee46e88-38692f62b22so16180309eec.0
        for <linux-acpi@vger.kernel.org>; Mon, 30 Nov 2026 11:13:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1796066037; x=1796670837; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=wGbeg3JtNRGTvCElInaj1XqLtksqpAly6tSlLltJqcc=;
        b=UdVtOkfv2oMlR46FsIt3FWDBwiPVHEH0UxRzE7gDKLfPUCuo7PTX6uGA0/Gws9TNJw
         mPL1mCPtGQ87T52qGlDXbObKcGbRfl7q1u+UCZ1bEGzyZQxQWkrIrZuPnH/aVA2qkVZ7
         UMvz3joHiH9b54LPaeXQKs+pexi9iQBrsizmQ=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796066037; x=1796670837;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=wGbeg3JtNRGTvCElInaj1XqLtksqpAly6tSlLltJqcc=;
        b=a72UYcI6wxufcQIVE4dHoyLTrUlg0U66n5wtFIUNQzExYdJDehA8jdz79fZWslUfRV
         8onvZ3FmnXFMtREpXAD1x2XtqbL5prJ3k6ev+U63Cbk0dRWARfk1lUE7n3g164T6re1W
         6kCwhEtpvP4jYHtNt/O+qa21ggnhsjE0o6P4mg/Ok73QA7SGxjb0Lz60cjPHfNr3UXcw
         Djf9SRI+DB0OpThkSRW1bKiqHvBptDGnuISTPyxErREEzcfrGc2cy5fMIF4/y4wEbDKk
         m9BxfjL2JPz/hZ8XBc0u5xsSFIZH1cg3hrFD+Uajr7gV2Yv3i+/sB9TO89yWDRnj2SVv
         E6pQ==
X-Gm-Message-State: APuU4Z98d5J+VJIh2hNhTPTE0JuDE3GrNGuT6XPbslUP0GAcH8OICqWL
	D153Ibf5GXQCi8hfPbq5ka6Qd/18G296fbG96Kde22+ZaUejLwe+idi3dA2VwvB+Mt0KvsOEV6L
	kt7I=
X-Gm-Gg: AZFdTZfgBiYere2z6sMZFUuLjTi9iLhx7xCxGcZLUBSOFxbKK5hMh6vA4TKrccpa2em
	K4Nw8Dtc5+d1QHa42c5cu2+Yg4/6cSQm8l5MSd6+D4ro2ic7GIcUSLLBXwKKUN1RCazYI5lIey5
	Tfe5QWfXY78SuwBS7MmB5bS1Z18pTsqREUk7sxg9gDFWEAakN3StDfvbB+UNf73rtexCyblei5s
	2mPPZA0QqOQm+QxhsIbLoWqxU+BzeYOgfJbWPU/6uClB1sqgisSO6GedpRfwao9iB+wHiF163HO
	qmqzBZXV0k6fN1LUryRcg9J0YMCSOv4DQf36huLIDw1Wjq2RfWw1ePs0h0nmQCXE5WQDzgUdGDS
	xxxQKu1k/LzMUbSEO89GIb7wSu4PHmbsAwgvIFOCPV7CHmG7FJALvI5VKnGuMh1hBwvbr0bQ/a7
	WLtP8M0voxA9UAE9W2fwEiXcjbQ/ESsExfSTtCNFleDnfxNWKcdf0Uif8mGYpf/M5r8JeaJlzE1
	LMGtylSXl1mr6aEEzkkOM5zbZpZTIw2aLDS3qU9e4Lya240/usvFSG42k4LhF+Fcmjc3iQ7i9Uk
	BucC6MEBVLi5vDadbRzgMvF+HXyKrbwNFvaMbv38s9QIqftYwvRoykiZDpftcKeOdDZK
X-Received: by 2002:a05:7300:c00f:10b0:384:bc32:fe6b with SMTP id 5a478bee46e88-3856e63b194mr39491949eec.13.1796066037265;
        Mon, 30 Nov 2026 11:13:57 -0800 (PST)
Received: from localhost ([2a00:79e0:2e7c:8:d64c:d468:46b8:64da])
        by smtp.gmail.com with UTF8SMTPSA id 5a478bee46e88-385666e96bdsm94912017eec.7.2026.11.30.11.13.56
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 30 Nov 2026 11:13:56 -0800 (PST)
Date: Mon, 30 Nov 2026 11:13:55 -0800
From: Brian Norris <briannorris@chromium.org>
To: "Rafael J. Wysocki" <rafael@kernel.org>
Cc: Linux ACPI <linux-acpi@vger.kernel.org>,
	Linux PM <linux-pm@vger.kernel.org>
Subject: Re: [PATCH v1] ACPI: TAD: Remove redundant pm_runtime_suspend() from
 probe
Message-ID: <aw3K80jHdH8sG9Bh@google.com>
References: <8773776.T7Z3S40VBb@rafael.j.wysocki>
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
In-Reply-To: <8773776.T7Z3S40VBb@rafael.j.wysocki>

On Mon, Nov 30, 2026 at 04:09:33PM +0100, Rafael J. Wysocki wrote:
> From: "Rafael J. Wysocki" <rafael.j.wysocki@intel.com>
> 
> The pm_runtime_suspend() call in acpi_tad_probe() is redundant
> because __driver_probe_device() calls pm_request_idle() after
> running the probe callback, so drop it.
> 
> Signed-off-by: Rafael J. Wysocki <rafael.j.wysocki@intel.com>

Reviewed-by: Brian Norris <briannorris@chromium.org>
