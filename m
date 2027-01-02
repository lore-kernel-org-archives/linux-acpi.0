Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798883665;
	b=JGwUITzirYcNfXG7BOU8k4QPYY7Ds6K/5wm4QW2S9P4X6pYT2/KQh3m64X64Pv+OdstW
	 Gqo2yAe305nyttHUVEx1FFYXNj3Jo+IvZ6rJ1v1Je0ITYDWzDYa6cbSQno/vrkq4iHNDM
	 p5+NUNjDKqggcMpIKqpkKHFAx2fqsRfjcr06y93WkQd5u2qD7hGblCFLu5WpzrDUxmKeR
	 ZprEAJOfu6JM9KBwnNhBoxLZOz45rvTEIXm9xEEa8k7dwV5zf4HO5KFRXG2mAWVgdIO74
	 tHNEnYGpJbof5ayZc7vvn89OB5u1Bwezao+9enNb/NtwvT7HoHj7b80Id1FioxxqupQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798883665;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=C8IFGDgRr6DH2kVC8ZXV6577+pAQUFpK8ItfwzS9QnE=;
	b=Qi2OMOduf4PA9Lk7WVlS9/DDA6XRopLtJZVFGBacbAC/HFzgRZphzWrwnId/Wbldsfer
	 EeUINTlRixQKd2yYnf5vwXJTVysLfm00rQfbku7tdAgr5V6/41xAYV5xgvJxoA9daFb9n
	 4OJSLUVR3+6hpJ7Jby+xZXLrXy/sO8XntmD/nBm68boF8kA1t3qZIWkj6PACW97iqdAkF
	 ARLkfcDLi9LR+VkjNzgQZaL/e/tJsazzRsZKvpxLv8kPhewuchUSK91Cba1G+c+5RWrty
	 wgicx1hrxHhjOoIDdcfDyOAwTg+vRhJmtEX7NgeHuih9b4hZNfuQ0PybniNpS/slFlw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MuNaFk4G;
	arc=none smtp.remote-ip=209.85.128.44
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E1378606A31F
	for <linux-acpi@vger.kernel.org>; Sat,  2 Jan 2027 09:54:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E1378606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MuNaFk4G
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4bdb24bdafbso65200315e9.0
        for <linux-acpi@vger.kernel.org>; Sat, 02 Jan 2027 01:54:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798883663; x=1799488463; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=C8IFGDgRr6DH2kVC8ZXV6577+pAQUFpK8ItfwzS9QnE=;
        b=MuNaFk4GyZXq3xMIYUcyKrkSv3WjJx84FVxjPXy4C3jqNl1KEdIWSJAYP76k8Pof4+
         bAqSpfV6+EVhdPn8dxE+6pIymh0C7rCirvAkY7z+5qihai52UnLwiOipgwLyAdPxMo1X
         dwaBtfVW7hTncKVOOdsaRdANxs/q43c4csYUljVRVx7/0KGjHK3VShf8nMAO4Aa/WzzF
         B+SFC9vS/EANZKWFWEH+XsauNsFLgCjjZCzL7zL1wAhQFvXkJmGuPCQKapy79LtY8Cem
         alkkEw2Pr+cDTA3dOMxz+y0YNPUVk22xxTSzOmKlduHxy/G/cF2RyADFaWKZRxl/7q5O
         T+2w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798883663; x=1799488463;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=C8IFGDgRr6DH2kVC8ZXV6577+pAQUFpK8ItfwzS9QnE=;
        b=tAdmCqUMvB3MUra3XWqSEN7qSNHreviOhBlH6smxjN/6KR2u/dlzTbBms9iSFwaOB/
         7WdFjjScewSBSSjUnZrvWybGjjO9SARmq+6DM6hr1ZZLFabqItCnfrg9/l+/MOaorXzf
         057nGPNUE8lg9p0wJLUnB8Llsy2L/7wrzgqmGYT6/q+qiwQj6KpfG3uIlJ7jXD8PJKKl
         BrG3QQnZQLcmfFgTa7nd+J8/MCDW577HJhltzDDE+kXKftw9VnfRNoGlNYfu9HJ4uhO3
         qtkoSOw5Gq26QyLP75sCEEZKDRPrfHp+qutB8c6PL7IsnY4sDumws2qCQy2npggksB2t
         jIBw==
