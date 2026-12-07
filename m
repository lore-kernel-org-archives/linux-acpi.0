Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.13
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796662302;
	b=cyvXirc83UrBgINTrmG2uAOgM2+tjPVh/tU9FAf+5LwpS1a1rG5y72V09tP9tzD5gaTi
	 zwrUPwQdIHpO+fkDqzcNll+OPXRHYWtR3kjOaak4F89AgZc0QnkoOPtqsP3a8h9RpDnmK
	 /Du/euZKhHcGD489DV0YHdBG2WPy9ZUbAUmj7X+vxY0UCj/v5tBKusMzuGAsHILmtiWZW
	 Q4f+RNxQU8GKwzUHZL2GMX7B93tvrJRw45Z2hpeDa2WW80JvJBhgBXva0dp4w+SPIisGj
	 3siwp+M4uEcXEp2jEpN5KFvfzvgtMHRySYfp2zyfmvG1ApDEckhEbzIsRqEhSoIc+jA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796662302;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:Organization;
	bh=aJF/bxtjVQKgoNXAzN88ZN1+Jgv+SNvSwNKjOr7tj4M=;
	b=HyoeWtRMfY1g0AFzVJwDVxlez5GJyIc/o0R/ot2+R2ANvdNmtPV9rQ0d17hDrvSibBdy
	 45G3dSUeGvWh/ql23Tn6hRB5a5y9/ceyoj63y5MjDBhgUH/PkXz+eA6XkG9H28R0SNsxA
	 Gfwnmg17ClkXZ4IRdCwQ2FNC3QTXfazHNZ8w9HHM2ldplY3OkRVulHCl/CG/JJglEte64
	 tPxjLSoJki+6DO9WVg8cZAHCcso+lKxvifHFjU3cvufVP2vnls7RJaq2TMenk6A5isb3l
	 igikZ4rtJoNcKjxrw7xaWEPvmVBNFS3SCHeuE1Whr/M3Gg19TtQ4pVkyIVTgyJof2Eg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=j+6XGXgx;
	arc=none smtp.remote-ip=198.175.65.13
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.13])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 670CF606A31F;
	Mon,  7 Dec 2026 16:51:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 670CF606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=j+6XGXgx
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796662303; x=1828198303;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=aJF/bxtjVQKgoNXAzN88ZN1+Jgv+SNvSwNKjOr7tj4M=;
  b=j+6XGXgxP3FCbE/gQuahr/wJmhdgaP+f0EiUNsWNLLqJSWfOpYheynVu
   fUtEfi0zORtLyhlher5zlOtS7UcYimVvAhYX4Z1FhgUAhxyS5fTWPKk3R
   HeGfOxE/fV28E96mbhSREta73PXOwBF0K6R5HZgxLva7DU8n75uZ9GMgL
   2470xgDMonL1TK9hZvr9ot9p6KxywwuOngiLxPY+OVvBZJ8chYDHX4een
   CwrfFidXpBds3TpdwhaLnKIVFdycu6pDxjOhWJEHrQC5/GVLeJw4V4TTm
   8VhFHkUsW7tZhxXnXO37pRCiwlJoOEZ7QxpB6TzQN5zh8ojB4zecBfN5q
   w==;
X-CSE-ConnectionGUID: eaQgwG9pSW6bNVdjNP9hHw==
X-CSE-MsgGUID: T5Bbuhq9SoOicrTEs93C1w==
X-IronPort-AV: E=McAfee;i="6800,10657,11989"; a="5496487"
X-IronPort-AV: E=Sophos;i="6.29,84,1794902400"; 
   d="scan'208";a="5496487"
Received: from orviesa010.jf.intel.com ([10.64.159.150])
  by orvoesa105.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 07 Dec 2026 08:51:42 -0800
X-CSE-ConnectionGUID: qpMg1OyER6GnNYOLUAjjVw==
X-CSE-MsgGUID: XnUf4JO2QsWABDB+FIZ+tw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,84,1794902400"; 
   d="scan'208";a="6202041"
Received: from carterle-desk.ger.corp.intel.com (HELO localhost) ([10.245.245.251])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 07 Dec 2026 08:51:28 -0800
Date: Mon, 7 Dec 2026 18:51:25 +0200
From: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
To: Konrad Dybcio <konradybcio@kernel.org>,
	Daniel Golle <daniel@makrotopia.org>
