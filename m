Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797102201;
	b=CkmF9ftBGJlyqYOQ2tqVYkLB+NzheDAeqAreoD8JxczGf73Vr4za6U8jHCDXtvn5Zr82
	 ZjBCTRp+5pNdshA6oHbXel+qoIMGiz96tvEiTrpURGxFeoa5auCH0SqcA8ZvbUSzANA6O
	 ntrB4zPlML6rXAngoqdmkzb47w2b3IFcJ39DQD5w2fDWn0kx1KdsHAc4hSzOF1XGPPdek
	 4JYwO8Lplvysm1wVu+HZV/87DrBJfuMvLgDnc4o6a+BHivLZ2iq1Z840M+cBzVHPLTgLl
	 zagT8E9OxTKItysRZANzIR6TXRoXU95ZJgaDlj3IEMrX+tmDEaTJBDcHDVS+U539qCQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797102201;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=dz4sWjw3ThSuIpsBSjEznD6yUo/kyZC52dDS6X+QiSw=;
	b=cNH8gWqQYP+m8Gezfvz0ELNZE7Cca2Tbe4NYyKDWK+gg8wFrrk3rVzhrgRxR2BX9Fwz/
	 xB2xINz4mh6Dv+SvcohtAo1W0rSrULaciM+Ka8kv76jTB9cGV8JJ4f9Ts2l689TESYo0t
	 vfvyajg3vJVL6Yg4YWXFMY4yrCnvBGToRcNi6kdpkkqwWwXMJKJERAS6XOgqXdEzbt//m
	 yx7NWtI7w0Y1OBVw1dgffi+cJC4InfcCWV9s4pYI6uO8n+qrOLeEZ0JzNLzigXMP2inn+
	 v7O3NJ47lcuDnRKNcxB4Ydpg9BmafKn8ceX3dPM1mU0TWQ0r4kZpayovKhJkKXWOlXw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dRvZiYXo;
	arc=none smtp.remote-ip=74.125.82.171
