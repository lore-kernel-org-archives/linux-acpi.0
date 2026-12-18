Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797573100;
	b=qDHawsxuuB5y9Y7kL3i/gja9yKTEDWLcoS8hIXpk1VHSTKclCuizmhHLCRo7cSK9kQLP
	 kcNWYmu1MKZbufC/sJ4kppdNf0qaFXofBbKKKYGydgeE3BUvyd1XNc+fs4Jl+FafsNFHZ
	 HYFGwkkaxajYPN082DqVQToF7C+SRBy2bzpkLO1NtXsv/01fG+WeB2PeFsnvViG0+q3Ao
	 sFzwxqOqZnNMbKeMnFHDgxTKRt3sk19lYJq0XhaHp3RH4uJDf0MhnKrUt87QUwGgfkEMl
	 FixvmZJebUc8r2KbjRK8tvtfOBUBYjUY+QvjFEOjBMUwCUWt9btL4d6NqFfMIneC/rQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797573100;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=pm0pQ5SMDfcqV2MkFJuV4xlEmY9ODqC6ta0qNA/L9zE=;
	b=rbjIN6jhVY7jfbyNZJfbMAEoORt2pELmUCXJv+1oA/Ift9JQ0vDOPGEMMJrAS9kQNARK
	 uRl7TIDQOMx0LnJybtzndfbzObzrJdSWAdcMexIkb35y+weRuBTP6HLxCbv37391e+4Lz
	 uCJevYpwYfUn8KRKyjrNC7rysc7nr3bwnFAjWxMGwh92/RtOwGX4UWXQHm/CTFs/85i5U
	 dasEI1PJd75W4nn2DhUqNgdJX4YKvY0hmPCN5z8pHiuYEIBmabFXXLh5QsiwOX7GdAYud
	 lxthdXg2BfCjwP1y1fEqNoHsQ+RD+bLcBnSh/meoFNC45uD+u2NtVqaGCRdQMp3nLMQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=THFFPt+N;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=eVSoDenQ;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5DDA0606A32D
	for <linux-acpi@vger.kernel.org>; Fri, 18 Dec 2026 05:51:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5DDA0606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=THFFPt+N;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=eVSoDenQ
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI3boXk4144873
	for <linux-acpi@vger.kernel.org>; Fri, 18 Dec 2026 05:51:38 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	pm0pQ5SMDfcqV2MkFJuV4xlEmY9ODqC6ta0qNA/L9zE=; b=THFFPt+N4kl5PUb9
	7SeAhvgtoffHFMQ9sJKX+eDYPajYm7T+FcxWYmUPJkb6KeZpeCUHMBrc0YcqcNX9
	FSUIPcyfOFW5Z81mR6HgzZSteP4xzn6bADvN4f33Gj3XuPpN66A3LRkcI2FiS/Iv
	MbWh9L1WVj3LR81aoVf5YAlK7Noc16rLz6h+fIdgVYQ70PKRWZpilNOZEU6IcMqT
	O9eVTwKYER6H7XWlQ7ezuJdyuyrGf+iU226UtrH8TWL5iVCDr/TK3i1lC8sLuPJz
	9gr13rFzJJRzGSyGNmz5TAHRkWcnupRrdBZZmcuOfg2/+1sBkDk9qpQj8Xiq7c5R
	VxRnxA==
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com [209.85.216.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmp7ha2h6-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-acpi@vger.kernel.org>; Fri, 18 Dec 2026 05:51:38 +0000 (GMT)
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3b40b011aa4so1923674a91.0
        for <linux-acpi@vger.kernel.org>; Thu, 17 Dec 2026 21:51:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797573097; x=1798177897; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=pm0pQ5SMDfcqV2MkFJuV4xlEmY9ODqC6ta0qNA/L9zE=;
        b=eVSoDenQ/AzBiLjZI4UcE8eBQCG4EFjMizeWiewc8Vw+L7jOlnA9cEkN7o4JdnSDv5
         xGYQJh+Q7GX8s2FlP3n2qBfL7jpqgNst93aIP5tCv2Li70eIxeGt/A5KDkUETaagQsE8
         3yKPVIdAT61VIDOhxCJdM+SbI+oMqtB4QZa367H8UbK7S6vYIb/YCrHIA4h1tv/4PTce
         1CddNqzPFa3OPJAuBB0k7WXUq9QasYAL0t8mfuEORv6ickvtuUs6DKpo+5AG5qEFHg90
         XGzzSm5AD2reSzR7OxZ5weWIx/WnTZUJ0g7l1z/6nqg3f6LHukfvM1NSH5cO12WBVQB1
         G5LQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797573097; x=1798177897;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pm0pQ5SMDfcqV2MkFJuV4xlEmY9ODqC6ta0qNA/L9zE=;
        b=jN4BA969g0JPB+JBJug2ZVuZgAhBXYJ/Hokkwa6W+/bK887u9gIPwBgQ0halHFOWDw
         u2L60H+6qYtHIBcgHL/0HluV7tfeW2R4E6BZ7wjODItfM2EloC5exRmPnRtc2jYFoG8Y
         TVmPxNYUeZSCsXqFr+VxlV2lP8Pl0hJTwIH0KUtMqEAploKdzOfcwq8hyNzaH6TT85e9
         h82YbL5nWb1scknGTcm1ZcCVwxunqa+kZUW7c3Lo5ABujMy8GfetvJx8xoE905EiZAqx
         j/3x26JnXaikxc/35DyGnbliVxGdY2li4kkqvJjl0PnR89XXaTf2GxFP6d4LxH89VyAZ
         2d7g==
X-Forwarded-Encrypted: i=1; AL+hErEQTWjspz8I/fz2Qb6wn44BS09s7Aysj/Yhyzd1eIqj86499aEh/GpzekxDMIqy0toClnL66wkVdH6O@vger.kernel.org
X-Gm-Message-State: AB4q+uFQrHdHm+RXvlC3KJBzboUbIGslqaH8g0xm+OHGilO97+H9vJ+B
	Iw0ajYWwmlekDiQrZdGkLUxmMuZj7AQfZ09vNHK9youHARWlttkdGgCsIWzLpeg+3I37gmlbZw9
	gjC9BbU4sXnZJVrK8zGqZ0V00lvAm0GwUKpFtNhvy4H8ZetH7EOm08YbKe0/BbisQ
X-Gm-Gg: AZFdTZcUM/b3NUijrRigNQldOUN+ZUszLcYWCsyiD6KAIsYJZhEDRuaGZhsxqUEw8wE
	CBnUobOCy7OO4SXPPrZkx2q4C41aTo4IcaH/MhoCik+cdsLypgojXskEE2fL0xkaLOa/kJhXdfJ
	U+4Ny0ivDcLMcHKsKUvOgh1kturBUZdXMzb8wjgH/sQu/Na5FFNgczKfYOaxvD0GQmFs01DhFMG
	rdmJ2N3W9r2zKcXUPfPAaMdNliuCSgoBvrZKQ912pPTgeLHIJI0SMggRjzpF0pXdL2su3ZKUq8R
	8BKifI2mNe9ctIOC7XKPYxrqZSA7H5papEjDMgw9dlS64TW/s1b+DWrvcvCYafBZ/WhCKVz5QQL
	rY0fSGshxgK2+cc8SQLImKUH2z4w0HW/H5aBMIAaprvXhCoyzU+uJikSsxsQ5WrpVxjmWPFqKwx
	3zweEYvR9zBUyqqoKb
X-Received: by 2002:a17:90b:540c:b0:3b3:adea:4b04 with SMTP id 98e67ed59e1d1-3b97023e326mr3041306a91.36.1797573096963;
        Thu, 17 Dec 2026 21:51:36 -0800 (PST)
X-Received: by 2002:a17:90b:540c:b0:3b3:adea:4b04 with SMTP id 98e67ed59e1d1-3b97023e326mr3041288a91.36.1797573096425;
        Thu, 17 Dec 2026 21:51:36 -0800 (PST)
Received: from [10.218.42.145] ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b970a5a0dcsm6831820a91.3.2026.12.17.21.51.30
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 17 Dec 2026 21:51:36 -0800 (PST)
Message-ID: <ba24ed04-1b7c-410a-b256-baf3e5707d53@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 11:21:29 +0530
X-Mailing-List: linux-acpi@vger.kernel.org
List-Id: <linux-acpi.vger.kernel.org>
List-Post: <mailto:linux-acpi@vger.kernel.org>
List-Help: <mailto:linux-acpi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-acpi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-acpi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-acpi+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2] PCI/PME: Clear stale Root Port PME on runtime resume
To: Ryan Brue <ryanbrue.dev@gmail.com>, Bjorn Helgaas <bhelgaas@google.com>,
        "Rafael J. Wysocki" <rafael@kernel.org>
