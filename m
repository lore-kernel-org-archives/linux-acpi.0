Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798367063;
	b=fEmcO4N5gHwGJJJu5V9wVSvDrOd5GZvB93X0BWZOevTvIjAsQxECI9YX03OpVw4Jl2cT
	 CR3WtnZFukR8ZKHIWlCPUhxL0K8bjSXuj3rl9+dq5gPcP7LvZ1WEy/c1CzBX3OCqX/SeU
	 aK1hynqWpXy8+rQKqV//ijq83P3GLUIJ19t86AhKpEe4vT1OxSLBVcee7ZI5gAbQawGMG
	 zc0Tyd1XQQuZ6kQft1P6egEGlV4lBvBtzHb3YHx2qhHrTukJOng8wX3oFkYTcJON6vE0/
	 fae24a7XqsxIKm42CQNUmKjwMX3wCNFx/5w+kOFvSV3gU0HOkyguY4Oem7Tej1rnzCg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798367063;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Received:
	 X-Forwarded-Encrypted:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=w2phWDkLcLwLdaC3UsqyfI6p6D+e0GISv+c9iJwI/Rc=;
	b=K4Fn1qn6SZ/CrSPJRD2z9SMIkehnOl0zsw+ZMKFUwyWZZ0pg1F05ienAaix+PoIHoVpG
	 /R2TfjRhW7NGObmgLDi9jTDYnY2+y5KJailmBrTdM1ECiu/1DCiCTqnT6agCOZfNmbIjc
	 r5Rr37quSZR8oXRHXtHdsgXv7bjXF650janPLFuWOQ0hE/0DZDkG9Ql6qk97OprAPbyoD
	 6mt1Rj2wLpcEwwFav09jtlog9ml9v2FA97+8bmnNOEpSGtY2jZuH6308qTqHJ8m+Xrqtk
	 94LUbzyWziyDY0luEPaRAF+P9PmmSC1SPzJkFRHqFtebTECmqEXDWStRVV4Tjh9WGvA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=joshuagrisham.com;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.219.42
