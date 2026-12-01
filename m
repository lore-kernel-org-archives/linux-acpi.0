Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796128912;
	b=5lwilW6ZjITpWZLIb6apl0lHwj48besIKHJ5uvShOP+PHpPsKpqSq9839Hm4LHwcFHh6
	 LOeIcCjNgAIkr+k/xttFumIXCEOxpteG0r37g1gn9QLCMJ0AOVND1z89XHi0QB7i5GJPR
	 nH5vYo2B/2HChoy+wCG66p5HsaIcgH9cqg2av5/tPqR0GgeuLj679Yba0ZH6jS2LuYx9X
	 1gdOk8/h5epObpQttuGEx5gttCZgmXi5RWM+9epPhPBG+iDSH5xNI7DOXNx5Iea9O9ePP
	 d5F84yesXqq6a8zescanVBg4o9qW74/B5hCCDn67bUJK6gru5Yhf+0WtiflIuoljrjA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796128912;
	h=Received:DKIM-Signature:X-Mailer:From:To:Cc:Subject:In-Reply-To:
	 References:Date:Message-ID:MIME-Version:Content-Type;
	bh=YowJBRoOTbW/QKBVrm2auqOf8DuLdy9a/dMS1tOdQQM=;
	b=3c973QJxGZUO/CD3F1r7an/aGgBmnpwd9HtZ1MDuhjwYn3DnentcP3o9XJHDjg2ycjxe
	 1hRDjMnV0HG0EaoWbe9W637XMj/XLd6kmXilU2P+oBcoVxwEEiQKfuWh+eFIBIfTE0qXG
	 doa599NQmJtyXq0YrHHMRKNZvsqsKmflyQcYZ1Tc9vBd8tSHf1ysjunNG+UDz5/muXTpN
	 eccMit8MmiXkqe+BXeorD0DhinJEXFedxKdMECSG3lejw4VUkDnEOcUwta0pAv6GQoxCT
	 xY9xOZUuJQMoHdFxo5L6QE3LqLefFLe/AcxXVJzPnyIdeFc5byDFgv9hAi2uyw6QSoQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=O2xCfiJS;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0574B606A333;
	Tue,  1 Dec 2026 12:41:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=O2xCfiJS
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AAAB71F000C1;
	Tue,  1 Dec 2026 12:41:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796128911;
	bh=YowJBRoOTbW/QKBVrm2auqOf8DuLdy9a/dMS1tOdQQM=;
	h=From:To:Cc:Subject:In-Reply-To:References:Date;
	b=O2xCfiJSaYePY7RJEcYVKuDjrxA86oOHAiDzAE/Ax7bekU78GRjdQO3Eud/NbedNO
	 Uq9brAFB3i/M3xii6gQTqeNu//rOyK2k8lCkmEPeyvE7Vd+9qYl3Ltudl3jJB1+ms8
	 UfT3H3TsgmNrio0oqlTqJfVF7Ds3VfeBugOJPtuNsh0bPZn/noUPs80Xw9VaWXwWPn
	 FhxYPqcCL/4i8ouRVyvm27VvqCorKyko/gfWbZePOdKdeZOylFgOXLJ7HqBlPmnTar
	 6aNjBCmzeRYj8cgy/XYjMoqObANr05NeHBXEXSWyNprfFV5x9iawm+HhRhxfCdR7oF
	 VZNSCy6EEt4Gw==
X-Mailer: emacs 31.1 (via feedmail 11-beta-1 I)
From: Aneesh Kumar K.V <aneesh.kumar@kernel.org>
To: Yeoreum Yun <yeoreum.yun@arm.com>,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	linux-security-module@vger.kernel.org, linux-doc@vger.kernel.org,
	linux-kselftest@vger.kernel.org, linux-acpi@vger.kernel.org,
	acpica-devel@lists.linux.dev
Cc: Catalin Marinas <catalin.marinas@arm.com>,
	Will Deacon <will@kernel.org>,
	Jason Gunthorpe <jgg@ziepe.ca>,
	Suzuki Poulose <suzuki.poulose@arm.com>,
	Steven Price <steven.price@arm.com>,
	Sami Mujawar <sami.mujawar@arm.com>, thuth@redhat.com,
	"Rafael J. Wysocki" <rafael@kernel.org>,
	Maciej Wieczor-Retman <maciej.wieczor-retman@intel.com>,
	Pawel Chmielewski <pawel.chmielewski@intel.com>,
	Jiri Pirko <jiri@resnulli.us>,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <shuah@kernel.org>, Len Brown <lenb@kernel.org>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	Mark Brown <broonie@kernel.org>,
	Yeoreum Yun <yeoreum.yun@arm.com>
Subject: Re: [PATCH RFC v3 7/8] attestation: providers: introduce CCA Guest
 attestation provider
