Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797449809;
	b=UC3dhv5evcJK2IZ3K6/5ovl5x0MOHc1x5Om8OWB8x24bHJ1P9OwafEUmIcXl0v5LLPdo
	 WuBhUs+eEWq8KqT1sqq7O1L6TMy98z25a5nNDSqYP/wu82N2ndLybchFaUk5IDxZTE0mR
	 n8fUWx9G9ExVANYOLN0oAqGeDRH1FxH5PfmtaKBTGjFAmcFnPUfu3VjIs/vJChjibmQ0r
	 uxdislUJdx7bNgxdwzl8/zqdlgsV+MCK6pDE/BkY9d5ush6o0OHNf5d0kXf/B5KrS6nhN
	 e8eJP25q3dAi87g6oleX2ujcNyNAOmQFsIC67aQaGrLFY6nelfyKsNeJALKzb0b8XQw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797449809;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=X/q4ys1QnevJPubEjoNKq4QSa7TTvT9fmJRtEtNjCdU=;
	b=JDtPYniygReBhitvw0YTMOt3hjVEl/QF0yJKtC2Trz289aANTv2KQmGELc52RipdK3/c
	 /uAb/PFNnZX7AUKU7+bYoyvvAZREe5S8v+0gqPp3XIQzPaISV3NChN02UDsaYm8twK9bo
	 UN5KUeoxe20+IBck3wHBs6n2KKbx9hE0AN1HVaVIvFbj9ptMB9K0pFhqMzvzz4xfx7zZz
	 VkRAHEsZ1E23YccKWiUx87Xj5JL4GOGKlWT7DIVHSe1qVahr3QlQEzKLKOjG8VhFjGv1S
	 p1X3ayPzHbX5Qu4ehzrvmaEiK+Ob7T+e4WFf84wt5sCYak6e1oOOg2+2O7spJbarmBQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eWhZ2IpS;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CB261606A33C
	for <linux-acpi@vger.kernel.org>; Wed, 16 Dec 2026 19:36:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eWhZ2IpS
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6E4031F01570
	for <linux-acpi@vger.kernel.org>; Wed, 16 Dec 2026 19:36:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797449809;
	bh=X/q4ys1QnevJPubEjoNKq4QSa7TTvT9fmJRtEtNjCdU=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=eWhZ2IpStDqQ1WxcaTWSQNPZTGMC1jT0uYFjlXtNz382ZwdKkV3boDbYfS2qQPDvU
	 KXB7ipl84kwKNkiM2x3PTcj637wqsNhrHRQG/HqkeB6UEV0z9kNNwHeiqiR4rMzkAu
	 HenvEv+VP0LJTmz+wD4FWCbAkJ5v68jueXwkr5R4siLmlJxKOdgctq5AhfVdF5zxd6
	 9GUB9X6aYV8siYKSqUbbmZNKAlg61Y6KGPRtY28ej6vVsc/JRDyVnFqjzJt0VrS4BQ
	 9z+Xc1wrqsq3Zt8ataEbrmXHXSSid9hfOBplR97PjYcnGbvh3ynuDN2hO6mOvsJdkF
	 hQ3IngVlp06hg==
Received: by mail-lj1-f169.google.com with SMTP id 38308e7fff4ca-3b8ae479cfdso3879931fa.1
        for <linux-acpi@vger.kernel.org>; Wed, 16 Dec 2026 11:36:49 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErGFi0PQBOzudM0il3fyij5/vWcHH7GEXAFlemrOnvCIR1pdUqSbMxexsHnc/JeKpyDK5XWb0AIUf6l6@vger.kernel.org
X-Gm-Message-State: AB4q+uFU4Doe1F6lGW3QJhc+2mhanokBLTPqoV56gtV0OTVrd1QmIFbF
	lmq9nQCV1eEEh7CkHb5+zkk8gNoc08ndHEqelyGeba1Ovvp0MHBxafKBEUY5p67dEtOsTfRHND0
	6zrg1vogMPway6qjWVy84ADY/oTVLhFY=
X-Received: by 2002:a05:6512:34c1:b0:5c3:a7c8:7bc7 with SMTP id
 2adb3069b0e04-5c5555057bamr147612e87.9.1797449807864; Wed, 16 Dec 2026
 11:36:47 -0800 (PST)
X-Mailing-List: linux-acpi@vger.kernel.org
List-Id: <linux-acpi.vger.kernel.org>
List-Post: <mailto:linux-acpi@vger.kernel.org>
List-Help: <mailto:linux-acpi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-acpi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-acpi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-acpi+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <CAC0=j05ND84d_Fe_FoFcKGVSK=oE07rBr7nQPnLSQWpb0bPmKQ@mail.gmail.com>
 <CAJZ5v0jjfPcZX18rU=kqQZFAHqa7GFQBJpjn6w3T5UOyBYY4Ew@mail.gmail.com>
 <CAC0=j07nyMQudxDCwgZMMNrwaOUHsx+DMbPqSprACTY8zcTK+g@mail.gmail.com>
 <CAJZ5v0iZKeRPogmZZs=JHEF1kzneDmp25Wd92Q-30ML+aGSnFQ@mail.gmail.com> <CAC0=j0663XA=giCNK96icZsK82G4g+xKN50qfWKZSOs-FuQMow@mail.gmail.com>
In-Reply-To: <CAC0=j0663XA=giCNK96icZsK82G4g+xKN50qfWKZSOs-FuQMow@mail.gmail.com>
From: "Rafael J. Wysocki (Intel)" <rafael@kernel.org>
Date: Wed, 16 Dec 2026 20:36:35 +0100
X-Gmail-Original-Message-ID: <CAJZ5v0hVHSfLrQ6hu9Fyuh_RexJ=n7m=HUqjqWMh3LibFMEKzg@mail.gmail.com>
X-Gm-Features: Aa3M54rHqRgEngrAQQlPpZ5tJpxtj4R11j2WfoFOCFehg_6wk0j8xmM-1IqJcZ0
Message-ID: <CAJZ5v0hVHSfLrQ6hu9Fyuh_RexJ=n7m=HUqjqWMh3LibFMEKzg@mail.gmail.com>
Subject: Re: [REGRESSION] 6.f12.119+: USB-A ports on ThinkPad T480 lose power,
 EC.PUBS power resource left off
To: R H <rhaag71@gmail.com>
Cc: "Rafael J. Wysocki (Intel)" <rafael@kernel.org>, christian.poetzsch@kernkonzept.com, 
	linux-acpi@vger.kernel.org, linux-usb@vger.kernel.org, 
	regressions@lists.linux.dev, stable@vger.kernel.org, 
	Sasha Levin <sashal@kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 16, 2026 at 7:41=E2=80=AFPM R H <rhaag71@gmail.com> wrote:
>
>  Hi Rafael,
>
> I can confirm that the USB power regression is resolved on my ThinkPad
> T470p with the Debian 6.12.122-1 kernel (6.12.122+deb13-amd64).
>
> Physical acceptance testing included:
>
> Booting on AC and battery power.
> USB flash drive and external hard drive enumeration.
> USB hot-plug following AC disconnection and reconnection.
> Suspend and resume on both AC and battery power.
> Lid-open wakeup.
> Hibernation and restoration on both AC and battery power.
>
> All passed. External USB power and enumeration are functioning normal
> now, and no related kernel errors were observed.
>
> Thanks to all of you for resolving the issue. I appreciate the time
> and the hard work that goes into it.

Thank you, and you are very welcome!
