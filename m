Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.49
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796423369;
	b=HAuQKRgWfCEhXPIK1goQyyJzSvsxg7n8mU+3NnKOHryKK5kkxsbdlfF5UpMpMeVCK3PT
	 216Y0dPHJKen5KYbGltpDD58sa59g+I1J8SAJkY+/45YK5vYJbyvzzQ4nzBLL3Hpy5sY8
	 mWAfdDCwrc72YFRuypjVcVRZ0DoHAsKZDIpo61KQKg+lRHsuTykKSwfKJfUNKwLjjBY2z
	 Oqq2pNcq0u1+4TLWTvjG07d+r0mYr2exhKaoux2JSLilkLjptjslOso97ihc4YXVm7jc4
	 1PP9O3Hq6ELf9mQA7VzXhxXk/5WfqBCitVNvc6h0sCuVfX0W7r6eDK7EsT+bkKj2fHg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796423369;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=ttOWhxL22hVP5eRNljPmuvp4Ru+aFlhUAdStXyJ//i0=;
	b=41uIJ6peu6/59tyqtdUHVFeJZzZ2tHQJLMUc8/9cghXbJRTgFG2moCPkiPJpSSQY942w
	 U9Tz0TyCuUGZJymGHoQKDSDvBeFPrvn0FMkxMDLy52qI1oChbnRgl5g0O6Nf1eN/xevp3
	 AYesrv6jZ6NyF/wc74H/7+TBuAWvbcATp2OPdd+ri/t2Mwp5TlbDjwnJ1dJ0uoHktQxb7
	 KaR2tHBixdA9wybCIAnqNQH8obX7s6p4VQDI2+XVQNe3aVPfEhmBtl1tF1RUIYU4nqVFH
	 KfeyYpLyUd+oBw0PoUAL8c/oLEdscyaT6okkjpRKRR4weeSRPlWJxWHLBTBY/0c53XA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Gki2kuC1;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.49
