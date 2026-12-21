Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797869662;
	b=iVeJ7f2pAMUjcCbwetgNFWmhU40zts/eS2+mVOsjL9BFfJYDAfRxb5/tGiytzRF/OF42
	 HFwf4nzI/fND+GU3fUJQQYUu7k73eZY0UsBmhnYYvsT32X5kXIHz5ZFYUs/3l+rhpO5jB
	 /fLEP1XvnfH0LBZCi49SSWgAKhORNUvYxzJqr42E9NRNdCwLVsHQgCtK2MzOnFnO/fl2N
	 ++wrLVazQmsbPj+5A00/ORTbRwhz0GuDJ+zRwiTgyTGRaLFmsPEZ4H2XvmfU7bOwaikPY
	 m1ct52TXF40fXQE3C2N3xCyd1RnWGwhu9MN5aXH95s5mdx/iFcmMScFoFGu+hwqqK7Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797869662;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=sOBJqHJgMYEhbXTnL9qcmVWIvI3fwAriBEg4G/aK2wU=;
	b=1Ov+MFn8vxcJh6WeDMpwRI/M91WF5/aLvnaF+gr+O3QqEU+kTlrGoeC75c7IkAAkPKla
	 3uYf0Z92AcSP7RTMKRoxlne0G5HTLBQCC1iigcb85IVA38CRN8NUFJWpKh4LRm3tKMtrR
	 3MiNqMEUE2vIHpczB/onYfBsJ0rCssmp/pqkKca3odezytffpZLAVtseEaiFIxCeEuJNx
	 qWbFRYSd+DLkSRMQuW1bkWmf02xLvWgrPNpFrTWs9klkT/NHJB+k+IaRQbcp461ORWYOp
	 8DrJ5NYNmoPw2FtbhvchASqjUaGFXnLQBPUEtQsfzxDaPkHhFlXb2B62sozizNkDlaA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bzZ2XohV;
	arc=none smtp.remote-ip=74.125.82.174
