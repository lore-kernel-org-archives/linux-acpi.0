Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796937286;
	b=FD9QkBS5lBF7NudWzeWe6K1Vf7bk/i2sC10vBAGVxp//07PYL/h1Piat5OYl7dAjLfgk
	 WTV7eYpc4U0fTymV0m3CUT6xU361m67fxiqsZEOpB/KpZ2nHqa1Pr3n5ZZOl+HlO6Nvop
	 6FHkOHLoMst2Ry3Xg0YpCfiI6wSw/0fauoYcq4l+HHHbx5TnLSUQvl9JvUbG+G89mCHDz
	 qNg0/z86lBrRXZRfhJiLf57SdlxqOuuR3VdDnAqC3c9VYiwVe9w9UdBKHEy/65/FZzCwF
	 O7XeOYEDRrcp9wvTTjh95OGCkOjFDtIzHp9GVDSHRM2s6GE7sPimqU21oa6n8OTblnw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796937286;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=K1Govr0e/gsJxmXml7XjKJpf/ZDBiMD2ZJO1/d+MSiw=;
	b=PgEt5bzG+CH4i/7/g7hlyK0RHBcPrmqF1H0wFR2CWL6qLsZRFG/4UCNeXrCoW9rN9j/a
	 bBbSqAlP/PJwfZ1zo8+4LySr7SlB77Z6X0QhvQNEKarxkIdMThnvNfHGoKS+xgI0BOM9m
	 0rmTOJ+NzVpZVHoCRDq9udtsp6Yi6A7NClurtqdbVtDpdx/xzji+WiQLIAxjZLyIM1ojy
	 8vyHsEqcVmq9uF9CV4wkUQ48aF9OwwJe5iA9eTkJWtVpvOraWgtO3Pzswr9pKnkKIixDR
	 06KS420QtKP4/EBmAaWoUSMvSaF0x5wJh69rgzlJqW+6vpIToDZ81GT3CCSG5L924YQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AxyO18qQ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 63F3E606A31A
	for <linux-acpi@vger.kernel.org>; Thu, 10 Dec 2026 21:14:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AxyO18qQ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B2ED81F00A18
	for <linux-acpi@vger.kernel.org>; Thu, 10 Dec 2026 21:14:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796937285;
	bh=K1Govr0e/gsJxmXml7XjKJpf/ZDBiMD2ZJO1/d+MSiw=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=AxyO18qQc94Vd0V+p9LaKr9Yr6ktr4664RetoNwXcg2r50YBtXb2IwPXyZx+UbmSL
	 n1COMdm2QJij4JFsEQRzNCH49Lx85is4REQs6uS1dNtLmffUSxm9+tNljh+Oy3YQ6F
	 SAuOW3q4Zjtl7sSlygcknkB3iIJcwxa5OOyv0BNgFqJber3/ybgh1I3SRQqjBHKUEx
	 tFdbxfYUOphRKnLKmt6esNhQuzKCJkWOhYXSMoJrYu0DV65mt7YxKtFseMod/JvoSY
	 kYiOeMJaNn4oek0ilDpPjWO5nQI3IoTp3bzNBfW80emOYSgshe7TuLipPAqUmzvan1
	 Ht1gbRMDBwQ3Q==
Received: by mail-lj1-f178.google.com with SMTP id 38308e7fff4ca-3afdc36f3abso2510801fa.0
        for <linux-acpi@vger.kernel.org>; Thu, 10 Dec 2026 13:14:45 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErHUn7NfwMdJ+CRGmxj6sv2HEMyKzaxEonTdE8Y3wXoOHWGqbVWqEj0Z23acp6L2VMsenT1tb2fOsKC9@vger.kernel.org
X-Gm-Message-State: AB4q+uHhpXqZESHipS6HPvyebeEbGrxdDu2UjzWFUAwon5KxglCAi4Lu
	Luwp3wcXghuqhA/vSAXXfjpo6XVujybpLPWk/6TyTbN4FqAb3e+N8yETt5n8Ji0cliDxTedU2i/
	H/rmlXN5fLX4mCdIzFUrbQgQIlks3u2A=
X-Received: by 2002:a05:6512:138f:b0:5c3:a764:15e8 with SMTP id
 2adb3069b0e04-5c50551af2amr104419e87.40.1796937284452; Thu, 10 Dec 2026
 13:14:44 -0800 (PST)
X-Mailing-List: linux-acpi@vger.kernel.org
List-Id: <linux-acpi.vger.kernel.org>
List-Post: <mailto:linux-acpi@vger.kernel.org>
List-Help: <mailto:linux-acpi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-acpi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-acpi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-acpi+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261207-topic-clk_chore_nulldev-v1-0-c6e928b44ea4@oss.qualcomm.com>
 <20261207-topic-clk_chore_nulldev-v1-4-c6e928b44ea4@oss.qualcomm.com>
