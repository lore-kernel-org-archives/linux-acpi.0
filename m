Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797519591;
	b=UPZwOTRcrzPhn1HtNJRnwhefbDzY3YWeAxCAPgp8BaFDSHN3rT9wuxZTfAXVMAx1B3kj
	 fqfChgDhg0P+ijt6Ie/PEwgp4ENQBruoYqsjvZf45jl71cGileqaHo/JHqPzVwO7ZvVfP
	 wCMRNtSujYxRn2j6SgCoAV2oXaT1m2WhUb5VNZLi8StA6uzKJUvWFBybjGeIQTtRkKWdR
	 wkVrh7foTpQR3WHFTzX3GYvRxtozwSvvQGVO77EOiiiGazcy3LbZMiBhh8DN1AeWB4cRi
	 JnY7BCkdo+CvZskY+i3LouLBb9kEBbwnqaomtcFV/ju2E3ap8MRyIqb9csVgvRi8E9w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797519591;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Date:From:To:Cc:Subject:Message-ID:MIME-Version:
	 Content-Type:Content-Disposition;
	bh=e+MqWiPcH8XUj2+ww1wg5WEmPk9RB4Sphh7JzIJvdmg=;
	b=QSWbvuYb7j/qaBMYkUs8+FAbbtPrHBICp7FhRNGqdeLTpwYk/vxztfYSk/VvR5qC3XUy
	 CAZLUBkBtmpXcgLght7fQBNnWo8nZQFNWJOq1NeVgX2MFdReOeL8IN/wmlEzPsIiXsDI4
	 UUZgwxSRsXFvogZx6ACBd07fGpae1Ag6BisLu1CyXGUSUTF1q60ZKKuu71pW/50Nc+nHN
	 lQ68FrZW9QwwDxm7V9GF8MQ95G3+j6pZMkM2QhxYYrtI3dNBq4av40HiTdTQXNcb82PMe
	 T11F5WWU/BnrAImtmLLmpkhz63cZxlch9dKXQEXoFHRCJwoGiNo1XCwOWiJKKpdXamg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=htDdlsNg;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=Vd9n2ern;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 29F2A606A32D
	for <linux-acpi@vger.kernel.org>; Thu, 17 Dec 2026 14:59:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 29F2A606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=htDdlsNg;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=Vd9n2ern
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797519590;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type;
	bh=e+MqWiPcH8XUj2+ww1wg5WEmPk9RB4Sphh7JzIJvdmg=;
	b=htDdlsNga8RuJIsH4bJ29SoZU4nosuhAZSFIGjs9g8A8upbh/jjrKunQAHU8XA1QhQZWY1
	yDIRHCwyhX7Ct2hewv8pR2qY/rJZn9gY8iPRxUijQe0jIXOzlTfcL3B2VpL4icHazx/vH6
	VUeVN83P48R61obkVba1tyhodvQok/8=