X-Forwarded-Encrypted: i=1; AL+hErGrCh1iwta2+Ijo466UP9AsBpFwuUTYlUjNO/eqsU47UejgJDxCbhKe/N0Y4tJm6mEbLBGJ7bKEv5tn@vger.kernel.org
X-Gm-Message-State: AB4q+uE+HmzVV6aOIzJ/8YErfuPT83GdVU186WGJXZv5hQnm9jjZnfCG
	jDpcswovu7L9qDFMK2fuaJeqPeYM5I3B+6u7UxUvW0ngzwnaKo3i9x8q
X-Gm-Gg: AZFdTZdijprqCHeKGzSRR02owurog/kMYbDW0CsKyrnWt9J3TRWnzEsNONzIyzqglzC
	NEaYSGgVCZ26rUgQlbY6Ll7yYEAvVLdw2N8C8DV2Wqfc9INMFX3/NkNzpU+rftTvlmKbyGlsEZV
	aKgvtUD0avrHpk+5IfDzo5+Fopbqkbm3HRLnSAAL+wHPYsQ9PPmH9Z1iRHcJG8Xyt8Rx7rxWTz4
	GiGz7LGsiZeSLjbfD7l7XA3UTpiJ1PoOmVSvg5EVxwcIzbtC89hnkn5enBJ47XYYY+4qKc/E7tR
	6Pja1EqhQhmkbWJN1GwD8L46WWVntGSmZn7/Wnd8gcKsdzB/aWsrfDu/RwAENF9CN9xe9SFJYyf
	nq1O8xSYfkQaN6w/zpvYiWIVwLe9/IwpZVSxt032Vkyn2+wpJkJ2YpftTuookRdlyAE8mOjgzP1
	ruWK5cZ5YBCDblqaClndbjmr8cPcKBAoaQRl2yXCtovpPL3IM5rZ+bOBMiVjilRSmBCLJDxbfp0
	4PZDQkMdkmX5YmsK2Bh39N0bhJvaKwFiDCtFxmpYTPDZAyX6v19A4ZNRTtPG3YKxdI0NPW67RHT
	0pmeO9TgrZ2DDC/6edCECFKU+DkN4fpySi+05lO2lxUXjzqvE8fEAt5rvT/FEo4sPOruxCU0pIb
	IyFN3sA==
X-Received: by 2002:a05:600c:4f0e:b0:4bd:b4f1:45b4 with SMTP id 5b1f17b1804b1-4bdcf8a18cemr544626505e9.16.1798883663216;
        Sat, 02 Jan 2027 01:54:23 -0800 (PST)
Received: from SheldonCooper ([185.4.35.110])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdccbcc642sm695225285e9.0.2027.01.02.01.54.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 02 Jan 2027 01:54:22 -0800 (PST)
From: Victor Carreras <vicajilau@gmail.com>
To: rafael@kernel.org
Cc: hdegoede@redhat.com,
	bhelgaas@google.com,
	lukas@wunner.de,
	mika.westerberg@linux.intel.com,
	lenb@kernel.org,
	linux-acpi@vger.kernel.org,
	linux-pci@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH v3] ACPI: x86: Disable wakeup on MSI MS-1592 and MS-1594 dGPU root port
Date: Sat,  2 Jan 2027 10:52:40 +0100
Message-ID: <20270102095240.11334-1-vicajilau@gmail.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261111063221.14478-1-vicajilau@gmail.com>
References: <20261024054711.21587-1-vicajilau@gmail.com> <20261111063221.14478-1-vicajilau@gmail.com>
X-Mailing-List: linux-acpi@vger.kernel.org
List-Id: <linux-acpi.vger.kernel.org>
List-Post: <mailto:linux-acpi@vger.kernel.org>
List-Help: <mailto:linux-acpi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-acpi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-acpi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-acpi+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Hi Rafael,

Gentle ping on v3. It addresses the Sashiko feedback on v2 by clearing
adev->wakeup.flags.valid from an early PCI fixup.

I retested it today on my MS-1594 without the SSDT workaround: with the
root port and the dGPU in D3cold, the touchpad keeps working.

It still applies cleanly on v7.4. Is there anything else you would like
me to change?

Thanks,
Victor
