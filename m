Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797096737;
	b=oXulCdmQ6WD0684+jRI2ncBfufwpdohXxltJGScp/cOi4PFiEKIQ6SwEOWHyWwpo0MKa
	 4p6Clq/3PHNXgB6P8IYAkFAdRo6gMy7Cx13GNKIV0dATQja4PPgeBdzh4YQtNIxxQN2U4
	 lBWtO2Ope9PEh2gRHPyibMTmcMHuh/TLzStsinz/90IqOhZVcX5w6ZCeY8s/rLMySXSyh
	 SBz1iFT9ycvdoCOigBlzbpjB7KJEPvFn9zTH0pYSPwbxd3ooglSiOerSfuJSg0nuB47um
	 5SrStBe280TRZ/VBMh+62mIm/GKLln835UdcSwDLoEOTpPubpQlHYz3RCKIeWo92WjA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797096737;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=izUVxKBufqZMdtNg6XMleDzFBiK8k5T2suwhAy8x3AM=;
	b=MTmmk+wYVV5WKbOQu2hd+e/b9QjcNJd0QRd0Rg+rRvfquGYOC+h2yar4PqwE/+rkXF/w
	 E8qjkrZBLET24XxScbfpl4l9GcjdQ9W7iHB/Ng5ZHdNkynN7giQYlz38ZXeQaH+FRhX0T
	 +ZBybCUwrzgIwFzbXcmvdyjHbpKA2wY+A3zEQrLpXddVyPzktt9LkXzvJ30uOwNZSomnN
	 8hBO7cs9aXF1aUciaLD0y24C+2sEUpe62groxFXae2ahS1NN16+n2KcTcB6mP51L86t8d
	 kPcMWJxsy/X6QAD0c/n67WbgGjNB/K0k4Vvh2Q33GuWrVAlO9qmLy7+xCj3x/4fJXoQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CFNOaoll;
	arc=none smtp.remote-ip=209.85.221.50
