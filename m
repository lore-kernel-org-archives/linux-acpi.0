Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797742558;
	b=b63HuhgyghBXl8V4rFeA/yyEmaQu1il5SMlu8qAkxPwCH5PdV4fN/ym75Y8yxhVXn0lm
	 k0uErGOFcj2/RBAFgi80iuEKgDhA81UwreGgQtnSZncc8WuYL+rVAE3foRbfh3Y8XnM05
	 gYEQ9ghdAe2qdvIhR9YLFnAubK1HBFfLxYRCiMN1qO6pGbczUO9OhF/ytQglglQvh88BN
	 nb7JgbLpwHvwfCWgbYGtdhTwDzjfJXMlFXAcZGKWVIlowuXhP3keJxFoCVpgvtH2dGOf/
	 8wG8Pmsut/dzgolbG98bRtTOuY3Fs0upKa3e4b81HNU+q5o/CTo+Zqt9ZESifIgivNw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797742558;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=uYszuam0shZ3feBQu//KsU7xiyzNO0J3GenlC0G69ME=;
	b=op1JdFKsWph0nl8zR6E2sgo474W2f0NnSUDG+CL+RyVyXQqtgl+FuR6Ns2/hRIxBoL8+
	 Mrlzo7L9obz4xnWGmRHm53HhEHjLb8RkSVc3H+cSoSlbeVLtLMUX/xmgcyo8woJYSwC3a
	 GNSH5aluW72U/m2xrVufJjLuw2QBDiVjhHYWEmgAADVxrQGQvt6T8slNfUNjSrA/O4oUf
	 QzpCwLaEeh8B7GQ2AcZZBdafHOA9buVXyY64c/deqdtsGsOhxK+rDV/IOQDOnr+F6z3IN
	 TLPQsUts9CHAL2O/oQlZgbdxwaQg3qEhVgRYfFINh4tzWfgztHtb50LcfC5m2hkDaDg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ufiXFr2o;
	arc=none smtp.remote-ip=209.85.215.177
