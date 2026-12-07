Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796639709;
	b=Osq8qLOna7oST8cHpM2vgtf4XxHxh+iYaY62GIMPRXbKwZ0BGGOvbb59CXszZJY6euyV
	 ikMCsoOx+MsIAO2SAQcMJed6Pi49ZxIbQ63WiryMmt8Wew+yLee79VkI7Zmtikbv+eoFJ
	 agupezlpYzBuyR3T7+QWUKenhZ+tPPWbWoV9WChlTrChlleqSQ8mXFQrO0IvLjLPEMkq6
	 i6npwwVlMiPaZzM2xLSDVEImfEykCmwJLHCo0FxwstrMP7dYse01VscA6f+4NCaVkYlHD
	 D3JRgsFtJgBZ7td4yfCJMOSrFuESNWg0/4h2NdQJBYFiB7Q/Hmbwe3LdtqKXe7nu3eg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796639709;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=85BDWyNGKhD/cYLXMStkCXPgW8Z49eLIMvDZMX+Du/A=;
	b=A47vsOf84+41kkN/ULF1lVaxDWji2/EgaOgswU60fAEBEgA6eYBlAldsu5kh5x7svSbP
	 5qRKRqjknrGEMqwS43NnhVW3TYEON2WX7gpHgvoDiTpD2ZlshCznMWKsfqvjou0kYmi+g
	 4DUhZ4hjxIiNofxAwM9Ez88ZpvMieKKpwSkJ/9tw7xNKh9gmoAenhkNodGhWLl6Oz9ic4
	 +aOlYItgo0J+rUKSrLc2hSBTnHBHsUhMfnpfxgQGg3bmNOZkEZsA7lx4gRdmrpbtbnpBD
	 czvh5t7gxSvvl4UMq/OKTx3TKQnIMt2b/jJfl0egMUpN54RGdtGbgsctcNbVEZ6v0Hw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NNxoCFaE;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 413A0606A31D;
	Mon,  7 Dec 2026 10:35:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NNxoCFaE
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 07D961F0093B;
	Mon,  7 Dec 2026 10:35:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796639708;
	bh=85BDWyNGKhD/cYLXMStkCXPgW8Z49eLIMvDZMX+Du/A=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=NNxoCFaEtW3uj0QIgTQwjELkH3Dnm9/6JY+8x7NnHwr3KYjX9oyaLVmj6juR7maeP
	 tP8m/ElM0yYZ+ksFqdoMu3XQofKGshYbAxy3gag1r10ES/5ZorVdAfC5AR6CUflWkr
	 H0gnRIwebByvE1yPQfzqMzIvaSmqfQ9RHEkD68P75tQa7+awoG532OGzmJsiKta0pS
	 AC0i8HpX+DQY7USvy5JZewexU0n3TcapX5cmE7v4Oj34EUg9aBrF/QodxAO+dqDcQw
	 jMzprHdeJ98aT0Ejy8dDKduiHiSiN/halhy81Y+AfZUO3Z34/x0Pb8PIWv6f9bzFuI
	 bTelpuwY/tJxg==
Date: Mon, 7 Dec 2026 10:35:04 +0000
From: Lee Jones <lee@kernel.org>
To: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
Cc: Mika Westerberg <westeri@kernel.org>, Linus Walleij <linusw@kernel.org>,
	Bartosz Golaszewski <brgl@kernel.org>,
	Mathias Nyman <mathias.nyman@linux.intel.com>,
	linux-gpio@vger.kernel.org, linux-acpi@vger.kernel.org,
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH 02/10] gpiolib: acpi: Hold gpio_device reference in
 acpi_dev_gpio_irq_wake_get_by()
Message-ID: <20261207103504.GD12361@kernel.org>
References: <20261203205606.3905705-1-lee@kernel.org>
 <20261203205606.3905705-3-lee@kernel.org>
 <axKlkxrjjDD509_s@ashevche-desk.local>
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
In-Reply-To: <axKlkxrjjDD509_s@ashevche-desk.local>

On Fri, 04 Dec 2026, Andy Shevchenko wrote:

> On Thu, Dec 03, 2026 at 08:55:00PM +0000, Lee Jones wrote:
> > acpi_dev_gpio_irq_wake_get_by() obtains a descriptor from
> > __acpi_find_gpio() without holding gpio_devices_srcu or acquiring a
> > reference to desc->gdev.  Because acpi_get_gpiod() releases its
> > gpio_device reference before returning, a concurrent GPIO controller
> > unbind can free gdev and gdev->descs before gpiod_to_irq() and the
> > subsequent descriptor configuration helpers run.
> > 
> > Expose gpio_devices_srcu internally within gpiolib, guard the
> > __acpi_find_gpio() lookup with gpio_devices_srcu, and acquire a scoped
> > gpio_device reference via gpio_device_get() before leaving the SRCU
> > read-side critical section.
> 
> Yep, it sounds possible scenario.
> 
> ...
> 
> >  	for (i = 0, idx = 0; idx <= index; i++) {
> >  		struct acpi_gpio_info info = {};
> > +		struct gpio_device *gdev __free(gpio_device_put) = NULL;
> >  		struct gpio_desc *desc;
> >  
> > -		/* Ignore -EPROBE_DEFER, it only matters if idx matches */
> > -		desc = __acpi_find_gpio(fwnode, con_id, i, true, &info);
> > +		scoped_guard(srcu, &gpio_devices_srcu) {
> > +			/* Ignore -EPROBE_DEFER, it only matters if idx matches */
> > +			desc = __acpi_find_gpio(fwnode, con_id, i, true, &info);
> > +			if (!IS_ERR(desc))
> > +				gdev = gpio_device_get(desc->gdev);
> > +		}
> >  		if (IS_ERR(desc) && PTR_ERR(desc) != -EPROBE_DEFER)
> >  			return PTR_ERR(desc);
> 
> I would rewrite this as
> 
> 		struct acpi_gpio_info info = {};
> 		struct gpio_desc *desc;
> 
> 		struct gpio_device *gdev __free(gpio_device_put) = NULL;
> 		scoped_guard(srcu, &gpio_devices_srcu) {
> 			desc = __acpi_find_gpio(fwnode, con_id, i, true, &info);
> 			if (IS_ERR(desc)) {
> 				/* Ignore -EPROBE_DEFER, it only matters if idx matches */
> 				if (PTR_ERR(desc) != -EPROBE_DEFER)
> 					return PTR_ERR(desc);
> 			} else {
> 				gdev = gpio_device_get(desc->gdev);
> 			}
> 		}

This is just a re-jig, right?  No functional changes?

-- 
Lee Jones