Received: from mail-dy1-f174.google.com (mail-dy1-f174.google.com [74.125.82.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D2DCC606A31A
	for <linux-acpi@vger.kernel.org>; Mon, 21 Dec 2026 16:14:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D2DCC606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bzZ2XohV
Received: by mail-dy1-f174.google.com with SMTP id 5a478bee46e88-38aa699ce1cso3318381eec.1
        for <linux-acpi@vger.kernel.org>; Mon, 21 Dec 2026 08:14:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797869661; x=1798474461; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=sOBJqHJgMYEhbXTnL9qcmVWIvI3fwAriBEg4G/aK2wU=;
        b=bzZ2XohVZzRJvCiXjEtVeD2gy0J5XeWai50JAV9AiU6G5HUONJfVGw7rsQbvwplbep
         lCc9K46XN7o1RDmu3/PIIv+rEM7k2AwPNavB2e0R6mnmry52eYhHtIDELWt0buwclCsX
         Nu//a8vNm7yJUcllFv8KnaLAzn1fFKFs/JGI89kzCxK8AWxhoSRKrdG+NCx+8m/SMmlP
         vUGux323EANSx19NSsczqGRFcaQ4OddS7jKbMC+Gtc5hsZwI96OR0y1azAQGCVurzBiX
         AnPvjW3VyOugtg8xQfSzLXWU3qkvrUz7eBu3h7VHZrDsHvow0epIJplZ8IIyfAXtj/Pa
         PnQA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797869661; x=1798474461;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=sOBJqHJgMYEhbXTnL9qcmVWIvI3fwAriBEg4G/aK2wU=;
        b=0dhJlA4G9+6kcerWzl/w2KngirMUIp8VMkQjYTiv1rbOtuCR8EkxxouAkQxCcWj0WZ
         fM1YSoCTV2RwhRqjg7k2+DeZmUl10Y8b+bcB0VQpqPWg0lY0MOpG7SsBB2TWxQY8sCoC
         tqfDFKUjnylApIr8IG9TTxhWpJlu4lw8cQtefN4Ekua57FffrMNv+UQu5Sod9iti+C4S
         mpJVj+dC14G829ClhBrrt4ouuLCgVLBoZWEnvVk8LapbspakYeewAupQZL/JyM30C+jG
         yMfWQDSSRoM4/lsBgY0pltrGWbqBzYNyeOW7HGNj/a+ncTsMVbN4bG6GH+mXJGMHIfrW
         yctA==
X-Forwarded-Encrypted: i=1; AL+hErGUgd17MiwFaPhlVWj98yWQY+jPjJ7lKmnKYY8KDlpu4f7UY4SLuoR9hwEVuU5XphIbBsQEWkgsHDnH@vger.kernel.org
X-Gm-Message-State: AB4q+uEAxIY4H0BKv78GVclzWQW+ADwdFJT8MaZCbLZSSH7ZSJomzuOv
	1mzrEA48CI9E1Mgoh8Lw2DtS1zk0a+kssuVH6K++k/oPIAAWCxCHXixI
X-Gm-Gg: AZFdTZfNv3oIPM/7WilHOPpeABy2M2GWDMwiqDvyjxrgQHtvu+Gv8T1EKei8fhHT2HY
	j8XLyWs+XCDYS2++JogVU9dltRIEh6dkJxxEdm9cifYrqHPSMvBnibjwZAiFJmZYrsGEhHg9viC
	haRXXnacjENxFgKRjzhWta9kHQalUx7KtFnBSf6Nn7AW+ENMUnvz6zJUBw/7Igtjw2Q94dVD0MT
	XlQAMt+uQuXImFdPLUI509bKkL7fuqstcIW7Ho6v0igFHDLDJRP8dOi6dMiDBNSv/Lnc6k9S1s/
	26jwja9DiKphILo5W2x9oSyTzyM2wGX5pKJdmIN+OSmehzDsp/SwVEItJOj3q7hZsFk+V+N2yeH
	1XEnK7Jn3C9sonjnxYJkvECv4GJIswMZGPl4A095w2BUxQySu08szMo/y/x9b7AZDGIVlWDljqw
	elRGt8Rvexxo77KV6X1/LRRr6LRsUnc+X6ueLEIY1eYxVGvBO1TvAyo1XmEyxybel650oflN7jL
	GrNzjq5NDsv2ltZ06IIlDZBdMQZtUBevnVXJ78i7oepJrmKsTj7SfMalpaco7EWd/KMih0nNsyG
	uPnp2fzk/+K2IaWsx1it7KxPwHt8UI4+LnBMhP8I3LXUeAq8UPBcVp5U3dFslCuQkzOR4KIMjNZ
	WGZrdWyfYSevByJ+MU4+uW2iwzfqFWGiGa7UIDKW+f/Bae2v1b/+NWHi/Bw==
X-Received: by 2002:a05:7300:30d2:b0:389:abd8:9f87 with SMTP id 5a478bee46e88-38a9a362fb1mr9974367eec.29.1797869660609;
        Mon, 21 Dec 2026 08:14:20 -0800 (PST)
Received: from ub-linux711.fyre.ibm.com ([170.225.223.17])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38acc1ebbedsm4402286eec.2.2026.12.21.08.14.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 08:14:20 -0800 (PST)
From: Chelsy Ratnawat <chelsyratnawat2001@gmail.com>
To: rafael@kernel.org,
	tony.luck@intel.com,
	bp@alien8.de
Cc: guohanjun@huawei.com,
	mchehab@kernel.org,
	xueshuai@linux.alibaba.com,
	linux-acpi@vger.kernel.org,
	Chelsy Ratnawat <chelsyratnawat2001@gmail.com>
Subject: [PATCH] efi/cper: fix potential truncation in cper_print_proc_ia()
Date: Mon, 21 Dec 2026 08:14:06 -0800
Message-ID: <20261221161406.222193-1-chelsyratnawat2001@gmail.com>
X-Mailer: git-send-email 2.43.0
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

GCC warns with -Wformat-truncation=:

drivers/firmware/efi/cper-x86.c:295:72: warning: 'snprintf' output may
be truncated before the last format character [-Wformat-truncation=]
drivers/firmware/efi/cper-x86.c:295:33: note: 'snprintf' output
between 2 and 65 bytes into a destination of size 64

infopfx is built from newpfx plus a trailing space, but both buffers
are 64 bytes. If newpfx is at its maximum length, the trailing space
does not fit and the output is truncated.

Size infopfx one byte larger than newpfx, as cper_print_proc_arm()
already does.

Signed-off-by: Chelsy Ratnawat <chelsyratnawat2001@gmail.com>
---
 drivers/firmware/efi/cper-x86.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/firmware/efi/cper-x86.c b/drivers/firmware/efi/cper-x86.c
index 3949d7b5e808..190e0805628f 100644
--- a/drivers/firmware/efi/cper-x86.c
+++ b/drivers/firmware/efi/cper-x86.c
@@ -259,7 +259,7 @@ void cper_print_proc_ia(const char *pfx, const struct cper_sec_proc_ia *proc)
 	int i;
 	struct cper_ia_err_info *err_info;
 	struct cper_ia_proc_ctx *ctx_info;
-	char newpfx[64], infopfx[64];
+	char newpfx[64], infopfx[ARRAY_SIZE(newpfx) + 1];
 	u8 err_type;
 
 	if (proc->validation_bits & VALID_LAPIC_ID)
-- 
2.43.0

