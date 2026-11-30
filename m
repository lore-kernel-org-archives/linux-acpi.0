Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796028952;
	b=axR6Ov6irnAfuN+heqmf31pSchZTTNrii6BoneIXHZ1ujAkcFO5SsToZeJNfW3e9sqpN
	 x39DwT7y3KWYk+Xs6Fr3UPG8AeH0LEoNIyj+xzBqBsqsGwRaibolRV56O+Qb/icheSHp8
	 i8WAO80VrPOT6n+1B+XPqve4KD8O0WY1tUHqkZkpWLG17zGzNdvxjLwzrWwr4wNk4Ft9j
	 aOCH12AQT/nXfECThgnUerhSwEvL1l3pw9LBy4sjIQezIAnnQr3WRAJxspHhkV0cJFk6o
	 qJq0tSUQuH4zWgSCXKHAqPwPCSvFy/7AxDPRtCNf83RFIisfJgpXR+lBT00xa5d8Yhw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796028952;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer;
	bh=pNh72WoUhqvkDuhApvx+cTHJHtGuhAHCJuM9e1fqm+s=;
	b=tU9UtYR/+PQWFylFVKu/BMPhxflVScX+hGI5FAmRCR8pZOunVXym1Kvmlj1mzRQoYZv5
	 4mz3phqg7kd6ovbwtmawUdrVXeKAgqE2yBYQvk8aVtkiTOvSpXIWBdCWJ/5QDNJqoMH6E
	 wsAUB29AUj9nPuVTwI7ANckBhOI1OwvWhilwAzKV7MdYnbNWbK35UkrWfveuIXfLoLQwQ
	 2eHfn/4Wxt3+a0RuEQE/kSQexkWNnq3eKQzSnK0P5tMfnCNsWG1+FxI1JwFsroHGxtLt+
	 ZjRw2MuHQ8X1v8UP9dmcLqaQlv18ThUS+TLqybZfnsA4KB3v2zBkvoHny0DidmTag6Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gMEiUulH;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 52CC9606A320;
	Mon, 30 Nov 2026 08:55:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gMEiUulH
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A0D0A1F00896;
	Mon, 30 Nov 2026 08:55:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796028952;
	bh=pNh72WoUhqvkDuhApvx+cTHJHtGuhAHCJuM9e1fqm+s=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=gMEiUulHLPNiVMdEsvQFBVFeZ7/vgnuD6/wqs2DbBsljox3g9se2HB0pxEOmVbHCL
	 Hpl8HxQsY5Sda64pOhPr/uHxGl58DNtSAOWwpJFRKs/EU37dkP828D0RkMTswdOdE4
	 S0AFJg55Eep4Wtil6uQgzgFTkTq/SOwp9BPafKwyMC7Y+ZfSgS+FtyNDNOIZMibD/u
	 curmzvQdgx4H6m+tI+X27qSzKRjr/7FbycVB39UUOxZLSxlcQcIB9za5Xk+d2wKWnl
	 crWJyiTirLsSMWFy9kqbI99Fn/sEpH6RevMy9NT+y+H0+4/Nd8Vi0gO6JN8N83CS2u
	 gOShdie34Nppw==
From: Lorenzo Pieralisi <lpieralisi@kernel.org>
Date: Mon, 30 Nov 2026 09:54:41 +0100
Subject: [PATCH RFC v2 9/9] perf/arm-smmuv3: Add IRQ mapping -EPROBE_DEFER
 handling
X-Mailing-List: linux-acpi@vger.kernel.org
List-Id: <linux-acpi.vger.kernel.org>
List-Post: <mailto:linux-acpi@vger.kernel.org>
List-Help: <mailto:linux-acpi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-acpi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-acpi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-acpi+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261130-acpi-static-table-irq-probe-defer-v2-9-7e854fe7aecd@kernel.org>
References: <20261130-acpi-static-table-irq-probe-defer-v2-0-7e854fe7aecd@kernel.org>
In-Reply-To: <20261130-acpi-static-table-irq-probe-defer-v2-0-7e854fe7aecd@kernel.org>
To: "Rafael J. Wysocki" <rafael@kernel.org>, 
 Mark Rutland <mark.rutland@arm.com>, Marc Zyngier <maz@kernel.org>, 
 Daniel Lezcano <daniel.lezcano@kernel.org>, 
 Thomas Gleixner <tglx@kernel.org>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Danilo Krummrich <dakr@kernel.org>, Hanjun Guo <guohanjun@huawei.com>, 
 Sudeep Holla <sudeep.holla@kernel.org>, Robin Murphy <robin.murphy@arm.com>, 
 Catalin Marinas <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>, 
 Bartosz Golaszewski <brgl@kernel.org>, 
 Andy Shevchenko <andriy.shevchenko@linux.intel.com>, 
 Leo Yan <leo.yan@arm.com>
Cc: linux-acpi@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, driver-core@lists.linux.dev, 
 Lorenzo Pieralisi <lpieralisi@kernel.org>
X-Mailer: b4 0.15.2

With the advent of GICv5, IRQs mapping can fail if the interrupt
controller the wired SMMU PMCG interrupts are routed to has not probed
yet when the SMMU PMCG driver probes.

Handle -EPROBE_DEFER gracefully for IRQ mappings failures.

Signed-off-by: Lorenzo Pieralisi <lpieralisi@kernel.org>
---
Cc: Will Deacon <will@kernel.org>
Cc: Robin Murphy <robin.murphy@arm.com>
---
 drivers/perf/arm_smmuv3_pmu.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/drivers/perf/arm_smmuv3_pmu.c b/drivers/perf/arm_smmuv3_pmu.c
index 8ce34e6bb82b..d8d977c13ab9 100644
--- a/drivers/perf/arm_smmuv3_pmu.c
+++ b/drivers/perf/arm_smmuv3_pmu.c
@@ -893,6 +893,9 @@ static int smmu_pmu_probe(struct platform_device *pdev)
 	}
 
 	irq = platform_get_irq_optional(pdev, 0);
+	if (irq == -EPROBE_DEFER)
+		return dev_err_probe(dev, irq, "failed to get PMCG IRQ\n");
+
 	if (irq > 0)
 		smmu_pmu->irq = irq;
 

-- 
2.53.0

