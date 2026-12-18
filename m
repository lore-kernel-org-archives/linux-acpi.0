Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797623662;
	b=wUdNvRQFcpdzVx/ff4c/GIETgZr2rOjkdb8GCLUySPeGF61tlVGJDqJB+fvnhxT2fkTZ
	 HonAyJCFKz3N2rnYe1Ur811wWmpe/byJ948747THhfeAhFrNFzGbP/iBqNLpfnlg2CC4J
	 15YHOdfWcfraIIUzvS2WhRYx6zsP4HuQeLUTHrayfd99bhsW5FGPCHwiepEGfZlrPVf54
	 yi7HHjon/Q/cbpyY1pMX7HbxsB5gTgh5Aw3OJRio7QD3U0/56MHeBbv+Ef135bwDZYpDx
	 NHZ55JImSl8WxOtj7WtHX2GM+KX+/XsCtQ9AmxSp11RIbuCaFXHqkj42uhhzYD4r0YQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797623662;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=PQDCDEn6cVL6+x9akUQUBp9OHCHm9IxUV+IDE0ACTS0=;
	b=SmV4cA13WlCblMER3sxotghjgIBp6VwmbnXlqf4IeaMwoY6yVMTxCNcsU5XKg3lg/u61
	 THOZ0tQ6JyNNkJb0e+HFSNoKOdSsidh1JMcG2+cj8ImIWVeOtdyGEWAGyVSTD1A0VopEy
	 ZreH6vh51CsNu/7s+0db4WTiKhlsAbScG81vW79PF7xtvCwLhqqUZX0Gxw/i4XqjPQ+9A
	 eU16rFkYQFgYbfXhM5u8+oyelL9p/obbOgzRQwwp976CxrUFatKRoPkwe/s/n6tJG9H8N
	 8GY2Bbd7YMKbt7qS1H4L44/H84LG7ighXZgwTv4R7ES/tSBGR8kaBLRGLAVCggaF/yw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tF0OGRSa;
	arc=none smtp.remote-ip=74.125.82.50