Cc: Priyank Rathod <rathodpriyank@google.com>, Lukas Wunner
 <lukas@wunner.de>,
        Mika Westerberg <westeri@kernel.org>,
        Lyude Paul <lyude.paul@maintainer.cc>,
        "Derek J. Clark" <derekjohn.clark@gmail.com>,
        Mark Pearson <mpearson-lenovo@squebb.ca>,
        Timur Tabi <ttabi@nvidia.com>, John Hubbard <jhubbard@nvidia.com>,
        linux-pci@vger.kernel.org, linux-pm@vger.kernel.org,
        linux-acpi@vger.kernel.org, linux-kernel@vger.kernel.org,
        dri-devel@lists.freedesktop.org, nouveau@lists.freedesktop.org,
        stable@vger.kernel.org
References: <20261217-clear-root-pme-d3cold-v2-1-0180141b1de2@gmail.com>
Content-Language: en-US
From: Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>
In-Reply-To: <20261217-clear-root-pme-d3cold-v2-1-0180141b1de2@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDAyMyBTYWx0ZWRfXzJGBwiWsMCey
 /16+ggTGX4hfGDChfQGmhnaNoqY0kU+R/gQC/Mc63nNdL1aDvunmWFfJioNS/+10qTBzRbFgjUt
 X5czui+IWIx7FrVvg6YmlC/o/dnKrCVtVQvse+rpDYpqwuRbTv+/yxl6MDrHJ/0uvQKPv0Hy/0i
 5RE/ZkmAGKPiHC6jJaEsW07dmPZ3v/jRpphMkQW+cVQq13f3vaadwkQi17coMTuRvWL85UKhXr3
 TOvl6t8golN48nVcXKuPYHUQJDy3zWhLGaS/ZFhkyfd5LIDjZtBpffXFtvtib/JlSBVvDS1YIBB
 edjPvOF135uLeNY/XoszDJ/V2QWRtrlc1cqfpcm1ikb8ULNcx4/dC5KiSqNQmcKCQbvXO0GXMff
 rC7F1gVCOWe+5CJFKuh2nx1nBBGwGflMO2XeYOUoMEzs//nvhVVsifKXVZn6XaCA+oZksAjBhir
 49+KSB7OAtHkPP7h58Q==
