Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797742586;
	b=oEaZbSh72Ob9K3Yif2IXFcDXLhqDgyHveSXofegQ1v6tvmxGdA7YIpaqCBA2rSZmEzjG
	 bLNEs0uQiPsHFCgh9vwtIt9KUl+PzESKDpm9Mai1nFRPMKtlE9w3kFSYg0T6lHSVmka1+
	 206k4n3xnSlxlOV2e4IhgPCszXMyHyCfXlpqv0zQz3fhBHHnBkxUNCjgKGjpVsuFIuDkg
	 k2SD+tfDmqBgh19rHKw3ITAlwYJB3LLOISYzkzvguY09h1v2S5AjQe6AlXZ7j1iPXcEeo
	 Kpwt7p2/AB8iAfDDUXQnmhYMNUOpP+QL09h3f2TIQurDgDwzeeYvpB8WRpp80aRAuHQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797742586;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=Q7oThq2gnE9ovcfCDQokgGomMbg/JaFlVUi05GuhIYQ=;
	b=0Jtc4NR1pGpLRdVorE0QlosFs2F71H7sntEc6oyL2TKwV0V87a9QuEoSs7Jnsluiv6s2
	 C2UZXKQ9tN5xYYPIK5XT4PIEc7NJcTBxAhEVKlscdRsdZdFP1VCcu/p+q3ByCa6qhANNm
	 vQfui9O+Kn3LNkyktw2HTbtsEAeaz3DyYHJWzR1/1oQ4yRl5DPRkFFdEMWPmLR/73Jehl
	 0Ni1iv6/E1PWVbVnUUQpDCmgPauzDWPoJ/HQ/PT2PNOuAsrntXOCPKQrjLBTRtwODToZs
	 GabGmc9ylsPFpSGvgZ28DcQDrJLCntwOl3qja2fqEUDp/ou+FPpBQM66bpmvtlIu1kA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UnjvTZg+;
	arc=none smtp.remote-ip=209.85.215.177
