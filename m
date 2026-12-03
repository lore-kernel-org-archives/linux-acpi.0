Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=65.109.113.108
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796279672;
	b=JbrWqAyxqbfD53U7mw8MtJns85rAcxGaeLJoCLfVgOln9BBaQmuTd0SlXV4Eb7jmrAvO
	 HFsJ4+lIbl5V5yn+DOrPuca+KXcIeQdVyL7z7z4y7Tvd5xf7b8n0LlSkVBudVhwzQMs7r
	 e1Mx/M+1MrjVMihlQyYnzwL+twVj9qQX9J+C4ulLsXvGM67UCIBMqiT0MNjfkpoRIJMs9
	 ZqjWCt2Frggq+qLw7r5sr5xuvw3L7f0PSofnqbJ5+poBG2xzNSPs7+oVfiTtYleUWtw5h
	 r4dJ8C3Jf1BWXOjf50nGRRaOTRXzjK00CXi8BU3WvcsVMOzs9dgmb8DsJINfArOUKsA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796279672;
	h=DMARC-Filter:Received:X-Virus-Scanned:Received:DKIM-Signature:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=zA/vJrhbkoJKVWobgkcpvdnUDA8PWdzKkl4/IV6SW0U=;
	b=oQvjt6UEMZEbGE0Y7vE6woOWV9n16Rtw9YmgojSFDi+L4GAdJ8dbC/3/lkpHtMsFyTWW
	 br1oJtIkcoenLedc19aC1L5rGOsBdzLsnQ2P7wqXLP/b2piaovKxd4BXxkFOIhx1WKRfx
	 3AJc8yF9p1aoIyiqUb4yRG9HKv3ny1ZJbVju/FkApKce4+REEkFvzLVjrXYoDpn0gZy6K
	 EcIeiSfOG0r1HaNEjVTkClsJj1c8N7IdjZu1Kt6qzuJ7+C7xRzmYbw5+eBm7tOWob+87u
	 nbuw1/wlQQP+EY9kQCjFKoSYSQHJLygRQwVrHYkSiSclAeZcJQBhDnIkS9Y4zLEWRhw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=alien8.de;
	spf=pass smtp.mailfrom=alien8.de;
	dkim=pass header.d=alien8.de header.i=@alien8.de header.a=rsa-sha256 header.s=alien8 header.b=NWPWtbDi;
	arc=none smtp.remote-ip=65.109.113.108
Received: from mail.alien8.de (mail.alien8.de [65.109.113.108])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E918606A330;
	Thu,  3 Dec 2026 06:34:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4E918606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=alien8.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=alien8.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (4096-bit key) header.d=alien8.de header.i=@alien8.de header.a=rsa-sha256 header.s=alien8 header.b=NWPWtbDi
Received: from localhost (localhost.localdomain [127.0.0.1])
	by mail.alien8.de (SuperMail on ZX Spectrum 128k) with ESMTP id 8605440E02A9;
	Thu,  3 Dec 2026 06:34:28 +0000 (UTC)
X-Virus-Scanned: Debian amavisd-new at mail.alien8.de
Authentication-Results: mail.alien8.de (amavisd-new); dkim=pass (4096-bit key)
	header.d=alien8.de
Received: from mail.alien8.de ([127.0.0.1])
	by localhost (mail.alien8.de [127.0.0.1]) (amavisd-new, port 10026)
	with ESMTP id oV9ulQ9Hl82N; Thu,  3 Dec 2026 06:34:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=alien8.de; s=alien8;
	t=1796279665; bh=zA/vJrhbkoJKVWobgkcpvdnUDA8PWdzKkl4/IV6SW0U=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=NWPWtbDiJJtMSvN9Q2K4dDuctR9+XET8XYhHu3ey9b16vjejd9b8tOlt3NYFGEqZP
	 St5YnAWP2QcQ620t93DUA9EUjrKUjAdAj07zI3GFOGJC+0MQdSdW47reN2AxdTXYBu
	 nC6wVzbJWSjkOtt6Y768+IcyvxL9Onfl/V7agUXzjiKsHs6iubcx62SiHFyt0OimLN
	 JDCH9NFJxoV1UlOXDWR1RP3M931EXzDSZfpqejuY2+hgT0XPoIreGCDGb7POUqepGA
	 iSQrj2/OO3COSTRDpyinLDQ2IsEK1Yrnq+ZYQ+0rv08wYPBqcpp0h4MB78bfQzWnXT
	 w3d8VmS/EGfTVqnGFZeoPmyBR+ZHTm/e6yCjPmwHaqSVcuM7kR5nvbv8vTrjZ94+X0
	 GgMtj7cPylw7eRvDJVfj6gkuA8alS3Njjw/lFqR4XREydVhooCBz1vrBv0864hrWSC
	 NzjU4zaoLtT+LA08OeKbT7jLI2vLEPfZYGoCMo0UMmmRe7tycRZlw7f7MWmjGe1p94
	 99D834cJNBTz3+64ltSeY3yOMfEQzw4AnQgp8GOhFVAxiXavXgABm1x+HgjZ/D76SI
	 HCEV/WtNtoZmxvb/dNX4NlGDEwJ7aQ853JoSpKHqUjgngFgxRPn28B+9vKDPrQtNdi
	 ax5gCpQxqW/FEUNKwch1SyGg=
