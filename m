Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798892445;
	b=dPZSVsSnhN5n864OgQbc3NElR/K/Y4ubIpQRFi2lvTLYyBQ0Hyq84J0ao1KxNMyBoADT
	 J0ANCetXeDmOJmHzaBz5dqrOnTYMRFMT4ydeEgMP/1nOaf/OT+LyAh1d7lRoOHLcyhM7o
	 QF0O3algRU30/W3dzjYyFwkbtc8OSD+b/svp3IhLZiluzUPsvn8Urjxqf+7fvY+OT7B/d
	 0FPz5/6h57HsrJg9vBnaywLYXJWNoR4er0kRPjDF6m/z7RFcbwPAE8TniRNZsu9Ty8HvN
	 hTUG8GDalONnzeW/l9co6Il0X+uhOcEOGjlSPfviJ2By2sP9h9a8ZPtLiuglAWbhYKw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798892445;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=99sQAFNJ/XojfjcVdvSkFyFic2D0oIWeszx6ljaoNJ4=;
	b=zEElv+U0U9iJND8KQ2nk71YgQ8Tas6JZvP8ZyoLpVGaYITmN9p8lEwR7wjMcdnnZ7kdy
	 s/3OGbZIsFZG8ZvjWfgh2q4iyYgjCy5m0ET26qXVLrHJcOvDMyv8lUtJS3eaclt1sqsui
	 fc4OUarC3dA18sUslkj1/Syg+dq2c6Gm2Ww1NyMdos1ilpC4+sBHgaJliVIN700RGa9VI
	 Gg79VlDN0rNhxFTOCYW5fD48v73SJklU3YtHL7rZiRmUr69yfyO55gSsZhSVARhrz4nWJ
	 NxwnmTEXlDs/8kcafCjPWv2kyi5OCylF9+0SxHliIhfz9zItLe88O0zTN2bhfL9oo6A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XDet2A6E;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id CDF1D606A31F;
	Sat,  2 Jan 2027 12:20:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XDet2A6E
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id D04991F000CA;
	Sat,  2 Jan 2027 12:20:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798892445;
	bh=99sQAFNJ/XojfjcVdvSkFyFic2D0oIWeszx6ljaoNJ4=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=XDet2A6Erkxy4mEp2DT6kFjxiBGuNzZW35bY796tD83KJCJboZTILJWkoIQdSDqnq
	 18AFZNzUt0QviiYwypYmanrG6qhsCNGDXP2zYp387U9dOzk5LA4cE8LR/6wDILC+l3
	 T7GcZ0SNHAXVPCQ1m2WwOg4oEzh40qpdT04irGXLaZffubOThV9TiNfUgEf7nNnrdn
	 zdGiFg2Y3/hiFiLeaU8+gvRYZFRDhcDZhWKZZ2Pt+2K59l1MyiXRDpDR0lRpTmwTt3
	 YFA4hVghnhZyckZNWQoKa1JCZ+bAX9Ic8+jLVHHi/N9tcomTQqf8nrUMLGKJ5QZDD0
	 z9EH3jpQin7pA==
Date: Sat, 2 Jan 2027 14:20:41 +0200
From: Jarkko Sakkinen <jarkko@kernel.org>
To: "Rafael J. Wysocki" <rafael@kernel.org>
Cc: Linux ACPI <linux-acpi@vger.kernel.org>,
	LKML <linux-kernel@vger.kernel.org>,
	Brian Cardozo Unrein <cardozounreinbrian@gmail.com>
Subject: Re: [PATCH v1] ACPI: PNP: Do not use acpi_pnp_handler unnecessarily
Message-ID: <azjrmTuLhtWJj85b@kernel.org>
References: <13049360.O9o76ZdvQC@rafael.j.wysocki>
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
In-Reply-To: <13049360.O9o76ZdvQC@rafael.j.wysocki>

On Thu, Dec 31, 2026 at 08:31:36PM +0100, Rafael J. Wysocki wrote:
> From: "Rafael J. Wysocki" <rafael.j.wysocki@intel.com>
> 
> Do not build acpi_pnp.c if CONFIG_PNP is unset and do not add
> acpi_pnp_handler in acpi_pnp_init() if pnpacpi_disabled is set.
> 
> Link: https://lore.kernel.org/linux-acpi/CAJZ5v0ipvau+qJ-ievph_+rGDstAn5X_tbcwqU0tebFWh9L1Xw@mail.gmail.com/
> Signed-off-by: Rafael J. Wysocki <rafael.j.wysocki@intel.com>
> ---
>  drivers/acpi/Makefile   |    2 +-
>  drivers/acpi/acpi_pnp.c |    3 +++
>  2 files changed, 4 insertions(+), 1 deletion(-)
> 
> --- a/drivers/acpi/Makefile
> +++ b/drivers/acpi/Makefile
> @@ -51,7 +51,7 @@ acpi-$(CONFIG_PCI)		+= pci_root.o pci_li
>  obj-$(CONFIG_ACPI_MCFG)		+= pci_mcfg.o
>  acpi-y				+= acpi_apd.o
>  acpi-y				+= acpi_platform.o
> -acpi-y				+= acpi_pnp.o
> +acpi-$(CONFIG_PNP)		+= acpi_pnp.o
>  acpi-y				+= power.o
>  acpi-y				+= event.o
>  acpi-y				+= evged.o
> --- a/drivers/acpi/acpi_pnp.c
> +++ b/drivers/acpi/acpi_pnp.c
> @@ -359,5 +359,8 @@ EXPORT_SYMBOL_GPL(acpi_is_pnp_device);
>  
>  void __init acpi_pnp_init(void)
>  {
> +	if (pnpacpi_disabled)
> +		return;
> +
>  	acpi_scan_add_handler(&acpi_pnp_handler);
>  }
> 
> 
> 

Thanks.

Reviewed-by: Jarkko Sakkinen <jarkko@kernel.org>

Br, Jarkko
