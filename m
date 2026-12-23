Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.45
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797987044;
	b=zgFVwRF7YR7EB/mGiU9ylrpqx+km9hCY6K7oa6Dpb0Rv+QG2iD2kBvVozk1aiFlmS3tL
	 YSCHhT/ZTNk3wJykh0QHc9VYr4erkXIcJuKCTBzw6r01s5qDdb1cwCtbvuvvfJaSW+xA3
	 KTq9AVGpSGbE3nVTbSuxAVc7m3gozMOMXv5G8Yvb44jIp+YRzZJskxkBlVUS+X6sJsRfl
	 ZyUabyJEftI134QvBq6hMbohUAKiKFsm7B+YRNl0fAofPJ3g6aqM7FshVzwcj5ijUN+Br
	 gWzKEWIsygnqQBNDPuXXQN3rzhzBR+wiv51iizW/yAFDVjUEpGN6Zl4dBNO4UMY9kYQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797987044;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=EgYbUiCyHi6SM+pkZvlVdPiDrsvMNY4Q8qKRA49cP/U=;
	b=VGmQ41I4jEKSbiW1zikFFcdGFUwEa+DtB2jRkhnNBhDA54odlY00SSe8ivk2ItQwtcqC
	 EexqeKqOWzQrssiemhaYw5cqIqajZBj8btQ/NkgA1oa7H4ODGhsmEgMZUUhqC6Gl97AWG
	 F/d39RQG2epmCfDC5YMwxiSrTJwpWoUm9nrf8sW6cAPzGB9x2peWzqPKJcCF6wbDlX1X0
	 OQl4k0NAItVLfupscBHjP6EtzK+9o6pDf9hpWPv90b1rdV/INCOOZL7AlrnAofyEs9EXF
	 37+KJq6ugkiUbadCWpCa3xqa9XZy/F0wJmtB52xIweHGMLUKguGhjxGn1k3sMRYybOQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wB6ZK9Iy;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.45
