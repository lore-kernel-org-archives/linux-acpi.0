Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797326399;
	b=2dXmLsa2D13fUGSpfix0IAAx60mfNfhPmzKLrpDack+yk3rVlWJ97BARXf6V3eRCGk7S
	 l5VIAKH+dyj14OvABCdU5EeuOrAiZstiFqNT8o2W2D2YWjLcIp8e+WLEEoVWEJh7yek+d
	 BVJ1/Tp7YBpRz0676RBs5V8lkAqxTfGMlFyf2ek+ciZWSMv+ZAM6HHYz6s6soy2PsosP1
	 TEpKZdskxdau6b8TAPEU+aE55uY8nVH8S1clRMh4uCP9ZWjxTgv0tIGaRW0uL/EgtEml8
	 m8Nvr3t/RWalOJ0yvHaaJJA7DBPQDLhGadOcT/j+LDiF18ILglZTDXLk+MH1gU+hjOA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797326399;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=V3nwOqIUfAXNWirtZhJa1dQ9E7mh87hVJEYiS/HbQCA=;
	b=tJlgPsIULgs9rHayE9xNopN5uMVzkQcd8Q+uM6u+PRxxoH3mPkC4w9AbgAipyPnLSEH2
	 ctdTkzRjPu9EbUgFQ7jix5RL+n31cj7wej/nBVkiDX2dsAPX/DmMbYnB2j/gPgZnGlXiC
	 EVmCi6ZhOOEDczXJmgE6Ofvn0NilJUrcxIPeGdXQg+dJWbAU1VvCQkfF9pA1WUU1ho0LE
	 5cJeLnTZNwtscEHpKZ0KDEgpLaQykgJH5DyO0a2YKvwD/BZinmZ8hb0JqfPaWUTzEcfE5
	 csceNC/mSFHuDiFyb7fNvFL6N2V1Owe5gh83mplVHinMevMcT7kuFN0L5C1SL0Wgt/Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=l9wVMvIJ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 68F8C606A322;
	Tue, 15 Dec 2026 09:19:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=l9wVMvIJ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C241D1F00936;
	Tue, 15 Dec 2026 09:19:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797326399;
	bh=V3nwOqIUfAXNWirtZhJa1dQ9E7mh87hVJEYiS/HbQCA=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=l9wVMvIJgQfZ3VB1/6ZrINRNLj9XkDvR3vHuQ57CHAqnoRAOlodacr09sbwd87OeX
	 so0D2QEP83klTdnTbZPVL0fXEGh/KjjQngriGUJ52yKDk3b7aRa8YhxX8hnjV7dUwW
	 AC+W3LDWwRpqTQobGSBRyyCQTn4tZiYdtSr4iNdLLUIXx8PDPLOqdkoCBHK7SP5erK
	 O4iYZeaVxBrNaRXLEQ/4wu4PpgyGloaweCq+971tClD3Q2Ugb1P0ysq/dSD6G1Z0W6
	 OJj5VYI1oCId7QWPsbCvSTPsTFZEUUs7auLU3D3Yw7nWSoSUU/SZUCmG7SVyW3655x
	 M5PW/58zBGMCg==
Date: Tue, 15 Dec 2026 09:19:54 +0000
From: Sudeep Holla <sudeep.holla@kernel.org>
To: Adam Young <admiyo@amperemail.onmicrosoft.com>
Cc: Adam Young <admiyo@os.amperecomputing.com>,
	Jassi Brar <jassisinghbrar@gmail.com>, linux-kernel@vger.kernel.org,
	linux-hwmon@vger.kernel.org,
	"Rafael J . Wysocki" <rafael@kernel.org>,
	Sudeep Holla <sudeep.holla@kernel.org>, Len Brown <lenb@kernel.org>,
	linux-acpi@vger.kernel.org, Andi Shyti <andi.shyti@kernel.org>,
	Guenter Roeck <linux@roeck-us.net>,
	Huisong Li <lihuisong@huawei.com>,
	MyungJoo Ham <myungjoo.ham@samsung.com>,
	Kyungmin Park <kyungmin.park@samsung.com>,
	Chanwoo Choi <cw00.choi@samsung.com>,
	linux-arm-kernel@lists.infradead.org
