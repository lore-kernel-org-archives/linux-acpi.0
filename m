Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797016711;
	b=Onxfe71HNhkbT4XSpB2/VSKwfnVhRTBwvN/N8pJdwjdRQXE1k8JBVfrP2jZ2Xwas8mnq
	 AXHlNcqGe5+PI0Eb5sX3OG3Bw8g2NfoUUd1XZIfr4JH2uH45clx2JGz3MPmAAPCxRKLDr
	 GYuXLFl0SnFrLWPMYsiBdg0iZ59rkc+M5yftxb3W+ZqvwKah1BmS2AMSrfJyrprFO6Zr8
	 m/C9z4fjxRORZlMN51J5e6cXrJIL/89A859+ABusFXG28hfakCOkF8sUfSX4q9xCPrNO+
	 x3Bvfs1bCRAlRo6pG5hHSOtTWmIUcUcW9wP9DEGPSCaEMB5C/2AQqBrKvYi6iy6R5zQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797016711;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=JUpvJvg/SLwfE4IsYzCPPkAakHqcI3JAtrhbzIj2chM=;
	b=pBY60PF1iTx798OehnjGHOZRmLSWZNLwTV2zM2aeYkF1R62MJWxV+TlLsfy9sdXzRQek
	 p7S6LkszZmpIeYIpHkf5g+M5BVXjCIlmlu2mCWzT0DYXX4jQ4D50t/z2hVclrxPX7R1fz
	 2wX2DI3Zktne5MxWag1o+r5yqHGsMrMCrBPGIebnfeWRDn+h8zxOPAId4fAjMoFmiqPAr
	 c0XUmbO7+NlBNkzpVfwCVGIks/SetMAkK2JcnlaVPcJTEWDac66qoo+tt714kWsbF7ylO
	 gyLwYIWypP9Q7yP+VoqFEkjGppVZTmhgIJCsVddPjLQoTTtpTKWGD0FqiaTQhXFd2iA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=irEGignS;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F3FC7606A31D
	for <linux-acpi@vger.kernel.org>; Fri, 11 Dec 2026 19:18:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=irEGignS
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7DCC41F01566
	for <linux-acpi@vger.kernel.org>; Fri, 11 Dec 2026 19:18:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797016710;
	bh=JUpvJvg/SLwfE4IsYzCPPkAakHqcI3JAtrhbzIj2chM=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=irEGignSyG8EA20F/ea/XwpwOw7toqPxhX3zEYUDD59qvTNOMraPI0GLyDknuS4Xe
	 4a37Iu1ZmtC+dCEyKxXQh/kb5V3UD/PYxhRZfho+fHrs91D49UFBOLfCYh5dq2PZl0
	 90Pky1njUzeJriM1UCerePnaZjTTY1l94Cei7ttA4prjMZqrJjfJLBu8yK2Bcjubdz
	 OpS/4jFhFONUrpiR3I9URI0svdKoy3YiR15kVK7uAXR7GMpCDVxtyMWQGZdw+JivIi
	 Dsj2T1eXZkViih4rhYwH81MK10uhONKzcWzsXLQq4qURHDEq5P55z3sCYdGqj/DdIA
	 lwsUt8tzEwwZA==
Received: by mail-lf1-f52.google.com with SMTP id 2adb3069b0e04-5c3a4128725so947302e87.3
        for <linux-acpi@vger.kernel.org>; Fri, 11 Dec 2026 11:18:30 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErH2pEjAA+PpVP0xT5Sq8Pik2RJ5au6YTrLHfUHVzE3bn391qXfCQj97x1CdQQ3oifh3M5VNH3/Gzube@vger.kernel.org
X-Gm-Message-State: AB4q+uFY80rNkRY+gJJVeuNqKFD1kH3PWhh//W6MnYRWNf47U4kDSOLo
	clW2CVF/Qchi3xtJzaqES+aF8R0w9pmCWVwvMWZMygecI871Y7lmsw6x3wYgmwI9uxEcpFQbxk4
	aQQgDzsvh1/YwVAWw0ZxHDm7tk35JfdI=
X-Received: by 2002:a05:6512:a8a:b0:5b7:f75a:ea68 with SMTP id
 2adb3069b0e04-5c505533d95mr857623e87.35.1797016708900; Fri, 11 Dec 2026
 11:18:28 -0800 (PST)
