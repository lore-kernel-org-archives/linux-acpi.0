Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796477616;
	b=0U2B6NBUU9zSkrQQ/8B6w54vgk9yCUTalLEesiu/RxYzJpobhh6rQ0R9Eg7LFMP6wyYK
	 k7xwcS/ecRtQ5Icg58NJ0sgnSNMWOY8Qq4ZBHWV5TQ7+ZYV9o5uLEPRWXAEyYF+3wLnTM
	 PpCEEUA4zNp7fJbrnI1Y5C/fjvMK0y81YyYyINvRqY53gQQwTpYJ2KbAmiv+mauPvzCXC
	 S9i+OWflH3fzK1UdUN5Au5DDlW3CPLtcgica2plxMBDRK/tPHeOuVF0Z0togeWW96G2Ir
	 KrWHyg23ZAeAwaPPV1P2cxuj00Wn7oP+zuMk8FFFDZ2iE80eBzWCJWCfJ2V2QRX5Jdg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796477616;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:In-Reply-To:References:Date:Message-ID:User-Agent:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=iN/9AS8yRZFX3mVLRH+6+c0s1FAMvMeL6pp6zHr4NOE=;
	b=nVu8T1ZQTihXW33LcPcYRyg8yVyLA0BB8vKi2itWGKc4mBndkYi97E5637VCq5SxQeuU
	 hZsQx1XgoQzGOpxWQbubU3WVdkE4OJAuJ5MUtiLRp1UIkSD9HBrX8w5VCNNiGVOcw+6he
	 rvrj2X4J0nNDyJh4H8lyZm2f86fZ3+57uCwfkPUwrU3mP8q+C3o+xROEzW3RyJ4DOjcZr
	 3QiURRKy4szBUHm3GrfT3RyS44XdbS2fefXEihvlPGPsXmDLcp7T6JP+V7RLlQL0svCre
	 INduL558OOvb2Zqq8e3uzUHz/84ecOpvS49mAWAnfMPKdLrZNGV7RWwS6paAHfKVXzw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=beagleboard.org;
	spf=fail smtp.mailfrom=beagleboard.org;
	dkim=pass header.d=beagleboard.org header.i=@beagleboard.org header.a=rsa-sha256 header.s=google header.b=Q5U8jIBo;
	arc=none smtp.remote-ip=74.125.82.52
