Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796028779;
	b=Qf3b6FvDfQEeE8D2u/lnVUN7d6MNQRvm6PcpGmGY95idwj3Stdy2QKKTFpatisItTzWC
	 sWIgB3xWfUj9Nl6lE0HzYjJqBDUMOC/1rCm0OJpHgefx/u1XKEk8PRjt6y1TsjvlhRqJy
	 72a35IN6qwuRGNFUcc760doXRkJ+QzwAn6x6qoARwR+mZGNkC/Zmd4Kfy21tUytyKfycj
	 2RFXK0eL5su5zw/a4f89gTvD5msERFJ12hv3yoy8W1e5fQIxZmv77rzuGmhkDHBOKqlgD
	 I8oOyzhDiVriK5spnsWny27IZzVMRMMJyOn0WPcCtBC8G81MLlYPj8aLVClMCu4bkPg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796028779;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=L2MXZRGSXMcxPplx57iuzh2XgbKwMLoVpRSaWcT/AbQ=;
	b=QED0TRjtZR3dB9+0niHDl2A0Fe7oQ3roOqTZgIJwTFz3RmxZlXzIIkH3iC3wEdP77ZR9
	 8jRmox1dOJ0jWgOv2+C4308R7odgP2CrzBn/710lYJ31DGfSL23tl0gy8lq+WtQFYpIwr
	 LmY2Y5xjrh2EddD+n/Nz/djw7WJavdgBol79XADf1U33UMaBnzJ64gq1j1Q+gAppmj+BI
	 XrtwGUAsErQL1W+dQI6ihRfZwS4Jrg/Ay7VhSUrf9tsXTIS/+IYDH+AIosdP5dXoS4LFj
	 Jiojy7BQow+Uysmd2Ey/enIP6bYdvzcJP61IcHzFVPsLvIjrFD52UiEIY9bK04nPyfw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AvD93+D9;
	arc=none smtp.remote-ip=74.125.82.170
