Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796240237;
	b=HsVTB3qmRYwxH/g+lni9Qi72leFpXNzcAT1uUfKswEz4K8l+6Gn4H39kox/Q5NFgA4tV
	 BkcHJG7fUw9SpFsCXINbNuCzwHfY0etnrqGd/4U34tOcGbwCHfq8CqwQ4PxNF2qkJ9jRE
	 FraiZvZt+w5nXEO/K0gsVOhxL4t91mlMSKwQG06fS93XV02HXb0+E4iQHwBSu02Y143O+
	 zjpy1QSdkxEY4BPzjSCy7TId2g/CBuKovNnm5ZHzWse57KPh62AI+WW4Cx/K6TPIGOOJ1
	 tSdYmNnXCdNqMdGwWic34ARzqA3RD5+bN3Msr0/OmJvtLt8wdXsGhW2B/04xrc0SOnQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796240237;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=bAG4TH+P7pPuwAYsalg1MRQ8dCRWmY6LKmnq1cepLRM=;
	b=fgy8krBCq8FGkmj/HZoTWCvKy9C+jNu+++iLSlljEz1AEf8Z7Lr2Nc3vAZItovbvlGSZ
	 VXmWfOAKTZyVwrm6ZjRlTRT6+uxxNhTQ6dL9TK9gcJRossugaAA+sv8auOuKwlR0zsibK
	 Ad0ZM60BXJio0ufya9ICTwkbGH5gfaWBveFuiWzmaqJEpz7WsdVNqsUmcnHMTcMIuBssO
	 IEVQSG4HIZ/WlddsYtWIJ63bB/tZff4qHxU0p9/MXnP6qJuTMC7q3ExWHTqEmuQGrBQYP
	 /a/tfa26IZGAEBLs11zmd41yfzP4hH24kWddNloGAQSXKejTdYG/ckhSy1OnaMmXvuw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KaxG3ujV;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 37F1F606A32C
	for <linux-acpi@vger.kernel.org>; Wed,  2 Dec 2026 19:37:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KaxG3ujV
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E7CF61F00899
	for <linux-acpi@vger.kernel.org>; Wed,  2 Dec 2026 19:37:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796240236;
	bh=bAG4TH+P7pPuwAYsalg1MRQ8dCRWmY6LKmnq1cepLRM=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=KaxG3ujVRkXOmMuKonQ4hsSuFSt2lC+Em2g84MD8Kmjhb54JfPZOPPpGkdcjV5X4D
	 2+bxm65rqWLM9eaukF0Z5Qm6jyCygspCAgMYDEhU9CHITQSsJ1vAu+fzUgV1ZKQthh
	 oS/Byf253YnE4rhzDAKvzEEqZ+d6DYMub9kKAplO4ORsru8ud0NR7u7PSTqQ86aSit
	 hd9ER/hPhofrxWSJIb06odbfkyLqDVzx9ztqqRo8KBJPTtxZphz7DbpDSU3r78pOmN
	 a1c2mwRfn6vP+m1b9LLJ1/AC5MuBomOTkY6PKz4gxb86PFEKQ191I2b7OpI41bKfT2
	 bkrCsLTYbvD/A==
Received: by mail-lf1-f46.google.com with SMTP id 2adb3069b0e04-5c31cdbeec9so6417649e87.2
        for <linux-acpi@vger.kernel.org>; Wed, 02 Dec 2026 11:37:16 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErF8rQV1jt2nW9dSegd7ElJuU03hjxGXiqqbvFDFrOhHdbzTz//fFkxe66QRiAj0VWHQukrz5s5jkmNv@vger.kernel.org
X-Gm-Message-State: APuU4Z+mqHFIjzG2eHXX1Lf6mWgUKcN7bp4FBkRPQgfau7B9KESGDmNN
	bMaBsNi0UNSslt426X615+kazFKNTjBbWcG0oCC5Z67MJs0OWwHC+WX8xUt73AApIG+i/lb9+Q6
	cT2LG8cnXtBnECjHEO/+eCzpdR4+7QMk=
X-Received: by 2002:a05:6512:684:b0:5bf:b945:2c54 with SMTP id
 2adb3069b0e04-5c1bc86c546mr11322914e87.66.1796240235332; Wed, 02 Dec 2026
 11:37:15 -0800 (PST)
