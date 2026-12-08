Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796757938;
	b=5PPuRijxctDN3P6DEvQiq+8/ZIxUAswuRZQ0PrPm4lVjsPpm3/95Sojtr6mIMsYj4ZhF
	 NNPBw0Fg53Fm/krI4aHudn4rah1MROJqxeqLTAo/jbx37HGddI04KTVpHkj7gLI83+MuA
	 bCwTFEjKXyO1H9Z3XVY2D84JsZyQ/RnOeFykCWTOqIu/HeSDF6L4vKXSPTlx7o9DSpVsy
	 4bp/RO/LyVIwdUu37DfpUTaIqPhq/WcX7+g8NOmaoLoYLgycyfDQny+NHhT2sXa5VtNSg
	 Vse5ElPPkXeLoDw8KNUTQPgYPOgUh396NDGFguXJWvTWCmKJfWFIl2KKgGvrGiUPung==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796757938;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=NZ0mDOpBXvBuwcTQckYPwAVzvWP+fdzMdZOo1dtbSS0=;
	b=vcTiA4PGXcy25dB2umuvzMWljzNJrnBu7dASeKvro9Iy02+PAhdq10W6Ar0rqaMQCRw7
	 +bKIs9bjFiO6bCwXtqd+1o8oIVfGrMzPJ5f1TQ/0x+E72ynX2R8RgCOR+9YmOdbugvzRZ
	 n8wigm5xQh2S9v6ihekhuxa/K5jDTUqyKExphpLR1Vuhuz0vlhqswPoSx5LjWTX6snxn+
	 hR0tFjdbzePLw/h8yZh3gjjfoMuEML13Mqk6Miy4JMqoKhtFQu6/CeMPc3YtPLgXfiPDa
	 lZvEf2kTEwo0QijUbij04JKjHyzwwLfP1xlCrOnawHIEs58Xh1JP5LWrJSv/ZtJzpsg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mYZ0wgG7;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 74064606A682
	for <linux-acpi@vger.kernel.org>; Tue,  8 Dec 2026 19:25:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mYZ0wgG7
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 510881F00A1B
	for <linux-acpi@vger.kernel.org>; Tue,  8 Dec 2026 19:25:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796757938;
	bh=NZ0mDOpBXvBuwcTQckYPwAVzvWP+fdzMdZOo1dtbSS0=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=mYZ0wgG7AmGm+O4TPdyH4/125do1jqPCeEKGiRdv+cT1Fq77w/FcHKhkL+53uE+YL
	 2ZnFkEEA+70m0wlxlGmhfWCLbGrdRrFrnwNI69ZVIamczAbUZFJHm3mQjWSWwSh7Vb
	 rvEdMgRHUS0+KTnOoGxj3kjb0vzwmH8+6WwjpTORZYjp74HSWLNJkhkYpp97WAuOm5
	 mkwzasNkEMXTB6QXM/5ob9R7mY+wMI3gR6rq6ZdUEYwcysx6AWbhX1XmBMaislIbxO
	 4+jl77YApF4cvIp6GiVBqLWvQ7AQ09rOI3cRKxlUgqm1h6wZ2E7qJli8Bj/V36fIXZ
	 HWX2nocsZgM+Q==
Received: by mail-lf1-f41.google.com with SMTP id 2adb3069b0e04-5be4fea434bso1114331e87.1
        for <linux-acpi@vger.kernel.org>; Tue, 08 Dec 2026 11:25:38 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErH6f9YWR5LfX7izPqSruSJOq9nUlL+LHXMgqEoLQ7C/k/QhJcF1I7G3JQ9GwUqqa5QdmylH9ty0i3p0@vger.kernel.org
X-Gm-Message-State: AB4q+uEDlJ4/X+pWaD30CJXyXx32MaRvJkpZ5+JxI5UuR934jb+OA6nm
	9/cXdkZUup7hiq6dQgbTWI/1OcE2eZeNSE9JCdiT12gG2tTmPyDOHoDQBcWslMlwVuHJSfhvhIJ
	CdHPlCOmFZAsWu1RLLu4injTbPVbWcUU=
