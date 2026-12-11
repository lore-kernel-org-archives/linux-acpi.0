Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797017105;
	b=Va9fsy6pGlsUA2oTDElovML8z1OVb6vICP0rt0rAXVhprSLw4iBFOHFRKhM6SZDcJuZa
	 6355cFQkDseovwmsdEpPsuJLLUCrp2CbZ968KT8ecDEqC0UDnNq01hikWlffJY9uEl9Ah
	 4Axc3Fe6IT86oYxfFalnM3zCLtQfTcbkpH+yGQOWlL9XQmF3iSNEwEaMRulqJOoYJwb8+
	 brfqse0hFPRAiZC7WlmGcT/ESPB/4CYVaRxq8cTQWFCh/Fza9sW7knNua3pb3mPGZ5+1n
	 /rVvF1MUUyTq/gpI+IIoDyx7ai77vFPmDKm6KQP4aRwWVtEd07TDjHSFZ65UToO+YKA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797017105;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=Epw9kvR6JSQJe8uYyPKux8IP9ZFcvQWxcv6pq0z9/xM=;
	b=2Mfyt6ejUApOTvNJtGLPQZ2eRCP2XAxOb50EX8CounE+Numrh2mI+pGRpTA3ltwH9mbm
	 R1QqM1D6EVfDr2jFOtdqN9clOQGnXOCvokDeZ99qVfExnTxQO+sVtScNMrabDivnLfjxK
	 96ko607PzDePacDQ+e+1rGUqxztxjYhQ9t8JuBuQEu4FMldGzCfsxpcfdICfVlUa2i/ff
	 wsE6LBc1vi6sU935+YlwE/i/7STfRaX/lv4btHthoU9O3q7CvtPcmjoEMfB1eisnLVRE3
	 rRjgumKyvpVWDRGVq5nfrq9VfYMZHyNvjkcwKw/Dyg8os7VIrYBbbgGt0KReeFmBaTQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NSdoJ3c1;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 594F0606A31D
	for <linux-acpi@vger.kernel.org>; Fri, 11 Dec 2026 19:25:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NSdoJ3c1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E34781F01568
	for <linux-acpi@vger.kernel.org>; Fri, 11 Dec 2026 19:25:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797017104;
	bh=Epw9kvR6JSQJe8uYyPKux8IP9ZFcvQWxcv6pq0z9/xM=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=NSdoJ3c1rYhbNgtBlv1GpP6y3pzHXZjHas8GRP7cgETjIy29SlC/QmbhuWPt4bgeM
	 BeWnOGYNSZzUOdOh+YN9kx6APBKzknEIWn5xvLrAWEiVNDD9M5fjazebtiWy5c0+vc
	 zyBdxk3RbJjH7EZBFynHXzr3/obvdlJ4hXeBFxw8c+gISXa2cTvPaPsW6G4RD+yN0P
	 ym0OQ9F0sGkBkqf2iYQleVtJUpd3+d8ADeQr0+fM2QXJeR1Ypn28FS3rbA+PNS0j01
	 dHh2BTh9Zcty7lO5Rz/q+OabV+Tuq94Pu3EdHqGbTyKk+lo60xQnOc67pkF85y/Rz8
	 x9ULb3FDZOwOQ==
Received: by mail-lj1-f173.google.com with SMTP id 38308e7fff4ca-3b03b687cbcso11327461fa.2
        for <linux-acpi@vger.kernel.org>; Fri, 11 Dec 2026 11:25:04 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErFHD97KJAfbnfC89ItvOHaU2NdHqOzOvBw/U2dGerOTak47AnhmV91wc6N5y5RZanquZd3mmnq/FLwh@vger.kernel.org
X-Gm-Message-State: AB4q+uHfO0aJVzWTTv+8/wnJQANvTOZJauEveMzVbtOgFvc7nJuvtpoZ
	vuyBUBKV/LWYnn/okzsnGkgt/YWjngNDzulTAZAfYj6+GhlhEDAyUARee7K2s0dKmIlM2c59jlH
	ODFlg/Yg/N/g0pE5cINSo1D40FVTTvco=
X-Received: by 2002:a05:6512:2520:b0:5c3:185a:89cb with SMTP id
 2adb3069b0e04-5c5051c8d9bmr966153e87.0.1797017103318; Fri, 11 Dec 2026
 11:25:03 -0800 (PST)
X-Mailing-List: linux-acpi@vger.kernel.org
List-Id: <linux-acpi.vger.kernel.org>
List-Post: <mailto:linux-acpi@vger.kernel.org>
List-Help: <mailto:linux-acpi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-acpi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-acpi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-acpi+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <CAMnz_-D1tuK1th52nOUDX0FCF6dpzuXAbaacmVAtviMf5-NhiA@mail.gmail.com>
 <20261208055336.462758-1-ddadap@nvidia.com>
