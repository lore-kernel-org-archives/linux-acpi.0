Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796858690;
	b=xuCTYwWefjsPANKYxqOEYfXL2MfpOeryaqbcI77yfXa4ukYchGaFn8LjlDCYhj17PYzB
	 2aHr6v13Cgy4ErLkYU/rAlN50dea55i5ZJnipCY84ErxkV3G6gRH3gsX5tLrhKH4ooVdT
	 bJ1D3Saw0pl11Vzu07GS2aK1dKFYVSTZ2NtXwFwI701GCkuFEmI64ZY9h2zEI7JoaG4p/
	 cpz2doDvVGnhZHZTGPcNz9Fksmv3Fhcf8cXsruEq5C4TTGgtA21Y/0EkqO09zhhpndgOL
	 6IxgHYCY0DpxIRiqZP0b/AixKY8vncmCzn/PblWNKN7o2AURH4ceyIdut1UZlO3rqgQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796858690;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=u7BlBA+ojarSyzjgvSdGKIH/IYrKtQHsEY/WCcB1/zw=;
	b=StrnRefItGXg/ZUllEYyJHjHwPNTfoEyRF2M9N/Eetr5rnACVAJmZ3EeIJ+3aoMH5SW9
	 Wg4FmTKACrlksNJIeVH9C8Q6Jj2rM0b63kzG3H5p/WsGzYs8vg0EUMf1NCHgGeUTf/4aX
	 JZhfdd2Br2d8+IQJaBR/+qekmDGarxgQYWjZBHtRa/MgFKl0h+vtYDOuhqfO4LUlza9cr
	 w+BNiJU0rbKs0hYbe5dC1r5q/2CuYrb4aVrDjcJWo0tEEugvQg7I3dyg70tUU56lf59r2
	 tm+phGyN0afPpT0FDS4eQZWTh6IIJ9KefkxeX442lVg5YjVaC6X8F76lycjD2neJILQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=xtui6zrw;
	arc=none smtp.remote-ip=91.218.175.131
Received: from mta0.migadu.com (out-131.mta0.migadu.com [91.218.175.131])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 07A47606A31A
	for <linux-acpi@vger.kernel.org>; Wed,  9 Dec 2026 23:24:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 07A47606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=xtui6zrw
X-Envelope-To: linux-acpi@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=/1eWWAIsGzpMVzZQsgfzZ+QrvHaCjln7YGpCmZANLQw=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796858687; v=1; x=1797463487;
 b=xtui6zrwK1JXg6EROR+ie4uUlrTqcxlRk3Tilu2kwK/ww5Qq8JyAwc0MFfKtT/PVq1+x5mHf
 DzVuF8Ssc696/2D1siI63B+BQ7HDFbt5TNE/LAy9VupJBzwkf5/OptC8zrWWbuv86XbCghd0m47
 2cHW3011R609xCXRN5SSGZ6U=
X-Envelope-To: linux-acpi@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 266abe1700b8f12a;
	Wed, 09 Dec 2026 23:24:47 +0000
X-Mizu-Trace-ID: 266abe1700b8f12a
X-Migadu-Flow: FLOW_OUT
Message-ID: <3cd277a2-1617-44ce-ac37-49f97243b661@linux.dev>
Date: Thu, 10 Dec 2026 00:24:42 +0100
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
Subject: Re: [PATCH] ACPI: video: Add quirk for improper dynamic backlight
 source reporting
To: Daniel Dadap <ddadap@nvidia.com>, "Rafael J . Wysocki"
 <rafael@kernel.org>, Hans de Goede <hansg@kernel.org>,
 =?UTF-8?Q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>
Cc: "linux-acpi@vger.kernel.org" <linux-acpi@vger.kernel.org>,
 "platform-driver-x86@vger.kernel.org" <platform-driver-x86@vger.kernel.org>,
 Armin Wolf <W_Armin@gmx.de>, "Luke D . Jones" <luke@ljones.dev>,
 =?UTF-8?Q?Riccardo_Zangh=C3=AD?= <riccardo.z.dev@gmail.com>
