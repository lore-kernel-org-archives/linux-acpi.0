Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797214193;
	b=CRgsm5LCKSuO6x7hu7DOwDv+/47PBEvNjzMG2R5Kb2OsSX+dDcvQW0GJhUsfkOgTVCpT
	 Y9/J7bWGlbCkC4RFXWz1Gcqt9WEN+2Dku/dMUqSHv4f74TeIlceWS5+nGCGA2I0w5aKWv
	 V4jAgmmjK0CkIpVT8334Lwdq6bXV2CoK0JmtwvCAbB5TWAIPxn6VCjGmNKPudyxQmUT4T
	 GkESuQY4Ag/jgUruuCI7HOMAaX962NZM0Kp/shchFKGGyXNi+Udb9lcHkT11tCPIItbeG
	 yX7TZ5h++RM7jvNDDJAS7CrZRENgnzgP9wF42cNZOS+TH9LgKYPfth7BKyVFSwz5XgA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797214193;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=3CQP1ST7+qlbkMFFRH1wBfB8Wgc21RgfD5G8e6SB2EE=;
	b=hlrh5gMLrCa5fBeA/zjB/WWmj1VubqfFfc4MHtzLLAe2Nu5Rbe/fRJ1yNQZebwNyvV16
	 khEB3Jlt5jPEcdDnt8+g20vNoch7zASVCz8hzFZ7HSPvqLtlbzVcWEr027bAzGQMEv5Am
	 qxMSelswhxTDTNEghxWcBn7/B+YeY/+7K77uB68hBA9vbshq8XUab00FNStc54Ojw1GLn
	 tIjUHzmlijONLUDIHDFHrdE+BIj6e/eW7Q+F1jCuGAksnz+gXZyJl2J2gPhFO2RlOlBPs
	 EcCHGtQhIJNU30X2ehzO9+oES/F6jQgYbyAo7D4bzP35cWSmyRcMtHt9W3Gumjai1PQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ddXONH2X;
	arc=none smtp.remote-ip=209.85.161.52
