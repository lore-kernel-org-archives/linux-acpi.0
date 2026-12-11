Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.71
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797033419;
	b=Nq8bgee9E+6/mv1XdrhQGXYHrYqi4xGdXcZ7VZNxQ0agCk+XDMg2suEzLh/RzXyreQ2J
	 ob2oeTxI4tAycVRBcROQtdlUWbiyTNDTJlMFeRYs0kHoipcE+0u783Ckai5HbLV+fCZp6
	 /cDHXa/Yyh4P42mNOUpqIgDfniq16M3nvZaZORe/RQiH1JAqpoT7YQ0DLzyMYbgrZIVUK
	 vkybmpEiL3OSr6E8lOn18amC2McQN5Fd8V3kUIqXelECiARF8M5vAS+K2iS2QG0y29wR7
	 QkDVCCCA/Z3htNvL5v8vwdZZFvrg+NRvcqnnhONVKumtlQsbHUaJU0GpWOagMYGU7qw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797033419;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=Mzl5L1589unc/HGrG4cLMwwHjQl5WXDWM/f/nX+ZO2I=;
	b=Cv0k5+MTYgybjx6aSu2DFP9FngNqC3WLBfN3Oe7/CvHAPc/rmEi1976EVywJZye2/e6A
	 OCADyyieeoIlIZbJ3OiS6O8SMR+0KTunjzWnzu4V4H5Rc9gW3IZ+bowELIme9PxdhfpnZ
	 AEphUYA/IxnshTpfOCdl2Dj8xTVwVWuc3b5qDy/CfQkFiSHhefYHhqc8EL9tncvEWxTYY
	 VRn5L49/PNCAMrZJHp7GH0OL02ntMiyqf8HPkKDfbfBz7Ti2hqu7sZ+zyN1pm2D0oBv3z
	 Ro2U3XsbOw/yCYw4XoM4wb0ya47LYCnwxyrSSqkjfg/fE3xxLt8tuZyE0XWylzrNVcg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--rathodpriyank.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=MS8HoGtW;
	arc=none smtp.remote-ip=209.85.216.71
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com [209.85.216.71])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1311E606A31A
	for <linux-acpi@vger.kernel.org>; Fri, 11 Dec 2026 23:56:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1311E606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--rathodpriyank.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=MS8HoGtW
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3b8dd476c78so115181a91.1
        for <linux-acpi@vger.kernel.org>; Fri, 11 Dec 2026 15:56:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797033418; x=1797638218; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Mzl5L1589unc/HGrG4cLMwwHjQl5WXDWM/f/nX+ZO2I=;
        b=MS8HoGtW5gxE383y7TWH18uTSQvsNbDf/PK9mHOY8VCXSw95qukbQQUxICf/t1gl5f
         RTkX4XuCKO56v8EetyvnWl/LxCGy8qeNRaWvG/D4QkQYP0CgJ7xQoL5u5bXpFB96cgnk
         HNcMIJEVLWP5cUI2CuOjv5l5KdL8aOpWSUfyzNY8c/0BrSMQ+V77laJ0UyJUKoJ48GDe
         py/LPzLxRMwMtyvNajuF8fI/kcCKzaeB3vSa1Nw3xsTMptNytI3uGzSWMnLFFePlRTRx
         hRnlWALWrGFfUziMRs4V7on84zs8I0i5b21A7H9YPoc86Gfm6ZhlNs6XV6TI8U5T/V0r
         QvMg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797033418; x=1797638218;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Mzl5L1589unc/HGrG4cLMwwHjQl5WXDWM/f/nX+ZO2I=;
        b=0YuUr5M2/ffiBw+YHM18sQHy9/kEyUHJrItjqlYDmOtXz6gJpQg9cXKznQHN90Sbbk
         eyI2OXyZWsr7nWBXBe+UCDNuwLYw5hIFQvf1uwlVSSUsz+Tgial4Fko6H+xpWX2LML2n
         yyGfIjL3xbmJKAXxRcyKfXYqHiNldvPQsC1kvb0/szViyDE4MPEvVpUSGgZAFOdqbuPU
         SxM6st0OeiwB4WrLDAP45gaKeW582xbQH/1gUE/H2PORnWcuC+Qvr3NrJmLDSyHHJgqc
         HTJtyF81F00Zd5wfFR7JWxwUZ0gubAB/m8g+lusr8mJYUXDmMk8p5LtsI0uKorYL1RjI
         Mjvw==
X-Forwarded-Encrypted: i=1; AL+hErGCj8migDDSmRKQB0Th/btdg4LiVyoUHLXmpAlCvvbUNJNUAqInPTa8OLVGWgAco8sEpamyO/xKfwX/@vger.kernel.org
X-Gm-Message-State: AB4q+uGWHIf2MAcAmaldE5PF62YYRbA1rnC+52oj04oTob9pPpwRDa2D
	HpiSkKnxWGHmhvsDHLSrdj7UdwHAodjavaI9wmyiOzIsiM588JApZsMulGzZKZ4UzAEO434qI/P
	WmctAXu8qzr6juN/DV1Zu+HMVhHi0xGMJ0w==
X-Received: from pjbim13.prod.google.com ([2002:a17:90b:442d:b0:3b4:51c7:396f])
 (user=rathodpriyank job=prod-delivery.src-stubby-dispatcher) by
 2002:a17:90b:2f84:b0:3b0:ae41:2711 with SMTP id 98e67ed59e1d1-3b8e063afc3mr169324a91.24.1797033418267;
 Fri, 11 Dec 2026 15:56:58 -0800 (PST)
Date: Fri, 11 Dec 2026 23:56:57 +0000
In-Reply-To: <20261020153449.419646-1-tiwai@suse.de>
X-Mailing-List: linux-acpi@vger.kernel.org
List-Id: <linux-acpi.vger.kernel.org>
List-Post: <mailto:linux-acpi@vger.kernel.org>
List-Help: <mailto:linux-acpi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-acpi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-acpi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-acpi+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261020153449.419646-1-tiwai@suse.de>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261211235657.983689-1-rathodpriyank@google.com>
Subject: Re: [PATCH] efi/cper: Fix forgotten type check in cper_print_arm_err_info()
From: Priyank Rathod <rathodpriyank@google.com>
To: Takashi Iwai <tiwai@suse.de>, linux-acpi@vger.kernel.org
Cc: "Rafael J. Wysocki" <rafael@kernel.org>, Tony Luck <tony.luck@intel.com>, 
	Borislav Petkov <bp@alien8.de>, Hanjun Guo <guohanjun@huawei.com>, 
	Mauro Carvalho Chehab <mchehab@kernel.org>, Shuai Xue <xueshuai@linux.alibaba.com>, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hey Takashi,

On Tue, 20 Oct 2026 17:34:29 +0200, Takashi Iwai wrote:
> In the previous conversion of CPER type to bitmap in the commit
> 96b010536ee0 ("efi/cper: align ARM CPER type with UEFI 2.9A/2.10

Nice catch -- with UEFI 2.9A/2.10 allowing multiple error-type bits to
be set together, this stray `!=` would silently drop all the bus-error
details whenever another bit is present. Everything else in cper-arm.c
and ghes.c already uses `&`, so this wraps up the conversion cleanly.

Reviewed-by: Priyank Rathod <rathodpriyank@google.com>

Thanks,
Priyank
