Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=66.228.49.9
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797638919;
	b=HN9OqlOil0qnPq92Mh7OchYpm98jCRlYSfD4vBpKFiRWWxgkihfXS18w0v70CfUVRV+8
	 7GsYIZx4rWnX/fSjiN0AkixHSUQJQ3zcNNDuR0vpKcm2dTKzhehzjK1007oh1xxm8zTf8
	 hLbdZZ/ZHTnKLW9IqKxm9MPQlOMrpsnwsWxvm/7YQ0yoNQgrZp1U5c3bf5TRkAVtTZ9wL
	 qHMw+unzu/sNe+mgVYVPL4sY9Umzy6vQu3F6TlgugADfPURm12/6Meo/t147EDP0E+TMh
	 fMlQHxVkFiIoFpQdQN3o5B5Ix8ZHtWBs0r+8YWjOLX9dKqJqTHYDoXvsjVYiMHQjlAQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797638919;
	h=DMARC-Filter:Received:DKIM-Signature:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=9vN+mC6bkG9a1pVhzWv3dATTYZtWYn0MEEkbQHLIEUw=;
	b=oiKR4A2eIgPO9MReq6lBcrei2l709hy1QX4wRF3KEtTXgyi7xvW7gDQQckLXXq+iOY7a
	 CngwSyDRF9afVqSEXmhjiV2O2iufWJyysBj0Eq0uFfSOQutSrhGztCZGmlL+0pNMPtOHz
	 tgDGkpdvMweV5yrs7mH9DDaasfhKnkPeGEqL4eivDOYEshfj8bxyhOYEN9KBJjCthhjry
	 8Sw+5mjlHO4gzIY/xFVEIk9UI8vg6lSnN61DjZiH/7vMDAVaUkXdGUVjDr7eWipoBYrDC
	 3TX+lyaWWQFtodyjh3nR5qn+BED51fy5xkj8UD1uGshtBr2v1Noe/D/Keb8IGtigy0w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=6bit.com;
	spf=pass smtp.mailfrom=6bit.com;
	dkim=pass header.d=6bit.com header.i=@6bit.com header.a=rsa-sha256 header.s=dkim header.b=SjEITrgU;
	arc=none smtp.remote-ip=66.228.49.9
Received: from mail.6bit.com (www.6bit.com [66.228.49.9])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 87060606A32E;
	Sat, 19 Dec 2026 00:08:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 87060606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=6bit.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=6bit.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=6bit.com header.i=@6bit.com header.a=rsa-sha256 header.s=dkim header.b=SjEITrgU
Received: from [10.0.2.178] (unknown [129.222.101.30])
	by mail.6bit.com (Postfix) with ESMTPSA id 390A194618;
	Fri, 18 Dec 2026 17:08:31 -0700 (MST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=6bit.com; s=dkim;
	t=1797638911; bh=blOocCMBnRV8moNpmtmYPmBmg1QaknCwrf2txNDzBR4=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=SjEITrgUhW8zg5kAnuLD/CMAp0RB9BagJ/IGPDARCGroZ95woezB+hLWiWI+P2k1X
	 OUULtBJyHME65VW42G10h+OEwKKK5iirgOsahIgJMKrnb1uq6w5NqcUFwJgaAS3ZzL
	 KKEJpDwdot5nH8Hf6Cb5OmJTOvD4zFf9FrngeQI4=
Message-ID: <23b1423b-539c-4ca0-bd9f-29efb8332f40@6bit.com>
Date: Fri, 18 Dec 2026 17:08:30 -0700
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
Subject: Re: [PATCH] ACPI: button: Send lid events via netlink
To: Dmitry Torokhov <dmitry.torokhov@gmail.com>
Cc: rafael@kernel.org, lenb@kernel.org, linux-acpi@vger.kernel.org,
 linux-kernel@vger.kernel.org
References: <20261217113809.20630-1-josh@6bit.com>
 <ayVtNeVu4jqQHAhr@google.com>
Content-Language: en-US
From: Josh Perry <josh@6bit.com>
In-Reply-To: <ayVtNeVu4jqQHAhr@google.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

Thanks Dmitry,

On 12/18/26 12:54, Dmitry Torokhov wrote:
> I guess there is already precedent, but by relying on netlink you
> confine whatever solution you build to only work on devices that report
> LID state over ACPI, excluding a lot of ARM devices and I am pretty sure
> some of x86 Chromebooks and Android tablets that report SW_LID through
> other channels.

I apparently whiffed this one good looking for a way to get this info 
from an unprivileged user, and it seemed like parity with the power 
buttons made sense without knowing of devices that ship it outside ACPI. 
After doing more research I found that logind ships these events on the 
system bus, so I'll go that way instead.

I appreciate your time, please consider this patch withdrawn.

Josh
