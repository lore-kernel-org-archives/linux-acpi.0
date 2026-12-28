Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.70.43.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798466471;
	b=O1E+zn/cXMiUmG6su9vAg/pjvPqGJd05/pfLI5A4ZKo7V0UVNSN3xu+NRiGp7Yaxnhcw
	 0OQfTtiBhwLXmbtcxejQMB/0mwTpec5HkTQ02X5KT7umIg3zcVDppT+LWOsQMsVMmAkkr
	 1I+6DhK7MAwIfufz/0rqro9hcbu+/Rwoz93cAxLtt8bHNTitNAC6pkakQ1WCQk+yIizU5
	 zcBLiokDNUI1UloruqwGz57NdaSxT2+OFauxLxS/A6hkXEIl6TmTk00LGwWxI10srxkGl
	 f2AMP1GYY+9DZ54+uhwzGZQ5YcJuoPE98o/zGxSathPPkHmGZLlnO8GSd9SYlTH2DgQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798466471;
	h=DMARC-Filter:DKIM-Signature:X-Pm-Submission-Id:From:To:Cc:
	 In-Reply-To:References:Subject:Date:Message-ID:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=lxOfbTaErQAPTtvd88PN43S9ZOXpjSET3isXAKR960U=;
	b=3I1ZV3K513nAMLwMSz3nPIwhkxmfXVCPloFSKA7JA+2zg8tXbs68x5TN6dsjlHXIYASx
	 z1pKW9co8/MgdcsGUyN9z8vIiFQVhNXHQy8LOoxDgayCubW1xENMg14200KWJqTgqA9/A
	 MYrWXG13QNUxDdNhyua4jcc3kM8wU4vaaAsxLoBbpb6cMYpqQPCrLkf9P+6TfPJCjWpiR
	 BIWcMBQhr0wetAw64Bjp7XIOyBV0KHvzvjm64ZZYUIQvPbpyQNan83Wmtm+g49C5XkwME
	 wj7b2dqhtMFiQUAHNSupez8bszVWLtERni3vHxCajQ+qMKibrmpiFU9zapKStkblwSA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=saketsawrav.com;
	spf=fail smtp.mailfrom=saketsawrav.com;
	dkim=pass header.d=saketsawrav.com header.i=@saketsawrav.com header.a=rsa-sha256 header.s=protonmail2 header.b=pKD1K2go;
	arc=none smtp.remote-ip=185.70.43.171
Received: from mail-43171.protonmail.ch (mail-43171.protonmail.ch [185.70.43.171])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A5535606A31F
	for <linux-acpi@vger.kernel.org>; Mon, 28 Dec 2026 14:01:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A5535606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=saketsawrav.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=saketsawrav.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=saketsawrav.com header.i=@saketsawrav.com header.a=rsa-sha256 header.s=protonmail2 header.b=pKD1K2go
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=saketsawrav.com;
	s=protonmail2; t=1798466467; x=1798725667;
	bh=lxOfbTaErQAPTtvd88PN43S9ZOXpjSET3isXAKR960U=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date:Message-ID:From:To:
	 Cc:Date:Subject:Reply-To:Feedback-ID:Message-ID:BIMI-Selector;
	b=pKD1K2golBKwW2K+Rn+JXxq9InXdLMw30/adgRJjDSsdtSj9r8qlqMsyGnQeTufYf
	 DuHXX93QBSRHMLKqXm0BrvEWzgY5hfCfkKxQr3z+IySllUiVWhiMB4UCrt7B9a6OLO
	 fNigkvhU7hDuteWrxojQeIMlegLrPQRh1WaZM2jpzDHhGHm1tlqAjB97eFuCaD7sV5
	 64sGtzCpwdeMDdIOeE0JVSmYpfmIcTPX0VgQOAsrYlLU4CttrbOUxw6LGbNX6jDZG6
	 VfQdpOq6tSM/Mb4Z1llvLRn0kTHnT9y64s2orb2flZ+2sl3DTlasQTmEb5ZPDa2oPc
	 +jxhYfwnJvxAg==
X-Pm-Submission-Id: 4jydKX2lhVz2ScNl
From: Saket Sawrav <mail@saketsawrav.com>
To: Xianzhao Yang <xzyangplus@qq.com>
Cc: Rafael J. Wysocki <rafael@kernel.org>, Len Brown <lenb@kernel.org>,
 linux-acpi@vger.kernel.org
In-Reply-To: <tencent_AFD7F598BBC2C794E71F582C8C2725E6CE07@qq.com>
References: <tencent_AFD7F598BBC2C794E71F582C8C2725E6CE07@qq.com>
Subject: Re: [PATCH] ACPI: x86: s2idle: Use revision 0 for Microsoft LPS0 _DSM
Date: Mon, 28 Dec 2026 19:31:00 +0530
Message-ID: <179846646057.3987097.7299066755994573168@saketsawrav.com>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
X-Mailing-List: linux-acpi@vger.kernel.org
List-Id: <linux-acpi.vger.kernel.org>
List-Post: <mailto:linux-acpi@vger.kernel.org>
List-Help: <mailto:linux-acpi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-acpi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-acpi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-acpi+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

On Mon, 28 Dec 2026 13:59:16 +0800, Xianzhao Yang wrote:
> Pass the revision explicitly to acpi_sleep_run_lps0_dsm() and use 0 for
> the Microsoft UUID, while keeping rev_id for the vendor UUID.

Hi,

The Acer Predator Atlas 8 (PA08-I51) has the same problem. Its firmware
also accepts only revision 0 for this UUID, so the power light stays on
during s2idle.

With this patch on Bazzite's 7.3.9 kernel, the light goes off in s2idle
and comes back on after resume. I tried two suspends, one of them with a
game running. The kernel reported 286 of 288 and 168 of 171 seconds of
hardware sleep.

Tested-by: Saket Sawrav <mail@saketsawrav.com>

This tag may help with backports:

Fixes: 073237281a50 ("ACPI: PM: s2idle: Enable Low-Power S0 Idle MSFT UUID for non-AMD systems")

Thanks,
Saket