X-Received: by 2002:a05:6512:3e1e:b0:5c3:17b2:e3ab with SMTP id
 2adb3069b0e04-5c3b4bec793mr60615e87.5.1796757936796; Tue, 08 Dec 2026
 11:25:36 -0800 (PST)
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
 <CAJZ5v0jjfPcZX18rU=kqQZFAHqa7GFQBJpjn6w3T5UOyBYY4Ew@mail.gmail.com> <CAC0=j07nyMQudxDCwgZMMNrwaOUHsx+DMbPqSprACTY8zcTK+g@mail.gmail.com>
In-Reply-To: <CAC0=j07nyMQudxDCwgZMMNrwaOUHsx+DMbPqSprACTY8zcTK+g@mail.gmail.com>
From: "Rafael J. Wysocki (Intel)" <rafael@kernel.org>
Date: Tue, 8 Dec 2026 20:25:24 +0100
X-Gmail-Original-Message-ID: <CAJZ5v0iZKeRPogmZZs=JHEF1kzneDmp25Wd92Q-30ML+aGSnFQ@mail.gmail.com>
X-Gm-Features: Aa3M54pT1D8yv73mq1QMKZ8tmEnKkV5GGDexIRZ-mU2emKT5bMNE1741Wd8fvB4
Message-ID: <CAJZ5v0iZKeRPogmZZs=JHEF1kzneDmp25Wd92Q-30ML+aGSnFQ@mail.gmail.com>
Subject: Re: [REGRESSION] 6.f12.119+: USB-A ports on ThinkPad T480 lose power,
 EC.PUBS power resource left off
To: R H <rhaag71@gmail.com>
Cc: "Rafael J. Wysocki (Intel)" <rafael@kernel.org>, christian.poetzsch@kernkonzept.com, 
	linux-acpi@vger.kernel.org, linux-usb@vger.kernel.org, 
	regressions@lists.linux.dev, stable@vger.kernel.org, 
	Sasha Levin <sashal@kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 8, 2026 at 6:23=E2=80=AFPM R H <rhaag71@gmail.com> wrote:
>
> Hi Rafael,
>
> I collected the requested diagnostic log on the ThinkPad T470p running
> 6.12.121+deb13-amd64 with the following kernel parameters:
>
> dyndbg=3D"file device_pm.c +p; file glue.c +p" log_buf_len=3D16M
>
> I verified that dynamic debugging was enabled for both source files
> through /proc/dynamic_debug/control.
>
> Additional testing produced the following results:
>
> - Boot on AC power: external USB nonfunctional.
> - Disconnect AC power: no change.
> - Warm reboot on battery power: external USB nonfunctional.
> - Connect AC adapter with USB flash drive inserted: no change.
> - Disconnect AC adapter again: no change.
>
> Both USB root hubs and the internal USB devices remain visible
> throughout testing. External devices fail to enumerate, and an
> external LaCie drive shows no indication of receiving power.
>
> Unlike the reported T480 behavior, the failure is present immediately
> following a battery-powered warm reboot on this T470p. I have not yet
> tested a completely cold boot on battery power.
>
> The attached compressed dmesg log contains the complete boot log with
> the requested debugging enabled, along with test markers identifying
> the AC power transitions and USB tests.
>
> External USB functionality is restored when booting kernel 6.12.118.
>
> Please let me know if additional diagnostics or patch testing would be he=
lpful.

Thanks for the information!

I think I understand the problem, please see:

https://lore.kernel.org/linux-acpi/CAJZ5v0jWJev99c7XEZfJ9owsLdaPAfKGsqfCaRw=
7ptF=3De1zyFQ@mail.gmail.com/

and my recommendation is to drop the problematic commits from 6.12.y
because they turn out to depend on other changes not present there.

Thanks!
