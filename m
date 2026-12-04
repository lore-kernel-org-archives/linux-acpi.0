Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=162.62.57.252
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796372970;
	b=CgAJtX4NQjiIlnfu276Ylm3FAaT+T2IygXWF36SDQKwy2FHFrEA9t6FyenixT7OXyVq7
	 tAdv/9hG2xB0ZrcWyld8Ga/wUvG/8p2+s6nUQjxSSOd15RENGzaR9cXSyWgbEdTJ7pSOR
	 gxqAlUMH71JC6k/z/mFDjlUyHCEheH81crPzGhOZ9aF+zJNDtjkYjyA5YUjlVn8G0lXHK
	 a6VToXNAJdzbLqIjL6Ejv6cgdIL6fskj9D2mrPcoQat5trJl4iGqoVukzuQkB3RQ+TUfj
	 35aujpTPdiOZZIte4BGswMRxpaB3Yh2uVaRWWCo/AVIzmDQdm9IKgjrJLhlkI3r/nCg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796372970;
	h=DMARC-Filter:DKIM-Signature:Received:X-QQ-mid:Message-ID:
	 X-QQ-XMAILINFO:X-QQ-XMRINFO:From:To:Cc:Subject:Date:X-OQ-MSGID:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version;
	bh=wwqa5s41KVFB9XQzhgMkpBpUOTP9W//eyLw/FGvdlnQ=;
	b=Kp5qGAQO8I+F5kvN/kI7B8Cg0hGsL+S5AWupte9BT6VZFkmslrZqmKkljnFmnLrp0LtZ
	 wTi2ytbiRBx3CHNg9qh4BN7F/L4JXXpNjc6akVt85hKuOM9XG1GCSgmNSIjGZxHf1fuD+
	 DGjDWhoF1yDF4xo6vdn5vYYZprYE3Q/Xt8t8reOpeIrZayQq1IMwFwjsTjTDi3Fa/AA4s
	 vhxdLK7npt7zk5smJzTtY8y458jt1yz+6zOToKbIx29Ib39PSPNLnrk5DWfjMBsDe5gHC
	 oovtbb7yvoPR9Phxh+6/Bh4foncBXkPYnYNMTVekDXkj0H1h7E6YqVc9GLUsuJNveFQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=foxmail.com;
	spf=pass smtp.mailfrom=foxmail.com;
	dkim=pass header.d=foxmail.com header.i=@foxmail.com header.a=rsa-sha256 header.s=s201512 header.b=S1m8SdYv;
	arc=none smtp.remote-ip=162.62.57.252
Received: from out162-62-57-252.mail.qq.com (out162-62-57-252.mail.qq.com [162.62.57.252])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 906AC606A322;
	Fri,  4 Dec 2026 08:29:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 906AC606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=foxmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=foxmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=foxmail.com header.i=@foxmail.com header.a=rsa-sha256 header.s=s201512 header.b=S1m8SdYv
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=foxmail.com;
	s=s201512; t=1796372962;
	bh=wwqa5s41KVFB9XQzhgMkpBpUOTP9W//eyLw/FGvdlnQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=S1m8SdYvQprrEc1zdw4zKKELLh+aSMVc+XgBApPo3NzzQAlFR0Z/+cRRQH1nVuR3Q
	 3hW7gNiqD+rq7LMXmcJf8frmVLWKaHNQGZlW6SVTR0GxTGm2i5mJjS2/QfkPRvIHv8
	 CWkpyBd+AOzGnFGaF+/K4mDgNUJwraVp0BuTqMFc=
Received: from [127.0.1.1] ([223.66.55.193])
	by newxmesmtplogicsvrszb43-0.qq.com (NewEsmtp) with SMTP
	id 7543BC24; Fri, 04 Dec 2026 16:29:20 +0800
