Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.227.15.15
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798488951;
	b=KVuii7jEBrhCNMHwFsF2Zyq2BPi+x+z78EdwMxs4f1V6nPBJh9pgiMDTz9p+aT8XpJNb
	 VvaVH48WASsuqrvbjwv8eiTCCJ7hhSHy5EEszhBxsyGOaIwagvrCZnZpPu+4ao2XHa+Zt
	 jZyGK9xRHJA0VbZYVLCno6ruEisxUSBSPw0Gxmf2sUgsJSH0Yk6CAB+rne2+3baxRZuvi
	 hkQcyrgeMiqGPGkdmNgY4U/jg/NwBWafB+heDwwq4mS4QOXRHk6gawZdFDlyiizI8OqEV
	 Kk7MWcT22FOMTFXkod+hw4fhZLy3F6ag1Dasxwwbq7kTkKNQ9/ZbXj8tDN6nIpoOBIA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798488951;
	h=DMARC-Filter:DKIM2-Signature:Message-Instance:DKIM-Signature:
	 X-UI-Sender-Class:Received:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Provags-ID:X-Spam-Flag:
	 UI-OutboundReport;
	bh=jL6hpcmXRemUYo3hKCMm8Wqa6gF46DmVvb+0Fy4Ko8Q=;
	b=mnJQbOBBluS1ATu7mWkr7JjsvJAMC/n7okfoiBlL27Jql/V4BvsvyjPUv8v4yPtYLO25
	 vaXX2RevskbIDz5K03UUI7lHR5VmSu7I8kwz5lDR6OFMhrTGEaiBXqfNEB3yJCqmyOsQq
	 Js80yYXLpTy8lXYIop2L12VEyiU0jzSwMoy/cnT8Z8nVrH/3N5zxdod+Ox6oKAQhgmWhi
	 l/2gkvmipFvc1jZMj6IVMyNTkO66Y0lpEqmNiruYz/xiBEqld5uZvUXcUxitLXEZ92E34
	 lNlP/XdclgET9a53KGB6x7hAiEsTAbwWy0vymGFwzrW6by+6bpBF5jejZFbpV7shL7A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmx.de;
	spf=pass smtp.mailfrom=gmx.de;
	dkim=pass header.d=gmx.de header.i=w_armin@gmx.de header.a=rsa-sha256 header.s=s31663417 header.b=l3IqOtjc;
	arc=none smtp.remote-ip=212.227.15.15
Received: from mout.gmx.net (mout.gmx.net [212.227.15.15])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8283B606A31F
	for <linux-acpi@vger.kernel.org>; Mon, 28 Dec 2026 20:15:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8283B606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=gmx.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmx.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmx.de header.i=w_armin@gmx.de header.a=rsa-sha256 header.s=s31663417 header.b=l3IqOtjc
DKIM2-Signature:  i=1; m=1; t=1798488948;
 mf=PFdfQXJtaW5AZ214LmRlPg==;
 rt=PGxpbnV4LWFjcGlAdmdlci5rZXJuZWwub3JnPg==;
 d=gmx.de;
 s=s31663417:rsa-sha256:c05hQnaA2Cthx0jJTZii15rz4k0l
   Y6zDdE33FI+44yNyqjovZxvhuJ7L+k7VCG9ul0pR2mCSjrt6Ui2UrUgDIM7EudScrgVww0GG2+I
   eyfkTBgFnjhosq+oxJw4ueNdreznc4MzhdexXsvX0FsYi9aEorz0h6b5DzP6WK7aIQDzyJLsonu
   bkTBnBTT/GXZF7WgQCgS6IbLutb8EXI+HfbGAAj5MzaPY4ZDyxHpYmZymGDDlDRUbWnJZ8ARd4b
   r1Sd+8BBYUkzk53UsqNuuv9s4ZykMalfnyhJG4eoRT2p3Cj6BnaVunxpTmN2jDHIZ1bmMdQM+ME
   wdRwQDxbUiZ6dQ==;
