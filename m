Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796050085;
	b=K9kFkd/bespOm0aS0gt8dxILkQgF4gFHvH+iK3XFI6HA0z3KDIaxGAHyETD8+WNGbMfV
	 x/s7Lz0awkFMSDfT1SxbLuuKX1wr6NgotES9KqvdLYd0z3kTSuYUW2kQlGKb06ugrPh8B
	 BtrLsiL6665SipixAh3tXQXN71CBN79HW0vHV0ztm/ZaOzrIoV2O48EKGhh/4FqoCWAD4
	 cgDOBkrD5eaGPJrh/DFUlfsuT/66kd2bzRS4NryCZ5GrVcCN3FMhVjjCK6FPcuUPM3ELr
	 8KzHw57XFV/uB5/6u4GA2T36HG4Df1D4yOoNpCYB6QB379R5KzWExH+7A1D+2iycoLw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796050085;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=mRIovGB/GYq3DzNOvm/z3TLZdByFS+QCwZOU22JFuqA=;
	b=kYz9hQGIWe7J064iRwi2Dja+00E3/M75OWSXMuh0Kdw/5Ew/mOLr0Q/eWxi0jdGe0aLy
	 A+e+6lqKasQ8rFXuv8u9qbcfL4kBm6vafdW6vNWIRkCwpIAhwfMf+avS8jpE6HKK3g5AA
	 OznmxVSzO8bYgYwbukj/z8OHiTRrHY5UnCHdXn4rQYuzlgEL0FcMS/Fy3WvzPQlLF4hkL
	 gRUvg8cTrumvI2zsuJ9K0d0Cz5XeUmuvnRO0O9HcmislNMQcXccoGBJ/P4gYiD8mqV7MM
	 ItiwPNWB/FpsiNvXEmmJ3fpzp3jjOn5C+0hsICND9RCvSiBU7GM/cF/4ZzJGySQKP2g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ewVJkgx0;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=bDqLT2F1;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9C12C606A68F
	for <linux-acpi@vger.kernel.org>; Mon, 30 Nov 2026 14:48:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9C12C606A68F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ewVJkgx0;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=bDqLT2F1
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AUD8IwO2763962
	for <linux-acpi@vger.kernel.org>; Mon, 30 Nov 2026 14:48:04 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	mRIovGB/GYq3DzNOvm/z3TLZdByFS+QCwZOU22JFuqA=; b=ewVJkgx0jqs603xv
	fw3hFxB1aTGkni/OUIcp+Un6+1j3tN3GR3hSVUIPdYoy15cmr0DN7NZuRZT9PU0p
	LVukkIXmWVOaEIVDhjISIwA1eZVD1owyO1BHM4CFzVsJl7Q5YXStWyPCKulDtRCQ
	dpv2XwlWLRnSCyTR72Qr6gm2Hhtgmczk2+bNg346NWzxnkdoSENPulw3qswOwBGD
	e+v2165mlYM/WQede9ypCosAPBi18UywlpJqmcy0+yqIkKYvu5V2xOsPFYUHzqW9
	efROijnkrLL2ixLgWUKt5JtBg1OuY5bNSSZjygRPopCOpI0P8BzGQUyWiIt7swI8
	A5inog==
