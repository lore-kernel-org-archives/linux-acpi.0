Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=159.69.200.6
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796682574;
	b=D/q7BxLSwDsq6HKChTE8O5kzqKXgY+iSpO1UYHcvsb3VpNNiOczzHOE3CiXhynjPXlvE
	 iBDW0rHGhpkQnWBCldFrsfzqdo/EXh8pcnpEVp0ZWnDvHLJFoGBYl1lJayITxNcwJg9Rw
	 COdecoenx+99MJyjjAJ1BkhrBXttb2Y7V4Djzn5kGe9YQWfuqrzQt316/sPSYn2eRdkOk
	 n1Y+8TCFLjxq6qI0MvTEwb4h89OwAH7NesMlGZIeUvYI30lqarv+ysHJO5lLONMvPbW/k
	 L+m+OODouZmpKLnqkqYyWS2lJWzHDuPVgw5BnqROuzoPYia5m2GCP+b2ynZl8aiNhfg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796682574;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:Autocrypt:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=/uWVGxR5A/4o3UTVllrgNobHjmNL5OwLOxBZz3ks8bQ=;
	b=C5aAJeO/q1iDoCSxtaFK+XdgAIlIaJTUEggodK/GzhD8osqCybCdgVjC/VqpxvJ2CCyQ
	 oSYJ0UpZe4a+NmXaVR84WFfiOASjMsiS9iFHUN38j1iFrctt/S76iWr5KIv3FqQU5W9hB
	 Jg3RwO1rUkgxZuZQo5MfRTEule0U5wODR+MQb7ETNPoFYGS/NDlz21ml5g6xXuJYsKO16
	 fy5sTQ5hmatVfONj3kMGArnKOmSp/SKiokF6Tywz2r1wo6cgZwl16zE1EVQ39P+pgalws
	 g++m2N20FVRyf92A92xtHVGcUdsj/wzt/xNDarjrgI4RYCzAJ1Y8/8m7A95hpXjKW1Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernkonzept.com;
	spf=pass smtp.mailfrom=kernkonzept.com;
	dkim=pass header.d=kernkonzept.com header.i=@kernkonzept.com header.a=rsa-sha256 header.s=mx1 header.b=g1wAwptl;
	arc=none smtp.remote-ip=159.69.200.6
Received: from mx.kernkonzept.com (kk1.kernkonzept.com [159.69.200.6])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 32110606A338;
	Mon,  7 Dec 2026 22:29:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 32110606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernkonzept.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernkonzept.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernkonzept.com header.i=@kernkonzept.com header.a=rsa-sha256 header.s=mx1 header.b=g1wAwptl
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=kernkonzept.com; s=mx1; h=Content-Transfer-Encoding:Content-Type:
	In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:Message-ID:
	Reply-To:Content-ID:Content-Description;
	bh=/uWVGxR5A/4o3UTVllrgNobHjmNL5OwLOxBZz3ks8bQ=; b=g1wAwptlNoI7CAMTNbcLk8W2Bd
	dDQfQpuczKFGj+WEiOI5abQBaPJWD2SP3UCc1uE5iS7jVdqXWnz8iRD54lFoAJRU89OwCubzlKtwF
	1rhwlPR1ma3N8GBjUyggTb0gjaUy26KncK3NlxMDjujDUhiCFyxI3WQXcp5J6dppXOYu5NP0wULDS
	lI7EfOPTtMUXQIyon8K/JMAZbL266ckFRotkbEz25SjjAL07tFW70H4Qfb1ofY1UGQaovrZbRbDmd
	ATZ0TOoB7SCB258woqvWtKojxc6drxHIXXXifbw3nAO2qZOKvSWgpUEq8r5yHbEXlLNOx61owi1bT
	VGuV8qiw==;
Received: from pd9fe9894.dip0.t-ipconnect.de ([217.254.152.148] helo=[192.168.2.26])
	by mx.kernkonzept.com with esmtpsa (TLS1.3:ECDHE_X25519__RSA_PSS_RSAE_SHA256__AES_128_GCM:128) (Exim 4.98.2)
	id 1xahD7-00000003FJ3-3waO;
	Mon, 07 Dec 2026 23:29:30 +0100
