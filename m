Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795978805;
	b=EUnd39Q7UP6B2DJwM1IP2RyMRfaJrwQ8UTj35Y0MGXcQvo8k6H7K8ww+N+TCWkA5i59v
	 VfXdrvjzobkMVkalVtPzIuVxG0l/t/X/fgn7cEawQjJkcRp5ejJemW+/RPdFlUdtMIfoJ
	 Adi8644G75EpPLwl7Ulwa/gl+7c17Px16TX5VWv4BBSVkA30UJ3w3DY5WG2865vRmSGpq
	 NYB+r0QatHWVzjA1M87VKIrR2h0LNVG/h2tO1KzD5Ss5CLWiJeuewtPLjv8fQ82b/obIn
	 Ny1BuuCYZgJAzo6LNMl85IEdqwgupD09h9VnqD/BZOaz1AIfVP24qGmhp8ABqGmLoRA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795978805;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=qQTvRWhQr1DElR/p38ypFAV1LqAAS7oP9OW3yWre8YY=;
	b=nUn5SSUNggEb9weUv+1e/ST+GbXBto9EJDCNRu1xuRJ5fOiiBChIzoTnWPriK8ztZe7A
	 lcT8vG3qVMjKZXfS7gg0QtBVZ9WphZjH2NKd8EC6RZrVBVJEACfHJoDsIp2fMiL3mhOOo
	 cvpwwTODrI0A851ewKd9Qz/GzGWXpEHg4E/ghSsFNdH1JnHYVGsLAGCS2q5n0ekjwrNXr
	 VNA7qeDVkNFzPTvfksLD8IFWBR4g+bbXpmAqHxtW/p21Cql40/UHFVOVs2RMul274nxdG
	 Hz1Bverp0tTCxCTqXoUb6oootc9J6qFq/yW8BZ/bG4ySiDGahIr6rgQXOCnBjEOT2mQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gNd2uq4X;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 232C0606A327;
	Sun, 29 Nov 2026 19:00:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gNd2uq4X
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C602E1F000C1;
	Sun, 29 Nov 2026 19:00:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795978804;
	bh=qQTvRWhQr1DElR/p38ypFAV1LqAAS7oP9OW3yWre8YY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=gNd2uq4XE/A/w7xiYPMWOAsJZJJzkzh4CEDh9+kTISLUxeWCiQTgba6ZPj5vLCZ20
	 vSXIt1x51euCp0gyBifuGTIbuJgVMI4/CQaSXzonMyd/iuP0g+GGCVrrafmtol3TID
	 V4asCKcypGF0ZMd9+sxT4ysZ/vJdQTYts8FnZDbfZnTWKXY7eJ+azG424FwI72CLJH
	 KKlYWfVj9Sk0dZkV9HnO8GPi7KRCX3cVyfvQCdPuuO2OvXkF+39nioHG6NPNV0iYN3
	 vwXJqHN9OY6JNm+asYToWTafRtKiIJul1/rpZCVmkwQIx29Z7ZWaon8iBWhyi4oiYf
	 Tp72ZBsRHqBhQ==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Sasha Levin <sashal@kernel.org>,
	"Rafael J. Wysocki" <rafael@kernel.org>,
	Mika Westerberg <mika.westerberg@linux.intel.com>,
	Alan Borzeszkowski <alan.borzeszkowski@linux.intel.com>,
	linux-acpi@vger.kernel.org,
	Gyokhan Kochmarla <gyokhan@amazon.de>
Subject: Re: [STABLE REQUEST] ACPI: PM: Avoid initializing power management for absent devices
Date: Sun, 29 Nov 2026 13:59:29 -0500
Message-ID: <2026-11-28-1-daily-reply-0002@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261127142238.1260712-1-gyokhan@amazon.de>
References: <20261127142238.1260712-1-gyokhan@amazon.de>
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

> Please consider this mainline commit (v7.4-rc4) for the stable trees:
>
>   b91ad39f29ce ("ACPI: PM: Avoid initializing power management for absent devices")

Queued for 7.3, 6.18, 6.12, 6.6 and 6.1, thanks.

-- 
Thanks,
Sasha
