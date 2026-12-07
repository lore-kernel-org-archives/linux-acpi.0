Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796649278;
	b=dPvfBvDqktH9dbjE3IcPidJu/wR7iypWwuqPlkY6/oQHOjZTrGRPR2e3wi9aOFxpz9F/
	 PdbvJIMcxg28MJZcyIow37v6BLwZb38kpuAylnlKzmbr/xSytVCbQJI/fAJ3ujkR1p5/9
	 2WCLwCfbjEjTVYgNH1ljDBwBKh4v/iwWvVrBJ9ZsHs+/Sm7YggogINePpJLpkuW103BSV
	 Q5UFodZsRPW2NFDPtp2m5NSB8SEI3ya+PxUd0UdLZCe2uzdvBCVnLv5CnE3SSd/FXyePM
	 xXBKvLbeL1EUpAJjMAGcJb8UwedtOuPAS+X76worGcawDlInalu8F2S/uYilphfv6xQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796649278;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:Reply-To:From:Date:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=8Hhp8WYe3XLDsM7qk6j0KbNAKCZ3oAz8fIT0Ii6Fr4E=;
	b=yiR/OjeJecQSj619SAIE4m69TFz5LcH0F71KjqZDr2dO0OA1cUi+xNvKgRmGKg7frRJg
	 sPLzqqYkCmbMOXqX6Ccz1exEgt2ah/6TfgFIAgVlKbREcV8CudAfgzCA1b/GRQ4XxqRIy
	 oSB69Cs8UFHgTB3Y2UNXup9dD0dqn7JMP3LZxbvbpskkNQQSYSJyTxAZVCteK2YZpZkGf
	 gZwHOtIeeRQOdQGTac50zoKXBfdQzS4F57UCrH6zxjZtFyGtBlRar+0+i0JS1L20DZCPG
	 jKJBd9o2TOjLmmJh7+2blfdSKFxfdApvt6flbacE32hJsXjWkzcZAkpLwrj04h1p/tA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="CrUhoV/7";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="I9md/9hE";
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5B3DA606A322
	for <linux-acpi@vger.kernel.org>; Mon,  7 Dec 2026 13:14:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5B3DA606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=CrUhoV/7;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=I9md/9hE
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7AQ48I2876572
	for <linux-acpi@vger.kernel.org>; Mon, 7 Dec 2026 13:14:37 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:reply-to:subject:to; s=
	qcppdkim1; bh=8Hhp8WYe3XLDsM7qk6j0KbNAKCZ3oAz8fIT0Ii6Fr4E=; b=Cr
	UhoV/7BT5y40jv+lpkD6P03SuwlDW7X0hye6rEQL+OPBmA8n8A+qL3Tzi/GWKWQS
	tjTVSUIG/5FLxfX85+1ewRCmsJXMyXpbEk8q5ZLqYFUPgu7tFSQYfGb41vVH4BQD
	SgLQAtheLFIGYPVlh3wOLsE2VMnmfL4gdjyJkbhqoUpDTjta9+qjiiwQKNjpYSfY
	NiVD1nhEmT1asgAgug0FO4+CXZPr6VSYyy9A/qeg9yqRWgADLGVqLWtsDDvMsetX
	rMHoe1LgXCMqfWtuAxWt5ya49Kj04tmOVAPYDCzrf8cCu+86bH7EPUQDnDovR5Wk
	gIo2LrulFwhBYVzU3RtA==
