Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796861400;
	b=qPNyTqXVM44ntcPO2qK3NenZ0u4Wf67e0goLd3/q6U/N492S4qjLDFwMaNk0v+Fmq6vK
	 FRMoEfX7biH2Yb2WAXH9yebkCwIEoL9QXiij7VmAGtq4sisNt4g/gDfIa3Eg9Q8QrHyaC
	 9dfOKnBIEbtTyqOx2IBSOJa68KjoOlwtGqiQst5xwFFLKv720Q+rnaibaScVEoFD3Yw8U
	 1O99RTb30enZwXPDRBU+vd1M/o+wfyx3wZJcmOMQRmeL4wBovXp5cXTtd8NhIS4rGS/M3
	 L0w1FZA6HxeJVdAdwg+FrsXfqzfZZACedWPxfQdpBkuoaP5Cwc9Humb4NAjy7uBxs3Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796861400;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=LKvRTV2ShjgGwyt8HyKGgb0dPrT6hXMy4mSXGGMeNzU=;
	b=zZFm7u3uCcXuI9O0QgC0o1y64BhIHj58o0VovzqdXliwtZhEXFZL3kQDG3x+JOsP+T2K
	 sPGMqE6lOj0LGpXHTj1Kd/0SVC2mvmNHg4MzULaZotedRbBdUq+wWWlrq5CSlZb/CzonZ
	 c4yOXqz4V1rOPOPAog5djIdJvsoDYD2AR+cv7eetaXEyYYUalKf7IAAfk6Hh2nFLFKYrU
	 qddIjD4kFK8J1Qw1dfZlrK8l1Z73uQPlYaUT1zfBROcVjubBTJaH0STxT5cosJLpXdAk1
	 9/0RkczKlkFONNbmOY2qiU85Y/nnUEZpOjZu5MFezZZFHx5nReffyE12lSh91ujs+Kg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gFstd0Dd;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D1BD4606A31A;
	Thu, 10 Dec 2026 00:10:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gFstd0Dd
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8B1871F0092B;
	Thu, 10 Dec 2026 00:09:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796861400;
	bh=LKvRTV2ShjgGwyt8HyKGgb0dPrT6hXMy4mSXGGMeNzU=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=gFstd0Dd9NvnmUXwHClZjwLTtiMyXXJBomos9JMScy5cij5PSXpIR5huJHVvn9NyZ
	 O+ClwHqMVIHUtDDkHvGuNO62/xXgtIwiqtwD+DZhDrTUsOQ7peCYw5ma/HlqGK+GZz
	 8UqstAFCdZ0n47s9IkxiZUWZQrdEw5nBc1ewC59syrwcG2FhN8ZOJ+fdYnd8xhRJvP
	 BBYTOVgePe5FQBQQeC2eft67G8FYyZCj6tMkbWVkViZhpKhqcJ09xKLzYegknufwrW
	 G39olkQZjxvFxt2wDFahvYjrwtBbdsyzvsh8vwNqth8KS7wucIby0Fu19rjdrght3Z
	 sNeM+k9L4uPsA==
Date: Thu, 10 Dec 2026 01:09:56 +0100
From: Andi Shyti <andi.shyti@kernel.org>
To: Logan Larsen <logantolarsen@gmail.com>
Cc: Mika Westerberg <westeri@kernel.org>, linux-i2c@vger.kernel.org, 
	linux-acpi@vger.kernel.org
Subject: Re: [PATCH] i2c: acpi: Force ELAN2514 touchscreens to 100 kHz
Message-ID: <axntssLSqpr5NP91@zenone.zhora.eu>
References: <20261201-i2c-acpi-elan2514-100khz-v1-1-6683009dadfc@gmail.com>
X-Mailing-List: linux-acpi@vger.kernel.org
List-Id: <linux-acpi.vger.kernel.org>
List-Post: <mailto:linux-acpi@vger.kernel.org>
List-Help: <mailto:linux-acpi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-acpi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-acpi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-acpi+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261201-i2c-acpi-elan2514-100khz-v1-1-6683009dadfc@gmail.com>

Hi Logan,

On Tue, Dec 01, 2026 at 12:13:10AM -0700, Logan Larsen wrote:
> The ELAN2514 touchscreen (HID ID 04F3:43EF) with pen support on the HP
> OmniBook X Flip Laptop 16-as0xxx (BIOS F.20, 04/27/2026) is connected
> to the Lunar Lake I2C #4 controller (8086:a850, \_SB.PC00.I2C4). The
> DSDT picks the bus speed in TPL1._INI from a BIOS NVS variable, and the
> BIOS selects 400 kHz.

...

> the code or text. They only prompted the assistant (roughly: "fix the
> pen on this laptop", "finger touch stops working after using the pen",
> "make this fix mergeable into the mainline kernel"), ran the commands
> that needed root and used the pen and the touchscreen during the
> measurements.
> 
> Signed-off-by: Logan Larsen <logantolarsen@gmail.com>

pushed to i2c/i2c.

Thanks,
Andi
