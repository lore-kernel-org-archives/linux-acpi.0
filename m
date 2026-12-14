Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.17
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797260304;
	b=OAZs+IFUjo0h++Ue5GelUEzuTyf8AKnT6lBPn/zAPv+HfnGFM40PYS1UzpaSKBTdRNBt
	 UV2USyNNVCcK3QylG66zpFMxrKacc0Ui6qVDur/0rU26s40wubeQJGHYscrfVfnvGcKfX
	 S7CYPwEaZoTDuhJcA7JWe4gSeFnVpOOdddi9pw+L/8f+ulXGE9CoON5OGgsWGpxeGt8YD
	 aaCP+KVPwP+/b5FDQxYP7GONtG8/+6cyIsYSIB7TimOHTlK4AyUu5S/y60t65bJ13R3wr
	 wcAMcMjxL0PfiYnUUcOOFJbDWptBvNZxSkMqghcvhYRUvYGGCZxVn72Vk/+TnADs3DQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797260304;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:Date:To:cc:
	 Subject:In-Reply-To:Message-ID:References:MIME-Version:Content-Type;
	bh=hVkeo3nh4elkHYDDa58nDB4ombS3sxf/p+iO8FUdNtw=;
	b=LaFB4F16sG1/aB/jIiVYvxqqW49GZrBInBngBJL0E0ABPf8YqqOCRN0FEQxSc24myw/3
	 n8kJ37MxLLPNkVntwmxWEb+Qk2OJa+nmIbaOR9rjKBCi2UiQJu9j3YnLamHOhpOTHqf2c
	 17MvplG6hVx2lesenfDDWOWjNEa+rHfmo2zj9g89qa9CkFYOoXt7Ytav93jlO8sPphII1
	 yVctceU07haMUHDNyNhsYftxgTUkYBVFH5VobtfF0FKXyOCOXy0VwI2BuukFrh91nEsx0
	 xv8Olku1++FurkIY3AKh2wTrgjku+wQ30XMb7r7F55t4mPwdPg5y9lhwsCDjJY9UI0A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b="if/pfqA2";
	arc=none smtp.remote-ip=192.198.163.17
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A9827606A336;
	Mon, 14 Dec 2026 14:58:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A9827606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=if/pfqA2
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797260303; x=1828796303;
  h=from:date:to:cc:subject:in-reply-to:message-id:
   references:mime-version;
  bh=hVkeo3nh4elkHYDDa58nDB4ombS3sxf/p+iO8FUdNtw=;
  b=if/pfqA2njLYG+rVzHpDNkjbSIFENBx+q/rntxXi5mYsmYMLnyFftQAP
   AVQQKj5ewUaUg3CSEGgxzduYxKtsH74FS9DBj/31Gl7wr6jE3vLYCcvlX
   WRIOhlgXWIjKhcsdVF2/TUCDMrl8FBPKAzJ9UfHM1UVM4y59J4XHjsgBC
   1jUvAav/+DzyXxbRcu289ZOGdrNCZTqYM1S/P+bC+OnaZc84Qnxt5ebT9
   Ew6a9FTNt1zTevuuuczJ9Cw2fcNAtq7oc7hKr8G+p0rvPUA+3VWtEglql
   IqjEKBKez7cdcemOuEz/aUVSjw3hYZ3sZkcp3a6SGLkMUe7NAqbyRStus
   Q==;
X-CSE-ConnectionGUID: QYFEixHJSeuKPpFElrEzvA==
X-CSE-MsgGUID: 2YFtwph0T2WY68lFs9vw9w==
X-IronPort-AV: E=McAfee;i="6800,10657,11996"; a="6305005"
X-IronPort-AV: E=Sophos;i="6.29,100,1794902400"; 
   d="scan'208";a="6305005"
Received: from fmviesa013.fm.intel.com ([10.60.135.153])
  by fmvoesa111.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 14 Dec 2026 06:58:22 -0800
X-CSE-ConnectionGUID: voJjpm5OTQunwicPWcQI4A==
X-CSE-MsgGUID: FFqVM7iKQwulWnrWRrRQzg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,100,1794902400"; 
   d="scan'208";a="18661833"
Received: from ijarvine-mobl1.ger.corp.intel.com (HELO localhost) ([10.245.245.177])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 14 Dec 2026 06:58:19 -0800
From: =?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>
Date: Mon, 14 Dec 2026 16:58:16 +0200 (EET)
To: Stephan Lensky <linux@slensky.com>
cc: Takashi Iwai <tiwai@suse.com>, Jaroslav Kysela <perex@perex.cz>, 
    linux-sound@vger.kernel.org, Kevin Cuperus <cuperus.kevin@hotmail.com>, 
    Mark Brown <broonie@kernel.org>, Liam Girdwood <lgirdwood@gmail.com>, 
    "Rafael J. Wysocki" <rafael@kernel.org>, Hans de Goede <hansg@kernel.org>, 
    Len Brown <lenb@kernel.org>, linux-acpi@vger.kernel.org, 
    platform-driver-x86@vger.kernel.org, 
    =?ISO-8859-15?Q?Uwe_Kleine-K=F6nig?= <u.kleine-koenig@baylibre.com>
Subject: Re: [PATCH v2 2/5] ACPI/platform: Add MAX98390 to
 serial-multi-instantiate
