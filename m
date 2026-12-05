Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.30.118
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796433885;
	b=yRVJTujeFKam5ZNDxj7QW2uT1Yd9CcMwN1aGFaYL7cjaInXs7dJeeaPax0ClJtj+2MqJ
	 T7hX2yhkunhmagOxJwk+TZKJ7d8HAWV6QY9ZSpJtkknguLQq+i4bLcgYfh46LpBOtSG+5
	 SXjQUzcG8D4xEwNLpqvxwbF70EkKWkOCXkEU4eza28w+HVa8ixCa5AZ2k0by6ES2oa5K3
	 7SlYOM9ehrDySoVBq43ZakihzYw4ROni6kDVCHeckRbrdP7qBJZyUjaJevbkbAq2Yx1Lo
	 VEAVq2COFn66SBu4wLhyC1moKoFfqlhrgrLuknRkLgtn/oG46dgoRyktDAhqDvcbfsw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796433885;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=WLC6+GNwWQFh0cEeAAMCSOHz9bvXhiCDfphYp42yVmw=;
	b=fvje0Q4KLHNnlbwXQiSZUwyqAXcB7DIopedQxpR04EDdUx9ODbXLpfOVr+gqgMMRTg0j
	 yF2dYrFRpCy39Ljt4k7P12t2T1EYKPxRj1sOImwur6NlCn3Zb9JHhm2PPfja3OkPUVnfj
	 kYdBncfLRevFxAMbmvttciAvAySV2SN+2Dt8IPuscp4nOm98gwHglvBMdLvlV7ewkUMYi
	 QItv9rrYkvxj7vBoFj7uUm5mmN2wOUzWkI/QQpfWqi6cwBw0KU1IxRTGo4PSfSSu/d/cJ
	 s162Qe+lCJKs5jBnL2LQzELd6on+KQly4jw6B3j1iwqj+DE9D9ygMGBaekeCgSDwkDQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.alibaba.com;
	spf=pass smtp.mailfrom=linux.alibaba.com;
	dkim=pass header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=l89cS6TQ;
	arc=none smtp.remote-ip=115.124.30.118
Received: from out30-118.freemail.mail.aliyun.com (out30-118.freemail.mail.aliyun.com [115.124.30.118])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B344C606A32C;
	Sat,  5 Dec 2026 01:24:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B344C606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=l89cS6TQ
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1796433877; h=From:To:Subject:Date:Message-ID:MIME-Version;
	bh=WLC6+GNwWQFh0cEeAAMCSOHz9bvXhiCDfphYp42yVmw=;
	b=l89cS6TQXYXQKd3HC8Pshmn3KuxegRNTIgAYvsBimbD9/2Ln28yRfP2ElC2J7dWEDVXowYSZRHf4cbLgMNsp6SzB8TBim7lDF6Wa3VPI+Nhkkz/5FJqEXW7KAgu79371jisY9cHcqZLQ+/Xe9gzVHE+CvlUgiwp6eTyEPffzWuA=
X-Alimail-AntiSpam:AC=PASS;BC=-1|-1;BR=01201311R111e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033071064103;MF=jiangtianfeng@linux.alibaba.com;NM=1;PH=DS;RN=73;SR=0;TI=SMTPD_---0XGIK4sG_1796433861;
Received: from h68d07384.sqa.eu95.tbsite.net(mailfrom:jiangtianfeng@linux.alibaba.com fp:SMTPD_---0XGIK4sG_1796433861 cluster:ay36)
          by smtp.aliyun-inc.com;
          Sat, 05 Dec 2026 09:24:33 +0800
