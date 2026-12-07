Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=65.109.113.108
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796678214;
	b=3eZ4k+9HPga1jXLDmWY1lrUhVVbVHg5xeGU/ATjUHnC6oR2EZsQKwcA8Ib+Z6WdvjNKN
	 JPigJVF0fHR/wkkLqVtWFSHFpFVn304tpC4CYE+WHusEp+mfMD7scZ9AZLGpkIQWTzYPL
	 1o1anKhT3LdzFM0f82MFV6nbSXcGJTznQh1QNMFutcXeygpTWpIShRnn9/Z3ZngJ7EHwv
	 9U2tHDkvs+Yc8zNh/BDhwSKr+aZO9kXpUBaxNhFvO/gepFUqCKpTkg6ezKERsI0dtrFFF
	 vCHDHsY8Ir0HhxAF5ZwZr2jIosUPJqzBf47cCzUSkDZ+E04wJ/dK8SdGIcBN7jeqtfA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796678214;
	h=DMARC-Filter:Received:X-Virus-Scanned:Received:DKIM-Signature:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=hFsJeWNzd4ny8v4lAo8GXc8NRAosXDxR1Np2+qPDnHQ=;
	b=E7Bx8Yyr6ROyXhlg4Aru8T5dNi6SRB/Ry+6S1cFVz/8VVKE2NRSOsSnzySyN1OjkY0Di
	 hPUlBPc/v8YfLdpz6czPzL+uPex+bRhIt4T0aXOCpAhwWtK6I5uY215fzc06JudxtjHWi
	 zLlAhf961NHrFprFHEAzB69Kc0tCIUBHjG1n4cad4jNUfPInRffsHClG3QBOQx8YGj5hh
	 rdtKwpuTDxm8op+qFKJc4iQ5JYIcj1yMYWIACE3E7Mkhp1Sar8Mig0cIhUfVm8rq60lS+
	 mhqzd02kqFUL40Ln5HRuhXkv8KivPs3xbmWsLGt4Ch6kRytkjlpgeCMP4gtWhJVmCLQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=alien8.de;
	spf=pass smtp.mailfrom=alien8.de;
	dkim=pass header.d=alien8.de header.i=@alien8.de header.a=rsa-sha256 header.s=alien8 header.b=D7al+cn+;
	arc=none smtp.remote-ip=65.109.113.108
Received: from mail.alien8.de (mail.alien8.de [65.109.113.108])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0EAAF606A31C;
	Mon,  7 Dec 2026 21:16:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0EAAF606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=alien8.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=alien8.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (4096-bit key, unprotected) header.d=alien8.de header.i=@alien8.de header.a=rsa-sha256 header.s=alien8 header.b=D7al+cn+
Received: from localhost (localhost.localdomain [127.0.0.1])
	by mail.alien8.de (SuperMail on ZX Spectrum 128k) with ESMTP id 857FB40E0232;
	Mon,  7 Dec 2026 21:16:50 +0000 (UTC)
X-Virus-Scanned: Debian amavisd-new at mail.alien8.de
Authentication-Results: mail.alien8.de (amavisd-new); dkim=pass (4096-bit key)
	header.d=alien8.de
Received: from mail.alien8.de ([127.0.0.1])
	by localhost (mail.alien8.de [127.0.0.1]) (amavisd-new, port 10024)
	with ESMTP id zK7xWkv-zzaJ; Mon,  7 Dec 2026 21:16:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=alien8.de; s=alien8;
	t=1796678208; bh=hFsJeWNzd4ny8v4lAo8GXc8NRAosXDxR1Np2+qPDnHQ=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=D7al+cn+JAz9pdDgpH5X9trTdCnplrqPPI+8nA3QmVb/Ncby7Jy5XxZGu4Fs48G0q
	 CkOnjGhHynmOWTfF8ioNMJCxa8/2eSRWIe37N3KAMVf0kXzwIZMJ68rfUkao3D0quj
	 yHj3sCJzU3B15IoyufJ98a56vivPMzWavyzBAFMNDn2a0e3UwfXRvq6g02izKGU6Gf
	 /CnEMxxXqkjCdmxZm+vJqkXMcNQeTUA30kTTlLQO1/rUcF480FokqOz9mlNqiqmyj3
	 jNEJ0Gu0mGiQxFpl3HKbGcVER1k8zBm05uWgvrQhjHD4LplbifRrdnKTSjl0PtfMeN
	 fbNC2NYhIxPsbY3obhaNAzeMu2J8FOgmNB61M4lmEzVzVQWzv4ybyhCSpRaUujaKs9
	 0xe/fjDGxEXamHL4OErK6u94VjQO8mTs1SfGrZQB0uSqHhgs6ETi+b0LxaNQPptGzU
	 g3IMT18QXPV8rb47ROVWANEAf9LxwjTK7siUN4n9Y0HhqLieFu9wF/wQbtYuTlZRXQ
	 BAtuBpSzxEPaHdUznPOY1FrSKXqnxKTze+AxuZzM3VJ0w2R9cSyWXOZ3rCjZGA4sBW
	 vOnSZ9N/uOADdAbiCFYfTx39qLY358NYGHFt3e2PqHBzfdiAfEjOnteHQW/ziRN2V8
	 rnsFs8Fr4WznlWoikYd5N/uQ=
Received: by mail.alien8.de (SuperMail on ZX Spectrum 128k, from userid 1005)
	id 291C740E023A; Mon,  7 Dec 2026 21:16:48 +0000 (UTC)
Date: Mon, 7 Dec 2026 21:16:48 +0000
From: Borislav Petkov <bp@alien8.de>
To: Lee Jones <lee@kernel.org>
Cc: linux-kernel@vger.kernel.org, "Rafael J. Wysocki" <rafael@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>,
	Dave Jiang <djiang@mvista.com>, Dave Peterson <dsp@llnl.gov>,
	dave_peterson@pobox.com, Dinh Nguyen <dinguyen@kernel.org>,
	Doug Thompson <norsk5@xmission.com>,
	Hanjun Guo <guohanjun@huawei.com>, linux-acpi@vger.kernel.org,
	linux-edac@vger.kernel.org,
	Mauro Carvalho Chehab <mchehab@kernel.org>,
	Qiuxu Zhuo <qiuxu.zhuo@intel.com>,
	Radhey Shyam Pandey <radhey.shyam.pandey@amd.com>,
	Sergey Temerkhanov <s.temerkhanov@gmail.com>,
	Shuai Xue <xueshuai@linux.alibaba.com>,
	Shubhrajyoti Datta <shubhrajyoti.datta@amd.com>,
	Thor Thayer <tthayer@opensource.altera.com>,
	Tony Luck <tony.luck@intel.com>,
	Yazen Ghannam <yazen.ghannam@amd.com>,
	Ying Huang <huang.ying.caritas@gmail.com>
Subject: Re: [PATCH 00/14] EDAC: Fix 14 critical and high bugs across EDAC
 core and drivers
Message-ID: <20261207211648.GAaxciQLL8GrIjIwok@fat_crate.local>
References: <20261207191843.1919506-1-lee@kernel.org>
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
In-Reply-To: <20261207191843.1919506-1-lee@kernel.org>

On Mon, Dec 07, 2026 at 07:17:12PM +0000, Lee Jones wrote:
>  drivers/edac/i82875p_edac.c   |  9 ++--
>  drivers/edac/thunderx_edac.c  | 79 +++++++++++++++++++++--------------

Those two are orphaned, you can ignore them. Versalnet has a set in flight
which should be fixing all Sashiko complaints, and the others have
maintainers who I'm hoping will holler.

Thx.
