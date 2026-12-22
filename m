Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.71
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797963875;
	b=nsSlLHktvawLOtg0aAMPwbC2OgukXngX3nHVK83ZU6REZ0oRCNVQ4qidiA4q+A+JQeYN
	 lhfxWkfHtEEuP8ldh473mF6a55lUIb3bmGWXkdTpOM+72fVZOWul26bLnIR+JMiTKLE77
	 EoMHeCG0gB+rpZt43w1XsnO71/49DI3dgwAumK2f3svwhvbd3kJiEpaBoB7ow+SnpI9bY
	 12qadu45g56TPPQi7BJqcz/wNGznK4d66n2u6JZRNUmQ2UZU/9B0iORNI3K8rfMSgX08A
	 5C0OGLhyrHddnCyqfh9GthwFwZtku4fp+oHqRFVz+pYoTNvr5BO74DTC1BO65gfzx1Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797963875;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=To190ZKaqIqjokqHdeOLrMtDUltXg5+ToAw5hEyqFJE=;
	b=f41VnBYFBrhqfAbqHyAb9dWVxxEQXGP44YdJVPFHCwGZ6YOc06jUePr/iXAwjMqkxM3h
	 PsfKvGUl1v4/D7o4X7kPdsmaIOQxck7u7vsKqnWBritZzx3RangzSpQpJeyQPAwht20Au
	 eEk2NOsKov4M8NReVyOse8j+ZZ0LFO66CBoeFtTYLd5E5QK5HzsgwTryT1SqcXOgKP7+T
	 utnSd1ME+AubVOfviUBFAOKcaqs0ZC03/7dd1Lv0HscrWTp5E2fNfuTd0OVvQs1y68XUm
	 z3dr6QNFodxXMYgvnVuFNtbVeT/2gJwYlDv8Fl2mLiTa2He2/ToYs35Q82qJ8yoQd8A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--rathodpriyank.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=SyGsiBzk;
	arc=none smtp.remote-ip=209.85.216.71
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com [209.85.216.71])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E0CD606A336
	for <linux-acpi@vger.kernel.org>; Tue, 22 Dec 2026 18:24:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4E0CD606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--rathodpriyank.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=SyGsiBzk
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3bb93a6b92eso1332143a91.0
        for <linux-acpi@vger.kernel.org>; Tue, 22 Dec 2026 10:24:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797963874; x=1798568674; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=To190ZKaqIqjokqHdeOLrMtDUltXg5+ToAw5hEyqFJE=;
        b=SyGsiBzkflvw0aHzHAsUaC/MCeFXsu2K3sYjrRMOMFL7c6yBuSl3c01WjCtIjywo4n
         MfJ0DcOqSdcVT0nj4n3l8UCEaHopX8r4FCg8wnf0zevQNuxNh/u3oIu79yQQ05OaeLwr
         Q5Xvyj/TFlXdWX1IzZvN1Bx4Wt17y91zCJBFvGCd5YT6AOIlb7sit+YMKiLp3kVlJ+6Z
         iJboSc0fhIVj5k/P1ul5zZpWLkJTaWsxBEp16ToNK20MYLRuzD00TWxc0khXpd6WL2F+
         bOxEYSbwjYOz82rtYnNY0SFspwXFzhRP4WPc4yqzHgUwqWoNuVBU8a/i9VP0bUAJWa7k
         qMAQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797963874; x=1798568674;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=To190ZKaqIqjokqHdeOLrMtDUltXg5+ToAw5hEyqFJE=;
        b=aPdWe2U/o5Xv6sV/Vlly+tL8AueM293tdSW01aPQ9k3XKAxtjm36c0cMZ34klILuaJ
         owkw/M+fuOa427HfMaOrAjQhLhbyvgLwLFrBHTKTv8C9fOXsvK93VCWfEUIGg5BuzusP
         6CJMoNpEPCyC2phEbDmYdxkSVyO5wIV68I9/TyKWk8wswKnbVuheGq769FOjaxQqQVyH
         QOp/qoTujd4TDwjSXSVcYsFFwLC0/5VkbsnkbhvMNz2vOH6Hf6Tey/KiNCF+jShlGDZ6
         PQfzDu/iNw9bp826RWwjnDqVFSucrT8+ucIhNDnJ6csvX64qkr3yQzs4UyrFYPzdWgjU
         4ccA==
X-Forwarded-Encrypted: i=1; AL+hErGOmufw2fRqNbW8EihbJ0i8yiwHNVjmcDlp/zH2gBLSCUeRbeiAuxE2tQZFsNPLuS/nRR4YDW+UPIzo@vger.kernel.org
X-Gm-Message-State: AB4q+uElGQk8YUfr/JvCaO3+9zALTW+Fg/X3rsizgIIk5Cz4CpsCpcvD
	6hKmRphc9gKv8acHpdu7H9RtuWUt7Cug053ajvzv3DvT+rESaXlI3916xB9Md2aR1ehNNatY8/5
	IrlR9/7T4NcqfEyoorf88alDF3glQXIkkgA==
X-Received: from pjua8.prod.google.com ([2002:a17:90a:cb88:b0:3bb:aba0:6262])
 (user=rathodpriyank job=prod-delivery.src-stubby-dispatcher) by
 2002:a17:90b:52d0:b0:3bb:72b1:2445 with SMTP id 98e67ed59e1d1-3bbbb7d61demr2629520a91.46.1797963874376;
 Tue, 22 Dec 2026 10:24:34 -0800 (PST)
Date: Tue, 22 Dec 2026 18:24:33 +0000
In-Reply-To: <20261221161406.222193-1-chelsyratnawat2001@gmail.com>
X-Mailing-List: linux-acpi@vger.kernel.org
List-Id: <linux-acpi.vger.kernel.org>
List-Post: <mailto:linux-acpi@vger.kernel.org>
List-Help: <mailto:linux-acpi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-acpi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-acpi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-acpi+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261221161406.222193-1-chelsyratnawat2001@gmail.com>
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
Message-ID: <20261222182433.236090-1-rathodpriyank@google.com>
Subject: Re: [PATCH] efi/cper: fix potential truncation in cper_print_proc_ia()
From: Priyank Rathod <rathodpriyank@google.com>
To: Chelsy Ratnawat <chelsyratnawat2001@gmail.com>
Cc: "Rafael J. Wysocki" <rafael@kernel.org>, Tony Luck <tony.luck@intel.com>, 
	Borislav Petkov <bp@alien8.de>, Hanjun Guo <guohanjun@huawei.com>, 
	Mauro Carvalho Chehab <mchehab@kernel.org>, Shuai Xue <xueshuai@linux.alibaba.com>, 
	linux-acpi@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hey Chelsy,

On Mon, 21 Dec 2026 08:14:06 -0800, Chelsy Ratnawat wrote:
> Replace the fixed 64-byte size of infopfx with ARRAY_SIZE(newpfx) + 1
> in cper_print_proc_ia() to prevent string truncation when appending a
> space to newpfx.

Looks good to me -- matches what cper_print_proc_arm() already does,
and all print_err_info() paths pass infopfx straight to printk().

Reviewed-by: Priyank Rathod <rathodpriyank@google.com>

Thanks,
Priyank
