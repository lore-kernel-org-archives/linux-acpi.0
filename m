Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.227.17.22
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798844711;
	b=0+GdwuhMeRlgQDaoggmZGJGKjWXLNX2e5XL3fa/nko05EwB7CxK/mUL1591J53tWr6oC
	 AGuFi6vHAObpxxUHb4mr6EfZ6dyThKedDyk/6PkwXXO1bt7bOXQevCKYO12gPxve2Yg6o
	 wDBYq/iYPNrHmB5PRN1LCrtJO67xULgvPcaa65mVmyjIpUmHF/bSahao1DPN8YUrgDhDm
	 5HAQI/CWyWqlxC6Z/emb/1eDXPw1P9A6sR09qcYmOEaR0Ai5lZTKpIX7dnR+pDKslpUw9
	 kqFK4yuB5UJz9bAzcjJloZ3lv3aeaWjFYBMywpZB0jMKFTsdke+yYYx72uBCEvPsTYw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798844711;
	h=DMARC-Filter:DKIM2-Signature:Message-Instance:DKIM-Signature:
	 X-UI-Sender-Class:Received:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Provags-ID:X-Spam-Flag:
	 UI-OutboundReport;
	bh=uANy1sv7aTzW9WjUaVRrBmq65fv78IqWMNbmvtTwTBg=;
	b=w8kuBS26oPhxyPPJ4ywgC50OUfdLsC3q+QRSgd3K5DvF3CeaMFhM3FtgSqSTYuGdZqfh
	 x2X5sYXh0ojuryASgE+CO/xvjXxiLHOhsgG2AyYpaiyG5qsb95LFd6QyaK8RJkrwjAGqZ
	 7M2zQ2oOSjYfbN9od16UsPQd8RLFxUbgMt0tOC+stdJp+qzPKMZCqePQDhyuqN8y4kpYm
	 K1YVXze8W+QLroFxqD7kVYOTNdqT6WpfS83W/4TC57fz84aK7EhZwY1ifOLh4kjTrRwj5
	 mEH1KiH89yhCIkMLj22wuoar9eXl00EN7Ncixh2fb3nzevRwLfkLkh+11vhFFIMEScA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmx.de;
	spf=pass smtp.mailfrom=gmx.de;
	dkim=pass header.d=gmx.de header.i=w_armin@gmx.de header.a=rsa-sha256 header.s=s31663417 header.b=tRYnyM2x;
	arc=none smtp.remote-ip=212.227.17.22
Received: from mout.gmx.net (mout.gmx.net [212.227.17.22])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 300B9606A31F
	for <linux-acpi@vger.kernel.org>; Fri,  1 Jan 2027 23:05:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 300B9606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=gmx.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmx.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmx.de header.i=w_armin@gmx.de header.a=rsa-sha256 header.s=s31663417 header.b=tRYnyM2x
DKIM2-Signature:  i=1; m=1; t=1798844708;
 mf=PFdfQXJtaW5AZ214LmRlPg==;
 rt=PGxpbnV4LWFjcGlAdmdlci5rZXJuZWwub3JnPg==;
 d=gmx.de;
 s=s31663417:rsa-sha256:C0ZURtWiEMBntPH+1We+RfWoXP4P
   MMlTdiBkgFlCfk7fhqY9yrs5v+JgLG3SYptYBl8ykb+0fnxnBdCvpOLCNKZ9okUAu4oueby5mV5
   XD5wRfWjobIdhPNYXc08Jk3LqvK+WPOqZik2ryncOTAE/I4vyxNR2y7u1oA1I07WQTqXC+REVMO
   w0nWJwsWjGyReXpe7JVMJD8N/LPlsvVDaygMa/gPkAixHrMTndD8Oww9COEs/q5ojHAacURlsn1
   LoiAS3lvfC6iOO1w3t2H3IskvbP6DM3PlhX5W/j45+DEpobGHsx8rYHNLYBVGdlI06PIeyNhsqP
   jCRLH2FzAPAaAQ==;
