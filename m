Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796661796;
	b=20ctO8m7WqHCt/PWMelsAA5CLAU0APq9n16GIHFauqu2Z6Mlz1G5F8pA7jtul0FtTh2m
	 n9bNNmCqbMqgjcVLia85XCe27lLq2vXtwVeTKHpQhwc8A3qm6TL3VR97UoHy3durffdob
	 5ebYEisfiepZckGkFdFsFj7hUzrYyeg8+T8QpD+d/aqtUkCYsuUjSkF9nGHpL/X1efEyI
	 hg5hWs8Y8VnBEhc1cyvDJq6Pajy+LWLeWoM8asIi/p29Q6EGPmO/RezkQMshgh0yqfh4k
	 uS9wUc6NEjCLRH2+XcKGDw2sQiSmu5e0WuwYBnNpeNITGUI/NnUJeRHHBD0QKK+hBLw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796661796;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=zq9S32Bf6mbwgyt+qxGU2LL6zIi2YUnuCO33Ohdub/8=;
	b=TnqZi5FNBgij8RstrGnonxDw9dJonsRlgmiYCu9atzv5zGmC5tCQAi4xt678EkLEGmtj
	 vVOrUIfenceP5vbX3nDQxxfoEdvVg6E8U8RnmAoCFuKF9KUwxbfpdX11UWRothvvHMx+w
	 rVM/mPXR5iJZzzsOTAXxQhRKr2etapUsfsAj7oF6UgWMx1+SDX6awmLe4mJp9bEytZzQ8
	 0jFDY4TUWWy9FHrbMV0C7cWLdqMBP7Sn+pwW/Dhj9nwkGizEuSuecaE1OAzc5iEMxG7SI
	 kN0MnDLzkiz7OPtTI/2b6gQK7yIEPO7QnPs3NMGYoKMLJ//+ODF4o61SQY7krCj9+zw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kMMvg9sy;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2F012606A324;
	Mon,  7 Dec 2026 16:43:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kMMvg9sy
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8B9EB1F00A14;
	Mon,  7 Dec 2026 16:42:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796661796;
	bh=zq9S32Bf6mbwgyt+qxGU2LL6zIi2YUnuCO33Ohdub/8=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=kMMvg9syJkX+uSKUx4HMWy9QLuNb3EZJtBMy+TdwXz3I1tsqRGAVs3h3KVWDhJp+y
	 PdV2ep+/28/9jJrsKIauaEwR8w+mc4ReXFfHCwynd01PB3n3TBlqiXw/S0X34JH+7X
	 4tyGkeWcV24HvQljAW1g7FHGzOKl3BqCtGDEXy6oorIifDdVIf0csVVa2qfQziqlak
	 AepGZojMfNDGfY9RFnbEeyUsfMMpuwYlKPnKvaxs3NyEft5V6Wj8Ntt8tER2kBnAm6
	 YIACggd1DgJKgf25gHU4mSZMpv9rt0bozcxiwY8vaF+jzSRev/AQpvZX8EdSvu7UOG
	 rY6rJS/PVDKFw==
From: Konrad Dybcio <konradybcio@kernel.org>
Date: Mon, 07 Dec 2026 17:40:44 +0100
Subject: [PATCH RFT 07/19] clk: mmp: Pass struct device * in clock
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
Message-Id: <20261207-topic-clk_chore_nulldev-v1-7-c6e928b44ea4@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796661650; l=5671;
 i=konrad.dybcio@oss.qualcomm.com; s=20230215; h=from:subject:message-id;
 bh=iuwjfjM/xevuGFnA3NYyv6tqTpHMZkPN6MpvS//9bxA=;
 b=MuSC0DZWPciue7wyPSrxcSS3WataaTtysPZ08NmQANU+v0CM7axSedYJwOuZrOtREG76xkyu2
 6jgM20YaTO5BEnklG88QsdV8BSAHTEYBKcvczdPkjx1us354l6KkYAS
X-Developer-Key: i=konrad.dybcio@oss.qualcomm.com; a=ed25519;
 pk=iclgkYvtl2w05SSXO5EjjSYlhFKsJ+5OSZBjOkQuEms=