Received: from mail-qv1-f42.google.com (mail-qv1-f42.google.com [209.85.219.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EEB9D606A31A
	for <linux-acpi@vger.kernel.org>; Sun, 27 Dec 2026 10:24:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EEB9D606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=joshuagrisham.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-qv1-f42.google.com with SMTP id 6a1803df08f44-924848e9a9dso52421786d6.0
        for <linux-acpi@vger.kernel.org>; Sun, 27 Dec 2026 02:24:22 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798367062; x=1798971862;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=w2phWDkLcLwLdaC3UsqyfI6p6D+e0GISv+c9iJwI/Rc=;
        b=xNy4tuS852AiCQtw+wCjQ8W1JiBLGHBSKykejdsKKGp99cw7MZE9hyTHh5VxsSifom
         L9T1IsHTn54jL20d7BW+yEMvB7b3L8t/nl6Mdag2G7iLYEg0Q8Zkmr4Qlc1Zp3u5cjIS
         NEAUG2UvqOy7APjqwjLPV6OEmttlN9qTT4feytnrvZtAaRL7zB/RPSEuAns5M54Hy+T7
         EZh2ePVahKeQyBiJrajJc5inDt47BUc5iiM8VWee1FqsDxnp0PtozWqKRDOVvf/d8LDG
         NXgXHgaosGSjWLQVy27Co50su9FeUPmDl0mYUv88L3g5ksOh3AriqqWH2BlsRrSYgBY9
         7SbA==
X-Forwarded-Encrypted: i=1; AL+hErGLQAuNPB2+i9z3/Zc8sGeOjfND2gvh+Qj88KCMGMtyPKclcEdYvPPY776mOu+zZTVx9BXXT9Gk5VFO@vger.kernel.org
X-Gm-Message-State: AB4q+uEd7G0titAC6NeneUmyYXnAHg//fPtS2EzpK6R18eEfsgiVpQVP
	ADxor/nECZCLNDq+mqi5eq6dTTgdcIwQhBllbXAFVrWcQ0LBNLe4Pv11aYv2UQ==
X-Gm-Gg: AZFdTZdqT7NG/pXEypI9Lx4gzXtICvpF2l8t9Ky/rGwqhptR7Su121tbeyl0qnEt7lK
	O/FUJ5ClmnyPtvtDsqNHag/cIy+WtP0tsDM7fb5Pkw0Ss7rc0CE9x0UtuB/4m7ezLeunUh+L2SD
	+LhJFr1boSmrPpeSrtnEARaennfuTMfknbPPL5GKgyg0b6fvBfx6A54K658E552YpmO6CWNVTVu
	qRggWSR8YHhA++EVOhh09XgDh/CDgZArjcNKVlLyb3T2+Pdf1BUBnQf6IVdEiHkfEliH9YKAAHY
	BQEgktEq7MNJd3ZduBLHSdFNqENn47DhqJFSFSswuj5fdSVlJTST6eSuPBLommEfXiYl/UzYWEy
	Hsdq/ifUXuVAt5etJUkAR1ZggwvjiagiHXGcG05AmWVhBqJTnznxeujMCpLm/ZVmqkPoiUj0e7G
	NL0ysx4EQ9ZfzfiFviHeitormi3Sry3IlPfOga1pg0lr+x0QXJrT9JpGgosgxrSz23fNK+Cx6p+
	9gjqSecFNXpgRxjj0zr9fk2YJdIdOFDw6rxwq47zdoYPjD4Zox/4eM6ghl/eBv4wOQRLX/VTXsq
	O0jhs81Paok/XWBXdItSaco3IvA/RH2UyYsGexb1ldLpfgEdEcIq4n02CzwuX9JllgcoOzOXc2s
	Ht9wNy5Ai3V67Wr91oUA=
X-Received: by 2002:a05:6214:62d:b0:923:c21c:5b74 with SMTP id 6a1803df08f44-9249fc5a427mr295123006d6.7.1798367061867;
        Sun, 27 Dec 2026 02:24:21 -0800 (PST)
Received: from mail-qt1-f171.google.com (mail-qt1-f171.google.com. [209.85.160.171])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-9246ef423d7sm203050166d6.36.2026.12.27.02.24.21
        for <linux-acpi@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 27 Dec 2026 02:24:21 -0800 (PST)
Received: by mail-qt1-f171.google.com with SMTP id d75a77b69052e-5607935b21cso60511271cf.1
        for <linux-acpi@vger.kernel.org>; Sun, 27 Dec 2026 02:24:21 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErFypjlljIMFuYKhKldEU+P7cI5T/Sd5EROiV1nFojYNUtlYwSvh02sBdzXOJahYjH7Jez0UwJ91WGOF@vger.kernel.org
X-Received: by 2002:ac8:5e4a:0:b0:55f:c851:8bc with SMTP id
 d75a77b69052e-5608f4a288cmr275985141cf.65.1798367061444; Sun, 27 Dec 2026
 02:24:21 -0800 (PST)
X-Mailing-List: linux-acpi@vger.kernel.org
List-Id: <linux-acpi.vger.kernel.org>
List-Post: <mailto:linux-acpi@vger.kernel.org>
List-Help: <mailto:linux-acpi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-acpi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-acpi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-acpi+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <CA+Qax5=+tC_Us4sZ=QiKxVzYmYZ-W1+Sm8Abnderck4LNcnudQ@mail.gmail.com>
In-Reply-To: <CA+Qax5=+tC_Us4sZ=QiKxVzYmYZ-W1+Sm8Abnderck4LNcnudQ@mail.gmail.com>
From: Joshua Grisham <josh@joshuagrisham.com>
Date: Sun, 27 Dec 2026 11:24:09 +0100
X-Gmail-Original-Message-ID: <CAMF+KeYxyA=qinkQjsk1Jn8+TLka_agontgZ27r-FiWGdzTibg@mail.gmail.com>
X-Gm-Features: Aa3M54oTBwgKIaDlYRf0o-KKv1QHPQfXymqFVqcM4HPx5kur3X8B7wy9TsRTVj4
Message-ID: <CAMF+KeYxyA=qinkQjsk1Jn8+TLka_agontgZ27r-FiWGdzTibg@mail.gmail.com>
Subject: Re: [BUG RESEND] ACPI: EC: Samsung DMI quirk breaks s2idle wakeup on
 Galaxy Book2 (NP750XED)
To: =?UTF-8?Q?Mart=C3=ADn_Murillo_Henr=C3=ADquez?= <martin.murilloh07@gmail.com>
Cc: rafael@kernel.org, linux-acpi@vger.kernel.org, josh@joshuagrisham.com, 
	"lenb@kernel.org" <lenb@kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Mart=C3=ADn,

Thank you for this, and for measuring it so carefully! Sorry for the
slow reply.

I think you are right. Two owners of a Galaxy Book4 (750XGK / NP750XGJ)
have reported what looks like the same thing:

- acpi_ec_resume takes 2.5 s on every resume, with SCI_EVT=3D0 and OBF=3D0
  the whole time:
  https://github.com/joshuagrisham/samsung-galaxybook-extras/issues/104
- about 30 s to wake up:
  https://github.com/joshuagrisham/samsung-galaxybook-extras/issues/83

The quirk is also active on my Galaxy Book2 Pro (950XED). My logs have
330 "stale EC events cleared" lines, including those from boot. 329 of
them say 0 events, and one says 1.

Rafael, would you prefer to exclude the newer models, for example by
matching "Galaxy Book" in DMI_PRODUCT_FAMILY, or to have acpi_ec_clear()
stop when SCI_EVT is not set? The first seems safer to me, as I don't
know how the older models from bug 44161 behave. I'm happy to help test
either one.

Mart=C3=ADn, would you like to send a patch, or would you prefer that I do =
it
and credit you? Either way is perfectly fine to me, just let me know
which way you would prefer and I would be happy to help!

Best regards,
Joshua


Den tors 29 okt. 2026 kl 05:29 skrev Mart=C3=ADn Murillo Henr=C3=ADquez
<martin.murilloh07@gmail.com>:
>
> Hello,
>
> Resending as plain text, the list rejected my first message because
> it had an HTML part. Sorry for the duplicate if you already got it.
>
> For a few weeks my Samsung Galaxy Book2 (NP750XED) often failed to
> wake up from suspend. After closing the lid the screen stayed black,
> and the keyboard, the power button and opening the lid did nothing.
> The only way out was a forced power-off. When it did wake up, it took
> 10 to 45 seconds. Windows on the same machine wakes up instantly.
>
> I tracked it down to the Samsung quirk in drivers/acpi/ec.c
> (ec_clear_on_resume, bugzilla 44161). It matches on DMI_SYS_VENDOR
> only, so it also applies to this 2022 laptop, and here it has two
> effects.
>
> First, it sets ec_event_clearing to "status". With that, wakeup
> events from the keyboard or the lid reach the kernel late or not at
> all, and pm_wakeup_irq shows 9 (the ACPI SCI). After switching back
> to the default at runtime with
>
> echo query > /sys/module/acpi/parameters/ec_event_clearing
>
> a key press wakes the system immediately ("PM: Triggering wakeup
> from IRQ 1"), 3 out of 3 times, instead of 11 s or more. Setting
> acpi.ec_event_clearing=3Dquery on the command line does not help,
> because the DMI callback runs later and overwrites it, so I set it
> from a tmpfiles.d entry after boot.
>
> Second, EC_FLAGS_CLEAR_ON_RESUME makes acpi_ec_clear() send QR_EC on
> every resume. This EC does not answer QR_EC when no event is pending,
> so ec_poll() gives up after 5 tries of 500 ms each:
>
> ACPI: EC: controller reset, restart transaction (5 times)
> ACPI: EC: Command(QR_EC) stopped
> ACPI: EC: 0 stale EC events cleared
> PM: resume of devices complete after 2511.998 msecs
>
> All 8 resumes I logged cleared 0 events. Only the drain at boot found
> any (2). As a local test I cleared EC_FLAGS_CLEAR_ON_RESUME after
> boot from a small out-of-tree module. Resume of devices went down to
> about 153 ms, the screen comes back in about 1.4 s, and lid and
> keyboard wakeup keep working.
>
> Maybe the quirk could be limited to the models from the original
> report (530U, 535U, 540U, 550P, 900X), or acpi_ec_clear() could stop
> when SCI_EVT is not set instead of sending QR_EC. It would also help
> if an explicit ec_event_clearing=3D on the command line was not
> overwritten.
>
> Machine details: board NP750XED-KC1CL, BIOS P15CFG.041.240910.HQ
> (09/10/2024), Intel Core i7-1255U. Seen with 7.3.0 and 6.18.55 LTS
> (CachyOS builds), with both s2idle and deep. The quirk is the same in
> mainline.
>
> I can send acpidump output and full logs, and I am happy to test
> patches on this machine.
>
> I used an AI assistant (Claude) to help with the analysis. All
> measurements and logs come from this machine.
>
> Regards,
> Mart=C3=ADn Murillo Henr=C3=ADquez
> Chile
