Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797367258;
	b=KbKAY11tKdapiLjZ2p9B3Ecxom9LpErZL3V6ArVBFTjkSVa+IOU9REtS9cL9d9VTsQ1Q
	 07Dy/P1PiTOTazgczjc2w46azW6BT/EjrPnoQG0InpwoOtDtCC9QqVDszaa49in8/OBAd
	 Y0F45pnJ12/7Kx8m9/iMGD1jpoRfedcUvBUQ1F5908O4zuOVRNIE2PZe2MLhBbOOT013Y
	 e/3tpLSjMbyt3iFIa9yonI6V9USSZAkg0vHxwjKYRhdgmk5y5BHauJfmgetQ0ukZ3uHX5
	 aU4t1xaYewLQSfQBoPDHVHogXxZOiBb16E2JUWuOuUkDWeqzvRE09nUKTQb/PvqFxIQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797367258;
	h=Received:DKIM-Signature:Received:X-Gm-Message-State:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:
	 X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=jLEipj5LLcPBKwkGhZQGxBr2vpSrXM+RhM2Mjqv2f6A=;
	b=3yV5RlftJuVz07iAdXPh5vySEktmXYQGYwRGs5tc3wVZPnegUMCJBiOXFCcRGYnZlPS0
	 XQ30ruLdwjaSW9ZtzERXRtg/gTvUqlS6cY07Na756fbyZ2zdGGioHdaV/IOdUC1S73wQ1
	 QO548NeoMUbIY+ol8x81QikYktnD/+nLKbLVYGMJdW5By9TRuUdf3lmLRtALh/QzwtI7Q
	 X1rTvkmB7CkEb0A4tksfzlepoh+WSHnlGdn1PrtPd1UTn86/T5slufshPgjSVHpUqCO8o
	 h8Qf/Px/SL8ZCYQx/KtsE2+eZe1b/02qi20XAx0wGa5HtPljH8kkrhf0+AOp2huBulw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cOsKixhQ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2ABED606A321
	for <linux-acpi@vger.kernel.org>; Tue, 15 Dec 2026 20:40:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cOsKixhQ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BF7E91F01565
	for <linux-acpi@vger.kernel.org>; Tue, 15 Dec 2026 20:40:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797367257;
	bh=jLEipj5LLcPBKwkGhZQGxBr2vpSrXM+RhM2Mjqv2f6A=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=cOsKixhQo8Zp3ex0BnXvfpeIDceIdgVtw06VCHHLypbB+SFSLlEF35E30kfNpc1QV
	 Bo3YG2pcnjxnd0uWmR3bEocP/KzOwWFUj+74QhhVMCAqZwEZTEuhq1UewcPTFK4fo8
	 IXAxwAVtl8tvH1dEFAtZbN0yuB+ZzTUJu2OiS62xkJ7H9uflj8YtCR9/AmSmMkGydi
	 hn7WvZx/rS6CNty3llS4e0ngGnm0hcCDoKYk2Ja0MKgPjO/cx+z2Lc/LtQ84lWsJt8
	 z7heGqSsrAxdHSdtXuQu3puKvSU2TIEHzvtm/BSMzmD79A2vXLXVCLCAf7eNjRYVFT
	 V47FV+uYzf7jQ==
Received: by mail-lf1-f46.google.com with SMTP id 2adb3069b0e04-5c39bb7c053so773771e87.1
        for <linux-acpi@vger.kernel.org>; Tue, 15 Dec 2026 12:40:57 -0800 (PST)
X-Gm-Message-State: AB4q+uFRLHpVYyR7H74kSN6CXs9P8+9gMyiPozLKzZ2wyYWr/HZle6gC
	0SPm72qLq2kQxZ3XVcu22IeYkxgjX77FbVY1MoriUyYtmgkH1t22pHHl4mu5sgQS30f7T4ssDJn
	lNIfml+otjaiz+Fe2DPs2jOW/M9O0N0U=
X-Received: by 2002:a05:6512:3d12:b0:5c3:a6fa:4f27 with SMTP id
 2adb3069b0e04-5c54bca410emr160092e87.8.1797367256187; Tue, 15 Dec 2026
 12:40:56 -0800 (PST)
