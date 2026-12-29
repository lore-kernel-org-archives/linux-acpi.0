Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.11.48.67
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798569304;
	b=kA+kAjl4BDWVe6sR/xgBcyCbIyrvlJ3SqwwgKn2qwTK1zJIQ4dS570m2uIVQX51GIxuM
	 7D0zQ8bqGj5aAesS8FlBOfbo1N2SyJWRwLHkhswt0ZI7Qigvfe0th5wXPZrDD6LrrFXyN
	 lsGbUrVtW6MG822LCoQvzebH82P3OMGCblw8nIJ1cjBVs64GQ+t+EtBdUeJiI1W9xTTpN
	 SsqGEoo/mTz2TrSlLPkC1EMe0VpXOcig6QEyXYQlx+kWhjxoqFPTmYdT6DiuZFG4/PA8q
	 mu58AWHAKOwwEMDv/CnjsvSdBfX2EiPA7yxbWNwkaQWsnqTGhs+j1SgvzlzIPhbKbIg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798569304;
	h=DMARC-Filter:DKIM-Signature:Content-Type:Mime-Version:Subject:From:
	 In-Reply-To:Date:Cc:Content-Transfer-Encoding:Message-Id:References:
	 To;
	bh=Q/1E7RdwYsahPK4bRQZewwXEInZgnLGKPKK8l/SfbtU=;
	b=Anu9qQ6PllC7tXLkQYuEgPXhorucZNNQ1F+xI/Gq7ruzwmSsOC3N5rrs/33UjMkwpUf6
	 rcS0C920Di5XqjsJIm4vAQBRqtsiwX6Qi+7raRUc22yTidHfNl3BZHhWxzXJWvC5JODi7
	 v6c1/Wsk81GQqhM0gJUH2d6X//T6z8BSCQ7APBzt05+s2Ga9cPMft15nisdQfMRvpHdkX
	 7R11qS8AXGwHhUZ2rqwuxxTp39wSFXCFG49F0hB6AgY9zky/fN+47SCrLSGllCaAgImiC
	 2VoYWU+bDXLVi1AKsiOnYtw7nFHZvg8f4ai8WayC9JcZA6x6FnU8qJk7dOtdAxMr7PA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=ascendpretty.com;
	spf=pass smtp.mailfrom=ascendpretty.com;
	dkim=pass header.d=ascendpretty.com header.i=@ascendpretty.com header.a=rsa-sha256 header.s=manitu-webhosting header.b=B410rRw9;
	arc=none smtp.remote-ip=217.11.48.67
Received: from mailproxy03.manitu.net (mailproxy03.manitu.net [217.11.48.67])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6CAC1606A31F;
	Tue, 29 Dec 2026 18:35:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6CAC1606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=ascendpretty.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ascendpretty.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ascendpretty.com header.i=@ascendpretty.com header.a=rsa-sha256 header.s=manitu-webhosting header.b=B410rRw9
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ascendpretty.com;
	s=manitu-webhosting; t=1798569294;
	bh=Q/1E7RdwYsahPK4bRQZewwXEInZgnLGKPKK8l/SfbtU=;
	h=Subject:From:In-Reply-To:Date:Cc:References:To;
	b=B410rRw995nQura3dx4/LXRKuuDYNzJeUHncQWcYp2JvkOI2oLYZRTzzGFTw67QCl
	 vcfor67iP5AqQmSqCL1P9Km4+w3f8nkztQZG1sLnU5EWY7ei6Qh4j2pSYtHlo9GX39
	 8GMba7XP//a8KrF5UMDgK38BCjdby/Suw6Z5t6iGIueeFDbvo34q1fSsHceOzdWWmx
	 kewX51pVBno8tPUtoRY0vxaVwm6luZPHXM1R06QRZ+O9JRToyhWp74p6NUI4gymUQw
	 6Y/ebulDmCi6KIBTsqJtR4yiIMIHbAu+tOXPF+ZwRgimn3agNMHdXpu2A+aXUwJx7U
	 3R0LvmK5+at7w==
Content-Type: text/plain;
	charset=us-ascii
X-Mailing-List: linux-acpi@vger.kernel.org
List-Id: <linux-acpi.vger.kernel.org>
List-Post: <mailto:linux-acpi@vger.kernel.org>
List-Help: <mailto:linux-acpi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-acpi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-acpi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-acpi+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0 (Mac OS X Mail 16.0 \(3901.300.60.1.1\))
Subject: Re: [PATCH 0/2] ACPI: SBSHC: Fix stalled battery updates on
 MacBook4,1
From: Michael Kobler <hello@ascendpretty.com>
In-Reply-To: <55c925e0-6163-4afc-998d-f30ecdc01569@gmx.de>
Date: Tue, 29 Dec 2026 19:34:41 +0100
Cc: Michael Kobler <office@macfixer.at>,
 rafael@kernel.org,
 linux-acpi@vger.kernel.org,
 Len Brown <lenb@kernel.org>,
 linux-kernel@vger.kernel.org
Content-Transfer-Encoding: quoted-printable
Message-Id: <8E536113-371A-45DC-9DB3-9113A1212B2E@ascendpretty.com>
References: <fc3e226b-fb2a-4030-abed-607081a1e85f@gmx.de>
 <BE7E2161-BA8A-41F5-AC2F-A48119DC20BD@macfixer.at>
 <55c925e0-6163-4afc-998d-f30ecdc01569@gmx.de>
