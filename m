Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797214197;
	b=BYm4PhcLqvTNleH3LcOLG3pCbehfROhbL1Dg8N64IrZ5tSEvYBFFlNY4T1UcMu+XOkXy
	 hUKEpzjB7WvBMsMVBrxDoJ/SQXlX/uQiOeUEoUej/ajSAt8a2s9/2PvObSNULc4lo+GQ+
	 I+mF6kfZmzeaOZgmjcKxgwytnb7+c3fomfm+Dt8YsiZQ4/gc8Vl5iEMOFGbEydc9bZtmK
	 n5if6R/Y2eDlS1BQ3U3KAy9vX/sH1y87KAol5UW7uAv8VZoDBEphxl69lXzE/Gmw6YOr2
	 3Xg3tcDWik0NlCOW2CdTNE8leG2tdSYCPBNBiWgWF9+JqSTyGdxRuS3/bV7AFEIXVlA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797214197;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=5yGwfnLvYdh0eoGSBR3P63QNaJ2axWbqrdmiR5lnwQk=;
	b=iQjoVNIAbbX1aHnLPEOqnt8S5KYCD1bchdt3tE2o9N7g5Tx4cvnduUNVCzKGyMuZ7fne
	 huDPMgK9Av++FfwnsEfa8SQWkvZy5A4XqIL4CpmBMjZoNJscvAPvTND+6RVlUKbsadMHH
	 6fV4/pvul9Akr6XDxYS7sCoYvZzOY3QeGeW5uQiwq7EUIReQBXWH9KioGSXBxjIguFOL9
	 cNYdGcqbUzcsedskTLg1u7DBK++Xa256mddJorcC+cNA3sPrS2ojLEQ/CPAv7t+lheqkU
	 eIawIVsWLQM5zTkunSiNXU3Mus/UNy24IEanA5drROdieTlXT5SiT3O3z1836xDGKWA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QCrp4V76;
	arc=none smtp.remote-ip=209.85.160.53
