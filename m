Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796717323;
	b=rhBBhk7ff2vEp0vC/BK3d6lz0eZbrpW/OV/RSKtXatxGZgzaNE9tZJT1qSH/Yt4r5sGK
	 KGvaGnHO4Xay5+ksuTrNqWJciMbkBf5qwmi3jNC6Imuk+ANirJNcpMoUDclw1l0Grhmb/
	 /UBBVOkuCluC+jPxR10UdGvGOglI85lj1zrOo/PEOuuDX6hr2hpHp9GB0AEX0YbJIRFOE
	 s4l4d52oSGF26Gu8lvOc5fgUzXYwf7KBwVXcY4i+pluC0GFMiKLUHopQX/tcfwbt6CMCm
	 JU7IYRh7MjyhPBmr4pTW8V9HfphuGRcoZxf+4Ck2k76FiLos9eaRTl1p9q6oRy3hqdA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796717323;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=FeFbNN0pRwY442yn/NH4DAUUieuQt10B37A4viNo50U=;
	b=dE6JY5ZEOXg4XNWQ8nmiqcQLCcA8hdDAZn7wZtMoDa+//b3not+I6rbdjWUwMOreeyJo
	 30/q6okSYv+PEoEFifCE6BNmde6v8UH8NogyUbPebgGTfK2g+9BYrR7S2w5cxs/H3SiRq
	 5IHbtDQFRrxMC/Rp9NW0uTwRVpOeuAQ2+wgZfdJ3sHaMY7NKvf0LkGwgBoegPMfpO9QK0
	 44+VoCg/qBkG26sbIK/Nik+4mOVxxGb1ErQKiN0wgmpr/9furnaqEDNVhxQO076XEJNIJ
	 xoaQvTGYiMNXUeXKmrqEQzh4GXlkY4CMVhOBlXbCNPCFKYfVnm+qLvEtlv8PMpd5DeA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=f2XZ4O6c;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F16E6606A31D;
	Tue,  8 Dec 2026 08:08:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=f2XZ4O6c
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AF18F1F00936;
	Tue,  8 Dec 2026 08:08:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796717322;
	bh=FeFbNN0pRwY442yn/NH4DAUUieuQt10B37A4viNo50U=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=f2XZ4O6cQG0bNtyBXgeVMXyMq9EzbFkzgPnXH6L2WUnZRtCHpWLP9HQ8UubadoDb9
	 /igKIPIEB2v8KXM281W6g33JAyE8kesx98s31lTPWbNODDw7k+WOGkj0b+uUK/mVFd
	 /h6tnV+Is5rim1rrh1MbYkcYv7+bLGBK2ZAd3r+yQiPkVDsZ23GNnDWdYccE74liml
	 9coy/0jwcX8RTemZCj//IHAtOSnxKpILY0ak4AePyWELNsoJ6r8grZMOxNK47VWku8
	 oncJHZHH2R+2PgxTR/BgNhM80OMNmE50IzYdW0r9AjzrMyQaXdns/Co/9XrCzytBfh
	 e8xBoUxpsV6yQ==
Date: Tue, 8 Dec 2026 08:08:38 +0000
From: Lee Jones <lee@kernel.org>
To: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
Cc: Mika Westerberg <westeri@kernel.org>, Linus Walleij <linusw@kernel.org>,
	Bartosz Golaszewski <brgl@kernel.org>,
	Mathias Nyman <mathias.nyman@linux.intel.com>,
	linux-gpio@vger.kernel.org, linux-acpi@vger.kernel.org,
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH 02/10] gpiolib: acpi: Hold gpio_device reference in
 acpi_dev_gpio_irq_wake_get_by()
Message-ID: <20261208080838.GM12361@kernel.org>
References: <20261203205606.3905705-1-lee@kernel.org>
 <20261203205606.3905705-3-lee@kernel.org>
 <axKlkxrjjDD509_s@ashevche-desk.local>
 <20261207103504.GD12361@kernel.org>
 <axaTLPTNHejbcBn5@ashevche-desk.local>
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
In-Reply-To: <axaTLPTNHejbcBn5@ashevche-desk.local>

On Mon, 07 Dec 2026, Andy Shevchenko wrote:

> On Mon, Dec 07, 2026 at 10:35:04AM +0000, Lee Jones wrote:
> > On Fri, 04 Dec 2026, Andy Shevchenko wrote:
> > > On Thu, Dec 03, 2026 at 08:55:00PM +0000, Lee Jones wrote:
> 
> ...
> 
> > > >  	for (i = 0, idx = 0; idx <= index; i++) {
> > > >  		struct acpi_gpio_info info = {};
> > > > +		struct gpio_device *gdev __free(gpio_device_put) = NULL;
> > > >  		struct gpio_desc *desc;
> > > >  
> > > > -		/* Ignore -EPROBE_DEFER, it only matters if idx matches */
> > > > -		desc = __acpi_find_gpio(fwnode, con_id, i, true, &info);
> > > > +		scoped_guard(srcu, &gpio_devices_srcu) {
> > > > +			/* Ignore -EPROBE_DEFER, it only matters if idx matches */
> > > > +			desc = __acpi_find_gpio(fwnode, con_id, i, true, &info);
> > > > +			if (!IS_ERR(desc))
> > > > +				gdev = gpio_device_get(desc->gdev);
> > > > +		}
> > > >  		if (IS_ERR(desc) && PTR_ERR(desc) != -EPROBE_DEFER)
> > > >  			return PTR_ERR(desc);
> > > 
> > > I would rewrite this as
> > > 
> > > 		struct acpi_gpio_info info = {};
> > > 		struct gpio_desc *desc;
> > > 
> > > 		struct gpio_device *gdev __free(gpio_device_put) = NULL;
> > > 		scoped_guard(srcu, &gpio_devices_srcu) {
> > > 			desc = __acpi_find_gpio(fwnode, con_id, i, true, &info);
> > > 			if (IS_ERR(desc)) {
> > > 				/* Ignore -EPROBE_DEFER, it only matters if idx matches */
> > > 				if (PTR_ERR(desc) != -EPROBE_DEFER)
> > > 					return PTR_ERR(desc);
> > > 			} else {
> > > 				gdev = gpio_device_get(desc->gdev);
> > > 			}
> > > 		}
> > 
> > This is just a re-jig, right?  No functional changes?
> 
> I hope so, but if you can check on your side, would be great!
> Basically the check is moved inside the scoped_guard() which
> makes no difference followed by deduplication.

NP.  Thanks.  I'll look into it.

-- 
Lee Jones
