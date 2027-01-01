Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.227.17.20
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798843158;
	b=At9PaHt5nr0uJAvmLWbP7TSW90QOuV6IaDipW5UlxSE7xeWp+ZwebzndOfELglnKRVXB
	 PQe3uAZCmXIgwlT1HVY8STwflfXRmhpm/mVA/4Ogy2O10BJ0k270Z2ov5Dbo/oMlBRKLe
	 n7r9WlcXlZTwu4/C/Y2miBENHYiNFwk8xQtt5GR1g9ZJ7R9doZzSCIYgwx0Ow7f7LPHip
	 4Fhu3GncLSPZZq6w9vlVq/9KiqtFPA+UVFBCawk+3aU0VGEVkuc9gh58VBCH+i9ypKSHK
	 7AQubZNpokHBydp2srpPgVC6Et8JDHxnjXUaKmsVDxsnsFEZKx0ZzDpmYVnzSo9aZCQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798843158;
	h=DMARC-Filter:DKIM2-Signature:Message-Instance:DKIM-Signature:
	 X-UI-Sender-Class:Received:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Provags-ID:X-Spam-Flag:
	 UI-OutboundReport;
	bh=1t3ahzemX62A4ZD25LYKuqI3Mb+3OrZSxtLOMYxYs3M=;
	b=lkNmqYeIzPd7hOuwiPUVN+PE28c+kaacTAQUpSzWTnh4/t6UJYAjpI8rp0Zs0YIfKbVp
	 SPCbMeVzQHfhgDmLRuxnzuHrheifbSOlrf9KCXl2oRRGAamsYJMX5KItYp1okzIfj7hsj
	 QKowMoZT7lY7ObYmifJRPerAHNMQNFRfrGXGU5G/B4quTXubNxP7CbvvfR6WLUFUDCywn
	 08BeEDmc45dPosNPqGDz3/D1LMn1v/MhFpaqPXqtgjuM51XHUV11OB+1tynGhbtuepRfA
	 OyRtPiHVxjsXiZZKnIjF9KwxV1/kPmj938Krw2oekHQhVwvRr1nstq0+iYWp3kfg/lQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmx.de;
	spf=pass smtp.mailfrom=gmx.de;
	dkim=pass header.d=gmx.de header.i=w_armin@gmx.de header.a=rsa-sha256 header.s=s31663417 header.b=HZ9JcFvd;
	arc=none smtp.remote-ip=212.227.17.20
Received: from mout.gmx.net (mout.gmx.net [212.227.17.20])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F2D36606A31F
	for <linux-acpi@vger.kernel.org>; Fri,  1 Jan 2027 22:39:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F2D36606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=gmx.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmx.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmx.de header.i=w_armin@gmx.de header.a=rsa-sha256 header.s=s31663417 header.b=HZ9JcFvd
DKIM2-Signature:  i=1; m=1; t=1798843154;
 mf=PFdfQXJtaW5AZ214LmRlPg==;
 rt=PGxpbnV4LWFjcGlAdmdlci5rZXJuZWwub3JnPg==;
 d=gmx.de;
 s=s31663417:rsa-sha256:iOhn+qvXGkiLT6ICyLbpNTnCYd7a
   CoPslOxMlk/bTPMbppsGPVWJuR+FYim7lgE8fI9h6BvtCmvHK+lJNrOwc1i6AQkItbzdfEP8LTk
   f2S3CcR7BhUWdE7702QhByur0D0HU9AL065BMdX68+QhrKruq/c0h0tJIImlrdBb2nFeQUiKoF9
   ZJHpID6Naf19Q9TwEIEAE6gfxF7sAiKmN5I2OsD5AGkEJTxRr1CQ8HXIv7hAyk4FnPngcfWB+8b
   6a/7SWKTUU94c2lUlAcMS1A0NfpfzWsLPR8yuOaTgVBU/vdVHlDq28dgvlc7SEXQHMsT+jXQpaL
   g89TWs2KJutp2w==;
Message-Instance:  m=1;
 h=sha256:
   NqI4lAlqCZkgZHY1kCQTdEPCB/DVDqM4f6bCmfcvQwE=:
   UahNPaWDngBp80mLFv1s027c+46Ts9nz/tx5ha73nXw=,
  sha512:
   Dt1ELFdq63rjqrW2chy6FRmuGxnm5C/EVsBjNCoBgXUZ6lKFmKgVRB5FHtssSPkUuUDm2poTEubWLbTZm9URHw==:
   qDS948pgSoNbc++/IOYcOZtkqYIxkRF/fEe8QuTXcEGGIZByd8zMcL4Hdtx8Z9kgVRE1R5jtsde66bhA/tYsxQ==;
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmx.de;
	s=s31663417; t=1798843140; x=1799447940; i=w_armin@gmx.de;
	bh=1t3ahzemX62A4ZD25LYKuqI3Mb+3OrZSxtLOMYxYs3M=;
	h=X-UI-Sender-Class:Message-ID:Date:MIME-Version:Subject:To:Cc:
	 References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:cc:content-transfer-encoding:
	 content-type:date:from:message-id:mime-version:reply-to:subject:
	 to;
	b=HZ9JcFvdEUqNEASxtqPe/mzr10kkO3kgjod6QRiVShrzn/1d8VCGEtH7JWVf/JVL
	 +Qt+Lb+gaPAXSzCA2fFEoW7/8+gXM+C6pmPjC4YD4sKbIqHME3/634h61zXCv/Vne
	 ElBCt8UE75KiUR99nM8bEUpRgig0vVCXYCFTHLXNuKWmVp3RiNKloiB4wl2JEE9GR
	 pEqpkR1q4dpV9eZd8jy7mJk+0IIQmvXnPzd2WEoC+HBsTH735B8tOvrYowPV7/2KZ
	 M8lTJL2gVKqkt6KbumbvNU81t3bM4kKwbMuFXRnj7W1I3ocVgzZu0/18qA2dK12vI
	 DEF/Mv5BKpuf9qjJPA==
