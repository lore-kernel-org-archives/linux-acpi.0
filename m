Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797530112;
	b=SB6Ib9L7aSp1l6K8hOdvz/pZCsf2UOLmR4K+WPQE8hsQV3qhFAM1NwqN6GHU4jesj642
	 mYj4MjnMU9QWIHaumlVz1QtitYQtNMe6NSloU1mehru07bSzkyWp5ne9/CGk4pNFwUMUA
	 B0HCUlVcb7BOLtHH+1oiBujDlfIj+C77jnr3V2Boh/qpYy9xaTKhC47TDZ85OqtPVUpI5
	 UjW8SrrGt7CM06BkhWJcQkC82BnjIRfTiDQerHyi2RHWQVzCfWPC5SG30w31FPpVYjh0+
	 VaK/2qt6FQB4vCHKhOddlG+c0yEuyiP5JPKH7FnAxRp6bi7bvbSaCzDm4/s6iUgaFDQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797530112;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=ki8+0vew3fTjfgYjmTCtPwH5R8IuXZTM0rqM4UYxEec=;
	b=JRxVABKbjhuczNpHheKPe8ztWCR7CWLQwdnPq6pOFH3V3h72JkxDZXdgr41Xchxh1c1G
	 9Vs6DogPZJzi9X/1YQ3l4EIAs/GkKjErAfOQawOLGRRg6KJI9A9IkR0kJIst9wGcJQFu/
	 gnXZz+hg19SAVbC0/SfR2b/mLrm/Md3Zj+GM5Tehr4Mnp14YCMes78fNvzPITZ76LO/Yn
	 KIWLW7r8PPUCpdFNOp9WvXeEo4PwKbzDTBC4eQnZv7ndO3sVqe62PzXmYxqywYLcu6vGP
	 7/835Rc9XNNkCy8LSaA+/k2+9XkZb5fLk2EuOCvmAvbaxYiPZ0jxmGxah7yzGlazqvQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--rathodpriyank.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=U1n0COhy;
	arc=none smtp.remote-ip=209.85.216.72
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com [209.85.216.72])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6441A606A323
	for <linux-acpi@vger.kernel.org>; Thu, 17 Dec 2026 17:55:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6441A606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--rathodpriyank.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=U1n0COhy
Received: by mail-pj1-f72.google.com with SMTP id 98e67ed59e1d1-3b959e3574aso820208a91.0
        for <linux-acpi@vger.kernel.org>; Thu, 17 Dec 2026 09:55:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797530112; x=1798134912; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=ki8+0vew3fTjfgYjmTCtPwH5R8IuXZTM0rqM4UYxEec=;
        b=U1n0COhytx5+4jySyX8zhbx4RS3iK17x5PE7Je9Lq+MuTHh9SY3cQxgiVd1EQYHhNu
         weuDcLQvRy6KEFGYOFJE6JvvAo6BWplhWD0UKXTvdeBLOvANbHxsGnHUTreeifJzwRgo
         /EX8an8Bnolt1aKKkJK4vutnPuMBaDRvvPGXvN23qa8PYDMTTagfYp+tzMYk4akHDkPR
         3absiMwHGNeMVs+qfM7j45G508r7sa9sxk7tF7zB1pSQ54YO4n5FGLZchrjltVDIvbHX
         oj4bYzAaNtdg5BAisrnpAu4KusRy4/a0+DuSWJ7aQ3pmUXzUNvsp5oyJbsHjQp5b+sAS
         Rc1w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797530112; x=1798134912;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ki8+0vew3fTjfgYjmTCtPwH5R8IuXZTM0rqM4UYxEec=;
        b=JJ2Dl5dInIsWl+yzgO7zq/RhCHElC2BjnQCsPPX2repzVaigHvKO88VyGTEXhOBda5
         wYE08qzHK9V8XZ8kqA0xzX6/1yu80pplwsrj/n2ggqoLoV8579a+OFwgAFWGEEb2yK7Z
         Uat52rPNT6aqJMQ10xMZ0dsXohU6WOZTorlApHmtSOzFFEt9/W3IzY7ZNrLfgkt1OaKu
         OddyJDbWGnSnOJMD9Vrq4dCExdV8W9i34iJXOx36oYjGEXYtYrxVVMV0gFVJk6smh3l+
         va6VP3nqrvEhOD/BbjVds3usuiJqLLYrvvdJf9TQNksm1TFqeSqg+Smg53j7Jtikxt+V
         Xjfg==