In-Reply-To: <20261127-arm_cca_mr-v3-7-df3230afce8f@arm.com>
References: <20261127-arm_cca_mr-v3-0-df3230afce8f@arm.com>
 <20261127-arm_cca_mr-v3-7-df3230afce8f@arm.com>
Date: Tue, 01 Dec 2026 18:11:39 +0530
Message-ID: <yq5abj755g1o.fsf@kernel.org>
X-Mailing-List: linux-acpi@vger.kernel.org
List-Id: <linux-acpi.vger.kernel.org>
List-Post: <mailto:linux-acpi@vger.kernel.org>
List-Help: <mailto:linux-acpi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-acpi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-acpi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-acpi+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain

Yeoreum Yun <yeoreum.yun@arm.com> writes:

> Introduce CCA Realm Guest attestation provider for retrieving:
>
>   - RIM, REM0-REM3 measurement registers.
>   - CCA attestation token
>   - CCEL event log
>
> used for CCA Realm Guest attestation.
>
> Signed-off-by: Yeoreum Yun <yeoreum.yun@arm.com>
> ---
>  drivers/attestation/Kconfig               |  10 +
>  drivers/attestation/Makefile              |   5 +
>  drivers/attestation/providers/cca_guest.c | 582 ++++++++++++++++++++++++++++++
>  3 files changed, 597 insertions(+)
>

 [ ... 507 lines skipped ... ] 

> +static int cca_guest_attest_drv_probe(struct arm_smccc_device *sdev)
> +{
> +	int ret, objects_count = 0;
> +	unsigned long lower, upper, digest_size;
> +	long max_token_size;
> +	void *eventlog;
> +	size_t eventlog_size;
> +	struct cca_guest_attestation *cca_guest_att;
> +	int ccel_obj_idx = 0;
> +
> +	ret = rsi_request_version(RSI_ABI_VERSION, &lower, &upper);
> +	if (ret)
> +		return ret;
> +
> +	ret = cca_guest_hash_init(&digest_size);
> +	if (ret)
> +		return ret;
> +
> +	max_token_size = cca_guest_get_max_token_size();
> +	if (max_token_size <= 0)
> +		return -EINVAL;
> +
> +	eventlog = cca_guest_ccel_init(&eventlog_size);
> +	if (IS_ERR(eventlog))
> +		return PTR_ERR(eventlog);
> +
> +	pr_info("CCA Realm guest RSI version %lu.%lu\n",
> +		RSI_ABI_VERSION_GET_MAJOR(RSI_ABI_VERSION),
> +		RSI_ABI_VERSION_GET_MINOR(RSI_ABI_VERSION));
> +	pr_info("Maximum Attestation token size: 0x%lx\n", max_token_size);
> +	pr_info("Eventlog Size: 0x%zx\n", eventlog_size);
> +
> +	cca_guest_attestation_evidence_objects[objects_count++].max_length = max_token_size;
> +
> +	if (eventlog && eventlog_size > 0) {
> +		ccel_obj_idx = objects_count;
> +		cca_guest_attestation_evidence_objects[objects_count++].max_length = eventlog_size;
> +	}
> +
> +	if (WARN_ON_ONCE(objects_count > ARRAY_SIZE(cca_guest_attestation_evidence_objects)))
> +		return -EINVAL;
> +
> +	cca_guest_attestation_evidence_caps.objects_count = objects_count;
> +
> +	cca_guest_att = attestation_alloc(&sdev->dev,
> +					  &cca_guest_attestation_provider,
> +					  &ctlv_attestation_cca_guest_family,
> +					  struct cca_guest_attestation, att);
> +	if (IS_ERR(cca_guest_att)) {
> +		ret = PTR_ERR(cca_guest_att);
> +		goto free_eventlog;
> +	}
> +
> +	cca_guest_att->version = RSI_ABI_VERSION;
> +	cca_guest_att->digest_size = digest_size;
> +	cca_guest_att->max_token_size = max_token_size;
> +	cca_guest_att->ccel_obj_idx = ccel_obj_idx;
> +	cca_guest_att->ccel_eventlog = eventlog;
> +	cca_guest_att->ccel_eventlog_size = eventlog_size;
> +	INIT_WORK(&cca_guest_att->state_work, cca_guest_state_workfn);
> +
> +	ret = attestation_register(&cca_guest_att->att);
> +	if (ret) {
> +		attestation_put(&cca_guest_att->att);
> +		goto free_eventlog;
> +	}
> +
> +	dev_set_drvdata(&sdev->dev, cca_guest_att);
> +
> +	pr_info("CCA Realm Guest attestation ctlvdev is registered\n");
> +
> +	return 0;
> +
> +free_eventlog:
> +	if (eventlog)
> +		kvfree(eventlog);
> +	return ret;
> +}
> +


Could you make the above a helper that can be called from
arm-cca-guest.ko instead of making it an SMCCC driver?

-aneesh
