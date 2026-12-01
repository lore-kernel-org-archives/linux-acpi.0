Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796131913;
	b=ZnpZo3kpVEx0CFNDZ0mnCgtH2UeLzdm5kJdFem6UxL4t6AmoFN3YQ9jpK8oZlRH1lrBK
	 QYE/oj2EpAkTsXpRLFAwTSCOgaSMmmhs0A6MNtGyJOOePv6VxOYvxs/ufjCQi22YZckM8
	 l3fznEdg3OeSC1IHwFxm/mFN8ivNge3jV4qh+Bmnx01PljKBLW+Y2rzset4us21wNjyaj
	 t8MT7tzbb9cVPASSbg6+dKn1F9Etu80Nt6swaEHvKtYrWg4s9CxGTEi5WAiF9vnGymPcd
	 MB7CDk+hLCNiiXCtn3cmW1c2LpQ+Pv8Plm6Oq/N7zbTtBpm0kY+jvVK7AJ32m8cxCTw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796131913;
	h=DMARC-Filter:Received:Received:DKIM-Signature:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=ORvUaCFseXClAewX3DbMotyUg77liYxiObFj5HTpeYw=;
	b=PeQRz3Jhki2xBer6IZbAAhyIdal1r0M2OuMcL6BLofeoLi/K5M8d7HxnbxdUbLvHxUy4
	 KGXySya5peQLAIGAta9oh1wcZzMkhdeS6Gja8/i3Uf5Rz/iMVjMynl3Z48X0pKuyHoBjf
	 46wXEaGxYdvj2WJ39hkfXEcOhsK1bX9qS8+Hrt8wB3s9BduVaW/oYH174ENA4Bh7iv0YL
	 J5fwPeProLIOaRchtkNsPYhAbR7MivZ66UN+8Vzp3BUZH+O/s1+WrvXLUXwkfccIWHoUe
	 JvPbrY2vz0R46dreqFsF3Iz6Yz2FjCDn8hD3GpiDjxXUcjrO6CaKAQsSoIvZTk6ikMA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=Y9eoXRxy;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 5421B606A31A;
	Tue,  1 Dec 2026 13:31:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5421B606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=Y9eoXRxy
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id C7D0D152B;
	Tue,  1 Dec 2026 05:31:49 -0800 (PST)
Received: from e129823.arm.com (e129823.arm.com [10.2.213.3])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id E75943F7D8;
	Tue,  1 Dec 2026 05:31:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796131912; bh=790/pNF4rFRU2qhD6Pzb5Psq09kpLF0fWT15zooqBHg=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=Y9eoXRxyndLlIbOK3SpeJU717f/YHLToVf2Dq4yfGSoefdgCQVFCEgSM9vzdawx4o
	 /Lgwd28MaebqTNHNDbeoLZ6Yml44i9S/z7t+yW0iK09ozkEJdr4FiTWDb/CiO+oSc+
	 LFr7gbZipEnyWLyPAQPJKWR6leraxb8Guc7RBvmE=
Date: Tue, 1 Dec 2026 13:31:46 +0000
From: Yeoreum Yun <yeoreum.yun@arm.com>
To: Jason Gunthorpe <jgg@ziepe.ca>
Cc: Yeoreum Yun <yeoreum.yun@arm.com>,
	"Aneesh Kumar K.V" <aneesh.kumar@kernel.org>,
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
Message-ID: <aw7MQsqblpjwrYhZ@e129823.arm.com>
References: <20261127-arm_cca_mr-v3-0-df3230afce8f@arm.com>
 <20261127-arm_cca_mr-v3-7-df3230afce8f@arm.com>
 <yq5abj755g1o.fsf@kernel.org>
 <aw7HFiB-fgaf69_R@e129823.arm.com>
 <20261201132430.GD1856591@ziepe.ca>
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
In-Reply-To: <20261201132430.GD1856591@ziepe.ca>

On Tue, Dec 01, 2026 at 09:24:30AM -0400, Jason Gunthorpe wrote:
> On Tue, Dec 01, 2026 at 01:09:42PM +0000, Yeoreum Yun wrote:
> > > Could you make the above a helper that can be called from
> > > arm-cca-guest.ko instead of making it an SMCCC driver?
> > 
> > So IIUC, Do you want to move the abovce not under driver/attestation
> > but under driver/virt/coco/arm-cca-guest while keep one smccc device?
> 
> He is suggesting to just use function calls instead of creating more
> struct devices, but I rather like your solution and think it works
> better overall..
> 
> But you don't need to do this once my other series lands since you
> will just extend the existing arm guest attestation driver for MR. It
> isn't a new driver.

Yeap. I saw your series. once Jiri's patch and your patch merged.
Let me post next version.

Thanks!

-- 
Sincerely,
Yeoreum Yun
