Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796661704;
	b=KcE8MyVAqsSJi4UEhKrQjTIMdn0bPniNh8Y8+EaBWSYKF3TJ1mT0tq+TQ3AJXM24Wf8L
	 FGLo64HeE/akyTs9Fty2hRijHTx6F0zEHvK7KOOuv7oYRrs7pgMk2irGnIQg69+ZR2xxH
	 ICxZWHIKOmUscU/GWyX4b4gnokKCidYrHLuwCYjALuY2liWqyssj3pr7V8p6cPPhTp8BO
	 KbOJkXJbwRfWY7+mgO0Aqg1YiWwTdsIvJTJwcMe/Lt2/AUuCIl1o+TPHZS5mNZgqftCCr
	 Ym/m9t1h8MibonAlqKa0ci4Goyv5hFqCknh9lr8KyNKIhLMEYljBR9K13IDdqjzgXYg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796661704;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=ibhviajW24Um/Z1NrrehirWupl54gCj9R1GUybjnxo4=;
	b=dDkgbzIHvEvje1XM7/MzP9pxeW8vrvsayrNDhYVQbiQ8DxM61gdThW1ITgLGauARC54L
	 3gQusv7S+fdIchL51Qqexo6TmxreggGEhRMTR5T03J0RnQVuomzMkfmE/33qmsvpsp+Tq
	 u+ndWaJRj8Sfe4dyJdMA6ukQyJLkadIynOKpbyfoBFg8AwheUBtQBGDAdog8SJS6UetFB
	 thKJkIjfbRsSL8SV9C97s8tP4bPjJP/CKPyO5DjxwppkbVX9dnAvDDpYXty+J3blr9I+V
	 hUn7RXHMlGCqb0inCZkHqOXVBm6IfPDUaCSYxGrSMLlexUoT4GxyN6OzaDM9/ns6YYA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="ISDInU/P";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DCB7C606A31D;
	Mon,  7 Dec 2026 16:41:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ISDInU/P
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A69C71F0093B;
	Mon,  7 Dec 2026 16:41:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796661704;
	bh=ibhviajW24Um/Z1NrrehirWupl54gCj9R1GUybjnxo4=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=ISDInU/PymnDqHqvNfrtdBBMymZurFJ+jBtYsjFTd/wlUbvYPnVgCLOnHBu80DAsj
	 zd7s34snbfNHnR90i8Bw0YvXNKDH8h8YnaSPrtJZgdlWcHWQfKWR77lAlqqLrU2S6i
	 MjnP/39zNll30iQ9/NEA4zauwKecA+QzE41/GbAHm6NIkELHnbAV7rvVdy7p5cyVIi
	 oeAe0JJsDquhciiFOY9TR6BH9izxF/i4kMOOZVzokOi26E9//t9ECffp9+lY/ycXcZ
	 lY/6rh+MBgNmTdUjqjUV0F0RdQ13dYGRwPYkz2I2zRKRugs/G1ytyjb6gyM8DVIcK6
	 JbCFvZumgBEaQ==
From: Konrad Dybcio <konradybcio@kernel.org>
Date: Mon, 07 Dec 2026 17:40:39 +0100
Subject: [PATCH RFT 02/19] clk: aspeed: Pass struct device * in clock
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
Message-Id: <20261207-topic-clk_chore_nulldev-v1-2-c6e928b44ea4@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796661650; l=4090;
 i=konrad.dybcio@oss.qualcomm.com; s=20230215; h=from:subject:message-id;
 bh=lEFI9nG0D+54+wfK3tadVRosY4is0mugUImC/jD+zTM=;
 b=OMAdMA7uQWZsHdeu5vlY4DTvZ2xlYtsLPeI3wNhVrkY1hiJ/6yQJkP+Rkovh9Gk0GJXkYly8f
 zbpCbIj7IEgCTHVhOcZRmuZhpM+roevpEcdMCsGknIScJ4NaBQHlbLj
X-Developer-Key: i=konrad.dybcio@oss.qualcomm.com; a=ed25519;
 pk=iclgkYvtl2w05SSXO5EjjSYlhFKsJ+5OSZBjOkQuEms=

From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Clock registration functions allow the clocks to be associated with
their provider, e.g. to track their runtime PM state. Pass the nearby
struct device ptr to enable that.

Signed-off-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
---
 drivers/clk/aspeed/clk-aspeed.c | 16 ++++++++--------
 drivers/clk/aspeed/clk-aspeed.h |  4 ++--
 2 files changed, 10 insertions(+), 10 deletions(-)

diff --git a/drivers/clk/aspeed/clk-aspeed.c b/drivers/clk/aspeed/clk-aspeed.c
index fe9058edd9e8..a0901da955ca 100644
--- a/drivers/clk/aspeed/clk-aspeed.c
+++ b/drivers/clk/aspeed/clk-aspeed.c
@@ -126,7 +126,7 @@ static const struct clk_div_table ast2500_div_table[] = {
 	{ 0 }
 };
 
