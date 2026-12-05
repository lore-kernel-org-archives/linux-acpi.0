Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.30.100
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796433856;
	b=rNF2xTO+jqxdtBSA8qgvmL53L2GOwktv8h9Zg/oADrxxrdhOR92V+uf12INNUlL0/Pug
	 9tzQNtBDSXP0FGNtqcvRaxczzRg1kdQMLn93d35BRdHU+5ZJdrblStf0BCelwYmk9Rrcg
	 rg5wtPiHXzTVsirs4MNWPySGlA36MYcUzQc9PJHrAfNrbAVc1xhFQ5/strxkZT8zI0cJf
	 6DP3KU+DZB5vTXGBHEQX5xl6Fdbp69QA6urU3FPhNY/fctbXb3qaUs7+3oBQGc57C7Neu
	 DIbyMkG6WoK4JaCfXn9/Zo3f8mKbIcj9dSRqUC+j/RWiRqVdk35TGbosz867TPslUxw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796433856;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=WLC6+GNwWQFh0cEeAAMCSOHz9bvXhiCDfphYp42yVmw=;
	b=Vl+YuqyAOlzIhQ3XpJNm01IbXxCCVp4fdRuaCadW9Cza88msosbWcNUlXncx8dzn/NAQ
	 1xdvLZbeN6wUKiVmHaXZ/Q/7ZF0gL0hH2wTk4LesfmzHrOQIYfD3cM/zK19OSwQSAm/1f
	 J7sr7UbHaOTh//Ff8D/IbwefnIe0fNC/xESJ35hPHpACcKeEH+vUSdNaiztsou9dSFUqH
	 CWajRMmBXbe46KgG826etfC3SWrriC+jVKtO9ufGTLMsaLq/cmfo4PIVZxU8s2yWKD7hF
	 ibsKrN80qoyuTVYATeOWDy1QCHO/ospetrVYbBfadZlntrzVoclUcjtbd3BPOAkpcWg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.alibaba.com;
	spf=pass smtp.mailfrom=linux.alibaba.com;
	dkim=pass header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=sU5YBYry;
	arc=none smtp.remote-ip=115.124.30.100
Received: from out30-100.freemail.mail.aliyun.com (out30-100.freemail.mail.aliyun.com [115.124.30.100])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4D465606A32C;
	Sat,  5 Dec 2026 01:24:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4D465606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=sU5YBYry
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1796433852; h=From:To:Subject:Date:Message-ID:MIME-Version;
	bh=WLC6+GNwWQFh0cEeAAMCSOHz9bvXhiCDfphYp42yVmw=;
	b=sU5YBYry8ShDj7itQPd/SJS8bgonMCAgZTsL8mRSY8oBbtTtcYxI7U4F3nhv7GYr8smylywpJN6LoJEd+vk9uZtz2US6eabsARZbaAJVQR6pgsV3x91AnXhhPYZQZYH+GM2zjU6fi1o56yF5SDHKc3iBLUSczH9+bns5zzRZW1Y=
X-Alimail-AntiSpam:AC=PASS;BC=-1|-1;BR=01201311R171e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033071064103;MF=jiangtianfeng@linux.alibaba.com;NM=1;PH=DS;RN=73;SR=0;TI=SMTPD_---0XGIK4hI_1796433838;
Received: from h68d07384.sqa.eu95.tbsite.net(mailfrom:jiangtianfeng@linux.alibaba.com fp:SMTPD_---0XGIK4hI_1796433838 cluster:ay36)
          by smtp.aliyun-inc.com;
          Sat, 05 Dec 2026 09:24:09 +0800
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
Date: Sat,  5 Dec 2026 09:23:55 +0800
Message-ID: <20261205012355.1405976-1-jiangtianfeng@linux.alibaba.com>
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
