Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798722957;
	b=BJz8Wn8iJ584q9v3KefA0HWglcAeuZyMqpP+weclIgk8eF37irBKw8F/yuTHEyWGZ03w
	 KS2sN0JvlJelc/843jy3opqHpS85moot2wgTQQOluROpsmGVnzI9DZl71f4NM7+PALbUu
	 iSrUbGEiSMCMzSb6jvyRZeKP/EhopjkEbJ7zt6cAQXe3oLmNejidnSuRg32AYStFl65xb
	 BjMn7lOg3hrshtRLc+Ae6V4R+EUa1/dhyCHDfwXQd5BzElIsvoqJEGuQHhYhrxBb5X3Qs
	 V63GLsf5fgYI1R93LGBbj9qUOu63KH0lv8Z/dgVRj4Q+QYnGaXGLCCRqPhqcDddkk1Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798722957;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:From:Content-Language:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=pKl66qi0uehKXdzl1M1RjySHJCyGN5L/hLLICho0AXY=;
	b=E5C3pHu2KdOsKTMVLHxBANNI9BGaDvezzX6kfxPJQbUc3igCHW4P1xOzLJXSd3ojEe9x
	 LDBLUQJdSuH2E1ghGkuNw2jo2mCb/W5rCqsduz+ldHWkUkP6u99acQR8NsLWKmRBD0P5h
	 pzL9xwkprERwTfNsWe5Nmtfwi6fy+u2g3vuxmqLuob4hV9KCQo44Krq2a0Q8o0z6EuJXm
	 l0tu19ReJK2uGvJTzp/UUcy7npfv54m3UBct/y79k+nZw9f9jCf6qJdGcxcjPNfCmYJuQ
	 6Xv/DgWpc4/DF8S7QYPQbtsUZThvTh60WL1M9VkqGmzKoVX7ts2xt39JsNaK/bdVgcw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RUVfbLIa;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5B8D3606A31F;
	Thu, 31 Dec 2026 13:15:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RUVfbLIa
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B9E5D1F000DA;
	Thu, 31 Dec 2026 13:15:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798722957;
	bh=pKl66qi0uehKXdzl1M1RjySHJCyGN5L/hLLICho0AXY=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=RUVfbLIanmhC6IzUb5MrVNi2EXFt075eyJbGeGNyahg9m1lSUD9JnSCFnU/pIEniz
	 6fUlu/kL4p8D0qSRV/Z/QZ3BPOihl+IZyA9eWfa4EgopPiDtZG2ofnSx3UF1BnMJrh
	 g9M+nk9PJpXqkXLdJuK+A2IFbwEZGxgm/cp1twRN+8Zc0Oj9oOIUU1rc+gcRo/hsAj
	 B3Bb9HSCKvfIoufMBNSeeRvntJDfj5BS0VPcLjbQK7HcrbRe+m6IvxJqNDt9XR4/P5
	 vE9x1if+zuGv8UE1MraW6YeEScgQnmOnlb3zizPa0uEkhHlPMJWgtIpwNTxAKYVCQO
	 mP9t50hgHDROA==
Message-ID: <7535d3ca-39c7-45a3-9d86-a91298a0edca@kernel.org>
Date: Thu, 31 Dec 2026 14:15:53 +0100
X-Mailing-List: linux-acpi@vger.kernel.org
List-Id: <linux-acpi.vger.kernel.org>
List-Post: <mailto:linux-acpi@vger.kernel.org>
List-Help: <mailto:linux-acpi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-acpi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-acpi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-acpi+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v9 3/3] platform/x86: x86-android-tablets: Add Yoga Book
 haptics
To: Maurizio Casciano <mauriziocasciano7@gmail.com>,
 ilpo.jarvinen@linux.intel.com, rafael@kernel.org
Cc: linux-acpi@vger.kernel.org, platform-driver-x86@vger.kernel.org,
 lenb@kernel.org, i@rong.moe, dmitry.torokhov@gmail.com, jekhor@gmail.com,
 andriy.shevchenko@linux.intel.com, bartosz.golaszewski@oss.qualcomm.com,
 dakr@kernel.org
References: <20261229231729.1593026-5-mauriziocasciano7@gmail.com>
 <20261229231729.1593026-8-mauriziocasciano7@gmail.com>
