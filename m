Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=74.125.82.173
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1796703154;
	b=zdXUc/RDG9eeW96cExtqJaPo1N7wvpEqqwFb7xZvzDX8JrZuBN5Hyyc7xEB3VwO0gG/q
	 B9Sf8Y7M3vff4jjeqDXl+uY7MGseIR5WQooNEJ/7tR+/P+G1h9A0I++b1kNHnS01naB8Z
	 mChtB2VxOtYNy+EvMDwoPdbX/ySR8JVj72krvyaLHswYTeEmbP8cIXW17xzh99i9FW2W/
	 Hg1oVfkvPCOlKZ9n9vMqzVW+TV7z57OODWpTTNessSOtZ+RROCgQMyDO5s7P3iUIIwwlf
	 vnuu26GXQIElxKbFFy3bdOTiymyPs2hx+iRL1lU/cmocFNR/kAMbrnjlmJavhWsHKSA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796703154;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=gsKRBEPzX0vWoQTXtltpuuDYng9D0lmL38+RBs8tmRc=;
	b=CZsHIaEE+mDqJaXHIB2trOok01I0D/MvsEtAKpKIgM1IZtFiModCveOckTddmsE4IeYg
	 OHPZVqcfIkvq3tXj0PRNNUAta/L0B2hCjfQAkF+gcVgG2LMA4bV3iF46be9YdIwpbEFWN
	 QXq9yo7zTQ2XUtiU3lc0nIIz6PFQL4yn9VbDHwnsL/0dp1iu7LtDeYmSpB2XNRi9EGcyt
	 nozsSyMbc2erbp+AUIsdv62ykOa2ynHDU9PHh7oY6uA+547Cyq6isYgeLCQKHXJv63N5D
	 qZnKGdIdO0Ix5hmdFDZPpDp7RpOvIEyyn2SR5VuF7nrD8SURke71EGfDcvcszqBJgyQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eeECCHty;
	arc=fail smtp.remote-ip=74.125.82.173
