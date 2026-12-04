Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796413312;
	b=Xz4ZNSoyeXPVpJdDT9JZwYbw2OrhqQekCVKQVhoGd0SLxX8eYs1mJHvWq4rpF3OGgGGQ
	 hXDvUheQ2Ui4Ty8aJTqJrAiSDPDMOzgzhFwSCsoqU0bkmhQBdcT94jszQ7av2okyxebBs
	 +fM5xSiU+awBg7xmtWi7rUtffH7llBB6FzaLTduvO0dTn+hJfemzA4zbIBgZBGtZ921OM
	 H8hiYEEOZ6fub1JvuKZckHhm66gR3J7schFOgclS5motViFUg8blYx0SBgZKaZPCnX5D5
	 byll2tHbCDhvFQMBfbbvmVHQYg4cIICggdzmt9Vx3S+VjX3vmQ/kndsMOLRifco/3Xw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796413312;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=9htNsz4HYWT4EtAfbSPcSZWjhmwHm2qGXZMazKpuaB4=;
	b=uFdhflt1gWQtckfCQiLMyWszfudq+SgE9rauJ+/v8ytVQ5scoeSrRzkGEb5+yIZ/6mZJ
	 uolbwAe+DWOBSXqYsW8KbNHJrtx9Vu2k3xnHja/4Fh0kq+hBH2368mjYycm359d5sAfAj
	 /KttU5LcrYCSP9hl25Mkv54bg3HuCnhwHp6Jmua5zhI47jCPkfXpbUSDwKdoRK8wSqPQ+
	 sA1HkzHsNQcqGCOmOgauFB6BPlze4ZyJB2fLMeWZopis4Md7miHtFW7GunSW7qJ4G4S5m
	 gtyj/qEf+oIgtq5d9ZTal5JF29r06Yti02upMJrbznXa7ruheRNygDTaSSfD6A9wnXA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kWd211ZT;
	arc=none smtp.remote-ip=74.125.82.181
