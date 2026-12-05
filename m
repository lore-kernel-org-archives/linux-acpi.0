Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796512019;
	b=D6nekrYKoB7C50EyPZvJVPP2A259YixFdC8JGJJ/OgWT/o1w+TMUMRRPjLuUStUeqOA7
	 OuoXPKChPLhtzjFWIcWGsYlClqcbHLwqurbiYp8tvw53iNTYW6mnZbq5h0qVlXYa51eem
	 vFMPiLZAhWidU1xdh8BhBFlbhqbsFl7bgIxzrL8iQNk18qiSKQtsiggS2gz44vkmClu3f
	 sbHnW3apzkrWWE/tIAdomAYeJ7Zoq05W7/aM5xhToJDtEKN1Sir7DYJTT5+0cqfAu2p0l
	 RFCfthxPU9c+XU84ITr+Rp4yzs3m2ZcjuLU+89w2P7qb6pXV0/pYorloheudjT1aCjg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796512019;
	h=Received:DKIM-Signature:Mime-Version:Content-Transfer-Encoding:
	 Content-Type:Date:Message-Id:Subject:Cc:To:From:References:
	 In-Reply-To;
	bh=tlAVhiDnKJd8PZxquI2BVgG1iBL+2FynbK9MXDzozu8=;
	b=xuyH42ieWVJFRNKj636nSfPCfyrpXnYmPoYQL8lh1gQKC8CGkEXJY9gngl3XfJGmhCQv
	 tS0KckupHvekQ32ZqHsLymQZKKar1YZvQxkXRhDGW8QBrd+KikQT73RP8Meers+3TtwpE
	 A/8ThKnfMmBKnEshqtyKGg7CTiXbbW0BE1hpRBwYTbQTw1IliVxSZW48d4q0YoDayuzKz
	 P0IXWLoJnEZ89oLth4rjOt7Wrauqf15to587jlDsPRKkHaEktqOi+ZMd5nGe7mhagT0G0
	 0qHaP0cL4k7jImMmoW/Pv2sULCjFTCzseg0ppn8YzrsH1f6G1+mmmFC2wfxt4XIbBqw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UBZ+OsXn;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 73662606A31F;
	Sat,  5 Dec 2026 23:06:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UBZ+OsXn
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EEC8C1F00936;
	Sat,  5 Dec 2026 23:06:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796512019;
	bh=tlAVhiDnKJd8PZxquI2BVgG1iBL+2FynbK9MXDzozu8=;
	h=Date:Subject:Cc:To:From:References:In-Reply-To;
	b=UBZ+OsXnpZq4+L8B2dHky6oxhm8dQF9G3ZDGL9jktYRRAa8aFvp//eKHrwjluO9x/
	 So4NveinCo/AuIeY4rQGVsENEG7boh0NEXb+t0KsHl3l8CBVR+w38KzdFHS0uNXL31
	 0555xy40rzLaxhVR3373FE1Unn5Tj1Jt3df54IyXeSRgcCJvzxkTMOaX124EuqsGhD
	 lV9mtWfscJdHMqwbdaetk9Q2pDUuxGFbY4PB7GMX91dVSXfqtSlqJKVaiioV+FsEi4
	 0ZZ8z9g4FH1qh8orwja99VdXcsMD4T7YqD+C7x/p/zWJW84+8UI1uo6cs690K7eR+q
	 Hua0H/CRS3Axw==
X-Mailing-List: linux-acpi@vger.kernel.org
List-Id: <linux-acpi.vger.kernel.org>
List-Post: <mailto:linux-acpi@vger.kernel.org>
List-Help: <mailto:linux-acpi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-acpi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-acpi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-acpi+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Sun, 06 Dec 2026 00:06:55 +0100
Message-Id: <DND6CYGDKSSC.1ZXTPX17DK3GF@kernel.org>
Subject: Re: [PATCH] mfd: core: Remove software node after unregistering
 platform device
Cc: "Julio Cesar Martinez Cibrian" <cesarcibrian.ai@gmail.com>, "Andy
 Shevchenko" <andriy.shevchenko@linux.intel.com>, "Lee Jones"
 <lee@kernel.org>, <mfd@lists.linux.dev>, "Heikki Krogerus"
 <heikki.krogerus@linux.intel.com>, <linux-i2c@vger.kernel.org>,
 <linux-acpi@vger.kernel.org>, <linux-kernel@vger.kernel.org>, "Bartosz
 Golaszewski" <brgl@kernel.org>, "Johan Hovold" <johan@kernel.org>
To: "Dmitry Torokhov" <dmitry.torokhov@gmail.com>
From: "Danilo Krummrich" <dakr@kernel.org>
References: <20261204181605.22364-1-cesarcibrian.ai@gmail.com>
 <axMYwoqm-MtmhL6_@ashevche-desk.local>
 <8d70cb6010e7451c7ddbbfc448abd424@gmail.com>
 <axMgrE_z6sGNbMg2@ashevche-desk.local> <axMh5IiENa75aWem@google.com>
 <CABvj1E2Qu-LY+kFKtDa1+fE04xgQn1cPJqNpyiAeNPN5P6GQgw@mail.gmail.com>
 <axM_hLzQYrKp9OtS@google.com>
In-Reply-To: <axM_hLzQYrKp9OtS@google.com>

On Fri Dec 4, 2026 at 11:34 PM CET, Dmitry Torokhov wrote:
> On Fri, Dec 04, 2026 at 02:29:14PM -0800, Julio Cesar Martinez Cibrian wr=
ote:
>> How would you prefer to handle it? Dmitry, would you like to carry it
>> as 4/4 in your v2? Otherwise I can send it separately with the hard
>> dependency stated in the commit message. Lee, do you have a preference
>> from the MFD side?
>
> I think it really depends if driver core folks are OK with the series
> and how Lee wants to handle this as it would become a cross-subsystem
> series then.

Happy to take the MFD patch through driver-core if Lee is fine with that. I=
'd
also be fine with providing a stable tag, but Dmitry's patch builds on top =
of
other patches that are already in the driver-core tree.

Thanks,
Danilo
