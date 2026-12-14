Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797253017;
	b=X9Y38yn2f0ecKvFUdPYhS2UcamL4IYC+DGwMl2PJoZnB2o2UHdlMdb3OrgN8EySJdFUY
	 /aZ+bx8W438EnkBk1ev8Nz5o7Qx35EG9HJiqakoVtPobkyJzP7R3MiPT4MIji1DbIjqtx
	 wRW2Nl8KvUV+FpJnrUy7GTzn575TS3e6rXnwLeTMvxlNpaXhHBkF+jFqUIYa4Jsc+IFkT
	 ce9K49FGWXxD1wHc8JHLQJcNnIJ9ceaPMWWzsUWz/9OUbLf7KyKWd2MgiQR6TLX7fU66n
	 BoKHSVEHy5a6/ivrtoHs/YyAEC7ndMFPo+XLTmw2yVaJhAviQY6lTAEePvj4e0KasXw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797253017;
	h=Received:DKIM-Signature:Received:X-Gm-Message-State:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:
	 X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=vFleMAJl3Y88xbZhRpXO/jKtxBtOLDaavTAdWzPsI+w=;
	b=LxXuH0GLBuvAJHZ+ShABmlet1M016VSH/j7GghpUskv1sjn2TaJbgJGmEL/xt6XiBaCn
	 GLN7FFS0LWzqrgXoyscpZzMhgYzI/f/BfK4UwsnbGGawOhNHkYnIf349+iyIAodFjFfKM
	 Lize7waAS4eNqmyMLcJGGSyX6VBFgG2Zif1w4ONKbZQ8TM3U+wNxNZxFZZIC1O+LRNCTM
	 S0YPwauF0yYsm8Sy1vSwBltcJg1fBFOy7zFoCkN89jHMMTWplGhTIfI0RWGZbnI7a9+Yb
	 6z0ERWmEAFkq+XnKSBabRaNijhe/n3E0D/aqJiYDZvC67RA+Ab7zmViAY+a2R6PsoWw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=K57SHuaa;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 29351606A31D
	for <linux-acpi@vger.kernel.org>; Mon, 14 Dec 2026 12:56:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=K57SHuaa
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D4D7A1F01563
	for <linux-acpi@vger.kernel.org>; Mon, 14 Dec 2026 12:56:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797253016;
	bh=vFleMAJl3Y88xbZhRpXO/jKtxBtOLDaavTAdWzPsI+w=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=K57SHuaatMRAC8cfRJ9r4ZdEAcAmWCuJG+SCupIrnlMhf5TAPbx1CqA3a36eImqrY
	 H95cjxTayiem53Qr20Qrt6ihNi9tfSo5P9VzDgGXer0iVhA1j4HZQfRiEbltNvWUzB
	 7U5Tnal1OYq5/SCXw9zte8n+3AyrfDMY+lYUVtki1WryH0kdX/8CnR2Z66mbO4geE3
	 Njwz4RMEg4YU29eX7jALqwIltT8LWe91lhaeWMKw95ddM8dxL2g3tEgRiyQt/w4OzU
	 kIejYC1pJjBNWmmCiUODDjgfMSWQKc5LbVmBYLZsZ9kSIwzWrJCqp3XKv5u7VgB4As
	 IKChqODEZ2uhA==
Received: by mail-lf1-f51.google.com with SMTP id 2adb3069b0e04-5c3974c774fso2520665e87.3
        for <linux-acpi@vger.kernel.org>; Mon, 14 Dec 2026 04:56:56 -0800 (PST)
X-Gm-Message-State: AB4q+uHnj45l+HNwjrXOhtg/6uyZqw+xl3BNW6QvJ2W2BH2ZllFdkBXX
	r5yYBP2Ohc1vZU5ddqJmyOxIqF6NGJjMFXLTTtGO45MxVXTd6GEkWXkU3ZlzJD/LOhgIei22Uee
	Y6//X5l+fJ2N69lZ3/REAwrsQ/G+7ALs=
X-Received: by 2002:a05:6512:6c2:b0:5bf:d353:27ee with SMTP id
 2adb3069b0e04-5c5189d8b54mr1479368e87.59.1797253015234; Mon, 14 Dec 2026
 04:56:55 -0800 (PST)