References: <CAMnz_-D1tuK1th52nOUDX0FCF6dpzuXAbaacmVAtviMf5-NhiA@mail.gmail.com>
 <20261208055336.462758-1-ddadap@nvidia.com>
Content-Language: en-US
From: Denis Benato <denis.benato@linux.dev>
In-Reply-To: <20261208055336.462758-1-ddadap@nvidia.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


On 12/8/26 06:54, Daniel Dadap wrote:
> Some notebooks, such as the ASUS TUF Gaming A16, require a different
> backlight source depending on GPU mode (e.g. iGPU/Hybrid vs dGPU-only),
> but incorrectly request the same backlight source regardless of the
> current GPU mode. As a result, the backlight control only works when
> the GPU mode happens to align with the reported backlight handler.
>
> Inspection of the ACPI tables for an affected system revealed that the
> implementation of the WMI-wrapped ACPI method for reporting the active
> backlight handler had a conditional which tested the value of an EC
> register mapped to a named ACPI field, but returned the same backlight
> handler ID regardless of the outcome of that conditional. Experiments on
> the same system revealed that the value stored at that field correlated
> with the GPU mode, strongly supporting a hypothesis that the field was
> meant to reflect the current GPU mode, to help select the correct GPU
> mode dependent backlight handler.
>
> Add a new quirk handler callback that can evaluate a named ACPI field,
> and then select a different backlight handler based on the truthiness of
> the field's evaluated value, and plumb this quirk handler up in the DMI
> quirks table for the affected notebook model. This allows the correct
> backlight handler to be selected regardless of GPU operation mode.
>
> The issue has been observed on at least the two following notebook SKUs
> identified with these DMI product_name strings (both with the sys_vendor
> string of "ASUSTeK COMPUTER INC."):
>
> "ASUS TUF Gaming A16 FA608UM_FA608UM"
> "ASUS TUF Gaming A16 FA608WI_FA608WI"
>
> There appear to be six different models of "ASUS TUF Gaming A16 FA608*"
> notebooks, including the two listed above. All are hybrid systems with
> AMD iGPU and NVIDIA dGPU, and the NVIDIA Advanced Optimus feature which
> is associated with the EC backlight interface that is controlled by the
> nvidia-wmi-ec-backlight driver: It seems likely that these models are
> sufficiently related to each other that they would exhibit the same bug.
> It also seems likely that other TUF Gaming models besides the A16 might
> have the bug as well, but I haven't seen reports of that, yet.
>
> SKU      | Year | CPU               | GPU      | Tested?
> =========|======|===================|==========|==========
> FA608WV  | 2024 | Ryzen AI 9 HX 370 | RTX 4060 | No
> FA608WI  | 2024 | Ryzen AI 9 HX 370 | RTX 4070 | Partially
> FA608UMI | 2025 | Ryzen 7 260       | RTX 5060 | No
> FA608UM  | 2025 | Ryzen 7 260       | RTX 5060 | Yes
> FA608PM  | 2025 | Ryzen 9 8940HX    | RTX 5060 | No
> FA608UP  | 2025 | Ryzen 9 270       | RTX 5070 | No
>
> Information collected from the ASUS spec sheets published at:
>
> https://www.asus.com/us/laptops/for-gaming/tuf-gaming/asus-tuf-gaming-a16-2024-fa608/techspec/
> https://www.asus.com/us/laptops/for-gaming/tuf-gaming/asus-tuf-gaming-a16-2025/techspec/
>
> Add the partial product_id string "ASUS TUF Gaming A16 FA608" for now;
> this can be tightened to individual model entries later if it is found
> that other TUF Gaming A16 FA608 SKUs besides FA608WI and FA608UM do not
> exhibit the same bug, and additional quirk entries can be added if it is
> later discovered that more ASUS TUF Gaming notebooks are affected also.

