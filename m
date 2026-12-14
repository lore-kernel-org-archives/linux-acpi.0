Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797261756;
	b=yPI910gPZLAQhZqg24oZYDLtsN+zavmVYFIh56APc4Cs7mtG/4foVvsOtnKXzO16QfkU
	 WV05iPtAy2B/nunz9DQLlDqY18JMAfLfy7rRFb2avRFw7SJuijwcdtC/ly/aS9ubFLInF
	 wdypcEb3te12KdeYjyT81vSdS8ojnKtsuZG8YU+K2Em1TnTo6TdL6odEBMlVT2EeChcfA
	 rDcVLlTnggp7bYv4dKdzLp8Bt/opBhCkLUbYEHQZwUvu6Rg7qsCmTDWUK9Ac/Yxw9Eq29
	 h6YwJRhASoGX0OU+G/Y01U/yg6ZsKfeG7Vi2eihVaq8uMPgAfRTVo3w510L/HBajgFA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797261756;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=tXVybIqZo37lgoNxnl5qjTf8TLe0PXjERM89J2DBRgs=;
	b=uvfCUdoHlVPkB2y4yk/Z4O55hctdooojblFEWnPklshHRfKFljH+Y1Obao3OW9bJ/Vs3
	 etguGpP/zVpe7VqmwrgjhUTLobZUfPvqT1mWPWs4EC+2/NXV9yRHNaNHOPUI98Ds9xR6q
	 wsIqAFWqNATlFQ3wW9lYEVyNnCH1VkanOzYvq5mCOzX8C05Mfabpc3Ge4eH2uTadGYkhu
	 Q1/6qQU1+mKqHE6YYjoUPPXBx501hdLvbA0zob5OIt2WprbQkqFcrDeEeFp81csCs1BVL
	 4U8EmKMQHf6ycj5ja7YmvgD/pTcNdwBqV87xUd35JaDfy3WFHLdq3wbMN8rXRZVbxnA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XHA49Lrp;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9E377606A31D;
	Mon, 14 Dec 2026 15:22:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XHA49Lrp
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 31AB31F00936;
	Mon, 14 Dec 2026 15:22:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797261756;
	bh=tXVybIqZo37lgoNxnl5qjTf8TLe0PXjERM89J2DBRgs=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=XHA49Lrp8HW9NK2KP2mYbv0TVzfcORn62byfnm6A8LP0Syl8T8LgaWKd7ouFnFeAA
	 mhpeLQRtOc4m6OdM2SYwLEj08ygIi04u5RhIUqwnk3uoPMZBJ4DoMmJYGGBDlg1pZF
	 678/sQEzt+TEbH7bgAmDGuYk/2ImqRlX0GxF7MUgtJ4y2sTsX+jIcVeIXun8JNEENa
	 mXekw5m4klfTiCIJAmARKlzrydc7itz62IWveUmX0EE4jqJ3JL4RVJzr20uA+Fqy3v
	 R7uu/hYUYDvUO/BzGE0Fx0zv0FCi0GkNFwmhNpNuB+2Bd67qKqdPaFN8p8hSKtanYA
	 yumuNvW1WFZFg==
Date: Mon, 14 Dec 2026 15:22:31 +0000
From: Lee Jones <lee@kernel.org>
To: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
Cc: Mika Westerberg <westeri@kernel.org>, Linus Walleij <linusw@kernel.org>,
	Bartosz Golaszewski <brgl@kernel.org>,
	Mathias Nyman <mathias.nyman@linux.intel.com>,
	linux-gpio@vger.kernel.org, linux-acpi@vger.kernel.org,
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH v3 2/9] gpiolib: acpi: Hold gpio_device reference in
 acpi_dev_gpio_irq_wake_get_by()
Message-ID: <20261214152231.GL4353@kernel.org>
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

On Mon, 14 Dec 2026, Andy Shevchenko wrote:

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

Thanks.

-- 
Lee Jones
