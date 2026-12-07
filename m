Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796661921;
	b=jIRBZ1QHJvokadj6SAeBgl8wSpGbXCufM6jyb9P3quv4pmHaSkyCPnHTdSz1VfX7/7Wg
	 p9lI0vCKb7FrIA6iV8CpcK4Ftcls33QGpNbt0Mg5tbrWV4u/OyDVvHh0v9q+0hGuTujA2
	 8cRNRlJZGyCHAMK9ELqGk/h9giw8Wb5dw9GNNukAqrpR7MMPbybGU7REB4HF5udmTx9rs
	 MMf4F6Ggv1Bn5pArHV2OjbcmLt/0IGLBX/WFSRN3ee8HClDjzdWRVRwGWXyh3Zl5RCKOr
	 mJMBzokP2/wIDspso3GE3m2Bhu0Zz2wAN2oJRPXMVTAiC4SwEv+WYEZfpwZ1pSm9CSw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796661921;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=1etGboXRQS3b8+6ENmKuN4q4ruTnCY+ewh6RkG2i5DQ=;
	b=RDbiV7ICt2fHBWOxOU/Fcztq8iwhn4IuCBCF1PjSsXQHZkqWOk7LIddr+I9/SFfLNmjm
	 dMuBSfNrAQosFQn/wpHQ6uCbuI2qcUZs0ShQiDSTp2zUQpiOS5D3MWkz7QMCtBh63+0SE
	 wlxzQ/upkkm/s/sKUb0OkcK4OduG7+8m7YBvjrxNQJC/v3QPsVS66Ashy9dYYwu5ASk36
	 Ied5st2umvk58c8iSh6cTrieLUKdGeMHZQdC0csqKJA5t3vMDqh7ZKVcugHeGYYYdcIvX
	 sPzifAl0GAlzIovCn2hx4KrZwJhgrjt3Gm642VO0Jkcx+6YkWkJ5dh5bvSq7dxqsh6Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EBjnnvEj;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8C437606A31F;
	Mon,  7 Dec 2026 16:45:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EBjnnvEj
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A42111F00A12;
	Mon,  7 Dec 2026 16:45:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796661921;
	bh=1etGboXRQS3b8+6ENmKuN4q4ruTnCY+ewh6RkG2i5DQ=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=EBjnnvEjKbI8Hbz2fE01vzSkf4ONlaqHfKIJWRm6INH7zIrOlCCSryr8zdLnIFjs4
	 MNtLiXuqWLKAyx7xrWTeDJBvVBEA7Ca4Oz8HSjeFkGjt5zS/HgIrUJCFWDo/tAR2AE
	 UXQ91H+Zkl8f6YEDZr2BDMpxK+VhraHMGp6neCqk94IojZnkwvlizCeNHFR+wEDBhl
	 vQlZL/ZUb+8SJTJ3oQm7MAqy+XJ3tvRicv++yjC9QS5/FIbAM/aTXTluAPJMYc6RAo
	 b/RUIgWZdG1gxRe50OA/l2+LqFF0uTi0jCYdumyjyIHEsrFQfdlOretyFqTmVSb4uY
	 E1x/IY6JRXR1A==
From: Konrad Dybcio <konradybcio@kernel.org>
Date: Mon, 07 Dec 2026 17:40:51 +0100
Subject: [PATCH RFT 14/19] net: txgbe: Pass struct device * in clock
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
Message-Id: <20261207-topic-clk_chore_nulldev-v1-14-c6e928b44ea4@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796661650; l=981;
 i=konrad.dybcio@oss.qualcomm.com; s=20230215; h=from:subject:message-id;
 bh=gfLO0XQSlaiCa3sCSfRLbVJnrQlzkD75FD0HgcyqpIQ=;
 b=6rFwK0rwQ0RyzyKvmHXYe5LAJ6CslEZhQiRiyjZVNLe7ep58B7cidonIRFI+gP5LqfG+ap7PR
 BFtuWfghqQUB7/2RUbI3f4NHes/Uq7M4xXs67kPEqKFNBem9DkLzrwA
X-Developer-Key: i=konrad.dybcio@oss.qualcomm.com; a=ed25519;
 pk=iclgkYvtl2w05SSXO5EjjSYlhFKsJ+5OSZBjOkQuEms=

From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Clock registration functions allow the clocks to be associated with
their provider, e.g. to track their runtime PM state. Pass the nearby
struct device ptr to enable that.

Signed-off-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
---
 drivers/net/ethernet/wangxun/txgbe/txgbe_phy.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/net/ethernet/wangxun/txgbe/txgbe_phy.c b/drivers/net/ethernet/wangxun/txgbe/txgbe_phy.c
index f40ee2935e6b..e149a1d824a2 100644
--- a/drivers/net/ethernet/wangxun/txgbe/txgbe_phy.c
+++ b/drivers/net/ethernet/wangxun/txgbe/txgbe_phy.c
@@ -428,7 +428,7 @@ static int txgbe_clock_register(struct txgbe *txgbe)
 	snprintf(clk_name, sizeof(clk_name), "i2c_designware.%d",
 		 pci_dev_id(pdev));
 
-	clk = clk_register_fixed_rate(NULL, clk_name, NULL, 0, 156250000);
+	clk = clk_register_fixed_rate(&pdev->dev, clk_name, NULL, 0, 156250000);
 	if (IS_ERR(clk))
 		return PTR_ERR(clk);
 

-- 
2.56.1

