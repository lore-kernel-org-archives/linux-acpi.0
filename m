Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796050083;
	b=doTFOVHK4zivLzVw8XZL4JX8i1nOcRhzS1WFxqVDDKFY6qNt7zzMih4Xrq9WIaG5Xui7
	 V7lBIRlzOh7u2MH62ctzm6zGLcEgOXYOdocXO7Fq/4Ao6vJl70rPzq4UV+yEJKzpid0ZW
	 2t2SPdFENpwJul9v6DTEkZp2sgfx4jI3obAvZoGzeA8dCuwzGxGZaT711ISsjOrR0xbNE
	 g0MlLi/kZUkxCcnBRMSlhn7x+Y1CdNZm8Ifc86mzT018CqfCsD5V57aB3m3n/uQYQBi1J
	 6rjCSKKCaATrseNPqdpCrazyaUnfmtb7prh7h6bFjNDYC3jF/O9MxpjLFpfAREUeSfg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796050083;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=05HkMf4ygIqtlQzRN7ZbpqVF0GJOazAPdTl6j41Coks=;
	b=WUK9oGtkpAzvJ84K3B59m44JEZDNw/ad9sCffshulbWVt+X8XLYWCi520a+XjHUNcaLI
	 DIw5SCNb7Hp3P8d/XlmJGNaGiGyPas22kMG1wbaRmK50QTvHJeli50QpmziPdDfym5wYB
	 0T2F1jfD54oIpmGwiIFzXt+aivwF1RUiTwO7iG+mcAtmmlTYYmq+8sryR23AmkR2pjeNU
	 6VxSiBa8NYX6n7GpkjCGUU/QJb/O0KZ+K1XGA6TR5rAcsdYPOp6IUTnNw6/NT5MnHNjT3
	 +HnqyNaFlQ0Hwheug37cOdlnaW7oNAxgidNivILCD75PnQUz7TXmgBip3XyO4tNlwQQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=mdVjA1mV;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=KkW6Y0aA;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A8797606A33A
	for <linux-acpi@vger.kernel.org>; Mon, 30 Nov 2026 14:48:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A8797606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=mdVjA1mV;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=KkW6Y0aA
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AUD86QY1841592
	for <linux-acpi@vger.kernel.org>; Mon, 30 Nov 2026 14:48:02 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	05HkMf4ygIqtlQzRN7ZbpqVF0GJOazAPdTl6j41Coks=; b=mdVjA1mVWz5gSYZ7
	14ZpNjMuQ7c2tFJk1mrT/HRrPnryt1PLaXcqX513hh/emT0s6RedjJEpdQ7bc+Qb
	WtgjmZSq1MiY7OwGC+TedIBitCgvXs+gBAAPS3mXSCv2nEd/BaHYWyYW9sv8+I23
	OpTV1zxwkxX865iiI52cZw16DwaXr+DXc5dG3LtUoI/SSaIqjdsOEWYhp8sp6vHC
	Hfiwizot5qcBacgA9qchvcPn4ZrAFC9DmZjcNl+ypMPzjXzOkGCvAs6FQfo6k0/K
	0bKAUtm9vXDq6R5RVf11oOMVC4RbhTDzn/QsPv8YvBsgbvBI6CT82X+zJJPENSfb
	7QXPNg==
