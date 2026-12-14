Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797282450;
	b=WeAgE8hBR4MmvhrNe3vUP3tUceFE8Za3OwNqZsoW8SI2l3nlW6VRIsqH3NEbUsb5RY0E
	 CNZowvhStsT4/2sQpqYEGvP4E1zflmgW0/bPK5o01NXX0QnPObbXGaJBdhdgojv3zXUFo
	 oT2LYW0XSTguy+SSYStFpcKtfc5ZmbW2/ckC2WrpwWSIAOSqgB+DPkl3Og85Zshkf/ajh
	 7qC2DmCH+nnpnJXAfW6bterk6xp/yDNfpbu0XcETXnF5COEMzGE2SFJ5jIT0Bk+WQmjUv
	 RVbxhnAGQ9qUGXeyLRsJKOHfltd0IpeeUnsyXDdHQXgGaIyzwZDJUT43BleiiOAwIPw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797282450;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=7qQyK5SM1MQ7ARlLyqs3vICf5coMwPD208EAQrUkFqk=;
	b=SbJjoFMOg15XD87t2zD0fbb+u6vTnMpti6kyKHJwI5pyn/u1zVH8SkoF6ZnXNBPeqaxq
	 Wm/PF1K/YcxVIoLJWa3x8Yv0/9Yu/PEIiOm7XeUK4WZX1YJNlwUneMV7raZlf/EtRxmtk
	 XNf8qXrq25sxr8XmJnw+ZJfVgT3on+3cAtd8FZDmp47TfqMURWlU/0kA3LO/I1rfnMmzD
	 U00vRmlsM9WqHwIY+c5mdm/Tw6j2vcAcaoK2aknSY1rdbAv7OutHVJxGMLgOXzyy78b8u
	 PCo5HD7EadytY6SQVejBD8yEPZXoUmLb4bwlVn1VtHG3dnW4pksOTIcXCaSODAe4VZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ByR90QVr;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 97925606A31F
	for <linux-acpi@vger.kernel.org>; Mon, 14 Dec 2026 21:07:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ByR90QVr
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 612F81F01564
	for <linux-acpi@vger.kernel.org>; Mon, 14 Dec 2026 21:07:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797282450;
	bh=7qQyK5SM1MQ7ARlLyqs3vICf5coMwPD208EAQrUkFqk=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=ByR90QVr4EofHKy87GskWyGEkT+VaLfSI+C+ifyfsMQgimeqhUpY3f8nbWzgHdPkO
	 9SWUlZMTz+u9YPAxtDy9kEdDxwDY8bxU+4XzNFMsDnreVeapQb8nclchYgWslMn6yd
	 y4CpNwx7htD6P11XoWaAlFECv8KHylZc9mcm1NKtQo4un9sV3w3uFM6PPkQ1pDDRf3
	 ZVr8g5C6P69NZgbH4ncbh+gWpMYAMCmfLxKVchgh6SKBLCLnsnmkV+EfNWL0V9UcDY
	 vms4elQMb38ELxxkmrLE2FHBh0kFsev5rqKwA/aaNMjqDszyo7K1wgek/q56YwqKtq
	 jVqTWRVGNdTSQ==
Received: by mail-lf1-f44.google.com with SMTP id 2adb3069b0e04-5be4b61fd3dso4452097e87.3
        for <linux-acpi@vger.kernel.org>; Mon, 14 Dec 2026 13:07:30 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErGifC5TOnUewVfpq3rpgEpbVlXX714v3lOViuGtf3hkvLXepFFoRbAdtgdQLBbuIgsl71Fs/LMLid9r@vger.kernel.org
X-Gm-Message-State: AB4q+uHYegaYKNPR7eX7BBjjHP4BA3jGJLbeEYhGy7c7M24eAZkcmL/x
	POGFC1/q96Ib7FGiUw6/c1GapT/ZfVXomNsIhOqa7nawUo909AHTMx9UDaBzUgXJJI1scAwV/Rf
	JDBwgV0Ewl13nxdWAWgmsBPK8UmwKsSY=
X-Received: by 2002:a05:6512:3e14:b0:5c3:5fb0:8519 with SMTP id
 2adb3069b0e04-5c5189208bemr2015904e87.27.1797282448845; Mon, 14 Dec 2026
 13:07:28 -0800 (PST)
