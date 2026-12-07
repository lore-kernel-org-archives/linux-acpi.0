Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796661940;
	b=x7fOD3BGGcEK3+UXCQ9C0+lqI/mjHkEsS77rrroOg9GC1scav0K81YkJ5gKhC9NmR9Dr
	 1Uw6WQN39qvEOS4L3eMm9Mkz85dFb9mWXODNqyRijXYBf2lhSJcgNBCCJuEXnt48vTAz5
	 qRIj5xG6yU0hHneaf0yVIwqh6j4w/E+fHy+5GFpQY+gsiuDPNyjLrHPkE7AGaVgx8YXG1
	 N4uqZD1Fd95FJjScBEw/nY+MRkjN3USnoZmLwyssmVeAda67uUhacZ6zzagT+c8rPQSi1
	 2t2Kcj6PbJuS0IfhQDt//CH0XEszD82ykj3Xxb52q1/MW4UfS1H0gfHyj0sTdBE4B7w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796661940;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=hek1smEyb3P8vPjl29hbc+fSkGb9gxg+pUx6sKp5I4U=;
	b=LYVSzeVACebcwkzbMK9T6IfOmw7C8af9B50Jvr+AJwwjqWIJsnFLQ/Tj5HAZbJYom04o
	 hsqzkfZwWZ5DFkhmsAKaT7Hm84z1hcgOWC489aVT+4pSYj3CAzIUhM6t5HGCZ3vANg/Sw
	 MwaXvX+uAF041qKw25lmKzMLN/RqnZPs1e4LMhQOQrO4PYeQs4wOxkqd7wQBpGJQe8gWD
	 2hCHp9GEFQaFrcBJAqpihmIfNYpQOXlHPfk632rYHM5tOXs+59fEWbQ5nJulnkp2qY6bR
	 qyHeAckHxXFWeMcU2IUkkrVr6XpV75Hh0Mboal5q/tLoT5veBzXxOXsg29+lvVzKj4g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KGgqGgVd;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 83442606A324;
	Mon,  7 Dec 2026 16:45:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KGgqGgVd
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EEB3D1F00A12;
	Mon,  7 Dec 2026 16:45:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796661940;
	bh=hek1smEyb3P8vPjl29hbc+fSkGb9gxg+pUx6sKp5I4U=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=KGgqGgVdNqpXoRheOU2HGgyouCGb1laHFRDqxRW4Y9G8Yra6rIJ+WingSHKv6nQ0P
	 vPo1YymD0OLxLHsZ4YZQkN59nnuoaciQSci76ha1ODSrmpG/5sXez32xBlMQzDjujc
	 2YmYhL9kpxV8asrOOUIow1zE5x3PY5V56EXuCX8tnUrkCT3VTo8vEOVskijJSTlOIu
	 GQm6QEK+wkh7YhAUdusBqUpeXDQWXtmHhObgf/3Yja4jVzSP00DQ8ybog8XbRi6IsQ
	 QxvJKDIZ99r3B8afV+TDj9+pTK+86eelRNWZyyMXQissYSxvpTN+Xuk0m/zM7B7aXP
	 lzfKBGrh3Ercg==
From: Konrad Dybcio <konradybcio@kernel.org>
Date: Mon, 07 Dec 2026 17:40:52 +0100
Subject: [PATCH RFT 15/19] pinctrl: tegra: Pass struct device * in clock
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
Message-Id: <20261207-topic-clk_chore_nulldev-v1-15-c6e928b44ea4@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796661650; l=1659;
 i=konrad.dybcio@oss.qualcomm.com; s=20230215; h=from:subject:message-id;
 bh=/he73KjKYd5rJspRebQgxus8iQISCbOZUVulVy20yMU=;
 b=j6nbLYE4eNBGm8uBdM3Mlt1k3shqbfJC0sGGhuGiG9Szv9i/fc5JdevROTaUEc4hAUbdWKf8Y
 f+0+r64tODVCGAeuAzjKfgS0Mlwviomq1TxteJNkNK7OzE+6MjEiWFn
X-Developer-Key: i=konrad.dybcio@oss.qualcomm.com; a=ed25519;
 pk=iclgkYvtl2w05SSXO5EjjSYlhFKsJ+5OSZBjOkQuEms=

From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Clock registration functions allow the clocks to be associated with
their provider, e.g. to track their runtime PM state. Pass the nearby
struct device ptr to enable that.

Signed-off-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
---
 drivers/pinctrl/tegra/pinctrl-tegra20.c | 13 +++++++------
 1 file changed, 7 insertions(+), 6 deletions(-)

diff --git a/drivers/pinctrl/tegra/pinctrl-tegra20.c b/drivers/pinctrl/tegra/pinctrl-tegra20.c
index 1a1758fd7def..da66c0de8c82 100644
--- a/drivers/pinctrl/tegra/pinctrl-tegra20.c
+++ b/drivers/pinctrl/tegra/pinctrl-tegra20.c
@@ -2237,15 +2237,16 @@ static const char * const csus_parents[] = {
 static void tegra20_pinctrl_register_clock_muxes(struct platform_device *pdev)
 {
 	struct tegra_pmx *pmx = platform_get_drvdata(pdev);
+	struct device *dev = &pdev->dev;
 
-	clk_register_mux(NULL, "cdev1_mux", cdev1_parents, 4, 0,
-			 pmx->regs[1] + 0x8, 2, 2, CLK_MUX_READ_ONLY, NULL);
+	devm_clk_hw_register_mux(dev, "cdev1_mux", cdev1_parents, 4, 0,
+				 pmx->regs[1] + 0x8, 2, 2, CLK_MUX_READ_ONLY, NULL);
 
-	clk_register_mux(NULL, "cdev2_mux", cdev2_parents, 4, 0,
-			 pmx->regs[1] + 0x8, 4, 2, CLK_MUX_READ_ONLY, NULL);
+	devm_clk_hw_register_mux(dev, "cdev2_mux", cdev2_parents, 4, 0,
+				 pmx->regs[1] + 0x8, 4, 2, CLK_MUX_READ_ONLY, NULL);
 
-	clk_register_mux(NULL, "csus_mux", csus_parents, 4, 0,
-			 pmx->regs[1] + 0x8, 6, 2, CLK_MUX_READ_ONLY, NULL);
+	devm_clk_hw_register_mux(dev, "csus_mux", csus_parents, 4, 0,
+				 pmx->regs[1] + 0x8, 6, 2, CLK_MUX_READ_ONLY, NULL);
 }
 
 static int tegra20_pinctrl_probe(struct platform_device *pdev)

-- 
2.56.1

