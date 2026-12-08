Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796761161;
	b=X46CLpitz8diVhRpzOlTFzxtEkIvsP4oitlyyLx2LggzzYFdPF8AR2Ql7vBYa0BGtC4O
	 21JFL2sPYptH6lq+acxPv10SF021QYQWlk0gYbhgHRa3i0Rajs/440B8leT5SV2xHEH4n
	 Vw6Pxn0Eh7OHoeMkfm7N0QXg5gESIM1YSSyoqVI1IKerFGa1FuX0zOf1YCy/VjohCFbyk
	 qInfP/mk5sXHuSk8JNHJAK/0J3BsovtiCLaLiWn+B5Oj4ozYV5WpWACmLkVJ2JKyKOimJ
	 1Ityk++GVX8A0YofNb238Zd5xSsCQziTqF8vsitI6ZogsApKLFI69WsgoQ+5u2PMY+w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796761161;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=dxJPhrDo8bOgaxB1qd6XJT4STfWGOCcUbeshANRx+6k=;
	b=hUSmxiBXHilS8QDeEOJIdkifV3fesmviSKw3NZhMvFazld8We3AkwM+CMigEopH24oAK
	 BaAMJQvYeulJi4LxVMRVItCyYMK6drRbBJKQ31zjWel2d0Vw+lOQDnNLcLlLzFiKT9Qy6
	 ZKatyFr8Q/K35fKsgY+rj6XX84M1Su1slZjE7t8znd19BBVl1CQr2LR82HEpijHUQywKF
	 7qc4Z1MSs5AddnN1WP/+QFrMMhHyOY1GdRrbN3prQg1LigrdPuDBJxvEQf56TnH61Ektj
	 PzLX7gWSeB7F3Fq4oHLHml808vJl1AKgCPF860eprJ6UTpTutqVc3eWx8yRWurzlhUg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=c4TM2yb8;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 465BE606A32D;
	Tue,  8 Dec 2026 20:19:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=c4TM2yb8
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AE23F1F00A06;
	Tue,  8 Dec 2026 20:19:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796761161;
	bh=dxJPhrDo8bOgaxB1qd6XJT4STfWGOCcUbeshANRx+6k=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=c4TM2yb8F/X47OeSNLpW6PlEpzN7g5eIPUaKZa5Ba1nTMeKvTlKoJVfMIg19t82u/
	 or+v3E+r/zY8o4O2OhC8U6gS/qKSo7WFwSd8ZgxrjpaOK13FKGYfoj4Rpm6BzGhihX
	 drOP6tqiwULkREsOeUDL7rZSEzeCNO7cbsZNikIHsTn4tAAgxG8aJekHQnWgq45Env
	 B7J283KoMHyvy8alm0RZsHnpd0KWg8tsHXsXn/BalWsCtinWDLVYFXVLXaFZIEWbTv
	 8HrC7LQ3L/uJDJ8vXDREfFU8+lHsMXOzKS3qEAXSar1XcOGnbZsjPaBosShATqfqSf
	 apDahqTxdwMfg==
Date: Tue, 8 Dec 2026 14:19:19 -0600
From: Rob Herring <robh@kernel.org>
To: longzhao@ambarella.com, Bartosz Golaszewski <brgl@kernel.org>
Cc: linux-gpio@vger.kernel.org, Linus Walleij <linusw@kernel.org>,
	Michael Walle <mwalle@kernel.org>,
	Andy Shevchenko <andriy.shevchenko@linux.intel.com>,
	Krzysztof Kozlowski <krzk@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>,
	Conor Dooley <conor+dt@kernel.org>,
	Mika Westerberg <westeri@kernel.org>, devicetree@vger.kernel.org,
	Long Zhao <zl020895@163.com>, linux-kernel@vger.kernel.org,
	Conor Dooley <conor.dooley@microchip.com>,
	Chanho Min <chanho.min@lge.com>, linux-acpi@vger.kernel.org,
	Kees Cook <kees@kernel.org>, linux-hardening@vger.kernel.org
Subject: Re: [PATCH v15 00/14] gpio: add Ambarella CV75 PL061 support
Message-ID: <20261208201919.GA2397577-robh@kernel.org>
References: <20261118-cv75-gpio-v15-0-e3c563673fe1@ambarella.com>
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
In-Reply-To: <20261118-cv75-gpio-v15-0-e3c563673fe1@ambarella.com>

