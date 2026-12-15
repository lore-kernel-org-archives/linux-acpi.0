Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.48
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797309809;
	b=EvgWtJfVK/OefkGyS8biQtgYF4OBqaPId+V1jf7xaiMNoToc7q1fsNxFPWFZK6LKvmNm
	 2Sr/XzTjdVG7+gmVInGOooff1lmgjUPb1JG3Xy1KCTLRnPlNIdbCdWiISNPHbierxIFiF
	 kc+Pthsm/RyiNfL+j19gjDKBI3XAEooA4sY+rs9NtYQTEPdU2Cgyb1f/zMtRCIM7sHuTh
	 J9Jq4AHj1km5YVKY44dndJgq2A0ynj/whnxiQ/0dF9jp6BMS3KsLu+u74r9/YRA6q1VCg
	 y7iolQtUz6baVtFtOz0k5eQe/17jfrdyZ9ihTrRkuTVYEBEFU0fTPPNYty4WFqZRZ3Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797309809;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Content-Type;
	bh=kWF+S42Xtvo6rncI1Vc3mVgI1CZxuV2qHxJV92wH180=;
	b=I+5StGOiL736lIR2DJXGhtwxF7INP5zQm6mQlsgjnI/hl6UMbOGvXh2XVLZ+VF1Jo0MB
	 4VUkN5p3UuzaiRPkneaLqIuGEzX5WJ/hOZ9iMlHrpQO5JQaXHrVq3JmLBfZYhq5Wmrzuu
	 p9+ANTnFQuI9R9vJXmSIZPC+02R6rvW6kgpe9VwfSG5WCKZhHwWBu5Uin3a+wA3G6dsDA
	 SWkwoGUaq4eUlkFvZQA6kBwJf0fBzrNJ/hcvQyrSGCb3Dl0i5d/LtsMwxdH4dWvUoT8Nv
	 qcUVt9z7RYBQlc5tBm8tqEP1UXty0x9vDJkNMAAVj1BIB6CfOLUbMVxllTrFvfplHRg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SjmFLVAN;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.48