Received: from mail-yw1-f198.google.com (mail-yw1-f198.google.com [209.85.128.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j95ndsgyq-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-acpi@vger.kernel.org>; Mon, 30 Nov 2026 14:48:03 +0000 (GMT)
Received: by mail-yw1-f198.google.com with SMTP id 00721157ae682-8b37869f851so157486137b3.2
        for <linux-acpi@vger.kernel.org>; Mon, 30 Nov 2026 06:48:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796050083; x=1796654883; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mRIovGB/GYq3DzNOvm/z3TLZdByFS+QCwZOU22JFuqA=;
        b=bDqLT2F1geRKLKFPSf6QiRQ9GaF1TpabKxR6luoA2sEjeK40PSOQwGmY0KIWLWq2Q1
         yEhGQGFwYFLep+qfogGIqKm2PAluPEmZZg/NqaGZJi7hKGajuHNtpqVJ5z2Mq1GOWcd3
         VDHPc0JNRhGopl4I8sNZHb8XkACfsHAS8WGUyPAhAByb3nUeyNpFp+CCFVrj8mVTiDgG
         8oJhoPpCZhAS7iWmO/emcj9Ee1YPBJREbdTSPVoq9cy+Desj5oGLl7X23mCgvYlvue0r
         1mzkmUSnqutAU5VS14JszbzNwUDJ8SIwzI135DaijvpShShW+C/DwaZp1jzGf7RX2srz
         ZsWw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796050083; x=1796654883;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mRIovGB/GYq3DzNOvm/z3TLZdByFS+QCwZOU22JFuqA=;
        b=YQFq0K489b8at5u20SQgGQJ6Aty3QM/CB8FpH79/I4a6vJwOTcwmhx2O4Diz/T7yuI
         ThOVt8WgoENeYh25XtZEcrqnLcJkbr5oVkMAvgny0kyU2j1QUsCZqHROuTyE+la31oYq
         qKDSl7qHfX942KwVHzdQ6wrFCG6WJope1vqC2DRITLcQnBQARQ/GsVeH+ptadeESDuzJ
         0kGSWX7MbemzDK1RdyYwmv0d8siKYVdnkKeVeBQpXhgFzDDdhPeeFl6nHv4k8k3eh0vN
         oA3OEos5N1FLNzUPVRbyVaMfHF49p4QhwRW0RZR2CormZSZpi+SsOXK2l6rdLgi0W5MR
         KpdQ==
X-Gm-Message-State: APuU4Z8i9KAb2FvKMOXXPdU8XGYembrtrmmG5bF7vszfvZYFbk1DFBb/
	AQvLHAlHJ6g/UqdSWaGUDGQJ4JE4EHaIx3Pj8jfZYVttZ3Ss8xzaSWn0ptsnBym6CdaJId2bBj0
	61O8od78DVmUgWN3auX7B8SrecxcIec6opK0HTDC4Suz8lsA7UQlNb7cYOXrH3K3a
X-Gm-Gg: AZFdTZdCusgLTNPYxgtAD/M+A4611Z0k5H+u3KSYva8fSeLMqvEXis91yFRJIWWHKVt
	GXE5gP83l9pn+9kBK2MA1QT7sm+mfYlKJguBS4wpG7KpuokC4iMA7HCQ3N8ca6h9tbz4xiOXvRE
	dPy95SmTzZXQclSKPDpWY1W9ZOPEMTyVfpu5Vb9BF8CHSXxQdScfDBqgjRdSIh5PxtKx5orLpN2
	lx7pqbojTHdxzzJORS1FOOq8KUrvRlVZ1TcRoeF8DyyEhRl6cEy493a2327tbgESVXwWxlq+Ej7
	dV84cz6gFRqpShfybuLqRtTf84iKipnlWbaN4NZWQd19KMSNqQl56KvxDjquACj88ySg4c9+A0X
	uJ1uGa4euwHxSiopZ3xvK9m9Gpa/U0d0uXVKQuKuNWMKICjIvdQmw3n97xU3yK3ONW90dfHkoG3
	SfqbTBRb5jW/7V50A31956k4vbfe/yFjM88HsKEoKQFOf2+FJeDpCYcJnAefC54Fw=
X-Received: by 2002:a05:690c:e3cf:b0:8b5:6bf:c396 with SMTP id 00721157ae682-8b52051dd1dmr128206087b3.67.1796050083005;
        Mon, 30 Nov 2026 06:48:03 -0800 (PST)
X-Received: by 2002:a05:690c:e3cf:b0:8b5:6bf:c396 with SMTP id 00721157ae682-8b52051dd1dmr128205917b3.67.1796050082597;
        Mon, 30 Nov 2026 06:48:02 -0800 (PST)
Received: from brgl-qcom.local (2a01cb1d00dc7e0089167b9b97a26c96.ipv6.abo.wanadoo.fr. [2a01:cb1d:dc:7e00:8916:7b9b:97a2:6c96])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6baa397asm65816214f8f.48.2026.11.30.06.48.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 06:48:01 -0800 (PST)
From: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 15:47:51 +0100
Subject: [PATCH v5 02/10] lib: string_helpers: implement a CLASS() for
 string arrays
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
Message-Id: <20261130-fwnode-for-each-prop-v5-2-2eac6c4937f9@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1284;
 i=bartosz.golaszewski@oss.qualcomm.com; h=from:subject:message-id;
 bh=JgjwkDVUHWhy6uin4cUa0Wd2V5XuhJ8xnn7npsp7KAA=;
 b=owEBbQKS/ZANAwAKAQWdLsv/NoTDAcsmYgBrDYybkpVbKM2WioecAAovg+f7TCg+tE0LwK3P4
 +GqV3EWskmJAjMEAAEKAB0WIQSR5RMt5bVGHXuiZfwFnS7L/zaEwwUCaw2MmwAKCRAFnS7L/zaE
 wyzID/9QaQdU/mJT1niAGUo7OChVMtkwOL6HTqajxitYvDyOEOXkrGeyD6+affi4I9mWc3qqMaV
 EORAS3SozoSURC9tWoOGvxGldNf8X2fIncOL0epRJ7CjOMGjJOQd/x4kzGOMvp2m7hVXPseNq3H
 03lI/N8h0kBtp3p4XLjrEU7yTM/EThswB8aYkK+ckA5BygdG2IlOJB+Wpe7gIATwlbJ6FdbLjrt
 uJsII4L7eQ97VJ0SVM9ynDlzjmaUu7GD3T/1obCNHwInTf0Tlo63ZnSrpWZHkO9WsL+fCDGJSpr
 TGep31xyfQbzD34MRmKeGx2YtXaewoqn5IJkPEMBy7GraEWSf7FJGe9HmZrcSIt95+LUUFzxKOX
 8H72GalI4iOXzVKX5Y4v7U+Nvwg0h+MrAdj8g9gUUehXDrLllni7tE3K7ASgaaDrOKMhhYnthKo
 l3dEqvlf9AaXKCW15PMLsobwQH/K5UJNNncoQCSs3BfFqOjraV8B/nmHGwafCaphRV7951mOQmk
 RkiP4AOAHTOMvkEwyqdoG2J/Q6ZjdKfV2zrzAlhwAILKdtHGL0QO8FUpfjBbP+ciA0iEe+zeW4C
 anqk1XIvE5iIaPtElR0HjCYeAF6vDIfsfW0CLxLOxKQJNvueLtYn3CP8prOclumoNa/ok6Merm4
 ++Sg/VSc1cqm1pA==
X-Developer-Key: i=bartosz.golaszewski@oss.qualcomm.com; a=openpgp;
 fpr=169DEB6C0BC3C46013D2C79F11A72EA01471D772
X-Authority-Analysis: v=2.4 cv=BPgmP1QG c=1 sm=1 tr=0 ts=6b0d8ca3 cx=c_pps
 a=g1v0Z557R90hA0UpD/5Yag==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22 a=QyXUC8HyAAAA:8
 a=EUspDBNiAAAA:8 a=lR0QwHyGZrhmQDu0ocIA:9 a=QEXdDO2ut3YA:10
 a=MFSWADHSvvjO3QEy5MdX:22
X-Proofpoint-GUID: hgsG5vNtsj-FmfqKR-zpGS86NAbq1r4e
X-Proofpoint-ORIG-GUID: hgsG5vNtsj-FmfqKR-zpGS86NAbq1r4e
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA1OCBTYWx0ZWRfX4pYl5ppI4qoo
 H4Z/p3CVZOFPBX1sdYbUn7QNDPeTE1mdOwPdwayELulrXlIzvV3MM1zP0uOde/HCisoHuvDEjfF
 D18FGwnAV4VHWsJD5AoaD9Xt9UrKpz0=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA1OCBTYWx0ZWRfX2hVcSUwP2RCL
 JqzCzYnN++9n4yPmnhpuqF2TZ4S93LOSIXFZ3clCg2k2R7oKPTZEsX7SKVfmpkhW9KWYcwOyWnb
 y6uaYO4/yR8IysppJx3XHVSl6yWqhIjec7ONQR1uNQHGhwDT9JeKIUY1ZvRBoFn/L08hDz5peK0
 b742bH4oBWCDTG5uRThpIyzb9fZoK/k14JC/tOY9aogMlqleWWJwuz5AzoA5WDWBs53V/3AiNFL
 Nhty5l9wqVRXDHElOY0QXhINgelHNRNgEsABqGtSLHaWFeepYNAzdau9QkBZ4u03ZP80rNZXyzQ
 fFUHQ3my30xA4AjjZxItp8CuvN+fisa1qiR6S0LoOr2qbueS7vUJIecijyeNIY1KvLwZBfbTZoh
 kwQBPtVdnTdEm3YGShPyXvJvoHxdtYryPLvsJa8YxuuD0n12svLB7+KEj7mvNtgURw6Njg8r5Xj
 thc/r8WzMRrqf7Ilgbg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_04,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 priorityscore=1501 malwarescore=0 suspectscore=0
 phishscore=0 clxscore=1015 impostorscore=0 bulkscore=0 spamscore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2611300058

Provide a CLASS() for managed arrays of strings. It can be used for
automated release of temporary string arrays when they go out of scope.

Reviewed-by: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
---
 include/linux/string_helpers.h | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/include/linux/string_helpers.h b/include/linux/string_helpers.h
index c9f08066439bdd33cc26e2054dbe1ba2e867aee7..4db73bc7d4623cf45954cc8794c5baff6fb23241 100644
--- a/include/linux/string_helpers.h
+++ b/include/linux/string_helpers.h
@@ -3,6 +3,7 @@
 #define _LINUX_STRING_HELPERS_H_
 
 #include <linux/bits.h>
+#include <linux/cleanup.h>
 #include <linux/ctype.h>
 #include <linux/string_choices.h>
 #include <linux/string.h>
@@ -124,6 +125,12 @@ struct kstrarray {
 char **kasprintf_strarray(gfp_t gfp, const char *prefix, size_t n);
 void kfree_strarray(char **array, size_t n);
 
+DEFINE_CLASS(strarray,
+	     struct kstrarray,
+	     kfree_strarray(_T.array, _T.n),
+	     ((struct kstrarray){ .array = array, .n = size }),
+	     char **array, size_t size);
+
 char **devm_kasprintf_strarray(struct device *dev, const char *prefix, size_t n);
 
 #endif

-- 
2.47.3

