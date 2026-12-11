Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797017587;
	b=YUWGr3UHOpgVKiQzrvElcnnRydUk6VEzy/WdTZyxv/jTZCbTo7D7OMU/MRKauXOvhd64
	 5M/D72XhGutLC1q+BLhXwBkCWhBqy0LjGw9VNoCvoZwXdh3XJ7PwKPJ1oeV/2v5cx2cem
	 TXhS2Q8x6XJjGnegZxP7p/cSz0xN/sNN2fSAxDB65DI7Q3H4eyoXDka152ms8KOd30HQa
	 b824Nt2ddY6xIAAa/wOb6HkycGxJAEgPcZetm06HahSJ/JFDsF09aJ/G71ILRFBqS7pjo
	 lh3JSCcq0V6aKQc6nns+m4dSoRuF8qfItm78Bpv3jIgBhZfgc9Zkg/BnPuOh2+6wl1A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797017587;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=PVjJK1HSJse9VqoUDGwO0lpVJADI7qsXB1XyElWJsas=;
	b=IvobuBtxAk+WXMxl/yqkIecs3WVkEcRRmCpEomv8fze5cJslx1Sk5TxkHPYG1hzKJe+B
	 IFH8Sp7yGs0gDhdNA33dIWka+vfFEJUTmr3woiJcyYA+h3UG8+hbQL3dKIK5goval45aJ
	 CILDqWOY7z4yP8MIohdaDxpMnSVXfJMxIU+DNvaIXhn+JUb+wBSU7TVPXgDo2ng8IrTO/
	 4TVZ58c5luGtxAn4zRhoDhdPecwOLQ5UKa/xrHK49t68qMxfgx2hC5zhhj0aofhRKGK8s
	 WNPYo/zJJJkmKbfKWqa2VcpZDA3fsqDp9k53hVeQfLHoRUi3l1M4U7y+9viPxDEblUw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LhG57ZVr;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1776D606A331
	for <linux-acpi@vger.kernel.org>; Fri, 11 Dec 2026 19:33:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LhG57ZVr
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BBDF41F01568
	for <linux-acpi@vger.kernel.org>; Fri, 11 Dec 2026 19:33:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797017586;
	bh=PVjJK1HSJse9VqoUDGwO0lpVJADI7qsXB1XyElWJsas=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=LhG57ZVrUcOqFh1D2XwalVZ8+1fvSvDgWBTuLB/V2RqzTIsOCyO3ADgcRr2aJRbct
	 uruM8m0ujUDkidjl1K2Fp8Sp3Bo8ry8MOuZFVt1F83yWkCAH3pJBnJ+fVy8iKlLCaY
	 XrXHTpS/pRQRM6xe+e8gASNNo4xv9+8lj8NZw4Eh2UVCsmh2O3XAPISMYHKnQIhdKL
	 OwvBAB3Qu7bJyNP8CM6IEl4QUmHdrya2qS23LQdjwRX0NGecSYi8LZmvfi13HerQdZ
	 rEhNfbpbu4lPxXBZwrusz/40Oh1BeE5wwOiikcsArK53B3ryG1zXlZTG5MLPxjyNa+
	 9uDiXjCVsFhBg==
Received: by mail-lf1-f50.google.com with SMTP id 2adb3069b0e04-5be4b61fd3dso1288302e87.3
        for <linux-acpi@vger.kernel.org>; Fri, 11 Dec 2026 11:33:06 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErHAPXwGJm2XNrnKGcORba0w0z6v6QE1KG7o+rmexBElZlLvh1/gsHxAgR24A4D5qEmD4jFQqxQHqc5z@vger.kernel.org
X-Gm-Message-State: AB4q+uHQTBok50qfbFix5WadEU5Y8UV3hcxemp3d03hrRPpTfIV66OVY
	TnAqcKY1qMQ6jA265I7eLYzwvBT/P4uBhUEkAD2xDvkgbBtRyh1dnlUoH4SbNDH8ZcuU5zcyESh
	Sr3j4W6dPVcZggHxWmHQGNQFwzNI+FOs=