X-Mailing-List: linux-acpi@vger.kernel.org
List-Id: <linux-acpi.vger.kernel.org>
List-Post: <mailto:linux-acpi@vger.kernel.org>
List-Help: <mailto:linux-acpi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-acpi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-acpi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-acpi+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261127171801.5814-1-elijah@elijahmock.com>
In-Reply-To: <20261127171801.5814-1-elijah@elijahmock.com>
From: "Rafael J. Wysocki (Intel)" <rafael@kernel.org>
Date: Wed, 2 Dec 2026 20:37:02 +0100
X-Gmail-Original-Message-ID: <CAJZ5v0ipD048pHKXe=8Dq4m_nmpAmF5QEDsxA_2jDDs3PKOw1g@mail.gmail.com>
X-Gm-Features: Aa3M54pzfPke9HTSk3-V3uAGKSAI5GsEU3zHJ39K3npAHJcGguvEvGVnIKudXLI
Message-ID: <CAJZ5v0ipD048pHKXe=8Dq4m_nmpAmF5QEDsxA_2jDDs3PKOw1g@mail.gmail.com>
Subject: Re: [PATCH v2] ACPI: button: Disable default lid wakeup on MSI MS-15FK
To: Elijah Mock <elijah@elijahmock.com>
Cc: "Rafael J . Wysocki" <rafael@kernel.org>, Len Brown <lenb@kernel.org>, linux-acpi@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Nov 27, 2026 at 6:18=E2=80=AFPM Elijah Mock <elijah@elijahmock.com>=
 wrote:
