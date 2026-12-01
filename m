Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796131473;
	b=ILQww60zjEIcuDBXEvP2eGk1PLCc5+nPHrlwwchE/5tbJF3oOiRxivx9YrH55kPSVRIy
	 R/2y8jXFMMQf7v7ncuQ/aWxePlCGOhug/9awBoMeAigoHZRkhNDr8N4/791C0BlFEYsfT
	 33vm6fY4IAaRlklurARR0YvQqwh8kUuCG6wlEuMUn7E80rBxbe+Etn9sZLEUoRwxFzcTI
	 auXoBZ+/albEoYd+SAnnBbHpjyrspmZ+/X+7j4/ZIRnDrZPJg5Ehu9eKZH+OXVUcYGgKC
	 lvcoZ+iRj2TmVvubpvo3sOVnOhgbo+wnaUmSwLCWZv2+RjtMXyp+xE480r7ZgFwv8/A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796131473;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=+0AN+k3KFG5+TuYxgcISwe5nlP2KfXWea/xa7z27Syc=;
	b=C40yqQL9dsmznQZVSMQaoHck43SDcLx94xJ4ocbTHVLq+l0VrUlDtyAsz4EWFtsX9dP/
	 u5rqFpTenenv4kYwCf9aZQpYWI2hy2Y961uODyEFhudCYOLj767XaeOeZc4xI0gyo9Xz2
	 kP4v3DD3WuNyPGPGRWZySPMiho9RkqdcejB2WCCbWHUqX3roPG4lMjGixZcyIAAB67Iu0
	 XH+tDCp9Wi/1IZHgcgQmCrgmvNlVd+uGYJ1AZnsbELBxkyAQIJou+YfeVIVg9bCjpTuRz
	 Ck4hGknwxYT+u/KQuYdo4CmVxexksVqKrQlcb1ERIwa/tHwcpBMdujjbm1MzPVQu+Kw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=ziepe.ca;
	spf=pass smtp.mailfrom=ziepe.ca;
	dkim=pass header.d=ziepe.ca header.i=@ziepe.ca header.a=rsa-sha256 header.s=google header.b=GR4U+Bae;
	arc=none smtp.remote-ip=209.85.222.175
