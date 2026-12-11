Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797018740;
	b=Qt2RHd7lwbFryuxdvHcea7AkLAL79qNXh53plFZzOW2+YLwVAuZT+oSW4OLfWQJAIyYo
	 fDSkEb0xO9snLF/CWvOooAS8U31KNjGb86QGECk0S2Z0XixiaSpy++xTkHrhO53kOCAZr
	 TZNTz4Rxdmk9L8Z3jE04P4pUtLbSh6qrosQQPVg2/+RhM3f9Yz/hWnmsA8Zy6Tc2qYSbR
	 +Xlotn8gk5vk3/UeqXvERGNAMEpUWh8azQ+/d4xj8QRCH0Iq5Pcxgrtf54ilH+0nBVY5+
	 kbtQdDmW/foDnaMwYyXsNkXYqqCIT19HJy2hVSMuJoyiN5lXU4K0NM6s+i4RA7mDNXA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797018740;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=bHrxEVmVM1Zowfw71OQfhgf69lROW+GPaSxXB50xOAM=;
	b=I8w3PSO72FaorEuo5W/icAvsXG2TeUUf25jn8RdIk88oPr0FIbQni8BQklz05ZEKrLJN
	 ztzbvbmFQhG3yORu+zs2pWFspb7VEDQ4F7NWwOt+SDhiY68nz4wkx09aKxV/Gn+Z4JbMZ
	 Uw1LvFkL6t2AgTyMOtwcAAVx/X9lw92eMzoeV6p6VP9A8h5VrbDVs/+4a43r7g2cIwhr5
	 5OaMzUD6fwrGJHysqiKSwu/P38Mu7eOhCQAMczakxjRWVCZG/5lP/Pcr5wn5DZ2f8m3Zi
	 +F9qmRcWVjbUI2J33EjvO7ip5cwCraclmDDfwLO6Z3Fw3vTeudjkaE4WGBXiNDP6bEg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ebFDL3HV;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3D691606A31A
	for <linux-acpi@vger.kernel.org>; Fri, 11 Dec 2026 19:52:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ebFDL3HV
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1786E1F01562
	for <linux-acpi@vger.kernel.org>; Fri, 11 Dec 2026 19:52:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797018740;
	bh=bHrxEVmVM1Zowfw71OQfhgf69lROW+GPaSxXB50xOAM=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=ebFDL3HV0E4TOV/cnpRIROM5v4Rtu1XQftw/VShPiQMEYVDi+W4m2ZGtizLNE2i9R
	 uSRTCWT+TJsCkZ5fLtH0P6wFxGOQE8Pn6KGANSzQg5qzCv2txx/R3IlbKt0FRAZomo
	 bJFsCA7QRYlsh+Q+6WXckDv0kpECVsuy6sHUKPl13Z47s/5uktjxxV7oAn30IPMeUR
	 zQvgTMJdv2XhRKZci7smz+f75gs2QuKRNkJ+1d6j872SQHtuRLlcbqg8TNJmnag2p5
	 hkhpkPtUxQZIkl39p52jq/6FXfMUaj/ssRiaSqUn2DFkuS9xdhp486JEhRjR1wdTrQ
	 Csi0vdsuo/dnQ==
Received: by mail-lf1-f44.google.com with SMTP id 2adb3069b0e04-5c39cf38c31so880338e87.3
        for <linux-acpi@vger.kernel.org>; Fri, 11 Dec 2026 11:52:20 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErHtbSSCDCi2ABOjrLXpTGBlrWZVzTuBPmAOHIVFfQ9trYcNJjEDkF1zCzaJZNGlb479jeohldU/SV/b@vger.kernel.org
X-Gm-Message-State: AB4q+uFS7saubnpS3m8BaLF9onsNNybyRkMUSqoxADD0VHfR3T2Tr6ME
	/UvpfvdMwsw/CCjA9YxSxcjJ3UXVvry4xFbvgiJTEkvtTfpTURv+jwRPoa6+sllcYKdzy48Xzlg
	7+ZRWO5OUrLjkAKCBNeMS7GiZggX8xsc=
X-Received: by 2002:a05:6512:108a:b0:5c1:4f6f:564c with SMTP id
 2adb3069b0e04-5c5055a6938mr876839e87.39.1797018738599; Fri, 11 Dec 2026
 11:52:18 -0800 (PST)
X-Mailing-List: linux-acpi@vger.kernel.org
List-Id: <linux-acpi.vger.kernel.org>
List-Post: <mailto:linux-acpi@vger.kernel.org>
List-Help: <mailto:linux-acpi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-acpi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-acpi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-acpi+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261210040311.46742-1-abhishektamboli9@gmail.com>
In-Reply-To: <20261210040311.46742-1-abhishektamboli9@gmail.com>
From: "Rafael J. Wysocki (Intel)" <rafael@kernel.org>
Date: Fri, 11 Dec 2026 20:52:05 +0100
X-Gmail-Original-Message-ID: <CAJZ5v0jswfueem=8s9ex9C8P0co3jCfQgGBu5e5w52EngW3oOg@mail.gmail.com>
X-Gm-Features: Aa3M54pE-t5WRewW97Lj6ubKh68wJsJqd1sECUU0d62kaOcHG9GI21AlRMdshDk
Message-ID: <CAJZ5v0jswfueem=8s9ex9C8P0co3jCfQgGBu5e5w52EngW3oOg@mail.gmail.com>
Subject: Re: [PATCH] ACPI: EC: Add quirk for the HP Pavilion Gaming 15-dk0xxx
To: Abhishek Tamboli <abhishektamboli9@gmail.com>
Cc: rafael@kernel.org, lenb@kernel.org, linux-acpi@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 10, 2026 at 5:03=E2=80=AFAM Abhishek Tamboli
<abhishektamboli9@gmail.com> wrote:
>
> Add a GPE quirk entry for the HP Pavilion Gaming Laptop
> 15-dk0xxx.
>
> This fixes the brightness keys, lid and AC adapter events.
>
> Link: https://bugzilla.kernel.org/show_bug.cgi?id=3D222408
>
> Signed-off-by: Abhishek Tamboli <abhishektamboli9@gmail.com>
> ---
>  drivers/acpi/ec.c | 11 +++++++++++
>  1 file changed, 11 insertions(+)
>
> diff --git a/drivers/acpi/ec.c b/drivers/acpi/ec.c
> index db24a9a252a8..4a296b037d36 100644
> --- a/drivers/acpi/ec.c
> +++ b/drivers/acpi/ec.c
> @@ -1997,6 +1997,17 @@ static const struct dmi_system_id ec_dmi_table[] _=
_initconst =3D {
>                         DMI_MATCH(DMI_PRODUCT_NAME, "HP Pavilion Gaming L=
aptop 15-dk1xxx"),
>                 },
>         },
> +       {
> +               /*
> +                * HP Pavilion Gaming Laptop 15-dk0xxx
> +                * https://bugzilla.kernel.org/show_bug.cgi?id=3D222408
> +                */
> +               .callback =3D ec_honor_dsdt_gpe,
> +               .matches =3D {
> +                       DMI_MATCH(DMI_SYS_VENDOR, "HP"),
> +                       DMI_MATCH(DMI_PRODUCT_NAME, "HP Pavilion Gaming L=
aptop 15-dk0xxx"),
> +               },
> +       },
>         {
>                 /*
>                  * HP 250 G7 Notebook PC
> --

Applied as 7.5 material, thanks!
