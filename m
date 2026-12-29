Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.227.15.15
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798509123;
	b=fogSvAtV9GbTIoB5G0x0ehA7h43ByQ8GqoWxyjoR+H+R77iCylDYgeadt7bMgEQVDjJQ
	 Wui6IDtKO6tJLOJhZYJOTmKnsnlbfybfdjlqBFSiyJA7xnqITS2az8majTBYNCybGFNDx
	 FuvcznYggiMJEPvg4PR/J+BGEPsqzmah11SQ+TkSl1WOvc08msMQQEZku646e/aPEqEvL
	 Xzabjy6wpGQNrj/2hI3ImygIQ5k1gDgm34O+DhBAiPfJgvRGUbQFdACtjK8kUAmFF5y20
	 GEj7JmbB92stmXuiyeEj0OTrRklWK7M1FwFnFnLhI70b9vqAXWdw2YQq9goef9PmYgw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798509123;
	h=DMARC-Filter:DKIM2-Signature:Message-Instance:DKIM-Signature:
	 X-UI-Sender-Class:Received:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Provags-ID:X-Spam-Flag:
	 UI-OutboundReport;
	bh=whHley2Rulnm9+wTTqDRATAwUWMYp7Gt3aVEqI3UUQg=;
	b=UcdUMX1MascTPZYAhnSQIbNc5NPPtvvfwKB48YXIQD2o9Q0yOgghr4KgKaOJSQMsulY0
	 NCvOxShsGijNcI0TbqJiycVyjNptO9vRfEHefPGSdhqGgx/yX91qFCnjsA/geJqIGloX1
	 HV8OhrfjzlN65xYNv24i8HrnrADMycOBeo15y+2C4DOH9SAA/B3SaYRUKFPjKMZIPFn9S
	 clRTJ/HYOTfzkgtEbhGO17UPSiYp/4n+Bu8LCGKZViZZ21n8vMKvL8v3RI300kNcw30z5
	 3RSMVJW8RREkBAA+rI0cocap9H331kj1/FEL/vROpF8bVRahFvEP2OvoNmKbkkwfLXw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmx.de;
	spf=pass smtp.mailfrom=gmx.de;
	dkim=pass header.d=gmx.de header.i=w_armin@gmx.de header.a=rsa-sha256 header.s=s31663417 header.b=GbUh7wd6;
	arc=none smtp.remote-ip=212.227.15.15
Received: from mout.gmx.net (mout.gmx.net [212.227.15.15])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7BEDD606A682
	for <linux-acpi@vger.kernel.org>; Tue, 29 Dec 2026 01:52:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7BEDD606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=gmx.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmx.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmx.de header.i=w_armin@gmx.de header.a=rsa-sha256 header.s=s31663417 header.b=GbUh7wd6
DKIM2-Signature:  i=1; m=1; t=1798509120;
 mf=PFdfQXJtaW5AZ214LmRlPg==;
 rt=PGxpbnV4LWFjcGlAdmdlci5rZXJuZWwub3JnPg==;
 d=gmx.de;
 s=s31663417:rsa-sha256:Qk5IgRK9MlyPl8FVCKjlE6U2fqmo
   /N7cqNZVCOsoYKOi1VVlVCJ+9viOYw4kXkOGfpJv3BHWe+JwPAxwuZM3j4Lr1ueHhWx+vTk+vue
   6J1kxiZc27Y3DLhTpLDfX+3j3PopU7/1ObjlbvGifpvgrzPz4+I+HYCnTtgzh9YvnNHdnX/08tF
   JVJNHIwTji8J8GUn4w8kMUew/jXSCQmzIEF/dNg2neEKL11Dzzb8mB98vbCpbN6il436kuoxLoB
   YCmTA85sWMHy4qySIY6HaQttlBJjeYGqgsJWBvo5NTdjxpFsJV4/Tqt2xZ/UntBoPKOV4/BjBh0
   1+GUFkXOzVbpxw==;
Message-Instance:  m=1;
 h=sha256:
   9c8kHRdfV+kjw68fxi2/QwQD2JdvnLMjkeJ7dmdjQ4g=:
   iI3ieqalmXrbOcKO+lImuv3F7R632Xl4+dAU4A7wfO4=,
  sha512:
   bpmTJPrXyf8RxRE7e7kR2TwzzNhkoGIzJ975QcIEQzkcFAcIIDznZ9SachIP8lU1v1jYiBq7u3jaFI6mGpEG0g==:
   B+ILNj4mbX+cDb+cUXZzPn+SXRpNRCMuGhfeW4tFscM5hSCpcGD3qXXO0Wo++5WFcEuTErwe/2xCyJAYNwu4yA==;
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmx.de;
	s=s31663417; t=1798509120; x=1799113920; i=w_armin@gmx.de;
	bh=whHley2Rulnm9+wTTqDRATAwUWMYp7Gt3aVEqI3UUQg=;
	h=X-UI-Sender-Class:Message-ID:Date:MIME-Version:Subject:To:Cc:
	 References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:cc:content-transfer-encoding:
	 content-type:date:from:message-id:mime-version:reply-to:subject:
	 to;
	b=GbUh7wd63W9O0q4v2aC3VQ9oOBXWvKak8UTqfaau2S94yFMUR1sV+6U9SVRaRAF2
	 WQ2dBCosAv97kWMZHDCN7K4OZ1FTRVWXKl5tOsZb8WYtPrK8djZJRi+HrMWbBVYUs
	 4QX8RcFIzGMyRDjV9bWyPo0yOHtqUdSamgz0VXl4710cnbvPcpSGMb7fDKkYZMYqi
	 sK7io/04BmPhP6ksk1Ap1E/JsGp5fSvKv3mQoiWHw8kJHvR9Jkwy5SSUEahycsmaL
	 zkR+YLnaR8aZIIAp+UajupPauZ+pW/KZ+wjTNtMQP28J1XeraMBJbBOWa7nNrH6fm
	 lY7b5Ftl/vmbV2je7g==