In-Reply-To: <20261207-topic-clk_chore_nulldev-v1-4-c6e928b44ea4@oss.qualcomm.com>
From: Linus Walleij <linusw@kernel.org>
Date: Thu, 10 Dec 2026 22:14:31 +0100
X-Gmail-Original-Message-ID: <CAD++jLmyFMq+2Y+dWqe8ArOP=UVTGLDFkq2EMaJPuqGOtrGWUA@mail.gmail.com>
X-Gm-Features: Aa3M54pwEluI035EztL5eV2cx03L0ORbzJjnXDo5mAMTZLGOKgDn5v5vLfpNON8
Message-ID: <CAD++jLmyFMq+2Y+dWqe8ArOP=UVTGLDFkq2EMaJPuqGOtrGWUA@mail.gmail.com>
Subject: Re: [PATCH RFT 04/19] clk: gemini: Pass struct device * in clock registration
To: Konrad Dybcio <konradybcio@kernel.org>
Cc: "Rafael J. Wysocki" <rafael@kernel.org>, Len Brown <lenb@kernel.org>, 
	Ryan Chen <ryan_chen@aspeedtech.com>, Joel Stanley <joel@jms.id.au>, 
	Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
	Jerome Brunet <jbrunet+clk@baylibre.com>, Andrew Jeffery <andrew@codeconstruct.com.au>, 
	Billy Tsai <billy_tsai@aspeedtech.com>, Tan Siewert <tan.siewert@9elements.com>, 
	Manivannan Sadhasivam <mani@kernel.org>, 
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
	Matthias Brugger <matthias.bgg@gmail.com>, Taichi Sugaya <sugaya.taichi@socionext.com>, 
	Takao Orito <orito.takao@socionext.com>, =?UTF-8?Q?Duje_Mihanovi=C4=87?= <duje@dujemihanovic.xyz>, 
	Andrew Lunn <andrew@lunn.ch>, Gregory Clement <gregory.clement@bootlin.com>, 
	Sebastian Hesselbarth <sebastian.hesselbarth@gmail.com>, 
	Nobuhiro Iwamatsu <nobuhiro.iwamatsu.x90@mail.toshiba>, Abel Vesa <abelvesa@kernel.org>, 
	Peng Fan <peng.fan@nxp.com>, Frank Li <Frank.Li@nxp.com>, 
	Sascha Hauer <s.hauer@pengutronix.de>, Pengutronix Kernel Team <kernel@pengutronix.de>, 
	Fabio Estevam <festevam@gmail.com>, Santosh Shilimkar <ssantosh@kernel.org>, 
	Martin Tuma <martin.tuma@digiteqautomotive.com>, 
	Mauro Carvalho Chehab <mchehab@kernel.org>, Andy Shevchenko <andriy.shevchenko@linux.intel.com>, 
	Lee Jones <lee@kernel.org>, Jiawen Wu <jiawenwu@trustnetic.com>, 
	Mengyuan Lou <mengyuanlou@net-swift.com>, Andrew Lunn <andrew+netdev@lunn.ch>, 
	"David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Thierry Reding <thierry.reding@kernel.org>, Jonathan Hunter <jonathanh@nvidia.com>, 
	Geert Uytterhoeven <geert+renesas@glider.be>, Magnus Damm <magnus.damm@gmail.com>, 
	Krzysztof Kozlowski <krzk@kernel.org>, Sylwester Nawrocki <s.nawrocki@samsung.com>, 
	Chanwoo Choi <cw00.choi@samsung.com>, Peter Griffin <peter.griffin@linaro.org>, 
	Alim Akhtar <alim.akhtar@samsung.com>, Nishanth Menon <nm@ti.com>, linux-acpi@vger.kernel.org, 
	linux-clk@vger.kernel.org, linux-aspeed@lists.ozlabs.org, 
	linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org, 
	linux-kernel@vger.kernel.org, imx@lists.linux.dev, 
	linux-media@vger.kernel.org, mfd@lists.linux.dev, netdev@vger.kernel.org, 
	linux-gpio@vger.kernel.org, linux-tegra@vger.kernel.org, 
	linux-renesas-soc@vger.kernel.org, linux-samsung-soc@vger.kernel.org, 
	Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 7, 2026 at 5:42=E2=80=AFPM Konrad Dybcio <konradybcio@kernel.or=
g> wrote:

> From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
>
> Clock registration functions allow the clocks to be associated with
> their provider, e.g. to track their runtime PM state. Pass the nearby
> struct device ptr to enable that.
>
> Signed-off-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Reviewed-by: Linus Walleij <linusw@kernel.org>

Yours,
Linus Walleij