Cc: "Rafael J. Wysocki" <rafael@kernel.org>, Len Brown <lenb@kernel.org>,
	Ryan Chen <ryan_chen@aspeedtech.com>, Joel Stanley <joel@jms.id.au>,
	Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	Andrew Jeffery <andrew@codeconstruct.com.au>,
	Billy Tsai <billy_tsai@aspeedtech.com>,
	Tan Siewert <tan.siewert@9elements.com>,
	Manivannan Sadhasivam <mani@kernel.org>,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	Matthias Brugger <matthias.bgg@gmail.com>,
	Taichi Sugaya <sugaya.taichi@socionext.com>,
	Takao Orito <orito.takao@socionext.com>,
	Duje =?utf-8?Q?Mihanovi=C4=87?= <duje@dujemihanovic.xyz>,
	Andrew Lunn <andrew@lunn.ch>,
	Gregory Clement <gregory.clement@bootlin.com>,
	Sebastian Hesselbarth <sebastian.hesselbarth@gmail.com>,
	Nobuhiro Iwamatsu <nobuhiro.iwamatsu.x90@mail.toshiba>,
	Abel Vesa <abelvesa@kernel.org>, Peng Fan <peng.fan@nxp.com>,
	Frank Li <Frank.Li@nxp.com>, Sascha Hauer <s.hauer@pengutronix.de>,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	Fabio Estevam <festevam@gmail.com>,
	Santosh Shilimkar <ssantosh@kernel.org>,
	Martin Tuma <martin.tuma@digiteqautomotive.com>,
	Mauro Carvalho Chehab <mchehab@kernel.org>,
	Lee Jones <lee@kernel.org>, Jiawen Wu <jiawenwu@trustnetic.com>,
	Mengyuan Lou <mengyuanlou@net-swift.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	Linus Walleij <linusw@kernel.org>,
	Thierry Reding <thierry.reding@kernel.org>,
	Jonathan Hunter <jonathanh@nvidia.com>,
	Geert Uytterhoeven <geert+renesas@glider.be>,
	Magnus Damm <magnus.damm@gmail.com>,
	Krzysztof Kozlowski <krzk@kernel.org>,
	Sylwester Nawrocki <s.nawrocki@samsung.com>,
	Chanwoo Choi <cw00.choi@samsung.com>,
	Peter Griffin <peter.griffin@linaro.org>,
	Alim Akhtar <alim.akhtar@samsung.com>, Nishanth Menon <nm@ti.com>,
	linux-acpi@vger.kernel.org, linux-clk@vger.kernel.org,
	linux-aspeed@lists.ozlabs.org, linux-arm-kernel@lists.infradead.org,
	linux-mediatek@lists.infradead.org, linux-kernel@vger.kernel.org,
	imx@lists.linux.dev, linux-media@vger.kernel.org,
	mfd@lists.linux.dev, netdev@vger.kernel.org,
	linux-gpio@vger.kernel.org, linux-tegra@vger.kernel.org,
	linux-renesas-soc@vger.kernel.org,
	linux-samsung-soc@vger.kernel.org,
	Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Subject: Re: [PATCH RFT 10/19] clk: x86: Pass struct device * in clock
 registration
Message-ID: <axbkDXGhTVe5HWdl@ashevche-desk.local>
References: <20261207-topic-clk_chore_nulldev-v1-0-c6e928b44ea4@oss.qualcomm.com>
 <20261207-topic-clk_chore_nulldev-v1-10-c6e928b44ea4@oss.qualcomm.com>
X-Mailing-List: linux-acpi@vger.kernel.org
List-Id: <linux-acpi.vger.kernel.org>
List-Post: <mailto:linux-acpi@vger.kernel.org>
List-Help: <mailto:linux-acpi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-acpi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-acpi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-acpi+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261207-topic-clk_chore_nulldev-v1-10-c6e928b44ea4@oss.qualcomm.com>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo

On Mon, Dec 07, 2026 at 05:40:47PM +0100, Konrad Dybcio wrote:
> 
> Clock registration functions allow the clocks to be associated with
> their provider, e.g. to track their runtime PM state. Pass the nearby
> struct device ptr to enable that.

+ Daniel, who seems in possession of the related HW and eager to develop
something for it.

Daniel, if my assumption is correct, you may add yourself to the MAINTAINERS
as reviewer for LGM related drivers (see like I did for Intel MID). Then I
won't need to ping you :-)

