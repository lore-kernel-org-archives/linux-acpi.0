Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.52
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797283563;
	b=uxUnzVx8s6MHQF1v6Tj3hhsMAgERop96gxJhm0WKmtrZ75H6b98FzWiIkDFAmJSqZkBn
	 30iNUbJtvW9vjWTn3FW7FhMpPxEL+OZCvPGnnUl7NtMvbFy5V4WirY1h0x6IRJQSq7Woq
	 nN2Z2LleO7QJisIo3Zi9kr1fuXvlAW7hhQdv5ju5fsrXLKZU3uRiXInB/yLGepWH2D8+j
	 Zk7uKswr8H0VNqUZ2RV8CNeGy76UA71y9fI7JgaPl5trRbAO11JXm1HOjH7td/4gXubyi
	 UBjhQahuAajqeJunyc8o+DhPHAFIMUYO4CKwxyqrH5SfS856BERSSv0WqYaJSFbRWqQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797283563;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 In-Reply-To:References:MIME-Version:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=q4n+v4PbBezO1t3ycxZVcHDsj7McT3wnDzuwkFlizx4=;
	b=im0xWCKNSRirda24jPfoi/nZAN/tfxsxK9kvfUphtOwy8D4ixiF6d/c66cXLy7EDJuoq
	 0EmN0MBfu+nu+BhiOHVFjhCI/HKCQPnXwQkH/YVTE9ZvYjAyDPAbyJ4bEprBDEjOlXQip
	 yqpg+V2kVBsT7pQl3rLB8sgQpKXAK6zpm66dqbPxKaGlOeeaHKxzDE8/aKg9wJc449zjJ
	 QMWgO7+gnT8NjSBZOzqp8WR0cXzjjM1lOggdzXhsxx8w9pur1Z08Kwrzb5EWOspruOSfU
	 IvhtyNeBbkBlWXHLj8EaB6xIZ4cHj67HTrQdkTMXxDCD/GCACMjZWBzixS4vNt85E2Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WFdVzEiN;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.52
