Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.46
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796679186;
	b=FEO/ywOYimD2p8h5yqxJ/VqnnD95nAkS3pYvBhdnx8vpTPoG9nW0HkbTS+nGmk4qOH0z
	 fXIuyOuPx/qPky/OTKsyq55Uc4VELz7m60eJPWUj5nYGEX2JeGxr9PLBXBrjW0JZYJEp3
	 1KnmzYB3CEIOGZ1aHL5mv3czE6v3WXYOn/jQzpy6futrKegLNuZfYyj8+NmGCtqSPe84J
	 /IuyC7YV+6JVHqUYOYnRSfpJ0sbwCf8UblzaNLDeQ5C9SvIB2f3MUZlTdwUq2vxvs4yLI
	 qMwNWl/iK82W8WLW6IrA7j/rBtC65fDJgiQSbVElXBf9c6gABfrjb5shOVhbSUoSbHQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796679186;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=rC8kJlYLedMgveQG51vGDyKXsEbueDddxWD167Zk8zM=;
	b=2eBSOwvPEXfATyBGh6cZRUYHFiXBW+488ByK/obdNntG+U+LZYcgNaNG2kFzeOuVD5Q1
	 aB0PlhoWj87QkR9/X5Wjqa1JWLy7dBxYyjrd5A3BcjBrNCsLsRmIm2aikzgpj5fbZE+4D
	 83HngRPYxNUj2SzF0srIuHnVa19OenoRnSxrOWK5a3N/ScO+WTBBuJjGXeYE6TMkXDPqE
	 h17VRkFwdznE9mdazLIWFHwyvErw+qSSX/jtOE2F4KFVHgTuI2PAFVNCLZiVRobOS8p7S
	 hrdoY49ICisk+bs/iDgpbi6gcCI4lo5zgNEr8iZJ1YSyhkBD+98B2/+LQEiGLd2FleQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=t+UgUDp8;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.46
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C72D9606A31C
	for <linux-acpi@vger.kernel.org>; Mon,  7 Dec 2026 21:33:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C72D9606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=t+UgUDp8
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4a7a3b29c11so1723895e9.0
        for <linux-acpi@vger.kernel.org>; Mon, 07 Dec 2026 13:33:05 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796679184; cv=none;
        d=google.com; s=arc-20260327;
        b=ctRgRnNqBhth/Yu1+r0IyPDiU3ci29orsFKqH+LmP+p5WCU/ziXYPUhAAPoKCvaIW7
         ZsqtF2WryvyI0OD4YM6x9EJljT08/OihPzOi1haP8YKWLpiPOo4a3+tPD+wij7Gs6IF3
         x4nMvp18i0u5TjpsTv2dQP5H2TzQLMAXGO0wkI4XcMEYTA1t6F4kP+Qz6n1C8t1C/CPV
         6Vh5iihYtNDG52AmXj0qEmGwEegZEkZRyGozcQpk5CJFke2+xvGWO124wAu8fy5jpeL7
         D/7OSwWgqATpSJ9p09nffx7NSY/6QgGixK80j4iZiCmlh40KYxIzqsISthm3ljKh36x8
         mrbQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :mime-version:dkim-signature;
        bh=rC8kJlYLedMgveQG51vGDyKXsEbueDddxWD167Zk8zM=;
        fh=n2+SSFhkhJeANJqTPJFcDoFsxvIoLNE4scyfkAnnh90=;
        b=C3VOAWYISxUM4pTxaQBshsaZDMefmA4zCqOwFURM5RVHpdVXOtN7yfhfhVV7wYhCtb
         Lnof9quxfGd/OUjnwMrCbxLnXqQ9xnOF4PXGyHFe+22bB8+KAS6lJ+9ecZfts11xkB1a
         cj+0TDZqKHjMg9qepXODNZTEhkSNLMowywNcqdcRYgXKvIOo+a+FTFQPsodgLEmfAUj8
         +FvFMrvXJLSe5gpu0Vw5b4b6zqLpoJbvGsh9de9glPMl27p/0WlXnLQwt0A6IqnqUUSU
         g1X9HfaF4NvB11PAt3COwajsVayt2n5uKrwRBQiFt4p/FxvDbBu07wCfR8jSlQqswkT7
         sx+w==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796679184; x=1797283984; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rC8kJlYLedMgveQG51vGDyKXsEbueDddxWD167Zk8zM=;
        b=t+UgUDp8KymBAhCdFMbRuaQ6zNVxEEh4kx1Il0UZYzLjYG7xW9Luse2j4xbzZSJ8vi
         dKq7xk9brwu019VM/q7DgXoRK3UPIr/s9InSpK20gSiII0DeYn8T7cAA3cLEOH2O3Two
         7gW1bfSo+7ytsdU3Qbf55XmFpEyWtmJck9HAX2FOTehrK8WlV+rAcMU9wsjM/B2HAMgi
         3xtAt0/6+qbiOu8ZCpdx1NV2lZTReZ4WZtvt4KMTYcWm4xCTnyFFO8ZVjtjVNrT9aIe3
         kg71B8fK/SUBlqe98TIUdiA9ygixPUORLTZ/6HYq3yjZo7B+vKvy2nNnCWUwKAywdSOX
         IMsg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796679184; x=1797283984;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=rC8kJlYLedMgveQG51vGDyKXsEbueDddxWD167Zk8zM=;
        b=wHzEOIdEfv9nj5MrAOzItG3cO3VfY4IpU0Hq7zCZWxNvtaYaXknzUp7A82JkdApLpJ
         xOoXPvCGlmp8oCVoNRyCSnvU++ddpZy2VIYZlbnXLybLVSQQhR24yYJ2dwMTaFTId3Ic
         EBDgrUtMBLzzwgewTFEFARljwWZolSHd5L5WWqGoxVAna1U6um9yldwdNH4Rnookb4wx
         5LQW0CQkq8z+05bjFREiPyqYzuCh5O4sHbI6AAQmfRxoUOJP8au11w6U5hr3glDggFGr
         OFXCHBilHpyO6luePaFIdHMxxWAeZt8qTG7xlXQ/OqAMtVboqOV/CD38Sp7G6S1q8J+F
         jKWQ==