Message-Instance:  m=1;
 h=sha256:
   ZHJL77FnhBKjDnQURI7DrCVzejnz5oBT9/AwyS0i1/4=:
   GsJFuMWOFe0OVl88YozFWOSG9HJVunLj2JLsc/+3Amc=,
  sha512:
   z+2MvAtg8OzXy9sz9Wia3CdC//bO5oABhCZAm6jWJ7ktLB7GkWjABU+WOG39egGy2Qqs6EqwBO6OyA9WmUCTrA==:
   j3WUj5IThGwbP3byVkLxjS9XisxAgBHRC8RGFU/mEHBImn9FI8t/qMAJU6Lmhdhy81ya+4ZQclXzBnaSQBFkwA==;
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmx.de;
	s=s31663417; t=1798844695; x=1799449495; i=w_armin@gmx.de;
	bh=uANy1sv7aTzW9WjUaVRrBmq65fv78IqWMNbmvtTwTBg=;
	h=X-UI-Sender-Class:Message-ID:Date:MIME-Version:Subject:To:Cc:
	 References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:cc:content-transfer-encoding:
	 content-type:date:from:message-id:mime-version:reply-to:subject:
	 to;
	b=tRYnyM2xXP2Eg91HcPz+7CXRtF9OktsTpsvNXnZfxSjIvS2FF7s+HNUovULIehNo
	 ZiIvcMYskZoFoE5U1N7T0vdGX8FJATe80IbllpLaFSkA9AlxWxNs9pn/y/uYmCmdT
	 c30D/DBOqKk76CoUmevE6d6TNAwb9KX5ABQkfwn8avsN+RZS8OibwmRdGiheNABCm
	 zPOJaB5UxZWW/f/xItBcD0QSgp9miGsMvY/n/swWqZjLia0GrbtccmoIQ0egt6I9e
	 OmWejVNTQnZvUjgTXDSdvQDsWwxLKpKbfKt0VNYv8ME7GurRPWeaaQuoWOz3sFe5Q
	 JbaHUxwFndcYcscvpw==
X-UI-Sender-Class: 724b4f7f-cbec-4199-ad4e-598c01a50d3a
Received: from client.hidden.invalid by mail.gmx.net (mrgmx104
 [212.227.17.168]) with ESMTPSA (Nemesis) id 1N2Dx8-1yRP3L2Wxq-00tSVG; Sat, 02
 Jan 2027 00:04:53 +0100
Message-ID: <cf920653-afff-41ed-b4c3-bee8e7e32d79@gmx.de>
Date: Sat, 2 Jan 2027 00:04:52 +0100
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
Subject: Re: [PATCH v2] ACPI: SBSHC: Write 0x00 to SMB_STS to clear alarms
To: Michael Kobler <office@macfixer.at>, rafael@kernel.org,
 linux-acpi@vger.kernel.org
Cc: Len Brown <lenb@kernel.org>, linux-kernel@vger.kernel.org
References: <20270101230051.20482-1-office@macfixer.at>
Content-Language: en-US
From: Armin Wolf <W_Armin@gmx.de>
In-Reply-To: <20270101230051.20482-1-office@macfixer.at>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Provags-ID: V03:K1:GIDygxzjU0XBG+kGt701wPJ+wDC6Xyi/b7vnNseLmn8VHWboKRG
 S9hxax3pTff2DiMrmtXgpnaK7mBl9YTRRvvoy+IqLFDaRMYf/5bQ2RKGRSiYudbDV7XoNlA
 8LlZ+riB1+DL3RJGGnWjedI4wRlDzNqflXJjMpeG1Gm4eaMjHiNDwz7+dg38STDPTOOmX9Y
 5sEx+A8Hh+gp5j/UUZcjQ==
X-Spam-Flag: NO
UI-OutboundReport: notjunk:1;M01:P0:X9nXHcVtnwo=;YEfFiGBlQWyK8+F8egGg2r8+mAU
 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

