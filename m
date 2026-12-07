Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796661958;
	b=qyJPx9HIWbo9y6u24Zirsu0FYtwBxTDqm6UsDIoJGeKZWo91fam6x3Kz0IWSSqO9rzj6
	 uqZHzi7IiPfg5kKG6rY4/HST8McKb42h9kwDAYADZlm4U5hRdJN821AerX6U537cIzzU4
	 TGRHnaKkzebf9AflSqEs2ZtjeuqMT4GGg9OA3Y4JAO06QdkAnAfrr5seaJHwR/BNWBZhc
	 OtHk9VffRpIycTfwYSyzbU3Yw5u9f9+onPe2L2nMvcO5IZRu4Wh7X+of3sAA/XgV4dSbT
	 XmcO2cb83zkLpQr7Wblf3j/gPaYaLu3VXobWwVO0SeUnkSvBFwGtLhDx5j3lU4X6/Xg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796661958;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=UuMlz8PO1qWejayLHN1zuUis+sXcOughY/XIajZ+dbw=;
	b=QY9f7pOAxEfVKx7NaIMV5k24kfFmXFxlr1dxnmhPmIVXEOn78OGMWpLWcG5MYw2aAfSQ
	 oABFRYN08nvel+ouuoKUiNX1LaCQxBhN7pqJ+9gLzY7lVHbqICaEYmIq+Nc9SL6LRPJ1k
	 oKXHXgQlMGvfmONHu8sN+mhI04i3qlwGHwsDhz31RTkNGNECR/MQ7NF+cjVNaCm81astW
	 vw+9r5F+dj5yWY5hRE4GFEKHaYSnwg+NE1WyW6Be6rOymswbd773ny7ub0o09woHzyOBP
	 niZSM1Cb6EgW+2hZ/Vnv+xPZ7a5i6wr4kKcYihZski8v343nzwA8oP7AwyFPUt+rO/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Vf34SqU9;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0D236606A31D;
	Mon,  7 Dec 2026 16:45:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Vf34SqU9
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AFD5A1F0093B;
	Mon,  7 Dec 2026 16:45:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796661957;
	bh=UuMlz8PO1qWejayLHN1zuUis+sXcOughY/XIajZ+dbw=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=Vf34SqU9K8nc6YFRdniD4Lg4ycOTf3qI7lfkwwtHYAwewcvn1eqGNFLT7iCmLnrCh
	 4UQ/ZEG/af74AvSIJOJ2LFM0AdrHP1Q5nbflvBx3V+jR54uAf+ccR6sABhTkO9eK59
	 je1nRlf+f5LuKR+o9Ki9P9Xrz86xdkIgHJz4mFczAKTC5bjBnIC7UoDIXZWkZ9cqap
	 UeTxdjHeU38CGtiSMpEPt5sCMIOUfvzplL0tsINBaO95cM/h5KlssT/dj7JA9Gtend
	 AFMmf+8vgq9dWnZUiMmuXGDrwSHs5zFr1hxaSKRet+6KGOxXHeGp1fDM33FH3LlskF
	 PYLE24+g1eOYA==
From: Konrad Dybcio <konradybcio@kernel.org>
Date: Mon, 07 Dec 2026 17:40:53 +0100
Subject: [PATCH RFT 16/19] clk: renesas: Pass struct device * in clock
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
Message-Id: <20261207-topic-clk_chore_nulldev-v1-16-c6e928b44ea4@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796661650; l=7360;
 i=konrad.dybcio@oss.qualcomm.com; s=20230215; h=from:subject:message-id;
 bh=5gCu2novwUEmbGAHi9cb5V0zQRxvIn1W9Pmyi+boMbk=;
 b=3AFNPI6hPaEhGE1kJiclmHmQhwKiMTOF+W8FfW8s0dDB71TtmsKvjwZVetpvJzcCqeAen0p9/
 VwB6BPr9NkUAFDCqNX62eNu0WleOlVerBU/wmmHf2II6fJmi/0WFhl5
X-Developer-Key: i=konrad.dybcio@oss.qualcomm.com; a=ed25519;
 pk=iclgkYvtl2w05SSXO5EjjSYlhFKsJ+5OSZBjOkQuEms=

From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Clock registration functions allow the clocks to be associated with
their provider, e.g. to track their runtime PM state. Pass the nearby
struct device ptr to enable that.

Signed-off-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
---
 drivers/clk/renesas/r7s9210-cpg-mssr.c  |  2 +-
 drivers/clk/renesas/r8a77970-cpg-mssr.c |  2 +-
 drivers/clk/renesas/r9a06g032-clocks.c  | 12 +++++++-----
 drivers/clk/renesas/rcar-gen2-cpg.c     |  4 ++--
 drivers/clk/renesas/rcar-gen3-cpg.c     |  4 ++--
 drivers/clk/renesas/rcar-gen4-cpg.c     |  4 ++--
 drivers/clk/renesas/renesas-cpg-mssr.c  |  6 +++---
 7 files changed, 18 insertions(+), 16 deletions(-)