X-QQ-mid: xmsmtpt1796372960tg6a1gzyz
Message-ID: <tencent_44855C92B1AF8A9BD1A820DA2D14703EA807@qq.com>
X-QQ-XMAILINFO: M2SvzgchpLqfk38vXt63LrnmmCXpPUnqTqrBEw06tLvgZGJK67thOJ25cYqWFE
	 /AoWnak+ZkW1NLDR9MqGLnPshtciggOLNoQJ99Kn7IAoeeQPYAOmzgWr+vwSewqCIigncl9pHmsb
	 h41jRqXt9KKb3dBmOvMySL3yGZrvEh6NNpIoyFYW985nUrBHFPRn4hSVkCguYt6TCYeIuWcRIyrS
	 M5ojdW7xKE7AzxmJr3qvoUgcKVPvKI3zHJ6TiYIgaddTqKcznHm8ym2DTpHnD+ylCgVISIZ/6Ail
	 ALppiuaKDS7bjZYrwFNqh6uiO+4j0uSo9fmXr0CpGOxa/iK7Djnx2Bl7/+8bFb4gxpl5i2wI8P3b
	 IzzsJ7ILi3DdDBpPQtyHV/35RUFL6oDwh3LhSiFQhq8gdJwUq+Z7XLiLK+CyQpy9VR1Sc7Hj8icY
	 oYgY7ucpO8wYOU59eeMlDsz9KOni5wbcXvMqctVJoUWFLtcyEsNx1w4T0GVlzzXRbpbrEhFOTnDW
	 VOHxt7kG2xDOj4k69TDpyh6Fslgb9nqE/Bed5gYY4kz1Gh29gqaHjAGE4dhIc0ATbrzy7qaoTYcH
	 h/14VvoRjohURpoCl//exj9tye86+ImDmFnjij9Abd9yoncw17sHiFHH0i6so6KjgfOCAOqa2xxN
	 4WKEwBZybzYLXzIM+Btdk9vjH225rqS/Xj3r2OwqqnEnKDMPL6a8xnwuVAMTFbRY7IJ0ABzULvWa
	 4ikuZ9Gs1LvyLtbFR/nygUrcyZ9hpNYjHkZNzbyVKvpLNzcmI2F9DOdv/Ca+9zhCDB0nMulzXvcM
	 OWpipxhNJVTYO/etzT/RsCjiNLPL7soymcoLBBHG8vYhr7UDvuPCkvJaZRRl/OQ4E7ilcB7GWvw7
	 rd31zqZipHnqAsariuKGrlOXUnTSyaB0nBylrME6br8L4yXg5HeSS6aca4sXeWRFjl09Z/sqQ+i2
	 gtMXzcnhIOMBfJm2yqL/yJqKXTtZVfeMy0QIic627XMXLznSzT4BYhlmTGSYg4QYMfhHztiQ807S
	 bupoHKWI8qCNBSXy0YybEjIkQLURlg3zPaMBBaD268GraQ54htopVimxlZaDk=
X-QQ-XMRINFO: Mp0Kj//9VHAxzExpfF+O8yhSrljjwrznVg==
From: Wu Zhipeng <zepwu@foxmail.com>
To: Alex Yeo <alexyeo362@gmail.com>
Cc: platform-driver-x86@vger.kernel.org, linux-acpi@vger.kernel.org,
 linux-kernel@vger.kernel.org,
 Ilpo =?utf-8?q?J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
 Hans de Goede <hansg@kernel.org>, Kenneth Chan <kenneth.t.chan@gmail.com>
Subject: Re: [PATCH v5 0/2] platform/x86: panasonic-laptop: add
 platform_profile support
Date: Fri, 04 Dec 2026 16:29:20 +0800
X-OQ-MSGID: <179637296008.216332.554137886112178253@foxmail.com>
In-Reply-To: <20261203085856.1005881-1-alexyeo362@gmail.com>
References: <20261203085856.1005881-1-alexyeo362@gmail.com>
Content-Type: text/plain; charset="utf-8"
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

Hi Alex,

Tested v5 on the CF-SV1-2 (BIOS V2.00L24, i5-1145G7), on AC power with no
userspace governor running. Both blob hashes match the posted series
(06b45043d81e -> cb0b9bd49e38) and the built .c is byte-identical to
patch 2/2.

  $ cat /sys/firmware/acpi/platform_profile_choices
  cool quiet performance

  target        CEFM   EPLE   read back
  cool          0x0    0x1    cool
  quiet         0x1    0x1    quiet
  performance   0x0    0x0    performance

Both write frontends behave the same. The passive+unlocked combination,
written straight to the EC, reads back as custom; the ABI rejects custom
(EINVAL on the legacy node, EOPNOTSUPP on the class node) and max-power. Two
s2idle cycles kept the profile across resume, and a write after resume still
reached the EC. No module, ACPI or resume errors in dmesg.

The 3x4 AC campaign on the same code reproduces the lever: about 10.1/9.9 W
locked versus 24.2/25.2 W unlocked, with the fan toggle moving temperature at
equal package power.

Evidence: tag v5-test-20261204 (v5-ac-4state-20261204 for the campaign) in
https://github.com/numuly/cf-sv1-2-platform-profile-evidence

Tested-by: Wu Zhipeng <zepwu@foxmail.com>

