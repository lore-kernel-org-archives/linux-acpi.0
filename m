Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=159.226.251.81
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796268067;
	b=5l+gziY0zti++fFSbmEt8anZn3LZhBFGJTvIRCMf3SGjnfIYjz36CkK+m5Qy0QYclwYt
	 W5tdw1QuF0Xfe+4XaWcDmFR9dCVD9k36HWvQdA41uFSuaul5fA24KE8bPqzQ54vD/jUvs
	 tq+p3abYIsKDwgD0NZm6EgNXGgYsqEbOeFdWvtpE4FVpQfUJoPgX045YHILjZwK2Ss0YZ
	 /T6jZAkNq+NEFqlDeYdQcZgG1Bm1cQWdcHSxP6GxdAxoC9wgNwz2YJAfSERtEx1pwMeAl
	 g9gKGNFp2Ow2eldo1voxEUs+gVLAUPiUwVHdGGNHqdSXXxHbz0KcnknH26nLTY4jIYA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796268067;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-Originating-IP:X-CM-SenderInfo;
	bh=+uO7oRrAEyu4ZgGAyKsAQboCNNnjvmprTUxrUrLP/as=;
	b=O1plWJRf+YGv7LstWAkMIwIvfkz40cMj7ZAFUYygz5DM9BOwqXn3B/0m0fYq9sKLQVI6
	 u/TM6jhlf7GFcidE2AQCV/fiW1LtPYwDiIEiE2s28o+iXd2pBK/3VgDUg+gBBCX1tJo+X
	 JcCX9ZVVzs8F0zPM0wg3GZb/LE/+HkIckU9JnkIz/AqKpDNKH02ifnCONxvW5s/WNSZ1n
	 j3DsonCCDecRwQMbsBJWTcVnh0gBhbyZ/EttDsvQ//FnkwQT6yiqithAMIM4PPGMqmIia
	 6vSgTI9Og0tWASzp+npMW5hZ17wudEC6yklB5WiDuxWzkxg9MXhg7DOVVSMEB9AwIAQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=iscas.ac.cn;
	spf=pass smtp.mailfrom=iscas.ac.cn;
	arc=none smtp.remote-ip=159.226.251.81
Received: from cstnet.cn (smtp81.cstnet.cn [159.226.251.81])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 46B1A606A68C;
	Thu,  3 Dec 2026 03:21:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 46B1A606A68C
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=iscas.ac.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=iscas.ac.cn
Received: from localhost.localdomain (unknown [111.196.243.141])
	by APP-03 (Coremail) with SMTP id rQCowAAnMZIe4BBrk25FAg--.51589S2;
	Thu, 03 Dec 2026 11:21:02 +0800 (CST)
From: Pengpeng Hou <pengpeng@iscas.ac.cn>
To: "Rafael J. Wysocki (Intel)" <rafael@kernel.org>
Cc: Pengpeng Hou <pengpeng@iscas.ac.cn>,
	Len Brown <lenb@kernel.org>,
	linux-acpi@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] ACPI: PRMT: validate module handler bounds
Date: Thu,  3 Dec 2026 11:21:00 +0800
Message-ID: <20261203032100.51783-1-pengpeng@iscas.ac.cn>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <CAJZ5v0jnmFWnZ-j2M2gnP0vTj_zH=4o0wA-e=WTOEXhy92mPJw@mail.gmail.com>
References: <20260706094504.82920-1-pengpeng@iscas.ac.cn> <CAJZ5v0jnmFWnZ-j2M2gnP0vTj_zH=4o0wA-e=WTOEXhy92mPJw@mail.gmail.com>
Content-Type: text/plain; charset="utf-8"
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
X-CM-TRANSID:rQCowAAnMZIe4BBrk25FAg--.51589S2
X-Coremail-Antispam: 1UD129KBjvdXoW7XryDCFyDWFWDAryxArW3GFg_yoWxZFb_W3
	yvyFs7Gw18AFs3Ar1fKrsIvFWIgw4fW34kW395Xr17twn8trWvywnxKF1akF1xtFWayFn3
	Krn8ZF13urySgjkaLaAFLSUrUUUUjb8apTn2vfkv8UJUUUU8Yxn0WfASr-VFAUDa7-sFnT
	9fnUUIcSsGvfJTRUUUbx8FF20E14v26r1j6r4UM7CY07I20VC2zVCF04k26cxKx2IYs7xG
	6rWj6s0DM7CIcVAFz4kK6r1j6r18M28lY4IEw2IIxxk0rwA2F7IY1VAKz4vEj48ve4kI8w
	A2z4x0Y4vE2Ix0cI8IcVAFwI0_Xr0_Ar1l84ACjcxK6xIIjxv20xvEc7CjxVAFwI0_Gr1j
	6F4UJwA2z4x0Y4vEx4A2jsIE14v26r4UJVWxJr1l84ACjcxK6I8E87Iv6xkF7I0E14v26r
	xl6s0DM2AIxVAIcxkEcVAq07x20xvEncxIr21l5I8CrVACY4xI64kE6c02F40Ex7xfMcIj
	6xIIjxv20xvE14v26r1q6rW5McIj6I8E87Iv67AKxVW8JVWxJwAm72CE4IkC6x0Yz7v_Jr
	0_Gr1lF7xvr2IYc2Ij64vIr41lF7I21c0EjII2zVCS5cI20VAGYxC7MxkF7I0En4kS14v2
	6r126r1DMxAIw28IcxkI7VAKI48JMxC20s026xCaFVCjc4AY6r1j6r4UMI8I3I0E5I8CrV
	AFwI0_Jr0_Jr4lx2IqxVCjr7xvwVAFwI0_JrI_JrWlx4CE17CEb7AF67AKxVWUAVWUtwCI
	c40Y0x0EwIxGrwCI42IY6xIIjxv20xvE14v26r1I6r4UMIIF0xvE2Ix0cI8IcVCY1x0267
	AKxVWxJVW8Jr1lIxAIcVCF04k26cxKx2IYs7xG6r1j6r1xMIIF0xvEx4A2jsIE14v26r4j
	6F4UMIIF0xvEx4A2jsIEc7CjxVAFwI0_Gr0_Gr1UYxBIdaVFxhVjvjDU0xZFpf9x0JU2Q6
	JUUUUU=
X-CM-SenderInfo: pshqw1xhqjqxpvfd2hldfou0/

Hi Rafael,

I agree that checking only for a short record is insufficient.
acpi_parse_prmt() allocates storage from handler_info_count, while
the first input handler is located by handler_info_offset. Those
are separate descriptions of the input; a large module length alone
doesn't establish that the offset and all the handlers are valid.

I'd validate the offset and count against the enclosing module and
table before entering the handler loop, including the zero-handler
case. I'd distinguish invalid additional handlers from trailing bytes
allowed by a newer record revision rather than require an exact size
without a specification basis.

Thanks,
Pengpeng

