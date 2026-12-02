Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796238849;
	b=UBjr2IJ04t9xKeU99K7/x0lz3mKrQWzhps662vw/ngJVVaGptn2HKJmBwAv8ZQIlRL34
	 sStYL2HTrVhEhcv1MhmwtFFsmNxZ/cWH3cfvwD+DAeaDKg93Ju8Y9ACgoqupN2MGwRLzL
	 tqZlwaxAoDyKKQDjQY2H+FkE8jIIHSukcfI0C8DDhwtq6m6iyE5dyMuH+2HpzXBNkA2rQ
	 BfNoyeOGmUJ0hpWVg+j8PMopexhcyixgkWn/vsO6w/d/n8nX5HNXHp6WeDTY4yknQrZu5
	 kjrj+UttkxSf6qAcaVG+zwehGxyqg+whFpaJK9mcCl6tmwWCHap/HoZdyMP9peCTE3A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796238849;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=ytNje5twMYQDP5QYosRffjPhj6YIg9QgHDArNARcPpQ=;
	b=za48F4Qaw5wYHplLD4YERG+16Loek/7MYjVrlFQ86VCbil8XBl51eKbprRuebboezoZa
	 eBicoi9yBq+DSEGTlAqx+i8ZgQIjiGNzJqKRPg7piiOiVECC665yJ7vMVYWTzBzDnPHox
	 pC7rQSyMW/DD/z3ODLNlj0r6USTG1iy92B0Q0arKKiIiwKt2umhBri7p0wT0CMX4FyUzF
	 7fz0nWWBlAFhxRHNrycKHSuj/FTBRGdb8sKKfNutEo1LfojtNYD9xolxA+nu/FZ2Mfb+a
	 d3/eKX4XnbuuBYiaX4WzIXN8Jv2dw3GW5fXPE4TCrC4jitIqG9LZ4j5VBfgarMVK2Ag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="al73/WWI";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9F3A8606A32C
	for <linux-acpi@vger.kernel.org>; Wed,  2 Dec 2026 19:14:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=al73/WWI
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4108A1F0089A
	for <linux-acpi@vger.kernel.org>; Wed,  2 Dec 2026 19:14:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796238849;
	bh=ytNje5twMYQDP5QYosRffjPhj6YIg9QgHDArNARcPpQ=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=al73/WWI/S3IVXlFFwqW56zZnOg/tErfQHB37pvQYkLi7lL9i1L9V3jTsq7Tw7n7V
	 /6/OiAGvk3/nqGGsc5M5B85LdXbZZt8WKEuKymZqhz/mzlkHvIy+vNuv3rctJpk0sj
	 9BCAQmG/uCy2EzOxjA3Z2QNgkMwAm2LhD/aRv2EhlKZsizLRRiaPBJnImTlgin6RcZ
	 nDtk5cJHHxhUl1ttwgotMMoG+aAc4xoihQBlvKO2LX11zRIy+dUUaoE/jeJSeunabZ
	 NTwTvlXAIjIVHp2trkSNVN4A0/1XLl5LVckLUO47HhykioYYqA3vadGJ/1QR8qFxF1
	 KMrerXWpegSzg==
Received: by mail-lf1-f49.google.com with SMTP id 2adb3069b0e04-5c344258d79so132232e87.0
        for <linux-acpi@vger.kernel.org>; Wed, 02 Dec 2026 11:14:09 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErHU8DqxN4IFfonoMvX2gl7xZs681phJqLWfeRNAOcPT6AeFKlwCN8T4vOrTsJB8S5f98xu7Ny8LO6oR@vger.kernel.org
X-Gm-Message-State: APuU4Z9MalcCuDEq5Pu4u7WTBG8eQbzm0dfI1LiahmMuSBw3X/tDeASB
	edwp43BP/YxMpbOl2L9oOufl4oRtAYVk8HcS7/P8aaqggX/jwHIEUg6cwpLt94trd3oIW+lgPHC
	nJUD4d1aOrEPwEgRjdxtVrxlkNvLJffQ=
