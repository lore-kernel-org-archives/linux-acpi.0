Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.30.133
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797559428;
	b=VpdmiJjYHmzw4JMXjt21xW5OdXPkW5jmSag7iKNJ4mwFK8VLRnXATgX18hAhqYAkNm4j
	 LTHV7ycgyiaj4Oi46/p9VgY9lgrRXR8ve4C7ejzf0fZFcNnrloSpSPY7jnUGrVX5g3em4
	 jEfQ7iBPHYT6S8WmEJXUhCR22q307jxwY7G9JVruJ9PM3mABjh5gDYpNlZoUAXZfjB9wx
	 mz2DPLcZoJaNyFGnO6z9PrusjwhpWNJAN9dpWMRRaV4geAjHFVfCY9Z4Q9sFCtI1/xNHV
	 8oMD/X6Y3TKWhoSqcvZIJ2TnXCj4rklgwAXk3LfnX32kmTcAcDzNs4qmWrPrruZ4X5A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797559428;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=/XRqRU6HPrc368OXLTTQTK2GbhCFryykDasjoiUJ1EQ=;
	b=eOCalvr1SmP1HZ36XxfleaTd5tToj9J0yZBcWkZPJs9VB/nN4U1R1ParpOyfsh2dbpGd
	 WrOix71sD8cI6c2jGJpTQrOfXj1eYnpYOwizqM3hkg9y7QNOWHzjKItvEMz3QUCK7wp3T
	 ze9T79xvfDG+WGLp2su/VaaZrdvozoWzHOlNpZDL8giLPlwBzEKu1DB99HZHu9jJK5rUy
	 9Jl3elFlZBr6mCZV3VHLkB0onPAX5r8SRYwraCHSfV9GQ+wWI97/+9ZHmjUxqo6fXbwab
	 ccxyIF7+SO2NspfqJBCFSyMvuaUE2Ig0CY/qjiW9A2pKoRDLKEetQ4dsKVkke00ADgA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.alibaba.com;
	spf=pass smtp.mailfrom=linux.alibaba.com;
	dkim=pass header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=HGWx4pPm;
	arc=none smtp.remote-ip=115.124.30.133
Received: from out30-133.freemail.mail.aliyun.com (out30-133.freemail.mail.aliyun.com [115.124.30.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 53F7060A260C;
	Fri, 18 Dec 2026 02:03:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 53F7060A260C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=HGWx4pPm
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1797559423; h=From:To:Subject:Date:Message-ID:MIME-Version;
	bh=/XRqRU6HPrc368OXLTTQTK2GbhCFryykDasjoiUJ1EQ=;
	b=HGWx4pPmtIuMimd/vLu98Smm3lSABpCtcgtHWHTWYOQhX4pdYxjDtUN44ZCCwFIrgkTaqxHrF6luILveFFySPHRTOEL9plHCYryaJ+jex7k1vAGftonYtbS7uSOQ8zvqR99hG/bgWEDQGKNZRXlL1H8rO16bF28qa/qAHHi+RAU=
X-Alimail-AntiSpam:AC=PASS;BC=-1|-1;BR=01201311R161e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033040069076;MF=jianjun.wang@linux.alibaba.com;NM=1;PH=DS;RN=11;SR=0;TI=SMTPD_---0XHcuL6x_1797559421;
Received: from L-F9NL024XF6(mailfrom:jianjun.wang@linux.alibaba.com fp:SMTPD_---0XHcuL6x_1797559421 cluster:ay36)
          by smtp.aliyun-inc.com;
          Fri, 18 Dec 2026 10:03:42 +0800
From: Jianjun Wang <jianjun.wang@linux.alibaba.com>
To: sunilvl@ventanamicro.com
Cc: rafael@kernel.org,
	lenb@kernel.org,
	pjw@kernel.org,
	palmer@dabbelt.com,
	aou@eecs.berkeley.edu,
	alex@ghiti.fr,
	linux-acpi@vger.kernel.org,
	linux-riscv@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	yanhui.wjj@alibaba-inc.com
Subject: Re: [PATCH] ACPI: RISC-V: Set up DMA ranges from _DMA
Date: Fri, 18 Dec 2026 10:03:37 +0800
Message-ID: <20261218020337.18872-1-jianjun.wang@linux.alibaba.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261202015303.5695-1-jianjun.wang@linux.alibaba.com>
References: <20261202015303.5695-1-jianjun.wang@linux.alibaba.com>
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

Hi Sunil,

A gentle ping on this patch. Could you please take a look when you
have time?

Thanks,
Jianjun
