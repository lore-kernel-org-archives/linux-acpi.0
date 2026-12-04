Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796407400;
	b=v74HJMDuiOOWBYKi9TpZ8E27jyhPbSNRovZO/OoKtBqq2JfRgKZEr05DYpejUwjf5acI
	 k+f1BI22nFdCBOkikxR5uyv/VHCjE5FMn1KIsiV/52fvFbedSQxtnt9GkmWs9piXLFUJP
	 3IKo+u990O/ExZFyMhcLs0HXuKCyMAeDVuNmDCsskG114ryfQrOHQ3uW9e43SiWCaN4AY
	 vvU7taoShkO6XjzNaSRYLcMF19446N4xJsbUq0i1r8B9bEhSpaXvc2vdzRC3nZGkLtUrw
	 v1gNvJGlZDjtgqfQ55ZgYtdKLCJ9/FNHs6D+kCe8sQXllcL1Z7RT6r6FGM5H9olFGjw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796407400;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=7f/kUZkx0W0FCFtbrQjN6AZ6ecVRBVH1WzTC9K2zhVc=;
	b=Vezo6KdmB5BQ4j51qcDRTijbZpjYaQ5JNkXpABxZMNOHM6x9og/R9vuJWlAXsq/ZDr/E
	 +b+iCTDEex07jXcJJTewItdkTK7HmpaR1bSkKEwf0raySrH90mxTCexPK1m3Kz59cWncJ
	 IhXR0RPqh71i8IOA4dZHYw9Z8SdEayTbm1G5bRoNleHbXztbGLXPbkdUlTJJWzkkdC9b3
	 FcCoFCg80B0k7CF3QJGBf3Gp9DM4h4ir5VZ181uIWB+dXBdOu09FV9up/gZTW5WT5nM6h
	 qSDDDjJQoXmLBu/cdEdQ8U70PgM02rpAYnZLIPozBPF40gFBaTuqRB0OsE6wM7h5cYw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZQ1ZtuNp;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5B0C260A6F66
	for <linux-acpi@vger.kernel.org>; Fri,  4 Dec 2026 18:03:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZQ1ZtuNp
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9A3FE1F00A06
	for <linux-acpi@vger.kernel.org>; Fri,  4 Dec 2026 18:03:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796407399;
	bh=7f/kUZkx0W0FCFtbrQjN6AZ6ecVRBVH1WzTC9K2zhVc=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=ZQ1ZtuNp0lywDyaBJlWTBpqt5PBNqbX/Sc/9b63ZFO3mFKRsxJAwoBUePWv8GBG12
	 72FNWLTyqsHMPU8C69XYy8jp3Z+cTkr1RuR1bAWFYrFwTCD/HzqjcUF62MxOS/WAL2
	 nSU0DY63bxsRopwh1jHbD+4ntSocJKTTnkvU9R5iriNzxPoimtYBvsbjE7ewlcfvvu
	 flUcmVPoK12c9Olo+M4f68wfVK7OzGY+QKl8om/wk7rXyef1IVE1i0iyd6+KfwKhoK
	 UIfeX4y+0/XiusezSg6//rP6yNsqKfu1nj1nKztIzrcE0kOugDZJK4/c5VglT8+d2d
	 ceFXvzngiZvRg==
Received: by mail-lf1-f54.google.com with SMTP id 2adb3069b0e04-5c158c4c15fso1269967e87.1
        for <linux-acpi@vger.kernel.org>; Fri, 04 Dec 2026 10:03:19 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErFc3g7dSaLlY6TPzcRvY8Rs6GdL/lyOpQeP6+V4G2/4gSLS0W9cW2lc0XFjQ3G/+A6Lm2jlf7MZfElH@vger.kernel.org
X-Gm-Message-State: APuU4Z+4nx9psGgkHuvzWe4CMES/83wt891yL4TY3pNVMInScO0WO95w
	RT4E2zrTqQ7Mtt8x6WfGOhEfxVXyDG0bjC1PWkCpUWwtBdPDRfKDTiTEbrk5WHYG+uIjoNt9Grz
	dg31dU+RgcCKht00/FfmfKRlOqBFC/fE=