From: Hans de Goede <hansg@kernel.org>
Content-Language: en-US, nl
In-Reply-To: <20261229231729.1593026-8-mauriziocasciano7@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

Hi Maurizio,

On 30-Dec-26 00:17, Maurizio Casciano wrote:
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
> 
> Suggested-by: Dmitry Torokhov <dmitry.torokhov@gmail.com>
> Link: https://lore.kernel.org/r/20260611-x86-tablets-yogabook-v3-1-de407672e4df@gmail.com/
> Link: https://lore.kernel.org/r/b92b6bf7-a4ad-4c72-82ba-d96a84f2b38a@kernel.org/
> Signed-off-by: Maurizio Casciano <mauriziocasciano7@gmail.com>

Thank you for your patch.

I do not understand why you are making things so complicated here:

1. The DMI change is totally unnecessary please drop it.

2. The x86-android-tablets core code will automatically register
   the cherryview_gpiochip_nodes if you add:
	.gpiochip_type = X86_GPIOCHIP_CHERRYVIEW
   to lenovo_yogabook_x91_info {}

3. Instead of manually registering the i2c-clients for the haptics,
   they should just be added to lenovo_yogabook_x91_i2c_clients

Regards,

Hans




> ---
> I asked OpenAI Codex to simplify the board changes following review,
> verify firmware assumptions and test in KVM and on an X91L. It
> helped write the code, tests and descriptions and analyze traces.
> 
>  .../platform/x86/x86-android-tablets/core.c   |   8 +-
>  .../platform/x86/x86-android-tablets/dmi.c    |  12 +-
>  .../platform/x86/x86-android-tablets/lenovo.c | 142 ++++++++++++++++++
>  .../x86-android-tablets/x86-android-tablets.h |   2 +
>  4 files changed, 157 insertions(+), 7 deletions(-)
> 
> diff --git a/drivers/platform/x86/x86-android-tablets/core.c b/drivers/platform/x86/x86-android-tablets/core.c
> index 54b75bdc60ff5..600a1b340d44b 100644
> --- a/drivers/platform/x86/x86-android-tablets/core.c
> +++ b/drivers/platform/x86/x86-android-tablets/core.c
> @@ -389,8 +389,8 @@ static void gpio_secondary_unregister_node_group(void *data)
>  	software_node_unregister_node_group(nodes);
>  }
>  
> -static int gpio_secondary_fwnode_init(struct device *parent,
> -				      const struct software_node * const *node_group)
> +int x86_gpio_secondary_fwnode_init(struct device *parent,
> +				   const struct software_node * const *node_group)
>  {
>  	const struct software_node *const *swnode;
>  	struct fwnode_handle *fwnode;
> @@ -507,14 +507,14 @@ static __init int x86_android_tablet_probe(struct platform_device *pdev)
>  		break;
>  	}
>  
> -	ret = gpio_secondary_fwnode_init(&pdev->dev, gpiochip_node_group);
> +	ret = x86_gpio_secondary_fwnode_init(&pdev->dev, gpiochip_node_group);
>  	if (ret) {
>  		x86_android_tablet_remove(pdev);
>  		return ret;
>  	}
>  
>  	if (dev_info->has_crystalcove) {
> -		ret = gpio_secondary_fwnode_init(&pdev->dev, crystalcove_gpiochip_node_group);
> +		ret = x86_gpio_secondary_fwnode_init(&pdev->dev, crystalcove_gpiochip_node_group);
>  		if (ret) {
>  			x86_android_tablet_remove(pdev);
>  			return ret;
> diff --git a/drivers/platform/x86/x86-android-tablets/dmi.c b/drivers/platform/x86/x86-android-tablets/dmi.c
> index 2ab53030e5a40..d4c241937f34c 100644
> --- a/drivers/platform/x86/x86-android-tablets/dmi.c
> +++ b/drivers/platform/x86/x86-android-tablets/dmi.c
> @@ -106,10 +106,16 @@ const struct dmi_system_id x86_android_tablet_ids[] __initconst = {
>  		.driver_data = (void *)&lenovo_yogabook_x90_info,
>  	},
>  	{
> -		/* Lenovo Yoga Book X91F / X91L */
> +		/* Lenovo Yoga Book X91F */
>  		.matches = {
> -			/* Inexact match to match F + L versions */
> -			DMI_MATCH(DMI_PRODUCT_NAME, "Lenovo YB1-X91"),
> +			DMI_EXACT_MATCH(DMI_PRODUCT_NAME, "Lenovo YB1-X91F"),
> +		},
> +		.driver_data = (void *)&lenovo_yogabook_x91_info,
> +	},
> +	{
> +		/* Lenovo Yoga Book X91L */
> +		.matches = {
> +			DMI_EXACT_MATCH(DMI_PRODUCT_NAME, "Lenovo YB1-X91L"),
>  		},
>  		.driver_data = (void *)&lenovo_yogabook_x91_info,
>  	},
> diff --git a/drivers/platform/x86/x86-android-tablets/lenovo.c b/drivers/platform/x86/x86-android-tablets/lenovo.c
> index e45188094f030..3dfa6307d196d 100644
> --- a/drivers/platform/x86/x86-android-tablets/lenovo.c
> +++ b/drivers/platform/x86/x86-android-tablets/lenovo.c
> @@ -10,9 +10,11 @@
>  
>  #define pr_fmt(fmt) KBUILD_MODNAME ": " fmt
>  
> +#include <linux/acpi.h>
>  #include <linux/efi.h>
>  #include <linux/gpio/machine.h>
>  #include <linux/gpio/property.h>
> +#include <linux/i2c.h>
>  #include <linux/input-event-codes.h>
>  #include <linux/mfd/arizona/pdata.h>
>  #include <linux/mfd/arizona/registers.h>
> @@ -26,6 +28,8 @@
>  #include <linux/rmi.h>
>  #include <linux/spi/spi.h>
>  
> +#include <dt-bindings/input/ti-drv260x.h>
> +
>  #include "shared-psy-info.h"
>  #include "x86-android-tablets.h"
>  
> @@ -107,6 +111,30 @@ static const struct software_node lenovo_yb1_x90_hideep_ts_node = {
>  	.properties = lenovo_yb1_x90_hideep_ts_props,
>  };
>  
> +static const struct property_entry lenovo_yb1_right_vibrator_props[] = {
> +	PROPERTY_ENTRY_U32("mode", DRV260X_LRA_MODE),
> +	PROPERTY_ENTRY_U32("library-sel", DRV260X_LIB_EMPTY),
> +	PROPERTY_ENTRY_U32("vib-rated-mv", 1800),
> +	PROPERTY_ENTRY_GPIO("enable-gpios", &cherryview_gpiochip_nodes[0], 79, GPIO_ACTIVE_HIGH),
> +	{ }
> +};
> +
> +static const struct software_node lenovo_yb1_right_vibrator_node = {
> +	.properties = lenovo_yb1_right_vibrator_props,
> +};
> +
> +static const struct property_entry lenovo_yb1_left_vibrator_props[] = {
> +	PROPERTY_ENTRY_U32("mode", DRV260X_LRA_MODE),
> +	PROPERTY_ENTRY_U32("library-sel", DRV260X_LIB_EMPTY),
> +	PROPERTY_ENTRY_U32("vib-rated-mv", 1800),
> +	PROPERTY_ENTRY_GPIO("enable-gpios", &cherryview_gpiochip_nodes[1], 47, GPIO_ACTIVE_HIGH),
> +	{ }
> +};
> +
> +static const struct software_node lenovo_yb1_left_vibrator_node = {
> +	.properties = lenovo_yb1_left_vibrator_props,
> +};
> +
>  static const struct x86_i2c_client_info lenovo_yb1_x90_i2c_clients[] __initconst = {
>  	{
>  		/* BQ27542 fuel-gauge */
> @@ -276,9 +304,123 @@ static const struct x86_i2c_client_info lenovo_yogabook_x91_i2c_clients[] __init
>  	},
>  };
>  
> +/* Keep each motor independent of the other GPIO controllers. */
> +static const struct software_node * const lenovo_yb1_vibrator_gpios[][2] = {
> +	{ &cherryview_gpiochip_nodes[0], NULL },
> +	{ &cherryview_gpiochip_nodes[1], NULL },
> +};
> +
> +static const struct x86_i2c_client_info lenovo_yb1_vibrators[] = {
> +	{
> +		.board_info = {
> +			.type = "drv2604l",
> +			.addr = 0x5a,
> +			.dev_name = "drv2604l.0",
> +			.swnode = &lenovo_yb1_right_vibrator_node,
> +		},
> +		.adapter_path = "\\_SB_.PCI0.I2C1",
> +	}, {
> +		.board_info = {
> +			.type = "drv2604l",
> +			.addr = 0x5a,
> +			.dev_name = "drv2604l.1",
> +			.swnode = &lenovo_yb1_left_vibrator_node,
> +		},
> +		.adapter_path = "\\_SB_.PCI0.I2C4",
> +	},
> +};
> +
> +static struct device *lenovo_yb1_controllers[ARRAY_SIZE(lenovo_yb1_vibrators)];
> +
> +/* A missing actuator adapter must not roll back the fuel gauge on I2C1. */
> +static int __init lenovo_yb1_x91_init(struct device *dev)
> +{
> +	const struct x86_i2c_client_info *info;
> +	struct i2c_adapter *adap;
> +	struct i2c_client *client;
> +	acpi_handle handle;
> +	int i, ret;
> +
> +	for (i = 0; i < ARRAY_SIZE(lenovo_yb1_vibrators); i++) {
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
> +		if (!controller)
> +			continue;
> +
> +		/* Controller removal waits for outstanding adapter references. */
> +		guard(device)(controller);
> +		adap = i2c_acpi_find_adapter_by_handle(handle);
> +		if (!adap) {
> +			dev_warn(dev, "No adapter for %s\n", info->board_info.dev_name);
> +			continue;
> +		}
> +
> +		if (adap->dev.parent != controller) {
> +			put_device(&adap->dev);
> +			continue;
> +		}
> +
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
> +
> +	return 0;
> +}
> +
> +static void lenovo_yb1_x91_exit(void)
> +{
> +	const struct software_node *node;
> +	struct i2c_client *client;
> +	int i;
> +
> +	for (i = 0; i < ARRAY_SIZE(lenovo_yb1_vibrators); i++) {
> +		struct device *controller __free(put_device) = lenovo_yb1_controllers[i];
> +
> +		if (!controller)
> +			continue;
> +
> +		lenovo_yb1_controllers[i] = NULL;
> +
> +		/* The controller may already have unregistered its clients. */
> +		guard(device)(controller);
> +		node = lenovo_yb1_vibrators[i].board_info.swnode;
> +		client = i2c_find_device_by_fwnode(software_node_fwnode(node));
> +		if (client) {
> +			i2c_unregister_device(client);
> +			put_device(&client->dev);
> +		}
> +	}
> +}
> +
>  const struct x86_dev_info lenovo_yogabook_x91_info __initconst = {
>  	.i2c_client_info = lenovo_yogabook_x91_i2c_clients,
>  	.i2c_client_count = ARRAY_SIZE(lenovo_yogabook_x91_i2c_clients),
> +	.init = lenovo_yb1_x91_init,
> +	.exit = lenovo_yb1_x91_exit,
>  };
>  
>  /* Lenovo Yoga Tablet 2 1050F/L's Android factory image has everything hardcoded */
> diff --git a/drivers/platform/x86/x86-android-tablets/x86-android-tablets.h b/drivers/platform/x86/x86-android-tablets/x86-android-tablets.h
> index 6e6534f8fa6cb..3e8143a321955 100644
> --- a/drivers/platform/x86/x86-android-tablets/x86-android-tablets.h
> +++ b/drivers/platform/x86/x86-android-tablets/x86-android-tablets.h
> @@ -104,6 +104,8 @@ int x86_android_tablet_get_gpiod(const char *chip, int pin, const char *con_id,
>  				 bool active_low, enum gpiod_flags dflags,
>  				 struct gpio_desc **desc);
>  int x86_acpi_irq_helper_get(const struct x86_acpi_irq_data *data);
> +int x86_gpio_secondary_fwnode_init(struct device *parent,
> +				   const struct software_node * const *node_group);
>  
>  /* Software nodes representing GPIO chips used by various tablets */
>  extern const struct software_node baytrail_gpiochip_nodes[];