X-Mailing-List: linux-acpi@vger.kernel.org
List-Id: <linux-acpi.vger.kernel.org>
List-Post: <mailto:linux-acpi@vger.kernel.org>
List-Help: <mailto:linux-acpi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-acpi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-acpi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-acpi+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <5127992.GXAFRqVoOG@rafael.j.wysocki> <3457133.44csPzL39Z@rafael.j.wysocki>
In-Reply-To: <3457133.44csPzL39Z@rafael.j.wysocki>
From: "Rafael J. Wysocki (Intel)" <rafael@kernel.org>
Date: Tue, 15 Dec 2026 21:40:44 +0100
X-Gmail-Original-Message-ID: <CAJZ5v0gO+_4rxs7e2HbOTpkzdmkTpTD2sn+fauVy1fV-CdL0pg@mail.gmail.com>
X-Gm-Features: Aa3M54rlE_BX_S6EQhf7dVA3EsxEveyeKqHtzeyaQGl8Q2rEVdYbpwC_O9wIkwc
Message-ID: <CAJZ5v0gO+_4rxs7e2HbOTpkzdmkTpTD2sn+fauVy1fV-CdL0pg@mail.gmail.com>
Subject: Re: [PATCH v1 03/14] ACPI: PM: Make acpi_power_transition() check power_resources
To: Linux ACPI <linux-acpi@vger.kernel.org>
Cc: Linux PM <linux-pm@vger.kernel.org>, 
	Andy Shevchenko <andriy.shevchenko@linux.intel.com>, Elijah Mock <elijah@elijahmock.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 15, 2026 at 8:44=E2=80=AFPM Rafael J. Wysocki <rafael@kernel.or=
g> wrote:
>
> From: "Rafael J. Wysocki" <rafael.j.wysocki@intel.com>
>
> Since the majority of acpi_power_transition() callers check
> power.flags.power_resources before calling it, add that check to
> acpi_power_transition() itself and remove it from those callers.
>
> No intentional functional impact.
>
> Signed-off-by: Rafael J. Wysocki <rafael.j.wysocki@intel.com>

Sashiko wants me to modify this specific patch:

https://sashiko.dev/#/patchset/5127992.GXAFRqVoOG%40rafael.j.wysocki

and I'll do it later.

The series is targeting 7.6 anyway.

> ---
>  drivers/acpi/device_pm.c | 28 ++++++++++++----------------
>  drivers/acpi/power.c     |  3 ++-
>  2 files changed, 14 insertions(+), 17 deletions(-)
>
> diff --git a/drivers/acpi/device_pm.c b/drivers/acpi/device_pm.c
> index d975700936e8..b931716a7e99 100644
> --- a/drivers/acpi/device_pm.c
> +++ b/drivers/acpi/device_pm.c
> @@ -227,16 +227,13 @@ int acpi_device_set_power(struct acpi_device *devic=
e, int state)
>                                 goto end;
>                 }
>
> -               if (device->power.flags.power_resources)
> -                       result =3D acpi_power_transition(device, target_s=
tate);
> +               result =3D acpi_power_transition(device, target_state);
>         } else {
>                 int cur_state =3D device->power.state;
>
> -               if (device->power.flags.power_resources) {
> -                       result =3D acpi_power_transition(device, ACPI_STA=
TE_D0);
> -                       if (result)
> -                               goto end;
> -               }
> +               result =3D acpi_power_transition(device, ACPI_STATE_D0);
> +               if (result)
> +                       goto end;
>
>                 if (cur_state =3D=3D ACPI_STATE_D0) {
>                         int psc;
> @@ -466,15 +463,14 @@ int acpi_device_update_power(struct acpi_device *de=
vice, int *state_p)
>                 if (result)
>                         return result;
>         } else {
> -               if (device->power.flags.power_resources) {
> -                       /*
> -                        * We don't need to really switch the state, bu w=
e need
> -                        * to update the power resources' reference count=
ers.
> -                        */
> -                       result =3D acpi_power_transition(device, state);
> -                       if (result)
> -                               return result;
> -               }
> +               /*
> +                * We don't need to really switch the state, but we need =
to
> +                * update the power resources' reference counters.
> +                */
> +               result =3D acpi_power_transition(device, state);
> +               if (result)
> +                       return result;
> +
>                 device->power.state =3D state;
>         }
>         if (state_p)
> diff --git a/drivers/acpi/power.c b/drivers/acpi/power.c
> index c77342a584f0..c70e415dafed 100644
> --- a/drivers/acpi/power.c
> +++ b/drivers/acpi/power.c
> @@ -854,7 +854,8 @@ int acpi_power_transition(struct acpi_device *device,=
 int state)
>         if (!device || (state < ACPI_STATE_D0) || (state > ACPI_STATE_D3_=
COLD))
>                 return -EINVAL;
>
> -       if (device->power.state =3D=3D state || !device->flags.power_mana=
geable)
> +       if (device->power.state =3D=3D state || !device->flags.power_mana=
geable ||
> +           !device->power.flags.power_resources)
>                 return 0;
>
>         if ((device->power.state < ACPI_STATE_D0)
> --
> 2.51.3
>
>
>
>
>