Received: from mail-dy1-f171.google.com (mail-dy1-f171.google.com [74.125.82.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 46D4D606A31A
	for <linux-acpi@vger.kernel.org>; Sat, 12 Dec 2026 19:03:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 46D4D606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dRvZiYXo
Received: by mail-dy1-f171.google.com with SMTP id 5a478bee46e88-3874cf36e63so3059118eec.0
        for <linux-acpi@vger.kernel.org>; Sat, 12 Dec 2026 11:03:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797102200; x=1797707000; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dz4sWjw3ThSuIpsBSjEznD6yUo/kyZC52dDS6X+QiSw=;
        b=dRvZiYXoZl+BLrIMFvJjHPMGlYNBoKH7V+GMlo7ZAAL7kIaN4EqqN0m9dZtSZBhgm/
         vytxfauzl244gamfwaQe+urk9OySYM9aemdxl3M5Rs/fYEms+mDxUQDuDRtLN9UUBT8j
         7WLJAcA5nnPAq1/uj2vDXiwnAH+3kvHto066/pBbdRkJ1E4qSwN2RVLN0EEHb4kKC3dt
         0vraWAQE72OwooZGf+h3fd/R5ZSai5NxmRiXsQXEGEqI51bqQdCE83LFvCdQ3Dj29TUh
         5iKpW7N7JtV8wBhTGT1+swJ/DUNSoFc/BptAVcuNY6qkDLMAs0STNEIkisBxL38KzTQr
         OyJA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797102200; x=1797707000;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=dz4sWjw3ThSuIpsBSjEznD6yUo/kyZC52dDS6X+QiSw=;
        b=hzH0fg8cHUJjYiRf+zsreOdQIhM3BkIFK989ISJLVhEd2Y47W+mQVUosQvo1uXpdMb
         DpcKbKzaAGjy7dHQ4AuSx3gGpK0j7GseM/7O1fJis1kFElFW+VNCMUNyCnoabKhBBjqT
         bbp10zzeF/BTNcytmLmrnZV2cAYCuH+/QEHdOm+vbW603E1O6ZAsRYcHjCVOoLG8Rwl0
         NPjMWVzQUprdHZnbB+7qBj2d0pDAt6uy3MbK27Z3cJIKE7DWH8b+zBysxLUB5blQYzQg
         AJA5mVAhBjmek1KdFin9TpQQNN2SPeL5unI3PPmzuZbmg/rEALqS66Ufxfl6XdDMMs7T
         hvEQ==
X-Forwarded-Encrypted: i=1; AL+hErH6GVnCHOpulntE4EgD9UkRaf00Bw8Prq9Mlf/yXugVkK+tuik2lILK+2FhzH9FR433HNjAxwA8qnmS@vger.kernel.org
X-Gm-Message-State: APuU4Z8px4UuAM9ZcVcqYiKA4CvqG4fz5i114+dKrLPH2hxL3jhrWNud
	Wd4TihVc/zRX5SeCm4aRgFhbioVr7McNnOIU8Hao8Wc0HqMOOEzMk9OU
X-Gm-Gg: AZFdTZc2X+1I8vsYbLfcKCvAEGPcToHYecA2U2q/gsvax8JArhwnB80izK8gBZ5Oljt
	KmmlcVo0VnTH14Euwq6tfiuqeiDkHK1nSrgKetisGUP8fkkyvopyETntt8QisxBxdbn39qAyrhA
	Yor/p5gtM6EvPKXPLRIPDQ8kneqa8D0O1A3R6CvLaP9szr1uDfhwT+WFwJPY5ISKxLzV6mvxi/P
	C0D1LCiUNruZV7c8UYdS13JPFOBkHkSinHO+RrSFBUdASJifDJLMpvXqnqSslh6dD5AuDmm15AC
	1YAA/sVNif5YTyW2KwPdbIPzftA6CuiuFYTXus8NE/s8V2OAaZooKDuy6e1pYCzSz+VowhPaWpo
	/Vk6ufL4jc+BJbZ81NrNEbWwoail/eaAgk79m5c/Hajgc9g+fqiOg5Gu1/3cmJZwWer8mtBz7s7
	TTWSf34RD5id1Cfn70vhECCDtGwV8VurEH2M0y5ZZVtFNJUfwr0lP9CMuMUMbDr//pvJC0MvVNP
	OQQIrZwxfjop+Qq7IE2Yia572RwL1GzQhVr+AAcJMvV+Ikeo1Gte/4W/SWwWLXh1jSbW4mVQp+g
	C4ZVMPM9/UEdKAs+QjcAqtH7ZD3v9D6ydD63SfCMps1KbFusa9HD1+Or13M=
X-Received: by 2002:a05:7300:7315:b0:386:a01f:a36b with SMTP id 5a478bee46e88-389fc97af19mr2026480eec.35.1797102200319;
        Sat, 12 Dec 2026 11:03:20 -0800 (PST)
Received: from archlinux ([2804:3bf0:fe29:9971:21a0:c046:b8ee:b921])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f758ec66sm9391809eec.8.2026.12.12.11.03.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 11:03:20 -0800 (PST)
From: Munique Feitoza <muniquefeitoz4@gmail.com>
To: rafael@kernel.org
Cc: rui.zhang@intel.com,
	lenb@kernel.org,
	linux-acpi@vger.kernel.org,
	Munique Feitoza <muniquefeitoz4@gmail.com>
Subject: [PATCH 2/2] ACPI: processor: Pass target CPU to call_on_cpu
Date: Sat, 12 Dec 2026 16:03:12 -0300
Message-ID: <20261212190312.56847-2-muniquefeitoz4@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261212190312.56847-1-muniquefeitoz4@gmail.com>
References: <20261212190312.56847-1-muniquefeitoz4@gmail.com>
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

Signed-off-by: Munique Feitoza <muniquefeitoz4@gmail.com>
---
 drivers/acpi/processor_throttling.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/acpi/processor_throttling.c b/drivers/acpi/processor_throttling.c
index d1605e0ab61fe..990a25392614b 100644
--- a/drivers/acpi/processor_throttling.c
+++ b/drivers/acpi/processor_throttling.c
@@ -1122,7 +1122,8 @@ static int __acpi_processor_set_throttling(struct acpi_processor *pr,
 			arg.pr = match_pr;
 			arg.target_state = state;
 			arg.force = force;
-			ret = call_on_cpu(pr->id, acpi_processor_throttling_fn,
+			ret = call_on_cpu(match_pr->id,
+					  acpi_processor_throttling_fn,
 					  &arg, direct);
 		}
 	}
-- 
2.56.1

