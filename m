Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.49
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797717508;
	b=NRtskkilbK4NwFy16Oh5+x9ENNV9SSx+tZa5kKMvj7vggpRnsJDCk+zUGBhhmjV+bfGO
	 GsJOosMRqfN4zWE+jI+ld07NJxNE9pcfB8H/8Pub2bsMlf9t+gN3RfFjSPeLNAzSofO6N
	 t8T4ILeHpVkGCu1sF4HI4Is1E/84+wI0arXPv6BdR5R+TiZHXu00ycgvAnLHS+azBnD5a
	 8Kptv1AoHiwBMAAFbfQXdOks0145ZJyfnpxUIgdkCmNZFZiHa5QN3xHO5j6CIj9Tv6t+H
	 bePjJBTDKfsTrxAFP/Bo7TpSF5Ax9aCPc3R0YdDlWCNMZo5e7ZdDpVjTw7qr0z0qrpw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797717508;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type;
	bh=97zPxMYsWdffgNLBvg9DdCJS6ue+OzB4Nd4EiQS8dV8=;
	b=xLWY1wZFyM5swmAuaNopfFPnEH1+xZjUGPHn1NNJQDhRe/w5VcWUboqhLx+DF3qzpAhJ
	 1nSYSDs86E9VUDjLIYSx1nqPtfjp4s4c3LLWujQ+RkeZ++eP0b+vztn/RcxlfJ/82YfQJ
	 bIQhIfWuGQn3v8Xr25GkjT5ADmt27BAyhqMhUD7BkRfEntJGZR5ihUwFrX6F7Ah7eu5Z5
	 ed/gDod9xWv/DE1Pxia4FyU3a+PLKaxzJLEpwjLB6CwN7W4RJjoBvaoNHXJ0ubbz1lzZ2
	 JAK15vlXJkSJoQwYsZ0RZGuleXms1N7DEsCo/C9NbgTh+m1lYd7uB8IL9JBfhlD4oHA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=T85Blkig;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.49