diff --git a/drivers/clk/renesas/r7s9210-cpg-mssr.c b/drivers/clk/renesas/r7s9210-cpg-mssr.c
index a8ed87c11ba1..3595e89555a6 100644
--- a/drivers/clk/renesas/r7s9210-cpg-mssr.c
+++ b/drivers/clk/renesas/r7s9210-cpg-mssr.c
@@ -187,7 +187,7 @@ static struct clk * __init rza2_cpg_clk_register(struct device *dev,
 		return ERR_PTR(-EINVAL);
 	}
 
-	return clk_register_fixed_factor(NULL, core->name,
+	return clk_register_fixed_factor(dev, core->name,
 					 __clk_get_name(parent), 0, mult, div);
 }
 
diff --git a/drivers/clk/renesas/r8a77970-cpg-mssr.c b/drivers/clk/renesas/r8a77970-cpg-mssr.c
index e2bda2c10730..62628ca1c897 100644
--- a/drivers/clk/renesas/r8a77970-cpg-mssr.c
+++ b/drivers/clk/renesas/r8a77970-cpg-mssr.c
@@ -244,7 +244,7 @@ static struct clk * __init r8a77970_cpg_clk_register(struct device *dev,
 	if (IS_ERR(parent))
 		return ERR_CAST(parent);
 
-	return clk_register_divider_table(NULL, core->name,
+	return clk_register_divider_table(dev, core->name,
 					  __clk_get_name(parent), 0,
 					  base + CPG_SD0CKCR,
 					  shift, 4, 0, table, &cpg_lock);
diff --git a/drivers/clk/renesas/r9a06g032-clocks.c b/drivers/clk/renesas/r9a06g032-clocks.c
index 77c6ac903bbf..03bb46b43958 100644
--- a/drivers/clk/renesas/r9a06g032-clocks.c
+++ b/drivers/clk/renesas/r9a06g032-clocks.c
@@ -677,6 +677,7 @@ static const struct r9a06g032_clkdesc r9a06g032_clocks[] = {
 
 struct r9a06g032_priv {
 	struct clk_onecell_data data;
+	struct device *dev;
 	spinlock_t lock; /* protects concurrent access to gates */
 	void __iomem *reg;
 };
@@ -916,7 +917,7 @@ r9a06g032_register_gate(struct r9a06g032_priv *clocks,
 		pr_debug("%s was enabled, making read-only\n", desc->name);
 	}
 
-	clk = clk_register(NULL, &g->hw);
+	clk = clk_register(clocks->dev, &g->hw);
 	if (IS_ERR(clk)) {
 		kfree(g);
 		return NULL;
@@ -1085,7 +1086,7 @@ r9a06g032_register_div(struct r9a06g032_priv *clocks,
 		div->table[div->table_size++] = desc->div.table[i];
 	}
 
-	clk = clk_register(NULL, &div->hw);
+	clk = clk_register(clocks->dev, &div->hw);
 	if (IS_ERR(clk)) {
 		kfree(div);
 		return NULL;
@@ -1167,7 +1168,7 @@ r9a06g032_register_bitsel(struct r9a06g032_priv *clocks,
 	g->selector = desc->dual.sel;
 	g->hw.init = &init;
 
-	clk = clk_register(NULL, &g->hw);
+	clk = clk_register(clocks->dev, &g->hw);
 	if (IS_ERR(clk)) {
 		kfree(g);
 		return NULL;
@@ -1266,7 +1267,7 @@ r9a06g032_register_dualgate(struct r9a06g032_priv *clocks,
 		pr_debug("%s was enabled, making read-only\n", desc->name);
 	}
 
-	clk = clk_register(NULL, &g->hw);
+	clk = clk_register(clocks->dev, &g->hw);
 	if (IS_ERR(clk)) {
 		kfree(g);
 		return NULL;
@@ -1325,6 +1326,7 @@ static int __init r9a06g032_clocks_probe(struct platform_device *pdev)
 
 	spin_lock_init(&clocks->lock);
 
+	clocks->dev = dev;
 	clocks->data.clks = clks;
 	clocks->data.clk_num = R9A06G032_CLOCK_COUNT;
 
@@ -1360,7 +1362,7 @@ static int __init r9a06g032_clocks_probe(struct platform_device *pdev)
 
 		switch (d->type) {
 		case K_FFC:
-			clk = clk_register_fixed_factor(NULL, d->name,
+			clk = clk_register_fixed_factor(dev, d->name,
 							parent_name, 0,
 							d->ffc.mul,
 							d->ffc.div);
diff --git a/drivers/clk/renesas/rcar-gen2-cpg.c b/drivers/clk/renesas/rcar-gen2-cpg.c
index 484b27edf863..f5e6fb2a2705 100644
--- a/drivers/clk/renesas/rcar-gen2-cpg.c
+++ b/drivers/clk/renesas/rcar-gen2-cpg.c
@@ -366,10 +366,10 @@ struct clk * __init rcar_gen2_cpg_clk_register(struct device *dev,
 	}
 
 	if (!table)
-		return clk_register_fixed_factor(NULL, core->name, parent_name,
+		return clk_register_fixed_factor(dev, core->name, parent_name,
 						 0, mult, div);
 	else
-		return clk_register_divider_table(NULL, core->name,
+		return clk_register_divider_table(dev, core->name,
 						  parent_name, 0,
 						  base + CPG_SDCKCR, shift, 4,
 						  0, table, &cpg_lock);
diff --git a/drivers/clk/renesas/rcar-gen3-cpg.c b/drivers/clk/renesas/rcar-gen3-cpg.c
index bbb76e4fa333..e8978b05665c 100644
--- a/drivers/clk/renesas/rcar-gen3-cpg.c
+++ b/drivers/clk/renesas/rcar-gen3-cpg.c
@@ -488,7 +488,7 @@ struct clk * __init rcar_gen3_cpg_clk_register(struct device *dev,
 		break;
 
 	case CLK_TYPE_GEN3_RPCSRC:
-		return clk_register_divider_table(NULL, core->name,
+		return clk_register_divider_table(dev, core->name,
 						  __clk_get_name(parent), 0,
 						  base + CPG_RPCCKCR, 3, 2, 0,
 						  cpg_rpcsrc_div_table,
@@ -533,7 +533,7 @@ struct clk * __init rcar_gen3_cpg_clk_register(struct device *dev,
 		return ERR_PTR(-EINVAL);
 	}
 
-	return clk_register_fixed_factor(NULL, core->name,
+	return clk_register_fixed_factor(dev, core->name,
 					 __clk_get_name(parent), 0, mult, div);
 }
 
diff --git a/drivers/clk/renesas/rcar-gen4-cpg.c b/drivers/clk/renesas/rcar-gen4-cpg.c
index dd973e4feb1b..3d0327557c65 100644
--- a/drivers/clk/renesas/rcar-gen4-cpg.c
+++ b/drivers/clk/renesas/rcar-gen4-cpg.c
@@ -510,7 +510,7 @@ struct clk * __init rcar_gen4_cpg_clk_register(struct device *dev,
 		break;
 
 	case CLK_TYPE_GEN4_RPCSRC:
-		return clk_register_divider_table(NULL, core->name,
+		return clk_register_divider_table(dev, core->name,
 						  __clk_get_name(parent), 0,
 						  base + CPG_RPCCKCR, 3, 2, 0,
 						  cpg_rpcsrc_div_table,
@@ -528,7 +528,7 @@ struct clk * __init rcar_gen4_cpg_clk_register(struct device *dev,
 		return ERR_PTR(-EINVAL);
 	}
 
-	return clk_register_fixed_factor(NULL, core->name,
+	return clk_register_fixed_factor(dev, core->name,
 					 __clk_get_name(parent), 0, mult, div);
 }
 
diff --git a/drivers/clk/renesas/renesas-cpg-mssr.c b/drivers/clk/renesas/renesas-cpg-mssr.c
index 42236917a830..7fbe570456dd 100644
--- a/drivers/clk/renesas/renesas-cpg-mssr.c
+++ b/drivers/clk/renesas/renesas-cpg-mssr.c
@@ -469,14 +469,14 @@ static void __init cpg_mssr_register_core_clk(const struct cpg_core_clk *core,
 						priv->pub.base0 + core->offset,
 						&priv->pub.notifiers);
 		} else {
-			clk = clk_register_fixed_factor(NULL, core->name,
+			clk = clk_register_fixed_factor(dev, core->name,
 							parent_name, 0,
 							core->mult, div);
 		}
 		break;
 
 	case CLK_TYPE_FR:
-		clk = clk_register_fixed_rate(NULL, core->name, NULL, 0,
+		clk = clk_register_fixed_rate(dev, core->name, NULL, 0,
 					      core->mult);
 		break;
 
@@ -569,7 +569,7 @@ static void __init cpg_mssr_register_mod_clk(const struct mssr_mod_clk *mod,
 		}
 	}
 
-	clk = clk_register(NULL, &clock->hw);
+	clk = clk_register(dev, &clock->hw);
 	if (IS_ERR(clk))
 		goto fail;
 

-- 
2.56.1

