Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796650404;
	b=Mw8B+FdPSnA6HQHd/wqcDl8iN/h5XA4FnRI2Xmo58ynyjjff0qvk9sdYl6vHSqH71ZKy
	 oYH4s7D+7VWaNZYOZV4sk3Ei31KmYf43kdBh848ugKzwwoiBcfs/IHaPR3oaojj71iP0b
	 M29YGtnvk3IxMmQN4a2wa6bU3RncRIKjakszUdbZ1evBHeDQGHAFUZkFTGNJCigjfDrK3
	 E7W704r3q2QzqW57wOwh11hDAEfCMmxpV06Wo0f7swUBGiPccZC2swzHCxmETm9vwT5NK
	 Cg9+ortCL8mNPi4ETgWPVKV3i3aZ6XKP5re2/MLJb9hc0bROIR7ITj5KfYtB6KT9oXQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796650404;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=vqyJjyZu3WnlF9EMeQoUBAzQNIxhWGIRAwDjM7ltIfU=;
	b=yOJM0MSiGh9XOVkrOEyZiV8gKb5TENDZap4WyQdYUtJfCjhPa+sTxZ1vjLr1NbIMsUiB
	 oeRvmMD3mmfRebj2ldfqqaxZKZ+/IFUtd+O9z9CEil5urMQCW5SsXRpH24AS9i3d1RfiF
	 SOqTo8wnYdU3qubB+DYPu+5wIdMhmrcvWZO6X+jveGgTaosaKVAwZNYah02CLMkcm0ORk
	 JiCOYco+03+UveVJE/G8Y8WlQp2hOpLyoP9HXBAt1SziH3zpHnyizGVBcf/oltzeciMRj
	 iH/pdFvwQ2tzx3jcF98NqPk8PeQ4/s2I0Q21+PSuViI+ge74CSbQKgvzezz/VGzvyLg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Uj9+7gRa;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 181C5606A31D;
	Mon,  7 Dec 2026 13:33:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Uj9+7gRa
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id EC1DE1F0093B;
	Mon,  7 Dec 2026 13:33:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796650403;
	bh=vqyJjyZu3WnlF9EMeQoUBAzQNIxhWGIRAwDjM7ltIfU=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=Uj9+7gRalM0kDwjjSMlHJySPLFZMtUGD9+LQj3RuEmdIhydy6JYFwhNMbCkOAnjTf
	 xmF71PuzGUaiV1uyNBM0oFTetZK5peQam+DF2EIkEHrsa2smR65xyBnaqGpdhH8tR+
	 dPnnaIwSU67zY3RVxzJOroloH4FGXWEVj1Aa7fyqr8kpnEJYoCoQ4Ro1n7Dy1ZvNSS
	 ovD2unszXNQLOdZCptBDh1ggQvkGf7psZkiKB/OuyuI75lN3srHnDr5kefgxUJlQlX
	 ZFVQ4Mfe+/Xmljd3wkgFvgXRdk3JFwY9nnZYHegEdKq0Y+5CkVOINOzgtzQaDipzZU
	 qSedfvSJRA7uQ==
Date: Mon, 7 Dec 2026 14:33:19 +0100
From: Bartosz Golaszewski <brgl@kernel.org>
To: Cesar Cibrian <cesarcibrian.ai@gmail.com>
Cc: Lee Jones <lee@kernel.org>, Danilo Krummrich <dakr@kernel.org>, 
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>, "Rafael J . Wysocki" <rafael@kernel.org>, 
	Johan Hovold <johan@kernel.org>, Dmitry Torokhov <dmitry.torokhov@gmail.com>, 
	Andy Shevchenko <andriy.shevchenko@linux.intel.com>, Heikki Krogerus <heikki.krogerus@linux.intel.com>, 
	Sakari Ailus <sakari.ailus@linux.intel.com>, Daniel Scally <djrscally@gmail.com>, mfd@lists.linux.dev, 
	driver-core@lists.linux.dev, linux-i2c@vger.kernel.org, linux-acpi@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2] mfd: core: Remove software node after unregistering
 platform device
Message-ID: <wzllc5swiopdcwgim2p6t3mjewtdtbwrwrcwxv6cgafvdf5aep@ugoo7xrshhu7>
References: <20261206005755.27703-1-cesarcibrian.ai@gmail.com>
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
In-Reply-To: <20261206005755.27703-1-cesarcibrian.ai@gmail.com>

On Sat, Dec 05, 2026 at 04:57:55PM -0800, Cesar Cibrian wrote:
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
> This change strictly depends on "driver core: swnode: only release
> owned secondary software nodes"; without it, reordering leaves a
> shared ACPI primary node with a dangling fn->secondary
> (use-after-free on rebind).
> 
> Fixes: 42e59982917a ("mfd: core: Add support for software nodes")
> Signed-off-by: Cesar Cibrian <cesarcibrian.ai@gmail.com>
> ---

Reviewed-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