On Wed, Nov 18, 2026 at 03:42:17PM +0800, Long Zhao via B4 Relay wrote:
> Please take this series through the GPIO tree. The quirk, the PL061
> conversion and the Ambarella layout belong together.
> 
> These patches convert the ARM PL061 data path to regmap, then add
> the CV75 layout. They also request ACPI GPIO events for an external
> irq domain, and remove the gpiochip before tearing down its irqchip.
> 
> The data path uses gpio-regmap with two layouts, ARM PrimeCell and
> Ambarella. ARM PL061 sets GPIO_REGMAP_QUIRK_SET_AFTER_DIR. IRQ stays
> a custom PL061 irqchip, attached through gpio-regmap. regmap-irq is
> not used.
> 
> Tested with lockdep enabled on the CV75 EVK. The board boots.
> gpio-hammer toggles gpiochip0 line 26 ten times, and gpio-event-mon
> on line 27 records alternating rising and falling edges. unbind and
> bind work; the chip re-registers and both tools work again after
> the rebind. Holding line 27 as an edge IRQ and unbinding, without
> blocking in read, no longer warns from remove_proc_entry().
> 
> The registration error-path leak fix is already applied in the GPIO
> tree as 80415a6ff295 ("gpio: regmap: free the irqchip if adding the
> irq domain fails"). Apply this series on top of that commit.
> 
> Changes in v15:
> - gpio: pl061: call gpiolib irq helpers on the immutable chip. (Sashiko)
> - lib/string_choices: collect Andy's Reviewed-by on the helper. (Andy)
> - gpio: pl061: collect Andy's Reviewed-by on the string_choices use. (Andy)
> - Link to v14: https://patch.msgid.link/20261110-cv75-gpio-v14-0-e586aad0467a@ambarella.com
> 
> Changes in v14:
> - lib/string_choices: add str_rising_falling() and use it in pl061. (Andy)
> - gpio: regmap: keep removing the gpiochip before the irqchip. (Sashiko)
> - gpio: regmap: rename the SET_AFTER_DIR subject from gpiolib:. (Michael)
> - gpiolib: collect Mika's Acked-by and move linux-acpi below ---. (Mika)
> - gpio: pl061: collect Andy's Reviewed-by on the IRQ logging patch. (Andy)
> - gpio: pl061: collect Linus's Reviewed-by on the parent local. (Linus)
> - Link to v13: https://patch.msgid.link/20261102-cv75-gpio-v13-0-4f93114ea204@ambarella.com
> 
> To: Bartosz Golaszewski <brgl@kernel.org>
> To: linux-gpio@vger.kernel.org
> Cc: Linus Walleij <linusw@kernel.org>
> Cc: Michael Walle <mwalle@kernel.org>
> Cc: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
> Cc: Rob Herring <robh@kernel.org>
> Cc: Krzysztof Kozlowski <krzk@kernel.org>
> Cc: Krzysztof Kozlowski <krzk+dt@kernel.org>
> Cc: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
> Cc: Conor Dooley <conor+dt@kernel.org>
> Cc: Mika Westerberg <westeri@kernel.org>
> Cc: devicetree@vger.kernel.org
> Cc: Long Zhao <longzhao@ambarella.com>
> Cc: Long Zhao <zl020895@163.com>
> Cc: linux-kernel@vger.kernel.org
> 
> Signed-off-by: Long Zhao <longzhao@ambarella.com>
> ---
> Long Zhao (14):
>       dt-bindings: gpio: pl061: add Ambarella CV75 variant

Can at least this be applied. It is now warning in linux-next as the 
.dts was applied.

>       gpio: regmap: add GPIO_REGMAP_QUIRK_SET_AFTER_DIR
>       gpio: regmap: remove gpiochip before tearing down irqchip
>       gpio: pl061: drop redundant pending check in the IRQ handler
>       gpio: pl061: convert register access to regmap
>       gpio: pl061: use IRQ_TYPE_LEVEL_MASK and IRQ_TYPE_EDGE_BOTH
>       gpio: pl061: use cleanup helpers for locks
>       gpio: pl061: keep the parent device in a local
>       gpiolib: request ACPI GPIO events for external IRQ domains
>       gpio: pl061: switch data path to gpio-regmap
>       gpio: pl061: add Ambarella register-layout variant
>       gpio: pl061: tidy up IRQ trigger logging
>       lib/string_choices: add str_rising_falling()
>       gpio: pl061: use string_choices helpers for IRQ trigger logging
