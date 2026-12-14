Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797259235;
	b=qamOVNgJGEqaO3TKH6gobCwKhtH8Dowdewx38TyeL/aCcVzYFaJBb2qYqIz+OLjhrLxu
	 4RNQmfgt7NJ0DRuxVNNbwxNhmgPPuGjNBuK2FoYt7XBCjFiG9v7Qn7R5P+ShhVQY1JF7y
	 q8IGxmXzQ2v0R4bITMK6kpzlvHbqW8o6Ik/v1SOiPFA/9fjYP+ck0NkabgIFlmGIsnzey
	 ePkexKb6ULcjcE1GZ8+xun8LKcP0Y/yVyzVhgQECuzycKoSqxIYabh0HUkAh/qg3eGV6I
	 goVwcwIJ0okL6gbBckc94UD6Q3bJczXXJrhr9qGMdmR2C+58UYUjmd1G4WcimqubEsA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797259235;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=fM08iqwhw0h7XZI/qdtwbF/u27tX/cu34gNm9wRVmXE=;
	b=vwk6g/raNHTlVR78ka9WJuRlfiPcW8WM4xlQ09ucVK8PG8IMO77cAkW44kGHATgwOryB
	 dv5+SUrs6tq3DgkVAkiI1yVABv+lgU9sPRjvVrDw0mqfiWbOo/yMSGk2SJ25vbE1sB25W
	 3mV+nF2XKMEQXFlm3TZjuBRiCq6NKeEAUN0faO0AFnaL6jnPNoB6QrNLPxpNFnAJM2DUf
	 zktYOoEmWidoJ1AHzRWVdy0MG0kqgY/TOk7xyfmi4iK6jcrmABOlGOX6up5hOBwda9Yln
	 Pn/S/Q9aCBjp+F1PiKWyWHDP8RQcoTcq6mpI3ovHh1W+IkIwxn29iDImD8LOawGbb7g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=grsecurity.net;
	spf=pass smtp.mailfrom=opensrcsec.com;
	dkim=pass header.d=grsecurity.net header.i=@grsecurity.net header.a=rsa-sha256 header.s=grsec header.b=eh9xqnts;
	arc=none smtp.remote-ip=209.85.128.44
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 776B5606A31D
	for <linux-acpi@vger.kernel.org>; Mon, 14 Dec 2026 14:40:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 776B5606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=grsecurity.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=opensrcsec.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=grsecurity.net header.i=@grsecurity.net header.a=rsa-sha256 header.s=grsec header.b=eh9xqnts
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4ba013938d7so35136795e9.2
        for <linux-acpi@vger.kernel.org>; Mon, 14 Dec 2026 06:40:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=grsecurity.net; s=grsec; t=1797259233; x=1797864033; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=fM08iqwhw0h7XZI/qdtwbF/u27tX/cu34gNm9wRVmXE=;
        b=eh9xqntsQ6c5oBJ9dwenhF52xhGLKwiDvazWJrDHdzf7UvFSxirHQgalsJrXUl/UHP
         ICipngb++wiqf424Qip+UnH0dFV1vlYvscgDtnSyC7dKriviSMqzndJn+R3dy9O2PZre
         9QcBc/Lw3f1oMQjQ8HfHmPxKihNjMPlqAtSS/boRuW2xd9/iicJZKPxQqWN6aSddw6k+
         6Fa4JLpirPvxFxokq0+iBR5q8Iwe5KCPSllgyDf2C96z4NOCA8nQKnFfXNsB9kDh0+ZN
         xjLdKPr4y93TL3/a3qIaLmEa6DJ0o2VoKZcqU+TYOCg1r5ya6O/bXhR80YQNUArA4xm5
         ky9g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797259233; x=1797864033;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fM08iqwhw0h7XZI/qdtwbF/u27tX/cu34gNm9wRVmXE=;
        b=YynlA0jWS4t6FpLIAe0xCHXiFhv7HlNYlZWocMCt4CF3hgKg6daMKdqtW3D2LdZsbj
         5nP3pJejftIXNLAmso07w3C0oJRHMyudopTblVfq7iqxIreLeMuWaR9Lagi5SVKxnA31
         VA8+qgKMFOaWVwG8PSYHhcfFS3EMw+VdIui/nk9Xfpymbfii3OIsMkv+hTzqcknf4CRP
         zEg/FDL5K0eQBAsFVjeblivlJjNfzovT6cT0p3iJ8D1+HtZGrcREbYxmrOgDC5POAPIw
         v8GRgVnGpPb8HWaoRs/yQNbvf/dNWJzrDafPqR/Mk4RJi6cyVnQZSPOZWD90BXjxCK68
         jGug==
