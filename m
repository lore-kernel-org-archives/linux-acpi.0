Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796661884;
	b=SIpl7UQoHSJbWqT/elQZVY9B2SfhQ16rMQmyKt1ffIuH7VpLnkdE4I6QuHCYYomMUEmr
	 +EPpFnt8brduELsGMoMvIRjbUg0pFZfArx63xsln6vsOHvkJozCx6K1z9F0cpPr2Qj35g
	 cJIQxntU2yc05VZzfp5M2JSqQudEDgeg6TIiaSiON17cjUvtVz95Q5T/XMVJFvPwtrwlv
	 eycAkylNv78vJAmWO1fVO5OdcH4s1znKttKWGQsSfFtHys33MZrTChjxS8LduvPRleDNU
	 hI0njwwlX4wyQv4xSeqTgNjcfVU09zBG1njWR+YaEppKD6wtv0c7kt3hyQA5+mnnYqQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796661884;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=4RuIrlaVHjMRijeGg/3YX5gJeF3/6EOPgcS1pz/00+A=;
	b=0FS3BQLkDhouEGeo9JzdMJi/uC1JKmcrbkoPsaCHc5CZ+CMheRIe5tJi4WsL8xns/jOi
	 U7qYT4zOGfG2wO6nnAAixIgyLXYFNcRylr8d71arEa7Ndu6tY/R5YLblDdD4WeBse/MiL
	 +426RySY/6GPY122WpE+diiL7S/05Tjsj0+FJzEaoTVRsMu+4VO0BFBQQGBFWTj6EGMWj
	 +d63DiI1WBQh8g1nLMEmTgrudfcgmRWhVsVPVKc4QrkmAYvSJnwcdnDMlulsY15/OfUeq
	 CqK/ownkGJaqVGypfnHW64OMOALaxBptlQmS8mOrwYFRybWyL96MPHz47OrFansrFKA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="KdN/D1CX";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 19282606A31F;
	Mon,  7 Dec 2026 16:44:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KdN/D1CX
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 19E231F0093B;
	Mon,  7 Dec 2026 16:44:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796661883;
	bh=4RuIrlaVHjMRijeGg/3YX5gJeF3/6EOPgcS1pz/00+A=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=KdN/D1CXcX8uEMkKb4l+HNRKpPaHAg+AmNbG8jchZYjJgOE9o6SkM2SCjlAxITBI7
	 tIMwUQrG0ewcnloTqDe2UpvBKGTPUuK6sJXLfs4k6pmR8ca43YUXkpjN/rX4qaZJvX
	 vF7MnWUn9KiJb8yXhMnl1zjOBe/TGmfS8wIJl1SypwUhMyc9cG3DCgO5FBy0X8+7u6
	 oc0Hb88hb82XLNzcSG5oLa6R0+KlbqKPIxF9thdkZcGwEyZlZDxp1i44MPIzjDO/vA
	 bG0yRJDRJdauo/H9WyrB9tuFdrSJXpAH9MbXD7bkgbOx9IetDhZ0sVizHLMsAuiXxW
	 iEaB6HDS5slkg==
From: Konrad Dybcio <konradybcio@kernel.org>
Date: Mon, 07 Dec 2026 17:40:49 +0100
Subject: [PATCH RFT 12/19] media: mgb4: Pass struct device * in clock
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
Message-Id: <20261207-topic-clk_chore_nulldev-v1-12-c6e928b44ea4@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796661650; l=1011;
 i=konrad.dybcio@oss.qualcomm.com; s=20230215; h=from:subject:message-id;
 bh=QcG+3dGX/sCcRREnWLTrRJP1C2y1w9WQuMDf+TGNc0Y=;
 b=UtFArUBWOuuN31TbGT3MIICKoFcZN7rEgfEp6Qu/+uT2zsOykeI2JlF3zPDo4a9RXKo6aHOGX
 DxQO9fN29epCdeIODErGO5HnqCfHarLOL8JM61247m87Te4Db2m93XT
X-Developer-Key: i=konrad.dybcio@oss.qualcomm.com; a=ed25519;
 pk=iclgkYvtl2w05SSXO5EjjSYlhFKsJ+5OSZBjOkQuEms=

From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Clock registration functions allow the clocks to be associated with
their provider, e.g. to track their runtime PM state. Pass the nearby
struct device ptr to enable that.

Signed-off-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
---
 drivers/media/pci/mgb4/mgb4_core.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/media/pci/mgb4/mgb4_core.c b/drivers/media/pci/mgb4/mgb4_core.c
index d33d1e047301..5496da489397 100644
--- a/drivers/media/pci/mgb4/mgb4_core.c
+++ b/drivers/media/pci/mgb4/mgb4_core.c
@@ -303,7 +303,7 @@ static int init_i2c(struct mgb4_dev *mgbdev)
 
 	/* create dummy clock required by the xiic-i2c adapter */
 	snprintf(clk_name, sizeof(clk_name), "xiic-i2c.%d", id);
-	mgbdev->i2c_clk = clk_hw_register_fixed_rate(NULL, clk_name, NULL,
+	mgbdev->i2c_clk = clk_hw_register_fixed_rate(dev, clk_name, NULL,
 						     0, MGB4_HW_FREQ);
 	if (IS_ERR(mgbdev->i2c_clk)) {
 		dev_err(dev, "failed to register I2C clock\n");

-- 
2.56.1

