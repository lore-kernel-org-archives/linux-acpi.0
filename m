Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796804427;
	b=QifwXWTFG8VNoD6jNB6MmbDi4L5+I2EtLlER78WQkb33VVPpYDdXgHyPn+/zwnsVgx4U
	 o9SoVB7MvFawyC0bP3LGsSbd294NsA+xw/4JUdamjkVQS6rRWvsghaU4dAlB8aTYCt0lV
	 uPjqkR4xfiPaZ8MZPwg9pir68J2MtAHzfDkH4UJvRQfW4TAPS60h/fyfIozqnaa59nodO
	 miKpvrzJXq0qQ0Lu4bc8T4ApZGr8pezSu9uk022Fm+3kZAnM3nWzXw96fBFg3guJCFsv0
	 HkG3Zq0+/c6497yTs0bnUG4cYpX9aanOs6NSbbyuiJx4/MfwrMddMRZkM6b4SUtPBPw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796804427;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=tjRH0zSCQTgoIalv0bb6NGf0L/eqF9l+yzyXq/xtmsA=;
	b=nXwmx+qn32VTJ6OoUsDpg5WtckUaVAXefrCXUV///e5RaurH33d7jGWg5xoa01y/DWMk
	 LD8GrsHQ9DXlMD/9ip0B1Lur1yNcQgKnvqLnRq5EBmUAfB8nZsuEngVhOVbVo1z08kp0K
	 Y23zzqLOLk+PPqqAAOnk0tZLeJTnRLCOQHx+mSSeWpxbAxBAcu0EljkKF5LwcvE+1S23o
	 +KPwsVPtmE+52AfDiLO6ktjNOMsBmJqtve2g04Hg20Mq390DtMZlxBZqfaSi4T28+KdwP
	 /zJuG+Qcm70oGSdbn74FOaBOo9Fr/v865e+UBlXw4+rBRmlcKQfvHS6tTJhp8EY7wdQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=l1LgdiCM;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 26E48606A31D;
	Wed,  9 Dec 2026 08:20:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=l1LgdiCM
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 61CAD1F0092B;
	Wed,  9 Dec 2026 08:20:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796804426;
	bh=tjRH0zSCQTgoIalv0bb6NGf0L/eqF9l+yzyXq/xtmsA=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=l1LgdiCMArtajmb+FeGrTRaICdzfsKBUA4sN9J8JK8kgwws0JUDx9UB0p9rHjjHqC
	 WCPpJDJAceoCJ0kpRIP/upxfiI3MlmvCrfMsLlsYyZ/mKXF62QG/qqWbwkNvcj4hbN
	 My7PH6LDIFoeHnsEpAikvpcMhr6ByECb18zVrE7squLToGx3KUXNdxOv5619r2XQEt
	 R5c4pWwhnDBecvWvUywIbzJG8EaordL/UD81Bz36F6w2vNudklpfWYwZ/hbQoM8PO/
	 lDCoFSpf7l9JeRZWFUydPRldh8Uw2BUgkvZ8OiGkGB01pQ2NqtbEYYkiUzkvP24DNh
	 Do406/38lYwlA==
Date: Wed, 9 Dec 2026 08:20:19 +0000
From: Lee Jones <lee@kernel.org>
To: Borislav Petkov <bp@alien8.de>
Cc: linux-kernel@vger.kernel.org, "Rafael J. Wysocki" <rafael@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>,
	Dave Jiang <djiang@mvista.com>, Dave Peterson <dsp@llnl.gov>,
	dave_peterson@pobox.com, Dinh Nguyen <dinguyen@kernel.org>,
	Doug Thompson <norsk5@xmission.com>,
	Hanjun Guo <guohanjun@huawei.com>, linux-acpi@vger.kernel.org,
	linux-edac@vger.kernel.org,
	Mauro Carvalho Chehab <mchehab@kernel.org>,
	Qiuxu Zhuo <qiuxu.zhuo@intel.com>,
	Radhey Shyam Pandey <radhey.shyam.pandey@amd.com>,
	Sergey Temerkhanov <s.temerkhanov@gmail.com>,
	Shuai Xue <xueshuai@linux.alibaba.com>,
	Shubhrajyoti Datta <shubhrajyoti.datta@amd.com>,
	Thor Thayer <tthayer@opensource.altera.com>,
	Tony Luck <tony.luck@intel.com>,
	Yazen Ghannam <yazen.ghannam@amd.com>,
	Ying Huang <huang.ying.caritas@gmail.com>
Subject: Re: [PATCH 00/14] EDAC: Fix 14 critical and high bugs across EDAC
 core and drivers
Message-ID: <20261209082019.GE12361@kernel.org>
References: <20261207191843.1919506-1-lee@kernel.org>
 <20261207211648.GAaxciQLL8GrIjIwok@fat_crate.local>
 <20261208080345.GI12361@kernel.org>
 <20261208215220.GAaxh8FGTQZpAQVcC4@fat_crate.local>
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
In-Reply-To: <20261208215220.GAaxh8FGTQZpAQVcC4@fat_crate.local>

On Tue, 08 Dec 2026, Borislav Petkov wrote:

> On Tue, Dec 08, 2026 at 08:03:45AM +0000, Lee Jones wrote:
> > Sorry which Sashiko issues are being fixed by Versalnet?
> 
> https://lore.kernel.org/all/20261208124624.460000-1-shubhrajyoti.datta@amd.com

Got it, thanks.

-- 
Lee Jones
