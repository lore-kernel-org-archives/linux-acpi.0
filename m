Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.54
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797281053;
	b=FRAhCcBl5eo9D+4Cr3lbePj71EhnM7LqXPJOZNxBn2SaXSEBXCzpMAjf1cMhog4VfD8G
	 IQwoUTiFYWEhmNAefm2W4dlXVbm+0wpIvDfe3DR+aXSfaMLP9lC2KTg7cJ0uNmgr8jBr/
	 Tb/01Ge93Xz9xDOv+wDF4nfBcnnqe19O+8IH27ZUB1dBvFuovUKpsMtt0YcSfAn16v0YJ
	 nMKl1Ya4dFV/1iXkjwR0CCkAlqKpbYWOTqyN4XDLVKbAiE/vSdR1gpfJcRDH3xkzPyhqi
	 o1GcESFCMIpsmcSyg40k2XAujlMWBRzOTnL7/qaFrkAr10uzGVHP5jbm8UCw5ZRxXkw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797281053;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 In-Reply-To:References:MIME-Version:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=TqUgymlCS3DVmkcLTh5mDArfPb4rrhB1ef/kHvae480=;
	b=KokaXh+KV0f2zSCstsdlJkQiV7QRp7G7o8yU9ZcdTLngqmJ6Z21F0QNXUuTFDVKZpDq5
	 LVagO+KFYRYdMsiF0Q+V49XfqMRZPXkk4kUExjzc5qC18PoQwXxKU+yEGr9wK5zeR4Nan
	 v9fNKK3zpODcO9D8TpqA9rU9IBPoZjmPvI95N3uvmNLguRg1OdDiUoJ37bRx+WPFh3jW/
	 DjPUjPaxQAzAygbxCyaRi43slzGmJIYq/TXbcGtTRL67DALssDOrfWI9J2wFZdJu1vLRT
	 DWRurTfMz2ai6eybRZirlPs/lXZOlUP17dbO3qvp7Vb4hKjV32VfD8nXoYj8MQjJukQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Y+F5USui;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.54
