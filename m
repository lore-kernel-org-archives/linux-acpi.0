Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796661992;
	b=wHh7ISelbVZVelXTkYU/oSmrtuDgXgD7+F9YZ8v4Dm2SAqI80Lx7mIBpPn4Jc+DqgjYI
	 JLjrd+qd9rB9UPk1HF7G0gheHY8Jy0msh6eOTVWA4zPU+R351VGs/Xy/pGUgpzFgalZAl
	 JAxKST0RUUTdj1eGGUuu0L3ar8da4lBiWoLeEB4zVC39apwyANyKP5V3Boko9+Sj9iLVI
	 Ojjs0BtZbKcuQ2OfGfBP6PgVmY8h05pGI8CGXJ95mJHz8jz59dXiyFJ0t6/aL+By4AG9z
	 qSFp+5ND0S1aKbT1EY3mZXkr6fMUbR/gsZaKVd0gVQlZmjMCYpsBheNswCxd+fONiCw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796661992;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=2MiiA8Lz2LF000upZg18q5sjns/XJ/fAm+44RAr5p/w=;
	b=kX9XKFn6A3WOxB/CN+1jADgWhBua0s4hDyOf903sb1xpkJT+f81NEP88zuNR/WLfRouZ
	 6fZwGDXi6HRJw72cYhmdNB9BWru64vrfBpj+VtSb/cr3wSdpM5/14IsrGjlJhJUlWlPwS
	 g/hY4n/WGaN1HpxicrDQe9ziSou5YTMBFVzzLfm1U2SV6NFMtEqbSdCHC+0Mtn0bu8OLH
	 BjoIhoeU8G9B0MEzqNj8ni2FIIuOJGdvXiyOyW/26AON77d/oDAnx691rjLreHLbCHv05
	 P0CuzfMavLb5ty4Z60q/beRLox3B5ZaVfaTGtvUhzfDPnDHqkTGZ1EN0xWLNK2fIp3Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gfVXtoEX;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 501AB606A31D;
	Mon,  7 Dec 2026 16:46:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gfVXtoEX
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7432B1F0093B;
	Mon,  7 Dec 2026 16:46:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796661991;
	bh=2MiiA8Lz2LF000upZg18q5sjns/XJ/fAm+44RAr5p/w=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=gfVXtoEXFn8WtaZbMfG/Y0QIM2Y2bViuTntTSAGEIZ0rIXlHhDkEggzeFB7gMA9xN
	 15muEf5Y1N6/4OVv4DqaNcUy+AdWyWovqfMR5LdcjJyNk/mdy1R2sYpnEZJyPnI8yH
	 xxoY+AIIf5NjjCIv6mV9qsiLLBK5UWJ/qYsyZIzM/5YQPgTzQBjeKwWuDeC7RmYGa1
	 Ys75A0l6aAwkkqnIFfZRYSy6QyJOybHvglYZca3OdNCw468rIR3ATiGlcmUKSSwneY
	 Lg3mB1zWeaYCNb9hjzcwPkodmAcoypsyMMeyp6STigJYyppw2VcsHjpQ5dSBYzmgr8
	 nyje4C/n4ainQ==
From: Konrad Dybcio <konradybcio@kernel.org>
Date: Mon, 07 Dec 2026 17:40:55 +0100
Subject: [PATCH RFT 18/19] soc: tegra: Pass struct device * in clock
 registration