Message-Instance:  m=1;
 h=sha256:
   BvIIJfB5hvhmPDdR5XDo837KTT7OVK37MNP7XZftWTA=:
   elOgCOkIbdM8egFQ5rFbOlf9MzR6Y9pHJ5dXVhqsoX4=,
  sha512:
   4YcOj38u7uGdsUiS1YgJpcy2Jb+XN9Oe7JUii7vD/9GsMGHrcNZxZrILDk/XBplV6wg0X4seqqopHCqTylcVUw==:
   35XnZ4QO/ln/hxE4m9TOGTfjdvAukMYn5i2UmbdyL+yXzRwvek0lArE5AU7RJs5lNMcCDQq8Dgfb2poSYDtRtQ==;
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmx.de;
	s=s31663417; t=1798488948; x=1799093748; i=w_armin@gmx.de;
	bh=jL6hpcmXRemUYo3hKCMm8Wqa6gF46DmVvb+0Fy4Ko8Q=;
	h=X-UI-Sender-Class:Message-ID:Date:MIME-Version:Subject:To:Cc:
	 References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:cc:content-transfer-encoding:
	 content-type:date:from:message-id:mime-version:reply-to:subject:
	 to;
	b=l3IqOtjckgctNd5ncWAs7dFNjZMS7wYcE19GTUXXnE8X5e5A2ruaS/DXyn+qAosq
	 lDg5mks1baKaVfqIVDIXfd8ppXHy2BXwF3oxYbKGzP44oKI3veGPBv8f+z8osocKM
	 3Ac8SeTV1UWxNybgFKshAAOgTEukw8t1+MshR5LQtJXnCGVNiJCkh4girak1oIVR4
	 SesewvASIrp2GdOIAAEbsMLHZFI2Q2noD1qS/4HpmuC87Pn5OoxEQxhCt+jNa3rRo
	 DLgU1pajBP4QYdFAed0fWhBftZd2RjvGhkxqB65Zi54IpYCcMDK5M6C+FJIL/4ul3
	 aC5uHzLHVm5sis+J8A==
X-UI-Sender-Class: 724b4f7f-cbec-4199-ad4e-598c01a50d3a
Received: from client.hidden.invalid by mail.gmx.net (mrgmx004
 [212.227.17.190]) with ESMTPSA (Nemesis) id 1N17UW-1yRl0Q0xfG-00tRek; Mon, 28
 Dec 2026 21:15:48 +0100
Message-ID: <463b19af-6e6b-46d6-beb0-7043e5de8ca6@gmx.de>
Date: Mon, 28 Dec 2026 21:15:47 +0100
X-Mailing-List: linux-acpi@vger.kernel.org
List-Id: <linux-acpi.vger.kernel.org>
List-Post: <mailto:linux-acpi@vger.kernel.org>
List-Help: <mailto:linux-acpi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-acpi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-acpi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-acpi+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] ACPI: AC: send wakeup event on state change
To: Mary Marchini <mail@marym.dev>, "Rafael J. Wysocki" <rafael@kernel.org>,
 Len Brown <lenb@kernel.org>
Cc: linux-acpi@vger.kernel.org, Mario Limonciello <mario.limonciello@amd.com>
References: <20261222-wake-onac-v1-1-4f4882160a7a@marym.dev>
Content-Language: en-US
From: Armin Wolf <W_Armin@gmx.de>
In-Reply-To: <20261222-wake-onac-v1-1-4f4882160a7a@marym.dev>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: quoted-printable
X-Provags-ID: V03:K1:NawhAENr9Ha6oDU3vMOlbCdsfCF1zU745nKIJFdQAx6ggNf9FnJ
 Mf6vKffJ6TxyUC7uv/rd2xNYUXWyGnvTXxTeGWXdZ8oGB2lhHGvJuBM7bntbHYMNXedcLlY
 Ms8avCdvsG5Ikmnores6nyawNmzujFqtqzflCJenpiI0cBXYVmLJjfD5d1D0+2fI9HM5+bl
 2R2B31v7fxoX05bGOH+AQ==
X-Spam-Flag: NO
UI-OutboundReport: notjunk:1;M01:P0:Ey8sVmcrm8E=;i3Q17WlyxQ+pxpX9tuiUHIx8TVH
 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
 ZIUzEs0iopIhvnVU4l5j4co9

