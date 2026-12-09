Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796851275;
	b=gsIWYsNzuF83xXR5AyelYiNWdgij+ZzDGQr0pWNizlBiYwnV17VLWVVZfqXBh8RezdWd
	 j6ZRAlEAZdSoJNymj0U3JHsrxNtPHJuZHjwf/hzeHANV2Nq/QK2ObjMLCfChzDp4+z4Rn
	 /L2CUagiFYKvR25W/nKcA5O4rUdfX/BFvN7e+jyFM1GMfI+9EhqNkwWA4KkAx24cHmzWq
	 JZwwxP96hJxrBqPkJwySgjD8NnETkUwP1r4ikaPPi76eelUe3ZY0NoBXIiznLNvDkburF
	 R6QZzWhl2UlFnC+8vxAk06Ap2mzisuOEsQ52l4iVr/PmNRgrL1zaI//wvOnxr/ZGAhQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796851275;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=RHLiu846B9CQsqTK8kr6vvHNcoxX1GnOn+eV+xJgfXU=;
	b=b6y+Xdkvt2SWK93Gb5HmKnUSvwb7jvh+tNMATTiwvuNKL7Qy/9kVqDRHMhxV5l/acVX/
	 7CkOdaN8E7Vx4tJiOUMrv2xuDSkCmX3Gv1467qFy8u6WWafvMxS5nV6t/8u6BHqUn9Njx
	 E4eW5BALiRKCeyrOma4os12DAnoPuWXJSf5aTdLLWIznDfpGA4VDc3lFbSWJWMEslOdkv
	 saXybS6cVhEvklpkRtmVwyyrvKZALvua5o9STW0FrVA6RFY6kQW7gtd7IPrnpMWdPcNwC
	 CIb3Y8F19RGdnKl8suKfkzWfM61johBZeNFbSOfoDPJkXQiTNsltZtCnb/ecWH56Z1w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QQfL75BM;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 815AB606A31A;
	Wed,  9 Dec 2026 21:21:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QQfL75BM
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F3E761F00936;
	Wed,  9 Dec 2026 21:21:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796851275;
	bh=RHLiu846B9CQsqTK8kr6vvHNcoxX1GnOn+eV+xJgfXU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=QQfL75BMkT4NQYTQUDSb/vzBa7lkxR9m56kFncb6fSRCXX3cayEot+VfrEsMSbbvG
	 wZbfbvuYmN5sJhCiXq4MawG6NbwYmqcrrwX4J/qOcnsQaVdx4kQ0JFr41/K/ghYEjS
	 sad2rAJqe1L4app95Y7wwrykmJHHwUToVl33UuX9XA1CRCElJNPl+QHzSznJhDJkc3
	 Pi2GfVHMX4/CcM1XoSuWyyFedAHe/YeLFF2a/op6TxhDdSS6eP//fpf5Z3/wcL2jNV
	 q58UdK1Hixa8hQctvTuqRmR1ZSPCKvP/umnAxynrXXaht0yAZzfED7uZIpzLr/L7RZ
	 ++SeLdyeYB39Q==
From: Sasha Levin <sashal@kernel.org>
To: =?UTF-8?q?Christian=20P=C3=B6tzsch?= <christian.poetzsch@kernkonzept.com>
Cc: Sasha Levin <sashal@kernel.org>,
	Augusto Caringi <acaringi@redhat.com>,
	linux-acpi@vger.kernel.org,
	linux-usb@vger.kernel.org,
	mika.westerberg@linux.intel.com,
	regressions@lists.linux.dev,
	stable@vger.kernel.org,
	"Rafael J. Wysocki (Intel)" <rafael@kernel.org>,
	Salvatore Bonaccorso <carnil@debian.org>
Subject: Re: [REGRESSION] 6.12.119+: USB-A ports on ThinkPad T480 lose power, EC.PUBS power resource left off
Date: Wed,  9 Dec 2026 16:20:57 -0500
Message-ID: <2026-12-09-1-daily-reply-0002@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <CAJZ5v0jWJev99c7XEZfJ9owsLdaPAfKGsqfCaRw7ptF=e1zyFQ@mail.gmail.com>
References: <CAJZ5v0jWJev99c7XEZfJ9owsLdaPAfKGsqfCaRw7ptF=e1zyFQ@mail.gmail.com>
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

> So my recommendation would be to drop
>
> 5b9a6f177d60 ACPI: PM: Avoid initializing power management for
>                absent devices
>                (upstream b91ad39f29ce, 6.12.121, fixes the one below)
>   4c20b872f666 ACPI: scan: Stop calling acpi_bus_init_power() early
>                (upstream 2f4ddf2bd1ba, 6.12.119)
>
> from 6.12.y because they in fact depend on the mainline behavior not
> present there.

Queued reverts of both for 6.12, thanks.

6.6 and 6.1 carry the same pair, and Salvatore sees the same thing on Debian's
6.1.y (https://bugs.debian.org/1156818), so both get the reverts too. They can
come back on top of the wakeup power resource rework once that lands.

-- 
Thanks,
Sasha