X-Proofpoint-ORIG-GUID: aJOiroZmzJpI7uJLxWMnTO6zo9hbrnWf
X-Authority-Analysis: v=2.4 cv=VOVIDNPX c=1 sm=1 tr=0 ts=6b24c9ea cx=c_pps
 a=UNFcQwm+pnOIJct1K4W+Mw==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=NEAV23lmAAAA:8 a=bC-a23v3AAAA:8 a=pGLkceISAAAA:8 a=VwQbUJbxAAAA:8
 a=TBx1GJ9gzP7WOVstMhAA:9 a=QEXdDO2ut3YA:10 a=uKXjsCUrEbL0IQVhDsJ9:22
 a=FO4_E8m0qiDe52t0p3_H:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDAyMyBTYWx0ZWRfX5eDmso+L6/Ke
 g6X3LVUdMDjk49bWskwCV0JtjQlIK9tBSrdR9aj2SUgnMoXllVQ8OlXYN3XqP5we0GNHVZ9c+43
 veUCjGIfuk9DruvVlQWAmkThsM6ZTrQ=
X-Proofpoint-GUID: aJOiroZmzJpI7uJLxWMnTO6zo9hbrnWf
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 bulkscore=0 suspectscore=0 adultscore=0 priorityscore=1501
 malwarescore=0 lowpriorityscore=0 clxscore=1011 phishscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180023



