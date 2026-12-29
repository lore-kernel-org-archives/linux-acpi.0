Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.172
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798559792;
	b=TnWFsXhu3SgUZdGH98xg86elE5Y+C4Ceyqo+TYxqLqgBFpv/ltjuXI3upNKqXtwXsKez
	 fFi8RlQa171Pf9Sx1nTtEYDnqlsplHu3wQfZqHGAAmaoRB2z+YuYkxpE0cId4XglPLE5d
	 a/w3NzdF0uiUxOtKvAePANcIJQZvnGpcb4E8xA1o/gANTAGtzaAUk+h8Il8X8Z5sfkJdv
	 WRGTTAcXdnBkTicVji28cnmHHJdS+Ld6NzbVyMydDo3/K/p73J603yMWJwlwNnGBCvpjY
	 pogsMfZsQZMrA9ZVGCJp+azpUCbZA4Co2m4VLr1f4ccBHeMS+nV2bIKeaZjUO0dxr6w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798559792;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=D3d8kCFgbSn7U1wE6tcviVNyVdIfKSnw3pLuVtDYotw=;
	b=h8kYdp/iV0dsCYRQDUnQkUVLYi0Ob6B4soslF7K2afouQArEXxtYGdhEc/60Sv5nlBI/
	 1AuhnmPTvxCG56oVOjDziEMcGwgDqGWJ65q8yNybiV1LALBbZknW96L8uLrS941hWyFRu
	 Qsbc2iI4c8YU9Kk6FCAQnkuKmjpcwh2qgQPB5u6E2ot2aBs4hPfm0c/PVN5XgS/YbIjmQ
	 1bw2vfrPzzdizcaAP0oaI53n9fXyYUojKlq/OrO2DbCWShTNxpLSGp/QRJhpvE4sChGdN
	 UHF/ByI0eBgnT8DZyYZLP6rqlkib0hS9LCOmH73M1TsH8vvr5sujyH2WHA9jI4tQFhA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yYaHcKGs;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.172