Received: from mail-wm1-f71.google.com (mail-wm1-f71.google.com
 [209.85.128.71]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-138-mLrXa2wAMcePoTtVsVK56w-1; Thu, 17 Dec 2026 14:59:48 +0000
X-MC-Unique: mLrXa2wAMcePoTtVsVK56w-1
X-Mimecast-MFC-AGG-ID: mLrXa2wAMcePoTtVsVK56w_1797519587
Received: by mail-wm1-f71.google.com with SMTP id 5b1f17b1804b1-4bc0743d26bso7766815e9.3
        for <linux-acpi@vger.kernel.org>; Thu, 17 Dec 2026 06:59:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1797519587; x=1798124387; darn=vger.kernel.org;
        h=content-disposition:content-type:mime-version:message-id:subject:cc
         :to:from:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=e+MqWiPcH8XUj2+ww1wg5WEmPk9RB4Sphh7JzIJvdmg=;
        b=Vd9n2ernASK/I4zQMxYNWC4R800jP+9tRnVkgsYTYUnGbOKLfx0Udiuc/QHFy9oWAe
         p9WI1SfxpprF5Xnv2l5uU5v6mcBPhHPpvIxs03ZFllhGuVd/iiF0VIsPA+9e2SpWt/Qp
         r53EYXcYkkLFvH7D/SaVbRmOlk+V9Qq7TXJmCYET3fUxPSh2N0X43jCWz40hyj6r9Xb7
         HRRm+dZ2m7lX7IhVM3CNs7fMidmJ3e5+LdQUSdNkZxfr6bhTDxZjtRKRVJzmjg/Btn3D
         gcFfENrIAlM65wX2q/A7cnpoxo8AoEHaMknK+CrDl/QYS2wqSJgaOWcRCLXavbyd7j8i
         RtQg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797519587; x=1798124387;
        h=content-disposition:content-type:mime-version:message-id:subject:cc
         :to:from:date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=e+MqWiPcH8XUj2+ww1wg5WEmPk9RB4Sphh7JzIJvdmg=;
        b=Y8E7DyCVm7YYEDfZXHZZYy/AL4ElKwsrFT3qHBSNFpBoDboLSxAGYX6JHONAryYPeW
         eAIP6uuqUn5OmtIZ9hG4rSFwKpozTmA6q9zfrgnAEhq4EAINsEGA1ui36oSBX22VFOGc
         GrSozp8psPw4E9WKl9+jZFHpjxYs1kgDvMic2Qhz67yExznbNsW57W54tXhpATNrz+ha
         +y3GdgN9uAbfJ5z+k5qvBc1kgcreFdZRjak7e9n9U83oA0qPSqhC82I4PHJYD120sj2H
         uixRMzJ3Wv7mbPSl7b28YW1r361a1fGMRAOgvf92wIXKjur+7kmBQ9Whq98rMzU0FUi9
         xwlA==
X-Forwarded-Encrypted: i=1; AL+hErEu+ZLAuZbRcpIQ6czxoY2PpDvq7jH2QMJay+UsJp3RGqKn9LHT3uizU/ffS77yTQbyyv1DOMQwaob1@vger.kernel.org
X-Gm-Message-State: AB4q+uG+COpkv2jWlQU8ndWV2vxZmWgKF+PLNkgZRu9cGBhIdzPnRq/L
	DSAU4CyTGvf10I9kY8ETmJkd9zb4k2XJZNch1aaNVqTDoLwPi8j63T4Zha+QixsOTpXIM5Quvo+
	dFYfWdVJIjOsc+5qmz/3IHUB3Aqi32l+bRs3sHfCgg0SRSjbeKCtnaQbSXgn43Jw=
X-Gm-Gg: AZFdTZeFOBtqylk8AFei5lBuCiGsnCzpNGRaf4cfurBKaB62drqSRs5Kc6OCCBjKB03
	IbmVC23ivoQpnZdvwuifqcUc1mSyIz3guV2FlBOLhsaecOyj6QfGBzHhsqkLOOPL+8BPTtS50wI
	Db1arMPVG/INKYz1x/zbTBpVhaHyHjAgdts8X8RSPSeoTTpagkc6GWpAiTiQcUKouRBBi8i0pzc
	l63besKSmwRA4MPqlvMiTHIDClJOdkygNLUTFCvOC5V3cTxanVmsbFM0pyFe1r13zyI2x1LwSt/
	4xxcUVfFtlM5ukTv5ZbwPD0RPvKZ+zf9IfJ1WJmdgkf30lhuc6aO+Ftvifd8Bdv4cB/HmTUHmw6
	87xKkvb3jhkjqgA/Ykd6z5kO0e+dJszDY+pPL2UxwFg5pgQEnMCr7FTNrsmUfC3tdmRW5kB/1r4
	V08fnHShrX8P2ORw==
X-Received: by 2002:a05:600c:e551:b0:4bd:8449:7903 with SMTP id 5b1f17b1804b1-4bd9e0dabf2mr29582295e9.28.1797519586689;
        Thu, 17 Dec 2026 06:59:46 -0800 (PST)
X-Received: by 2002:a05:600c:e551:b0:4bd:8449:7903 with SMTP id 5b1f17b1804b1-4bd9e0dabf2mr29582035e9.28.1797519586265;
        Thu, 17 Dec 2026 06:59:46 -0800 (PST)
Received: from jlelli-thinkpadt14gen4.remote.csb ([151.29.61.168])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c327ac1sm14587258f8f.36.2026.12.17.06.59.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 06:59:45 -0800 (PST)
Date: Thu, 17 Dec 2026 15:59:43 +0100
From: Juri Lelli <juri.lelli@redhat.com>
To: linux-pm@vger.kernel.org, linux-acpi@vger.kernel.org,
	linux-pci@vger.kernel.org, linux-rt-users@vger.kernel.org,
	LKML <linux-kernel@vger.kernel.org>
Cc: Tommaso Cucinotta <tommaso.cucinotta@santannapisa.it>,
	Paolo Valente <paolo.valente@unimore.it>,
	Andrea Righi <arighi@nvidia.com>, Phil Auld <pauld@redhat.com>,
	Juri Lelli <juri.lelli@redhat.com>
Subject: [ANNOUNCE] Power Management and Scheduling in the Linux Kernel IX
 edition (OSPM-summit 2027) - save the date
Message-ID: <ayP434R9t1GiSUGS@jlelli-thinkpadt14gen4.remote.csb>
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

Power Management and Scheduling in the Linux Kernel (OSPM-summit) IX
edition - save the date

May 3-5, 2027 - UNIMORE, Modena (Italy)

.:: SAVE THE DATE

OSPM is coming back to Italy!

Please note that this is a "save the date" announcement only. The call
for topics and registrations will open in early 2027. More details will
follow. Stay tuned!

.:: FOCUS

The IX edition of the Power Management and Scheduling in the Linux
Kernel (OSPM) summit aims at fostering discussions on power management
and (real-time) scheduling techniques. The summit will be held at the
University of Modena and Reggio Emilia (UNIMORE), in Modena (Italy), on
May 3-5, 2027.

We welcome anybody interested in having discussions on the broad scope
of scheduler techniques for reducing energy consumption while meeting
performance and latency requirements, real-time systems, real-time and
non-real-time scheduling, tooling, debugging and tracing.

Feel free to take a look at the reports from last year's edition:

https://lwn.net/Articles/1078697/

.:: FORMAT

The summit is organized to cover three days of discussions and talks.

The list of topics of interest includes (but it is not limited to):

- Power management techniques
- Scheduling techniques (real-time and non-real-time)
- Energy consumption and CPU capacity aware scheduling
- Real-time virtualization
- Mobile/Server power management real-world use cases (successes and
  failures)
- Power management and scheduling tooling (configuration, integration,
  testing, etc.)
- Tracing
- Recap/lightning talks

Presentations (50 min) can cover recently developed technologies,
ongoing work and new ideas. Please understand that this workshop is not
intended for presenting sales and marketing pitches.

.:: SUBMIT A TOPIC/PRESENTATION

Important dates and instructions on how to submit topics will be
announced with the call for topics in early 2027.

.:: ATTENDING

Registration to the event is mandatory and is scheduled to open in early
2027. As in previous editions, we aim to keep attendance free of charge.
However, a small registration fee might be necessary to help cover the
costs of organizing the event. Further details will be provided when
registrations open.

.:: VENUE

OSPM27 is hosted by the University of Modena and Reggio Emilia (UNIMORE)
in Modena, Italy. We appreciate UNIMORE's generous support in providing
the venue. Further details about the venue and logistics will be
provided in subsequent announcements.

The summit is organized by and for the open-source community, and
everyone is welcome to take part in an open, collaborative environment.

.:: ORGANIZERS

Juri Lelli (Red Hat)
Tommaso Cucinotta (SSSA)
Paolo Valente (UNIMORE)
Andrea Righi (NVIDIA)
Phil Auld (Red Hat)
