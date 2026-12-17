Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.231.139
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797537473;
	b=qSm6V1SbV4V3bYkzmVxJjW586daPSTClvZOVe6MlaSXGv+SkkYYbSbS0Ch3s0nggCJ6B
	 TgcHOOwPejgYsniZnOrz0V2uZFaHZSdHNRRh63B07e0tv+FP9e0EZpiT2k0FfEmmuu+RI
	 S1GTPI0WCbeITQZuKrSBqs0b+tNFYZMM+IWa52qzOndpPHoNnRJMK7CzQAKrmdZLmz1Cr
	 JBeozDYeZypG0BF2kk4LkFMT6zMXiEEY8Nw88bFj3JAMon/RfFd2109fUVI/xymvzajn2
	 dX9d1s4NHVy0+2Ee4mXMst6lTeq7uvtloLA4hqn4LBD6TWMJe3dLIm3cKhj1fsom4aw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797537473;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=1n4FTMExyvnfb0o3l679uGXg5+Rv7zs5mVpf48T+4E8=;
	b=pEqIbS00WQAJQJDgw6w0rb1SHM0pk3cZ4JceEIit4RNN52XFJVufhHemKoGdw8lA/jb6
	 6nsfMrZKpuRcT0K/xfwfSbkZ6AOHojc9/hCfp5WOJeiD09/iP/WSizfSqZkBW4UMp2pMr
	 U58TWaE7xplFdJali6KgP4qfbOc5cZq7SXlYxmi1HalDOR2VS4u//A0RKRc/JOSoc5Ne0
	 SgIjSZ80uDtBM9OQxywaI4hCcMsC7YSLD/edOb8iE1fo3twpKnVqyB2lneRgoPSY6yVIL
	 ObXrW11FLURGl4FDHLrsf/9OQ8jf2ptXZZVtbX+KrW3jWjYU+l5XO6IhIfiwFEL/Wyg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vQcg26Tn;
	arc=none smtp.remote-ip=74.125.231.139
Received: from mail-oo2-f11.google.com (mail-oo2-f11.google.com [74.125.231.139])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1B48C606A31D
	for <linux-acpi@vger.kernel.org>; Thu, 17 Dec 2026 19:57:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1B48C606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vQcg26Tn
Received: by mail-oo2-f11.google.com with SMTP id 46e09a7af769-863208c7496so344596a34.0
        for <linux-acpi@vger.kernel.org>; Thu, 17 Dec 2026 11:57:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797537472; x=1798142272; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1n4FTMExyvnfb0o3l679uGXg5+Rv7zs5mVpf48T+4E8=;
        b=vQcg26Tn5r93AzolL5glO6xa2zr4kynr/GGwltj4f07tRjMqwdqm/SiLEmxCmTtnuq
         QTwl3m7SZ5f1leTzAP0s3m81XnQ9XPdh3vQY2j3borR04wAytC3IZe3pZP2hf8OzycC9
         MPNfpCYmG2CPf8t2me7HXRIAckIeVd2vDiaVzE0xcQN5mmBoVHK3Ybb0EFJw2weaphZe
         eSve/uWObyWh2oB8VYfR2scCYdjmoqgaAHCUqUmr6ptUU7RFGd1hwW+mEml17RPgPeC4
         pvDQAbytwawd0syS+cRBVEz+i0avQ5KEUOwOHh71TY2YkW/8tId8v/nhCPuEgKlogaiR
         h0zg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797537472; x=1798142272;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1n4FTMExyvnfb0o3l679uGXg5+Rv7zs5mVpf48T+4E8=;
        b=OBemyAjJADZFVMUzQSjlC9d5n3PX7mo8GE4SYGs9Nt4QeZULXUrFv39TbYEmXb8zl6
         wbT4dyVEAtrTOCfp1+wHU7Kj6rSaQgNv6zKVwawk2fOVmWbU51tVPKqxNW6B7XGi/A5N
         D5SI3GjJsRMBBm0VNjRimSZ6HkEoAZ/qSp2IqSzM3/LCJzOIXh/dZmAaCuO4KOU32cLB
         gZ03OW8NmoPb/JceFALDLpTtpLTJZwCKPd2xhcBNf6tONNtb9kbD9p23LP1IjW37b9EX
         7OMawkHqm6gNu9W7RRFljZ6aE7Rph9QC8DUWW0SrEJENkA6VMUWlxmE8T2f4l0KhY5SJ
         AiaA==
X-Forwarded-Encrypted: i=1; AL+hErF8PtuBYkL/uuRDOxxY63RFHODSs0Cj9baJWjBbjiR/BabueWwk5RS7Aejv1p1+ZVKp5RcvYJlWtDXh@vger.kernel.org
X-Gm-Message-State: AB4q+uH6ZTX9aUYy1rP8Auz6Y8iKDA5auluORwatgX+wOzIRl4Kqt4n5
	jbU+smZos/5lO1hvXZWij31pdDn/aORqHxWY2DkVi9KXe/mlJ2h3MUgy
