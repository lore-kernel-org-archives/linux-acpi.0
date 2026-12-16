Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.41
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797446486;
	b=mxDQYqIVLRqNyw6ggCCOQtilEqCQvGPRsEnMtXKvW0unylaEXmrkKEKTX5WqcFFcz+w8
	 iV7MnftaZKtLmRKHDyxO1qV/EJch68t+3hPLkZGqkMf/92iXHhrv9iRoabSlHu/VpSac0
	 O2/sbEbv5Yluc1Rak2ntiyF7/DrvvHdJ+O8yrj5MqTAcG8HSi4EoldRXnVskIFP6I9SMD
	 l4Xp+NlbBBK9T+7UFTGVqJjuAyTtLQwMoo/Fv5aygXmvBYLS3lcnxmf4wbklame9R2XNN
	 sMY5DONTSG6ulDFgt40DsJrU3c3CRDI5xphXl9+2d93Gp8FfhxG5GnKJnyf7LsEjAjQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797446486;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=qJ9lTRM30g9iisSi5upzIHH/vxw6UvlEPowfW9xZArw=;
	b=IwWhSvomrG23qPHEJp2WmjiPQ0A/Hq0hvh75DalSVbSY5pltMYP91dQZCW+iOEvXmnhZ
	 H+8eJtaFIiPgwkfTmy5ZFfWGl19SCIhQuZDRCVfML9CQpmMq8g8Z9soG00jtv0x6I1M65
	 i0PvRWKuGQ4iQECYXhs/SjdPGd+wWihZomLk7raVeW7dYfOMr6mAgIahV4V9Us5NvlsAA
	 Fzam9/8FK/9C8Z2dz8EHOIIncA6Hiu4fDZKZBK6nOx6AUuka72TjO+tAzC+GZ7cj2Q/Y0
	 nKkR/rao0iP4ArOuT9xeUegSPN7FEhjY2Dyf3AL6sQIyot0aigY9Kx0CFrnc3D5S0fg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cVj+C0wK;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.41
