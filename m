Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797242156;
	b=Bo3RluGsLK1oL4qVMVY1K9X/sovztVKj+n2TaLAV8MkQh06tlWLSY0lTSJvH3PZzd7GG
	 a/21MAkxgzrEY3FckFEPrt1gMiecI6E5Alv3rd50398JH0zVaw6m/Xf6b8cLR2kSmCD7R
	 FqF7+b5KsmHvDBijVA8HSFKaLuKj8kG+YTbYs0Ks2c1nO2Qyfq0aTVZfMmUBt2eGTrMav
	 tlMvDhf4TDFHhJA//JptJM8t2TcMIARyr+tW185fiNwSF64cIo4HLITc5mL+0RLTjpVRm
	 rRWOuxdO7ghMNWdqFkv5I9GIrQVWs22rH98PEZd/kzTAwjmbGka0pZ1G/HJfl7JRWxQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797242156;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=Zb5W8yN9Bk5Dn/u9pOPFm66PxmRZBGkLzsOyvvlKj98=;
	b=oaRc4JSQIflqM6u23Cibf9M5ZJVfS11hAUGhTKyT48+wg7QN/zjBTQ4id386YBQgqoEt
	 o531yzXd0wG0hXTV1mlJ3EXeKgcx9GQVq6AaAL15PxTnbNZsogcz07bzfg21I5BYkyInq
	 k7A4RGA4NJkN0EYzLzfd7OREhnbotfEv7XHaIW8tPmewnY6/ka9a4Bz0z41ICdGJ7p+jM
	 PLsQLTi9YbLaKVt4hYgDtA+hq6b/cCPHMnPoCSH2i2GlH/50JFdLuujKz/KAWV0pF3Q4A
	 dVBLViQgHueyaU8qDUwiSERnuGAH1EILyRmOfsnjaBEqHjLqrwaTJ2TMGmYwWXVkJNg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YZNUBZXw;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 33FF4606A329;
	Mon, 14 Dec 2026 09:55:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YZNUBZXw
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0677E1F00936;
	Mon, 14 Dec 2026 09:55:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797242155;
	bh=Zb5W8yN9Bk5Dn/u9pOPFm66PxmRZBGkLzsOyvvlKj98=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=YZNUBZXwk2ezdX3ty4crv5FzuCNNLKBjGf3vx69iHPukkeY8q+vFJkYpxfDqYd37C
	 EuCqCfCwxObNWf3KuK5nx8hBg3+y1qnhdoyB6Uw2ufO0KtX2ZV5RRK2VdlhqtMvDcY
	 MrsYzsStx3JvOsXrzZvt/y/mFnR4PcuRhuM/lFu8fcP+Ozaem8JRxLWACQrFZbp73n
	 PpxkTkL+n1QVo3Jhi9QdCUgEto5yAbj/MXJcI10RpRH1bpnRXNqeUmFBG2Apvx5UII
	 oI1YKKUGp1zP2neWfL45sf+dGU4xmgvSFCp3NnzMxzQT5MZvr68hLkWKcC8yVDf2+7
	 6Kk6Cb2d6QQnA==
Date: Mon, 14 Dec 2026 10:55:46 +0100
From: Alejandro Colomar <alx+linux-hardening@kernel.org>
To: Bartosz Golaszewski <brgl@kernel.org>, Kees Cook <kees@kernel.org>
Cc: Alejandro Colomar <alx@kernel.org>, Andy Shevchenko <andy@kernel.org>, 
	Steven Rostedt <rostedt@goodmis.org>, linux-hardening@vger.kernel.org, 
	Krzysztof Kozlowski <krzk@kernel.org>, "Maciej W. Rozycki" <macro@orcam.me.uk>, 
	Geert Uytterhoeven <geert@linux-m68k.org>, Andreas Schwab <schwab@linux-m68k.org>, 
	Daniel Scally <djrscally@gmail.com>, Danilo Krummrich <dakr@kernel.org>, 
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>, Hans Verkuil <hverkuil-cisco@xs4all.nl>, 
	Heikki Krogerus <heikki.krogerus@linux.intel.com>, Joe Perches <joe@perches.com>, Johan Hovold <johan@kernel.org>, 
	Laurent Pinchart <laurent.pinchart@ideasonboard.com>, Len Brown <lenb@kernel.org>, 
	Linus Torvalds <torvalds@linux-foundation.org>, Linus Walleij <linusw@kernel.org>, 
	Namhyung Kim <namhyung@kernel.org>, "Rafael J. Wysocki" <rafael@kernel.org>, 
	Rob Herring <robh@kernel.org>, Sakari Ailus <sakari.ailus@linux.intel.com>, 
	Saravana Kannan <saravanak@kernel.org>, Tom Zanussi <zanussi@kernel.org>, linux-acpi@vger.kernel.org, 
	driver-core@lists.linux.dev, linux-kernel@vger.kernel.org, devicetree@vger.kernel.org, 
	linux-gpio@vger.kernel.org
Subject: Re: Ping^2: [PATCH v8 0/4] Add strprefix() and fix a bug with it
Message-ID: <ax-7osoH3KkgNPTB@devuan>
References: <cover.1793876837.git.alx@kernel.org>
 <cover.1795695151.git.alx@kernel.org>
 <axKxwhUiNoSqZ4kt@devuan>
 <ax1nWvlI-uZIE6DF@devuan>
 <phi3jwiankunasrthvqfdbns2exineeemqwnqoogptahong3vi@f6or7afh46tk>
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
	protocol="application/pgp-signature"; boundary="wzd7rtqapn2zxogp"
Content-Disposition: inline
In-Reply-To: <phi3jwiankunasrthvqfdbns2exineeemqwnqoogptahong3vi@f6or7afh46tk>