Received: from mail-dl1-f50.google.com (mail-dl1-f50.google.com [74.125.82.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 02D1D606A32E
	for <linux-acpi@vger.kernel.org>; Fri, 18 Dec 2026 19:54:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 02D1D606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tF0OGRSa
Received: by mail-dl1-f50.google.com with SMTP id a92af1059eb24-1b5ffcf160dso2126843c88.1
        for <linux-acpi@vger.kernel.org>; Fri, 18 Dec 2026 11:54:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797623661; x=1798228461; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=PQDCDEn6cVL6+x9akUQUBp9OHCHm9IxUV+IDE0ACTS0=;
        b=tF0OGRSaammUhqKh3t65azQNIwoRA+kzFPQRlklnfrrnBrqmjbIpkTy+6RNdh5mNuC
         /T6uh2asK2WlXRpU7/1mMEoRSYa81zLHJNZ4jwy5ESi1O+zQEu6XE6flsbdE1yVvhgNI
         WEXQ7+BamBETWU+NAXQ9afL6zeryU65VLyavGlb6WeooKvBH4VDzknd3U3C68lPnm8NJ
         vPHmxeDPd3PUoerKz+l1YW8bbrX4dL0MkVfmaYilImU5OxPguhIKbb11Fb540oFKErUY
         x+JlxlHoJTLYYDNtBj7V5S+dawaxj4Nln3l1Nlkx6+P/FG+BEAuK8lTPnEBxVe/u+M3D
         O5yw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797623661; x=1798228461;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=PQDCDEn6cVL6+x9akUQUBp9OHCHm9IxUV+IDE0ACTS0=;
        b=KyGkV4ffohCW1B9ZGW1CSxl7VFRs7qemdBG6LrIk7uk+UO9miRu7HU9uSTRTTeOz50
         xCwcEbpyZf0YUg57J3FhGf6ohP8Zi2f1RmrcmQBm7I8Km3+tXMs/vgn9XV+JkU//5Dia
         1OaWKaZplG2IVjohBGzR4c7wVMQVb18sNblhYP5BQnXDGtnhQu2W5RTzOoWIQud8aI3k
         xvNRXvX6QvzqQKclVZTXOpakoRhZWhOKdhmtEgph3mQC37TATXa6YBQybvQXoPZRuof/
         RSqOuNLhNa5PElO6o0x1S2y4z1cf9qVAF2Gluq6ROqNBs4jXRzPhp/RWh3EvNXQYfXA8
         rxxA==
X-Forwarded-Encrypted: i=1; AL+hErFS37Y9VeG9Q3jXjk+vT4IBpbKIJKdnPiEmfXoqbZnRS3xC7amlk5OclDoswmjju5U4M2ojf6bm6AwM@vger.kernel.org
X-Gm-Message-State: AB4q+uEwf6z4011p5Ys1GUveG3RuzHHtg4XdTHJmF4MdkX0ZgNOorsCi
	ZQELX7TT0lo7Cleuf80EWmGESQpxEBQnJ5wRz2T7bOaA80Q5dPtRMis9
X-Gm-Gg: AZFdTZcAGCYwM0/HCw1vIZt9MWO9txY3elnCJ0wW5CmtvgEM+KFvVu0CVFRsdc9z23W
	zC9S5PuCytJT6YtK1gc7EIjJDNNLAonR0eoRCCLKuU4ZuEXX5h+169/6tjKo4ulq+DjwfwMEqCF
	7OKa4JKJlLMav+IygaCdJqfijoMesJmgoS1T4Bvs7PyH0LnfL5duT8K7KC67yePUck94DlmPpsZ
	HKIs0OSey1NYWMLAMtgvpZqY0zpncq1c0vGFkToAZcaPYAJA3ACIUtR4aCl5PNugndaKXg1rsUW
	oYRVAVsi+fqVmc/dIfW6lIH99BKDMG+Um4DMl+2V8ZiTNwwz0WXI0CUDvtev21bhfiIYXy3SIxp
	be860FQ0d2HKYyvWKq4lL0IXl0SfV4KT8LjvBwwgX4L2ihcZ2FDBZN6yiq+BWZ4qc4v5kVcerGW
	bFwVjFY8VtrhMu7WndtX7Dm+/b3yVLXhqmIA77vJpNsl/iud+j6ovupaNdoLDVonfPGWuAbHEcz
	/lVOi5Q6O19EDudKAVF3W8GmRkI0LAPDvgC/XmdepVxpICG0XCkApvCqDPQ4DhKjo4rNsPfCypb
	r8rmgOCaoNbZEWfFL7mSh4x44x7R9z+Q8Yq8GvlTMc0ma4jNgOk9DquzqhawvuDq1sr+JpCwVIT
	UCnGHVAuqeLAL6aaF
X-Received: by 2002:a05:701a:cc88:10b0:14a:8df8:56c5 with SMTP id a92af1059eb24-1bc0bc403cbmr5697013c88.26.1797623660668;
        Fri, 18 Dec 2026 11:54:20 -0800 (PST)
Received: from google.com ([2a00:79e0:2ebe:8:acc0:723a:cde9:fb73])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1bc19604856sm14392027c88.15.2026.12.18.11.54.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 11:54:20 -0800 (PST)
Date: Fri, 18 Dec 2026 11:54:17 -0800
From: Dmitry Torokhov <dmitry.torokhov@gmail.com>
To: Joshua Perry <josh@6bit.com>
Cc: rafael@kernel.org, lenb@kernel.org, linux-acpi@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] ACPI: button: Send lid events via netlink
Message-ID: <ayVtNeVu4jqQHAhr@google.com>
References: <20261217113809.20630-1-josh@6bit.com>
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
In-Reply-To: <20261217113809.20630-1-josh@6bit.com>

Hi Joshua,

On Thu, Dec 17, 2026 at 04:38:09AM -0700, Joshua Perry wrote:
> Lid changes are reported only through the SW_LID input switch, so any
> process that wants to follow the lid has to open the lid's evdev node.
> That needs root or membership in the input group, and the group grants
> the same access to every keyboard. The power and sleep buttons, by
> contrast, also send an ACPI genetlink event. The acpi_mc_group multicast
> group has no GENL_MCAST_CAP_* flags, so any local user can listen.
> 
> The lid had a channel like that until /proc/acpi/event was dropped by
> commit 1696d9dc57e0 ("ACPI: Remove the old /proc/acpi/event interface").
> After that, a netlink event came back for the power and sleep buttons
> only, in
> commit 0bf6368ee8f2 ("ACPI / button: Add ACPI Button event via netlink routine").
> That fixed a reported shutdown regression (bug 71721). The lid was not
> mentioned in that bug or on the list, and has had no event outside the
> input layer since.
> 
> Send a "button/lid" netlink event whenever the lid state reported to
> the input layer changes. The event type is ACPI_BUTTON_NOTIFY_STATUS
> (0x80) and the data is the new state as returned by _LID: 1 for open,
> 0 for closed. This matches how ac_adapter reports its state.

I guess there is already precedent, but by relying on netlink you
confine whatever solution you build to only work on devices that report
LID state over ACPI, excluding a lot of ARM devices and I am pretty sure
some of x86 Chromebooks and Android tablets that report SW_LID through
other channels.

Thanks.

-- 
Dmitry
