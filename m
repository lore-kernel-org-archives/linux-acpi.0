Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.69
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797376580;
	b=b8TfwdNWaswVcfL/mxm/CiVU5N4oA2QL99/ApShoDoc6WGNDYR9d3QOIV5jSFnrhID5F
	 bEjW947n6yh25Fleu+FIY7fqiH30vEPdgFeAsBlvHzXEkrZS0jDaITONG7DW6K2B+kAqR
	 MD8CwAyIn3SQe5elp8r3O8yTzJUIkHZVG2jZXsomNx/+VYD4ZdRpktDnwGY7XtcoR5SSj
	 THSgR3hETlsdmQDqV2Li/qDG4EGBcTEh6PGpAlnEZXr2jaxuav8i2reC5+bfeAyFpf2MH
	 I1rHW266WWhDGs7sxJUXgznN7Kr2dv1iMIEGjw3nkoSLJQlvncHsGjeIE3S3HVAOo4w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797376580;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=3iUEzAl/ORiP/v3CuSaiwbd/iNdh4hxFRt7dZzIEjO4=;
	b=25OQ0TAu/bAX5ozIxC9VIBoos8KUQMvoLhFzp2/FeZ+LAL86l6BPOs1VQn29DIhFEZW7
	 e1YVnyzxdPizy9gUsxPLalspXVVia9THjHuT6XOHl7fy7oTaqvQEmDmyHUzTzPRFA8XpW
	 UHaMkWlHpkVFGP4aeL1cOniFLwMGy9lNynIc8p0j16LWEWnswD84jie/4OJGsj8kRDP3p
	 7JnyUa+IfKdY1daAKmC460FjdXZacRBKXzWj2XYGVQUJToKAfucSP3kmLz0OzT/91nosP
	 THmtmCQDa++8t2NVhE3VhovqKx5Esx4KKuSZZTX14jdsSfAIyMikeRt0FYp9lOyCLdQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--rathodpriyank.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=NeJ3HOx8;
	arc=none smtp.remote-ip=209.85.216.69
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com [209.85.216.69])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9D9CC606A31F
	for <linux-acpi@vger.kernel.org>; Tue, 15 Dec 2026 23:16:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9D9CC606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--rathodpriyank.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=NeJ3HOx8
Received: by mail-pj1-f69.google.com with SMTP id 98e67ed59e1d1-3b4ca90ed93so1311526a91.3
        for <linux-acpi@vger.kernel.org>; Tue, 15 Dec 2026 15:16:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797376579; x=1797981379; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3iUEzAl/ORiP/v3CuSaiwbd/iNdh4hxFRt7dZzIEjO4=;
        b=NeJ3HOx8E78yerwFGBZXxS3fakBNV3yz/lVJzFbPk26t4QdK74OMyM5DX9NLbxoAfN
         M/7G5RqgKGdfEYVRGkn7JpFpymE5ERQLOSEZ0VWqFDGv7VmdQWmdccguPd9Obf3JsPVs
         8tqT9ApTSU01eR1nMZmW8V6OCF2FZp33mNZPqP7Niloyr2Te6DGu9ak+6GxwgT5Jh8jt
         zXnbCp2ljQQYLI4SUOoI1zwR81umwegEZlhv3l7B49viBrVIp3yYcMdJQ/K3S/4n24iK
         mgUFLCJHUBzrzvZqvMRguKIeDBKFU2J3CxRq2MxlLxNIByOCVpSkfKw78n8zFkhEja4Q
         GmQw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797376579; x=1797981379;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3iUEzAl/ORiP/v3CuSaiwbd/iNdh4hxFRt7dZzIEjO4=;
        b=PvUR9JMMTP3kUuggZIWGW+76qZ2tQhCPvXcub7mQbVTZlfGPv+fCbpdWaSJz1Ycoix
         4dDjoBwIXgT+fOhCYC8puRVwxw09qNUHXJ6Xqqff+OagF37/4m5/XlDcQQ2Q9I+ur6TV
         05Sjfe9qCJ7IAFrWKGTkkgGJ/U1gVSo2cxSaBgjUbWz1iFdA3gWuUYULZ4P9H+PQTGgy
         TFBXzonkKwakYBmL6y5uqBC473Uj+sTjD8mSe7+FVlIUpHkTEc/ivuqLMf5sTQjyWROH
         qD9WtTd3L+sAEOypfVlSZldnuh55uUTV3FgzC1Qp6vS2UHJ4snLtjDhr/+nNocFyiY1v
         YMaw==
X-Forwarded-Encrypted: i=1; AL+hErFcsi7ViB8jOCdk5uvNn6h3pDDdFBkPzdiMHVO0gjMSZclWts4PlXtAku9zw66VbDE70xKxwvadd+NC@vger.kernel.org
X-Gm-Message-State: AB4q+uHy5+22291KTf/cN3yvJsv02rif7zkMXMihqNHpOILTUdGvjzIY
	fPr7YkKPG0aqkZhroU5vDeAb8WcX+ifQJNK2LtvIp51UAorKMbjO3vwRaCtr4lXig/2DQRw3CVN
	Efmvnx16VkrkT93R3/k5zOebiUB+ybGc9pw==
X-Received: from pjff13.prod.google.com ([2002:a17:90b:562d:b0:3a8:8d0:61eb])
 (user=rathodpriyank job=prod-delivery.src-stubby-dispatcher) by
 2002:a17:90b:4b83:b0:3b9:47d2:ebc5 with SMTP id 98e67ed59e1d1-3b94c958b7bmr127477a91.19.1797376578856;
 Tue, 15 Dec 2026 15:16:18 -0800 (PST)
Date: Tue, 15 Dec 2026 23:16:17 +0000
In-Reply-To: <20261204181556.1418843-1-yazen.ghannam@amd.com>
X-Mailing-List: linux-acpi@vger.kernel.org
List-Id: <linux-acpi.vger.kernel.org>
List-Post: <mailto:linux-acpi@vger.kernel.org>
List-Help: <mailto:linux-acpi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-acpi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-acpi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-acpi+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261204181556.1418843-1-yazen.ghannam@amd.com>
X-Mailer: git-send-email 2.98.0.rc1.299.g237ac43ce3-goog
Message-ID: <20261215231617.142360-1-rathodpriyank@google.com>
Subject: Re: [PATCH v3 0/6] PCIe Flit Logging Ext Capability Support
From: Priyank Rathod <rathodpriyank@google.com>
To: Yazen Ghannam <yazen.ghannam@amd.com>
Cc: Bjorn Helgaas <bhelgaas@google.com>, linux-pci@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-acpi@vger.kernel.org, 
	linux-edac@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Yazen,

Thanks for working on this. I went through v3 and left a few comments on
patches 3-6, trying not to repeat what Sashiko already flagged.

One general suggestion: consider caching pdev->flit_cap unconditionally
in pci_flit_init() (like pci_aer_init() does for dev->aer_cap) while
keeping flit_info allocation and counter setup gated on flit_is_native()
and info->err_cor. Right now skipping pci_find_ext_capability() when
!flit_is_native() and clearing pdev->flit_cap in pci_flit_exit() leaves
flit_cap unset on Cap v1h Endpoints and on systems without _OSC bit 11.

Minor note: on pci/next, vmd_copy_host_bridge_flags() shifted down in
drivers/pci/controller/vmd.c, so patch 3 will need a small rebase.

Thanks,
Priyank
