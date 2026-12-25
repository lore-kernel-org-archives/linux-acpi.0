Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.47
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798218694;
	b=xwNkZ6nwPsoqUeSXdLhKyGmq0RJ0M1OvcjCKeYJeEHo8Bn/d4pBVybKoBPhJ+X8DSCky
	 8th+fZevx17In6YoH20C3JotRKmYZJGwdvMYtg7Ub84HUNAduizn5qw75agrz2eE+RDXY
	 m1HVRtAJ5+5AE22uvXuAeRLGjfSpo8fw4E83hkzbP2gwRtEjzwns58sooVvA9/DPSUSOJ
	 SNtplvnQwmAi2cN6M1DdC1IyN7f+Kos5XWPIPG/c6cRB/UKPqM8dDQy4H4Om+Dk0p4Va7
	 /H8pOgdAfrALS6IEH9NyYk1DMhv0NOD9XS70yRkAYB8cV13QTBVfK2PP+V37ufTP9Cg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798218694;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Content-Type;
	bh=FXWkB80+wfaMGC9CmOs09ejkyNb5JgTI7X1/KvmA8Xk=;
	b=AywD6+6W/w3/ATh6y1zO0G4DcHc4zbky2aE8oNbIEnuSoBZTXNNjwfBxqDzc1TAsP5jW
	 8MlH5oigmTShBLQLxmkvqKcU1U/RJzgG6E8Rr0ZBPvB7rwo5cG8WUBbh3yUcPRLKETlw2
	 aV+m3Wy3zpLLRwzTRJEjQBHK1AbAZAz6wvB1+FPS8eHaiceFbwUaH1qMZ6QGHGjsReGzW
	 5V1dMsbwzawbG8QYc0gWFaTJhXjh1nbDn75z1gi/9b8KHSOZzKq30mXk4UNmI8wGDmugT
	 KFhhpcGkuVO30ONc7TFIw2Seu5lKsVDZ65V5oQWRjv6F7lUBg0U6jLNpjVR6OlTclhg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bphgx0bv;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.47
