Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=143.55.232.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797559531;
	b=vlODrUf9bSofQZa2gU1vp+noIKxEZG12NwjM6BBVNUICUKLBnf2WbANVBtNV8tbrI50c
	 7F9QYGpjvk2s3W18ET0V8keFrSJ70qLFo75uBID5IjHe3n8y+wIt6nUdoOUwvmRAglxU4
	 2+cUONnDmmUFBDaXBHr0/qu/7jMODk37RwyiLhb7vtALGrnPGn3igkT0nk1a0+LOdxS77
	 /evnIOMgpZVsKLtvLFsGdlhSDLh7ohMnHEVPvWjDP3TFSA4lhrVuAN50c72mjjzntr30e
	 4if1xiesnH5+xSZBEHcoAj922NdZraiqE70SS/019ehDoMlUl53nunCAhUDPsXPDfQQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797559531;
	h=DMARC-Filter:DKIM-Signature:X-Mailgun-Sid:Received:
	 X-Mailgun-Sending-Ip:Sender:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 Content-Type;
	bh=N1b2knRFSlX6Rb+EbN9MKQ7yotMd3qG1arAycKisIuI=;
	b=r2IiE9WhdjpKxGzzpPvB+pKLk4l/vyw8sv2SRfYUdJir4kcXYMQUmCyLjy1sEqyj6cpS
	 4/8PyhdvXnJj4kHqb4eOSWFsX0dNuXJrUgTwzvF+uqsYxprfteYmmcCD9k9jGVZIZe3d2
	 +LNeduZatbLyrA12mOau8fx2LInRSbD7kc+E9Q3kuhHg5QWsrb8p6MJZDeR5e3zQaqj10
	 SKtEUWplwJi8n0kNFj9mx+LFYLBppFKau8EZM2atKpDDqriMmAIW46yYbyhRWgem/Qtim
	 v0sWw7aPlqZ6Wl74B0+kSGVPsd1my8lCvvMxedyRGHjhEHW89gxU1bd7K7Bz4uhx7bw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=elijahmock.com;
	spf=pass smtp.mailfrom=elijahmock.com;
	dkim=pass header.d=elijahmock.com header.i=@elijahmock.com header.a=rsa-sha256 header.s=k1 header.b=xhzaynNP;
	arc=none smtp.remote-ip=143.55.232.4
Received: from v54.v5f06b487.use4.send.mailgun.net (v54.v5f06b487.use4.send.mailgun.net [143.55.232.4])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES128-GCM-SHA256 (128/128 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 6172C606A68F
	for <linux-acpi@vger.kernel.org>; Fri, 18 Dec 2026 02:05:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6172C606A68F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=elijahmock.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=elijahmock.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=elijahmock.com header.i=@elijahmock.com header.a=rsa-sha256 header.s=k1 header.b=xhzaynNP
DKIM-Signature: a=rsa-sha256; v=1; c=relaxed/relaxed; d=elijahmock.com; q=dns/txt; s=k1; t=1797559529; x=1797566729;
 h=Content-Type: Content-Transfer-Encoding: MIME-Version: References: In-Reply-To: Message-ID: Date: Subject: Subject: Cc: To: To: From: From: Sender: Sender;
 bh=N1b2knRFSlX6Rb+EbN9MKQ7yotMd3qG1arAycKisIuI=;
 b=xhzaynNPAfsgj8wE43FGshDmHj/zig4Qks0SeplxYzkZVE029HdSh+InkaaLRkrYu1gerNwSe9efUq+mDK72L/LOg3aMOaZJ6pXFT6yA4xoAGwbJ3I4+Nf4PdsYvCTkb0He1FZJJKHY8n9JH5Z93QsjdVT4Ppet7ptLctcbZzic=
X-Mailgun-Sid: WyJkMjhkYyIsImxpbnV4LWFjcGlAdmdlci5rZXJuZWwub3JnIiwiMzdlMTdhYyJd
Received: from mentatl04-3.localnet (syn-065-025-192-120.res.spectrum.com
 [65.25.192.120]) by
 674dbb4a01ce1b47e0409d5e769adc44054f78c97223e94877a71182a172cc30 with SMTP id
 6b2494e975200815c1c3d095; Fri, 18 Dec 2026 02:05:29 GMT
X-Mailgun-Sending-Ip: 143.55.232.4
Sender: elijah@elijahmock.com
From: Elijah Mock <elijah@elijahmock.com>
To: Linux ACPI <linux-acpi@vger.kernel.org>,
 "Rafael J. Wysocki" <rafael@kernel.org>
Cc: Linux PM <linux-pm@vger.kernel.org>,
 Andy Shevchenko <andriy.shevchenko@linux.intel.com>
Subject:
 Re: [PATCH v1 00/14] ACPI: PM: Fixes and cleanups related to power resources
Date: Thu, 17 Dec 2026 20:05:09 -0600
Message-ID: <YAiCx5KcRYuU4ZVO614oVA@elijahmock.com>
In-Reply-To: <5127992.GXAFRqVoOG@rafael.j.wysocki>
References: <5127992.GXAFRqVoOG@rafael.j.wysocki>
X-Mailing-List: linux-acpi@vger.kernel.org
List-Id: <linux-acpi.vger.kernel.org>
List-Post: <mailto:linux-acpi@vger.kernel.org>
List-Help: <mailto:linux-acpi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-acpi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-acpi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-acpi+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 7Bit
Content-Type: text/plain; charset="utf-8"

On Tue, 15 Dec 2026 20:29:20 +0100, Rafael J. Wysocki wrote:
> Hi All,
> 
> This series fixes several issues, mostly related to processing
> malformed ACPI objects and handling other AML defects, and cleans up
> some dusty pieces of the power resource handling code.

Do you want me to rebase my patch [1] to v5 on top of your series?
I notice you have the same logic in 01/14.

[1] https://lore.kernel.org/linux-acpi/20261213034713.7552-1-elijah@elijahmock.com/

Elijah


