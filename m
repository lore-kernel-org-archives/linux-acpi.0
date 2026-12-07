Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796661849;
	b=RVniLJnsItPa1PMKYjS93WnY1yS+1YabSi/SlbIEGCSANIiUE7jYeJSc+bjttf1oALEG
	 4pMgX/oQwar4fOKaO/SmMZVIELePVhcKrPq7KxJ8SwSRKR67+kTfmVM6ORLHwqz38dlkT
	 4U9zetdrlZAqcku0MflBDRQITCTzDTYP9qE5HuNa983oCI3oqDn0D0DBPAN8tn8YL3YPe
	 r0LxHo50nPSkQZiYkBDozf2jW1XylJsHpyxeIpDFCn3HDxy1jZvDDMt3i3Q2TzMzHyavU
	 kbToDKAFJIUGDOkVrYpUR4d5CynsNUAp/bEhoiEn6s5ArL6ABszBY4bliwSNNe6gm4w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796661849;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=C2JgmuypmTtLEg/KP622lpTseaJdlo/8Vj6LaF/sVFM=;
	b=mfvom5Gclhfeu0J8y6XnYDKxVfpNb4Vs4evDyDOhb5/y3ZH0AOB2N0CeEiO1CXePBjwu
	 XbzDIhNFBTLn2+2/LvMx1g6lsHS9NDoZ4jGgZo/Sa55Z8nvq4ybMF/YccBdpHe3ic9ixw
	 7nD+D+ljnZGcLP3mM4x3jiSGutD0fukFu1jMuhXS3xabV7WaRvGvI9ygeqx0T5yb0l4x1
	 fqUqNgUwcdHH0FstR2r4GAJV/HzjJb4Wxc76F/ior6b9GJrmEcZDDF+XXZxN2iE8NnPOF
	 0ZdCgwMuzDI3CS4bSSZ93mXb4b1nafcqkEZmq5FL4i5N9wsfMlTuBdGWsz8a5eUoqFQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=L6ExnqM+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 17C91606A31F;
	Mon,  7 Dec 2026 16:44:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=L6ExnqM+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8D9CA1F00A07;
	Mon,  7 Dec 2026 16:43:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796661848;
	bh=C2JgmuypmTtLEg/KP622lpTseaJdlo/8Vj6LaF/sVFM=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=L6ExnqM+ET7/8VbaHTbBPH6+a2Ej1Pa6c8LlaBl+73C3nKH31mLS3dvFYL0lWyL8F
	 ndCbRazZASsIMvI98KOSPNSrprfphSdeoe63SKJkPIzUFUjRIXKwbKaKhHkBRQoVci
	 7Mtm2cyPgmxUDi6sWrbfLH+xqr+Q7Gvsnf/3SXn2omYdlYFrqNx0ZLwrrr3rbLvZwh
	 ZZMZW6ILzSvx1vNW3pMnTGcMFt3nPD4mbD2/BOzfuNGtXhDI+zQdph2KugTdQLVRcT
	 QHQn7JH1gv7BqCYqCNsEfYxswIMRrGoBaAeexoJVo0wIGK5xoXf/fkWc2zO0gTegiz
	 75Gy80237AeGQ==
From: Konrad Dybcio <konradybcio@kernel.org>
Date: Mon, 07 Dec 2026 17:40:47 +0100
Subject: [PATCH RFT 10/19] clk: x86: Pass struct device * in clock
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
Message-Id: <20261207-topic-clk_chore_nulldev-v1-10-c6e928b44ea4@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796661650; l=3899;
 i=konrad.dybcio@oss.qualcomm.com; s=20230215; h=from:subject:message-id;
 bh=fpFFsUJ4nuK4cARu6n7kFVTT28X+vhfjgc2eg8kugqc=;
 b=oqalUuz11EjkSzYTyAqtToDe8mmxz/qe8tWXWdiIaIUc7zlDU1U4CSUCzq9u6i7kyiyNxO4lp
 4uX2c7WRXMjCkk0B9VZOvqpnadWWtNCnELKtbFX2U7GebUfHvuYPeAJ
X-Developer-Key: i=konrad.dybcio@oss.qualcomm.com; a=ed25519;
 pk=iclgkYvtl2w05SSXO5EjjSYlhFKsJ+5OSZBjOkQuEms=

From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Clock registration functions allow the clocks to be associated with
their provider, e.g. to track their runtime PM state. Pass the nearby
struct device ptr to enable that.

Signed-off-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
---
 drivers/clk/x86/clk-cgu.c | 12 ++++++------
 drivers/clk/x86/clk-fch.c | 21 +++++++++++----------
 2 files changed, 17 insertions(+), 16 deletions(-)