Received: from mail-ej1-f49.google.com (mail-ej1-f49.google.com [209.85.218.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D687B606A333
	for <linux-acpi@vger.kernel.org>; Sat, 19 Dec 2026 21:58:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D687B606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=T85Blkig
Received: by mail-ej1-f49.google.com with SMTP id a640c23a62f3a-c50aaad19fbso354880266b.0
        for <linux-acpi@vger.kernel.org>; Sat, 19 Dec 2026 13:58:27 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797717506; cv=none;
        d=google.com; s=arc-20260327;
        b=RzncVU/uKT5q1W6P0q82KfncYz7gnvOF5GiOxFK4SZFYIwJ/N3oNl7alazbPqrItCn
         ndhLsHZ2yuTmdHGud+KNEyKkMBoRU/BczUz+UXHF00wh68UymewCZLLy3ydAmwv06PRn
         m8hso6uORv2QpMI0uGvT71uHs3P/+z+Du+V6+K6cdJHiMZL59Lsluzhw/bhY4hp8e7vU
         SqjOAa0o38Q8PuwT1OXddDVwXkBVMUMizf3CG2y+VT07gtnsex/1geZzmYKwKZdxLtlR
         MtQVD2DbI99iOXM6l9oDUh7nztdtvi0J1aDGPEdUgMwbGJRaF8ChyTt4vCGgIjCI8iM4
         JGZQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=97zPxMYsWdffgNLBvg9DdCJS6ue+OzB4Nd4EiQS8dV8=;
        fh=kDNGIxOudwWHlSUh+FC+twYNHpxGPe11kIpbfPGiSZc=;
        b=YEfrNPdzYy21vphfPct7MV1ATUnYAr6gHNZvdTKw5h+oX8E2j1XdTI9W/UXWiiA+YP
         KAEh+LhXJgXkIB3VyIOdFqy01clGHuyIzJiKbIFzm0fD7Z5jTJZAINRv0+Hnb5id9ipz
         0+O7h/x/xrDRBeeK4cyungCsZgv3eHZt1225+w0XiFFMxx7bUSIJatVh4jkEtXyd7oGq
         FTuX8++A+kc8BN3HdBXGEx5WjY4xjlM7Sd0SduRtqcUZa23Ne4H6lh+jToPRBNGeVjBy
         d4Y8eyHo/emzNUnIz9f0zdDTvsuMTvC/PXIQ42WZDY8OEQUQ2AbF0+t32bFIOepW6w7p
         ZdQQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797717506; x=1798322306; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=97zPxMYsWdffgNLBvg9DdCJS6ue+OzB4Nd4EiQS8dV8=;
        b=T85BlkigSbGeL54vHpAARtSJKeRRMPAZ1cMTadlfJ6m+IHM+WadpVrWJJXjhnCFEU4
         FSYxp2OVvxcMnXK9ZRPibsLU4Sh6OCwkdAeEoeWWTeq9WE2qZFWLo1vOCHl/oSbhFXVf
         2mCJm2TWetYZF/8a4Ej3F0R5MRlvrgFCCe7PuUIom75SZr2kpx4ZrT2Y4yvYRMqwpgZP
         za71AUUBJXPwUO4oYK5VtKKdNdiiGrIkCAGVmArcF/IrJZPskmgrV/d/OQ+Q1zaKraSF
         PoQ7KFa5jVV6cnBc7K2BaqySXgfmFXTlXch8WYYTf/E6EMS+mThUOzoIUU1qGGNAIpVy
         GPvg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797717506; x=1798322306;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=97zPxMYsWdffgNLBvg9DdCJS6ue+OzB4Nd4EiQS8dV8=;
        b=2qE2/fiN8lnMOkWCmpJtVfsogBgLxPbe2a4lyiufm+w1jkC5AUCj/ZfS5hrIgOu005
         SFHYpZeP29mFfsDX7SouWD1FzPjilxdrbxJ1vn9Q6PZUvcOGdoonVclNCwxBoA+TPRKi
         ucRcAeRzFjF4Gw1ZOLXyO4MyV9qQjmFDBw30tLZNqxeu55x/hqNRj7Mp3cZCMFJ7v7x1
         2K5mxEbr/PvLegQA09DnU8O019gDUQl/mSnVsdGqCePO/lWBHbQ1d04fzkk/oFMt9lz/
         Z4fHTMvaNx4RENDQFk9odEWSGUXRIHJwA5npXQXxIFAzEvEA7/Gk5VQp1IR/VxxWx2Q2
         /VYQ==
X-Gm-Message-State: AB4q+uFv4cRjmvbC7TqZnXK2J/ikzlqGZ9YZlrzyJ8gclM2MSMq3LkYe
	tKs/5J7I08iqQXZJmb5vvVCFWG73/oTUNdUOlHC52MnYwpVmMGZxNqVG/NcNqbXIQrjkVS7DK4F
	BnTNEpH6NxkdfTU4bbsCFmuaQaXL4LXY=
X-Gm-Gg: AZFdTZehPZ2Ct887S6FzFQzKI3uQ07Hea68/+4ra9+hXJlDGPCFFnBYXrblMhuqh1GO
	iYx1fswGwuH2RUO3Aahbr69h2Hf/SQgao4qIY8Q9v4fYonEOd81L+JjuqTc0pp3DLnJCeR++1vB
	a3krdTVMXOVFw5SMxXb2HTjM8xCen8m8285x6fCvdCWFw7CtHvKGzSTGgabAxqzXmPPRJgUPYp2
	9qc6EdsCPFynhZJLqv5wHOGu0VKCO6NFZz3Sheo7Gzcavx1m1PSFc/ytS1nyLRGh/ioDGC8hJp1
	bA0TVA5TkFqbiMO1oUxZ06royt9HKxwmctNqwB9bTnbq0iUb8DQxNr12P+ODReOEL84U6Xcrncl
	g3/nLUNmlU/+/82UX29aSv/EI+Oy6Q5j88qVDzLAW81jgl7dX1U5UuH7fP3A=
X-Received: by 2002:a17:907:96a0:b0:c55:822b:18ca with SMTP id
 a640c23a62f3a-c599c6e1720mr137668166b.18.1797717506010; Sat, 19 Dec 2026
 13:58:26 -0800 (PST)
X-Mailing-List: linux-acpi@vger.kernel.org
List-Id: <linux-acpi.vger.kernel.org>
List-Post: <mailto:linux-acpi@vger.kernel.org>
List-Help: <mailto:linux-acpi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-acpi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-acpi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-acpi+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: Brian Cardozo Unrein <cardozounreinbrian@gmail.com>
Date: Sat, 19 Dec 2026 18:57:37 -0300
X-Gm-Features: Aa3M54rKsI196GcFiYLnlMPe_578Ks3fVoNwGJx126-Gxmxb-lBYNmw1WFIFbeA
Message-ID: <CA+WDs20cUSM48PMf5yFuEpot1-Mz6v3FDpCkpnuj7nMSSrUagw@mail.gmail.com>
Subject: [REGRESSION] tpm_crb: missing /dev/tpm0 on MSFT0101 with _CID PNP0C31
 after platform_driver conversion
To: "Rafael J. Wysocki" <rafael@kernel.org>, Jarkko Sakkinen <jarkko@kernel.org>, 
	Peter Huewe <peterhuewe@gmx.de>
Cc: linux-acpi@vger.kernel.org, linux-integrity@vger.kernel.org, 
	regressions@lists.linux.dev, Thorsten Leemhuis <linux@leemhuis.info>, 
	Jason Gunthorpe <jgg@ziepe.ca>, Len Brown <lenb@kernel.org>
Content-Type: text/plain; charset="UTF-8"

Hi,

Commit 48fe2cddc85c ("tpm_crb: Convert ACPI driver to a platform one")
caused a regression on systems whose firmware exposes Intel PTT (TPM 2.0
CRB) with both _HID=MSFT0101 and _CID=PNP0C31: /dev/tpm0, /dev/tpmrm0,
and /sys/class/tpm/tpm0 are no longer created on 7.x kernels (tested on
Arch Linux linux 7.3.6-arch1-2 and linux-cachyos 7.3.x; working on
6.18.66-2-cachyos-lts).

#regzbot introduced: 48fe2cddc85c
#regzbot title: tpm_crb: missing /dev/tpm0 when MSFT0101 also declares
_CID PNP0C31
#regzbot link: https://github.com/CachyOS/linux-cachyos/issues/1200

Cause (still present on mainline a7074f67f842):

48fe2cddc85c assumed that whenever struct acpi_driver binds to an ACPI
device object, the ACPI core already creates a corresponding platform
device. That does not hold when _CID is PNP0C31:

- drivers/acpi/acpi_pnp.c:25 lists {"PNP0C31"} in acpi_pnp_device_ids[],
  and acpi_pnp_attach() (lines 342-346) unconditionally returns true.
- In drivers/acpi/scan.c:2457-2464, because acpi_scan_attach_handler()
  returns > 0, acpi_default_enumeration() is never called and no
  platform_device is created for MSFT0101:00.
- tpm_crb_acpi (drivers/char/tpm/tpm_crb.c:919-929) is now a
  platform_driver matching MSFT0101, so crb_acpi_probe() (line 786)
  never runs.
- tpm_tis (drivers/char/tpm/tpm_tis.c:138-162) rejects the device with
  -ENODEV in check_acpi_tpm2() because the TPM2 ACPI table uses CRB
  rather than ACPI_TPM2_MEMORY_MAPPED.
- Booting with pnpacpi=off does not help: pnpacpi_disabled
  (drivers/pnp/pnpacpi/core.c:295-317) only skips PNPACPI registration,
  not acpi_pnp_init() (drivers/acpi/scan.c:2909), so acpi_pnp_handler
  still claims the ACPI device node and prevents platform device creation.

Observed state on my machine (Gigabyte H110M-H, BIOS F28a 07/31/2024,
Intel Core i5-7600, Intel PTT enabled, Device Select = TPM 2.0):

  Broken (7.3.7-2-cachyos; also reproduced on Arch linux 7.3.6-arch1-2):
    kernel: ACPI: TPM2 0x00000000AA57F978 000034 (v03 ALASKA A M I
00000001 AMI  00000000)
    (no tpm_crb / tpm_crb_acpi messages at all)

    /sys/bus/acpi/devices/MSFT0101:00:
      status: 15
      hid: MSFT0101
      cid: PNP0C31
      path: \_SB_.TPM_
      modalias: acpi:MSFT0101:PNP0C31:
      physical_node -> ../../../pnp0/00:00

    /sys/bus/pnp/devices/00:00:
      id: PNP0c31
      resources: state = active, mem 0xfed40000-0xfed4087f

    With pnpacpi=off:
      /sys/bus/acpi/devices/MSFT0101:00/physical_node: No such file or directory
      /dev/tpm*: No such file or directory

    bootctl status: TPM2 Support: firmware only, driver unavailable

  Working (6.18.66-2-cachyos-lts):
    kernel: tpm_crb MSFT0101:00: [Firmware Bug]: ACPI region does not
cover the entire command/response buffer. [mem 0xfed40000-0xfed4087f
flags 0x200] vs fed40080 f80
    /dev/tpm0, /dev/tpmrm0 present
    /sys/class/tpm/tpm0/tpm_version_major: 2
    /sys/class/tpm/tpm0/pcr-sha256 present (PCR 0-23)
    bootctl status: TPM2 Support: yes

Other affected Intel 100-series AMI/PTT systems reported with the same
pattern (MSFT0101 + _CID PNP0C31, TPM2 start_method 7 / CRB, control
area 0xFED40040, no MSFT0101 platform device):
- Acer Aspire GX-783 (H110, i7-7700, BIOS F22)
- Gigabyte Z170X-Gaming 7 (i7-7700K, BIOS F22m)
- Gigabyte Z170X-Gaming 3 (i7-7700K, BIOS F22j)
- Gigabyte GA-Z170X-Gaming 3 (i5-6600K) and G1.Sniper B7 (B150, i7-6700):
  https://github.com/ublue-os/bazzite/issues/6435

Full CachyOS report and logs:
  https://github.com/CachyOS/linux-cachyos/issues/1200

Possible fix direction:
Removing PNP0C31 from acpi_pnp_device_ids[] unconditionally would break
legacy TIS/FIFO TPM devices bound via tpm_tis's pnp_driver. A minimal
fix for stable/mainline could have acpi_pnp_attach() return 0 when
id->id is "PNP0C31", acpi_device_hid(adev) is "MSFT0101", and the ACPI
TPM2 table exists with start_method != ACPI_TPM2_MEMORY_MAPPED, so
acpi_default_enumeration() creates the MSFT0101 platform device for
tpm_crb_acpi while leaving legacy PNP0C31 and FIFO MSFT0101 devices
untouched. Alternatively, reverting 48fe2cddc85c (and follow-up
ddd3380 "tpm_crb: Check ACPI_COMPANION() against NULL during probe")
would restore 6.18 behavior until a fuller conversion/fix lands.

I have not tested a vanilla mainline build or a patch yet, and I am
happy to test a proposed patch on the Gigabyte H110M-H.

Best regards,
Brian Cardozo Unrein