--wzd7rtqapn2zxogp
Content-Type: text/plain; protected-headers=v1; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
From: Alejandro Colomar <alx+linux-hardening@kernel.org>
To: Bartosz Golaszewski <brgl@kernel.org>, Kees Cook <kees@kernel.org>
Cc: Alejandro Colomar <alx@kernel.org>, Andy Shevchenko <andy@kernel.org>, 
	Steven Rostedt <rostedt@goodmis.org>, linux-hardening@vger.kernel.org, 
	Krzysztof Kozlowski <krzk@kernel.org>, "Maciej W. Rozycki" <macro@orcam.me.uk>, 
	Geert Uytterhoeven <geert@linux-m68k.org>, Andreas Schwab <schwab@linux-m68k.org>, 
	Daniel Scally <djrscally@gmail.com>, Danilo Krummrich <dakr@kernel.org>, 
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>, Hans Verkuil <hverkuil-cisco@xs4all.nl>, 
	Heikki Krogerus <heikki.krogerus@linux.intel.com>, Joe Perches <joe@perches.com>, Johan Hovold <johan@kernel.org>, 
	Laurent Pinchart <laurent.pinchart@ideasonboard.com>, Len Brown <lenb@kernel.org>, 
	Linus Torvalds <torvalds@linux-foundation.org>, Linus Walleij <linusw@kernel.org>, 
	Namhyung Kim <namhyung@kernel.org>, "Rafael J. Wysocki" <rafael@kernel.org>, 
	Rob Herring <robh@kernel.org>, Sakari Ailus <sakari.ailus@linux.intel.com>, 
	Saravana Kannan <saravanak@kernel.org>, Tom Zanussi <zanussi@kernel.org>, linux-acpi@vger.kernel.org, 
	driver-core@lists.linux.dev, linux-kernel@vger.kernel.org, devicetree@vger.kernel.org, 
	linux-gpio@vger.kernel.org
Subject: Re: Ping^2: [PATCH v8 0/4] Add strprefix() and fix a bug with it
Message-ID: <ax-7osoH3KkgNPTB@devuan>
References: <cover.1793876837.git.alx@kernel.org>
 <cover.1795695151.git.alx@kernel.org>
 <axKxwhUiNoSqZ4kt@devuan>
 <ax1nWvlI-uZIE6DF@devuan>
 <phi3jwiankunasrthvqfdbns2exineeemqwnqoogptahong3vi@f6or7afh46tk>
MIME-Version: 1.0
In-Reply-To: <phi3jwiankunasrthvqfdbns2exineeemqwnqoogptahong3vi@f6or7afh46tk>

Hi Bartosz, Kees,

> Date: 2026-12-14 09:47:32+0100
> From: Bartosz Golaszewski <brgl@kernel.org>
>
> On Sat, Dec 12, 2026 at 04:28:47PM +0100, Alejandro Colomar wrote:
> > Ping^2
> >=20
> > Hi Kees, Andy, Steven,
> >=20
> > Are there any issues with the patch set?  Or is it just lack of
> > maintainer/reviewer's time?
> >=20
> > I wouldn't normally be concerned with my patch taking time to get
> > merged, but since Bartosz's patch set depends on mine, I'm a bit nervous
> > about it (I don't want to be blocking Bartosz's work).
> >
>=20
> I think it's not clear from the cover letter what the merging strategy
> is for this series.

I don't know about merging strategies.  I've only contributed a few
patches here and there in the kernel.

> I'd suggest an Ack from Kees and have it go through
> the driver core tree but it's not explicitly said anywhere.

Thanks!!  I'll resend the series with that information, adding
driver-core@.

Kees, would you mind reviewing the patch set?


Have a lovely day!
Alex

--=20
<https://www.alejandro-colomar.es>

--wzd7rtqapn2zxogp
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQIzBAABCgAdFiEES7Jt9u9GbmlWADAi64mZXMKQwqkFAmsfvRoACgkQ64mZXMKQ
wqk1HA//UR5dDKAY/Qg6jSNnA9V52NR2GnbkWHI3MfgKprl400BJTXMY4dOCT81d
2l05puu4QiANXx1FvQzucM3eloJPIMwjegeWkDo3W5o0O24AC2EhQZbAexlMeFCw
U+CQ3O6vxVgdnBtc14ST+Py0TaNUUISd0qq2/c3wblI+O353NNWduJpvI+6LstBy
PHlYbSJ+RdEXutjBiBqLNdGcltWQlDM12NanQ+7FqUj8t1VagompUbdrOjRkcN0K
GiIWS2htLCq4AGpqiJePuZpdJAZv/2mNhfcDw0kDNffulkd9/K9S818pd/LNFxK2
3SrVKYQMwgLBvAao6BsucynpzzjHZDXvoZ9pFSpsKsYXWPf/+4tIPNtdzPsFbm+D
3Ugktp8WwmIIXYH97xumueZXqvD2xpW1XTqZt9lv1i7qyMyMcRkk6Q+HG13eMPgf
+ExMMH4fNPxIdsBzvvTTIpllgK6iY7p/jy0mh8+MlvmO7otVqoyYMsveXYCBP5eF
zahO6zb63jP0GUhCRmQkjngYbXs2F8EUCk5iKelIUo3J0G3/m6PlQyWOIP9yd3vo
YwG6hrDseTo9NsS1X13ZfhhABerbYObxmDjfwpqHxk0lgX6sKq3EC7LllW8Fgp8p
TbTsBCS8fPlH3SiBOomPaD6OPqQy/jREbyi/2yQrzVcRwH7J8Ts=
=qbqk
-----END PGP SIGNATURE-----

--wzd7rtqapn2zxogp--
