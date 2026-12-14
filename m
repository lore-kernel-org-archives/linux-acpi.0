Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797281414;
	b=qiXWsMpEqs7/1RaeotVuAmTFuapWK/c3Eww5POdyOu0KS4HhalIehiTU2ovxWlCZGUg+
	 BryGUyeNRdnXY9L7UPIN/ifUkhFmC+rSpjdSPbYjSTPB4I0TbFmA3t6UQXuNuMz1z+RY+
	 vXtCw49xC6eS1zD9+NxoOfEvYUIHJVGt+VhDkJcYGwWwDMhcgExkVXTkBrumNB6OJpDpr
	 4korqVaWL1/GxbR3J57tY60wKt9dkBd2URh+rLlaOQJpgfeijWo5dDguhJvMFz4u4l7WD
	 NVUpMtuBRnyNjzasS2iEcoN4aTlFbOn2ZwenXMYp/jklep+9xJMnqxEQ41f7CLJHi9g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797281414;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:From:Content-Language:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=euioQZ5seIvbm6E7qmCMhd6npyCtaXAj3YuAAJfZVKU=;
	b=xc5xYt+bCc+26GpZqJW0+ttWje0iestvjf73DVgkPB/aC0Ra40Ey/i8gAgZkagZKQZbd
	 TomYVTLF3UFa9DmGWfPPexurEuIP7ZJQY2W5Xj0IVxQqTZ4jHWGv3zIn4grMvgC4LwM4l
	 1rlYJB/oyj6E6dJAg8w1ViGz0nZ+8aXBsCS2JuWDLzncqCouJkqigDGxICYQBt7bwCeq9
	 +rIPhwkaM27K9DvxYDR5OB0Gyw1kNL6G13uffJM6YGVhMQRc0AEHteB/fngAuIygtWb/P
	 4dzEw4/fP9EfZTxoyM2gjjh+cGhye77mDxYKOCdFcO4Fo4kUYCiKDHn15siM/iMnblg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Jvj74A89;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 134A9606A31D;
	Mon, 14 Dec 2026 20:50:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Jvj74A89
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9A8291F01564;
	Mon, 14 Dec 2026 20:50:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797281413;
	bh=euioQZ5seIvbm6E7qmCMhd6npyCtaXAj3YuAAJfZVKU=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=Jvj74A89tgIfbQdpT2ocgnv5s+yofnS6Kpyd8kDE14BnI9XJ3dgZ7f0PScQsygQJa
	 47K3NXOCUdXVbujvRhtJUoG/gGWfKm0T5TRcNHAruI76WODDHmJFbhkk5HTLIsPfLu
	 wMkciuspVlvtcGKPMFQYLtsztkpiL4b8SSh1TsHnhRu60ShIqK8sS0QYIR57nYrT8b
	 RrFJ9k6iAfJMZSY2g2R2pEk7ivDtuRQwi4Jkr9ggeoHvbzatdClGd6qSEd1/nMD6ME
	 mg9L52sEyIS8zr7NlIRKtI3tvaWloLoN02GT+Z79rBbL2zOBv7mzPviB7V1WtZJej9
	 TiAFqCqvs8aQA==
Message-ID: <e8903060-5276-4d5a-9050-4f8e6dee3f24@kernel.org>
Date: Mon, 14 Dec 2026 21:50:10 +0100
X-Mailing-List: linux-acpi@vger.kernel.org
List-Id: <linux-acpi.vger.kernel.org>
List-Post: <mailto:linux-acpi@vger.kernel.org>
List-Help: <mailto:linux-acpi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-acpi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-acpi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-acpi+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [RFC PATCH] ACPI: x86: Override I2CD status on VAIO
 VJFE69F11X-B0321H
To: Davi <daviazevedopessanha@gmail.com>
Cc: rafael@kernel.org, lenb@kernel.org, linux-acpi@vger.kernel.org,
 linux-kernel@vger.kernel.org, heikki.krogerus@linux.intel.com
References: <CAFvbL31N71EaUp8GLj8YLUyHAEstQvm8m-YkNdQ2=80cwxAR0g@mail.gmail.com>
 <5a7cf04f-170c-4bd2-8597-f4dbd1b17bc5@kernel.org>
 <CAFvbL30ERBFCh98LXnT6xMw_S82EZQOmMbgYMMj1yaBgV8F=6w@mail.gmail.com>
From: Hans de Goede <hansg@kernel.org>
Content-Language: en-US, nl
In-Reply-To: <CAFvbL30ERBFCh98LXnT6xMw_S82EZQOmMbgYMMj1yaBgV8F=6w@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

Hi,

On 14-Dec-26 21:44, Davi wrote:
> Hi Hans,
> 
> Thank you for looking into this.
> 
> I've generated the requested acpidump. It is ready for upload to
> Bugzilla #2597506.
> 
> An additional update: the touchpad also fails under Windows 11.

Ah, ok well then the problem is likely broken bios settings.

Sometimes the layout of the bios settings in nvram changes
after a bios update and the bios updated fails to clear nvram
making a mess of things.

The fix typically is to enter your bios setup screen (e.g.
press F1, Del or Esc early during boot) and the select
"load setup defaults", follow by "save and exit".

If you need secure-boot disabled you may need to re-disable
secureboot after this and sometimes yoy may also need to
manually restore the boot order.

Restoring the boot-order may involve needing to boot Fedora
from a livecd and then run "efibootmgr -c" to re-add
the Fedora EFI bootmgr entry.

Regards,

Hans


