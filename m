Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797017382;
	b=uAAGxTIrNaGxiPYwWrWT2I1avDKx36eeWKd43QOpPUyZwijFJWv0l1zFQ51f8047H5ss
	 3FYohV+sUa4U6S/lMiG6HhOuJVUX23QpoB758CgOW1LOVuw6LOj1xyDY+hckZjmnkkbKb
	 WIFnlfiuBnMjarchDw9sfnChuJV5LCqzM93i6DNygCLh9e6D3T/XAiHFP3EU32YiJU72Z
	 q4V+5dbqsmmE9fUvHcP27LDzta5vjsvauaxd56A+IlHCxY8Vdbe1WtPIUGGrAWHLW4rFV
	 l0korLoG1pBStvGuYxoqtA+WnO6rQAhYL4jOQriUfuAmhY+8RWV2jPoagNxE03hPegw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797017382;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=P+E/Rr+D3kQ0KLafoq2M8gNaWQrLvQzf5OKuex1sfg0=;
	b=HPn+5WLw3joAGfWcVafxCeqHCb/HCV/mx1sI6rPPMhDc3VWROVGAESoubp2RgyQhT+eC
	 cC0Y3A4UHOHnPsdjgkS7gloVynbAc+ZCH7JW204Xs7vFnsos7DnwuEX0mJKTk6AZMCmNu
	 EW9v4HBZUViuTR+29zZCq0tV/olyvrQduLqIfJfK9UMzn7WmWk01lCX+YcMlW9Z1F1Vlp
	 dLaoTDMr30AXmARh6L7f7U09eUfdEptSrwTzbH6Jmqs8Jq2KHGshaUmPaZ5M9MMLNPaH/
	 gjaP/di8W9rd3gNDjzrs0mX8ebq99bIWmQ5paJ5wICxZDP0e+gFDE20xYSXl7Oul3gA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TMoNhsRN;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 39FCE606A31A
	for <linux-acpi@vger.kernel.org>; Fri, 11 Dec 2026 19:29:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TMoNhsRN
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D583C1F01567
	for <linux-acpi@vger.kernel.org>; Fri, 11 Dec 2026 19:29:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797017381;
	bh=P+E/Rr+D3kQ0KLafoq2M8gNaWQrLvQzf5OKuex1sfg0=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=TMoNhsRN0zGkNaU7Sc2ZuD1XDCd90+uTjcyADAFAlME15PCpsfc8z8Pa/0bbAsSP9
	 gU8qH9N6cK3JJelVfLBy4wMjae0lHdzWXojKnDkBF92nGmGZi7QRY601E2thgNm11d
	 Ftm08P4WS9GITiJ23iPRHkqBTN3f29pViRFN5iwkMp43lDYKIT3PA+eoMhaxJDVERe
	 wMmbGHxQeM31IvRGXAl/jwlmfhroW7odIMpEiRxefu07OfUdX+XqX8CG745bBIuBFz
	 NdLAPK+fzf1qh53OX8tD2xAZROFqNWJYw2RvV/uoHGlhOjNKi3Y9Eg3q1EOuf+l137
	 B0UhQXHYgbMFQ==
Received: by mail-lf1-f47.google.com with SMTP id 2adb3069b0e04-5c3a8c2268eso910467e87.0
        for <linux-acpi@vger.kernel.org>; Fri, 11 Dec 2026 11:29:41 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErHQOuRlhTBmhhHJPTRosfxSh3K4rpxRGGEU8L1GBh5Kpr+lZDxTNrc04yrp0Gfr2UOUS2wKwhpc6OZX@vger.kernel.org
X-Gm-Message-State: AB4q+uEvEphUqILmIQePYlC3yeOE+qn8PRzTAXvUcP/Kwm4DYN4Rxk1p
	gSjzROpPZvynKTvC6ywpftCsDRTbSBMoWIY7gGsO1NzaDm5kbDyUTZpNwgSxIclomsnCmQ2Go9K
	bPbdjFRhYuQzIGrxSFNR2vPVEY3/JTPs=
X-Received: by 2002:a05:6512:a8d:b0:5c3:282d:4ee7 with SMTP id
 2adb3069b0e04-5c50551ee30mr843478e87.25.1797017380279; Fri, 11 Dec 2026
 11:29:40 -0800 (PST)
X-Mailing-List: linux-acpi@vger.kernel.org
List-Id: <linux-acpi.vger.kernel.org>
List-Post: <mailto:linux-acpi@vger.kernel.org>
List-Help: <mailto:linux-acpi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-acpi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-acpi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-acpi+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261208133802.3423627-2-u.kleine-koenig@baylibre.com>
In-Reply-To: <20261208133802.3423627-2-u.kleine-koenig@baylibre.com>
From: "Rafael J. Wysocki (Intel)" <rafael@kernel.org>
Date: Fri, 11 Dec 2026 20:29:26 +0100
X-Gmail-Original-Message-ID: <CAJZ5v0htXitqecUeHwayudzy_Ub_hNjUeb6YcSsY5d4kCOWVHQ@mail.gmail.com>
X-Gm-Features: Aa3M54oOSX5GEeP43Bv9rqTJhrCNoqhsY0dpasmF_fzGnjIbaa2LoLOvo11aC4Y
Message-ID: <CAJZ5v0htXitqecUeHwayudzy_Ub_hNjUeb6YcSsY5d4kCOWVHQ@mail.gmail.com>
Subject: Re: [PATCH v2] pnp: Documentation improvements
To: =?UTF-8?Q?Uwe_Kleine=2DK=C3=B6nig?= <u.kleine-koenig@baylibre.com>
Cc: "Rafael J. Wysocki" <rafael@kernel.org>, Jonathan Corbet <corbet@lwn.net>, 
	Shuah Khan <skhan@linuxfoundation.org>, Randy Dunlap <rdunlap@infradead.org>, 
	linux-doc@vger.kernel.org, linux-acpi@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 8, 2026 at 2:38=E2=80=AFPM Uwe Kleine-K=C3=B6nig
