Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796239811;
	b=v9hz2C8Hr7AyHDgJeU534Pe0Gh0BxC/+Fy7CQ2PuJqahrtk0i0yUIlkafR/4Hhh3tgwy
	 PxNhflcKTzZgSqRXpP4wwa7InWHSWTJyW42hpPQCHDHL1uPqlY55vm8k/nLMnXLY4C6Ir
	 xIqGTleofr7y+fWsZ6jKClNehLNx1r9jn3e2zW7G0kYAK+j6UJktTEw7/jtqD6GC4r9GX
	 qByxWf8c8QhfrDfa6mkoQ+f6lDi1dpApshL4qJo8/TfTLfqypDQniStoVff1XNwBJRIMQ
	 Od6q8aXNE0LmZE/2yE6ewN14HOz+4lw8dYLSOhyyzqnsw9G0M1VVSfIX8f6rmqEk3bQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796239811;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=hUfLUvc80hThbU5xtS9LCckgEdIgwG0I/bUvUSnE1sg=;
	b=tJ2eabnjlzyXYO+sr+zDOK2+v6f+L5MbAwFTP0u71kT1opKs0To0GEFC/xmaqp6H3nzO
	 6aihAb0hJMOyYt3egla5MDx0rUEHhiYdC9N5gooDA71FLz696/1YDSZe2pWRFGvSs+S5b
	 B4TBGhy1/o6Tl44qUEJoeNh7yGO9jMI/IbHo41NmLetks8oSEc25XRgk6V1dneq4YUKjl
	 ttP3t6EiOSIDdU5oCQMuQBa1jL+2+l4jwhD7nwRAv2P+x43jbTY844TrZIcIHp0n3Uxfo
	 cmaj+scmo4R344xM5u3GpGBJWFt+W7q7MN4Zdqo+epJJ5APKEDqmj3Ou0FWjNRccmXQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mJBio5AO;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7D7EE606A32D
	for <linux-acpi@vger.kernel.org>; Wed,  2 Dec 2026 19:30:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mJBio5AO
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 237901F00899
	for <linux-acpi@vger.kernel.org>; Wed,  2 Dec 2026 19:30:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796239811;
	bh=hUfLUvc80hThbU5xtS9LCckgEdIgwG0I/bUvUSnE1sg=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=mJBio5AO5sHBkRZlru4Gh3qw8kcdsd0V2jrmRshK77UCebboLVPH0SteV8hQ9I2Bg
	 Da1jeS0s8AO2GfgG3eg0VORB/wcJ1+f1r8UXQkFzfZFbXMjgbqLI9eVvqIyppVNdhI
	 8D4poquuVBaZLG4nACGh47axZMObrH+oU9AF1Z+TKLdtiHsEDHsPN2oJCqR8RqeM9s
	 MD384d6p75J+7VweRpXymOBrkQQe2XqkWmn6ORr2r6aZvjqJLme62F8VWWhUmqD1/I
	 ydhNRD2yBHwnikN358ToTiQadmgsfjt6y76/XQA9NuO/crEqXrr27eGn74+NJvkdgr
	 UlYsIPwAqdavg==
Received: by mail-lf1-f50.google.com with SMTP id 2adb3069b0e04-5c158c4c15fso239836e87.1
        for <linux-acpi@vger.kernel.org>; Wed, 02 Dec 2026 11:30:11 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErEFwRpmLeOhuCfT61hiCUbqmDwNqOcsQMS9jdEGgdSik6vEZ5eK+RAZFmLKPXs1d/ynWbuQege9/bUm@vger.kernel.org
X-Gm-Message-State: APuU4Z8ktHRsg2ru9QCY2Zj/9H9JH024E4Kyq0X45+8Zjw+zw59GX9sv
	dB8EIF7/4rXZSvI/vmZNVToSV/rHHd8o3tJIr7EXnd2Lm1xGWEosvpp0N3rj/Q9cnTrb8uiymHe
	Nt8KJHrkYQteoTYiOifqIDNclwAw3Xew=
X-Received: by 2002:a05:6512:104f:b0:5bf:ca51:e25d with SMTP id
 2adb3069b0e04-5c1bc85debcmr11281641e87.11.1796239809495; Wed, 02 Dec 2026
 11:30:09 -0800 (PST)