Received: from mail-pg1-f177.google.com (mail-pg1-f177.google.com [209.85.215.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A0981606A32F
	for <linux-acpi@vger.kernel.org>; Sun, 20 Dec 2026 04:55:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A0981606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ufiXFr2o
Received: by mail-pg1-f177.google.com with SMTP id 41be03b00d2f7-ce1b586179dso1097490a12.1
        for <linux-acpi@vger.kernel.org>; Sat, 19 Dec 2026 20:55:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797742557; x=1798347357; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=uYszuam0shZ3feBQu//KsU7xiyzNO0J3GenlC0G69ME=;
        b=ufiXFr2oBtNzjpwE+H9yK1A7b71EXdUQeZfZ04VD9GcpCDTEqVYskbXiHMFzbHcXbC
         In8mB7l7XpsTksjf3V6IF4+s1ypd3lqcCU2ZtEsjsEtknfw1nE9Ba9+cYQGKZRSmkw9k
         o6SrfKM+u/gNSPNijOOyPqbFtFsY77BPcyJOy4yu0n3Aaf0gGbuapazTiUzMX5pS5/RU
         3On3CHfzFJYOfREDxbUcdYUaolOcy7bwbUc9vNF7/Tm5ZybqhJHBlO2UqqE/1IK8t94U
         pSIZAXST2YQdFFEKcCmRh/LQIEuZ0f5zg/8h9weJH6ptA9tD/dEtZd4IoCbUyosvXWVk
         Aq9g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797742557; x=1798347357;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=uYszuam0shZ3feBQu//KsU7xiyzNO0J3GenlC0G69ME=;
        b=i6bFQou7cmcwPRIbXYp+YhQ0eWmBKeq4Z8vtWOLeQ+cU8NzHDLyxT0bNemk+MsBS1B
         tIoWsm94cEXtZJ/Qr65ET43qBMl9Mam7x6bcoeabD8J0tnJFsRB7shIvXbt6/VUp/KlL
         sC+5fMSyEwVHuCIfhfc/M0W8IS1hleagM+Lm+G+IZBCc0RvIhuZDHvsdEVaSjEzu80ku
         ia6JVXxsUzV2RvFt5qObzRnqr0AAESESDUJYofWCWzKMz9IzwLOnZUcV6xbi++JbzxLG
         h5TNVnONJHtybo0qkEzVKdun7OI1HAw/JZafQYgc7OP5NOa8aqJfMJNBZUegJyH6w8kw
         K4bA==
X-Forwarded-Encrypted: i=1; AL+hErFGya4o8leNp4HpEmH0KQHiXHNYrXG+/zDxny28uz/ywA3wxIO7Msn2ER8RPNw4wpBbTTr99kw34yxT@vger.kernel.org
X-Gm-Message-State: AB4q+uH2Uyah0uPT6GelwTqZUXp4vLLOyIiZCyPgAMtUDn+ueIx9NjsQ
	zEKyZy96sEhd5gWVq36/Xyk+Lfus8rTg+1VuaFNa0eiBuKPISJywHQ9+
X-Gm-Gg: AZFdTZdZEX3JBMrtdPaFfDeiFpX8qk8Xu87+FruS3vttMynjrTI+163g2Ip+bok812x
	vfGmVluxXxVq4lROtjQh1co0yJ8Esai2wxucgN+oVEDR6WOPivzshF5U4tyV7Qy7P0UINPkwOsp
	CNB8QKvK4j/TM8BFWhGLkkg1Wa2SMpQigun7KMsTryZNvxcsYr7tIgaH/QUu/w543dWetciTZt2
	AFn/Gcpg36FmV+hhoBsS/5zUtCccZmIOQK3074hvrMa3TOECAgjvKWarOgK2VgnVXsov+v0FLSv
	SgjTheWhig9u6EbxNNbagSl3gZDE7tMSCkpH2vf55jP844XVDXpsSe8br+pwaNxjDzeA1at1RiK
	73WY6PKbJ7GI1i9Q15L/58/E9fcaamI7cBUvXnXF01iFZonjp13w8oGWQ5eQjXmn535ZgEZBLYy
	gkHGaAqOgw8+m57EwI6jROrWr6IVuM/oB+0SiPI2jWeWRjL0/ZI8XTd6TI8cvSdvdMYnmRgqaCW
	IhrojdbgHKvinTScjC86wxEoHzbGNNjl9QwZ4TGB6CJAGqEqQR7yTgdwR9ew/jMt0kt5Sxn1QpA
	wA78zqM/slLCv5SUJ1cDRWI4zwpnJHSINDtjdqyoFi1Y9i/vmpFkwk3QulFDLKstskl4MOsYh42
	nAkfxtP9MZQ+hYaXCXPazXrwgJJZY1d+Kvf9jwGIb2xx8P8SXhAv03vTphkZIsOqIDhFWe55B1z
	c5wkDTOW2pGKuKyiVVSvZK23isnO/43g7oDgv7EJ7Jw+LvK5v654fCU2vzbH23U0fqUStxkBTQb
	FpYzdgNmAp2iY2Y0OLbw8HrL382eGW7P4VSe35R
X-Received: by 2002:a17:90b:4b0d:b0:3ac:7b9e:a545 with SMTP id 98e67ed59e1d1-3b9a5402024mr3179574a91.3.1797742556851;
        Sat, 19 Dec 2026 20:55:56 -0800 (PST)
Received: from localhost.localdomain ([101.251.7.10])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24623a8b5sm2398386b3a.9.2026.12.19.20.55.53
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sat, 19 Dec 2026 20:55:56 -0800 (PST)
From: Laxman Acharya Padhya <acharyalaxman8848@gmail.com>
To: kees@kernel.org
Cc: tony.luck@intel.com,
	gpiccoli@igalia.com,
	rafael@kernel.org,
	bp@alien8.de,
	guohanjun@huawei.com,
	lenb@kernel.org,
	linux-acpi@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2 1/2] ACPI: APEI: Validate ERST record bounds before reading
Date: Sun, 20 Dec 2026 10:40:44 +0545
Message-ID: <20261220045545.71297-1-acharyalaxman8848@gmail.com>
X-Mailer: git-send-email 2.51.2
In-Reply-To: <1797489673.498421efe49fed87@kernel.org>
References: <1797489673.498421efe49fed87@kernel.org>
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

Check that the entire CPER header fits in the Error Log Address Range
before reading record_length. Then check that the advertised record fits
in the remaining range before copying it or returning its length.

Fixes: f6f828513290 ("pstore: pass allocated memory region back to caller")
Cc: stable@vger.kernel.org
Signed-off-by: Laxman Acharya Padhya <acharyalaxman8848@gmail.com>
---
Changes in v2 following Kees Cook’s review:
- Check the full header before reading record_length.

OpenAI Codex helped revise the code and commit message based on the
review. No kernel build or hardware test was performed.

 drivers/acpi/apei/erst.c | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/drivers/acpi/apei/erst.c b/drivers/acpi/apei/erst.c
index 50c98db57e4a..b186f9de75c6 100644
--- a/drivers/acpi/apei/erst.c
+++ b/drivers/acpi/apei/erst.c
@@ -859,8 +859,16 @@ static ssize_t __erst_read(u64 record_id, struct cper_record_header *record,
 	rc = __erst_read_to_erange(record_id, &offset);
 	if (rc)
 		return rc;
+
+	if (offset > erst_erange.size ||
+	    erst_erange.size - offset < sizeof(*rcd_tmp))
+		return -EIO;
+
 	rcd_tmp = erst_erange.vaddr + offset;
 	len = rcd_tmp->record_length;
+	if (len > erst_erange.size - offset)
+		return -EIO;
+
 	if (len <= buflen)
 		memcpy(record, rcd_tmp, len);
 

base-commit: 01501348095533e86c662735e2b45e32950f77a6
-- 
2.51.2

