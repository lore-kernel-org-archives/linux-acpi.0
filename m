Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798745594;
	b=sk8XTgHeetL55li5V1S01Dh6uDhaERrzZc17I8G+/+QCKwb2T+7GKrAEvE77y5wDamCX
	 XC4iQFA17VmLCkaHk8mzrFXdFv8AlO2A4zCNHnGgzgw4l6WyNGJSoCBDxPCSy4q0aF06b
	 YBYJwrVNKm6uPSuis7JCAvt3qQKz2uMtRWx8FOwLq79W4bIj/HFM9I3HBpOd8NGWLQwpK
	 xwt01Ar4jyzALWtr6njZB6mj8QTZ6X0pSHyzMpwpNAVcfnbOurbnN4HuMfL0r5f3q57/3
	 2EizYZGzSXIwjLjjJQWeqLPtrrxqM1SjhBnwNnGxGEAgJpDBmAKgEgNmwxJDckA98pQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798745594;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=8mComv1a/7+eIymEYi48rqqYrpdbNhIXBLPyBYsnjTY=;
	b=UWxWdJmuKSbfu+t6RI0zY4KJlQpyCa9cDnBvorQo/h7fgkOclglLKgooVzDklhKGTpLl
	 BjJMwmCKQ1UI5EoxFP7YzLM+cbAAJ6lgV6icIuFb5LtphaEIZdJE+34mLXz1gPxKXS23t
	 azILJnZWuuo08ujRUxGlAwWndeJUPcYOfd40gWw8UwZFt2WzHqrbWtwPDqwKRmbOLdtEk
	 o2vINLiI8M8a6Zn8zuKLJzVymx5kORp8kKiEIqnPQpP0aAA50uleGiLrxqKLlJCZtCn++
	 1R8WTr7SYmkmnkGRvGMKJBlHK5uM3+HxCgWBV9wqda5edR1a0GWpj5gPVpRF8k9NxFQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FJigSGXK;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4D9EC606A684
	for <linux-acpi@vger.kernel.org>; Thu, 31 Dec 2026 19:33:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FJigSGXK
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EB1361F000E0
	for <linux-acpi@vger.kernel.org>; Thu, 31 Dec 2026 19:33:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798745594;
	bh=8mComv1a/7+eIymEYi48rqqYrpdbNhIXBLPyBYsnjTY=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=FJigSGXKb+2Nc4m+oOV691onxMNc5PqbGUJsXzPeSoMl/3q94Hfanci2DWTpuhKA5
	 t3cYn7lZUUqThJeuoRDPUlRf5k0+PtXFl9zIFQG4kuWc55vIYmWaukkiMTcbCyey8z
	 FI5s0sJMIrkznR8DLYF6AAw1lgnIgXVEBfQxhGjOU5hyCrIlSZM4F1dqivxh/8dL/7
	 BGiWVxrZwc5rJRYsSAWPWrCUmCAugz9qTeINwErGdY1hPWdDpHSURK1GYGBB0FXgUQ
	 R+5cMVw1jvc7UNH2IY41P9P+tQHF07DlyUfx/C3N7Tg0zhrB2be0UWMOXRD8c3E2SJ
	 6SL44UmjrMWSQ==
Received: by mail-lf1-f45.google.com with SMTP id 2adb3069b0e04-5c74124660bso2653385e87.0
        for <linux-acpi@vger.kernel.org>; Thu, 31 Dec 2026 11:33:13 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErEq9EMXrGZ0A17/zD4wBpxvJzDTIT2iJzM+TlHdelynN7H9kf/LJhN6puI7cVaS3UntOyG+kRIfgDBl@vger.kernel.org
X-Gm-Message-State: AB4q+uGya0JnWYGVFrE0CVJG7mIyC0Qq+8nRzwSclkS0mIwOrTUIqjlE
	ZYiXfKYau82x3wtSCBQZX3Vti65W1YSsNIgq7o28QF/q3g99B4yuy+dJTymHOOIxUWAnrSidCj4
	Ga486hM2SnfxfLcYkPtGgwaolS9QGs00=
X-Received: by 2002:a05:6512:b07:b0:5c7:53f2:4985 with SMTP id
 2adb3069b0e04-5c753f24aebmr1763505e87.7.1798745592255; Thu, 31 Dec 2026
 11:33:12 -0800 (PST)
X-Mailing-List: linux-acpi@vger.kernel.org
List-Id: <linux-acpi.vger.kernel.org>
List-Post: <mailto:linux-acpi@vger.kernel.org>
List-Help: <mailto:linux-acpi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-acpi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-acpi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-acpi+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <CA+WDs20cUSM48PMf5yFuEpot1-Mz6v3FDpCkpnuj7nMSSrUagw@mail.gmail.com>
 <ayr0ZezQFInyqjLb@kernel.org> <CA+WDs22wgKgT3D2XN6JF54RY43R_qKh0WAQThGrddjAA-LPDgQ@mail.gmail.com>
 <aysuYwNC4RNZ8VVR@kernel.org> <CAJZ5v0ipvau+qJ-ievph_+rGDstAn5X_tbcwqU0tebFWh9L1Xw@mail.gmail.com>
 <azRe543QHs_DKaTv@kernel.org>
