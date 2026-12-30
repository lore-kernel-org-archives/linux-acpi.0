Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.19
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798661943;
	b=cdrRX920fImFUHkIBVcsOCv3/+TzdWdPFmEQOJEgW6wOG8u84L+2rxTp2NAxjok1H1FQ
	 mldCIYv4Cu5uuFAV4GpdlE2Ah9MM/wzINFyruoj+LGTjzgnRIGP2Art6Mp6aTlLXESIeP
	 cU7K2z+Hbt5zaqrhdNTMG+TbsC04bPAGY2K+CWnQjhH3EmJ05o6Ijnn/HEHjsnCgUg2jc
	 QCk5HvGsb8oZRfOKynowE2F74j5a46TVHv8asn0DhALirEF1e6obhELjy/iasOPRdQ/+z
	 nZJsOBQa+XJUjv0MA9glOYJk2gEtfHEUXdSO/aUAuRHjlrkA+QnfYo9+/TUAfR7kdbQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798661943;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:Organization;
	bh=23XCUB1A4PvWuWaohJaV78gzd3yOsMb5d47S7pmpfcU=;
	b=wEPvAWyImQAMAx7h2/8pDdS0ogROhqzgsrmwriXJgZBgMEJAPzYogLG3I/F7Gh2Gg/t/
	 afGC80O05vqii8Lt9fMD28qGZUzGipHk3vIf/U+afjBeauemF4rm3QFC9mjD+Cz+Szufl
	 ceaWf+XC4OT3G+ATrvFppeK+FrrcBtJD2y9Qgyiwp3Yo3YreonMD8ibJL81Z7Rwsxdat1
	 IOKRwuPnX3lSoX7kcLobq9dHAMTelPOvONc+ainPYrIajA2himrCPSpJoalvlTw9CDWqx
	 DbkyvVjnzLYqd3hMYpqjVf8fiLKNj8KCpHQStA2amld3tqEa0cpVL0T5jTjQB3kgGfQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=msCx2XjM;
	arc=none smtp.remote-ip=198.175.65.19
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.19])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4DEA5606A31F;
	Wed, 30 Dec 2026 20:19:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4DEA5606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=msCx2XjM
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798661943; x=1830197943;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=23XCUB1A4PvWuWaohJaV78gzd3yOsMb5d47S7pmpfcU=;
  b=msCx2XjM14tJEK4dU3X1qYjEJXYS4O2OD28hmKj3tFtM0NtXSlg6P1yN
   phGWLNroaRHd/tftLiliWrNX0fFAy1/RRp+cAt95XqZejaS1M3DaEOXtM
   O4Bip8mWolY1/sBwnNI3ZIaz3f4Z1blX6uJq5AR3Bulc9Ur7/WbsGPK4l
   rVbiDBdIAepJIuzw6FOLOFi1RRIZw0CLNbowSY7FLjhhxNY7otk7e0gl0
   f7TSMWbqMKq9n/QV+yeAUQxNx2CK3IQidM1R4hLBcbnWzfxPjuv7KZCHi
   bznRyZ9VVDiBBsYqEl8gXPnYFhJ8I6kPaVAraUwAjnvm0wGRp3swpDNv+
   w==;
X-CSE-ConnectionGUID: HHyaelDMRFCbgDLB/ayWQw==
X-CSE-MsgGUID: 126tojIzRoWekz1OcdBPEQ==
X-IronPort-AV: E=McAfee;i="6800,10657,12011"; a="7653995"
X-IronPort-AV: E=Sophos;i="6.29,136,1794902400"; 
   d="scan'208";a="7653995"
Received: from orviesa006.jf.intel.com ([10.64.159.146])
  by orvoesa111.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 30 Dec 2026 12:19:02 -0800
X-CSE-ConnectionGUID: K3omNZg/TSCncITQiCFJQQ==
X-CSE-MsgGUID: FMtiCEQuQHeEtgOzSYjdiw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,136,1794902400"; 
   d="scan'208";a="20628503"
Received: from ettammin-mobl3.ger.corp.intel.com (HELO localhost) ([10.245.244.114])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 30 Dec 2026 12:18:59 -0800
Date: Wed, 30 Dec 2026 22:18:56 +0200
From: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
To: Maurizio Casciano <mauriziocasciano7@gmail.com>
Cc: hansg@kernel.org, ilpo.jarvinen@linux.intel.com, rafael@kernel.org,
	linux-acpi@vger.kernel.org, platform-driver-x86@vger.kernel.org,
	lenb@kernel.org, i@rong.moe, dmitry.torokhov@gmail.com,
	jekhor@gmail.com, bartosz.golaszewski@oss.qualcomm.com,
	dakr@kernel.org
Subject: Re: [PATCH v9 3/3] platform/x86: x86-android-tablets: Add Yoga Book
 haptics
Message-ID: <azVnMJRU8EBdK0Gn@ashevche-desk.local>
References: <20261229231729.1593026-5-mauriziocasciano7@gmail.com>
 <20261229231729.1593026-8-mauriziocasciano7@gmail.com>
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
In-Reply-To: <20261229231729.1593026-8-mauriziocasciano7@gmail.com>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo

On Wed, Dec 30, 2026 at 12:17:32AM +0100, Maurizio Casciano wrote:
> Describe the two DRV2604L controllers under the Halo keyboard as
> I2C clients with their enable GPIOs, LRA calibration mode and rated
> voltage. This supplies the missing properties before drv260x probes.
> 
> Match the X91F and X91L product names exactly as in the ACPI quirk
> to avoid claiming addresses still owned by firmware on other models.
> 
> Register each actuator and its GPIO supplier in the board init hook.
> Requiring every Cherryview controller or both I2C adapters would
> prevent the fuel gauge on I2C1 from registering if one were missing.
> Check the firmware UID because ACPI instance numbers can shift.
> Serialize motor registration and removal with the DesignWare
> controller driver. Take its device lock before looking up the
> adapter or client so controller unbind cannot remove the same
> client concurrently.
> 
> Yauhen Kharuzhy previously described the actuator wiring and client
> names for the Yoga Book. Use the 1800 mV setting tested on the X91L
> and leave the overdrive clamp at the driver default.

...

> Suggested-by: Dmitry Torokhov <dmitry.torokhov@gmail.com>
> Link: https://lore.kernel.org/r/20260611-x86-tablets-yogabook-v3-1-de407672e4df@gmail.com/
> Link: https://lore.kernel.org/r/b92b6bf7-a4ad-4c72-82ba-d96a84f2b38a@kernel.org/

Please, do not put unreferred Link tags. What are they for? How the reader will
know they bring some useful information?

...

> +	for (i = 0; i < ARRAY_SIZE(lenovo_yb1_vibrators); i++) {

	for (unsigned int i = 0; i < ARRAY_SIZE(lenovo_yb1_vibrators); i++) {

> +		info = &lenovo_yb1_vibrators[i];
> +		if (ACPI_FAILURE(acpi_get_handle(NULL, info->adapter_path, &handle)))
> +			continue;
> +
> +		/* A missing controller can shift the INT33FF instance numbers. */
> +		struct device *gpio __free(put_device) =
> +			acpi_bus_find_device_by_name(lenovo_yb1_vibrator_gpios[i][0]->name);
> +		if (!gpio || !acpi_dev_uid_match(to_acpi_device(gpio), i + 1))
> +			continue;
> +
> +		ret = x86_gpio_secondary_fwnode_init(dev, lenovo_yb1_vibrator_gpios[i]);
> +		if (ret) {
> +			dev_warn(dev, "No enable GPIO for %s: %d\n",
> +				 info->board_info.dev_name, ret);
> +			continue;
> +		}
> +
> +		struct device *controller __free(put_device) =
> +			bus_find_device(&platform_bus_type, NULL, handle, device_match_acpi_handle);

Don't we have something to match the GPIO controller by fwnode?

> +		if (!controller)
> +			continue;
> +
> +		/* Controller removal waits for outstanding adapter references. */
> +		guard(device)(controller);

+ blank line here.

> +		adap = i2c_acpi_find_adapter_by_handle(handle);
> +		if (!adap) {
> +			dev_warn(dev, "No adapter for %s\n", info->board_info.dev_name);
> +			continue;
> +		}

I'm not sure I understand the magic happens below. Why do we need this check?

> +		if (adap->dev.parent != controller) {
> +			put_device(&adap->dev);
> +			continue;
> +		}

> +		client = i2c_new_client_device(adap, &info->board_info);
> +		put_device(&adap->dev);
> +		if (IS_ERR(client)) {
> +			dev_warn(dev, "Failed to register %s: %pe\n",
> +				 info->board_info.dev_name, client);
> +			continue;
> +		}
> +
> +		lenovo_yb1_controllers[i] = no_free_ptr(controller);
> +	}

...

> +static void lenovo_yb1_x91_exit(void)
> +{
> +	const struct software_node *node;
> +	struct i2c_client *client;
> +	int i;
> +
> +	for (i = 0; i < ARRAY_SIZE(lenovo_yb1_vibrators); i++) {

	for (unsigned int i = 0; i < ARRAY_SIZE(lenovo_yb1_vibrators); i++) {

> +		struct device *controller __free(put_device) = lenovo_yb1_controllers[i];
> +

No blank line here as this is part of the check (it's not regular definition of
the variable).

> +		if (!controller)
> +			continue;
> +
> +		lenovo_yb1_controllers[i] = NULL;
> +
> +		/* The controller may already have unregistered its clients. */
> +		guard(device)(controller);

+ blank line, so it's easier to see the guard()().

> +		node = lenovo_yb1_vibrators[i].board_info.swnode;
> +		client = i2c_find_device_by_fwnode(software_node_fwnode(node));
> +		if (client) {
> +			i2c_unregister_device(client);
> +			put_device(&client->dev);
> +		}
> +	}
> +}

-- 
With Best Regards,
Andy Shevchenko