X-Mailing-List: linux-acpi@vger.kernel.org
List-Id: <linux-acpi.vger.kernel.org>
List-Post: <mailto:linux-acpi@vger.kernel.org>
List-Help: <mailto:linux-acpi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-acpi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-acpi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-acpi+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <CAJZ5v0htQdbmWBXgVsNeH3urtDsirtYVXxcn8CWxysz_0B+96Q@mail.gmail.com>
 <20261214035628.2306816-1-acaringi@redhat.com>
In-Reply-To: <20261214035628.2306816-1-acaringi@redhat.com>
From: "Rafael J. Wysocki (Intel)" <rafael@kernel.org>
Date: Mon, 14 Dec 2026 13:56:43 +0100
X-Gmail-Original-Message-ID: <CAJZ5v0g5sZ9kL=k-QU2rJw6o=QM_WXE82mkopN=A0dYmOc88Gg@mail.gmail.com>
X-Gm-Features: Aa3M54oBwJOypDpxniJT_rmZnlMo51c4kqtHqimN9621HSfk2Rxhuz0nPeKzrcY
Message-ID: <CAJZ5v0g5sZ9kL=k-QU2rJw6o=QM_WXE82mkopN=A0dYmOc88Gg@mail.gmail.com>
Subject: Re: [REGRESSION] 6.12.119+: USB-A ports on ThinkPad T480 lose power,
 EC.PUBS power resource left off
To: Augusto Caringi <acaringi@redhat.com>
Cc: linux-acpi@vger.kernel.org, rafael@kernel.org, 
	christian.poetzsch@kernkonzept.com, mika.westerberg@linux.intel.com, 
	sashal@kernel.org, linux-pm@vger.kernel.org, linux-i2c@vger.kernel.org, 
	stable@vger.kernel.org, regressions@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 14, 2026 at 4:56=E2=80=AFAM Augusto Caringi <acaringi@redhat.co=
m> wrote:
>
> On Mon, Dec 08, 2026, Rafael J. Wysocki wrote:
> > Can you please ask the reporter to simply revert 29f3bb41bb31 and retes=
t?
>
> Following up on the SYNA3602 touchpad regression (BZ#2592640):
>
> The revert of 29f3bb41bb31 did not fix the issue as you expected.
> Further testing identified the actual culprit:
>
>   bb77d679bdf6 PM: runtime: Update last_busy in rpm_resume() for active d=
evices
>                [ Upstream commit 55b2b8af704f ]
>
> A revert of this commit on 7.3.8 was tested by the reporter across
> 4 consecutive boots, with the touchpad working correctly every time and
> no "irq 27: nobody cared" events in any of the logs.
>
> Our analysis suggests the i2c_designware controller (LPSS I2C0) goes
> through a D3cold transition during initialization after this commit,
> at a point where i2c_dw_isr is already registered.

So have you figured out why it did not happen before commit 55b2b8af704f?

It is unclear to me why updating last_busy would cause an unwanted
suspend to occur.

> The D3cold=E2=86=92D0 resume appears to generate a spurious interrupt tha=
t the driver cannot
> handle,

Which indicates a driver problem.

> resulting in IRQ 27 being permanently disabled and the
> subsequent touchpad probe failing with -ETIMEDOUT. The 1000ms
> autosuspend delay set by the driver and the ~1 second gap observed
> between LPSS initialization and the "nobody cared" event in the boot
> logs are consistent with this theory.
>
> We also noticed your patch series on linux-pm ("PM: runtime: Avoid
> suspends without respecting autosuspend delay" and related) which may
> address the root cause. Is the linux-pm series expected to land in
> stable, or would reverting bb77d679bdf6 from 7.3.y be the recommended
> short-term fix?

That series has been queued up for 7.5 and may be picked up by stable,
but does it actually make the problem go away?

Anyway, it looks like this change has exposed a driver problem which
needs to be fixed regardless of the core fixes.

I'll look at it, but probably not today.

For now, you may check if extending the autosuspend delay for the
device in question (for example, making it twice as long as it is now)
makes any difference.