Received: from mail-qk1-f175.google.com (mail-qk1-f175.google.com [209.85.222.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0475F606A327
	for <linux-acpi@vger.kernel.org>; Tue,  1 Dec 2026 13:24:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0475F606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=ziepe.ca
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ziepe.ca
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ziepe.ca header.i=@ziepe.ca header.a=rsa-sha256 header.s=google header.b=GR4U+Bae
Received: by mail-qk1-f175.google.com with SMTP id af79cd13be357-94962d80d34so662935985a.2
        for <linux-acpi@vger.kernel.org>; Tue, 01 Dec 2026 05:24:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ziepe.ca; s=google; t=1796131472; x=1796736272; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=+0AN+k3KFG5+TuYxgcISwe5nlP2KfXWea/xa7z27Syc=;
        b=GR4U+BaePDaabNS4hO99tAfufjfEadpfJcMHQUWq/oqoT+uH2te/qXddRUBTTwyIOh
         TuvNEs9KodpgdLq43rTirVRtokePju7mv4qeCbm199Bg+wotESEJgc/YEl5IRuGCX9WX
         42nNC1VQqpvOK5BQOMk9l/+RfP2m0JPQpb3ttnOLxy5+qSYvOnp8JIjzgt14CurETnP2
         WZ9FlhLKeq9hFdgV0+Cx1oIC8TEk5dAZvmd6XW1YNAIDyFaDIl8qjdDZztLhs5FmH9Sf
         xgXrqBtLMRbNz9FBxb4qog9jakDmuYW1QsKGWs6Dt1hx8d1wAIqaoat9Y6caH5I2/eQv
         3FjA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796131472; x=1796736272;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+0AN+k3KFG5+TuYxgcISwe5nlP2KfXWea/xa7z27Syc=;
        b=eDsDz93zCECODumfkl/rGMD82tcSsmRvBROFj3HCPc5JHdezKlbjB3kILA1SzC814t
         l5mqo2kfLS0lR/ObwyMmXFCXCQz2+P79PAZQapWpH+/iy6gDa+/RKD+AuuKeXoYEQv2h
         eJqngzPUpq6xegQart6urnzta3kW9a0IncGhMZ/+wio8gUTal4FHQA9ZM83tHUVePSPT
         gfEZwDVXSOgxkVSv7YVGOtc9S7k1QznNkDugHr0uBQFmE1Vcm6VelctVBBfQK0LnmMx5
         YnZS0+PpfyAMswkzFVW8H1uz/sWsufzCSdtdmTVIx7NEMAn4XR+xNb/XF3cGYWXhpJSS
         UIeg==
X-Forwarded-Encrypted: i=1; AL+hErHLN2CpN3CFHHGTSIPsZ0Yp4CJ8X3CnQ+TdC3y3/YRfQnOGHjBpNRSEFwR4Q41I/7qbD8XUNjQDZrdX@vger.kernel.org
X-Gm-Message-State: APuU4Z9R/UDq4wI0vfruKEEGrP0vMD5egz2hvZj8AQXbho093hRNbwsg
	npRjorRPinaKeo2D6ViPYWrfZHwqOvlifVIRdj0I6tYjW1E/yYC0uPH59MViBFsAEvU=
X-Gm-Gg: AZFdTZeNZ8IEVQYDoboJFarbBc1j0EyO4HXbl2s7ZfQj284Wv3LPPrErT249NVy+mAm
	jblWNSJPNOwmis5X7x26QD00zZAbA997vuDmgT9g7KgFoxPvrKGDVcwHbfAzmp4Z7dWR0WHHpEF
	OMsvxPUcYurjoN36rZRkLCM5kYlTKMGJF/PInaavCHyGww2vasyYradBSZu3S9rG0TDebTKsl9X
	jwV7T+BetbjHEF36hQZ9mbkKqVle54V9D/ciuZJhYxGYWTL+8DH6FusvUG1FjAkvMUVbHhKRF6W
	dRA/4g0VuRywXl9Gcqtesnrr3YhH88xpkf+NV5Y3eHz5o0DhZGAnnDT/0MQ4961knQJIoqQoXSd
	OSQyO4gkPbCBKmJuX71hB3rM9Hg9t3D7WzK9G/n1605R0h8UE9tj880HbsBVInHDOeHVpTWsd8s
	goQXVWIzj35yCRKsoyFK5QasIHqMj5eEjoZ4CYLtw1L1bgWuNKeqlZjvflxswSDdBCLj1N7wfQI
	N3PQBkoOwp4ql+EuLl3pOsBLYwCdbYt3HTDIOdrQgH5VoZNwFr7ACzeasGFQuRlkA+pQ/7WSA/9
	5y9y1g==
X-Received: by 2002:a05:620a:29c5:b0:93f:2f37:2e5f with SMTP id af79cd13be357-949ba9e35b0mr6696002185a.30.1796131471871;
        Tue, 01 Dec 2026 05:24:31 -0800 (PST)
Received: from ziepe.ca ([142.177.118.84])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94a09477acfsm1592752885a.32.2026.12.01.05.24.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 05:24:31 -0800 (PST)
Received: from jgg by wakko with local (Exim 4.97)
	(envelope-from <jgg@ziepe.ca>)
	id 1xYNqQ-00000000nGO-2rq5;
	Tue, 01 Dec 2026 09:24:30 -0400
Date: Tue, 1 Dec 2026 09:24:30 -0400
From: Jason Gunthorpe <jgg@ziepe.ca>
To: Yeoreum Yun <yeoreum.yun@arm.com>
Cc: "Aneesh Kumar K.V" <aneesh.kumar@kernel.org>,
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org,
	linux-security-module@vger.kernel.org, linux-doc@vger.kernel.org,
	linux-kselftest@vger.kernel.org, linux-acpi@vger.kernel.org,
	acpica-devel@lists.linux.dev,
	Catalin Marinas <catalin.marinas@arm.com>,
	Will Deacon <will@kernel.org>,
	Suzuki Poulose <suzuki.poulose@arm.com>,
	Steven Price <steven.price@arm.com>,
	Sami Mujawar <sami.mujawar@arm.com>, thuth@redhat.com,
	"Rafael J. Wysocki" <rafael@kernel.org>,
	Maciej Wieczor-Retman <maciej.wieczor-retman@intel.com>,
	Pawel Chmielewski <pawel.chmielewski@intel.com>,
	Jiri Pirko <jiri@resnulli.us>, Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <shuah@kernel.org>, Len Brown <lenb@kernel.org>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	Mark Brown <broonie@kernel.org>
Subject: Re: [PATCH RFC v3 7/8] attestation: providers: introduce CCA Guest
 attestation provider
Message-ID: <20261201132430.GD1856591@ziepe.ca>
References: <20261127-arm_cca_mr-v3-0-df3230afce8f@arm.com>
 <20261127-arm_cca_mr-v3-7-df3230afce8f@arm.com>
 <yq5abj755g1o.fsf@kernel.org>
 <aw7HFiB-fgaf69_R@e129823.arm.com>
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
In-Reply-To: <aw7HFiB-fgaf69_R@e129823.arm.com>

On Tue, Dec 01, 2026 at 01:09:42PM +0000, Yeoreum Yun wrote:
> > Could you make the above a helper that can be called from
> > arm-cca-guest.ko instead of making it an SMCCC driver?
> 
> So IIUC, Do you want to move the abovce not under driver/attestation
> but under driver/virt/coco/arm-cca-guest while keep one smccc device?

He is suggesting to just use function calls instead of creating more
struct devices, but I rather like your solution and think it works
better overall..

But you don't need to do this once my other series lands since you
will just extend the existing arm guest attestation driver for MR. It
isn't a new driver.

Jason