Subject: Re: [PATCH v3] mailbox/pcc.c: ignore errors on type 4 channels.
Message-ID: <20261215-hopping-fearless-impala-2f5d74@sudeepholla>
References: <20261214160709.1203742-1-admiyo@os.amperecomputing.com>
 <20261214-ingenious-sparrow-of-energy-ec57b2@sudeepholla>
 <c090aded-dd48-4a29-888a-e0ce6c2d3ea9@amperemail.onmicrosoft.com>
X-Mailing-List: linux-acpi@vger.kernel.org
List-Id: <linux-acpi.vger.kernel.org>
List-Post: <mailto:linux-acpi@vger.kernel.org>
List-Help: <mailto:linux-acpi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-acpi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-acpi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-acpi+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <c090aded-dd48-4a29-888a-e0ce6c2d3ea9@amperemail.onmicrosoft.com>

On Mon, Dec 14, 2026 at 03:08:18PM -0500, Adam Young wrote:
> 
> On 12/14/26 12:59, Sudeep Holla wrote:
> > Hi Adam,
> > 
> > Please follow patch submission process.
> > 
> > 1. Where can I find v1 and v2 as this is marked v3 ? It is better to
> >     point to last 3-4 versions atleast if vN becomes too big to list all
> >     N-1 versions.
> 
> Will do.  However, the change is identical to previous versions. I did not
> understand the reason for not accepting it before.   I appreciate this
> feedback, as I now know what I need to clean up.
> 

If there are no changes between versions, you can mention that. I can't go
dig for v1 and v2 without the references. I don't remember seeing it, sorry.

> > 2. Most of the submissions have followed "mailbox: pcc: ...."
> >     Yours seem to change that pattern, not a must but good to have.
> 
> I had  not noticed that.  I will correct in V4
> 

Simple git log on the files you are touching will tell you lot on how
the commit messages are written and what is the maintainers general
expectation in that regards.

> > You have been posting patches for a while now and you must take care of
> > some of these basic things by default by now and not expect to be pointed
> > out by the maintainers/reviewers.
> 
> Heh.  Obvious to you, not so obvious to someone new to this. Thanks for
> being explicit.
> 

No, such simple things are not rocket science. As I mentioned, just a brief
look at the history of the files you are touch gives you lot of such info
and I repeat you have been posting patches on this mailbox and PCC for quite
a while now. So, you must also follow other changes in that area more carefully
and understand some of the basic expectations. I have pointed some of these
in the past as well. That is one of the reason you patches may get ignored
as you ignore the comments given to you.

> > 
> > On Mon, Dec 14, 2026 at 11:07:09AM -0500, Adam Young wrote:
> > > THE ACPI spec states:
> > > 
> > > "[The Error status register] Contains the processor relative address,
> > > represented in Generic Address Structure (GAS) format, of the Error status
> > > register. This field is ignored by the OSPM on slave channels"
> > > 
> > > Referring to type 4 channels.
> > > 
> > > https://uefi.org/htmlspecs/ACPI_Spec_6_4_html/14_Platform_Communications_Channel/Platform_Comm_Channel.html#hw-registers-based-communications-subspace-structure-type-5
> > > 
> > Can you just refer the section by name as this seems too big and the link
> > is truncated. It is wrong as well as it is pointing to type 5 which is not
> > supported yet by the driver.
> 
> > 
> > You can add what change does, you just seem to state what specification is
> > saying but not what this change does.
> It is summed up in the title of the patch:  "Ignore errors on type 4
> channels."  I can try to make it more explicit.

Not just try, please be more explicit as why you need to ignore. Is it
causing any issue on you platform or are just being cautious and aligning
to the spec. All those info helps the reviewer and future readers of this
change.

-- 
Regards,
Sudeep
