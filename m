Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.70
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797376593;
	b=LMg7+nBMFqry62UWpf2HKuy+JGjQR9qRhjtTkGSuojWWP8sWLfNRNeTeEK7HQMYzTS+s
	 OHnzTvdYXl576TqndTzyLioYiEnO5jA+D97OKZ5E/m/EeigwdBt2+S93v0aAiHxpbJdt+
	 x0Q1Uu0wDZKF1HTp2ck8OvqHHeQ9qx+KiSZshdwP+3ax8vv0IhFaI8sdaGi7Ye/FnKTLT
	 FnUPF1kcKytwWtsmfsYZzuKEDDHQX6RQ3uksrqADQyZMCD/5kr54uZMRz579F5fgwW7U0
	 28e9QAco+z37PlmZ65myHep2Lsv5s4YV4j7LlWKO7aXnHFnxUUVC74TaVwqcDmbbMzw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797376593;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=b9mZvxQE3IUvNDpNqsj0szLehSiuZkobv/P7AbCJE8w=;
	b=MkrBJnrS1fokFKgumRqwgBizxVu7r1b+lro1cZxy/+ORpA3cD3FxcF9+/hNuHFNcVpnu
	 FKOKazGzEZJMi+pDAOgiW3lEKo83s1V4A2QpXd3Q8/9b/ADhr3l0Y9uC69MhxrfL8xraC
	 UHBoiI4WCmn2QApOYbw927nuj2IFl6Al6X938QE99tdHA1a3/pHEV+ElRIHz+vfc+EOTT
	 cxMH8ke8GxhM9TD2EfW4ANGBVzEnD9UeVOXHWbvz40u0VNug2lC9RCfy8rylXfZNWj3rD
	 1EVrcN72Z1OEoWdgbq6rKY3XPUyK92H76tZN1pFR6EOcQvfYcpnXdBb0m37GbXnSYrQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--rathodpriyank.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=KZ5I1E92;
	arc=none smtp.remote-ip=209.85.161.70
Received: from mail-oo1-f70.google.com (mail-oo1-f70.google.com [209.85.161.70])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 36A5B606A33F
	for <linux-acpi@vger.kernel.org>; Tue, 15 Dec 2026 23:16:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 36A5B606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--rathodpriyank.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=KZ5I1E92
Received: by mail-oo1-f70.google.com with SMTP id 006d021491bc7-71f0c240aeeso300206eaf.2
        for <linux-acpi@vger.kernel.org>; Tue, 15 Dec 2026 15:16:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797376592; x=1797981392; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=b9mZvxQE3IUvNDpNqsj0szLehSiuZkobv/P7AbCJE8w=;
        b=KZ5I1E92Vrvsqt1aPjKHCVUKIyV0bBYy5ErwAuelro19AWe7nvAH/oenBdYseg5UKt
         ERLg1kkO4+i5cAjFmgJVVDFc28b5A4g2y0EbKInF9gromMlOBv2evsJSsDFINrmh9Wdf
         eHvSDvzLTXOvBsASrqSJK1woA+bcwoMPL0uNYX0+FuQl3BdwbftLkE0vE2iUnuWRDc+4
         9loxEREAEnth427VK8CJAIrZvEP5tyWj7PZtwHMNIlXRUG+8GwPgsIiEXv1z8xO/mT/A
         zr/xPGose6RuyhgwZekD3CCLhzEpIX462JZsMTgTVdewa5zmfXNbGy+rxfFJR8Iw3f4h
         MceA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797376592; x=1797981392;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=b9mZvxQE3IUvNDpNqsj0szLehSiuZkobv/P7AbCJE8w=;
        b=w7xxRP6RcWNrYrq7OKq+33hASMbenXLBX+zKBCqjU0OrDqLFYGYnMeNnVxs80CK1oK
         C8wHib9JF+6pTMHepgab+aXTghviY2O7hWlDhyp6UxX+dmFeYN/liAr729X/AwSO9XMD
         xZ6eWwdRDECgxrNwvGuhVpvV9aymu3zITufUaoFEIGVM5vUI/BQ46eQYV39I1h85HIkP
         hw8ydhIQgB7oYQN82t1GSaTHkB8ajdq8uZuMSsolRz3HifPGuP1yfqqQGxflmkVhVlz4
         Ah7f89lEtpP8dmUoY32nuyFZjM28Lpd2PAyEPVqWCFFGnebT94OzU2eEl9ZxAO7gwPFH
         pyfQ==
