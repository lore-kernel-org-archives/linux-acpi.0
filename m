Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797016919;
	b=JuKSWRyMB0qL+vYZ3xQvz85BBVGK4luwR+x2gWoEQfA1O2YMxRwqI794EEMw/F9Tsub9
	 CIUmoYTxArXHkxLjK51mQLSIcv+UGXc7WVVx/Q2/m8/81irp/i1a8wBVWQ/4K1g/R8UyY
	 y/I1+9nlmQqnxHGJ/yzH9dlrEQBdbkpSkyeTB1+54Za/N606k2j7gtex9D2X431S/Z9i1
	 x3mbmjTd9bjMq+HxBgte666ZYWFqfMWX1HTIRR1FUjByMjzgX0baQqfnpeeW4NmaVtbyB
	 m0OaZ4rgKZOD3nQKZHlVs3boaipPlqve7FLWo+mqvT4XHXr7kzgHdVQFMMbqcOhjskQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797016919;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=B0dUBrEeZI0LT5AkRHAmcLiYjftuZyOjsevRIvW534Y=;
	b=FgbZmCyttNrObqFt1kehP/BtapYN68p9wi6cizjfjFYXatexwKWyzKDIMDPWTcEgiPrp
	 jZnEXDMdsIU9qrO6nvZfT/odAz0kNv47n4KTpY2MmBle1z/Fc92dmDAAl5jncGsyy166Q
	 wSPgbe67S1S87D6sTywQAb57bh3rL0AYIHZzZrYqMoO+AejrUNGZnvRphzZV4zMc6wQKe
	 aKpRWkV2e6/8+zcepVCy7PpSJxPeuzloljG2fee1YHzF5tCDNxidSeAzMDwhUdi8kQgfT
	 xiLYuN3YyQwGppR//MdoEtNaZ3g2VcofGUZILWGPFiXoIALxzvI5XQo0X0kO8cW4vkg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EXpR8jPM;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4CEAC606A31D
	for <linux-acpi@vger.kernel.org>; Fri, 11 Dec 2026 19:21:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EXpR8jPM
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DEDA61F01565
	for <linux-acpi@vger.kernel.org>; Fri, 11 Dec 2026 19:21:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797016918;
	bh=B0dUBrEeZI0LT5AkRHAmcLiYjftuZyOjsevRIvW534Y=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=EXpR8jPMMQXyyG6WY6jsQKB6MtYAQk5T3UcqL+QdJmRp7hmApfInAzuFqef4tfD7p
	 tTTefrFh3JZTnfGyqXV0R7Y6/JmR3Vqa63kPazEkY5g+cYact/pB6YpMgpLuWvbFxK
	 N1k4KXE0Cce/1tq9yloDJmi8zDQ/X/Hs2AFZX93rMBP9oOGfVdtQjhym+Gp/y3YrwR
	 iN43kTaeS58+rDp5FGd7aQjUeaS09Rj3zq3wnxmBPA5GOcxS0xBYGCdL0wzadjwJcB
	 sAHFjhW6Y8EkSyD6/97K7HE+MGGIDwf1oOifmaDxn0VOPouVlPriLQJ6sUjMShjk3G
	 JyDCOapnqn6qw==
Received: by mail-lf1-f51.google.com with SMTP id 2adb3069b0e04-5c39d5028deso917454e87.1
        for <linux-acpi@vger.kernel.org>; Fri, 11 Dec 2026 11:21:58 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErEzRjbYxlU6fV3L2vldy+sVUnGybvRCNoNcTNCK6SB16pnO6xA32jSCtdmyVbqKIDC5ESkZhB0g5MhS@vger.kernel.org
X-Gm-Message-State: AB4q+uEGeWHoC8CDnVikvsTNd++pEJzgQ4T4PX1w/5oo/8iHIn+rqBPX
	1VDr4YulX2TCMyqfuPQhHHNoQYV6LfMzT4UCULcgfF9Whkmz7/AWROuZhy8e3d9bb6NLUCx1YZD
	N7iWzaquuYR2cGYj8iSuRdZS03O71V34=
X-Received: by 2002:a05:6512:3b8c:b0:5c1:5cee:632d with SMTP id
 2adb3069b0e04-5c50552c663mr895666e87.32.1797016917314; Fri, 11 Dec 2026
 11:21:57 -0800 (PST)