>
> On the MSI Creator A16 AI+ A3HVFG (board MS-15FK), the system fails to
> enter s2idle hardware sleep due to a firmware quirk exposed in v7.0.
>
> ACPI behavior of the device: LID0 (PNP0C0D) defines a _PRW package
> referencing GPE 0x03 with wake state S0 and no AML handler (_L03/_E03);
> the status bit for GPE 0x03 remains 1 regardless of the physical lid
> state. Lid open/close detection via the Embedded Controller (GPE 0x0A)
> functions correctly.
>
> Following commit 52d864019636 ("ACPI: button: Convert the driver to a
> platform one") and commit 57c31e6d620f ("ACPI: scan: Use
> acpi_setup_gpe_for_wake() for buttons"), GPE 0x03 is armed for wakeup
> during suspend, which immediately causes a spurious wakeup (regardless
> of whether the lid is open or closed) [1].
>
> To prevent this issue, add a DMI quirk for board MS-15FK so that
> devm_acpi_button_init_wakeup() marks LID0 as wakeup-capable via
> device_set_wakeup_capable(dev, true) but does not enable wakeup by
> default with device_init_wakeup(dev, true); instead, the EC lid
> detection delivers necessary wakeup events. This fixes
> suspend-to-idle while preserving normal lid state reporting and
> preserving the lid wakeup event handler for user space.
>
> Fixes: 52d864019636 ("ACPI: button: Convert the driver to a platform one"=
)
> Fixes: 57c31e6d620f ("ACPI: scan: Use acpi_setup_gpe_for_wake() for butto=
ns")
> Closes: https://gitlab.freedesktop.org/drm/amd/-/work_items/5283 [1]
> Cc: stable@vger.kernel.org
> Signed-off-by: Elijah Mock <elijah@elijahmock.com>

Please see Sashiko's feedback:

https://sashiko.dev/#/patchset/20261127171801.5814-1-elijah%40elijahmock.co=
m

Clearing adev->wakeup.flags.valid on the lid's ACPI companion while
still calling device_init_wakeup(dev, true) for it sounds like a good
idea to me.  Can you please check if this works for you?

> ---
> v1 -> v2: Added new quirk into existing quirk array, using a struct to
> specify lid init state and wakeup overrides. Only one DMI check via a
> static var to track lid_no_wakeup. (Per review feedback.)
>
> v1: https://lore.kernel.org/linux-acpi/20261124182046.33252-1-elijah@elij=
ahmock.com/
>
> Testing:
> - Tested on MSI Creator A16 AI+ A3HVFG (BIOS E15FKAMS.321, 09/17/2026)
>   on top of mainline (v7.4-rc4+)
> - Verified hardware sleep with lid open and lid closed, using amd-s2idle
>   test
> - Verified awake lid state reporting (/proc/acpi/button/lid/LID0/state)
>
> Notes for reviewers:
> - I am supposing that this is a firmware quirk matching MS-15FK (largely
>   due to this issue not being widely reported) and not a generic ACPI
>   kernel issue
> - The Fixes: tags reference the commits that exposed this firmware
>   quirk; let me know if they are not appropriate
>
>  drivers/acpi/button.c | 81 +++++++++++++++++++++++++++++++++----------
>  1 file changed, 62 insertions(+), 19 deletions(-)
>
> diff --git a/drivers/acpi/button.c b/drivers/acpi/button.c
> index 91a4e9698f7..962e08b2c2a 100644
> --- a/drivers/acpi/button.c
> +++ b/drivers/acpi/button.c
> @@ -48,6 +48,24 @@ enum {
>         ACPI_BUTTON_LID_INIT_DISABLED,
>  };
>
> +struct acpi_lid_quirk {
> +       long init_state;
> +       bool no_wakeup;
> +};
> +
> +static const struct acpi_lid_quirk lid_quirk_disabled =3D {
> +       .init_state =3D ACPI_BUTTON_LID_INIT_DISABLED,
> +};
> +
> +static const struct acpi_lid_quirk lid_quirk_open =3D {
> +       .init_state =3D ACPI_BUTTON_LID_INIT_OPEN,
> +};
> +
> +static const struct acpi_lid_quirk lid_quirk_no_wakeup =3D {
> +       .init_state =3D ACPI_BUTTON_LID_INIT_METHOD,
> +       .no_wakeup =3D true,
> +};
> +
>  static const char * const lid_init_state_str[] =3D {
>         [ACPI_BUTTON_LID_INIT_IGNORE]           =3D "ignore",
>         [ACPI_BUTTON_LID_INIT_OPEN]             =3D "open",
> @@ -78,7 +96,7 @@ static const struct dmi_system_id dmi_lid_quirks[] =3D =
{
>                         DMI_MATCH(DMI_PRODUCT_NAME, "T701"),
>                         DMI_MATCH(DMI_BIOS_VERSION, "BYT70A.YNCHENG.WIN.0=
07"),
>                 },
> -               .driver_data =3D (void *)(long)ACPI_BUTTON_LID_INIT_DISAB=
LED,
> +               .driver_data =3D (void *)&lid_quirk_disabled,
>         },
>         {
>                 /* Nextbook Ares 8A tablet, _LID device always reports li=
d closed */
> @@ -87,7 +105,7 @@ static const struct dmi_system_id dmi_lid_quirks[] =3D=
 {
>                         DMI_MATCH(DMI_PRODUCT_NAME, "CherryTrail"),
>                         DMI_MATCH(DMI_BIOS_VERSION, "M882"),
>                 },
> -               .driver_data =3D (void *)(long)ACPI_BUTTON_LID_INIT_DISAB=
LED,
> +               .driver_data =3D (void *)&lid_quirk_disabled,
>         },
>         {
>                 /*
> @@ -98,7 +116,7 @@ static const struct dmi_system_id dmi_lid_quirks[] =3D=
 {
>                         DMI_MATCH(DMI_SYS_VENDOR, "LENOVO"),
>                         DMI_MATCH(DMI_PRODUCT_NAME, "82BG"),
>                 },
> -               .driver_data =3D (void *)(long)ACPI_BUTTON_LID_INIT_OPEN,
> +               .driver_data =3D (void *)&lid_quirk_open,
>         },
>         {
>                 /*
> @@ -109,7 +127,7 @@ static const struct dmi_system_id dmi_lid_quirks[] =
=3D {
>                         DMI_MATCH(DMI_SYS_VENDOR, "MEDION"),
>                         DMI_MATCH(DMI_PRODUCT_NAME, "E2215T"),
>                 },
> -               .driver_data =3D (void *)(long)ACPI_BUTTON_LID_INIT_OPEN,
> +               .driver_data =3D (void *)&lid_quirk_open,
>         },
>         {
>                 /*
> @@ -120,7 +138,21 @@ static const struct dmi_system_id dmi_lid_quirks[] =
=3D {
>                         DMI_MATCH(DMI_SYS_VENDOR, "MEDION"),
>                         DMI_MATCH(DMI_PRODUCT_NAME, "E2228T"),
>                 },
> -               .driver_data =3D (void *)(long)ACPI_BUTTON_LID_INIT_OPEN,
> +               .driver_data =3D (void *)&lid_quirk_open,
> +       },
> +       {
> +               /*
> +                * MSI Creator A16 AI+ A3HVFG (MS-15FK): LID0 declares a
> +                * handlerless _PRW GPE (0x03) with S0 wake state whose s=
tatus
> +                * bit stays asserted regardless of lid state, aborting s=
2idle
> +                * immediately when armed for wakeup.
> +                */
> +               .matches =3D {
> +                       DMI_MATCH(DMI_BOARD_VENDOR,
> +                                 "Micro-Star International Co., Ltd."),
> +                       DMI_MATCH(DMI_BOARD_NAME, "MS-15FK"),
> +               },
> +               .driver_data =3D (void *)&lid_quirk_no_wakeup,
>         },
>         {
>                 /*
> @@ -131,7 +163,7 @@ static const struct dmi_system_id dmi_lid_quirks[] =
=3D {
>                         DMI_MATCH(DMI_SYS_VENDOR, "Razer"),
>                         DMI_MATCH(DMI_PRODUCT_NAME, "Razer Blade Stealth =
13 Late 2019"),
>                 },
> -               .driver_data =3D (void *)(long)ACPI_BUTTON_LID_INIT_OPEN,
> +               .driver_data =3D (void *)&lid_quirk_open,
>         },
>         {
>                 /*
> @@ -142,7 +174,7 @@ static const struct dmi_system_id dmi_lid_quirks[] =
=3D {
>                         DMI_MATCH(DMI_SYS_VENDOR, "Razer"),
>                         DMI_MATCH(DMI_PRODUCT_NAME, "Blade Pro 17 (Early =
2020) - RZ09-0329"),
>                 },
> -               .driver_data =3D (void *)(long)ACPI_BUTTON_LID_INIT_OPEN,
> +               .driver_data =3D (void *)&lid_quirk_open,
>         },
>         {
>                 /*
> @@ -154,7 +186,7 @@ static const struct dmi_system_id dmi_lid_quirks[] =
=3D {
>                         DMI_MATCH(DMI_SYS_VENDOR, "Razer"),
>                         DMI_MATCH(DMI_PRODUCT_NAME, "Blade Stealth 13 (Ea=
rly 2020) - RZ09-0310"),
>                 },
> -               .driver_data =3D (void *)(long)ACPI_BUTTON_LID_INIT_OPEN,
> +               .driver_data =3D (void *)&lid_quirk_open,
>         },
>         {
>                 /*
> @@ -165,7 +197,7 @@ static const struct dmi_system_id dmi_lid_quirks[] =
=3D {
>                         DMI_MATCH(DMI_SYS_VENDOR, "SAMSUNG ELECTRONICS CO=
., LTD."),
>                         DMI_MATCH(DMI_PRODUCT_NAME, "750XED"),
>                 },
> -               .driver_data =3D (void *)(long)ACPI_BUTTON_LID_INIT_OPEN,
> +               .driver_data =3D (void *)&lid_quirk_open,
>         },
>         {}
>  };
> @@ -209,6 +241,8 @@ struct acpi_button {
>
>  static long lid_init_state =3D -1;
>
> +static bool lid_no_wakeup;
> +
>  static unsigned long lid_report_interval __read_mostly =3D 500;
>  module_param(lid_report_interval, ulong, 0644);
>  MODULE_PARM_DESC(lid_report_interval, "Interval (ms) between lid key eve=
nts");
> @@ -570,9 +604,14 @@ static void acpi_button_wakeup_cleanup(void *data)
>         device_init_wakeup(data, false);
>  }
>
> -static int devm_acpi_button_init_wakeup(struct device *dev)
> +static int devm_acpi_button_init_wakeup(struct device *dev, u8 button_ty=
pe)
>  {
> -       device_init_wakeup(dev, true);
> +       if (lid_no_wakeup && button_type =3D=3D ACPI_BUTTON_TYPE_LID) {
> +               dev_info(dev, "Disabling default wakeup due to DMI quirk\=
n");
> +               device_set_wakeup_capable(dev, true);
> +       } else {
> +               device_init_wakeup(dev, true);
> +       }
>         return devm_add_action_or_reset(dev, acpi_button_wakeup_cleanup, =
dev);
>  }
>
> @@ -747,7 +786,7 @@ static int acpi_button_probe(struct platform_device *=
pdev)
>         if (error)
>                 return error;
>
> -       error =3D devm_acpi_button_init_wakeup(dev);
> +       error =3D devm_acpi_button_init_wakeup(dev, button_type);
>         if (error)
>                 return error;
>
> @@ -812,14 +851,18 @@ MODULE_PARM_DESC(lid_init_state, "Behavior for repo=
rting LID initial state");
>
>  static int __init acpi_button_init(void)
>  {
> -       const struct dmi_system_id *dmi_id;
> +       const struct dmi_system_id *dmi_id =3D dmi_first_match(dmi_lid_qu=
irks);
>
> -       if (lid_init_state =3D=3D -1) {
> -               dmi_id =3D dmi_first_match(dmi_lid_quirks);
> -               if (dmi_id)
> -                       lid_init_state =3D (long)dmi_id->driver_data;
> -               else
> -                       lid_init_state =3D ACPI_BUTTON_LID_INIT_METHOD;
> +       if (dmi_id) {
> +               const struct acpi_lid_quirk *quirk =3D dmi_id->driver_dat=
a;
> +
> +               if (quirk->no_wakeup)
> +                       lid_no_wakeup =3D true;
> +
> +               if (lid_init_state =3D=3D -1)
> +                       lid_init_state =3D quirk->init_state;
> +       } else if (lid_init_state =3D=3D -1) {
> +               lid_init_state =3D ACPI_BUTTON_LID_INIT_METHOD;
>         }
>
>         /*
>
> base-commit: b6a9fa34ce4187cb69d3c588a4bbffc31ce5db8f
> --
> 2.56.1
>
>
