Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796409126;
	b=kbELrFfk7suElNhWX3i78XZooOnEsr5Ufwhgdm0/h37ObBWdbCo7DTs6+NqPwyBJlat2
	 qlePTC/fQLYtXvsJCGJToinnHVY3wHYuiTErFi/2mk5BcVU/xQmGvk48i24wJKGvvTQtr
	 cRJ9uP29MsVY30eCk4q1tHg566/YK+FNHQMgeQZqmrY/0zzb5wlKi3jZcGQmx0MSMWMVm
	 b+R6md54Fc3aNOYn9QU92Uako0lASV4/OFblm6h2ZU/KL7BPwEPB1lm+hgu1Z8j33K1Au
	 M7DfPNXp7sKoV2ePfjvyQtq+1pkzStjVFOeqtMx/+jLGziEu08xzJDpxgiWmK1wd9zg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796409126;
	h=DMARC-Filter:Received:Received:DKIM-Signature:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=08tLugU8cZNXrIOo8vDQXFdsThnaOR70yQcpmpohC9Y=;
	b=v6GFqrTym9woFe0SrIGDcQ2VA81VCgZNQBLhW1B383dwJEjtjpCe9mwepd+NJSdLvc2j
	 Hv/xjal5PNmbZ6iNLos0ROsU/prAMHnyYKSPmMPjUSJ0TKlFZuoNWsd5SoiNumnUh0WQ5
	 Ef5hMY4r9hT1HzD6V8NP2MH9uW8DWEMrXB82JqoDKHQeX4qGPZaO7QRdN6aM46xOY93yj
	 0BjGsiRp3dcPaHLkw566RGC8c+b/TSq5IptjX4Arr3hgT4470c3qVH7A1Nwc+875exc2S
	 uuHJnEg5PxXqGW3EhyQTFqG3iH6h4C81ubk6lOAFVQHc1X6gNAZkz+wml+sG3rvi6oA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=Mj0VgcWX;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 0EC5D606A32C;
	Fri,  4 Dec 2026 18:32:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0EC5D606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=Mj0VgcWX
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 6D27614BF;
	Fri,  4 Dec 2026 10:32:02 -0800 (PST)
Received: from [10.2.212.23] (e121345-lin.cambridge.arm.com [10.2.212.23])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id BC22E3F632;
	Fri,  4 Dec 2026 10:32:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796409125; bh=xhFvp/UNt/f+ks89rg1YeEbPZQAJoeiaguyRpjbEQXU=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=Mj0VgcWXYjmXqSV1KP/6HU7a2Qmlm122o9eGKXhYI8/xH76S0jK9vOZAGE1nIgzPh
	 hrFIGjhSr3h0nDKE5FYUR/vIId8yEP5EH3UxDGA0SB+eC0Z6oWpun8rZr/0qOl7DgT
	 V5b4fsOQdA0mMr0E3xFZmiByIxaMuDOtMblmnVZE=
Message-ID: <245820e7-1333-454f-9242-6b319f575e62@arm.com>
Date: Fri, 4 Dec 2026 18:31:54 +0000
X-Mailing-List: linux-acpi@vger.kernel.org
List-Id: <linux-acpi.vger.kernel.org>
List-Post: <mailto:linux-acpi@vger.kernel.org>
List-Help: <mailto:linux-acpi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-acpi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-acpi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-acpi+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH RFC v2 9/9] perf/arm-smmuv3: Add IRQ mapping -EPROBE_DEFER
 handling
To: Lorenzo Pieralisi <lpieralisi@kernel.org>,
 "Rafael J. Wysocki" <rafael@kernel.org>, Mark Rutland
 <mark.rutland@arm.com>, Marc Zyngier <maz@kernel.org>,
 Daniel Lezcano <daniel.lezcano@kernel.org>, Thomas Gleixner
 <tglx@kernel.org>, Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
 Danilo Krummrich <dakr@kernel.org>, Hanjun Guo <guohanjun@huawei.com>,
 Sudeep Holla <sudeep.holla@kernel.org>,
 Catalin Marinas <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>,
 Bartosz Golaszewski <brgl@kernel.org>,
 Andy Shevchenko <andriy.shevchenko@linux.intel.com>,
 Leo Yan <leo.yan@arm.com>
Cc: linux-acpi@vger.kernel.org, linux-kernel@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, driver-core@lists.linux.dev
References: <20261130-acpi-static-table-irq-probe-defer-v2-0-7e854fe7aecd@kernel.org>
 <20261130-acpi-static-table-irq-probe-defer-v2-9-7e854fe7aecd@kernel.org>
From: Robin Murphy <robin.murphy@arm.com>
Content-Language: en-GB
In-Reply-To: <20261130-acpi-static-table-irq-probe-defer-v2-9-7e854fe7aecd@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 30/11/2026 8:54 am, Lorenzo Pieralisi wrote:
> With the advent of GICv5, IRQs mapping can fail if the interrupt
> controller the wired SMMU PMCG interrupts are routed to has not probed
> yet when the SMMU PMCG driver probes.
> 
> Handle -EPROBE_DEFER gracefully for IRQ mappings failures.

Reviewed-by: Robin Murphy <robin.murphy@arm.com>

> Signed-off-by: Lorenzo Pieralisi <lpieralisi@kernel.org>
> ---
> Cc: Will Deacon <will@kernel.org>
> Cc: Robin Murphy <robin.murphy@arm.com>
> ---
>   drivers/perf/arm_smmuv3_pmu.c | 3 +++
>   1 file changed, 3 insertions(+)
> 
> diff --git a/drivers/perf/arm_smmuv3_pmu.c b/drivers/perf/arm_smmuv3_pmu.c
> index 8ce34e6bb82b..d8d977c13ab9 100644
> --- a/drivers/perf/arm_smmuv3_pmu.c
> +++ b/drivers/perf/arm_smmuv3_pmu.c
> @@ -893,6 +893,9 @@ static int smmu_pmu_probe(struct platform_device *pdev)
>   	}
>   
>   	irq = platform_get_irq_optional(pdev, 0);
> +	if (irq == -EPROBE_DEFER)
> +		return dev_err_probe(dev, irq, "failed to get PMCG IRQ\n");
> +
>   	if (irq > 0)
>   		smmu_pmu->irq = irq;
>   
> 