-static struct clk_hw *aspeed_ast2400_calc_pll(const char *name, u32 val)
+static struct clk_hw *aspeed_ast2400_calc_pll(struct device *dev, const char *name, u32 val)
 {
 	unsigned int mult, div;
 
@@ -142,11 +142,11 @@ static struct clk_hw *aspeed_ast2400_calc_pll(const char *name, u32 val)
 		mult = (2 - od) * (n + 2);
 		div = d + 1;
 	}
-	return clk_hw_register_fixed_factor(NULL, name, "clkin", 0,
+	return clk_hw_register_fixed_factor(dev, name, "clkin", 0,
 			mult, div);
 };
 
-static struct clk_hw *aspeed_ast2500_calc_pll(const char *name, u32 val)
+static struct clk_hw *aspeed_ast2500_calc_pll(struct device *dev, const char *name, u32 val)
 {
 	unsigned int mult, div;
 
@@ -163,7 +163,7 @@ static struct clk_hw *aspeed_ast2500_calc_pll(const char *name, u32 val)
 		div = p + 1;
 	}
 
-	return clk_hw_register_fixed_factor(NULL, name, "clkin", 0,
+	return clk_hw_register_fixed_factor(dev, name, "clkin", 0,
 			mult, div);
 }
 
@@ -437,7 +437,7 @@ static int aspeed_clk_probe(struct platform_device *pdev)
 	 * bootloader, and is exposed to Linux as a read-only clock rate.
 	 */
 	regmap_read(map, ASPEED_MPLL_PARAM, &val);
-	hw = soc_data->calc_pll("mpll", val);
+	hw = soc_data->calc_pll(dev, "mpll", val);
 	if (IS_ERR(hw))
 		return PTR_ERR(hw);
 	aspeed_clk_data->hws[ASPEED_CLK_MPLL] =	hw;
@@ -508,7 +508,7 @@ static int aspeed_clk_probe(struct platform_device *pdev)
 	aspeed_clk_data->hws[ASPEED_CLK_BCLK] = hw;
 
 	/* Fixed 24MHz clock */
-	hw = clk_hw_register_fixed_rate(NULL, "fixed-24m", "clkin",
+	hw = clk_hw_register_fixed_rate(dev, "fixed-24m", "clkin",
 					0, 24000000);
 	if (IS_ERR(hw))
 		return PTR_ERR(hw);
@@ -618,7 +618,7 @@ static void __init aspeed_ast2400_cc(struct regmap *map)
 	 */
 	regmap_read(map, ASPEED_HPLL_PARAM, &val);
 	if (val & AST2400_HPLL_PROGRAMMED)
-		hw = aspeed_ast2400_calc_pll("hpll", val);
+		hw = aspeed_ast2400_calc_pll(NULL, "hpll", val);
 	else
 		hw = clk_hw_register_fixed_rate(NULL, "hpll", "clkin", 0,
 				hpll * 1000000);
@@ -669,7 +669,7 @@ static void __init aspeed_ast2500_cc(struct regmap *map)
 	 * and we assume that it is enabled
 	 */
 	regmap_read(map, ASPEED_HPLL_PARAM, &val);
-	aspeed_clk_data->hws[ASPEED_CLK_HPLL] = aspeed_ast2500_calc_pll("hpll", val);
+	aspeed_clk_data->hws[ASPEED_CLK_HPLL] = aspeed_ast2500_calc_pll(NULL, "hpll", val);
 
 	/* Strap bits 11:9 define the AXI/AHB clock frequency ratio (aka HCLK)*/
 	regmap_read(map, ASPEED_STRAP, &val);
diff --git a/drivers/clk/aspeed/clk-aspeed.h b/drivers/clk/aspeed/clk-aspeed.h
index 5296b15b1c88..2bc17ff607da 100644
--- a/drivers/clk/aspeed/clk-aspeed.h
+++ b/drivers/clk/aspeed/clk-aspeed.h
@@ -72,11 +72,11 @@ struct aspeed_reset {
  * @div_table: Common divider lookup table
  * @eclk_div_table: Divider lookup table for ECLK
  * @mac_div_table: Divider lookup table for MAC (Ethernet) clocks
- * @calc_pll: Callback to maculate common PLL settings
+ * @calc_pll: Callback to calculate common PLL settings; dev is NULL on early init
  */
 struct aspeed_clk_soc_data {
 	const struct clk_div_table *div_table;
 	const struct clk_div_table *eclk_div_table;
 	const struct clk_div_table *mac_div_table;
-	struct clk_hw *(*calc_pll)(const char *name, u32 val);
+	struct clk_hw *(*calc_pll)(struct device *dev, const char *name, u32 val);
 };

-- 
2.56.1