To: Armin Wolf <W_Armin@gmx.de>

Hi Armin,

> it seems to me that the embedded controller somehow refuses to clear
> the ALARM status flag

That fits the trace I took this morning. After the driver writes 0x80 to
SMB_STS, the next read about 1 ms later returns 0xc0 again. I see this
42 times in the trace without another completion notify in between. I
have not seen a single status read with the ALARM bit cleared.

> Please check if replacing smb_hc_write(hc, ACPI_SMB_STATUS, =
status.raw)
> with smb_hc_write(hc, ACPI_SMB_STATUS, 0x00) inside smbus_alarm() =
fixes
> the issue.

I will. I don't have access to the machine right now, but the test is
prepared: the old value against 0x00, both with patch 1 and with the
otherwise unmodified driver, plus plugging and unplugging the charger. I
will report back with the results.

If it works, I will drop the rate limit and send your fix in v2 instead,
with a Suggested-by tag for you if that is OK.

As before, an AI assistant (Claude) helped me with the analysis and with
this mail.

Thanks,
Michael

> Am 29.12.2026 um 15:35 schrieb Armin Wolf <W_Armin@gmx.de>:
>=20
> Am 29.12.26 um 11:07 schrieb Michael Kobler:
>> Hi Armin,
>> thanks for looking at this. You are right about the alarm handler, =
and
>> your question led me to the actual cause.
>>> I suspect that the DMI check behind this is somehow broken on your
>>> machine, can you share the output of dmidecode?
>> The DMI check is fine. =46rom dmidecode (serial numbers and UUID =
removed):
>>   BIOS Information
>>           Vendor: Apple Inc.
>>           Version:     MB41.88Z.00C1.B00.0802091535
>>           Release Date: 02/09/08
>>   System Information
>>           Manufacturer: Apple Inc.
>>           Product Name: MacBook4,1
>>           Version: 1.0
>>           Family: MacBook
>>   Base Board Information
>>           Manufacturer: Apple Inc.
>>           Product Name: Mac-F22788A9
>>           Version: PVT
>> So the manager is ignored and acpi_sbs_callback() only reads the =
charger
>> status. My description in the cover letter and in patch 2 was wrong: =
the
>> callback does not re-read the battery, and the battery does not raise
>> alarms on its own.
>> I traced the driver on the machine today (7.0, my out-of-tree build =
with
>> both changes, on battery). Practically every SMBus transaction =
completes
>> with the alarm bit set as well: SMB_STS reads 0xc0, and the alarm
>> address register reads 0x14, which is the manager (0x0a). In 30 =
seconds
>> of idle there were 29 SMBus reads and 29 alarms. A typical sequence:
>>   0.4451  acpi_smbus_read, address 0x09, command 0x13 (callback)
>>   0.4494  smbus_alarm: SMB_STS =3D 0xc0
>>   0.4509  alarm work: alarm address =3D 0x14
>>   2.4919  acpi_smbus_read, address 0x09, command 0x13 (callback)
>>   2.4965  smbus_alarm: SMB_STS =3D 0xc0
>>   ...
>> So the callback feeds itself: it reads the charger status, that read
>> raises a manager alarm, and the alarm triggers the next callback. The
>> 2 second gap is only there because of the rate limit in patch 2. With
>> patch 1 alone I measured about 4600 GPEs/s.
>> Since the manager is ignored on Apple machines anyway, it may be =
better
>> to also ignore alarms from the manager address there, instead of the
>> rate limit. I have not tested that yet. I would first check that
>> plugging in the charger is not reported through the same address. =
Would
>> you prefer that approach for v2?
>> Patch 1 is still needed in my opinion. With the unpatched 7.0 driver =
I
>> saw 29 kec_query workers blocked in smbus_alarm() on hc->lock, while
>> acpi_smbus_transaction() holds that lock and waits for a completion =
that
>> arrives through the same workqueue.
>> As with the patches, an AI assistant (Claude) helped me with the
>> analysis and with this mail.
>> Thanks,
>> Michael
>=20
> Actually i think that ignoring the SBS manager address will not help, =
because it seems to me that the embedded controller somehow refuses to =
clear the ALARM status flag in the SBS_STS register. This means that =
once we receive a single SMBus alarm, the status bit will remain set, =
causing the driver to think that a new SMBus alarm has been received =
every time the alarm callback is executed.
>=20
> Said callback is also executed when a SMBus transaction completes, so
> each SMBus transaction will get confused by the stuck ALARM status =
bit.
>=20
> I checked the ACPI spec and found something interesting:
>=20
> "OSPM must ensure that the ALARM bit is cleared after it has been =
serviced by writing '00' to the SMB_STS register."
>=20
> Currently the sbshc driver violates this requirement by only clearing
> the ALARM bit inside SBS_STS instead of clearing all bits. Maybe the
> embedded controller ignores all writes to SMB_STS unless the new value =
is 0x00?
>=20
> Please check if replacing smb_hc_write(hc, ACPI_SMB_STATUS, =
status.raw)
> with smb_hc_write(hc, ACPI_SMB_STATUS, 0x00) inside smbus_alarm() =
fixes
> the issue.
>=20
> Thanks,
> Armin Wolf

