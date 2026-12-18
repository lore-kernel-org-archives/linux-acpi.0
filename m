Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797553434;
	b=Ty3Mfj/z7BD6dma0uAmXCg9NSYV3s1rnXbFBYYaAVB+b8FbllqtLbOqlXQv0VaBahXyh
	 1mBuGX8P/pjH0CVfcRAP1Y5bxeNU06CcfjlgukBkqXO3pV3SsH/QHneiEfBf6ZJ0+EU2u
	 Ey4TpdRpVx/peA99qwLVIphZwcwJRHQOToOy59F/w1Fh1nWuxRdnJMZkrehP18OBnhPhH
	 GwthjvvG30lKVvidzPHWR54YKYs5XiGQgCmmCtdcLcb6htVG38fKky6gnOKpcaOunY8bo
	 NzvgxwY4+PirLrjcL+n4KAzuRlzDKDcZGYSk9rodM32ZfCLKjKUXNBwixraNxfYuiSg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797553434;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=oO3UoRsNvt3WwQ/RyEPNJ/Xyn3Uj+wfl9xawxas+W6Q=;
	b=Yd1unFJl0Jq2g1W90pKtjXExoCK4wQzMDKOcaGkWdPvtQEMwGaOn5EHb8EBIkWfzSNxJ
	 0qieWek13dOcgp3QUdsHXTF0v6HDzucRY00SR8IYI1cSrAsLZDE1aboVkTMY+7x9PHEv0
	 +4eXdAa15gc0N2SvDwcYaCDrSQChm0wNosMsKXXwlBqetMBH6Q+sl07MTtrAfWvXw7wlf
	 HZRMToGwg/cXr7wbWPndGnJxY8leyYnx3zRYR8SHiAYwIAZWjFq6xB3FBDO4UjjkzK6C4
	 9Lmbw8wt0YPRit5miG/WCQtKGCqxny/cjx2xnmH585yDOxUVRWPRL2LvZsCgI3DgGuQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Qh2SaYtU;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D1E36606A32E;
	Fri, 18 Dec 2026 00:23:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Qh2SaYtU
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 553C61F000E4;
	Fri, 18 Dec 2026 00:23:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797553434;
	bh=oO3UoRsNvt3WwQ/RyEPNJ/Xyn3Uj+wfl9xawxas+W6Q=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=Qh2SaYtU/4ah2Nyxin52uG+IiNaWuccSLymbSZzE+ep6IhZ1GInhOOkIk7QSOwW0y
	 3T9XH7YlWrkHx2hdaxOI/ql6XmBHlhMnJ+IAktJvXICQjXs314AFRyoR3Xm7czTzvy
	 AA9G6kSZTi0TJJpZ0K916TCTBA215cxaLvrMVj4xlKtJR6Qz0/NJU4jlJRjY+g4PpR
	 HvEVr7kTlq4DZhbtQjL9X7bIsbR43nR+IdW1/BnUBWS4UUTSI312WpPbZ1uQkzCYwv
	 bIvX5hIPGT9PJVhm/uIyxneXxvWZxYjWvTn+Aa7BKgR+ElfrTOovk/DA62fHke3vyi
	 shuu8BMFxMpEA==
Date: Fri, 18 Dec 2026 01:23:50 +0100
From: Andi Shyti <andi.shyti@kernel.org>
To: Cesar Cibrian <cesarcibrian.ai@gmail.com>
Cc: Lee Jones <lee@kernel.org>, Danilo Krummrich <dakr@kernel.org>, 
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>, "Rafael J . Wysocki" <rafael@kernel.org>, 
	Johan Hovold <johan@kernel.org>, Dmitry Torokhov <dmitry.torokhov@gmail.com>, 
	Andy Shevchenko <andriy.shevchenko@linux.intel.com>, Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>, 
	Heikki Krogerus <heikki.krogerus@linux.intel.com>, Sakari Ailus <sakari.ailus@linux.intel.com>, 
	Daniel Scally <djrscally@gmail.com>, mfd@lists.linux.dev, driver-core@lists.linux.dev, 
	linux-i2c@vger.kernel.org, linux-acpi@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3] mfd: core: Remove software node after unregistering
 platform device
Message-ID: <ayR9AIL9lgiDPs8w@zenone.zhora.eu>
References: <20261215202713.162354-1-cesarcibrian.ai@gmail.com>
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
In-Reply-To: <20261215202713.162354-1-cesarcibrian.ai@gmail.com>

Hi Cesar,

On Tue, Dec 15, 2026 at 12:27:13PM -0800, Cesar Cibrian wrote:
> mfd_add_device() attaches cell->swnode before calling
> platform_device_add(), but mfd_remove_devices_fn() calls
> device_remove_software_node() before platform_device_unregister().
> 
> If the child driver propagates dev_fwnode() to a sub-device (for
> example, i2c-designware sharing its fwnode with the i2c_adapter
> device on Intel LPSS), removing the software node first clears
> fwnode->secondary while the sub-device is still registered. When
> platform_device_unregister() subsequently tears down the child,
> software_node_notify_remove() sees dev_to_swnode() == NULL on the
> sub-device and skips cleanup, leaking a swnode reference and
> leaving a stale sysfs symlink that triggers a warning on rebind:
> 
> sysfs: cannot create duplicate filename '/kernel/software_nodes/node0/i2c-0'
> 
> Move device_remove_software_node() after platform_device_unregister()
> so the secondary software node link stays intact until the child
> driver and any sub-devices have been torn down, while still detaching
> cell->swnode synchronously before mfd_remove_devices() returns rather
> than deferring to platform_device_release().
> 
> With DEV_FLAG_SWNODE_ADDED, set_primary_fwnode(dev, NULL) called from
> acpi_unbind_one() moves the secondary node attached by this device
> onto dev->fwnode and clears the shared fn->secondary, so the
> subsequent device_remove_software_node() drops the reference taken in
> mfd_add_device(). Without ACPI, dev->fwnode is not detached on unbind,
> so device_remove_software_node() clears the secondary node directly.
> 
> Fixes: 42e59982917a ("mfd: core: Add support for software nodes")
> Signed-off-by: Cesar Cibrian <cesarcibrian.ai@gmail.com>
> Reviewed-by: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
> Reviewed-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>

Reviewed-by: Andi Shyti <andi.shyti@kernel.org>

Thanks,
Andi
