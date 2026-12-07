Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796661741;
	b=436zOZ+AZYfRsYdhRyHRZFfR2Q7/1dFSQhrKiX2BeTHnTft07iwH5Z+1jNDBEmMlEWiP
	 CGSCLqzXGYevHxeYJ378tNVnIod6ja5jXL4WOLd3rJSOUuCJgcAHXVCcU53830ODub0js
	 PoU/b3Xus3gQlk/+6Ml44HvktsvrZ6D1bYnLtlN+ijxulxlA+XP18RCwF20Jp3vClFNos
	 dT72YyMu0/SA2f3+qUNlEAjrgt3v+T+FDpBOCShthChcVG6GzxfTs4l82D/YAZ0n96fam
	 KrfZ3NQoYEbiWnyg0Bmv+Gmtd9UhsyazihsK27f962TVmUNdVrY/QfJ1ypkuSPjBSwA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796661741;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=+6J3Rdspd31MRSHG7MlyJdsp2tWK+76vyD9tsO63my4=;
	b=tm9a5G4VCSolZojcQ4dROWvOD1IiCHYMbHkcaEoekLqtld51X8saRzKuiWd0fovlrD5F
	 Hyt70KhpVV2RF7ZduU2B365kufIZePwEQJHKsRtXWwfejHF9bHuyWRA6wBPNuObPQExsm
	 fBZriGXk2wwE1+o2+ktAq96d7bua77RT48ZWuJLeT3TQ9wKYHnZmN+iAtCKgogB6+m6Go
	 J0PjbudZ/xVQqv4mBWSaN6WByDEOfyl8ASsymediC58c2mLqRQJRSlX8KoURZMNUdFXYl
	 4IPdqk/xgFLMsUus4ndoe3eeoiiMZLSTjFhURa/vRZGtIDQD0BihN/RCriSxRm/eoHQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SomjKHoW;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0B9F9606A31D;
	Mon,  7 Dec 2026 16:42:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SomjKHoW
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 98F991F00936;
	Mon,  7 Dec 2026 16:42:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796661740;
	bh=+6J3Rdspd31MRSHG7MlyJdsp2tWK+76vyD9tsO63my4=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=SomjKHoWUgk/J17CneU89swe+F15OLui6Z+BvgsiNeufEPZZpAbWOLUAZH+POuQ8w
	 5A0PoagQSuFDEOzydId7rXfwn/88T7++fRUPRoORfOdSp4wP2qyE1ZbV+xM3VdDEnS
	 Lj/I2fHmp1gJOQR8SDm5kodbcobWLoZlVqsdVLr8I9YSUwKfRhpq6TLZbhXeL8Klxy
	 jczP5DyHHwMyQSpKNXZjGVxy1kglFDW/vFQNxkABQ/varW00gOyB33gQ7vBYIyL+h1
	 aBa/2I7JtERGl3GpOdVRd9yYivBFUtDEUc2bV90xd4OO13/4Mg8OnYDx72ZnSEJho/
	 LUGQlQIeucE8A==
From: Konrad Dybcio <konradybcio@kernel.org>
Date: Mon, 07 Dec 2026 17:40:41 +0100
Subject: [PATCH RFT 04/19] clk: gemini: Pass struct device * in clock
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
Message-Id: <20261207-topic-clk_chore_nulldev-v1-4-c6e928b44ea4@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796661650; l=3379;
 i=konrad.dybcio@oss.qualcomm.com; s=20230215; h=from:subject:message-id;
 bh=EMUFoCwTKSbmYmKbI0cs3j9oouXz7DGof72KWtSqU2c=;
 b=U+WLZCSdNyFoyMaUJPKCbKUjYmlEc+74v0qyM1jm7cY1JVNNTeH3bYKVcghupm1wYuqvuzv9T
 G6W0pilrwdqCINB+y6h+HyIgCVmcFREw1spG+PE4/VzHbg/NnzJ7HbF
X-Developer-Key: i=konrad.dybcio@oss.qualcomm.com; a=ed25519;
 pk=iclgkYvtl2w05SSXO5EjjSYlhFKsJ+5OSZBjOkQuEms=

From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Clock registration functions allow the clocks to be associated with
their provider, e.g. to track their runtime PM state. Pass the nearby
struct device ptr to enable that.

Signed-off-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
---
 drivers/clk/clk-gemini.c | 19 ++++++++++---------
 1 file changed, 10 insertions(+), 9 deletions(-)