X-Received: by 2002:a05:6512:3b0e:b0:5c1:4bb3:afbc with SMTP id
 2adb3069b0e04-5c3799e2fb2mr1827256e87.26.1796407398158; Fri, 04 Dec 2026
 10:03:18 -0800 (PST)
X-Mailing-List: linux-acpi@vger.kernel.org
List-Id: <linux-acpi.vger.kernel.org>
List-Post: <mailto:linux-acpi@vger.kernel.org>
List-Help: <mailto:linux-acpi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-acpi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-acpi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-acpi+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <2290486.irdbgypaU6@rafael.j.wysocki> <3455879.44csPzL39Z@rafael.j.wysocki>
 <axL7HCqonWIlQYz3@ashevche-desk.local>
In-Reply-To: <axL7HCqonWIlQYz3@ashevche-desk.local>
From: "Rafael J. Wysocki (Intel)" <rafael@kernel.org>
Date: Fri, 4 Dec 2026 19:03:05 +0100
X-Gmail-Original-Message-ID: <CAJZ5v0gp-0_jdh_HeUK1UmfeSV747nLYbQGXxCXgQRF8JA7_wQ@mail.gmail.com>
X-Gm-Features: Aa3M54oDr51X4UyPaK0b1horPe4gw9q9NMMqKkz3qm7I764h1k5oNGFh5dnCBbE
Message-ID: <CAJZ5v0gp-0_jdh_HeUK1UmfeSV747nLYbQGXxCXgQRF8JA7_wQ@mail.gmail.com>
Subject: Re: [PATCH v1 2/2] ACPI: utils: Add acpi_path_free and adjust acpi_handle_path()
To: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
Cc: "Rafael J. Wysocki" <rafael@kernel.org>, Linux ACPI <linux-acpi@vger.kernel.org>, 
	Zhang Rui <rui.zhang@intel.com>, Sakari Ailus <sakari.ailus@linux.intel.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 4, 2026 at 6:40=E2=80=AFPM Andy Shevchenko
<andriy.shevchenko@linux.intel.com> wrote:
>
> On Fri, Dec 04, 2026 at 05:20:13PM +0100, Rafael J. Wysocki wrote:
> >
> > Introduce acpi_path_free for auto-freeing ACPI object paths returned
> > by acpi_handle_path() and adjust the latter to return a const char
> > pointer because that's what all of its users assign it to.  While at
> > it, clean up the acpi_handle_path() function body a bit.
> >
> > Use acpi_path_free in acpi_handle_printk() and __acpi_handle_debug()
> > that already call acpi_handle_path() and make acpi_object_path()
> > call acpi_handle_path() and use acpi_path_free to reduce code
> > duplication.
>
> ...
>
> >  static ssize_t acpi_object_path(acpi_handle handle, char *buf)
> >  {
> > -     struct acpi_buffer path =3D {ACPI_ALLOCATE_BUFFER, NULL};
> > -     int result;
> > -
> > -     if (ACPI_FAILURE(acpi_get_name(handle, ACPI_FULL_PATHNAME, &path)=
))
> > +     const char *path __free(acpi_path_free) =3D acpi_handle_path(hand=
le);
> > +     if (!path)
> >               return -ENODATA;
>
> Ah, the same error code is already in use. Okay for the first patch then!
>
> > -     result =3D sysfs_emit(buf, "%s\n", (char *)path.pointer);
> > -     kfree(path.pointer);
> > -     return result;
> > +     return sysfs_emit(buf, "%s\n", path);
> >  }
>
> ...
>
> > - * Caller must free the returned buffer
> > + * Caller must free the returned buffer or use acpi_path_free.
>
>  * Caller must free the returned buffer or use acpi_path_free().

acpi_path_free is a data type, not a function.

Anyway, I'll change it to "Caller must ensure that the returned buffer
will be freed.".
