Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796650646;
	b=OJPZZ/fD2FX99QHPGbQz7BL5PgsbP/YQQBHpLzjx4hkzpnAjmAA3OIshSISXyxhxzOXF
	 Ut2SwyhK5YAuFE9yU1xFeRR0C96V6KmOuxfGFxVZBj5CqDFqdY1qXcvW18Ee9i1E7fAKi
	 5XI0yQ7otEpRPkvvRykEKlhwjblvmOt3a36LF7OM4PrKqOUUWyBLJ3E2WYmciEfqmb0bN
	 JbDtDqm90DSmbVRaFJFKB10FXXJs8FApbRSKVKpKxbley9D0WuPek2FOJU8Mq19qNz0TT
	 O5j3bhpcgXpLsQcpqblxfVWHV+pXtKV9YIiF/UVmjr/IgkolGjQjGEKoCgO2mrD8RNg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796650646;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=fopdSLjUahFpA9/2RzQXfBMLWAz5Gz7bmrXSp6lvjEk=;
	b=oUwH7vT0ZNZs1PTEoZw8X+zLe3WnMafh1n7QErxHla6uQnfGZahm0RSLrmA5jgaRynWx
	 3JWmEtcOXcgb5VBSdhQArzg/ddocVVojgsdoY6ifnv8vndsy6ZU2E8wO4AGHU6AAh205I
	 MSGYvAVtANF5ySqr1l2lr+LEMVSz2w1PALtHX/cU8LPKUPFw58QpqTjgz3sLOSCOYEyCw
	 1RDzrIqc5YKVukmk9+kDKxDrJbesIVxAdDPkOQ3bi5vGcmH35pyw0l5523LGlRIcgfKIa
	 YFzfcsMCk/CYVhBlhc7a5vWoT+EGjcVHOw/VZY+05cvvAvqXyO12WxXAmeoKZZ0RIHg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=ziepe.ca;
	spf=pass smtp.mailfrom=ziepe.ca;
	dkim=pass header.d=ziepe.ca header.i=@ziepe.ca header.a=rsa-sha256 header.s=google header.b=OQwqmSzN;
	arc=none smtp.remote-ip=209.85.219.47
