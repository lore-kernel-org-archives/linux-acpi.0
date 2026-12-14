Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797267254;
	b=jYEoddSDrKaFlcsZ5yxTBYBZTkd8K9mlSZTa0LQVkOf5zuCEg7AQ/v0sv+7wdCdLCRIx
	 u4gEWezLtvO4yqziqahQkHK3rHOSW3xrGof01aFp/ugQveXcgwKC3nFLeFsv2B4XSgKI5
	 nY1LO5qi5VLIJfDCI/YTifmyS7r+Zo3zknYmnUOZ1GLaRNgPeltCh8EFby/EDt8NLGeMR
	 rNXcbOj/3t/RgGLPNM7DqalgbcR00mbHBzOPXO2HvbPeefemIxQW1+dp1Bn95LmT0ilTm
	 Fo/+v87GKnIPoC/HcX9Z75HHzQHOVOa1Ilb89JonIGHdQfx2cqlXlVAoG5Lh6NZ2/Nw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797267254;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:In-Reply-To:References:Date:Message-ID:User-Agent:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=kIhvntvSw0K080kYNAKwTGaZC685O7Zv/SEH6rh8zAc=;
	b=vTSfLe4yfPElM4PRkXJbz2PC6wl9Jv8aTNSjCY+53OVhVzy4mk3pr2+yVxWOzJ19p/nF
	 zzUi6aU5A8upcqRMgYWs73DBmrUXc8qiy1KlaSUWXxyGvYSuG1owY+9uE+LruJApUMW7i
	 Kgm614TePkQSe+QUdT2mfAMYHtW7JNbYs3uRdm+XZQoAnyZnoaoi4hCK3Pw9N+J2bfzIp
	 AYjtEDG5mCT/DFrh2B53maw07DF8x5Zs5FODkjHI7SkOBqkuCyyWGsAXBbwBY8/1a4DLz
	 lsb65rxdxjly5G5qSYKMvS89yb7yC4BRucFRgIXOl7DUnmU60Fo+jM8tSueRQINi5yA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=beagleboard.org;
	spf=fail smtp.mailfrom=beagleboard.org;
	dkim=pass header.d=beagleboard.org header.i=@beagleboard.org header.a=rsa-sha256 header.s=google header.b=iMPCL623;
	arc=none smtp.remote-ip=209.85.215.173
