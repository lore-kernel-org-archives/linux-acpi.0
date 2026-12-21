Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797897360;
	b=kkSIloqV/nt45NfNH6lHJdMwzEBUdr62amU2IaCwdilaw/kSlX3pfRxqxN0p81GnBCQI
	 B1aVSGWKe4Ddme5yDRlVOuGLp+rIrhm4M4bRQYpY4PTDb4Ai8Kb7OFRpYy/RKoT4bFYy9
	 X+i+Fsmnjo92TIOVK1w4cZkuSAl1B2OWt1+Su2itiK+sd5W4gB0nqnBQH0xcvbSk70TBC
	 TNxI5r0D/olCCDtluwi1wUrsyn4Fzb++C3b1Esn126VfCNVdtVO9V+wVp66eC5IlrXDwL
	 +++fwGNyuiOxzPcOElEyYsrscw/MSMp2p28kGYlVyIuP6wK/H4fmX+x90nmuTyw95YQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797897360;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=AxbMwFls8H1fw5jZQcXHHmSs/yk4esfrMTpyZUthGII=;
	b=HweDK6aGERF43MnRqYKxIja0VnnYhTPipoSGutq/wRCCQdke9lpVHNk52tGKXm0ZDqyL
	 MgjAjcLx6ek4uYYPKTQG+4uiG42QdumVGY8OEtNR1bXmYmeKk1HbphNJcgp3Vr3yBN3HB
	 wy014ML4Os6czdTlvhD/Lw0Nb0SJZ2FYrhzj2dlTZ5s0viy4vz0E74ABjFCSIv0cDliwf
	 O9TZGAX7GLuYqbILnMr+CAGxVuHBtHbdc0ufeixMk413uYZooEFpYtFibnjUMPefVzFHH
	 8LxYCyTjXM5BDpQ1BBO0vmyHq+XTdTlaYIUxzdeR8P8SECxoVSjW4SZULIQIxO8cvmw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sy0RqA5A;
	arc=none smtp.remote-ip=209.85.218.42
