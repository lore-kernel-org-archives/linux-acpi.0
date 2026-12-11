Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797017721;
	b=jN3MDSQxpHbVW8m1rMW/QwatOWUkvtQjQX+7nUg6um97bMe1bAc5cSUSPMytRGwVPhTg
	 Trrkzv4UuyL4BhQiUgPeAKhKh+MyLh0PcSjd5K2llz4fQcfKJZ7VEbSw3HbIJGHEOWZjd
	 q3Z8rZisqnh1S5qGuQKVkEvaZYYljdt6DKwignki41hHqcIILEOB+Lu5UEBxq/SkVOJXa
	 z/Y5WKE2+FbZUbA8LsCNpz5uswkimbd1ltCz/DSyrr/AyH4Y25WjZxqujKm1iWhLyBU5u
	 N9lzLt7MqYMNR/AS5Gp+W2S3w/++ouXdlnmTdMfqc57BQJOtu3QeVqp8ro1MlpL1hgg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797017721;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=XAjIBb9sNXw6UnFKCN/3QMl8J/Ng9KCrw4QGPOMx+dk=;
	b=yvE/yc/h+KahucXxp7WvDcvdQZOn/yUDheTADHFggAXo6q487RKxHjBoB1lz9w0kFO2n
	 wUijeqGON1qzpxmuuq6o/2vH+M+vtnP7A/N84+lq04gv5sZZNJCRac963+ZkgLa58iXT8
	 K5nDmTPF69FUG487TkaNZJhG2lkJZP0+gs9OxuzJwSnWUQHqg5Qq7gZThE9hL/nwFi+Hf
	 Qc4D95/J7NcholwAvgT52DEfWK/e3kUwsLflHMfg3jhqyhbZ3lweXazyojOGpOYxS96K4
	 z6fr3dXJ2L8TOqbw30nb28K/t0xPFdZU2+ZbtDOaFm3KxBiSApMQwQ7+FTWkvn3i9nQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CmTe0ES1;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BB022606A31A
	for <linux-acpi@vger.kernel.org>; Fri, 11 Dec 2026 19:35:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CmTe0ES1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 573C51F01564
	for <linux-acpi@vger.kernel.org>; Fri, 11 Dec 2026 19:35:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797017721;
	bh=XAjIBb9sNXw6UnFKCN/3QMl8J/Ng9KCrw4QGPOMx+dk=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=CmTe0ES1VU2N0pDwRdOUftnqdvpiy2eGkKCJJEG2XssSYB6wcxmHu800sShyiZjZG
	 RpoWeWe9iYuGQBkcxmZstwwZ3nPE0e0ZiyNd7JlQIffnA0ZSebX1W9tAXiRwY349Nv
	 GXBk+7fK3J+oi2es6oZgJRoLH/FGVXZ7IkLOYzjH32uEakU7ZDM7Ms1nyO/r58trIF
	 2qThEW905ETw3zpq17dRC/hCaAHt+EKjfh+7PoYEg6JHSFmBftDMXUAR4GJ1P1yZw8
	 AIJzrYkh45NMn87qS24T7ax0vGuM+3m/MaYoJOTOx9WGislZP6Y11zUCZ3Ohu5p/Ni
	 zCvnNvp5KjODg==
Received: by mail-lf1-f42.google.com with SMTP id 2adb3069b0e04-5bfbc67991cso937624e87.0
        for <linux-acpi@vger.kernel.org>; Fri, 11 Dec 2026 11:35:21 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErGg69hcXqYLc4e/mwOC74Y9FJqxkOqNhoCsp7IxqrCYloRfXTx6VnOAqcXftiC/YOcIJiHun6hoq1Cn@vger.kernel.org
X-Gm-Message-State: AB4q+uHy9AJEP50+/Ncuj7TDy8uyPCzhB+0qLmnre+FvXZNXFmey24zT
	bHj9EOYV4m5749awivML3SI0+vbTsyT7MsCZov6fCSDKgWiztzEymUMe6JBAc3+MnKZllt8SPsZ
	/cPYARioJ8tZyVt3AwGDjemurL2838G0=
