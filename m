Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796061996;
	b=wfzxSoW34t2np4GbyofDjr7wyKLRcREu9+5xohCAnwO+WNdWmVB9x5d3mIj7FYdIuSU9
	 mKm5lodDYlS8HeLs/Uhyns3d3kvx+gQVE5gWBlms3ZOmx0279Twn9e/ggPP6MwXBEogwf
	 nX57EuOjSSXZi5GkkbxPv2MJZ+ZGxBzSjhOPfjw+lDZ3mxqJ7lSkA5xZIHK3ysH82wEwn
	 w2/tsrDaKtSnEr0GO9R56vALdciUrIsgZTAR2GBOYnMWuUB2vOWgUksqfuEELelGjSh3d
	 h8Xx9bM7j8/peKJYZKB/UWU6fiUs08eqXZ47VQuQhqUGdexr1TwVgXDo2w+Tla4J5GQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796061996;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=M7ESwHfJtPtshIP4KKw6ccMSgqjbbbXNeWrlNIiqku0=;
	b=wYkkbBydGYoaxOVX7fQhlUKTK5uZrZq9yJjrb/wvUOVAtvdOmg+gz2AODZA72EiTTHSs
	 8bFbiuuxxvIrWUzlkwhGgihpGU6qWEUI3uL7DKjdpKGcuj4inzlOlAQhm1wTHtWnhWuGG
	 1If5ZfRuk+e2yd7QRHmOApZy4rb3Nq6pSNDFAsiT/6leSpGPezv2qHqYAGjuCsSa4+/Qv
	 8uVgULC7bEXzbxJCGxRs3MNpBkeIF3Ekr9LZG58TxENHv/O5ppNdcI1uluR2W+2DBe9P6
	 buLPgTvpiyBFoS+X1YnQCCnQmGUopu0Z7r1qiOnQdyATlxeXfYPThy5uhcCNu+xrXPg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Yo9ch8xD;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2573F606A31C
	for <linux-acpi@vger.kernel.org>; Mon, 30 Nov 2026 18:06:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Yo9ch8xD
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DE7E41F0089A;
	Mon, 30 Nov 2026 18:06:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796061995;
	bh=M7ESwHfJtPtshIP4KKw6ccMSgqjbbbXNeWrlNIiqku0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Yo9ch8xDdX37Fq8wMcaZLh9mkoYlezh+oRGCeC7J0xJ/PKLOTGlAP1aKnIF+xsvk3
	 LHeEAcM0U8XRZahF+3KQGui7DJLiwV1ymsZLCMeGrzi0sefCo2hH0kUUGzywGWcPNd
	 P14ICajhJUQBIYCX6Ft5MLqqQjqN3Z8B1aMX//fOqmQAK9XXp5DJUqOqqIl++mbO3V
	 z8m9xVZAFMLyW5XebyR7co0VP+E8s+MD5U1WmUAk1Ogh+2ng6gXZbBwVT4II7VKfr2
	 LusVsRES1yGDsVYzpmCB1m7LgCWXXUSdJQaRRQQSROhuckvlDEhYaIK3TI0h01/4Km
	 tUIM78xu8YNyA==
From: Sudeep Holla <sudeep.holla@kernel.org>
To: linux-acpi@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	Sudeep Holla <sudeep.holla@kernel.org>
Cc: Jamie Nguyen <jamien@nvidia.com>,
	Lorenzo Pieralisi <lpieralisi@kernel.org>,
	Hanjun Guo <guohanjun@huawei.com>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Will Deacon <will@kernel.org>,
	Dat Mach <dmach@nvidia.com>
Subject: Re: [PATCH v2 0/3] ACPI: Arm FFH: Add support for OpRegion Offset 2 (FF-A DIRECT_REQ2)
Date: Mon, 30 Nov 2026 18:06:27 +0000
Message-ID: <179606170975.2083267.7732348310240863898.b4-ty@b4>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261112-acpi_ffh_ffa-v2-0-575a9dbed22b@kernel.org>
References: <20261112-acpi_ffh_ffa-v2-0-575a9dbed22b@kernel.org>
X-Mailing-List: linux-acpi@vger.kernel.org
List-Id: <linux-acpi.vger.kernel.org>
List-Post: <mailto:linux-acpi@vger.kernel.org>
List-Help: <mailto:linux-acpi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-acpi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-acpi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-acpi+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit

On Thu, 12 Nov 2026 11:14:05 +0000, Sudeep Holla wrote:
> This patch series extends the existing Linux kernel ACPI Functional Fixed
> Hardware (FFH) Operation Region support to accommodate FFH Operation Region
> Offset 2, as introduced in the Arm Functional Fixed Hardware Specification
> v1.3.
> 
> Background
> ----------
> 
> [...]

Applied first 2 patches to sudeep.holla/linux (for-next/arm_fw/updates), thanks!

[1/3] firmware: arm_ffa: Share FF-A register field definitions
      https://git.kernel.org/sudeep.holla/c/a71528943a5f
[2/3] ACPI: FFH: Support FF-A direct request 2 calls
      https://git.kernel.org/sudeep.holla/c/cdb6ab1c9ce9
-- 
Regards,
Sudeep