Received: from mail-oo1-f52.google.com (mail-oo1-f52.google.com [209.85.161.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3FD4E606A31D
	for <linux-acpi@vger.kernel.org>; Mon, 14 Dec 2026 02:09:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3FD4E606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ddXONH2X
Received: by mail-oo1-f52.google.com with SMTP id 006d021491bc7-71b30ed75a1so1915459eaf.0
        for <linux-acpi@vger.kernel.org>; Sun, 13 Dec 2026 18:09:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797214192; x=1797818992; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=3CQP1ST7+qlbkMFFRH1wBfB8Wgc21RgfD5G8e6SB2EE=;
        b=ddXONH2X38jARHdTaqsME7yxQ1BmDTZJ1Pk4NCsjbY8J3SoMjoyTpbEY03B9iAWa1x
         AhmFcBdqXZQfJkZ1bmtYVTCixZL+UI+Gq0r4l7dBO1pk9HL8l30Xv7bwp+GSlixhqRo6
         mdM8L317R9VWMu4jFnOG6G9u4iuLznvZcxCqLY8m4ZU6duWt6y/ohaSgKO6RHfRk4rp4
         PQfUIcKYcfalA30Yoenncch0+w0xRSrldhbqu+trSjwh+XoXAiXBVJxQuFtXxL5SFG85
         cFEqfBUkZiMLWe+3S5yHkLb3Z9Zf02zYNF2AkRVOT2AX0S4OsW+uRDnOcpG9jKZZDjLl
         V/Zw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797214192; x=1797818992;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3CQP1ST7+qlbkMFFRH1wBfB8Wgc21RgfD5G8e6SB2EE=;
        b=FOgWuyVYwTSznZDbl97Ha2vF/n0xIEvrgu/tQ7cULknKuQmGZ7mhxUIgux0cpt2pF3
         2dQUEbWTtUmbRrdY9kTm8eiF/xl5+TSzo3qr1oXwplfM5HNmGhwb/V/+SDMSNvx03oEv
         L4rdDrMafycY41F2oXBTFJWTkmUh9QiNpb4RbYEG7okAVzNpH/qGgenyaT0D65OekS6Y
         jBJE9JQw1g7B7Tj/CResClfdSQCY+UAYs0xEuNQY+2yavCZoaOxuIt46Z/pdZK9Nf5WU
         /7bACNgfJ8Ya1kQArLgFOcvkiu0Mm4x6TuWq1RH41ug5ZOSUJcx5i4gxnLXa5mTSbnAm
         65TQ==
X-Forwarded-Encrypted: i=1; AL+hErHbdPlPk3oolAo6kEmkNE5Kj2mWvDQwaINtX68pmFQDpBaVuHyvoY2M5SNe+AD69vgUACNRxylCdLtb@vger.kernel.org
X-Gm-Message-State: APuU4Z/+KR3MCs6Nz2Cg9U9MPCH0LRxNHWdTwI++8ZTDPixP45CbSwyz
	LzZcQ6ecKIR17FZhKELc/+iXuakxlqP83BNkuZlR3Zj2/D68J6BOKTITbaKQfeXs
X-Gm-Gg: AZFdTZf3I5oW3ZXbl+6Oh4CDJgVsWX6WjuP6xfHfwfQIh0F4kiFJZNyVkSM4mI/OHjK
	VxwgAmQ6L3YGtkSW9g++mpWonCwnFz9kfVsvrgLV1O3t4b7ZEXHx+/9XIe5TOj6ERHEp60QyuTw
	RXMLcppqt1zEoEjCpWE/Kh683pyIV622RKpNP7CVMbWeoxSZJK3EnrKykKlO7oMXgDeBdEDj67Y
	2dFA7z91+ZL+7NZfjK3MUJfMXXaiIEfIJBGOxiQQ72PBrvpX166iou9Pq3cawRCQ8KPUIsyfmy1
	E/8j2+3GK5RWxXysh0elirBPKVanCFY+irmgrr/wLSUX2k766n1jxCwatrMLCBs18QB/t/81voA
	7ThLlHpirZaL4pZLTy4UlhS9s+jZYQS7qc+zi1SX7rjM/TByLAxALe3Q/NenMDWcRLDERQGZYUj
	bka9IQBoUoongCIyr8CFFV0Q8oUocXVdN91ZyJHYSDlgrydYyuinmzjrd2Vncmni0DHT21hrW3y
	KhRZhkLkFbtcfY+qi6O+CvBgacccRDn7p82OEVsgGtzUDA81xqn+aDitplvsU5uGpyX4qH23pqT
	ekkSt/d1TYqTFUPkkoXNapmGPQVNjNW/hIiF0xPF//23lBUjOZj7Wo5IAsJJNo5hSkXVa7FktIb
	HTF4IKWgD2E1rvFNOu0ACykiDeMUSPA==
X-Received: by 2002:a05:6820:2d0c:b0:71b:e442:ad56 with SMTP id 006d021491bc7-71c623b4655mr4394444eaf.55.1797214192287;
        Sun, 13 Dec 2026 18:09:52 -0800 (PST)
Received: from desktop.. (S01063c2d9e67a48e.wp.shawcable.net. [50.70.126.132])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-71c5dc61ae8sm6604208eaf.12.2026.12.13.18.09.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 18:09:51 -0800 (PST)
From: Jassi Brar <jassisinghbrar@gmail.com>
To: Breno Leitao <leitao@debian.org>
Cc: Sudeep Holla <sudeep.holla@kernel.org>,
	linux-acpi@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	kernel-team@meta.com,
	stable@vger.kernel.org,
	Michael van der Westhuizen <rmikey@meta.com>
Subject: Re: [PATCH v2] mailbox: pcc: Complete the transfer when the platform flags an error
Date: Sun, 13 Dec 2026 21:09:48 -0500
Message-ID: <20261214020949.2367218-1-jassisinghbrar@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261028-pcc_error_txdone-v2-1-4ca7ba3e45c9@debian.org>
References: <20261028-pcc_error_txdone-v2-1-4ca7ba3e45c9@debian.org>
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

Applied to for-next branch, thanks.

[1/1] mailbox: pcc: Complete the transfer when the platform flags an error
      commit: b40df44943c8

Best regards,
Jassi