Received: from mail-yx1-f69.google.com (mail-yx1-f69.google.com [74.125.224.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jdtau8u77-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-acpi@vger.kernel.org>; Mon, 07 Dec 2026 13:14:37 +0000 (GMT)
Received: by mail-yx1-f69.google.com with SMTP id 956f58d0204a3-6768601940bso6846174d50.1
        for <linux-acpi@vger.kernel.org>; Mon, 07 Dec 2026 05:14:37 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796649276; cv=none;
        d=google.com; s=arc-20260327;
        b=bKXfZfAoqTgENQFY/RpXYcF4EUflXmZpp7jcJQktwO8x+MMIBZBBEfPcMXuNQjn2pT
         NWqlrCyq3ewVHfIwvNwQ1KxxMKDxUomI3jfkH9gYI5Q8kWaKwhQzgR14+EyHGv56WEmm
         mg92FuRYIJMHeq8uWjkrwSUvRE3kT5rETTUyJxXkGGG3QI6G9mLdKVAoYX0YXyLzWbFZ
         10dOFHn9MPmZYHw8I0lPhexw3Wvr0Qyw8pVjK1XvmfygHYd5ONR454lS01fMyvO9tPGL
         551Vw0TsW323cOQGy6MspP0tgt2ju6WvhaQMGRlsjHHVLgQIsgl5xrrcUZ7JQMdrV9sQ
         wQvQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :reply-to:in-reply-to:references:mime-version:dkim-signature;
        bh=8Hhp8WYe3XLDsM7qk6j0KbNAKCZ3oAz8fIT0Ii6Fr4E=;
        fh=HoCsdi2HZFr4XhC9Sj7z0DJ0oAc8hAsf4n4jAZhkzpM=;
        b=XnrXbdZPr+ysfkJh70aCW1/99kD5VsA92LMkrCpMyEuUap8sOtSDqwXHQN3S2+Q0XX
         zIzdLza0Z6GwF8JLXG5ZLcVaUq6Uh9uHAvsvoaARfVjMZFyaQusBfEb+tXnnOdaPURE5
         nBd+PYZrPmikSIjlYJfgmMY7lOztJxfOsjypbmVfC08tNBPsTx2VB1Aa6W5EhHNGupzg
         49OAsYXcuihFXVqzkk7E0YMMU2fI13GIBUyla8n1xBbQAGcu8N8VGvrI2aJhzPJIgfdB
         YBLd/quXWCerJvBVlS7VfbE2Sc4cDSZxfqEGnnAthAQDtUAa13ry44yy6PyGpuxozXOQ
         3ZXQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796649276; x=1797254076; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:reply-to:in-reply-to:references:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=8Hhp8WYe3XLDsM7qk6j0KbNAKCZ3oAz8fIT0Ii6Fr4E=;
        b=I9md/9hEIA+Vz6tzJ7RKgq68cXzl7ql3zD4iW+djjDPNjRxkmsInCdAQ92hfzsisKG
         3Il3JzXrMTqQlbmSaFBUEri/MEvrtMNl+85wJzjz82fqI7tdLGi2xarQLCs8+ONoMeSo
         ruBdWUIQ2fE/Z7+Vnw6KHTvJLGfwwrKdABe8bOWCvSRB2TAr4/yKX0SNBmiyCEtMymN9
         17Gtja5ZfkBeD9yvr+SSHx1tqLkUU8WIY+MOBBogjL0EYBtUmw/F85O0Wy4ZcVo0//Mj
         FUU6GyViZN7ZpywF1epg9EcJYU62+ullp99h/dRz3j8CKvcVhEDjOFAY36zUKAC5/eZh
         CyxQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796649276; x=1797254076;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:reply-to:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8Hhp8WYe3XLDsM7qk6j0KbNAKCZ3oAz8fIT0Ii6Fr4E=;
        b=qrteyw0uoziNJ3pHmKXddX17YMOIHzNEdA6S4n/gU7+bKpJvGA/u1XxV9KASu2JqGN
         dHfQxAWbW4RQlkH+mHJcVUbJxBYXPhwDngNLlAIk8RhMjDvKRYibTOd29izB6PlfqALY
         j5OldssWbqNDMeUdzhnWSaBxN8OAAVW5V+DWDLN+FPMGs7U6c+JpFKHi2BdKR5cRGPso
         0meabqwm3UHujBQGWCfPd9PHj2Dm9Gf4bHGHrQnjT66NrzpwbyxE2aO7ZjgT2WoO5V/M
         oDwxSatVW8T1FkXOMFmrCWmqxroWwGBHYRDuz504UnIYLffKCTJNwwhZtT7FNwyrh7/Y
         n+6Q==
X-Forwarded-Encrypted: i=1; AL+hErG4bo2rW8UYIV5jBedliidWjIV4McxStxXcBr5zsmZHxceps9CdxgSqGFE6y7W92EmJygO/gcqjTvHC@vger.kernel.org
X-Gm-Message-State: AB4q+uFoscETMeGNs/1l4Z6n4wYf7WmpQaAYUK4JZ2K94UdxXLMgD7xB
	y0A7icJANlNoZ+l4mIokXRrqxSfVZh22HYstUnWA6l9GElEgqs8mA1cWzHuJQf2/e82oA9ITv9T
	lu5aEJ8fws1cr3vaHHL4fcWBiMaWUiJc3KSxwBvRnIBpODzsy+VRLLDCulSy7HBThpsHBi/jFN3
	bpuR+Iq8YPEX6J6EbVFf4Pj4WFFLLTiugj6hU1O3Y=
X-Gm-Gg: AZFdTZfd3Pn9qjoeSWxQgMOJsF3/s7aQg6in+FP3fRvA7eQHb4cae9M9jkoT1CXiHJ9
	VCkmEV8qUp8KEotlUhuTzU6vda3h0jepayYyRS+Yr+cLGTppO2KbEVm4Hcz/MmMelyWslKIOzmL
	hAY5eoBfIU6qVe4dE/VHz5uyGWLWlUqlYyEnV2AmrSxnzFB1HJQYUTKj0HZ7w=
X-Received: by 2002:a05:690e:b83:b0:67d:b193:78c with SMTP id 956f58d0204a3-67ece01964bmr6493584d50.36.1796649275740;
        Mon, 07 Dec 2026 05:14:35 -0800 (PST)
X-Received: by 2002:a05:690e:b83:b0:67d:b193:78c with SMTP id
 956f58d0204a3-67ece01964bmr6493568d50.36.1796649275274; Mon, 07 Dec 2026
 05:14:35 -0800 (PST)
X-Mailing-List: linux-acpi@vger.kernel.org
List-Id: <linux-acpi.vger.kernel.org>
List-Post: <mailto:linux-acpi@vger.kernel.org>
List-Help: <mailto:linux-acpi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-acpi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-acpi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-acpi+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20260813154600.58861-1-pengpeng@iscas.ac.cn> <20260813154857.62247-1-pengpeng@iscas.ac.cn>
In-Reply-To: <20260813154857.62247-1-pengpeng@iscas.ac.cn>
Reply-To: sunilvl@oss.qualcomm.com
From: Sunil V L <sunilvl@oss.qualcomm.com>
Date: Mon, 7 Dec 2026 18:44:24 +0530
X-Gm-Features: Aa3M54pjg0gPwHdklypbu1XRyOo3huc9HndB2b8_AKSPrZH3ZtSoYh9iYPNcGcE
Message-ID: <CAB19ukGxmggfH3EKqX7_GxfAOY+m49uST4BZN0T9skzLcAxkXw@mail.gmail.com>
Subject: Re: [PATCH v2 1/3] ACPI: RHCT: validate table and node extents before traversal
To: Pengpeng Hou <pengpeng@iscas.ac.cn>
Cc: Sunil V L <sunilvl@ventanamicro.com>,
        "Rafael J. Wysocki" <rafael@kernel.org>, Len Brown <lenb@kernel.org>,
        Paul Walmsley <pjw@kernel.org>, Palmer Dabbelt <palmer@dabbelt.com>,
        Albert Ou <aou@eecs.berkeley.edu>, Alexandre Ghiti <alex@ghiti.fr>,
        linux-acpi@vger.kernel.org, linux-riscv@lists.infradead.org,
        linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDA0MiBTYWx0ZWRfX6Oye3d7Q+tSg
 HscoQB1TEhlUPJTTTJjY8Ruxpw8IyTj3AlywwAzmDSNgxRmTA1AL0ho2vEMRybiBW06SEGjxjp0
 sdSHbMK95/ei/mf9lbGlGuKHZvfSRDo=
X-Proofpoint-ORIG-GUID: osktFNnaxdwf6t7veWoV8i8ZYHhsa_wk
X-Proofpoint-GUID: osktFNnaxdwf6t7veWoV8i8ZYHhsa_wk
X-Authority-Analysis: v=2.4 cv=HtbjiETS c=1 sm=1 tr=0 ts=6b16b13d cx=c_pps
 a=J+5FMm3BkXb42VdG8aMU9w==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=yx91gb_oNiZeI1HMLzn7:22 a=EUspDBNiAAAA:8 a=vsbytlSsZFwIdTNJ2t0A:9
 a=QEXdDO2ut3YA:10 a=Epx66wHExT0cjJnnR-oj:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDA0MiBTYWx0ZWRfX7lauBexZMcwb
 IMcLfzIAoeTn3pI1gisqxO5saWDk+5w6UjGy5/z5y4z2RwYiBwYw2lnsu8s82aOV3qE2M+cOJw1
 7MmunEGAFIloNQwFmzqpiqXgpBZcNRqr4WpysTo5wWrru5vGc3jH6p7ixXvLWZNRHD2Vic0fIlt
 Qy2lPSHRAxhg8UFIBjU1T40g2Q+vtmgn5b7wGa1+rQyGF/j0zWOh4Mc8C8TZq58mFZ07X+bqQLh
 tQ7R5QaNDrnla3q+Hl3DwidhUQPiZGrmWeSouZhx35FuOcHsKqMpypcroYXWfLUctVji+L1R16w
 h3/WMw40RT3lWOHmwA7YZ7oQG7weU/wp+jRyCJOtE4ww5o1q6x/7fU0j+f/QS31ZIDWi3vJ0RYM
 uozvXrBiXmxoK2P5jP55mAbeFtCqa5VqPLRnwYV/ZQkh6sPx6jhcAJhlQVI9r+PVKhpHFeAzM8Z
 Im67dQgkWKBayjThqTw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_03,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 clxscore=1015 impostorscore=0 suspectscore=0 lowpriorityscore=0
 priorityscore=1501 bulkscore=0 spamscore=0 phishscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612070042

On Thu, Aug 13, 2026 at 9:42=E2=80=AFPM Pengpeng Hou <pengpeng@iscas.ac.cn>=
 wrote:
>
> RHCT consumers construct the first node from firmware node_offset and
> advance using each node length.  A bad offset, truncated header, or zero =
or
> oversized length can make traversal leave the table or fail to progress.
>
> Validate the root node area before constructing a pointer.  Iterate at mo=
st
> node_count entries and require every complete node to remain within the
> table.
>
> Fixes: e6b9d8eddb17 ("drivers/acpi: RISC-V: Add RHCT related code")
> Fixes: 9ca87564190c ("RISC-V: ACPI: RHCT: Add function to get CBO block s=
izes")
> Assisted-by: Codex:gpt-5
> Signed-off-by: Pengpeng Hou <pengpeng@iscas.ac.cn>
> ---
>  drivers/acpi/riscv/rhct.c | 100 ++++++++++++++++++++++++++++++--------
>  1 file changed, 81 insertions(+), 19 deletions(-)
>
> diff --git a/drivers/acpi/riscv/rhct.c b/drivers/acpi/riscv/rhct.c
> index 8f3f38c64a88..01d6e39c0c5a 100644
> --- a/drivers/acpi/riscv/rhct.c
> +++ b/drivers/acpi/riscv/rhct.c
> @@ -10,6 +10,44 @@
>  #include <linux/acpi.h>
>  #include <linux/bits.h>
>
> +static bool rhct_table_valid(struct acpi_table_rhct *rhct)
> +{
> +       size_t node_bytes;
> +
> +       if (!rhct || rhct->header.length < sizeof(*rhct))
> +               return false;
> +
> +       if (!rhct->node_count)
> +               return true;
> +
> +       if (rhct->node_offset < sizeof(*rhct) ||
> +           rhct->node_offset > rhct->header.length -
> +                                sizeof(struct acpi_rhct_node_header))
> +               return false;
> +
> +       node_bytes =3D rhct->header.length - rhct->node_offset;
> +       return rhct->node_count <=3D
> +               node_bytes / sizeof(struct acpi_rhct_node_header);
> +}
> +
> +static bool rhct_node_valid(struct acpi_rhct_node_header *node,
> +                           struct acpi_rhct_node_header *end)
> +{
> +       size_t remaining;
> +
> +       if ((u8 *)node >=3D (u8 *)end)
> +               return false;
> +
> +       remaining =3D (u8 *)end - (u8 *)node;
> +       if (remaining < sizeof(*node) || node->length < sizeof(*node) ||
> +           node->length > remaining) {
> +               pr_err(FW_BUG "Invalid RHCT node length\n");
> +               return false;
> +       }
> +
> +       return true;
> +}
> +
>  static struct acpi_table_rhct *acpi_get_rhct(void)
>  {
>         static struct acpi_table_header *rhct;
> @@ -45,6 +83,7 @@ int acpi_get_riscv_isa(struct acpi_table_header *table,=
 unsigned int cpu, const
>         struct acpi_table_rhct *rhct;
>         u32 *hart_info_node_offset;
>         u32 acpi_cpu_id;
> +       unsigned int i;
>         int ret;
>
>         BUG_ON(acpi_disabled);
> @@ -61,28 +100,39 @@ int acpi_get_riscv_isa(struct acpi_table_header *tab=
le, unsigned int cpu, const
>                 rhct =3D (struct acpi_table_rhct *)table;
>         }
>
> -       end =3D ACPI_ADD_PTR(struct acpi_rhct_node_header, rhct, rhct->he=
ader.length);
> +       if (!rhct_table_valid(rhct))
> +               return -EINVAL;
> +       if (!rhct->node_count)
> +               return -ENOENT;
> +
> +       node =3D ACPI_ADD_PTR(struct acpi_rhct_node_header, rhct,
> +                           rhct->node_offset);
> +       end =3D ACPI_ADD_PTR(struct acpi_rhct_node_header, rhct,
> +                          rhct->header.length);
> +
>
NIT: These can be folded in a single line. Same comment in other
similar place as well.

Otherwise, LGTM.

Reviewed-by: Sunil V L <sunilvl@oss.qualcomm.com>
