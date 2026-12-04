Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.192
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796409281;
	b=CzVLPOZCeM34FPCSEL5Y2O1JYSZ/S4HjXHUgstfQXA73276k64MgBOKOVhm1yGTDOI9p
	 TH7Ii3Lw2ZSTfjIHHjfX3ro3GwTg+/+kZyzi8a+dShH4IpryHdg/JepB2n9zx8CiInJqW
	 C44KzOdfolMVV0dM8w+E81meUYZd6JmKx+GpjTiOgMdURxHl30RBTEkYNE0c1f2i3y5qF
	 /e0iLm5TRRse1J3FxbHULnClwobcPVZr/Kaws1EvHwIVtjnnwcVryeYeqkTL/OZXoD1cH
	 ddZBWOW8EfAkt8kN3icPOxLgwTsmbKL1LXfJLIl8usPh8ZYn0SRLWuF/2LNsxQ3fsyg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796409281;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=8rN4rAUEEKLgDSAA6FtwOV2rqGMESQNw7UbQbDn/Sp8=;
	b=5owLscTyjRkubOy5FQU5F7lubo9/34XAKx7y5AYV97Yh0wgUG4AqpKUljvxS03e5QX4t
	 xcU9XV+z6ZKyicIePbnnVvmRjeMThprEdDyqO58PiFdXVZQFziAb3tqYkdnPQPFIKMaNI
	 sLf5b66iqWUiHkWihVqR9rr2PNWZD9Vi9AJNkG7p34jXIBlw9XikVuru8ZHcpMyIHsXAd
	 dRok4jgfLgpgxaCxR4Z/CVoEMvwu7zJ5epxTpEDoHr7V+oRxJnw7825xm8uzr3khF7dXj
	 0yw+80fMUashQp626iU49KzIpP4x692Z2jFhXbSRSXgmvJ66QP6hD8k/dTHY2Q4GK8g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=pPfTF2GQ;
	arc=none smtp.remote-ip=91.218.175.192
Received: from mta0.migadu.com (out-192.mta0.migadu.com [91.218.175.192])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D8172606A32F
	for <linux-acpi@vger.kernel.org>; Fri,  4 Dec 2026 18:34:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D8172606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=pPfTF2GQ
X-Envelope-To: linux-acpi@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=4SQijGedIXf/YGtPDDt3LIp+2SVTaMUCm8YCAD4SMV4=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796409279; v=1; x=1797014079;
 b=pPfTF2GQMZe4Iz2BW+xoCK8k9XFYSUkryT7llbOXjcqk5nXytF15kqs1k9jW2JuYZBK/j5WM
 qaLPQH5A9nwTvheOY81QfCJNCZiIbHPD5JMSS3u7meiwGpZRdW9bC8JNRJzEEghC6fgrALngXn+
 /dyF6F1OpHZvx0imJRSgla6Q=
X-Envelope-To: linux-acpi@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id c73395f64fd49c80;
	Fri, 04 Dec 2026 18:34:38 +0000
X-Mizu-Trace-ID: c73395f64fd49c80
X-Migadu-Flow: FLOW_OUT
Message-ID: <9e0ef9cd-b180-44b2-b80c-045a028e0a8a@linux.dev>
Date: Sat, 5 Dec 2026 00:04:21 +0530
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
Subject: Re: [PATCH 02/14] platform/x86: add backend for macsmc in intel macs
To: Andy Shevchenko <andriy.shevchenko@intel.com>
Cc: Atharva Tiwari <atharvatiwarilinuxdev@gmail.com>,
 Ihor Odainyi <pv4k@odayny.com>, Antoine Sidem <sidemantoine@gmail.com>,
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
 linux-security-module@vger.kernel.org,
 Linus Torvalds <torvalds@linux-foundation.org>
References: <20261204131619.5059-1-atharvatiwarilinuxdev@gmail.com>
 <20261204131619.5059-3-atharvatiwarilinuxdev@gmail.com>
 <axLL5X8wA-DULZgY@ashevche-desk.local>
 <70a1e05f-af45-46d0-ad03-8592e0ca0342@linux.dev>
 <axL3E7vRIqERv4J6@ashevche-desk.local>
Content-Language: en-US
From: Aditya Garg <aditya.garg@linux.dev>
In-Reply-To: <axL3E7vRIqERv4J6@ashevche-desk.local>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit



On 04-Dec-26 10:53 PM, Andy Shevchenko wrote:
> On Fri, Dec 04, 2026 at 08:22:52PM +0530, Aditya Garg wrote:
>> On 04-Dec-26 07:49 PM, Andy Shevchenko wrote:
>>> On Fri, Dec 04, 2026 at 08:12:42AM -0500, Atharva Tiwari wrote:
> 
> ...
> 
>>>> +static const struct acpi_device_id apple_smc_acpi_ids[] = {
>>>> +	{"APP0001", 0},
>>>> +	{}
>>>> +};
>>>
>>> Where have you been last half a year?
>>
>> He is a new kernel dev. Not your fault for assuming he is a seasoned one.
> 
> Oh, sorry for that. Do you have any internal mailing list to discuss patches
> before sending, or is it just this mailing list for the fully open discussion?

There has been an internal discussion. Infact an RFC was also sent for this series.
> 
>> Can the maintainers be friendly and point out code errors rather than the
>> RTFM thing for LKML as well? Or atleast point out some examples rather than
>> just ranting.
> 
> Sure. The C99 initialisers is a requirement nowadays for the ID tables.
> As well as common style. I highly recommend to check with Git history
> for each of the subsystem and check the last contributions. AI actually
> may be helpful with collecting and summarising such an info.
> 
> The above should be
> 
> static const struct acpi_device_id apple_smc_acpi_ids[] = {
> 	{ .id = "APP0001" },
> 	{ }
> };

Thank you very much for this. I appreciate it.
> 
> P.S. Sorry for my tone, I'm so grumpy on the later AI slop here and there,
> especially when people do not read anything.

I understand your feeling here. I myself am frustrated because of a pile load of slop PRs on my projects xD.
