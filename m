Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.217.48
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798725342;
	b=W1rD2EfvgMTPcZDpVtwtLU/s4ooLOmaYbnmdFcvEkFzVfpXJz/TXwjsmMwO8Dtwb9Dco
	 RM912At3aLoB+olnOtZWZ1O1VZ1p6mBrvEsSSRxvipBmaSLIgkJLcO49Qnn6AWXzlzHNN
	 qCVNLaFWj6lnljbccv3jmMUjAwZTJBy535ZIbNbtnLZVRj+gGwio4lcMejq1DKYXUBLiC
	 TziBnDu0e3/UnKrv0dCny4H3dG4UP3C379nFaswcjRe+H9A7szbxhljsiRsLePnTxuZ4r
	 9A1XolF/qViabBHBKGBFbLM+wBVRhXugyftjQRThlNW+eO0HxilZO7f4eMkus8lhV3g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798725342;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:MIME-Version:
	 In-Reply-To:References:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type;
	bh=xX+d2HPfQvEaXHT31p0cso5VOtrVH3IJgGlfihscl+s=;
	b=e1okb/2itwHIGHD5YCOxU9fJrMygLrQ0f82KVV/o1+aYS/4vajgPYIrMI6lFyTZuzkJm
	 lzpfrTJpErPRardQVppX/WMW7H3IdEh3EElr7fTbPva1cw3PaoxdCMn++/SxzzNRr3MZN
	 8vdD0AuFHhLLvcIh51buy6M5DxNhCqSv/hqhVUS+0W5oPy3lTkNWpvVWksdO22HlKh6Gr
	 2TkBEYLZslCsSbPVo/LASoMVyOw5dqchOtkVznWlJ2ITo7BIeQgay8JF+J+GAYoOTFTk3
	 q1t/YsNbFtoWwEqqG0CcmNXIcSBDU403jTi09b2jo5TXt8iNwQO+LDstEvrszPceAFw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rlT1XX5B;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.217.48
