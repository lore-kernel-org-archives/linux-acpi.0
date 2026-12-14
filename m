Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797245265;
	b=VUYQp+wbPBmpgNNYLp6E8223ry6UvmB4lUme7kZt4kKjR8JMeCQhqy0SgBqYWuPfZ3FI
	 zaFvuYCpX2UW16yKDLK9SFfYUawNofGNoC5V4nhwnWYWETqvv35AK3Y3hn53DVgf/dMaA
	 rB68lXEcLnqvgHtR/QzsUCxAkX4fErtOS42v/tAdc4na3e9S3HN8nUHqm9TZXEf9HAJke
	 j+Y+fbx0Ak6P6swYHaRDmK4aAY37KgFzrMQPTHkEjZRVltCKLkAPbltkxoKwXQcaixDdG
	 awIQPsMb0t6d93ujUF9+MNNi5hOZrzLGbwejlunzzadO1e68ucTzheE0ct8C8hwwWeQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797245265;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=Qvl6dqvcfxSst7qDM0xc3kZQvZ0cyw6r9XWlBUMvVcA=;
	b=selMi7kcgBiz1IHpGiSOchZvRORFrlRjVj+u9eEO3bzJZny9ZQ6o+emalwQEdhlKa8fX
	 j3G1Xv4oPHR2ld1GIskkmzgE14UN0bOQJ9XDUeOffGhY0nxYnyqkYasuHrximrwjCRZgY
	 ggiLjISUhFhHbyIcyZfaDONkwpKE45QFbQ3973vNILWRJcJ4fTVZI+/IduePY66rSEv2R
	 1xsE7HNpOsmCt6iM1Sot0P7WHLRg2+Hf6mki3oOvpVXgc4dOyVAN3p243htP1IHpo/lm5
	 rniDwWRKZVLR/5VmvAJth50lMq8zC2q0nIbjkZbZRiEUfJP5zI/O+/4dgD6x7gsnEgQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=I6W0lkDo;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 55A9C606A6B1;
	Mon, 14 Dec 2026 10:47:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=I6W0lkDo
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 042731F01563;
	Mon, 14 Dec 2026 10:47:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797245264;
	bh=Qvl6dqvcfxSst7qDM0xc3kZQvZ0cyw6r9XWlBUMvVcA=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=I6W0lkDouWFQfCgTNl97nUbV4p2zM9Eb4OT6PcICIS18Ew0g0JTkDwkqv9C6xeAZh
	 TrOJOTvh8S888zpk6iO4NAVOpBAcBfN7sAn9WCMen7aG4JW7yRC+B4RXqWqnnbHxfo
	 DnQey2dNq80PJIsJE0temjqmQJavcK5WROzDAB17mqaFyny4AysEfSvPUkg2wCn405
	 hP0ntYOMrUYF0dVO/qgkLC4Pjc7X9X+U++4q49b4WehoinO+Dfy8a6FwHRQBE5Il/9
	 JWio+uRQHqlrKizCi9MAcLaIFJA/LUCorG7SUBJRTlqpNgB5o/Bp7v9YebA0z/cZq1
	 +8cs9/xWshwog==
Date: Mon, 14 Dec 2026 10:47:39 +0000
From: Lee Jones <lee@kernel.org>
To: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
Cc: Mika Westerberg <westeri@kernel.org>, Linus Walleij <linusw@kernel.org>,
	Bartosz Golaszewski <brgl@kernel.org>,
	Mathias Nyman <mathias.nyman@linux.intel.com>,
	linux-gpio@vger.kernel.org, linux-acpi@vger.kernel.org,
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH v3 2/9] gpiolib: acpi: Hold gpio_device reference in
 acpi_dev_gpio_irq_wake_get_by()
Message-ID: <20261214104739.GC4353@kernel.org>
References: <20261213164134.3360665-1-lee@kernel.org>
 <20261213164134.3360665-3-lee@kernel.org>
 <ax_HK_ojbaaqByW8@ashevche-desk.local>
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
In-Reply-To: <ax_HK_ojbaaqByW8@ashevche-desk.local>

On Mon, 14 Dec 2026, Andy Shevchenko wrote:

> On Sun, Dec 13, 2026 at 04:40:29PM +0000, Lee Jones wrote:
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
> Hadn't I given a tag?

Yes, you had.  Sorry Andy, I missed it.

Would you be kind enough to add it again, so b4 can pick it up please?

-- 
Lee Jones
