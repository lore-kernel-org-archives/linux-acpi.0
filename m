Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.231.139
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797549700;
	b=F7BQy5891OzD3B4DF2a+ZSEHdiN4hF5WrsFBfiPbNAgHzYU9zXVd0sAp/c3WfyziNKN4
	 2lkj8gr9/hz5Ll0tC4YdiFgffZhxSvbOZFofKCBkb0aISZmHf7EmRtIyyHMIzwBj8InnQ
	 6+F2roLJ3SBZzdnSoJ2RDkKmdmzMto0YN+/e2KoHbhdI1r+FQCw6o2sOxoePNyogPJE2R
	 TN9YH9vOUda+pMVjgvVF4bJD9fSKFS6H/+WdfKT5QKJwhPYmQ3L19xeme4lVTBq/0fksK
	 UKHgaxYSSnPaCnX7soEqNXHdD/W5uxqbPbsBf+HKVYjn62joRfNJfKAopL+0i83dNlg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797549700;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=H9RHuiaI7mP7iM2mOyseCVPoqQCbYgj3832BFVjesik=;
	b=E4FC37C1F72GVo3RA59A9QnFhKV3yO2ObdXpVbpUbAddF4jarbQILV+kEEHz13RoryZc
	 CxSytOogJBi8VeTiyPVGGBlvxUQiNmTdqAY59EWiSyXgU/WbO2qbQY7nKHEZx8UYyhtnN
	 Xm5BNt2Diz809erjOuilSGAWTCVGppqYHjmL7acCEi02EmiQP0029kEpDPfYblYmUtTLF
	 B4pk3rqcRSr/WgeX/e/FCFdPJfQL6wKZ1yVGiU+RxvLWD3htw7gS6Gga/hw5jYlZ7684+
	 YCBSb8e4lwtqn+rLqxxyb1LnEV++SRPYKOCXHZ6DtL8ka0Ky3S/DZ+y2FcUWAEVeKsg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zzWmt9Zh;
	arc=none smtp.remote-ip=74.125.231.139
Received: from mail-oo2-f11.google.com (mail-oo2-f11.google.com [74.125.231.139])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8E085606A32F
	for <linux-acpi@vger.kernel.org>; Thu, 17 Dec 2026 23:21:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8E085606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zzWmt9Zh
Received: by mail-oo2-f11.google.com with SMTP id 006d021491bc7-71b9fb2b4beso458849eaf.1
        for <linux-acpi@vger.kernel.org>; Thu, 17 Dec 2026 15:21:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797549698; x=1798154498; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=H9RHuiaI7mP7iM2mOyseCVPoqQCbYgj3832BFVjesik=;
        b=zzWmt9ZhYtOV7Ddkyozlr4c7kR4ZNycI7wvArWVFqZm5NcdaTw8OuuKgMFPYI5MjGX
         z9D7LObVStjuYSFJTwR0w+6XTnKBc4v3oX6aboKpNabOOHmRqhfAZaafnGiVdTN0I9SV
         lOTLRso2OaTN6o2NkIpH7+nLYYeWLNznD5P5Bf97j7l69FRLDHRRmHvdc79syr9ap6zM
         Kz0rZ2k1745cNJj8l4NpDPSB/LH75VaFr9kZId+4TeyRTR9KYbHYDAtnVp99mTB2NjuQ
         bqGSqhvBbxOZ5QsIdyy+2Ic+kxX7Lo+GR7Bev0K4ASlZMHBiLserEG2mAPzR+HCa0bhs
         dS5A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797549698; x=1798154498;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=H9RHuiaI7mP7iM2mOyseCVPoqQCbYgj3832BFVjesik=;
        b=AfLwlUs3U8lgEniVGxWPnvnsmG/kSTQs+Wj6lOv7XoEIcFlElDaMqrYF1h+9JgmwPL
         hEcQUEw/oavIwmckiiAAs8vvvrSh0TkyHH6d9nEevq23zN9jADkM4W7cEBB3OuzYPOMb
         C8aVVUArvTOIGnV4r+NQE1zLnjF5cQ1jbipwMrdVonYhAeNe11vrEgq6RDGRP7CaCEZ1
         NUmKB026wfd56ot+9g3B2iif3j88gYxvvJETNGpJZ7G0Moug3nolSmykdrtzNqtfuEqD
         ZfpkX0Svr7Gy7vgWl3opT91zHdcWP/1mNgihm21kC0ThFqzbgEnCXO1K9JF3pmTwSpKO
         Wb3g==
X-Forwarded-Encrypted: i=1; AL+hErEZLKeaqwKzc6q8lZbsRA8qOfjCiWjRFiytNyz5/P9XrPxAQ7X7A1nnQ7msh4+SG8tI8N1lhBabVNZ9@vger.kernel.org
X-Gm-Message-State: AB4q+uHASnnPryoLUAqixGrNU/JHE7MdkkDKusEE6Z4npTij8vvARGzl
	TuUTzphKRV6gYnS0QMBFpJUGhsgwDuoiuGBny6wr+B5btV6uLdXjJTZw