Received: from mail-pg1-f177.google.com (mail-pg1-f177.google.com [209.85.215.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DB689606A325
	for <linux-acpi@vger.kernel.org>; Sun, 20 Dec 2026 04:56:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DB689606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UnjvTZg+
Received: by mail-pg1-f177.google.com with SMTP id 41be03b00d2f7-ce3cb325425so1388562a12.1
        for <linux-acpi@vger.kernel.org>; Sat, 19 Dec 2026 20:56:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797742585; x=1798347385; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Q7oThq2gnE9ovcfCDQokgGomMbg/JaFlVUi05GuhIYQ=;
        b=UnjvTZg+aPl2dUnrneRfUVowrM2q0Ub6zphwF6ARE0VvOHX2QJYIBPB1pXECA7tjP1
         /MiSPwWQwmlHZPfgF874g6O4oFbkwCDzSCMNJV+7hN1nh6tCVFm52tij+LRtlFK50AD8
         LeU1ewZYTjtiN51yGTPgoc/ODrruOAOF6ee9z+ZHxng9mYE8+a7+D9WKHTXD3GqPfR43
         FkeGmg8BKY53DkGypDG1rwzpGXSrS9Y2JRhbCJFuT3FeVkloK5fWIcgUGj5aTs5pVeXt
         sY5cSsA58GT5dOqzBLqwX8yaDswYGn8ciRrAYM4GYNIOH/Pj5lQA31kBKaPEW3e5EJtM
         kA7g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797742585; x=1798347385;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Q7oThq2gnE9ovcfCDQokgGomMbg/JaFlVUi05GuhIYQ=;
        b=qHbMLKpp8YEmnEWQvy9W+MXybXGBCvddhpu8vOJMQq2DxYcxaaSRIk7UZZ4Mnf9M1B
         FnjLCAF0t8Nrw9uAgshYvgvLK+tDrkDBVfaHaGEnXB+GRWvU8IFQZv/XO1BQhJIQ+I4u
         QaJvA3xxrCG7DOxA07m6BV/VsWoK9Svij1yfv4gy/gWHr0MCXypmGD/0YrAP/6TNjMIM
         TP1ZVcAmQg/DWLY863PIVsmQdxFNfsjydr8KnHp1EYKroAMWIhgDPmEuKPaijQhUF2Db
         fpTslVXnokkSAYg2umFB+kdcQUY4qFik95fF/hg6808GVRa3CEnglY6gD3piqvy4Y1Wv
         ngJQ==
X-Forwarded-Encrypted: i=1; AL+hErHcsMyqcCUMEuOUYyE1mEe8L57GR6rFUGdOsP9efbFwhtpSXZ+S4ivYn2DzcmG639YsmjZ/u9sGsr2r@vger.kernel.org
X-Gm-Message-State: AB4q+uG3kgPKqini4WJlhPQ4kXt3a9FFXoLlLuG/KTcldXTLGA/0ccDa
	TdJLfe+2LMGzc+JdioiAN85J3l0laMmvq9QHT+mcTe7h7USfnyznyULmT64nI7N8
X-Gm-Gg: AZFdTZdC9Pmu5KriqO4zowfOVR55106b/vgqAZ8BXBvapwwooeO+x2tHVcovySH0l/P
	fSEIi3gl8kkv4t7EQ0xubN39BSCawvpsD3kCRJ4CWu/v3b3jXfbUKypI4cr0MO/YK8YJWmyCP/P
	n0DB8uFlDg8ONxcflDHqgXLnWBV2GcqO5eZmWub7OvbGkxxAjMqQdR7tQFHLippKYvc2WOqyeG/
	12ZDI00IxRbRnH+OeKd9YcMiHa2HL8SizTXRvytSzA82LnFCkUki5wdiz4HDTe/V2T7MEY5Jcy4
	l+jBfmGb6lhkWIzmSTplcCCGfEvNysJYhZ4+4S6jHvJf74oBDuKlLx59X0vjggkGGUMO2OIjhWQ
	rXzaar596Eys4T4z/CwSWUhnuNW1RCy26P5qyVYSenYkIG3n5X0JcMuund8jBFtnoAtGP2TW6Rd
	BoFFj54OwDdAfKTsR2O7FbynUTEotGNAAMRVN+WTXQ/htWxiC71cWirqPH7naMmTLgT14ETfCaW
	IjWGdLu2/a6Vxzm2ZDNh/JM6LF8SHEIXpMAI4TpkuTSV+JjgY9OEQdZu0W0TOWhjvPsxnpohUeW
	EN96o2v345VfNNLmYl/USBt517dVDUABJXQ5Ae6g99HNYAEeYn1vA0AnTFe90XrzRr303JhD7Q4
	Kfh9vioLFSTf4oJ4YjrQUHz5Yg1JUu5t4y7ylDEfnPBnZNOXZCPf2f84AUKcMoXoKQ7gnlEsMZu
	gyIbn5XsI8QS6eqwfQtaNF6k/flvXrn09p5hfHIqURTZkpEYS+GdaVITB6Qhc6dq/Gz+DIlcA32
	kMALaimBY+BkgKUcu+PFd46Om14MWbv4jRG5Ck=
X-Received: by 2002:a05:6a20:4311:b0:425:6231:4bab with SMTP id adf61e73a8af0-42cb3a97688mr3619485637.7.1797742585169;
        Sat, 19 Dec 2026 20:56:25 -0800 (PST)
Received: from localhost.localdomain ([101.251.7.10])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce41d12a10bsm2679803a12.9.2026.12.19.20.56.20
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sat, 19 Dec 2026 20:56:24 -0800 (PST)
From: Laxman Acharya Padhya <acharyalaxman8848@gmail.com>
To: kees@kernel.org
Cc: tony.luck@intel.com,
	gpiccoli@igalia.com,
	rafael@kernel.org,
	bp@alien8.de,
	guohanjun@huawei.com,
	lenb@kernel.org,
	linux-acpi@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	mchehab@kernel.org,
	xueshuai@linux.alibaba.com,
	stable@vger.kernel.org
Subject: [PATCH v2 2/2] ACPI: APEI: Skip ERST records that exceed the reader buffer
Date: Sun, 20 Dec 2026 10:40:58 +0545
Message-ID: <20261220045600.71331-1-acharyalaxman8848@gmail.com>
X-Mailer: git-send-email 2.51.2
In-Reply-To: <1797489674.0b8c060af88ab8d0@kernel.org>
References: <1797489674.0b8c060af88ab8d0@kernel.org>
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

erst_read() returns the record length without copying the record when
the destination is too small. Checking the creator ID in that case
would inspect stale data.

Return -ENOENT before inspecting the destination and keep the record
ID cached. This lets apei_read_mce() continue past a larger pstore
record while leaving that record available to its reader.

Fixes: f6f828513290 ("pstore: pass allocated memory region back to caller")
Cc: stable@vger.kernel.org
Signed-off-by: Laxman Acharya Padhya <acharyalaxman8848@gmail.com>
---
Changes in v2 following Kees Cook’s review:
- Return -ENOENT without evicting the ID when the buffer is too small.

OpenAI Codex helped revise the code and commit message based on the
review. No kernel build or hardware test was performed.

 drivers/acpi/apei/erst.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/drivers/acpi/apei/erst.c b/drivers/acpi/apei/erst.c
index b186f9de75c6..5624ea31ada5 100644
--- a/drivers/acpi/apei/erst.c
+++ b/drivers/acpi/apei/erst.c
@@ -942,6 +942,10 @@ ssize_t erst_read_record(u64 record_id, struct cper_record_header *record,
 	if (len < 0)
 		goto out;
 
+	/* A larger record was not copied and may belong to another reader. */
+	if (len > buflen)
+		return -ENOENT;
+
 	/*
 	 * if erst_read return value is less than record head length,
 	 * consider it as -EIO, and clear the record_id cache.
-- 
2.51.2

