Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.49
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797282407;
	b=pTAdSL9YfclUSfRHeO/i2U/U5a3xxVFN4NXDypAymXCtaINNmJ45mgBaEWL0xGmW6bQJ
	 e63iAsRn+Nn7OQVmHKLyGxei4UPEERTSWHpNuPf7C3qH7uvwRf2EVeZf/Ou8COqDmXB9H
	 ICoknQmODODpms0AfFI58Q8LMdGGfAUnXGHOamhyX9uyPpUAG8iSviiPMNCOb8muBHOjs
	 GwyJCBNtaIWtNzGTkC20EurthcqpDFVZJrqvGRHDoHIleCWu/UfPX31yVByhfa8aXP1Kc
	 hsTWkp9fy8fJOja5g4oHMFblVVX6ZNRFnQkvPy5MkYi8ZCDhrjhegNtKcKql5HiJ8WQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797282407;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 In-Reply-To:References:MIME-Version:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=2altbcMPeGqgmb3NuF2VNpAC5a75R1nDzBQnYmrnANg=;
	b=H5SwuYI1J51xlWoYOBAEK8SsTXsUKUq3XfakkaJNaRfOp7I8R9DHZ0F4k7L7zXlWz7Fa
	 qTvCj2PL+w7Ap/VDx72s44iwDnolW8vC3v3UWilu2CKim6p56EmOHTo447I2/LcPWJEzt
	 0hBaNhEnnlwsIAAqU2qJ7Pn/y6zULUGA99vfehHxrlgxSrv2c1fyUkJZx56BxmmCuCXur
	 wkwhQbSXOh2fHpeXKj4OGVRwE0X6VYiecQTUjtz5gbW33F8lfhvbe2pLx76aX76WqQhlP
	 t4urWda30iSIY8kg7cNDDOmZQ3EUbaKH3iBysS00M7Au28xrTXiIqV2NERmP/3j4g/Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=n45rACWl;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.49