Am 02.01.27 um 00:00 schrieb Michael Kobler:

> smbus_alarm() acknowledges an SMBus alarm by writing back the status
> value it has just read, with only the ALARM bit cleared. On a MacBook4,1
> (early 2008) this writes 0x80 (DONE) and the embedded controller ignores
> it: the next read returns 0xc0 (DONE and ALARM) again. The ACPI
> specification says that the ALARM bit is cleared by writing 0x00 to the
> SMB_STS register.
>
> With ALARM stuck, every completed transaction also looks like a new
> alarm. The alarm callback in the SBS driver then reads the charger
> status, which is another transaction, so the driver keeps itself busy
> forever. As smbus_alarm() also waits for hc->lock in EC query context,
> the EC query workqueue fills up with blocked workers. Transactions time
> out, the battery values in sysfs freeze and the load keeps rising.
>
> Write 0x00 instead. Measured on the MacBook4,1 with kernel 7.0, using a
> test module that can switch between both values at runtime (this module
> also handled alarms in a work item, so that the old value could be
> measured without blocked workers):
>
>    value written   SMB_STS   alarms/s   EC GPEs/s (idle)
>    0x80            0xc0      about 158  about 4600
>    0x00            0x80      0          0
>
> The loop stopped as soon as the value was switched. With the otherwise
> unmodified 7.0 driver and 0x00, alarms from plugging and unplugging the
> charger still arrive and no worker was blocked.

Reviewed-by: Armin Wolf <W_Armin@gmx.de>

> Fixes: 09f1fb41ad45 ("ACPI: SBS: Reset alarm bit")
> Suggested-by: Armin Wolf <W_Armin@gmx.de>
> Assisted-by: Claude:claude-opus-5-6
> Signed-off-by: Michael Kobler <office@macfixer.at>
> ---
> Changes in v2:
> - Write 0x00 to SMB_STS instead of only clearing the ALARM bit, as
>    suggested by Armin Wolf. This fixes the root cause.
> - Drop both v1 patches (alarm handling in a work item, rate limit).
> - Correct the description: the alarm callback only reads the charger
>    status on this machine, and the battery does not raise alarms on its
>    own.
>
> v1: https://lore.kernel.org/all/20261226131418.12050-1-office@macfixer.at/
>
> The measurements used out-of-tree builds of the 7.0 driver on the
> MacBook4,1. This mainline patch makes the same change, but was only
> build-tested (x86_64, W=1) and not booted there. Other SBS machines were
> not tested. An AI assistant (Claude) helped with the analysis, the patch
> and this text.
>
>   drivers/acpi/sbshc.c | 7 +++++--
>   1 file changed, 5 insertions(+), 2 deletions(-)
>
> diff --git a/drivers/acpi/sbshc.c b/drivers/acpi/sbshc.c
> index ac628212c048..fb37371a9526 100644
> --- a/drivers/acpi/sbshc.c
> +++ b/drivers/acpi/sbshc.c
> @@ -221,8 +221,11 @@ static int smbus_alarm(void *context)
>   		return 0;
>   	mutex_lock(&hc->lock);
>   	smb_hc_read(hc, ACPI_SMB_ALARM_ADDRESS, &address);
> -	status.fields.alarm = 0;
> -	smb_hc_write(hc, ACPI_SMB_STATUS, status.raw);
> +	/*
> +	 * The ACPI specification requires writing 0x00 to clear the alarm.
> +	 * Some ECs ignore writes that only have the ALARM bit cleared.
> +	 */
> +	smb_hc_write(hc, ACPI_SMB_STATUS, 0x00);
>   	/* We are only interested in events coming from known devices */
>   	switch (address >> 1) {
>   		case ACPI_SBS_CHARGER:
>
> base-commit: a79543c10b2022bbe6bc557a4c2f945f3b959e9e
