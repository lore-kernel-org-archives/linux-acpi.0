Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795993180;
	b=tRAvFLmA7r879z1vHwYTYwIFAtDmOEwG92SRz0QuSq6CHWYG5RuNCOhSsl9cN2AoqMPf
	 qTeY6jYYGA7bnMlAowk8lkaOhSMN30w6eksvTIjMfKWGKXS7AmVVuXWF99rPVBURrTaaI
	 w9Z9z8RbxwTgmsIb1Du1xjwOD8zI09M2Dc9Er1mW7DBgUg85ElaD44b9gsiCdp5KtmWX0
	 vvfIQMVcBQ3XaaMf9e6GGJsO0L7W6mUIT8vDArvsxJw3BN0YvQvT8NoHTCL7yFPd5TlGV
	 zCozYk8jAD/6CO41Ku48V5zDZ4wgCIhHPyxt7lgcXVdKf/7F3byErJdRawzQvHK/7Qw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795993180;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=s5Vy/Nvrm9P7sajFRyEpcA7JroUj5PwjJnSSEyWi2jo=;
	b=lBnUCDQmzOUbUOH/vKlu1AT9dbIuJ5DPID0TxFPDVG2hpKZ1yhz4zAlygjQVK0wA/H6s
	 KF4FUogz3ESZlm+PnjDMGd9kpJ8lqBhJJUqmX9enqtEDj3Jse/C5WNWQtIO2I1ovalV6j
	 zp1E51voPu6fQfc6WFNI3nIyFg6AXaw/oL1xVyxHSP1HNZ/UsVUvAsE9tFw1+VOgZ9xHu
	 jmS+vq9LihiX6oTQSAjcFgko3CJ3sTT0HWXiFrA3gnyHO0lWU36l7bioNDqV5HyEd8ZKb
	 C5OafO3C3Z0SHBEzdSaESxl924OuDK4Y9a+ObQkrxou9VVLND7M9dM7UTwX4rnyfrGw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FQbwi+gL;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EAF46606A31C;
	Sun, 29 Nov 2026 22:59:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FQbwi+gL
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A76651F0089A;
	Sun, 29 Nov 2026 22:59:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795993179;
	bh=s5Vy/Nvrm9P7sajFRyEpcA7JroUj5PwjJnSSEyWi2jo=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=FQbwi+gLj0TsfDdleYyII1gbgqjupujdxQ3EIRB4hL9RZZtkLyIvyc8w93tqzDluS
	 HNWKQ7LupWr1nbfTToFfXz6Ig4DFzF3b4jCBUgEiHW3MXaGGeYgtmj8+WjNwTnc23+
	 cZBvzep6xEh2tFJfCA4jrSWr5pp65CoaOPueN+OMaOuLvaw5UJQMalUooGZA4THTL8
	 tSgNtJVNVCiBBgLRCrDoKlQJ3yRmmO9oJ6wXMBuDr/wYVzfH3KnqFwkPEdQniUIetc
	 Q2Tto8J6DQ+zSoWPBT6raX+8fEakfHbiMKCrDXfSUlTbTHjfIiqbLHglmqfmGudhNh
	 8zlnEldYNnMig==
Date: Sun, 29 Nov 2026 23:59:36 +0100
From: Andi Shyti <andi.shyti@kernel.org>
To: Mika Westerberg <mika.westerberg@linux.intel.com>
Cc: Andy Shevchenko <andriy.shevchenko@linux.intel.com>, 
	Hans de Goede <johannes.goede@oss.qualcomm.com>, penhouse24@proton.me, linux-i2c@vger.kernel.org, 
	linux-acpi@vger.kernel.org
Subject: Re: [PATCH v2] i2c: acpi: Force Dell XPS 17 9720 touchpad to 100 kHz
Message-ID: <awyuSA-8eJm_4Nvl@zenone.zhora.eu>
References: <20261118073607.297350-1-mika.westerberg@linux.intel.com>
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
In-Reply-To: <20261118073607.297350-1-mika.westerberg@linux.intel.com>

Hi,

On Wed, Nov 18, 2026 at 08:36:07AM +0100, Mika Westerberg wrote:
> The Dell XPS 17 9720 touchpad has the same lagging issue as with others
> when run at 400 kHz as the ACPI tables describe. This particular system
> does not use standard ACPI ID but it seems to use "Windows Device ID"
> VEN_04F3 for whatever reason. Add this one to the 100 kHz quirk list as
> well.
> 
> Link: https://lore.kernel.org/linux-i2c/20261109104542.GL176724@black.igk.intel.com/
> Closes: https://bugzilla.kernel.org/show_bug.cgi?id=214597
> Reported-by: penhouse24@proton.me
> Signed-off-by: Mika Westerberg <mika.westerberg@linux.intel.com>

pushed to i2c/i2c.

Thanks,
Andi
