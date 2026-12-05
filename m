Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796504434;
	b=dsfxq93zN2Q3xiachQFCeG0vQQ3ZBwqHa8GumVLMbL8aZgxxV91aAVSf5Ndbtjcb2Y8U
	 xgpVJWGPvKsjaiTPzW2B3BMCJhpDNAa5Ckho3QK3oUK70ASsDSF9bR54dfjkEODooTcNs
	 MGbUDSePlTOBAAs//FBXc4yLwIYTp+w0ii4dbdId1pdcoOFvw8ZdLDsWBP+KTZEWPSQ1y
	 f0JoQfpmrFIVDtEHq6tisBcJVUAcJcymlHGw/3J2vLnxfo5bOjD6vZzP/IctXdaWevyRx
	 /9vFpvlT/O9yUNSsQh8G6JwJz6WBupjqoQiir+W0AKDZ6d/CjBMtJJ1D+fnb37syKYQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796504434;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=v2SpbL+7T/uiHjQJvC+OHpwBHCXjI11gIc4WUwjU0Q0=;
	b=VVFWlqzs/OilKw4qQdiSaxiuyIq/WZIfTqsj4AZlOlIV6ypv7q12XqN3usFt8BNTYYp6
	 BBxPR3Ue2IgWKn3p1tssc3NIUfaQd6xaYbrhiMAFF93I7Tdq41onxBLGXVa0TrpCqxVjU
	 w8htkD0ib5JKQYAgyZsiMOfEPJLGLiMJijh//7iiJo8SoUeI8Lo4OrOdRKgPB0H9P2i3e
	 8UecITPaoDorkdPLew0RVG3KTri0QZbmVlSQBEqxPjIx8KR4t9mH7JnRelHIstmdGZ4XM
	 Hq0RNbMcuSqYMyIE52wADYpfjXllpp1RV4NK/N+Yyh9qBSDE4M/NOF9vRe/7Z+pS9Rw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hGSlMRJX;
	arc=none smtp.remote-ip=74.125.82.174
