Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796623754;
	b=FCXuTBh7NKFiZJ32l9u/p2mAsePQyhKp/avDgncvE4YPTEAfP0jOSCIJ93O8tTbAwoPP
	 spaoDMFTj9bbnVIIVEECwu2ACrJ19DrRLdPIoBj+E5L8aY2AAMx26R5gj6+FqtfOXrmgn
	 Bm4RLvSV70MEbJFIyEPaoabfMUsz7wY5ttE6QQf5UctTYAbNlEKVu54ujyV0so3BUkMDY
	 XqCxy7W42nACulbBKcT/gse9wfZuNTUjuBtIu1gukA4Xm64tWZNcNIeLdCj2oLXEMRv2/
	 UVGDsjQEqZmRZIfrwIvQaKZlXY3dV9HUncqn70oUtDWi3vjNbRYD69fE8xSK3ow2prA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796623754;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:Reply-To:From:Date:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=+HMkd+/eJoNr1eGFUN8QMtF4NkrXYPxTKAUwokzFQqI=;
	b=2/SfuR3dXbzIx9DYcC+AYX9g3WoVFtYw9PAHhvvlNZLz5hhXtiXBBZz/UBt4yZ4AgglS
	 nmD+8NTSdKMmESgVf6kCA9Nki4Mpp8f9n4nbNbjs0UuguCY3Jo2BdZxX+IBbmrwxFfi02
	 JNy7f6/Kqdb7zxDqmt58NayfbQBZgHV/SQVxSwc5neImR3168THVRdtlpmdkE/j1YhS65
	 7uCD7JazzorJeaLRaK6l3nFYrPcxMNdvSG99+c0ZtiyALaCUTdPnKTFiBW/cJ13U7VKNY
	 N65oy3S7/nBPdyaLEhhMaRayGv5kcwwKDB0kOQeIOgGXnY22zFD7N1O+a9N2PH0fRgg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=GgYESpVg;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=G4I2Ikg5;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3838D606A698
	for <linux-acpi@vger.kernel.org>; Mon,  7 Dec 2026 06:09:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3838D606A698
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=GgYESpVg;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=G4I2Ikg5
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B746Tmt3297310
	for <linux-acpi@vger.kernel.org>; Mon, 7 Dec 2026 06:09:13 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:reply-to:subject:to; s=
	qcppdkim1; bh=+HMkd+/eJoNr1eGFUN8QMtF4NkrXYPxTKAUwokzFQqI=; b=Gg
	YESpVgxnmgPXW0wzvsPb1YF5FbWrSSn5/9qx/xaJm3wLsdrDxx5uGA8MnnrB/tUh
	8Xy2iTXvWjgkXLPhG5FybBZuBb+6UHBIy2b6wrZdgVdedIbwmvkwWsQKrxKRCQsU
	1xOKFGzon0Ou5q19tIvwxgdnyynR5/IfBn8QDgFsM6QqFJrMyPw79o1R/EHZKUJf
	D/zoZhaQEtUz78ADF6vdXSQAtte1TdvG5M5I9Tahhjtgv3g+bqj2wwtjfuUP/VcJ
	mzRoBs/TjGrUts6t1+NeT+qn7w8xypCffoPfM9MEmRpwshs7B1blHYt4weKpa/Gn
	8+ANqKCDbMpKBu+sqF1g==