Received: from mail-ej1-f42.google.com (mail-ej1-f42.google.com [209.85.218.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7B49C606A333
	for <linux-acpi@vger.kernel.org>; Mon, 21 Dec 2026 23:56:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7B49C606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sy0RqA5A
Received: by mail-ej1-f42.google.com with SMTP id a640c23a62f3a-c598afac7ebso45358566b.1
        for <linux-acpi@vger.kernel.org>; Mon, 21 Dec 2026 15:56:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797897359; x=1798502159; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=AxbMwFls8H1fw5jZQcXHHmSs/yk4esfrMTpyZUthGII=;
        b=sy0RqA5Akd/8FJg8XxzekCqrX4iNbCgNTfEmPmTcO3hAn7/SaPSUeXlN359AMakj82
         tvisw5lOia1/Iy9AYKLQeB/dpyryAn47FdewsTSj/4zrSUWVl/6bvOepy4emkQFQrshq
         VWpBSOBomNTr7j6eQrBscypYgaiDJaYa9l273eePxwIP1BvMUf4mAbONNbJ3PIgA5PWE
         aDVyigWuQPPsnEucz+UUYBLrR7xicrbCF9jTurUoApy2WeCVBFLomilB3WRPTmLKD3WN
         t1FROLEwqcqYumw5UW+zbNYOJSYk9m6r6N+xhP345PvCeDybZG+wsfqetWOOZKquDsfx
         2Viw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797897359; x=1798502159;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=AxbMwFls8H1fw5jZQcXHHmSs/yk4esfrMTpyZUthGII=;
        b=UbRFzvPBH3Ew/czauO7Swd/he8pcufaTL9eSTUgBrfwAzc/UNdeHxzPf0Z9GCR/Caz
         8DZyJvMuzKoOgPLmaCnrWYUDz/RHHRWFCD+iU+c3dKvcmesR84e3/1PVWPSORO/wuY/Y
         sFyO8+S9xeFaudutSVe+jKnLV0OJdh72inNfeLleucafR9sItbokFockj9RtvZ6zrObg
         brXqVGr4gtZ9zlCMrX1TvNsEOngHpwS7KbqYVIaUkCKbwDc2UHGEbCcy/eERKKzB229z
         C9q0tPUAD1VWeRU0hdqompoGRnwlQ1wgqsMTCLj97c25CO3aH8wLFDYwl3KuCq/fHq/e
         w2NA==
X-Forwarded-Encrypted: i=1; AL+hErHG6lA5gtL0yzavX7yaII9mKtS65TP9yFzkUZ+dVB9u37EXiy9E0soWZyGG/Qgh2rUF+THlWclVCzdC@vger.kernel.org
X-Gm-Message-State: AB4q+uEhgmWgQWdsCgT1effNOR/v0KswyG9t2jatmSiKnxIQ/KaZ2mzN
	WUKN3yY+wsLnweuhYQAcbCTWifBsBl6tEgMGvDNMd7whltmYA5FORGne
X-Gm-Gg: AZFdTZdvo5wc0EPPlKajy0CDCFltBIb+Zfny+d/v28iqQ26tnNwDJdEFBJalMCq1mcC
	b+mcrwvAN498mCfufouwslrgq6Pj6NvcCIZ5Aa7+ZNc8t+KVuCM1Z7x2NauTFqC9jC9M5JnuI5k
	i9taHFnytxxTcitEoyfO+d4ZE/ESb2jNS3yg/vOGULuVDgEzS3AyPatcY1vifD+K8QmM4udkkoS
	xNbdaTd6S6JodDEntNUEeP+uWpBiTz3ujmDpl7bP53OwkTR+Jl1uWSqgu0+iB4qglgcErbceY8u
	0EXBpZeZhYEa0yzGt3eEGH5VoYWuHk0xe2VyDKLMfCQGKPW3tKnqKTnCST+nwEhcjInZVWPMsd+
	qqOvF2dyO3OC/AsJxJ8tBq6Mm3Mu3XJB09EongemEkjPCk/9fFrXrGHbil3ai70DnTnGxo+WkTV
	tQDhSkVvgxC7QEs5uEJYxWqFvScmuh5pR3fkw2NwiGGmp9/iGCkvlcWhgrFVC1LiGEwosfP4Fbz
	MnXQhxrO07gTcOCFT0++mdxMYKwYVVuuY8qHi3fbEpRsy+QjJrABd6ZVYY/IoJt0dkIH9H4jndU
	0hoyxQFjPDjb79w8TrPDVH1EFsULyMxTn/XnJjlTV3CJO8cPIZYOPa4TvdivhQvQbUo/LquiAYd
	/QpfI
X-Received: by 2002:a17:907:d94:b0:c55:90dd:4aae with SMTP id a640c23a62f3a-c59ea5fbea7mr6340466b.5.1797897358861;
        Mon, 21 Dec 2026 15:55:58 -0800 (PST)
Received: from fedora (apn-37-248-216-199.dynamic.gprs.plus.pl. [37.248.216.199])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a65de1bsm198800066b.81.2026.12.21.15.55.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 15:55:57 -0800 (PST)
From: =?UTF-8?q?Piotr=20Be=C5=9Bka?= <piotr.beska.dev@gmail.com>
To: andi.shyti@kernel.org,
	jdelvare@suse.com,
	linux-i2c@vger.kernel.org
Cc: linux@roeck-us.net,
	W_Armin@gmx.de,
	matthew.bettencourt@gmail.com,
	rafael@kernel.org,
	Shyam-sundar.S-k@amd.com,
	linux-hwmon@vger.kernel.org,
	linux-acpi@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	=?UTF-8?q?Piotr=20Be=C5=9Bka?= <piotr.beska.dev@gmail.com>
Subject: [PATCH 0/1] i2c: piix4: Fix SMBus race with ACPI firmware on AMD X870/X870E
Date: Tue, 22 Dec 2026 00:55:44 +0100
Message-ID: <20261221235545.25251-1-piotr.beska.dev@gmail.com>
X-Mailer: git-send-email 2.56.1
X-Mailing-List: linux-acpi@vger.kernel.org
List-Id: <linux-acpi.vger.kernel.org>
List-Post: <mailto:linux-acpi@vger.kernel.org>
List-Help: <mailto:linux-acpi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-acpi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-acpi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-acpi+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This follows up on the "SPD5118 Intermittent MR11 Corruption During
Suspend/Resume" thread:
https://lore.kernel.org/linux-hwmon/77e8caab-18b4-4953-8b66-887d5a7b31b1@roeck-us.net/

After digging into it on my board, it turns out to be a race between
i2c-piix4 and ACPI firmware on the shared SMBus, not an spd5118 bug as
such. So far it only seems to hit boards with the discrete USB4
controller, which would explain why it's always X870/X870E.

Hardware here: ASRock X870 Steel Legend WiFi (BIOS 4.70, Ryzen 7
9800X3D, 2x32 GB DDR5, kernel 7.3.10). I traced both sides with
bpftrace.

It happened on several BIOS versions up to the current 4.70, with
kernels from 6.19 to 7.3.

AML names used below. The methods have no real names; where there is
one, it comes from the debug strings in the same AML:

  M009   CpmReadGpio
  M412   (no name) the SMBus I/O expander branch of CpmReadGpio
  M409   CpmReadSmbusByte
  M410   CpmWriteSmbusByte
  \M408  (no name) mutex taken by M409/M410

What happens:

1. During suspend, usb_suspend() wakes up the runtime-suspended USB4
   controller (to set up its wakeup), which powers up its PCIe root port.
2. That runs the port's _PS0 (\_SB.PCI0.GPP8 here) from the "DISCUSB4"
   SSDT, which is AMD's CPM reference code.
3. _PS0 checks a USB4 power GPIO. On this board that GPIO sits on an
   I/O expander at 0x22, on the same SMBus as the DIMMs (0xb00):
   M009 -> M412 -> M409.
4. If spd5118_suspend() is in the middle of a transfer at that moment,
   the AML overwrites the address/command registers under it, and
   piix4's read of MR11 returns 0xff with no error.
5. spd5118_suspend() selects page 0 with a read-modify-write that only
   touches the page bits (2:0), so 0xff becomes 0xf8. Bits 7:4 are
   reserved and don't stick, but bit 3 does, so MR11 ends up as 0x08:
   page 0 with 2-byte addressing turned on.
6. The hub keeps that mode until power is removed, so after a warm
   reboot the BIOS misreads the SPD (2 GB, 3.6 GB or 32 GB instead
   of 64 GB here).

Why nothing stops it:

- The SMBus semaphore doesn't help: piix4 and the AML grab the same bit
  (0x10 in SMBSLVCNT), so the hardware can't tell them apart.
- acpi_check_region() doesn't catch it, because the OperationRegion is
  created inside the method at run time.

The firmware already has a lock for this. Every SMBus access in that
AML goes through M409/M410, which take the root-scope mutex \M408.
It looks like part of AMD's CPM code as well: same name and same
methods on ASRock and ASUS X870(E), and in all 134 dumps with this
code in the linuxhw/ACPI collection (many vendors, older chipsets too).
So the patch makes i2c-piix4 take \M408 as well (acpi_acquire_mutex())
around each transaction.

Taking a firmware mutex by its hardcoded name isn't new: asus-ec-sensors
and cros_ec_lpc do the same, with a name per board picked by DMI. Here
the name comes from AMD's shared code rather than the board vendor, so
one name with a sanity check (M409/M410 must exist with the expected
argument counts) should do instead of a per-board list.

Results:

- stock i2c-piix4: accesses overlapped in 8 of 12 suspend cycles,
  MR11 was 0x08 after cycle 12
- with \M408: 15 of 15 cycles clean, no overlaps; piix4 had to wait
  for the firmware 10 times (~0.6 ms each), MR11 stayed 0x00

Guenter, about not loading piix4 when ACPI reserves the ports: that
would avoid this too, but it would take the SPD (and RGB etc.) buses
away on every board with this code. Since the firmware already brings
its own lock, sharing it looks like the cheaper fix.

It's not just ASRock: the same DISCUSB4 code is in ASUS X870E
firmware, and MSI X870 boot logs load the DISCUSB4 table too.
Quick check whether a board has it:

  sudo dmesg | grep DISCUSB4

Having the table doesn't mean the board is hit, though. It also depends
on whether the vendor wired the USB4 power GPIOs through an SMBus
expander (here they are, at 0x22).

Until this lands, blacklisting spd5118 avoids it. This also fits
Matthew seeing it go away with usbcore.autosuspend=-1: without USB
autosuspend the USB4 controller never has to be woken up during suspend.

Piotr Beśka (1):
  i2c: piix4: Serialize with the AMD CPM SMBus code in ACPI

 drivers/i2c/busses/i2c-piix4.c | 121 ++++++++++++++++++++++++++++++++-
 1 file changed, 119 insertions(+), 2 deletions(-)

-- 
2.43.0

