Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797089336;
	b=shTm84RNo2P68n/SezHsvlMWD1jMYP2l30MEOSyo9X31H4yPvrX380CWYQsWie5qtEF0
	 xZcWhaAe0VtCf+eWFQNvualuGjZ3seRh3ceDfWmCQ/PWyvr463dSA6ZrKRfUwckz8oDdu
	 8jEoCvzFVN/lQGfP4Y7tR66YN+KyYGrMpAWTMUK/V4vroyjaWRvEjHFmzvPBRmxX0E6oc
	 TS1bw7c/h5Wvxb2jVxiD9kCvt9+OTOhgFcmdslv81dXBxDvs6KKOQaMa86VLuK/fwqZpL
	 8P9CcCoxjV9vTduyBDhUjbeFhhHXjqEbXGIqHpAjcxkzOUFqe3djFu/EXmuRvUcZq0g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797089336;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=dwThVCITnVeMcP9VQf2Ji3YU2MPib8foS0UihKWhcRo=;
	b=wMQyvgorX7c8CdBBecajJFALsjl8me9b5LoX8nyuTF0NPpCXCWKJNhBQheKiOgtiBjAj
	 ps6kcKfqWZ+h6mlMT4OXio/iHJMgmlv7UTRjABeSMQa/5e3ioPMHZGf7HoRwsBwYgo8FC
	 DLaodGqijt9Z1AMvIr2fYuTyztLAZoM0rm3cP1eEj1N9slwP8K3c5Jkzh3vBePeiVevLB
	 9aooju9FlgEMBQgiE3wtvvu1hu/I8t3sbuq0zCClumWL8vDUMWwDHaVDlqdEZ6iSBpuuZ
	 ijvswWDzgFNrb/uThJWLVLZ/4L/J62JT/QDO5UzsoG8DhKn1bisF5wAkY5ZMsy1f+pg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Fb5b1h+p;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B9B10606A33E;
	Sat, 12 Dec 2026 15:28:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Fb5b1h+p
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 845701F00936;
	Sat, 12 Dec 2026 15:28:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797089336;
	bh=dwThVCITnVeMcP9VQf2Ji3YU2MPib8foS0UihKWhcRo=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=Fb5b1h+p+7QKt212YPNVojbOrDCxUdUkpY8uxnAnDJaDMCYgzxf++MvOcCDBdJq8/
	 AMW59txOspTHbYqhdKwBKQ3uex1qe+fky/LfNWhv2vjcFcL1OEKx0Id3DoW1iog+gZ
	 nuU7/tCVGXnjTd5ep7zXPNuepysTT5GbAFdaY24mcagOCFM5YkaGZFcbOeikSonQKa
	 oqxoUDPi+UEFaLgOPpB4P3WbBI17s2LIFl5jITMLV5iQUP9uOHReTO1j5gOnmUXS3j
	 NLozfAgYK/MjEkOgbpbd4ScnqEyUWNd0PeRLNsWOlsm+F/htxubd4OlsJLIjxwZPjT
	 58qkEApBIseOA==
Date: Sat, 12 Dec 2026 16:28:47 +0100
From: Alejandro Colomar <alx+linux-hardening@kernel.org>
To: Alejandro Colomar <alx@kernel.org>, Andy Shevchenko <andy@kernel.org>, 
	Kees Cook <kees@kernel.org>, Steven Rostedt <rostedt@goodmis.org>
Cc: linux-hardening@vger.kernel.org, Krzysztof Kozlowski <krzk@kernel.org>, 
	"Maciej W. Rozycki" <macro@orcam.me.uk>, Geert Uytterhoeven <geert@linux-m68k.org>, 
	Andreas Schwab <schwab@linux-m68k.org>, Bartosz Golaszewski <brgl@kernel.org>, 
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
Subject: Ping^2: [PATCH v8 0/4] Add strprefix() and fix a bug with it
Message-ID: <ax1nWvlI-uZIE6DF@devuan>
References: <cover.1793876837.git.alx@kernel.org>
 <cover.1795695151.git.alx@kernel.org>
 <axKxwhUiNoSqZ4kt@devuan>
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
	protocol="application/pgp-signature"; boundary="kqk5htd3kjchfvjj"
