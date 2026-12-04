Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796423657;
	b=sNmYCckT/GOPoutPdbGFudnlh7bzUkWVBbsIOxmooDRT8nhzq4x1pGVQMKwhCl4G4JGh
	 6JydQCDyJ7i2t1p3f0J1CDcq+xd0WnJn7KVu7jXGO+guCNkMT20PYHQUvG8B1Ov71+Bki
	 FtTpbpAne0ewh4khbQuCXEadypMF800SlGfWBAHPCPwDTXFnLEFzak8nqglvg+IfilbyN
	 TKAnns1i4ZOHdhW1SJXvuDLO+j1V6GcUfNc9Ff5whfiECc7UEU4U1kynntJY533/oLKqp
	 sicdIBUOsXFhpNHMgozEFFFaqhzjuiSeV38roxtFzuy0AqRIrzuUXMlt1lGGP/YHa3A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796423657;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=6fdh9tbBAaOhFnGX8t+eLYuJ61+2kg8wmscRXUGtsP8=;
	b=UzPn44HXjpxC6FUmj+jrWP3eLlTkue0f+M2Ums/A/KW+MnDgIb89mdjeXcr+7x4JxGu2
	 f95BQ2/NqAoZqn+kGHuSkWZuYJpbieH3C+Aojcjp0C8WWGXXqzUv/X+qGKRWAlrx48TIu
	 1ZkWQkGn1TZX5lE2Oy7oDDsc/WKeviFPX9odhmrkej9Xsyr8RgsHoMVyU9q3Gc3rIn70/
	 cDTuQW7HefI/nnKgPsqogEtikmCYfB7z9Y/h57sDsjonlQ3TCi14uTFEe9pDydIMa/CBC
	 K0w6ffLGStZQ86odgkM+2En3fwnFjCECw0VwrIVDx+dZkPkiLCcxMgpgf2Zyk0iuoxQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=z0dOHzW1;
	arc=none smtp.remote-ip=74.125.82.45
