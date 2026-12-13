Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.52
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797172547;
	b=drF60cSbuuhIUAxgB63IvRnxuAqpULYNV8QIK+piWoWWtc81+MigUFhl4OfQFhv9IP+/
	 yPpJ9hBSKbGCzrSK/rtombUzH1sOm8VPtu+8aghqu9UUHZwyWE4Oij973BCjn40MNz814
	 3TssuQqi5R8yJdfnX2AQmq8o+6oAeUt5+aH0GHz4asPT0E0Ar4dg3ujTODiuoF7zcA0oU
	 54woxq7rcWVJtYunHvrQxRM8SGN2BW4FmvxrLJOc1BMiIe47map5hEYbgn5nWqcsWvfKr
	 hJkRUhYfE+W0tLsp/7gyHAogjgaIAyr+ZXmGlsOQP2vtdgl4s/BbSRVlgpcgFMIkRCQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797172547;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=oUndrAW4Q6q5iHjkJQ8H1Ct8p5Lf5mHYwDoWRHIwCVc=;
	b=c8gHcnP5KFQMdN36ZSCTd9Ix/E58J1F8XoSIUA3kwFQPSrKYHfzsBa3qyANNYB8mubBV
	 mJ6jMAnxNy+Bgg62QYE4N6QQ2eUGHsTVpmco2q9fVXIw37CHRCDj+vBm57ivD6ll+Vr2P
	 6gMWeXYSJsAwzqmO2DcLhtDj6gXJHziAKd4buad2/wPJ6oEQqQIz8BOXWLZnOePNLIZJp
	 IMwbWn6xiYY86deg7tP7qdrsU2249iXQKTd0tMV/zEhn2D7dwHp0gH6KoX9QcvQspB8+r
	 rQMyvV2FyQ8isFsHS1njRMQOpPT0gOWAP6d4f9ONZafk4CRji7oszvmH9Jqj8Aol2Qw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yUhqHqqe;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.52
