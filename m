Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796288403;
	b=FBXuYYX8Xfb9Xuo9fXcapyccODwRG0khpUsULarsar93RVaf1/fIileowVnhGg+vTjVG
	 z3lSZqb/nLJ5ilbj6swWMimZzh/dD9XuEzuei8CUMe4U3pfvoiW8x6bhTMOb0t6l2j9M1
	 s0+c1FdLrCkxmDWFlwsY8VPvR4pQ8lYLrKXl95MNxOgrdf3vBRQf+TCQlm1GjZefY0HNa
	 3I98xRfRB+5NP2NOxi9pPOBKXEInsdze+X2IuAKVOiQYzF7gLYmw9LiZh0BHdN6DbJw/N
	 UgjAlcSIED1Sh0087PdEqUOnLX7F6NCG2LAib6jeazeQTTpyUOU27Ki8I8fQ3Ojy1JA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796288403;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=vRd6wXEYw0TZ14RnkCICnMJfB4WzBYG4VRipuZPONdE=;
	b=XZHw4uizeMMzNIecgNmwjR9KL3iZQvJrZF48r3GjtlFlvTH3nhMO82ADIFsdu6hDyFu3
	 xEB18w6+mVsUyRM8v7/dAQeW/8YWGTZT1wz6dA4CpAR6fYfprx/JwH20Qdy/X9E3okOTZ
	 xtGt7o+JB9B8dKHaokffM/hgJIIfFR8iu4zr5vyAHMzU9xskqa+2xcIuRGm4H7Oc7Tdec
	 4GazT+opZxJpNX4ko7DZ7EPIRTE6SvvLU65D31ARgUNp2bQKXq3pBVPxFQH4nX4lYneNK
	 DQfzmY7kWHkqVl5Lwy8GnoIcYO243ezJO0MWxOhB7ahKxsKcuWDZX1sOsJmhz+qDS/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=NgUSHqUw;
	arc=none smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0C353606A322
	for <linux-acpi@vger.kernel.org>; Thu,  3 Dec 2026 09:00:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0C353606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=NgUSHqUw
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4a3517554f7so125456735e9.2
        for <linux-acpi@vger.kernel.org>; Thu, 03 Dec 2026 01:00:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796288400; x=1796893200; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=vRd6wXEYw0TZ14RnkCICnMJfB4WzBYG4VRipuZPONdE=;
        b=NgUSHqUwjP6PJ+J1h5QT5YkAFfP3EO2zJjkCfruoyfVyof3kEdqQAROmyPfiLaEEJs
         WX7x1R3hpQwKOiq8p6A5c/bB5hireXHMUhldDZV/peCrWx0iipSO4f2yrH+seN6eXGjK
         hBWpP95CRinrJOdlsbZluJNFW0cM9jxCKtxdK0Ok8chGSGXPh6oq+5CuxlBXJNy8ritE
         Qi26sArJa23xvSf9v/OBvFvOvofapXR36+BIvDH9TqoZipR69QWOl7bMOPEJh7EHiZ/W
         4quRaCgmDxccbaQW1frJzkcI02XQoDfk34qXL0SV1hFRqdDXZB7/p0Sd2dPvlQe+W7d8
         aeNw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796288400; x=1796893200;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=vRd6wXEYw0TZ14RnkCICnMJfB4WzBYG4VRipuZPONdE=;
        b=yhaG5/MNtVoRzSHAgrE/D20v09nTwk7nJklfycHhD4T519K0OtVrk6CMuk8gQMuDdS
         ECBS59WWPMS82wFBYxD+ahwpznjWOl/Ce+YMCfUrhBCwsjA/BmEZ5KKq50jXpioi1vBr
         7ilp9ayq2kp7LmAv2DiSpmlAN5yyGof21JAEZBc+EjXwW1WsqvbqUfuinkbWwKtflsK1
         Gbd9rYhHO3MfbjCkZWOwuZHW78SA1DyFGyk1XPFgbPUfUF9uiUkrEmZ/hyrUZcIX1dnz
         WJJaXZiFeTKuwg9nvYMGvjUEw6AqRp5UKCrC4XvcpfOD3kB4Mw+kzTBKGSzt0BKpgHSm
         3b+A==
X-Forwarded-Encrypted: i=1; AL+hErGmzRs8C5TXU00+/l/BGRtOhLDY59T0Fmx9fbranpbTMYNfP/KlEhOzAA43r7BGxZvgo6Cbbj+7DHER@vger.kernel.org
X-Gm-Message-State: APuU4Z9yfnwUB5OZnw2uN99/MBbCxzupGO1l6vbTysjm/Vcw4f0iKTKF
	OohUUpMCp4LL9LdSl3unJjLV4UOcjxTmIUPFfH+9vwPX42HYO1nv+PimKTFjFR6uXBg=