Received: from mail-dy1-f181.google.com (mail-dy1-f181.google.com [74.125.82.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CD37B60A260C
	for <linux-acpi@vger.kernel.org>; Fri,  4 Dec 2026 19:41:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CD37B60A260C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kWd211ZT
Received: by mail-dy1-f181.google.com with SMTP id 5a478bee46e88-385c497bf94so2994867eec.1
        for <linux-acpi@vger.kernel.org>; Fri, 04 Dec 2026 11:41:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796413311; x=1797018111; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9htNsz4HYWT4EtAfbSPcSZWjhmwHm2qGXZMazKpuaB4=;
        b=kWd211ZTZNhLNH01DnxYglg3TnM1/RVqNkETtu6/WxmzSnH1KJTLczs6zbQdCnrWDg
         jHKn30D2EBFdw3BLw3ztN9PewjAuhRAxZ65IZwOghBEdNSZEBupp8o2YFra6amXOppvI
         2meHyPYmYmMyF0p7yPm9s+0u0YDz/OAdFHTGPn12HURKXF/B8fqZjgzCBMqj9dZtO3dG
         AQNnaTxxdtzIAGU+8NdW21ZTelBaSL6ridBVIxRjKkssseKrQf6Mtss31Hgq/g4cmtYB
         wiI3UPDAI+CM1Fe+BDjA5QGYF5TzHc34E7vhouL5yBLd9CsWPQ5ID7kSSHUgLv6/XyFQ
         XdBA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796413311; x=1797018111;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=9htNsz4HYWT4EtAfbSPcSZWjhmwHm2qGXZMazKpuaB4=;
        b=W0zo/ImTyc5z3snF+JurwgGIclQfFgDlabz5cdqFW6vvpdcXRBwiILliWnimog32se
         wzl/fxvA0+43ZDOuvDXoK7mffJbneA/vFI9AwA0zQAPH57aGyzQMlFL9UTwgVjLvNAaU
         hpgMeL9n1BAxf5KrdVJBlCxICwa4XZCOXVFMB0LD1UAyVk2UEcJLugRLWuhpelElgoLh
         KsByr6Z3KTh35Hhz45UT4hj1eEZaE/84AchZKi29wvCEVFUQKbccqag9a+hH6SlHw0uw
         FrHmerNwwb2Mqd/V9gdCtMHdRMqxEFS38lRPfA9P9lpOYbOqhsdKTDhJXhiTvmKap+sJ
         ZqNA==
X-Forwarded-Encrypted: i=1; AL+hErFCzF2CbQRsbSigMnM9oSl/pFIgYMlK26WbkoYfaeYI1raDkl1TpYxvylv0ibI9MQFhpXrFl+inzpbD@vger.kernel.org
X-Gm-Message-State: AB4q+uFv9PK9MLb7Hg01jkXpc33hR/QjEXUvS0vKVVAobXdXr73tMSdn
	eImZAxFjo6lN09QJAlwXI3LAbDxmLFKnh6gMWVDnd4jH9VKuU0nPxfU=
X-Gm-Gg: AZFdTZcdWxO3i2uQwHBG8arkF2bT7VhoB+/u+RTA7maDUbSG9E6E0j8c5jLdn1ro3uX
	hblmjwbn/CrUzqs494SEqYVGZV1BK5UhzXCh9kc2ZwXrLRtnBNz2TSIRsG4kjDMrR3gYTcZfaIr
	W1oAtkIPb/w7Uhgb1CqP0VDivKpwzB88eO6UeO0JJkYLp0oO8nnJymFTDjFDNGgIq92ARLuLzSw
	gdoSdp8q0uuOe6ps0jMrjh+TV9izstokQpTwl8tRan0q4mXRbeRDewUooNueGsBSIUTpyi+hXEs
	jmyBlEEh4Els1U/2uhVCuD3E6OBOeEtuDWp0NWo3g4EJTPi/6vAGYb+/+zJe50Gsdyg4mPtIg2/
	XYUXFYhTBVY3dcbCX/8M+uTKWQ2Jt+TDOgkblzhmRtOwlfmb7M8XfZu5ZEeAk+HtYWI8k+6sURz
	H285GlE+FwD4sRgKfR9i6ZH2/DF5MvLRSJlMpr7cNYfAhGz1cV1VPGRLr+LjSidz5yO/nUkbA9Q
	bTv9HSkzvw73VzRK2tknTgqMBt0lhE/Vr55WfOKZfflLFTbQfzO+kO6fL/62dgN2NItNoEgI1Dp
	u3ylQSHsGfDC5o49E9fwA9zmSvdyVVO4Y0Ub+jUzkczNo6+O1OXQM8qJZdStWQ==
X-Received: by 2002:a05:693c:60c6:b0:387:30df:333 with SMTP id 5a478bee46e88-387521697bdmr2964192eec.11.1796413310765;
        Fri, 04 Dec 2026 11:41:50 -0800 (PST)
Received: from at-Standard-PC-Q35-ICH9-2009 ([27.60.19.167])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875218bd23sm10733124eec.8.2026.12.04.11.41.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 11:41:50 -0800 (PST)
From: Atharva Tiwari <atharvatiwarilinuxdev@gmail.com>
To: k@chaosmail.tech
Cc: aditya.garg@linux.dev,
	alexandre.belloni@bootlin.com,
	andy@kernel.org,
	asahi@lists.linux.dev,
	atharvatiwarilinuxdev@gmail.com,
	bhelgaas@google.com,
	bp@alien8.de,
	brgl@kernel.org,
	dave.hansen@linux.intel.com,
	dev@deq.rocks,
	dlechner@baylibre.com,
	dmitry.kasatkin@gmail.com,
	eric.snowberg@oracle.com,
	griffin@kroah.com,
	hansg@kernel.org,
	hpa@zytor.com,
	ilpo.jarvinen@linux.intel.com,
	j@jannau.net,
	jarkko@kernel.org,
	jic23@kernel.org,
	jmorris@namei.org,
	lee@kernel.org,
	lenb@kernel.org,
	linusw@kernel.org,
	linux-acpi@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	linux-pm@vger.kernel.org,
	linux@roeck-us.net,
	mfd@lists.linux.dev,
	mingo@redhat.com,
	neal@gompa.dev,
	nuno.sa@analog.com,
	paul@paul-moore.com,
	pavel@kernel.org,
	platform-driver-x86@vger.kernel.org,
	pv4k@odayny.com,
	rafael@kernel.org,
	roberto.sassu@huawei.com,
	sidemantoine@gmail.com,
	sre@kernel.org,
	sven@kernel.org,
	tglx@kernel.org,
	wim@linux-watchdog.org,
	x86@kernel.org,
	zohar@linux.ibm.com
Subject: Re: [PATCH 10/14] power/supply: add support for x86 macs in macsmc-power
Date: Fri,  4 Dec 2026 14:41:35 -0500
Message-ID: <20261204194135.2846-1-atharvatiwarilinuxdev@gmail.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <F379E15F-8BD2-4F94-AF34-06FA7670B238@chaosmail.tech>
References: <F379E15F-8BD2-4F94-AF34-06FA7670B238@chaosmail.tech>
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

> I do not see a dependency on CONFIG_ACPI. And it should not have one
> anyway, AS does not need ACPI.

I agree that AS does not require ACPI for anything but
Intel macs require it for adapter interrupts so i will
just guard it using CONFIG_MACSMC_ACPI.

> Is Apple actually using every single one of those formats?

Yes, most of these formats are used by very old Intel Macs (pre-2015).