Received: from mail-ed1-f48.google.com (mail-ed1-f48.google.com [209.85.208.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B1E4E606A31D
	for <linux-acpi@vger.kernel.org>; Tue, 15 Dec 2026 04:43:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B1E4E606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SjmFLVAN
Received: by mail-ed1-f48.google.com with SMTP id 4fb4d7f45d1cf-6b8627e0eb2so255423a12.2
        for <linux-acpi@vger.kernel.org>; Mon, 14 Dec 2026 20:43:28 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797309807; cv=none;
        d=google.com; s=arc-20260327;
        b=Z6c3D4XUWpq7f9mNFsOjefBzl0tOWRIWVEAuAOtsFQDk39fcgzlxBv4NQLGLsicZ9T
         tOt+JF5T3zGORa63ACP67pvJ6J5UNWp4yuXh49Pu4d/2KC1A5WS6BqImEEAsPvtq3i8Q
         qcs0GQJwENdqBH5Xm56wc4ZIC8KQrz3s5afu6voiXSQZilS2UySWO533y1+CNp7MVNdb
         vCa6tujcjW1f8E15jTmPdIBtGUPtqDGNUJQikQNIajW7dfVIdx0IPXJQzOSwmzoJC8l2
         XN0w35AZWWjnpoKcQ8J7+3mZos5d9TuOEx2bx4MVcR/5ycpY4zFRi8Hiqz5aFevDGYoJ
         VwTA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=kWF+S42Xtvo6rncI1Vc3mVgI1CZxuV2qHxJV92wH180=;
        fh=GmFy5nA39On4RWbrn/GETH8dUHq8oY5XORs93v5i3qg=;
        b=Aq3vwJSHM38jOePWjMba8RIGaCv8zWG5Cwey2zJ9oqS581ChIT4j2d8HfYQI6Kv/hb
         R/6OeCD8fIhq2cnPtQmzbbtVuzY07fKNxwjWCIyQ5FUHhSUsUKXPlSf/F9oWoMDFbpE6
         /4tDP+fFS6NHV4CVPYpXLRRNuzngt8pm5dZPkMZVXyX5eEqiqT3hO6kmQd3k26v3MgcE
         teimwlfOmCcTvUAKHQMJWThsnUwUNxj3TCJgZki/kJb6v4eWmxFjsw2a+Lw9OND+CaVi
         BjGoeiOXrWtyOuQJcPECqW6Y32CtwchR0tgWASkTWCgkcNiuvCGL74a4QFBmkQSX9Pc+
         UfSQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797309807; x=1797914607; darn=vger.kernel.org;
        h=content-type:to:subject:message-id:date:from:mime-version:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=kWF+S42Xtvo6rncI1Vc3mVgI1CZxuV2qHxJV92wH180=;
        b=SjmFLVANCqKf1WIFl9fxvPZFw+h0RdgYj5kd8xt7rLW+DNIdtYE5AaucZOsqW3TYdB
         G2yG1g6vkl1rRdjW4xXxWdR2VDyt/U/+8vSZ03kUJXK0mpFFNO/uLNzvrv/3nnL7degH
         nayEYJ8pWvRmOhRixwVpc3n91B6FFbS4UnbKWxCVw+usi5qA+EYSQB+mVDcTwbiA7+o8
         VYz1AxJ9sSIGR9yZEqszsdRGX+YKUa6pe3K5ZWRk2vYK+qpLuaa4+1K50nK3H4pTLGUw
         yGW+U3JKLDsyvP9kIGRNGoU5e6+8hUAa43uvPbH/al3j1Dcz6/Fm/Xgzv8/BmCpYozjf
         ngoQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797309807; x=1797914607;
        h=content-type:to:subject:message-id:date:from:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=kWF+S42Xtvo6rncI1Vc3mVgI1CZxuV2qHxJV92wH180=;
        b=ZO88hIdd1CgSmJceeahF4Cokm3v7hAPiovKNF8JgAMrGBAfdOgm5HmcsQEN/FLtg1h
         7w1PpdkpsP6irnAJ7AtsXvkRMxr6IdILaP0fEBAuovrLnDe9dbmQCcNVyQLPt51RKdMr
         s4d0rNM3I5L+Amu+uev5nmlCZVsl4wNm23vLKDXAH+VdDqdvD6BpsttprKz2hZF3p4Yo
         maSjoNbiil8xxIy7iBFDXvTWSg6hA17rqAcYL5mZKIqZbrxQv118bkZ9KTudBdFHtk7A
         Ky+9kINU6zeGWp5FfS9YQtPBE8tYbWMRT0AgiPT0qTING4lvFq1xBHAfUbch9JDAJf76
         /++A==
X-Gm-Message-State: AB4q+uHCyvstBCRYJqrjKTMoGWRESWKBs/5wD35JHf3YzBT2XnELVCvq
	rcUXihXVHwVwOcvP7/tqJgXB8In1PHFQxIOWzZeZgXjRb/vKUBWunMx4WdvjJ9jU6AmgylI4X9B
	G65oWHXvPywOt1vzRzYGloMCTHU9QHLp9A1RiKWc=
X-Gm-Gg: AZFdTZfJQcgYWB95AXa+sZJKQ6JV99H3LfYEL5a/AfXDs1FmzICGGtpCOkfTo/ZbIZy
	MdKzluuIDczZdrGl0f9NU0L2BhHhd4Y2OltdH6CiQwDBdeTaq++j0578z8TNgh9BnUU0n4Ftuxy
	mcbzFypHsw0CxE1tpx7nH17MnvJpvbtOLWSdCihQAskk1SK6nEvNpuT3ttLcwiEbsBtmXLCPYnF
	++Aug2wIjKlqsIQl/8M0mYK5q+Mlk4i1NakY+GTALJluZJuUN1rmLADvBKOcPoq+HtAocvB0JdZ
	TXoMvmotCVM7VV19KpoVVagDKh0vNAxeZ9HRW6gTSTeoRRI/+14JWcB18oG6sZthEotPmpl8Nbx
	pdam1VBPbrwHJoBGnihh2u4PuofxYoDaKFIqnXjXv2MoVMdZr6TD7TL0+7XpHpUHMBijKvhf4rE
	ygTgrDKuvOe7EZ/lL+r7ehhGUKJcp/o8cqgxxjbHV00OaWcx8+MlzpCEcqxCDAMauZqz/SZj9Po
	g==
X-Received: by 2002:a05:6402:c4c3:10b0:6c2:ff6c:9377 with SMTP id
 4fb4d7f45d1cf-6c7fa2b1330mr235402a12.17.1797309806983; Mon, 14 Dec 2026
 20:43:26 -0800 (PST)
X-Mailing-List: linux-acpi@vger.kernel.org
List-Id: <linux-acpi.vger.kernel.org>
List-Post: <mailto:linux-acpi@vger.kernel.org>
List-Help: <mailto:linux-acpi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-acpi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-acpi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-acpi+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: Yesunbileg Gantumur <yesunbileg.personal@gmail.com>
Date: Tue, 15 Dec 2026 12:43:15 +0800
X-Gm-Features: Aa3M54omsjGVV1vFlzrUTdaPxDtU6Os5M0rPefvDK2DIXucd8-9OWP83wFv-2Jk
Message-ID: <CAKiCRoCMGzXYfXF7+eCFJ-ph4wV_ZO7JEGzUHbNEiGanWWBdNg@mail.gmail.com>
Subject: [BUG] ACPI: Battery capacity jumps from 97% to 100% when connecting
 AC power
To: linux-acpi@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

ACPI battery capacity jumps from 97% to 100% immediately after
connecting AC power

System information

Laptop: Dell G15 5530

OS: Arch Linux

Kernel: 6.18.65-1-lts

BIOS: 1.34.0

Battery driver: ACPI Battery

Battery model: DELL 70N2F47

UPower: 1.91.5

Charging mode: Custom

Start threshold: 75%

End threshold: 80%

Description

The battery capacity reported by Linux immediately jumps from 97% to
100% when the AC adapter is connected.

Disconnecting the adapter immediately restores the previous battery percentage.

The issue is observable directly through
/sys/class/power_supply/BAT0/capacity, independently of the desktop
UI.

Steps to reproduce

Configure custom charging thresholds to 75% and 80%.

Disconnect the AC adapter.

Allow the battery to discharge to 97%.

Reconnect the AC adapter.

Observe the battery capacity immediately change to 100%.

Disconnect the adapter and observe the capacity return to 97%.

Actual behavior

TimeACCapacityStatus
12:35:39Off97%Discharging
12:35:41On97%Discharging
12:35:42On100%Not charging
12:35:44Off97%Discharging

Expected behavior

Connecting AC power should not artificially change the reported
battery capacity.

The battery should retain its actual charge percentage.

Charging thresholds should remain effective across AC connection and
disconnection events.

Additional findings

The battery previously also charged from 93% to 100% despite the
intended 80% charging limit. However, the active firmware policy
during that earlier event has not been independently verified.

The current BIOS and kernel thresholds have been verified as 75%/80%,
with Custom charging mode active and Advanced Battery Charging
disabled.

Investigation requested

Determine whether this behavior originates from the Linux ACPI battery
driver, Dell firmware, or battery management controller.