Received: from mail-yx1-f71.google.com (mail-yx1-f71.google.com [74.125.224.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jcbmwwvs7-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-acpi@vger.kernel.org>; Mon, 07 Dec 2026 06:09:12 +0000 (GMT)
Received: by mail-yx1-f71.google.com with SMTP id 956f58d0204a3-67bec5d62ebso4898793d50.1
        for <linux-acpi@vger.kernel.org>; Sun, 06 Dec 2026 22:09:12 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796623752; cv=none;
        d=google.com; s=arc-20260327;
        b=Bumm7e/tGk7izHdFfiLc9Cii9SaILnvQLN+Q2CRLNWnXMNcTu0Cm0PI6rtu+A3VNJa
         AIrWiQiNNbdj0OwhdNb4/jhkNm6jVwVtKohxppgLvDIU1F71kROnl6SkjMr2m5V/v5Lx
         vW3nsuyi96CIL16+DCXi+l6HZYGcsVWn4LmpsDODQsZGytL60pQOPss2FMz1Oq1hlHL2
         CHXDRRwCIkNv6AhsRmFkrZpSMZl15Ih6s5+EWUlEfPTs+gHWEgPmpKL95gEwNLXSkBf2
         p3MY0K+j9oEFwv/hYypxl/k+CWJECxrhYVeNrLqShDAkJFbvqJNEN4DbdAgq3FpTBFXp
         m85A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :reply-to:in-reply-to:references:mime-version:dkim-signature;
        bh=+HMkd+/eJoNr1eGFUN8QMtF4NkrXYPxTKAUwokzFQqI=;
        fh=aTyzq3aSao9GaDHi0hNCYerfOHttJzkILQ4Is34HnXs=;
        b=AQ7lis1tA8giQGSkB8wvY8/5wgWrci+kEAoizEjdzxTdtU9SnTDpe2k3GnZbbelkEL
         eBMcacF+OG5iIfgQF43R+Etrv0nA3WX0/Zqfm/vmuUHIlbLRUjRuUuHWQpHXfust9IcW
         7QfeOBEs0I0YAZSPdlNfyiEtYKsHKcSbXn3aO7MQRdmJBSirkhgpvl0HTz4i3p4Jbtyl
         N0I97sathzdX87J3O5sLJZ8VfJdTisrBR6Z5ZHTvWDn7ODkRKsakTpN/g28CKw5EfrtM
         g34xxNJ7AA75CZEflRnY4FCLC/NrL01HqMmYm9tltd36mVlE0FwTy/Jgt40G18ZBxGtO
         i6qg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796623752; x=1797228552; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:reply-to:in-reply-to:references:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=+HMkd+/eJoNr1eGFUN8QMtF4NkrXYPxTKAUwokzFQqI=;
        b=G4I2Ikg5da+5jC6tCzH1gwj1NBgL3CA+VPOxYhr6T25IcWunNeAEaKCwB/kLf+7euz
         sKUz8Fdz0fzXD161Y4nmxoWaCN2Oj7De9NkfPfG/tbP1aZ7eFUZu6RIPwWkvKUvMexUC
         VOAdrOlQnypvszu+bDP8rex4RM+JJGx8z6j+iGxcxqrIaIIlGUIrTdBz4hSYZS5KdYRK
         UBqUH/w6yAAJjmEeH98Gvnio+4SRJJijcoSSyaFHFAWZG5mXQ24F7yG+OYBWWm5rpKlP
         H2ZmuEZYYaoQl+TnAjX3MSJ4gzHvjToCKz5Nwi0+z4+ziqXacodrgjFus4ypH6tsrwqf
         MVew==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796623752; x=1797228552;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:reply-to:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+HMkd+/eJoNr1eGFUN8QMtF4NkrXYPxTKAUwokzFQqI=;
        b=sghdtz47tisf3UhyYpwke7gnvmLb8zsXCOvh7KdS9NNLIHM/LdxtdHmOpN9twAxinV
         DPVqthSJgnXi98dn7JW5HjuSArX52AOcmDKY5zYYl3/7hCpoLxyTZqLxiZ3sb3q+tJwC
         Mj5kyi32SNqvZQWXTzkyhdusvxKsxwep8zhmqRW7AGL9ySPZ9xe8+6jncAytFuY8sCr2
         tLRSCECG0ftuVOfk1N4jowJFSVEUVZuZKRluNZa61mVTuFJtIyDjIBdsdKqTYUTiS3nD
         GQDs9R/KztzkC9mKnhZfsFe7Je4d3NVQoU2oll+SnZotcvrI2Pq8WOIne8vvznKo8HXr
         hCHQ==
X-Forwarded-Encrypted: i=1; AL+hErETxfjf7x5/6WjYI4W+4aIHHFiB+GdPTD8LX+KkXcHQpDoDRPR3P9M238SLwpOrIPskwTI3hdZUUhx9@vger.kernel.org
X-Gm-Message-State: AB4q+uFpLwPuJ/cHyBFlBzU6fec3KKQJgVZ48E4rMSCBmDnhtmmtjpir
	v9L9wqbLcfDpCwZzydLtMurViGo1kkISx9ry1KqDepiTTqkLMuJnlvGHSqHr7nnaGPp1lNl4Brp
	Xlh3vWGNkzSp5fN+zS5Z5AYuyEIBj/LoKSL2MsUfp/eAGP+x2Gctu5x+CndGOLA1+5/5MohHhw2
	nmqteV6bQc509yOoYx/qYXLt8bqW9Us/UZb7XhzV0=
X-Gm-Gg: AZFdTZfcn45jPfkrDXydi0KMrsy6sED5Yp6cymPv6j9yeDzdbzp995L2BTH/+yFuzjN
	kMUxEiYQwj4T8mBVQnwqkIJ2o5OESLrqfIuFJlzCgKCQLkrgfkh//nwJypbXDv8hQQIqx7fjHHj
	T/8ie0SlWDLuhS1Xq7mad1PevjLHqAiwb+vgB/nm1FN62oX4LDll+db6xb3SA=
X-Received: by 2002:a05:690e:1699:b0:67d:b262:92fc with SMTP id 956f58d0204a3-67f6ec64506mr5226446d50.44.1796623752235;
        Sun, 06 Dec 2026 22:09:12 -0800 (PST)
X-Received: by 2002:a05:690e:1699:b0:67d:b262:92fc with SMTP id
 956f58d0204a3-67f6ec64506mr5226423d50.44.1796623751640; Sun, 06 Dec 2026
 22:09:11 -0800 (PST)
X-Mailing-List: linux-acpi@vger.kernel.org
List-Id: <linux-acpi.vger.kernel.org>
List-Post: <mailto:linux-acpi@vger.kernel.org>
List-Help: <mailto:linux-acpi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-acpi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-acpi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-acpi+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20260813153851.47947-1-pengpeng@iscas.ac.cn> <20260813154303.53923-1-pengpeng@iscas.ac.cn>
In-Reply-To: <20260813154303.53923-1-pengpeng@iscas.ac.cn>
Reply-To: sunilvl@oss.qualcomm.com
From: Sunil V L <sunilvl@oss.qualcomm.com>
Date: Mon, 7 Dec 2026 11:39:00 +0530
X-Gm-Features: Aa3M54qUaan6iZh163IrxvEGNJFpxfvkooSaZTfjTLgy8eie8fczWyyt5pWNxaA
Message-ID: <CAB19ukENj6HBPN5hueheS0CJt6X_ADBwzrgxXrWkdUvF+Q2B7A@mail.gmail.com>
Subject: Re: [PATCH v2 2/3] ACPI: RIMT: validate node payload and array extents
To: Pengpeng Hou <pengpeng@iscas.ac.cn>
Cc: Sunil V L <sunilvl@ventanamicro.com>,
        "Rafael J. Wysocki" <rafael@kernel.org>, Len Brown <lenb@kernel.org>,
        Paul Walmsley <pjw@kernel.org>, Palmer Dabbelt <palmer@dabbelt.com>,
        Albert Ou <aou@eecs.berkeley.edu>, Alexandre Ghiti <alex@ghiti.fr>,
        linux-acpi@vger.kernel.org, linux-riscv@lists.infradead.org,
        linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-GUID: tSDMTQqCcC9coY8MEuEhTlBdfgxx80GN
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDAxNCBTYWx0ZWRfXyWbip3tq3cBe
 4bLoK5HGrFb2mW4l1HSysvJtOUIDmL/CfldkRgyMIZ5JamQiBAU+UA/D8NnvJoYqKz8zLE4YIli
 jguuPGQF1cAfqU2f6xjNDwlb4pfXin8=
X-Authority-Analysis: v=2.4 cv=ToJzFzXh c=1 sm=1 tr=0 ts=6b164d88 cx=c_pps
 a=ngMg22mHWrP7m7pwYf9JkA==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=_glEPmIy2e8OvE2BGh3C:22 a=EUspDBNiAAAA:8 a=mgKlAT3nnOpl4Pz3Gq8A:9
 a=QEXdDO2ut3YA:10 a=yHXA93iunegOHmWoMUFd:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDAxNCBTYWx0ZWRfX4f7rB3yP1JKw
 ePwMoh+TIlRAPyNXCUFQkc2xv8zLSuTDOzV5P92oVjhjQBglL83ZWF5YqheuuNXavZqa4LQv/Jg
 +yzBaNec+sdBvJkCqGgu+Xe2Ck7a3IgRqKPVMCJCSkVaNKyB038lYFD2DKpm98xFMChDVZOT0Fe
 Rtt+3g9kbkkqrMgXPAAVqLphiW/olI9XsxlOauLWzvSV+D0zQOV17UZor6zmtE+y5g8YGzU7K0E
 JkYSvBsBwy1xz6vnrdp6Sa2+JH3FQnzOj/ZA86y47Nh9v1JR4I8bPqQ+0msWFLxZIdrpi3taqSZ
 HHeZ62gfuVz+/6SOxzbAYQ0NyGc6z7KVgy2w0TflXpaaWLFVARXKc9s4zq9UJ/vvIUAhikg43rn
 qh+q2/SlSvqROXw0139O6ylStZPB1t33cXFV4SaCFiIl/jIxeKK/CjtxZHs4YCuSxuPaUswD/3f
 13QzJuKonpknGnSVOxQ==
X-Proofpoint-ORIG-GUID: tSDMTQqCcC9coY8MEuEhTlBdfgxx80GN
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_01,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1011 phishscore=0 spamscore=0 suspectscore=0 impostorscore=0
 priorityscore=1501 adultscore=0 lowpriorityscore=0 malwarescore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612070014

On Thu, Aug 13, 2026 at 9:22=E2=80=AFPM Pengpeng Hou <pengpeng@iscas.ac.cn>=
 wrote:
>
> RIMT node lengths bound type-specific payloads, but the parser casts
> node_data and follows interrupt-wire and ID-mapping offsets without provi=
ng
> their extents.  Platform-device matching also treats the firmware name as
> an unbounded C string.
>
> Require each supported fixed payload and non-empty array to fit in its
> node, and require a platform device name to terminate before the mapping
> array or node end.
>
> Fixes: 8f7729552582 ("ACPI: RISC-V: Add support for RIMT")
> Assisted-by: Codex:gpt-5
> Signed-off-by: Pengpeng Hou <pengpeng@iscas.ac.cn>
> ---
>  drivers/acpi/riscv/rimt.c | 107 ++++++++++++++++++++++++++++++++++++++
>  1 file changed, 107 insertions(+)
>
> diff --git a/drivers/acpi/riscv/rimt.c b/drivers/acpi/riscv/rimt.c
> index 533e9aba6e97..e8075f79b552 100644
> --- a/drivers/acpi/riscv/rimt.c
> +++ b/drivers/acpi/riscv/rimt.c
> @@ -12,8 +12,10 @@
>  #include <linux/device/driver.h>
>  #include <linux/iommu.h>
>  #include <linux/list.h>
> +#include <linux/overflow.h>
>  #include <linux/pci.h>
>  #include <linux/platform_device.h>
> +#include <linux/string.h>
>  #include "init.h"
>
>  struct rimt_fwnode {
> @@ -70,6 +72,99 @@ static bool rimt_node_valid(struct acpi_rimt_node *nod=
e,
>         return true;
>  }
>
> +static bool rimt_node_has_data(struct acpi_rimt_node *node, size_t data_=
size)
> +{
> +       if (node->length < sizeof(*node) ||
> +           data_size > node->length - sizeof(*node)) {
> +               pr_err(FW_BUG "Truncated RIMT node type %u\n", node->type=
);
> +               return false;
> +       }
> +
> +       return true;
> +}
> +
> +static bool rimt_node_array_valid(struct acpi_rimt_node *node, u32 offse=
t,
> +                                 u32 count, size_t elem_size,
> +                                 size_t min_offset, const char *name)
> +{
> +       size_t bytes;
> +
> +       if (!count)
> +               return true;
> +
> +       if (offset < min_offset || offset > node->length ||
> +           check_mul_overflow(count, elem_size, &bytes) ||
> +           bytes > node->length - offset) {
> +               pr_err(FW_BUG "Invalid %s in RIMT node type %u\n", name,
> +                      node->type);
> +               return false;
> +       }
> +
> +       return true;
> +}
> +
> +static bool rimt_node_data_valid(struct acpi_rimt_node *node)
> +{
> +       size_t data_offset =3D sizeof(*node);
> +
> +       switch (node->type) {
> +       case ACPI_RIMT_NODE_TYPE_IOMMU: {
> +               struct acpi_rimt_iommu *iommu;
> +
> +               if (!rimt_node_has_data(node, sizeof(*iommu)))
> +                       return false;
> +
> +               iommu =3D (struct acpi_rimt_iommu *)node->node_data;
> +               return rimt_node_array_valid(node, iommu->interrupt_wire_=
offset,
> +                                            iommu->num_interrupt_wires,
> +                                            sizeof(struct acpi_rimt_iomm=
u_wire_gsi),
> +                                            data_offset + sizeof(*iommu)=
,
> +                                            "interrupt wire array");
> +       }
> +       case ACPI_RIMT_NODE_TYPE_PCIE_ROOT_COMPLEX: {
> +               struct acpi_rimt_pcie_rc *pci_rc;
> +
> +               if (!rimt_node_has_data(node, sizeof(*pci_rc)))
> +                       return false;
> +
> +               pci_rc =3D (struct acpi_rimt_pcie_rc *)node->node_data;
> +               return rimt_node_array_valid(node, pci_rc->id_mapping_off=
set,
> +                                            pci_rc->num_id_mappings,
> +                                            sizeof(struct acpi_rimt_id_m=
apping),
> +                                            data_offset + sizeof(*pci_rc=
),
> +                                            "ID mapping array");
> +       }
> +       case ACPI_RIMT_NODE_TYPE_PLAT_DEVICE: {
> +               struct acpi_rimt_platform_device *plat;
> +               size_t name_end;
> +
> +               if (!rimt_node_has_data(node, sizeof(*plat)))
> +                       return false;
> +
> +               plat =3D (struct acpi_rimt_platform_device *)node->node_d=
ata;
> +               if (!rimt_node_array_valid(node, plat->id_mapping_offset,
> +                                          plat->num_id_mappings,
> +                                          sizeof(struct acpi_rimt_id_map=
ping),
> +                                          data_offset + sizeof(*plat),
> +                                          "ID mapping array"))
> +                       return false;
> +
> +               name_end =3D plat->num_id_mappings ? plat->id_mapping_off=
set :
> +                                                    node->length;
> +               if (name_end <=3D data_offset + sizeof(*plat) ||
> +                   !memchr(plat->device_name, '\0',
> +                           name_end - data_offset - sizeof(*plat))) {
> +                       pr_err(FW_BUG "Invalid device name in RIMT node\n=
");
> +                       return false;
> +               }
> +
> +               return true;
> +       }
> +       default:
> +               return false;
> +       }
> +}
> +
>  /**
>   * rimt_set_fwnode() - Create rimt_fwnode and use it to register
>   *                    iommu data in the rimt_fwnode_list
> @@ -107,6 +202,9 @@ static acpi_status rimt_match_node_callback(struct ac=
pi_rimt_node *node,
>         acpi_status status =3D AE_NOT_FOUND;
>         struct device *dev =3D context;
>
> +       if (!rimt_node_data_valid(node))
> +               return status;
> +
>         if (node->type =3D=3D ACPI_RIMT_NODE_TYPE_IOMMU) {
>                 struct acpi_rimt_iommu *iommu_node =3D (struct acpi_rimt_=
iommu *)&node->node_data;
>
> @@ -285,6 +383,9 @@ static bool rimt_pcie_rc_supports_ats(struct acpi_rim=
t_node *node)
>  {
>         struct acpi_rimt_pcie_rc *pci_rc;
>
> +       if (!rimt_node_data_valid(node))
> +               return false;
> +
>         pci_rc =3D (struct acpi_rimt_pcie_rc *)node->node_data;
>         return pci_rc->flags & ACPI_RIMT_PCIE_ATS_SUPPORTED;
>  }
> @@ -340,6 +441,9 @@ static struct acpi_rimt_node *rimt_node_get_id(struct=
 acpi_rimt_node *node,
>         struct acpi_rimt_id_mapping *map;
>         struct acpi_rimt_node *parent;
>
> +       if (index < 0 || !rimt_node_data_valid(node))
> +               return NULL;
> +
>         if (node->type =3D=3D ACPI_RIMT_NODE_TYPE_PCIE_ROOT_COMPLEX) {
>                 pci_node =3D (struct acpi_rimt_pcie_rc *)&node->node_data=
;
>                 id_mapping_offset =3D pci_node->id_mapping_offset;
> @@ -391,6 +495,9 @@ static struct acpi_rimt_node *rimt_node_map_id(struct=
 acpi_rimt_node *node,
>                 int i, rc =3D 0;
>                 u32 map_id =3D id;
>
> +               if (!rimt_node_data_valid(node))
> +                       goto fail_map;
> +
>                 if (RIMT_TYPE_MASK(node->type) & type_mask) {
>                         if (id_out)
>                                 *id_out =3D id;
> --
>

LTGM,

Thanks!
Reviewed-by: Sunil V L <sunilvl@oss.qualcomm.com>
