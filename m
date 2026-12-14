Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797264238;
	b=nApmtEUjdxzNDJrIa5lWemY7baGJFmTJgeN6C7kHhD0ns4GEwpO++6uaBUvy8uTUdyU1
	 MSm6cCiwoTLKpESh23GpJDFe5VK5Et6ElFuW/Tgll5eW+0tbeR1C6Hp774J+WQKMtdbVZ
	 1DOkZNCOboMdsUdm83DSwybypxRu5dNU6z2NptJtbQwi8pqucabQ5TtfR+KleLlzAlRER
	 qqn7d/fq8d63YAwUkx0Y9mQlKtTqBVbJL3ymKo+pVHGnTkZzY2C/a0pt5QnMlHyhyS+hx
	 et5mV47f88h5RwHlBbaa4dwO5S3FAv7e16i65r9hb77XJ4oDNemJterhxvcGGIaBGZA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797264238;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=+TnBO4VOd8BNryFotho/xWPjjU01ctzd4fhTIKzq0cw=;
	b=yRuriIzLJ0SYh6yWDS52jGoDflaMNPKKOGMHiMBYbir4Wjj8H0nCcq6tWcRJHYJOpP8G
	 p8PX8qXPPfSDlv1cRFcf13TX8KIJ/pMvQxDXjnzho0ZPX3ZVyGm7ej2LZCqzpo2mIhlQS
	 Fi3451MLwSBG8Fl0uHQx20nqjb6g+Nog15AiBTUT3b01VBBxaQN9oNukHhrqJtQ1dQAAh
	 TT1zEU6jCAwJCar0BXxqFXROfznjlm8rhAV32QkOeshLsO7R6Y7+i6MjHhI++2aZix/XF
	 kYy2fIGP4949qUciXzFFWg9uuutfJG+MG8tz9BJg6eFk1DavjhiZg0IqvyfMsIs5qSg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="Eh/RRyY7";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id BEE0D606A31D;
	Mon, 14 Dec 2026 16:03:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Eh/RRyY7
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id AF7521F01564;
	Mon, 14 Dec 2026 16:03:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797264238;
	bh=+TnBO4VOd8BNryFotho/xWPjjU01ctzd4fhTIKzq0cw=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=Eh/RRyY7/Fggzuwyt80JjjH/WmkOtNFimGaoEOnxHzv0sP36n9jvDFuwPTyDFZU75
	 6gWHwziNEdJMttKo1H/UOLyXMtTab2xs6ImWYEoACbu7pH6cDyrhBBcXO2I7g3Oo+x
	 GDZMZ004044G3+DkYmEXTkmPoXAKdDo4L/TDtnaZFFcrGAD9lpZetmGATHCtZbDxqG
	 MpUvAjRx3Q5EPqftwhO7/XGIK6Guc3o1dD2GpdVLFjeN7VrOolBYuMrb+eS3ki2SB5
	 SsOxfuyczIBRdxx2oGBRa6530pck3DfuAk8pN3EcJgmT6VCxzSaqKeHOIqPycOFbUk
	 sg6K5h76p2OSA==
Date: Mon, 14 Dec 2026 17:03:55 +0100
From: Bartosz Golaszewski <brgl@kernel.org>
To: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
Cc: Lee Jones <lee@kernel.org>, Mika Westerberg <westeri@kernel.org>, 
	Linus Walleij <linusw@kernel.org>, Mathias Nyman <mathias.nyman@linux.intel.com>, 
	linux-gpio@vger.kernel.org, linux-acpi@vger.kernel.org, linux-kernel@vger.kernel.org, 
	stable@vger.kernel.org
Subject: Re: [PATCH v3 2/9] gpiolib: acpi: Hold gpio_device reference in
 acpi_dev_gpio_irq_wake_get_by()
Message-ID: <he5fhhsv5z52aim3rlobdw5hgysgoqxikwj4jl76zzc5c3vrvk@fwrpy5jlanug>
References: <20261213164134.3360665-1-lee@kernel.org>
 <20261213164134.3360665-3-lee@kernel.org>
 <ax_HK_ojbaaqByW8@ashevche-desk.local>
 <20261214104739.GC4353@kernel.org>
 <ax_NvN8KPaMSS1lQ@ashevche-desk.local>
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
In-Reply-To: <ax_NvN8KPaMSS1lQ@ashevche-desk.local>

On Mon, Dec 14, 2026 at 01:06:36PM +0200, Andy Shevchenko wrote:
> On Mon, Dec 14, 2026 at 10:47:39AM +0000, Lee Jones wrote:
> > On Mon, 14 Dec 2026, Andy Shevchenko wrote:
> > > On Sun, Dec 13, 2026 at 04:40:29PM +0000, Lee Jones wrote:
> > > > acpi_dev_gpio_irq_wake_get_by() obtains a descriptor from
> > > > __acpi_find_gpio() without holding gpio_devices_srcu or acquiring a
> > > > reference to desc->gdev.  Because acpi_get_gpiod() releases its
> > > > gpio_device reference before returning, a concurrent GPIO controller
> > > > unbind can free gdev and gdev->descs before gpiod_to_irq() and the
> > > > subsequent descriptor configuration helpers run.
> > > > 
> > > > Expose gpio_devices_srcu internally within gpiolib, guard the
> > > > __acpi_find_gpio() lookup with gpio_devices_srcu, and acquire a scoped
> > > > gpio_device reference via gpio_device_get() before leaving the SRCU
> > > > read-side critical section.
> > > 
> > > Hadn't I given a tag?
> > 
> > Yes, you had.  Sorry Andy, I missed it.
> > 
> > Would you be kind enough to add it again, so b4 can pick it up please?
> 
> `b4` is able to pick from previous series, no need to repeat, but
> Reviewed-by: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
> for everybody's convenience.
> 
> OTOH, if Bart gives his tag, I can supply it via my tree.
>

I think it's better if I queue all the fixes from the series directly
for v7.4?

Bart
