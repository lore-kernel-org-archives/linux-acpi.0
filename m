Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796217199;
	b=lew3IP8P2H+J9KjvmkCRe5clm85n2HDvrki4rvlFGP9euNpwiS0C/gylAf0vFv3wkC8Z
	 iLv4jw5k4bkINb8o224yi/Wk3DQKNCvMgpkZyooZXlXKJJCU6vgegqkhHNATBUJ36Rk8a
	 MaNh3nEBS5rLee21qA6qrOxgjIoh0UcUyOHgzaVHZZXgQIGnH5QOnU+/cW0HXciQyXfo3
	 CrnNBFpiIyPmX+RrJsTA3d2Omqsar7uf89N1x+ehpFHXCA+KIKHiiq0FTOWNrp1MtkRZB
	 VBHEFGstsyWuyrz+uRrkKd9ZgcE+KbpRhJcbE52QYoUwJcTuzVxDFBt7xrBeJXyBSzA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796217199;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To:
	 X-Cookie;
	bh=4jQYvW9zmycFLqs9S6GoyPSdHkXAavZLzHj7BXjzC0Q=;
	b=D1M2gf138+/eZj3Va4hpA95vpgRECv/4i+PO83gunAZGJTkWgbySvEisJNwIjzHns7wT
	 HV0ifd5+Hv0ZvQ2dJb8VitQCrLflxbXjfE1pXV/Qz+vfDn/sKkVsCJi0DuJRrOoVzmm3Z
	 IvqoCMdJEPbIocZa7A3+juYNfNd9ALh7/O0M6lm2XToP/+5mqbrmfZhVDwPB94BjgW4Br
	 mGhX27Nt2nydFD+5nqu6Z+7YgL+Ske03nu/AfV8yJprfYj1Egnfg7IcXtZ0vv0ztRD3id
	 HSHTx5RdKLX55ipfAnlWyhkX9N5GWoCAQfxbSKAUlid5K2jnsNoJ2q4Atnr0B9YfY2Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=B9hxL4ss;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C9EC3606A31A;
	Wed,  2 Dec 2026 13:13:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=B9hxL4ss
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9EC3B1F00926;
	Wed,  2 Dec 2026 13:13:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796217198;
	bh=4jQYvW9zmycFLqs9S6GoyPSdHkXAavZLzHj7BXjzC0Q=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=B9hxL4ssWJJqLt4s8PrALgGdq3JWMYrYkWMreneX9PIC262wGh6DIwwmDDwsssCln
	 JYOE60AmH8OVy8cFC69/mW9yAL5WGQ2mKJ3xKI+W0C3mzFTh/4Bf8gmXae0XGwjLxR
	 /NqzOL+ubPL+6xtB3Z75YMYrWG7jVXupFssP8h9R36h+O8bbAMDdL5T2Uqwkf5T/IZ
	 qlJegfHGWjJOhRNGoniRIvp9Pa4C7Kg5TpuLW9Wje43T0hT3U4bs1FpKVD71hMTlOE
	 0QjqqJgqLUuDH6Uaf4E4p6dMetcRrUYvcoV7z+Y3aP9jC8zH/TViamg2D8av2uP5Cq
	 y4f29o5JGdIdQ==
Date: Wed, 2 Dec 2026 13:13:14 +0000
From: Mark Brown <broonie@kernel.org>
To: Stephan Lensky <linux@slensky.com>
Cc: Takashi Iwai <tiwai@suse.com>, Jaroslav Kysela <perex@perex.cz>,
	Liam Girdwood <lgirdwood@gmail.com>,
	"Rafael J . Wysocki" <rafael@kernel.org>,
	Ilpo =?iso-8859-1?Q?J=E4rvinen?= <ilpo.jarvinen@linux.intel.com>,
	Hans de Goede <hansg@kernel.org>, Len Brown <lenb@kernel.org>,
	Kevin Cuperus <cuperus.kevin@hotmail.com>,
	linux-sound@vger.kernel.org, linux-acpi@vger.kernel.org,
	platform-driver-x86@vger.kernel.org
Subject: Re: [PATCH 1/4] ASoC: max98390: Move register definitions to
 include/sound
Message-ID: <aad42ea8-d0fc-4cae-8f1c-bdf34882ebbf@sirena.org.uk>
References: <20261202031233.171555-1-linux@slensky.com>
 <20261202031233.171555-2-linux@slensky.com>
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
	protocol="application/pgp-signature"; boundary="19UTSoSNdrvjtbCf"
Content-Disposition: inline
In-Reply-To: <20261202031233.171555-2-linux@slensky.com>
X-Cookie: Everything you know is wrong!


--19UTSoSNdrvjtbCf
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

On Tue, Dec 01, 2026 at 10:12:30PM -0500, Stephan Lensky wrote:
> The MAX98390 is also used as an HDA side codec amplifier on some
> Samsung Galaxy Book4 laptops. A driver for that configuration needs
> the same register map as the ASoC codec driver.

Acked-by: Mark Brown <broonie@kernel.org>

--19UTSoSNdrvjtbCf
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEreZoqmdXGLWf4p/qJNaLcl1Uh9AFAmsQGWkACgkQJNaLcl1U
h9DwiQf/bI5wIml/IHQDugunxMCMqGhwg7SPubqRLBWlu9HgElXZ/QCXgx7OjX8U
vLOxOQe/t3Zsn5Bm10z95TumSdt+9vGqhrjrqa+9EZPK5LG7twqPu0hEeVApzFSW
jal0TekDdytv6f32A5fiRepf7XCrdariCFeKFzOI9Xi64mY7TE6EA6muhwgUPCze
k+G6JIFxC/wa1/ZXyR4m+o+LEV92zw4pASRczmPbCf5nqtVNr35qTEXKDM68GqkM
HHHvouCBuxSB7UTsNizrr8+0/cKKkgY7zOvxo+3Axw9+6oc6B9DyGGezIdBuqZ2J
8Wg63A73qhMyEd2oRUsx7lzi7VsQSw==
=X2t0
-----END PGP SIGNATURE-----

--19UTSoSNdrvjtbCf--