Received: from mail-wr1-f50.google.com (mail-wr1-f50.google.com [209.85.221.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8CB35606A31A
	for <linux-acpi@vger.kernel.org>; Sat, 12 Dec 2026 17:32:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8CB35606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CFNOaoll
Received: by mail-wr1-f50.google.com with SMTP id ffacd0b85a97d-492f0a1b685so1256273f8f.0
        for <linux-acpi@vger.kernel.org>; Sat, 12 Dec 2026 09:32:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797096736; x=1797701536; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=izUVxKBufqZMdtNg6XMleDzFBiK8k5T2suwhAy8x3AM=;
        b=CFNOaoll9krdfiQTHxGHl7+S/OFzRn64vLBeSYXLZjsZTrf4t0BvEwMxzTf1X48IeI
         WkISioMp/Lks0lF3TaruZmCC7oIYTZ2JFJ3VsZIMh4tpp3EVLVv8z1NhL6YR26vJjgpA
         YHv5+zoJWXS3Xnp+2rYYehTpBpi0dl09BSyTrWlVwnPo4WkQocObtKcy5Z30C/4QwEWM
         lv4n+WSCv5z9jmI7W9VU/7uJR47+925B+j6jQV1s7ARyf1Dpynuqv7wmRMhvhvtfOisn
         HPeMJUswtrhIw2gD5xX5ZAsfXYbwCDhLGTFSWxOK+CB4RBjVVxxlt0OEwucp/0y+ajRe
         82Lg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797096736; x=1797701536;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=izUVxKBufqZMdtNg6XMleDzFBiK8k5T2suwhAy8x3AM=;
        b=XIbPGi5UOpWr3CLhbeVZ9HdvBwA20UkTsg9ZH3nFGPTxT60X2ZtBRgEbhczvgV97J6
         EfGaw2sdHzDrdD8C2klP/FD2RIuvbH+qbjbdolEDDfnXeZFBcp/9vb66MjdDXpWPoNqk
         NTIION9HWHOKEFeDYyb9/XR7qmzkeoYnlaznqoTX71kSl+U3IrgoDFkkOFw5P2Rd7uHv
         UyuQiL3gqowYruURbtZ3QPmg4LlKR7MpymaYWKIN2/Abg39msCgmb7jBX2UQ9ULwsaTz
         Upc4pAiwW0oqg6G1k8//KaXaR/kofM+zAifpdREYqrC1tJNVTFBy0lrAdU2kBoRSaPnB
         s6ow==
X-Forwarded-Encrypted: i=1; AL+hErEfgvaRII4gn23fs5i0A6wt5QqUNTaQYXKMLciDKWix3wYhiVEI5p9wZZomvb9iS0FvW+8/JN7ytT8T@vger.kernel.org
X-Gm-Message-State: AB4q+uFPrIjlEBCjWryy1ZpGdPeJ6uiB4CyQBVNCT5oy3DPnf9o7n0Kg
	4rvK8OeKdHGu+VQlVGkh4uZhDlWbq1T/rHz0BN50kwLW+3j4S6zuWJ18TZ40rBiE0H0=
X-Gm-Gg: AZFdTZcJIFBBalZFUAGIKz9yEQ3oGAQq1VhxIGduuj4rjymWpILr2EKVoBNfU54UhZR
	fWOZ2wQRSpOWOqgU/E/8vfmFi6wr6b6gIrN2vYgcG+3AAJNY1VXebMZnGcBWdYoSOWlfYRO+kKd
	KhFASFhddPAaUYqCSw288yaWkvoXcaO0Ft035c0ty6FQgNC9TBkkHzvpGCVJ7xihvprRW8tfgMe
	CiCxaPTb/oFZIrUgd7p2SS3e0SAZmxvaCcebMz6ctWBJ0UfKIHUtABR1blhw1Hgg4sZaI0KpReT
	6fs2XQy96ApFaRFPIsTmDcDJH+AQMFIqwjE4k9P6c3Y0nu7tnLlNdeUIsMQ7/Rzn5Q+5OwnLnBM
	m6MPS2h67rG+TNeGPq3Nzn9GSU665xCBdzugh4D0rZTP36f4SWd/L2zCiuJ0tpAUi4L0tRxfaqr
	cg5QvF21dj2MLj6hFAhxZKmMf5J/esfJbirjqgxUhKOfKEkxjU9BcsGWKoQTcsJMz9FhNtoiJep
	1KwYuokU/72KYV2Pew/91m7VHQAO34oxCQb498JB+HSkBHEX/2UIXu0IDN0S+XT2CwjNtsfd7to
	nOSWt/DCwdVVN/Ko6joVBhTpGcjUpUSVs0Q=
X-Received: by 2002:a05:6000:4b04:b0:4ab:97ca:c110 with SMTP id ffacd0b85a97d-4e4e5b4776amr3724796f8f.27.1797096735644;
        Sat, 12 Dec 2026 09:32:15 -0800 (PST)
Received: from [192.168.1.8] ([93.65.246.26])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e33f5f8b85sm13831219f8f.2.2026.12.12.09.32.12
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sat, 12 Dec 2026 09:32:15 -0800 (PST)
Message-ID: <0db9201f-7244-400d-b48c-47b7d4db6afb@gmail.com>
Date: Sat, 12 Dec 2026 18:32:11 +0100
X-Mailing-List: linux-acpi@vger.kernel.org
List-Id: <linux-acpi.vger.kernel.org>
List-Post: <mailto:linux-acpi@vger.kernel.org>
List-Help: <mailto:linux-acpi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-acpi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-acpi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-acpi+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Betterbird (Linux)
Subject: Re: [PATCH v3] ACPI: power: Serialize power resource _ON and _OFF
 methods
To: "Rafael J. Wysocki (Intel)" <rafael@kernel.org>,
 Ayush Singh <ayush@beagleboard.org>
Cc: Len Brown <lenb@kernel.org>, linux-acpi@vger.kernel.org,
 linux-kernel@vger.kernel.org
References: <20261210-ssd-fix-v3-1-3cf8d2ec9ff8@beagleboard.org>
 <CAJZ5v0gTXqaXkeB45zsjVpsFobf5+ue9Lnp=5c=x-RP-MeGh+Q@mail.gmail.com>
Content-Language: en-US
From: Andrea Farrelli <farrelliandrea@gmail.com>
In-Reply-To: <CAJZ5v0gTXqaXkeB45zsjVpsFobf5+ue9Lnp=5c=x-RP-MeGh+Q@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit


On 12/11/26 20:18, Rafael J. Wysocki (Intel) wrote:
> I guess we'll just need to do a quirk as you originally proposed because
> those serializing locks cannot be used in all cases.
> 
> I'll look for your original patch.

Hello Rafael and Ayush,

I am reproducing the same dual-M.2 s2idle resume failure on a Lenovo
Legion 5 15AGP11. If you return to a DMI quirk list, please consider
including this model as well.

System details:
   sys_vendor:      LENOVO
   product_name:    83Q6
   product_version: Legion 5 15AGP11
   board_name:      LNVNB161216
   bios_version:    T3CN41WW (10/20/2026; also reproduced on T3CN37WW)
   CPU:             AMD Ryzen AI 7 450
   Kernel:          Fedora 45 (7.3.8-300.fc45.x86_64)
   Root ports:      0000:00:02.1 (GPP3), 0000:00:02.2 (GPP4) [1022:1126]
   Slot 1 (bf:00.0): WD_BLACK SN770 1TB [15b7:5017], FW 731150WD (root)
   Slot 2 (c0:00.0): SKHynix_HFS512GEM4X182N [1c5c:1f69], FW 61000A31

With a single SSD installed, s2idle works reliably. With both drives
installed on the stock 7.3.8 kernel, resume fails on 0000:00:02.1 (link
retraining failure / NVMe reset failure -19), even after updating to
BIOS T3CN41WW and testing standard NVMe/PCIe power-management boot
parameters.

Decompiling the T3CN41WW ACPI tables confirms identical NotSerialized
PWEN methods in ssdt27.dsl (\_SB.PCI0.GPP3) and ssdt26.dsl
(\_SB.PCI0.GPP4), called from PONV._ON. Both perform an unlocked read-
modify-write on CLKR at 0xFED80E00 with Sleep (0x50) in between.

I tested a local patch functionally equivalent to v3 (wrapping the _ON
and _OFF acpi_evaluate_object() calls in drivers/acpi/power.c with a
dedicated mutex) on Fedora's 7.3.8 kernel, and it resolved the issue
completely (5/5 clean dual-SSD suspend/resume cycles so far).

Please let me know if you would like the ssdt26/ssdt27 disassembly or if
I can help test an updated quirk patch.

Best regards,
Andrea Farrelli
