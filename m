Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=194.117.254.33
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796997057;
	b=ElVQCiHE+/NiPpFg1JXE4L+47ZaEEwDtlFBOL9+3uDmy7xUqJAdexvxd1DH2uktVeOpn
	 M9Xa4H/FGBTPlln+Tv/W1/zzmpa0KsWknfEs5APUp+zHW9uEF4/bn/DmsFESOslSCs3JB
	 eYxnmKcSZGZJKNSlRU84cln1AyZGOfz7jAJHPl/wtpH6wfa9I7qBjJLYpaXKluXcmRyFR
	 ExcF7tgKQbByJHmwqc4jjjZkIGttqqV4bUGUAakLZ7DIGD2//+IbrmD77q/N2ep88Zr6A
	 WWRj7Dpu6C4mi3Hn9Pa/Fe9TYjorFBJjKDhxejTpwlMBgazfcxUFF0x4WHqwun8sVcQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796997057;
	h=DMARC-Filter:DKIM-Signature:Received:Received:X-UD-Smtp-Session:Date:
	 From:To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=w4oo8tiTJFV1xQ53n9f/BstR/OCY/TGaEqmReyeW4rM=;
	b=rexE+6gVzhsPeY44ur5EezSx5Pw52q48VP0EtgRcPWoypV+JJjPhVgdOZYdN63GFgjoz
	 h1ZM6g5ERkx3h/jRcF4ErUT9DPs6s6fzCUQodZRHpMguL0YspeyqAW/X+8ZZIV8jmniBh
	 rqxSmULegiHQ+Awwqh7fiwlYxPu/UhbHi2aPkLF3kkZooutaT165p+toVIjNCAZV5DVUV
	 dOCn8cJdyv+M7HbmdKe1qkgYGm/hxGmLxuD7jB9jIdTPkhvPpZa9+Rgls+H0rMsAv4N/n
	 IN7xZCWPCsytoRgeLG/wgZapjQyoSIGQagekZX2/fRTOAjqL3Q+kT3PQL/Oz3Jh4rLw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=sang-engineering.com;
	spf=pass smtp.mailfrom=sang-engineering.com;
	dkim=pass header.d=sang-engineering.com header.i=@sang-engineering.com header.a=rsa-sha256 header.s=k1 header.b=CxtgTed1;
	arc=none smtp.remote-ip=194.117.254.33
Received: from mail.zeus03.de (zeus03.de [194.117.254.33])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8693D606A31D
	for <linux-acpi@vger.kernel.org>; Fri, 11 Dec 2026 13:50:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8693D606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=sang-engineering.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sang-engineering.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=sang-engineering.com header.i=@sang-engineering.com header.a=rsa-sha256 header.s=k1 header.b=CxtgTed1
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	sang-engineering.com; h=date:from:to:cc:subject:message-id
	:references:mime-version:content-type:in-reply-to; s=k1; bh=w4oo
	8tiTJFV1xQ53n9f/BstR/OCY/TGaEqmReyeW4rM=; b=CxtgTed1ionRg7BkwCvQ
	ja+CLg/EWEZIZ+awkZiOEkpIr0U5N6qpazd03AbVIDb89s20QbLd9AqAw3Ajaqze
	j3l3VmVOaYzj7qvCD8PstEVOzROEIgMrIS/VWGFOAmA/xlV5X8CWtkL5kVSVr3+y
	nr7IUtJwYFPgk9vZ5uE3GOaNTuvEymPJzS53d7u2zxwLBxRGkpY3NSahtuBbMeEd
	yPLikYFWbZtY09J0FG1sARLwB6j/Rso2l1znvHapEGx26Lj6OdVxtUBRRUktxWbc
	1wL2+R9dlJxO2Y89rGVONN4qU7FcpEzuwEe6+kxFJnsx2zESWZ9Tlap/GXKbqBPc
	CQ==
Received: (qmail 1420122 invoked from network); 11 Dec 2026 14:50:44 +0100
Received: by mail.zeus03.de with ESMTPSA (TLS_AES_256_GCM_SHA384 encrypted, authenticated); 11 Dec 2026 14:50:44 +0100
X-UD-Smtp-Session: l3s3148p1@XpSA+ltipJYujnvP
Date: Fri, 11 Dec 2026 14:50:44 +0100
From: Wolfram Sang <wsa+renesas@sang-engineering.com>
To: Paul Menzel <pmenzel@molgen.mpg.de>
Cc: Mika Westerberg <westeri@kernel.org>,
	Andi Shyti <andi.shyti@kernel.org>,
	"fangzhong.zhou" <myth5@myth5.com>,
	Hans de Goede <johannes.goede@oss.qualcomm.com>,
	Dell.Client.Kernel@dell.com, linux-i2c@vger.kernel.org,
	linux-acpi@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] i2c: acpi: Limit DLL0945 100 kHz quirk to Dell Precision
 5560 and XPS 15 9510
Message-ID: <axv_sJMZ0W0P_q9N@shikoro>
References: <20261119143218.586632-2-pmenzel@molgen.mpg.de>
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
	protocol="application/pgp-signature"; boundary="ssoq0aCfLA/BWz5k"