Received: from mail-dl1-f41.google.com (mail-dl1-f41.google.com [74.125.82.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A9A72606A321
	for <linux-acpi@vger.kernel.org>; Wed, 16 Dec 2026 18:41:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A9A72606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cVj+C0wK
Received: by mail-dl1-f41.google.com with SMTP id a92af1059eb24-1a2af4c8d00so4242478c88.0
        for <linux-acpi@vger.kernel.org>; Wed, 16 Dec 2026 10:41:25 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797446485; cv=none;
        d=google.com; s=arc-20260327;
        b=BObnzVlbk7jtPiUfTEQ3EkSf9R2WtORHU1+nZ4Wbb8um+beGkxiioKpnahaZBYxBGQ
         JiFzVdGsHcMiaPtZ2HSGT7T7R6/y3gPJ6/p6ZVjOUv8i8XvjM8Izm5BzgKETciMAFjeQ
         z5LxBB5gaebEaqvzvDip0mYW0w23DggfnIfvEzZr5/mWCxre0Gj5zoFdvEi5gn13xxsA
         8cKIH1EO4RMizPU8hE72ILfa6/Qz+kHgAsQZmlJL3CQBsopeVlZb+GW7FikEdVne+CSe
         z3B2MF8Ktf1niT4HjVjhrDLI6RqT7B+ScR0oKih5MAct7ZKOfg95EzsHOoQ2JVN4osgv
         oquA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=qJ9lTRM30g9iisSi5upzIHH/vxw6UvlEPowfW9xZArw=;
        fh=Pw9RaWUZ0pxtxlzKTnPsJaOAGF96YaXrHjum/1LwVG0=;
        b=nwke9fWgg9CEh4qyls5jU8AYYNNabrc165LbqbYYGj0azdTkroP9Ju91d70AvSGCWd
         zUmgSrbE+YvDZfblKArs3RMFZZsPkQ8BL4MqslHTDBWuj1Q1aLfhbKK9XQNkbq4hbSh/
         /NuD4jH7UolZrVbdhtBCO2AwUiVo3sNeWTRdH1oWiGIfQQYI0d8kSvLcUulRk3PkTmAa
         zJS3c6p9LGK5ZmPPx2G9B5nTgsSJ5chFwMHUNOSujFGaGNLLaCs0SJq4ZIypsF/aECd1
         xyW+uoqIoBWTRiZX6b7o0hRXbHHAYmTac2TL5Wn7wWLAYw8OPyqwGox+IyIO7SVWEGIl
         Rl8Q==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797446485; x=1798051285; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=qJ9lTRM30g9iisSi5upzIHH/vxw6UvlEPowfW9xZArw=;
        b=cVj+C0wKt0NASVbFzJT8pHyt+qugqppnryEpoPqBO84JBd+tCDd5JDsojd2fgL3+Mg
         OZ8mJllCgfBE80P4iF0Yhxe7MLreznfjjVDo4uVbAsj0YNRShY6WNtO2RZKhJuQkFbHn
         T0YdqRCrMU4oh3ormyEgMnPoHqeL4kVtsNGOiAr71qLoXDRtvd/+C0taSZ7BsdE9K+ZZ
         MeVbtmHod9xEPVSx1TxafaarEeLnTGwr2Z9cOrN53+6qS/7BDgY6N035jgZHdFsDZIxf
         S5hmE0ziPGYPmh+wSTKSh0S/hR6vjnAbjuTa6upxOzbyF7n8IP/nr1ePrUAl7wyoSqVX
         96GQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797446485; x=1798051285;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qJ9lTRM30g9iisSi5upzIHH/vxw6UvlEPowfW9xZArw=;
        b=b7OTxNT3f/jHHmpU81zuQ3+zI0f3GqfRwmL8hZb+2ytJp3NZpsoO82MYJ2tOdeXcuw
         VkczlZ9mmmkWLySdWXPeRlUe9UT9zO9R+SAERoWG8rymAwYwHfDCtfRs8gvGN9K64cOk
         KJGHqcG7Sz2/F7WZtIYYVtADCbDm2KGtLAAA6aIXrewgfJXFFmKAiGuFpV/1CYulqjzB
         z3RqLnbJS1lv/fTAh955kiS+2ATwaB5ZUFVUoj0Asd/KDl5CSvXiN1VuJVs7DCAk7aF5
         Qt1s1YtIvVDhda88S1LsqNf4Cs9cU8I8sGQLXa65KyR2GasiPFe1JeQhzWIVMjJpT7Fs
         nlsA==
X-Forwarded-Encrypted: i=1; AL+hErGmv7Ly/g1/kNm88yJy+AIKyqc6tsiJjvT9eJBNTA84c5m4XC2Iz4a5a52bWiUq7iPTqsaEEdEDKZ8O@vger.kernel.org
X-Gm-Message-State: AB4q+uH3b1Ws4Osd0JTkyB6e818fQWHka8DdKyWOkZuRE1AR+TMTgLLi
	F0yiS8kJf42mY4CSJMekZs0lsAC+9WxGyHjcyl8hlZw1ams1DYFBUbRr1VcjSxeVWeeLHmvUqgF
	gsRw27Xxh5Og95WNxKmdW/HOgWdoV69U=
X-Gm-Gg: AZFdTZc6y8Q91iqO6Pm6ykqP3HlXuhR8RXA/Gl9Ty8RxasjUc+X8GZaZjBnqORPE3GG
	pPK4rMWlzdfkoMBx7DUb6eyalfO4PmtefirNe7jiZjL6tF7h8PnrN2xUd+X58mi3cV1ZKnawsa1
	f4FbsIvyOy6gAY6NdlOo3xQW4TUfb9OaXviwdlPa6Cu0Nib/sAVJx5vqam2x4w8WdfNyB9LO2HU
	54N7X/cWk1nHNENA4Szizm2Cl2Ny74CtpUXbtZv9/6hMwNxS9YXRduUdHXkdpvVo2Oyhh+wtnm7
	000Ay+k4NSubq2vVM6tHwoToYevDdaqb+ZG9i7kSw/9+Lah6Ncx/mbg17Pj/xLV1XZV+ciu0P17
	oPny5tQAbp76dENvTipvM2gkuF1t+uOrETJLJ9W4Xc/wzkwSlw9E3AwXeFoREBE17ly7buEBKjR
	OtfC2jNTBhnBEZs8g=
X-Received: by 2002:a05:7022:282:10b0:1b6:2f95:597c with SMTP id
 a92af1059eb24-1b8ec2c5beemr3032670c88.21.1797446484597; Wed, 16 Dec 2026
 10:41:24 -0800 (PST)
X-Mailing-List: linux-acpi@vger.kernel.org
List-Id: <linux-acpi.vger.kernel.org>
List-Post: <mailto:linux-acpi@vger.kernel.org>
List-Help: <mailto:linux-acpi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-acpi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-acpi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-acpi+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <CAC0=j05ND84d_Fe_FoFcKGVSK=oE07rBr7nQPnLSQWpb0bPmKQ@mail.gmail.com>
 <CAJZ5v0jjfPcZX18rU=kqQZFAHqa7GFQBJpjn6w3T5UOyBYY4Ew@mail.gmail.com>
 <CAC0=j07nyMQudxDCwgZMMNrwaOUHsx+DMbPqSprACTY8zcTK+g@mail.gmail.com> <CAJZ5v0iZKeRPogmZZs=JHEF1kzneDmp25Wd92Q-30ML+aGSnFQ@mail.gmail.com>
In-Reply-To: <CAJZ5v0iZKeRPogmZZs=JHEF1kzneDmp25Wd92Q-30ML+aGSnFQ@mail.gmail.com>
From: R H <rhaag71@gmail.com>
Date: Wed, 16 Dec 2026 13:41:13 -0500
X-Gm-Features: Aa3M54pn-AGwj7oR4BaMveWSG116KGELR4I4YMMlCHNjuhbqlBSF7bn2vwaohDg
Message-ID: <CAC0=j0663XA=giCNK96icZsK82G4g+xKN50qfWKZSOs-FuQMow@mail.gmail.com>
Subject: Re: [REGRESSION] 6.f12.119+: USB-A ports on ThinkPad T480 lose power,
 EC.PUBS power resource left off
To: "Rafael J. Wysocki (Intel)" <rafael@kernel.org>
Cc: christian.poetzsch@kernkonzept.com, linux-acpi@vger.kernel.org, 
	linux-usb@vger.kernel.org, regressions@lists.linux.dev, 
	stable@vger.kernel.org, Sasha Levin <sashal@kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

 Hi Rafael,

I can confirm that the USB power regression is resolved on my ThinkPad
T470p with the Debian 6.12.122-1 kernel (6.12.122+deb13-amd64).

Physical acceptance testing included:

Booting on AC and battery power.
USB flash drive and external hard drive enumeration.
USB hot-plug following AC disconnection and reconnection.
Suspend and resume on both AC and battery power.
Lid-open wakeup.
Hibernation and restoration on both AC and battery power.

All passed. External USB power and enumeration are functioning normal
now, and no related kernel errors were observed.

Thanks to all of you for resolving the issue. I appreciate the time
and the hard work that goes into it.

Rob
DIM8 Labs

On Tue, Dec 8, 2026 at 2:25=E2=80=AFPM Rafael J. Wysocki (Intel)
<rafael@kernel.org> wrote:
>
> On Tue, Dec 8, 2026 at 6:23=E2=80=AFPM R H <rhaag71@gmail.com> wrote:
> >
> > Hi Rafael,
> >
> > I collected the requested diagnostic log on the ThinkPad T470p running
> > 6.12.121+deb13-amd64 with the following kernel parameters:
> >
> > dyndbg=3D"file device_pm.c +p; file glue.c +p" log_buf_len=3D16M
> >
> > I verified that dynamic debugging was enabled for both source files
> > through /proc/dynamic_debug/control.
> >
> > Additional testing produced the following results:
> >
> > - Boot on AC power: external USB nonfunctional.
> > - Disconnect AC power: no change.
> > - Warm reboot on battery power: external USB nonfunctional.
> > - Connect AC adapter with USB flash drive inserted: no change.
> > - Disconnect AC adapter again: no change.
> >
> > Both USB root hubs and the internal USB devices remain visible
> > throughout testing. External devices fail to enumerate, and an
> > external LaCie drive shows no indication of receiving power.
> >
> > Unlike the reported T480 behavior, the failure is present immediately
> > following a battery-powered warm reboot on this T470p. I have not yet
> > tested a completely cold boot on battery power.
> >
> > The attached compressed dmesg log contains the complete boot log with
> > the requested debugging enabled, along with test markers identifying
> > the AC power transitions and USB tests.
> >
> > External USB functionality is restored when booting kernel 6.12.118.
> >
> > Please let me know if additional diagnostics or patch testing would be =
helpful.
>
> Thanks for the information!
>
> I think I understand the problem, please see:
>
> https://lore.kernel.org/linux-acpi/CAJZ5v0jWJev99c7XEZfJ9owsLdaPAfKGsqfCa=
Rw7ptF=3De1zyFQ@mail.gmail.com/
>
> and my recommendation is to drop the problematic commits from 6.12.y
> because they turn out to depend on other changes not present there.
>
> Thanks!
