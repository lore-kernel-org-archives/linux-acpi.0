Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798388586;
	b=bPlycHuoy9li49ZDm8CZI8b/MWKvX2eXNUTqqGFOz9CZN/F0gJ+DXfq+/gR3fezo0ZXH
	 FiCl3k2ynKSwpIMipp5nP7n18XNu4ZltFKHyLTI9FAZ9ZBF2s7i5e+HL00P3Fr4SCnL0V
	 0nESYfwZnS49nFKN7D5P8V1baWORVkZhEtAUOsp7HORjKXz/wEW/Qe4jfUBjyJn17RMa0
	 j8GtrfroRw0Try2Iq+19x4Htl21Ii/4c6iM26tqhiqYAgitNi+T3QRyPlsMhKVzdSyphZ
	 3EzUfWwVQsB19dTZBuRhz+c9oTAm43YOjBE5lQ/si+7KRT4FuGyHOfZAAEaee4mgvqg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798388586;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=8knBa80L296ivLiSQ/aacYYg/RZiaLnYOkELYULTMKQ=;
	b=4zFvNeh6GqJFY3gLXPy3q31EMmReKUHucyAsawyni7jqoeQqIWMjqy2tZaylC4dhKIBA
	 lMRxDkWv46yIQD4KH/g8g8IbztMTgSfPHXQkCusq2SAZJg9t1GXDxG5246ofXmVVtPYOJ
	 UyIGNK43kVva1VYE5YC0yz/+3y6C3HH2illdn55l1lQ1UVLhnSFZ/AYLQU8pZZfhzImc1
	 c3ZnRk+m7bGzXWlo085CgPgbYzhqczd+4uQDAi+M6FIDk4lBZHalb0SoS0cISrpaP7k7r
	 dqQLkZ4bSXh0jjvoCeEqX4zTX8yZKJVQG/1NhI25jjdeut2qy/yOBQXk/MOMLWk5Wlw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BcmBFSpP;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 593ED606A31A
	for <linux-acpi@vger.kernel.org>; Sun, 27 Dec 2026 16:23:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BcmBFSpP
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 291731F000DA
	for <linux-acpi@vger.kernel.org>; Sun, 27 Dec 2026 16:23:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798388586;
	bh=8knBa80L296ivLiSQ/aacYYg/RZiaLnYOkELYULTMKQ=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=BcmBFSpPw0xt+0879RoGq0GRGhfxyMn9xuuXCka6s0yogu402k+ph8jz51msbyY91
	 ++zFmAqQmdtQtF5WkKc9N4O08q7JVFtLeaQ9kVF7sA7b7LIHOea8s/JYyp61ooqWmC
	 nQNiP7l1Ef34atTXP8UCEZhvDXjWqzCNfVHFfwgXEeD5RIVG1lfCzjavlYjaJwWWXU
	 inRuwnpxRsZ0xj5uqy0kPNwYa240TnZ9ynGc27ofqUX+42665z2CebBhiruXD+kuKw
	 n0x/CT97ejWOGrPJ3FgMELOm3nYil/a0HFlCFu0Newy3JGVddQYgSAxXuDpBkOBonn
	 4s16RvQRVj5Jw==
Received: by mail-lf1-f49.google.com with SMTP id 2adb3069b0e04-5c5a4012fd2so3522482e87.1
        for <linux-acpi@vger.kernel.org>; Sun, 27 Dec 2026 08:23:06 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErG/FLOzKLUtlDMFn1X69uftJBkHMG5AtsbQlZU3tGeuzNr4R7jnZRjiwfIMmYwhZ/a7yz70DOg/IE+/@vger.kernel.org
X-Gm-Message-State: AB4q+uE5HS1PxRh+YsgGFZHL8fGeI9go8Old7yVWy6mlroA9k8/lMh05
	D2Tj6RNiYPmp8Hx5WtgLrZMjwzYH0lgCBx7spvc21gNcJaLcCDjGUg7lvg+SbAzqOiZqw1O2H+n
	f0BIMfK14OyhDIxH0VcWk2c+pO0NQeGg=
X-Received: by 2002:a05:6512:4608:b0:5c5:aedc:2f79 with SMTP id
 2adb3069b0e04-5c5aedc3208mr3386396e87.61.1798388584462; Sun, 27 Dec 2026
 08:23:04 -0800 (PST)
X-Mailing-List: linux-acpi@vger.kernel.org
List-Id: <linux-acpi.vger.kernel.org>
List-Post: <mailto:linux-acpi@vger.kernel.org>
List-Help: <mailto:linux-acpi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-acpi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-acpi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-acpi+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <CA+Qax5=+tC_Us4sZ=QiKxVzYmYZ-W1+Sm8Abnderck4LNcnudQ@mail.gmail.com>
 <CAMF+KeYxyA=qinkQjsk1Jn8+TLka_agontgZ27r-FiWGdzTibg@mail.gmail.com>
