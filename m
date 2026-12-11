Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797015978;
	b=FOADNnZlpxGOGTfZsRI4eI9pNYmYM+LpYlWZU1QU7+xUd2S+UlTVgS/YkGZFPJLSB8d+
	 vZsNa2xF0YRaDzd8GzdRoSwjs0P6uAOpKTs4ZJD0Qo7A0AVStqtsqUxzTq2O2QDmzst12
	 tNOJdE+EHggxNc8lSDMI0rgKMx+H5Tbi5yNelohJx6tEAz5PGktxqIPwI/9P4LNpxMZBB
	 B/wBB6BF1VwNgtSatj9zlFkibsMnYFBqU2+6NzY4IhsSMrJVL5XWpL7CjnP2gdevXpIl9
	 wboYTQN9+n5uw7mNvYoW5vTP3YbA4I9IMIiKKwVFVcXdto40z9kZ0ACZ+s5HdbEc2WQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797015978;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=O0HBc2gUlSG0sBT3q5egIPgUKzG4s9nvFtit6dJH6wg=;
	b=y01/QgcRyc4eoxbfFMSV3VpiJdM5QvWbKOt2evvmoJJVcO0cWsKR9HKA5gHuA+/LorJk
	 Z4I3OS4vxHSl/uyECXQQuW1xE9MyKsgxLSoc3qPHzFSkbdIQGEFjA7HUa00shmKMyW7RB
	 v6wiakhabpXIOrIpInI/RrPZ3/8u9PFGE9uyBjzFpiLVgf2zyu2njXFQvXyq7Ba6fpjYO
	 h6Q6AQZ9z8YAhr193atjxNY1Lk4rqYi5VbOjZxTNMnggA8Sd4buvLh6YHXRdYC/snesmW
	 kxS3OOvkLdmljhsxsMTcR1KAgpaTszoRSRVNPx4WO7NcTeftnkhh4/GtICwOPYMdEtQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aEk6gfZ7;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 73027606A325
	for <linux-acpi@vger.kernel.org>; Fri, 11 Dec 2026 19:06:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aEk6gfZ7
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 28C0F1F01569
	for <linux-acpi@vger.kernel.org>; Fri, 11 Dec 2026 19:06:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797015978;
	bh=O0HBc2gUlSG0sBT3q5egIPgUKzG4s9nvFtit6dJH6wg=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=aEk6gfZ78BI/JMF85KeICeaT88MvUBojRPSMzoiDzoeFKHEWMsA+ukEsgs+VFV5O9
	 SlJy8eon1TVq7reubFAVZon/vV1QiOhdp3eVfv8GjMkmjBe6xqdDoPGOmi3oxYwVxg
	 sDGa2ailVPiu/W7bF+4USwawIfnvDI3ZxaXVMuBaU8pSjTYS9DAl/6PNJT0jloagn1
	 H8zVFwBh9JMBfBYQRoQXy2R0bGWDGy6HFONnaf3CVEnoD8hRmTGNxVr1MFubcdSKZz
	 nBu2HEfhdm+bHY6LR1SH6jZV8cqsAxZdBx6BQtekF+oDvByHPw830B8XjzoFmdiusn
	 /D0PGz8248iZw==
Received: by mail-lf1-f42.google.com with SMTP id 2adb3069b0e04-5be53e5fce1so1546168e87.1
        for <linux-acpi@vger.kernel.org>; Fri, 11 Dec 2026 11:06:18 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErF4WX/IcCp14Jgef2WqjWcDeRpGwZhFKZeet3cs2gvkckAx4d1qBXYVRZJj5cknKXFlmM5BLyH2Qvrm@vger.kernel.org
X-Gm-Message-State: AB4q+uEswlaXuEILqzQu3qQfzpd1IZsly286tWOMmPQqL9crYSi03Ru+
	zn/ffM0N3xlImQhwk8ElZIX783BJSujn/Dx2TdRRbLaZ9BWgJuK8rOEiZBrH8xtCbq07P5oZqbW
	IyQeMovihlhuAhMtfS7u8H82fLFhuBbo=
X-Received: by 2002:a05:6512:6d3:b0:5c1:5c55:2d2d with SMTP id
 2adb3069b0e04-5c5055342acmr877281e87.26.1797015976530; Fri, 11 Dec 2026
 11:06:16 -0800 (PST)
