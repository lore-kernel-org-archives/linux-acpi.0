Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.227.15.15
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798489886;
	b=HX+nA0dJpo58T3bGAE+2asQlo7MPkxEcDzKL0D6hmRT8FByPI38mnZbB2C1/p1/GJzgD
	 OEWoaz8KyENaJ1hM6vXS2dhgx6Og7EDn+j7kmecjQqCMAD8FLnAKPrfNmY6397DyfSclI
	 vM31mgLBCAoL4uFFNZ8T6M7a0kcJkj3tIi0gJyqsQstAG7IG0i6tDZJL6XhHwkzmn7qI/
	 UhTNgsLyc2GKXB3uorNkmNbkat/jXFVaEgfqqtfOIv0xw93LRaCLyhatyYqUVgkcU8YAW
	 o6u6sa4JlXz1H419DsCXRea6nEdez3igAGuKpkbnJgcPaH4Ju0HmSqpqIPRXBK8E3Ww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798489886;
	h=DMARC-Filter:DKIM2-Signature:Message-Instance:DKIM-Signature:
	 X-UI-Sender-Class:Received:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Provags-ID:X-Spam-Flag:
	 UI-OutboundReport;
	bh=CwO0yqgSp9PiQbaQ8NCYYElhzwlwDeXf1tYONvkm+/Y=;
	b=JF5oJMPobL8dSsDSfX4+1RLdE/0aE9ssTkuJjr1ZKeznePM2qivj/YuRj438HaM7ikS7
	 y9CnlhE0aCPD5DKmegxHCKE05c+PB1EGadk9DPz7q8Gf2Xea1ZMRgfplHu6iLykCDuFu1
	 SVlKg4xGnE1IMfrEYtkqlavbQG8o2dhLjc+AB/JB21NHisvGT8Y2RLpKT2ngFJaq8wX9M
	 z9imMHtTpPq3WHNfVD2qqRQtgl/qonMZclWzGUmwMZlb1F9/h9t9D6cNDTaPrQC4TKUQD
	 0+78YdUABYJoeHcbToTyl5sd2dFgY841qRbYOVlCZU0uRzPjFAqapezUQOafPyP3pRA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmx.de;
	spf=pass smtp.mailfrom=gmx.de;
	dkim=pass header.d=gmx.de header.i=w_armin@gmx.de header.a=rsa-sha256 header.s=s31663417 header.b=SQw0V4El;
	arc=none smtp.remote-ip=212.227.15.15
Received: from mout.gmx.net (mout.gmx.net [212.227.15.15])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CDD83606A31F
	for <linux-acpi@vger.kernel.org>; Mon, 28 Dec 2026 20:31:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CDD83606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=gmx.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmx.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmx.de header.i=w_armin@gmx.de header.a=rsa-sha256 header.s=s31663417 header.b=SQw0V4El
DKIM2-Signature:  i=1; m=1; t=1798489883;
 mf=PFdfQXJtaW5AZ214LmRlPg==;
 rt=PGxpbnV4LWFjcGlAdmdlci5rZXJuZWwub3JnPg==;
 d=gmx.de;
 s=s31663417:rsa-sha256:EALY+T5vpaRb6H68cW68aFDVGDIV
   sFAio8QyoAd6IyE8w381oKAyJU7a99X+XnNE27J4o0yBsK3DykheQEF7IIvg/31tcQymer+kuh/
   WlV5YBdqNBs4qjEu4TdDDJuiJL1wzw5k+y3iXHEvGb10F9xXS+SJvfuVbJzDqve3qaFjQCHLWh1
   wtjIK9cvawRCybEUfgvBLJS03cdya0+cEiB9noqc+lPIwo5GzfiEQYQy8AIJXrYZLC+uxN5m6Tr
   2QJxozQQHdS2RO1vxdP4vgGha31BkklvQXDC9YbUOVxHCcEHIXmMhOU2rlTGML8n+YMUh1S2mNs
   pUX03qTQiIlSXA==;