X-Mailing-List: linux-acpi@vger.kernel.org
List-Id: <linux-acpi.vger.kernel.org>
List-Post: <mailto:linux-acpi@vger.kernel.org>
List-Help: <mailto:linux-acpi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-acpi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-acpi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-acpi+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261207-topic-clk_chore_nulldev-v1-18-c6e928b44ea4@oss.qualcomm.com>
References: <20261207-topic-clk_chore_nulldev-v1-0-c6e928b44ea4@oss.qualcomm.com>
In-Reply-To: <20261207-topic-clk_chore_nulldev-v1-0-c6e928b44ea4@oss.qualcomm.com>
To: "Rafael J. Wysocki" <rafael@kernel.org>, Len Brown <lenb@kernel.org>, 
 Ryan Chen <ryan_chen@aspeedtech.com>, Joel Stanley <joel@jms.id.au>, 
 Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>, 
 Andrew Jeffery <andrew@codeconstruct.com.au>, 
 Billy Tsai <billy_tsai@aspeedtech.com>, 
 Tan Siewert <tan.siewert@9elements.com>, 
 Manivannan Sadhasivam <mani@kernel.org>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 Matthias Brugger <matthias.bgg@gmail.com>, 
 Taichi Sugaya <sugaya.taichi@socionext.com>, 
 Takao Orito <orito.takao@socionext.com>, 
 =?utf-8?q?Duje_Mihanovi=C4=87?= <duje@dujemihanovic.xyz>, 
 Andrew Lunn <andrew@lunn.ch>, Gregory Clement <gregory.clement@bootlin.com>, 
 Sebastian Hesselbarth <sebastian.hesselbarth@gmail.com>, 
 Nobuhiro Iwamatsu <nobuhiro.iwamatsu.x90@mail.toshiba>, 
 Abel Vesa <abelvesa@kernel.org>, Peng Fan <peng.fan@nxp.com>, 
 Frank Li <Frank.Li@nxp.com>, Sascha Hauer <s.hauer@pengutronix.de>, 
 Pengutronix Kernel Team <kernel@pengutronix.de>, 
 Fabio Estevam <festevam@gmail.com>, Santosh Shilimkar <ssantosh@kernel.org>, 
 Martin Tuma <martin.tuma@digiteqautomotive.com>, 
 Mauro Carvalho Chehab <mchehab@kernel.org>, 
 Andy Shevchenko <andriy.shevchenko@linux.intel.com>, 
 Lee Jones <lee@kernel.org>, Jiawen Wu <jiawenwu@trustnetic.com>, 
 Mengyuan Lou <mengyuanlou@net-swift.com>, 
 Andrew Lunn <andrew+netdev@lunn.ch>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
 Linus Walleij <linusw@kernel.org>, 
 Thierry Reding <thierry.reding@kernel.org>, 
 Jonathan Hunter <jonathanh@nvidia.com>, 
 Geert Uytterhoeven <geert+renesas@glider.be>, 
 Magnus Damm <magnus.damm@gmail.com>, Krzysztof Kozlowski <krzk@kernel.org>, 
 Sylwester Nawrocki <s.nawrocki@samsung.com>, 
 Chanwoo Choi <cw00.choi@samsung.com>, 
 Peter Griffin <peter.griffin@linaro.org>, 
 Alim Akhtar <alim.akhtar@samsung.com>, Nishanth Menon <nm@ti.com>
Cc: linux-acpi@vger.kernel.org, linux-clk@vger.kernel.org, 
 linux-aspeed@lists.ozlabs.org, linux-arm-kernel@lists.infradead.org, 
 linux-mediatek@lists.infradead.org, linux-kernel@vger.kernel.org, 
 imx@lists.linux.dev, linux-media@vger.kernel.org, mfd@lists.linux.dev, 
 netdev@vger.kernel.org, linux-gpio@vger.kernel.org, 
 linux-tegra@vger.kernel.org, linux-renesas-soc@vger.kernel.org, 
 linux-samsung-soc@vger.kernel.org, 
 Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796661650; l=1135;
 i=konrad.dybcio@oss.qualcomm.com; s=20230215; h=from:subject:message-id;
 bh=ckkjpnWlE37ANFgbW++FT7Q67iS0cUm6zQo8kg2EN4o=;
 b=95oCWBqc6f7RXERdFrZTcV4VkVWLOGP3MV+TbvAFg19htnviiv9dfUpETPL+LoezJetOV/6cQ
 SRI7YAqC2dYDZ2sYwLj5ZiAAhF9qzkaZxHdyitdCGLfbp8uN5slGQ5M
X-Developer-Key: i=konrad.dybcio@oss.qualcomm.com; a=ed25519;
 pk=iclgkYvtl2w05SSXO5EjjSYlhFKsJ+5OSZBjOkQuEms=

From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Clock registration functions allow the clocks to be associated with
their provider, e.g. to track their runtime PM state. Pass the nearby
struct device ptr to enable that.

Signed-off-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
---
 drivers/soc/tegra/pmc.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/soc/tegra/pmc.c b/drivers/soc/tegra/pmc.c
index 01b2a400c2be..d157bb14ac11 100644
--- a/drivers/soc/tegra/pmc.c
+++ b/drivers/soc/tegra/pmc.c
@@ -2734,7 +2734,7 @@ tegra_pmc_clk_out_register(struct tegra_pmc *pmc,
 	pmc_clk->mux_shift = data->mux_shift;
 	pmc_clk->force_en_shift = data->force_en_shift;
 
-	return clk_register(NULL, &pmc_clk->hw);
+	return clk_register(pmc->dev, &pmc_clk->hw);
 }
 
 static int pmc_clk_gate_is_enabled(struct clk_hw *hw)
@@ -2790,7 +2790,7 @@ tegra_pmc_clk_gate_register(struct tegra_pmc *pmc, const char *name,
 	gate->offs = offset;
 	gate->shift = shift;
 
-	return clk_register(NULL, &gate->hw);
+	return clk_register(pmc->dev, &gate->hw);
 }
 
 static void tegra_pmc_clock_register(struct tegra_pmc *pmc,

-- 
2.56.1