Received: from mail-yw1-f199.google.com (mail-yw1-f199.google.com [209.85.128.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j972ds3pp-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-acpi@vger.kernel.org>; Mon, 30 Nov 2026 14:48:01 +0000 (GMT)
Received: by mail-yw1-f199.google.com with SMTP id 00721157ae682-8b4fc2d32caso144864017b3.2
        for <linux-acpi@vger.kernel.org>; Mon, 30 Nov 2026 06:48:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796050081; x=1796654881; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=05HkMf4ygIqtlQzRN7ZbpqVF0GJOazAPdTl6j41Coks=;
        b=KkW6Y0aAPl/yJGHgAd0rPx6D8Knk4FNt0yMAhaC7iVb+E5qe6rI594k2BrYluNjA2d
         P9NyDS05wBvau6AcjqmL6mAmV17QW36Qx/q2HylVZTiSShEVBncFj5N43VjU24uFf/UX
         VZV4zl0LyRyP4lCOvUK7su2VyizhS+ZkFnzvf6BC0CSo9wfKLdA91LpDm309hCgwpucw
         Frw9BYXJtxH1AEN13hm9UAr6eGPYx3ngKIIIOyVVra8LSnew8cLffz7tryJfnO7mmXi3
         57XBGPyBP/L+cE6XrZMd8cHDgnDfukRXDtV59El2KJgqwQmyO+Aq0HtU2omfdkvEEwGu
         ljGQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796050081; x=1796654881;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=05HkMf4ygIqtlQzRN7ZbpqVF0GJOazAPdTl6j41Coks=;
        b=sAzOJvzCpkdnffxRWU9vmWc967wJgS0kBMJXmPccy8YyGZxmupb6N9kuim+y9MiQ7/
         IpyYfRQ64jx6aP5pCEFhtAFq4FA3X7ozMWJDc6Upnc638G7tiwwSY7Bzp3lAIsXSPcrh
         J9Dtzx6UOZ0HkT0Ff2sPuWWCW6iliK3Jc/wNkB6Uf/KY5NB12v0+gBWbYYjgZVHtCf3S
         /k5sRlFMhtuL2p3IiPOaFCwrMmKDj1nbEjY1KDPku6WJyJ7Dhr/ugejeyxXb3kRMYMGW
         jqITBKeU2Ovp44HT/uSdTUDYushacjuXiypVURg0HhUH+VQ7kIOXW/mRPQpgtUKDhNZR
         ZEvQ==
X-Gm-Message-State: APuU4Z/q6uOyPzr6H3XCHmoXAawU9ZqUPKkQJkMU7MTrBbN0TFccunXJ
	tmoPa6pj5CKhVgV5YquGf4CCqAKiNrrygCv9gbDW3dU3IR5Zhe44Gu2D/NNFBC7r19VnhLJU0d7
	Fjs+qPj54oW1obYIiSRHjFviRfBYN5mekkUvT20aryuuC17mtqKEzYoiJk4pC71Gu
X-Gm-Gg: AZFdTZcw41kO9l8gkalaOpYWLEmf0K2ziZOy2YlqkXT5qXbSQUaX/xEuDiT1EDWQcrL
	e30Tc0tAmKWY7+HPzVWw+bwGiUBJFJ2UGtfAYh8xH4bFntvELZFkAENu/6SJuAFZZdSfQzmFNXq
	ZeWsbspowBul7nD6CDe/6NS47etjCg+SgP9U03U1Bhz2PCKOk2ismn4sgyRj0eW4kiDap9yfM1l
	ykrAuYukSRbRDxjkeCEeHOBgpD1ZTzIfAkfVbh899gnZhW1WKsCTWURRBCfFpN89KdpbeU2vsf1
	3NZVyGmjo5YyAecaHoN/jyYRFxvhBfTxtQiRrLU/zuff1t0LqG8I3k8DZkUreshpzhRRM/GG/Y0
	cGV2M2xAu1EAAtX6X4WbdgWVP/+XQ+boNzEu8nuwsj/v2jMbzeOvTD+qN9cYnBd4/586W8ALOUg
	caOOL2HpvbRif0DykTxRetBFELUGZwGNoXZlcg3Iohaw4tIjeAAv0eN2RDPuAP4t4=
X-Received: by 2002:a05:690c:9b01:b0:8a7:6a41:12db with SMTP id 00721157ae682-8b52032b320mr127458047b3.7.1796050080996;
        Mon, 30 Nov 2026 06:48:00 -0800 (PST)
X-Received: by 2002:a05:690c:9b01:b0:8a7:6a41:12db with SMTP id 00721157ae682-8b52032b320mr127457657b3.7.1796050080595;
        Mon, 30 Nov 2026 06:48:00 -0800 (PST)
Received: from brgl-qcom.local (2a01cb1d00dc7e0089167b9b97a26c96.ipv6.abo.wanadoo.fr. [2a01:cb1d:dc:7e00:8916:7b9b:97a2:6c96])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6baa397asm65816214f8f.48.2026.11.30.06.47.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 06:47:59 -0800 (PST)
From: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 15:47:50 +0100
Subject: [PATCH v5 01/10] lib: string_helpers: export and rename struct
 strarray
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
Message-Id: <20261130-fwnode-for-each-prop-v5-1-2eac6c4937f9@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1964;
 i=bartosz.golaszewski@oss.qualcomm.com; h=from:subject:message-id;
 bh=hYScHpsRvvGBrMd1w71TLaQh4T+I7gIpjdQzKJBQdf0=;
 b=owEBbQKS/ZANAwAKAQWdLsv/NoTDAcsmYgBrDYyasuiURyDM+ZI1JDwOGfRVdbOmdki4oLood
 hW/Ztce5TeJAjMEAAEKAB0WIQSR5RMt5bVGHXuiZfwFnS7L/zaEwwUCaw2MmgAKCRAFnS7L/zaE
 w3+wEACjWNZtmZ253+H/f+lXCqFwcXwsX2aLWHyDhflcZwJI76A+hyHi/QhPkKvYXqqUrORsFge
 Pc5ORQaXu9GP8KN8i1lpM6630OWft+nv3Nfy3z/9XBMSGGrL5OxrGkp8zft9vrmsS0wuFeutIuM
 stxP4ehQVmL1nhqYDyFI+pjtrEpWtO040g5XyfP3B2uFtAHsxl/S7rTUUH7Up2EyOpp7qa6oxPk
 CM9i5jzsyYK3TyPbRtHOTyTjWMbv133RUkH2kAMJehcs9bHaBLPu3Kk/5RuaP8e3sI/24PB/FOe
 T6rp0UhRb9b+E28KFintCU1/s6hOSIF1XyCRRdBgsc1yVMEwCQXKg45hYhGf9VkoeW9jDOasCLX
 uLgUdnETco5nqVyEulE6kTyYPvdF9yoBVPT7OX2ohmbIMWAoE5iXsuHg9zjNxEmxw6ys/pAcCNg
 slzZ9ge5tP6zJEr2JHYC6dZ6abrwytpZb4ezVZdWaWiiCi/bUtihlMowgXmtznvl53d0VANgPQO
 BnGDD0pwnG7Wjd74xMYSBZt8OcxQ6hSfqhh1kzPM4pnrCQIaBXzXuxUwDbuZsQg9jDQeakm0VF9
 GSH3JTxslRBQuvnlmzr1yAx5j7YQk6zzoUpZ3K9nCql/7FeAO6rsGE12wIUKsfXeNjnb4wwmv2B
 qtL/wLUDGg3DiSg==
X-Developer-Key: i=bartosz.golaszewski@oss.qualcomm.com; a=openpgp;
 fpr=169DEB6C0BC3C46013D2C79F11A72EA01471D772
X-Proofpoint-ORIG-GUID: JxJaIZInRJ7XULSAac1M5hUMKmLwXyXg
X-Proofpoint-GUID: JxJaIZInRJ7XULSAac1M5hUMKmLwXyXg
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA1OCBTYWx0ZWRfXy2EWfEzHEvER
 KdnUkZbXY9VJKOQxdopTQhB6PIy83M6jXzx4sUecCUQBqk8Q98TMd5M2VHdJLYk6KEiKMqjbaga
 9+31JbeF1NcR4NYKJRg2vtRgegaHIImcsAnYMdS4t5l1FKcJrQpEjKXhyh7ItnrL34C11nCUobO
 bXQb+9k7/t//R+pArJ6D7q8KFvaO4pwTr7JU9iTVg0+7SM8JN9GOaMdHm52uK9upG3dlLCWtqvt
 xvwVNokGN9UxPvgwFFPbOr4OHnEM8S6RV3wGTw6jlAiafl6MFSF4HQrPokWFIVxlS4qFc54tbDg
 esTAxidgtzkcQqf8vS2utBn+giBcf8uFVwxanSHZ7cGP3pGPTmuINqcZo+XL0yT+NAWxtyPc3H2
 gxnVaqa6//y+fEnXt6hP3GnmZfz/151rAPw0FqWwO7z+0bOZsnqvVa0qgY0fgWHKG9k6QuMI/VD
 vASAIaf8SYj9fvj66Tw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA1OCBTYWx0ZWRfXxHtxZ8PYbwi+
 bQaInzAUFlG6KEz+JE4ysJzUV8b/lMO49uINNQ695UvxkAGs33oFaBblE+Sf9iLhpmoeD79XdH5
 iK48LuOYSMUWi8sBs43p4TsV7f52bSM=
X-Authority-Analysis: v=2.4 cv=V5joQuni c=1 sm=1 tr=0 ts=6b0d8ca1 cx=c_pps
 a=72HoHk1woDtn7btP4rdmlg==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22 a=QyXUC8HyAAAA:8
 a=EUspDBNiAAAA:8 a=NBg0Ud2t-6tr7aH_vnkA:9 a=QEXdDO2ut3YA:10
 a=kA6IBgd4cpdPkAWqgNAz:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_04,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 spamscore=0 lowpriorityscore=0 phishscore=0 clxscore=1015
 malwarescore=0 bulkscore=0 suspectscore=0 priorityscore=1501 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300058

Ahead of introducing a CLASS() for string arrays, make the existing
struct strarray public in linux/string_helpers.h. Rename it to kstrarray
to avoid any potential conflicts in the future and make it clear, it's a
kernel type.

Reviewed-by: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
---
 include/linux/string_helpers.h | 5 +++++
 lib/string_helpers.c           | 9 ++-------
 2 files changed, 7 insertions(+), 7 deletions(-)

diff --git a/include/linux/string_helpers.h b/include/linux/string_helpers.h
index 3fb88a1e989833ad5ea1a46858efa16e3971bf08..c9f08066439bdd33cc26e2054dbe1ba2e867aee7 100644
--- a/include/linux/string_helpers.h
+++ b/include/linux/string_helpers.h
@@ -116,6 +116,11 @@ char *kstrdup_quotable_file(struct file *file, gfp_t gfp);
 
 char *kstrdup_and_replace(const char *src, char old, char new, gfp_t gfp);
 
+struct kstrarray {
+	char **array __counted_by_ptr(n);
+	size_t n;
+};
+
 char **kasprintf_strarray(gfp_t gfp, const char *prefix, size_t n);
 void kfree_strarray(char **array, size_t n);
 
diff --git a/lib/string_helpers.c b/lib/string_helpers.c
index 98d6ed0eaab7e9f3d54e420c404629a28b925bf4..8ec7ff6dac1212fe8a1f242654944ba6e5568e20 100644
--- a/lib/string_helpers.c
+++ b/lib/string_helpers.c
@@ -804,21 +804,16 @@ void kfree_strarray(char **array, size_t n)
 }
 EXPORT_SYMBOL_GPL(kfree_strarray);
 
-struct strarray {
-	char **array __counted_by_ptr(n);
-	size_t n;
-};
-
 static void devm_kfree_strarray(struct device *dev, void *res)
 {
-	struct strarray *array = res;
+	struct kstrarray *array = res;
 
 	kfree_strarray(array->array, array->n);
 }
 
 char **devm_kasprintf_strarray(struct device *dev, const char *prefix, size_t n)
 {
-	struct strarray *ptr;
+	struct kstrarray *ptr;
 
 	ptr = devres_alloc(devm_kfree_strarray, sizeof(*ptr), GFP_KERNEL);
 	if (!ptr)

-- 
2.47.3