X-Received: by 2002:a05:6512:118c:b0:5c3:a483:ae50 with SMTP id
 2adb3069b0e04-5c5054a13famr811358e87.2.1797017719796; Fri, 11 Dec 2026
 11:35:19 -0800 (PST)
X-Mailing-List: linux-acpi@vger.kernel.org
List-Id: <linux-acpi.vger.kernel.org>
List-Post: <mailto:linux-acpi@vger.kernel.org>
List-Help: <mailto:linux-acpi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-acpi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-acpi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-acpi+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261210-acpi-battery-discharging-v1-1-1ce102942f36@gmail.com>
In-Reply-To: <20261210-acpi-battery-discharging-v1-1-1ce102942f36@gmail.com>
From: "Rafael J. Wysocki (Intel)" <rafael@kernel.org>
Date: Fri, 11 Dec 2026 20:35:06 +0100
X-Gmail-Original-Message-ID: <CAJZ5v0jSQvdA5y1rt9TD47EOAi6EW-sMpxTO3f3bM9OHMxATPQ@mail.gmail.com>
X-Gm-Features: Aa3M54oGXDyP48aBDWHbucvxQTbqVdWDnrdtvQRDGRPlHxe5VNhLsQBOi7mYPF0
Message-ID: <CAJZ5v0jSQvdA5y1rt9TD47EOAi6EW-sMpxTO3f3bM9OHMxATPQ@mail.gmail.com>
Subject: Re: [PATCH] ACPI: battery: Report discharging when state is 0 with
 nonzero rate on battery
To: hejtmanek.jaroslav@gmail.com
Cc: "Rafael J. Wysocki" <rafael@kernel.org>, Len Brown <lenb@kernel.org>, linux-acpi@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 10, 2026 at 4:08=E2=80=AFAM Jaroslav Hejtmanek via B4 Relay
<devnull+hejtmanek.jaroslav.gmail.com@kernel.org> wrote:
>
> From: Jaroslav Hejtmanek <hejtmanek.jaroslav@gmail.com>
>
> Some ASUS Vivobook systems (such as Vivobook 18 M1807HA and Vivobook 16
> M1607KA) have EC firmware that intermittently clears the discharging flag
> in _BST (returning battery->state =3D=3D 0) every 1-2 seconds while runni=
ng on
> battery and actively discharging (rate_now > 0, AC adapter offline).
>
> Because acpi_battery_get_property() falls through to FULL (at 100% charge=
)
> or NOT_CHARGING (below 100%) when battery->state =3D=3D 0, sysfs and UPow=
er
> flap between discharging and fully-charged/not-charging while unplugged.
>
> Mirror the existing power_supply_is_system_supplied() cross-check used fo=
r
> the inverse case (DISCHARGING with rate_now =3D=3D 0 on AC): when _BST re=
ports
> no discharging/charging/charge-limiting state, !battery_ac_is_broken, and
> rate_now is valid and nonzero, check power_supply_is_system_supplied()
> after releasing battery->property_lock. If the system is on battery,
> report POWER_SUPPLY_STATUS_DISCHARGING (and
> POWER_SUPPLY_CAPACITY_LEVEL_NORMAL instead of FULL).
>
> Closes: https://bugzilla.kernel.org/show_bug.cgi?id=3D222304
> Signed-off-by: Jaroslav Hejtmanek <hejtmanek.jaroslav@gmail.com>

There is a nit from Sashiko on this one:

https://sashiko.dev/#/patchset/20261210-acpi-battery-discharging-v1-1-1ce10=
2942f36%40gmail.com

which is worth addressing IMV.