Received: from mail-ej1-f45.google.com (mail-ej1-f45.google.com [209.85.218.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6BE4C606A31A
	for <linux-acpi@vger.kernel.org>; Wed, 23 Dec 2026 00:50:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6BE4C606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wB6ZK9Iy
Received: by mail-ej1-f45.google.com with SMTP id a640c23a62f3a-c598f0c533fso202621166b.0
        for <linux-acpi@vger.kernel.org>; Tue, 22 Dec 2026 16:50:44 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797987043; cv=none;
        d=google.com; s=arc-20260327;
        b=BZIpP0WqZO/xBjtny93KJ24HBqo5Z8+K80x5Xm92KBi2lQMbxDuxx5PkPyXw5CEgN2
         A668/teAJov6oeV0eSR4j6ptDjt0mFBRQSJxxNGlGbekTSZrHGV4NBDrVOSCmIiICX/X
         Vt1IJgFYFv1tc3HuvNTcSWpBcfRPoFgtoQdH5cjP3Ws+XVVKvLdD/MGlJykLEuEBGdBT
         x8CnsA2W0oZVpn52+rgiaswH2gRaX05OjArRDSx/QetHdArjDV1VXmuzwTTeDzZ8r9ed
         wTIppNRyIrCx+6w/XgOBFVKWhZ3JfQSuTjKLEqI7QxqUy2Wr4JqMyAoRhSTbXSM2ot3/
         Bo2w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=EgYbUiCyHi6SM+pkZvlVdPiDrsvMNY4Q8qKRA49cP/U=;
        fh=P60VwIFR+m9aiSlp/QzITFDWfhWoFZeKub4PsFyJSbQ=;
        b=k2pxvLuPC3yNKeask1MSVdsgCK60J7VzBtDU2nk9ttslAZA2eOCyhubDcf/QYnFAxm
         K3mua04uDHLR9Vh3lrcZuv92dBtF3OMio2bFS8pHuln/CQXlJlPSCNhmqxYP76e7KVTv
         NwiZ7iZwtHpUK93dgujIep+vLFIpj3HZx8hoda7ixsvmSN4OgGDXsA7Q5lM87/eP8dhl
         jktqXVS7CyeTWBT0XZAE9DRp4ub50hmkZ6yedIh20yILPL/rQJ4E1YulqAG2ISbAMxeV
         hYBT9GBPE8iHHtMhWJp03QtpneQ2VgBhyHJDSGQpoGb//hotMf8DhqfMp0ooG5OZowmT
         +Wtg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797987043; x=1798591843; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=EgYbUiCyHi6SM+pkZvlVdPiDrsvMNY4Q8qKRA49cP/U=;
        b=wB6ZK9Iy7cGgbM0c4/13P9PRMua25bRdvhOGebZI+pdoK1VPCKxxhKUqdE9jCA1Nh/
         kuGgJkHzjKCSqOV1hVIhcESZh0X1F7dNgm2wtRe/WVNXVXmVfHr03XHe1an4jGm8AF/q
         YoCiWvrD9Bu6JI9S8SICf3DcC/wW0oiUGiCu/Sc74rXIkNST/pSUNzPWRa3tHWskghPC
         3iESV/4Cb32bPFcgdDe6ICpl7KsOb+OBZEGcmPDrR5jo/xeqtxZVfCrdTrf/P5/1pTaP
         rnyXmsbWilXiSPTkNbBDAkyP2WF2QMhUoRK7AmF0HnLVD7RkK8SaoR1E4ytxLcjN2HQC
         080w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797987043; x=1798591843;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=EgYbUiCyHi6SM+pkZvlVdPiDrsvMNY4Q8qKRA49cP/U=;
        b=uS6wjxhaUinBAztEbrfMvDMwSt2/8yXIWqI0FhgTLYXDwpIBQcUXa9dC+P4GeDq/kX
         GpXICs2ME/km5nthRx2hFN/s5k68RTGNkZVUDiDMZcOAyNMKGzbey+vD+uIkV6/pczJB
         /HpIkAcKEuIid7WGdxNwUpvnGATjEXjdkTXUpMCMMNmNSF331xStIxuWAhw2K952gjog
         Ouv3tqDUEDVmFiarzBbPVtLArL4KytL2t0Y9wk6ANqkH+Z/dA+ittUgt8gqYN7JQmgER
         Dexg3/Q9uM1AlKIsIwqbXmuxdjsmGYYbMASGAnVD+nR7UVy4YfbcxB25wl8aP5LJPS1d
         Er9Q==
X-Forwarded-Encrypted: i=1; AL+hErGeo+0hv8IR7BLk6aFAoD6FQf/oTlYqsPR+oY6HLWsPpSVGtKyM/xbIU3k/fsVcfF3LiWqHK/hVaTDq@vger.kernel.org
X-Gm-Message-State: AB4q+uGSKF9eyMny7prInOQxyrCNZaaIznyJfKtM5sCPUZYLEOqvrwyc
	MRYl43QPa/AvZ8Zz7CWdza78vPgckpl/IHaf/L1AYiGc0Rw3QgdayucvdgPFrC7e4hq1wZKXESR
	L2qa4aRv01ktouuhw6iM9C8hQJl4PeI0=
X-Gm-Gg: AZFdTZeSaPa/yk450Rs/NV1FWJq6tqfRrYl3PMfGheZiLTDPfbhJUCM4cstZENba82G
	OjAC8L/JJBwz1Rb/s3Q4fnhWwi9cNa0PvukQr+aEVQ1JjxDpF2bWZTZAZsi2Po48Rm6W6sk37wf
	SX2+AWD8cCNnO2viOg9s01KeKqsXHt+6nAjS+06LYYQH/hJRvQ2P7LgixnFdZKFCqHxrZw4Lr0J
	rJy22gjPoV5/k2n3EDk88Mg3w42oaR8eQ2IH5tQZU+Q7a4Ym/nJRlpwUOJD5rLOTKTXJ8H83DGR
	v95+Ta648jY/mJCy6hs14WpkcgHCzbIlbgbWSUlfiNyL4Yk7qjmrr8Hhpn8VJj1WvLMeL8msYfx
	TKgKiYsygTBaC4aJhkOXbYgX2g7CJw5VyRQHFiNXa9a03aFdPEtvctM+A6wM=
X-Received: by 2002:a17:906:7305:b0:c50:6505:624 with SMTP id
 a640c23a62f3a-c59ea93c0cfmr284734566b.43.1797987042490; Tue, 22 Dec 2026
 16:50:42 -0800 (PST)
X-Mailing-List: linux-acpi@vger.kernel.org
List-Id: <linux-acpi.vger.kernel.org>
List-Post: <mailto:linux-acpi@vger.kernel.org>
List-Help: <mailto:linux-acpi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-acpi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-acpi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-acpi+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <CA+WDs20cUSM48PMf5yFuEpot1-Mz6v3FDpCkpnuj7nMSSrUagw@mail.gmail.com>
 <ayr0ZezQFInyqjLb@kernel.org>
In-Reply-To: <ayr0ZezQFInyqjLb@kernel.org>
From: Brian Cardozo Unrein <cardozounreinbrian@gmail.com>
Date: Tue, 22 Dec 2026 21:49:36 -0300
X-Gm-Features: Aa3M54p5f0ricUJid3Ak5-rhbc5VN51Mb6waxH92J_SMUN4TyNE_y1lWAlU0gjo
Message-ID: <CA+WDs22wgKgT3D2XN6JF54RY43R_qKh0WAQThGrddjAA-LPDgQ@mail.gmail.com>
Subject: Re: [REGRESSION] tpm_crb: missing /dev/tpm0 on MSFT0101 with _CID
 PNP0C31 after platform_driver conversion
To: Jarkko Sakkinen <jarkko@kernel.org>
Cc: "Rafael J. Wysocki" <rafael@kernel.org>, Peter Huewe <peterhuewe@gmx.de>, linux-acpi@vger.kernel.org, 
	linux-integrity@vger.kernel.org, regressions@lists.linux.dev, 
	Thorsten Leemhuis <linux@leemhuis.info>, Jason Gunthorpe <jgg@ziepe.ca>, Len Brown <lenb@kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Sorry about the previous email, English is not my first language so I
used an LLM to write it. Here is a short summary translated from
Spanish:

On 6.18.66-2-cachyos-lts my TPM 2.0 (Intel PTT) works and creates
/dev/tpm0. On 7.3.x (and Arch 7.3.6-arch1-2) /dev/tpm0 is missing and
there is nothing from tpm_crb in dmesg, so I can't use the
linux-cachyos-eac kernel (eac-setup fails with no TPM 2.0 found).

My hardware is a Gigabyte H110M-H (BIOS F28a, i5-7600) with Intel PTT
enabled. In sysfs, MSFT0101:00 has hid MSFT0101 and cid PNP0C31, and
points to pnp0/00:00 with no driver. Booting with pnpacpi=3Doff still
doesn't create /dev/tpm0.

Other users on Intel 100-series boards (H110/Z170) reported the same
thing in my CachyOS issue:
https://github.com/CachyOS/linux-cachyos/issues/1200

Thanks,
Brian

El mar, 22 dic 2026 a las 19:06, Jarkko Sakkinen (<jarkko@kernel.org>) escr=
ibi=C3=B3:
>
> On Sat, Dec 19, 2026 at 06:57:37PM -0300, Brian Cardozo Unrein wrote:
> > Hi,
> >
> > Commit 48fe2cddc85c ("tpm_crb: Convert ACPI driver to a platform one")
> > caused a regression on systems whose firmware exposes Intel PTT (TPM 2.=
0
> > CRB) with both _HID=3DMSFT0101 and _CID=3DPNP0C31: /dev/tpm0, /dev/tpmr=
m0,
> > and /sys/class/tpm/tpm0 are no longer created on 7.x kernels (tested on
> > Arch Linux linux 7.3.6-arch1-2 and linux-cachyos 7.3.x; working on
> > 6.18.66-2-cachyos-lts).
> >
> > #regzbot introduced: 48fe2cddc85c
> > #regzbot title: tpm_crb: missing /dev/tpm0 when MSFT0101 also declares
> > _CID PNP0C31
> > #regzbot link: https://github.com/CachyOS/linux-cachyos/issues/1200
> >
> > Cause (still present on mainline a7074f67f842):
> >
> > 48fe2cddc85c assumed that whenever struct acpi_driver binds to an ACPI
> > device object, the ACPI core already creates a corresponding platform
> > device. That does not hold when _CID is PNP0C31:
> >
> > - drivers/acpi/acpi_pnp.c:25 lists {"PNP0C31"} in acpi_pnp_device_ids[]=
,
> >   and acpi_pnp_attach() (lines 342-346) unconditionally returns true.
> > - In drivers/acpi/scan.c:2457-2464, because acpi_scan_attach_handler()
> >   returns > 0, acpi_default_enumeration() is never called and no
> >   platform_device is created for MSFT0101:00.
> > - tpm_crb_acpi (drivers/char/tpm/tpm_crb.c:919-929) is now a
> >   platform_driver matching MSFT0101, so crb_acpi_probe() (line 786)
> >   never runs.
> > - tpm_tis (drivers/char/tpm/tpm_tis.c:138-162) rejects the device with
> >   -ENODEV in check_acpi_tpm2() because the TPM2 ACPI table uses CRB
> >   rather than ACPI_TPM2_MEMORY_MAPPED.
> > - Booting with pnpacpi=3Doff does not help: pnpacpi_disabled
> >   (drivers/pnp/pnpacpi/core.c:295-317) only skips PNPACPI registration,
> >   not acpi_pnp_init() (drivers/acpi/scan.c:2909), so acpi_pnp_handler
> >   still claims the ACPI device node and prevents platform device creati=
on.
> >
> > Observed state on my machine (Gigabyte H110M-H, BIOS F28a 07/31/2024,
> > Intel Core i5-7600, Intel PTT enabled, Device Select =3D TPM 2.0):
> >
> >   Broken (7.3.7-2-cachyos; also reproduced on Arch linux 7.3.6-arch1-2)=
:
> >     kernel: ACPI: TPM2 0x00000000AA57F978 000034 (v03 ALASKA A M I
> > 00000001 AMI  00000000)
> >     (no tpm_crb / tpm_crb_acpi messages at all)
> >
> >     /sys/bus/acpi/devices/MSFT0101:00:
> >       status: 15
> >       hid: MSFT0101
> >       cid: PNP0C31
> >       path: \_SB_.TPM_
> >       modalias: acpi:MSFT0101:PNP0C31:
> >       physical_node -> ../../../pnp0/00:00
> >
> >     /sys/bus/pnp/devices/00:00:
> >       id: PNP0c31
> >       resources: state =3D active, mem 0xfed40000-0xfed4087f
> >
> >     With pnpacpi=3Doff:
> >       /sys/bus/acpi/devices/MSFT0101:00/physical_node: No such file or =
directory
> >       /dev/tpm*: No such file or directory
> >
> >     bootctl status: TPM2 Support: firmware only, driver unavailable
> >
> >   Working (6.18.66-2-cachyos-lts):
> >     kernel: tpm_crb MSFT0101:00: [Firmware Bug]: ACPI region does not
> > cover the entire command/response buffer. [mem 0xfed40000-0xfed4087f
> > flags 0x200] vs fed40080 f80
> >     /dev/tpm0, /dev/tpmrm0 present
> >     /sys/class/tpm/tpm0/tpm_version_major: 2
> >     /sys/class/tpm/tpm0/pcr-sha256 present (PCR 0-23)
> >     bootctl status: TPM2 Support: yes
> >
> > Other affected Intel 100-series AMI/PTT systems reported with the same
> > pattern (MSFT0101 + _CID PNP0C31, TPM2 start_method 7 / CRB, control
> > area 0xFED40040, no MSFT0101 platform device):
> > - Acer Aspire GX-783 (H110, i7-7700, BIOS F22)
> > - Gigabyte Z170X-Gaming 7 (i7-7700K, BIOS F22m)
> > - Gigabyte Z170X-Gaming 3 (i7-7700K, BIOS F22j)
> > - Gigabyte GA-Z170X-Gaming 3 (i5-6600K) and G1.Sniper B7 (B150, i7-6700=
):
> >   https://github.com/ublue-os/bazzite/issues/6435
> >
> > Full CachyOS report and logs:
> >   https://github.com/CachyOS/linux-cachyos/issues/1200
> >
> > Possible fix direction:
> > Removing PNP0C31 from acpi_pnp_device_ids[] unconditionally would break
> > legacy TIS/FIFO TPM devices bound via tpm_tis's pnp_driver. A minimal
> > fix for stable/mainline could have acpi_pnp_attach() return 0 when
> > id->id is "PNP0C31", acpi_device_hid(adev) is "MSFT0101", and the ACPI
> > TPM2 table exists with start_method !=3D ACPI_TPM2_MEMORY_MAPPED, so
> > acpi_default_enumeration() creates the MSFT0101 platform device for
> > tpm_crb_acpi while leaving legacy PNP0C31 and FIFO MSFT0101 devices
> > untouched. Alternatively, reverting 48fe2cddc85c (and follow-up
> > ddd3380 "tpm_crb: Check ACPI_COMPANION() against NULL during probe")
> > would restore 6.18 behavior until a fuller conversion/fix lands.
> >
> > I have not tested a vanilla mainline build or a patch yet, and I am
> > happy to test a proposed patch on the Gigabyte H110M-H.
> >
> > Best regards,
> > Brian Cardozo Unrein
>
> Please write something understandable in your own words.
>
> I will otherwise have to rewrite that LLM dump into compreheable
> summary myself (manually otherwise there is no understanding).
> Not gonna do that.
>
> Br, Jarkko
