Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797348495;
	b=mk9VmwEeXQXna5dCKH2uMYkM0M3T+FU7OWQvG1j47q9ov+D787eHqpfbfpDlSVaFiH34
	 ZtFacAIe6qv4RfjxDSGFfcTw/E01D8BKdduXbfKh3dAM7tbgJnHpHZ09kfWYZIbCiSheG
	 yWyicfS/L7MJ9Y3JVuZHxfkk+yVfvq0tEgdP6BxF2ls1ORvZg8EZAOORSiF6plkcNLwnQ
	 bmclzVyCdv3vf9KjYTBhjbk9dLbGf8Qxd0vdLHo9/f8GjYKsiLeFb3JZBLTXeG2FC8J7Z
	 AEV9KqKV8GjWijPleRT6UwqyK46WizPvVZkvyVlbb4a1ZfkNDZjJSAXPw0AmiN4412A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797348495;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=EKo5xd4PGVzo4MYlGWbp4XgZ83FJJ/7BJPg4y2Gi3Vo=;
	b=i9KQdOZrL3EYJRyaFM1KmJT4tG0c0OejsXpK/7WkYumY1pjRDEYQWTph7mO+rRw1wgm+
	 2M0Ra/JPJ01M+9bagaxqHn1CeWopTeV5Rh+jpDSclLnm48XF7AxJnWHNXyZgEfMP3r4uJ
	 l3nhYDJIJAGthBVn3x74fFsDxtBxIc04TyyCJc17WgrFtltimAZgH/jq/8NvbzLwophwh
	 NS3OVnFQNbXXVfszqotZdCZt+OFcyL5ETELujpcRylH77WT7L95fpEOw9EeL017G5Nndx
	 ZV781yxxouRJRyvE0hRaES7ooby//yrQ5779j9fCiT2ZFb3fkZD1cisSmwiRKuq70qg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hNTBY6pL;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E2437606A31D;
	Tue, 15 Dec 2026 15:28:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hNTBY6pL
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BDA471F01566;
	Tue, 15 Dec 2026 15:28:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797348494;
	bh=EKo5xd4PGVzo4MYlGWbp4XgZ83FJJ/7BJPg4y2Gi3Vo=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=hNTBY6pLtRbXMeFH8gs2FyrtJZZNnZZn7OTZcxO/m8mgmdWzbVPAqOh0HfVb34sMb
	 iiRmfJ1ixpnJgqNiMB06s+Q+lHj8BWsw3MoajPUzDHGLCpdCoFER+cmpLjjTrqDI9/
	 Hy50ClCdrBDzCH/KEJ2VteZrxBGfhlZAXFfuDDe8MCeSbP/rh31UahSKxsNbBieP8w
	 SaqCspLzuTcr/fcsP86Bv2bsP+KbC1+Ate+3wSUmQhG0CmZDdKnxhXI+H+y0tbxJNJ
	 jqDvsBQ98IpcWQmf9MczSrcTNbi9S9odWmkROgrmKEm+4jedws1436F26MSwDBvJVG
	 E8PKs4VCPItOg==