X-Forwarded-Encrypted: i=1; AL+hErF2wHSXHZ8sdjJnXH3Km1EFkY9AxtnHpm7j0vr9jxoA0Ts8FLFOHQR+ovyktpPaX5ZXA9/SqkAtfjqL@vger.kernel.org
X-Gm-Message-State: AB4q+uHy8ge32/YnLejSjOLHE51epyRSZ2dE3hI1dDZ/Frj+8HgRdOn9
	MD6U9KZz6WrnBjjmYDeICvvPg/SZxJR57MCRcUMMH+raShdLoYqxWq8BYNNkJPg0Esh3R0NRF/6
	FrSN+bZp9zQxy/YaulBbPbRvVRms09b7AgA==
X-Received: from pjha21.prod.google.com ([2002:a17:90a:4815:b0:3b1:cec2:5b9])
 (user=rathodpriyank job=prod-delivery.src-stubby-dispatcher) by
 2002:a17:90b:35d2:b0:3b3:b750:d2ed with SMTP id 98e67ed59e1d1-3b96fad1254mr2064077a91.8.1797530111578;
 Thu, 17 Dec 2026 09:55:11 -0800 (PST)
Date: Thu, 17 Dec 2026 17:55:10 +0000
In-Reply-To: <20261215024813.710553-1-yangyongxin@kylinos.cn>
X-Mailing-List: linux-acpi@vger.kernel.org
List-Id: <linux-acpi.vger.kernel.org>
List-Post: <mailto:linux-acpi@vger.kernel.org>
List-Help: <mailto:linux-acpi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-acpi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-acpi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-acpi+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261215024813.710553-1-yangyongxin@kylinos.cn>
X-Mailer: git-send-email 2.98.0.rc1.299.g237ac43ce3-goog
Message-ID: <20261217175511.1114308-1-rathodpriyank@google.com>
Subject: Re: [PATCH v12] cxl/core: Create EINJ debugfs files when EINJ is initialized
From: Priyank Rathod <rathodpriyank@google.com>
To: Yongxin Yang <yangyongxin@kylinos.cn>
Cc: Davidlohr Bueso <dave@stgolabs.net>, Jonathan Cameron <jic23@kernel.org>, 
	Dave Jiang <dave.jiang@intel.com>, Alison Schofield <alison.schofield@intel.com>, 
	Vishal Verma <vishal.l.verma@intel.com>, Ira Weiny <iweiny@kernel.org>, 
	Dan Williams <djbw@kernel.org>, "Rafael J . Wysocki" <rafael@kernel.org>, Richard Cheng <icheng@nvidia.com>, 
	Tony Luck <tony.luck@intel.com>, Borislav Petkov <bp@alien8.de>, Hanjun Guo <guohanjun@huawei.com>, 
	Mauro Carvalho Chehab <mchehab@kernel.org>, Shuai Xue <xueshuai@linux.alibaba.com>, 
	Len Brown <lenb@kernel.org>, Li Ming <ming.li@zohomail.com>, 
	Robert Richter <rrichter@amd.com>, Ben Cheatham <benjamin.cheatham@amd.com>, linux-cxl@vger.kernel.org, 
	linux-acpi@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hey Yongxin,

On Tue, 15 Dec 2026 10:48:13 +0800, Yongxin Yang wrote:
> With cxl_core built in, cxl_core_init() runs at subsys_initcall and
> einj_init() at device_initcall, so the is_initialized() check there
> always reads false and einj_types is never created.

Looks good to me =E2=80=94 splitting the readiness handoff under
einj_cxl_ready_lock cleanly handles the built-in init ordering without
racing on dport teardown or module unload. One tiny nit: moving
debugfs_lookup() below the RCH/root-port check in
cxl_debugfs_create_dport_dir() would skip unnecessary lookups on switch
ports, though either way works.

Reviewed-by: Priyank Rathod <rathodpriyank@google.com>

Thanks,
Priyank