X-Mailing-List: linux-acpi@vger.kernel.org
List-Id: <linux-acpi.vger.kernel.org>
List-Post: <mailto:linux-acpi@vger.kernel.org>
List-Help: <mailto:linux-acpi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-acpi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-acpi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-acpi+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261211122620.106367-1-paul.cercueil@bootlin.com>
In-Reply-To: <20261211122620.106367-1-paul.cercueil@bootlin.com>
From: "Rafael J. Wysocki (Intel)" <rafael@kernel.org>
Date: Fri, 11 Dec 2026 20:06:03 +0100
X-Gmail-Original-Message-ID: <CAJZ5v0gEVN3=0vuub+26c-eA30XkDwjdE8moC7uxGkCBr6urjg@mail.gmail.com>
X-Gm-Features: Aa3M54o2-K-Kpnw90tkabR_K-BP0Ae_e-55UKoQvTcX9bYeW81gwAC_CW12Y5iI
Message-ID: <CAJZ5v0gEVN3=0vuub+26c-eA30XkDwjdE8moC7uxGkCBr6urjg@mail.gmail.com>
Subject: Re: [PATCH v11 0/4] ACPI: Add ACPI 6.5 fixed clock support
To: Paul Cercueil <paul.cercueil@bootlin.com>
Cc: "Rafael J. Wysocki" <rafael@kernel.org>, Len Brown <lenb@kernel.org>, Stephen Boyd <sboyd@kernel.org>, 
	Brian Masney <bmasney+clk@redhat.com>, Jerome Brunet <jbrunet+clk@baylibre.com>, 
	Russell King <linux@armlinux.org.uk>, 
	Maciej Wieczor-Retman <maciej.wieczor-retman@intel.com>, 
	Pawel Chmielewski <pawel.chmielewski@intel.com>, linux-acpi@vger.kernel.org, 
	linux-clk@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	acpica-devel@lists.linux.dev, Thomas Petazzoni <thomas.petazzoni@bootlin.com>, 
	gregory.clement@bootlin.com, maxime.chevallier@bootlin.com, 
	thomas.richard@bootlin.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 11, 2026 at 1:26=E2=80=AFPM Paul Cercueil <paul.cercueil@bootli=
n.com> wrote:
>
> Hi,
>
> Here's the v11 of my patchset that adds partial support for ACPI 6.5
> clock resources.
>
> It addresses comments from the never-happy Sashiko.

That still complains about a possible NULL pointer deref in patch 3:

https://sashiko.dev/#/patchset/20261211122620.106367-1-paul.cercueil%40boot=
lin.com

Is this real?

> The two parts (clk and ACPI) are needed for client code to just
> clk_get() the ACPI clocks, but there is no dependency between the two,
> which means that they can go through different trees if you think it's
> better this way.

Well, I guess it's better to route them together, but then I'd like to
get a tag on the clk part from someone.

Anyway, I think that this has just missed the mark for 7.5 because
I'll be sending pull requests for it next week and I want stuff to get
some linux-next coverage before I request it to be pulled.  Sorry
about that.

So please take your time, make Sashiko happy and target 7.6.

> Changelog in v11:
>
> [2/4]:
>   Instead of adding a new helper clk_find_hw_dev(), reuse
>   clk_find_hw() and pass it a new parameter.
>
> [4/4]:
>   Reword commit message
>
> Cheers,
> -Paul
>
> Paul Cercueil (4):
>   ACPI: Add basic support for ACPI 6.5 fixed clock resources
>   clk: Pass struct device to clk_find_hw()
>   clk: Update clk_find() to support an alt device name
>   clk: Search clocks of ACPI device with its companion device
>
>  drivers/acpi/internal.h |   3 +
>  drivers/acpi/resource.c | 157 ++++++++++++++++++++++++++++++++++++++++
>  drivers/acpi/scan.c     |   6 ++
>  drivers/clk/clk.c       |   2 +-
>  drivers/clk/clk.h       |   3 +-
>  drivers/clk/clkdev.c    |  48 ++++++++----
>  include/acpi/acpi_bus.h |   1 +
>  7 files changed, 205 insertions(+), 15 deletions(-)
>
> --
> 2.47.3
>
