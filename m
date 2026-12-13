Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797193038;
	b=kR/ilaXZbx42fIVbQVcBfitOlN9wQlszfVAxtSeVYm1I5CrM6HH+2gFEdzKdSVlLwXt7
	 04HRMi2gqYErVEbp4hhoNv8KY5GQzRKdz/YVV5qC6b972ocD2y/aipROKbLg0BsBHK4fW
	 Rfld+wO2xBvG9V9J4b3GG1NhGP5Seif3vVIgCortC6GL6WNvICGKBRsxHUo5kKmtEUGSK
	 eAWt5ZcGpEici9lbJedwip5VkgnsXWdWBlyg5GwYwIx8Rt7uCI9z16a/DtjvJLup8N1/O
	 4XZ22chLdbt1+4yOLm32sJTzm9GfKN4ahAq/TpiXhK10PcoEYOghKFBrUx46/lFjWdQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797193038;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=RDUCNEPGLZsiJ6EfktYBRPrCEq7YlyMHgjvTQvOeXyQ=;
	b=INts4cBzBw6EkKJbUI/atuO54C/eSIlnZ9InLfq34OCkgzojw9+BwK5elrq1hiwcDIjz
	 qjxVnPMuAtV07M6d4Ax8ZR76drCFFZDzr4t23MhE+QwFu+Rgtv9qTYh0xAQ7Azlk7EVZ5
	 T2QnXrUbXeGKFEt8LeTmqlIp/zDn53yCgP5/s58rp9y09N46mGcXaCb19fo1SVvqic1ge
	 mt+eTZhnIyi3T+Z+5kvEIzS9NNGi/PS+of/exENWkupgOEWce3wnLxLyQA10MfZqefje2
	 rAsvmfguuJFdiBDHWF+xazmObAQnooOLKyC18Msf1gXJVm+dA+eXS6HH4pj+0omHulA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MqGM9KqB;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 028B0606A329
	for <linux-acpi@vger.kernel.org>; Sun, 13 Dec 2026 20:17:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MqGM9KqB
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3FA101F0157E;
	Sun, 13 Dec 2026 20:17:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797193037;
	bh=RDUCNEPGLZsiJ6EfktYBRPrCEq7YlyMHgjvTQvOeXyQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=MqGM9KqB/TUCE/iV5DKOSvk2zTzVFGHQtnnwn1z4Qw1OA4p8mBgqD6MTOuz3nRaUQ
	 doNE2bwzHWe8W727xsePjmautBTATefOgkS4YSh/lQBQCoJvqLSdTFDIMnXJCGSFd9
	 zgTX0WEeTFOMdl+koEJP3TExpzUhPEJXCcaP8kDYkEUeNcH28ri1cR2uYwya0mz62D
	 kA2xOceHcqlydWoY+xvMcgmsw68nFo2thjIgyfMOT8lIiyHRAt9X0svGnxfS8alExK
	 aSMTPahr9pq0IrgBHSEgqbC1mfVdCx89di2S8y+EKlJoqi+Ak+Zu/Gi3TCbwgFed8j
	 IG/4jQT5L3mFQ==
From: Will Deacon <will@kernel.org>
To: linux-acpi@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	Zenghui Yu <yuzenghui@huawei.com>
Cc: catalin.marinas@arm.com,
	mark.rutland@arm.com,
	kernel-team@android.com,
	Will Deacon <will@kernel.org>,
	lpieralisi@kernel.org,
	guohanjun@huawei.com,
	sudeep.holla@kernel.org,
	rafael@kernel.org,
	lenb@kernel.org,
	wangzhigang17@huawei.com
Subject: Re: [PATCH v2] ACPI/IORT: Use the correct ITS node in iort_pmsi_get_msi_info()
Date: Sun, 13 Dec 2026 20:15:54 +0000
Message-ID: <179717465605.1234666.5206260292928632884.b4-ty@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261201021048.568-1-yuzenghui@huawei.com>
References: <20261201021048.568-1-yuzenghui@huawei.com>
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

On Tue, 01 Dec 2026 10:10:48 +0800, Zenghui Yu wrote:
> The helper reads the ITS identifier from @node->node_data (the device's own
> IORT node) instead of the ITS node. The value contains random bits, so
> platform MSI setup can fail or program a wrong translate frame.
> 
> Use @parent->node_data, as iort_msi_xlate() already does.
> 
> 
> [...]

Applied to arm64 (for-next/acpi), thanks!

[1/1] ACPI/IORT: Use the correct ITS node in iort_pmsi_get_msi_info()
      https://git.kernel.org/arm64/c/2062fcd0acc2

Cheers,
-- 
Will

https://fixes.arm64.dev
https://next.arm64.dev
https://will.arm64.dev