Received: from mail-ej1-f49.google.com (mail-ej1-f49.google.com [209.85.218.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C513E606A31D
	for <linux-acpi@vger.kernel.org>; Mon, 14 Dec 2026 21:06:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C513E606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=n45rACWl
Received: by mail-ej1-f49.google.com with SMTP id a640c23a62f3a-c55995a9ca3so10090366b.1
        for <linux-acpi@vger.kernel.org>; Mon, 14 Dec 2026 13:06:46 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797282405; cv=none;
        d=google.com; s=arc-20260327;
        b=WUVj5i4P+puNtHUUFksuUA3lnDJGELPfvaMo+NJ7Fpve1Bnf3j6wME3Gd0wH9Qdyaz
         JoDTFPfSZFewVm69DQwloseHyuOQdNzFqd4rXC7v/JK9ClACVTKTdJNw3yPwnbY5taLi
         GxOMdetFKM2EAuOAbQdL8VSKtEhBEkVh23u10IB+ZtecA4tiXj3S9RgToaryDENbhK1N
         NobB/jSFl6r4Gz9pBgdW8h2AWC0YLVra4gRsZHN+bY8xpuLVsR3xZGr2QO7ID69EwISk
         rU5NrBxmGX16PYIjw4eHhwS2lsLWVgRmLvW5BfgBRLb7+B2AOWtmg8ZpDmuakhPUKsRx
         7e8A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:references
         :in-reply-to:dkim-signature;
        bh=2altbcMPeGqgmb3NuF2VNpAC5a75R1nDzBQnYmrnANg=;
        fh=bSMdEhW2097QlFb8+J7+TZ3g008r3CapmvU6ZkeIhpE=;
        b=Z/71CWRlLvBSP4QUBnxHcO82oJ70vRAna6N/Laz5+uEPB6RWnZsqPouKfEkSEVpxRA
         +Bcw0T3aez1UXNxllaxUTK5fLNP75iFq9NKN/lo4NUN+c3FVhXcXuHG7TJZ+oJHJ2xY8
         RRZJPwT91+L7N1e31GqIg1Da9nntSLPp1oNAfVwaSbXQjWb+4jgPy4JjdUGQEna2AVqm
         88kXLIMgbdR/BVSP8TTUqill4Bt//KVrqCz4LpyaL+Wm04EGAvlMBRd6IqLciVj915az
         1hbGyfCl+PgvhPbBnAXP9r9jKY6LJ/AQ0eSVul63bGPu7BJzjbRTzyTbVfjrAEE9O07E
         Tq7w==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797282405; x=1797887205; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=2altbcMPeGqgmb3NuF2VNpAC5a75R1nDzBQnYmrnANg=;
        b=n45rACWleJYPYE0SlUvzcogeKcXEu9DqG6Xg5uwegKhqvcDrRP8VY31+LmbuarfYRa
         BD9IIdaBBqztPktrmo19bZEZgiZJ2hJWiGxrTJ2dRz38l8c7FkYUNjb7veMjU/6YXHyB
         FC5i6aw042BrPhAPNvIPLKFT37vWS89fYHjUE2zDh3EP1kyg88OekkhAogFz7OR293MK
         48N5iCeww99E8w6w3CbeDNynH2UUlLKfGyEXaCNhBkUY6cITHRgPV2B8Ftz0ezVuYC87
         mTYs0ohJLUPcTwNbBoQbIXdSH8YGy/73GhOpa+hB173UN52SKQYOOd9ewVhpKFdlaLsh
         NNiQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797282405; x=1797887205;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=2altbcMPeGqgmb3NuF2VNpAC5a75R1nDzBQnYmrnANg=;
        b=ssNM3muLx+BYYli+4sGxU51wRdxgZktPVLWn6teddY9TQaxpFJS+d4J7iXYXkfuGVy
         ciBV4P7UreTaqfiNRpy6VDAaCeeYJ+OFiNPJj6+ZKTEcc0JbNFg9q5xviAG1OgYnOnGK
         0iu66WX4dDFEBCrO8NpXr9VObbt6Abn4rEmDeNRWE9NLndY30PqrHwmXtQEFdr8/URGb
         FgGxEf2l1u4YOk/Rm4VhByB21LhD/J3J5p1zjTPPSYDPrSE+EMln4oJC4U1qtixMY5y6
         WJtUQs2QjCekrNmsG8EFUC1BbHiuCsY1pkBlpFooK+0Lvq1QAVd5MgTxHHAEDbZiGeeF
         jZTg==
X-Forwarded-Encrypted: i=1; AL+hErF0wjtwBdAwDuZPKf1xlHFjBgij8W8uXcIegRVOrS7x+AevwqpqI6KTci6HQMxHfQG1JHiAFWPV2Nsc@vger.kernel.org
X-Gm-Message-State: AB4q+uEc9n+ZuWHz8QHmmwzbBvZVy/ynIHLevtTp64RDjSkvCeb2ZC8R
	bF4TE18953koLkSDwWBDgYLfVsMDCiEj0ttMVuNVDqfY+OFjydQRKXysV0cIfD0xRQhib0brc/j
	qw3U3TwRrA+gsaRl7n+9Ab/2f8J+i1Uc=
X-Gm-Gg: AZFdTZe0gqVeO5PcYJ2rczTYkPgpOl+jprQToXhFhlKU2CEPe4gIt6wUlM0M8h9maq5
	Y8QFUkzLKYZyckdQQ30jcanR45rEBrdwEnjZ4Vs0P36uVLOBjjjQm9Sub6SbA9Z4uufJ68uoY7X
	AH+oVojZ8IqPY8y3/oWmP9LD/yv5eSiz7gvOPU+XbOxKBsJQo4m4P1QIOVQ0G3lD1tXAPocPsJD
	CI+Z3GVyn1zCo3TIpJYZUDjvj0/VFW9tl/J7jOUkVmMHldfA4O75EuHLHxYPUvho+6C4XimCQEg
	jAzMN/CH9sl8Ei19v4B84B9CcMBaaLUCrkqTs2XAMA5wDSCY68NezWU8JNza/cwu/oIRquW7aMR
	FU/DCSpdA8LeY7OQEp1rdijUpV1YU2S2cSSg=
X-Received: by 2002:a17:907:3d8c:b0:c55:ce7f:e2f7 with SMTP id
 a640c23a62f3a-c55f3853377mr446429766b.13.1797282405109; Mon, 14 Dec 2026
 13:06:45 -0800 (PST)
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Mon, 14 Dec 2026 21:06:44 +0000
In-Reply-To: <e8903060-5276-4d5a-9050-4f8e6dee3f24@kernel.org>
References: <CAFvbL31N71EaUp8GLj8YLUyHAEstQvm8m-YkNdQ2=80cwxAR0g@mail.gmail.com>
 <5a7cf04f-170c-4bd2-8597-f4dbd1b17bc5@kernel.org> <CAFvbL30ERBFCh98LXnT6xMw_S82EZQOmMbgYMMj1yaBgV8F=6w@mail.gmail.com>
 <e8903060-5276-4d5a-9050-4f8e6dee3f24@kernel.org>
X-Mailing-List: linux-acpi@vger.kernel.org
List-Id: <linux-acpi.vger.kernel.org>
List-Post: <mailto:linux-acpi@vger.kernel.org>
List-Help: <mailto:linux-acpi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-acpi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-acpi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-acpi+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: Davi <daviazevedopessanha@gmail.com>
Date: Mon, 14 Dec 2026 21:06:44 +0000
X-Gm-Features: Aa3M54qiynCKXMDZXL2LagZ4jQpJRy-UJ8a770A8qjjhZYhq5cq5m-p8iiFJwdA
Message-ID: <CAFvbL31cFBrfsoE2RpEVRM4rwx0MyR121H0a0aFrSQ2qVaWr+Q@mail.gmail.com>
Subject: Re: [RFC PATCH] ACPI: x86: Override I2CD status on VAIO VJFE69F11X-B0321H
To: hansg@kernel.org
Cc: rafael@kernel.org, lenb@kernel.org, linux-acpi@vger.kernel.org, 
	linux-kernel@vger.kernel.org, heikki.krogerus@linux.intel.com
Content-Type: text/plain; charset="UTF-8"

Hi Hans,

Thank you for the suggestion.

I had already tried restoring the BIOS defaults earlier today, but I
repeated the procedure following your instructions to make sure.

Unfortunately, the touchpad still does not work under Windows 11.

I also previously tried the BIOS Battery Storage Mode to disconnect
battery power, without success.

The touchpad used to work under a previous Windows installation on
this same notebook.

The requested acpidump is now available in Bugzilla as attachment #2165528:
https://bugzilla.redhat.com/attachment.cgi?id=2165528

Is there anything else you would recommend testing to narrow down the cause?

Thank you for your assistance.

Regards,
Davi

On Mon, 14 Dec 2026 21:50:10 +0100, Hans de Goede <hansg@kernel.org> wrote:
> Hi,
>
> On 14-Dec-26 21:44, Davi wrote:
> > Hi Hans,
> >
> > Thank you for looking into this.
> >
> > I've generated the requested acpidump. It is ready for upload to
> > Bugzilla #2597506.
> >
> > An additional update: the touchpad also fails under Windows 11.
>
> Ah, ok well then the problem is likely broken bios settings.
>
> Sometimes the layout of the bios settings in nvram changes
> after a bios update and the bios updated fails to clear nvram
> making a mess of things.
>
> The fix typically is to enter your bios setup screen (e.g.
> press F1, Del or Esc early during boot) and the select
> "load setup defaults", follow by "save and exit".
>
> If you need secure-boot disabled you may need to re-disable
> secureboot after this and sometimes yoy may also need to
> manually restore the boot order.
>
> Restoring the boot-order may involve needing to boot Fedora
> from a livecd and then run "efibootmgr -c" to re-add
> the Fedora EFI bootmgr entry.
>
> Regards,
>
> Hans