Received: from mail-dy1-f173.google.com (mail-dy1-f173.google.com [74.125.82.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 48FBE606A31D
	for <linux-acpi@vger.kernel.org>; Tue,  8 Dec 2026 04:12:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 48FBE606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eeECCHty
Received: by mail-dy1-f173.google.com with SMTP id 5a478bee46e88-385d8a00598so5705804eec.1
        for <linux-acpi@vger.kernel.org>; Mon, 07 Dec 2026 20:12:34 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796703153; cv=none;
        d=google.com; s=arc-20260327;
        b=rRBlxr4OvWtWlZbXmAkutpWXuSe2fVFJx1GJpUmIuL0U13G2VuXkHf0LMBih7FFrkt
         NVh3clOkty4KEYvCCaB96nEJPQFRJseVNAx9YSpPqGHmIqoM+JTP3/3tHjEjGGetmUAa
         ea2+W3db3WmcJESi73EdFpNvah4wE8yUnnz/WjAJC8ceSG4Wv+RkBjtQX8UmQNMDgMw4
         AXbrS/99Tg+QAZBXMkHMAcvPxRoQC649+ejiuzNT+NpmVRfwpqzdMXtSEUxnO/P/10p7
         IZVuCntcuoB+VIZtkS89hQ0P4n4DGTQX7Uuwl33r3qqhRrZq34r8+DFHhkr9z5+QIoI5
         fXCA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=gsKRBEPzX0vWoQTXtltpuuDYng9D0lmL38+RBs8tmRc=;
        fh=tc4ZAaByuOA5jr5fshXm/OHSjLIbMByveZpLb84oGzI=;
        b=cKxQ4kQaAn37EofWe4R6cYWkPxQ/0Y9Q3nbAMQvc1TzMpg3Gb9lsGatH8pfI2I4NNP
         rZU1EBdWfeqBBCAXil+ApYR3P6zbBkTKhoCWyFMiP3iulHplY2VPiwqrNB1p4+ODwaow
         eudxxIu5wXUwRPi5H5n/VpzwxQGP1zhzgoHvXxREsF8z9gMP+Ls2owysFz2MBjZxPcqv
         IbBmf79eeNa6YMXKrCYDzhiCN8zem3BtuHMxATon8JABl9kCrpvxN1DsUfMtR1F1BiRC
         lj7wuP94WjvIVVb+wYT5eIvQ1/nPUEibzJmnJjiXjH9kr7TRkwua2HA9yStiouw3VSL2
         dHKA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796703153; x=1797307953; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=gsKRBEPzX0vWoQTXtltpuuDYng9D0lmL38+RBs8tmRc=;
        b=eeECCHtyYZnDYvRPWmemciWenHXAt+MciAldOcMU9soZfn/7HY6UMfCPIrl0eLVQLc
         ufSqvCTDdzLGRPaLqy2eTBMxsIDR25KIlYxt/LJCv/CoevcTZG7ll1zhHk6pDsNRA3U+
         FiF0/69W83eDTbUW38FPBy8h62KxxgxjdIS/7+EVQrmIxhCk+5LIxrOS7MUzq6KMGNOt
         PD1UYv/1xLPZ7rk9tj7s0pcr1TX5YjsTEfbJ8FZ4LoAFExNJa9B676LtOfUe7vKnxoRq
         SDMUOHKq90hE0ZOSzY4hLlK9prA5equ2FB2pLdh/KbagNcEMq+FUFEVPR6JB9CVZCPWB
         toBQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796703153; x=1797307953;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=gsKRBEPzX0vWoQTXtltpuuDYng9D0lmL38+RBs8tmRc=;
        b=KsqDO7OZPYW2kynjJHYhfhaDgwyPqsj3lfnrRBwl7tuhk3tJzdjcuK1g2V4CGhs438
         Re3eJvyjgM8QJAtE15T133nQun7uk9GsupM5lSY8zrLew4ZeT5WYY6ui4xj2lSkbWbM2
         9qyCKE0mNLKr/uYfpJCENzCkGZkbvioF8LL3KJ0xShvAEp1euzq3unJTL8U+usY+x068
         XhJogeiIH6Q3DIulncFbgvvJj9MaAvm3L/l+vMYwAU1cfbLUkvkmV4xVdz5+ToglLWgE
         SfOW+TS5JKakVQVLXeg9BktD4m0sEsSQQc1qnXxFiTL7VU0YQwfDQmBt+pgqxsfYolEG
         rVUA==
X-Forwarded-Encrypted: i=1; AL+hErErFRw7iYfAqikDGG1RhU92kLhqu5M066vM1/gP8a7dPfkETLm5E5Dp+01M6HDtaToQFEetYR1p7xe8@vger.kernel.org
X-Gm-Message-State: AB4q+uGn+0z9r+EVqnsYXPsvmkQutXCySGdrbkGmHckHXcl+OT4uxT5+
	xtqoM2GIjqYAoICiBbH3T1Hku+aLDLSrxEW2BhGFL2zSYqoNnOiMaW52fHqKQ1iRICMGouPGGrq
	HFpO8VEi64NET0pR74qycbN/eSrIXMm+HCByqCLU=
X-Gm-Gg: AZFdTZcmbmXQcKF5Zib0ruNcWA9FFn/23hpn1uV8NLQOVUjDwRoyevvqAskovIB0sI8
	gl+lC1qJChqj2svSbfwqbCMVDqUofM3O1V36nAnyCZVc1T5vriVPqV1MMo8PJADGIS8+5Cr/iAV
	BZ8/b8VSIYNrVUu2Kb8GoOySOHLrTOz8PWzenMjdKJFGL3UvWsRZrdC9Uk084/MmUC4VxMa0ViY
	uxSA3C6Ik7nrx6kiM/HoTPuJWnzewp45bHFMyLgzkL/12UCg5y3Q/u+7xCcBKtYsufHp59T+C8p
	9ghdHataXjjwdLbNJn37G6i8YS/ExdjUkpzeRsnbYMdIbE0RigmpEIy3QNY4OyZDTYp8AJiwFQK
	HmNnpeqN6IYE1A2G1cTbHkVvdqv5kdokdYaI0R/7IuPJ4ucr8i+fAPmy4E/J6n+oUgGsqoA==
X-Received: by 2002:a05:7301:4892:b0:386:a8de:2bfc with SMTP id
 5a478bee46e88-38752139e71mr10865524eec.6.1796703153308; Mon, 07 Dec 2026
 20:12:33 -0800 (PST)
X-Mailing-List: linux-acpi@vger.kernel.org
List-Id: <linux-acpi.vger.kernel.org>
List-Post: <mailto:linux-acpi@vger.kernel.org>
List-Help: <mailto:linux-acpi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-acpi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-acpi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-acpi+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: R H <rhaag71@gmail.com>
Date: Mon, 7 Dec 2026 23:12:21 -0500
X-Gm-Features: Aa3M54o80eAOwf3QDzi2wGTnRcH6UPCuhnmzb_deh_Qcf8TE51yIZoj8FOu-VXY
Message-ID: <CAC0=j05ND84d_Fe_FoFcKGVSK=oE07rBr7nQPnLSQWpb0bPmKQ@mail.gmail.com>
Subject: Re: [REGRESSION] 6.f12.119+: USB-A ports on ThinkPad T480 lose power,
 EC.PUBS power resource left off
To: christian.poetzsch@kernkonzept.com
Cc: rafael@kernel.org, linux-acpi@vger.kernel.org, linux-usb@vger.kernel.org, 
	regressions@lists.linux.dev, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi,

I can confirm similar symptoms on a Lenovo ThinkPad T470p running LMDE
(Debian 13 base).

Hardware:

Model: ThinkPad T470p (20J7S0LY00)
BIOS: R0FET61W (1.41)
BIOS date: 2023-10-10
USB controller: Intel 100 Series/C230 Series USB 3.0 xHCI
PCI address: 00:14.0
PCI ID: 8086:a12f (rev 31)
Subsystem: 17aa:505d
Driver: xhci_hcd
Kernel module: xhci_pci

Kernel versions:

Working: 6.12.118+deb13-amd64 (6.12.118-1)
Affected: 6.12.121+deb13-amd64 (6.12.121-1)

Observed behavior on 6.12.121:

External USB devices fail to enumerate.
Connected USB drives show no indication of receiving power.
No kernel messages are generated when inserting USB devices, as
observed with dmesg -w.
Both USB 2.0 and USB 3.0 root hubs remain visible in lsusb.
Internal USB devices remain visible:

Validity fingerprint reader (138a:0097)
Intel Bluetooth interface (8087:0a2b)
Integrated camera (04f2:b5c0)

Rebooting into 6.12.118 restores normal external USB functionality.

Both kernels are distribution-provided Debian builds.

I have not independently bisected the regression, examined the ACPI
power resource state, or established whether connecting external power
triggers the failure on this model. However, the symptoms appear
consistent with the reported regression.

I am available to collect additional diagnostics and test proposed
fixes on the T470p if that would be helpful.

Thank you for your work.

Rob
DIM8 Labs