Received: from mail-oa1-f53.google.com (mail-oa1-f53.google.com [209.85.160.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5912B606A327
	for <linux-acpi@vger.kernel.org>; Mon, 14 Dec 2026 02:09:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5912B606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QCrp4V76
Received: by mail-oa1-f53.google.com with SMTP id 586e51a60fabf-4bd734cf350so1466983fac.1
        for <linux-acpi@vger.kernel.org>; Sun, 13 Dec 2026 18:09:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797214196; x=1797818996; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=5yGwfnLvYdh0eoGSBR3P63QNaJ2axWbqrdmiR5lnwQk=;
        b=QCrp4V76tZ1EO09jN+Nz3V4+Bn8nVaxJHEx0WmCz0eIbsVO8UxscJ/bOCeaz0MEVNa
         nkWRbfiaNp7w1ocitI7F63yMbMcGXw1pUhHYuft3UsDziNq9WBEUzHemI2MN3Btttqvj
         Ho4Hu3LHSsRZDk0XwRjC7p//kDHulEmfuTPJCI4Ygx4eGunxzRciHnp8ftfaJSHsAqnC
         bOPSfY0bOu+M8zbqfx5yvFvFsOw3Womufjy0fLlW6OYehgfAyS7/ohHUumBUvZk1i66x
         2sVEIEgp8/OvCxC0+gyM90/5PZvivPXmmh2Ddzgr87j2b9uIY6LMhK6i7W8M+TywQKb3
         dlvQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797214196; x=1797818996;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5yGwfnLvYdh0eoGSBR3P63QNaJ2axWbqrdmiR5lnwQk=;
        b=uleUe75nLH+01CUgMkL/uqlrcBQjK1EqHbvmnBXJJxYqZK1nwjbzYkx2o7n7PmMEpq
         gYrf3qcjqzcfmDXsKuqjzb1oZJj2BGYCcQIn1kah2AZGaYeYYyNrZ8ofrmUalrKyf9+s
         sKFJNxVv0E0sqMT1zCFdVcHNw/BqNVvZ6Bfb62xxbiV5GMjP4NPfwlFa790aA9jQC5Hp
         qySlsV9/Ya/n53wniryBrIdyeQOZsgsXKHhn8fS5Rcv5lDqI3Yo2O4rmmfJ7yBg6Frez
         99C7QX91mb64yOWvVTFi0s9T/Fs0r3zVthO90/YiySG4WX+UUzg4jkRbv/Hr+I3gVZVk
         WNzQ==
X-Forwarded-Encrypted: i=1; AL+hErEHnJ4U7LKJA3jgWcfnnR4+BRprpL0JxD+fsQLdR8R80BoEC4HpLpSqBvj8hilMTWzfCOwk4kc7xqMc@vger.kernel.org
X-Gm-Message-State: AB4q+uGRUxX+WJU8HJLlm/gfsuACdcQ1hB5IayTd6/+JqXlkxwVqKm0B
	KFx6HjjwXElStqsGXQu2DVaTBf145XlB2SkibrjlJySB/YsEJwewHm05
X-Gm-Gg: AZFdTZd564GOORShtyHav9EE21rAZBTmshiLaOoaEf5hyBuC8OWlbFSdMrqBhsTK+Jn
	StJtY3xSgL31lvPl0b4AXcGoWyIUUcMOkLh15DZZzFFGhAw1dWATT89jy6sQsBgtzTcHnli8liU
	oOE2gwVrCQUIL61Eb3+HYhdhgfREWOYlFwfN2wluK5B7exlCClRr234r9UBvKTf4XlLJleEcJuu
	mobXmgZw7GzIeZD+MReU+b6JabU63oQv2LQ987auOGZqqg+E2cs5IuV+6ZmRg/BHkaKsMn05lHC
	uitoP1Lv0pGr2/jb38VFCxtqMhOxTm99FDbnsRFqQYLt4L9ZpzDE+fHlgCFago4H3vlhjUtaNTd
	2aFGjjaurXz7sI9YONkz3OEEZct1h780ExBft5dgtMYt2ACTHIxUQ5nHv/c+F2zEql6IHi4HTNb
	BhbKZTremxF/8RNEnbjUyInzqcX8Ber+wW7udBlbVSLssJ+WbKIpbOXDGVQGgXw68n/VPWGxKkA
	13Gkk6zzrIYjchfJnthrRnLJcIs4+0ssypWU85lVekvdRIKFkCLlr4DEHVY8B8IJdVHpcb8Gyrn
	659jbY0dCae2/HPA03Rbhpw6C/N7fNcHru3rt4w+ACrAEgpnvmaU5l3Y+F1XUaMNsLVTBxsVi/z
	NNXaadmXtfuHFlCvd8CR5A+vKmPSehA==
X-Received: by 2002:a05:6870:4ccb:b0:493:186e:b51 with SMTP id 586e51a60fabf-4fe2aa201b6mr5386885fac.20.1797214196344;
        Sun, 13 Dec 2026 18:09:56 -0800 (PST)
Received: from desktop.. (S01063c2d9e67a48e.wp.shawcable.net. [50.70.126.132])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-4ff561e3317sm4421369fac.2.2026.12.13.18.09.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 18:09:55 -0800 (PST)
From: Jassi Brar <jassisinghbrar@gmail.com>
To: Sudeep Holla <sudeep.holla@kernel.org>
Cc: linux-kernel@vger.kernel.org,
	linux-acpi@vger.kernel.org,
	Sashiko <sashiko-bot@kernel.org>
Subject: Re: [PATCH] mailbox: pcc: Release probe resources on failure
Date: Sun, 13 Dec 2026 21:09:52 -0500
Message-ID: <20261214020952.2367253-1-jassisinghbrar@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261028154841.3315321-1-sudeep.holla@kernel.org>
References: <20261028154841.3315321-1-sudeep.holla@kernel.org>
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

[1/1] mailbox: pcc: Release probe resources on failure
      commit: 8aff4512a72e

Best regards,
Jassi