X-UI-Sender-Class: 724b4f7f-cbec-4199-ad4e-598c01a50d3a
Received: from client.hidden.invalid by mail.gmx.net (mrgmx005
 [212.227.17.190]) with ESMTPSA (Nemesis) id 1Md6Mj-1yGrz910Mt-00bUKF; Tue, 29
 Dec 2026 02:52:00 +0100
Message-ID: <fc3e226b-fb2a-4030-abed-607081a1e85f@gmx.de>
Date: Tue, 29 Dec 2026 02:51:59 +0100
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
Subject: Re: [PATCH 0/2] ACPI: SBSHC: Fix stalled battery updates on
 MacBook4,1
To: Michael Kobler <office@macfixer.at>, rafael@kernel.org,
 linux-acpi@vger.kernel.org
Cc: Len Brown <lenb@kernel.org>, linux-kernel@vger.kernel.org
References: <20261226131418.12050-1-office@macfixer.at>
Content-Language: en-US
From: Armin Wolf <W_Armin@gmx.de>
In-Reply-To: <20261226131418.12050-1-office@macfixer.at>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: quoted-printable
X-Provags-ID: V03:K1:sQClOJXRQlHo9sqpsh0xNNMPiZTnmZF26m7mgEoF1e5tR+Blzgu
 2Qfsrd2QxPm/6pHMXa6UeWRCHltwZoa//4PX3q5B9SdDi0QbKXjypPLy5a9Qsmb42CZuAAu
 P7sIhgjS/qLdfjRVExwZMiD0RpjkWq92exkUN1VIlHJwyrHfsUDfQ75o5g1TFVW0mIvR8HS
 sSKYdOfZsBUGvsF9SqpAQ==
X-Spam-Flag: NO
UI-OutboundReport: notjunk:1;M01:P0:sUdIR/dAjPM=;kFzrkJvDHhrxwWVdqkFLkdt5hD6
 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

Am 26.12.26 um 14:14 schrieb Michael Kobler:
> On a MacBook4,1 (early 2008) the smart battery behind the EC raises
> SMBus alarms continuously. Because smbus_alarm() takes hc->lock in EC
> query context while acpi_smbus_transaction() holds that lock waiting
> for a completion notify that is delivered through the same query
> handler, the kec_query workqueue fills up with blocked workers. Every
> transaction then times out, battery values in sysfs freeze and the
> load keeps rising.
>=20
> Patch 1 makes the query handler non-blocking by moving alarm handling
> to a work item. Patch 2 rate limits the resulting SBS callbacks to one
> every 2 seconds, because on this machine each re-read of the batteries
> triggers new alarms (about 4600 GPE/s without it, about 31/s with it).

Hi,

looking at the code it seems that the SBS battery manager is ignored on
x86 apple machines, so the alarm handler should only access the charger=20
(see acpi_sbs_probe). I suspect that the DMI check behind this is=20
somehow broken on your machine, can you share the output of dmidecode?

Thanks,
Armin Wolf

> Testing: an equivalent out-of-tree build of this driver (same logic,
> built via DKMS) was tested on a real MacBook4,1 with distribution
> kernels 6.14 and 7.0, on battery and with the adapter plugged in and
> unplugged; numbers are in the changelogs. These mainline patches were
> build-tested only (x86_64 defconfig plus ACPI_SBS=3Dm, W=3D1, no warning=
s)
> and pass checkpatch --strict. They have not been booted on the
> hardware in this exact form. Other SBS machines were not tested.
>=20
> Tools: the analysis, both patches and these changelogs were written
> with the help of an AI coding assistant (Claude, model
> claude-opus-5-5), working from measurements on the machine
> (/proc/interrupts, D-state kworkers, power_supply sysfs values). I
> reviewed the result and take responsibility for it.
>=20
> Michael Kobler (2):
>    ACPI: SBSHC: Do not block EC query workers in smbus_alarm()
>    ACPI: SBSHC: Rate limit alarm callbacks
>=20
>   drivers/acpi/sbshc.c | 86 +++++++++++++++++++++++++++++++++++++-------
>   1 file changed, 73 insertions(+), 13 deletions(-)
>=20