X-Forwarded-Encrypted: i=1; AL+hErFDPlRaeze/gIx31q6fse3VV9M7vUsIAih4V+jOgQtzLCDDmf6Bs926Ku4ZQSw3g70m9Ju7iI/iTG2m@vger.kernel.org
X-Gm-Message-State: APuU4Z8MFVSPeEDuO4Ye1mnjBHSikeEmeYTxzHV8l3hu9SQ2N5nFc1p/
	ZmsU5layGjNTaRhXL+hVl6yZ7OoXGm0gQHMzgPJESuTmal2uGUC/ptNsl4QKsxpuoJE=
X-Gm-Gg: AZFdTZe+pLMY7EpqaHypFoaniFBcV6MrYaO3/lr2N3hDeXV2xG9QaBb0ZUlN2TwxMrR
	T40/wwPsTJrpbXaEqzODbDc83q+oOE0h31jm7FDkIcp8pnBecP0tAOfN7IA5Pa2GZQ2lHDpn0vr
	AQjoB3L9POHC0iMh3tssGcfZxxd6mIj7t3iNMegJj+KRui395pS8yUKZT/ppI4VAmJpAthxPe57
	CtJu/qBeRfX+DYrj3XXsRfKZ+Sj0VHiOdgic551iLhMIalLrogB0pAjtq8lrCrWBAMu8bFEZrAq
	lg9X2lvIlaQYngO/pROCsK0KqLzyRuCKa15Om+ZsLDC/AyjBJFKLBb5jnl0Uz+7Nh3u38o7ks5W
	qqzTG687f1FF94Lxm4y3+tph9VsyODbqPwp7a236TBLiPmDcAiZw2jrWUOzqNe7oTdbBjDAJJSL
	rcQFQauTo5l4TZz3sMK/zNc760NQWhy663hgSjpscMknwkhNORaFEg7PBFb/d1ij1DuHeAFWhsc
	lpuJvtWQOPIpZWO4sJwM/zKJK3poEITshctQANE7wi8qHaMMoumxwobufaHgBKa8+8m2rM78ktq
	/iNpOW44uAC0/hRzjviBdPlZJFI8DQNV1mW7jnIkmoiaXxCNOovJ5CkmS8PJQXUBMrdtJ+IUOWe
	xdp3iCJibbf5NkcHbOzEh8pOCq8yucotTnoA=
X-Received: by 2002:a05:600c:3496:b0:4bd:8265:8f65 with SMTP id 5b1f17b1804b1-4bd82659762mr49693795e9.7.1797259232758;
        Mon, 14 Dec 2026 06:40:32 -0800 (PST)
Received: from localhost.localdomain (p200300faaf038f00f7a2415e60a832d8.dip0.t-ipconnect.de. [2003:fa:af03:8f00:f7a2:415e:60a8:32d8])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e64d73add5sm10979530f8f.57.2026.12.14.06.40.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 06:40:32 -0800 (PST)
From: Mathias Krause <minipli@grsecurity.net>
To: "Rafael J . Wysocki" <rafael@kernel.org>
Cc: Len Brown <lenb@kernel.org>,
	linux-acpi@vger.kernel.org,
	Mathias Krause <minipli@grsecurity.net>,
	Michael Heinze <Michael.Heinze@stadtwerke-karlsruhe.de>
Subject: [PATCH] ACPI: processor: Avoid misleading warnings for !CPU_FREQ builds
Date: Mon, 14 Dec 2026 15:39:40 +0100
Message-ID: <20261214143940.1724681-1-minipli@grsecurity.net>
X-Mailer: git-send-email 2.47.3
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

Systems with CONFIG_CPU_FREQ disabled will trigger the following warning
during boot:

[    0.763323] Warning: Processor Platform Limit event detected, but not handled.
[    0.764065] Consider compiling CPUfreq support into your kernel.

It's bogus as it gets triggered during regular CPU bring-up at boot
which is especially annoying for virtualized systems that have no need
for CONFIG_CPU_FREQ.

Piggy-back on the 'event_flag' argument to filter event-triggered calls
to acpi_processor_ppc_has_changed() from regular ones during CPU
hotplug.

Reported-by: Michael Heinze <Michael.Heinze@stadtwerke-karlsruhe.de>
Signed-off-by: Mathias Krause <minipli@grsecurity.net>
---
 include/acpi/processor.h | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/include/acpi/processor.h b/include/acpi/processor.h
index 707bab71287e..0d79e1cfe8df 100644
--- a/include/acpi/processor.h
+++ b/include/acpi/processor.h
@@ -343,7 +343,7 @@ static inline void acpi_processor_ppc_has_changed(struct acpi_processor *pr,
 								int event_flag)
 {
 	static unsigned int printout = 1;
-	if (printout) {
+	if (event_flag && printout) {
 		printk(KERN_WARNING
 		       "Warning: Processor Platform Limit event detected, but not handled.\n");
 		printk(KERN_WARNING
-- 
2.47.3