Received: from mail-dl1-f45.google.com (mail-dl1-f45.google.com [74.125.82.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2F1A3606A32C
	for <linux-acpi@vger.kernel.org>; Fri,  4 Dec 2026 22:34:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2F1A3606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=z0dOHzW1
Received: by mail-dl1-f45.google.com with SMTP id a92af1059eb24-1b589050416so1801958c88.0
        for <linux-acpi@vger.kernel.org>; Fri, 04 Dec 2026 14:34:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796423656; x=1797028456; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=6fdh9tbBAaOhFnGX8t+eLYuJ61+2kg8wmscRXUGtsP8=;
        b=z0dOHzW1O3tWTFdLTj28WYlocrZ9Nj0jMdGK9tIbcwsYoko4UlxXi5vKtYv021B+xk
         n4TLbsTcxgWO1vx1aXTGpOmn2N/rk+ZVpb4ZnZ2YPC1/jijEmwid5mGThTZSeF6d9o+e
         FO0TWb77jbJm/v4VkaB1ZYn03olErS/5CfUt7WkNlWrU2LZYQTVUP5GBPzHFKgmwiVwT
         BYTtv2cP94U0EaKRLKLvS4+ZfEGf5KKHU0u5/WfUcGSjaxktHoVrSRzu9f2RNFZd4yRK
         LWhyOunpLXqttayCvIqxhonakz6aqGKIUUjwQx4lGe5sOL3oSeEJNDiYrr16KcQbAFP5
         3q3Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796423656; x=1797028456;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=6fdh9tbBAaOhFnGX8t+eLYuJ61+2kg8wmscRXUGtsP8=;
        b=Kb7aYG/hFgyELFNHrKyFtM/nX27LdahDS6TlE5nhxwnIEwIhHJX+GN0E1CUx+6EW5f
         XeRR/5C/Ys9JJV+3H1y8aAAeFa5IxGxQYcZBebhIVGqLPnVQUQzB0vtHVff+LAP+2loD
         oVEC4wgze9N2vKSpt6ucnzKwjIhYxBJdrD43o3lYmMQ4NKGOBt+WDZXddFLnwbQtu7af
         Bhkw191KXbXMoqOhHJJMRTKBu5EsqdGBVCbSggBH9kSJKjnI82irVd5KW7kSJjmCIORF
         yLfhpj82e6n9Xjpy7gRyX5rln829MKP3QpjYQ4bj7vsy4bENR1yD9J9mvrui0pPusT7p
         KJUg==
X-Forwarded-Encrypted: i=1; AL+hErFtPCGQi6K3oZTv8sDq4kpErP0zct2TdJjc8fSZbTeDJ7LUtQogHkVbtNt317JaDGng0kPkebc5+LfS@vger.kernel.org
X-Gm-Message-State: APuU4Z84kMzq7Yj1oSvBawsjC5Hqyr3oXc51R3HO1w46NWVshgTtTpCM
	rWhmS3uYj/63xp2lLn557GHRBzd2oOoBEwdlVr2Rhr0EWqYHvfM2rH54
X-Gm-Gg: AZFdTZffki2qcgAJIQIc6cd/TkJJAI8jZXtfKAqWyg+Wu/TS4xQwd5JKYkisaasCrpQ
	+MpdwWvbtr4aAMb5cLTXAuZcFF9M43vb8ibRxQVl5XAmiUonxjYWJu5D+CgcprV2IJiL0X6k5bx
	+O7DnjY16teEOzXDjSPDTQzA2h3TGTDAC8sYx6nbjKhb7MS/zk8CIHIiZb5wKN+mCeRnOArzTj8
	u7JscP47aFQ1KNpSfXImDlBWx68BEH6jr+rRj2BN7xjUMaWDy8bAiTX0H65EU3tJ88BKrTrI9CJ
	niKANeRc0krb2WXcvsHp4cnfTNdhBt80Qg6XOzrrCGQ96vtFHz9b6zmAJGU1K545uCM0gBhL2s3
	vX6+euhcwBbeWcGMNeWQ83QfuvpFoyuQRlci0q0rFWsIkkL5Rg+0tDLLi9PXUtWcu64fvyyaum4
	2Yg3x1W2d3RmCq+55+dnwCUDreXf1gFgaGfgfJ9B/AXfqKJCSpASnze+4DSvUF6ZlNOPGBFi87h
	KyQ/OFICx6GHV8Qf7G0cms8WQrPtCW6cybsAbw+48rSLoF2CNWpXvqL0u4mqD0pcYH9ArwfWNRM
	sfv7j9mrIiHtM09q8MULsoCxlB3J+t9nYnFv7enBddD1qq3xRHYlQivkSIaoP3PP+Bx4CA==
X-Received: by 2002:a05:7023:e51:10b0:1b5:10cf:c402 with SMTP id a92af1059eb24-1b5d70cef24mr2797332c88.10.1796423656186;
        Fri, 04 Dec 2026 14:34:16 -0800 (PST)
Received: from google.com ([2a00:79e0:2ebe:8:17a1:4895:5021:5d36])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5d644171bsm10154556c88.7.2026.12.04.14.34.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 14:34:15 -0800 (PST)
Date: Fri, 4 Dec 2026 14:34:11 -0800
From: Dmitry Torokhov <dmitry.torokhov@gmail.com>
To: Julio Cesar Martinez Cibrian <cesarcibrian.ai@gmail.com>
Cc: Andy Shevchenko <andriy.shevchenko@linux.intel.com>, 
	Lee Jones <lee@kernel.org>, mfd@lists.linux.dev, 
	Heikki Krogerus <heikki.krogerus@linux.intel.com>, linux-i2c@vger.kernel.org, linux-acpi@vger.kernel.org, 
	linux-kernel@vger.kernel.org, Danilo Krummrich <dakr@kernel.org>, 
	Bartosz Golaszewski <brgl@kernel.org>, Johan Hovold <johan@kernel.org>
Subject: Re: [PATCH] mfd: core: Remove software node after unregistering
 platform device
Message-ID: <axM_hLzQYrKp9OtS@google.com>
References: <20261204181605.22364-1-cesarcibrian.ai@gmail.com>
 <axMYwoqm-MtmhL6_@ashevche-desk.local>
 <8d70cb6010e7451c7ddbbfc448abd424@gmail.com>
 <axMgrE_z6sGNbMg2@ashevche-desk.local>
 <axMh5IiENa75aWem@google.com>
 <CABvj1E2Qu-LY+kFKtDa1+fE04xgQn1cPJqNpyiAeNPN5P6GQgw@mail.gmail.com>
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
In-Reply-To: <CABvj1E2Qu-LY+kFKtDa1+fE04xgQn1cPJqNpyiAeNPN5P6GQgw@mail.gmail.com>

Hi Cesar,

On Fri, Dec 04, 2026 at 02:29:14PM -0800, Julio Cesar Martinez Cibrian wrote:
> Hi Andy, Dmitry,
> 
> Thanks for the guidance. I applied Dmitry's series and tested the
> plain removal reorder in mfd_remove_devices_fn() (without the v1
> shared_fwnode workaround) on top of it on my Intel LPSS /
> i2c-designware system: 10 intel-lpss + 3 i2c_designware unbind/bind
> cycles, plus the platform-device-swnode, property-entry and
> software-node-links KUnit tests. Everything passes cleanly, with no
> sysfs duplicate-filename warnings and no -EBUSY on rebind.
> 
> Dmitry, feel free to add to your series:
> 
> Tested-by: Cesar Cibrian <cesarcibrian.ai@gmail.com>
> 
> Moving device_remove_software_node() after platform_device_unregister()
> strictly depends on Dmitry's patch 1/3: without it, a shared ACPI
> primary node is left with a dangling fn->secondary, leading to a
> use-after-free on rebind. So the two must not be applied out of order.
> 
> How would you prefer to handle it? Dmitry, would you like to carry it
> as 4/4 in your v2? Otherwise I can send it separately with the hard
> dependency stated in the commit message. Lee, do you have a preference
> from the MFD side?

I think it really depends if driver core folks are OK with the series
and how Lee wants to handle this as it would become a cross-subsystem
series then.

Thanks.

-- 
Dmitry