X-Gm-Gg: AZFdTZeTCpkVmT/saZqWF89O/Ft9bAIhLgMHkj/qiWE/km0+YOnoVzPYPpvA+2yBT7j
	UvaJw9Wz02ioije2hD37aeDlCUn34+iHE2hccYDN6tM14XIycnQdYwkagPbsO39UVbBTU+UkMaM
	gH+3uMfm9dQHwyi9U32xYMPlwAzbOkKG7VQ1V42MFIjsbLLF5CtfTu8DUT61YCXDDeq/R/HpR+d
	L6cko++/U7G1JXNxYVjNUdPk9JUXNhRe+PQvJy+AverBWQS7mqHxYiadrJGFAlGNJKbUBd/FlDy
	8JaY09StJcrxfltg1G/B83n8xE2gLd1h4/1v6Nnajtwlh7ZHJrHOv7RjAui1nWgSLUI4mDoPm4z
	xVE1vcDBxeJwA0Fjw5HqKwkL13QK35ZWnfq/FDdWOU5wouJuMCB/ygqoKCRicLlxkjxUN/cXAnt
	A+127ifkaac98wgUSq8GKG1JM4ffw/09MR6dI4r2yTnm80QDiX+yOoLVvzQzgu9T4f/ZIsDpWJp
	4wbkQnpJ5L9AX1QDOlr9EwTSXKzryaUdVrjm7lYDpiJbkfTOLbNW6IR4VGJImCN8bwzqSZdZG7u
	PrX7UaHSFCCqccMLqX5nW+0EsWyevHWI0ZiqP/LZXQAY90gSja0HSMuVSQL4URk4zK+4mNJSrsj
	gAjnPLBm5jyRrog==
X-Received: by 2002:a05:600c:4f07:b0:4bb:5dbf:af06 with SMTP id 5b1f17b1804b1-4bb88804d58mr970131025e9.9.1796288400499;
        Thu, 03 Dec 2026 01:00:00 -0800 (PST)
Received: from localhost (p200300f65f125a0827810b02e4c0a7c9.dip0.t-ipconnect.de. [2003:f6:5f12:5a08:2781:b02:e4c0:a7c9])
        by smtp.gmail.com with UTF8SMTPSA id 5b1f17b1804b1-4bb906817ccsm759262605e9.5.2026.12.03.00.59.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 00:59:59 -0800 (PST)
Date: Thu, 3 Dec 2026 09:59:58 +0100
From: Uwe =?utf-8?Q?Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>
To: Stephan Lensky <linux@slensky.com>
Cc: Takashi Iwai <tiwai@suse.com>, Jaroslav Kysela <perex@perex.cz>, 
	Mark Brown <broonie@kernel.org>, Liam Girdwood <lgirdwood@gmail.com>, 
	"Rafael J . Wysocki" <rafael@kernel.org>, Ilpo =?utf-8?B?SsOkcnZpbmVu?= <ilpo.jarvinen@linux.intel.com>, 
	Hans de Goede <hansg@kernel.org>, Len Brown <lenb@kernel.org>, 
	Kevin Cuperus <cuperus.kevin@hotmail.com>, linux-sound@vger.kernel.org, linux-acpi@vger.kernel.org, 
	platform-driver-x86@vger.kernel.org
Subject: Re: [PATCH 3/4] ALSA: hda: Add MAX98390 side codec driver
Message-ID: <axEu8-RkhrRPpBvR@monoceros>
References: <20261202031233.171555-1-linux@slensky.com>
 <20261202031233.171555-4-linux@slensky.com>
X-Mailing-List: linux-acpi@vger.kernel.org
List-Id: <linux-acpi.vger.kernel.org>
List-Post: <mailto:linux-acpi@vger.kernel.org>
List-Help: <mailto:linux-acpi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-acpi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-acpi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-acpi+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="ennfmtpzdf3x5rrz"
Content-Disposition: inline
In-Reply-To: <20261202031233.171555-4-linux@slensky.com>


--ennfmtpzdf3x5rrz
Content-Type: text/plain; protected-headers=v1; charset=us-ascii
Content-Disposition: inline
Subject: Re: [PATCH 3/4] ALSA: hda: Add MAX98390 side codec driver
MIME-Version: 1.0

Hello,

On Tue, Dec 01, 2026 at 10:12:32PM -0500, Stephan Lensky wrote:
> diff --git a/sound/hda/codecs/side-codecs/max98390_hda_i2c.c b/sound/hda/codecs/side-codecs/max98390_hda_i2c.c
> new file mode 100644
> index 000000000000..c628d0c4ab9c
> --- /dev/null
> +++ b/sound/hda/codecs/side-codecs/max98390_hda_i2c.c
> @@ -0,0 +1,80 @@
> +// SPDX-License-Identifier: GPL-2.0
> +//
> +// MAX98390 HDA I2C driver
> +//
> +
> +#include <linux/i2c.h>
> +#include <linux/kstrtox.h>
> +#include <linux/mod_devicetable.h>

Please don't include <linux/mod_devicetable.h> as I'm working on
removing that header. <linux/i2c.h> already provides i2c_device_id and
acpi_device_id so you can just drop it.

Best regards
Uwe

--ennfmtpzdf3x5rrz
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEP4GsaTp6HlmJrf7Tj4D7WH0S/k4FAmsRL4kACgkQj4D7WH0S
/k58+wf/UBSkD+X1UODc6+na7h/75DhFChYtxqm6gUvJ1B/d0LGM3e2VKOCMmDZ4
+syclQ8co1XdyEexWcp0NIcdt1RXCOpevhD2pF2nOoH1NAmP/ArrKbrrKlcM6j0N
UFFo4bsUeb0BoC50s0oXFjqx0yDRIsdYlpwHQI7R9f6ULCnmihvC5MarJQ+Ofh2w
JoTqjpK/Q9vSURlzgquroXB2eGmPW8VMGrlWB8Q406O0mpCwEuB0ucH+b6eCoTpk
1Uuk7VqK5wRr61J7dzLjyB4rvVJ8iZP+iPD2yTixzOqlNnca3oiXOsyvTKlem6YZ
5Cet2S7YxtfReplOJqH5h6gszcSMJQ==
=5Egj
-----END PGP SIGNATURE-----

--ennfmtpzdf3x5rrz--