In-Reply-To: <azRe543QHs_DKaTv@kernel.org>
From: "Rafael J. Wysocki (Intel)" <rafael@kernel.org>
Date: Thu, 31 Dec 2026 20:32:59 +0100
X-Gmail-Original-Message-ID: <CAJZ5v0hSegFvrhgruX_o1iXAg5=uFc=v+0WYXi-V1YcspU85Dg@mail.gmail.com>
X-Gm-Features: Aa3M54qu4ywLOMt9xam7ng4yWopcJO0ZTFo6LwWk-ai-A72nWvdTTVizgPXacP8
Message-ID: <CAJZ5v0hSegFvrhgruX_o1iXAg5=uFc=v+0WYXi-V1YcspU85Dg@mail.gmail.com>
Subject: Re: [REGRESSION] tpm_crb: missing /dev/tpm0 on MSFT0101 with _CID
 PNP0C31 after platform_driver conversion
To: Jarkko Sakkinen <jarkko@kernel.org>
Cc: "Rafael J. Wysocki (Intel)" <rafael@kernel.org>, Brian Cardozo Unrein <cardozounreinbrian@gmail.com>, 
	Peter Huewe <peterhuewe@gmx.de>, linux-acpi@vger.kernel.org, 
	linux-integrity@vger.kernel.org, regressions@lists.linux.dev, 
	Thorsten Leemhuis <linux@leemhuis.info>, Jason Gunthorpe <jgg@ziepe.ca>, Len Brown <lenb@kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 30, 2026 at 2:31=E2=80=AFAM Jarkko Sakkinen <jarkko@kernel.org>=
 wrote:
>
> On Wed, Dec 23, 2026 at 08:06:07PM +0100, Rafael J. Wysocki (Intel) wrote=
:
> > On Wed, Dec 23, 2026 at 3:13=E2=80=AFAM Jarkko Sakkinen <jarkko@kernel.=
org> wrote:
> > >
> > > On Tue, Dec 22, 2026 at 09:49:36PM -0300, Brian Cardozo Unrein wrote:
> > > > Sorry about the previous email, English is not my first language so=
 I
> > > > used an LLM to write it. Here is a short summary translated from
> > > > Spanish:
> > > >
> > > > On 6.18.66-2-cachyos-lts my TPM 2.0 (Intel PTT) works and creates
> > > > /dev/tpm0. On 7.3.x (and Arch 7.3.6-arch1-2) /dev/tpm0 is missing a=
nd
> > > > there is nothing from tpm_crb in dmesg, so I can't use the
> > > > linux-cachyos-eac kernel (eac-setup fails with no TPM 2.0 found).
> > > >
> > > > My hardware is a Gigabyte H110M-H (BIOS F28a, i5-7600) with Intel P=
TT
> > > > enabled. In sysfs, MSFT0101:00 has hid MSFT0101 and cid PNP0C31, an=
d
> >
> > If PNP0C31 is listed by _CID, acpi_pnp_handler will prevent a platform
> > device from being created for the device object in question.
> >
> > There are a few different things that can be done to work around this
> > issue, but I'd prefer to start with adding a list of device IDs for
> > which there is a known platform driver in the tree, including MSFT0101
> > for starters, to acpi_pnp.c and making acpi_pnp_attach() return false
> > if the given device matches that list.
> >
> > I rather won't be able to get to that before Jan 10 though.
> >
> > > > points to pnp0/00:00 with no driver. Booting with pnpacpi=3Doff sti=
ll
> > > > doesn't create /dev/tpm0.
> >
> > Definitely a mistake.  The attached (untested) patch should at least
> > make this work.
> >
> > > > Other users on Intel 100-series boards (H110/Z170) reported the sam=
e
> > > > thing in my CachyOS issue:
> > > > https://github.com/CachyOS/linux-cachyos/issues/1200
>
> > From: "Rafael J. Wysocki" <rafael.j.wysocki@intel.com>
> > Subject: [PATCH] ACPI: PNP: Do not use acpi_pnp_handler unnecessarily
> >
> > Do not build acpi_pnp.c if CONFIG_PNP is unset and do not add
> > acpi_pnp_handler in acpi_pnp_init() if pnpacpi_disabled is set.
> >
> > Signed-off-by: Rafael J. Wysocki <rafael.j.wysocki@intel.com>
> > ---
> >  drivers/acpi/Makefile   |    2 +-
> >  drivers/acpi/acpi_pnp.c |    3 +++
> >  2 files changed, 4 insertions(+), 1 deletion(-)
> >
> > --- a/drivers/acpi/Makefile
> > +++ b/drivers/acpi/Makefile
> > @@ -51,7 +51,7 @@ acpi-$(CONFIG_PCI)          +=3D pci_root.o pci_li
> >  obj-$(CONFIG_ACPI_MCFG)              +=3D pci_mcfg.o
> >  acpi-y                               +=3D acpi_apd.o
> >  acpi-y                               +=3D acpi_platform.o
> > -acpi-y                               +=3D acpi_pnp.o
> > +acpi-$(CONFIG_PNP)           +=3D acpi_pnp.o
> >  acpi-y                               +=3D power.o
> >  acpi-y                               +=3D event.o
> >  acpi-y                               +=3D evged.o
> > --- a/drivers/acpi/acpi_pnp.c
> > +++ b/drivers/acpi/acpi_pnp.c
> > @@ -359,5 +359,8 @@ EXPORT_SYMBOL_GPL(acpi_is_pnp_device);
> >
> >  void __init acpi_pnp_init(void)
> >  {
> > +     if (pnpacpi_disabled)
> > +             return;
> > +
> >       acpi_scan_add_handler(&acpi_pnp_handler);
> >  }
>
> LGTM, are you planning to send this to LKML, or?

Posted:

https://lore.kernel.org/linux-acpi/13049360.O9o76ZdvQC@rafael.j.wysocki/T/#=
u
