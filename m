Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796661671;
	b=5TWHYIx0dHRkqfqq4NZ3TOEjJuQux2NhiXdGjL2PkAECrAV++qf6BP4qU5yQt27DA25C
	 9wCXOsLeVdB7a8ucYErNoPKs/ppCubBzdnc2DEptdgIHRj1iLdbP7zgSAjhLV2WzdMiHo
	 IuzWMqS8ofsbmBE+cckRkZCecucEE7o0zCdsBsGziZ2w6YFdLvJNH96xtP3Ky3JWgAzu6
	 snThj7C6H0g9oQGM/x8fbhuW4/1y8vBuPm7zOdvMXbQFlZyGEPIuvUyg+TSXN6lBa0owb
	 rF+VrBeYrD+ZglVqi3FITqke4MFS7x6lzEZ633p9dlBYtr2L4G2gh15Oc8p+bQI04fA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796661671;
	h=Received:DKIM-Signature:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=2BHA4eD2mm+3xM6GRsCh2Em4Apk6oVvwq/eW2OXb5Kw=;
	b=O5WzMNzWw2A7I2luO5zNmC+PsJ41VJf/cbrjpRPqmaC8nu0qOWEIO9jUblBTMdIHVCIV
	 lEUWfX+iWU5BGlsfusvm7HjIeAA3YvNNig0t4/YofreatdkCNXZL9uTqQY2Vp+QSZTZ1x
	 AmWrE/WPypu1nHx2OQg4A2+FbleemUDYKTY36NUDw7iGCH4q3M2nbDC/QyuQDL60oWeT+
	 5i8UeKivfMLYgIpxKgbsE3omjTJ5d0+sCcI2elbvbE3sWjXQyyQ61cC4uGmcrYnFR+XP8
	 g0G+6DihLQH+XJr0bTzQathGDjdK2dyJESKXFFpYrbPOjE7Ra96Ta97e80Wd3jtnorw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FGqDdnJ7;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F2637606A31D;
	Mon,  7 Dec 2026 16:41:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FGqDdnJ7
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 525941F00936;
	Mon,  7 Dec 2026 16:40:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796661670;
	bh=2BHA4eD2mm+3xM6GRsCh2Em4Apk6oVvwq/eW2OXb5Kw=;
	h=From:Subject:Date:To:Cc;
	b=FGqDdnJ7tboZqj/ptFuzGCqGLVfAm6gcshCFn86UrXUd5De8J5gsfNixlR7eOnH7w
	 NTiF6SVwYdU0hsjAZr59wjbtldmIG6UDp/3ED3v6SX8pRGiXsiZ7IiMg2ECLFdKo5+
	 qUwvx/QZDS/exuxe9pqxqHNkhPGOEKuVwY82a4sZRuynaaKk60n8K9uY3M5qpWqJ5D
	 5A3FMR1Mos6fI5VctRG6vij26njkSCXiYU3imnah9aOCWdys+3couooKSPqdXfAJJx
	 ymTdSN79CmU3s5CHydmBIJK6wTqEhZWFC6nXnr5AQ+9ofHjspCoyKYU49T58dRmFDo
	 yev+iq3De4ROg==
From: Konrad Dybcio <konradybcio@kernel.org>
Subject: [RFT PATCH 00/19] Associate some clocks with a device
Date: Mon, 07 Dec 2026 17:40:37 +0100
Message-Id: <20261207-topic-clk_chore_nulldev-v1-0-c6e928b44ea4@oss.qualcomm.com>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMQQqDMBBA0avIrBswY9Xaq5QidRx1akgkUSmId
 2/U5Vv8v0FgLxzgmWzgeZUgzkboWwI0fGzPStpowBQLjWmpZjcJKTJjTYPzXNvFmJZXVXUlYpN
 lj/yuIdaT505+5/n1vhyW5ss0HzvY9z8EJH/6ewAAAA==
X-Change-ID: 20261207-topic-clk_chore_nulldev-9f722b338541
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796661650; l=5134;
 i=konrad.dybcio@oss.qualcomm.com; s=20230215; h=from:subject:message-id;
 bh=gK9z+tDwgaNFrQL0bsHjmn7ckJVX8meHspFzB8sHyuU=;
 b=eJidIXuoAdIdthauNP3X9QgcqDCcUyxN392kgWCN6UfBEImtHnZcyfjHoqKlDonhqG0QyBSFJ
 XlD2gZrzBHqDKA+Mk5oyCnDy8kYv5JgAqGj0GseIm/Xtpou9372R4Ql
X-Developer-Key: i=konrad.dybcio@oss.qualcomm.com; a=ed25519;
 pk=iclgkYvtl2w05SSXO5EjjSYlhFKsJ+5OSZBjOkQuEms=

Ideally, all clocks within the CCF would be associated with a device.
I asked an LLM to scout the tree and find any low-hanging fruits and
massaged the output a little.

Quite obviously not tested on HW, I expect sashiko to have some
concerns..