Am 23.12.26 um 04:55 schrieb Mary Marchini:

> Plugging/unplugging a power adapter wakes the system from hardware sleep=
,
> but the Linux kernel will immediately and unconditionally put it back to
> sleep unless there's another interrupt active. In certain situations, fu=
lly
> waking up on AC state change is desirable though. For example, a closed-=
lid
> laptop turning on when plugged into a powered USB dock can be a better
> experience than having to open the lid for the laptop to wake up.
>
> Make the `ac` driver wakeup-capable, and then have it send a PM wakeup
> event on state change. The default behavior is preserved by having the
> device's `power/wakeup` set to `disabled` by default, so wakeup on
> plug/unplug is opt-in.
>
> Also add a `phys_dev` field to `struct acpi_ac` so that the device can b=
e
> accessed in `acpi_ac_notify`, following the pattern already present in
> `drivers/acpi/battery.c` (where it's also used for wakeup events).
>
> Signed-off-by: Mary Marchini <mail@marym.dev>
> ---
> v1:
> Different implementation of [1], following Armin's and Rafael's suggesti=
on
> to move the implementation to the ACPI power supply device and to use th=
e
> existing `power/wakeup` machinery.
>
> [1]: https://lore.kernel.org/r/20250208162210.3929473-5-superm1@kernel.o=
rg
> ---
>   drivers/acpi/ac.c | 7 +++++++
>   1 file changed, 7 insertions(+)
>
> diff --git a/drivers/acpi/ac.c b/drivers/acpi/ac.c
> index cac01b97f690..cce118924f49 100644
> --- a/drivers/acpi/ac.c
> +++ b/drivers/acpi/ac.c
> @@ -44,6 +44,7 @@ struct acpi_ac {
>   	struct power_supply *charger;
>   	struct power_supply_desc charger_desc;
>   	struct acpi_device *device;
> +	struct device *phys_dev;
>   	unsigned long long state;
>   	struct notifier_block battery_nb;
>   };
> @@ -135,6 +136,7 @@ static void acpi_ac_notify(acpi_handle handle, u32 e=
vent, void *data)
>   		acpi_notifier_call_chain(ACPI_AC_CLASS, acpi_device_bid(adev),
>   					 event, ac->state);
>   		power_supply_changed(ac->charger);
> +		acpi_pm_wakeup_event(ac->phys_dev);
>   	}
>   }
>  =20
> @@ -218,6 +220,7 @@ static int acpi_ac_probe(struct platform_device *pde=
v)
>   	if (!ac)
>   		return -ENOMEM;
>  =20
> +	ac->phys_dev =3D dev;
>   	ac->device =3D adev;
>  =20
>   	platform_set_drvdata(pdev, ac);
> @@ -240,6 +243,8 @@ static int acpi_ac_probe(struct platform_device *pde=
v)
>   	pr_info("AC Adapter [%s] (%s-line)\n", acpi_device_bid(adev),
>   		str_on_off(ac->state));
>  =20
> +	device_set_wakeup_capable(ac->phys_dev, true);
> +
>   	result =3D devm_acpi_install_notify_handler(dev, ACPI_ALL_NOTIFY,
>   						  acpi_ac_notify, ac);

Please also call device_init_wakeup(ac->phys_dev, false) when
devm_acpi_install_notify_handler() fails.

With that being fixed:
Reviewed-by: Armin Wolf <W_Armin@gmx.de>

>   	if (result)
> @@ -274,6 +279,8 @@ static void acpi_ac_remove(struct platform_device *p=
dev)
>   	struct acpi_ac *ac =3D platform_get_drvdata(pdev);
>  =20
>   	unregister_acpi_notifier(&ac->battery_nb);
> +
> +	device_init_wakeup(ac->phys_dev, false);
>   }
>  =20
>   static struct platform_driver acpi_ac_driver =3D {
>
> ---
> base-commit: 7161004595a766697526af856704f9cebad77ff6
> change-id: 20261222-wake-onac-d52c1a6171b0
>
> Best regards,
> --
> Mary Marchini <mail@marym.dev>
>