X-Received: by 2002:a05:6512:3f10:b0:5c3:3a8b:9df with SMTP id
 2adb3069b0e04-5c50552c802mr824753e87.32.1797017585220; Fri, 11 Dec 2026
 11:33:05 -0800 (PST)
X-Mailing-List: linux-acpi@vger.kernel.org
List-Id: <linux-acpi.vger.kernel.org>
List-Post: <mailto:linux-acpi@vger.kernel.org>
List-Help: <mailto:linux-acpi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-acpi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-acpi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-acpi+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261208213637.147503-1-dcemin@nvidia.com>
In-Reply-To: <20261208213637.147503-1-dcemin@nvidia.com>
From: "Rafael J. Wysocki (Intel)" <rafael@kernel.org>
Date: Fri, 11 Dec 2026 20:32:52 +0100
X-Gmail-Original-Message-ID: <CAJZ5v0jDbZK-Z9GNtMz3spJnHgk2fBfqsbDn+O6RwOgOcHYeng@mail.gmail.com>
X-Gm-Features: Aa3M54pncpK1crdYed75_Ri0wuKYa-Q_zEvD4IMdAUa_A8_9GeQ15ZOMxixQqRs
Message-ID: <CAJZ5v0jDbZK-Z9GNtMz3spJnHgk2fBfqsbDn+O6RwOgOcHYeng@mail.gmail.com>
Subject: Re: [PATCH v2] ACPI: TAD: Check for a missing _GRT return object
To: David Cemin <dcemin@nvidia.com>
Cc: "Rafael J . Wysocki" <rafael@kernel.org>, Len Brown <lenb@kernel.org>, 
	Mika Westerberg <mika.westerberg@linux.intel.com>, linux-acpi@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 8, 2026 at 10:36=E2=80=AFPM David Cemin <dcemin@nvidia.com> wro=
te:
>
> acpi_evaluate_object() reports success for a method that completes
> without returning anything, and leaves the output pointer NULL. Firmware
> in the field has a _GRT implementation with one error path that falls
> off the end of the method without a Return, and acpi_tad_evaluate_grt()
> dereferences the NULL object:
>
>   ACPI Warning: \_SB.RTC._GRT: Missing expected return value
>   ACPI Warning: \_SB.RTC._GRT: Expected return object of type Buffer
>   Unable to handle kernel NULL pointer dereference at virtual address 000=
0000000000000
>   pc : acpi_tad_evaluate_grt+0x90/0x130 [acpi_tad]
>   Call trace:
>    acpi_tad_evaluate_grt
>    acpi_tad_get_real_time
>    acpi_tad_rtc_read_time
>    rtc_read_time
>    rtc_initialize_alarm
>    __devm_rtc_register_device
>    acpi_tad_probe
>
> Since the driver registers an RTC class device and the RTC core reads the
> time at registration, this crashes at probe on every boot on such
> firmware. Treat a missing return object like any other invalid result
> and return -EIO.
>
> Fixes: 3230b2b3c1ab ("ACPI: TAD: Add low-level support for real time capa=
bility")
> Cc: stable@vger.kernel.org
> Signed-off-by: David Cemin <dcemin@nvidia.com>
> ---
> v2: correct the Fixes tag. _GRT evaluation was added by 3230b2b3c1ab, not
>     by the initial driver commit. No code change.
> v1: https://lore.kernel.org/r/20261208000205.1191421-1-dcemin@nvidia.com
>
>  drivers/acpi/acpi_tad.c | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
>
> diff --git a/drivers/acpi/acpi_tad.c b/drivers/acpi/acpi_tad.c
> index 5fcb0bee3710..981506df808c 100644
> --- a/drivers/acpi/acpi_tad.c
> +++ b/drivers/acpi/acpi_tad.c
> @@ -135,7 +135,7 @@ static int acpi_tad_evaluate_grt(struct device *dev, =
struct acpi_tad_rt *rt)
>         guard(mutex)(&acpi_tad_aml_lock);
>
>         status =3D acpi_evaluate_object(handle, "_GRT", NULL, &output);
> -       if (ACPI_SUCCESS(status)) {
> +       if (ACPI_SUCCESS(status) && output.pointer) {
>                 union acpi_object *out_obj;
>
>                 out_obj =3D output.pointer;
> --

Applied as 7.5 material, thanks!
