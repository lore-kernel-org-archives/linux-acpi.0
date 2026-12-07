Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796661776;
	b=AJl0M50qv0tJ3zOwfeeHOy0wauCL0f8AkhPz4seNekjnM69CZoXXBHClwkhZ2+TdbKUA
	 vMVicWlpVwUqAp/x/1RsGFn+vPe2meR8MJWiuLL7xzhSQOWxXBDCT2SmpukTvjucyim3H
	 gKplEN/dWvuPuGMQVKdLCpDot5oCFSBhyRjkduJr/B5WGUUWhcez7WfcQ7huaLSr61r/y
	 sFu7S3Zznw4IG8fIhv/pOvXxzHg+XA3Wa9/36BRsd4KrbApfqwDi8e4V/8kdGPKIyZoXL
	 5a5llEqxbAzsWf6NJs/+6rutTPj9vb17hv72K3qVv64zZUv6RYqWakD0YL1rdFAoONw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796661776;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=9a18Zac1ln5V5V/DmA3RXKiesBnK9IFQ9biU2BUbAgE=;
	b=Dq1a3MtoMTOXf8a68u212V7fRhIB1KY/5MjElYY2h3owb8n8WlVEbGewm2NRiSPcYL9i
	 TRX1UKcnD3QmsBpaT35Z+ZLPs1fAh2bj3WZI8WrJmOClNR8t2Y4JVPwUC+YDSlluLrHHs
	 kfyjZPgm/Ad6qQS1XRwuy5XY4GWtPh6y+rzN/JIJNN7lvgx1GhIeztaKB1LFWFzBZQXR+
	 u0NnMKg6hOihqoPtEGoL8WFN3lyEc8rVPSi9y6JYV8chGg0CmM77+vW96mxVK7yE/jJN4
	 zU2aCMmCIyt3YDQb56/hUel5LDWaOobbAF4noJzeeNuObvRzckyRO6xbkXaG3AUJvAg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CFv+Rhfw;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0FF90606A31D;
	Mon,  7 Dec 2026 16:42:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CFv+Rhfw
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BCE1B1F00936;
	Mon,  7 Dec 2026 16:42:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796661775;
	bh=9a18Zac1ln5V5V/DmA3RXKiesBnK9IFQ9biU2BUbAgE=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=CFv+RhfwBBybFi579RJldd3XPKMxwz0ZeHJvd9idRjVmkA083xCkGRGg4eLBAYbcq
	 Ltw+IXUSS86hqzeMupLGArnzXg+vyuhrFFHsJB44INwzc2kdO44sGQDrcGZ19AGJpN
	 g0cJb/+MNAefxGbtafqd9oY2pNu0ExiA9HGdq/mbDWamv6rir1jEsO61tuJ4vtc5QQ
	 AtlE4S+fqrzNHhx5j+bhWXOadiWwUp2+SYNfgg4KFzPaZSDKbDKq7PJtE2nHJq8Ogu
	 8DQflPqApezwewOXGV0CfKsUBi02xp+Gb9SN/xa80svAK6SrhXLsqJMLYMLST0y294
	 l0yk6yGB55prg==
From: Konrad Dybcio <konradybcio@kernel.org>
Date: Mon, 07 Dec 2026 17:40:43 +0100
Subject: [PATCH RFT 06/19] clk: milbeaut: Pass struct device * in clock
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
Message-Id: <20261207-topic-clk_chore_nulldev-v1-6-c6e928b44ea4@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796661650; l=3808;
 i=konrad.dybcio@oss.qualcomm.com; s=20230215; h=from:subject:message-id;
 bh=RKJiYD3AF+kVQ6PujLly028dPKITUht+fB7gYvJt9Cc=;
 b=Vh7b4C1jTjN60qTzx66YkhHAlRXpq0N05pd0kI+jEGHxB6CSx0L355NRM0053TzbyOGUBeh+w
 IqtTrYtjTukDCseP8PPVTZUei5Bt872AqtW2gB0Hz0ma9MwOKvDQbeO
X-Developer-Key: i=konrad.dybcio@oss.qualcomm.com; a=ed25519;
 pk=iclgkYvtl2w05SSXO5EjjSYlhFKsJ+5OSZBjOkQuEms=

From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Clock registration functions allow the clocks to be associated with
their provider, e.g. to track their runtime PM state. Pass the nearby
struct device ptr to enable that.

Signed-off-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
---
 drivers/clk/clk-milbeaut.c | 27 +++++++++++++++------------
 1 file changed, 15 insertions(+), 12 deletions(-)