Message-Instance:  m=1;
 h=sha256:
   Jnuiyys/ah4f5gYQ6Fh5hNer1U0vD3y1M1ZqBhtBv3g=:
   ed/3XOW9PQDJA+H4TV+3McMhFQ5y9K/EAMtSEvhQT5M=,
  sha512:
   6iktfm5ikZBNg0X3tZGBxdHigmcMfmk77MwvWR4AysCVR/Vs7zPqy0Ea1IDWm8zIF5id6etEUsZCEqoLMGDtOA==:
   e7MCF+EwNZJFDOJnRR9ruAmUtATvtRogqq4+02N8NgCZEz0dbakn8vWspHTT9TrKS02Bw5tV0MPLunJO4F0DtQ==;
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmx.de;
	s=s31663417; t=1798489878; x=1799094678; i=w_armin@gmx.de;
	bh=CwO0yqgSp9PiQbaQ8NCYYElhzwlwDeXf1tYONvkm+/Y=;
	h=X-UI-Sender-Class:Message-ID:Date:MIME-Version:Subject:To:Cc:
	 References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:cc:content-transfer-encoding:
	 content-type:date:from:message-id:mime-version:reply-to:subject:
	 to;
	b=SQw0V4El/UIh/KWhTWehxE7q6KoRd/GKseB+rph4jFkweTlW9Bz3fNkPRGynheJ4
	 cNWMAyOeLS8JOvGLPPqDTwl4o91E2yNoK5Z4nQ/ByYp1GB7vvoHte4jfPl3JUcsRT
	 3H9+zbjzPOxq/sax+e8bTlfxodw8e8vj1Caz/mMQIPuugZRpArDaaou+XJ4a5T0au
	 3co7Cl/IhyJ6mXnUXKJHgIeyBr1g87ZjYri72+PvuQ/RdXHsDCAtY6GGl0DgpfYLa
	 SNi5bwPi/DXnSLBrqdYpTTq3PTpHKoiRvM1Zpa6/59tTeUyLcDx4Z39422Btrmobv
	 4jNGHeqx1BPXJpIOGQ==
X-UI-Sender-Class: 724b4f7f-cbec-4199-ad4e-598c01a50d3a
Received: from client.hidden.invalid by mail.gmx.net (mrgmx005
 [212.227.17.190]) with ESMTPSA (Nemesis) id 1N3siA-1yQ6bM3zvs-012fzO; Mon, 28
 Dec 2026 21:31:17 +0100
Message-ID: <bc42878a-204c-40b7-a191-7e8169ae185c@gmx.de>
Date: Mon, 28 Dec 2026 21:31:15 +0100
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
Subject: Re: [PATCH 0/1] i2c: piix4: Fix SMBus race with ACPI firmware on AMD
 X870/X870E
To: =?UTF-8?Q?Piotr_Be=C5=9Bka?= <piotr.beska.dev@gmail.com>,
 andi.shyti@kernel.org, jdelvare@suse.com, linux-i2c@vger.kernel.org
Cc: linux@roeck-us.net, matthew.bettencourt@gmail.com, rafael@kernel.org,
 Shyam-sundar.S-k@amd.com, linux-hwmon@vger.kernel.org,
 linux-acpi@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261221235545.25251-1-piotr.beska.dev@gmail.com>
Content-Language: en-US
From: Armin Wolf <W_Armin@gmx.de>
In-Reply-To: <20261221235545.25251-1-piotr.beska.dev@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: quoted-printable
X-Provags-ID: V03:K1:FnKx6XLj9sXybbjdLiht5vieZXMTo3o9GtAJRlIPNhel+ifoMZC
 brA/JtdftkUqYUBETeR0hFJuPVjZqgj9RIAwltW8qv9Sioh+2NRvYkHrRJE1dJVyi0LNmZG
 CXdIskxGXfKSKQxfN1AtvucPi//+z5QZxwaKY6fm9OaY63HkxibkqLJkulnTLRG6vjA3Xw0
 z7VET0tjh6FMcCSif7n3Q==
X-Spam-Flag: NO
UI-OutboundReport: notjunk:1;M01:P0:r64/6q2f+g0=;y0OxP9dfl7ytpPR/24iUwy0Q2/2
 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

Am 22.12.26 um 00:55 schrieb Piotr Be=C5=9Bka:

