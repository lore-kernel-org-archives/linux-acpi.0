Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797282418;
	b=GUoHpKX7IZF8rvTiNsK5BcfKQUcXZs57EGwjB8Xk1vplFl6pwbS6O13IfZTc91PJc+dk
	 YK2xVw8fUPYg7rQD90zJmM2uo6Ud28/QgJzW7OUCWSbz4ZuvrSm/BVWt4mN28N3g7yTS9
	 ykQgEnsvDMY+cMxHvMOG8sSX2vaYHX3NOg9tLnZahNza0RBiUyOshzAi/mqQJYsz8Wlvc
	 4caJtj+2XJr56vG/FPlFo7bLkYQ30YgHSYOhxnGgWQ6ZwNkUAYlYDaJYUoHJdhrzxhWLS
	 BV1aMD8QbGCxRV+X9USWENGe+whOpomfLQ0Y/4fy73ALKhopoYB2ZwCUi2uWzay4Ikg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797282418;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=AQgzFIkpy6hyIJzcIwf37+/NX7i2lzXvXw0Io0Ix2LQ=;
	b=2fcMJFjXjiiQhS8QZz09iCOs2paoWbx8Zkrpfkbc9I4CmPe2dAS8z87rZhNOnpyjxUJI
	 p8f8nJgJpEIb4Uv82ERFzrOQ2HnhBGw9jZoLpKHGXxfFVcDGgxErKEsoPIg3DGM0gT748
	 ohvXafL/FnXfcmTgMGCJX3Q9nB0bVbHWltOlo2joljBE5vzlcQuY9OeQZA7b6ZtxF0UQa
	 I+6bQzi0sDAdAfGy287m94uW2bbD7mJCvEBY2ejB1MonaRZ9Fw4ArO7oV+BXqoOlD4r4j
	 fpG3V+Dbdu6PNBS3dyKRNgOBzGNzywn36kjhrFoFeJdpMwC6PEPyaC570O1sa/ptORQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="It3mN2R/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B441C60A261B
	for <linux-acpi@vger.kernel.org>; Mon, 14 Dec 2026 21:06:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=It3mN2R/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5F48C1F01811
	for <linux-acpi@vger.kernel.org>; Mon, 14 Dec 2026 21:06:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797282418;
	bh=AQgzFIkpy6hyIJzcIwf37+/NX7i2lzXvXw0Io0Ix2LQ=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=It3mN2R/doWZtWAajCf1pCH/7A1th3+FhcMv5jOLYVulNTybNcAG9wDnvYJBkAHYc
	 gStMC21E7Jw3ownoqsz0FxCexB5vA/tTdadwpd6Nbq5KamxP3t1QUmKU6qJNFZt2Y+
	 8HFUaGS7RAdcmi4YR7l/UT+UuHyUbSJOV2zDnjEUVjjksag+UE9A4FN9kGZsOccw2E
	 XQrMg04AmWdh6RxG3auC2zTf8HWcpa1IcksbntJx23kOECxUlht4Noi0XzoyIFq0Xl
	 l4iRjZB4tZpPSLhn7VQ5Gxtt1x1dO02P65AwjnWHZGV4RfwfPf1+wteicVEbFg6GiV
	 zpxTETzvxFx4g==
Received: by mail-lf1-f50.google.com with SMTP id 2adb3069b0e04-5c3a2facce9so2626417e87.2
        for <linux-acpi@vger.kernel.org>; Mon, 14 Dec 2026 13:06:58 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErGQot3nmYk7rvBjJzlKT5zxmiP7Y3I0KwdtAWSp8oyAsIYwCH0uSCW3m0aCjrzEwUUsmSlWZcqAPP3b@vger.kernel.org
X-Gm-Message-State: AB4q+uE3iR40rCq21D4ajAK/gWrRU+fuo7Y6nu66Eb7iVD9luUjHUgm5
	vTS/sJWRDhQRi3jJIXbI/MujhSYnyiKk8T3xtcV/IgapxXrWZBul2qid3SiuB3NvgJ8cGYOrugb
	VA1N6iEygNnDFE0rYvwGlpeC/skIYLl0=
X-Received: by 2002:a05:6512:b95:b0:5bf:e7d5:c22e with SMTP id
 2adb3069b0e04-5c5189e777bmr1967582e87.65.1797282416826; Mon, 14 Dec 2026
 13:06:56 -0800 (PST)
X-Mailing-List: linux-acpi@vger.kernel.org
List-Id: <linux-acpi.vger.kernel.org>
List-Post: <mailto:linux-acpi@vger.kernel.org>
List-Help: <mailto:linux-acpi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-acpi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-acpi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-acpi+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261214-acpi-battery-discharging-v2-1-92388f82a7cd@gmail.com>
In-Reply-To: <20261214-acpi-battery-discharging-v2-1-92388f82a7cd@gmail.com>
From: "Rafael J. Wysocki (Intel)" <rafael@kernel.org>
Date: Mon, 14 Dec 2026 22:06:44 +0100
X-Gmail-Original-Message-ID: <CAJZ5v0jiOVec3DC8j24Ve-FXEPP6Gw-BbbmCLHHbcaj7Z7dO0g@mail.gmail.com>
X-Gm-Features: Aa3M54omwTbCLNj7b5CYvdOYeqpa1YEvDTxO07Wyt_FaOWepN4-Cwwrr2v8hw1k
Message-ID: <CAJZ5v0jiOVec3DC8j24Ve-FXEPP6Gw-BbbmCLHHbcaj7Z7dO0g@mail.gmail.com>
Subject: Re: [PATCH v2] ACPI: battery: Report discharging when state is 0 with
 nonzero rate on battery
To: hejtmanek.jaroslav@gmail.com
Cc: "Rafael J. Wysocki" <rafael@kernel.org>, Len Brown <lenb@kernel.org>, linux-acpi@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 14, 2026 at 12:20=E2=80=AFPM Jaroslav Hejtmanek via B4 Relay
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
> ---
> Changes in v2:
> - Use acpi_battery_has_nonzero_rate() in the ACPI_BATTERY_STATE_CHARGING
>   branch as well (suggested by Sashiko / Rafael).
> - Link to v1: https://patch.msgid.link/20261210-acpi-battery-discharging-=
v1-1-1ce102942f36@gmail.com
>
> To: "Rafael J. Wysocki" <rafael@kernel.org>
> To: Len Brown <lenb@kernel.org>
> Cc: linux-acpi@vger.kernel.org
> ---
>  drivers/acpi/battery.c | 38 +++++++++++++++++++++++++++++---------
>  1 file changed, 29 insertions(+), 9 deletions(-)
>
> diff --git a/drivers/acpi/battery.c b/drivers/acpi/battery.c
> index 1db23627a..8e569b386 100644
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
> @@ -237,19 +244,21 @@ static int acpi_battery_get_property(struct power_s=
upply *psy,
>                 else if (battery->state & ACPI_BATTERY_STATE_CHARGING)
>                         /* Check the rate and capacity to validate the st=
atus. */
>                         if (!acpi_battery_is_full(battery) ||
> -                           (battery->rate_now !=3D ACPI_BATTERY_VALUE_UN=
KNOWN &&
> -                            battery->rate_now > 0)) {
> +                           acpi_battery_has_nonzero_rate(battery)) {
>                                 val->intval =3D POWER_SUPPLY_STATUS_CHARG=
ING;
>                         } else {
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
> @@ -319,10 +328,13 @@ static int acpi_battery_get_property(struct power_s=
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
> @@ -338,6 +350,14 @@ static int acpi_battery_get_property(struct power_su=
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

Applied as 7.5 material, thanks!
