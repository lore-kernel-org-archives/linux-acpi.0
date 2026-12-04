Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796396228;
	b=HyR9r0yyfoVMsyK55HZQcKFcCngWubET7Ci4dLbB4wLsVzlV5Pau1T88tzh81wZBFd5A
	 tPCzPxscXNVxF6KwqqH8uBA38n6AGIe2szES8Ky/Cdgb214lcefUngwOudZjDpVjte6i2
	 l8iC/kwMHXAvgrquJjfjNMLJgCyMY2xJ9pDjn/N2pJrpNUlBoc0cVP5gLHZBqgmpFclsA
	 oycbw3k9yoFBInIoUNWlNThjiQ7c5p80XAS6EQPmlLY91tcis+rOgkpijdmnxMcWdGT5/
	 71WyqnnnrR8zPS/o1IxPFUlBszCjovTvZ3yOaAOuqvNg3xi/cXwJoznTX37yBSEpz4w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796396228;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=5qrttvcxnckYT6W/9+zd48NRVKEEHM3ZSzsPRiFEViA=;
	b=X82VRFVAEpimAnIn8u0IuP3E/A4NcmhCBSu/0ox8yV5f7csmqoX+m2pQ8xt1ZMkDbfOD
	 FQ30W5vT5wvBF54DQjOFtugwLwcVnR+ZhxTzzKW6ovDPqarVRW2JcL+hACt+5doFEm+v8
	 bqAMDhnELyyceYJ28AMdHGMub9T20mSrv+RZns1ncFS2wXtlQdS9nw5JVd0x0HioA573H
	 mZLnLTGBo58mGprGpxIZhcM/Nd0tN/tk2s0B5+gJ9a0P4K4C6IALiJoFYjj8Mkz4bUnur
	 1d9a12vlxGqUDjjXq1VoxIUsQtpErkNM8Bbplefvh5ZQSYFJcDo2XP8vA6PpLSlQ3/Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b="uiWnPu6/";
	arc=none smtp.remote-ip=91.218.175.72
Received: from mta0.migadu.com (out-72.mta0.migadu.com [91.218.175.72])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5F735606A698
	for <linux-acpi@vger.kernel.org>; Fri,  4 Dec 2026 14:57:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5F735606A698
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=uiWnPu6/
X-Envelope-To: linux-acpi@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=7wxoQOrcbYufVPrEZ3eLtNmHZ7sefa7dN5CF0Y6N3ZI=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796396224; v=1; x=1797001024;
 b=uiWnPu6/p9gJ3dwbqFi7Kp3sVIi3phw+YKTpHAF5h/y1ZLv58l5NYc2vFbP4T+qux2lzjHKm
 BkQQ0cDNps0g/9uIbC/af/n36qF4szCBakxPUMwAD1RyH56iFK2o7ExTm1MiJkAdHBMFyouC3YK
 MznQDLtvD4Ph8c+Fl80Yq9pA=
X-Envelope-To: linux-acpi@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id fb8099c699a7548d;
	Fri, 04 Dec 2026 14:57:04 +0000
X-Mizu-Trace-ID: fb8099c699a7548d
X-Migadu-Flow: FLOW_OUT
Message-ID: <185f1d2a-fdf8-44f5-95b4-148dade83930@linux.dev>
Date: Fri, 4 Dec 2026 20:26:48 +0530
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
Subject: Re: [PATCH 11/14] acpi: disable battery and adapter for x86 apple
 machines
To: Andy Shevchenko <andriy.shevchenko@intel.com>,
 Atharva Tiwari <atharvatiwarilinuxdev@gmail.com>