X-Received: by 2002:a05:6512:85c6:10b0:5c3:182f:bac5 with SMTP id
 2adb3069b0e04-5c3182fbd1fmr5102611e87.0.1796238847720; Wed, 02 Dec 2026
 11:14:07 -0800 (PST)
X-Mailing-List: linux-acpi@vger.kernel.org
List-Id: <linux-acpi.vger.kernel.org>
List-Post: <mailto:linux-acpi@vger.kernel.org>
List-Help: <mailto:linux-acpi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-acpi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-acpi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-acpi+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261123-acpi-mechrevo-gm6xg0x-v1-1-8ad76455267e@gmail.com>
In-Reply-To: <20261123-acpi-mechrevo-gm6xg0x-v1-1-8ad76455267e@gmail.com>
From: "Rafael J. Wysocki (Intel)" <rafael@kernel.org>
Date: Wed, 2 Dec 2026 20:13:51 +0100
X-Gmail-Original-Message-ID: <CAJZ5v0h3ODz8=JEaG_Ah5-DvLnN4BpoQGZcFNJBR4Ez50_ffVw@mail.gmail.com>
X-Gm-Features: Aa3M54oRG08FrzfXaf-c88ec1-k6PNk4z9hpp6ZgVpta82S88ymSVLykZVl_H2E
Message-ID: <CAJZ5v0h3ODz8=JEaG_Ah5-DvLnN4BpoQGZcFNJBR4Ez50_ffVw@mail.gmail.com>
Subject: Re: [PATCH] ACPI: resource: Do IRQ override on MECHREVO GM6XG0X
To: cagedbird043@gmail.com
Cc: "Rafael J. Wysocki" <rafael@kernel.org>, Len Brown <lenb@kernel.org>, 
	Mario Limonciello <mario.limonciello@amd.com>, Chuanhong Guo <gch981213@gmail.com>, 
	linux-acpi@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Nov 23, 2026 at 8:52=E2=80=AFAM Xiuqi Xu via B4 Relay
<devnull+cagedbird043.gmail.com@kernel.org> wrote:
>
> From: Xiuqi Xu <cagedbird043@gmail.com>
>
> The MECHREVO Jiaolong16S Series laptop (board name GM6XG0X) has the
> same problem as the Jiaolong17KS (GM7XG0M) already listed: the DSDT
> describes the keyboard IRQ as Edge, ActiveLow, Shared, so the internal
> keyboard does not work.
>
> Add it to irq1_edge_low_force_override[] to make the internal keyboard
> work.
>
> Tested on a GM6XG0X (AMD Ryzen 7 7840H, BIOS N.1.24MRO14) with a DSDT
> override that changes the PS2K IRQ descriptor to Edge, ActiveHigh, which
> is what this override does. The keyboard works with no other kernel
> parameters.
>
> Fixes: 9946e39fe8d0 ("ACPI: resource: skip IRQ override on AMD Zen platfo=
rms")
> Cc: stable@vger.kernel.org
> Signed-off-by: Xiuqi Xu <cagedbird043@gmail.com>
> ---
> I used an AI assistant to find that this board was missing from the list
> and to draft this commit message. I have reviewed the change and the
> message.
> ---
>  drivers/acpi/resource.c | 6 ++++++
>  1 file changed, 6 insertions(+)
>
> diff --git a/drivers/acpi/resource.c b/drivers/acpi/resource.c
> index 56df4599d360..144173f2c272 100644
> --- a/drivers/acpi/resource.c
> +++ b/drivers/acpi/resource.c
> @@ -553,6 +553,12 @@ static const struct dmi_system_id irq1_edge_low_forc=
e_override[] =3D {
>                         DMI_MATCH(DMI_BOARD_NAME, "GM7XG0M"),
>                 },
>         },
> +       {
> +               /* MECHREVO Jiaolong16S Series GM6XG0X */
> +               .matches =3D {
> +                       DMI_MATCH(DMI_BOARD_NAME, "GM6XG0X"),
> +               },
> +       },
>         {
>                 /* XMG APEX 17 (M23) */
>                 .matches =3D {
>
> ---

Applied as 7.5 material, thanks!
