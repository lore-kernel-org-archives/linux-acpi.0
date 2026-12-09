Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796791269;
	b=HhASx5xQeNL5QqphgZsdt2n5h38Pw2uRff6akrBBcF8c3PAEyI5mUnRrGwwmDyZHGcwh
	 9m3xo3IxeRjeGtK1UT33t51aUVXNBYr1IbTmwMxQqmY1iHqKKY8TSLZctN4l/2XYcYzdj
	 5gVGsbVARieIUbkQhxOTmi4Z+pcAHxLkpYvQAz6RfOfXF9rROG/kJofcd6UitWq3qhkQ8
	 +Xgt2NHgrf3Byh0Aa6Vtot/zsmyceFdbEZ1CKGPezAAb7DU4jgxhAyo9fyrf4po9q59hz
	 ktRY+wPih6VCWRe9fxQyxvGLBqowZOuvLhNY/OOLVwm9J8ah9sKEgIzFCmeokcwCGtg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796791269;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Sender:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=C8ZL+5NAY4A0KOfopRFd5agye/9W5GY/Hz4rbGUdTyU=;
	b=eVG9a4Q6oeVXtniZbEAiNly/DzUi0C9KwOeqiHFTTy4aZ7DLVwADLH3KM5WTy1Q6OJmM
	 TJHfEWOJBQHChaK2szirW6f3NfeHP0OOPLaeqS9XqSyCby+kbKeVj+zlbJFW4m7GkbDui
	 7T5qoFXlFmyx93tkepLZzRbojEga7W1dFYFgjbO0DgPMV4rRY0O+5nSmslC8njkZFiBHs
	 aiaml2e6GYJRR8JVf3CSLqbZSTWdXg5j+BgQ7ao8uEFoPHkS4EytWzeVsCcWWRIGqHcau
	 d+En/iTR89lVvqcESmF8rmugVUIKqR2l/+MnTuRkghkRQVaF8tBrn1Z2jdfPcDhajOw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=debian.org;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kagIZNia;
	arc=none smtp.remote-ip=209.85.208.173