X-Mailing-List: linux-acpi@vger.kernel.org
List-Id: <linux-acpi.vger.kernel.org>
List-Post: <mailto:linux-acpi@vger.kernel.org>
List-Help: <mailto:linux-acpi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-acpi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-acpi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-acpi+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261208025951.15685-1-elijah@elijahmock.com>
In-Reply-To: <20261208025951.15685-1-elijah@elijahmock.com>
From: "Rafael J. Wysocki (Intel)" <rafael@kernel.org>
Date: Fri, 11 Dec 2026 20:21:44 +0100
X-Gmail-Original-Message-ID: <CAJZ5v0gNuARmNAcRuwd7WTAmQOTWOeVDVEYqwEt7KDmCVkOUVA@mail.gmail.com>
X-Gm-Features: Aa3M54rxv7V-T55uFy6YC5Ei9sseJ9tKH1-XlCoAlu39QY-Hidh1n3ss2BZOYE0
Message-ID: <CAJZ5v0gNuARmNAcRuwd7WTAmQOTWOeVDVEYqwEt7KDmCVkOUVA@mail.gmail.com>
Subject: Re: [PATCH v3] ACPI: button: Disable ACPI lid wakeup on MSI MS-15FK
To: Elijah Mock <elijah@elijahmock.com>
Cc: "Rafael J . Wysocki" <rafael@kernel.org>, Len Brown <lenb@kernel.org>, linux-acpi@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 8, 2026 at 4:00=E2=80=AFAM Elijah Mock <elijah@elijahmock.com> =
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
> To prevent this issue, add a new DMI quirk for board MS-15FK that clears
> wakeup.flags.valid on the LID0 ACPI companion device in
> devm_acpi_button_init_wakeup(). This prevents acpi_dev_suspend() from
> arming the broken _PRW GPE (0x03) while preserving the device's
> wakeup_source so EC lid-open notifications can still wake the system
> from s2idle and normal lid state reporting continues to function.
>
> Fixes: 52d864019636 ("ACPI: button: Convert the driver to a platform one"=
)
> Fixes: 57c31e6d620f ("ACPI: scan: Use acpi_setup_gpe_for_wake() for butto=
ns")
> Closes: https://gitlab.freedesktop.org/drm/amd/-/work_items/5283 [1]
> Cc: stable@vger.kernel.org
> Signed-off-by: Elijah Mock <elijah@elijahmock.com>

Sashiko still has feedback on this one:

https://sashiko.dev/#/patchset/20261208025951.15685-1-elijah%40elijahmock.c=
om

please see if you can make it not complain.

> ---
> v2 -> v3: Clear adev->wakeup.flags.valid on the LID0 ACPI companion
> device and keep call to device_init_wakeup(dev, true).
> v1 -> v2: Added new quirk into existing quirk array, using a struct to
> specify lid init state and wakeup overrides. Only one DMI check via a
> static var to track lid_no_wakeup. (Per review feedback.)
>
> v2: https://lore.kernel.org/linux-acpi/20261127171801.5814-1-elijah@elija=
hmock.com/
> v1: https://lore.kernel.org/linux-acpi/20261124182046.33252-1-elijah@elij=
ahmock.com/
>
> Testing:
> - Tested on MSI Creator A16 AI+ A3HVFG (BIOS E15FKAMS.321, 09/17/2026)
>   on top of mainline (v7.4-rc4+)
> - Verified hardware sleep with lid open and lid closed via amd-s2idle
> - Verified awake lid state reporting (/proc/acpi/button/lid/LID0/state)
> - Verified waking from s2idle by opening the lid
>
>  drivers/acpi/button.c | 81 +++++++++++++++++++++++++++++++++----------
>  1 file changed, 63 insertions(+), 18 deletions(-)
>
> diff --git a/drivers/acpi/button.c b/drivers/acpi/button.c
> index 91a4e9698f7..8465241cb26 100644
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
> @@ -570,8 +604,15 @@ static void acpi_button_wakeup_cleanup(void *data)
>         device_init_wakeup(data, false);
>  }
>
> -static int devm_acpi_button_init_wakeup(struct device *dev)
> +static int devm_acpi_button_init_wakeup(struct device *dev, u8 button_ty=
pe)
>  {
> +       if (lid_no_wakeup && button_type =3D=3D ACPI_BUTTON_TYPE_LID) {
> +               struct acpi_device *adev =3D ACPI_COMPANION(dev);
> +
> +               dev_info(dev, "Disabling ACPI wakeup due to DMI quirk\n")=
;
> +               if (adev)
> +                       adev->wakeup.flags.valid =3D 0;
> +       }
>         device_init_wakeup(dev, true);
>         return devm_add_action_or_reset(dev, acpi_button_wakeup_cleanup, =
dev);
>  }
> @@ -747,7 +788,7 @@ static int acpi_button_probe(struct platform_device *=
pdev)
>         if (error)
>                 return error;
>
> -       error =3D devm_acpi_button_init_wakeup(dev);
> +       error =3D devm_acpi_button_init_wakeup(dev, button_type);
>         if (error)
>                 return error;
>
> @@ -812,14 +853,18 @@ MODULE_PARM_DESC(lid_init_state, "Behavior for repo=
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
