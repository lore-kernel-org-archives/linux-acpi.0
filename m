Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796810509;
	b=0igs4zHYok4Vpw7wd2QF2pb9K29jRwJk9feDqllCWblgmP6KWKPCfF210+HglKlk72gU
	 +ibcaq2wmClLYbzIbhffIDGWBI7DqExUS/Qs41ugqdk4zsLrCISCQOYn1QsGFy8IDh+ap
	 Seh+Mu2YJM+ez1PAkea7X+eI1829xR4UDLbRSYR4AG/U2min2Lr1bKI3xkUzbzt9COcGX
	 ii6XukWU00HGwNVO+KELMKFMPZtc2rmSKt24vM526ku35lcJlm6DL3kXgjJ8x2AsWdv4h
	 kZ3esqwTB1eFDFxiFyQ8AKVpoH8JaUArn9rgBD51AtYgxzAXcrEiK2P826hKxAGZV6A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796810509;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=6DYL3OJmbxYWLsCo/K+oz/COtXi9HcvgeURdASYFhyE=;
	b=xGOeH2A16MKzT1XSCBTAIHwkgqocXqr5adxBfXjtkMjmSspIOs6t6Obd+ANiwJ4hpgHe
	 zSRXPZD7/irMu7TgwZ8FvRZmVr86IFHPPQzF0b833aDtYd3JrT3H0eJGTNVSF3hSHHZLo
	 fqFVOgX6gidPmSgjkmjwumFie7vJXm1z95bcGWCsP95mM4HctVMfbqXsLdUSZ4Zil8BrR
	 FDroA2pZF8zcfAajDHvqIfWBCwHcM2UqvolEJBKCprvcaMqdSxjszlN62+9n+R3YhB1S5
	 OcxPxHpMnjaJlp+yI7mHnGINS/k2uB/MbsNM6eJm1YGX7BHKcDWRPKjCk1WA50X5gQg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=TAMBsFTm;
	arc=none smtp.remote-ip=220.197.31.5
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8F713606A31D;
	Wed,  9 Dec 2026 10:01:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8F713606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=TAMBsFTm
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=6D
	YL3OJmbxYWLsCo/K+oz/COtXi9HcvgeURdASYFhyE=; b=TAMBsFTmORQ0ksWLw+
	tMXuswQJW77sAgy45xJiOpzCRvJqpuK8G/z3brZ8ZmTj7QY2p3Iy7QuroMxiXZWx
	KHz7cKnD0Z5qKx4qtVa7LSom3qIt6b0IVaFD4ndujBjOuVGqBy3M2aencDk2k1ci
	kVALceREOcaLdwLIGsU4VQNiY=
Received: from localhost.localdomain (unknown [])
	by gzga-smtp-mtada-g1-3 (Coremail) with SMTP id _____wD3HzH+JhlrWlDUNA--.29133S2;
	Wed, 09 Dec 2026 18:01:34 +0800 (CST)
From: liujinlong176@163.com
To: rafael@kernel.org
Cc: lenb@kernel.org,
	linux-acpi@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	liujinlong <liujinlong176@163.com>
Subject: Re: [PATCH v2] ACPI: button: Evaluate _PSB to determine power button state
Date: Wed,  9 Dec 2026 18:01:32 +0800
Message-Id: <20261209100132.881825-1-liujinlong176@163.com>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <CAJZ5v0hvn3ttLKeEMVrLy8uz=goaQH8hVmWLaDTEb6So2oAJOw@mail.gmail.com>
References: <CAJZ5v0hvn3ttLKeEMVrLy8uz=goaQH8hVmWLaDTEb6So2oAJOw@mail.gmail.com>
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
X-CM-TRANSID:_____wD3HzH+JhlrWlDUNA--.29133S2
X-Coremail-Antispam: 1Uf129KBjDUn29KB7ZKAUJUUUUU529EdanIXcx71UUUUU7v73
	VFW2AGmfu7bjvjm3AaLaJ3UbIYCTnIWIevJa73UjIFyTuYvjTREFAlUUUUU
X-CM-SenderInfo: xolxyxxqor0wqrxwqiywtou0bp/xtbC5x7p-GsZJv7jeQAA3c

From: liujinlong <liujinlong176@163.com>

You're right, _PSB is not defined in the ACPI specification. I'll
withdraw this patch.

Thank you for the review.

