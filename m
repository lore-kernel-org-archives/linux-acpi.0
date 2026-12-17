Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797520136;
	b=IWqCYU14eOQx0kJ/Nj9Gu1j4cqM1zWzX4v91U/n8S+T3XZgvcf2Mw+1RdWLsqEkupwf+
	 +5aG6T6apalLRLiN6GFhMIq0M6vtKt4yOwLEVzuLmD08s89Nv3UA2vGr/KlyzIUFEmTvN
	 Jn7EkxGqTL2ye8EIqoetoej8wFlS+IfocWqXGvN6sHI/9mnQFx2abT15aJMfmkP1gdKGb
	 aWGhPLouNjz3Z8J9bTRo5Z7noaNmB9x/RgY4hTFuPCbdn0WmcfiS95XdOkbop97OsNo3u
	 cwAGSt+zJnS2gsFYHEmF1KQlSsOyvlZuPYIx1Cj/z8JpecZlUhFBLf8hxxQZ+B5ZzMw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797520136;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=HeHK19tGsq8yTAzCXxn0lAO2XttYdGaD48C20dsbr0Q=;
	b=wOF/EFK1LpmNz0tMhCaRKd3ut2EUHirzHNQixXwbfxiy0MjePMAZb/08BeY3ryhKYYxT
	 8xQfd10QnoDkoSSiGs2RF0rF6fzBXPoG2T9sMuiArUjlQpbDhN5r3PAft3F2fsa7XtpFk
	 U5mKH4+k8hSjJ4ZJreL+E8nzceI/PqMVL12Uv0aRtim6jFD/3BXJeMukj9pa0PpPtZ3NQ
	 bVGRqRDUKAM2Eb3b9os4WRLyUQ1odGTunpJV7gESoZI8PFfu5ju8CGiuaV8xq7dggyokx
	 LJEnbzB9MZSLpBWw3i1NYPEIUnkYFpT3JifV/i4TLX3I8p8ZcmOklcX5iyMNfu/vfLw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mWWa1i27;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 97273606A31D;
	Thu, 17 Dec 2026 15:08:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mWWa1i27
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8A2791F01564;
	Thu, 17 Dec 2026 15:08:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797520136;
	bh=HeHK19tGsq8yTAzCXxn0lAO2XttYdGaD48C20dsbr0Q=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=mWWa1i27+EXp4TfO+ctLiJnKvMvqJLJQumd3lpOsyP57gu33Pr1fu7/IJ1k5lTkqg
	 Tr6lBCtxm0n5zp+4gLWEE6gDEGkFwXK6D6th7ChL8S1byn/ryYbzob8+d1a0vCMVhk
	 0jjgFqN1273lDyVPgjAi0A4rNvz4UWMkrpLHwuLrAeOtSEUgyH1nM390d+Z37qj8R1
	 BW1MEhBBV/LoyOjG7dwm3la6Kly17T9OEGRiDSar9LckFaejkoRgm3JJrd0FZlZnJS
	 lpuZ3cuOIN90zIZikaukGTMllKWrdAz53IQ125zpHvVETawC9k09RzGkkIve4L6Tcz
	 2a1D0U7/fCo0w==
Date: Thu, 17 Dec 2026 15:08:52 +0000
From: Sudeep Holla <sudeep.holla@kernel.org>
To: Mark Brown <broonie@kernel.org>
Cc: "Rafael J. Wysocki" <rafael@kernel.org>,
	Maciej Wieczor-Retman <maciej.wieczor-retman@intel.com>,
	Pawel Chmielewski <pawel.chmielewski@intel.com>,
	Sudeep Holla <sudeep.holla@kernel.org>, Len Brown <lenb@kernel.org>,
	Jassi Brar <jaswinder.singh@linaro.org>, linux-acpi@vger.kernel.org,
	acpica-devel@lists.linux.dev
Subject: Re: [PATCH] mailbox: pcc: Preserve 32-bit minimum turnaround time
Message-ID: <20261217-succinct-lime-mushroom-9e7eea@sudeepholla>
References: <20261217-mailbox-pcc-32-bit-v1-1-90cb82a1e96e@kernel.org>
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
In-Reply-To: <20261217-mailbox-pcc-32-bit-v1-1-90cb82a1e96e@kernel.org>

On Thu, Dec 17, 2026 at 02:49:24PM +0000, Mark Brown wrote:
> PCCT type 3, 4 and 5 subspaces encode Minimum Request Turnaround Time in
> 32 bits, but pcc_mbox_chan stores only 16 bits as used by type 0. Values
> above 65535 microseconds are truncated before PCC clients can use them.
> 
> Widen the channel field so clients receive the value provided by the
> platform.
> 
> Fixes: c45ded7e1135 ("mailbox: pcc: Add support for PCCT extended PCC subspaces(type 3/4)")

Good catch,

Reviewed-by: Sudeep Holla <sudeep.holla@kernel.org>

-- 
Regards,
Sudeep
