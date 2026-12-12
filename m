Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.71
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797033669;
	b=Nu+PrI+BzJ/zr0xNBeLWl9b/gPcEi6mBEdpGzzhdmj+xXvmUPWrUGYOdqlgTzbLNjMk0
	 QXQwrl6c/vBd8HqRozKzHFxZ/BZaV1kHZ/eTaEZXV6zXdBrvtd28qdbRzT0hTCsAcY83T
	 DxJZ04DWP1WDaLjxFYg9L9F1g0wCRkJA236vEf3V6/9mxg7LGmYbiARMgKGGx50Wq21D9
	 n6KfGn53vLxpB/5BYZ4uIB3t31EpeAqDn4WMD/SVH89r88PxLTHDWl+iwQrLfj9Omx9e1
	 G7lGtXCnZzQaO3XObLjCoNDKnztHczx5X3ehNLvBkFn35mSA7acd6kLCykLFDrQJp0A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797033669;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=lmAr/qOA5k7lPev2x4XGcOBuuYvy3WKN71C23e0xemA=;
	b=GNqbe0mpByThAtT6wo/wfURzB30+T0i30fHNtP3D2asOpo9aEUwB34XjyrVrfwpA+vbx
	 B1x0Aju4dV416wkQCezI8tbA4umq6ffFT9ed+/6QcxxQ7yiQpXpp/OLAArSj3NogSA98c
	 9TsIvXdQttMLamfN2jdGlcq4x5YAOm/qcjI0ys3SDvOdewCOzDbMGrrk+R+UK7aitXDql
	 iZJ1LDr8yZk5a+ztdHs8OLgoiDd+7ceSCcAXfT8nIZ7wZ4r8qVDDdjZTQHlLMmi0W7yYh
	 l11/LV+yesFGoImodMZ3p++MTJdmFA2vwPKRpqvAfoSDclKkg0sIqgotJcxPcfuPYtA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--rathodpriyank.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=IVv4uNCi;
	arc=none smtp.remote-ip=209.85.216.71
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com [209.85.216.71])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DA70B606A31A
	for <linux-acpi@vger.kernel.org>; Sat, 12 Dec 2026 00:01:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DA70B606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--rathodpriyank.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=IVv4uNCi
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3b44bcdb096so1480181a91.2
        for <linux-acpi@vger.kernel.org>; Fri, 11 Dec 2026 16:01:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797033668; x=1797638468; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=lmAr/qOA5k7lPev2x4XGcOBuuYvy3WKN71C23e0xemA=;
        b=IVv4uNCiSw5asYLisUhY8Uk3sbO3SaHeHPXPoU0oZORLc73LXjDa0D0z9nqcPCjDbA
         8HmqoE3vU+T7ayFnlMQmoIruW0AvD+IkLuCrOJWucaIGmNhj0EMy8nbn0tAt40GegkJp
         QTyrU4cNrb2DJqkb4FHYh4NxXuSVDsu/9PCu9EHSLXWkdI/oJxH73Vqv1Y3XhFUkoFw+
         35Vy0SoNShJzhCAHZ+sGVCmsaTSB+Pn9fUjW9Ctwa7XbWVjW0MrjMgws/ugaojjASbsE
         KCgmJGIdKhrJqx2SxMtfxZxm217wsJJA7NBMX0+49AdTC+WYyoZT0qnagV3Hj/o+rQSa
         riTQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797033668; x=1797638468;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=lmAr/qOA5k7lPev2x4XGcOBuuYvy3WKN71C23e0xemA=;
        b=21lE7NPfzuKvSg2mdSW1DuOlP8r8ZlUBG7wIPBpSqzmGkdO8wuo3U6ZAg6Osl4ZcGp
         YTBxCfDZNpgtqgFGoCzm6sXpJYeiWAjCQ7Xetr07yVmwuZkUVEaPjiBlPrTRGySnpF+S
         gyZlvtDOxUvArrnGpz2UNdI7PmNmVo5ngn2T+C7JhvQecOO/Bjt9Zu/Fe6j5MnByg0z1
         EIOEKa+mEm6V1LgOb6qGoZX6JK0gegJ2F/oAsXCRUyPCNBJgcfmUWC4XPmnRytUXnj9j
         2Z3bfL34Pl1iMI0zWRMXrb8zjivU07L5HQeeF/M+KvmMxN65H+bVAI8yjzPLb3ZY7gkT
         r+0A==
X-Forwarded-Encrypted: i=1; AL+hErHNEgHwKbNj2rYIfSec86OrkOyCzPEcJDz6fuySO4mPAfUiSmE77tlfP+Xpgt0/Rry4Kx3yIlhskEju@vger.kernel.org
X-Gm-Message-State: AB4q+uFsbpqTsImciBiMll3Ceny/AUwrOpF82BJ3NT2Jd1A2skuW9f8D
	3t0szCraBNT0JSp6QhHKi/GQhb1IvobyA+RgtRC9ZOTcaUkDv+IUzSX90smFdXmLLbyK5tg9Dp8
	Cs+L2ye2eDfVOYxjf6iG7AbDdJY/VaPwDjQ==
X-Received: from pjbog5.prod.google.com ([2002:a17:90b:3985:b0:3b3:ec38:c78e])
 (user=rathodpriyank job=prod-delivery.src-stubby-dispatcher) by
 2002:a17:90b:258d:b0:3a8:59d3:530f with SMTP id 98e67ed59e1d1-3b8ba87434cmr3788762a91.57.1797033667845;
 Fri, 11 Dec 2026 16:01:07 -0800 (PST)
Date: Sat, 12 Dec 2026 00:01:06 +0000
In-Reply-To: <20261211093240.596219-1-yuanfuxie@stu.pku.edu.cn>
X-Mailing-List: linux-acpi@vger.kernel.org
List-Id: <linux-acpi.vger.kernel.org>
List-Post: <mailto:linux-acpi@vger.kernel.org>
List-Help: <mailto:linux-acpi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-acpi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-acpi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-acpi+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261211093240.596219-1-yuanfuxie@stu.pku.edu.cn>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261212000106.1030840-1-rathodpriyank@google.com>
Subject: Re: [PATCH] ACPI: APEI: EINJ: create error injection files after
 resource setup
From: Priyank Rathod <rathodpriyank@google.com>
To: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
Cc: "Rafael J. Wysocki" <rafael@kernel.org>, Tony Luck <tony.luck@intel.com>, 
	Borislav Petkov <bp@alien8.de>, Hanjun Guo <guohanjun@huawei.com>, 
	Mauro Carvalho Chehab <mchehab@kernel.org>, Shuai Xue <xueshuai@linux.alibaba.com>, 
	Len Brown <lenb@kernel.org>, linux-acpi@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hey Yuanfu,

On Fri, 11 Dec 2026 17:32:40 +0800, Yuanfu Xie wrote:
> Create the two callback files together with the remaining debugfs
> entries, after apei_resources_init() and einj_get_parameter_address().

Definitely a useful fix against early debugfs access during probe,
though on ACPI 6.5 EINJv2 systems there's still a small crash window if
someone triggers `error_inject` before `setup_einjv2_component_files()`
allocates `syndrome_data` (and `available_error_type` will omit V2_*
entries in that window too).

Moving `error_type` and `error_inject` all the way to the end of
einj_probe() would close out all remaining EINJv2 probe races in one go.

Thanks,
Priyank