X-Gm-Gg: AZFdTZdw2f5Rh5pAyMG4YFuqTmj2sZGsEaD9eUr3gZredInl8PYW6hHOIIbKzY799qq
	rEUCdTEnOgJDRpBpf2jJIRHuc/rCYbdBLDpGyX+X2PoGaGlIlQ2200c0kQUr7cU62wY4EnCAfAS
	lI2VnFo3n0m8fxh6wwRSh3S+uvGhweRUlvzsvBOu8N+DFccCi3ymDFXj5f+YDJ7SCwRp8ikMjez
	EzBqrU7svNl2wVZas2F/LAnDeNJ+EKGgK7cpNNimg2UpNDukItv0S/ERgL5H04AklerSZYEBkKo
	9WnZNNw4w3KCduWWq5eL5qav7i+XaOLAbZdcQmAEwJGNh1RK5fdeLIwipWR/hzqU43C+wsn3lhG
	roTsIwDYsmII7tT6D9m2e2/f8gAeVMsNgNwCx4UmsG1ewS2QxEEk6PtWmYYG5pCjmZslmUKM4Sd
	B/1OTHnLKhexZ1s7VQUDRLwKSs0uRaHBuYdNMPC9+Ci9zR4g7jR1lQj3FD9Gk2qT24YF0ggXRyb
	NzuJ/lsH6W9b4t2bDHOYIlGMWOeBF2eccI20vzrvGG6GRqSct9nvivQLZnLoAH09kcCtpkcwvuO
	aFGt6WGW74tuBi3v3vaYFH9DJkf6Ev9ox8MsbwBrJoS1//JCTgYOlwFTtjTu6aWw1Os=
X-Received: by 2002:a05:6830:4127:b0:866:fc1:58ae with SMTP id 46e09a7af769-866304aa5dfmr2407678a34.12.1797537472066;
        Thu, 17 Dec 2026 11:57:52 -0800 (PST)
Received: from ?IPV6:2600:8804:5716:d800::591a? ([2600:8804:5716:d800::591a])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-865920d896esm9555012a34.1.2026.12.17.11.57.50
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 17 Dec 2026 11:57:51 -0800 (PST)
Message-ID: <b7f82a7b-d37a-476a-a822-e520f4aff31c@gmail.com>
Date: Thu, 17 Dec 2026 13:57:49 -0600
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
Subject: Re: [PATCH] PCI/PME: Handle PMEs without an interrupt on runtime
 resume
To: Priyank Rathod <rathodpriyank@google.com>
Cc: Bjorn Helgaas <bhelgaas@google.com>, "Rafael J. Wysocki"
 <rafael@kernel.org>, Lukas Wunner <lukas@wunner.de>,
 Mika Westerberg <westeri@kernel.org>, Lyude Paul <lyude.paul@maintainer.cc>,
 "Derek J. Clark" <derekjohn.clark@gmail.com>,
 Mark Pearson <mpearson-lenovo@squebb.ca>, Timur Tabi <ttabi@nvidia.com>,
 John Hubbard <jhubbard@nvidia.com>, linux-pci@vger.kernel.org,
 linux-pm@vger.kernel.org, linux-acpi@vger.kernel.org,
 linux-kernel@vger.kernel.org, dri-devel@lists.freedesktop.org,
 nouveau@lists.freedesktop.org, stable@vger.kernel.org
References: <20261217-clear-root-pme-d3cold-v1-1-c3f824b84340@gmail.com>
 <sashiko-outbox-274606@kernel.org>
 <151ac8f7-523f-420a-a952-275258fdb9db@gmail.com>
 <20261217180611.1137866-1-rathodpriyank@google.com>
Content-Language: en-US
From: Ryan Brue <ryanbrue.dev@gmail.com>
In-Reply-To: <20261217180611.1137866-1-rathodpriyank@google.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

Hi Priyank, thanks for looking.

On 12/17/26 12:06 PM, Priyank Rathod wrote:
> Instead of scheduling data->work and downgrading the spurious-interrupt
> pci_info() globally, clearing PCI_EXP_RTSTA_PME synchronously in
> pcie_pme_runtime_resume() under data->lock (with spin_lock_irq) might
> be cleaner.
>
> pci_pm_default_resume() has already cleared the port's PMCSR.PME_Status
> and pci_pm_bridge_power_up_actions() has already resumed subordinate, so
> pcie_pme_handle_request() ends up walking an active bus for nothing and
> still shouldn't clear port->pme_poll when no IRQ fired. Clearing
> RTSTA_PME directly avoids the pcie_pme_suspend()/D3cold races, keeps
> pme_poll intact, and lets hardware raise any PME Pending event via a
> normal IRQ.
>
> Thanks,
> Priyank


That's a lot simpler, and after testing that approach it indeed works on 
my 16APH8 :) I will change v2 to use that approach.

I did have to clear it in a small bounded loop, because the pending PME 
doesn't raise an interrupt here. If Root Status is 00030009 on resume, 
clearing it once gives 00010009, the port's interrupt count doesn't 
change, and the port keeps waking up. Clearing it again fixes that.


One question though: pci_pm_bridge_power_up_actions() only runs when 
resuming from D3cold. From D3hot, could this lose a PME that the port 
reports on behalf of a conventional PCI device? If that matters, would 
you limit this to D3cold if it were you?

Best regards,

Ryan Brue

