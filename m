Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796624790;
	b=MUaMzd7ssQhZdXn864XXWDJg9yu/gdkmVJnBcRqfCeJ8KHuhLcJM0qpf0gQ3k07XpdHS
	 BcRFLRdUQguhK4H3ZMND+f5bU5XVykVgXUmoR8ZLTTJUr4nIBBnN/xDvZ4EJU+gcGrbbW
	 WwwsrbuhsRoCq5Bdr8udm2/RCrCt0GA79RK3aumqyxDiBZOELDbEnS+yLm+f6BgqFo4bL
	 t2cwpUlqU0BsJrGLh9AWKnArzDB1xauVQjLH8j0brXbJbX/OiRBXfB9G+f3klz/5fAXos
	 oxnaxOvAFzMlGXROcRryGXKjes9Dl67k7fJA4C7EhvMSywNwYmWb2rT0JrXedJ03cuA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796624790;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:Reply-To:From:Date:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=JjHs5hq6rZO/6nx894LgAupzJs5gxAylakPuqF7RMbk=;
	b=SNyrHqVFiBFSm0tloOWQxH93FDMnkO89A9mBoyI/vUmFLaGbXrFsPsavI94M1QvdD2Cw
	 nvYM5wbyixEwjvdiVfG4MokgkiOEZM2o0OA6s9w+WReAdGTHsiX1GyKiPhAhGINN7sJhB
	 Et1OsWpxjE3MoYoY20vF3XvFHxwotMilvFwPv2U3PCnmHlB93262oN+B66NvIiGkkJi99
	 1ZCDGIW8pqLsh/2EamchP/pvIfvVp0AN206maID1PvFPxUU6mey/v82Wtho1oEL6J/piU
	 MiozKCrAwAEMI4r17wo8bZ1oVYIUAwmR+SCYUnEovkawyr3d7vHh0peW/NGacVGm59A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="oEBw/E02";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=EipLMWHk;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BE3E1606A31D
	for <linux-acpi@vger.kernel.org>; Mon,  7 Dec 2026 06:26:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BE3E1606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=oEBw/E02;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=EipLMWHk
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B746HVR2916493
	for <linux-acpi@vger.kernel.org>; Mon, 7 Dec 2026 06:26:29 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:reply-to:subject:to; s=
	qcppdkim1; bh=JjHs5hq6rZO/6nx894LgAupzJs5gxAylakPuqF7RMbk=; b=oE
	Bw/E02ydq3FMxwe1rOAz+6TLj8GyC+/sUFMp7NRGBqe88XRC2/xqD0lZ4fLc74/L
	qQfCg2eTuaSJ4n+gxqxtNvmcMMGjJh0J0l2+hPf2r4qYEzwHA7EYHf5Vh7kL6DEi
	L2bBuVHQy4Y3cC7HnrRLUOvOwLhYAbQCxkI/TWJmXmMlA03UDKsa24K50NSb0Xuk
	cYwAqWxLVtxeCrn76nBpV5Y/ac32joa9LxWJeBCo6FORHBBZsYtiv4NnTlADOfmI
	aWqUWEL7bjhzO8jTCLI8a6BdarwWwIDleTR4u7lIRWAiTDl+RvQbeeA2k/u6hGcP
	JJh3hlVdHD20PcWzaCDg==