Signed-off-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
---
Konrad Dybcio (19):
      ACPI: LPSS: Pass struct device * in clock registration
      clk: aspeed: Pass struct device * in clock registration
      clk: bm1880: Pass struct device * in clock registration
      clk: gemini: Pass struct device * in clock registration
      clk: mediatek: Pass struct device * in clock registration
      clk: milbeaut: Pass struct device * in clock registration
      clk: mmp: Pass struct device * in clock registration
      clk: mvebu: Pass struct device * in clock registration
      clk: visconti: Pass struct device * in clock registration
      clk: x86: Pass struct device * in clock registration
      clk: imx: Pass struct device * in clock registration
      media: mgb4: Pass struct device * in clock registration
      mfd: intel-lpss: Pass struct device * in clock registration
      net: txgbe: Pass struct device * in clock registration
      pinctrl: tegra: Pass struct device * in clock registration
      clk: renesas: Pass struct device * in clock registration
      clk: samsung: Pass struct device * in clock registration
      soc: tegra: Pass struct device * in clock registration
      soc: ti: Pass struct device * in clock registration

 drivers/acpi/x86/lpss.c                        |  8 +--
 drivers/clk/aspeed/clk-aspeed.c                | 16 +++---
 drivers/clk/aspeed/clk-aspeed.h                |  4 +-
 drivers/clk/clk-bm1880.c                       | 72 ++++++++++++++------------
 drivers/clk/clk-gemini.c                       | 19 +++----
 drivers/clk/clk-milbeaut.c                     | 27 +++++-----
 drivers/clk/imx/clk-composite-93.c             | 10 ++--
 drivers/clk/imx/clk-frac-pll.c                 |  7 ++-
 drivers/clk/imx/clk-fracn-gppll.c              | 18 +++----
 drivers/clk/imx/clk-imx8mm.c                   | 24 ++++++---
 drivers/clk/imx/clk-imx8mn.c                   | 24 ++++++---
 drivers/clk/imx/clk-imx8mp.c                   | 30 +++++++----
 drivers/clk/imx/clk-imx8mq.c                   | 28 ++++++----
 drivers/clk/imx/clk-imx8qxp.c                  | 21 +++++---
 drivers/clk/imx/clk-imx93.c                    | 12 +++--
 drivers/clk/imx/clk-scu.c                      |  8 +--
 drivers/clk/imx/clk-scu.h                      | 27 +++++-----
 drivers/clk/imx/clk-sscg-pll.c                 |  4 +-
 drivers/clk/imx/clk.h                          | 20 +++----
 drivers/clk/mediatek/clk-apmixed.c             |  7 +--
 drivers/clk/mediatek/clk-mt6765.c              |  4 +-
 drivers/clk/mediatek/clk-mt6795-apmixedsys.c   |  2 +-
 drivers/clk/mediatek/clk-mt7629.c              |  4 +-
 drivers/clk/mediatek/clk-mt8173-apmixedsys.c   |  2 +-
 drivers/clk/mediatek/clk-mt8188-topckgen.c     |  4 +-
 drivers/clk/mediatek/clk-mt8195-topckgen.c     |  4 +-
 drivers/clk/mediatek/clk-mt8196-vlpckgen.c     |  2 +-
 drivers/clk/mediatek/clk-mtk.c                 | 14 ++---
 drivers/clk/mediatek/clk-mtk.h                 | 11 ++--
 drivers/clk/mmp/clk-apbc.c                     |  6 +--
 drivers/clk/mmp/clk-pxa1908-apbc.c             | 11 ++--
 drivers/clk/mmp/clk-pxa1908-apmu.c             | 11 ++--
 drivers/clk/mmp/clk.h                          |  2 +-
 drivers/clk/mvebu/ap806-system-controller.c    |  4 +-
 drivers/clk/mvebu/armada-37xx-tbg.c            |  2 +-
 drivers/clk/mvebu/armada-37xx-xtal.c           | 10 +---
 drivers/clk/mvebu/cp110-system-controller.c    | 21 ++++----
 drivers/clk/renesas/r7s9210-cpg-mssr.c         |  2 +-
 drivers/clk/renesas/r8a77970-cpg-mssr.c        |  2 +-
 drivers/clk/renesas/r9a06g032-clocks.c         | 12 +++--
 drivers/clk/renesas/rcar-gen2-cpg.c            |  4 +-
 drivers/clk/renesas/rcar-gen3-cpg.c            |  4 +-
 drivers/clk/renesas/rcar-gen4-cpg.c            |  4 +-
 drivers/clk/renesas/renesas-cpg-mssr.c         |  6 +--
 drivers/clk/samsung/clk-cpu.c                  |  2 +-
 drivers/clk/samsung/clk-exynos-clkout.c        |  2 +-
 drivers/clk/samsung/clk-s5pv210-audss.c        | 45 ++++++++--------
 drivers/clk/visconti/clkc-tmpv770x.c           | 14 ++---
 drivers/clk/x86/clk-cgu.c                      | 12 ++---
 drivers/clk/x86/clk-fch.c                      | 21 ++++----
 drivers/media/pci/mgb4/mgb4_core.c             |  2 +-
 drivers/mfd/intel-lpss.c                       | 11 ++--
 drivers/net/ethernet/wangxun/txgbe/txgbe_phy.c |  2 +-
 drivers/pinctrl/tegra/pinctrl-tegra20.c        | 13 ++---
 drivers/soc/tegra/pmc.c                        |  4 +-
 drivers/soc/ti/pruss.c                         |  2 +-
 56 files changed, 366 insertions(+), 298 deletions(-)
---
base-commit: 29beb21c21ada7207692b2d69fc58dcd15dab6e9
change-id: 20261207-topic-clk_chore_nulldev-9f722b338541

Best regards,
--  
Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