In-Reply-To: <20261209225539.41646-3-linux@slensky.com>
Message-ID: <985008a5-689f-f184-f942-797c62e2260b@linux.intel.com>
References: <20261209225539.41646-1-linux@slensky.com> <20261209225539.41646-3-linux@slensky.com>
X-Mailing-List: linux-acpi@vger.kernel.org
List-Id: <linux-acpi.vger.kernel.org>
List-Post: <mailto:linux-acpi@vger.kernel.org>
List-Help: <mailto:linux-acpi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-acpi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-acpi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-acpi+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: multipart/mixed; boundary="8323328-683312086-1797260296=:1197"

  This message is in MIME format.  The first part should be readable text,
  while the remaining parts are likely unreadable without MIME-aware tools.

--8323328-683312086-1797260296=:1197
Content-Type: text/plain; charset=ISO-8859-15
Content-Transfer-Encoding: QUOTED-PRINTABLE

On Wed, 9 Dec 2026, Stephan Lensky wrote:

> From: Kevin Cuperus <cuperus.kevin@hotmail.com>
>=20
> The Samsung Galaxy Book4 Pro 360 (NP960QGK) describes its four MAX98390
> speaker amplifiers with a single ACPI device, _HID "MAX98390"
> (\_SB.PC00.I2C2.MX98), which has one I2cSerialBusV2 resource per
> amplifier at addresses 0x38, 0x39, 0x3c and 0x3d. "MAX98390" is not a
> valid ACPI or PNP ID, but it ships in the laptop's firmware, so list it
> with the other non-conforming IDs.
>=20
> Register the "MAX98390" hardware ID with the serial-multi-instantiate
> driver and add it to the ACPI scan ignore list so that the ACPI core
> creates a platform device for serial-multi-instantiate, which
> instantiates one I2C client named "max98390-hda" per amplifier, instead
> of a single I2C client for the first resource. The amplifiers have no
> interrupt lines, so the instances use IRQ_RESOURCE_NONE.
>=20
> The ASoC max98390 driver matches the "MX98390" ID used on Chromebooks
> and is not affected.
>=20
> Signed-off-by: Kevin Cuperus <cuperus.kevin@hotmail.com>
> [stephan: moved the ID to a non-conforming _HID section]
> Acked-by: Rafael J. Wysocki (Intel) <rafael@kernel.org>
> Signed-off-by: Stephan Lensky <linux@slensky.com>
> ---
> The scan.c hunk conflicts with commit 7a3eb8c45ff1 ("ACPI: Use named
> initializers for acpi_device_id arrays") in linux-pm's linux-next
> branch. The resolution is to add the entry as { .id =3D "MAX98390" }.
> ---
>  drivers/acpi/scan.c                             |  2 ++
>  drivers/platform/x86/serial-multi-instantiate.c | 13 +++++++++++++
>  2 files changed, 15 insertions(+)
>=20
> diff --git a/drivers/acpi/scan.c b/drivers/acpi/scan.c
> index 9218264f8da1..88fc8de61690 100644
> --- a/drivers/acpi/scan.c
> +++ b/drivers/acpi/scan.c
> @@ -1835,6 +1835,8 @@ static bool acpi_device_enumeration_by_parent(struc=
t acpi_device *device)
>  =09=09{"CLSA0100", },
>  =09=09{"CLSA0101", },
>  =09=09{"CLSA0102", },
> +=09=09/* Non-conforming _HID for MAX98390 already released by Samsung */
> +=09=09{"MAX98390", },
>  =09/*
>  =09 * Some ACPI devs contain SerialBus resources even though they are no=
t
>  =09 * attached to a serial bus at all.
> diff --git a/drivers/platform/x86/serial-multi-instantiate.c b/drivers/pl=
atform/x86/serial-multi-instantiate.c
> index ffec4f0a4992..f958136beb16 100644
> --- a/drivers/platform/x86/serial-multi-instantiate.c
> +++ b/drivers/platform/x86/serial-multi-instantiate.c
> @@ -409,6 +409,17 @@ static const struct smi_node tas2781_hda =3D {
>  =09.bus_type =3D SMI_AUTO_DETECT,
>  };
> =20
> +static const struct smi_node max98390_hda =3D {
> +=09.instances =3D {
> +=09=09{ "max98390-hda", IRQ_RESOURCE_NONE, 0 },
> +=09=09{ "max98390-hda", IRQ_RESOURCE_NONE, 0 },
> +=09=09{ "max98390-hda", IRQ_RESOURCE_NONE, 0 },
> +=09=09{ "max98390-hda", IRQ_RESOURCE_NONE, 0 },
> +=09=09{}
> +=09},
> +=09.bus_type =3D SMI_I2C,
> +};
> +
>  /*
>   * Note new device-ids must also be added to ignore_serial_bus_ids in
>   * drivers/acpi/scan.c: acpi_device_enumeration_by_parent().
> @@ -427,6 +438,8 @@ static const struct acpi_device_id smi_acpi_ids[] =3D=
 {
>  =09{ "CLSA0100", (unsigned long)&cs35l41_hda },
>  =09{ "CLSA0101", (unsigned long)&cs35l41_hda },
>  =09{ "CLSA0102", (unsigned long)&cs35l41_hda },
> +=09/* Non-conforming _HID for MAX98390 already released by Samsung */
> +=09{ "MAX98390", (unsigned long)&max98390_hda },
>  =09{ }
>  };
>  MODULE_DEVICE_TABLE(acpi, smi_acpi_ids);

Acked-by: Ilpo J=E4rvinen <ilpo.jarvinen@linux.intel.com>

--=20
 i.

--8323328-683312086-1797260296=:1197--
