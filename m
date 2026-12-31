Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.70.43.100
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798728837;
	b=FMYa3HP5pQxvxPSaFOM8CsS9VCgFuCH46uwN0jAeKsFzdNlIqotkR154aLfXaGlA82DN
	 IvUBT7R5wJyvkM4+8eOV9ZpHGd0Bp+/Gxc61vHjqN91NyeKOyzTcG08G8LnPYvp58s3YJ
	 0HA0YLreLeWw0QvtzN7szl4CmyqfU+XGg4m/bUPz5UGPpZFBVjctoHvfS3J7vYQPiBVza
	 KsrTbpawdVNaMKohgU5e4rdB1k5vz7mL3dGAvofxVMfMnpAQbFLfy976Qs1WDMc3mpyvm
	 oNmk3OsJeamKzX4DUSOc/9aj4lNCHBKkoTJslwaSsGskDPC8/9FMSIYQ3FkmGAk7lrw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798728837;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 In-Reply-To:References:Feedback-ID:X-Pm-Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=grh8756RiqXxwzK63kSIowgRDsxkGNVJLZ6JdRk3omM=;
	b=01pptJ6lfe2cP7H7Ca3a7iggV6UzN/ilHXP3thF0EIl3SK2yZQ0GS9VWy3weu0FuQalf
	 pQldw+n3BKqv38WwLJveWMB787ezmTX4xjloawdQgkUvAri9HP6W9jtUiPavH/0qappgn
	 Yja38nq+/oifmcP9esWXFQ6/mH3ioDdtwdhuu1j7nE5OTITlstZc9DRIPZCkI2A2Lpjtc
	 ttYmyzbK/Bbo1mJIu6YE+mrOtcQUx0bvrFyeIqC/bxC8JtXeH0wcFw/LhU7iKccDpTcuh
	 mzqPLvAiH69hcNn3G6sAqesPcWgprOPzhXbU4wahvdYi+VJhjPwnmztuTZQnBRgl1Yw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=proton.me;
	spf=pass smtp.mailfrom=proton.me;
	dkim=pass header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=protonmail2 header.b=IB1K0ap+;
	arc=none smtp.remote-ip=185.70.43.100
Received: from mail-43100.protonmail.ch (mail-43100.protonmail.ch [185.70.43.100])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 292A8606A684
	for <linux-acpi@vger.kernel.org>; Thu, 31 Dec 2026 14:53:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 292A8606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=proton.me
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=proton.me
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=protonmail2 header.b=IB1K0ap+
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=proton.me;
	s=protonmail2; t=1798728835; x=1798988035;
	bh=grh8756RiqXxwzK63kSIowgRDsxkGNVJLZ6JdRk3omM=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=IB1K0ap+RZBt6hr3LoLOkF02V1hJrcAGUL3zFmGhBbK2rBXLV1TLEqM1GWuKeZGjz
	 EaVv/5U/V5jnhyDNP9JjVCag9UzYjmtco2Wv0vN8eoop4Eb8cR+16zuaUeoVq6PGOd
	 P4H5MYkmTw9NngMWI+GqbLr0dAfZN3eHsShqm/qjYz4UkDQzTk4CIyEgr5EUEsB3XM
	 4d10I05WWKXrcOM2t3yEfHQWsUCavE+WSIZrvt9pVQ8VIWcmwtDv+IMP1nyWw+5J7C
	 Ue2rz49pSkW1uMniI1fqflCtYA/AURBC2wT5SpOqyNnKKsQWmuD/E/tg6zqm+oAiWZ
	 9cL9flW6wJlEg==
Date: Thu, 31 Dec 2026 14:53:49 +0000
To: Mika Westerberg <westeri@kernel.org>
From: shore <shorezero@proton.me>
Cc: Lenart Kos <koslenart@gmail.com>, Mika Westerberg <mika.westerberg@linux.intel.com>, Mingyou Chen <qby140326@gmail.com>, Andy Shevchenko <andriy.shevchenko@linux.intel.com>, Linus Walleij <linusw@kernel.org>, Mario Limonciello <mario.limonciello@amd.com>, Shyam Sundar S K <Shyam-sundar.S-k@amd.com>, "Rafael J. Wysocki" <rafael.j.wysocki@intel.com>, Bartosz Golaszewski <brgl@kernel.org>, linux-gpio@vger.kernel.org, linux-acpi@vger.kernel.org
Subject: Re: [PATCH] gpiolib: acpi: Add ignore_wake quirk for Lenovo Legion Pro 5 16ADR10
Message-ID: <uLIG07eux6GdAPTW_JkM1yyNtl6GLNFyxzYniVk2eWhl54-kAs-VFp2wYVUoY-j6gqHDzeSv8S1YUtmV3USpvfFLv4zo2PCm32oEkvA_u_o=@proton.me>
In-Reply-To: <20261229075049.GA2848@qnap.lan>
References: <20261126104936.GO191152@black.igk.intel.com> <20261228234641.6575-1-koslenart@gmail.com> <20261229075049.GA2848@qnap.lan>
Feedback-ID: 207246700:user:proton
X-Pm-Message-ID: 9bc29e2f0f39e1cea90d15066daf985beccd47ca
X-Mailing-List: linux-acpi@vger.kernel.org
List-Id: <linux-acpi.vger.kernel.org>
List-Post: <mailto:linux-acpi@vger.kernel.org>
List-Help: <mailto:linux-acpi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-acpi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-acpi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-acpi+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

Hi Mika,

Sorry for the late answer.

On Thu, Nov 26, 2026 at 11:49:36AM +0100, Mika Westerberg wrote:
> Below is something that I hacked together with the LLM that I hope handle=
s
> this so that we don't need to keep adding the quirk. Could you try if thi=
s
> works on your system?

Lenart is right about my laptop as well. The 16ADR10 uses S3 by default:

  $ cat /sys/power/mem_sleep
  s2idle [deep]

My report was about S3, so the draft does not cover it.

Without ignore_wake, on 7.3.11, on battery and with nothing attached, S3
woke up within 3 seconds, two times out of two:

  PM: suspend entry (deep)
  Clearing debounce for GPIO #4 during suspend.
  Timekeeping suspended for 2.845 seconds
  PM: Triggering wakeup from IRQ 7
  GPIO 4 is active: 0x30047c00

I also tried s2idle under the same conditions, in a fresh boot. It stayed
asleep for 58 seconds, until the RTC alarm (one run). So I can't reproduce
the problem in s2idle here, which means I can't show whether your draft
helps.

One difference from Lenart's 16ARX8: his laptop wakes up when an external
display is connected. Mine wakes up unless an external display is being
driven by the NVIDIA GPU. In both cases it is pin 4, and its _EVT handler
notifies the dGPU (\_SB.PCI0.GPP0.PEGP, 0x81).

On Tue, Dec 29, 2026 at 09:50:49AM +0200, Mika Westerberg wrote:
> If it fixes the issue I don't see why not. Although always better if
> there is a way to avoid the quirk completely.

With gpiolib_acpi.ignore_wake=3DAMDI0030:00@4, which I have used since
November, S3 holds, including sleeps of about ten hours, and opening the
lid still wakes the laptop. Would you take the v1 quirk for S3, or should
I send a v2 that says in the changelog that this is about S3?

I used an AI assistant (Claude) to prepare the tests. I ran the tests on my=
 laptop.

Thanks,
shore

