Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796043402;
	b=OWdsUvUUe0GH240njgfXkS6v5dkUaCUKwnhhWmhdYbB2eCt2ZhYCNhhDiInPW6ySpZDo
	 5lP2cQVB3RhcQeeyUzhbu1mDIIsuAK7CzRta0A31nUs3Yo4lLzsL2eeSXg/Zsl6ZKwEg9
	 lRduF4pvhZm5mzS5JXO1tCZ+AVsGz49VJYKS36A3VA8QONx0bE3RvTMc5+jY9/Pf0k4Dk
	 q47GS4rswuhCYlOVaq+sNaj1tX0heFLZ0J/QIDyf+WF+dCUu/kVdgOdfcEweBXVykpxvu
	 gkm++uSJs3B8rUy5QoOqL5vycgE96SUxorP9tY8kKZUe73Whj3UC1krG7gfpZyA55GA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796043402;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=J8Y7dF7CU+Md0iwchOU8iZZ8YOPt8mgWc97wQzSr2iY=;
	b=e1sOT5s5uCEUJggVXTPtrMRIKNjmrHcu0RI2k3M95FpXPQcGwM0OiG8Sew43ueTsKGLE
	 dxDsxw7YPqkj0uu/bzi4U3pNw9u7sjfiyRWunaAJbFSej/AvCc3qmnTykNyhLcu9CDyBi
	 9fCEtiy4VyFCx4DyEo/KLA/3D9lBFRaaK0s2z0KQ9/hi6b65UHMOqdk9p54xR3QQN5rSS
	 r+rNJjMA8aUcM0vy6xitQxtKjK9uFXOGZZN9CDSH1BwoHTLr0PeDx8nrYow/qFgslKveS
	 e8qe4Qzr6NdSlZRVWdLeLr3jDNvzhw/ndIq3lZrIR7g8hi3jVdNyak6l4d3hz2RzcrQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=resnulli.us;
	spf=pass smtp.mailfrom=resnulli.us;
	dkim=pass header.d=resnulli.us header.i=@resnulli.us header.a=rsa-sha256 header.s=google header.b=IKBEf880;
	arc=none smtp.remote-ip=209.85.221.44