Received: from mail-lj1-f173.google.com (mail-lj1-f173.google.com [209.85.208.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9E30E606A334
	for <linux-acpi@vger.kernel.org>; Wed,  9 Dec 2026 04:41:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9E30E606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=debian.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kagIZNia
Received: by mail-lj1-f173.google.com with SMTP id 38308e7fff4ca-3b03082c3d9so4085761fa.0
        for <linux-acpi@vger.kernel.org>; Tue, 08 Dec 2026 20:41:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796791267; x=1797396067; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:sender:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=C8ZL+5NAY4A0KOfopRFd5agye/9W5GY/Hz4rbGUdTyU=;
        b=kagIZNiaqslF6e3SF5AiBtyNuBdq8Dl3vfSLfLh5IEI64PFO+moEcrvBgDfFUMaydd
         8un+2oqCY1pa6okaebXTFqXNAYmJmaaFyOvoLvT2OIOXhA8EW+BcUb6G66yJyn9sq38s
         1zQvUfl22eTmG3pxUQuKUjopdCm4QS8jpSSzq+M7EDnFcX3GvbNXKE7DsVgitnZYty//
         v6naRkspkUTkULrdrloT4Az/14B+G3OvgEnIkocJMQrDU4WdFnZOpSNMP6zJgeEgB+r1
         ohjlfXqirLfPwfNo/Ia9vjdEsq6N11k80XCP+DZVlDfkYDIggt15B3b9++FhemTET01Q
         Sz/g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796791267; x=1797396067;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:sender:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=C8ZL+5NAY4A0KOfopRFd5agye/9W5GY/Hz4rbGUdTyU=;
        b=h2lHF3/fj+7nUPBDw83N9Y1VcK+h2hSmad+r82qbG0K/jC6lC94NoSJsh+2GvFNaal
         THcrA9SpyHH+fwq7FuVmVRrKFn2wN97Bk4YQsUkmr///xXHAH9vSGVpQoy8oiBBMTLvN
         NyPrgqVkCp6wneLvZ9LaBfTtsu4Cuw+V00k7cuGg86UHHKHt2+qZEWxOkFvemgneiGc9
         2BCxXKa9tsuh7kfhqvFDnoi7rqG0njH/LVp+67hJ4W+tNfv4cRrtJGxrG/2tfNML/wnb
         UZ31LaUdXU/DtVLAa+uBXuTFGE+58Zu7H5tjz5aMhRYAYbPe8RwplP1pkVs0e8D20diz
         ThYw==
X-Forwarded-Encrypted: i=1; AL+hErH93lPc7Qd7XvLBcEZ+zZk6sCQJMuoQRO52KDWrtaKqVPRb+gnp3qimN2e62ywWkd7xt3f8CEp+D6NU@vger.kernel.org
X-Gm-Message-State: AB4q+uGwt9T5GLhYzJy60PjmTS0IVoN3p88PEZlrWZ0wFExjugvEymKs
	smjk98KSCQVFJvpmeq+1MPOMCqX397g1HYToGYXESvH5Xq1CRsytw2Ov
X-Gm-Gg: AZFdTZd1dBgHZ4E888ZAzf2YAL0StTcmFKdRsH65IxeUVqBboj/9N6ITfw0dGqIduGl
	B++OIK+lw4QrbCpBu2QJjXNbPI8YxT7ahl0/BXuTqdQDCVfGCDSRGghLVgEJfCVq6JOHpPA5Jqj
	8x5OGHzwGOKhWQDS1I8U29tiBT2CWCys0095tr0yNJTcYy+SogyM97fQnrFE1tl2f4XZ26cH4Yf
	XpJtxdX9kJMEsgRmdBKqPtOtK+IpowHDpDBPQ5P5z4exuESLp/ct44TPaMb5G2k2T+kjUwWTr74
	2IPHh8L1qri8Dctt4Ehoyi/5+P/qIMZvYPGQC6Filo2efBz/FiXzm17CRfnlnBHpRiNAvXdyj3Z
	W4+Ijt/dB1XC2WWIeSYz8A8QCM1kL0c5AvYi8ZKuMWoVPhLfS/vW81k+8dQYSOw+m1wRJuONTQP
	GIqvt9IIlc30KyK5axgC9obIVp8muReYzY18IcDKU/09nzJ9jA6EbYgBplL5V/3r+49uChdE61W
	r3cXv2Z77SrHLGminE+GqrhEbtGQdO/ixFJ2Xvga4o9aR28grdA05CeZdccfFawds7QewdKl0F1
	CZnM3cVSmze9fbmnuA+P29Y=
X-Received: by 2002:a05:6512:3e08:b0:5c3:9fa1:f6c8 with SMTP id 2adb3069b0e04-5c3b4b346fcmr360193e87.22.1796791266440;
        Tue, 08 Dec 2026 20:41:06 -0800 (PST)
Received: from elende (elende.valinor.li. [2a01:4f9:6a:1c47::2])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c3b45dfb53sm305751e87.47.2026.12.08.20.41.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 20:41:04 -0800 (PST)
Sender: Salvatore Bonaccorso <salvatore.bonaccorso@gmail.com>
Date: Wed, 9 Dec 2026 05:41:03 +0100
From: Salvatore Bonaccorso <carnil@debian.org>
To: "Rafael J. Wysocki (Intel)" <rafael@kernel.org>
Cc: Christian P??tzsch <christian.poetzsch@kernkonzept.com>,
	sashal@kernel.org, Augusto Caringi <acaringi@redhat.com>,
	linux-acpi@vger.kernel.org, linux-usb@vger.kernel.org,
	mika.westerberg@linux.intel.com, regressions@lists.linux.dev,
	stable@vger.kernel.org
Subject: Re: [REGRESSION] 6.12.119+: USB-A ports on ThinkPad T480 lose power,
 EC.PUBS power resource left off
Message-ID: <axjb3ye0OdVKV1MQ@lorien.valinor.li>
References: <20261207204041.9687-1-christian.poetzsch@kernkonzept.com>
 <20261207221953.212882-1-acaringi@redhat.com>
 <fba8404d-d967-41b3-8b11-36a6daa0b40b@kernkonzept.com>
 <CAJZ5v0gNZKoACHVHn2C-48fW-iHaSCY7brecgA=m4Z-AoahJdQ@mail.gmail.com>
 <88a0962f-de01-4531-ba1a-859abe13f7eb@kernkonzept.com>
 <CAJZ5v0jWJev99c7XEZfJ9owsLdaPAfKGsqfCaRw7ptF=e1zyFQ@mail.gmail.com>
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
In-Reply-To: <CAJZ5v0jWJev99c7XEZfJ9owsLdaPAfKGsqfCaRw7ptF=e1zyFQ@mail.gmail.com>

HI Rafael,

On Tue, Dec 08, 2026 at 08:19:43PM +0100, Rafael J. Wysocki (Intel) wrote:
> Hi,
> 
> On Tue, Dec 8, 2026 at 6:11???PM Christian P??tzsch
> <christian.poetzsch@kernkonzept.com> wrote:
> >
> > Hi Rafael,
> >
> > I did all 3 tests. I always booted on battery and connected the dock with power after I logged into gnome.
> > For mainline I used 7.4-rc6. With this kernel I also don't see any problem anymore. Attaching an usb stick
> > on any of the two usb ports worked just fine.
> 
> Thanks for the info and the logs.
> 
> The reason why 6.12.118 works and 6.12.121 fails on this machine is
> related to the sharing of a power resource between power states (_PR0,
> _PR1, _PR2) and wakeup (_PRW) because acpi_power_wakeup_list_init()
> causes the power resources in the wakeup list to be turned off if they
> are not otherwise reference-counted.
> 
> Namely, in 6.12.118 the initial power state of \_SB_.PCI0.XHC_ is
> determined before initializing wakeup and it is D0 because the power
> resource is "on" to start with.  The power resource is then
> reference-counted and when acpi_power_wakeup_list_init() runs, it sees
> that reference and does not turn off the power resource.
> 
> In 6.12.121, the initial power state of \_SB_.PCI0.XHC_ is determined
> after initializing wakeup, so when acpi_power_wakeup_list_init() runs,
> it sees that the power resource is not used (no references to it are
> held) and turns it off.
> 
> In 7.4-rc6 (and the latest 6.18.y AFAICS), the power resource will be
> turned back on when pci_pm_init() runs which doesn't happen in 6.12.y.
> 
> So my recommendation would be to drop
> 
> 5b9a6f177d60 ACPI: PM: Avoid initializing power management for
>                absent devices
>                (upstream b91ad39f29ce, 6.12.121, fixes the one below)
>   4c20b872f666 ACPI: scan: Stop calling acpi_bus_init_power() early
>                (upstream 2f4ddf2bd1ba, 6.12.119)
> 
> from 6.12.y because they in fact depend on the mainline behavior not
> present there.
> 
> Of course, the on -> off -> on changes of the power resource related
> to acpi_power_wakeup_list_init() can be avoided in general, but that
> would require some work which is kind of too late for the end of the
> 7.4 cycle, so I'd rather defer it to the next cycle.
> 
> When this is done, it should be possible to add the wakeup power
> resource list handling adjustment to 6.12.y and restore the two
> commits above to it on top of that.

FWIW, if it is helpful, in Debian there was as well one report for the
6.1.y series: https://bugs.debian.org/1156818 which probably make
sense as the 2f4ddf2bd1ba ("ACPI: scan: Stop calling acpi_bus_init_power()
early") backport landed as well in 6.1.193.

Regards,
Salvatore
