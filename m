Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798806488;
	b=raCFW6F/f4ZQfECL6OKbtEKXTa8qUTkKIQ5FuwXg1l0LH6O4XHQ87KjjrTbaFG0F/p6z
	 m4JVrTYo5WoNMRyQhsTJ/9Ez/XGn59S3eOT/lclQonetrgm6njTdyQjlqmpZfWunnhylW
	 ST8qG7/cU9tIKPR2uxX/1CEKHkv8hP3q/Jimm3W7fv6KqWOidSfmaUMUyQCM9hzDC3hTG
	 ypauyNDysmP3TtTct324PGe//eCxNk8z/ShUQIB7TMEDpxWloS6ZVyb8qeLVrc8kAxq6C
	 rsXAgKa9SS2rWGj6SxxgjzqbjwvMvUQrWEck72cI7EDv0VKG0qYXsUjQy/lzvyT7klw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798806488;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:From:Content-Language:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=Djkfk3Y+/QX0SJ2nUAhDIh+kDurXG1jXEQaUWazPJSs=;
	b=bXF1URInZYGLqE4wwlmOaRgWaoamxWkGr1qV+KmW6tMc6lkrX93bay8XZlD+AphMDKsS
	 Vtha7/a144EucAu/Sr8/p9/yEGWLPNC7wdnbx3koDwARaBD9cfitE9ArpB2FjL+bGy3zI
	 Iuwgt4PWHYa2bly1yTN/ymY3DBIyw10nuUCLjzmB07/sUkD9rxnO9SAQvBKPpXkisp3S8
	 PhXehXsTkKCOTMdBEWbuRbMrwugwMcqb2zw9Cikc32EqfEhvBk4DSa/IWv/lPuxj7zoYJ
	 7VrSPptZ8ubXuJfoFHMR0v/kvpT5diI1evicPyqTZOPJXzrW66Hstvi6gsVVtfyCDzA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VTe3ohoz;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A2C84606A31F;
	Fri,  1 Jan 2027 12:28:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VTe3ohoz
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E5CAB1F000C4;
	Fri,  1 Jan 2027 12:28:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798806488;
	bh=Djkfk3Y+/QX0SJ2nUAhDIh+kDurXG1jXEQaUWazPJSs=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=VTe3ohozN/FGn5+jpqlMm7HsebZGo0in00yIr72qu6SmSrWG91Vn5pdguUKtXBpMB
	 KnqxlXOtXoOxr1dv8GccB5lgBVtv8gypb3uwch5o3uDHXMI/atUbHSDbJoeUsqwV5n
	 dPpvjk4X7nGqc4lfUTt8Zk1dYCMnIkt8lLDBhTqCB2n3mbYEYEirpPrnOhpduK9SuC
	 9VNrAJ42E0lzAFFBVetEkJA+h4tUGr072ibn7qlFjc64qseVwbEC9VBXZs6+wDQLei
	 s4uxVD6R25xhNNMcmwpvpaHZhF3DMErQjNRHoeSVrqzcU2G9Y2X0QnQ1Ymji05RNdM
	 07bxfGM9SxakQ==
Message-ID: <fda2be1c-28a2-4de7-afa5-6e6b9679fbda@kernel.org>
Date: Fri, 1 Jan 2027 13:28:04 +0100
X-Mailing-List: linux-acpi@vger.kernel.org
List-Id: <linux-acpi.vger.kernel.org>
List-Post: <mailto:linux-acpi@vger.kernel.org>
List-Help: <mailto:linux-acpi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-acpi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-acpi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-acpi+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v9 3/3] platform/x86: x86-android-tablets: Add Yoga Book
 haptics
To: Maurizio Casciano <mauriziocasciano7@gmail.com>,
 ilpo.jarvinen@linux.intel.com, rafael@kernel.org
Cc: linux-acpi@vger.kernel.org, platform-driver-x86@vger.kernel.org,
 lenb@kernel.org, i@rong.moe, dmitry.torokhov@gmail.com, jekhor@gmail.com,
 andriy.shevchenko@linux.intel.com, bartosz.golaszewski@oss.qualcomm.com,
 dakr@kernel.org
References: <20261229231729.1593026-5-mauriziocasciano7@gmail.com>
 <20261229231729.1593026-8-mauriziocasciano7@gmail.com>
 <7535d3ca-39c7-45a3-9d86-a91298a0edca@kernel.org>
 <CAO7O_xgmx1QuC5KOShJL9YdXa_86UfvAz8-T_sjCUB4AO-ON2w@mail.gmail.com>
From: Hans de Goede <hansg@kernel.org>
Content-Language: en-US, nl
In-Reply-To: <CAO7O_xgmx1QuC5KOShJL9YdXa_86UfvAz8-T_sjCUB4AO-ON2w@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

Hi,

On 31-Dec-26 14:55, Maurizio Casciano wrote:
> Hi Hans,
> 
> Thanks. I dropped the DMI change, set .gpiochip_type to
> X86_GPIOCHIP_CHERRYVIEW and added both motors to the existing X91
> I2C client array. I tested this with the reviewed supplier fix and
> your ACPI patch. Both motors and the fuel gauge worked on the X91L
> after suspend and resume.
> 
> I also saw two failures in KVM with mock providers:
> 
> - If I2C4 is absent at probe, registering the second motor fails and
>   the common cleanup removes the gauge on I2C1. With the original
>   board driver on the same kernel the gauge stays registered.

i2c-clients getting unregistered if a bus is missing happens on all
x86-android-tabelts supported devices which register i2c-client on
multiple busses in practice this is not a concern because the busses
are always there. If for some reason a bus is missing there is
something seriously broken and there are bigger problems than
the missing fuel-gauge.

> - If a GPIO provider binds after board setup, both motors initially
>   work. After unloading x86_android_tablets, the corresponding node
>   remains registered and the first reload fails with -EEXIST.

We already concluded that the GPIO provider Kconfig option should
be changes from "tristate" to "bool" so that it is always builtin,
so the GPIO provider can never register later. So this is also
not a problem.

> I haven't seen either failure during normal startup on the tablet.
> Would you prefer to keep the board patch as described.

Yes I would prefer to keep the board patch as described. As for
investigating the errors. If things work correctly with the GPIO
provider builtin then everything is ok.

If x86_android_tablets unload + reload does not work with the GPIO
provider builtin, I wonder if the problem is being caused by patch
1/3 since last time I checked this on another board it worked fine.

Regards,

Hans