Received: from mail-dy1-f174.google.com (mail-dy1-f174.google.com [74.125.82.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 47124606A31F
	for <linux-acpi@vger.kernel.org>; Sat,  5 Dec 2026 21:00:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 47124606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hGSlMRJX
Received: by mail-dy1-f174.google.com with SMTP id 5a478bee46e88-3874cf36e63so3040058eec.0
        for <linux-acpi@vger.kernel.org>; Sat, 05 Dec 2026 13:00:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796504433; x=1797109233; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=v2SpbL+7T/uiHjQJvC+OHpwBHCXjI11gIc4WUwjU0Q0=;
        b=hGSlMRJXOnDZAsUsOqDAb3nPQkLCb72IbM3/8cHglPFEe5ZyXBGvZ/OJmryEsj4CT0
         z1nitjr129APzUt6gunAAun84rxFJoo99mOno1OHm6pb0kx9mde1WDbbAa4vgUqohm4e
         Nlfo0kRqHXcCEZUcnXBrSh7vhg0/mNjJODrVMYLz4jsD4pY4eQbnYeWZBIS53GbL/1QP
         uoqhhDTViNyikYcsfKQiWg6lgP13xiaMWF4hbckkJlKxY9zbu1iWZGxefoQftZRJxjkP
         kv52qG1SQsSswlM9ymKuMXh2F3zcEZ0/8N1ws2ZT/n3lpSBGL16tyMDI0Uz5bVrjE45L
         PNlA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796504433; x=1797109233;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=v2SpbL+7T/uiHjQJvC+OHpwBHCXjI11gIc4WUwjU0Q0=;
        b=nMZgXECPgEAF3BnSQhl01ZD0j7FdLEaIOndi1djqVkEdX8tNJFhHj0cBSi0kea7HPs
         ZhGkHcWLLPVTfU1My0A+CcAv2e20IuM8qnXudmvuBzhjsllsMcRb6xrd8qbBUoAk0SCx
         0FTAFeuZvTkso9eqgt2YjHGNg+ZZLqFx6vaqonsyUbz4e2INsUZf4DT5b6PZBNGSOyAS
         wriiLI9kFb0Yy5nZfk8ohWt5/6jz9Hq8KQXJEY8kUNhbTbtcsFtpsgIHuQafi9KxCQrO
         JErvkWGbkiFmJPImPEZyq7zs04hEbRDsDQV3dSqOfSpF7sVfYTUTT40k2AjUex68WF90
         YSog==
X-Forwarded-Encrypted: i=1; AL+hErGumalfDQ4BXaDsOJNFPNE1m5fqw2MiCl4NewPO120G5rfPKaMwRlA4fLm8/6YnEnpAVZ6neQoVrH7n@vger.kernel.org
X-Gm-Message-State: AB4q+uFrIwGdTJoL/B4sj6Be0hLvQnJvUAkPmkt9/4AC5+ZimEfRLoXO
	GXeNYuzfHEXmPh1JAyHaA+FtlMFLfvu/iaULJLEYeM//Bj9HbnEHb+nb
X-Gm-Gg: AZFdTZeSS4O4tXcurcwGU22SrwK/sH99pPoElF344AVd3MjVgNgqtO9bbF44HXVqLRv
	NAtDSJM/JSKHQ0LLpf8g6Fr2IPxUintF3TFI3N2laPVWOX2sq/lPvWzT9vcVGOzsoIKrig8ATkS
	eniDXrbnufCWn6z6WTJUqwm6HkmGBvElDi2l6MmEQBGQBzuVNqlr+M/bvbuEe8pIYZAeKdP98Ng
	zjijBVlYcc0reznoNgl0fckM7yElqILJj31qfC3ewLcs5pft8nShWjJSb3MKX6yFvfYnN9sew3R
	c6vwFKyeFtUBrUSBMA5zKktlFJ+gm7dqO1edq7bqlkBqHl57fc+dJ9d0wpAq7MSQ0wxO/Z5HP1e
	y9o5MTmrIuvSYuhcFbz8NpfF65SR0PeuLY1VBM2ea6L7MIm7+ayZTdvcvvVV8/mWXvnx/2iGCuF
	cyMYoT28/6zlB/bTWrw2bbjRndTvYJMVpSLTRy9E8y48LsqHmglsnFlaYyuCZj2vGP9pnDtojt4
	dFdEmzumKqUFpW+W8ZqN0q8ebhWOom11qCzz2cospXrqxwT1u/JgfPdkCtjWCNiLmlMftq6ZkhX
	fiQHB6vzwFCVuUaMWCGdnA==
X-Received: by 2002:a05:7300:104:b0:384:3123:a0cb with SMTP id 5a478bee46e88-3875216a3cbmr5843169eec.27.1796504433278;
        Sat, 05 Dec 2026 13:00:33 -0800 (PST)
Received: from cachybull ([2a09:bac5:49f8:372d::57f:56])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875218c602sm31438235eec.7.2026.12.05.13.00.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 13:00:32 -0800 (PST)
From: Cesar Cibrian <cesarcibrian.ai@gmail.com>
To: Dmitry Torokhov <dmitry.torokhov@gmail.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	"Rafael J . Wysocki" <rafael@kernel.org>,
	Danilo Krummrich <dakr@kernel.org>
Cc: Johan Hovold <johan@kernel.org>,
	Andy Shevchenko <andriy.shevchenko@linux.intel.com>,
	Daniel Scally <djrscally@gmail.com>,
	Heikki Krogerus <heikki.krogerus@linux.intel.com>,
	Sakari Ailus <sakari.ailus@linux.intel.com>,
	Bartosz Golaszewski <brgl@kernel.org>,
	driver-core@lists.linux.dev,
	linux-acpi@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH 0/3] driver core: swnode: fix release with shared primary fwnode
Date: Sat,  5 Dec 2026 13:00:24 -0800
Message-ID: <20261205210024.16205-1-cesarcibrian.ai@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261202-swnode-shared-primary-fix-v1-0-7ff23caaa1ed@gmail.com>
References: <20261202-swnode-shared-primary-fix-v1-0-7ff23caaa1ed@gmail.com>
X-Mailing-List: linux-acpi@vger.kernel.org
List-Id: <linux-acpi.vger.kernel.org>
List-Post: <mailto:linux-acpi@vger.kernel.org>
List-Help: <mailto:linux-acpi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-acpi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-acpi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-acpi+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Hi Dmitry,

Tested on an Intel LPSS / i2c-designware system, with the mfd-core
software node removal reordered after platform_device_unregister() on
top, across 10 intel-lpss + 3 i2c_designware unbind/bind cycles, as
well as the platform-device-swnode, property-entry and
software-node-links KUnit suites. All passed cleanly, with no sysfs
duplicate-filename warnings and no -EBUSY on rebind.

Tested-by: Cesar Cibrian <cesarcibrian.ai@gmail.com>

Thanks,
Cesar
