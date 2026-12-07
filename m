Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.20
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796662144;
	b=gG2Y4TVDrzhcAitRWmEEMtKG31CugItko4cJPK1zPYxy9+jT8np2w+nvfLku7Lp/8X9i
	 iKyKEKohOLdf+TpBBuKgGmzlFMn/DkgLmLyxoStRbiGdJyCvo/a4R46MOMWo9JdzS3F2P
	 kxjx1BBe2XvAdOLjADiM4RFZ16bcQ+WlFyjvU95QhFd4Cqnuh0DFojYBeNzNLFD21nO4K
	 iBppeZl204pAIyJfU0Q/NnbvEL7fZbOid3W4NevlhvL6HTdplcuRi+9cR3/h6D1OI6iWN
	 u19Uz7pAsvc8Yv3JjXFt4bAzqQSI1xnZueLpXztMVraZdLfMMNbinEy036GCZl9uyEQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796662144;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:Organization;
	bh=KzW95p0IX7orz8VdDClz244M96RThrlFl6LuMKN6r64=;
	b=34CcbvNV9BFs2p7ASb77chUrh0opCVhimYnP8sbU0hSH/8wWt6EbaJsIttXj1mBANqEu
	 iUiB/gr8a1BYUnfNfOp1fGOD6lseoJp38iZ6bYrYsPeYJeh4UUaVdpn2wiZLeHT18u6pV
	 D5JIdmqSCrnIgDWQTWz3bmp6ZDEaShOGYhrt5135A6NxlCv8ZPfsNBTduAiwsIIPsezAr
	 us49jCrzADEhdOdNW2t1iDHC6wQGU9QfXoFTATJT933m2hbrwerzQQrYNLrSWNu5RKAK9
	 LjsAiSbdx9GJKSgyxPPuIxebzngi79oeWJEu5Iii2rKGChMdGi51/TquUwChokdEltw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=oEG62xo4;
	arc=none smtp.remote-ip=198.175.65.20
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.20])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7B21F606A31F;
	Mon,  7 Dec 2026 16:49:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7B21F606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=oEG62xo4
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796662143; x=1828198143;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=KzW95p0IX7orz8VdDClz244M96RThrlFl6LuMKN6r64=;
  b=oEG62xo4mryeXIiENbIDsAvqAYFs41y5z7rSbIhi8rtQYVsfGYgTDEQ5
   I0I3G20dVL9IXCXYF7oc20DM9lH1YLNiG+7Igias4aCDJI/9Ja3OhIVVS
   fI9Ex6vT2oGCilt2m2VqS5/sNtw+8CI3mlty4E5rdk3M4K/+LRo5/rvqq
   SnerlG0vDzjRrTFc+abk2xuIMOCGCfIOJa7coRE1c9gzm8CqF8Zlr8YkY
   rjpwp0+q29pCOM8TcjaSpmQpUqpURZLb8fJPNBQHUtfwxO5Ezx3uHPxpP
   iOO0EFdh0JCJKzMICHLPMHiXpGz1ox7zI7h2dtem1+ki7k3NmA4NKxDpa
   A==;
X-CSE-ConnectionGUID: X+6rE7mDQZGESNoRlMUMkw==
X-CSE-MsgGUID: WHUzHrXwTG+8vXp+jU63rg==
X-IronPort-AV: E=McAfee;i="6800,10657,11989"; a="5624787"
X-IronPort-AV: E=Sophos;i="6.29,84,1794902400"; 
   d="scan'208";a="5624787"
Received: from fmviesa001.fm.intel.com ([10.60.135.141])
  by orvoesa112.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 07 Dec 2026 08:49:02 -0800
X-CSE-ConnectionGUID: fzha0cfxRBuArqeyE/hIbw==
X-CSE-MsgGUID: 3Q6r3KmMTmGyi6Z4JwO7Gg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,84,1794902400"; 
   d="scan'208";a="15265515"
Received: from carterle-desk.ger.corp.intel.com (HELO localhost) ([10.245.245.251])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 07 Dec 2026 08:48:47 -0800
Date: Mon, 7 Dec 2026 18:48:45 +0200
From: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
To: Konrad Dybcio <konradybcio@kernel.org>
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
Subject: Re: [PATCH RFT 01/19] ACPI: LPSS: Pass struct device * in clock
 registration
Message-ID: <axbjbUXrdCii_0qs@ashevche-desk.local>
References: <20261207-topic-clk_chore_nulldev-v1-0-c6e928b44ea4@oss.qualcomm.com>
 <20261207-topic-clk_chore_nulldev-v1-1-c6e928b44ea4@oss.qualcomm.com>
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
In-Reply-To: <20261207-topic-clk_chore_nulldev-v1-1-c6e928b44ea4@oss.qualcomm.com>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo

On Mon, Dec 07, 2026 at 05:40:38PM +0100, Konrad Dybcio wrote:
> 
> Clock registration functions allow the clocks to be associated with
> their provider, e.g. to track their runtime PM state. Pass the nearby
> struct device ptr to enable that.

...

> static int register_device_clock(struct acpi_device *adev,

>  	prv_base = pdata->mmio_base + dev_desc->prv_offset;
>  
>  	if (pdata->fixed_clk_rate) {
> -		clk = clk_register_fixed_rate(NULL, devname, parent, 0,
> +		clk = clk_register_fixed_rate(&adev->dev, devname, parent, 0,
>  					      pdata->fixed_clk_rate);
>  		goto out;

I'm not sure about this. I think for pure ACPI device we must have a platform
device as physical representation. ACPI device per se nowadays has to be
considered only as a virtual companion. Rafael will correct me, if I'm wrong.

>  	}

...

Ditto for the rest of similar changes.

-- 
With Best Regards,
Andy Shevchenko


