Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797658043;
	b=FUXGcDV7akoNAmys2WHQVeW9hTwNr0Od2PofCxii+BYOc07AMIk6txRnw2KBqdFexzVG
	 +/9E+8JG2zOI2N3aoweGiZC2MO6LyvZ3C9ZrUEy/CrLxLsWEuCf50QaTXGLqQstgQmZfc
	 YdPFqVcbblIPIvM+Tmyu1YOIK8erUVOKIXmySFs+CGB2gm8p9jiOw3LX9WuUo9PFojdXh
	 ELFEja4aEr8bh/Brp6BHCtgQtspbbm4OlBPgH/tiT9Oii+jHdQAFlJthZMhNxTWYVETT6
	 SUAV9p10cCCMnsvCo0lGiNQUkMK3Bhy5yaUJMNglffSsSoC4eSVNUVdcBnAvGAgpA9w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797658043;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=7L4QYTs8szDw46rQrydk0UDsFqakIiJ5fI99ALScFNM=;
	b=1PHg2jYbNC3bR/7fVgwT9/3KPyt1qU+IXiRFRqMvp3NiKtnMVoK37ZiK4yssN0gW/COn
	 Ft65oW9/vLbbuR49LUOrXQAMuXudvv/ikz/3zW2Yaye/YD0yx8XZ3B1GQrhLkdqWQxCOY
	 N5mklNfkjVqbonifNUKu5tLY6uzvxcjaYcjjRIpHmDechiinoruNj6YD1EwAPjTBCfp57
	 dC+tqqBXw4qp5E66DlUg/7xejXLXfwLVx7MKZE9yItD/W9ITqniXCET4ggn1vgF/eTd5C
	 mFxYYWmYmh2t2NFxwpDq6/6zEo2coK2W5On3eJUfzeRyAA3H6YDyVR5lN3VDoKpemsQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BqehX90M;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D2619606A32D;
	Sat, 19 Dec 2026 05:27:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BqehX90M
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 67CDF1F000D9;
	Sat, 19 Dec 2026 05:27:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797658043;
	bh=7L4QYTs8szDw46rQrydk0UDsFqakIiJ5fI99ALScFNM=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=BqehX90M39EMWeTwAYB5ei2KP6gMzSbx5umkaSuCZesMmzgXgJT9Ah7eqiegKwv3y
	 2tqTtUZpd9rXa/4EAlyXCQbNRNH5wx4ydty0RXjPZxZ4DNqlz532nnLk82B//t77Y4
	 c8zG48p1w8xXaom9DRLlbde9RFoSNxLYrwaTCHuNT7I2vmgtLhka1Ubk6hPodAGYfK
	 D/mYTsDuKWSZdDLnzP/X2+MYfciifiQEGpsu0wkKn7hWV4mvhpXHH/AgSUc3vVnvcW
	 PaD2soXZiTU8uE9yrlyXEWivqoXwg2KXycZgkkCJzz6WSuWTMq0oDMkbFOZuWtbp2H
	 QbwSYQrGmV2jw==
Date: Fri, 18 Dec 2026 21:27:23 -0800
From: Kees Cook <kees@kernel.org>
To: Laxman Acharya Padhya <acharyalaxman8848@gmail.com>
Cc: "Rafael J . Wysocki" <rafael@kernel.org>,
	Tony Luck <tony.luck@intel.com>,
	"Guilherme G . Piccoli" <gpiccoli@igalia.com>,
	Borislav Petkov <bp@alien8.de>, Hanjun Guo <guohanjun@huawei.com>,
	Mauro Carvalho Chehab <mchehab@kernel.org>,
	Shuai Xue <xueshuai@linux.alibaba.com>, Len Brown <lenb@kernel.org>,
	linux-acpi@vger.kernel.org, linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH] ACPI: APEI: validate ERST record length
Message-ID: <1797489674.0b8c060af88ab8d0@kernel.org>
References: <20260728090930.31589-1-acharyalaxman8848@gmail.com>
X-Mailing-List: linux-acpi@vger.kernel.org
List-Id: <linux-acpi.vger.kernel.org>
List-Post: <mailto:linux-acpi@vger.kernel.org>
List-Help: <mailto:linux-acpi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-acpi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-acpi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-acpi+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20260728090930.31589-1-acharyalaxman8848@gmail.com>

On Tue, Jul 28, 2026 at 02:54:30PM +0545, Laxman Acharya Padhya wrote:
> Reject record lengths outside the supplied buffer before inspecting the
> record contents.

Sorry for the slow reply!

The stale data is a real problem, but -EIO breaks another reader.
apei_read_mce() walks all records with a buffer that only fits an MCE
record, and goes on to the next one for -ENOENT alone. With this patch,
the first pstore dump in ERST makes it give up, so the MCE records behind
it are never read. And erst_clear_cache() drops the ID of a record that's
fine.

Can you return -ENOENT for a record that doesn't fit, without clearing
its ID? Then every reader just skips it.

-Kees

-- 
Kees Cook