diff --git a/drivers/clk/x86/clk-cgu.c b/drivers/clk/x86/clk-cgu.c
index e0c48c0f6d43..093d68993c52 100644
--- a/drivers/clk/x86/clk-cgu.c
+++ b/drivers/clk/x86/clk-cgu.c
@@ -30,9 +30,9 @@ static struct clk_hw *lgm_clk_register_fixed(struct lgm_clk_provider *ctx,
 		lgm_set_clk_val(ctx->membase, list->div_off, list->div_shift,
 				list->div_width, list->div_val);
 
-	return clk_hw_register_fixed_rate(NULL, list->name,
-					  list->parent_data[0].name,
-					  list->flags, list->mux_flags);
+	return devm_clk_hw_register_fixed_rate(ctx->dev, list->name,
+					       list->parent_data[0].name,
+					       list->flags, list->mux_flags);
 }
 
 static u8 lgm_clk_mux_get_parent(struct clk_hw *hw)
@@ -240,9 +240,9 @@ lgm_clk_register_fixed_factor(struct lgm_clk_provider *ctx,
 {
 	struct clk_hw *hw;
 
-	hw = clk_hw_register_fixed_factor(ctx->dev, list->name,
-					  list->parent_data[0].name, list->flags,
-					  list->mult, list->div);
+	hw = devm_clk_hw_register_fixed_factor(ctx->dev, list->name,
+					       list->parent_data[0].name, list->flags,
+					       list->mult, list->div);
 	if (IS_ERR(hw))
 		return ERR_CAST(hw);
 
diff --git a/drivers/clk/x86/clk-fch.c b/drivers/clk/x86/clk-fch.c
index cf5cd3ad4647..6b49511100ac 100644
--- a/drivers/clk/x86/clk-fch.c
+++ b/drivers/clk/x86/clk-fch.c
@@ -46,45 +46,46 @@ static int fch_clk_probe(struct platform_device *pdev)
 {
 	struct fch_clk_data *fch_data;
 	struct pci_dev *rdev;
+	struct device *dev = &pdev->dev;
 
-	fch_data = dev_get_platdata(&pdev->dev);
+	fch_data = dev_get_platdata(dev);
 	if (!fch_data || !fch_data->base)
 		return -EINVAL;
 
 	rdev = pci_get_domain_bus_and_slot(0, 0, PCI_DEVFN(0, 0));
 	if (!rdev) {
-		dev_err(&pdev->dev, "FCH device not found\n");
+		dev_err(dev, "FCH device not found\n");
 		return -ENODEV;
 	}
 
 	if (pci_match_id(fch_pci_ids, rdev)) {
-		hws[ST_CLK_48M] = clk_hw_register_fixed_rate(NULL, "clk48MHz",
+		hws[ST_CLK_48M] = clk_hw_register_fixed_rate(dev, "clk48MHz",
 			NULL, 0, 48000000);
-		hws[ST_CLK_25M] = clk_hw_register_fixed_rate(NULL, "clk25MHz",
+		hws[ST_CLK_25M] = clk_hw_register_fixed_rate(dev, "clk25MHz",
 			NULL, 0, 25000000);
 
-		hws[ST_CLK_MUX] = clk_hw_register_mux(NULL, "oscout1_mux",
+		hws[ST_CLK_MUX] = clk_hw_register_mux(dev, "oscout1_mux",
 			clk_oscout1_parents, ARRAY_SIZE(clk_oscout1_parents),
 			0, fch_data->base + CLKDRVSTR2, OSCOUT1CLK25MHZ, 3, 0,
 			NULL);
 
 		clk_set_parent(hws[ST_CLK_MUX]->clk, hws[ST_CLK_48M]->clk);
 
-		hws[ST_CLK_GATE] = clk_hw_register_gate(NULL, "oscout1",
+		hws[ST_CLK_GATE] = clk_hw_register_gate(dev, "oscout1",
 			"oscout1_mux", 0, fch_data->base + MISCCLKCNTL1,
 			OSCCLKENB, CLK_GATE_SET_TO_DISABLE, NULL);
 
-		devm_clk_hw_register_clkdev(&pdev->dev, hws[ST_CLK_GATE],
+		devm_clk_hw_register_clkdev(dev, hws[ST_CLK_GATE],
 					    fch_data->name, NULL);
 	} else {
-		hws[CLK_48M_FIXED] = clk_hw_register_fixed_rate(NULL, "clk48MHz",
+		hws[CLK_48M_FIXED] = clk_hw_register_fixed_rate(dev, "clk48MHz",
 			NULL, 0, 48000000);
 
-		hws[CLK_GATE_FIXED] = clk_hw_register_gate(NULL, "oscout1",
+		hws[CLK_GATE_FIXED] = clk_hw_register_gate(dev, "oscout1",
 			"clk48MHz", 0, fch_data->base + MISCCLKCNTL1,
 			OSCCLKENB, 0, NULL);
 
-		devm_clk_hw_register_clkdev(&pdev->dev, hws[CLK_GATE_FIXED],
+		devm_clk_hw_register_clkdev(dev, hws[CLK_GATE_FIXED],
 					    fch_data->name, NULL);
 	}
 

-- 
2.56.1