Date: Tue, 15 Dec 2026 15:28:06 +0000
From: Lee Jones <lee@kernel.org>
To: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Cc: Heiko Stuebner <heiko@sntech.de>, linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org, linux-kernel@vger.kernel.org,
	"Software, Inc" <source@mvista.com>,
	Alex Marginean <alexandru.marginean@nxp.com>,
	Andrew Lunn <andrew@lunn.ch>,
	Andy Shevchenko <andriy.shevchenko@linux.intel.com>,
	Arnd Bergmann <arnd@arndb.de>, Asmaa Mnebhi <asmaa@nvidia.com>,
	Bartosz Golaszewski <brgl@kernel.org>,
	Breathitt Gray <vilhelm.gray@gmail.com>,
	Grygorii Strashko <grygorii.strashko@ti.com>,
	Jan Kotas <jank@cadence.com>,
	Janusz Krzysztofik <jmkrzyszt@gmail.com>,
	Jason Cooper <jason@lakedaemon.net>,
	Jianqun Xu <jay.xu@rock-chips.com>, Keerthy <j-keerthy@ti.com>,
	Laurentiu Tudor <Laurentiu.Tudor@nxp.com>,
	Linus Walleij <linusw@kernel.org>, linux-acpi@vger.kernel.org,
	linux-gpio@vger.kernel.org, Mary Strodl <mstrodl@csh.rit.edu>,
	Mathias Nyman <mathias.nyman@linux.intel.com>,
	Michael Walle <michael@walle.cc>,
	Mika Westerberg <westeri@kernel.org>,
	Peter Korsgaard <jacmet@sunsite.dk>, Rosen Penev <rosenp@gmail.com>,
	Sebastian Hesselbarth <sebastian.hesselbarth@gmail.com>,
	Song Hui <hui.song_1@nxp.com>,
	Thomas Petazzoni <thomas.petazzoni@free-electrons.com>,
	William Breathitt Gray <wbg@kernel.org>
Subject: Re: (subset) [PATCH v3 0/9] gpio: Fix lifetime, bounds, DMA buffer,
 and IRQ teardown bugs
Message-ID: <20261215152806.GA83243@kernel.org>
References: <20261213164134.3360665-1-lee@kernel.org>
 <179734157526.45613.8511539072248806619.b4-ty@oss.qualcomm.com>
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
In-Reply-To: <179734157526.45613.8511539072248806619.b4-ty@oss.qualcomm.com>

On Tue, 15 Dec 2026, Bartosz Golaszewski wrote:

> 
> On Sun, 13 Dec 2026 16:40:27 +0000, Lee Jones wrote:
> > These issues were reported by Sashiko.
> > 
> > This series addresses nine Critical and High severity reports across
> > gpiolib and GPIO drivers, rebased onto linux-next.  The fixes cover
> > bank-count validation in davinci, gpio_device refcounting in
> > gpiolib-acpi, chained IRQ teardown in mvebu, pin-range error unwind in
> > rockchip, fastpath bitmap sizing in gpiolib, suspend context embedding
> > in mlxbf2, IRQ masking on remove in mpc8xxx, DMA-safe write buffers in
> > mpsse, and COS_ENABLE_RISING bit definition in pcie-idio-24.
> > 
> > [...]
> 
> I'm queuing the ones that were reviewed and cleared sashiko. I'll let you
> address remaining clanker comments in a follow-up or just respond to sashiko
> emails if they're bogus.
> 
> [1/9] gpio: davinci: Validate ngpio against MAX_REGS_BANKS in davinci_gpio_probe()
>       https://git.kernel.org/brgl/c/05a86b7a2153f94da495e48f5c57fa67c8a0039a
> [2/9] gpiolib: acpi: Hold gpio_device reference in acpi_dev_gpio_irq_wake_get_by()
>       https://git.kernel.org/brgl/c/e0559bc121228b6b7265cbf0a7749589cbe2b6b6
> [4/9] gpio: rockchip: Unregister gpiochip on pin-range lookup errors
>       https://git.kernel.org/brgl/c/fac1f0836597cb01e19d061df455af23b647429d
> [5/9] gpiolib: Avoid undersized array bitmap in set fastpath
>       https://git.kernel.org/brgl/c/90c87ac3faf17ce336bc6cde1da63409877113a3
> [8/9] gpio: mpsse: Allocate DMA-safe buffer in mpsse_write()
>       https://git.kernel.org/brgl/c/5d46fbd62334e90251ba94cde5c0032f06f6750c
> [9/9] gpio: pcie-idio-24: Fix COS_ENABLE_RISING bit definition
>       https://git.kernel.org/brgl/c/9c028d8718fce795bfb9299bb040179a8b135af5

*fist-bump*

Thanks bud.  Wilco.

-- 
Lee Jones