X-Forwarded-Encrypted: i=1; AL+hErGd3ukbaNjLIKJxddZbSTBj9QK2CRV/GigCAD5yt+uTL0mcv3WTO629GdotIIirJGuRBe2UbZxyGF2d@vger.kernel.org
X-Gm-Message-State: AB4q+uFcSQ7+eP0x4Um8nnCpSRoCdbUhvSctOZkzNe/0nPmu+FawhMil
	LjMe9ITL17PG29dw1rTWjGk9dE7XqPtT4GcWO+atCDj8iRC57MPc9WrAHR0L3gjWysozWtF4YvP
	GNveofRsnSbyBBoSH8mmyQ3PxSkzZ5Rw=
X-Gm-Gg: AZFdTZfswjrPYBWYzuJdn2Aui8fZizPK3u8Qj9x5bW0kNzl9FGAueFHJjNikuEn+jXr
	OhuK9/tl+Hs4AKZONrMxfOb1c+GAXuqJd/OpQq1ZXn2ofcXrDfjtB3LzcV/VvuWyF+N2WeZ3OuZ
	FWyUlj7jLSChvJuBWXMvEORWLNG7aDxvgs43rjYc8gbmwBcnkfD7+m72g5aiqjT+jw+Ew1SwvwO
	3hB2ik3GFw1jMqItRC+jkHgs2+EbYwUXHyPj1TBYd5Kr3cmbIBv7+Qobz6mLce43In5Y/xZaeA3
	/KcyZP0RRV5/HQsZGcULCSx39MQEtvmlNAglPRvmYX3y8SqsCgd/wz5JUIdcVEKWpgdWC4FIn4U
	7e57uN/azl9izIpWhyoM9P2aDl8Y87lnMDEYS
X-Received: by 2002:a05:6000:4911:b0:490:3f9a:5173 with SMTP id
 ffacd0b85a97d-4d42ea813dfmr18088111f8f.4.1796679183931; Mon, 07 Dec 2026
 13:33:03 -0800 (PST)
X-Mailing-List: linux-acpi@vger.kernel.org
List-Id: <linux-acpi.vger.kernel.org>
List-Post: <mailto:linux-acpi@vger.kernel.org>
List-Help: <mailto:linux-acpi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-acpi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-acpi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-acpi+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: Nasrollah Hilmi <nasrollah.hilmi@gmail.com>
Date: Mon, 7 Dec 2026 21:32:52 +0000
X-Gm-Features: Aa3M54pI7-griFV4agb-_3_WI-mleKX-mFCvOJzi06PNWtfWwTjPd98v4Jgc7-g
Message-ID: <CAPuGFs2V=0hS8RugLFDxtBV4+cneaki3ph9GObwhr1RjhDyWJA@mail.gmail.com>
Subject: [BUG] tpm_crb: 500 ms delay per TPM2 command on HP OMEN 15-en1xxx
 (board 88D1, BIOS F.30) due to broken ACPI STRT _DSM