X-Mailing-List: linux-acpi@vger.kernel.org
List-Id: <linux-acpi.vger.kernel.org>
List-Post: <mailto:linux-acpi@vger.kernel.org>
List-Help: <mailto:linux-acpi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-acpi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-acpi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-acpi+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261212142050.1157446-1-gabrieldesouza@usp.br>
In-Reply-To: <20261212142050.1157446-1-gabrieldesouza@usp.br>
From: "Rafael J. Wysocki (Intel)" <rafael@kernel.org>
Date: Mon, 14 Dec 2026 22:07:16 +0100
X-Gmail-Original-Message-ID: <CAJZ5v0haDng5PQn7CDz34Drj1WH5cgSQOtgq=CbzEWEsKYQpUw@mail.gmail.com>
X-Gm-Features: Aa3M54r7YhVoqzuti77W70aR7FRp-DCOFOYHssmnjwBkonXqJ9mcuOr9jZz90-Q
Message-ID: <CAJZ5v0haDng5PQn7CDz34Drj1WH5cgSQOtgq=CbzEWEsKYQpUw@mail.gmail.com>
Subject: Re: [PATCH] ACPI: EC: Honor DSDT GPE on Lenovo Ice Lake (*IIL*) laptops
To: Gabriel Monteiro de Souza <gabrieldesouza@usp.br>
Cc: rafael@kernel.org, lenb@kernel.org, stable@vger.kernel.org, 
	linux-acpi@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sat, Dec 12, 2026 at 3:21=E2=80=AFPM Gabriel Monteiro de Souza
<gabrieldesouza@usp.br> wrote:
>
> Lenovo Intel Ice Lake laptops built on the LNVNB161216 board ship a
> broken ECDT. It lists GPE 0x6e for a non-existent \_SB.PCI0.LPCB.H_EC
> device, while the real EC device (EC0) in the DSDT uses GPE 0x43.
> Because Linux prefers the ECDT GPE by default, interrupts on GPE 0x43
> are never acknowledged. That triggers a level-triggered SCI storm
> (SCI_NOT) until IRQ 9 gets disabled. Once IRQ 9 is disabled, brightness
> keys, lid detection, and AC adapter events stop working.
>
> The current ec_honor_dsdt_gpe quirk only matches "Lenovo Yoga
> S740-14IIL", so other affected Ice Lake models still fail with IRQ 9
> disabled. The Bugzilla thread has reports for the IdeaPad S145-15IIL
> (82DJ), V15-IIL (82C5), and IdeaPad 3 15IIL05 (81WE).
>
> Replace the Yoga S740-14IIL entry with a match on LENOVO and the
> "IIL" substring in DMI_PRODUCT_VERSION. This uses the same "IIL"
> product_version match already in arch/x86/pci/acpi.c, so each
> Ice Lake SKU does not need its own entry.
>
> Tested on a Lenovo IdeaPad S145-15IIL (82DJ), which only works once
> matched by this generalized rule. IRQ 9 stays active and EC events work
> with no extra kernel parameters.
>
> Closes: https://bugzilla.kernel.org/show_bug.cgi?id=3D207749
> Cc: stable@vger.kernel.org
> Signed-off-by: Gabriel Monteiro de Souza <gabrieldesouza@usp.br>
> ---
>  drivers/acpi/ec.c | 5 +++--
>  1 file changed, 3 insertions(+), 2 deletions(-)
>
> diff --git a/drivers/acpi/ec.c b/drivers/acpi/ec.c
> index b896a77d9f..aa86c686f2 100644
> --- a/drivers/acpi/ec.c
> +++ b/drivers/acpi/ec.c
> @@ -2009,12 +2009,13 @@ static const struct dmi_system_id ec_dmi_table[] =
__initconst =3D {
>         },
>         {
>                 /*
> -                * Lenovo Yoga S740-14IIL
> +                * Lenovo Intel Ice Lake (*IIL*) laptops with broken ECDT=
 GPE
> +                * https://bugzilla.kernel.org/show_bug.cgi?id=3D207749
>                  */
>                 .callback =3D ec_honor_dsdt_gpe,
>                 .matches =3D {
>                         DMI_MATCH(DMI_SYS_VENDOR, "LENOVO"),
> -                       DMI_MATCH(DMI_PRODUCT_VERSION, "Lenovo Yoga S740-=
14IIL"),
> +                       DMI_MATCH(DMI_PRODUCT_VERSION, "IIL"),
>                 },
>         },
>         {
> --

Applied as 7.5 material, thanks!
