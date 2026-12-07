Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796661813;
	b=W00G0LOHZs+QMrlyDzeC0gNS3ZQC6f7Cuhl8l1WPQt7goTYalj4JiXhdqOBUFEa3VXQ5
	 UjH8O0hNL2hF06cYmJwedDTWgHMVaRzgwatSLsLBVJBcejiL38cpiPFZBoAvehW57zVnm
	 Nu7Gqa1hA6D6rcHEUoxV6hXb3zrKXkK8q4DzvOpdBZ5TiHr7ry5z0nQpsCFBEUfbhknz2
	 POsbitB0puntAZm3BcpRU2Zn9evU1EyEAVVP/bDHKtTHwOiE1Ow579h2bB/Cr0ZxSs3kP
	 h3zfk//oM7cjAgYbdp27F1M243KBC4os6YULqi2568rhajH0SKksq9KI3CHYlluuMOA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796661813;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=LofREbna7g6Z2t/v24h2bp1xJZxG3Kt0fS7BpyC9PHc=;
	b=b6fqhQSaHF9zAksAevOlx9JY3bEsIjikYBUxKYTC8VUlTASvN9UuvC9LDTo+68SKnoiA
	 2Pq/NhgluXKWmTzxyBmk9GKSQhGkAc60Z13q5c0a1ig8UizvhZP/1vY086+GMF6C4EMcV
	 wOXVajMxjRsRGNuX9bkG82J8hUooNSVFcAU4XDGKMgYwYB2FuwIHf52dHCNlCYJ2/brO8
	 tkbQqJlBzYr+JaLXB+t2EnQXQO/SzVVcKkKU0OggUVuYbegjfGX+n8dXeSCId4j4jYaSy
	 YCqzl37CU0mLYzSAr3FqkcpyvGir++UKaBNW1vmgRhn//V8R4LOpvzgsdUtJJt8kzWg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=J6FpVpsM;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1CBD2606A31D;
	Mon,  7 Dec 2026 16:43:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=J6FpVpsM
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9CBB41F00A07;
	Mon,  7 Dec 2026 16:43:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796661812;
	bh=LofREbna7g6Z2t/v24h2bp1xJZxG3Kt0fS7BpyC9PHc=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=J6FpVpsM56NYhAs84mPuuA/X+BVEDArCHQISw0j6tPJ97izmb016SgndLIWS6nnwS
	 Qh6FrDQ7EGORozwoKWb/H6bUog3pOrFBcxazufYzbyqbLGV8MkopK+zn8rCBIYxm9S
	 Avf7FqAsT37/+yoWPSk/8PisaW2dkCY4k/VEVq+uHzKClu4nq6CsbSqHSXUN7+kpxt
	 GaLOX4ZkBXdxRtJu27De71ro2cemkiyULov7S025YYTgy/uq2sj41JrkZpPRkwqBRD
	 4CEIF4LMrK2urMDw3JpXG5V1n9sVDsMiws83nmD+46GJ924FY0UZUZgmx1gFam7Oz9
	 LqXqehom3Rbgw==
From: Konrad Dybcio <konradybcio@kernel.org>
Date: Mon, 07 Dec 2026 17:40:45 +0100
Subject: [PATCH RFT 08/19] clk: mvebu: Pass struct device * in clock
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
Message-Id: <20261207-topic-clk_chore_nulldev-v1-8-c6e928b44ea4@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796661650; l=7384;
 i=konrad.dybcio@oss.qualcomm.com; s=20230215; h=from:subject:message-id;
 bh=MXrcq1BEszhNaoCIePXWLAzBmMtbawk74p9iVOuj4P8=;
 b=72rofzvVCBUbUL/l5V+cOHaGC31sBkNjsjFh2T9/h5TvgCoswADmdENxbC4avVnHbgV4xs6Ch
 zGavu65+XdwBqNTxuIHfmdGBafG8olcvXh7V7ygWHnnR/38VU7ZNqQ4
X-Developer-Key: i=konrad.dybcio@oss.qualcomm.com; a=ed25519;
 pk=iclgkYvtl2w05SSXO5EjjSYlhFKsJ+5OSZBjOkQuEms=

From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Clock registration functions allow the clocks to be associated with
their provider, e.g. to track their runtime PM state. Pass the nearby
struct device ptr to enable that.

Signed-off-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
---
 drivers/clk/mvebu/ap806-system-controller.c |  4 ++--
 drivers/clk/mvebu/armada-37xx-tbg.c         |  2 +-
 drivers/clk/mvebu/armada-37xx-xtal.c        | 10 ++--------
 drivers/clk/mvebu/cp110-system-controller.c | 21 +++++++++++----------
 4 files changed, 16 insertions(+), 21 deletions(-)