X-UI-Sender-Class: 724b4f7f-cbec-4199-ad4e-598c01a50d3a
Received: from client.hidden.invalid by mail.gmx.net (mrgmx104
 [212.227.17.168]) with ESMTPSA (Nemesis) id 1MirjY-1yFoqF0DI4-00nP7g; Fri, 01
 Jan 2027 23:38:59 +0100
Message-ID: <8d3df016-0e92-47f1-ad29-13069c1145df@gmx.de>
Date: Fri, 1 Jan 2027 23:38:57 +0100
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
To: Michael Kobler <office@macfixer.at>
Cc: rafael@kernel.org, Len Brown <lenb@kernel.org>,
 linux-acpi@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261226131418.12050-1-office@macfixer.at>
 <20270101121141.48406-1-office@macfixer.at>
Content-Language: en-US
From: Armin Wolf <W_Armin@gmx.de>
In-Reply-To: <20270101121141.48406-1-office@macfixer.at>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Provags-ID: V03:K1:BoLMSrnHrNFqG+ZR0oW5BZq5wW+AE4khVTkaMuTGRYOnc5pcjOd
 l2PBtKKnfAuuF4qRrHfnSFLG7sYz13zQVkzx0UUOl9DRB+hRs6ic1He/tv0k4w8zc+Ml3hj
 2I8cmaH1QW+t+s+5lPVJSDDkI34aSMnvOUoBP3cyWuuarHiW1ZDAJfoRtax3PIEGe0LPhUs
 9jZ2D5mlPf97QZCu3p7aA==
X-Spam-Flag: NO
UI-OutboundReport: notjunk:1;M01:P0:/iKV1q2jTUg=;nKShIiqIHiPw+xBYxR4DJqQfYJs
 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

Am 01.01.27 um 13:11 schrieb Michael Kobler:

> Hi Armin,
>
> (Sent again as plain text, because the mailing lists rejected my first
> copy. Sorry for the duplicate.)
>
>> Please check if replacing smb_hc_write(hc, ACPI_SMB_STATUS, status.raw)
>> with smb_hc_write(hc, ACPI_SMB_STATUS, 0x00) inside smbus_alarm() fixes
>> the issue.
> It does. Thank you!
>
> I tested this today on the MacBook4,1 (kernel 7.0.0-56) with a module
> that can switch between both values at runtime. It also has my patch 1,
> so that the old value can be measured without blocked workers. Idle, 8
> seconds for each step, in this order:
>
>    value  charger    SMB_STS  alarms  EC GPEs
>    0x80   plugged    0xc0     1265    36760
>    0x80   unplugged  0xc0     1272    36606
>    0x80   plugged    0xc0     1272    36449
>    0x00   plugged    0x80     0       0
>    0x00   unplugged  0x80     0       0
>    0x00   plugged    0x80     0       0
>
> The loop stopped as soon as I switched to 0x00. After that, each charger
> change raised only one or two alarms.
>
> I also tested the 7.0 driver without my patches, with only the write
> changed to 0x00. It was idle as well (0 alarms and 0 GPEs in 10
> seconds), alarms still arrived when I plugged and unplugged the charger,
> and no kec_query worker was blocked.
>
> One more detail: when I booted on battery, the machine was quiet even
> with the old value. The loop seems to start with the first real alarm,
> for example a charger change, because ALARM then stays set.
>
> So I would drop both of my patches and send a v2 with only your change.
> smbus_alarm() would still take hc->lock in EC query context, but with
> only a few alarms that did not cause any problem here. If you would
> still like to have patch 1 as well, please tell me.

Hi,

i would prefer if we drop the locking rework for now.

> Is it OK for you if I add this tag to v2?
>
>    Suggested-by: Armin Wolf <W_Armin@gmx.de>

Sure, please also add:

Fixes: 09f1fb41ad45 ("ACPI: SBS: Reset alarm bit")

Thanks,
Armin Wolf

>
> As before, an AI assistant (Claude) helped me with the test, the
> analysis and this mail.
>
> Thanks,
> Michael