diff --git a/drivers/clk/clk-gemini.c b/drivers/clk/clk-gemini.c
index 2e2fcc0f5e7c..09f0301cbef5 100644
--- a/drivers/clk/clk-gemini.c
+++ b/drivers/clk/clk-gemini.c
@@ -189,7 +189,8 @@ static const struct clk_ops gemini_pci_clk_ops = {
 	.is_enabled = gemini_pci_is_enabled,
 };
 
-static struct clk_hw *gemini_pci_clk_setup(const char *name,
+static struct clk_hw *gemini_pci_clk_setup(struct device *dev,
+					   const char *name,
 					   const char *parent_name,
 					   struct regmap *map)
 {
@@ -209,7 +210,7 @@ static struct clk_hw *gemini_pci_clk_setup(const char *name,
 	pciclk->map = map;
 	pciclk->hw.init = &init;
 
-	ret = clk_hw_register(NULL, &pciclk->hw);
+	ret = clk_hw_register(dev, &pciclk->hw);
 	if (ret) {
 		kfree(pciclk);
 		return ERR_PTR(ret);
@@ -309,14 +310,14 @@ static int gemini_clk_probe(struct platform_device *pdev)
 	}
 
 	/* RTC clock 32768 Hz */
-	hw = clk_hw_register_fixed_rate(NULL, "rtc", NULL, 0, 32768);
+	hw = clk_hw_register_fixed_rate(dev, "rtc", NULL, 0, 32768);
 	gemini_clk_data->hws[GEMINI_CLK_RTC] = hw;
 
 	/* CPU clock derived as a fixed ratio from the AHB clock */
 	regmap_read(map, GEMINI_GLOBAL_STATUS, &val);
 	val >>= CPU_AHB_RATIO_SHIFT;
 	val &= CPU_AHB_RATIO_MASK;
-	hw = clk_hw_register_fixed_factor(NULL, "cpu", "ahb", 0,
+	hw = clk_hw_register_fixed_factor(dev, "cpu", "ahb", 0,
 					  cpu_ahb_mult[val],
 					  cpu_ahb_div[val]);
 	gemini_clk_data->hws[GEMINI_CLK_CPU] = hw;
@@ -330,7 +331,7 @@ static int gemini_clk_probe(struct platform_device *pdev)
 		mult = 3;
 		div = 4;
 	}
-	hw = clk_hw_register_fixed_factor(NULL, "secdiv", "ahb", 0, mult, div);
+	hw = clk_hw_register_fixed_factor(dev, "secdiv", "ahb", 0, mult, div);
 
 	/*
 	 * These are the leaf gates, at boot no clocks are gated.
@@ -340,7 +341,7 @@ static int gemini_clk_probe(struct platform_device *pdev)
 
 		gd = &gemini_gates[i];
 		gemini_clk_data->hws[GEMINI_CLK_GATES + i] =
-			clk_hw_register_gate(NULL, gd->name,
+			clk_hw_register_gate(dev, gd->name,
 					     gd->parent_name,
 					     gd->flags,
 					     base + GEMINI_GLOBAL_CLOCK_CONTROL,
@@ -359,15 +360,15 @@ static int gemini_clk_probe(struct platform_device *pdev)
 	div = ((val >> TVC_HALFDIV_SHIFT) & TVC_HALFDIV_MASK);
 	dev_dbg(dev, "TVC half divider value = %d\n", div);
 	div += 1;
-	hw = clk_hw_register_fixed_rate(NULL, "tvcdiv", "xtal", 0, 27000000);
+	hw = clk_hw_register_fixed_rate(dev, "tvcdiv", "xtal", 0, 27000000);
 	gemini_clk_data->hws[GEMINI_CLK_TVC] = hw;
 
 	/* FIXME: very unclear what the parent is */
-	hw = gemini_pci_clk_setup("PCI", "xtal", map);
+	hw = gemini_pci_clk_setup(dev, "PCI", "xtal", map);
 	gemini_clk_data->hws[GEMINI_CLK_PCI] = hw;
 
 	/* FIXME: very unclear what the parent is */
-	hw = clk_hw_register_fixed_rate(NULL, "uart", "xtal", 0, 48000000);
+	hw = clk_hw_register_fixed_rate(dev, "uart", "xtal", 0, 48000000);
 	gemini_clk_data->hws[GEMINI_CLK_UART] = hw;
 
 	return 0;

-- 
2.56.1

