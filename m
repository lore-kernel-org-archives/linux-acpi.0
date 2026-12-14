Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=65.109.113.108
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797275288;
	b=JMQuJS/L2nnmdIfboyHWn61LRWXzg1W5bX9QGqc+z+pYdHEEEEkdPeHAuqCZCtL3Ktng
	 /YYTjBty04yMl/Ao7hFEgMqluXCM9ALZ6MIORz0pCkjFMmGHdjiqN+SL1x1FUBclATc8B
	 FgZ/pZDh3uefLfTXY7SO1FAoMJj/6K3lxGqDJ/tJamcNh9o8mopbE/7dEvegiLcrQ0iTD
	 BGOL+WYsQiSjJLeT+pj0lORIKdrc4j523+YbAe9T2JcmjPDw1UuLfi2Ev5WquhMnUoeqt
	 Lsm4mtk/TI27kD+OYVykGKJJygJ0yFnPqyFJzqemGZVqHK0wv2JinfYtlcdy9SkqCaQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797275288;
	h=DMARC-Filter:Received:X-Virus-Scanned:Received:DKIM-Signature:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=2axBCToJnnplnBfjXSu2EnuLf0Li0Jsy3RfZXskCz1I=;
	b=2IxOVGK67qSDiVBAv5LB8ulUU6j3KI5j7D0zPG9ngisyL8LxsB836vMti7a2DwMsAmhi
	 NLNy3aQvqB7TEHyEo6K7zPhu9nyQKdAVZSkChfnSbEWWqFcdYMo5w2SUnh0z6mT6YTYfy
	 4DGIHFYixvLONihHq/1XvsFZADLOJc8rktiWkE/yfaizMNtSrQicHWqHxKtP+3irPIFSl
	 9B2bJnD17waJsUEaV1bjsqLqhGLa40bleKUv6v9bRtZyQVeasaFsuXR83anVTImUwcEV7
	 2c85vt1iN0jJwRmI3UkvnhZ3Z8VpveY074tEtrxzEMuFcmCR1EkSG9I0wLyoLxCVY7g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=alien8.de;
	spf=pass smtp.mailfrom=alien8.de;
	dkim=pass header.d=alien8.de header.i=@alien8.de header.a=rsa-sha256 header.s=alien8 header.b=H4KIjapI;
	arc=none smtp.remote-ip=65.109.113.108
Received: from mail.alien8.de (mail.alien8.de [65.109.113.108])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 43A9E606A31D;
	Mon, 14 Dec 2026 19:08:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 43A9E606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=alien8.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=alien8.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (4096-bit key) header.d=alien8.de header.i=@alien8.de header.a=rsa-sha256 header.s=alien8 header.b=H4KIjapI
Received: from localhost (localhost.localdomain [127.0.0.1])
	by mail.alien8.de (SuperMail on ZX Spectrum 128k) with ESMTP id 5BA0840E023B;
	Mon, 14 Dec 2026 19:08:04 +0000 (UTC)
X-Virus-Scanned: Debian amavisd-new at mail.alien8.de
Authentication-Results: mail.alien8.de (amavisd-new); dkim=pass (4096-bit key)
	header.d=alien8.de
Received: from mail.alien8.de ([127.0.0.1])
	by localhost (mail.alien8.de [127.0.0.1]) (amavisd-new, port 10026)
	with ESMTP id u_fIhx3u48Gb; Mon, 14 Dec 2026 19:08:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=alien8.de; s=alien8;
	t=1797275281; bh=2axBCToJnnplnBfjXSu2EnuLf0Li0Jsy3RfZXskCz1I=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=H4KIjapIqFGXCwZR5oQppQJnAL+Rr483L5yiLjrrn/jClVUfhP7mcZftrKFqL/Zzh
	 eyyTdM58VxhYYWsX8P87MV6JnigOi/+/HIjYOMh7JIQN63Z+IBenHHxfYJVAWTFtk/
	 t8V+aPQCLHnghzEKVEnGw0aRPVHNTX+sJuONrvUszRQdgG/0aPLSBVE2QBAvxFpbng
	 h7raiA+WbQHdjEct75MP7aEWDHc/RTzjH1DYAhsqnpOJHYz5eTLoId1SjYWD5Hy4o5
	 Anh4S7qWxXvI+ar5YowtqFQvQRmeCqfw9BPkxbs9B2sIrng9xhZKeYeYvc7yPba/Lf
	 clOaJKf4JxUDuY0i3Ch6uW0DIt82maT90WN1a07ib4m1QX1phExFn8UI/MwcVkPSLO
	 l5gbCD2qN2br2bDpOQy3snwi42/wEMSQUWNXInp1JiTcS3NLEjcmHoc0LHK1hHdEAk
	 /FhYNSeQoQkAOzjMIvlkMKLjSVWzEmAzdvjsB0yjDqxOm3ts2//NzxYm+fvRJXs+rr
	 NexXz3+FIyTFZYuxxxjRRrXXs4ksioNxlphBhJCxES/g1ncIcShgbHK5SLDUe+ZjDt
	 7JNdAM3SzCJ+g+l8PeHVgmi6MXPxusfCWNE9eQ5cQtOWP6p9/PVWOhpGj/gAHXurQr
	 VPu6yPuPGkfZ1UWfuFkmtPIY=