On 12/18/2026 4:52 AM, Ryan Brue wrote:
> On some Lenovo Legion and LOQ laptops, powering up the Nvidia GPU's Root
> Port from D3cold sets its PME Status, with the port itself as the
> requester. No interrupt is raised, so nothing clears it. The next runtime
> suspend then triggers a wakeup right away, and the GPU never stays in
> D3cold again.
>
> Clear it on runtime resume. Repeat this if the status is set again, since
> another PME may be pending. The port may also have reported a PME on behalf
> of a conventional PCI device below it, so check those devices afterwards,
> as pcie_pme_handle_request() does.
In this platform interrupt is never raised for PME if that is is case use
pme_poll.

I don't think this belongs in the PME service driver. This is a
platform-specific hardware/firmware bug, and putting a workaround in the
generic pcie_pme_runtime_resume() path means every Root Port with native PME
pays for it, including the 10x read/clear/udelay loop under spin_lock_irq(),
and the remove path has to change to deal with runtime resume racing with
teardown.

Could you instead make this a PCI quirk for the affected Root Port(s), using
DECLARE_PCI_FIXUP_RESUME() (or _RESUME_EARLY)? Both are called from
pci_pm_runtime_resume() as well as on system resume, so it covers your case.

- Krishna Chaitanya.
> Link: https://github.com/NVIDIA/open-gpu-kernel-modules/issues/905
> Cc: stable@vger.kernel.org
> Signed-off-by: Ryan Brue <ryanbrue.dev@gmail.com>
> ---
> This replaces the broken-GPE quirk I sent as v4 [1]. The GPE isn't really
> broken: it fires because the GPU's Root Port still has PME Status set from
> when it was powered up. Clearing that fixes the problem without a list of
> laptop models.
>
> I don't know why powering up the port sets PME Status.
>
> Tested on a Legion 16APH8 (RTX 4060 Mobile, Nvidia's open driver), on
> v7.4-rc7:
> - The GPU stays in D3cold after being woken, including after suspending
>   (s2idle) three times while it was in D3cold.
> - Plugging in an HDMI monitor while the GPU is in D3cold wakes it, and it
>   goes back to D3cold after unplugging. One unplug wasn't detected until I
>   replugged the monitor, but I've also seen that without this patch.
> - Skipping the new callback on the same kernel brings the problem back, and
>   enabling it again stops it.
> - Clearing PME Status only once isn't enough if another PME is pending. The
>   status is set again without an interrupt, and the port keeps waking up.
>
> The other models from v4 haven't been tested with this patch yet. It needs
> native PME, which I've only confirmed on the 16APH8.
>
> Only PMEs that the port reports as its own are cleared. In case one was
> sent on behalf of a conventional PCI device, the devices below the port are
> then checked, as the work item would have done. That takes pci_bus_sem
> inside a runtime resume, which resuming from D3cold already does in
> pci_bridge_wait_for_secondary_bus() and pci_resume_bus(). It only happens
> when a PME was cleared.
>
> The investigation and patch were done with the help of an LLM.
>
> I would appreciate testing from anyone with a Legion laptop experiencing
> this issue as well. Send me Tested-bys if working, otherwise let me know.
>
> [1] https://patch.msgid.link/20261110-broken-gpe-legion-v4-1-c672bb1c4d91@gmail.com
> ---
> Changes in v2:
> - Clear PME Status directly instead of queueing the work item, which also
>   avoids the suspend and pme_poll issues found by Sashiko (Priyank)
> - Check conventional PCI devices below the port after clearing (Priyank)
> - Link to v1: https://patch.msgid.link/20261217-clear-root-pme-d3cold-v1-1-c3f824b84340@gmail.com
> ---
>  drivers/pci/pcie/pme.c | 54 ++++++++++++++++++++++++++++++++++++++++++++++++++
>  1 file changed, 54 insertions(+)
>
> diff --git a/drivers/pci/pcie/pme.c b/drivers/pci/pcie/pme.c
> index 4996cc4789f3..0ddcfae2ecc6 100644
> --- a/drivers/pci/pcie/pme.c
> +++ b/drivers/pci/pcie/pme.c
> @@ -10,6 +10,7 @@
>  #define dev_fmt(fmt) "PME: " fmt
>  
>  #include <linux/bitfield.h>
> +#include <linux/delay.h>
>  #include <linux/pci.h>
>  #include <linux/kernel.h>
>  #include <linux/errno.h>
> @@ -439,6 +440,52 @@ static int pcie_pme_resume(struct pcie_device *srv)
>  	return 0;
>  }
>  
> +/**
> + * pcie_pme_runtime_resume - Runtime resume PCIe PME service device.
> + * @srv: PCIe service device to resume.
> + *
> + * Some root ports report a PME from themselves when powered up from D3cold,
> + * without raising an interrupt.  Clear it, or it wakes the port again on the
> + * next runtime suspend.
> + */
> +static int pcie_pme_runtime_resume(struct pcie_device *srv)
> +{
> +	struct pcie_pme_service_data *data = get_service_data(srv);
> +	struct pci_dev *port = srv->port;
> +	bool cleared = false;
> +	u32 rtsta;
> +	int i;
> +
> +	/* The service is being removed. */
> +	if (!data)
> +		return 0;
> +
> +	spin_lock_irq(&data->lock);
> +
> +	/* If there are other pending PMEs, the status will be set again. */
> +	for (i = 0; i < 10; i++) {
> +		pcie_capability_read_dword(port, PCI_EXP_RTSTA, &rtsta);
> +		if (PCI_POSSIBLE_ERROR(rtsta) || !(rtsta & PCI_EXP_RTSTA_PME) ||
> +		    FIELD_GET(PCI_EXP_RTSTA_PME_RQ_ID, rtsta) != pci_dev_id(port))
> +			break;
> +
> +		pcie_clear_root_pme_status(port);
> +		cleared = true;
> +		udelay(1);
> +	}
> +
> +	spin_unlock_irq(&data->lock);
> +
> +	/* It may have been on behalf of a conventional PCI device below. */
> +	if (cleared && port->subordinate) {
> +		down_read(&pci_bus_sem);
> +		pcie_pme_walk_bus(port->subordinate);
> +		up_read(&pci_bus_sem);
> +	}
> +
> +	return 0;
> +}
> +
>  /**
>   * pcie_pme_remove - Prepare PCIe PME service device for removal.
>   * @srv: PCIe service device to remove.
> @@ -447,10 +494,16 @@ static void pcie_pme_remove(struct pcie_device *srv)
>  {
>  	struct pcie_pme_service_data *data = get_service_data(srv);
>  
> +	/* Keep pcie_pme_runtime_resume() from running until data is cleared. */
> +	pm_runtime_get_sync(&srv->port->dev);
> +
>  	pcie_pme_disable_interrupt(srv->port, data);
>  	free_irq(srv->irq, srv);
>  	cancel_work_sync(&data->work);
> +	set_service_data(srv, NULL);
>  	kfree(data);
> +
> +	pm_runtime_put(&srv->port->dev);
>  }
>  
>  static struct pcie_port_service_driver pcie_pme_driver = {
> @@ -461,6 +514,7 @@ static struct pcie_port_service_driver pcie_pme_driver = {
>  	.probe		= pcie_pme_probe,
>  	.suspend	= pcie_pme_suspend,
>  	.resume		= pcie_pme_resume,
> +	.runtime_resume	= pcie_pme_runtime_resume,
>  	.remove		= pcie_pme_remove,
>  };
>  
>
> ---
> base-commit: 0c2bc7e77f8a46125d6da37a048612fe7dd4be24
> change-id: 20261216-clear-root-pme-d3cold-cf89b0c5e563
>
> Best regards,