Received: from mail-ej1-f54.google.com (mail-ej1-f54.google.com [209.85.218.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2C07D606A31F
	for <linux-acpi@vger.kernel.org>; Mon, 14 Dec 2026 20:44:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2C07D606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Y+F5USui
Received: by mail-ej1-f54.google.com with SMTP id a640c23a62f3a-c5588e01920so83857866b.0
        for <linux-acpi@vger.kernel.org>; Mon, 14 Dec 2026 12:44:12 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797281051; cv=none;
        d=google.com; s=arc-20260327;
        b=e78nZoJ+poXEqqsWvwy78rsbEoVX9l8n2Dj1sDOaJHMe6vTUZwf57JXchM7G3tE6kE
         pj8iPRPypwWljPFXpxIEQIg2oGLkELZrr5qO7PkBZbJ5KUkIDzKWVoCCmTeUgw7R81oW
         NMekZaLznzFET10wTaT9S9kUDCaxxT/KbahfGBRNvfc6BgCjt+FAoo5fozeav5JOF0wz
         lYYXW2RfzPEObuniuqsVminQibFPV9Bqg+CuiuB9T4+81P7YgyHH+N3h0NetrYGBTiLk
         AWo2dnVLYw/ycPiq1rcSyfBurWxOdpkL6BC0Oc74B2pgTfUZtxPaIhnaQj49rVGXUB1u
         PwgA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:references
         :in-reply-to:dkim-signature;
        bh=TqUgymlCS3DVmkcLTh5mDArfPb4rrhB1ef/kHvae480=;
        fh=b+RwnSajpnQ/paky0PO/QbfzDm3/lxgOvHPsZKfVVMk=;
        b=Aq+Lm1Pup+l6buM1/kiR4Il4fwrpDknawd8zQJ5P2aEfU+fEdOlTuhTwOL93m5l+QV
         t+5yET9ZV4yon3gpzl/ImsQshAp/kQiHdLG9rZZ1IRXawCmPDiRz7x3yGiasNJuVr9wx
         2fW4RcQ9sFmfoYpmjql6O2LewmqUP89vFcLXbW3GlicOXXbJqS/C4XtGdqtdgLhnDf84
         RgW/YwNbPbBxBK5fvd/bp+rkJfyi98D62FN3evq6zuC4gi8zdDbq3AIP3WaSrTtjEw2V
         w+VBYasCwnAUPz5mT7YJFP7hvWreSrGP0l0UEgGoN1kZ22vsbzyJ3O+W5BBOY21IKt49
         veqA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797281051; x=1797885851; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=TqUgymlCS3DVmkcLTh5mDArfPb4rrhB1ef/kHvae480=;
        b=Y+F5USuiiT78D/9hzp1R1oCKt1O3HM8oHD5SKTblXzjEblXRDMUpQHZqwMyt0GZ96F
         CYu/EJhOYXy/KIKNhNTYlFfUwO9Pct5SdsqN6+zUWY/KBFRZPMbWF72I6sIUGBAYM86Z
         OVy3bVeeLdEYjfh3uLGvShR9wta/OBiUzh/MDh9Tsg6Yf1p9a+52TZYIksbeSnlrvX7R
         C+4zweNvh3Kj2kOMOvhSTQaS7ds9EN5dQ02Jik6i1ftqNCmN9X0Dvn2SctosxHaH3E06
         0ufoJ9H9JpUJt4XxcNw6tTm1K/5NonwaJXGFnx9x8Kd4RwjkIh7oSUS+CZ1b+m3GeaOC
         UvSA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797281051; x=1797885851;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=TqUgymlCS3DVmkcLTh5mDArfPb4rrhB1ef/kHvae480=;
        b=HMImKEr0zUgP2Zm3E0biJ0GCj7XMLcOUVGR58EFgAEZBvREyqWo+xgkPR3vp78UewY
         d2HqD2ZMKUucMklWJwWYnaCnVtXVilFaY+SU7bI1aTkzVNJz1o299rZMQi85WqbPHke1
         xYIaDsi/GM+Vhn9L0sVWhHbHo9gsKJcvBcLsVig6lxD+4y5WN/StBp29l7iwwt9AY/ti
         OuoaNrOuqE5ak6aynhfR1N+7ukV3yfqJJkZwNq4MPQa286GfLK0WZ+5QDSA11f/JJZvZ
         ONXGdi8o2dXdomI05ZKrpZzQlk8mUuD5+QCUYQnysaUeysg3d4Ckz+l+K1MXXBGHKaH5
         nEOQ==
X-Forwarded-Encrypted: i=1; AL+hErHM3GlzrB7Wf7JQXP9rrVSYdLUNCpcnmwNIBE4B3phGqSsYogZTlCsOgiZG4+PLfkN96OYzQHzbKUP4@vger.kernel.org
X-Gm-Message-State: AB4q+uEP5sX6ExtHee6fd+o7m2UdByen7VV1VR3lY1Ud/8eWGfFSf6CA
	b0ZFexKZmQPv32CPL/+0RRpTXUvzT2EwhIRm+S4/SWBBU0YdXpXWDVjq0N+t/3YqFm4avxhUA4X
	S/SCVEMOl7+PWC73O+B/yzmNR7sp+tig=
X-Gm-Gg: AZFdTZeTET+myVhYcbrLNDitgK9xlTkAgShMkNx38ShssYEWmC6GdLGeC2ZTwsUgAce
	pVa+Jd4kLkP41vNhqGN/LHF6HnDfcS7qQEhQjr1a0atVbLA02upVYmXMOwOqHo/H6l1Ej4lwhoG
	oI+NTIE5v+it5YPM5GQfhV5mpOqd7MQ7pyRTVf+B8v/6obC8kc6wN2hjVmPsrsWA0LcHNPGxEF0
	Qq5js4BAV8FlbJkW7lKGWggYOarMlxhWnOn9DZrbmFFTwFPyDUJaDdj73E0YwupoM9yAbONakrb
	9evoU9SKZ588LyF+ni2Vb5S1FTzQ5YfVLZWvkwLWB1S6SOYIBVYjytzgTw9KorYViB32P+hA7W5
	ldGZBoYpbNBeDipgLbfqe1rlruY4h2CCzIxyr
X-Received: by 2002:a17:907:7f88:b0:c55:a2bc:f847 with SMTP id
 a640c23a62f3a-c564b01f8e8mr20223666b.0.1797281051315; Mon, 14 Dec 2026
 12:44:11 -0800 (PST)
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Mon, 14 Dec 2026 20:44:10 +0000
In-Reply-To: <5a7cf04f-170c-4bd2-8597-f4dbd1b17bc5@kernel.org>
References: <CAFvbL31N71EaUp8GLj8YLUyHAEstQvm8m-YkNdQ2=80cwxAR0g@mail.gmail.com>
 <5a7cf04f-170c-4bd2-8597-f4dbd1b17bc5@kernel.org>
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
Date: Mon, 14 Dec 2026 20:44:10 +0000
X-Gm-Features: Aa3M54pbPjX_g9PtZnc8tyxkK7CWKHunhimUHBuWge83WeY_Dr6gEl-b3MNfCZE
Message-ID: <CAFvbL30ERBFCh98LXnT6xMw_S82EZQOmMbgYMMj1yaBgV8F=6w@mail.gmail.com>
Subject: Re: [RFC PATCH] ACPI: x86: Override I2CD status on VAIO VJFE69F11X-B0321H
To: hansg@kernel.org
Cc: rafael@kernel.org, lenb@kernel.org, linux-acpi@vger.kernel.org, 
	linux-kernel@vger.kernel.org, heikki.krogerus@linux.intel.com
Content-Type: text/plain; charset="UTF-8"

Hi Hans,

Thank you for looking into this.

I've generated the requested acpidump. It is ready for upload to
Bugzilla #2597506.

An additional update: the touchpad also fails under Windows 11.

On Fedora 45, the existing out-of-tree DKMS workaround is now working
with the stock kernel 7.3.8-300.fc45.x86_64, Secure Boot enabled, an
enrolled DKMS signing key, and kernel lockdown in integrity mode. This
is separate from the RFC patch test.

I'm available to perform further tests if needed.

Regards,
Davi

On Mon, 14 Dec 2026 10:14:25 +0100, Hans de Goede <hansg@kernel.org> wrote:
> Hi,
>
> On 13-Dec-26 03:33, Davi wrote:
> > The VAIO VJFE69F11X-B0321H with BIOS V1.24.X reports the I2CD
> > controller as absent while its TPDD touchpad child reports present.
> > Without a platform controller, the in-tree I2C HID drivers cannot
> > register the touchpad.
> >
> > Hardware is Positivo Bahia - VAIO VJFE69F11X-B0321H, board VJFE69B,
> > Ryzen 7 5825U (AMD family/model 0x19/0x50), AMI V1.24.X dated
> > 2025-06-19.
> >
> > Static ACPI analysis found that I2CD._STA requires TSOS >= 0x70 and
> > IC3E == 1. TPDD._STA separately requires TPOS >= 0x60 and THPD == 3.
> > In the control boot, firmware status was 0 for I2CD, with no platform
> > node, while TPDD reported 15. The initial TSOS and IC3E values were
> > not measured.
> >
> > The physical A/B used the same Fedora-prepared 7.3.8 source and
> > identical resolved configuration, with different release suffixes
> > and local signing keys. The prepared command lines had no explicit
> > acpi_osi argument. Secure Boot remained disabled. Neither
> > amd_i2c_enable nor v4l2loopback was loaded. These were not official
> > Fedora-signed kernels.
> >
> > The control had no I2CD platform device or touchpad event node. With
> > the override, the I2CD DesignWare adapter, TPDD i2c_hid_acpi client
> > and hid-multitouch Mouse/Touchpad devices registered. A repeated
> > five-second input test on the 0911:5289 Touchpad node counted 0 bytes
> > hands-off and 30480 bytes during finger movement. An earlier run
> > counted 13680/21696 bytes and was inconclusive. I2CE/F remained absent.
> > These are photograph transcriptions and physical observations, not
> > raw logs; cropped paths have not been reconstructed.
> >
> > Override only I2CD on the tested CPU, product, board and BIOS
> > version/date. Retain the exact CPU, path and four DMI checks used in
> > the tested build. The candidate changes only the source comment
> > relative to that entry. It neither writes the firmware presence
> > fields nor explicitly invokes RSET, and leaves all children and
> > siblings to their existing methods. Successful enumeration does
> > allow the normal drivers and firmware power callbacks to operate.
> >
> > The A/B supports enumeration and touchpad activity, not which parent
> > firmware condition caused absence. Clicks, gestures, suspend/resume
> > and long-term stability remain untested. Secure Boot and EAC
> > eligibility have not been established.
> >
> > Link: https://bugzilla.redhat.com/show_bug.cgi?id=2597506
>
> Before we add a DMI quirk for this, can you attach an acpidump to
> the bugzilla please ?
>
> I wonder how TSOS gets set, note that is different for the TPOS
> TPDD._STA checks (according to your text).
>
> Regards,
>
> Hans
>
> > ---
> > Hello,
> >
> > Tool-use disclosure: AI coding assistants GPT-6.3 Astra and GPT-6.1 Sol
> > assisted with ACPI source analysis, the narrowly matched quirk, test
> > automation and this message. GPT-6.3 Astra played a fundamental role
> > in developing the fix and preparing and validating the experiments;
> > GPT-6.1 Sol assisted with subsequent review and submission preparation.
> > The requests were to diagnose native touchpad enumeration, minimize
> > the workaround to I2CD and check it against kernel source and A/B
> > evidence. I performed the physical tests reported above. Automated
> > checks covered patch application, style and laboratory boot.
> >
> > This is an RFC for early guidance, not a request for stable inclusion.
> > No Signed-off-by or Tested-by tag is asserted in this review draft.
> > A genuine contributor DCO sign-off is still needed before a
> > merge-ready submission.
> >
> > Are override_status_ids and this conservative match appropriate?
> > Would you require a different way to constrain the quirk or specific
> > PM tests before considering it? The four DMI slots are occupied by
> > product, board, BIOS version and date; there is no additional vendor
> > check. I have not generalized it to other BIOS revisions.
> >
> > The Fedora bug also requests an early officially signed test build
> > while upstream review proceeds. VAIO has been asked for firmware
> > guidance; no firmware correction is confirmed.
> >
> > Patch application was checked against mainline commit
> > 239844758791b9204d574c61f67b87e9a08c6b43. That mainline revision has
> > not been built or physically tested. The patch also applies to the
> > exact Fedora source used for the A/B.
> >
> > The original patch is attached to preserve its whitespace and formatting
> > for this preliminary review.
> >
> > Thank you,
> > Davi Azevedo Pessanha