<u.kleine-koenig@baylibre.com> wrote:
>
> From: Uwe Kleine-K=C3=B6nig (The Capable Hub) <u.kleine-koenig@baylibre.c=
om>
>
>  - Consistently use named initializers and simplify sentinel
>  - Skip assignment to .driver_data if all are 0
>  - Use consistent spacing to match Linux coding style
>  - Fix prototype of probe function
>  - s/pnp_id/pnp_device_id/
>  - Drop non-existing .card_id_table and the respective pnp_card_table[]
>
> Reviewed-by: Randy Dunlap <rdunlap@infradead.org>
> Signed-off-by: Uwe Kleine-K=C3=B6nig <u.kleine-koenig@baylibre.com>
> ---
> Hello,
>
> there was feedback by Sashiko[1] on v1[2]. I understood the part
>
> > Should the pnp_card_table[] example in step 1 also be dropped now that
> > card_id and .card_id_table are removed from steps 2 and 3?
>
> mostly (not sure what the steps refer to), and that's what changed since
> v1 (i.e. pnp_card_table[] was dropped) but I fail to understand

No worries.

Applied as 7.5 material, thanks!

> > PnP card matching in include/linux/pnp.h uses struct pnp_card_driver
> > and struct pnp_card_device_id rather than struct pnp_driver and struct
> > pnp_device_id.
>
> . There are still drivers using pnp_driver, so I guess keeping that is
> fine?! And if not I'd let the improvement do someone else who has
> expertise on PNP.
>
> Best regards
> Uwe
>
> [1] https://sashiko.dev/#/patchset/20261123120920.2569882-2-u.kleine-koen=
ig%40baylibre.com
> [2] https://lore.kernel.org/all/20261123120920.2569882-2-u.kleine-koenig@=
baylibre.com
>
>  Documentation/admin-guide/pnp.rst | 24 +++++++-----------------
>  1 file changed, 7 insertions(+), 17 deletions(-)
>
> diff --git a/Documentation/admin-guide/pnp.rst b/Documentation/admin-guid=
e/pnp.rst
> index 24d80e3eb309..476306ee7369 100644
> --- a/Documentation/admin-guide/pnp.rst
> +++ b/Documentation/admin-guide/pnp.rst
> @@ -203,12 +203,12 @@ The New Way
>
>     ex::
>
> -       static const struct pnp_id pnp_dev_table[] =3D {
> +       static const struct pnp_device_id pnp_dev_table[] =3D {
>                 /* Standard LPT Printer Port */
> -               {.id =3D "PNP0400", .driver_data =3D 0},
> +               { .id =3D "PNP0400" },
>                 /* ECP Printer Port */
> -               {.id =3D "PNP0401", .driver_data =3D 0},
> -               {.id =3D ""}
> +               { .id =3D "PNP0401" },
> +               { }
>         };
>
>     Please note that the character 'X' can be used as a wild card in the =
function
> @@ -217,15 +217,7 @@ The New Way
>     ex::
>
>         /* Unknown PnP modems */
> -       {       "PNPCXXX",              UNKNOWN_DEV     },
> -
> -   Supported PnP card IDs can optionally be defined.
> -   ex::
> -
> -       static const struct pnp_id pnp_card_table[] =3D {
> -               {       "ANYDEVS",              0       },
> -               {       "",                     0       }
> -       };
> +       { .id =3D "PNPCXXX", .driver_data =3D UNKNOWN_DEV },
>
>  2. Optionally define probe and remove functions.  It may make sense not =
to
>     define these functions if the driver already has a reliable method of=
 detecting
> @@ -234,14 +226,13 @@ The New Way
>     ex::
>
>         static int
> -       serial_pnp_probe(struct pnp_dev * dev, const struct pnp_id *card_=
id, const
> -                       struct pnp_id *dev_id)
> +       serial_pnp_probe(struct pnp_dev *dev, const struct pnp_device_id =
*dev_id)
>         {
>         . . .
>
>     ex::
>
> -       static void serial_pnp_remove(struct pnp_dev * dev)
> +       static void serial_pnp_remove(struct pnp_dev *dev)
>         {
>         . . .
>
> @@ -253,7 +244,6 @@ The New Way
>
>         static struct pnp_driver serial_pnp_driver =3D {
>                 .name           =3D "serial",
> -               .card_id_table  =3D pnp_card_table,
>                 .id_table       =3D pnp_dev_table,
>                 .probe          =3D serial_pnp_probe,
>                 .remove         =3D serial_pnp_remove,
>
> base-commit: 29beb21c21ada7207692b2d69fc58dcd15dab6e9
> --
> 2.56.0.rc1
>
>
