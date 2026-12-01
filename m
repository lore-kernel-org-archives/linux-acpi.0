Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=54.240.11.28
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796138850;
	b=3AHMNY/YF0QAv7VccJ0g1HmXIT6fVt/pXAlGqNxjtGsR7Y0I3ofn3e2taSNul8V6EGd7
	 s5h8S4h11FTv9osIPOK+gziIuC5f16TKMtmkNw69gZ8z66y8ZYlpe+n6raiDOWHsZNQSL
	 U+ADFYGjT+EGLkG4TuCvCsp3ny2LDLVDDnz+/kvKZphzxM9uT8ltTYZLZ1yZr48vc/Cpj
	 ydIU1LncOwRKnXwyKvBPQh33Bbku5gPE1/49X2UOi0aMek0pIZFyvjqGX+D3iZK5NRj9f
	 43SaPIR1YEy3HuEIlYjhyj8hZH8j1TAj7pjNs4T6mtxaDiErt/ypQfOoroVTf2xpAyA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796138850;
	h=DMARC-Filter:DKIM-Signature:DKIM-Signature:In-Reply-To:References:
	 From:To:Cc:Subject:Message-ID:Content-Transfer-Encoding:Date:
	 MIME-Version:Content-Type:Feedback-ID:X-SES-Outgoing;
	bh=mLbItG5XQG20i5Zonl7VxTXbs9yBLDWxTSIq5Y0GmcM=;
	b=p4GY7+AAc/apkls6QD9XNE+MAHhVycqfjyTc6T5uxH69CjAbhWY045MoKqPBSyvEPbkF
	 252lTc8Xj10NuXdRiIokS5IZVowRrX/JD5bRWqYwksL+4p0qatamDT1TxUe/yeTypx8AL
	 gt8zJ4k1VpSjBfjQvb2wCeBSHK2MsSP2GgmMhErXyLghvFDgwSJBNMeXoSzMlMCfL8mp5
	 dS7TrCozk6ZLDsiFpInNT1aO9wyBl1nduB0JRGZcdV6j3npXoBjF5CI8EOifFqZp8vC6t
	 CE/VgYraX4opWIq3n1CNxWURPlY5cmT1LOcx481obBmRtJn53cOMMsL305eEVuKHOZw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ahmedabdelfattah.dev;
	spf=pass smtp.mailfrom=send.ahmedabdelfattah.dev;
	dkim=pass header.d=ahmedabdelfattah.dev header.i=@ahmedabdelfattah.dev header.a=rsa-sha256 header.s=resend header.b=x33s4NZ4;
	dkim=pass header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=224i4yxa5dv7c2xz3womw6peuasteono header.b=NervIawS;
	arc=none smtp.remote-ip=54.240.11.28
Received: from a11-28.smtp-out.amazonses.com (a11-28.smtp-out.amazonses.com [54.240.11.28])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5EC67606A325;
	Tue,  1 Dec 2026 15:27:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5EC67606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=ahmedabdelfattah.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=send.ahmedabdelfattah.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=ahmedabdelfattah.dev header.i=@ahmedabdelfattah.dev header.a=rsa-sha256 header.s=resend header.b=x33s4NZ4;
	dkim=pass (1024-bit key, unprotected) header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=224i4yxa5dv7c2xz3womw6peuasteono header.b=NervIawS
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple; s=resend;
	d=ahmedabdelfattah.dev; t=1796138849;
	h=In-Reply-To:References:From:To:Cc:Subject:Message-ID:Content-Transfer-Encoding:Date:MIME-Version:Content-Type;
	bh=mLbItG5XQG20i5Zonl7VxTXbs9yBLDWxTSIq5Y0GmcM=;
	b=x33s4NZ4RDxrC/lkULOiYgaGn/hEsP45jhDOHfDSDz39QzvtEMnWjUsnyPghHQg2
	IIvb/YAlQvDa851T6SKdCbxpp63wTcR3dddEggkZk7Qeh7FWUd7kYa7Xu1nUvJfPSTL
	1kRRbzspxZObtKccpHOVlkuCLzJ4zxlJULeM5T9o=
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=224i4yxa5dv7c2xz3womw6peuasteono; d=amazonses.com; t=1796138849;
	h=In-Reply-To:References:From:To:Cc:Subject:Message-ID:Content-Transfer-Encoding:Date:MIME-Version:Content-Type:Feedback-ID;
	bh=mLbItG5XQG20i5Zonl7VxTXbs9yBLDWxTSIq5Y0GmcM=;
	b=NervIawSKyanbM6HOJ5K5D+pTl+CXnuuzdXba9coUBXakE97OMOrDyZTKgpH5tcv
	fe9ce+a97BifedwBvyEFyJQemAQXcETWBCCPBbBXAbRgolgIxejHRB0b1vnR/+Pt3gK
	2BHi1Z5NxXOUrZMM2VvhWwLAcpjKizBx4e5i8RMs=
In-Reply-To:
 <20261119-acpi-hest-cmc-disabled-v1-1-87644a1bf0ca@ahmedabdelfattah.dev>
References:
 <20261119-acpi-hest-cmc-disabled-v1-1-87644a1bf0ca@ahmedabdelfattah.dev>
From: Ahmed Abdelfattah <me@ahmedabdelfattah.dev>
To: "Rafael J. Wysocki" <rafael@kernel.org>
Cc: Tony Luck <tony.luck@intel.com>, Borislav Petkov <bp@alien8.de>, 
	Hanjun Guo <guohanjun@huawei.com>, 
	Mauro Carvalho Chehab <mchehab@kernel.org>, 
	Shuai Xue <xueshuai@linux.alibaba.com>, Len Brown <lenb@kernel.org>, 
	Will Deacon <will@kernel.org>, linux-acpi@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] ACPI: APEI: Don't disable HEST for a disabled IA-32
 CMC structure
Message-ID: <010001a23237d392-7b225187-08b3-4f22-b539-cac37c855bc3-000000@email.amazonses.com>
Content-Transfer-Encoding: 7bit
Date: Tue, 1 Dec 2026 15:27:29 +0000
X-Mailing-List: linux-acpi@vger.kernel.org
List-Id: <linux-acpi.vger.kernel.org>
List-Post: <mailto:linux-acpi@vger.kernel.org>
List-Help: <mailto:linux-acpi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-acpi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-acpi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-acpi+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Feedback-ID: :1.us-east-1.uCKvsN4fow5iTxhgdfCiLkD52dLS8e5zeZeNIHIyObThYgWj6io55JEpA9Lr59BibvMHOQwybONW0pi/CZ0koY1A1i17AG2yWEV8SeTaUDUkRN5zlcaoQEhviEafOoOqtPZhQs319GE3nsx7+JZeBdmAUyq6td6+kg0Qy2oXHvo=:1.us-east-1.pAEstvQcjyhQNKGKcgSlzI7SVR8ZSG5wSmKwiz/A8Dg=:AmazonSES
X-SES-Outgoing: 2026.12.01-54.240.11.28

On Thu, Nov 19, 2026 at 08:35:25PM +0200, Ahmed Abdelfattah wrote:
> On x86, a HEST whose IA-32 Architecture Corrected Machine Check
> structure has Enabled = 0 makes acpi_hest_init() give up on the whole
> table. hest_disable is set to HEST_DISABLED, no GHES device is
> registered, and every other error source in the table is ignored.

Gentle ping. This came out of the same HEST testing as the GHES poll
interval fix you took for 7.5. The code is unchanged in v7.4-rc5 and
linux-next, and the patch still applies as is.

Thanks,
Ahmed
