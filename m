Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=54.254.200.92
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797502654;
	b=3t5il0cvtNPfmDgt6ndjC75yg3NhuOCiJQFWpGtM8INcLQDRqmEO8BDG1IGj+z1xhW/U
	 nhGJmxI18u49TUtRdFA6pIYaA9Ef4i4NcwReBEyRFgipoqgZZurHdKz4B/AqXJb6ANQie
	 K09MGE4qMpRvNpnB7CJqblplMrTI9iHWywF04/F0Q2lHKyVTPJcFXIMCdAvp9cQ0KhE8/
	 m2tyh6+5VpURYR9n9WKJTw6emOxb0GofOmdABCez/JloSIOyXDGcXFPXNst79EJdQPF+y
	 FXPE6trpyKTj5yk51mFL4MFUO2sKQjb8gDKiClkeQF8bwdrcAIpO0sNwJyMkwvZwvKw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797502654;
	h=DMARC-Filter:DKIM-Signature:X-QQ-mid:X-QQ-Originating-IP:Received:
	 X-QQ-SSF:X-QQ-GoodBg:X-BIZMAIL-ID:EX-QQ-RecipientCnt:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-QQ-SENDSIZE:Feedback-ID:X-QQ-XMAILINFO:
	 X-QQ-XMRINFO:X-QQ-RECHKSPAM;
	bh=Vx/687+ddza6xx8YWazrYTtsItHYtpke8CmRfnA4AOI=;
	b=YSws1TQr69UiiT3QZz1+PaDMznOGmRHnYS1QB42ZctX4vHjt2pV7wuLB47OumBpcbFMT
	 sKS2Lr0qGiiuc9VqjhmyXexfEW2Kc8Jkg1/Dk/bB56KX/0UZtOrp24tkfLjGfphxdzBbd
	 RTydCe/pMHLJ2YHizvfZpPvVNb0FFgHFiZczyyWNMLl9RWGRQM4E9IYgLqRh2EfRldV6u
	 xzaM58jmVhBxDVTlcdggXo7R5k60VJF37+nxzZf3gMJ7lmnqRQ1/YAJStlDaQ5YZ9lFAC
	 hTIY+XX6T7qYnqIQ36RiG+szwnuZMT/9iMdCFlmvX/mDjZm8lkeRG5Tmx4ESlLZBwvw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=linux.spacemit.com;
	spf=none smtp.mailfrom=linux.spacemit.com;
	dkim=pass header.d=linux.spacemit.com header.i=@linux.spacemit.com header.a=rsa-sha256 header.s=mxsw2412 header.b=cUz65jbx;
	arc=none smtp.remote-ip=54.254.200.92
Received: from smtpbgsg1.qq.com (smtpbgsg1.qq.com [54.254.200.92])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9FE36606A31D;
	Thu, 17 Dec 2026 10:17:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9FE36606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=linux.spacemit.com
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=linux.spacemit.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux.spacemit.com header.i=@linux.spacemit.com header.a=rsa-sha256 header.s=mxsw2412 header.b=cUz65jbx
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linux.spacemit.com;
	s=mxsw2412; t=1797502596;
	bh=Vx/687+ddza6xx8YWazrYTtsItHYtpke8CmRfnA4AOI=;
	h=From:To:Subject:Date:Message-ID:MIME-Version;
	b=cUz65jbxW20wYlJ6H86o0zPAJtutgbxp51FwIipRHkeNCEFBm8TWFK9L4Hxy2dSXX
	 AX8IdLm6PJvTd9COlMTkrZhVsasYslJindlIMTIO7AtvfYOhMRaGAhuklQ4rN5lPGi
	 vvhCSUIv7EHTY40NA/mXjKcLJRQY5L+V5gj+nciY=
X-QQ-mid: esmtpgz14t1797502589t94c673e5
X-QQ-Originating-IP: eRTCE7qA7LkPFsm3zhN1rspBUfDg9qAvkQHcphXx5VY=
Received: from work.tailfc8e48.ts.net ( [120.237.158.181])
	by bizesmtp.qq.com (ESMTP) with 
	id ; Thu, 17 Dec 2026 18:16:25 +0800 (CST)
X-QQ-SSF: 0000000000000000000000000000000
X-QQ-GoodBg: 0
X-BIZMAIL-ID: 10438083604493038623
EX-QQ-RecipientCnt: 31
From: Gou Min <goumin@linux.spacemit.com>
To: Krishnamoorthi M <krishnamoorthi.m@amd.com>,
	Greg KH <gregkh@linuxfoundation.org>,
	Mark Brown <broonie@kernel.org>,
	Arnd Bergmann <arnd@arndb.de>
