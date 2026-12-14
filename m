Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797240392;
	b=RUSHly/2G4NB4gqQR6jzf15C5KitC87h7HhKBsHU6CvAAYMTvElo88/NGhpeXFuSuK8f
	 02io9gVEw+dRwLObU3+/7kKznCa08Z2kjF7HvJQAnlVE9OMQtxGvuiwdr8f+7Qd8fBMPS
	 CR8AognCYS8YTR9iGhuXIqpZnU7nhZBJwnW30MHwyLMByIxwk7JeXP76qPAM37tz1ubP/
	 dxVgdrR3kAGKRcC4b376qEEx5k8GF+AycHv2rOhYO/vOdQGA30e/6a8b6Y9x6ddH2jYe8
	 XhNiqzttebPzgzpM/GWfKnNhLiuUOCUboJlREQKwpRb0XqVpxH1UUAdGtQddQL84Wew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797240392;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:From:Content-Language:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=T3H2KWXrovUIUH45CoqpSGDSzzsGDzfFLskpueWB2Dc=;
	b=vah6sVWpWTd8UUUCPxMEHtmMTCXOJv3Qc58JQajo5MxKhFqHgo+lGVDLjn8xyfHWT09B
	 kLINVRz5zCAofW3BFvXfIPG/0eR3MZdH3vZ3r4XR3DLVkBXBb7mbp7Nsyqifsbi3Reyg/
	 BK+fuba0aI1vOn3dIUKNxpb68j846n1+/DKujR92mjzDl4NCo36z+C2iRBFubVDoOknxP
	 Df9ILL8eo3o7IgiVydzh4Ez3ENakt2ratDLLCJMQTlChh3sUtlULeg3uKGHfix8QTM78l
	 MCFKWnPlrUF/DtOv0TG/gfaypFSiRxMtxf7ABAItItqr50L1MgiaOalLwUvPdIL5+6w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nKYDNSVh;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C0ACF606A32D;
	Mon, 14 Dec 2026 09:26:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nKYDNSVh
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1C3481F00936;
	Mon, 14 Dec 2026 09:26:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797240392;
	bh=T3H2KWXrovUIUH45CoqpSGDSzzsGDzfFLskpueWB2Dc=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=nKYDNSVhNnE3JoXudhbm8BNfhmybzE/241PokEN6LZ+PT0Jbsl4wFpyAUXzhcjNmx
	 MmkS2cMs2m/j/o8AhzzDtcPy/iWHZ26hCP66XAoaqjlpWno3jIoeuBy76wNRlGUwSS
	 jCS5wbVHzUQ26E0f9HOGXb86nsgZlHO1lk4UWBSqqPUdeSZOAG31n5AkDNki3SSZGz
	 Awekw8/wLZ1G02hJ9QmrWuKyleAFxgOMrVgKMmRGZlKvC9EXhDGLXROKvi69ndhc6P
	 LY2LCk3EylZdbkrC6F9fyaVnSV9ERATTmgMAQ26GEjG7YGlMhy+r97ZAQHSFMAOr6Q
	 ioEZggJ4C72Mw==
Message-ID: <352e7d7f-637f-48c0-8764-260d9da0c788@kernel.org>
Date: Mon, 14 Dec 2026 10:26:29 +0100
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
 <rafael@kernel.org>, =?UTF-8?Q?Ilpo_J=C3=A4rvinen?=
 <ilpo.jarvinen@linux.intel.com>
Cc: "linux-acpi@vger.kernel.org" <linux-acpi@vger.kernel.org>,
 "platform-driver-x86@vger.kernel.org" <platform-driver-x86@vger.kernel.org>,
 Denis Benato <denis.benato@linux.dev>, Armin Wolf <W_Armin@gmx.de>,
 "Luke D . Jones" <luke@ljones.dev>,
 =?UTF-8?Q?Riccardo_Zangh=C3=AD?= <riccardo.z.dev@gmail.com>
References: <CAMnz_-D1tuK1th52nOUDX0FCF6dpzuXAbaacmVAtviMf5-NhiA@mail.gmail.com>
 <20261208055336.462758-1-ddadap@nvidia.com>
From: Hans de Goede <hansg@kernel.org>
Content-Language: en-US, nl
In-Reply-To: <20261208055336.462758-1-ddadap@nvidia.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi Daniel,

On 8-Dec-26 06:54, Daniel Dadap wrote:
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
> 
> Reported-by: Riccardo Zanghí <riccardo.z.dev@gmail.com>
> Closes: https://lore.kernel.org/linux-acpi/CAMnz_-Dgg2eCgZxcCaGuKPV=3-kCfg7ajd9w=vs2fGL-Cb6hvw@mail.gmail.com/
> Tested-by: Riccardo Zanghí <riccardo.z.dev@gmail.com>
> Signed-off-by: Daniel Dadap <ddadap@nvidia.com>


Although I'm fine with moving with forward with this as a temporary fix, I really
think we should implement the solution where we call both native and nvidia-wmi-ec
backlight handlers for every backlight update on these laptops, mimicking what
Windows does I'm afraid that is the only way we can really fix all these issues,
see our previous discussion:

https://lore.kernel.org/all/b8b4fc94-6aae-4558-a4bb-13c26cae186f@oss.qualcomm.com/

I see you replied there and I never got around to replying let me do that now...

Regards,

Hans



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

