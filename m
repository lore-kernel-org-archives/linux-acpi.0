Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.70
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797618493;
	b=rA5LcZHYZbeJc5EKrDJEm6WzUzd9Nq6fhvnJrPrxDPgTmhTFJFaXvV0GzKve8/biw6+Z
	 o/ujRs2WWJE3nRvuG9mcfoG5BGC2p9p9eWfzjk6O5jlETUBDF0DDUxgFzya2Lpfsut1IT
	 Gt66ZdB4py+iN8FQZAB73ucxagS9ArdsE36tJfdmTa0kqU3mNbyJSgLN5iRlmbgvr5nq2
	 dRGh2ooBr0EW2H94EvlgXRBIMvU6/JHmgT6SHf2HpDnBt32WyIJRV+l6iK6HgOewVB3hf
	 rcciZlowiMhv4a5cXI6lZrDNI3GBQj38XrYlm0ovy3TgIjwse1h7UZMOTQrImmbxqww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797618493;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=tlSfDsOs8RnXfwmxrWq2pgXPs/1ydBYxjXzkzSjrsDQ=;
	b=E16GxaJ5ozVvPEge0Y4W3oeQ3jEr5P8KbniieWnqDyLC2q6qHryPaP3u060Y1HG3jNAe
	 dYjRQTuFYaMl4BEb1+kPBNfNoP1zSb3zRGdXMyC7bDLPIiXzhzRWGupbYFvRc1LVhPoyP
	 5BFaRg9yp408LmeoZFU4Xo5V/CdrG0LgfJU2WieAEaSlMp4ZTmE5MCeh0UScMNb2fQiRI
	 uCCAq2lJwt+0rtmNNxqXY2T2a/JM6mkBRcQ4o9JNsq8ESFU8PQH0jWwWkuo7GqvETOJD5
	 81tGtwipF52Hw7k7aTVu0EM6H7R8sbk2bCxwoLeCcP4ZYy19c293ndTzbZdcQAacA7A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--rathodpriyank.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=cx6kyVXf;
	arc=none smtp.remote-ip=209.85.160.70
Received: from mail-oa1-f70.google.com (mail-oa1-f70.google.com [209.85.160.70])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B78E8606A68A
	for <linux-acpi@vger.kernel.org>; Fri, 18 Dec 2026 18:28:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B78E8606A68A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--rathodpriyank.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=cx6kyVXf
Received: by mail-oa1-f70.google.com with SMTP id 586e51a60fabf-47b7f5b898aso1434016fac.3
        for <linux-acpi@vger.kernel.org>; Fri, 18 Dec 2026 10:28:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797618491; x=1798223291; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=tlSfDsOs8RnXfwmxrWq2pgXPs/1ydBYxjXzkzSjrsDQ=;
        b=cx6kyVXftRYm6st9SlvJGwBieaH76TQbY+btOlwq5/hNYuD893WOH6ZmrqcRvaYwgX
         /0s2Hrs8kG0Tbx3Ny7HEF9sOEbp5jAY048HggApDpwJHBkkkQJNxuILmHtoT9Vjc6zbJ
         lwjcgeFgk3XOBO0htqh4wORGnp2CZI8+GqF49nuY0cl259CiM6NSsN2W3ZdqTEP7Ko6j
         RHwMaYqlWz9DlGk6ocUArMbZdufEMGzfE3vLyCKOoimu49y2Zgz/fbZbEUGUovdhqvNk
         JpnOfUeh6AmhWhlhD5janjR+bgelSu99ujRVhWoVIJMn8YN8XvBcQYVkeH3wXi2LJrmi
         hxGg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797618491; x=1798223291;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=tlSfDsOs8RnXfwmxrWq2pgXPs/1ydBYxjXzkzSjrsDQ=;
        b=CYDJu8VoVdOFjPgMmrumCs/0xG86WFCfoBXwMGxvfQPNnGfWf+xzIIA5GVOEv7AH3m
         WzPKyu+tSmHa5oD7qIS5Si3x3A9t9oxSymqqAU50l/Tpjn+M5jeiLbBqHkBVND6WNytQ
         aUJ55DcOV4JHWVNF3JJijRlCfR3+gjZ2V/B+JbPU8a5f6qTMYkMD0Dzjlv8iY+9xqme3
         5UXCq4j26n+QKihicjeaPCkQkuyRMY+jaG42Rg39oZ2WGAwoDsjxiuROvoOuKz+X/84n
         5WFQI8TxIQMQeeA8N3hwIRRPj8D6BPnx5dmK8MI8O54CzVe9pJ1suc3U/ticFOTg6aXT
         yV2w==
X-Forwarded-Encrypted: i=1; AL+hErEn/GEF2Aiw3JasCu4s1DUb4AtrYwfdVY+oq9uWiormjH318/74Y/Bgxb5XUlm5E8ktiJXDwMywkewW@vger.kernel.org
X-Gm-Message-State: AB4q+uHKCD0PQrQkWNmuyvjlMDA+JlKMzH7LFPPGs65QOyND6I7v4NAR
	qFmJn+oVnzItrDB/tHcyZ0NyHXP4xbr6NpGu0DpgJvwoFS/jeuxlWirfDREo83MXH6Ye7POn49B
	K8VSjSgmL3w6cAK8P3/vG7ouePH+M1Ps0bQ==
X-Received: from iozh4.prod.google.com ([2002:a05:6602:8c4:b0:9eb:46b0:56f])
 (user=rathodpriyank job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6808:c3d8:b0:4f9:6348:cd3b with SMTP id 5614622812f47-582733da557mr5427692b6e.41.1797618491443;
 Fri, 18 Dec 2026 10:28:11 -0800 (PST)
Date: Fri, 18 Dec 2026 18:28:09 +0000
In-Reply-To: <20261208000205.1191421-1-dcemin@nvidia.com>
X-Mailing-List: linux-acpi@vger.kernel.org
List-Id: <linux-acpi.vger.kernel.org>
List-Post: <mailto:linux-acpi@vger.kernel.org>
List-Help: <mailto:linux-acpi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-acpi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-acpi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-acpi+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261208000205.1191421-1-dcemin@nvidia.com>
X-Mailer: git-send-email 2.98.0.rc1.299.g237ac43ce3-goog
Message-ID: <20261218182809.2255707-1-rathodpriyank@google.com>
Subject: Re: [PATCH] ACPI: TAD: Check for a missing _GRT return object
From: Priyank Rathod <rathodpriyank@google.com>
To: David Cemin <dcemin@nvidia.com>
Cc: "Rafael J. Wysocki" <rafael@kernel.org>, Len Brown <lenb@kernel.org>, 
	Mika Westerberg <mika.westerberg@linux.intel.com>, linux-acpi@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hey David,

The fix itself looks right to me, just one nit on the Fixes tag:
commit 95c513ec84f7 ("ACPI: Add Time and Alarm Device (TAD) driver")
didn't include _GRT yet =E2=80=94 acpi_tad_evaluate_grt() was introduced in
commit 3230b2b3c1ab ("ACPI: TAD: Add low-level support for real time
capability").

Thanks,
Priyank