Cc: Ihor Odainyi <pv4k@odayny.com>, Antoine Sidem <sidemantoine@gmail.com>,
 Bjorn Helgaas <bhelgaas@google.com>, Thomas Gleixner <tglx@kernel.org>,
 Ingo Molnar <mingo@redhat.com>, Borislav Petkov <bp@alien8.de>,
 Dave Hansen <dave.hansen@linux.intel.com>, x86@kernel.org,
 "H. Peter Anvin" <hpa@zytor.com>, "Rafael J. Wysocki" <rafael@kernel.org>,
 Len Brown <lenb@kernel.org>, Linus Walleij <linusw@kernel.org>,
 Bartosz Golaszewski <brgl@kernel.org>, Sven Peter <sven@kernel.org>,
 Janne Grunau <j@jannau.net>, Neal Gompa <neal@gompa.dev>,
 Guenter Roeck <linux@roeck-us.net>, Jonathan Cameron <jic23@kernel.org>,
 David Lechner <dlechner@baylibre.com>, =?UTF-8?Q?Nuno_S=C3=A1?=
 <nuno.sa@analog.com>, Andy Shevchenko <andy@kernel.org>,
 Lee Jones <lee@kernel.org>, Pavel Machek <pavel@kernel.org>,
 Griffin Kroah-Hartman <griffin@kroah.com>, Hans de Goede <hansg@kernel.org>,
 =?UTF-8?Q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
 Sebastian Reichel <sre@kernel.org>,
 Alexandre Belloni <alexandre.belloni@bootlin.com>,
 Wim Van Sebroeck <wim@linux-watchdog.org>,
 Jarkko Sakkinen <jarkko@kernel.org>, Mimi Zohar <zohar@linux.ibm.com>,
 Roberto Sassu <roberto.sassu@huawei.com>,
 Dmitry Kasatkin <dmitry.kasatkin@gmail.com>,
 Eric Snowberg <eric.snowberg@oracle.com>, Paul Moore <paul@paul-moore.com>,
 James Morris <jmorris@namei.org>, "Serge E. Hallyn" <serge@hallyn.com>,
 linux-kernel@vger.kernel.org, linux-pci@vger.kernel.org,
 linux-acpi@vger.kernel.org, linux-gpio@vger.kernel.org,
 asahi@lists.linux.dev, linux-arm-kernel@lists.infradead.org,
 linux-hwmon@vger.kernel.org, linux-iio@vger.kernel.org,
 linux-leds@vger.kernel.org, mfd@lists.linux.dev,
 platform-driver-x86@vger.kernel.org, linux-pm@vger.kernel.org,
 linux-rtc@vger.kernel.org, linux-watchdog@vger.kernel.org,
 linux-integrity@vger.kernel.org, keyrings@vger.kernel.org,
 linux-security-module@vger.kernel.org
References: <20261204131619.5059-1-atharvatiwarilinuxdev@gmail.com>
 <20261204131619.5059-12-atharvatiwarilinuxdev@gmail.com>
 <axLJYvPr8XmszLZg@ashevche-desk.local>
Content-Language: en-US
From: Aditya Garg <aditya.garg@linux.dev>
In-Reply-To: <axLJYvPr8XmszLZg@ashevche-desk.local>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit



On 04-Dec-26 07:38 PM, Andy Shevchenko wrote:
> On Fri, Dec 04, 2026 at 08:12:51AM -0500, Atharva Tiwari wrote:
>> When macsmc-power is enabled on an Intel Mac, skip acpi-sbs
>> and the ACPI battery and adapter drivers, since macsmc-power
>> now provides them. This avoids duplicate devices.
> 
> ...
> 
>> +	if (IS_ENABLED(CONFIG_MACSMC_ACPI) &&
>> +			IS_ENABLED(CONFIG_MACSMC_POWER) && x86_apple_machine)
>> +		return -ENODEV;
> 
> 
> This is a hack. And it's even indented wrongly.

Do you have a better idea to avoid using duplicate devices?
> 
> ...
> 
>> @@ -664,7 +668,6 @@ static int acpi_sbs_probe(struct platform_device *pdev)
>>  					acpi_battery_add(sbs, id);
>>  		}
>>  	}
>> -
>>  	if (!sbs->manager_present)
>>  		acpi_battery_add(sbs, 0);
> 
> What the heck is this?
> 
> ...
> 
> Please, read what you is about to send,
> 