diff --git a/drivers/clk/clk-milbeaut.c b/drivers/clk/clk-milbeaut.c
index 29c1e5f68c7a..d786e2f4f1be 100644
--- a/drivers/clk/clk-milbeaut.c
+++ b/drivers/clk/clk-milbeaut.c
@@ -496,7 +496,8 @@ static struct clk_hw *m10v_clk_hw_register_divider(struct device *dev,
 	return hw;
 }
 
-static void m10v_reg_div_pre(const struct m10v_clk_div_factors *factors,
+static void m10v_reg_div_pre(struct device *dev,
+			     const struct m10v_clk_div_factors *factors,
 			     struct clk_hw_onecell_data *clk_data,
 			     void __iomem *base)
 {
@@ -512,7 +513,7 @@ static void m10v_reg_div_pre(const struct m10v_clk_div_factors *factors,
 	else
 		write_valid_reg = NULL;
 
-	hw = m10v_clk_hw_register_divider(NULL, factors->name,
+	hw = m10v_clk_hw_register_divider(dev, factors->name,
 					  factors->parent_name,
 					  CLK_SET_RATE_PARENT,
 					  base + factors->offset,
@@ -525,7 +526,8 @@ static void m10v_reg_div_pre(const struct m10v_clk_div_factors *factors,
 		clk_data->hws[factors->onecell_idx] = hw;
 }
 
-static void m10v_reg_fixed_pre(const struct m10v_clk_div_fixed_data *factors,
+static void m10v_reg_fixed_pre(struct device *dev,
+			       const struct m10v_clk_div_fixed_data *factors,
 			       struct clk_hw_onecell_data *clk_data,
 			       const char *parent_name)
 {
@@ -533,20 +535,21 @@ static void m10v_reg_fixed_pre(const struct m10v_clk_div_fixed_data *factors,
 	const char *pn = factors->parent_name ?
 				factors->parent_name : parent_name;
 
-	hw = clk_hw_register_fixed_factor(NULL, factors->name, pn, 0,
+	hw = clk_hw_register_fixed_factor(dev, factors->name, pn, 0,
 					  factors->mult, factors->div);
 
 	if (factors->onecell_idx >= 0)
 		clk_data->hws[factors->onecell_idx] = hw;
 }
 
-static void m10v_reg_mux_pre(const struct m10v_clk_mux_factors *factors,
-			       struct clk_hw_onecell_data *clk_data,
-			       void __iomem *base)
+static void m10v_reg_mux_pre(struct device *dev,
+			     const struct m10v_clk_mux_factors *factors,
+			     struct clk_hw_onecell_data *clk_data,
+			     void __iomem *base)
 {
 	struct clk_hw *hw;
 
-	hw = m10v_clk_hw_register_mux(NULL, factors->name,
+	hw = m10v_clk_hw_register_mux(dev, factors->name,
 				      factors->parent_names,
 				      factors->num_parents,
 				      CLK_SET_RATE_PARENT,
@@ -573,15 +576,15 @@ static int m10v_clk_probe(struct platform_device *pdev)
 	parent_name = of_clk_get_parent_name(np, 0);
 
 	for (id = 0; id < ARRAY_SIZE(m10v_div_factor_data); ++id)
-		m10v_reg_div_pre(&m10v_div_factor_data[id],
+		m10v_reg_div_pre(dev, &m10v_div_factor_data[id],
 				 m10v_clk_data, base);
 
 	for (id = 0; id < ARRAY_SIZE(m10v_div_fixed_data); ++id)
-		m10v_reg_fixed_pre(&m10v_div_fixed_data[id],
+		m10v_reg_fixed_pre(dev, &m10v_div_fixed_data[id],
 				   m10v_clk_data, parent_name);
 
 	for (id = 0; id < ARRAY_SIZE(m10v_mux_factor_data); ++id)
-		m10v_reg_mux_pre(&m10v_mux_factor_data[id],
+		m10v_reg_mux_pre(dev, &m10v_mux_factor_data[id],
 				 m10v_clk_data, base);
 
 	for (id = 0; id < M10V_NUM_CLKS; id++) {
@@ -644,7 +647,7 @@ static void __init m10v_cc_init(struct device_node *np)
 	 * fixed factor.
 	 */
 	for (id = 0; id < ARRAY_SIZE(m10v_pll_fixed_data); ++id)
-		m10v_reg_fixed_pre(&m10v_pll_fixed_data[id],
+		m10v_reg_fixed_pre(NULL, &m10v_pll_fixed_data[id],
 				   m10v_clk_data, parent_name);
 
 	/*

-- 
2.56.1