Received: from mail-ej1-f49.google.com (mail-ej1-f49.google.com [209.85.218.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 47266606A32F
	for <linux-acpi@vger.kernel.org>; Fri,  4 Dec 2026 22:29:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 47266606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Gki2kuC1
Received: by mail-ej1-f49.google.com with SMTP id a640c23a62f3a-c5273da69b9so111558466b.0
        for <linux-acpi@vger.kernel.org>; Fri, 04 Dec 2026 14:29:29 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796423368; cv=none;
        d=google.com; s=arc-20260327;
        b=orJ74QLX9cJyWoSLuaZVzym7BsrNMjUgxyBkoNy3r/5omlBlHDtM1nZemsU/C/0rfU
         KOAYJE3bsdaEPyF2rhz0bxZJ603q2YaiAdvtPBVfHCZpTS21MdhaG1U/WgEbefDpxKgc
         r61DsJ1RmOUVJ0HYWVFyFf6oBJW6UaXIVRrjyLnZdq8neQnhadmyXTwByEIlcIMaf4bz
         WM1AuJo6s0zHaJxYrXkEgiQ5s7wGqP9IF3Ad+sI+vMm5evMPI3E5X2jTxc+LqJnq7sys
         EUp/AtqvS1nDv+KXskRsLZIYxDicL1lgIWqHeVjLsNpwv8e7UUbANz0m8l82Ce1UrQ4j
         PbuA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=ttOWhxL22hVP5eRNljPmuvp4Ru+aFlhUAdStXyJ//i0=;
        fh=E0D2ttwsYr6pNiWiJKKwRv1WWx4zeXe3y5IZqMugMKg=;
        b=oI7ktQnLIxh4WdRwYvbSsDP0QFU79mpOTN4Thq9pfLnKCCjY+unhBJJIjNZzaBhlrC
         pjxPMBKS/0dGj04ioiFONXNbPL3uPSzAA2/9gyozcYFNGDgLZ42693qt4L2BPDMYldbj
         BMKIR2jLZFb/LcOgSSxVSAnboZpNtmLKV1dh6wEPKNhHypzZTpWhpti0tKhGQJnQlwtb
         9PjsSaJ7zIR3ZGY3uUfPKxgYuiQ2fES04aq2dt+dwHiUMuYXZUCyVFRhiwR814jmDp1E
         KlOdoeYbQZCfwfcIXDlkWbIPTrPgjWWEAQO5bUBPbRQtcUQB04P9wd9xGwdUoV+d5E4p
         e4+g==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796423368; x=1797028168; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ttOWhxL22hVP5eRNljPmuvp4Ru+aFlhUAdStXyJ//i0=;
        b=Gki2kuC1zBHvbYNO0fNT3rXMJU6C5FFRQE9rq4KxaXt78WVysvFmn1GXBm1GjoJP+w
         DvS93iefCDewzffPZy8igkN8WUKf3/3qJ0GWEv9+wVbekVQaoUYLIeWd/UTdt2hTSIA7
         hUaq8maR/NPduri9mw+dCsvPXzZSocGZxbdBmSONV8BqOLKnt27gupDT5cCzlfcs733F
         abGwsxasOkKlRos6KOjHSIGy/RotZf9SIO4L0aBlEYE7/ngu+31/3JCYesE/qtvEB2aV
         +uKfAC8piMa+9rtUJGf8zmlX1CCkgx5SA+kZkmVJCXbHZR5oTP6t1AAtGJ/Z5NmLjXU9
         Rg2w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796423368; x=1797028168;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=ttOWhxL22hVP5eRNljPmuvp4Ru+aFlhUAdStXyJ//i0=;
        b=ZefkFU6jaMV3uVlx/6UwXUXbHZZjkry26hUmcpPPSUHyVkZJZXti8opZ+kPSByflPE
         GBu7awIpKroXq/Kx0d77uBvhc+poZtoOJvcOc4lKDFw75woBqpCCkn3TmpidrMl5hzZS
         1iAhxpay8lOMDguo54KeQx7Ib9MAdqD4JfSjVzylBKSIoUyGXTKrQuRq2wpCkECPiMQ2
         yfPn4X8vbwtQExlSserR/o3tCVuEVwDiOZYyV9bFxXj2DTfE+1Oh7Yc4M7A0E0Xov36T
         i1l7OTY6g1yPIIlCLE3oA1Uf110iWfYCU0snu4UGw8XSuBsNp3CrL9umVy4Q8NNPwEzJ
         bxTg==
X-Forwarded-Encrypted: i=1; AL+hErFK7tfu5shSNKqdaWDOuFXycHxoiYRatU4IgdvYmP+ol0TDy2b0oSY4lONsGVCM79jbeboNg9L20FrR@vger.kernel.org
X-Gm-Message-State: APuU4Z+dBDxxfTamD29/J2meTldALxIiuB4OXWNdSE0otLL+xQ8oQVon
	F2PkWgEFAc/mDZYQrRjS3ciqBrxVso59sqzrDI3LjcCQUVtoCCR4+PRcdUHeqNYvYqx1Qe83XKM
	2wLzBfYQgtu9SkTN06zkIOrINhfQVssk=
X-Gm-Gg: AZFdTZfYFbQ01mZWEwHl48Wii1ddlFdvR9F+ohiKHbISogDJHvsjY9NZ+uDcHTF3n2l
	2y4v6SbCG2FCJ4xOASPuHJFo/I3b9/p5ApclPx8mYuXMvp4lQEUHsSjdclkXUBb1Prb5CVdfS0Z
	LonV6CFJWN3BZ1W+pMPZO37P1mwfcmBjM/ZM23j0cAyp1NE+TcqbvdcQBq/KDWGA6L1xbbZ3C20
	lWH7A5y5KXmmv0NEho+3BOWGle0zbU5ImutNkSZHhM4sO4INA4V4LfJdtbMaLB1qWPoewwRRQw9
	6TX/QKJt0Co57R/7kntmOtRx2aguKZwdHSnLDltHc/3QoDTIwH2MJAirWSZf3veVdT15C1EQwvr
	R3Q1nBXK0vqlrJeqF3rrPCSlXgK+xApWtQH2Uhun2azCCRr5SXo0=
X-Received: by 2002:a17:906:ba97:b0:c3f:98d4:dfe2 with SMTP id
 a640c23a62f3a-c5262207725mr239937666b.18.1796423367575; Fri, 04 Dec 2026
 14:29:27 -0800 (PST)
X-Mailing-List: linux-acpi@vger.kernel.org
List-Id: <linux-acpi.vger.kernel.org>
List-Post: <mailto:linux-acpi@vger.kernel.org>
List-Help: <mailto:linux-acpi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-acpi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-acpi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-acpi+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261204181605.22364-1-cesarcibrian.ai@gmail.com>
 <axMYwoqm-MtmhL6_@ashevche-desk.local> <8d70cb6010e7451c7ddbbfc448abd424@gmail.com>
 <axMgrE_z6sGNbMg2@ashevche-desk.local> <axMh5IiENa75aWem@google.com>
In-Reply-To: <axMh5IiENa75aWem@google.com>
From: Julio Cesar Martinez Cibrian <cesarcibrian.ai@gmail.com>
Date: Fri, 4 Dec 2026 14:29:14 -0800
X-Gm-Features: Aa3M54o-9BvIwezHjnz6ODQhH6x2OcEXf0RuhVsZth60K3j8EWtQz-MNQg0iW50
Message-ID: <CABvj1E2Qu-LY+kFKtDa1+fE04xgQn1cPJqNpyiAeNPN5P6GQgw@mail.gmail.com>
Subject: Re: [PATCH] mfd: core: Remove software node after unregistering
 platform device
To: Dmitry Torokhov <dmitry.torokhov@gmail.com>
Cc: Andy Shevchenko <andriy.shevchenko@linux.intel.com>, Lee Jones <lee@kernel.org>, 
	mfd@lists.linux.dev, Heikki Krogerus <heikki.krogerus@linux.intel.com>, 
	linux-i2c@vger.kernel.org, linux-acpi@vger.kernel.org, 
	linux-kernel@vger.kernel.org, Danilo Krummrich <dakr@kernel.org>, 
	Bartosz Golaszewski <brgl@kernel.org>, Johan Hovold <johan@kernel.org>
Content-Type: text/plain; charset="UTF-8"

Hi Andy, Dmitry,

Thanks for the guidance. I applied Dmitry's series and tested the
plain removal reorder in mfd_remove_devices_fn() (without the v1
shared_fwnode workaround) on top of it on my Intel LPSS /
i2c-designware system: 10 intel-lpss + 3 i2c_designware unbind/bind
cycles, plus the platform-device-swnode, property-entry and
software-node-links KUnit tests. Everything passes cleanly, with no
sysfs duplicate-filename warnings and no -EBUSY on rebind.

Dmitry, feel free to add to your series:

Tested-by: Cesar Cibrian <cesarcibrian.ai@gmail.com>

Moving device_remove_software_node() after platform_device_unregister()
strictly depends on Dmitry's patch 1/3: without it, a shared ACPI
primary node is left with a dangling fn->secondary, leading to a
use-after-free on rebind. So the two must not be applied out of order.

How would you prefer to handle it? Dmitry, would you like to carry it
as 4/4 in your v2? Otherwise I can send it separately with the hard
dependency stated in the commit message. Lee, do you have a preference
from the MFD side?

Best regards,
Cesar