Received: from stx.tnic (unknown [IPv6:2600:1700:38ca:c00::1b])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (P-256) server-signature ECDSA (P-256) server-digest SHA256)
	(No client certificate requested)
	by mail.alien8.de (SuperMail on ZX Spectrum 128k) with ESMTPSA id 5C37F40E0284;
	Mon, 14 Dec 2026 19:07:24 +0000 (UTC)
Date: Mon, 14 Dec 2026 11:07:21 -0800
From: Borislav Petkov <bp@alien8.de>
To: Shiju Jose <shijujose2008@gmail.com>
Cc: rafael@kernel.org, akpm@linux-foundation.org, rppt@kernel.org,
	dferguson@amperecomputing.com, linux-edac@vger.kernel.org,
	linux-acpi@vger.kernel.org, linux-mm@kvack.org,
	linux-doc@vger.kernel.org, tony.luck@intel.com, lenb@kernel.org,
	Yazen.Ghannam@amd.com, mchehab@kernel.org,
	ashok.raj@oss.qualcomm.com, jic23@kernel.org, linuxarm@huawei.com,
	rientjes@google.com, jiaqiyan@google.com, Jon.Grimm@amd.com,
	dave.hansen@linux.intel.com, naoya.horiguchi@nec.com,
	james.morse@arm.com, jthoughton@google.com, somasundaram.a@hpe.com,
	erdemaktas@google.com, pgonda@google.com, duenwen@google.com,
	gthelen@google.com, wschwartz@amperecomputing.com,
	wbs@os.amperecomputing.com, nifan.cxl@gmail.com,
	tanxiaofei@huawei.com, prime.zeng@hisilicon.com,
	roberto.sassu@huawei.com, kangkang.shen@futurewei.com,
	wanghuiqiang@huawei.com
Subject: Re: [PATCH v23 2/2] ras: mem: Add ACPI RAS2 memory driver
Message-ID: <20261214190721.GBayA-aZFdxZeTvuRi@fat_crate.local>
References: <20260726212812.89266-1-shijujose2008@gmail.com>
 <20260726212812.89266-3-shijujose2008@gmail.com>
 <20261203063345.GBaxENSUIBMDf1JfvL@fat_crate.local>
 <CAG4KcRLnr1ULtpoP+1SiEBZYfj71aMxjbGdM9+24f3ZNtufPjg@mail.gmail.com>
 <20261204220446.GBaxM4_pbBnrQGJM5N@fat_crate.local>
X-Mailing-List: linux-acpi@vger.kernel.org
List-Id: <linux-acpi.vger.kernel.org>
List-Post: <mailto:linux-acpi@vger.kernel.org>
List-Help: <mailto:linux-acpi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-acpi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-acpi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-acpi+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261204220446.GBaxM4_pbBnrQGJM5N@fat_crate.local>

On Fri, Dec 04, 2026 at 02:04:46PM -0800, Borislav Petkov wrote:
> Sounds overengineered and not really necessary. Lemme take a stab at
> simplifying it.

Ok, first question:

both background and demand scrubbing are initiated from userspace, AFAICT,
either manually or with tools writing into the respective sysfs nodes.

So, how about I rip out that scrubbing monitor thread and all that silly logic
around it and let userspace handle that? Userspace can poll the sysfs nodes,
it will know when demand scrubbing is done and when that is the case, it can
restart background scrubbing. The kernel driver is simply executing commands
and reports status - nothing else.

Any arguments against that but for keeping the ugly logic in the kernel?

Thx.

-- 
Regards/Gruss,
    Boris.

https://people.kernel.org/tglx/notes-about-netiquette
