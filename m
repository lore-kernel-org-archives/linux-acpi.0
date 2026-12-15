Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797356557;
	b=01ByFcVr2hSXA0owrDZ+95unBE2pnRZpOpv3xh3rF/PtVRSr/J9QcrIKQjBCLEzGWJNZ
	 faekKd389RpPkbHvunFBWnqZD3XwvtuoiMaySHcy4uzuTe9h13AP/Eakm1NgWs6dR2Ixz
	 GQGBAEsSsQd2PwbQIRyeWt2GdPQl4sErcHjHzmL1ecLQAcogXsGwE82sHndVpR61aKv4F
	 uhdJ1crVcE68TxnkKWKqQyD4BcVZSZMUT1oWNk35REGP1JXWRnc8L8+BwH6k606DCxjVX
	 DfbN8/Avmo5Jyo8F1xrBL/zL9aINC9oAJ8RLA/HbZSNvPOgShHmmveHZ4/OpDYyucbw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797356557;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=39FeXvKDQVLX2f5jIDPWh2dRctRs85sR0b5pdj+4FjM=;
	b=d5+7Om803WU/lor/Q1uAm56jJwqcDusFPJcjUgkhAG01UlyRJqJDuXzmxTGQezaeX+Jx
	 9A9R9M3VkC4wYnXfIUqsQ/0Q0egPxu4qOp6Gx/dAlDd8dOZd+J/Fn0cTVwV4n8EacLnIq
	 SgzgXpZ7/2l67c4dQk1L6gYxX0h19UKiwmimxHGLzDEIeB32iF8RMjE96eIU+i/dshNdf
	 zKnQkrpKJxKi/EBuwHS2BwpDzsgm7v/ot84VNVDAqKHCjAMdZ1OQsjQPa7bMR9hc+qXbg
	 iZ3pycMNz4LWA9f6NfoLPRZVRxMY1ujUI7+IGqBwc6imAX5E+G80feQJ091UDQ50iNw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IhH23VBp;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9E1B6606A31D;
	Tue, 15 Dec 2026 17:42:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IhH23VBp
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 377051F00936;
	Tue, 15 Dec 2026 17:42:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797356557;
	bh=39FeXvKDQVLX2f5jIDPWh2dRctRs85sR0b5pdj+4FjM=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=IhH23VBpJAU/tEy9siMJ5rcrRQz0zQCcXDSKqn2s1l6hUEq+1fBeqhnCybHXOHO2f
	 SFdVkDZywfyFBEJNGb34kqXl3OyazpqQmty+o1OmXX2kIB/6ADTfX3vXFtvP+Q7Y7A
	 QF12lMUhCg2y6Kpk5vI1jVGYbyF+8bvNSGmzBhFaqUjzsHwuo2j6Tc9TizAb0lPDOp
	 OTIYkjytgTfifRUzluiaX4UxPZIKJqGuZ/FWcTXOTHG6QxYNkyW/56/p00dqokf6rN
	 qknnd82k+TlKHsLE7cTwNf9k7s6T3EA3zmrICnuwLN3s3j2sxvGxX2s0IqW+GEGFQg
	 Vr+KU9D77ASLg==
Date: Tue, 15 Dec 2026 17:42:31 +0000
From: Lee Jones <lee@kernel.org>
To: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
Cc: Cesar Cibrian <cesarcibrian.ai@gmail.com>,
	Danilo Krummrich <dakr@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	"Rafael J . Wysocki" <rafael@kernel.org>,
	Johan Hovold <johan@kernel.org>,
	Dmitry Torokhov <dmitry.torokhov@gmail.com>,
	Heikki Krogerus <heikki.krogerus@linux.intel.com>,
	Bartosz Golaszewski <brgl@kernel.org>,
	Sakari Ailus <sakari.ailus@linux.intel.com>,
	Daniel Scally <djrscally@gmail.com>, mfd@lists.linux.dev,
	driver-core@lists.linux.dev, linux-i2c@vger.kernel.org,
	linux-acpi@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2] mfd: core: Remove software node after unregistering
 platform device
Message-ID: <20261215174231.GD87716@kernel.org>
References: <20261206005755.27703-1-cesarcibrian.ai@gmail.com>
 <axabBlp2kJ_nSuip@ashevche-desk.local>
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
In-Reply-To: <axabBlp2kJ_nSuip@ashevche-desk.local>

On Mon, 07 Dec 2026, Andy Shevchenko wrote:

> On Sat, Dec 05, 2026 at 04:57:55PM -0800, Cesar Cibrian wrote:
> > mfd_add_device() attaches cell->swnode before calling
> > platform_device_add(), but mfd_remove_devices_fn() calls
> > device_remove_software_node() before platform_device_unregister().
> > 
> > If the child driver propagates dev_fwnode() to a sub-device (for
> > example, i2c-designware sharing its fwnode with the i2c_adapter
> > device on Intel LPSS), removing the software node first clears
> > fwnode->secondary while the sub-device is still registered. When
> > platform_device_unregister() subsequently tears down the child,
> > software_node_notify_remove() sees dev_to_swnode() == NULL on the
> > sub-device and skips cleanup, leaking a swnode reference and
> > leaving a stale sysfs symlink that triggers a warning on rebind:
> > 
> > sysfs: cannot create duplicate filename '/kernel/software_nodes/node0/i2c-0'
> > 
> > Move device_remove_software_node() after platform_device_unregister()
> > so the secondary software node link stays intact until the child
> > driver and any sub-devices have been torn down, while still detaching
> > cell->swnode synchronously before mfd_remove_devices() returns rather
> > than deferring to platform_device_release().
> > 
> > With DEV_FLAG_SWNODE_ADDED, set_primary_fwnode(dev, NULL) called from
> > acpi_unbind_one() moves the secondary node attached by this device
> > onto dev->fwnode and clears the shared fn->secondary, so the
> > subsequent device_remove_software_node() drops the reference taken in
> > mfd_add_device(). Without ACPI, dev->fwnode is not detached on unbind,
> > so device_remove_software_node() clears the secondary node directly.
> 
> > This change strictly depends on "driver core: swnode: only release
> > owned secondary software nodes"; without it, reordering leaves a
> > shared ACPI primary node with a dangling fn->secondary
> > (use-after-free on rebind).
> 
> This paragraph is not required inside the commit message and can be
> moved to the comment block after '---' line below.

Agreed.  Please resubmit.

-- 
Lee Jones
