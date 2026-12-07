Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796661904;
	b=Wa/xEtKSyEWNNypqDutlu5O69nEVJfyMop0X3FyMHxmF0xXNfAoJPrFGo/ur63G/RM4s
	 OsfUGoKO2JGvJFvSA0vli3aPU7jBcjHse+pZReokQ8CVhuscCdH7MKK7GVGfJ7ICR7qYd
	 tYT6G9qDqtMb+spwibfG9PkwIuLTGJBLMvxlmFj4UiaV3VjqzjUt/tFacTktMOZS59cTL
	 Xq04vbLnUobbkKo66mwE/MZ+/gsRannKU2YUXEXFvYCVd+4jY9pNLzjKTCR+NtY67ntYV
	 ZQP78IaQOdvHzkVgjOmgkh1+EY0hWr27hmBvC6cCWTNgzRjRh9Ah1I4QSip1BtShnBQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796661904;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=W3cGyOJ/sIg35dx7CtDKXyD/wJYzPwC0I449buKYT70=;
	b=Ci1fsqZX8/s7sneeynDWe7v+Md5I5Zp7z+q+6C5Mg2nWUWRMgOoM7xiuSA2C3eQa7IS3
	 9L+XGykKmhctuyfsShlpzMt4d3LLfnMrz2isAsjLKLBEnr7qmTlbDG0V7AZDrPSpBNI82
	 OxSwCAwEzFf7OncOrZtAEx4DmcW02OrATg06vVjgSoJVq4D2fB8vxP/38lQyY/AhE2n9S
	 qowuYVlTpPITCo68VN02BXut3Bdop2qAJQnx3QSaePvlb79uI8nEnbYAZO9LceF6IHc3S
	 y8SW3k+JFS1d84fFE+GqQIom/k3+HFtMN5DOdvqRF00RjHnMGIcv0Z1o0Jh202L/AxA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="BX/xcS8V";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4B7AC606A321;
	Mon,  7 Dec 2026 16:45:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BX/xcS8V
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 927601F00A13;
	Mon,  7 Dec 2026 16:44:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796661904;
	bh=W3cGyOJ/sIg35dx7CtDKXyD/wJYzPwC0I449buKYT70=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=BX/xcS8V4Zn878cClJWXxpX6d39vyOIihWf4Dsc+vfZ4mcCTd+C5SlLB7KaCZE+9b
	 9Gee/ul9CNnMEoQFrkRULEcbilHArrMOfVZ0U6Cq79uXyiKDw9fxJDioeijFRG8wlV
	 i+4c4tb1WlGhxlZFbmhgDOV48NVLP88TC80nLoBVT+IdeDikETzK52gBxoiRwkP2+L
	 Ten8i10XkMtoicb1+VRa+68a+p5KSG90jef8fSkbLCAS82K26xi7+P4n91huXRpl1t
	 JqmNuNgzsB4/P+Z6GX6cmEJY0gLOQgsrn7+GgE+j7Ug5qS7H/erYLzqO/+Kqu1xeA/
	 2x3efgfahfDZg==
From: Konrad Dybcio <konradybcio@kernel.org>
Date: Mon, 07 Dec 2026 17:40:50 +0100
Subject: [PATCH RFT 13/19] mfd: intel-lpss: Pass struct device * in clock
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
Message-Id: <20261207-topic-clk_chore_nulldev-v1-13-c6e928b44ea4@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796661650; l=2011;
 i=konrad.dybcio@oss.qualcomm.com; s=20230215; h=from:subject:message-id;
 bh=7MCziM9hTG8WiezvRg45TOjQSwE3b5UEuSpUivuBY1E=;
 b=EwSigsvyBcZvxEDbUjp1HtVwjR841CAXHfrpWtzdMZIkVa25Ep9rEkm0Mah7WCasqauRXoRiH
 y5KXDXhJnwVBriMsMYtBGBDGmrUklbKKB90RT8Bc9g0kEsEapgUUKtJ
X-Developer-Key: i=konrad.dybcio@oss.qualcomm.com; a=ed25519;
 pk=iclgkYvtl2w05SSXO5EjjSYlhFKsJ+5OSZBjOkQuEms=

From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Clock registration functions allow the clocks to be associated with
their provider, e.g. to track their runtime PM state. Pass the nearby
struct device ptr to enable that.

Signed-off-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
---
 drivers/mfd/intel-lpss.c | 11 ++++++-----
 1 file changed, 6 insertions(+), 5 deletions(-)

diff --git a/drivers/mfd/intel-lpss.c b/drivers/mfd/intel-lpss.c
index 4e5fd6302c39..29dca4a4c26a 100644
--- a/drivers/mfd/intel-lpss.c
+++ b/drivers/mfd/intel-lpss.c
@@ -296,14 +296,15 @@ static int intel_lpss_register_clock_divider(struct intel_lpss *lpss,
 	int ret;
 
 	snprintf(name, sizeof(name), "%s-enable", devname);
-	tmp = clk_register_gate(NULL, name, __clk_get_name(tmp), 0,
+	tmp = clk_register_gate(lpss->dev, name, __clk_get_name(tmp), 0,
 				lpss->priv, 0, 0, NULL);
 	if (IS_ERR(tmp))
 		return PTR_ERR(tmp);
 
 	snprintf(name, sizeof(name), "%s-div", devname);
-	tmp = clk_register_fractional_divider(NULL, name, __clk_get_name(tmp),
-					      0, lpss->priv, 1, 15, 16, 15,
+	tmp = clk_register_fractional_divider(lpss->dev, name,
+					      __clk_get_name(tmp), 0,
+					      lpss->priv, 1, 15, 16, 15,
 					      CLK_FRAC_DIVIDER_POWER_OF_TWO_PS,
 					      NULL);
 	if (IS_ERR(tmp))
@@ -317,7 +318,7 @@ static int intel_lpss_register_clock_divider(struct intel_lpss *lpss,
 	}
 
 	snprintf(name, sizeof(name), "%s-update", devname);
-	tmp = clk_register_gate(NULL, name, __clk_get_name(tmp),
+	tmp = clk_register_gate(lpss->dev, name, __clk_get_name(tmp),
 				CLK_SET_RATE_PARENT, lpss->priv, 31, 0, NULL);
 	if (IS_ERR(tmp))
 		return PTR_ERR(tmp);
@@ -337,7 +338,7 @@ static int intel_lpss_register_clock(struct intel_lpss *lpss)
 		return 0;
 
 	/* Root clock */
-	clk = clk_register_fixed_rate(NULL, dev_name(lpss->dev), NULL, 0,
+	clk = clk_register_fixed_rate(lpss->dev, dev_name(lpss->dev), NULL, 0,
 				      lpss->info->clk_rate);
 	if (IS_ERR(clk))
 		return PTR_ERR(clk);

-- 
2.56.1