X-Gm-Gg: AZFdTZcjx0v7fd8ACYw4O5A5Wa5Ee9GWtSETz6yhPBOGR0boAXkKek1Z8ynNJiKelWH
	w4VpMJVA3rtkztIe9TubIvX4LSnyeKJ2lCmVeB+Sa/B5NFLRIiObVpX3u0/tvgC3gpAf+AnFrNz
	NQU2iW+pD4A+3zUKnwnoldqwmoQ1PoFGk6+l2sKCQD0dfkzPKCzHt+Cf0wtAIUFtm55jJL1NtFQ
	XlG8eMF9784k1cgREpSeVKeo/A+HpmRj6KBQZVAP451BciJWJ0xGjymQ9rzWPj18hooXxOLekCe
	Q35cIRDbcF0yU2I5qn26b/p14v7A6sRbcCchV1wdjYubo46pvusEak346lhZ8GwvhsvK54QCVkn
	lkMV05nKfQAwKrFs1R3wvMTHB6obWtj1H6eW2Q1lIBeo1qddWeAMicO0NZ7cibN7iQxPYmP8LKt
	BND4XmzCTdnF0JhIv9LUmwmyYZIy1d0zutT9Qbhpl165m2VVA6fA9yDBY9qkmsHhS8BmPt24/dW
	qWHeScScdDbQN+ceq3DA/xXd/ggBZeZUirMUZ7wsdUCsntFOeKi6D3Tv7sngk/0paxt7lX4MaMY
	pBNMgVxfmFDGvEXmEroZsnAEmEwV8JDrBn6JUM1qvbS+fhzWYDGN2XOFIC1E/cDYBgQ=
X-Received: by 2002:a05:6820:5284:b0:720:ab02:c5c2 with SMTP id 006d021491bc7-725dde2b1d8mr2144745eaf.31.1797549698457;
        Thu, 17 Dec 2026 15:21:38 -0800 (PST)
Received: from ?IPV6:2600:8804:5716:d800::591a? ([2600:8804:5716:d800::591a])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8659617e1b6sm10035223a34.13.2026.12.17.15.21.34
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 17 Dec 2026 15:21:37 -0800 (PST)
Message-ID: <a207123a-197e-4dd3-af21-2097080c6f11@gmail.com>
Date: Thu, 17 Dec 2026 17:21:33 -0600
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
 <b7f82a7b-d37a-476a-a822-e520f4aff31c@gmail.com>
 <20261217214551.2086490-1-rathodpriyank@google.com>
Content-Language: en-US
From: Ryan Brue <ryanbrue.dev@gmail.com>
In-Reply-To: <20261217214551.2086490-1-rathodpriyank@google.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit

On 12/17/26 3:45 PM, Priyank Rathod wrote:
> Hey Ryan,
>
> On Thu, 17 Dec 2026 13:57:49 -0600, Ryan Brue wrote:
>> I did have to clear it in a small bounded loop, because the pending PME
>> doesn't raise an interrupt here. If Root Status is 00030009 on resume,
>> clearing it once gives 00010009, the port's interrupt count doesn't
>> change, and the port keeps waking up. Clearing it again fixes that.
>>
>> One question though: pci_pm_bridge_power_up_actions() only runs when
>> resuming from D3cold. From D3hot, could this lose a PME that the port
>> reports on behalf of a conventional PCI device? If that matters, would
>> you limit this to D3cold if it were you?
> On 0x00030009: bit 17 is PME Pending (PCIe r7.0 7.5.3.14), so clearing
> PME Status once lets hardware promote the queued PME into bit 16
> immediately. Doing a small bounded loop under data->lock makes sense —
> just re-check PCI_POSSIBLE_ERROR(rtsta) and
> FIELD_GET(PCI_EXP_RTSTA_PME_RQ_ID, rtsta) == pci_dev_id(port) on each
> pass so a queued downstream PME isn't swallowed.
>
> For D3hot vs D3cold: pci_pm_default_resume_early() already sets
> port->current_state to PCI_D0 before pm->runtime_resume runs, so
> pcie_pme_runtime_resume() can't see prev_state directly anyway. If you
> want to preserve conventional PCI PMEs from D3hot too, you could call
> pcie_pme_walk_bus(port->subordinate) under down_read(&pci_bus_sem) right
> after dropping data->lock (guarded by `if (port->subordinate)` since
> RCECs also bind pcie_pme). It only touches non-PCIe children with
> PMCSR.PME_Status set, doesn't clear port->pme_poll, and avoids any
> async workqueue races.
>
> Thanks,
> Priyank


Thanks, that makes sense. v2 clears it in a bounded loop and then walks 
the bus as you suggested, only when a PME was cleared. Resuming from 
D3cold already takes pci_bus_sem in pci_bridge_wait_for_secondary_bus() 
and pci_resume_bus() so this doesn't add a new kind of nesting. I'll 
send it shortly, now that I've tested it fully.

Best regards,
Ryan Brue