Received: from mail-wr1-f44.google.com (mail-wr1-f44.google.com [209.85.221.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 79063606A327
	for <linux-acpi@vger.kernel.org>; Mon, 30 Nov 2026 12:56:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 79063606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=resnulli.us
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=resnulli.us
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=resnulli.us header.i=@resnulli.us header.a=rsa-sha256 header.s=google header.b=IKBEf880
Received: by mail-wr1-f44.google.com with SMTP id ffacd0b85a97d-4a5024b3c28so6450339f8f.0
        for <linux-acpi@vger.kernel.org>; Mon, 30 Nov 2026 04:56:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=resnulli.us; s=google; t=1796043399; x=1796648199; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=J8Y7dF7CU+Md0iwchOU8iZZ8YOPt8mgWc97wQzSr2iY=;
        b=IKBEf880I7BUZxkDlzLi6e1JwN1V8sugVUJT8A2P7bNRuyWxVuuicdMcEMFw/6qRfF
         vCYdiRGDuFDLK4m7rSWJ99WsgsJcf2jEP/IQYeHqTNaiv3EgOcwmHtYrHH4wxgm7Xb0E
         MXePbXXXr1OXiKJH3J44aB5fTEh8D0q4Z5vi9gEQb+cwmDaqH8v2CJDszhBX8jwDlWz+
         a1atZGfe9w5v+b5+81VN1mnyfCefI18rpGdxH8mTvXLpI8phCtza6/wlnPUl8zmxdXcf
         29HyAGmYF9P+Cw+NovCf9S56/sJycz897STQGcbc5whnGoOrJhPpWsI42+REH8u6Tsvk
         NxCA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796043399; x=1796648199;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=J8Y7dF7CU+Md0iwchOU8iZZ8YOPt8mgWc97wQzSr2iY=;
        b=pBBmvn/ZFeyze7wvaHlbB3vHye4PQB3/XhlfT9H5wvoJMepR/NlQppnUPcTO+x0zrN
         pnEkb0fvVlAXZxpje8nNEVwsarlR0QRyJU9RVAGB+I3dVgRMWaWFB0DTQkCbKpijHQ/s
         4GpumfYlsmMSlNYcjllb5AwScQS/DhKTrg6nmoVAAxgXfHcRgJ4rH2Nsdr0Ouw09Cwvj
         NlPHgDvKXOML+p2zHoI8CWJMdpo4Cx9ENA0+yBan9jmS7KCtXJ9J0vvcpJKvuVlE0kLx
         Yy4aLftzfgb0zXoLcvfLj35SJcWtGDYFhUDwiyIql+55SjcJ7jSZQLuzitKT2dF+diS6
         6Kdg==
X-Forwarded-Encrypted: i=1; AL+hErEcA7mN7uBTdYDWddcRZYkB0N2Ez0WdZn5suYzTfrHc19LQp+r3MkfgW+98ZbcMMZmHFyqptrsekYkH@vger.kernel.org
X-Gm-Message-State: APuU4Z/liODfoseB6ZopuQooCV6lz2X5jpMSrtEFEgFnOQEFZkhTj69p
	zTSGFYuTb3w54FshJi+NO/Upq9Nxlq87WwfkSraynl5SU8d0ZeNvGcej0FsC5E1WYwQ=
X-Gm-Gg: AZFdTZdImDJAq78W0nK587ajoOwQXSUM5w0THzQsG7Twd+hKfG6kS77lMrDFXTU0VdT
	8a/pmW141gPlwj2mMxtCMgn/+JoMwH8RVHW0lNiEpIDyKQHCKjy9GHJVRzRGY1Oc2YnfWjs8etT
	gqx5TbU1rJmn1wICecdVC/sJcoJ2JOweDCcbo7q8orKovzwFWdiXOFeNXJ9WSknbdUljWTMacdO
	Yppfylu4V9FXiHJffpFJcWvE+WJrfgDgkhnInVu9iP4Bv1d4zwwDvoikcpaxaNQAbuWhy1YlzQP
	DHw2R/LQfWY8ENWa1cilWTpbFkmN3OX4zpBDDnDXcXXr4ZbKx9txfeBEzS+8K0PyF0nqODzkEPD
	hccpp5cfE1cliZPX+Auv0NmJe+GYsQDIxdsd/H/kXiZZQxo1/wV1xSSkunFId/Yn13qiYi0W75y
	wf8+NCSXQurmjqdEISDPAvMrUSXwOJ7edQ3+F6HqO3Za/q7LwpK9IljgqgJFV2Rr30YfIdSYutn
	FiXqwwzByy66E3LprxwkDQsnHpFSA1biTVummzixYTcRSgAcA8G+p8dz+qzdA1U6DVuOKAb34hT
	BgpKGH5khmlP3MxsvzxC4vLZ9ufiZ2tWB5fIgP56
X-Received: by 2002:adf:f192:0:b0:491:e477:6820 with SMTP id ffacd0b85a97d-4abb3a4d388mr49508853f8f.20.1796043398552;
        Mon, 30 Nov 2026 04:56:38 -0800 (PST)
Received: from localhost ([140.209.217.212])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6bb989eesm64145566f8f.50.2026.11.30.04.56.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 04:56:38 -0800 (PST)
Date: Mon, 30 Nov 2026 13:56:33 +0100
From: Jiri Pirko <jiri@resnulli.us>
To: Jason Gunthorpe <jgg@ziepe.ca>
Cc: Yeoreum Yun <yeoreum.yun@arm.com>, 
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, 
	linux-security-module@vger.kernel.org, linux-doc@vger.kernel.org, linux-kselftest@vger.kernel.org, 
	linux-acpi@vger.kernel.org, acpica-devel@lists.linux.dev, 
	Catalin Marinas <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>, 
	Suzuki Poulose <suzuki.poulose@arm.com>, Steven Price <steven.price@arm.com>, 
	Sami Mujawar <sami.mujawar@arm.com>, thuth@redhat.com, "Rafael J. Wysocki" <rafael@kernel.org>, 
	Maciej Wieczor-Retman <maciej.wieczor-retman@intel.com>, Pawel Chmielewski <pawel.chmielewski@intel.com>, 
	Jonathan Corbet <corbet@lwn.net>, Shuah Khan <shuah@kernel.org>, Len Brown <lenb@kernel.org>, 
	Shuah Khan <skhan@linuxfoundation.org>, Randy Dunlap <rdunlap@infradead.org>, 
	Mark Brown <broonie@kernel.org>
Subject: Re: [PATCH RFC v3 7/8] attestation: providers: introduce CCA Guest
 attestation provider
Message-ID: <aw1vgdl1YYpVHana@FV6GYCPJ69>
References: <20261127-arm_cca_mr-v3-0-df3230afce8f@arm.com>
 <20261127-arm_cca_mr-v3-7-df3230afce8f@arm.com>
 <20261127170722.GT246011@ziepe.ca>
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
In-Reply-To: <20261127170722.GT246011@ziepe.ca>

Fri, Nov 27, 2026 at 06:07:22PM +0100, jgg@ziepe.ca wrote:
>On Fri, Nov 27, 2026 at 03:33:02PM +0000, Yeoreum Yun wrote:
>> Introduce CCA Realm Guest attestation provider for retrieving:
>> 
>>   - RIM, REM0-REM3 measurement registers.
>>   - CCA attestation token
>>   - CCEL event log
>> 
>> used for CCA Realm Guest attestation.
>
>This is great to see positive proof that the API fits CCA!
>
>> Signed-off-by: Yeoreum Yun <yeoreum.yun@arm.com>
>> ---
>>  drivers/attestation/Kconfig               |  10 +
>>  drivers/attestation/Makefile              |   5 +
>>  drivers/attestation/providers/cca_guest.c | 582 ++++++++++++++++++++++++++++++
>>  3 files changed, 597 insertions(+)
>
>But we need to do alot more work on this to make the drivers slimmer.
>
>First, we need to pull drivers/virt/coco/arm-cca-guest/main.c which is
>the evidence part of this driver into drivers/attestation and build
>the MR stuff on top of that.
>
>Second, things like CCEL need to be handled by core code. The driver
>should only indicate it "claims" the CCEL if the core code happens to
>find one. TDX and ARM shouldn't have any direct CCEL stuff beyond
>that.
>
>Similarly the TCG log should work the same way.
>
>I'm also wondering if too much code is leaking into to drivers to
>implement the uAPI. We should take a look at this vs the TDX one and
>make sure we have the right level of helpers and abstraction.
>
>I also can't help but notice there isn't a single comment in any of
>this, it should be a bit more descriptive why some of these things are
>in here.
>
>> +static enum hash_algo cca_guest_attestation_algorithms[] = {
>> +	HASH_ALGO_SHA512,
>> +};
>
>static const
>
>> +
>> +static const struct attestation_mr_props cca_guest_attestation_mrs[] = {
>> +	{
>> +		.id = 0,
>> +		.name = "rim",
>> +		.algorithms = cca_guest_attestation_algorithms,
>> +		.algorithms_count = ARRAY_SIZE(cca_guest_attestation_algorithms),
>> +	},
>> +	{
>> +		.id = 1,
>> +		.name = "rem0",
>> +		.algorithms = cca_guest_attestation_algorithms,
>> +		.algorithms_count = ARRAY_SIZE(cca_guest_attestation_algorithms),
>> +		.has_register_index = true,
>> +		.register_index = 0,
>> +		.extendable = true,
>> +	},
>> +	{
>> +		.id = 2,
>> +		.name = "rem1",
>> +		.algorithms = cca_guest_attestation_algorithms,
>> +		.algorithms_count = ARRAY_SIZE(cca_guest_attestation_algorithms),
>> +		.has_register_index = true,
>> +		.register_index = 1,
>> +		.extendable = true,
>> +	},
>> +	{
>> +		.id = 3,
>> +		.name = "rem2",
>> +		.algorithms = cca_guest_attestation_algorithms,
>> +		.algorithms_count = ARRAY_SIZE(cca_guest_attestation_algorithms),
>> +		.has_register_index = true,
>> +		.register_index = 2,
>> +		.extendable = true,
>> +	},
>> +	{
>> +		.id = 4,
>> +		.name = "rem3",
>> +		.algorithms = cca_guest_attestation_algorithms,
>> +		.algorithms_count = ARRAY_SIZE(cca_guest_attestation_algorithms),
>> +		.has_register_index = true,
>> +		.register_index = 3,
>> +		.extendable = true,
>> +	},
>> +};
>
>Jiri this probably isn't going to scale when we get to 32 PCRs on a
>TPM.

Perhaps we can have some groups, like:

static const struct attestation_mr_props cca_guest_attestation_mrs[] = {
	{
		.first_id = 0,
		.mrs_count = 1,
		.name = "rim",
		.algorithms = cca_guest_attestation_algorithms,
		.algorithms_count =
			ARRAY_SIZE(cca_guest_attestation_algorithms),
	},
	{
		.first_id = 1,
		.mrs_count = 4,
		.name = "rem%u",
		.algorithms = cca_guest_attestation_algorithms,
		.algorithms_count =
			ARRAY_SIZE(cca_guest_attestation_algorithms),
		.has_register_index = true,
		.first_register_index = 0,
		.extendable = true,
	},
};

?

>
>> +
>> +static const struct attestation_evidence_format cca_attestation_token_formats[] = {
>> +	{ .vendor = true, .value = CTLV_ATTESTATION_CCA_GUEST_EVIDENCE_VENDOR_FORMAT_CCA_ATTESTATION_TOKEN },
>> +};
>
>should be the generic EAT token type
>
>> +
>> +static const struct attestation_evidence_format cca_guest_attestation_log_formats[] = {
>> +	{ .value = CTLV_ATTESTATION_EVIDENCE_FORMAT_CCEL },
>> +};
>> +
>> +static const struct attestation_evidence_challenge_length
>> +cca_guest_attestation_challenge_lengths[] = {
>> +	{ .min = RSI_ATTEST_CHALLENGE_MIN_SIZE, .max = RSI_ATTEST_CHALLENGE_MAX_SIZE },
>> +};
>> +
>> +static struct attestation_evidence_supported_object
>> +cca_guest_attestation_evidence_objects[] = {
>> +	{
>> +		.evidence_class = ATTESTATION_EVIDENCE_SIGNED,
>> +		.formats = cca_attestation_token_formats,
>> +		.formats_count = ARRAY_SIZE(cca_attestation_token_formats),
>> +		.challenge_lengths = cca_guest_attestation_challenge_lengths,
>> +		.challenge_lengths_count =
>> +			ARRAY_SIZE(cca_guest_attestation_challenge_lengths),
>> +		.max_length = 0,
>> +		.binds_mrs = true,
>> +	},
>> +#ifdef CONFIG_ACPI
>> +	{
>> +		.evidence_class = ATTESTATION_EVIDENCE_EVENT_LOG,
>> +		.formats = cca_guest_attestation_log_formats,
>> +		.formats_count = ARRAY_SIZE(cca_guest_attestation_log_formats),
>> +		.max_length = 0,
>> +	},
>> +#endif
>
>Jiri, same scaling issue, CCEL should be handled by core code so it
>needs to be inserted dynamically into the evidence list.

Yeah, I was thingking about it. We can build the evidence-object list
during initialization, rather than treating the provider's array as the
final list.

Also. I think each object should have own callback.


>
>> +static long cca_guest_get_max_token_size(void)
>> +{
>> +	u8 dummy[RSI_ATTEST_CHALLENGE_MAX_SIZE] = { 0x00, };
>> +
>> +	return rsi_attestation_token_init(dummy, RSI_ATTEST_CHALLENGE_MAX_SIZE);
>> +}
>> +
>> +static int cca_guest_get_attest_tokens(const struct cca_guest_attestation *cca_guest_att,
>> +				       const void *challenge, size_t challenge_size,
>> +				       u8 *token, size_t *token_size)
>> +{
>> +	int ret;
>> +	long max_token_size;
>> +	void *buf;
>> +	unsigned long granule, offset, len, rsi_ret;
>> +
>> +	guard(migrate)();
>> +
>> +	max_token_size = rsi_attestation_token_init(challenge, challenge_size);
>> +	if (max_token_size <= 0)
>> +		return -EINVAL;
>> +
>> +	if (max_token_size != cca_guest_att->max_token_size)
>> +		return -ESTALE;
>
>What is this and the related work? That isn't making sense to
>me. If the token size is not absolutely fixed when the driver starts
>then it should be fully dynamic and this just streams the variable
>sized token.
>
>Ideally directly into user memory so we don't need to allocate a kvmalloc.
>
>> +static int
>> +cca_guest_attestation_evidence_get(struct attestation_dev *att,
>> +				   const struct attestation_evidence_request *request,
>> +				   struct attestation_evidence_result *result)
>> +{
>> +	struct cca_guest_attestation *cca_guest_att = to_cca_guest_attestation(att);
>> +	size_t i, length;
>> +	void *buffer;
>> +	int ret = 0, ccel_obj_idx;
>> +
>> +	ccel_obj_idx = cca_guest_att->ccel_obj_idx;
>> +
>> +	for (i = 0; !ret && i < request->objects_count; i++) {
>> +		const struct attestation_evidence_object_request *object =
>> +			&request->objects[i];
>> +		struct attestation_evidence_object_result *produced =
>> +			&result->objects[i];
>
>I feel like the core code should be doing more of this for the
>drivers... Drivers should have an op to return a single evidence, for
>an ID that they control. ie the core code should be returning the CCEL
>for its id, and when we get to SPDM other common code will handle ids
>too.
>
>Maybe the evidence itself needs an ops?

Okay, makes sense the core may help a bit more. Perhaps just a simple
change of evidence_get (or per object callback) being called per-object
and core doing the iteration?


>
>> +static const struct arm_smccc_device_id cca_guest_attest_id_table[] = {
>> +	{ .func_id = SMC_RSI_ABI_VERSION, },
>> +	{ },
>> +};
>> +MODULE_DEVICE_TABLE(arm_smccc, cca_guest_attest_id_table);
>
>This isn't OK.. We only get one struct device per RSI and it gets to
>bind to only one driver. Given there are other drivers that will need
>to use the RSI, like the TSM and others, this needs some other
>solution?
>
>Jason
