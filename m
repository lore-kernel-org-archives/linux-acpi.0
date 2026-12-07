Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796663072;
	b=g61WkT+uXaMU3L4BRF0EO4P/+tsIlh1Av7L0667lUPEsih8f+elFr9RIlkwfSqlvyT+s
	 r+g0NO0qZMDe+4/8UMMoLJDOTAjJD6RzLRtIKqIVDHZ6LFQ+ZK380USC+6J9wqVHo1jb1
	 5AfiNBQ95mjUQkZEvbIYVIBh0EJaMAiAhvV//NItI2orjNc11akrZhs5pGHny3yN2ffMZ
	 EtrQijPRCvlighbbBp1YhXcqx4BNBYAiwqJTg3KrMQMAbQ+EqNKswlRHoNh3BE2HiZAN0
	 kGGrX3CQzXRzvGs9Bk1nBZ7NfzCyVjPFv0qApxc1BcSEf1uPlD3H/lgQnz70U/a1IXQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796663072;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:Organization;
	bh=iA3gmD2VZX2GOayfNdKujTaqrBXKInNojvXWNH2EqP0=;
	b=SXwdRZsFuZTQIZJRVqMY1GVF23lC8JG6N+n/vm8NrtxbAqGdCeumu1RC87C9EQh3bZWz
	 IZu//NLUv8qhgyuZ0HA0rTiNxqEmtwdMgRcLAdmgzVgBnFQEX+sxu88J9xlC0lG0i2MEM
	 APvmlv4JTy3jLLmB9hro+RlPVL1MsXmWCL9Mal68ty+orNyajecUp56zAZn1qXKSLmZP9
	 LECAuBPqdeAg3ETqtezThc9Yrzn41aXC08sOZCQ+TI2QOYoa9lfeSFsaUdR2z9dR+O5Am
	 o1icCV0FSfLltQ/5BwL6y6JAQZEep+UF9s+Xir7vECg0fJZBNZXe9SczvBlsv8l07sQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b="Tr/LTw7f";
	arc=none smtp.remote-ip=192.198.163.18
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.18])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D14D8606A321;
	Mon,  7 Dec 2026 17:04:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D14D8606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Tr/LTw7f
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796663072; x=1828199072;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=iA3gmD2VZX2GOayfNdKujTaqrBXKInNojvXWNH2EqP0=;
  b=Tr/LTw7fqd82q3c8RkqhEUfoW5S8NY4GvZBSkQSADUjvsS3QziE/b26u
   YS23qO80IIwpXkNAHypFRDmGlOsaOlvNdZbfN9lvx+qKK5hCxf/mBthsn
   OHm/XJcWC+0rVWieFW9KO+8/brdxc5JkqJBxPdX2hkJXkEVSYQS/iAHJo
   j4P4JZXa1dp6x3JHslk79NIN9uo9ibmmyVaxDilSSLNa7P19gOEPzz2aG
   M+SyCjKwEvs2kryQaKfQ4E6KdiQV4V6O0FFS6++uxwJpUC00067X7C86a
   5FCaGkfN34Iz3tywFp9M0KZxBYXwFIHozdm2HsLU7vTrFBMM/zm1XCVpO
   w==;
X-CSE-ConnectionGUID: 63IHNrd9SzuJapXsgz3yFw==
X-CSE-MsgGUID: xmbp3Wq0SQCmvPV2Oh/dvw==
X-IronPort-AV: E=McAfee;i="6800,10657,11989"; a="5587225"
X-IronPort-AV: E=Sophos;i="6.29,84,1794902400"; 
   d="scan'208";a="5587225"
Received: from fmviesa008.fm.intel.com ([10.60.135.148])
  by fmvoesa112.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 07 Dec 2026 09:04:30 -0800
X-CSE-ConnectionGUID: NfqFSi6kTQC/tRPKcqbcGQ==
X-CSE-MsgGUID: MVyeJrdgR1ChdIW+ElPIHg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,84,1794902400"; 
   d="scan'208";a="14855967"
Received: from carterle-desk.ger.corp.intel.com (HELO localhost) ([10.245.245.251])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 07 Dec 2026 09:04:17 -0800
Date: Mon, 7 Dec 2026 19:04:15 +0200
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
Subject: Re: [PATCH RFT 13/19] mfd: intel-lpss: Pass struct device * in clock
 registration
Message-ID: <axbnD3-T2KRrQ0m6@ashevche-desk.local>
References: <20261207-topic-clk_chore_nulldev-v1-0-c6e928b44ea4@oss.qualcomm.com>
 <20261207-topic-clk_chore_nulldev-v1-13-c6e928b44ea4@oss.qualcomm.com>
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
In-Reply-To: <20261207-topic-clk_chore_nulldev-v1-13-c6e928b44ea4@oss.qualcomm.com>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo

On Mon, Dec 07, 2026 at 05:40:50PM +0100, Konrad Dybcio wrote:
> 
> Clock registration functions allow the clocks to be associated with
> their provider, e.g. to track their runtime PM state. Pass the nearby
> struct device ptr to enable that.

lpss->dev is physical device, so this looks correct to me.
Reviewed-by: Andy Shevchenko <andriy.shevchenko@linux.intel.com>

-- 
With Best Regards,
Andy Shevchenko