X-Mailing-List: linux-acpi@vger.kernel.org
List-Id: <linux-acpi.vger.kernel.org>
List-Post: <mailto:linux-acpi@vger.kernel.org>
List-Help: <mailto:linux-acpi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-acpi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-acpi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-acpi+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261210-ssd-fix-v3-1-3cf8d2ec9ff8@beagleboard.org>
In-Reply-To: <20261210-ssd-fix-v3-1-3cf8d2ec9ff8@beagleboard.org>
From: "Rafael J. Wysocki (Intel)" <rafael@kernel.org>
Date: Fri, 11 Dec 2026 20:18:15 +0100
X-Gmail-Original-Message-ID: <CAJZ5v0gTXqaXkeB45zsjVpsFobf5+ue9Lnp=5c=x-RP-MeGh+Q@mail.gmail.com>
X-Gm-Features: Aa3M54r2CHCc8d7KDF1EqhAuv0f6BF7UdPfwOyeVnIuPxb13CBeOyUkizclvNjY
Message-ID: <CAJZ5v0gTXqaXkeB45zsjVpsFobf5+ue9Lnp=5c=x-RP-MeGh+Q@mail.gmail.com>
Subject: Re: [PATCH v3] ACPI: power: Serialize power resource _ON and _OFF methods
To: Ayush Singh <ayush@beagleboard.org>
Cc: "Rafael J. Wysocki" <rafael@kernel.org>, Len Brown <lenb@kernel.org>, linux-acpi@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 10, 2026 at 6:10=E2=80=AFAM Ayush Singh <ayush@beagleboard.org>=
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
> Evaluate power resource _ON and _OFF methods under a dedicated mutex,
> so that they cannot interleave with each other. A separate lock is used
> rather than acpi_evaluate_object_exclusive(), because the latter is
> shared with unrelated methods and held across OperationRegion handlers,
> which may runtime-resume devices and so evaluate _ON themselves.
>
> With this, 20/20 s2idle cycles succeeded, versus failure within 1-2
> cycles before.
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
> within 1-2 cycles without the patch. Earlier versions of this fix were
> also used normally for a few days.
>
> The IdeaPad Pro 5 14AKP10 (83JL) appears to have the same problem on
> the same root port [0].
>
> As suggested, v3 serializes both _ON and _OFF with a dedicated mutex in
> drivers/acpi/power.c, unconditionally. Since the lock is only shared by
> power resource methods, the deadlocks through battery/thermal methods and
> I2C bus locks pointed out for v2 no longer apply. The lock is still not
> recursive, so firmware whose _ON or _OFF accesses an OperationRegion that
> requires turning on another power resource would deadlock. I am not aware
> of any such firmware, but if that is a concern this can be limited to the
> affected machines with a DMI quirk again.
>
> [0]: https://ratatoskr.run/linux-pci/2026/04/6586201/t
> ---
> Changes in v3:
> - Use a dedicated mutex around both _ON and _OFF instead of
>   acpi_evaluate_object_exclusive(), which could deadlock through
>   OperationRegion handlers and left _OFF unserialized (Sashiko review)
> - Link to v2: https://lore.kernel.org/r/20261126-ssd-fix-v2-1-32c91f6532e=
3@beagleboard.org

Sashiko still complains and appears to have a point though:

https://sashiko.dev/#/patchset/20261210-ssd-fix-v3-1-3cf8d2ec9ff8%40beagleb=
oard.org

I guess we'll just need to do a quirk as you originally proposed
because those serializing locks cannot be used in all cases.

I'll look for your original patch.

> Changes in v2:
> - Switch to using acpi_evaluate_object_exclusive() unconditionally
> - Link to v1: https://lore.kernel.org/r/20261124-ssd-fix-v1-1-ee8ef43190b=
1@beagleboard.org
> ---
>  drivers/acpi/power.c | 18 ++++++++++++++++--
>  1 file changed, 16 insertions(+), 2 deletions(-)
>
> diff --git a/drivers/acpi/power.c b/drivers/acpi/power.c
> index 23a4e207a01e..ee6bed1a9bed 100644
> --- a/drivers/acpi/power.c
> +++ b/drivers/acpi/power.c
> @@ -68,6 +68,13 @@ static bool unused_power_resources_quirk;
>  static LIST_HEAD(acpi_power_resource_list);
>  static DEFINE_MUTEX(power_resource_list_lock);
>
> +/*
> + * Power resource _ON/_OFF methods may update hardware registers shared =
with
> + * other power resources without any locking in AML, and sleep in the mi=
ddle
> + * of the update, so do not let them interleave with each other.
> + */
> +static DEFINE_MUTEX(power_method_lock);
> +
>  /* ---------------------------------------------------------------------=
-----
>                               Power Resource Management
>     ---------------------------------------------------------------------=
----- */
> @@ -362,13 +369,20 @@ void acpi_device_power_remove_dependent(struct acpi=
_device *adev,
>                 acpi_power_resource_remove_dependent(entry->resource, dev=
);
>  }
>
> +static acpi_status acpi_power_evaluate(acpi_handle handle, char *method)
> +{
> +       guard(mutex)(&power_method_lock);
> +
> +       return acpi_evaluate_object(handle, method, NULL, NULL);
> +}
> +
>  static int __acpi_power_on(struct acpi_power_resource *resource)
>  {
>         acpi_handle handle =3D resource->device.handle;
>         struct acpi_power_dependent_device *dep;
>         acpi_status status =3D AE_OK;
>
> -       status =3D acpi_evaluate_object(handle, "_ON", NULL, NULL);
> +       status =3D acpi_power_evaluate(handle, "_ON");
>         if (ACPI_FAILURE(status)) {
>                 resource->state =3D ACPI_POWER_RESOURCE_STATE_UNKNOWN;
>                 return -ENODEV;
> @@ -426,7 +440,7 @@ static int __acpi_power_off(struct acpi_power_resourc=
e *resource)
>         acpi_handle handle =3D resource->device.handle;
>         acpi_status status;
>
> -       status =3D acpi_evaluate_object(handle, "_OFF", NULL, NULL);
> +       status =3D acpi_power_evaluate(handle, "_OFF");
>         if (ACPI_FAILURE(status)) {
>                 resource->state =3D ACPI_POWER_RESOURCE_STATE_UNKNOWN;
>                 return -ENODEV;
>
> ---
> base-commit: 988117cc1bb17338c586a4e21ade88b5397eac33
> change-id: 20261122-ssd-fix-6b7ab639796d
>
> Best regards,
> --
> Ayush Singh <ayush@beagleboard.org>
>
>