Received: from mail-dy1-f170.google.com (mail-dy1-f170.google.com [74.125.82.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 83AA2606A31C
	for <linux-acpi@vger.kernel.org>; Mon, 30 Nov 2026 08:52:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 83AA2606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AvD93+D9
Received: by mail-dy1-f170.google.com with SMTP id 5a478bee46e88-38699cf08dfso13770349eec.1
        for <linux-acpi@vger.kernel.org>; Mon, 30 Nov 2026 00:52:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796028779; x=1796633579; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=L2MXZRGSXMcxPplx57iuzh2XgbKwMLoVpRSaWcT/AbQ=;
        b=AvD93+D9RCRwLpEoMejLpFu6aNZN/ssnijPXZNByRVlGvLmCuR4g6ABgVr+9j/F7Iv
         M5rH61VZzklsjTvUzS1BjT5GgAZark3xRyFKCyZuofpFIiitqxDBavozxhsq0iChY6WG
         TZ8+hbo7oRTbhbRcMoigS8TCc4/wTy0V8/0RxV+q2K/AD/qSX5QvhowKu2ni4SGlc1hS
         6/2Vp6FXEsvHhZE8cqy7zYa5pfiBLmd7bloimkdlyv+3irBksLYOzpR5PpJ+WWNHdUmU
         vZjoLe+nO1odFOZh2LfYvxmEDoQCsdeKCETtN+0Km/9PjYZAMX9KaGFj+JnUj6y9dZKP
         VibQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796028779; x=1796633579;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=L2MXZRGSXMcxPplx57iuzh2XgbKwMLoVpRSaWcT/AbQ=;
        b=gyQrTBRrPcrbePrE/6ECodZjqA7VCf3EhfvAO42EQY1epkxPLa9xLFa1QrFEYhjLJQ
         ld+/Ig1vKYbFdqmEpJZycv6Zpn1O8+46m6rFR9LqFHQ9YKS2pu5oBywSqHscWpYAQVlv
         FNOKvKvGXhJLaDvCV9Xdklw7DLq5Get3paSFJ3TgvGqaEQBtSnaGj7hIGEz0IIDOhfeU
         TYonkCWGL5EeoDsSLBhbU7RjzRdv0/djj1sZaA8VNemDihByPPOBIcYb7Xb8rIt1eyTK
         qKqri+7EIVENhuGZVyZcI1LaIhX7kVGJAkmTAuxLbixQspDa+6QLETRESeAc+LLb0ndE
         sZAw==
X-Forwarded-Encrypted: i=1; AL+hErEX+hnXNppmdVTzh5fGwBUpuy8nZ9Z3Hm+QDoXy485yfUUp0VnOpC3EvXl8rkLnkUYh1xJdL3YJlmA+@vger.kernel.org
X-Gm-Message-State: APuU4Z/VZR8VfOrmj+zn04tibDoiSD2sJvQpyVxLZMJlpBA3CBFag4ud
	xcVs7hMndQlAfF0xflk4HHPwS+8FXk86qFZDYQyDd4Q+FFeaHoeXMas=
X-Gm-Gg: AZFdTZeKo7dhFQ2KdTb6x+mE5vHE0UL0A/0LqGUYWETht/4aB7illzrNVJMKdPKitcd
	OfNafVL0McgjVOK2pv1vDMxR4B7HLhEnfmNorypmqEoEmIyV7oQP3tHcEETc93u57PElmIvW6UP
	mSGsj+34ZK+c2d8ajXVWdKQPy6nWwvQFC/HycFQ612tDD32zPGngOVI1guL4r5ZzvwbNaxBHcyk
	yaLNFXKNLAQFim/v92ETFMDZyVCB0huGJRznVDB2Pqwj0n1RwyCgVoMTtiXuTs0hcx6iLgnpSBz
	V+cwEPrIGKPUibH4Y8ZD4X01UkmPmkt1gtsmsLTmai/DkO8f6AY9LIfn3AstjoiQ2AP1vA+uSqc
	aOk9nF13D6W4S+n3OW/Ptwxl2ClrNPJa5MPLdDHNaU0e8/ESkbjK55Y7TahZEWjXxiKNJq16icF
	/44T5PXbKzraS0D17R0Mjfh/Kxu3yXU91SrsE7bVuPkAjqlVfwJ0Vqe7DNhrb6xD3fY8o1W7dht
	Um2Xf5fRQy/Sepa1AJUYKlUApZsX3UGgMjRFVQOxBJyiJ73ZYmzigoL3EvQlgzNNPUzavL8sD8N
	l22BG048wwjHylc2iIfmj6Ec6wHLZRH0y0slxMee1/oB1zjd/l2oOhPNLiEoUBFQ
X-Received: by 2002:a05:7300:f403:b0:386:fbc1:95ca with SMTP id 5a478bee46e88-386fbc1a083mr5697241eec.33.1796028778596;
        Mon, 30 Nov 2026 00:52:58 -0800 (PST)
Received: from at-Standard-PC-Q35-ICH9-2009 ([106.221.64.11])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-386c7c62a91sm58093977eec.17.2026.11.30.00.52.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 00:52:58 -0800 (PST)
From: Atharva Tiwari <atharvatiwarilinuxdev@gmail.com>
To: atharvatiwarilinuxdev@gmail.com
Cc: lenb@kernel.org,
	linux-acpi@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	rafael@kernel.org,
	sidemantoine@gmail.com
Subject: Re: [PATCH v3] ACPI: processor: Use Apple-specific methods for P/C-states
Date: Mon, 30 Nov 2026 03:52:51 -0500
Message-ID: <20261130085251.1268-1-atharvatiwarilinuxdev@gmail.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261121215841.1286-1-atharvatiwarilinuxdev@gmail.com>
References: <20261121215841.1286-1-atharvatiwarilinuxdev@gmail.com>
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

Hi,

Can I get an update on this, please?

Thanks,
Atharva