diff --git a/drivers/clk/mvebu/ap806-system-controller.c b/drivers/clk/mvebu/ap806-system-controller.c
index 948bd1e71aea..0c8b1902c084 100644
--- a/drivers/clk/mvebu/ap806-system-controller.c
+++ b/drivers/clk/mvebu/ap806-system-controller.c
@@ -199,7 +199,7 @@ static int ap806_syscon_common_probe(struct platform_device *pdev,
 
 	/* MSS Clock is fixed clock divided by 6 */
 	name = ap_cp_unique_name(dev, syscon_node, "mss");
-	ap806_clks[3] = clk_register_fixed_factor(NULL, name, fixedclk_name,
+	ap806_clks[3] = clk_register_fixed_factor(dev, name, fixedclk_name,
 						  0, 1, 6);
 	if (IS_ERR(ap806_clks[3])) {
 		ret = PTR_ERR(ap806_clks[3]);
@@ -208,7 +208,7 @@ static int ap806_syscon_common_probe(struct platform_device *pdev,
 
 	/* SDIO(/eMMC) Clock is fixed clock divided by 3 */
 	name = ap_cp_unique_name(dev, syscon_node, "sdio");
-	ap806_clks[4] = clk_register_fixed_factor(NULL, name,
+	ap806_clks[4] = clk_register_fixed_factor(dev, name,
 						  fixedclk_name,
 						  0, 1, 3);
 	if (IS_ERR(ap806_clks[4])) {
diff --git a/drivers/clk/mvebu/armada-37xx-tbg.c b/drivers/clk/mvebu/armada-37xx-tbg.c
index efc98d009486..59a76ee1f50b 100644
--- a/drivers/clk/mvebu/armada-37xx-tbg.c
+++ b/drivers/clk/mvebu/armada-37xx-tbg.c
@@ -113,7 +113,7 @@ static int armada_3700_tbg_clock_probe(struct platform_device *pdev)
 		name = tbg[i].name;
 		mult = tbg_get_mult(reg, &tbg[i]);
 		div = tbg_get_div(reg, &tbg[i]);
-		hw_tbg_data->hws[i] = clk_hw_register_fixed_factor(NULL, name,
+		hw_tbg_data->hws[i] = clk_hw_register_fixed_factor(dev, name,
 						parent_name, 0, mult, div);
 		if (IS_ERR(hw_tbg_data->hws[i]))
 			dev_err(dev, "Can't register TBG clock %s\n", name);
diff --git a/drivers/clk/mvebu/armada-37xx-xtal.c b/drivers/clk/mvebu/armada-37xx-xtal.c
index 43ec90b391ab..ca49501c4825 100644
--- a/drivers/clk/mvebu/armada-37xx-xtal.c
+++ b/drivers/clk/mvebu/armada-37xx-xtal.c
@@ -57,19 +57,14 @@ static int armada_3700_xtal_clock_probe(struct platform_device *pdev)
 		rate = 25000000;
 
 	of_property_read_string_index(np, "clock-output-names", 0, &xtal_name);
-	xtal_hw = clk_hw_register_fixed_rate(NULL, xtal_name, NULL, 0, rate);
+	xtal_hw = devm_clk_hw_register_fixed_rate(&pdev->dev, xtal_name, NULL, 0, rate);
 	if (IS_ERR(xtal_hw))
 		return PTR_ERR(xtal_hw);
-	ret = of_clk_add_hw_provider(np, of_clk_hw_simple_get, xtal_hw);
+	ret = devm_of_clk_add_hw_provider(&pdev->dev, of_clk_hw_simple_get, xtal_hw);
 
 	return ret;
 }
 
-static void armada_3700_xtal_clock_remove(struct platform_device *pdev)
-{
-	of_clk_del_provider(pdev->dev.of_node);
-}
-
 static const struct of_device_id armada_3700_xtal_clock_of_match[] = {
 	{ .compatible = "marvell,armada-3700-xtal-clock", },
 	{ }
@@ -77,7 +72,6 @@ static const struct of_device_id armada_3700_xtal_clock_of_match[] = {
 
 static struct platform_driver armada_3700_xtal_clock_driver = {
 	.probe = armada_3700_xtal_clock_probe,
-	.remove = armada_3700_xtal_clock_remove,
 	.driver		= {
 		.name	= "marvell-armada-3700-xtal-clock",
 		.of_match_table = armada_3700_xtal_clock_of_match,
diff --git a/drivers/clk/mvebu/cp110-system-controller.c b/drivers/clk/mvebu/cp110-system-controller.c
index 02e2b82c60a1..a3cc7cda07ce 100644
--- a/drivers/clk/mvebu/cp110-system-controller.c
+++ b/drivers/clk/mvebu/cp110-system-controller.c
@@ -171,7 +171,8 @@ static const struct clk_ops cp110_gate_ops = {
 	.is_enabled = cp110_gate_is_enabled,
 };
 
-static struct clk_hw *cp110_register_gate(const char *name,
+static struct clk_hw *cp110_register_gate(struct device *dev,
+					  const char *name,
 					  const char *parent_name,
 					  struct regmap *regmap, u8 bit_idx)
 {
@@ -197,7 +198,7 @@ static struct clk_hw *cp110_register_gate(const char *name,
 	gate->hw.init = &init;
 
 	hw = &gate->hw;
-	ret = clk_hw_register(NULL, hw);
+	ret = clk_hw_register(dev, hw);
 	if (ret) {
 		kfree(gate);
 		hw = ERR_PTR(ret);
@@ -265,7 +266,7 @@ static int cp110_syscon_common_probe(struct platform_device *pdev,
 
 	/* Register the PLL0 which is the root of the hw tree */
 	pll0_name = ap_cp_unique_name(dev, syscon_node, "pll0");
-	hw = clk_hw_register_fixed_rate(NULL, pll0_name, NULL, 0,
+	hw = clk_hw_register_fixed_rate(dev, pll0_name, NULL, 0,
 					1000 * 1000 * 1000);
 	if (IS_ERR(hw)) {
 		ret = PTR_ERR(hw);
@@ -276,7 +277,7 @@ static int cp110_syscon_common_probe(struct platform_device *pdev,
 
 	/* PPv2 is PLL0/3 */
 	ppv2_name = ap_cp_unique_name(dev, syscon_node, "ppv2-core");
-	hw = clk_hw_register_fixed_factor(NULL, ppv2_name, pll0_name, 0, 1, 3);
+	hw = clk_hw_register_fixed_factor(dev, ppv2_name, pll0_name, 0, 1, 3);
 	if (IS_ERR(hw)) {
 		ret = PTR_ERR(hw);
 		goto fail_ppv2;
@@ -286,7 +287,7 @@ static int cp110_syscon_common_probe(struct platform_device *pdev,
 
 	/* X2CORE clock is PLL0/2 */
 	x2core_name = ap_cp_unique_name(dev, syscon_node, "x2core");
-	hw = clk_hw_register_fixed_factor(NULL, x2core_name, pll0_name,
+	hw = clk_hw_register_fixed_factor(dev, x2core_name, pll0_name,
 					  0, 1, 2);
 	if (IS_ERR(hw)) {
 		ret = PTR_ERR(hw);
@@ -297,7 +298,7 @@ static int cp110_syscon_common_probe(struct platform_device *pdev,
 
 	/* Core clock is X2CORE/2 */
 	core_name = ap_cp_unique_name(dev, syscon_node, "core");
-	hw = clk_hw_register_fixed_factor(NULL, core_name, x2core_name,
+	hw = clk_hw_register_fixed_factor(dev, core_name, x2core_name,
 					  0, 1, 2);
 	if (IS_ERR(hw)) {
 		ret = PTR_ERR(hw);
@@ -308,10 +309,10 @@ static int cp110_syscon_common_probe(struct platform_device *pdev,
 	/* NAND can be either PLL0/2.5 or core clock */
 	nand_name = ap_cp_unique_name(dev, syscon_node, "nand-core");
 	if (nand_clk_ctrl & NF_CLOCK_SEL_400_MASK)
-		hw = clk_hw_register_fixed_factor(NULL, nand_name,
+		hw = clk_hw_register_fixed_factor(dev, nand_name,
 						   pll0_name, 0, 2, 5);
 	else
-		hw = clk_hw_register_fixed_factor(NULL, nand_name,
+		hw = clk_hw_register_fixed_factor(dev, nand_name,
 						   core_name, 0, 1, 1);
 	if (IS_ERR(hw)) {
 		ret = PTR_ERR(hw);
@@ -322,7 +323,7 @@ static int cp110_syscon_common_probe(struct platform_device *pdev,
 
 	/* SDIO clock is PLL0/2.5 */
 	sdio_name = ap_cp_unique_name(dev, syscon_node, "sdio-core");
-	hw = clk_hw_register_fixed_factor(NULL, sdio_name,
+	hw = clk_hw_register_fixed_factor(dev, sdio_name,
 					  pll0_name, 0, 2, 5);
 	if (IS_ERR(hw)) {
 		ret = PTR_ERR(hw);
@@ -365,7 +366,7 @@ static int cp110_syscon_common_probe(struct platform_device *pdev,
 			parent = core_name;
 			break;
 		}
-		hw = cp110_register_gate(gate_name[i], parent, regmap, i);
+		hw = cp110_register_gate(dev, gate_name[i], parent, regmap, i);
 
 		if (IS_ERR(hw)) {
 			ret = PTR_ERR(hw);

-- 
2.56.1