X-Mailing-List: linux-acpi@vger.kernel.org
List-Id: <linux-acpi.vger.kernel.org>
List-Post: <mailto:linux-acpi@vger.kernel.org>
List-Help: <mailto:linux-acpi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-acpi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-acpi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-acpi+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261126-ssd-fix-v2-1-32c91f6532e3@beagleboard.org>
In-Reply-To: <20261126-ssd-fix-v2-1-32c91f6532e3@beagleboard.org>
From: "Rafael J. Wysocki (Intel)" <rafael@kernel.org>
Date: Wed, 2 Dec 2026 20:29:55 +0100
X-Gmail-Original-Message-ID: <CAJZ5v0hDfmVNPVoJ+HOpRGjTh-4_OY6+eQtmToJGuvSsT1LEcA@mail.gmail.com>
X-Gm-Features: Aa3M54oCSBVbsKUy3WRs-dNc1XXl8d2mjAkrADtUbZJByMPye8O8C3XE0rsF5QE
Message-ID: <CAJZ5v0hDfmVNPVoJ+HOpRGjTh-4_OY6+eQtmToJGuvSsT1LEcA@mail.gmail.com>
Subject: Re: [PATCH v2] ACPI: power: Evaluate power resource _ON methods exclusively
To: Ayush Singh <ayush@beagleboard.org>
Cc: "Rafael J. Wysocki" <rafael@kernel.org>, Len Brown <lenb@kernel.org>, linux-acpi@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Nov 26, 2026 at 6:21=E2=80=AFPM Ayush Singh <ayush@beagleboard.org>=
 wrote:
>
> On the Lenovo Yoga Pro 7 14AKP10 (83KG, AMD Krackan), the NVMe drive in
> the second M.2 slot is frequently lost after resuming from s2idle:
>
>   pcieport 0000:00:02.1: broken device, retraining non-functional downstr=
eam link at 2.5GT/s
>   pcieport 0000:00:02.1: retraining failed
>   pcieport 0000:00:02.1: Data Link Layer Link Active not set in 100 msec
>   nvme nvme1: Disabling device after reset failure: -19
>
> The _ON methods of the two M.2 slots' power resources update a clock
> control register shared by both slots without any locking, and sleep in
> the middle of the update. Since the root ports are resumed
> asynchronously, the two methods can run concurrently, and one of them
> can undo the other's change, leaving that slot's reference clock
> disabled. Its link then never trains.
>
> The same symptom has been reported on the closely related IdeaPad Pro 5
> 14AKP10 (83JL) [0], which likely has the same problem and should be
> fixed by this as well.
>
> Evaluate power resource _ON methods one at a time using the
> acpi_evaluate_object_exclusive() helper. With this, 20/20
> s2idle cycles succeeded, versus failure within 1-2 cycles before.
> Also tested in normal laptop usage for a few days.
>
> [0]: https://ratatoskr.run/linux-pci/2026/04/6586201/t
>
> Suggested-by: Rafael J. Wysocki <rafael@kernel.org>
> Assisted-by: claude-opus-5-5
> Signed-off-by: Ayush Singh <ayush@beagleboard.org>
> ---
> On the Lenovo Yoga Pro 7 14AKP10 (83KG, AMD Krackan, BIOS QFCN29WW),
> the NVMe drive behind root port 00:02.1 (ACPI GPP3) is lost on nearly
> every s2idle resume, while the drive in the other M.2 slot (GP10) always
> comes back. Updating to the latest BIOS did not help, and neither did
> disabling SSD power management via kernel parameters or recovering the
> device from userspace.
>
> The "broken device, retraining non-functional downstream link at
> 2.5GT/s" / "retraining failed" messages come from the Target Speed quirk
> reacting to a link that cannot train at all. The actual cause is a race
> between the two slots' power resource _ON methods in firmware, which
> can leave one slot's reference clock disabled, as described in the
> patch. I can share the relevant AML and debug logs if useful.
>
> Testing: 20/20 s2idle cycles with real S0i3 residency, versus failure
> within 1-2 cycles without the patch. I have also done normal daily use
> testing outside of synthetic suspend.
>
> The IdeaPad Pro 5 14AKP10 (83JL) appears to have the same problem on
> the same root port [0].
>
> As suggested, we now use acpi_evaluate_object_exclusive
> unconditionally.
>
> [0]: https://ratatoskr.run/linux-pci/2026/04/6586201/t
> ---
> Changes in v2:
> - Switch to using acpi_evaluate_object_exclusive() unconditionally
> - Link to v1: https://lore.kernel.org/r/20261124-ssd-fix-v1-1-ee8ef43190b=
1@beagleboard.org
> ---
>  drivers/acpi/power.c | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
>
> diff --git a/drivers/acpi/power.c b/drivers/acpi/power.c
> index 23a4e207a01e..82c8af6f8c7a 100644
> --- a/drivers/acpi/power.c
> +++ b/drivers/acpi/power.c
> @@ -368,7 +368,7 @@ static int __acpi_power_on(struct acpi_power_resource=
 *resource)
>         struct acpi_power_dependent_device *dep;
>         acpi_status status =3D AE_OK;
>
> -       status =3D acpi_evaluate_object(handle, "_ON", NULL, NULL);
> +       status =3D acpi_evaluate_object_exclusive(handle, "_ON", NULL, NU=
LL);
>         if (ACPI_FAILURE(status)) {
>                 resource->state =3D ACPI_POWER_RESOURCE_STATE_UNKNOWN;
>                 return -ENODEV;
>
> ---

Unfortunately, this doesn't work for reasons explained by Sashiko:

https://sashiko.dev/#/patchset/20261126-ssd-fix-v2-1-32c91f6532e3%40beagleb=
oard.org

So after all, using a separate lock around _ON and _OFF evaluation is
a better approach.