Received: from mail-oi1-f172.google.com (mail-oi1-f172.google.com [209.85.167.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 610B0606A31F
	for <linux-acpi@vger.kernel.org>; Tue, 29 Dec 2026 15:56:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 610B0606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yYaHcKGs
Received: by mail-oi1-f172.google.com with SMTP id 5614622812f47-51f2e9e6987so3612768b6e.1
        for <linux-acpi@vger.kernel.org>; Tue, 29 Dec 2026 07:56:32 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798559791; cv=none;
        d=google.com; s=arc-20260327;
        b=m0QCZJRY+fifC7hMxSPuV6HfSAYNqxyYT5Xz9RWvd1sNlRRkxI5Sdh/BudHYSdROIP
         85gJROWEbzdDOVi2yuimefzeWHrpTDvbUWnE0RmDmkxMUD1Wyxzg7QDsKyM71ig6//lS
         027ePNWb1vSQujRZezrU4h1YPNHfkHVwn5ubwMp6chPLguH9cVrq+22kJcfIwtYzk4fZ
         nnPw8Ze7sbwJ+l1lsyRBHHtDQcYLY3Lyxj4pG9rNCFW+gFS1+/LnlmJPwPmbva04QsVK
         8Cirg8YQ8Jmy4MhN+3DlRXrdeRE3JS3o+oiPPgNVI1AoELlxe6sAJxS1I8GnjG/lenvE
         5IVg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=D3d8kCFgbSn7U1wE6tcviVNyVdIfKSnw3pLuVtDYotw=;
        fh=trkgia3e3ImNACrW+NiuHuc0vJMryTQNkHeGrnN4jt0=;
        b=ds9Hj/9O5sixIlFPBeaWvz3ZKIbmXZzsimr7WylMzc3byRX1rhA+CP2CgnZ9ZTs/ij
         XgPw0g5OGnMtYA/o4UcLT1cq7NuHFHfUBPPPhBribn+m+avQjomd1RS+fs5zGeePp4Vi
         wn9TIPz7bXE8+LldtIeNQhEJVQ02JTV8qMEzeTRanA1MsGhNpcdmS+zjjbcsr3XBRner
         cY/ejXI+7rVgC0ceV+OnQVD9G8YzmFCQqiJ8OWYcJQX3wLmPeVRG80FNGzNYas40I/EB
         iH/f68zy83+j8+Sj8GgOY2lWxjdkoealsXE/dHnaDOptpeFPd5aNVykD7lJP40hoT+WE
         GEUA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798559791; x=1799164591; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=D3d8kCFgbSn7U1wE6tcviVNyVdIfKSnw3pLuVtDYotw=;
        b=yYaHcKGs8hc7HEFTu5fzx++COG0qjIVybThxBJ2OHEecn6R4nglvahiVhS9UCIpN8R
         6Jt+gYiB9uVIz1413GADYwUwVArd0vW7Shso1GQ7EwnymTJJpwYDUZtHyQwDhgzR4xUn
         XTiJdQ08BqeJJVBfOm2QVAaZYZikjA/PyxfDOqyKkqLD5VXa77eHamcYsHXGy6Xyd7K+
         9lAThbbuh8O8DeRcK3Li811vQc/sQAdGIsPHq9zedvSEf8nJO/H9EMj+qYT38cSGQKdD
         PYbN7YHCzWIipXOO3j8650/QQjZA6s3RhI1Bkp7R+WmAWZAQODTQjtQNft8maTFTvUJj
         vGsw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798559791; x=1799164591;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=D3d8kCFgbSn7U1wE6tcviVNyVdIfKSnw3pLuVtDYotw=;
        b=XWg0ZWVhs8fVYWra0/lZ30MaExyXvZY7MEn92nEsE7iIUFKiD1Iud26VxUUkQAvlbC
         XEywKRera02tApgpSdIUwToEUVWogwKzbk/ENu78AnR+q6cY/SEEfYVf133HTzNs11od
         uV9xaEYYTcTFcPynav8g60YphKt1mAYeT4a12d/K0ohOgJI11hzWGXaTP6Cx43bih4ys
         igRSXi9i4Lau1+VqGPcpa+PyyYI7WXrqXmHmaG/O69c4BuKJ3/rcVd4KZwlCDsryc1M7
         d0YSRzVV+6o3w4F/LfcaFBf59QfYdjeEj5hTThv0WfylBai/NVpay49DrPl/NsVPQs5d
         fKtQ==
X-Forwarded-Encrypted: i=1; AL+hErGIvgE1k4HO4Vq+OBZ07PFZiHQaTCTpmRfTfqKyFTKkLjvAYkk/70SIlyp0rMRbbR4ypYl6Hwsqjbh2@vger.kernel.org
X-Gm-Message-State: AB4q+uHizoiaPfMiVpcdgl9xCNncS4czNVLD+lQvnKF4FvKiCrvOhgi4
	18l/1SyG8Loi1fQY00gcj+exK2cvwfSnKu6Do75Pt4bX2FWggoex4MsWrLiEYASlblMQFXXILxg
	VTMxN+MSTYnv0uBkhmgJTLHJb05wet5wswQTduro=
X-Gm-Gg: AZFdTZfwPBxuHoM0gcThkUrYZ1dsXjtSEAg47Sz2jgBfPnZwrbTK9CE4H2y2m3yQ1wF
	WEnaXNJpzI0YnCdQR4Qb34xM1AlbtpMAYB+f0oorVDHrKpOYKQT++xCNrOsqqFInNR5vxJHAtb2
	bMaLeXd3xcPc4FzurBPX2vv/Q4x0H43rJlE0berstCdeRKkOR57GtL8sUVIW8ozBupPyJgdfOxI
	8s8Y3PBmhlgQo/FVTHPchZkZGHX7diXSLjW4n2XZPkrNiaBDJ5t12wIbf06mkOo7qbQ3tFrRsKH
	KBKBRkwJWs2Y1yKrTaUNY7ew57ZcD7TNAhSdLpwBC8VTkHU0NGruz+pf/kLnv5GDvxpbbJXuoue
	fmLFfVzR/+Grs7yd2dlmB0uQleF6ptHHmvyGKBDUkNEndRVGuH3d4h5nTCa00DHFn7P5zyzAS3B
	dKVfQ/1dOzgesGRDg=
X-Received: by 2002:a05:6808:309e:b0:586:8037:b947 with SMTP id
 5614622812f47-5892e28e361mr15856607b6e.49.1798559791295; Tue, 29 Dec 2026
 07:56:31 -0800 (PST)
X-Mailing-List: linux-acpi@vger.kernel.org
List-Id: <linux-acpi.vger.kernel.org>
List-Post: <mailto:linux-acpi@vger.kernel.org>
List-Help: <mailto:linux-acpi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-acpi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-acpi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-acpi+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: Leonardo Rezende <06rezendel@gmail.com>
Date: Tue, 29 Dec 2026 12:56:20 -0300
X-Gm-Features: Aa3M54oDwQz2gYYDs2Nlbi6A6edik4zJi25c6GVn0AM5irFdwHntjXTGMd0-JK0
Message-ID: <CAES=Ezo4gerfV59N+B+KjY4RzfTOnC8CPebSG+P+9Sv3S1bUag@mail.gmail.com>
Subject: [BUG] acpiphp hot-removes soldered RTX 3050 on Lenovo LOQ 15IAX9E (83ME)
To: linux-pci@vger.kernel.org, linux-acpi@vger.kernel.org
Cc: Bjorn Helgaas <bhelgaas@google.com>, "Rafael J. Wysocki" <rafael@kernel.org>, Len Brown <lenb@kernel.org>
Content-Type: text/plain; charset="UTF-8"

Hi,

I filed a Bugzilla report two weeks ago for a reproducible acpiphp
hot-removal bug on this laptop and am forwarding a summary here:

Link: https://bugzilla.kernel.org/show_bug.cgi?id=222417

Hardware and software:
- Sys Vendor: LENOVO | Product Name: 83ME | Product Version: LOQ 15IAX9E
- Board: LNVNB161216 | BIOS: Q8CN22WW (04/17/2026)
- CPU: Intel Core i5-12450HX (Alder Lake-HX)
- Root Port: 0000:00:01.0 [8086:460d] rev 02 [17aa:380a], \_SB_.PC00.PEG1
- dGPU: 0000:01:00.0 NVIDIA RTX 3050 6GB [10de:25ac] rev a1 [17aa:3da0],
  \_SB_.PC00.PEG1.PEGP
- dGPU Audio: 0000:01:00.1 [10de:2291] rev a1 [17aa:3da0],
  \_SB_.PC00.PEG1.NHDA
- Kernel: 7.3.6-17-omarchy through 7.3.11-1-omarchy (custom Arch kernel)
- GPU driver: nvidia-open 620.85.02 (out-of-tree, TAINT_OOT_MODULE)

Problem:
The discrete RTX 3050 is soldered to the motherboard, but firmware
exposes both native PCIe surprise hotplug on 0000:00:01.0 and an ACPI
_EJ0 method on \_SB_.PC00.PEG1.PEGP.

During runtime PM D0 -> D3cold transitions (~25 s after waking the GPU
with nvidia-smi) and during S3 suspend/resume, acpiphp triggers removal
of both GPU PCI functions with no acpiphp messages at default loglevel:

  [drm] [nvidia-drm] [GPU ID 0x00000100] Removing device
  [drm] [nvidia-drm] [GPU ID 0x00000100] Unloading driver
  NVRM: Attempting to remove device 0000:01:00.0 with non-zero usage count!

After this occurs:
- 0000:01:00.1 disappears from /sys/bus/pci/devices/
- /dev/dri/card1 disappears and nvidia-smi reports no devices
- 0000:01:00.0 stays stuck in D0 (+9.8 W idle: 14.6 W -> 24.4 W)
- Reboot hangs on a black screen during shutdown

Isolation:
- Unbinding pciehp from 0000:00:01.0:pcie004 removes /sys/bus/pci/slots/1,
  but the same removal still happens 25 s after waking the GPU.
- Booting with acpiphp.disable=1 (leaving pciehp at default) prevents
  the removal across repeated runtime PM D0 <-> D3cold cycles, S3
  suspend/resume, and reboots.

Full acpidump and lspci -vvvnn outputs are attached to Bugzilla #222417.

Note: this has not yet been tested on unpatched mainline or with
nouveau/unbound GPU, and I have not captured a boot with
dyndbg="file drivers/pci/hotplug/acpiphp* +p" yet.

Would a DMI quirk or an ACPI _EJ0 check make sense for this machine, or
would you prefer a dyndbg trace / mainline test first? Happy to test
patches or collect additional logs on this hardware.

Best regards,
Leonardo Rezende