> ---
>  drivers/acpi/battery.c | 35 ++++++++++++++++++++++++++++-------
>  1 file changed, 28 insertions(+), 7 deletions(-)
>
> diff --git a/drivers/acpi/battery.c b/drivers/acpi/battery.c
> index 1db23627a..801c2ff2e 100644
> --- a/drivers/acpi/battery.c
> +++ b/drivers/acpi/battery.c
> @@ -192,12 +192,19 @@ static bool acpi_battery_is_degraded(struct acpi_ba=
ttery *battery)
>                 battery->full_charge_capacity < battery->design_capacity;
>  }
>
> +static bool acpi_battery_has_nonzero_rate(struct acpi_battery *battery)
> +{
> +       return battery->rate_now !=3D ACPI_BATTERY_VALUE_UNKNOWN &&
> +              battery->rate_now > 0;
> +}
> +
>  static int acpi_battery_get_property(struct power_supply *psy,
>                                      enum power_supply_property psp,
>                                      union power_supply_propval *val)
>  {
>         int full_capacity =3D ACPI_BATTERY_VALUE_UNKNOWN, ret =3D 0;
>         struct acpi_battery *battery =3D to_acpi_battery(psy);
> +       bool check_on_battery =3D false;
>
>         /* run battery update only if it is present */
>         if (!acpi_battery_present(battery)) {
> @@ -244,12 +251,15 @@ static int acpi_battery_get_property(struct power_s=
upply *psy,
>                                 /* Full and zero rate. */
>                                 val->intval =3D POWER_SUPPLY_STATUS_NOT_C=
HARGING;
>                         }
> -               else if (battery->state & ACPI_BATTERY_STATE_CHARGE_LIMIT=
ING)
> -                       val->intval =3D POWER_SUPPLY_STATUS_NOT_CHARGING;
> -               else if (acpi_battery_is_charged(battery))
> -                       val->intval =3D POWER_SUPPLY_STATUS_FULL;
> -               else
> +               else if (battery->state & ACPI_BATTERY_STATE_CHARGE_LIMIT=
ING) {
>                         val->intval =3D POWER_SUPPLY_STATUS_NOT_CHARGING;
> +               } else {
> +                       val->intval =3D acpi_battery_is_charged(battery)
> +                               ? POWER_SUPPLY_STATUS_FULL
> +                               : POWER_SUPPLY_STATUS_NOT_CHARGING;
> +                       check_on_battery =3D !battery_ac_is_broken &&
> +                                          acpi_battery_has_nonzero_rate(=
battery);
> +               }
>                 break;
>         case POWER_SUPPLY_PROP_PRESENT:
>                 val->intval =3D acpi_battery_present(battery);
> @@ -319,10 +329,13 @@ static int acpi_battery_get_property(struct power_s=
upply *psy,
>                 else if (test_bit(ACPI_BATTERY_ALARM_PRESENT, &battery->f=
lags) &&
>                         (battery->capacity_now <=3D battery->alarm))
>                         val->intval =3D POWER_SUPPLY_CAPACITY_LEVEL_LOW;
> -               else if (acpi_battery_is_charged(battery))
> +               else if (acpi_battery_is_charged(battery)) {
>                         val->intval =3D POWER_SUPPLY_CAPACITY_LEVEL_FULL;
> -               else
> +                       check_on_battery =3D !battery_ac_is_broken &&
> +                                          acpi_battery_has_nonzero_rate(=
battery);
> +               } else {
>                         val->intval =3D POWER_SUPPLY_CAPACITY_LEVEL_NORMA=
L;
> +               }
>                 break;
>         case POWER_SUPPLY_PROP_MODEL_NAME:
>                 val->strval =3D battery->model_number;
> @@ -338,6 +351,14 @@ static int acpi_battery_get_property(struct power_su=
pply *psy,
>         }
>
>         mutex_unlock(&battery->property_lock);
> +
> +       if (check_on_battery && !power_supply_is_system_supplied()) {
> +               if (psp =3D=3D POWER_SUPPLY_PROP_STATUS)
> +                       val->intval =3D POWER_SUPPLY_STATUS_DISCHARGING;
> +               else
> +                       val->intval =3D POWER_SUPPLY_CAPACITY_LEVEL_NORMA=
L;
> +       }
> +
>         return ret;
>  }
>
>
> ---
> base-commit: 292ac9b693fa0ccb541abb54c60a8507507ce364
> change-id: 20261210-acpi-battery-discharging-35fdbffd2fbd
>
> Best regards,
> --
> Jaroslav Hejtmanek <hejtmanek.jaroslav@gmail.com>
>
>