To: linux-integrity@vger.kernel.org
Cc: Jarkko Sakkinen <jarkko@kernel.org>, Peter Huewe <peterhuewe@gmx.de>, Jason Gunthorpe <jgg@ziepe.ca>, 
	Mario Limonciello <mario.limonciello@amd.com>, linux-acpi@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hello,

I am reporting a firmware/driver interaction bug affecting the AMD fTPM
on the HP OMEN Laptop 15-en1xxx (motherboard 88D1, AMI BIOS F.30) across
Linux distributions, where every single TPM 2.0 command incurs an
unconditional ~506-508 ms delay on Linux (adding ~56 seconds to boot and
~9 seconds to shutdown), while working normally on Windows.

Hardware / System Info
----------------------
- System Vendor:  HP
- Product Name:   OMEN Laptop 15-en1xxx
- Product Family: 103C_5335KV HP OMEN
- Product SKU:    3B7M9EA#ABE
- Board Vendor:   HP
- Board Name:     88D1 (version 75.75)
- BIOS Vendor:    AMI
- BIOS Version:   F.30 (10/21/2025)
- CPU:            AMD Ryzen 7 5800H with Radeon Graphics (family 0x19,
model 0x50, stepping 0x0)
- Kernel tested:  7.3.6-11-omarchy (also reproduced across multiple
other Linux distros/kernels)
- ACPI TPM2:      ACPI: TPM2 0x00000000B69D5000 00004C (v04 HPQOEM
88D1 00000001 HP 00000000)
- ACPI Device:    \_SB_.TPM_ (_HID: MSFT0101, _UID: 1, driver: tpm_crb_acpi=
)

Symptoms
--------
With fTPM enabled in BIOS, tpm_crb_acpi probes with no errors or warnings
(only the expected AMD hwrng quirk: `tpm_crb_acpi MSFT0101:00:
Disabling hwrng`).
However, every single TPM2 command (GetCapability, SelfTest, PCR_Read,
PCR_Extend, NV_ReadPublic, FlushContext, etc.) takes ~506-508 ms:

  - tpm_crb_acpi probe (4 cmds):             2.018 s  (~504 ms/cmd)
  - IMA boot aggregate (11 cmds):            5.566 s  (~506 ms/cmd)
  - systemd-pcrmachine + tpm2-setup-early:  20.213 s
  - systemd-pcrproduct + tpm2-setup:        14.728 s
  - systemd-pcrphase-sysinit (9 cmds):       4.565 s  (~507 ms/cmd)
  - systemd-pcrphase (9 cmds):               4.564 s  (~507 ms/cmd)
  - systemd-pcrlogin@1000 (8 cmds):          4.064 s  (~508 ms/cmd)
  - Shutdown systemd-pcrphase (18 cmds):     9.127 s  (~507 ms/cmd)

Total boot time exceeds 70 seconds (vs. ~3.6 s userspace boot without
the delay).

Root Cause (Decompiled DSDT)
----------------------------
Disassembling the HP DSDT (`HPQOEM 88D1`, rev 2) with `iasl -d` reveals
a firmware bug in `\_SB_.TPM_.STRT`, which is invoked by `\_SB_.TPM_._DSM`
for TCG TPM 2.0 ACPI Start Method UUID `6bbf6cab-5463-4714-b7cd-f0203c0368d=
4`
(`crb_acpi_start_guid`):

1. At root scope (line 143):
       Name (FIRT, One)

2. Inside `\_SB_.TPM_.STRT` (lines 5935-5994):
       Method (STRT, 3, Serialized)
       {
           If ((FIRT =3D=3D One))
           {
               Sleep (0xFA)
               Sleep (0xFA)
           }

           OperationRegion (TPMR, SystemMemory, FTPM, 0x1000)
           Field (TPMR, AnyAcc, NoLock, Preserve)
           {
               Offset (0x04),
               FERR,   32,
               Offset (0x0C),
               BEGN,   32
           }

           Name (TIMR, Zero)
           If ((ToInteger (Arg0) !=3D Zero)){}
           Switch (ToInteger (Arg1))
           {
               Case (Zero)
               {
                   Return (Buffer (One) { 0x03 })
               }
               Case (One)
               {
                   TIMR =3D Zero
                   If ((AMDT =3D=3D One))
                   {
                       While (((BEGN =3D=3D One) && (TIMR < 0x0200)))
                       {
                           If ((BEGN =3D=3D One))
                           {
                               Sleep (One)
                               TIMR++
                           }
                       }
                   }
                   ...
                   Return (Zero)
               }
           }
           Return (One)
       }

