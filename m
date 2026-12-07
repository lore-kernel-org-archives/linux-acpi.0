Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796661832;
	b=xhewJxGv93uNn7BNzLgZxcqi+4LyvsnLQUfiuy2gxfE5ihqL4XZ0zhiMucVmk++VR0Qb
	 Z8WD1jvjpZFXsp8oB859pgdOftL6tK841KWyQhwPYRVrbweJ2W8sPqJodCGl4mCcnP+Nw
	 9hiUxDbtn3+1K8WvrBbkGU8SDSqVsGP8Y3k2vq3YxMMy+CgPHVI1i9/vCtEud8Dw/H81A
	 tYTQlIV6EALb5Cu1Bg6A6YslLhFY5+U4Y3lsV5re4ENkCbmSDGE6O6gy71rA5LSy4zeti
	 VFvqN06UCjCZvBISYY/2FDzKqvMA8oaiEQYAcJOI7NqUfTStuse3rY0YP1FHwmKrq5w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796661832;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=mX8NmCKCQWUvnC2h6fisg51Mthf/7Ik9HBHEEoeEpmg=;
	b=02alzyUNOz0gnJSRncaZG0SQM14ltPGLJRQxsohD70Uc8N5tSD9XB6hkIP8WgLety7xQ
	 ZBV0jzyCkxGZjICziynU1jN/J1ME9RZUd3JnpSeaNzsZ4UVEQDYR7iYk9FpOYrJnwMk/y
	 nHBB5YPN6nUFygAvNjZPeWk4CoLDH6ZP1ihE8oehaQzmicsSef/j3gLyg60m+CJMsg/je
	 P3pGFWCeOc/PUjVUr8D6pN9JXlnO9pe1ck+cVQoP5md4p0g9LLiRm4gI2uEs5swnQwOph
	 tFGJsT0e1yJwSihYqlql3TuaylsRKUaZEW1n0plF9mAwnU6HrjVa/46+Qg8CjriaA0Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mfGuDNej;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2D4AC606A31D;
	Mon,  7 Dec 2026 16:43:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mfGuDNej
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3729F1F00936;
	Mon,  7 Dec 2026 16:43:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796661832;
	bh=mX8NmCKCQWUvnC2h6fisg51Mthf/7Ik9HBHEEoeEpmg=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=mfGuDNejFiKc6GnkHf0hRA6nDLgd7PEMbJGtoFB0WRS8EPoDHHQ8M66LhofLiPTr/
	 F1FpCGxg19SbP8sUOhKVVeVpqE7KyAyJ34w65B0wgrIFirfaJRZwQu71l05xFABc24
	 qZBnjGkLibMHpHbRTYpanflr8Hh3D4r7cDoaa+lF09kMWvxtkviWapRoxqSz8GpQSt
	 axOnfvVvjgV+hQZFYNnMYerXA9EIX5Ffs4xs4eBfgEdfZC9A9YvcEqMCs8bBhhPvfD
	 7msFf9sExgjk6AgzMAVNwypGAILv4Shapa/p7nPUuQEeBn5zt8V5fejj4vWsG9vA3x
	 BqyuwkGF+amJg==
From: Konrad Dybcio <konradybcio@kernel.org>
Date: Mon, 07 Dec 2026 17:40:46 +0100
Subject: [PATCH RFT 09/19] clk: visconti: Pass struct device * in clock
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
Message-Id: <20261207-topic-clk_chore_nulldev-v1-9-c6e928b44ea4@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796661650; l=1695;
 i=konrad.dybcio@oss.qualcomm.com; s=20230215; h=from:subject:message-id;
 bh=S2bF7yDNCDY5kevJZEVcqjl+IYrRuDDrADN5NyRmbbU=;
 b=dpXFn7Y8QOS5ZsYrXFSyXLzapEuNzVEx8C4kXEfxmwsjB+THuhDcYFqFAw1NBRz/+fKVdf2s7
 zciN+VczDjkD0kPSOAeBJm9fIO1zN/bVu8obegHIpyNuZKs8NI9Kw9l
X-Developer-Key: i=konrad.dybcio@oss.qualcomm.com; a=ed25519;
 pk=iclgkYvtl2w05SSXO5EjjSYlhFKsJ+5OSZBjOkQuEms=

From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Clock registration functions allow the clocks to be associated with
their provider, e.g. to track their runtime PM state. Pass the nearby
struct device ptr to enable that.

Signed-off-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
---
 drivers/clk/visconti/clkc-tmpv770x.c | 14 +++++++-------
 1 file changed, 7 insertions(+), 7 deletions(-)

diff --git a/drivers/clk/visconti/clkc-tmpv770x.c b/drivers/clk/visconti/clkc-tmpv770x.c
index 1e2e8d6437fe..a8a3e4e4b127 100644
--- a/drivers/clk/visconti/clkc-tmpv770x.c
+++ b/drivers/clk/visconti/clkc-tmpv770x.c
@@ -316,12 +316,12 @@ static int visconti_clk_probe(struct platform_device *pdev)
 
 	for (i = 0; i < (ARRAY_SIZE(fixed_clk_tables)); i++)
 		ctx->clk_data.hws[fixed_clk_tables[i].id] =
-			clk_hw_register_fixed_factor(NULL,
-						     fixed_clk_tables[i].name,
-						     fixed_clk_tables[i].parent,
-						     fixed_clk_tables[i].flag,
-						     fixed_clk_tables[i].mult,
-						     fixed_clk_tables[i].div);
+			devm_clk_hw_register_fixed_factor(dev,
+							  fixed_clk_tables[i].name,
+							  fixed_clk_tables[i].parent,
+							  fixed_clk_tables[i].flag,
+							  fixed_clk_tables[i].mult,
+							  fixed_clk_tables[i].div);
 
 	ret = visconti_clk_register_gates(ctx, clk_gate_tables,
 				    ARRAY_SIZE(clk_gate_tables), clk_reset_data,
@@ -347,7 +347,7 @@ static int visconti_clk_probe(struct platform_device *pdev)
 		return ret;
 	}
 
-	return of_clk_add_hw_provider(np, of_clk_hw_onecell_get, &ctx->clk_data);
+	return devm_of_clk_add_hw_provider(dev, of_clk_hw_onecell_get, &ctx->clk_data);
 }
 
 static const struct of_device_id visconti_clk_ids[] = {

-- 
2.56.1

