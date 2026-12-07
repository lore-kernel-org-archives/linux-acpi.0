Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796634883;
	b=0mKxhJVAmDqxd8euio5X0sz8/72kxtBPse+WkuRwjGGFHXVPpTIll24nRfupKJ6okQt6
	 +Pg/aykXTa9ru+8XIh3eph5ZG7jA0nSh+OlZK5iXiUHYqd4kHOcj5AezeUVUU5HdEsMHg
	 hSTZMKD1KRcZepBZuB0/utSz3yXOrsXy6ABGingvmRU6vUeY+WcJBeMvRCfZvpFUKIxUe
	 T5sr8v03/5bt6QV/cFXFJpGFoNTN6pfw+rkKKVKY1+o7yaM1RkOZAxE3xYn2sLGa+9/jt
	 gNQ6e07dstzayCbMxzW1R+G1rA/XiMU9wNNmopA5ElhEmqEQmJIn3UatqeLDU0KWLzA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796634883;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=x1f9FnqSenASrC+9/vE18m5LodCIXuTJFtlkaLWI7v4=;
	b=xhdcjHfxm+G0Mbv1uFtVHaYruuEmfNGYL41W9eYml2gxJUu6vgP34GZsiclcdPjs11jW
	 Q7gvJ3xny+RbnlyRSmUf7LmeVt8DiHwRHuEx3cO+kqeoIgEFp3v8m9YMsuYe34D0Z5qQ/
	 R7Sv/KWPIRj9muCBJ71SKvIgB4jNeof8PLRUqqsb9x/5OqP/Sn4Pp8QhXXtREP0Lq7B8Q
	 2qC10Zcp4TG6mnBWymOpTw+elZnwVrN+DUWBrNvUg/jkULURo6KZbZ/M1KSJdovj/N4Pd
	 Np5tlyjrSyXI7WDldlWlDWqt2Lbv2yHhW/AFxP7z61gW55sEjBSURraPcMdW68lp+qw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NK8807E1;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id D37A5606A31D;
	Mon,  7 Dec 2026 09:14:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NK8807E1
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 1B3B01F00936;
	Mon,  7 Dec 2026 09:14:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796634883;
	bh=x1f9FnqSenASrC+9/vE18m5LodCIXuTJFtlkaLWI7v4=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=NK8807E1LwVjWpXqfyMrSPL10shJWBcIb3kCVWa7f/BFH0PR3D9jWGRDchOOL1IQb
	 GmYefdjhv+mjnooLXYyGAYCjNMwqNiSwJboLn9Kz7w3OPA2a2HQfvFQNe/wJvloYGC
	 Ok1AnmX/SculmGhRpClZ2GqKB3r43ejkOOtOvrpU6fa8J1V27GPHmBXKcwsZXRv3hi
	 /R54DLXaEYULIJdQ4MusYACDsXv2JKwXnt3FYwN72LCGRAKOufwV0FsIHWiF+5iqWe
	 uOv3PBywE6HypGRt7jI5y+AbHosRri1u9zMB7P6LjIxsJlVeMIV/RMF7ytPAt0HoNB
	 ZRkBEaX2zobww==
Date: Mon, 7 Dec 2026 10:14:41 +0100
From: Bartosz Golaszewski <brgl@kernel.org>
To: Alejandro Colomar <alx+linux-hardening@kernel.org>
Cc: Alejandro Colomar <alx@kernel.org>, Andy Shevchenko <andy@kernel.org>, 
	Kees Cook <kees@kernel.org>, linux-hardening@vger.kernel.org, 
	Krzysztof Kozlowski <krzk@kernel.org>, "Maciej W. Rozycki" <macro@orcam.me.uk>, 
	Geert Uytterhoeven <geert@linux-m68k.org>, Andreas Schwab <schwab@linux-m68k.org>, 
	Daniel Scally <djrscally@gmail.com>, Danilo Krummrich <dakr@kernel.org>, 
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>, Hans Verkuil <hverkuil-cisco@xs4all.nl>, 
	Heikki Krogerus <heikki.krogerus@linux.intel.com>, Joe Perches <joe@perches.com>, Johan Hovold <johan@kernel.org>, 
	Laurent Pinchart <laurent.pinchart@ideasonboard.com>, Len Brown <lenb@kernel.org>, 
	Linus Torvalds <torvalds@linux-foundation.org>, Linus Walleij <linusw@kernel.org>, 
	Namhyung Kim <namhyung@kernel.org>, "Rafael J. Wysocki" <rafael@kernel.org>, 
	Rob Herring <robh@kernel.org>, Sakari Ailus <sakari.ailus@linux.intel.com>, 
	Saravana Kannan <saravanak@kernel.org>, Steven Rostedt <rostedt@goodmis.org>, 
	Tom Zanussi <zanussi@kernel.org>, linux-acpi@vger.kernel.org, driver-core@lists.linux.dev, 
	linux-kernel@vger.kernel.org, devicetree@vger.kernel.org, linux-gpio@vger.kernel.org
Subject: Re: [PATCH v8 0/4] Add strprefix() and fix a bug with it
Message-ID: <tsulqd4bexiv6hmru3lchcoo34aiaiy3vbeqr4kelkepqp7gwy@ulxy5wth3jgf>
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
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <axKxwhUiNoSqZ4kt@devuan>

On Fri, Dec 04, 2026 at 01:29:07PM +0100, Alejandro Colomar wrote:
> Hi,
> 
> Here's a gentle ping on this patch set.
> 
>

While I agree with the ping and would love to move this series forward
too, could you please trim your responses? There's no need to include the
entire cover letter here.

Thanks,
Bart