3. Inside `SWAK` and `OWAK` (both called during `_WAK` on S3/S4 resume):
       Method (SWAK, 1, NotSerialized) { FIRT =3D Zero; ... }
       Method (OWAK, 1, Serialized)    { FIRT =3D One;  ... }

Two firmware bugs combine here:
- `STRT` sleeps `2 * 250 ms =3D 500 ms` whenever `FIRT =3D=3D One`, and NEV=
ER
  resets `FIRT =3D Zero`.
- Even after S3/S4 suspend/resume, `_WAK` runs `SWAK` (`FIRT =3D Zero`)
  followed by `WAK_ -> OWAK` (`FIRT =3D One`), leaving `FIRT` permanently
  stuck at `One`.

Because `crb_send()` in `drivers/char/tpm/tpm_crb.c` calls
`crb_do_acpi_start()` on every TPM command when `priv->sm` is
`ACPI_TPM2_COMMAND_BUFFER_WITH_START_METHOD` (8) or
`ACPI_TPM2_START_METHOD` (2),
every TPM2 command hits the unconditional 500 ms sleep (~506-508 ms with
timer slack).

Note that in the `AMDT =3D=3D One` path of `STRT`, the ACPI Start method
does not even trigger command execution: `crb_send()` has already
written `CRB_START_INVOKE` (1) to `ctrl_start` (`BEGN`), and `STRT` only
polls `BEGN` waiting for completion=E2=80=94which `tpm_transmit()` already =
does
via `crb_status()`.

Verification
------------
Loading an initrd ACPI SSDT override that clears `\FIRT =3D Zero` at early
boot (and in `\_SB_.TPM_._PS0` on resume) completely eliminates the
delay:

  Metric                                    Before     After
  ----------------------------------------  ---------  --------
  tpm_crb_acpi probe                        2018 ms     ~10 ms
  IMA boot aggregate (11 cmds)              5566 ms      17 ms
  systemd-pcrmachine + tpm2-setup-early    20213 ms      83 ms
  systemd-pcrproduct + tpm2-setup          14728 ms      59 ms
  systemd-pcrphase-sysinit                  4565 ms      34 ms
  systemd-pcrlogin@1000                     4064 ms      52 ms
  24x /sys/class/tpm/tpm0/pcr-sha256/*    ~12168 ms     45.8 ms (1.91
ms/cmd avg)

Userspace boot time dropped from >50 s to 3.61 s with TPM 2.0 active.

Suggested Kernel Fix
--------------------
An initrd ACPI SSDT works as a local workaround, but is blocked when
UEFI Secure Boot kernel lockdown (`CONFIG_LOCK_DOWN_IN_EFI_SECURE_BOOT`)
is enabled.

In `drivers/char/tpm/tpm_crb.c`, a DMI quirk (matching `DMI_SYS_VENDOR`
"HP" and `DMI_BOARD_NAME` "88D1", or more generally checking whether
skipping `crb_do_acpi_start()` is appropriate on affected AMD fTPM
platforms reporting `ACPI_TPM2_COMMAND_BUFFER_WITH_START_METHOD`) that
skips calling `crb_do_acpi_start()` in `crb_send()` =E2=80=94 while preserv=
ing
`tpm_crb_has_idle()` behavior so `crb_cmd_ready`/`crb_go_idle` are not
unexpectedly enabled =E2=80=94 would fix this permanently across all Linux
distributions and under Secure Boot lockdown.

I am happy to provide full `acpidump` / `TPM2` table dumps,
`tpm2_getcap properties-fixed` output, or test any proposed kernel patch
on this hardware.

Best regards,
Nasrollah Hilmi

TPM2 ACPI table (hex):
 54 50 4d 32 4c 00 00 00 04 08 48 50 51 4f 45 4d
 38 38 44 31 20 20 20 20 01 00 00 00 48 50 20 20
 00 00 00 00 00 00 00 00 10 05 21 fd 00 00 00 00
 02 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00
 00 00 01 00 00 c0 d1 b6 00 00 00 00

tpm2_getcap properties-fixed:
TPM2_PT_MANUFACTURER:
  raw: 0x414D4400
--
TPM2_PT_VENDOR_STRING_1:
  raw: 0x414D4400
--
TPM2_PT_VENDOR_STRING_2:
  raw: 0x0
--
TPM2_PT_VENDOR_STRING_3:
  raw: 0x0
--
TPM2_PT_VENDOR_STRING_4:
  raw: 0x0
--
TPM2_PT_FIRMWARE_VERSION_1:
  raw: 0x3005D
TPM2_PT_FIRMWARE_VERSION_2:
  raw: 0x20005