Content-Disposition: inline
In-Reply-To: <axKxwhUiNoSqZ4kt@devuan>


--kqk5htd3kjchfvjj
Content-Type: text/plain; protected-headers=v1; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
From: Alejandro Colomar <alx+linux-hardening@kernel.org>
To: Alejandro Colomar <alx@kernel.org>, Andy Shevchenko <andy@kernel.org>, 
	Kees Cook <kees@kernel.org>, Steven Rostedt <rostedt@goodmis.org>
Cc: linux-hardening@vger.kernel.org, Krzysztof Kozlowski <krzk@kernel.org>, 
	"Maciej W. Rozycki" <macro@orcam.me.uk>, Geert Uytterhoeven <geert@linux-m68k.org>, 
	Andreas Schwab <schwab@linux-m68k.org>, Bartosz Golaszewski <brgl@kernel.org>, 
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
Subject: Ping^2: [PATCH v8 0/4] Add strprefix() and fix a bug with it
Message-ID: <ax1nWvlI-uZIE6DF@devuan>
References: <cover.1793876837.git.alx@kernel.org>
 <cover.1795695151.git.alx@kernel.org>
 <axKxwhUiNoSqZ4kt@devuan>
MIME-Version: 1.0
In-Reply-To: <axKxwhUiNoSqZ4kt@devuan>

Ping^2

Hi Kees, Andy, Steven,

Are there any issues with the patch set?  Or is it just lack of
maintainer/reviewer's time?

I wouldn't normally be concerned with my patch taking time to get
merged, but since Bartosz's patch set depends on mine, I'm a bit nervous
about it (I don't want to be blocking Bartosz's work).


Have a lovely day!
Alex

--=20
<https://www.alejandro-colomar.es>

--kqk5htd3kjchfvjj
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQIzBAABCgAdFiEES7Jt9u9GbmlWADAi64mZXMKQwqkFAmsdaC8ACgkQ64mZXMKQ
wqmdew/+LoiDeqt99ZNF62XIUN6EmJLPNMzjw+H0p5w8WiJlZNcFLcpe4Icsstg+
+k/UuFLq8KXSPFDpXkfamvIC9xf/Ssi04ryDsRGohKNNjoRdPzQXzvXkpdlghLJt
O2WsnhiLlGshIvEId/6lBn2BS3henMm5s4jN3S9yKcNgmhHCgeKbWNmKMsvFcwZQ
3Hq2+nn2Ae+pW7FNRRLQovzugBf03HGBZ7bEauF9vtzkKJufjByoUcf38MEpBh2e
zZqRcd7R8ctXhEDZIe/lx8kLQtl45zru0Eirk6mQ8NAyzQtwxkidi5K3Q2zavsBm
Aa//dHJ7VTe6Tj4dyoovsPcDXF61i0EhNPSJ/VFoSvlYpLcuXZymyj+pp3j0Y0OL
FZVp2buFElWrwgt2mCkNkLx8OGfZtnLzjJGhL9ivSezN9svq1zVnAOwldHUwO7X5
/JA2t1pwX5RDrYYj7nI4qg95Rtv12gqCSoK4hj7HFGvA+WalreKpIp6vkCxez5CT
Btv0te+dleRJZISaK1iL12AKgo9QeaHw+rSvLabbRKRZWOepQ0TEoqXGhIdP/0Ap
5k5pKWI24ZJqHWUH93LO3HwZotLSu6gtW4TQbg9Nfmi1TuZYfR5pomiWtsJO9G38
Ni3AaHzr/MakT2vEF4/SYhOaF0FlJMOB6d72sWMvRyO26UKv2rI=
=vB3c
-----END PGP SIGNATURE-----

--kqk5htd3kjchfvjj--