Thanks for taking a look at this!

I will notify ASUS in an attempt to have these kinds of issues disappear.

I am not familiar with video_detect.c, but for what concerns the ACPI in these models:

Reviewed-by: Denis Benato <denis.benato@linux.dev>

> Reported-by: Riccardo Zanghí <riccardo.z.dev@gmail.com>
> Closes: https://lore.kernel.org/linux-acpi/CAMnz_-Dgg2eCgZxcCaGuKPV=3-kCfg7ajd9w=vs2fGL-Cb6hvw@mail.gmail.com/
> Tested-by: Riccardo Zanghí <riccardo.z.dev@gmail.com>
> Signed-off-by: Daniel Dadap <ddadap@nvidia.com>
> ---
>  drivers/acpi/video_detect.c | 52 +++++++++++++++++++++++++++++++++++++
>  1 file changed, 52 insertions(+)
>
> diff --git a/drivers/acpi/video_detect.c b/drivers/acpi/video_detect.c
> index 2050b8ff5384..2c4f94bfae62 100644
> --- a/drivers/acpi/video_detect.c
> +++ b/drivers/acpi/video_detect.c
> @@ -131,6 +131,44 @@ static int video_detect_portege_r100(const struct dmi_system_id *d)
>  	return 0;
>  }
>  
> +
> +/*
> + * Handle cases where the correct driver depends on runtime state that can be
> + * looked up via a named ACPI field
> + */
> +struct video_detect_runtime_dependent_data {
> +	acpi_string acpi_path;
> +	enum acpi_backlight_type backlight_type_if_true;
> +	enum acpi_backlight_type backlight_type_if_false;
> +};
> +
> +static struct video_detect_runtime_dependent_data asus_fa608_dmi_drvdata = {
> +	.acpi_path = "\\_SB.PCI0.SBRG.EC0.G40C",
> +	.backlight_type_if_true = acpi_backlight_native,
> +	.backlight_type_if_false = acpi_backlight_nvidia_wmi_ec,
> +};
> +
> +static int video_detect_runtime_dependent(const struct dmi_system_id *d)
> +{
> +	const struct video_detect_runtime_dependent_data *data = d->driver_data;
> +	unsigned long long val;
> +	acpi_status status;
> +
> +	status = acpi_evaluate_integer(NULL, data->acpi_path, NULL, &val);
> +	if (ACPI_FAILURE(status)) {
> +		pr_warn("Unable to read %s (%s); skipping video detect quirk\n",
> +			data->acpi_path, acpi_format_exception(status));
> +		return 0;
> +	}
> +
> +	if (val)
> +		acpi_backlight_dmi = data->backlight_type_if_true;
> +	else
> +		acpi_backlight_dmi = data->backlight_type_if_false;
> +
> +	return 0;
> +}
> +
>  static const struct dmi_system_id video_detect_dmi_table[] = {
>  	/*
>  	 * Models which should use the vendor backlight interface,
> @@ -986,6 +1024,20 @@ static const struct dmi_system_id video_detect_dmi_table[] = {
>  		DMI_MATCH(DMI_PRODUCT_NAME, "Mipad2"),
>  		},
>  	},
> +
> +	/*
> +	 * ASUS TUF Gaming A16 FA608 models have been observed to require different
> +	 * backlight control devices based on the GPU mode, but request the WMI EC
> +	 * driver regardless of which GPU mode is selected.
> +	 */
> +	{
> +	 .callback = video_detect_runtime_dependent,
> +	 .matches = {
> +		DMI_MATCH(DMI_SYS_VENDOR, "ASUSTeK COMPUTER INC."),
> +		DMI_MATCH(DMI_PRODUCT_NAME, "ASUS TUF Gaming A16 FA608"),
> +		},
> +	 .driver_data = &asus_fa608_dmi_drvdata,
> +	},
>  	{ },
>  };
>  