Received: from stx.tnic (unknown [IPv6:2600:1700:38ca:c00::2b])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (P-256) server-signature ECDSA (P-256) server-digest SHA256)
	(No client certificate requested)
	by mail.alien8.de (SuperMail on ZX Spectrum 128k) with ESMTPSA id 3988840E00C2;
	Thu,  3 Dec 2026 06:33:48 +0000 (UTC)
Date: Wed, 2 Dec 2026 22:33:45 -0800
From: Borislav Petkov <bp@alien8.de>
To: shijujose2008@gmail.com
Cc: rafael@kernel.org, akpm@linux-foundation.org, rppt@kernel.org,
	dferguson@amperecomputing.com, linux-edac@vger.kernel.org,
	linux-acpi@vger.kernel.org, linux-mm@kvack.org,
	linux-doc@vger.kernel.org, tony.luck@intel.com, lenb@kernel.org,
	Yazen.Ghannam@amd.com, mchehab@kernel.org,
	ashok.raj@oss.qualcomm.com, jic23@kernel.org, linuxarm@huawei.com,
	rientjes@google.com, jiaqiyan@google.com, Jon.Grimm@amd.com,
	dave.hansen@linux.intel.com, naoya.horiguchi@nec.com,
	james.morse@arm.com, jthoughton@google.com, somasundaram.a@hpe.com,
	erdemaktas@google.com, pgonda@google.com, duenwen@google.com,
	gthelen@google.com, wschwartz@amperecomputing.com,
	wbs@os.amperecomputing.com, nifan.cxl@gmail.com,
	tanxiaofei@huawei.com, prime.zeng@hisilicon.com,
	roberto.sassu@huawei.com, kangkang.shen@futurewei.com,
	wanghuiqiang@huawei.com
Subject: Re: [PATCH v23 2/2] ras: mem: Add ACPI RAS2 memory driver
Message-ID: <20261203063345.GBaxENSUIBMDf1JfvL@fat_crate.local>
References: <20260726212812.89266-1-shijujose2008@gmail.com>
 <20260726212812.89266-3-shijujose2008@gmail.com>
X-Mailing-List: linux-acpi@vger.kernel.org
List-Id: <linux-acpi.vger.kernel.org>
List-Post: <mailto:linux-acpi@vger.kernel.org>
List-Help: <mailto:linux-acpi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-acpi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-acpi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-acpi+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20260726212812.89266-3-shijujose2008@gmail.com>

On Sun, Jul 26, 2026 at 10:28:12PM +0100, shijujose2008@gmail.com wrote:
> +static int ras2_scrub_monitor_thread(void *p)
> +{
> +	struct ras2_mem_ctx *ras2_ctx = (struct ras2_mem_ctx *)p;
> +	bool running;
> +	int ret;
> +
> +	while (!kthread_should_stop()) {
> +		mutex_lock(ras2_ctx->pcc_lock);
> +		if (!ras2_ctx->reenable_bg_scrub)
> +			goto exit;
> +
> +		/*
> +		 * If ras2_get_demand_scrub_running() fails here, re-enabling background
> +		 * scrubbing immediately may not be possible or correct. In that case,
> +		 * the admin or firmware may need to re-enable background scrubbing
> +		 * after demand scrubbing has finished.
> +		 */
> +		ret = ras2_get_demand_scrub_running(ras2_ctx, &running);
> +		if (ret)
> +			goto exit;
> +
> +		if (!running) {
> +			ret = __ras2_hw_scrub_set_enabled_bg(ras2_ctx->dev, ras2_ctx, true);
> +			if (ret)
> +				dev_err(ras2_ctx->dev,
> +					"Failed to enable background scrub ret=%d\n", ret);
> +
> +			goto exit;
> +		}
> +
> +		mutex_unlock(ras2_ctx->pcc_lock);
> +		msleep(1000);
> +	}
> +
> +	mutex_lock(ras2_ctx->pcc_lock);
> +exit:
> +	if (ras2_ctx->driver_active)
> +		ras2_ctx->thread = NULL;
> +	mutex_unlock(ras2_ctx->pcc_lock);
> +
> +	return 0;
> +}

Uuff, is that part of the functionality which is supposed to reenable
background scrubbing once demand scrubbing is finished?

And it needs to be a kthread because you cannot know when on demand scrubbing
will be over?

And that "logic" around kthread_run() is an unreadable mess for which good
reason?

What are we trying to achieve here with those gymnastics?

Why is it so important to restart background scrub when demand scrub is over?

If the reason is a good one, why don't you have a simple thread which checks
whether demand scrubbing is on and then doesn't do anything. If demand
scrubbign is off, it would start background scrubbing again.

What is that unnecessarily complicated synchronization even needed for here?

Thx.

-- 
Regards/Gruss,
    Boris.

https://people.kernel.org/tglx/notes-about-netiquette