In-Reply-To: <20261208055336.462758-1-ddadap@nvidia.com>
From: "Rafael J. Wysocki (Intel)" <rafael@kernel.org>
Date: Fri, 11 Dec 2026 20:24:51 +0100
X-Gmail-Original-Message-ID: <CAJZ5v0gCh7Du7EHzCgJ2Nf3PwF68V4zKnvGp7uForqDnJhZ5eA@mail.gmail.com>
X-Gm-Features: Aa3M54p1ruJ1_x_DTFiVTwgh0zIMvkX7rNzdlEqF38CZgXTrFTEyj3SQwtSrt8s
Message-ID: <CAJZ5v0gCh7Du7EHzCgJ2Nf3PwF68V4zKnvGp7uForqDnJhZ5eA@mail.gmail.com>
Subject: Re: [PATCH] ACPI: video: Add quirk for improper dynamic backlight
 source reporting
To: Daniel Dadap <ddadap@nvidia.com>
Cc: "Rafael J . Wysocki" <rafael@kernel.org>, Hans de Goede <hansg@kernel.org>, 
	=?UTF-8?Q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>, 
	"linux-acpi@vger.kernel.org" <linux-acpi@vger.kernel.org>, 
	"platform-driver-x86@vger.kernel.org" <platform-driver-x86@vger.kernel.org>, Denis Benato <denis.benato@linux.dev>, 
	Armin Wolf <W_Armin@gmx.de>, "Luke D . Jones" <luke@ljones.dev>, 
	=?UTF-8?Q?Riccardo_Zangh=C3=AD?= <riccardo.z.dev@gmail.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 8, 2026 at 6:55=E2=80=AFAM Daniel Dadap <ddadap@nvidia.com> wro=
te:
>
> Some notebooks, such as the ASUS TUF Gaming A16, require a different
> backlight source depending on GPU mode (e.g. iGPU/Hybrid vs dGPU-only),
> but incorrectly request the same backlight source regardless of the
> current GPU mode. As a result, the backlight control only works when
> the GPU mode happens to align with the reported backlight handler.
>
> Inspection of the ACPI tables for an affected system revealed that the
> implementation of the WMI-wrapped ACPI method for reporting the active
> backlight handler had a conditional which tested the value of an EC
> register mapped to a named ACPI field, but returned the same backlight
> handler ID regardless of the outcome of that conditional. Experiments on
> the same system revealed that the value stored at that field correlated
> with the GPU mode, strongly supporting a hypothesis that the field was
> meant to reflect the current GPU mode, to help select the correct GPU
> mode dependent backlight handler.
>
> Add a new quirk handler callback that can evaluate a named ACPI field,
> and then select a different backlight handler based on the truthiness of
> the field's evaluated value, and plumb this quirk handler up in the DMI
> quirks table for the affected notebook model. This allows the correct
> backlight handler to be selected regardless of GPU operation mode.
>
> The issue has been observed on at least the two following notebook SKUs
> identified with these DMI product_name strings (both with the sys_vendor
> string of "ASUSTeK COMPUTER INC."):
>
> "ASUS TUF Gaming A16 FA608UM_FA608UM"
> "ASUS TUF Gaming A16 FA608WI_FA608WI"
>
> There appear to be six different models of "ASUS TUF Gaming A16 FA608*"
> notebooks, including the two listed above. All are hybrid systems with
> AMD iGPU and NVIDIA dGPU, and the NVIDIA Advanced Optimus feature which
> is associated with the EC backlight interface that is controlled by the
> nvidia-wmi-ec-backlight driver: It seems likely that these models are
> sufficiently related to each other that they would exhibit the same bug.
> It also seems likely that other TUF Gaming models besides the A16 might
> have the bug as well, but I haven't seen reports of that, yet.
>
> SKU      | Year | CPU               | GPU      | Tested?
> =3D=3D=3D=3D=3D=3D=3D=3D=3D|=3D=3D=3D=3D=3D=3D|=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D|=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D|=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D
> FA608WV  | 2024 | Ryzen AI 9 HX 370 | RTX 4060 | No
> FA608WI  | 2024 | Ryzen AI 9 HX 370 | RTX 4070 | Partially
> FA608UMI | 2025 | Ryzen 7 260       | RTX 5060 | No
> FA608UM  | 2025 | Ryzen 7 260       | RTX 5060 | Yes
> FA608PM  | 2025 | Ryzen 9 8940HX    | RTX 5060 | No
> FA608UP  | 2025 | Ryzen 9 270       | RTX 5070 | No
>
> Information collected from the ASUS spec sheets published at:
>
> https://www.asus.com/us/laptops/for-gaming/tuf-gaming/asus-tuf-gaming-a16=
-2024-fa608/techspec/
> https://www.asus.com/us/laptops/for-gaming/tuf-gaming/asus-tuf-gaming-a16=
-2025/techspec/
>
> Add the partial product_id string "ASUS TUF Gaming A16 FA608" for now;
> this can be tightened to individual model entries later if it is found
> that other TUF Gaming A16 FA608 SKUs besides FA608WI and FA608UM do not
> exhibit the same bug, and additional quirk entries can be added if it is
> later discovered that more ASUS TUF Gaming notebooks are affected also.
>
> Reported-by: Riccardo Zangh=C3=AD <riccardo.z.dev@gmail.com>
> Closes: https://lore.kernel.org/linux-acpi/CAMnz_-Dgg2eCgZxcCaGuKPV=3D3-k=
Cfg7ajd9w=3Dvs2fGL-Cb6hvw@mail.gmail.com/
> Tested-by: Riccardo Zangh=C3=AD <riccardo.z.dev@gmail.com>
> Signed-off-by: Daniel Dadap <ddadap@nvidia.com>