> This follows up on the "SPD5118 Intermittent MR11 Corruption During
> Suspend/Resume" thread:
> https://lore.kernel.org/linux-hwmon/77e8caab-18b4-4953-8b66-887d5a7b31b1=
@roeck-us.net/
>
> After digging into it on my board, it turns out to be a race between
> i2c-piix4 and ACPI firmware on the shared SMBus, not an spd5118 bug as
> such. So far it only seems to hit boards with the discrete USB4
> controller, which would explain why it's always X870/X870E.
>
> Hardware here: ASRock X870 Steel Legend WiFi (BIOS 4.70, Ryzen 7
> 9800X3D, 2x32 GB DDR5, kernel 7.3.10). I traced both sides with
> bpftrace.
>
> It happened on several BIOS versions up to the current 4.70, with
> kernels from 6.19 to 7.3.
>
> AML names used below. The methods have no real names; where there is
> one, it comes from the debug strings in the same AML:
>
>    M009   CpmReadGpio
>    M412   (no name) the SMBus I/O expander branch of CpmReadGpio
>    M409   CpmReadSmbusByte
>    M410   CpmWriteSmbusByte
>    \M408  (no name) mutex taken by M409/M410
>
> What happens:
>
> 1. During suspend, usb_suspend() wakes up the runtime-suspended USB4
>     controller (to set up its wakeup), which powers up its PCIe root por=
t.
> 2. That runs the port's _PS0 (\_SB.PCI0.GPP8 here) from the "DISCUSB4"
>     SSDT, which is AMD's CPM reference code.
> 3. _PS0 checks a USB4 power GPIO. On this board that GPIO sits on an
>     I/O expander at 0x22, on the same SMBus as the DIMMs (0xb00):
>     M009 -> M412 -> M409.
> 4. If spd5118_suspend() is in the middle of a transfer at that moment,
>     the AML overwrites the address/command registers under it, and
>     piix4's read of MR11 returns 0xff with no error.
> 5. spd5118_suspend() selects page 0 with a read-modify-write that only
>     touches the page bits (2:0), so 0xff becomes 0xf8. Bits 7:4 are
>     reserved and don't stick, but bit 3 does, so MR11 ends up as 0x08:
>     page 0 with 2-byte addressing turned on.
> 6. The hub keeps that mode until power is removed, so after a warm
>     reboot the BIOS misreads the SPD (2 GB, 3.6 GB or 32 GB instead
>     of 64 GB here).
>
> Why nothing stops it:
>
> - The SMBus semaphore doesn't help: piix4 and the AML grab the same bit
>    (0x10 in SMBSLVCNT), so the hardware can't tell them apart.
> - acpi_check_region() doesn't catch it, because the OperationRegion is
>    created inside the method at run time.
>
> The firmware already has a lock for this. Every SMBus access in that
> AML goes through M409/M410, which take the root-scope mutex \M408.
> It looks like part of AMD's CPM code as well: same name and same
> methods on ASRock and ASUS X870(E), and in all 134 dumps with this
> code in the linuxhw/ACPI collection (many vendors, older chipsets too).
> So the patch makes i2c-piix4 take \M408 as well (acpi_acquire_mutex())
> around each transaction.
>
> Taking a firmware mutex by its hardcoded name isn't new: asus-ec-sensors
> and cros_ec_lpc do the same, with a name per board picked by DMI. Here
> the name comes from AMD's shared code rather than the board vendor, so
> one name with a sanity check (M409/M410 must exist with the expected
> argument counts) should do instead of a per-board list.
>
> Results:
>
> - stock i2c-piix4: accesses overlapped in 8 of 12 suspend cycles,
>    MR11 was 0x08 after cycle 12
> - with \M408: 15 of 15 cycles clean, no overlaps; piix4 had to wait
>    for the firmware 10 times (~0.6 ms each), MR11 stayed 0x00
>
> Guenter, about not loading piix4 when ACPI reserves the ports: that
> would avoid this too, but it would take the SPD (and RGB etc.) buses
> away on every board with this code. Since the firmware already brings
> its own lock, sharing it looks like the cheaper fix.
>
> It's not just ASRock: the same DISCUSB4 code is in ASUS X870E
> firmware, and MSI X870 boot logs load the DISCUSB4 table too.
> Quick check whether a board has it:
>
>    sudo dmesg | grep DISCUSB4
>
> Having the table doesn't mean the board is hit, though. It also depends
> on whether the vendor wired the USB4 power GPIOs through an SMBus
> expander (here they are, at 0x22).
>
> Until this lands, blacklisting spd5118 avoids it. This also fits
> Matthew seeing it go away with usbcore.autosuspend=3D-1: without USB
> autosuspend the USB4 controller never has to be woken up during suspend.

IMHO the whole ACPI mutex idea is _very_ fragile, as the scope and name of
those mutexes should be considered implementation-specific, as they might
change even between BIOS versions.

AFAIK this issue should also exist on Windows when 3rd party system monito=
ring
tools are being used. Can you contact the manufacturer of your device and =
ask
if they can try to fix this with a BIOS update?

That being said, i suspect that the vendor has a secondary firmware interf=
ace
for performing SMBus transactions. Can you share the output of acpidump?

Thanks,
Armin Wolf

> Piotr Be=C5=9Bka (1):
>    i2c: piix4: Serialize with the AMD CPM SMBus code in ACPI
>
>   drivers/i2c/busses/i2c-piix4.c | 121 ++++++++++++++++++++++++++++++++-
>   1 file changed, 119 insertions(+), 2 deletions(-)
>