Received: from mail-dl1-f52.google.com (mail-dl1-f52.google.com [74.125.82.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5588C606A32F
	for <linux-acpi@vger.kernel.org>; Sat,  5 Dec 2026 13:33:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5588C606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=beagleboard.org
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=beagleboard.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=beagleboard.org header.i=@beagleboard.org header.a=rsa-sha256 header.s=google header.b=Q5U8jIBo
Received: by mail-dl1-f52.google.com with SMTP id a92af1059eb24-1b5d60183f9so2290932c88.1
        for <linux-acpi@vger.kernel.org>; Sat, 05 Dec 2026 05:33:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=beagleboard.org; s=google; t=1796477614; x=1797082414; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:user-agent
         :message-id:date:references:in-reply-to:subject:cc:to:from:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=iN/9AS8yRZFX3mVLRH+6+c0s1FAMvMeL6pp6zHr4NOE=;
        b=Q5U8jIBoqv1W5a0ZkzFqceP2TEmS+vriGvFvFlC7p+SVMU1K7smv6UIvNNXYxPJPBb
         IOWGHNYW/Ev73K+xoYQbXWLxebNnKcgNtNUe2ms4n009WMMV4A7g2ePm0Q3EG6lCRU/R
         D2KdH65cYKCGxQZTVJQOcYxCg5h3iFE0oIaMfA1ZNtpGzcbnzA57/fORvYadEttCTaiH
         JgPDWP8u/Of1BN0HsfYtg/K8H9HdeGUwum8Hk1S61psRUTx8P0K5c/44WFYEJJdBkBvy
         sexN+QouzMCvhiLKQsJWYHUe1tVKRledPBYFeC9HmTx6EKG/k32mD+4m++rp3XFQMQDD
         qdlA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796477614; x=1797082414;
        h=content-transfer-encoding:content-type:mime-version:user-agent
         :message-id:date:references:in-reply-to:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=iN/9AS8yRZFX3mVLRH+6+c0s1FAMvMeL6pp6zHr4NOE=;
        b=YbAvdduwlkV3nrhYTXSrmtUXL53GzhVoyj42+nMilaNaTQTKTXD7xnIy8XylkYPNJh
         08wSBBsETKF7hYo9P+NM9OvNGnBq0KUPmQBGH0rZInrh8rKws6wgtTPJjUYlvQn6c5ZM
         77BYmE5/3C928AtC23eCpltGGRTvSgnmqd8xZWUBPk3SABx5P+NvCdSkEWiO719BCJx/
         A0dtRLTf3o2DdP7uFoMf6pbgwBdThy+BuLkiH01ue5X9/UxrVYuUhdGIv45UZiqVuOxI
         27ZVSWec4eKqhWl9I4P3SjHtBfrw5YVa48qtyzUMfMff+rPOO2X3AVdHV1LZt5BKrkaA
         wvyQ==
X-Forwarded-Encrypted: i=1; AL+hErFjf49h0qpWLusqq3oYIrmP6EcJhhZG+V9cjC8CTIsm/PS/TOajANMeb3kYQlGbJ04xvJjomhEgiZTa@vger.kernel.org
X-Gm-Message-State: APuU4Z8fFCz0TcU5vtBKyQRmkIA3frY+n9odBFmseO3qDIYOSDfVrtiF
	djzRI05TbQtSRffelA6aHnxVp4TLYR4vjgnz33wYkUTbJ1xIMkbMUk0CRop+t+hIEw==
X-Gm-Gg: AZFdTZe0GgaVeofFkMmDpTn+4HDzvbBqPb2k0wlT4op63f76Bc5Z/TtyiLdNO8k6SY0
	DdZ69yzw6g5YBSewUImyMcrJ+WaxEpftR0K2OkhesbibwgxFFMwZ4AAUINAO74BRv6UPMSAsMhy
	mFMo6cBOCZEp43FGCAFEt2Kf2CsiZuJhWX6GUqtCqxQ4xurDe4Nf2RwPLwvRSnwr/nUjoiyqy9i
	0qav23e+XRj2aSL61x/qtBdAbz2rAYyBqtw4yPDFkVa3ApGbYSWurMf+NpMzsmSeO5bEDImRTmP
	fq1rKvIFQ2dOSG0WtDLSY70RDnlz0MN+leZ+KwYaFusF7omp8zsZD3+8OgHNAGA2ecvm1NqDvUj
	1bYWrBhbBXtRMF1OBimsGm4unCKhw8NW4NhLsZS1NIpBIP1Lt0EhPW72s2lBbjBzlX42iJOYjR/
	1tSppAgpJmJPC+zrDT+MLwbkdg5kQs7QditJ86i2g7vK6ox4yia2babYvXvTHiTF4Upy9c36Da8
	UkVdc1Ycwl/2+Pm2blrVtSZqyjcmg4XbCFl2yuqBvMgkpw3h0Fs/1/FD224NtogfrdLP/s5M3AZ
	o7IepsjFXqok2u9szGaFyYx3NTmylKbsifDiJ8apLf5KzjMEK1A=
X-Received: by 2002:a05:7022:b056:20b0:1b5:39fb:c6ba with SMTP id a92af1059eb24-1b5d726df1cmr4865044c88.35.1796477613928;
        Sat, 05 Dec 2026 05:33:33 -0800 (PST)
Received: from lpfedora ([2405:201:2044:e837:e8dd:ccc0:b676:593b])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5d642de41sm15418975c88.3.2026.12.05.05.33.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 05:33:33 -0800 (PST)
From: Ayush Singh <ayush@beagleboard.org>
To: "Rafael J. Wysocki (Intel)" <rafael@kernel.org>
Cc: Ayush Singh <ayush@beagleboard.org>,  Len Brown <lenb@kernel.org>,
  linux-acpi@vger.kernel.org,  linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2] ACPI: power: Evaluate power resource _ON methods
 exclusively
In-Reply-To: <CAJZ5v0hDfmVNPVoJ+HOpRGjTh-4_OY6+eQtmToJGuvSsT1LEcA@mail.gmail.com>
References: <20261126-ssd-fix-v2-1-32c91f6532e3@beagleboard.org>
	<CAJZ5v0hDfmVNPVoJ+HOpRGjTh-4_OY6+eQtmToJGuvSsT1LEcA@mail.gmail.com>
Date: Sat, 05 Dec 2026 19:03:28 +0530
Message-ID: <87zeuj6edz.fsf@beagleboard.org>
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

> On Thu, Nov 26, 2026 at 6:21=E2=80=AFPM Ayush Singh <ayush@beagleboard.or=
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
>> Evaluate power resource _ON methods one at a time using the
>> acpi_evaluate_object_exclusive() helper. With this, 20/20
>> s2idle cycles succeeded, versus failure within 1-2 cycles before.
>> Also tested in normal laptop usage for a few days.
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
>> within 1-2 cycles without the patch. I have also done normal daily use
>> testing outside of synthetic suspend.
>>
>> The IdeaPad Pro 5 14AKP10 (83JL) appears to have the same problem on
>> the same root port [0].
>>
>> As suggested, we now use acpi_evaluate_object_exclusive
>> unconditionally.
>>
>> [0]: https://ratatoskr.run/linux-pci/2026/04/6586201/t
>> ---
>> Changes in v2:
>> - Switch to using acpi_evaluate_object_exclusive() unconditionally
>> - Link to v1: https://lore.kernel.org/r/20261124-ssd-fix-v1-1-ee8ef43190=
b1@beagleboard.org
>> ---
>>  drivers/acpi/power.c | 2 +-
>>  1 file changed, 1 insertion(+), 1 deletion(-)
>>
>> diff --git a/drivers/acpi/power.c b/drivers/acpi/power.c
>> index 23a4e207a01e..82c8af6f8c7a 100644
>> --- a/drivers/acpi/power.c
>> +++ b/drivers/acpi/power.c
>> @@ -368,7 +368,7 @@ static int __acpi_power_on(struct acpi_power_resourc=
e *resource)
>>         struct acpi_power_dependent_device *dep;
>>         acpi_status status =3D AE_OK;
>>
>> -       status =3D acpi_evaluate_object(handle, "_ON", NULL, NULL);
>> +       status =3D acpi_evaluate_object_exclusive(handle, "_ON", NULL, N=
ULL);
>>         if (ACPI_FAILURE(status)) {
>>                 resource->state =3D ACPI_POWER_RESOURCE_STATE_UNKNOWN;
>>                 return -ENODEV;
>>
>> ---
>
> Unfortunately, this doesn't work for reasons explained by Sashiko:
>
> https://sashiko.dev/#/patchset/20261126-ssd-fix-v2-1-32c91f6532e3%40beagl=
eboard.org
>
> So after all, using a separate lock around _ON and _OFF evaluation is
> a better approach.

In patch v1, I was only serializing _ON. At least in my particular case,
there was no problem related to _OFF methods. Do you want both serialized?

Best Regards,
Ayush Singh

--=20
BeagleBoard.org Foundation
https://www.beagleboard.org
