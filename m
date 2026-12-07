Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796662010;
	b=lrVvFrElggsa1YnRBLUZZBuHORh+jATzFgNeTE+VF7FAtA48z6PvdFC+ywXCqfrvHHvh
	 k3mGhGjWpFSnuldkt7PFIFO8MJEGgsMGyp8DEHZoQlwmZ+oNBNI0S4EenDVauSrXSr73A
	 BusZtgpAs1oHLx0nFr6ovfoePdR2Kn8GKcIEf1gJbnyANSx+Xc870ZzxLDfNxjKFIW67h
	 icmf/4mnbaWp7Lwaj4iod/uWldERWwCI/4GHp21JUvBKxsj1kF4rSQ9pM33Z7v7yG/6sC
	 d4KpBUUTDVnVOeD/ksfPcemJZDgpe1Dwf7HP9+crrm3s6Z4kKjE/RtwiVZBCaGB2R9A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796662010;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=h2IdmB3yQ2J3DhWjdbuBcrdkWR3g4C1xG1aZiwBrWk8=;
	b=PA9k4L6egY0hCBDL+eL6fvLaa9bElaHpvrQ/VEiAFo86y2tusltCTk7dMYpsJWo/YLGM
	 UTYSmzyYc0ROYKb7elho2GaXN8YNSU9fZhkNx6Q/6LyR7eUmDRlSM0B5U8rLvePUc4MuR
	 u/6qVLOYSu/G59BWxjodIVzRZl7PzYBjkF/r+aBogC2kytb/8RCRBxijenlWx/Hi5NZRz
	 763qCnLniLj3Lp25BaRXuzMQbkpq+fxYGEX0UAeNzUKCRixZO4weVmSQks42uzb2lWd1q
	 dO24wdwdAFWawEEUtGfwBkRV3QJ55OKBOZ1kCcx0P0a0DC/lun8uRHEoKQixdvd1eDg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QK+AFJ2J;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 48E2C606A31F;
	Mon,  7 Dec 2026 16:46:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QK+AFJ2J
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 69F441F00936;
	Mon,  7 Dec 2026 16:46:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796662009;
	bh=h2IdmB3yQ2J3DhWjdbuBcrdkWR3g4C1xG1aZiwBrWk8=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=QK+AFJ2JNlUm8Dc/kl6T0XWDtodu5ceUzo8z6NqSwDEbdEExS5j/gDQwlGOOvKT/D
	 +Hkc04C4M6v8PbQw5zZe8zKspnz3o36gDbvU3Jb8CS5JCbuUhmGaciNpRQoW65NEdY
	 n/Er4lQAHAub98Q4GYNNFshD/vUYWjtxOyMygc8ltsbgVSKLZOvg87g5lSYKLoj6dQ
	 Te7L9fRiI998xMf8OGROoid7YfrQhYuOOV78MoVVCj/K+xxwIB8DbPGAB8quBM3AYQ
	 F7cjsTjkRt03gDfMn9CJiikrChUlPVoGOz97OUC5wTv/Vna3As1g3qgJBM+FyXr6G4
	 GWfvW47vnij8g==
From: Konrad Dybcio <konradybcio@kernel.org>
Date: Mon, 07 Dec 2026 17:40:56 +0100
Subject: [PATCH RFT 19/19] soc: ti: Pass struct device * in clock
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
Message-Id: <20261207-topic-clk_chore_nulldev-v1-19-c6e928b44ea4@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796661650; l=871;
 i=konrad.dybcio@oss.qualcomm.com; s=20230215; h=from:subject:message-id;
 bh=XZwJOm9v189PEW+NqY03Do8gJzOFSZzcbWDpjz1VKwo=;
 b=EkY2n7Sr5J6LSf2Lwl1Z34+7Dd6J8k185v6IDD9NS8Za4JW7qLDReuqO9W6kSl3iN7lOL1FQy
 Nv+3qd/QCcrBxe3JKRYSruIMcyr0sOmGiVz6eR85pTx+uzgc0HYhxnn
X-Developer-Key: i=konrad.dybcio@oss.qualcomm.com; a=ed25519;
 pk=iclgkYvtl2w05SSXO5EjjSYlhFKsJ+5OSZBjOkQuEms=

From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Clock registration functions allow the clocks to be associated with
their provider, e.g. to track their runtime PM state. Pass the nearby
struct device ptr to enable that.

Signed-off-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
---
 drivers/soc/ti/pruss.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/soc/ti/pruss.c b/drivers/soc/ti/pruss.c
index 7a72bb4dacdb..2dfb4a4bc754 100644
--- a/drivers/soc/ti/pruss.c
+++ b/drivers/soc/ti/pruss.c
@@ -346,7 +346,7 @@ static int pruss_clk_mux_setup(struct pruss *pruss, struct clk *clk_mux,
 
 	reg = pruss->cfg_base + reg_offset;
 
-	clk_mux = clk_register_mux(NULL, clk_mux_name, parent_names,
+	clk_mux = clk_register_mux(dev, clk_mux_name, parent_names,
 				   num_parents, 0, reg, 0, 1, 0, NULL);
 	if (IS_ERR(clk_mux)) {
 		ret = PTR_ERR(clk_mux);

-- 
2.56.1