Received: from mail-yx1-f52.google.com (mail-yx1-f52.google.com [74.125.224.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6B1F2606A327
	for <linux-acpi@vger.kernel.org>; Sun, 13 Dec 2026 14:35:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6B1F2606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yUhqHqqe
Received: by mail-yx1-f52.google.com with SMTP id 956f58d0204a3-67db8985419so2536498d50.1
        for <linux-acpi@vger.kernel.org>; Sun, 13 Dec 2026 06:35:47 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797172546; cv=none;
        d=google.com; s=arc-20260327;
        b=CdUgFZjl8KHHgkMk/r0C/GYReITxryy/nCeYIFcW8GqqF4gHEmo9ZymPovtx3MBs/f
         d+hYZVUiL7GsPOS9FClsFubiWypndR0fZkwLbVsuxY6Sskl0Uepl/Q967dntDRN7YolL
         VAymcsKMhGhfP9tdAw3wFdZYJhiboTGWNikZDYXFRl4WPogHlscr8sts9CxVq63LKGyH
         JTq5leuS8Fj3hjj6bX5/uL4FoORUHzO0KdFJysBHxJ5fLuOmN3KMaGN0hc7LfbsUN1gj
         W1hIxKK2ON3H1uTVBANs7u1U1Y+xEHCO9xbNIdBMmX3L7h2eHoQXZ4XooDkNglknLGU0
         nKMg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=oUndrAW4Q6q5iHjkJQ8H1Ct8p5Lf5mHYwDoWRHIwCVc=;
        fh=6z44zstgD7Nf+Ntm80+lBfGe5R26FWxHRJ5lhd9+byY=;
        b=msmO4Mk32g2NjR5hlmp6ji8I1f2p3LuXTuAkxoWAdjp/+LBZZKdcdmPvh822t2EcTo
         lRWPym/F4a6WRwA+JctBLG9z1QElDxV/8CTa5NBL1kEctBuXf19bJar0cUofd3vJmYke
         NKREDzVE9aaBZvHot2/KsofPAoVhKiGXEuPj0BXPwdQFdBmPjmy9mDH+BNtbCQqqrN2G
         G8id72MBeLn82hC8k2PZ4lyUI+3gWfGqDAEh4+gNTUjPUZCiMDb1+cSFE1T/DRYXTb9V
         cVV2Ih+Prb9HuYiY4BbOeUxVE6mrx4cjcl3aH72JEbGhUp4ruFkbWV6jf9+nuiBZhvbR
         QTww==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797172546; x=1797777346; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=oUndrAW4Q6q5iHjkJQ8H1Ct8p5Lf5mHYwDoWRHIwCVc=;
        b=yUhqHqqevgvnwfX1YFPCXVnE/e0ibJJNVcvD/auMaprKBsmjsMhL2WDAAnJb18I7Rt
         y0oQtDZdeGugjonMc34lILHiP7ANUHvfm00ASLB5otlwVW8u5Keb5B3Kv3hgKCjNkYyH
         pbHNqAlVqWSBdHOimrpltRluSHJuqg+UeTQCN7eM8XdWFkzRCV85YOno9vY7ia8Dz56W
         XlgCBDS7LbG49GcZTjtBZlfXYKATceMKGbHuKJG3vFWUl+8fsOHan9u8zHz5TycvcX3v
         eDiM+NCATW5Sw+AnlvDNwM2uLeOxGWFYROxdtrHAiKIYl9CDGn+PHjc99NZsPEjFZm8I
         wzqQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797172546; x=1797777346;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=oUndrAW4Q6q5iHjkJQ8H1Ct8p5Lf5mHYwDoWRHIwCVc=;
        b=NFnvO5HR9iouBpSifatkeeGpSzhlr9NttTmj99yLOgsJ6L05U+OJbylChqPOjFerz8
         mUwxDSfAX2cnBNUBjWk0a9nAQ/3025Bv3OHbSgtFPmOGvLsSEzhAgfu6BxDkWAPPec5o
         S4YaxG/uk/HmwutaTd8dKKyx8B7Hj3ZuVuWRMjifzzN6FeexOoitT00tPhKWuVET4Duq
         p5iq43yXp6R6JCOGrwThByXQnJcM2PIOveMYoRVbZkgLWVLrdyXdNojAVU9RCTh/ktai
         vglOuEtG5fssB2brgIhEMjvCZXvJ5tnxphpB62TLvg30j6y6hXNTMAoctiZfDfTsYS6U
         N+Cg==
X-Forwarded-Encrypted: i=1; AL+hErFVg9+zQK42KKqkJDR+lzaYZT5qBLgBmFBiSQTmm9LRFmwllAb38y9h7ZspUjkubwnaEGUi6nnV7B47@vger.kernel.org
X-Gm-Message-State: AB4q+uFkD1iDKCwqJ9k9zgIejmWp0q3ZHD+r59gdWG1h8Urra+mtry7W
	mwDPnhDnQAIFyuBfSDRJIzMDzijVzcgiglz44qtAon4S6mG7SaSDv6cSYqcVfWecB9C17HFhRSl
	yt1CsSDnzIXMH9uIAe6o0R7nzsklNTWM=
X-Gm-Gg: AZFdTZcAPckJlrscN4ZdSRHbNkMbFoxN6x8d36u04Fr7LyGcDHu2qwF2ww36CPNbdgl
	xyy/IjFeAKSBgnVbQpKv/nKes9GpP+awjCpBOOVCZwdeAuhr+BuCAKgvUP0fv8FJT/A5hZgFcDK
	99H9R62AgXDiuF9ROTgvs0H7m7A1HdEjf/RVHjf6IYZ8FLMqEP+UbS3aZJDdiUaka0VTFGwE3E3
	1EP9EpVqEjlgk+KZnTANkpP2KfVqFkz4xWEBF0SbfQ0/qi6ROWDLZ3kx0ICSK4LvX3lH4J9+YWa
	pugLhsSvxiVjdrdZS+yhUrPWEdxdBZxSvAy8Lfbky1HtT9t6gay7WjkoljgBIX4JQmyBbk0A+/H
	lb4wlbnZ94i6ovPBxth6pj+LLLaWtLFKR0nNbXV0nmNjkfCwXAcDUDbcGgUB4jC2F8NVwIIka1q
	Al4ZrS27LJGp9We0qDQ4KQTkyTSSZplk1q2rUZKWjAsH0fgx9cXA8F95U8jy9odPeDEO8DoJuTT
	Zttwww48WnsVJfuL8m+LlXb/v1i6LvfG2Jm4TGKZVDhorHI4M7y74Fb0vQb6A==
X-Received: by 2002:a05:690e:4788:20b0:67b:ea15:ece8 with SMTP id
 956f58d0204a3-68064619834mr896509d50.101.1797172546434; Sun, 13 Dec 2026
 06:35:46 -0800 (PST)
X-Mailing-List: linux-acpi@vger.kernel.org
List-Id: <linux-acpi.vger.kernel.org>
List-Post: <mailto:linux-acpi@vger.kernel.org>
List-Help: <mailto:linux-acpi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-acpi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-acpi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-acpi+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <BY5PR12MB5511DCDA81590EB57E7F9F40F9512@BY5PR12MB5511.namprd12.prod.outlook.com>
 <ax6sDfTWg6xmFj29@ashevche-desk.local>
In-Reply-To: <ax6sDfTWg6xmFj29@ashevche-desk.local>
From: Andy Shevchenko <andy.shevchenko@gmail.com>
Date: Sun, 13 Dec 2026 16:35:09 +0200
X-Gm-Features: Aa3M54rKiqO0lDiJVHQwugIboqGoTSvrDRmhZJ8qK-Rt515gR4LwyE8cP0Y1w5I
Message-ID: <CAHp75VdUwPzTNmL7_+7JxZzuMi1WS+0RcPti0Yjm9eg75aHr7Q@mail.gmail.com>
Subject: Re: [BUG] ACPI: Persistent GPE 0x6F interrupt storm on ASUS N6506MJ
 (Meteor Lake), two pending GPIO SCI sources
To: Andy Shevchenko <andriy.shevchenko@intel.com>
Cc: Theodore Winterbottom <TheodoreWinterbottom20661@outlook.com>, 
	"linux-acpi@vger.kernel.org" <linux-acpi@vger.kernel.org>, 
	"linux-gpio@vger.kernel.org" <linux-gpio@vger.kernel.org>, "rafael@kernel.org" <rafael@kernel.org>, 
	"lenb@kernel.org" <lenb@kernel.org>, 
	"mika.westerberg@linux.intel.com" <mika.westerberg@linux.intel.com>, "andy@kernel.org" <andy@kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sun, Dec 13, 2026 at 4:30=E2=80=AFPM Andy Shevchenko
<andriy.shevchenko@intel.com> wrote:
> On Sun, Dec 13, 2026 at 09:07:35AM +0000, Theodore Winterbottom wrote:
>
> > I am investigating a persistent ACPI GPE 0x6F interrupt storm on an ASU=
S
> > Vivobook Pro 15 N6506MJ. I have narrowed the issue down to two pending =
and
> > enabled GPIO events that the firmware's routing logic maps to GPE 0x6F.
> > I would appreciate assistance from the ACPI and Intel pinctrl maintaine=
rs in
> > determining the underlying cause and whether a safe kernel-level workar=
ound
> > is feasible.
>
> Isn't this the same that was reported earlier
> https://lore.kernel.org/linux-gpio/CANRTNrMwu27kejOB=3DG3XoTKHuD5wbwvjymy=
EmThWB_zFkBH6Sg@mail.gmail.com/
> ?
>
> The patch is available in my tree
> 8e5ea87931e7 ("pinctrl: intel: Mask and clear interrupts before requestin=
g the IRQ")
> (in the browser you can get it here https://git.kernel.org/torvalds/c/8e5=
ea87931e7)

Sorry, wrong tree, the correct URL is this
https://git.kernel.org/pub/scm/linux/kernel/git/pinctrl/intel.git/commit/?i=
d=3D8e5ea87931e7d98626186d6ab6fed3bfa650d825

> and will be passed to v7.5-rc1.


--=20
With Best Regards,
Andy Shevchenko
