Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797580757;
	b=xd0bBRaklPsMBDnjV9/8dGt7i9oSLjyagm0FfSaX7QmB1ILJfIyoaiCYILyA5V0MOdVu
	 205a+UHONRTclYQsQ1t37wYQD4SEo6nlYVhsxmOM253fH1J7EcyFCWDkm6jrraU/Zk8ul
	 /v3rlxEfAjmBa1k5h1nWnYQNxyJOfeAgbw+dLtsGReTNuCApagTk1Xvfr0J/3EEZ1L+bO
	 8NYn2MM1V672+Meg8ildZvvlrcYUTY3RW6JWG+AvhDuGf+1qg9dmf+3RJ3VLPNi+U7V2m
	 LsY6aH267ACdT8WmQbzHXlmyLE4GDhhlX1rTXrP9Pk54o8OhgEHrfldb6eWcLfykSYg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797580757;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=wlL8ujA73PBMwGb3DPhNRhcHVl7LiFjlbB0CvCKLcY4=;
	b=ZacBrymAUk4G4ruNe8hVyFJTprQ5XDYZ36PSxyHmMvCxewA336Frkg8yTw80vsMGlXec
	 7AcrcV79Frln+11OsC8FDnXOi0n3bTzaYuGW7oI9dw1UmYetDj+SjM/HdlucCc5U0VZ5q
	 wHXTbuO+b5JIhA4+cdojt51SBSswA6uEjZzza63FgLI/tgw6oAvzqctsn+z0YyTc+HrhE
	 +YzE3IKKB4wqIkXfd7/8mYMtxkUdNpQpuCjfoHkitq/Mpe6/kyJqAmKsN9EfWLA1MuUVa
	 I9qSoa0wM2fzuVsR5CVxXuJ2/rLOUV6k0Yaa5zOAtorXj+k2QvS5z5bDwa8HT4++EeA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kAr02cL1;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id C85C8606A32D;
	Fri, 18 Dec 2026 07:59:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kAr02cL1
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 7D81B1F000D9;
	Fri, 18 Dec 2026 07:59:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797580757;
	bh=wlL8ujA73PBMwGb3DPhNRhcHVl7LiFjlbB0CvCKLcY4=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=kAr02cL1DrF5zKymgs+wx1htAEsFimzbcMz572ZEgqZHdSAfSzh2LkCq6I1yyNc9p
	 vzhW86/BGZrgQStHzTrO5bgYVX90zvQmaJDpTjdssv0t4MLUPCMrLnFVmfmwwNSAnd
	 ygpwtD0wX+QbSER9GLkdUEkJJQvxdIyUOzJpcwOCkz4FBTTWfLEkjwEWFYdNMh+QL/
	 iIeO8U0IZ59+6koRR2diz1aUWulWWkKS2uRvsRJkIBLdLtVURNBMimUmYrIQBIZ374
	 fPH2zXaU5B/CeIZH1bTTttTKS1+eV6TiVhqYPiY8t28yjZgsDsgbgI8FZfYWrrH2LT
	 Cfvz2HbS6keJw==
Date: Fri, 18 Dec 2026 08:59:09 +0100
From: Bartosz Golaszewski <brgl@kernel.org>
To: Danilo Krummrich <dakr@kernel.org>, 
	Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Cc: Andy Shevchenko <andriy.shevchenko@linux.intel.com>, 
	Daniel Scally <djrscally@gmail.com>, Heikki Krogerus <heikki.krogerus@linux.intel.com>, 
	Sakari Ailus <sakari.ailus@linux.intel.com>, Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
	"Rafael J. Wysocki" <rafael@kernel.org>, Danilo Krummrich <dakr@kernel.org>, 
	Johan Hovold <johan@kernel.org>, Hans Verkuil <hverkuil@kernel.org>, 
	Laurent Pinchart <laurent.pinchart@ideasonboard.com>, Kees Cook <kees@kernel.org>, Andy Shevchenko <andy@kernel.org>, 
	Len Brown <lenb@kernel.org>, Rob Herring <robh@kernel.org>, 
	Saravana Kannan <saravanak@kernel.org>, Linus Walleij <linusw@kernel.org>, 
	Andrew Morton <akpm@linux-foundation.org>, "Gustavo A. R. Silva" <gustavoars@kernel.org>, 
	linux-acpi@vger.kernel.org, driver-core@lists.linux.dev, linux-kernel@vger.kernel.org, 
	linux-hardening@vger.kernel.org, devicetree@vger.kernel.org, linux-gpio@vger.kernel.org
Subject: Re: [PATCH v5 00/10] gpio: make gpiolib-shared more fwnode-centric
Message-ID: <ja4ziu5htelohpef4vqma7l5vwafctunnfm4vxp2nj3gfdp3ek@ptg6zi7uah3f>
References: <20261130-fwnode-for-each-prop-v5-0-2eac6c4937f9@oss.qualcomm.com>
X-Mailing-List: linux-acpi@vger.kernel.org
List-Id: <linux-acpi.vger.kernel.org>
List-Post: <mailto:linux-acpi@vger.kernel.org>
List-Help: <mailto:linux-acpi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-acpi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-acpi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-acpi+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261130-fwnode-for-each-prop-v5-0-2eac6c4937f9@oss.qualcomm.com>

On Mon, Nov 30, 2026 at 03:47:49PM +0100, Bartosz Golaszewski wrote:
> Currently the code in gpiolib-shared.c only supports OF nodes and uses a
> lot of OF-specific APIs. This series attempts to make the code more
> generic, ahead of extending support for sharing GPIOs to other types of
> firmware nodes, by defining two new fwnode operations, implementing them
> for OF nodes and using them in GPIOLIB in order to limit the OF-specific
> API usage to only a few places guarded by ifdefs.
> 
> The new fwnode APIs are:
> a) property_get_names() - this closes the gap between OF nodes and
>    fwnodes: OF nodes allow users to iterate over all properties while
>    fwnodes don't advertise all properties in any way at the moment
> b) count_references() - there's currently no way of counting references
>    in an fwnode reliably: using fwnode_property_get_reference_args()
>    does not work for empty references (e.g.: phandle = <0>, <&foo 1 2>;)
> 
> The first patch adds a CLASS() for string arrays. The following 6 define
> and implement new fwnode operations. The final patch generalizes the code
> in gpiolib-shared.c.
> 
> Merging strategy: patches 1-8 should go through the driver core tree and
> be provided on an immutable branch to me so that I can pull it and queue
> the final 2 patches via the GPIO tree.
> 
> This series depends on the series from Alejandro Colomar adding
> strprefix() as indicated in the b4 tracking.
> 
> Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
> ---

Danilo,

I see you queued the strprefix() prerequisite for this series. Do you
think it would be possible for you to queue patches 1-8 for v7.5 as
well? They introduce new interfaces so there's no risk of regression and
it would make me not have to bother you next cycle for an immutable
branch for the final GPIO patch.

Thanks,
Bartosz