From: Jiangtian Feng <jiangtianfeng@linux.alibaba.com>
To: tongweilin@linux.alibaba.com
Cc: catalin.marinas@arm.com,
	will@kernel.org,
	akpm@linux-foundation.org,
	rafael@kernel.org,
	mark.rutland@arm.com,
	james.morse@arm.com,
	robin.murphy@arm.com,
	nikumbh.adi@gmail.com,
	tony.luck@intel.com,
	guohanjun@huawei.com,
	mchehab@kernel.org,
	lenb@kernel.org,
	xueshuai@linux.alibaba.com,
	tongtiangen@huawei.com,
	tianruidong@linux.alibaba.com,
	baolin.wang@linux.alibaba.com,
	ashok.raj@oss.qualcomm.com,
	jonathan.cameron@oss.qualcomm.com,
	david@kernel.org,
	liam@infradead.org,
	vbabka@kernel.org,
	rppt@kernel.org,
	mhocko@suse.com,
	ljs@kernel.org,
	surenb@google.com,
	shivankg@amd.com,
	wangkefeng.wang@huawei.com,
	xiangzao@linux.alibaba.com,
	ying.huang@linux.alibaba.com,
	linmiaohe@huawei.com,
	nao.horiguchi@gmail.com,
	ziy@nvidia.com,
	tujinjiang@huawei.com,
	mgorman@techsingularity.net,
	kaitao.cheng@linux.dev,
	chengkaitao@kylinos.cn,
	muchun.song@linux.dev,
	nico.pache@linux.dev,
	ryan.roberts@arm.com,
	dev.jain@arm.com,
	baohua@kernel.org,
	lance.yang@linux.dev,
	usama.arif@linux.dev,
	kas@kernel.org,
	kees@kernel.org,
	andreyknvl@gmail.com,
	dvyukov@google.com,
	glider@google.com,
	ryabinin.a.a@gmail.com,
	vincenzo.frascino@arm.com,
	tglx@kernel.org,
	mingo@redhat.com,
	bp@alien8.de,
	dave.hansen@linux.intel.com,
	hpa@zytor.com,
	maddy@linux.ibm.com,
	mpe@ellerman.id.au,
	npiggin@gmail.com,
	chleroy@kernel.org,
	ritesh.list@gmail.com,
	sshegde@linux.ibm.com,
	aneesh.kumar@kernel.org,
	naveen.n.rao@linux.ibm.com,
	linux-arm-kernel@lists.infradead.org,
	linux-acpi@vger.kernel.org,
	linux-mm@kvack.org,
	linux-hardening@vger.kernel.org,
	kasan-dev@googlegroups.com,
	linuxppc-dev@lists.ozlabs.org,
	x86@kernel.org,
	linux-kernel@vger.kernel.org,
	Jiangtian Feng <jiangtianfeng@linux.alibaba.com>
Subject: Re: [PATCH v3] mm/highmem: refuse to copy hwpoisoned folios in the !copy_mc fallbacks
Date: Sat,  5 Dec 2026 09:24:19 +0800
Message-ID: <20261205012419.1406200-1-jiangtianfeng@linux.alibaba.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261111111033.627610-1-tongweilin@linux.alibaba.com>
References: <20261111111033.627610-1-tongweilin@linux.alibaba.com>
X-Mailing-List: linux-acpi@vger.kernel.org
List-Id: <linux-acpi.vger.kernel.org>
List-Post: <mailto:linux-acpi@vger.kernel.org>
List-Help: <mailto:linux-acpi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-acpi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-acpi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-acpi+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Hi Weilin, all,

On Wed, 11 Nov 2026, Weilin Tong wrote:
> I will be taking over the development and upstreaming of the arm64
> ARCH_HAS_COPY_MC series, building on Tiangen's and Ruidong's work.
>
> This work is already underway. I will follow up on the feedback
> from previous revisions and plan to submit an updated series
> in the near future.

Thank you, Weilin, for agreeing to this handoff. I also thank Tiangen and
Ruidong for the earlier work. I have prepared the next version locally.

It starts from Ruidong's v15:

  https://lore.kernel.org/all/20260618092124.3901230-1-tianruidong@linux.alibaba.com/

The target is upstream v7.4-rc5. The new version addresses the outstanding
caller audit, GHES context/queue handling, MOPS/MTE and poison queue/offline
feedback. The cover letter links the prior versions and review history,
documents the changes, and distinguishes completed validation from work
that remains untested. Original authorship and existing review tags whose
conditions still hold are preserved; substantial rewrites require fresh
review.

Adi's non-APEI proposal remains explicitly outside this version's scope:

  https://lore.kernel.org/all/20261028045028.72644-1-nikumbh.adi@gmail.com/

I have also raised an interaction with Shivank's batch-copy series. The
proposal is to separate raw-range batching from ARCH_HAS_COPY_MC through
an explicit architecture opt-in, without importing the batch series into
this arm64 version:

  https://lore.kernel.org/all/20261204034522.302814-1-jiangtianfeng@linux.alibaba.com/

Best regards,
Jiangtian