> Signed-off-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
> ---
>  drivers/clk/x86/clk-cgu.c | 12 ++++++------
>  drivers/clk/x86/clk-fch.c | 21 +++++++++++----------
>  2 files changed, 17 insertions(+), 16 deletions(-)
> 
> diff --git a/drivers/clk/x86/clk-cgu.c b/drivers/clk/x86/clk-cgu.c
> index e0c48c0f6d43..093d68993c52 100644
> --- a/drivers/clk/x86/clk-cgu.c
> +++ b/drivers/clk/x86/clk-cgu.c
> @@ -30,9 +30,9 @@ static struct clk_hw *lgm_clk_register_fixed(struct lgm_clk_provider *ctx,
>  		lgm_set_clk_val(ctx->membase, list->div_off, list->div_shift,
>  				list->div_width, list->div_val);
>  
> -	return clk_hw_register_fixed_rate(NULL, list->name,
> -					  list->parent_data[0].name,
> -					  list->flags, list->mux_flags);
> +	return devm_clk_hw_register_fixed_rate(ctx->dev, list->name,
> +					       list->parent_data[0].name,
> +					       list->flags, list->mux_flags);
>  }
>  
>  static u8 lgm_clk_mux_get_parent(struct clk_hw *hw)
> @@ -240,9 +240,9 @@ lgm_clk_register_fixed_factor(struct lgm_clk_provider *ctx,
>  {
>  	struct clk_hw *hw;
>  
> -	hw = clk_hw_register_fixed_factor(ctx->dev, list->name,
> -					  list->parent_data[0].name, list->flags,
> -					  list->mult, list->div);
> +	hw = devm_clk_hw_register_fixed_factor(ctx->dev, list->name,
> +					       list->parent_data[0].name, list->flags,
> +					       list->mult, list->div);
>  	if (IS_ERR(hw))
>  		return ERR_CAST(hw);
>  
> diff --git a/drivers/clk/x86/clk-fch.c b/drivers/clk/x86/clk-fch.c
> index cf5cd3ad4647..6b49511100ac 100644
> --- a/drivers/clk/x86/clk-fch.c
> +++ b/drivers/clk/x86/clk-fch.c
> @@ -46,45 +46,46 @@ static int fch_clk_probe(struct platform_device *pdev)
>  {
>  	struct fch_clk_data *fch_data;
>  	struct pci_dev *rdev;
> +	struct device *dev = &pdev->dev;
>  
> -	fch_data = dev_get_platdata(&pdev->dev);
> +	fch_data = dev_get_platdata(dev);
>  	if (!fch_data || !fch_data->base)
>  		return -EINVAL;
>  
>  	rdev = pci_get_domain_bus_and_slot(0, 0, PCI_DEVFN(0, 0));
>  	if (!rdev) {
> -		dev_err(&pdev->dev, "FCH device not found\n");
> +		dev_err(dev, "FCH device not found\n");
>  		return -ENODEV;
>  	}
>  
>  	if (pci_match_id(fch_pci_ids, rdev)) {
> -		hws[ST_CLK_48M] = clk_hw_register_fixed_rate(NULL, "clk48MHz",
> +		hws[ST_CLK_48M] = clk_hw_register_fixed_rate(dev, "clk48MHz",
>  			NULL, 0, 48000000);
> -		hws[ST_CLK_25M] = clk_hw_register_fixed_rate(NULL, "clk25MHz",
> +		hws[ST_CLK_25M] = clk_hw_register_fixed_rate(dev, "clk25MHz",
>  			NULL, 0, 25000000);
>  
> -		hws[ST_CLK_MUX] = clk_hw_register_mux(NULL, "oscout1_mux",
> +		hws[ST_CLK_MUX] = clk_hw_register_mux(dev, "oscout1_mux",
>  			clk_oscout1_parents, ARRAY_SIZE(clk_oscout1_parents),
>  			0, fch_data->base + CLKDRVSTR2, OSCOUT1CLK25MHZ, 3, 0,
>  			NULL);
>  
>  		clk_set_parent(hws[ST_CLK_MUX]->clk, hws[ST_CLK_48M]->clk);
>  
> -		hws[ST_CLK_GATE] = clk_hw_register_gate(NULL, "oscout1",
> +		hws[ST_CLK_GATE] = clk_hw_register_gate(dev, "oscout1",
>  			"oscout1_mux", 0, fch_data->base + MISCCLKCNTL1,
>  			OSCCLKENB, CLK_GATE_SET_TO_DISABLE, NULL);
>  
> -		devm_clk_hw_register_clkdev(&pdev->dev, hws[ST_CLK_GATE],
> +		devm_clk_hw_register_clkdev(dev, hws[ST_CLK_GATE],
>  					    fch_data->name, NULL);
>  	} else {
> -		hws[CLK_48M_FIXED] = clk_hw_register_fixed_rate(NULL, "clk48MHz",
> +		hws[CLK_48M_FIXED] = clk_hw_register_fixed_rate(dev, "clk48MHz",
>  			NULL, 0, 48000000);
>  
> -		hws[CLK_GATE_FIXED] = clk_hw_register_gate(NULL, "oscout1",
> +		hws[CLK_GATE_FIXED] = clk_hw_register_gate(dev, "oscout1",
>  			"clk48MHz", 0, fch_data->base + MISCCLKCNTL1,
>  			OSCCLKENB, 0, NULL);
>  
> -		devm_clk_hw_register_clkdev(&pdev->dev, hws[CLK_GATE_FIXED],
> +		devm_clk_hw_register_clkdev(dev, hws[CLK_GATE_FIXED],
>  					    fch_data->name, NULL);
>  	}

-- 
With Best Regards,
Andy Shevchenko


