Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797239669;
	b=D2XYbs4N8ptHIt2wwkSo73ghQALL/dg9K8CTn/k5ylOmqN8cPf2pC8tJM5QU/GJeWQO5
	 8RAWRZhrCWpHS4zrug//RmcGYwfgXo+5sfZlCZPeOKQKA8c2054rnTT80Oxg5jouNwVhu
	 6U1L9+LUHJ115WYmyF5u0HrnT5/kOxkfB/2HVP5EN6+xBWmfek7WzUhaEpo3q8bQyydL2
	 pljhmicd6JHGi3yi3fi70RazyoMypb9PgQVc92odijFBS+n2RvSC3o3moguJIk6SQBW1D
	 F5H9e4rLW0Ikz1xzaGyOJjn0d/8McFvZBJxDBnMT7dJSrqQL7aqx+Zarb2wZDr3+lmA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797239669;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:From:Content-Language:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=q6dKgfjpuvDoRytGg8tkLZz/IqZ/HhKZcRdPHw6f6Hk=;
	b=Hjk9/Lfwx9d2tLr1O6ETrA+Iz1PfGns0Gb9pgjAeft6NeX63TysgxPiJqY++GzW6WC5C
	 kqAZUBdqLXT4xGpEV6n78VguOmwV1JFt9IBb2kx8eXjoav984DP3HWZ3WCFd0+YopQmwf
	 qk6cx62nPdQTRrpR5wf2A+OgurFgv4iJRHFCArGRTqkDTP++Dw+4yqiwOE8d2n3kEiOWh
	 G9/Jx6PoIshnNCE3C6VEp7tuIrd8ufnD3gKh30DOQnAGcxyU1eugV3u5E7ne6ykkQ01O+
	 ONKHIhUaFFO+5dL3heEdvXB4MNjmuT264HzMr8TkGIOPu1KCNlf0j+NpEBhmbVtgR7Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=INw2x9gj;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5DC3A606AF0D;
	Mon, 14 Dec 2026 09:14:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=INw2x9gj
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 12F2D1F0156D;
	Mon, 14 Dec 2026 09:14:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797239669;
	bh=q6dKgfjpuvDoRytGg8tkLZz/IqZ/HhKZcRdPHw6f6Hk=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=INw2x9gj/G4/I/e2nJEkXWncTxqHxmrN+bC2M932I4/aelnYZcHy5PKo3cr9YFGo6
	 98Kv40keWzw0PO6Ad+KA9iOv7hiGAETFapxNplnI44xCV2OWrq6itbebb01olueDIn
	 wV8/VNMKkssar4fILjIyQIld8LOOysM7bIC6HtDf7GjD02hWIKjms7KmKI9t+lZsQ3
	 pIVAQdXSH4qIxYoYnXocumYxQb+blU1qCi5aZhzOIpzjRmylQ7rAJ3Bxz8bTyh99f7
	 /OFADxJiW8tJ4DRPeJa8F0pOWEs2KefK/sNkemsk6geAJsZas3IatixL05QojPjGUh
	 TYSPqB3pL0Hbw==
Message-ID: <5a7cf04f-170c-4bd2-8597-f4dbd1b17bc5@kernel.org>
Date: Mon, 14 Dec 2026 10:14:25 +0100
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
Subject: Re: [RFC PATCH] ACPI: x86: Override I2CD status on VAIO
 VJFE69F11X-B0321H
To: Davi <daviazevedopessanha@gmail.com>, rafael@kernel.org
Cc: lenb@kernel.org, linux-acpi@vger.kernel.org,
 linux-kernel@vger.kernel.org, heikki.krogerus@linux.intel.com
References: <CAFvbL31N71EaUp8GLj8YLUyHAEstQvm8m-YkNdQ2=80cwxAR0g@mail.gmail.com>
From: Hans de Goede <hansg@kernel.org>
Content-Language: en-US, nl
In-Reply-To: <CAFvbL31N71EaUp8GLj8YLUyHAEstQvm8m-YkNdQ2=80cwxAR0g@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

Hi,