Received: from mail-yw1-f200.google.com (mail-yw1-f200.google.com [209.85.128.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jcbn4x3fd-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-acpi@vger.kernel.org>; Mon, 07 Dec 2026 06:26:28 +0000 (GMT)
Received: by mail-yw1-f200.google.com with SMTP id 00721157ae682-836caf085e0so41630517b3.1
        for <linux-acpi@vger.kernel.org>; Sun, 06 Dec 2026 22:26:28 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796624788; cv=none;
        d=google.com; s=arc-20260327;
        b=e52q2Xm3HrtnMb7nLQkLCzi4ponATmz3XSGjWZZ4ZjKk8vbPofijQ+PgyuSCVl3TJ6
         TTBxk0jy6EYyHFlifklqW7WB4783EmGfgVQ4FxN4fY6ChNek8VTbqieEzVHvM2ZgvGoh
         EPEnXB02M+bzzmNBSvW7SHDluXff7rU4RHggnyjThmO8+raCS3eb62ohQTWfvtGnV/ef
         cBBkEJeIsxdOwWjvRV/KnoGdGl+Eu1IEOPGkynyj1gacFeTU9xvsVQf7u8Ukg99Qj3N6
         8ide0XcQ8OZaUSYaeGECQ27dTejQMa69iyhldzmyYUHtDvsve2O8q75TOs3DHLwOxoIi
         a+uQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :reply-to:in-reply-to:references:mime-version:dkim-signature;
        bh=JjHs5hq6rZO/6nx894LgAupzJs5gxAylakPuqF7RMbk=;
        fh=YzJjiFsiK9OX3uNJq2hL2sITLC5uUIhTmnPOrbNblV4=;
        b=fEebsvY6DiOYsTb8YaLjcs2sUO7cWCRado2YYwWjLa6hqFFs06BOAYnW7tsjftABD6
         LsdPVdtbReraedpCXef/84YtIqdfY+Z2zbm0DbyCpBndxzbd6iyuIPNn+URBf1oUR9D1
         XxZimu3j+QLvAEP7wXPUdIBK4VoU8rYkGyRN9O0KVTiX8umDQkv2klTfERMYfbiRDM/S
         8puxQMwa9GgyGK+0ydG8MHTPY0debzN6OrTFZxdzMkgy6HuxjIP5uC5W1aBy2S8BUdcg
         ST2DpJBaFc7COddGzK47oCxF2wWJdZk3+dWPElulYPsmaij0toexQw0Br/kt77szeDSN
         nxwQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796624788; x=1797229588; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:reply-to:in-reply-to:references:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=JjHs5hq6rZO/6nx894LgAupzJs5gxAylakPuqF7RMbk=;
        b=EipLMWHkeL2RlFbQuzN82igGgP++hHy9Nd3gIEEngqgckz9ausXseQR2F5WanaZnLo
         C8ZTpgpq8Y/s+JWuOaJP3ffKR9fiNze3YWFQ18aKLm8Gkjk0JAKKWVAiBdUtr7LKFGC5
         eOrXEes8gxgT1ggHH0/Gs+5k/+/PNngF7yNdceh0Q4JKuYKZDDoCuYJiIKtZTUDErxzv
         OkNzARc0uRN50WTR1UoX9iPsenIDl/Rt/DHBEX9lRxbqqKsTuzEAsgpP3j7NZxwtpgr9
         M2fleJRqqdfyD94o6xmdcw5UOgbgOWGLUlwrNzML58W+sR+fNO73WypFRCmezcvqlnYL
         QndQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796624788; x=1797229588;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:reply-to:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=JjHs5hq6rZO/6nx894LgAupzJs5gxAylakPuqF7RMbk=;
        b=IFgPX7rI752yxysNaJd+w4TQlq2+uKbhhLHjs/yhICIFbGdCK3k0O5th4KcxDVO1Fr
         48BIxCsDjFW/j+uPsR12b9MGjUJPjGKhz++TmKN4bDIosY+22nmrNKCf+Ig9KijL4df7
         3HdvydOENP25AwAJvhF/k8XGYoElvDZ1ttYOAsFtkrPqNZUE/7vt21ikfjDmq6QY0akI
         zy/HGk0QzjQReAMZG/lYDFLAYea9TQX4g23nnwGTyVrxh6d+aW/WfugNrHasLyu9DN5U
         TAUgJCbOjyS+wkWcMTkLTI67R3IuQuTNoQ6xEdej2/cPmR5eYbkI351Srrd+Rqcjwwex
         X3+w==
X-Forwarded-Encrypted: i=1; AL+hErGhS+VD+dttX3OpO1EXLQwms/kmxMmjPfS761vrywoREHYQQhW9eiIPnnr4QDqy1eVRvQeTH2lc1BT7@vger.kernel.org
X-Gm-Message-State: AB4q+uH6m7k66XrwJpWsMNy8Y1UDbfmre2HU9hZypWFWluKgNLdUEYZt
	JrC0iH9YKd/B2BZwDlxkW4kFAEbdAGza60hO4iPkJ4R4FyajYk2Ah9gY680hIZSIRDj3wfdznTu
	KJa8ROeN5Y7HtuWRHK66MUNnck6KAVTjS7MQN6GN2G7Og/dPZx7u40GCayVsCBM76TnpMjqKcAZ
	YHBrIuG3nde6NExXxa7D+2GC1V2Ipz044B0YZqxqU=
X-Gm-Gg: AZFdTZdkfdoHbHNmv1AybzAyH+uHynbco94LBLY991gsJm2wy56t8Bvtqn4NaGR2TCr
	LGOo10yXnTkqanM4un4Ok1z/mB1Er78Vu6g57dq9Skh5BlmJoMKr1rZGTNdgQ5o1Qiyp4pUkZnm
	A4af1mPE3ILsIVjPfKXOKqmdgmmDZTrGbkvl4noWNmymY8APxwFkjawrw5Zx0=
X-Received: by 2002:a05:690e:4145:b0:67c:1ebe:3847 with SMTP id 956f58d0204a3-67f6a39971emr4575939d50.2.1796624788011;
        Sun, 06 Dec 2026 22:26:28 -0800 (PST)
X-Received: by 2002:a05:690e:4145:b0:67c:1ebe:3847 with SMTP id
 956f58d0204a3-67f6a39971emr4575924d50.2.1796624787616; Sun, 06 Dec 2026
 22:26:27 -0800 (PST)
X-Mailing-List: linux-acpi@vger.kernel.org
List-Id: <linux-acpi.vger.kernel.org>
List-Post: <mailto:linux-acpi@vger.kernel.org>
List-Help: <mailto:linux-acpi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-acpi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-acpi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-acpi+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20260813153851.47947-1-pengpeng@iscas.ac.cn> <20260813154432.57786-1-pengpeng@iscas.ac.cn>
In-Reply-To: <20260813154432.57786-1-pengpeng@iscas.ac.cn>
Reply-To: sunilvl@oss.qualcomm.com
From: Sunil V L <sunilvl@oss.qualcomm.com>
Date: Mon, 7 Dec 2026 11:56:14 +0530
X-Gm-Features: Aa3M54og5xlCzIgEZVpmNriMY1OmXNb9iS4XkFMIT41Qy2LgSgVg-zipeLPlR6E
Message-ID: <CAB19ukF5fEZ=rNjNaPfYxr+YnWag1ZjcUqiVeMZy=uibROJ-0Q@mail.gmail.com>
Subject: Re: [PATCH v2 3/3] ACPI: RIMT: validate mapping references and ID arithmetic
To: Pengpeng Hou <pengpeng@iscas.ac.cn>
Cc: Sunil V L <sunilvl@ventanamicro.com>,
        "Rafael J. Wysocki" <rafael@kernel.org>, Len Brown <lenb@kernel.org>,
        Paul Walmsley <pjw@kernel.org>, Palmer Dabbelt <palmer@dabbelt.com>,
        Albert Ou <aou@eecs.berkeley.edu>, Alexandre Ghiti <alex@ghiti.fr>,
        linux-acpi@vger.kernel.org, linux-riscv@lists.infradead.org,
        linux-kernel@vger.kernel.org, Gary Beihl <garybeihl@microsoft.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-ORIG-GUID: 60QCGCm3Ooeurg49GrGGRY77-Rxxc5eB
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDAxNSBTYWx0ZWRfXwgFxuu1/TNyR
 1rKeVkEXqsIj6rhrmYZrhiP2iKCh8wY5kuxUX2m/YO4oVTa8mRBGPfItBznQCekE4Ym5I1Sv/e0
 sJkHr2DMnKGNOJzVxG1d+2/TWhjgIio=
X-Authority-Analysis: v=2.4 cv=QvLLTlyd c=1 sm=1 tr=0 ts=6b165194 cx=c_pps
 a=NMvoxGxYzVyQPkMeJjVPKg==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=Um2Pa8k9VHT-vaBCBUpS:22 a=EUspDBNiAAAA:8 a=B6i81fCnFyIFOzgqoIMA:9
 a=QEXdDO2ut3YA:10 a=kLokIza1BN8a-hAJ3hfR:22
X-Proofpoint-GUID: 60QCGCm3Ooeurg49GrGGRY77-Rxxc5eB
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDAxNSBTYWx0ZWRfX5yuvaz6V167Y
 H6O+x+/yttzZ8G7pPzodpbM6fzFjM+YJB1V9pCwLbei800nxpSdn0QGxjwCdG2uAY2vIzhAiUgI
 ZwhN/ckcgASIsIege61hGGIiEdkzckOvf18GQ6xPTQoT4yOBb9n5/k+Sba+OfUiL2q+pK4vrTCk
 8JWpFF/270QW7MyIjyXe82/Tq6TReUuJxvw3E41mxNLcl1s0BrKEw64C4h8E3PiZbkF74sufrvd
 XC/6ualz/inD3AkJdLGDiOOcI0wYtwqcpYx9cLKQcYj4xAA3y3qoa1ioYYoBEcIcB7oo4cS4biC
 78OS2hFRLPRQlJpQS6XBydvqD1W2V4Dnh5+bbDmRvaMq0i3pX5x18dZnAsyGoY3QzaGvvmNyamG
 3CGM5ddd16FyBu9xNM+vFFewgwm3Y9cXUy0ehKhP3YYsNNlcfFF8cpxQclAUjmuQXDWY4i4FHur
 eeB2OgxVZIqeYdNBuTA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_01,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 bulkscore=0 lowpriorityscore=0 clxscore=1015 suspectscore=0
 phishscore=0 spamscore=0 impostorscore=0 priorityscore=1501 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612070015

On Thu, Aug 13, 2026 at 9:22=E2=80=AFPM Pengpeng Hou <pengpeng@iscas.ac.cn>=
 wrote:
>
> RIMT ID mappings contain a destination node offset, a source-ID count and
> a translated destination range.  The parser accepts offsets into the
> middle of nodes, can follow cyclic mappings forever, and uses unchecked
> u32 range arithmetic.
>
> Resolve references only at validated node boundaries and limit a walk to
> the table's node count.  Treat num_ids as the number of IDs, use
> subtraction for source-range membership, and reject destination-ID
> addition overflow.  Preserve the existing fallback of returning the input
> ID unchanged.
>
> Fixes: 8f7729552582 ("ACPI: RISC-V: Add support for RIMT")
> Assisted-by: Codex:gpt-5
> Signed-off-by: Pengpeng Hou <pengpeng@iscas.ac.cn>
> ---
>  drivers/acpi/riscv/rimt.c | 81 ++++++++++++++++++++++++++++++---------
>  1 file changed, 63 insertions(+), 18 deletions(-)
>
LGTM, Thanks!

Reviewed-by: Sunil V L <sunilvl@oss.qualcomm.com>