Sashiko found a small nit in this one, see

https://sashiko.dev/#/patchset/20261208055336.462758-1-ddadap%40nvidia.com

Can you please address it?

> ---
>  drivers/acpi/video_detect.c | 52 +++++++++++++++++++++++++++++++++++++
>  1 file changed, 52 insertions(+)
>
> diff --git a/drivers/acpi/video_detect.c b/drivers/acpi/video_detect.c
> index 2050b8ff5384..2c4f94bfae62 100644
> --- a/drivers/acpi/video_detect.c
> +++ b/drivers/acpi/video_detect.c
> @@ -131,6 +131,44 @@ static int video_detect_portege_r100(const struct dm=
i_system_id *d)
>         return 0;
>  }
>
> +
> +/*
> + * Handle cases where the correct driver depends on runtime state that c=
an be
> + * looked up via a named ACPI field
> + */
> +struct video_detect_runtime_dependent_data {
> +       acpi_string acpi_path;
> +       enum acpi_backlight_type backlight_type_if_true;
> +       enum acpi_backlight_type backlight_type_if_false;
> +};
> +
> +static struct video_detect_runtime_dependent_data asus_fa608_dmi_drvdata=
 =3D {
> +       .acpi_path =3D "\\_SB.PCI0.SBRG.EC0.G40C",
> +       .backlight_type_if_true =3D acpi_backlight_native,
> +       .backlight_type_if_false =3D acpi_backlight_nvidia_wmi_ec,
> +};
> +
> +static int video_detect_runtime_dependent(const struct dmi_system_id *d)
> +{
> +       const struct video_detect_runtime_dependent_data *data =3D d->dri=
ver_data;
> +       unsigned long long val;
> +       acpi_status status;
> +
> +       status =3D acpi_evaluate_integer(NULL, data->acpi_path, NULL, &va=
l);
> +       if (ACPI_FAILURE(status)) {
> +               pr_warn("Unable to read %s (%s); skipping video detect qu=
irk\n",
> +                       data->acpi_path, acpi_format_exception(status));
> +               return 0;
> +       }
> +
> +       if (val)
> +               acpi_backlight_dmi =3D data->backlight_type_if_true;
> +       else
> +               acpi_backlight_dmi =3D data->backlight_type_if_false;
> +
> +       return 0;
> +}
> +
>  static const struct dmi_system_id video_detect_dmi_table[] =3D {
>         /*
>          * Models which should use the vendor backlight interface,
> @@ -986,6 +1024,20 @@ static const struct dmi_system_id video_detect_dmi_=
table[] =3D {
>                 DMI_MATCH(DMI_PRODUCT_NAME, "Mipad2"),
>                 },
>         },
> +
> +       /*
> +        * ASUS TUF Gaming A16 FA608 models have been observed to require=
 different
> +        * backlight control devices based on the GPU mode, but request t=
he WMI EC
> +        * driver regardless of which GPU mode is selected.
> +        */
> +       {
> +        .callback =3D video_detect_runtime_dependent,
> +        .matches =3D {
> +               DMI_MATCH(DMI_SYS_VENDOR, "ASUSTeK COMPUTER INC."),
> +               DMI_MATCH(DMI_PRODUCT_NAME, "ASUS TUF Gaming A16 FA608"),
> +               },
> +        .driver_data =3D &asus_fa608_dmi_drvdata,
> +       },
>         { },
>  };
>
> --
> 2.55.0
>
