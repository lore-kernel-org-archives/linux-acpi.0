Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796050096;
	b=k7Ra9kc3UBcXMyfCUjuawZnkjXxPTFDO15izqX/9UgH14+iM5McGkStiMmVTIGJGfsu5
	 wXPiUEqAKJSbr+AJ9mXQ6ScgXWxoQu28hCVgT+WQZFdR0XLlaiOQayFrp6s5I49IMsmcg
	 q1hT1LfraFhxGJhRiSpGDf+C/KNgG3fTNxTs2fG3aI0cL6fXO7DNfGq7Jdxp56MpaOvHB
	 XtURjWBoWTR5IT3atTN622KznmY64XxcH7MnbwWjUovhBFlH/XR2mXihyGjGaUl3i29La
	 C74wDNOXF6ADPCJPgsGwpfhyhCbs0Hn3xkPTj7LaUWGNSb3CSYv4yH8w1KdQ6f8eo2Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796050096;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=tCACd/OnxUAmSxwTT9PSa+fSlnUAIqbQT4pmivwvUjg=;
	b=1+e2I+UlwY/kHQ9ELN22hnCAEKbUMeiVLUgfo9voPkFM7oj85bxgJLZNxEEU2DOBQRBK
	 rxbnItdWVNthglLxxcM0kiFyFjaaT4jN6n2+f4lYfJ7VZujPza/GZQDgtJcvaiYYsO5Cj
	 FHsp3pIoFNz2GAUneUhk0QMQg71lX1l+otpOJEHNoyMk1De0beXeJ1GQ+ZWitnWurD1Gp
	 WAwmoKELnsFzPetY4k/jfJnbsMzJNrHg7wSWo1pUKX3J2httkLB6np2TdlgYYoVYBdxqF
	 yjj/oH2k3uR5Cewe8EsGqbfhwiIy9V7KF+Wl1kCXwrYrIPXJaMJhOVmiiBmDDejdM8w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=aD2sv2Ga;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=kG22P2HE;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7D179606A6B9
	for <linux-acpi@vger.kernel.org>; Mon, 30 Nov 2026 14:48:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7D179606A6B9
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=aD2sv2Ga;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=kG22P2HE
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AUD8HFY2763918
	for <linux-acpi@vger.kernel.org>; Mon, 30 Nov 2026 14:48:16 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	tCACd/OnxUAmSxwTT9PSa+fSlnUAIqbQT4pmivwvUjg=; b=aD2sv2Ga4qym0sn0
	pnUMEGHlmGZuvasEgTIGPIFbXmq84bNyjVf2bamglAwMIpp4pf2rw8NuYrGaAIQU
	6LSKvRgVchNYnGOA1LItHjNrBUON3KbGajo7uOyg+n96ipSKI0CJPqrFX0JIqyRL
	RYueAIl8jPZsGzpJe0n0yLojzSHsQMmh4fGNLWnjgAiI1O1igCtz9y0m5bF/s1z4
	BHwXjVVqvqA97OsblOKiEU4ttF7zYDstJLThuekfgheybizzSlUGJ7Gteb7Ceusd
	Dlj/9AWFdPvEnGXCsf0eYuSl7LH+sqPkwyVyOm9n/oReU45n05AO8FB01dXRFhKi
	L58OKg==