Received: from mail-qv1-f47.google.com (mail-qv1-f47.google.com [209.85.219.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 828C1606A32D
	for <linux-acpi@vger.kernel.org>; Mon,  7 Dec 2026 13:37:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 828C1606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=ziepe.ca
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ziepe.ca
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ziepe.ca header.i=@ziepe.ca header.a=rsa-sha256 header.s=google header.b=OQwqmSzN
Received: by mail-qv1-f47.google.com with SMTP id 6a1803df08f44-921d59aa5d2so25644746d6.0
        for <linux-acpi@vger.kernel.org>; Mon, 07 Dec 2026 05:37:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ziepe.ca; s=google; t=1796650645; x=1797255445; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=fopdSLjUahFpA9/2RzQXfBMLWAz5Gz7bmrXSp6lvjEk=;
        b=OQwqmSzNRI6EGk3/lrlLjN9cB21/ZR3w6zSdBvAyLME1LnHPGEG5nlf1qt+qdNqKJK
         sF/IrmfbZNJmDZP5zFJGNSMHa3SnVXq85j5ztEo7iWMnJbFDiNXH3PeHG0Xgr90s+fXT
         wKrm/xYly4Lt4c9aP/4KLfvaZ6Uq8T36HjaZ75F7RW5oS3gXnMaUOazi/WmgZ9Jck+c7
         aTOutFuh/aGXrbOB24rbKMS5ng49hpVHnLIK/RsWy8NoqsJO4nai15IG2sJ2eUA2XBRm
         0dFeZBd1EfgKvBggP++OyOhbyYkVAaHx9v5zaqfN9pMAwf73Qy6Ubsa+cfMFQlm5Rc9C
         YYmw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796650645; x=1797255445;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fopdSLjUahFpA9/2RzQXfBMLWAz5Gz7bmrXSp6lvjEk=;
        b=CHNuS7Ay6xIIFHQ3KTyqpZn920ZEu8e3xy6kEI9Ixu4/REkQfVaKI/qxwVMRdnKjhO
         1hy0OC1lraNFcSPVybPm/aX/bH3nAiXPW/dPHWCRveXBaHKuBamHyuL6z/JWKrnUQPTc
         OUFrHqnaY/ES+ptKIQ+BhBb2eomVgMqNFXw232gFQTr5dItNv6TKzhGDqsxwHeES7wa6
         ycHgCEDHrqOSzNP1nWMVD8Zb7DFbYIGSURrwbcm+IVyuJLOqvWtobHBm6e8tGcPdIfPP
         favcajUwuoQhsRKpB1FXW+KzHT5NV+adb0LxtapfWwYo0ibhD8qlB8bEqq4juIJ8mUji
         VxgQ==
X-Forwarded-Encrypted: i=1; AL+hErF0fizZCZkvNi1YUCbCsO10V/VxC4cWJSW4963goXh8OvICpk3xciapAHvDf1hwRwIstQ9NzySvb3uh@vger.kernel.org
X-Gm-Message-State: AB4q+uGpQqf1hQreFt0YyvNZRva1Bc0fjW3Tr+VapoFPyyredlLPpTG0
	P3zQoutopfBnhcUqZrAZ87nAAv4thoxXS7wYwxTwJdhvQu7PVFWF5Vv/POGoPUgIg1c=
X-Gm-Gg: AZFdTZcjgxMYyBbcS3Q4PPpo6PCN94NRYvpiq1kgzaIqVCBqECADxwkUgyIYjISSVpH
	aZy9mVdh/hV5NWDMM127WbXeDu1umX18mMATDHtcoyRbx0FDQxt+R+Fe4618Qs94vS7ULC9z065
	dpZ4E1V2hWm4H5xMyBHWFDteXEq07+aTr6g8l70EqioxBtQBTra9djB4thCCrdC2GjyKMfT0hqc
	GwgoHVig4m8H+89TXi5w3VxP7pl+1Rt4qouastk6BE3rWe4J6iNcdY/oo0qXm2t+HXuP6BgulNb
	qEOhgLknvkahAgy8j8YmrDcNwzs0cdfUpUp3lwPakyTxuCMwrPkoOGCKTwb3nCxQlsrad8D2wq+
	cFydzsaD8FvISW5mp+Kgw3ZS64iIxJaQeK+9WAzRnQZTCOLgWrGSgAR1TxH2WXK7WSkLwM2rgJg
	j0VezPAH+bpWR8B0rJFmUJycG1VMVSk/hTCaZZjMbkDr20bN2XqPIXBxA4YvIQQ5jz15bqrQzEI
	3R87bQsVByxt3NPlOvVoK+yfXMRYJ141W9ASJsHGgvD865CTKwPvCYteRwjoU1l64lyhECtS/9u
	hKGCrBJsv2pDdjnmiY32RS98q0fdhAlgdl0GW89ZPKIOtIQxyCucqaXBsZOqYbgXAcSHhAjiMWn
	AWU3W/OQO8WGOmKMKy3UU42I7ijstrfc=
X-Received: by 2002:a05:6214:dae:b0:91f:3230:2a4 with SMTP id 6a1803df08f44-921e2686ab6mr157828926d6.53.1796650645444;
        Mon, 07 Dec 2026 05:37:25 -0800 (PST)
Received: from ziepe.ca (smsdpe0106w-142-68-97-81.pppoe-dynamic.high-speed.pei.bellaliant.net. [142.68.97.81])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-921e04e24efsm90464566d6.6.2026.12.07.05.37.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 05:37:24 -0800 (PST)
Received: from jgg by wakko with local (Exim 4.97)
	(envelope-from <jgg@ziepe.ca>)
	id 1xaYuC-0000000HZtm-0vp5;
	Mon, 07 Dec 2026 09:37:24 -0400
Date: Mon, 7 Dec 2026 09:37:24 -0400
From: Jason Gunthorpe <jgg@ziepe.ca>
To: "Aneesh Kumar K.V" <aneesh.kumar@kernel.org>
Cc: Leon Romanovsky <leon@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	"Rafael J. Wysocki" <rafael@kernel.org>,
	Danilo Krummrich <dakr@kernel.org>,
	Dmitry Torokhov <dmitry.torokhov@gmail.com>,
	Andrew Lunn <andrew@lunn.ch>,
	Heiner Kallweit <hkallweit1@gmail.com>,
	Russell King <linux@armlinux.org.uk>,
	"David S. Miller" <davem@davemloft.net>,
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	Johannes Berg <johannes@sipsolutions.net>,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	Bjorn Helgaas <bhelgaas@google.com>,
	"Joerg Roedel (AMD)" <joro@8bytes.org>,
	Suravee Suthikulpanit <suravee.suthikulpanit@amd.com>,
	Vasant Hegde <vasant.hegde@amd.com>, Will Deacon <will@kernel.org>,
	Robin Murphy <robin.murphy@arm.com>,
	David Woodhouse <dwmw2@infradead.org>,
	Lu Baolu <baolu.lu@linux.intel.com>,
	Johan Hovold <johan@kernel.org>, Eric Dumazet <edumazet@kernel.org>,
	Marcel Holtmann <marcel@holtmann.org>,
	Luiz Augusto von Dentz <luiz.dentz@gmail.com>,
	Nipun Gupta <nipun.gupta@amd.com>,
	Nikhil Agarwal <nikhil.agarwal@amd.com>,
	Pieter Jansen van Vuuren <pieter.jansen-van-vuuren@amd.com>,
	linux-kernel@vger.kernel.org, driver-core@lists.linux.dev,
	linux-input@vger.kernel.org, netdev@vger.kernel.org,
	linux-wireless@vger.kernel.org, linux-usb@vger.kernel.org,
	linux-bluetooth@vger.kernel.org, linux-acpi@vger.kernel.org,
	linux-doc@vger.kernel.org, linux-pci@vger.kernel.org,
	iommu@lists.linux.dev
Subject: Re: [PATCH 10/17] driver core: Expose device trust authorization
 through sysfs
Message-ID: <20261207133724.GM1074888@ziepe.ca>
References: <20261105-device-trust-core-v1-0-1e536825b4eb@nvidia.com>
 <20261105-device-trust-core-v1-10-1e536825b4eb@nvidia.com>
 <yq5a33s9pogf.fsf@kernel.org>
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
In-Reply-To: <yq5a33s9pogf.fsf@kernel.org>

On Mon, Dec 07, 2026 at 12:27:52PM +0530, Aneesh Kumar K.V wrote:
> Leon Romanovsky <leon@kernel.org> writes:
> 
> > From: Leon Romanovsky <leonro@nvidia.com>
> 
>  [ ... 249 lines skipped ... ] 
> 
> > +static ssize_t trust_policy_store(struct device *dev,
> > +				  const struct device_attribute *attr,
> > +				  const char *buf, size_t count)
> > +{
> > +	int policy, ret;
> > +
> > +	policy = sysfs_match_string(device_trust_policy_names, buf);
> > +	if (policy < 0)
> > +		return policy;
> > +
> > +	ret = device_trust_set_policy(dev, policy);
> > +
> > +	return ret ? ret : count;
> > +}
> > +static DEVICE_ATTR_RW(trust_policy);
> > +
> 
> Should we have a bus-level callback here? For example, for a PCI device
> in a confidential-computing guest, the callback could reject a
> transition to the fully trusted state unless the device has been
> accepted through TDISP and is in the TDISP_RUN state.

Why?

It is a weird choice, but there is no technical reason to prevent a
user from selecting that configuration.

Realistically there won't often be a difference between adversarial
and full in a CC VM unless there is special driver support. There is
rarely a vIOMMU in a CC VM, and we already have forced swiotlb
protections.

Jason