Received: from mail-ej1-f52.google.com (mail-ej1-f52.google.com [209.85.218.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0140B606A31D
	for <linux-acpi@vger.kernel.org>; Mon, 14 Dec 2026 21:26:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0140B606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WFdVzEiN
Received: by mail-ej1-f52.google.com with SMTP id a640c23a62f3a-c559e9bf774so11387366b.2
        for <linux-acpi@vger.kernel.org>; Mon, 14 Dec 2026 13:26:02 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797283561; cv=none;
        d=google.com; s=arc-20260327;
        b=Fee3T/rfU2igE1VwVwylybvIbmMMPclwBNqVL73dQK8Pev5x1k48ZuvJJ7tsaAL2G+
         4RNEj2tr2nviMCvynbMdrtmyNz/UbTJhGwcwU87tA9VRp8rbiaoc6Dt0MKl3yResOMt0
         YrFf4zNDC+pfH3llscWbhC8IPoTRf7giDRAz9TiWJ7l6RcAVE5Q0yqwXhCunhJ0CIv+9
         H/duf0UJFqquP9t9VHYngLVjshAwaO57wHBQS8IAO5Qh0TUAuR9dL7Z1wxhnN3IFSTlg
         bNLFGjdl7GVlH5VxW8EB0IuiiIOtskRgl4jY/Q3+KS9Ol7gKRk48Ljv1abRjxEeBi2wm
         MwWA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:references
         :in-reply-to:dkim-signature;
        bh=q4n+v4PbBezO1t3ycxZVcHDsj7McT3wnDzuwkFlizx4=;
        fh=xpvcuT53SPSurYq/5M2hjM86P/kZZK1O/RkzACw5Q/w=;
        b=aktlPfLaBpX6tbQoCNt3L/vrCqowdQBKFIsGt7TcnXO+2GI3yrKnJVIxLwJTIg6CQO
         OIyLzIqWe/cNRfKKkoEJ5/n6KnWmDmA+ezNn+vfurP7uDJMg7R1VeshN3PTcJC+DjOgW
         x3JBSyVA+LMDO2GKKV6vlxI1gZ/6rxCgnMz6cJ81BAYawsoamJ5cKHb02mnjfq/FHeo+
         XAldT3b9Qw1ToBXb/JGTV3ZLryaX8FMlPcM4sbLA/LT4K0UZVittq9l+SMbuFWirbEyw
         qz5+RQxdlpKfdb3pzE+ubOBIhOesTzv+tYXwG19y0vqBBlgCCxRxiICqW2H6B4xSGmJO
         2UFw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797283561; x=1797888361; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=q4n+v4PbBezO1t3ycxZVcHDsj7McT3wnDzuwkFlizx4=;
        b=WFdVzEiN6G3Spfg7M2rEKfIX0BjVGmbOrQMf9kqhgi1qOtIga/bfVks+NZ1PKLxONh
         kPW61J5ZQHdSLqfVSSXyx//i/PMd7mNCgCgV506J5hP13uSECxAB/0GcA+qSBBA4/PhZ
         0eR2kZ5k5r88t1Sc0Ww21978+HZ/XA9PO031Shtlvnrr1SlrNjn5SD3jGc2814wdQ+ZO
         P/KSOTHBglsczkeddgxd9rYc3Qul7rl0va1zLQBhw2y4Qz//M7C+olYaEQHwz0ZbEbJ3
         rORw8gDRUci5fFYYfG6G0/DPBQHiWeaz7EWkZAY0Edn0Tf7weREt/CY3L0ufPWNkOqay
         07YA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797283561; x=1797888361;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=q4n+v4PbBezO1t3ycxZVcHDsj7McT3wnDzuwkFlizx4=;
        b=NOH4WzNw07RvqrVtgOKTD2HSl2m9gshBBtE3BO95h99djuoMB11h5IPMJHSFb8zv0/
         RVm9JRcb/CA/XWZZrpTMhvug+pkPmyTqMyOFxIcV6QNi6dAoakesIz2aRw4TX566zCs4
         cWEo8QnSLL8RMRwPv2pJWSaCTmtza6OSKbrC+Y5YakvwZYRfrH8jVhPFzh+sqaj0W1O0
         Kt9619OXPiSV43RxLowh7kiSccADLFKMmv54xNA01CbdsuOWIx7W1KZd4EK+kYFoNCCR
         7VzU87+aOl4BlF9p3n6l7kuYD1d8WmHvMXWz8WN5TL6XPCQcISkvZT1mR/cwD52uZfMx
         sMcQ==
X-Forwarded-Encrypted: i=1; AL+hErHs9GgW/krAHSR2yJ9mhfSU3SQwJPUjUBfFzqAj265aEVYKNIDRzQ6YZy8R0ir+QBbdTE2g3D1934bj@vger.kernel.org
X-Gm-Message-State: APuU4Z8PqkwE7vfA0YPCy363+zxtFdKzWGMoaeVX384IlZqcJISPnGc4
	pdPfNx2ZQXGkRUwiBGVETr0BvThhMrPFWj08iuih7cbHAvn9GmZg6skItYuRMyoHwH2mg0Ox18w
	SQFdCSSV7kJssC2TCe3nkh9DrxwO4X9yyhmUh
X-Gm-Gg: AZFdTZdjjEVJlWJK9EJOFX5BZrj4r4Qn86WmT4nrCWmPgYT6aEIN0shBurWyRDhwMdV
	SbsQhOqZbwzxsmuUfXA8MIHYLh/HPeGjkQChKNFSpCZ+lem4l54UTcm3/bz+wVrqhiIXAr7JyUx
	fln2gUpCqtcnJ0w94QZk/WIG6J2Bg+uE1cb9XWSuBvmgebuLWcPMzKTYkMHghAF1XPRciMc4GAa
	3HLmt1YF7+nhNllKvZECxxZsTyExZQxchOsIXPuVObsTi3FerV3dC0eCLangJqtFv5x8XVZq6p9
	uJje8gXn96/IKJqsDkakocANb8J0llVbCIbVe7N7TX60k4IjJB0Pl0BceBRE2qr32Q+/Xhn7/6B
	NLOez/Yc9ZQaUrzWBUOggpfYZMY25T2IZ36o=
X-Received: by 2002:a17:907:d91:b0:c55:854a:55a7 with SMTP id
 a640c23a62f3a-c55f3864591mr478183066b.10.1797283561360; Mon, 14 Dec 2026
 13:26:01 -0800 (PST)
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Mon, 14 Dec 2026 16:26:00 -0500
In-Reply-To: <e8903060-5276-4d5a-9050-4f8e6dee3f24@kernel.org>
References: <CAFvbL31N71EaUp8GLj8YLUyHAEstQvm8m-YkNdQ2=80cwxAR0g@mail.gmail.com>
 <5a7cf04f-170c-4bd2-8597-f4dbd1b17bc5@kernel.org> <CAFvbL30ERBFCh98LXnT6xMw_S82EZQOmMbgYMMj1yaBgV8F=6w@mail.gmail.com>
 <e8903060-5276-4d5a-9050-4f8e6dee3f24@kernel.org>
X-Mailing-List: linux-acpi@vger.kernel.org
List-Id: <linux-acpi.vger.kernel.org>
List-Post: <mailto:linux-acpi@vger.kernel.org>
List-Help: <mailto:linux-acpi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-acpi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-acpi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-acpi+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: Davi <daviazevedopessanha@gmail.com>
Date: Mon, 14 Dec 2026 16:26:00 -0500
X-Gm-Features: Aa3M54rP3V0A0PtyXvu49MLPjtcL_yOUhDk2y6tofZSSvCcsEMKcQhrUDvyhwNQ
Message-ID: <CAFvbL32ZAgdc8ruvfKFfTdVBL6qJC4+HgGciAFkY89Tqzik6Pg@mail.gmail.com>
Subject: Re: [RFC PATCH] ACPI: x86: Override I2CD status on VAIO VJFE69F11X-B0321H
To: hansg@kernel.org
Cc: rafael@kernel.org, lenb@kernel.org, linux-acpi@vger.kernel.org, 
	linux-kernel@vger.kernel.org, heikki.krogerus@linux.intel.com
Content-Type: text/plain; charset="UTF-8"

Hi Hans,

I have obtained new runtime ACPI measurements using a small diagnostic
module signed with my enrolled MOK.

Both tests used the stock Fedora kernel 7.3.8-300.fc45.x86_64, with
Secure Boot enabled and identical ACPI command-line parameters.

Without the DKMS workaround:
- TSOS = 0x70
- TPOS = 0x70
- THPD = 0x03
- IC3E = 0x00
- I2CD._STA = 0x00
- TPDD._STA = 0x0F

With the DKMS workaround:
- TSOS = 0x70
- TPOS = 0x70
- THPD = 0x03
- IC3E = 0x01
- I2CD._STA = 0x0F
- TPDD._STA = 0x0F

This confirms that IC3E is the failing condition in I2CD._STA under
the tested Linux configuration.

The remaining question is why the firmware leaves IC3E cleared. This
may also explain the Windows failure, although I have not measured the
variable under Windows.

Regards,
Davi

On Mon, 14 Dec 2026 21:50:10 +0100, Hans de Goede <hansg@kernel.org> wrote:
> Hi,
>
> On 14-Dec-26 21:44, Davi wrote:
> > Hi Hans,
> >
> > Thank you for looking into this.
> >
> > I've generated the requested acpidump. It is ready for upload to
> > Bugzilla #2597506.
> >
> > An additional update: the touchpad also fails under Windows 11.
>
> Ah, ok well then the problem is likely broken bios settings.
>
> Sometimes the layout of the bios settings in nvram changes
> after a bios update and the bios updated fails to clear nvram
> making a mess of things.
>
> The fix typically is to enter your bios setup screen (e.g.
> press F1, Del or Esc early during boot) and the select
> "load setup defaults", follow by "save and exit".
>
> If you need secure-boot disabled you may need to re-disable
> secureboot after this and sometimes yoy may also need to
> manually restore the boot order.
>
> Restoring the boot-order may involve needing to boot Fedora
> from a livecd and then run "efibootmgr -c" to re-add
> the Fedora EFI bootmgr entry.
>
> Regards,
>
> Hans