X-Forwarded-Encrypted: i=1; AL+hErHur/iGDRiuXbH8cU+ZKEPGhqdo3oUZ1N5/Fe6gZsFopPKCuLHy2VRp9zv7EoN8Inz88FfVAisAO7gY@vger.kernel.org
X-Gm-Message-State: AB4q+uFnPPHDBItCNgNxu+CyNdp1/hjhdd0/QzSOPPK7rIfoLT5f5KtN
	fMujWHZ2jqML196xhMrO9RxDxKfkBJGYn2vJ1ltyGQDjigDQvK4sPkAoFQsO8PFDCPZ1vGHMphj
	D1ekJ0YsaUeXfKxYzvdIiDz6BMC1HM3wKsQ==
X-Received: from jabfs7.prod.google.com ([2002:a05:6638:65c7:b0:622:e2ef:b207])
 (user=rathodpriyank job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6820:4104:b0:716:d5d7:6104 with SMTP id 006d021491bc7-71ff1f2598emr234846eaf.15.1797376591877;
 Tue, 15 Dec 2026 15:16:31 -0800 (PST)
Date: Tue, 15 Dec 2026 23:16:30 +0000
In-Reply-To: <20261204181556.1418843-7-yazen.ghannam@amd.com>
X-Mailing-List: linux-acpi@vger.kernel.org
List-Id: <linux-acpi.vger.kernel.org>
List-Post: <mailto:linux-acpi@vger.kernel.org>
List-Help: <mailto:linux-acpi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-acpi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-acpi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-acpi+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261204181556.1418843-1-yazen.ghannam@amd.com> <20261204181556.1418843-7-yazen.ghannam@amd.com>
X-Mailer: git-send-email 2.98.0.rc1.299.g237ac43ce3-goog
Message-ID: <20261215231630.143220-1-rathodpriyank@google.com>
Subject: Re: [PATCH v3 6/6] PCI/FLIT: Manage Flit Logging on Endpoint Upstream Ports
From: Priyank Rathod <rathodpriyank@google.com>
To: Yazen Ghannam <yazen.ghannam@amd.com>
Cc: Bjorn Helgaas <bhelgaas@google.com>, linux-pci@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-acpi@vger.kernel.org, 
	linux-edac@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Yazen,

A few things I noticed on Endpoint support:

- Strongly seconding Sashiko's vfio-pci catch: PCI_EXT_CAP_ID_FLIT isn't in
  pci_ext_cap_length[], so unassigned_perms leaves the capability raw RW
  for guests. An untrusted guest could set trigger=1 to spam host AER or
  flip SIG_SFW_EN.

- Non-FLR resets: the commit message notes FLR doesn't disturb Flit
  Logging, which is true, but pci_reset_function() also falls back to PM
  reset, SBR, and ACPI reset (and DPC / bus resets do SBR), all of which
  reset Flit Error Counter Control to 0. Because flit_service() doesn't take
  pci_cfg_access_lock(), AER servicing can also race with endpoint resets
  (including guest-triggered VFIO resets).

- Defensive check in flit_is_endpoint(): per PCIe r7.0 sec 7.7.9 / 9.3.7,
  the capability is only valid on Function 0 and never on VFs, so guarding
  !pdev->is_virtfn && PCI_FUNC(pdev->devfn) == 0 is cheap insurance.

- Same pci_flit_exit() / kexec teardown gap from patch 5 applies when an
  Endpoint is removed or unbound.

Thanks,
Priyank