Cc: Gou Min <goumin@linux.spacemit.com>,
	linux-kernel@vger.kernel.org,
	linux-spi@vger.kernel.org,
	chrome-platform@lists.linux.dev,
	linux-acpi@vger.kernel.org,
	linux-riscv@lists.infradead.org,
	devicetree@vger.kernel.org,
	linux-aspeed@lists.ozlabs.org,
	openbmc@lists.ozlabs.org,
	spacemit@lists.linux.dev,
	Benson Leung <bleung@chromium.org>,
	Guenter Roeck <groeck@chromium.org>,
	Tzung-Bi Shih <tzungbi@kernel.org>,
	"Rafael J. Wysocki" <rafael@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor@kernel.org>,
	Aurelien Jarno <aurelien@aurel32.net>,
	Andrew Jeffery <andrew@codeconstruct.com.au>,
	YC Hsieh <yc_hsieh@aspeedtech.com>,
	Ryan Chen <ryan_chen@aspeedtech.com>,
	Akshata MukundShetty <akshata.mukundshetty@amd.com>,
	Maciej Lawniczak <maciej.lawniczak@intel.com>,
	Wang Yang <yang.wang@deepcomputing.io>,
	Yixun Lan <dlan@kernel.org>,
	Chunyan Zhang <zhang.lyra@gmail.com>,
	Troy Mitchell <troy.mitchell@linux.spacemit.com>
Subject: Re: [RFC PATCH 0/4] espi: introduce eSPI bus framework
Date: Thu, 17 Dec 2026 18:16:25 +0800
Message-ID: <E70E1778B3DBAA62+20261217101625.2492362-1-goumin@linux.spacemit.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <fc08b0f9-feba-4635-b029-f1d865f0112d@amd.com>
References: <20260804115259.4065638-1-krishnamoorthi.m@amd.com> <9FBAA501C911673B+20261209141920.770591-1-goumin@linux.spacemit.com> <fc08b0f9-feba-4635-b029-f1d865f0112d@amd.com>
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
X-QQ-SENDSIZE: 520
Feedback-ID: esmtpgz:linux.spacemit.com:qybglogicsvrsz:qybglogicsvrsz4b-0
X-QQ-XMAILINFO: OQU/7PlyeDUPMQPx8qUs+dBP9nZluWWQKBwbkkxAat/QM9/VL7akZzfE
	uBa72+X19pmLSh3bPnQ6RAnjLEWL4u1HPaIOlNLJUEG84dIqOiyetlBSSW0IHWs1ChW4T02
	CEbQVSqvLqtKijWL0u8KTUrGga30KS3wAHgrWpcby+te6Wtnqzgv1ryABHjDBsl4zR0wAFI
	h5ZkybvlnRL/0XSqzN/kZcZuQtKxcN8PsIUXPGVTeShbjpbyx+91bQ1X1JWIEbEe/40iD/z
	pjV0l8gU9tnNTa5z4GldK8iMXZP6LCsmaNLK2eiAmXRPI7qSXSjsKWjX/H2Kky1Ee4K6Klx
	wu295DAAdGwpRLnU6iKnH0lEh/hhhpNKs7Ub5WIp+6MOiexmXR1fj2p1N7+hJSTai9r9L/s
	RYFP//vYvN4dWaC+pNE2CbkM2gPb8sNrUQZQZ1BqKukXlplNKjU0sIf1jlSsVmiLafw3Sew
	cZtH88625zDh+/rQXnPsh24mAT/ANEjq/geInaeBtLyplVeM3q+bbwJFEEF/YGPHjlvrROX
	iLKrV5wd8QVDgGbVswCpErF8rjCf3vWW52swt67DUoesTvLAyRKKJn3OFjhbaXoYRrhb1zh
	TyLFpaQDt2vUuE/zbhlktOvYn8EXG5sneYG0D7cdISJoQHpUbsdWXkioODB0xVrT4KzbeFr
	9BhKAqYifOLT73fCai25Y5LqOi3wkYdqHDpWQB6lAJ2xGQu7wOJDAuxGx5FF0dJ24l7qhYo
	pBf9+81c9x/9r6V4Q8e0hMFbVF6iLj3LApqPV3MtUKke+JSdQgfyWDtIUVQyWB3Yz9GyDvw
	mWV4udyT9s3KHcnJvSGnHlWTqiW7m0M4ugbecFYeXPxdq86UDkNVn/5PiCsJezvmJ5oS9wc
	rpD+oAj4trXLOf2VFGI4LaHyz2ewba5h52IZDAOx8IvoKUVZEObxGkyEes+MpUNGrMxmzPT
	tncwlj5QVTF9a/w2aHWpht17eF4ouUFcwu+AiQygcuyXv10Wg57HukT4Pz+AKV0f7pLoBFx
	z0iv4udnAuL/QMrDzbrFvZ07YLlteKpC9BVjrudGfnhzxRfrTyfL9Pp7I+k9/kDSRYSVnVl
	H4OJ8TJnbFYk5lYf0KCupQ=
X-QQ-XMRINFO: Mp0Kj//9VHAxzExpfF+O8yhSrljjwrznVg==
X-QQ-RECHKSPAM: 0

Hi Krishna,

On Thu, Dec 17, 2026 at 02:58:45PM +0530, M, Krishnamoorthi wrote:
> Yes. RFC v2 will be posted shortly and I will Cc you. It reworks the
> series based on the v1 feedback: a per-Chip Select# target with one
> device per channel, a per-channel tx() boundary with channel semantics
> in the core, and a direct ->event() callback in place of the notifier
> chain. Collaborating on top of v2 for window accessor APIs would be very
> welcome.

Sounds good, thanks for the update. Looking forward to RFC v2. Once it
is posted, I will review and test it on SpacemiT K3 and help follow up
on the window accessor APIs on top of v2.

Best regards,
Gou Min
