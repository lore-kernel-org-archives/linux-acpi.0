Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797269782;
	b=LoL55c611Att+FIiywux6KzXGKkELsbhPm6PCleib6rJLZknEACu/6d+L4DiDOn4L4WX
	 7wpStxd+tcoYdfiCFVmRzTZmtXlaRSuxnWjOZKYkGYPJfrE3ukahsaz4de5QH6ZuQNIF5
	 9pdZ42fDomTmxa4BgRugFAuna4NtSKqU8NxN4L/D9DyYB5wv6Aei29WpuYEVNxkzrOESH
	 cgKIwYc+oHAXw9VP5lQMV4PC/kB9CwlJqTIMuAP0IyElcXDYdsSF4QUuaNFGzBU2fgeOv
	 0c0lfWDWLXHo6yIusATkgMP3mqXYuIqjkady5+IDgpdmXTh+15lbOTEGVxon+ciNm7g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797269782;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=gDf52FRQh8NHLBPi/xF7I8IF8gFJiFZ656WdN6NWU/4=;
	b=t81rL9tsKp81suuNN8kfwycKqwA8P4PPlEmWQusS+THElRwIGIyVLAx7cp/dw/VCaw0r
	 g90AHDFdRKf36ZlIhYYvIdR11ga/VxHnNmktZCOE9b1lBOCxlHDKfICjrjjTHkhYpg4bA
	 vVnzKMWGlBeFtWfLSYCMe6Poj7gQFgSOcEUWDmSqEERvz4EiqZxISDxlPbCBBARqHfEXW
	 ehS4ThTc2+dfARtHx5QP1Gw9KVtnrroh7alfRFWUyuFImtmn6zPbDNGEFLmV2TRgaLhd6
	 E01FWGG5S4cca3JWV8QjwDI8Ri0f5Vrl+k4lyDdt25wqEPDLmmkVMvcNSQ+09GH9gTA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aEYmeQ94;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4768E606A338;
	Mon, 14 Dec 2026 17:36:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aEYmeQ94
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2A6331F01566;
	Mon, 14 Dec 2026 17:36:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797269781;
	bh=gDf52FRQh8NHLBPi/xF7I8IF8gFJiFZ656WdN6NWU/4=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=aEYmeQ94xOcLaypwKHG6vz1i2UEmM/MSpgKsHPVwvhb8zFZ5QDo06c7EuEtliESf9
	 5H0Y5SZH1QCFt03MJNeBXLfa+h2vA+puys2Cz0bvN8sqwcGJ6ti3bZBv5W2xFtb6Sq
	 kHFO04W8er/Kvqvhbiv53G0V4tGLfelG4El7f8Zjd0ibmdaxmijyQtA6RD1Io8Zfir
	 Jod6uQ1v1HHNbySR9ZuW0w2+lYPTgCaZrVv4spkv/eHNgU8Z6HZaqJaunph1eUmrye
	 qARgzblGC/DU1VlBX3rOTD4Dz5+2puxLhlOOzT1Kf0hkfqokcxkxInUv/sX/CWsUTr
	 7kg96vUSQzIJA==
Date: Mon, 14 Dec 2026 17:36:17 +0000
From: Lee Jones <lee@kernel.org>
To: Bartosz Golaszewski <brgl@kernel.org>
Cc: Andy Shevchenko <andriy.shevchenko@linux.intel.com>,
	Mika Westerberg <westeri@kernel.org>,
	Linus Walleij <linusw@kernel.org>,
	Mathias Nyman <mathias.nyman@linux.intel.com>,
	linux-gpio@vger.kernel.org, linux-acpi@vger.kernel.org,
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH v3 2/9] gpiolib: acpi: Hold gpio_device reference in
 acpi_dev_gpio_irq_wake_get_by()
Message-ID: <20261214173617.GP4353@kernel.org>
References: <20261213164134.3360665-1-lee@kernel.org>
 <20261213164134.3360665-3-lee@kernel.org>
 <ax_HK_ojbaaqByW8@ashevche-desk.local>
 <20261214104739.GC4353@kernel.org>
 <ax_NvN8KPaMSS1lQ@ashevche-desk.local>
 <he5fhhsv5z52aim3rlobdw5hgysgoqxikwj4jl76zzc5c3vrvk@fwrpy5jlanug>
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
In-Reply-To: <he5fhhsv5z52aim3rlobdw5hgysgoqxikwj4jl76zzc5c3vrvk@fwrpy5jlanug>

On Mon, 14 Dec 2026, Bartosz Golaszewski wrote:

> On Mon, Dec 14, 2026 at 01:06:36PM +0200, Andy Shevchenko wrote:
> > On Mon, Dec 14, 2026 at 10:47:39AM +0000, Lee Jones wrote:
> > > On Mon, 14 Dec 2026, Andy Shevchenko wrote:
> > > > On Sun, Dec 13, 2026 at 04:40:29PM +0000, Lee Jones wrote:
> > > > > acpi_dev_gpio_irq_wake_get_by() obtains a descriptor from
> > > > > __acpi_find_gpio() without holding gpio_devices_srcu or acquiring a
> > > > > reference to desc->gdev.  Because acpi_get_gpiod() releases its
> > > > > gpio_device reference before returning, a concurrent GPIO controller
> > > > > unbind can free gdev and gdev->descs before gpiod_to_irq() and the
> > > > > subsequent descriptor configuration helpers run.
> > > > > 
> > > > > Expose gpio_devices_srcu internally within gpiolib, guard the
> > > > > __acpi_find_gpio() lookup with gpio_devices_srcu, and acquire a scoped
> > > > > gpio_device reference via gpio_device_get() before leaving the SRCU
> > > > > read-side critical section.
> > > > 
> > > > Hadn't I given a tag?
> > > 
> > > Yes, you had.  Sorry Andy, I missed it.
> > > 
> > > Would you be kind enough to add it again, so b4 can pick it up please?
> > 
> > `b4` is able to pick from previous series, no need to repeat, but
> > Reviewed-by: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
> > for everybody's convenience.
> > 
> > OTOH, if Bart gives his tag, I can supply it via my tree.
> >
> 
> I think it's better if I queue all the fixes from the series directly
> for v7.4?

No rush.

Happy for them to go into he next merge-window.  Most have.

-- 
Lee Jones