Received: from mail-pg1-f173.google.com (mail-pg1-f173.google.com [209.85.215.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C3269606A327
	for <linux-acpi@vger.kernel.org>; Mon, 14 Dec 2026 16:54:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C3269606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=beagleboard.org
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=beagleboard.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=beagleboard.org header.i=@beagleboard.org header.a=rsa-sha256 header.s=google header.b=iMPCL623
Received: by mail-pg1-f173.google.com with SMTP id 41be03b00d2f7-cded3aee68bso125696a12.0
        for <linux-acpi@vger.kernel.org>; Mon, 14 Dec 2026 08:54:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=beagleboard.org; s=google; t=1797267253; x=1797872053; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:user-agent
         :message-id:date:references:in-reply-to:subject:cc:to:from:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=kIhvntvSw0K080kYNAKwTGaZC685O7Zv/SEH6rh8zAc=;
        b=iMPCL623CsCUZogUSpIHwLkobaXinRxzoHRV5CLfjv8dusH+PMWYxbeaEBd824zOdZ
         dNqGaoE0+GJ/AuwljNtAg6+7mWW3j8w9fatb006z/BV36pMX2PQsIncdiqmxO6JVcQEV
         5H7NgAKrEGyLGIP2VPOdlQFUsDlY6xoXAb2MkrIETdZ/v4vMs0+BAsuNEE1Y15+TiKkt
         BhI8iU7l0jH0Db431aLLB/r81dOk72Tw2OCsQpBPBV3c3e3IDOXURqNOrY9O1eFADk2c
         zN/ragz9cJ6UR/9wr5NXlVfztN9u0x0hXCMHCkYqnp/6f5wWeSU8/J5ptXQFMyD6w9ri
         UhtA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797267253; x=1797872053;
        h=content-transfer-encoding:content-type:mime-version:user-agent
         :message-id:date:references:in-reply-to:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=kIhvntvSw0K080kYNAKwTGaZC685O7Zv/SEH6rh8zAc=;
        b=CMFSpPLZLsADgayYZZ5Rp7hDKHYgy3JE4+1DwYqy1BE6wjvQfdZbEttEjsZlbyNB2t
         MH+XaubV1Sd7jyWhpItixiHdhLSYIwxQSIcsQSCOd8Zirl63tHu63WR2jThdZhIpdGPo
         wlQNi6eruI9SKSMiGkan1Oz3vlQ+qAAV7HWc4IGuu8bKwmThP1ECpa7Vnyf6B+xbrF+C
         0rW5iCLdYB4GLr/vhq75pIYBtLc1BTOflYE5u2ckcFlD+MeXxSiE3WhVtntP6mSbSJwb
         9m0kYMmqx7mVc3O6OvwYEVptSM1wtoVYWWUM3HH7mwMID/ug1XVs0opbRUYhqx/UFWKv
         Q0eQ==
X-Forwarded-Encrypted: i=1; AL+hErE37n8BqUjEDZ6f3/77UaEMYCqnOCTNas9cKYo1cPA5qEOMsfeLpnMDeT2nhfbx9XENLaLypnA1cR1p@vger.kernel.org
X-Gm-Message-State: AB4q+uHnx06xQBBOwFG0rVp0/uhHSfZr3zOi8I02LkIm05p6di3x9wza
	u07qqC99vYGyhrzMS1/s6VDcxx9vqX2+Y6SwjjBPd6MuvhkVmTgI8x4dTevfZzD3+A==
X-Gm-Gg: AZFdTZe9uMT8Qexoyj7IzYMNOaxwhrz1UtLP5GSyjdH5d73amPbPUF65VhqS73tc3+G
	29+Tczv78xPrkW7aFTreMlL5py6uTK9udBHJRoaHykteZ11iVQ/qn0K7JASDL+5oyKKQMDNv3C1
	D0MqWUjtAp5spxHolFOU3IeeYEt1ycbFUTMP3+BQ8x/SgXknbMkyfyhJKGBhkhpf3mz6eWXYG+p
	qYCYv8St37HjpYH/rCSuEsTOsElSuPXfwrzwMvuFftwpkKa8D/kwRzk+yvZBod/Wp6zlhCyARaJ
	VJOJA8LJHLgivfLjXZNq2LPCLhMiwJsxV33wNy1ql4/o7eGIcokDLx2ZhNNuLFaJwaSmHAMzWG1
	NdyFb2mYjhbbWDiyT+rCq3T7WE985ACBrlCUAXjDAXRw5bUamHAXF3BnVGW3BwR/YaIivbqU8ub
	Fds+CEEuRBcattwxFAaOZoCAmcwp00jmaf7SAin1HgChEhu9CjsdO02BZENhZ7MN0tEopb4XSM1
	mi2HX4ejgjme0Ay1nTJBi6SAyTcDEVQVldMQioAYlY0TLK4fXsfxHRdqkzi2KbExw9YMmOOVBon
	ZQ90bYjDFsz89eaWyQDu0cOsN6SLcec=
X-Received: by 2002:a17:903:1a67:b0:2f3:fd5a:8c8 with SMTP id d9443c01a7336-2f4fadf9310mr5295745ad.26.1797267253033;
        Mon, 14 Dec 2026 08:54:13 -0800 (PST)
Received: from fedorapc ([2405:201:4019:32fc:3c55:6b24:5147:322b])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f4b3b9d22fsm48203485ad.67.2026.12.14.08.54.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 08:54:12 -0800 (PST)
From: Ayush Singh <ayush@beagleboard.org>
To: "Rafael J. Wysocki (Intel)" <rafael@kernel.org>
Cc: Ayush Singh <ayush@beagleboard.org>,  Len Brown <lenb@kernel.org>,
  linux-acpi@vger.kernel.org,  linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3] ACPI: power: Serialize power resource _ON and _OFF
 methods
In-Reply-To: <CAJZ5v0gTXqaXkeB45zsjVpsFobf5+ue9Lnp=5c=x-RP-MeGh+Q@mail.gmail.com>
References: <20261210-ssd-fix-v3-1-3cf8d2ec9ff8@beagleboard.org>
	<CAJZ5v0gTXqaXkeB45zsjVpsFobf5+ue9Lnp=5c=x-RP-MeGh+Q@mail.gmail.com>
Date: Mon, 14 Dec 2026 22:24:09 +0530
Message-ID: <87qzfj4xce.fsf@beagleboard.org>
User-Agent: Gnus/5.13 (Gnus v5.13)
X-Mailing-List: linux-acpi@vger.kernel.org
List-Id: <linux-acpi.vger.kernel.org>
List-Post: <mailto:linux-acpi@vger.kernel.org>
List-Help: <mailto:linux-acpi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-acpi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-acpi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-acpi+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

"Rafael J. Wysocki (Intel)" <rafael@kernel.org> writes:

> On Thu, Dec 10, 2026 at 6:10=E2=80=AFAM Ayush Singh <ayush@beagleboard.or=
g> wrote:
>>
>> On the Lenovo Yoga Pro 7 14AKP10 (83KG, AMD Krackan), the NVMe drive in
>> the second M.2 slot is frequently lost after resuming from s2idle:
>>
>>   pcieport 0000:00:02.1: broken device, retraining non-functional downst=
ream link at 2.5GT/s
>>   pcieport 0000:00:02.1: retraining failed
>>   pcieport 0000:00:02.1: Data Link Layer Link Active not set in 100 msec
>>   nvme nvme1: Disabling device after reset failure: -19
>>
>> The _ON methods of the two M.2 slots' power resources update a clock
>> control register shared by both slots without any locking, and sleep in
>> the middle of the update. Since the root ports are resumed
>> asynchronously, the two methods can run concurrently, and one of them
>> can undo the other's change, leaving that slot's reference clock
>> disabled. Its link then never trains.
>>
>> The same symptom has been reported on the closely related IdeaPad Pro 5
>> 14AKP10 (83JL) [0], which likely has the same problem and should be
>> fixed by this as well.
>>
>> Evaluate power resource _ON and _OFF methods under a dedicated mutex,
>> so that they cannot interleave with each other. A separate lock is used
>> rather than acpi_evaluate_object_exclusive(), because the latter is
>> shared with unrelated methods and held across OperationRegion handlers,
>> which may runtime-resume devices and so evaluate _ON themselves.
>>
>> With this, 20/20 s2idle cycles succeeded, versus failure within 1-2
>> cycles before.
>>
>> [0]: https://ratatoskr.run/linux-pci/2026/04/6586201/t
>>
>> Suggested-by: Rafael J. Wysocki <rafael@kernel.org>
>> Assisted-by: claude-opus-5-5
>> Signed-off-by: Ayush Singh <ayush@beagleboard.org>
>> ---
>> On the Lenovo Yoga Pro 7 14AKP10 (83KG, AMD Krackan, BIOS QFCN29WW),
>> the NVMe drive behind root port 00:02.1 (ACPI GPP3) is lost on nearly
>> every s2idle resume, while the drive in the other M.2 slot (GP10) always
>> comes back. Updating to the latest BIOS did not help, and neither did
>> disabling SSD power management via kernel parameters or recovering the
>> device from userspace.
>>
>> The "broken device, retraining non-functional downstream link at
>> 2.5GT/s" / "retraining failed" messages come from the Target Speed quirk
>> reacting to a link that cannot train at all. The actual cause is a race
>> between the two slots' power resource _ON methods in firmware, which
>> can leave one slot's reference clock disabled, as described in the
>> patch. I can share the relevant AML and debug logs if useful.
>>
>> Testing: 20/20 s2idle cycles with real S0i3 residency, versus failure
>> within 1-2 cycles without the patch. Earlier versions of this fix were
>> also used normally for a few days.
>>
>> The IdeaPad Pro 5 14AKP10 (83JL) appears to have the same problem on
>> the same root port [0].
>>
>> As suggested, v3 serializes both _ON and _OFF with a dedicated mutex in
>> drivers/acpi/power.c, unconditionally. Since the lock is only shared by
>> power resource methods, the deadlocks through battery/thermal methods and
>> I2C bus locks pointed out for v2 no longer apply. The lock is still not
>> recursive, so firmware whose _ON or _OFF accesses an OperationRegion that
>> requires turning on another power resource would deadlock. I am not aware
>> of any such firmware, but if that is a concern this can be limited to the
>> affected machines with a DMI quirk again.
>>
>> [0]: https://ratatoskr.run/linux-pci/2026/04/6586201/t
>> ---
>> Changes in v3:
>> - Use a dedicated mutex around both _ON and _OFF instead of
>>   acpi_evaluate_object_exclusive(), which could deadlock through
>>   OperationRegion handlers and left _OFF unserialized (Sashiko review)
>> - Link to v2: https://lore.kernel.org/r/20261126-ssd-fix-v2-1-32c91f6532=
e3@beagleboard.org
>
> Sashiko still complains and appears to have a point though:
>
> https://sashiko.dev/#/patchset/20261210-ssd-fix-v3-1-3cf8d2ec9ff8%40beagl=
eboard.org
>
> I guess we'll just need to do a quirk as you originally proposed
> because those serializing locks cannot be used in all cases.
>
> I'll look for your original patch.
>

Do you require me to resend patch v1 with changes to serialize both ON and
OFF (I was only doing ON at that time)? Also, if the patch is going to be
machine specific, should we just switch back to using
`acpi_evaluate_object_exclusive`? After all, it did not cause any problems
on my machine.

Best Regards,
Ayush Singh

--=20
BeagleBoard.org Foundation
https://www.beagleboard.org
