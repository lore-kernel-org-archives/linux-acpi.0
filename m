Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797271162;
	b=WrJJV1rrC42fRbnRuRgS/VP15WL0jjTW58TNeJ3Ye1YYHq4BAKPAz0pvGcSeGfWzNUZD
	 vKC3GI0KsKrXeURZ7UhYxj9ARw3Et0o1Cgb2AxPJMFaUOhIa/uFLGMBjLGjgXUyqW3Up9
	 IiYxOX3Zl3yf4ZOAHfifMo6DJokMAZ+W9Rf6LaVVIr4SSld+CT/UTFXiuIafXBfna8Y31
	 fWU98up1cTFTYQtep86VfHMROsUHVt1BcIeFoGLlYzYtq2unQgYZc6uJEM6JRcefx0pmR
	 rZ7KtU2gwoKh5qpc3AHPMWjmqCx/XY/sEUfaZi1VmjXZtjjGkBmxQ8FpkUkyYhAkX6Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797271162;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=K02vGvIePrSDrVY5avcH32VeA8fdit+Zc8Ce4BczLYc=;
	b=auhdrOQY4RkrpUFw2yhU72vW4QX8XCK6YvWsIcU5TDmSe+L5bknoIfXfQi0/4gBE10bq
	 puvhe1oiQUjBlSX8L0INoTQumm20WIHaVFljUnh+pbn1j63cqQkPwbMRsH/zakg9NFkJL
	 QEtadEcVuduwJHHhrH5WHA1cler4FLZNYPIfq3FBFMfY54HWNltWHjwjXPMWGFJuP/beg
	 hcjvjOl/w49XgBESsPstru52ixvu4JimGNGsDWlUTv96gEA0zB3vshEQw18KgQqILc80X
	 SLE92WwKjbb4oh0UuL65jeYp6jOYdC/29D/C+r5M7BETSVl9mKrNmFXvDWNqHewK03g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cZmN46AQ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 35426606A31D;
	Mon, 14 Dec 2026 17:59:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cZmN46AQ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B2BDF1F01564;
	Mon, 14 Dec 2026 17:59:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797271162;
	bh=K02vGvIePrSDrVY5avcH32VeA8fdit+Zc8Ce4BczLYc=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=cZmN46AQSFLaVJLhIakZnl4xctwrWcVSKaCT+f+yuAcRooS4kp8Di6Qqavm7jBsLf
	 ZDGMYWSGwfQefecteKzX7cVc8gT8wEUNk0zcZknZvOAj9B8QV3tFurU34X1++BGbAa
	 j8Spvh1qMGWbIehIKG0GZNc9dqwR4l/lvVyD0oq1bhjwG1QoXHLsdzmUMyp10sf9vQ
	 mQ3FPTj7Bd8eV2/vBlLt3SzoX0s8HYOBPqsMiJfrxgcWdYp7UZY9aWYs94e7jJq8BF
	 6IpI7wgDmucJ8FUx+o69ebxJjrHqENUsDrnLK7DzZLl5HXQWKx88mKaEONetKF9lfR
	 KBpPyq0kLPNug==
Date: Mon, 14 Dec 2026 17:59:17 +0000
From: Sudeep Holla <sudeep.holla@kernel.org>
To: Adam Young <admiyo@os.amperecomputing.com>
Cc: Jassi Brar <jassisinghbrar@gmail.com>, linux-kernel@vger.kernel.org,
	linux-hwmon@vger.kernel.org, Sudeep Holla <sudeep.holla@kernel.org>,
	"Rafael J . Wysocki" <rafael@kernel.org>,
	Len Brown <lenb@kernel.org>, linux-acpi@vger.kernel.org,
	Andi Shyti <andi.shyti@kernel.org>,
	Guenter Roeck <linux@roeck-us.net>,
	Huisong Li <lihuisong@huawei.com>,
	MyungJoo Ham <myungjoo.ham@samsung.com>,
	Kyungmin Park <kyungmin.park@samsung.com>,
	Chanwoo Choi <cw00.choi@samsung.com>,
	linux-arm-kernel@lists.infradead.org
Subject: Re: [PATCH v3] mailbox/pcc.c: ignore errors on type 4 channels.
Message-ID: <20261214-ingenious-sparrow-of-energy-ec57b2@sudeepholla>
References: <20261214160709.1203742-1-admiyo@os.amperecomputing.com>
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
In-Reply-To: <20261214160709.1203742-1-admiyo@os.amperecomputing.com>

Hi Adam,

Please follow patch submission process.

1. Where can I find v1 and v2 as this is marked v3 ? It is better to
   point to last 3-4 versions atleast if vN becomes too big to list all
   N-1 versions.

2. Most of the submissions have followed "mailbox: pcc: ...."
   Yours seem to change that pattern, not a must but good to have.

You have been posting patches for a while now and you must take care of
some of these basic things by default by now and not expect to be pointed
out by the maintainers/reviewers.

On Mon, Dec 14, 2026 at 11:07:09AM -0500, Adam Young wrote:
> THE ACPI spec states:
> 
> "[The Error status register] Contains the processor relative address,
> represented in Generic Address Structure (GAS) format, of the Error status
> register. This field is ignored by the OSPM on slave channels"
> 
> Referring to type 4 channels.
> 
> https://uefi.org/htmlspecs/ACPI_Spec_6_4_html/14_Platform_Communications_Channel/Platform_Comm_Channel.html#hw-registers-based-communications-subspace-structure-type-5
> 

Can you just refer the section by name as this seems too big and the link
is truncated. It is wrong as well as it is pointing to type 5 which is not
supported yet by the driver.

You can add what change does, you just seem to state what specification is
saying but not what this change does.

> Signed-off-by: Adam Young <admiyo@os.amperecomputing.com>
> ---
>  drivers/mailbox/pcc.c | 3 +++
>  1 file changed, 3 insertions(+)
> 
> diff --git a/drivers/mailbox/pcc.c b/drivers/mailbox/pcc.c
> index 14dc4a187bfc6..28e0918a17445 100644
> --- a/drivers/mailbox/pcc.c
> +++ b/drivers/mailbox/pcc.c
> @@ -271,6 +271,9 @@ static int pcc_mbox_error_check_and_clear(struct pcc_chan_info *pchan)
>  	u64 val;
>  	int ret;
>  
> +	if (pchan->type == ACPI_PCCT_TYPE_EXT_PCC_SLAVE_SUBSPACE)
> +		return 0;
> +

The change itself looks ok.

>  	ret = pcc_chan_reg_read(&pchan->error, &val);
>  	if (ret)
>  		return ret;
> -- 
> 2.53.0
> 

-- 
Regards,
Sudeep
