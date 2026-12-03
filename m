Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=159.226.251.81
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796268226;
	b=10JGzJV+iGj9TnEuAoQW4AVb7XyRqV5LDmdWIDG6iracn/58DMJRVYJEFyPurOqJoNBX
	 VPNAsV/5XKSBo3oqdq5pD6Il++RhW1NDhAISi+S+EZLanTYEEkKzB3qKLs7+huWpi4tP2
	 mU+elTL5so/ryf1MtM6F/s8Lhw6NPA9iYYoM2qtiKN5fzIH2s75lIEXxuYL/be0kPOjKP
	 5KZtIGDEc2XHOS9ggQ39AGX0ntz1T8CTd7eLNWCejeloammCX8aeJpIJ6Jk8AAoP7gdCG
	 365ixwuwD6vnj5entSQO8xyTXItf0SlXigEkeGpS1qx8YOdEoGoNYn2/zEp8zYNyUZw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796268226;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-Originating-IP:X-CM-SenderInfo;
	bh=HEMy+B6kicpl7WpsnOEJJRnCuECCpIJyXnGsA4RhmtU=;
	b=4ojprp+oz7IDYtXsnOd7AHQbFF2XjcgGGzcYFpWY1irJVCyOy9qPvtVMpymoyUHOtpcr
	 +6Hm1gATDT9IkDDLLtpxmizQja+lC4b+MlOUZZESWN8SY74tXRGzShdlmIiv+R/42esHf
	 8OWI4D6shbZ7a0TPHIctvNEkeSZWY9Zeem/oV8EmHjyT+c8+YkOLZFrI0V09x7D2LBXkC
	 XW2Apj1xHZcDZpeScn98SNbwE6FJ8xswpT3t8DORhte2CJpoasyasmIY/oypQdGRhp1Wi
	 zIUHbpVXFqaR8xqjvnWbkqoliVC8W+FjMD3ng6EjeZIamGsBb2MeSzYp9MrlwqNunww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=iscas.ac.cn;
	spf=pass smtp.mailfrom=iscas.ac.cn;
	arc=none smtp.remote-ip=159.226.251.81
Received: from cstnet.cn (smtp81.cstnet.cn [159.226.251.81])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3DD21606A322;
	Thu,  3 Dec 2026 03:23:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3DD21606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=iscas.ac.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=iscas.ac.cn
Received: from localhost.localdomain (unknown [111.196.243.141])
	by APP-03 (Coremail) with SMTP id rQCowAC3wJG54BBrHnZFAg--.1593S2;
	Thu, 03 Dec 2026 11:23:38 +0800 (CST)
From: Pengpeng Hou <pengpeng@iscas.ac.cn>
To: Hanjun Guo <guohanjun@huawei.com>
Cc: Pengpeng Hou <pengpeng@iscas.ac.cn>,
	Lorenzo Pieralisi <lpieralisi@kernel.org>,
	Sudeep Holla <sudeep.holla@kernel.org>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Will Deacon <will@kernel.org>,
	"Rafael J. Wysocki" <rafael@kernel.org>,
	Len Brown <lenb@kernel.org>,
	linux-acpi@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] ACPI: APMT: validate node bounds before device registration
Date: Thu,  3 Dec 2026 11:23:36 +0800
Message-ID: <20261203032336.53099-1-pengpeng@iscas.ac.cn>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <e79f67b2-939a-8884-dc76-80e8c5e7278f@huawei.com>
References: <20260706093811.81850-1-pengpeng@iscas.ac.cn> <e79f67b2-939a-8884-dc76-80e8c5e7278f@huawei.com>
Content-Type: text/plain; charset="utf-8"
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
X-CM-TRANSID:rQCowAC3wJG54BBrHnZFAg--.1593S2
X-Coremail-Antispam: 1UD129KBjDUn29KB7ZKAUJUUUUU529EdanIXcx71UUUUU7v73
	VFW2AGmfu7bjvjm3AaLaJ3UjIYCTnIWjp_UUUYl7AC8VAFwI0_Gr0_Xr1l1xkIjI8I6I8E
	6xAIw20EY4v20xvaj40_Wr0E3s1l1IIY67AEw4v_Jr0_Jr4l8cAvFVAK0II2c7xJM28Cjx
	kF64kEwVA0rcxSw2x7M28EF7xvwVC0I7IYx2IY67AKxVW5JVW7JwA2z4x0Y4vE2Ix0cI8I
	cVCY1x0267AKxVW8Jr0_Cr1UM28EF7xvwVC2z280aVAFwI0_Gr1j6F4UJwA2z4x0Y4vEx4
	A2jsIEc7CjxVAFwI0_GcCE3s1le2I262IYc4CY6c8Ij28IcVAaY2xG8wAqx4xG64xvF2IE
	w4CE5I8CrVC2j2WlYx0E2Ix0cI8IcVAFwI0_Jw0_WrylYx0Ex4A2jsIE14v26r4j6F4UMc
	vjeVCFs4IE7xkEbVWUJVW8JwACjcxG0xvY0x0EwIxGrwACjI8F5VA0II8E6IAqYI8I648v
	4I1lFIxGxcIEc7CjxVA2Y2ka0xkIwI1l42xK82IYc2Ij64vIr41l4c8EcI0Ec7CjxVAaw2
	AFwI0_Jw0_GFyl4I8I3I0E4IkC6x0Yz7v_Jr0_Gr1lx2IqxVAqx4xG67AKxVWUJVWUGwC2
	0s026x8GjcxK67AKxVWUGVWUWwC2zVAF1VAY17CE14v26r1q6r43MIIYrxkI7VAKI48JMI
	IF0xvE2Ix0cI8IcVAFwI0_Gr0_Xr1lIxAIcVC0I7IYx2IY6xkF7I0E14v26r4UJVWxJr1l
	IxAIcVCF04k26cxKx2IYs7xG6r1j6r1xMIIF0xvEx4A2jsIE14v26r4j6F4UMIIF0xvEx4
	A2jsIEc7CjxVAFwI0_Gr1j6F4UJbIYCTnIWIevJa73UjIFyTuYvjfU5nmRUUUUU
X-CM-SenderInfo: pshqw1xhqjqxpvfd2hldfou0/

Hi Hanjun,

I don't have a failing platform table or a hardware trace to share.
The report was based on reading the node walk, not on observing an
APMT on a shipping system. I agree that a diagnostic for an invalid
firmware table should identify it as a firmware issue. I wouldn't
claim a platform regression or request a backport without an actual
case.

Thanks,
Pengpeng

