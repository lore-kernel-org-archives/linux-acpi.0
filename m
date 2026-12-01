Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=113.46.200.224
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796090704;
	b=P0hZASXD0ckvFQfPueNl2OmBJw4qj4QxQulUAUVm8D01lvorELNkKB1jdyKgTdSwmQDN
	 VAWxN0dnadlepTas59H7R78Ef2oNaqgBAyhy9sYUsZh6XRJh2utJew1Emw4+wLBMw9gnM
	 EQZVl165jI/cbk+JFB1LcEQXEqKXTy+dH6a8ulxM2BdBjTrYMuC3HbRuZG49y5OKLkSTA
	 XKoeRX3GvRlUQdBCMDYDvSzy8zqiJ4H/au2uwDUPElX0N/K4AhqUltouvytxbAxlruEyl
	 FiIpgej4E/L+cZWsCA3zl+1HDqpr9NkcZgh0T/G+KPlN9mHh7LYMqfC2KB0jV9RrCwA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796090704;
	h=DMARC-Filter:dkim-signature:Received:Received:Received:Subject:To:CC:
	 References:From:Message-ID:Date:User-Agent:MIME-Version:In-Reply-To:
	 Content-Type:Content-Language:Content-Transfer-Encoding:
	 X-Originating-IP:X-ClientProxiedBy;
	bh=RmkYZYx9Fmdapm+jMjUiEpk/CJjyCLETEpwGnG/RNBM=;
	b=oDdlyE70c1BogjUJTI4z45jd6khdy13wVwKOEp50h6jZ/Haya9x718CFxF8yis9rKCL+
	 rNORp0vicJYvRk5eze1C7UqfLqDF2Y43wRw+bJQ2WEpGv4AQRE0FCc1rrfGE5rOVy/jNW
	 1wo3pRsG4ChJICibut3C2kRMDWCUAhDao7J35Vs88b89sZCJZyR4qOH9F14hVkz5JVlob
	 fZ8To03hL7OfmvpZxHFULsqeD7QqHSPY3MIkkvOAAB678O7t1dvpJKsteBwCh9VpCa9UF
	 x3fuzzgEMzQDQ2dPCB/+yWBkPgXOzo1mfAUJOdElQRFsN9IcfSKhmatbK4NFdHQANyA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=huawei.com;
	spf=pass smtp.mailfrom=huawei.com;
	dkim=pass header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=1b2VEr+S;
	arc=none smtp.remote-ip=113.46.200.224
Received: from canpmsgout09.his.huawei.com (canpmsgout09.his.huawei.com [113.46.200.224])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C00FC606A31A
	for <linux-acpi@vger.kernel.org>; Tue,  1 Dec 2026 02:05:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C00FC606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=huawei.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=huawei.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=1b2VEr+S
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
	c=relaxed/relaxed; q=dns/txt;
	h=From;
	bh=RmkYZYx9Fmdapm+jMjUiEpk/CJjyCLETEpwGnG/RNBM=;
	b=1b2VEr+SHMWD4t+bLJXU/W8rMNTqYiaWRso4tc1rhntyygw37MR7EVPFJY/j9k5OdStpumc8z
	CBNmCGOFmAReAOKe+Z9mirHczqj9/BXwmhXQaWCAfKL8VDPC6/PO7NG2+RdJ9IGTdHi6x/IHHru
	oJJV2iZ32esSwItrs2ZwV8o=
Received: from mail.maildlp.com (unknown [172.19.163.163])
	by canpmsgout09.his.huawei.com (SkyGuard) with ESMTPS id 4jdkj51f5Pz1cyRx;
	Tue,  1 Dec 2026 10:04:25 +0800 (CST)
Received: from whupemo200006.china.huawei.com (unknown [7.152.185.252])
	by mail.maildlp.com (Postfix) with ESMTPS id E60E74057A;
	Tue,  1 Dec 2026 10:04:52 +0800 (CST)
Received: from [10.174.178.219] (10.174.178.219) by
 whupemo200006.china.huawei.com (7.152.185.252) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Tue, 1 Dec 2026 10:04:51 +0800
Subject: Re: [PATCH] ACPI/IORT: Use the correct ITS node in
 iort_pmsi_get_msi_info()
To: Lorenzo Pieralisi <lpieralisi@kernel.org>
CC: <catalin.marinas@arm.com>, <will@kernel.org>,
	<linux-acpi@vger.kernel.org>, <linux-arm-kernel@lists.infradead.org>,
	<guohanjun@huawei.com>, <sudeep.holla@kernel.org>, <rafael@kernel.org>,
	<lenb@kernel.org>, <wangzhigang17@huawei.com>
References: <20261130130445.1033-1-yuzenghui@huawei.com>
 <aw2ER2JRdG_HlXEv@red-moon>
From: Zenghui Yu <yuzenghui@huawei.com>
Message-ID: <f34909f7-5d2b-166f-6d03-1aae844fd535@huawei.com>
Date: Tue, 1 Dec 2026 10:04:50 +0800
User-Agent: Mozilla/5.0 (Windows NT 10.0; WOW64; rv:68.0) Gecko/20100101
 Thunderbird/68.12.1
X-Mailing-List: linux-acpi@vger.kernel.org
List-Id: <linux-acpi.vger.kernel.org>
List-Post: <mailto:linux-acpi@vger.kernel.org>
List-Help: <mailto:linux-acpi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-acpi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-acpi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-acpi+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
In-Reply-To: <aw2ER2JRdG_HlXEv@red-moon>
Content-Type: text/plain; charset="utf-8"
Content-Language: en-US
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: kwepems200002.china.huawei.com (7.221.188.68) To
 whupemo200006.china.huawei.com (7.152.185.252)

On 2026/11/30 22:12, Lorenzo Pieralisi wrote:
> On Mon, Nov 30, 2026 at 09:04:45PM +0800, Zenghui Yu wrote:
> > The helper reads the ITS identifier from @node->node_data (the device's own
> > IORT node) instead of the ITS node. The value contains random bits, so
> > platform MSI setup can fail or program a wrong translate frame.
> >
> > Use @parent->node_data, as iort_msi_xlate() already does.
> >
> > Fixes: a97efa5ba594 ("irqchip/gic-v5: Add ACPI ITS probing")
> > Signed-off-by: Zenghui Yu <yuzenghui@huawei.com>
> > ---
> >  drivers/acpi/arm64/iort.c | 2 +-
> >  1 file changed, 1 insertion(+), 1 deletion(-)
> 
> Acked-by: Lorenzo Pieralisi <lpieralisi@kernel.org>

Thanks!

> 
> This must go to stable kernels, thank you for fixing it.
> 
> Can you resend it with a stable tag so that Catalin or Will can pick it
> up please (or Catalin/Will can add the tag on applying it - please) ?

I'll resend it.

Thanks,
Zenghui
