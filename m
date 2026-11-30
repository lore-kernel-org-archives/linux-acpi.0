Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796032522;
	b=4XKJ8PiHAnb8YXk9cugwM5+15QtxfZXR9QTCI+vwYA4auFqEQZP490QapG7YmAtnl8n6
	 dFGOwEJtzsnON/X2UHtv/lfbYEfq/8RQpGYXNCKlr1G/bdK156s03+Si24obTf7eL4Fui
	 vJb+QfjfB4hYvPr3PtdILTczRSUYTnsJTrnIpCgqq/MpOPGtQyvC3A0PsMXsV+ZEASoI7
	 tSj8jOC37bl2bse6xhXoURnc2g1PKPXXNGOLuOJGu7XZudwR5PK1NHTpQtTiMYh6t+f0f
	 74TlYPCGh/lT81+QE8FDKw436si1X+AzIU8v9lb1Mxomo0oN+6euwF1Exshaskbycsw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796032522;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=h6lVFnrGy2vf/KA6Byvu5+MCL7jJOZNEI6SDWyeKRf4=;
	b=o5CT9aoV8f0id5XVs9cwYKVWxW9Tezrjooux4U4ElbCHkDBD34Qa+MHg1qEbPC+xPW0y
	 uouG72WMmTC0wWYc8iJuacqpSzett8n5IT1OjRjs09Z51xYNJzIgeMzP+vN8CZ7TgoDbo
	 Vz7OwyPg2ypuh8Y4IEQo5apqQNE9UwsmIk9rWiC2Xsjr+e0A0sMu3IFymnnqJC2T6s+vS
	 gGcry13Fvy5yaex9OzVpzdp7MEpPL6VNqVY5OC7D6wWtTPvBasFFeJOiTOSlMXG2W25+2
	 xJt9/q193bUH/5XZrrtlveUHjAmyOJsSy8VZffsA7s3fCJfWKzbD42RxrL+OncKPV3g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=M4qo1pxZ;
	arc=none smtp.remote-ip=209.85.221.54
Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com [209.85.221.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 70819606A31C
	for <linux-acpi@vger.kernel.org>; Mon, 30 Nov 2026 09:55:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 70819606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=M4qo1pxZ
Received: by mail-wr1-f54.google.com with SMTP id ffacd0b85a97d-48e20ed3b9dso9120084f8f.2
        for <linux-acpi@vger.kernel.org>; Mon, 30 Nov 2026 01:55:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796032521; x=1796637321; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=h6lVFnrGy2vf/KA6Byvu5+MCL7jJOZNEI6SDWyeKRf4=;
        b=M4qo1pxZV/tx+12Vh4FgAFp2NX/SVIvIi9axDY9Vj0dBQGQgKPz1U9AGHcc1/7rOx/
         5ArrxAlsCDpk6VFgb2xdvUhcnX0Gz3KQIzNIbV7iitV9NFwrzCqoAX8TxFfZSa8+AH3+
         lOUXEtuQxYFpF77HOZk8Hh1MgRhIQQf7JbNJOp28+VqC8TsQatuX1RWiFb89IM+edAPq
         XO/arJyPgd1w0XYzYLCHG1rIynlyBgk5s7x0VEHmhtKLFUSXnHmT2BF7Y3Fz0hVyjl7k
         yCdJC2CNbh8yeO3x6ls0Ee4QmZBGW/jC2jLAo1xo5XCcOby1iGJM5bTtVcPGVryYY3pF
         9G+w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796032521; x=1796637321;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=h6lVFnrGy2vf/KA6Byvu5+MCL7jJOZNEI6SDWyeKRf4=;
        b=XaQW9fTJpsM44Gm1l6+vtTMjxN9WF29SwzSaByEet8APpc9mQVdkxZUTh7Jxatd7TI
         8zdqt0Qkd/8TADxhhftJZMPlNwjURdL0T7NJ4LgJMGIO9gp5GEd6XFmAkkivKDjRrl2+
         NuIO0T6N4cxRlH5HnOTv83IFJVlS/kfrXAOJLov6Tscg2HLe4s0V4uhZLJmifviTGraf
         ipLsUwSkGvMo/NRaBrJOpCTK5c/hlSA2+jobsyLiPTeyUS6XLKnTKIM3h2mg4Yes+MJX
         AILkvfy8ikYk1RFRCqGWY+h//e1MvInCk4A1vvm/Y77QVTKAP0K3D3/1nJBbjVrv7g91
         zOyQ==
X-Forwarded-Encrypted: i=1; AL+hErF5TexHVZLFHPgRMEfymwH+Zwvtj5GkmNzO4Lv1Hfp36GuZLCEqNx5eZH24yMxRV3Z+a/1fdxGQc5ei@vger.kernel.org
X-Gm-Message-State: APuU4Z9xaPvuFEVQdJKkw1MyWLCORhNVbqdDujLo0uKts0pTvL/T5u7z
	Oi7TRo1c3qi3GCsqxTc+15UNh+/h2g2Lg0S60V/43KSwLQEoGVb/fCIt
X-Gm-Gg: AZFdTZcwpq9n6oVh33D6hPRqUWXZ/tII6OTJZDTcqNIGsWEIQJGUaL5dzuzuSNRa5Ed
	Eu4Zsde9y/drEkN41Ivr1MrSw8DUNtm1W1kgv9THoxGiAowIhiL0HdKK9Zq1/8CGeX1A6Xp8d3g
	f1uDprqi5FSrNvZz1dd5jxIDsl9Mht88oQmIc0RghA9kn0xRdDd7e3UxHhSSqyfMUSZJ0x0ixc/
	zGZzgwcDrMvmm5HnwPWYxWvBpg+g9easjrDzF9VU1likO6/n2iWfUWi1wF9dejz6uGpszVyS0o+
	ckOvAID3hJg3M3nSGQov0FdRvolDNxRLo4YAADCljGZRkeXfde4LTEyz8gNVjxjDFXwTG+SduiT
	z9NU4NxeU5LgAKhAendiXmMi/dKj9mOx4IcQNj9pzVg9zQrZtlDuVeVWV8k1w3uLCV+7K5M8HHy
	BAHWdwjITPs4Me10mk1mFN2ePQ5JN9USMQR0Xz+fT59EWPC0BDg0w8qJW15DxiKJuhGrNFfp8wk
	RpKDG/jjMO9RVM2euyTEoMqNTiNtY9zQNq56Uzpv2UmMRsgqtOIL5uSzfu/EqX1ty9MAzNp0FkJ
	ITI1G6TstlRUZZ/t9REfXdime9yD1rJ7pH+PjNDu8WmwGc1Zb5joCYmzobZid6lt+4JiJ0jGJ9o
	=
X-Received: by 2002:a05:600c:3ba9:b0:4a2:1050:aff with SMTP id 5b1f17b1804b1-4bb8881c741mr771691275e9.6.1796032520585;
        Mon, 30 Nov 2026 01:55:20 -0800 (PST)
Received: from hp-omen (136.red-81-33-191.dynamicip.rima-tde.net. [81.33.191.136])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb884a3a3dsm910460675e9.10.2026.11.30.01.55.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 01:55:20 -0800 (PST)
From: =?UTF-8?q?=C3=81lvaro=20Mart=C3=ADn?= <alvaromartinrdr@gmail.com>
To: superm1@kernel.org
Cc: acelan.kao@canonical.com,
	bartualev@gmail.com,
	benato.denis96@gmail.com,
	corbet@lwn.net,
	dnaim@cachyos.org,
	driver-core@vger.kernel.org,
	gregkh@linuxfoundation.org,
	kaihengf@nvidia.com,
	lenb@kernel.org,
	linux-acpi@vger.kernel.org,
	linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-pm@vger.kernel.org,
	m3rthn.k@gmail.com,
	mpearson-lenovo@squebb.ca,
	pavel@kernel.org,
	rafael@kernel.org,
	rdunlap@infradead.org,
	skhan@linuxfoundation.org
Subject: Re: [PATCH 0/2] Use hibernate callbacks when shutting down the system
Date: Mon, 30 Nov 2026 10:55:05 +0100
Message-ID: <20261130095507.43584-1-alvaromartinrdr@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <82efa7f5-c5b4-4934-a72d-7399ce52496c@kernel.org>
References: <82efa7f5-c5b4-4934-a72d-7399ce52496c@kernel.org>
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

Hi Mario,

I tested this series on an HP OMEN 16-c0xxx (board 8902, BIOS F.27,
Ryzen 7 5800H + Radeon RX 6600M).

The test machine has the dGPU behind \_SB.PCI0.GPP0 -> SWUS -> SWDS. The
dGPU (03:00.0) was bound to amdgpu and the Wi-Fi device (05:00.0) to
rtw89_8852ae during both runs.

I built 7.4-rc3 with this series applied and booted the same kernel image
twice: once using the new default path, and once with shutdown=legacy.
Battery energy was measured before shutdown and after the next boot.

Setup note: iommu=pt was required on this machine because 7.4-rc3 fails
to probe the dGPU with the default IOMMU translation mode
(IO_PAGE_FAULT followed by "PSP load kdb failed"). That is a separate
amdgpu issue and was identical in both runs.

Results:

- New default path:
    power-off duration: 97660 s (27 h 7 min 40 s)
    battery energy: 67.766 Wh -> 67.766 Wh
    measured drain: 0.000 Wh (no change at the reported resolution)

- shutdown=legacy:
    power-off duration: 46364 s (12 h 52 min 44 s)
    battery energy: 67.766 Wh -> 62.682 Wh
    measured drain: 5.084 Wh
    average power draw while off: approximately 395 mW

Assuming a constant average power draw, the legacy path would have
drained approximately 10.7 Wh over the duration of the new-path test.

Both runs shut down cleanly and booted normally afterwards. No shutdown
hang was observed, and lspci -k showed the dGPU and Wi-Fi device still
bound to amdgpu and rtw89_8852ae after the next boot. pstore was empty
after both clean shutdowns.

Tested-by: Álvaro Martín <alvaromartinrdr@gmail.com>

Thanks,
Álvaro
