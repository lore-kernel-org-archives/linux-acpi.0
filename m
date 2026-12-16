Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797463540;
	b=4SQoGB57tZqoh8aXn5/v0d/J3XxsFSbzmErbadzgqZJxrHpJ+nXquVqpNr7OJbZ9BKTg
	 LqfKJ+vaDAQthtfo4D4LzD4xKIQBWWf00wdb1K1a6MUikuAB6lvHFm+1Q8c4wzocSZvHH
	 WCrc121b1ZpXuxog89wn+HL5kcXKkN1xuzKvd70nU2XSqBfPyegP+jASRUUElY4PXSeff
	 fVJXf8M1B/QlUgkXwwuOmrz/0LahhYc3oIPJUj9wOR8+/RMDKS70QvecvHY9B/BL7ZUdb
	 pKFJSPtAEX8CoIBUryY8MCFr3en3hg9ZBEKYK+yHX4BTjoBLHZ2b4y+MjGBQmP71kXA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797463540;
	h=Received:DKIM-Signature:Mime-Version:Content-Transfer-Encoding:
	 Content-Type:Date:Message-Id:To:Subject:From:Cc;
	bh=Kd8bpGwto7Sj7FhhTDYucrLj1XbIMj2+fABHHtcaH8M=;
	b=5H46Yb/kt4xusRV+KJMVtugA6qdDUnJAL/Qcx5/m76mrAoUEb33hsWvMxwhbdLP3QSkU
	 37FMVq6giFMRgjEwXFRA91Z1s9geknC3cFPCV0WNEgSKhMlC/YCwfpGN8lppwt32HvJXL
	 jg/vW3YoOWoXrjaGZt3AmRbYHdXdAdtp1ryya/zBhzD1ZPsm9OI9v+MGapofwwzy7p0So
	 4rrbbev3khD3LD6UalLCdzYvMB9R4SWp8pSlQTiEkhSIIfHBJqFLNXo0FGWaX8haUbRz9
	 jCeaMyKJkaflxNJinH7JHpZOvTQBY3LjBMspzcEoFhijwa6us7QWdKcE6eYgqe1vP+A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="Jim/xabB";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E6E14606A31D;
	Wed, 16 Dec 2026 23:25:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Jim/xabB
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A7A201F00936;
	Wed, 16 Dec 2026 23:25:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797463539;
	bh=Kd8bpGwto7Sj7FhhTDYucrLj1XbIMj2+fABHHtcaH8M=;
	h=Date:To:Subject:From:Cc;
	b=Jim/xabBKZHJ2cZnNpy4p5rIV+xgJIBnsluXEVGaDAxrW2bO1rwzGmSA9eza7x/yb
	 8ru1TXvGWnEoBs7sxXcViTZsevM4mQUjBxF95RZMlJ7vFLmLE/ovMkDrpRrDvD8ry6
	 u3Xu5EQggJdzwEbq0cFLwHXBCKFMvKl8RWv5nAk7aHAFJQBvt6N2j78x/yzzac0LHU
	 ZP37ukDNfXDQHRtzx7oLyv4mp2tKdVW9ZyaFg2lTf5/G1uUJ1olUD71MTytT1S3tmn
	 PVra1DuMdpiVbDFJQZDwMaSBXPSrFXmgtXvRl1IA32bzlXR4SZYlb+D9goUbX8Bg9h
	 T+dt8EVu/R9Hg==
X-Mailing-List: linux-acpi@vger.kernel.org
List-Id: <linux-acpi.vger.kernel.org>
List-Post: <mailto:linux-acpi@vger.kernel.org>
List-Help: <mailto:linux-acpi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-acpi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-acpi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-acpi+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Thu, 17 Dec 2026 00:25:32 +0100
Message-Id: <DNMJN76PUNIJ.26KSGYRP089N6@kernel.org>
To: "Kees Cook" <kees@kernel.org>, "Andy Shevchenko" <andy@kernel.org>
Subject: Re: Ping^2: [PATCH v8 0/4] Add strprefix() and fix a bug with it
From: "Danilo Krummrich" <dakr@kernel.org>
Cc: "Bartosz Golaszewski" <brgl@kernel.org>, "Alejandro Colomar"
 <alx+linux-hardening@kernel.org>, "Alejandro Colomar" <alx@kernel.org>,
 "Steven Rostedt" <rostedt@goodmis.org>, <linux-hardening@vger.kernel.org>,
 "Krzysztof Kozlowski" <krzk@kernel.org>, "Maciej W. Rozycki"
 <macro@orcam.me.uk>, "Geert Uytterhoeven" <geert@linux-m68k.org>, "Andreas
 Schwab" <schwab@linux-m68k.org>, "Daniel Scally" <djrscally@gmail.com>,
 "Greg Kroah-Hartman" <gregkh@linuxfoundation.org>, "Hans Verkuil"
 <hverkuil-cisco@xs4all.nl>, "Heikki Krogerus"
 <heikki.krogerus@linux.intel.com>, "Joe Perches" <joe@perches.com>, "Johan
 Hovold" <johan@kernel.org>, "Laurent Pinchart"
 <laurent.pinchart@ideasonboard.com>, "Len Brown" <lenb@kernel.org>, "Linus
 Torvalds" <torvalds@linux-foundation.org>, "Linus Walleij"
 <linusw@kernel.org>, "Namhyung Kim" <namhyung@kernel.org>, "Rafael J.
 Wysocki" <rafael@kernel.org>, "Rob Herring" <robh@kernel.org>, "Sakari
 Ailus" <sakari.ailus@linux.intel.com>, "Saravana Kannan"
 <saravanak@kernel.org>, "Tom Zanussi" <zanussi@kernel.org>,
 <linux-acpi@vger.kernel.org>, <driver-core@lists.linux.dev>,
 <linux-kernel@vger.kernel.org>, <devicetree@vger.kernel.org>,
 <linux-gpio@vger.kernel.org>

(Intentionally dropping In-Reply-To and References for visibility. I notice=
d
that some replies reference both the v1 and v8 cover letters, causing some =
mail
clients to thread v8 under v1.)

On Mon Dec 14, 2026 at 9:47 AM CET, Bartosz Golaszewski wrote:
> I think it's not clear from the cover letter what the merging strategy is=
 for
> this series. I'd suggest an Ack from Kees and have it go through the driv=
er
> core tree but it's not explicitly said anywhere.

Kees, if this is fine with you I'd queue this up in the driver-core tree.

Thanks,
Danilo