Received: from mail-yw1-f200.google.com (mail-yw1-f200.google.com [209.85.128.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j95ndsh1r-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-acpi@vger.kernel.org>; Mon, 30 Nov 2026 14:48:15 +0000 (GMT)
Received: by mail-yw1-f200.google.com with SMTP id 00721157ae682-8b37869f851so157490027b3.2
        for <linux-acpi@vger.kernel.org>; Mon, 30 Nov 2026 06:48:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796050095; x=1796654895; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tCACd/OnxUAmSxwTT9PSa+fSlnUAIqbQT4pmivwvUjg=;
        b=kG22P2HEjo1EdPjbkMGjl8peLu0V+jfSJs2AdKV5o2oIrgiO8Il5vsDIf7abb+Jl0p
         J2NH2hWONZ8D+svwEntsUdr7mp0qBZMPuMCV8anOAJiGXehXqLzMXqqWoze8MRa/UcMt
         rdcnfJPOjcau7qyVsnfPs1kOSFFg8uX4AP+TqxOo4KL5b4F1I8siCK/mUoffbptXcoI3
         evWz+mWhSalcGPPT4cDgVwPp+NrAO5ZNxUakXsYfsiGs9WLx5o4huzSb8V65Ad0xaR1d
         bgvV0Pe+QvUQC4dKEjMNYUIQVoHf9PfnJCST0NSSHmou4m7NJbw3ynMj0PYJBHBW94vS
         Olkw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796050095; x=1796654895;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=tCACd/OnxUAmSxwTT9PSa+fSlnUAIqbQT4pmivwvUjg=;
        b=KNQKDpUHs5D5a+HEQbPNluBlorFdx7XQ3O7gvsmSzlsgKxgXcTeX17Bd4McRhwbpEg
         xW9jFvGy/VlZCvvmVlm7kGoV2ooF5VtSu2pG3DPeL7uUM6kgC7kK3TWYp6TuI0dLyziE
         GnqYhMBmLH6MvjWm4CVWo50t7GWsp5UNs58erGektsSDsR40O09MKmbQL9EF1ImTku2m
         uyL2xKFI0CdsmBmRjrvZKp07B6J9uC/3WqsBp+IZM8by/MKkdHQ+/bJkVW3zaZZrD7Ey
         eonpgeRr3YwR9ZkDssx/fy8M+8C4UmEoMnOGhMsGM69h9R1G1Q9c2YUmavKL7n4lz2JB
         BLIg==
X-Gm-Message-State: APuU4Z8kGIj8cpbMmoytuz7I0Lg0C6j2ZpBSYuxLhAI+VrZWC8c7yG0z
	CZIxNWELlD0tE/igwlkZgKsB2bB0+TRsiJnm4c41oqM2OW+mW+HQUb1NU4IWNPBd/EszhUenbxS
	wc0sPo+Qda8AadOVjLrvL1J0BgOhvv6uohBiAXTzvplZ6EmnVn9iV6wDL0Ra0gkUD9iRDIPIq
X-Gm-Gg: AZFdTZc4znqFqYZPY+91jT9kNkBjDSwpg6KSQqkslAwWweQO3/zCg6Zbn05hKwgaw9r
	cKXTPlaflizG6/cz7kMoMWIgjsgyOCrBeiajpLwy4Jo3Z6f+WcvqIkT+uaj6lMPmDE9jn9Wmj9c
	vIEBaGgags2nUzDUoU/I1UBoLIw8xM5Yrv0Li73W8lfsK/R+XoS6zJ4M3ujVccDZ89OgYdc4zx8
	fdE1N9TlcTYWWrMeZ7SMW6L3MW0mFMukItKLR9jInaNz0Ab8BUMdZqU3GYp5lsM3GrB5ZcTMRVK
	5E/yXj+Hjkoxvtl4J/31G/2dJBxnJJ+cBcTc6NLp9T/wDBC0eNeZBntiUCbNXo3stbo3jCgaADV
	KpFgc/W2DL+6OxG0sbqylrZqF4jiyXz5MAAJTE4sv8RXDaVwR1KpYeiwo6yFjOrtHC72eNP3CCq
	Fa1ySvhidz1AeyYVjgUgDXyNyH8wngznBefinyeBSv6ZRufcrTojsfoBhv1V08N9g=
X-Received: by 2002:a05:690c:442:b0:8b3:47ec:b206 with SMTP id 00721157ae682-8b520475ec7mr114225557b3.32.1796050094716;
        Mon, 30 Nov 2026 06:48:14 -0800 (PST)
X-Received: by 2002:a05:690c:442:b0:8b3:47ec:b206 with SMTP id 00721157ae682-8b520475ec7mr114225167b3.32.1796050094102;
        Mon, 30 Nov 2026 06:48:14 -0800 (PST)
Received: from brgl-qcom.local (2a01cb1d00dc7e0089167b9b97a26c96.ipv6.abo.wanadoo.fr. [2a01:cb1d:dc:7e00:8916:7b9b:97a2:6c96])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6baa397asm65816214f8f.48.2026.11.30.06.48.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 06:48:13 -0800 (PST)
From: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 15:47:57 +0100
Subject: [PATCH v5 08/10] of: property: implement the count_references()
 fwnode operation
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
Message-Id: <20261130-fwnode-for-each-prop-v5-8-2eac6c4937f9@oss.qualcomm.com>
References: <20261130-fwnode-for-each-prop-v5-0-2eac6c4937f9@oss.qualcomm.com>
In-Reply-To: <20261130-fwnode-for-each-prop-v5-0-2eac6c4937f9@oss.qualcomm.com>
To: Andy Shevchenko <andriy.shevchenko@linux.intel.com>,
        Daniel Scally <djrscally@gmail.com>,
        Heikki Krogerus <heikki.krogerus@linux.intel.com>,
        Sakari Ailus <sakari.ailus@linux.intel.com>,
        Bartosz Golaszewski <brgl@kernel.org>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        "Rafael J. Wysocki" <rafael@kernel.org>,
        Danilo Krummrich <dakr@kernel.org>, Johan Hovold <johan@kernel.org>,
        Hans Verkuil <hverkuil@kernel.org>,
        Laurent Pinchart <laurent.pinchart@ideasonboard.com>,
        Kees Cook <kees@kernel.org>, Andy Shevchenko <andy@kernel.org>,
        Len Brown <lenb@kernel.org>, Rob Herring <robh@kernel.org>,
        Saravana Kannan <saravanak@kernel.org>,
        Linus Walleij <linusw@kernel.org>,
        Andrew Morton <akpm@linux-foundation.org>,
        "Gustavo A. R. Silva" <gustavoars@kernel.org>
Cc: linux-acpi@vger.kernel.org, driver-core@lists.linux.dev,
        linux-kernel@vger.kernel.org, linux-hardening@vger.kernel.org,
        devicetree@vger.kernel.org, linux-gpio@vger.kernel.org,
        Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=1493;
 i=bartosz.golaszewski@oss.qualcomm.com; h=from:subject:message-id;
 bh=QGBZOXATPzvogQv8bRz5+cU8OtQXrKU5O2GztNywlBY=;
 b=owEBbQKS/ZANAwAKAQWdLsv/NoTDAcsmYgBrDYybC7QPgCL4ypZjcru2Zp1HicWYAymxhQVlo
 ryMdO3Zc+CJAjMEAAEKAB0WIQSR5RMt5bVGHXuiZfwFnS7L/zaEwwUCaw2MmwAKCRAFnS7L/zaE
 w+GvEACmqBibZJ4wWzbGz4YmShn6SyD7sGuC7vXXA3w9rAxmmp4ljgRQFzOLF/405YRmhGhNg2U
 P1GImMeUZBaG4ZjHHR+IQhrRNQhtVuKKTuOEeUpvRPGUsChs641MXXhaTuwAIAgL5uKZPln266C
 WdI6djmlaHsrQCjtgLCClhmTCu3ZYm82GORKZ1i4YCdlOFlTNdbCMM2nVy7ZSlGbBZz1OBAi8gC
 coVjIQ3F0sG0f/CMVWstB5oxbRdCQGFCIWdzxKhcHxucAuuV6Eit9DCRtUZzNm/oOHSq1wnYc2M
 BiA17tlOfnYAUCkFCM5mBr2FhoPKVo5gsyKDTNfD+9bFl/6hAthnTHF6fUtv3LDyrLWyWNITfgi
 fNAvYqK03+DDvw+WJlNPkW23d/LSp/kYpENIHeFAPDsaI6FOzK8sJLOcAB1epyqFxdb2iiJswB5
 SJWXQps9GDlFAGUXPXKWcCqEc4eniWjXexUYRoLOAZnORvdT5k13cmQaxIMbnUWX2nDXair7XKr
 OXP3QvdcJc4hvtdhApHKy4W/+2w+3TCVO4wX4HrvyidABV8KyiG1NBFCFYxi/7jy4lUTKjXp8+z
 UM4yARaEKpWM2AF7U2y+uxbOPwPfwkvQhtepNaXdBAAX0NsrbGg0GpsTdXx39zzE3Mk8+Br/JSQ
 lSoaP9z1X8a6aEw==
X-Developer-Key: i=bartosz.golaszewski@oss.qualcomm.com; a=openpgp;
 fpr=169DEB6C0BC3C46013D2C79F11A72EA01471D772
X-Authority-Analysis: v=2.4 cv=BPgmP1QG c=1 sm=1 tr=0 ts=6b0d8caf cx=c_pps
 a=NMvoxGxYzVyQPkMeJjVPKg==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=zSBz9IY8uK3Zdpgw7pcA:9 a=QEXdDO2ut3YA:10
 a=kLokIza1BN8a-hAJ3hfR:22
X-Proofpoint-GUID: TEsZJ2CW82E_SgYUiBxkfhQtXKbmrddx
X-Proofpoint-ORIG-GUID: TEsZJ2CW82E_SgYUiBxkfhQtXKbmrddx
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA1OCBTYWx0ZWRfX+aowFLuANEb8
 bTfK4U+Kf/8tNxcxNZiosnCmkXXaxodiTFvqZTN+TF+6BfDf26CXGGKeODlsa+qAB/nGd0VqRaY
 mMRgCjA7XJ/Frg/S2EcbdPVlZlZEhZw=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA1OCBTYWx0ZWRfX30GO1/lktNWN
 Z0tuX9U3Ld5haoYoY3EtPnH6itCM1cgSdfwqDN1QhYUqB55e3ZpSsk4Ut2DrOZHmt91CyDzehsP
 AZKFIJ3XmF1NRV836qnVCkfTx71UDxJO7HAuwO1xHT7LP/CVJ00ts1379SscV/fdT7HXtCK710I
 Fv+nAd0wUHfZDJRjkmvTPkHCzwkn7VQAL1Uupir2pMXChNSa6nmQ7RVI/t4DGbyyc7gu9G5JSfW
 jGmmw7FTB/7vtB3ftQOFYzJ10QQcaVXCu9OeGObLv+FGLJ6fGkaWls2mOlhsa90ZaAnEcIPmOnG
 3HqOLmozk2C0aGmN6VgXX6n/ob9IyLlbT5Q8LViOpZJTMjr4LC5w/VLykXA3AUr9nxNOMv530OQ
 9ROKNBSZtrwT8c5Z03tgF4SwbtPqQXLilAVpkQk0G3+Ssqcs468aCt+4/Uv50JSojZussutEDB0
 5k/P6YEMi6ASz7AfyLg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_04,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 priorityscore=1501 malwarescore=0 suspectscore=0
 phishscore=0 clxscore=1015 impostorscore=0 bulkscore=0 spamscore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2611300058

Implement the property_count_references() fwnode operation for OF nodes
by wrapping the existing of_count_phandle_with_args().

Acked-by: Rob Herring (Arm) <robh@kernel.org>
Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
---
 drivers/of/property.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/drivers/of/property.c b/drivers/of/property.c
index f8f78b26a4fff30be9a76537161b7ca3792b37c8..2ac978fa92d19c6768c6cfc846122af4d80b685a 100644
--- a/drivers/of/property.c
+++ b/drivers/of/property.c
@@ -1236,6 +1236,12 @@ of_fwnode_get_reference_args(const struct fwnode_handle *fwnode,
 	return 0;
 }
 
+static int of_fwnode_count_references(const struct fwnode_handle *fwnode,
+				      const char *prop, const char *nargs_prop)
+{
+	return of_count_phandle_with_args(to_of_node(fwnode), prop, nargs_prop);
+}
+
 static struct fwnode_handle *
 of_fwnode_graph_get_next_endpoint(const struct fwnode_handle *fwnode,
 				  struct fwnode_handle *prev)
@@ -1777,6 +1783,7 @@ const struct fwnode_operations of_fwnode_ops = {
 	.get_parent = of_fwnode_get_parent,
 	.get_next_child_node = of_fwnode_get_next_child_node,
 	.get_named_child_node = of_fwnode_get_named_child_node,
+	.count_references = of_fwnode_count_references,
 	.get_reference_args = of_fwnode_get_reference_args,
 	.graph_get_next_endpoint = of_fwnode_graph_get_next_endpoint,
 	.graph_get_remote_endpoint = of_fwnode_graph_get_remote_endpoint,

-- 
2.47.3