Received: from mail-vs1-f48.google.com (mail-vs1-f48.google.com [209.85.217.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A9BF7606A31F
	for <linux-acpi@vger.kernel.org>; Thu, 31 Dec 2026 13:55:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A9BF7606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rlT1XX5B
Received: by mail-vs1-f48.google.com with SMTP id ada2fe7eead31-7dd7673d449so3636075137.2
        for <linux-acpi@vger.kernel.org>; Thu, 31 Dec 2026 05:55:41 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798725340; cv=none;
        d=google.com; s=arc-20260327;
        b=MeIdY3HsuLNWgi3/1vp5iMnbjDWwwwd6eFKNQKBupu8kRJ08I/WT6yObKcga1nSdkU
         IyRsB3zxBNhhjCOkM+tgFG6uArmL1oYn/fmVo/g55L3S5hZ+mEAbcS5fjXSnRKxke/Cu
         DiqmMCkKNpMzwzIsrs4rgkWUttDZWGHKwAYZ/jrCYI8cnvlwz1Y5JVPNI0a8dSzyfexU
         2ggz2perrLwFfZ+9ZO97WK6Ad1CtlaXFgv6gg51w5On6xpE6TT3ECBDxjbv+1w6Ii/II
         WORQoZqAGHhEVNUPMe4rw9q9KONRMuqKanWjxwnPP5pHpKuSBRkYvsoBXlQriuvLQ1qW
         vXDA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:references:in-reply-to
         :mime-version:dkim-signature;
        bh=xX+d2HPfQvEaXHT31p0cso5VOtrVH3IJgGlfihscl+s=;
        fh=WYCfFy0c5VNiqVHVn0JVAoXoyqLyIaq3yy64TIJSvBc=;
        b=Qsbu33dzyWivxrNwGznD/BDE6c/HLIB7e6pXg26ilvxSo0xGksnWcRGwV9yMZH0eJb
         MRi2lqEhmZOINtmwRj7XsmPoCgCGB1N5vDkDzkVCxYJtl7b6W9QJiNIQGT4cdAyvkZ0d
         fJFZo8qaQ/X5Oo22RhP33heiXunOkPWqaQPGk+0brXhDB+zWSRiT/Vdkm3pXhpfjhqCh
         bi+XI+3u46/XJDBr9As3neTzBxYTf5Nn0vdbY6zq7HK1oqpemnzS3+XdlRtBmhEmk4CZ
         urDeP5XNyxTHGYvjXHotduBIFSnPr0HBmL612b/qGTmDbwbR1okycuxAHCZeD1TvjAK2
         6BXw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798725340; x=1799330140; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:references
         :in-reply-to:mime-version:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=xX+d2HPfQvEaXHT31p0cso5VOtrVH3IJgGlfihscl+s=;
        b=rlT1XX5BVTE0yB0FjYlbeGd3jLw3Qf65WahqB5Q4o7jVLtKEKPmjL9WU5qk/7FJ1m2
         ynfWvud1mA1wZE4vy3Sng4wVcU5nfDvzNDXJwmdqv7UkcyfhuAtlqedlseEi4VXvmz0d
         JPZ4dselLogmBaRsOTxS2MYSGysVElKA4JyBqXnokpaVFe/1jXhVx77lF2Bj/bZ02msU
         tR3Hfley8EjEEHMOl66HwmD/W9MaFYFT8f7dMbT1iUw/mEg7yPSPARJpxJpZSNh03S1L
         CrcgA9HYUpdTeLdnKEuFgUDVWnafPoh8EtpQkBXB+jf7uGg3+yOPFnNITqmIbki/NScC
         uESg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798725340; x=1799330140;
        h=content-type:cc:to:subject:message-id:date:from:references
         :in-reply-to:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=xX+d2HPfQvEaXHT31p0cso5VOtrVH3IJgGlfihscl+s=;
        b=J9hMuNXKKDuozzNLOtdH1H50oGShe9hk43xT1Vv9OHVjoLo/rgoT6wSI/7+3939Z0k
         80qXSh1O2GgW/BSyjF7hK832WWxucT28xJYjGKmjNvxPs2unQVL0LB4I0AUgbwTBQcqD
         CjoKsFc5WLyaSh/jaCvVXKzgtRq4EopHQb+cFWfEEyHjeQkOVROc5CApQBm/xsqAAGqb
         nCfHAF3uGC+pgGT1cgO4GS1PipKFY8Q7gtJLjDQXAmPUGYftML/k9n+CQtidAY6EOGQF
         7hOd2+ysc1jwaZ5gejcac1mbyJzmeih3AOOufPzQ0ckym/DzMUdlqjXo+vlXs8nnEXSC
         I2Qw==
X-Gm-Message-State: AB4q+uEpZogmt24VKvoPcO65hkTSoyL9cvHbhFHHAIgEGBAMzuuVFQ01
	b+mpMu3jXIEmGxpASyL0t5HeyLK4VyqHXRlBpKmIVSInzyrdgPhUCcBGDvvLxo2mzf7Hd1Mpl5A
	/q/IuUsFMtZ5boVbikVQPMGUT9b1JMns=
X-Gm-Gg: AZFdTZf13KEh/yfFrJI+6j617MbJkRtvCL8RUQc8C1wj4UbqKlimqQvOn5OQi7+B7ee
	RVpb2Eqk5R86YWHx464/pWIFhOrces7Mi5ZkZrbezpb2WaZw4TV7wDSM5iHFJsuYCpBPwMwLuKx
	KkZ/T7UMY/GCyUrCZMm/o0Hrjvuc6+bcKTEC+syOZ34EqrfbvW0W3PlmxYrTNZ1ZloE9MwPg0I/
	3AE1q2xCY8OgsxNGKvED60i8+zyIymWxAZNhnK9gGYyIPX33Oqww+Q8OeUc7yBfCjr//AUOq5Rh
	SlXkF0fQnENdrW8Yrl7aru//rmpmdHvMmbd2GMMrZpC8GrWJkTJTQsq9F3epu0j00EPjz7oID2j
	z+NPxL2YHAWFikBhKM0zl5doalH1KcHFGjjLbRI0iOOuy3FurmGcPzVrXMzU6KahUpOIUIB9TEo
	c0pEksJtUwZXlvkn44WC/SdMMk83L2P8Z1yuoO
X-Received: by 2002:a05:6102:5126:b0:7cc:2cef:b330 with SMTP id
 ada2fe7eead31-7ddc003876amr10283430137.12.1798725340449; Thu, 31 Dec 2026
 05:55:40 -0800 (PST)
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Thu, 31 Dec 2026 05:55:39 -0800
X-Mailing-List: linux-acpi@vger.kernel.org
List-Id: <linux-acpi.vger.kernel.org>
List-Post: <mailto:linux-acpi@vger.kernel.org>
List-Help: <mailto:linux-acpi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-acpi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-acpi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-acpi+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
In-Reply-To: <7535d3ca-39c7-45a3-9d86-a91298a0edca@kernel.org>
References: <20261229231729.1593026-5-mauriziocasciano7@gmail.com>
 <20261229231729.1593026-8-mauriziocasciano7@gmail.com> <7535d3ca-39c7-45a3-9d86-a91298a0edca@kernel.org>
From: Maurizio Casciano <mauriziocasciano7@gmail.com>
Date: Thu, 31 Dec 2026 05:55:39 -0800
X-Gm-Features: Aa3M54qj3EYcw_mtBTziQNb16EZ_T2s6VYT3DBw7Akiac5Lg2twq9qaWhxfLQSo
Message-ID: <CAO7O_xgmx1QuC5KOShJL9YdXa_86UfvAz8-T_sjCUB4AO-ON2w@mail.gmail.com>
Subject: Re: [PATCH v9 3/3] platform/x86: x86-android-tablets: Add Yoga Book haptics
To: hansg@kernel.org, ilpo.jarvinen@linux.intel.com, rafael@kernel.org
Cc: linux-acpi@vger.kernel.org, platform-driver-x86@vger.kernel.org, 
	lenb@kernel.org, i@rong.moe, dmitry.torokhov@gmail.com, jekhor@gmail.com, 
	andriy.shevchenko@linux.intel.com, bartosz.golaszewski@oss.qualcomm.com, 
	dakr@kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Hans,

Thanks. I dropped the DMI change, set .gpiochip_type to
X86_GPIOCHIP_CHERRYVIEW and added both motors to the existing X91
I2C client array. I tested this with the reviewed supplier fix and
your ACPI patch. Both motors and the fuel gauge worked on the X91L
after suspend and resume.

I also saw two failures in KVM with mock providers:

- If I2C4 is absent at probe, registering the second motor fails and
  the common cleanup removes the gauge on I2C1. With the original
  board driver on the same kernel the gauge stays registered.
- If a GPIO provider binds after board setup, both motors initially
  work. After unloading x86_android_tablets, the corresponding node
  remains registered and the first reload fails with -EEXIST.

I haven't seen either failure during normal startup on the tablet.
Would you prefer to keep the board patch as described and investigate
the reload issue separately? Is late I2C4 registration a configuration
we should support on this board?

With Best Regards,
Maurizio Casciano


On Thu, 31 Dec 2026 14:15:53 +0100, Hans de Goede <hansg@kernel.org> wrote:
> Hi Maurizio,
>
> On 30-Dec-26 00:17, Maurizio Casciano wrote:
> > Describe the two DRV2604L controllers under the Halo keyboard as
> > I2C clients with their enable GPIOs, LRA calibration mode and rated
> > voltage. This supplies the missing properties before drv260x probes.
> >
> > Match the X91F and X91L product names exactly as in the ACPI quirk
> > to avoid claiming addresses still owned by firmware on other models.
> >
> > Register each actuator and its GPIO supplier in the board init hook.
> > Requiring every Cherryview controller or both I2C adapters would
> > prevent the fuel gauge on I2C1 from registering if one were missing.
> > Check the firmware UID because ACPI instance numbers can shift.
> > Serialize motor registration and removal with the DesignWare
> > controller driver. Take its device lock before looking up the
> > adapter or client so controller unbind cannot remove the same
> > client concurrently.
> >
> > Yauhen Kharuzhy previously described the actuator wiring and client
> > names for the Yoga Book. Use the 1800 mV setting tested on the X91L
> > and leave the overdrive clamp at the driver default.
> >
> > Suggested-by: Dmitry Torokhov <dmitry.torokhov@gmail.com>
> > Link: https://lore.kernel.org/r/20260611-x86-tablets-yogabook-v3-1-de407672e4df@gmail.com/
> > Link: https://lore.kernel.org/r/b92b6bf7-a4ad-4c72-82ba-d96a84f2b38a@kernel.org/
> > Signed-off-by: Maurizio Casciano <mauriziocasciano7@gmail.com>
>
> Thank you for your patch.
>
> I do not understand why you are making things so complicated here:
>
> 1. The DMI change is totally unnecessary please drop it.
>
> 2. The x86-android-tablets core code will automatically register
>    the cherryview_gpiochip_nodes if you add:
> 	.gpiochip_type = X86_GPIOCHIP_CHERRYVIEW
>    to lenovo_yogabook_x91_info {}
>
> 3. Instead of manually registering the i2c-clients for the haptics,
>    they should just be added to lenovo_yogabook_x91_i2c_clients
>
> Regards,
>
> Hans
>
>
>
>
> > ---
> > I asked OpenAI Codex to simplify the board changes following review,
> > verify firmware assumptions and test in KVM and on an X91L. It
> > helped write the code, tests and descriptions and analyze traces.
> >
> >  .../platform/x86/x86-android-tablets/core.c   |   8 +-
> >  .../platform/x86/x86-android-tablets/dmi.c    |  12 +-
> >  .../platform/x86/x86-android-tablets/lenovo.c | 142 ++++++++++++++++++
> >  .../x86-android-tablets/x86-android-tablets.h |   2 +
> >  4 files changed, 157 insertions(+), 7 deletions(-)
> >
> > diff --git a/drivers/platform/x86/x86-android-tablets/core.c b/drivers/platform/x86/x86-android-tablets/core.c
> > index 54b75bdc60ff5..600a1b340d44b 100644
> > --- a/drivers/platform/x86/x86-android-tablets/core.c
> > +++ b/drivers/platform/x86/x86-android-tablets/core.c
> > @@ -389,8 +389,8 @@ static void gpio_secondary_unregister_node_group(void *data)
> >  	software_node_unregister_node_group(nodes);
> >  }
> >
> > -static int gpio_secondary_fwnode_init(struct device *parent,
> > -				      const struct software_node * const *node_group)
> > +int x86_gpio_secondary_fwnode_init(struct device *parent,
> > +				   const struct software_node * const *node_group)
> >  {
> >  	const struct software_node *const *swnode;
> >  	struct fwnode_handle *fwnode;
> > @@ -507,14 +507,14 @@ static __init int x86_android_tablet_probe(struct platform_device *pdev)
> >  		break;
> >  	}
> >
> > -	ret = gpio_secondary_fwnode_init(&pdev->dev, gpiochip_node_group);
> > +	ret = x86_gpio_secondary_fwnode_init(&pdev->dev, gpiochip_node_group);
> >  	if (ret) {
> >  		x86_android_tablet_remove(pdev);
> >  		return ret;
> >  	}
> >
> >  	if (dev_info->has_crystalcove) {
> > -		ret = gpio_secondary_fwnode_init(&pdev->dev, crystalcove_gpiochip_node_group);
> > +		ret = x86_gpio_secondary_fwnode_init(&pdev->dev, crystalcove_gpiochip_node_group);
> >  		if (ret) {
> >  			x86_android_tablet_remove(pdev);
> >  			return ret;
> > diff --git a/drivers/platform/x86/x86-android-tablets/dmi.c b/drivers/platform/x86/x86-android-tablets/dmi.c
> > index 2ab53030e5a40..d4c241937f34c 100644
> > --- a/drivers/platform/x86/x86-android-tablets/dmi.c
> > +++ b/drivers/platform/x86/x86-android-tablets/dmi.c
> > @@ -106,10 +106,16 @@ const struct dmi_system_id x86_android_tablet_ids[] __initconst = {
> >  		.driver_data = (void *)&lenovo_yogabook_x90_info,
> >  	},
> >  	{
> > -		/* Lenovo Yoga Book X91F / X91L */
> > +		/* Lenovo Yoga Book X91F */
> >  		.matches = {
> > -			/* Inexact match to match F + L versions */
> > -			DMI_MATCH(DMI_PRODUCT_NAME, "Lenovo YB1-X91"),
> > +			DMI_EXACT_MATCH(DMI_PRODUCT_NAME, "Lenovo YB1-X91F"),
> > +		},
> > +		.driver_data = (void *)&lenovo_yogabook_x91_info,
> > +	},
> > +	{
> > +		/* Lenovo Yoga Book X91L */
> > +		.matches = {
> > +			DMI_EXACT_MATCH(DMI_PRODUCT_NAME, "Lenovo YB1-X91L"),
> >  		},
> >  		.driver_data = (void *)&lenovo_yogabook_x91_info,
> >  	},
> > diff --git a/drivers/platform/x86/x86-android-tablets/lenovo.c b/drivers/platform/x86/x86-android-tablets/lenovo.c
> > index e45188094f030..3dfa6307d196d 100644
> > --- a/drivers/platform/x86/x86-android-tablets/lenovo.c
> > +++ b/drivers/platform/x86/x86-android-tablets/lenovo.c
> > @@ -10,9 +10,11 @@
> >
> >  #define pr_fmt(fmt) KBUILD_MODNAME ": " fmt
> >
> > +#include <linux/acpi.h>
> >  #include <linux/efi.h>
> >  #include <linux/gpio/machine.h>
> >  #include <linux/gpio/property.h>
> > +#include <linux/i2c.h>
> >  #include <linux/input-event-codes.h>
> >  #include <linux/mfd/arizona/pdata.h>
> >  #include <linux/mfd/arizona/registers.h>
> > @@ -26,6 +28,8 @@
> >  #include <linux/rmi.h>
> >  #include <linux/spi/spi.h>
> >
> > +#include <dt-bindings/input/ti-drv260x.h>
> > +
> >  #include "shared-psy-info.h"
> >  #include "x86-android-tablets.h"
> >
> > @@ -107,6 +111,30 @@ static const struct software_node lenovo_yb1_x90_hideep_ts_node = {
> >  	.properties = lenovo_yb1_x90_hideep_ts_props,
> >  };
> >
> > +static const struct property_entry lenovo_yb1_right_vibrator_props[] = {
> > +	PROPERTY_ENTRY_U32("mode", DRV260X_LRA_MODE),
> > +	PROPERTY_ENTRY_U32("library-sel", DRV260X_LIB_EMPTY),
> > +	PROPERTY_ENTRY_U32("vib-rated-mv", 1800),
> > +	PROPERTY_ENTRY_GPIO("enable-gpios", &cherryview_gpiochip_nodes[0], 79, GPIO_ACTIVE_HIGH),
> > +	{ }
> > +};
> > +
> > +static const struct software_node lenovo_yb1_right_vibrator_node = {
> > +	.properties = lenovo_yb1_right_vibrator_props,
> > +};
> > +
> > +static const struct property_entry lenovo_yb1_left_vibrator_props[] = {
> > +	PROPERTY_ENTRY_U32("mode", DRV260X_LRA_MODE),
> > +	PROPERTY_ENTRY_U32("library-sel", DRV260X_LIB_EMPTY),
> > +	PROPERTY_ENTRY_U32("vib-rated-mv", 1800),
> > +	PROPERTY_ENTRY_GPIO("enable-gpios", &cherryview_gpiochip_nodes[1], 47, GPIO_ACTIVE_HIGH),
> > +	{ }
> > +};
> > +
> > +static const struct software_node lenovo_yb1_left_vibrator_node = {
> > +	.properties = lenovo_yb1_left_vibrator_props,
> > +};
> > +
> >  static const struct x86_i2c_client_info lenovo_yb1_x90_i2c_clients[] __initconst = {
> >  	{
> >  		/* BQ27542 fuel-gauge */
> > @@ -276,9 +304,123 @@ static const struct x86_i2c_client_info lenovo_yogabook_x91_i2c_clients[] __init
> >  	},
> >  };
> >
> > +/* Keep each motor independent of the other GPIO controllers. */
> > +static const struct software_node * const lenovo_yb1_vibrator_gpios[][2] = {
> > +	{ &cherryview_gpiochip_nodes[0], NULL },
> > +	{ &cherryview_gpiochip_nodes[1], NULL },
> > +};
> > +
> > +static const struct x86_i2c_client_info lenovo_yb1_vibrators[] = {
> > +	{
> > +		.board_info = {
> > +			.type = "drv2604l",
> > +			.addr = 0x5a,
> > +			.dev_name = "drv2604l.0",
> > +			.swnode = &lenovo_yb1_right_vibrator_node,
> > +		},
> > +		.adapter_path = "\\_SB_.PCI0.I2C1",
> > +	}, {
> > +		.board_info = {
> > +			.type = "drv2604l",
> > +			.addr = 0x5a,
> > +			.dev_name = "drv2604l.1",
> > +			.swnode = &lenovo_yb1_left_vibrator_node,
> > +		},
> > +		.adapter_path = "\\_SB_.PCI0.I2C4",
> > +	},
> > +};
> > +
> > +static struct device *lenovo_yb1_controllers[ARRAY_SIZE(lenovo_yb1_vibrators)];
> > +
> > +/* A missing actuator adapter must not roll back the fuel gauge on I2C1. */
> > +static int __init lenovo_yb1_x91_init(struct device *dev)
> > +{
> > +	const struct x86_i2c_client_info *info;
> > +	struct i2c_adapter *adap;
> > +	struct i2c_client *client;
> > +	acpi_handle handle;
> > +	int i, ret;
> > +
> > +	for (i = 0; i < ARRAY_SIZE(lenovo_yb1_vibrators); i++) {
> > +		info = &lenovo_yb1_vibrators[i];
> > +		if (ACPI_FAILURE(acpi_get_handle(NULL, info->adapter_path, &handle)))
> > +			continue;
> > +
> > +		/* A missing controller can shift the INT33FF instance numbers. */
> > +		struct device *gpio __free(put_device) =
> > +			acpi_bus_find_device_by_name(lenovo_yb1_vibrator_gpios[i][0]->name);
> > +		if (!gpio || !acpi_dev_uid_match(to_acpi_device(gpio), i + 1))
> > +			continue;
> > +
> > +		ret = x86_gpio_secondary_fwnode_init(dev, lenovo_yb1_vibrator_gpios[i]);
> > +		if (ret) {
> > +			dev_warn(dev, "No enable GPIO for %s: %d\n",
> > +				 info->board_info.dev_name, ret);
> > +			continue;
> > +		}
> > +
> > +		struct device *controller __free(put_device) =
> > +			bus_find_device(&platform_bus_type, NULL, handle, device_match_acpi_handle);
> > +		if (!controller)
> > +			continue;
> > +
> > +		/* Controller removal waits for outstanding adapter references. */
> > +		guard(device)(controller);
> > +		adap = i2c_acpi_find_adapter_by_handle(handle);
> > +		if (!adap) {
> > +			dev_warn(dev, "No adapter for %s\n", info->board_info.dev_name);
> > +			continue;
> > +		}
> > +
> > +		if (adap->dev.parent != controller) {
> > +			put_device(&adap->dev);
> > +			continue;
> > +		}
> > +
> > +		client = i2c_new_client_device(adap, &info->board_info);
> > +		put_device(&adap->dev);
> > +		if (IS_ERR(client)) {
> > +			dev_warn(dev, "Failed to register %s: %pe\n",
> > +				 info->board_info.dev_name, client);
> > +			continue;
> > +		}
> > +
> > +		lenovo_yb1_controllers[i] = no_free_ptr(controller);
> > +	}
> > +
> > +	return 0;
> > +}
> > +
> > +static void lenovo_yb1_x91_exit(void)
> > +{
> > +	const struct software_node *node;
> > +	struct i2c_client *client;
> > +	int i;
> > +
> > +	for (i = 0; i < ARRAY_SIZE(lenovo_yb1_vibrators); i++) {
> > +		struct device *controller __free(put_device) = lenovo_yb1_controllers[i];
> > +
> > +		if (!controller)
> > +			continue;
> > +
> > +		lenovo_yb1_controllers[i] = NULL;
> > +
> > +		/* The controller may already have unregistered its clients. */
> > +		guard(device)(controller);
> > +		node = lenovo_yb1_vibrators[i].board_info.swnode;
> > +		client = i2c_find_device_by_fwnode(software_node_fwnode(node));
> > +		if (client) {
> > +			i2c_unregister_device(client);
> > +			put_device(&client->dev);
> > +		}
> > +	}
> > +}
> > +
> >  const struct x86_dev_info lenovo_yogabook_x91_info __initconst = {
> >  	.i2c_client_info = lenovo_yogabook_x91_i2c_clients,
> >  	.i2c_client_count = ARRAY_SIZE(lenovo_yogabook_x91_i2c_clients),
> > +	.init = lenovo_yb1_x91_init,
> > +	.exit = lenovo_yb1_x91_exit,
> >  };
> >
> >  /* Lenovo Yoga Tablet 2 1050F/L's Android factory image has everything hardcoded */
> > diff --git a/drivers/platform/x86/x86-android-tablets/x86-android-tablets.h b/drivers/platform/x86/x86-android-tablets/x86-android-tablets.h
> > index 6e6534f8fa6cb..3e8143a321955 100644
> > --- a/drivers/platform/x86/x86-android-tablets/x86-android-tablets.h
> > +++ b/drivers/platform/x86/x86-android-tablets/x86-android-tablets.h
> > @@ -104,6 +104,8 @@ int x86_android_tablet_get_gpiod(const char *chip, int pin, const char *con_id,
> >  				 bool active_low, enum gpiod_flags dflags,
> >  				 struct gpio_desc **desc);
> >  int x86_acpi_irq_helper_get(const struct x86_acpi_irq_data *data);
> > +int x86_gpio_secondary_fwnode_init(struct device *parent,
> > +				   const struct software_node * const *node_group);
> >
> >  /* Software nodes representing GPIO chips used by various tablets */
> >  extern const struct software_node baytrail_gpiochip_nodes[];
