Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=113.46.200.227
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796302897;
	b=2x4jEQc1Hs8GNQSSsEquKrxwXoX+VqZKUa67j1n14h0p4IpESCX2LwdjOVT34tX1Gi3A
	 /NDG4W/B3/P2FpWczmRalD4hhKgKKNwl1yIz0pgZ7t+Ctki/GqqsrLq6ahqihAXnRTkna
	 wA6G3Zn0FajSChBmoQimdPYpQafxF3U2LTBJOQN1qk7em0M3ceSXS1dxCxyFiena7g1IU
	 je2WsG94foI3TW8zOeZdalxFugpny0jbBtK7+enBUE0TBomefE/vrdeH8bByUIwJURugd
	 p2UviKV5dk4HaQ+5rNzQpyYBSoL2pD++flgsmdtPyn5iX9tGqToDXGc9IuN0abRGwow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796302897;
	h=DMARC-Filter:dkim-signature:Received:Received:Received:Subject:To:CC:
	 References:From:Message-ID:Date:User-Agent:MIME-Version:In-Reply-To:
	 Content-Type:Content-Language:Content-Transfer-Encoding:
	 X-Originating-IP:X-ClientProxiedBy;
	bh=fpfl5uQUnT5Ncsc+jXIV13yyslg6nTlrL3/DFHpzog8=;
	b=ob07XJ+x+LFyOJdkDNKBw4cbYc9bnrF1cAIQy9Q4nHFZFmBZMruO5fDIcIzm6vIWrkm3
	 Uy7WAlA532/WbDF9MJ1Qc8hP1KYDtncAF82+bbZzTXFyjWCdIVUy5UKVbrbSZTCVdSyzb
	 XUMn4E7iQGrBtAhL/K1EJ2OULN7MJumYYyHZlnhHzEcNZ1GAJMbWlOv6IqFS07ogXZt8s
	 Q1dJEiyinX1M9oRB6WLb2D5MJZMu70zQRo4o2aj/URgXoX0EvhwnVhkB+06hvR8uwJtmh
	 ErC01wQFuMTeowSeGOp3iX4jY90v+p5f3+vgNWwPsqrPTx5wIou7wEDnh6gBCOdFBig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=huawei.com;
	spf=pass smtp.mailfrom=huawei.com;
	dkim=pass header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=QAhibos4;
	arc=none smtp.remote-ip=113.46.200.227
Received: from canpmsgout12.his.huawei.com (canpmsgout12.his.huawei.com [113.46.200.227])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 973A4606A330
	for <linux-acpi@vger.kernel.org>; Thu,  3 Dec 2026 13:01:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 973A4606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=huawei.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=huawei.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=QAhibos4
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
	c=relaxed/relaxed; q=dns/txt;
	h=From;
	bh=fpfl5uQUnT5Ncsc+jXIV13yyslg6nTlrL3/DFHpzog8=;
	b=QAhibos4jRyvQcoWDXYxvdqZ5iHAUQ/HqkgmehngitjLQYoW9IKOKSw/39j964lZaZkGDvY3y
	AQGK0gOygQ8wys4k3cHik1aS1vlNnVLs2jnHxWoihuzAw+drdBhO2K19Rdoin+MAPgYweAAw5qe
	gQeQw5dat0W3MbsulPqBSvs=
Received: from mail.maildlp.com (unknown [172.19.162.92])
	by canpmsgout12.his.huawei.com (SkyGuard) with ESMTPS id 4jgF9Y2nMXznTXQ;
	Thu,  3 Dec 2026 21:00:49 +0800 (CST)
Received: from whupemk200014.china.huawei.com (unknown [7.152.185.79])
	by mail.maildlp.com (Postfix) with ESMTPS id A626940565;
	Thu,  3 Dec 2026 21:01:33 +0800 (CST)
Received: from [10.174.179.24] (10.174.179.24) by
 whupemk200014.china.huawei.com (7.152.185.79) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.45; Thu, 3 Dec 2026 21:01:32 +0800
Subject: Re: [PATCH v2] ACPI/IORT: Use the correct ITS node in
 iort_pmsi_get_msi_info()
To: Zenghui Yu <yuzenghui@huawei.com>, <linux-acpi@vger.kernel.org>,
	<linux-arm-kernel@lists.infradead.org>
CC: <lpieralisi@kernel.org>, <sudeep.holla@kernel.org>,
	<catalin.marinas@arm.com>, <will@kernel.org>, <rafael@kernel.org>,
	<lenb@kernel.org>, <wangzhigang17@huawei.com>
References: <20261201021048.568-1-yuzenghui@huawei.com>
From: Hanjun Guo <guohanjun@huawei.com>
Message-ID: <08117e44-9e29-2c66-e5ba-13eab67fc83b@huawei.com>
Date: Thu, 3 Dec 2026 21:01:31 +0800
User-Agent: Mozilla/5.0 (Windows NT 10.0; Win64; x64; rv:68.0) Gecko/20100101
 Thunderbird/68.6.0
X-Mailing-List: linux-acpi@vger.kernel.org
List-Id: <linux-acpi.vger.kernel.org>
List-Post: <mailto:linux-acpi@vger.kernel.org>
List-Help: <mailto:linux-acpi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-acpi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-acpi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-acpi+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
In-Reply-To: <20261201021048.568-1-yuzenghui@huawei.com>
Content-Type: text/plain; charset="utf-8"; format=flowed
Content-Language: en-GB
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: kwepems200001.china.huawei.com (7.221.188.67) To
 whupemk200014.china.huawei.com (7.152.185.79)

On 2026/12/1 10:10, Zenghui Yu wrote:
> The helper reads the ITS identifier from @node->node_data (the device's own
> IORT node) instead of the ITS node. The value contains random bits, so
> platform MSI setup can fail or program a wrong translate frame.
> 
> Use @parent->node_data, as iort_msi_xlate() already does.
> 
> Fixes: a97efa5ba594 ("irqchip/gic-v5: Add ACPI ITS probing")
> Signed-off-by: Zenghui Yu <yuzenghui@huawei.com>
> Acked-by: Lorenzo Pieralisi <lpieralisi@kernel.org>
> Cc: stable@vger.kernel.org
> ---
> 
> * From v1 [1]:
>    - collect Lorenzo's Acked-by (thanks!)
>    - add Cc: stable@vger.kernel.org
> 
> [1] https://lore.kernel.org/20261130130445.1033-1-yuzenghui@huawei.com
> 
>   drivers/acpi/arm64/iort.c | 2 +-
>   1 file changed, 1 insertion(+), 1 deletion(-)
> 
> diff --git a/drivers/acpi/arm64/iort.c b/drivers/acpi/arm64/iort.c
> index 1020ac953e42..a0bc420ef48e 100644
> --- a/drivers/acpi/arm64/iort.c
> +++ b/drivers/acpi/arm64/iort.c
> @@ -721,7 +721,7 @@ int iort_pmsi_get_msi_info(struct device *dev, u32 *dev_id, phys_addr_t *pa)
>   	if (pa) {
>   		int ret;
>   
> -		its = (struct acpi_iort_its_group *)node->node_data;
> +		its = (struct acpi_iort_its_group *)parent->node_data;
>   		ret = iort_find_its_base(its->identifiers[0], pa);
>   		if (ret)
>   			return ret;

Good catch.

Reviewed-by: Hanjun Guo <guohanjun@huawei.com>

Thanks
Hanjun