From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Clock registration functions allow the clocks to be associated with
their provider, e.g. to track their runtime PM state. Pass the nearby
struct device ptr to enable that.

Signed-off-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
---
 drivers/clk/mmp/clk-apbc.c         |  6 +++---
 drivers/clk/mmp/clk-pxa1908-apbc.c | 11 ++++++-----
 drivers/clk/mmp/clk-pxa1908-apmu.c | 11 ++++++-----
 drivers/clk/mmp/clk.h              |  2 +-
 4 files changed, 16 insertions(+), 14 deletions(-)

diff --git a/drivers/clk/mmp/clk-apbc.c b/drivers/clk/mmp/clk-apbc.c
index 338ccd8fe99c..7bea281a4efa 100644
--- a/drivers/clk/mmp/clk-apbc.c
+++ b/drivers/clk/mmp/clk-apbc.c
@@ -116,8 +116,8 @@ static const struct clk_ops clk_apbc_ops = {
 	.unprepare = clk_apbc_unprepare,
 };
 
-struct clk *mmp_clk_register_apbc(const char *name, const char *parent_name,
-		void __iomem *base, unsigned int delay,
+struct clk *mmp_clk_register_apbc(struct device *dev, const char *name,
+		const char *parent_name, void __iomem *base, unsigned int delay,
 		unsigned int apbc_flags, spinlock_t *lock)
 {
 	struct clk_init_data init = {};
@@ -140,7 +140,7 @@ struct clk *mmp_clk_register_apbc(const char *name, const char *parent_name,
 	apbc->lock = lock;
 	apbc->hw.init = &init;
 
-	clk = clk_register(NULL, &apbc->hw);
+	clk = clk_register(dev, &apbc->hw);
 	if (IS_ERR(clk))
 		kfree(apbc);
 
diff --git a/drivers/clk/mmp/clk-pxa1908-apbc.c b/drivers/clk/mmp/clk-pxa1908-apbc.c
index 85842e9a6cb3..30ebfd924928 100644
--- a/drivers/clk/mmp/clk-pxa1908-apbc.c
+++ b/drivers/clk/mmp/clk-pxa1908-apbc.c
@@ -73,20 +73,21 @@ static struct mmp_param_mux_clk apbc_mux_clks[] = {
 	{0, "ssp2_mux", ssp_parent_names, ARRAY_SIZE(ssp_parent_names), 0, APBC_SSP2, 4, 3, 0, NULL},
 };
 
-static void pxa1908_apb_periph_clk_init(struct pxa1908_clk_unit *pxa_unit)
+static void pxa1908_apb_periph_clk_init(struct device *dev,
+					struct pxa1908_clk_unit *pxa_unit)
 {
 	struct mmp_clk_unit *unit = &pxa_unit->unit;
 	struct clk *clk;
 
-	mmp_clk_register_gate(NULL, "pwm01_apb_share", "pll1_d48",
+	mmp_clk_register_gate(dev, "pwm01_apb_share", "pll1_d48",
 			CLK_SET_RATE_PARENT,
 			pxa_unit->base + APBC_PWM0,
 			0x5, 1, 0, 0, &pwm0_lock);
-	mmp_clk_register_gate(NULL, "pwm23_apb_share", "pll1_d48",
+	mmp_clk_register_gate(dev, "pwm23_apb_share", "pll1_d48",
 			CLK_SET_RATE_PARENT,
 			pxa_unit->base + APBC_PWM2,
 			0x5, 1, 0, 0, &pwm2_lock);
-	clk = mmp_clk_register_apbc("swjtag", NULL,
+	clk = mmp_clk_register_apbc(dev, "swjtag", NULL,
 			pxa_unit->base + APBC_SWJTAG, 10, 0, NULL);
 	mmp_clk_add(unit, PXA1908_CLK_SWJTAG, clk);
 	mmp_register_mux_clks(unit, apbc_mux_clks, pxa_unit->base,
@@ -133,7 +134,7 @@ static int pxa1908_apbc_probe(struct platform_device *pdev)
 
 	mmp_clk_init(pdev->dev.of_node, &pxa_unit->unit, APBC_NR_CLKS);
 
-	pxa1908_apb_periph_clk_init(pxa_unit);
+	pxa1908_apb_periph_clk_init(&pdev->dev, pxa_unit);
 
 	pxa1908_clk_reset_init(pdev->dev.of_node, pxa_unit);
 
diff --git a/drivers/clk/mmp/clk-pxa1908-apmu.c b/drivers/clk/mmp/clk-pxa1908-apmu.c
index cf71d5d47d72..116eaa9ef580 100644
--- a/drivers/clk/mmp/clk-pxa1908-apmu.c
+++ b/drivers/clk/mmp/clk-pxa1908-apmu.c
@@ -59,7 +59,8 @@ static struct mmp_param_gate_clk apmu_gate_clks[] = {
 	{PXA1908_CLK_SDH2, "sdh2_clk", "sdh2_mix_clk", CLK_SET_RATE_PARENT | CLK_SET_RATE_UNGATE, APMU_SDH2, 0x12, 0x12, 0x0, 0, &sdh2_lock}
 };
 
-static void pxa1908_axi_periph_clk_init(struct pxa1908_clk_unit *pxa_unit)
+static void pxa1908_axi_periph_clk_init(struct device *dev,
+					struct pxa1908_clk_unit *pxa_unit)
 {
 	struct mmp_clk_unit *unit = &pxa_unit->unit;
 
@@ -67,15 +68,15 @@ static void pxa1908_axi_periph_clk_init(struct pxa1908_clk_unit *pxa_unit)
 			pxa_unit->base, ARRAY_SIZE(pll1_gate_clks));
 
 	sdh_mix_config.reg_info.reg_clk_ctrl = pxa_unit->base + APMU_SDH0;
-	mmp_clk_register_mix(NULL, "sdh0_mix_clk", sdh_parent_names,
+	mmp_clk_register_mix(dev, "sdh0_mix_clk", sdh_parent_names,
 			ARRAY_SIZE(sdh_parent_names), CLK_SET_RATE_PARENT,
 			&sdh_mix_config, &sdh0_lock);
 	sdh_mix_config.reg_info.reg_clk_ctrl = pxa_unit->base + APMU_SDH1;
-	mmp_clk_register_mix(NULL, "sdh1_mix_clk", sdh_parent_names,
+	mmp_clk_register_mix(dev, "sdh1_mix_clk", sdh_parent_names,
 			ARRAY_SIZE(sdh_parent_names), CLK_SET_RATE_PARENT,
 			&sdh_mix_config, &sdh1_lock);
 	sdh_mix_config.reg_info.reg_clk_ctrl = pxa_unit->base + APMU_SDH2;
-	mmp_clk_register_mix(NULL, "sdh2_mix_clk", sdh_parent_names,
+	mmp_clk_register_mix(dev, "sdh2_mix_clk", sdh_parent_names,
 			ARRAY_SIZE(sdh_parent_names), CLK_SET_RATE_PARENT,
 			&sdh_mix_config, &sdh2_lock);
 
@@ -103,7 +104,7 @@ static int pxa1908_apmu_probe(struct platform_device *pdev)
 
 	mmp_clk_init(pdev->dev.of_node, &pxa_unit->unit, APMU_NR_CLKS);
 
-	pxa1908_axi_periph_clk_init(pxa_unit);
+	pxa1908_axi_periph_clk_init(&pdev->dev, pxa_unit);
 
 	return 0;
 }
diff --git a/drivers/clk/mmp/clk.h b/drivers/clk/mmp/clk.h
index c83cec169ddc..44c4a544063b 100644
--- a/drivers/clk/mmp/clk.h
+++ b/drivers/clk/mmp/clk.h
@@ -122,7 +122,7 @@ extern struct clk *mmp_clk_register_gate(struct device *dev, const char *name,
 			u32 val_disable, unsigned int gate_flags,
 			spinlock_t *lock);
 
-extern struct clk *mmp_clk_register_apbc(const char *name,
+extern struct clk *mmp_clk_register_apbc(struct device *dev, const char *name,
 		const char *parent_name, void __iomem *base,
 		unsigned int delay, unsigned int apbc_flags, spinlock_t *lock);
 extern struct clk *mmp_clk_register_apmu(const char *name,

-- 
2.56.1

