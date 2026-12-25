Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798240620;
	b=FWimfZcYGqBat5zHCbYEig/ojY+jN8uYmAUfhyXyat1drbpH+Gx4RrnughniY4d/Fu9M
	 LpfWV573bnwjtWfAqzcDJrX2bPgiVu12WMzKluGynMSuJmVBlSfuacdp0RLDf3OvOGSI4
	 iHOcKuqCYCbAWlCN+BTXTXskW3w8i3S5Dkybd7Eu6jS1H9yVAymFge2Q0ESjGFErfhfLR
	 k9C0OL2KaxUVkAoH/V9poqQKz0taSlX1X5QqO/+O8sUIvECNworTQBhhPJ2KL1dSis+AS
	 KgYCe96zKVS9cv9jKC2jM1To+au7eZ0pt0xvmhpswyDVad+Qcz5Qbh3XkIzlwkJLBQQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798240620;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=TOEtwh4Fsd76tJ95mqHPciTsyHNTk7BRo6YOb6P/EGo=;
	b=0x6PUB1bNiG43uIF+mtKssiuSVhD/gve7G+iFIB8DsYBdPZFtisb0hRRVBhHwTaHBS86
	 LN9XC5SsY0YEKhjNhBeCConsTQx2wm57exfsnsAYMVjA0l79eoCOXhuQ2GSszAnBzLfuP
	 XKNqWfa27LYAvFSqpGQ6TkwsjmnxKo64oey8kiJpu4TtqswKk0NfAm9O7UERdIxVEwaAh
	 4xGoJBb3l4xWfDkiZUrVeIw6lXeFWshghp8Gk6IQG4VJQUK2Dh9m16CPGPwkbKP0G/tif
	 45zPL3jtyGiEXNB5ZjeTJc61yT1R2L6/qADSxvJfSiVoulzAJRi3e3P27eah2eJTecA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bKtipcFZ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9FE5B606A320;
	Fri, 25 Dec 2026 23:17:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bKtipcFZ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DFAAA1F000DC;
	Fri, 25 Dec 2026 23:16:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798240620;
	bh=TOEtwh4Fsd76tJ95mqHPciTsyHNTk7BRo6YOb6P/EGo=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=bKtipcFZhmuBl60XSJB2adl+fKy8Q72faqZCJ851oa5V55F+KuRwkNJ7Gz6oib9jh
	 7MG1uiiGhhlDJa6DNQ155Naptrd1GHTNM+OH/MTU/N2LOWiaNk0oMwPvRgJH8y7ozZ
	 xh00AEKDraikFonq1jbhxkTRPW3SRZaZfKUhHpX52019B9oY/ibc+74Es4+o3v3DrH
	 iFS3tRaG/lJF9H2NvgNzcOIo4M06r+w6rlm2SU8DlhaxrwCPGHgXQzSBypdr6lCaJx
	 vNUUsW/faCo+b8iPFti2eBDFoXu+4hxxCwgV6WvF7vZKzik4sIOic18FYJ0PO45/DB
	 4yeQc0o3WZuaA==
Date: Sat, 26 Dec 2026 00:16:57 +0100
From: Andi Shyti <andi.shyti@kernel.org>
To: Siddharth Chintamaneni <sidchintamaneni@gmail.com>
Cc: Mika Westerberg <mika.westerberg@linux.intel.com>, 
	"Rafael J . Wysocki" <rafael@kernel.org>, Andy Shevchenko <andriy.shevchenko@linux.intel.com>, 
	Len Brown <lenb@kernel.org>, linux-i2c@vger.kernel.org, linux-acpi@vger.kernel.org, 
	linux-kernel@vger.kernel.org, apais@microsoft.com, rlmenge@gmail.com, 
	hargar@linux.microsoft.com, Jarred White <jarredwhite@linux.microsoft.com>, 
	Jeff Kirsher <jeff.kirsher@microsoft.com>
Subject: Re: [PATCH v2 1/1] i2c: designware: Add ACPI ID MSFT0006 for
 Microsoft Cobalt SoCs
Message-ID: <ay75ULcA5Hil4Mt_@zenone.zhora.eu>
References: <20261109210146.57766-1-sidchintamaneni@gmail.com>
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
In-Reply-To: <20261109210146.57766-1-sidchintamaneni@gmail.com>

Hi Siddharth,

On Mon, Nov 09, 2026 at 09:01:46PM +0000, Siddharth Chintamaneni wrote:
> Add the MSFT0006 ACPI ID for the DesignWare I2C controller integrated
> on Microsoft Cobalt SoCs, along with its 300 MHz input clock description
> in acpi_apd.c.
> 
> Without an explicit MSFT0006 entry, ACPI device matching falls back to
> its _CID (APMC0D0F), which configures a 100 MHz input clock instead of
> the controller's actual 300 MHz clock.
> 
> Acked-by: Jarred White <jarredwhite@linux.microsoft.com>
> Acked-by: Jeff Kirsher <jeff.kirsher@microsoft.com>
> Signed-off-by: Siddharth Chintamaneni <sidchintamaneni@gmail.com>

pushed to i2c/i2c-2.

Thanks,
Andi