Message-ID: <fba8404d-d967-41b3-8b11-36a6daa0b40b@kernkonzept.com>
Date: Mon, 7 Dec 2026 23:29:27 +0100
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
Subject: Re: [REGRESSION] 6.12.119+: USB-A ports on ThinkPad T480 lose power,
 EC.PUBS power resource left off
To: Augusto Caringi <acaringi@redhat.com>
Cc: linux-acpi@vger.kernel.org, linux-usb@vger.kernel.org, rafael@kernel.org,
 mika.westerberg@linux.intel.com, sashal@kernel.org,
 regressions@lists.linux.dev, stable@vger.kernel.org
References: <20261207204041.9687-1-christian.poetzsch@kernkonzept.com>
 <20261207221953.212882-1-acaringi@redhat.com>
Content-Language: en-US
From: =?UTF-8?Q?Christian_P=C3=B6tzsch?= <christian.poetzsch@kernkonzept.com>
Autocrypt: addr=christian.poetzsch@kernkonzept.com; keydata=
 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
 T5WSo993xA==
In-Reply-To: <20261207221953.212882-1-acaringi@redhat.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit

Hi,

and there is another one on a T470: https://bugs.debian.org/cgi-bin/bugreport.cgi?bug=1156709

Thx
Christian

On 12/7/26 11:19 PM, Augusto Caringi wrote:
> On Mon, Dec 07, 2026 at 09:43:41PM +0100, Christian Pötzsch wrote:
>> since 6.12.119 the USB-A ports of my ThinkPad T480 [...] lose their 5V
>> supply. [...] Reverting these two commits on top of 6.12.121 restores
>> the 6.12.118 state:
>>
>>    5b9a6f177d60 ACPI: PM: Avoid initializing power management for absent devices
>>                 (upstream b91ad39f29ce)
>>    4c20b872f666 ACPI: scan: Stop calling acpi_bus_init_power() early
>>                 (upstream 2f4ddf2bd1ba)
> 
> We have a related report in Fedora that appears to be the same class of
> regression, but on a different subsystem and stable tree:
> 
>    https://bugzilla.redhat.com/show_bug.cgi?id=2592640
> 
> Machine:  NERPA ALOSO I342-14MB165202G (Intel Core i3-1215U, Alder Lake)
> Device:   SYNA3602:00 (Synaptics I2C HID touchpad, 36B6:C001)
> Driver:   i2c_hid_acpi + i2c_designware
> Kernel:   7.3.8-300.fc45.x86_64
> 
> The touchpad fails to probe on 3 out of 4 boots with:
> 
>    i2c_designware i2c_designware.0: controller timed out
>    i2c_hid_acpi i2c-SYNA3602:00: reading report descriptor failed
>    i2c_hid_acpi i2c-SYNA3602:00: can't add hid device: -110
> 
> The relevant power resource is \_SB_.PC00.I2C0.PXTC.  Manually
> rebinding the driver via sysfs after boot restores the touchpad until
> the next reboot.
> 
> In the 7.3.y stable tree the commit that introduced the regression is:
> 
>    29f3bb41bb31 ACPI: PM: Avoid initializing power management for
>                 absent devices
>                 [ Upstream commit b91ad39f29ce ]
> 
> One key difference from Christian's report: 2f4ddf2bd1ba ("ACPI: scan:
> Stop calling acpi_bus_init_power() early") has been in the 7.3.y tree
> since v7.3-rc2.  Kernel 7.3.6 — which carries 2f4ddf2bd1ba but not
> b91ad39f29ce — works correctly on the NERPA machine.
> 
> Happy to ask the Fedora reporter to collect the dyndbg boot log you
> requested (dyndbg="file device_pm.c +p; file glue.c +p") if that would
> help diagnose the 7.3.y case.
> 

-- 
http://www.kernkonzept.com
---

Kernkonzept GmbH.  Sitz: Dresden.  Amtsgericht Dresden, HRB 31129.
Geschäftsführer: Dr.-Ing. Michael Hohmuth