Received: from mail-ej1-f47.google.com (mail-ej1-f47.google.com [209.85.218.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8C1FA606A321
	for <linux-acpi@vger.kernel.org>; Fri, 25 Dec 2026 17:11:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8C1FA606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bphgx0bv
Received: by mail-ej1-f47.google.com with SMTP id a640c23a62f3a-c526cd606f0so482056566b.3
        for <linux-acpi@vger.kernel.org>; Fri, 25 Dec 2026 09:11:33 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798218692; cv=none;
        d=google.com; s=arc-20260327;
        b=bDMos/B/7drxx+yJbQ6mdB0zm3WoYu1b0WMYJzMFjR/TWAWax9qiZUmD7RwkwD9wGv
         vstWAXIjxDchUW+RRYLBwBwJDWxWtSr7KCXv9XpOnjhl7ohBB0/ED7d+b/lCSluPliKC
         M1gADwsqMhs8Nrj5GzWsKoXHBiefmQccqkWzZDrHDf9Cu9xmcbmQ6H8h6qNtx1t+/E4m
         umeB8vU5rVVtHgGIr+Ghuy2u3kvC6jv+TeDy7azBbEosBBxa+V/zCqfbUOCCElqt647s
         t3FCcg0lbnKGV0uTnulO0R4DZz2TPYjCfszXMpgr0XQVI2Vtrw/md1AYQyJZVnPiO/ai
         Xp7Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=to:subject:message-id:date:from:in-reply-to:references:mime-version
         :dkim-signature;
        bh=FXWkB80+wfaMGC9CmOs09ejkyNb5JgTI7X1/KvmA8Xk=;
        fh=p1/cNS4QQHtcCmFSsEYd9rKHe0aIG33LdNBZ2xrvYyg=;
        b=TPAvWnCMMRvl5KXK+KKtE7ns1Gx4Ceo7dKZaXd+/LrEN5yeP/IRQULKve4kAA3WTVR
         p6puxEBeh87e9+7D+wEnCTJDnyN0nTF6mT+ICstrR4C+Bu2BVznKk51Vn7awf2gKIlZK
         RiNax74n8YcLXAG3WFB5UK1n5df+kQ6LYj37efAbCbACSoQeGtnflYpaGi6McUBF+yg5
         ulINBdpTUwBOS4CUitYevfrfCmPx+7iwGwqaG3h0jd8hx+Wte4KulMxx36LqA/00zBMw
         nYkVkPU6w0LgdM5uCIlcYC7Z2D40IfVEte7V+j8Si5Put4ovBXonnQeMVFnUAnW4hi0n
         PgTA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798218692; x=1798823492; darn=vger.kernel.org;
        h=content-type:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=FXWkB80+wfaMGC9CmOs09ejkyNb5JgTI7X1/KvmA8Xk=;
        b=bphgx0bvvhDDfQpZ3ewf1FMm6Fw2qptnkwuqpIRRoW4ahAr5Ugy4N5G9C19q697m6t
         +cQYK/Q9QQd+3E2Ro94CeYyTDcKeGn90+tbAwqumUZ6Y7NauhGWcEmIlz+sAFZdCV55c
         yfgAj9Eu/R6E+ZoqY9ppuUAVzJ7NtTlJnW6u9UKemyxat87pNY16XZRuVc6m0oTshwxf
         y5oNns3aKxm2jOo7ek7QUOlmga68bMsxN68HQ3BFKvtcsstJDW1JtjoqH4UaTU1hw07I
         C4RH2rh1PfnNvW1Exg1O4hM9nv3v4bgcMa8ZLZQ+4IADWmtfwO/9e7QXW4ceebwl6ZMA
         OWyA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798218692; x=1798823492;
        h=content-type:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FXWkB80+wfaMGC9CmOs09ejkyNb5JgTI7X1/KvmA8Xk=;
        b=NmO9DVKrdu9y+hnYWUHcVzYMJTx7Bk3cu7D5pYKLRX1/S2M0ABVbUwgbStOL+yTz8R
         3pWticGa8YVzRllS6pZGPj9AoQnkKA1cFdDJeXbDNrG5RBFNX/a/2vzm36zaqreRIG0Y
         y3/v5wJ6fpvwtXHJmzbiJa7vJn3F6tWE/W/kccB2In+Xv0CREHDbMME0RLxodC4rI9zh
         Ecn9mKhtj3cj6Q+/893cJetNocjtppyO9rPQCqZANrJqEtNSBH2KiwK8ivEEy+4DvQP+
         Sw8Pa3sgoi5strjPpjVwZKWSVvtCfw/KHCBwM1K9HoKPpb/TCH/psbGZszws33Rr32+W
         aQGQ==
X-Gm-Message-State: AB4q+uG0qUl9UOU5bTrHpFMK810OXEsgidYBeSGN8dEyROCgiE8S76j5
	5HzVrkOYxWLfT/08LV1IAy+aRpFj/Eeo20G3GhfIPtVgQcoCbWyeV+0oCw1v0eC4a0BNf75cLVI
	QCF1geJuLPzC3JjGnXiE2WHA2Bt3sXQ7soE6zD/4oJQ==
X-Gm-Gg: AZFdTZfjrygA3IvI3ynLiYEP7MKnj/qG8nk208FKDdOmBT+6MEnVXDoyS2D418fnv3+
	BBwliCRhfTBsHq6FLhycUnqfd8IHBhVn3m95pRR/DZJMFHwTohSncGC8n9vFfEVD5kppX+TvDWv
	5jau3Jxls3/EbvwfbeBH5n/svAE9mwesB1uU5noYukLpGGPofBKsbqChzI86246U8eJ5HOZ0ep3
	QZ74G5iPGEc3NTZmvXcCG6dbwivHa+UiJfPdUY+0ZiK0pg5lTScEkm5p6kuV/BxbmRSAhrwPEvK
	4r2BocOu07eciucY3Zlou1CHAjFpHzi56PrbZVfhec0I3Enf5R0tI7riH7Tt+9+Z5AX2ljYyRGQ
	sZEQRTLvrqtnE3SfPf4qQ9kGhp+1o7cC2AJsv9A7XhTJass+HTWGHItV40zg=
X-Received: by 2002:a17:906:c150:b0:c52:5d33:2dc2 with SMTP id
 a640c23a62f3a-c59ea5e33d9mr708057066b.5.1798218692193; Fri, 25 Dec 2026
 09:11:32 -0800 (PST)
X-Mailing-List: linux-acpi@vger.kernel.org
List-Id: <linux-acpi.vger.kernel.org>
List-Post: <mailto:linux-acpi@vger.kernel.org>
List-Help: <mailto:linux-acpi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-acpi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-acpi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-acpi+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <CAFvbL31N71EaUp8GLj8YLUyHAEstQvm8m-YkNdQ2=80cwxAR0g@mail.gmail.com>
 <5a7cf04f-170c-4bd2-8597-f4dbd1b17bc5@kernel.org>
In-Reply-To: <5a7cf04f-170c-4bd2-8597-f4dbd1b17bc5@kernel.org>
From: Davi <daviazevedopessanha@gmail.com>
Date: Fri, 25 Dec 2026 14:11:21 -0300
X-Gm-Features: Aa3M54pEwC4WIc3aL1AXoJcBhd7csyC8vJ8ddtqoyxYhzhMdjhqXyxTW9Fbyqo4
Message-ID: <CAFvbL31mB5sDSjE3azM_ur-31gdARXXu9bgVFwpt-7x25CA7Fg@mail.gmail.com>
Subject: Re: [RFC PATCH] ACPI: x86: Override I2CD status on VAIO VJFE69F11X-B0321H
To: linux-acpi@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Hans,

I would like to follow up on the proposed ACPI quirk in Fedora
Bugzilla #2597506.

The physical A/B test confirmed that the narrowly scoped patch enables
native touchpad enumeration and physical input without external
modules or direct firmware writes.

The issue remains reproducible on Fedora kernel 7.3.9. The current
DKMS workaround also introduces a compatibility conflict with Easy
Anti-Cheat due to its local signing requirements.

Integrating the correction into the official kernel would remove this
external module dependency while preserving Secure Boot, kernel
lockdown, and the standard Fedora update process.

The RFC patch, physical test results, runtime ACPI measurements, and
requested ACPI dump are already available here:

https://bugzilla.redhat.com/show_bug.cgi?id=2597506

Could you please review the proposed patch and identify any changes
needed for upstream acceptance?

I am ready to test revised patches and provide any additional hardware
validation required.

Thank you for helping move this correction forward.

Regards,
Davi