In-Reply-To: <CAMF+KeYxyA=qinkQjsk1Jn8+TLka_agontgZ27r-FiWGdzTibg@mail.gmail.com>
From: "Rafael J. Wysocki (Intel)" <rafael@kernel.org>
Date: Sun, 27 Dec 2026 17:22:52 +0100
X-Gmail-Original-Message-ID: <CAJZ5v0gHuStZ8+rWVGNDEzFBf77Xa_g0P-LvmOU+efgTC+KJkw@mail.gmail.com>
X-Gm-Features: Aa3M54qHdnVY67gBqcoWdCatxICm3PwwfjSpxsMF3AtwYQ4gpvpjXN0IByqZmXs
Message-ID: <CAJZ5v0gHuStZ8+rWVGNDEzFBf77Xa_g0P-LvmOU+efgTC+KJkw@mail.gmail.com>
Subject: Re: [BUG RESEND] ACPI: EC: Samsung DMI quirk breaks s2idle wakeup on
 Galaxy Book2 (NP750XED)
To: Joshua Grisham <josh@joshuagrisham.com>
Cc: =?UTF-8?Q?Mart=C3=ADn_Murillo_Henr=C3=ADquez?= <martin.murilloh07@gmail.com>, 
	rafael@kernel.org, linux-acpi@vger.kernel.org, 
	"lenb@kernel.org" <lenb@kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sun, Dec 27, 2026 at 11:24=E2=80=AFAM Joshua Grisham <josh@joshuagrisham=
.com> wrote:
>
> Hi Mart=C3=ADn,
>
> Thank you for this, and for measuring it so carefully! Sorry for the
> slow reply.
>
> I think you are right. Two owners of a Galaxy Book4 (750XGK / NP750XGJ)
> have reported what looks like the same thing:
>
> - acpi_ec_resume takes 2.5 s on every resume, with SCI_EVT=3D0 and OBF=3D=
0
>   the whole time:
>   https://github.com/joshuagrisham/samsung-galaxybook-extras/issues/104
> - about 30 s to wake up:
>   https://github.com/joshuagrisham/samsung-galaxybook-extras/issues/83
>
> The quirk is also active on my Galaxy Book2 Pro (950XED). My logs have
> 330 "stale EC events cleared" lines, including those from boot. 329 of
> them say 0 events, and one says 1.
>
> Rafael, would you prefer to exclude the newer models, for example by
> matching "Galaxy Book" in DMI_PRODUCT_FAMILY,

Yes, please!


> Den tors 29 okt. 2026 kl 05:29 skrev Mart=C3=ADn Murillo Henr=C3=ADquez
> <martin.murilloh07@gmail.com>:
> >
> > Hello,
> >
> > Resending as plain text, the list rejected my first message because
> > it had an HTML part. Sorry for the duplicate if you already got it.
> >
> > For a few weeks my Samsung Galaxy Book2 (NP750XED) often failed to
> > wake up from suspend. After closing the lid the screen stayed black,
> > and the keyboard, the power button and opening the lid did nothing.
> > The only way out was a forced power-off. When it did wake up, it took
> > 10 to 45 seconds. Windows on the same machine wakes up instantly.
> >
> > I tracked it down to the Samsung quirk in drivers/acpi/ec.c
> > (ec_clear_on_resume, bugzilla 44161). It matches on DMI_SYS_VENDOR
> > only, so it also applies to this 2022 laptop, and here it has two
> > effects.
> >
> > First, it sets ec_event_clearing to "status". With that, wakeup
> > events from the keyboard or the lid reach the kernel late or not at
> > all, and pm_wakeup_irq shows 9 (the ACPI SCI). After switching back
> > to the default at runtime with
> >
> > echo query > /sys/module/acpi/parameters/ec_event_clearing
> >
> > a key press wakes the system immediately ("PM: Triggering wakeup
> > from IRQ 1"), 3 out of 3 times, instead of 11 s or more. Setting
> > acpi.ec_event_clearing=3Dquery on the command line does not help,
> > because the DMI callback runs later and overwrites it, so I set it
> > from a tmpfiles.d entry after boot.
> >
> > Second, EC_FLAGS_CLEAR_ON_RESUME makes acpi_ec_clear() send QR_EC on
> > every resume. This EC does not answer QR_EC when no event is pending,
> > so ec_poll() gives up after 5 tries of 500 ms each:
> >
> > ACPI: EC: controller reset, restart transaction (5 times)
> > ACPI: EC: Command(QR_EC) stopped
> > ACPI: EC: 0 stale EC events cleared
> > PM: resume of devices complete after 2511.998 msecs
> >
> > All 8 resumes I logged cleared 0 events. Only the drain at boot found
> > any (2). As a local test I cleared EC_FLAGS_CLEAR_ON_RESUME after
> > boot from a small out-of-tree module. Resume of devices went down to
> > about 153 ms, the screen comes back in about 1.4 s, and lid and
> > keyboard wakeup keep working.
> >
> > Maybe the quirk could be limited to the models from the original
> > report (530U, 535U, 540U, 550P, 900X), or acpi_ec_clear() could stop
> > when SCI_EVT is not set instead of sending QR_EC. It would also help
> > if an explicit ec_event_clearing=3D on the command line was not
> > overwritten.
> >
> > Machine details: board NP750XED-KC1CL, BIOS P15CFG.041.240910.HQ
> > (09/10/2024), Intel Core i7-1255U. Seen with 7.3.0 and 6.18.55 LTS
> > (CachyOS builds), with both s2idle and deep. The quirk is the same in
> > mainline.
> >
> > I can send acpidump output and full logs, and I am happy to test
> > patches on this machine.
> >
> > I used an AI assistant (Claude) to help with the analysis. All
> > measurements and logs come from this machine.
> >
> > Regards,
> > Mart=C3=ADn Murillo Henr=C3=ADquez
> > Chile