On 13-Dec-26 03:33, Davi wrote:
> The VAIO VJFE69F11X-B0321H with BIOS V1.24.X reports the I2CD
> controller as absent while its TPDD touchpad child reports present.
> Without a platform controller, the in-tree I2C HID drivers cannot
> register the touchpad.
> 
> Hardware is Positivo Bahia - VAIO VJFE69F11X-B0321H, board VJFE69B,
> Ryzen 7 5825U (AMD family/model 0x19/0x50), AMI V1.24.X dated
> 2025-06-19.
> 
> Static ACPI analysis found that I2CD._STA requires TSOS >= 0x70 and
> IC3E == 1. TPDD._STA separately requires TPOS >= 0x60 and THPD == 3.
> In the control boot, firmware status was 0 for I2CD, with no platform
> node, while TPDD reported 15. The initial TSOS and IC3E values were
> not measured.
> 
> The physical A/B used the same Fedora-prepared 7.3.8 source and
> identical resolved configuration, with different release suffixes
> and local signing keys. The prepared command lines had no explicit
> acpi_osi argument. Secure Boot remained disabled. Neither
> amd_i2c_enable nor v4l2loopback was loaded. These were not official
> Fedora-signed kernels.
> 
> The control had no I2CD platform device or touchpad event node. With
> the override, the I2CD DesignWare adapter, TPDD i2c_hid_acpi client
> and hid-multitouch Mouse/Touchpad devices registered. A repeated
> five-second input test on the 0911:5289 Touchpad node counted 0 bytes
> hands-off and 30480 bytes during finger movement. An earlier run
> counted 13680/21696 bytes and was inconclusive. I2CE/F remained absent.
> These are photograph transcriptions and physical observations, not
> raw logs; cropped paths have not been reconstructed.
> 
> Override only I2CD on the tested CPU, product, board and BIOS
> version/date. Retain the exact CPU, path and four DMI checks used in
> the tested build. The candidate changes only the source comment
> relative to that entry. It neither writes the firmware presence
> fields nor explicitly invokes RSET, and leaves all children and
> siblings to their existing methods. Successful enumeration does
> allow the normal drivers and firmware power callbacks to operate.
> 
> The A/B supports enumeration and touchpad activity, not which parent
> firmware condition caused absence. Clicks, gestures, suspend/resume
> and long-term stability remain untested. Secure Boot and EAC
> eligibility have not been established.
> 
> Link: https://bugzilla.redhat.com/show_bug.cgi?id=2597506

Before we add a DMI quirk for this, can you attach an acpidump to
the bugzilla please ?

I wonder how TSOS gets set, note that is different for the TPOS
TPDD._STA checks (according to your text).

Regards,

Hans



> ---
> Hello,
> 
> Tool-use disclosure: AI coding assistants GPT-6.3 Astra and GPT-6.1 Sol
> assisted with ACPI source analysis, the narrowly matched quirk, test
> automation and this message. GPT-6.3 Astra played a fundamental role
> in developing the fix and preparing and validating the experiments;
> GPT-6.1 Sol assisted with subsequent review and submission preparation.
> The requests were to diagnose native touchpad enumeration, minimize
> the workaround to I2CD and check it against kernel source and A/B
> evidence. I performed the physical tests reported above. Automated
> checks covered patch application, style and laboratory boot.
> 
> This is an RFC for early guidance, not a request for stable inclusion.
> No Signed-off-by or Tested-by tag is asserted in this review draft.
> A genuine contributor DCO sign-off is still needed before a
> merge-ready submission.
> 
> Are override_status_ids and this conservative match appropriate?
> Would you require a different way to constrain the quirk or specific
> PM tests before considering it? The four DMI slots are occupied by
> product, board, BIOS version and date; there is no additional vendor
> check. I have not generalized it to other BIOS revisions.
> 
> The Fedora bug also requests an early officially signed test build
> while upstream review proceeds. VAIO has been asked for firmware
> guidance; no firmware correction is confirmed.
> 
> Patch application was checked against mainline commit
> 239844758791b9204d574c61f67b87e9a08c6b43. That mainline revision has
> not been built or physically tested. The patch also applies to the
> exact Fedora source used for the A/B.
> 
> The original patch is attached to preserve its whitespace and formatting
> for this preliminary review.
> 
> Thank you,
> Davi Azevedo Pessanha