Content-Disposition: inline
In-Reply-To: <20261119143218.586632-2-pmenzel@molgen.mpg.de>

--ssoq0aCfLA/BWz5k
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

On Thu, Nov 19, 2026 at 03:32:16PM +0100, Paul Menzel wrote:
> Commit 0b7c9528facd ("i2c: Force DLL0945 touchpad i2c freq to 100khz")
> forces the I2C bus to 100 kHz for all devices with the ACPI ID DLL0945 to
> work around a sluggish cursor on the Dell Precision 5560. But DLL0945 does
> not identify a touchpad model. Dell uses it for touchpads from different
> vendors:
>=20
>     System                Touchpad
>     Dell Precision 5560   ELAN 04F3:311C
>     Dell XPS 15 9510      ELAN 04F3:311C (bugzilla #214597)
>     Dell XPS 13 9310      Synaptics 06CB:CDE6
>=20
> The ELAN touchpads are the ones known to need 100 kHz, but the Synaptics
> touchpad of the Dell XPS 13 9310 is slowed down without need. Its DSDT
> specifies 400 kHz, and Linux logs:
>=20
>     i2c_designware i2c_designware.0: [Firmware Bug]: DSDT uses known not-=
working I2C bus speed 400000, forcing it to 100000
>=20
> The touchpad scans every 7.1 ms (scan time field in the input report), and
> i2c-hid reads wMaxInputLength (64 bytes) for each report. Tracing the I2C
> transfers for 30 seconds of moving a finger on the touchpad shows:
>=20
>                              100 kHz   400 kHz
>     read time (median)        7.3 ms    2.5 ms
>     bus busy                   87 %      36 %
>     reports per second          111       140
>     frames lost                18.6 %     0 %
>=20
> At 100 kHz the host cannot keep up with the touchpad, and every fifth fra=
me
> is lost. At 400 kHz all frames arrive, and no sluggish cursor was noticed.
>=20
> So, only apply the DLL0945 entry on the Dell Precision 5560 and XPS 15 95=
10
> by pointing the entry's driver_data to a DMI table, which can be used to
> restrict other entries in the same way.
>=20
> Tested on the Dell XPS 13 9310.
>=20
> - The `[Firmware Bug] =E2=80=A6 forcing it to 100000` line is gone from d=
mesg.
> - Re-probed the touchpad=E2=80=99s I=C2=B2C controller with debug output =
on, and it
>   reports `Bus speed: Fast Mode (400 kHz)`. The touchpad came back up
>   under hid-multitouch.
>=20
> Fixes: 0b7c9528facd ("i2c: Force DLL0945 touchpad i2c freq to 100khz")
> Link: https://bugzilla.kernel.org/show_bug.cgi?id=3D214597
> Cc: Hans de Goede <johannes.goede@oss.qualcomm.com>
> Cc: Dell.Client.Kernel@dell.com
> Signed-off-by: Paul Menzel <pmenzel@molgen.mpg.de>

Applied to my for-andi branch, thanks!


--ssoq0aCfLA/BWz5k
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iQIzBAABCgAdFiEEOZGx6rniZ1Gk92RdFA3kzBSgKbYFAmsb/7AACgkQFA3kzBSg
Kbb3CRAAmEysBmH0IXOxK6lVsa5NmhzOhrXb957+q696tBZT8rMcpr8KXm4xJI1y
lRuwyDDtjsV4lEqG7sFZ9zu42rF1hARo7rKyvci0+hgpG/CLF7FcGTsIOgXuA41q
w/eji7uZj/4QBnSwbDHUF11qEp8sCGorKPj5/gz4FMzGraL6hivDmaznTSqGfANZ
3JdObYe8pspj1ga3bCM65LhcJ+4Bf2gVM3DWNU8ay9h7oPADsIgOHhaCAKjHFkdO
EnfZmmLKai/t+LTnYtzSitSDJDVthThq122flTtyL04DnzA4pMNR9kUvNwwdN3Go
ZpyvkrcTFj2a8sIoV0q+Xv/q9wgRWn8Ubb+EhKE16WV+hh2Baqjx62A5eDLLYuX+
90f8ZZTr9zxcHE4LYvH4RDIkFdMpUUgdADeSjqj/GNoDmXx5TyPBNi6C1Uxu0/3Y
VGDmpbI9ZbVAWTXVgpgd6QKmu/tlyWpAT2Z0MyoQRedUHazQt4udCkWeZrSkJ+rP
mMTI0F8/B4XZV7ZwyRyGchkF6sZoDhmaT231oh6ILFf/WOOSGYvd7O5qMCvxoyFe
0tft7umHxdGWb+nempKyHJE7d85VNlCQ7ptaciRjAc7MsFZgLzWpdPVq3LSW0H2o
bCyFY75kq+1O3eE8tTdimPMpe5xhG5dxgxhJGgWUpCRewE74+Dw=
=ATC7
-----END PGP SIGNATURE-----

--ssoq0aCfLA/BWz5k--
