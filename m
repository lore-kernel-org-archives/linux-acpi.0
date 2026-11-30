Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796050093;
	b=QSIrJgs5o3lev1DJx1hiYzyiEWvtlXOtnL7QFfPkAnAjXRYXKQpm31D3KeCtR0qr100k
	 njr0hZPmwofCHhd+pTyRW88mL3NzpTeMVvPMAyuwm09eW1gPTo/0Ma1Om67rJOKB5yenn
	 PwEXPzvEuWBykGMhcU7OLA1gUeLRXT6B7ynhV424E4MNTdHuKu1vnkXeQQ7s0RaBLbACq
	 W+o37GFsRP2Z5W6p2AdA3CJFKNRKTQ/ucvBx6zighrFviQ/1cGWgtmkaQZcvmZqfAW5OB
	 7dpXllwXIgYq6SKnmxSmYbABy/htC3ycCUk5FLLidN+RACFxWqAUDiFfe4AKwrSpkHg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796050093;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=itd8Y+uchN2HJrYq4RSPlfZt/iDxc9zWsOFSO8a/jcY=;
	b=errbMHn2JDTvkJCqGnrmJS7djA232Q+f5INulZklzU1w2+zLDXSHQPeoZb25nc2ZN8CL
	 2/dEdGQKAuQsYUtPnI/64rbeaLiruzxF9KC1K/aK15KQ7zrqjayF9PSro0HEBoWgr8kI3
	 X8whIjgK1DDvHavCM20Hp3BTK+nqkEffOqGIVyzTmCt5t4QevxmDqkSh7SL+Pu/3zfxUP
	 3JtrU6LdMx2AtK4AqDCPn+xIlu4RvQpYzwG6FMn380BGTMisnB+VwR/5zhc9fybA0ucp+
	 +Kes3y2gT0vfHYHi0KqB/LTJam7QO3sVQMVGF94QSJf77T6p6b1aV8Z0aca2ote4pNg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="LBjvOAh/";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=du2IZNtM;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2CD5B606A6AB
	for <linux-acpi@vger.kernel.org>; Mon, 30 Nov 2026 14:48:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2CD5B606A6AB
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=LBjvOAh/;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=du2IZNtM
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AUD8KEN1057302
	for <linux-acpi@vger.kernel.org>; Mon, 30 Nov 2026 14:48:11 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	itd8Y+uchN2HJrYq4RSPlfZt/iDxc9zWsOFSO8a/jcY=; b=LBjvOAh/dcOtPpnh
	1ACx31FzuqU4BRHuQBtnTTY5pvZDJq00B3Yt6ywjMOhS+pFVx/S+q4klLIy1B7S+
	ZCO3KsV0jJjgY/H79qFH19i9WO1KItFbqGew/tKUuJcILo65VezzPnFtEqAaYZy4
	QKj1z7LsEH1Up3LZRYtQq33/3nrLoRiGueV9ZDh9P33FT9f03Pxq8PbInJjrfrXn
	SmLxOPZza88hW/7q7IUgf9Ak9QCjiUB8oiWuqDwDmk5PLk1tXfyV84DTuLJrMvCO
	ZU2fen8BhyMbWd3h51ZOMzeCaM1AnehzqorVIlor4njR0LvABk2YRl2O6p8p2wfz
	ovLbxQ==
Received: from mail-yw1-f199.google.com (mail-yw1-f199.google.com [209.85.128.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j94jrhsad-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-acpi@vger.kernel.org>; Mon, 30 Nov 2026 14:48:11 +0000 (GMT)
Received: by mail-yw1-f199.google.com with SMTP id 00721157ae682-8b4fc2d32caso144867707b3.2
        for <linux-acpi@vger.kernel.org>; Mon, 30 Nov 2026 06:48:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796050091; x=1796654891; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=itd8Y+uchN2HJrYq4RSPlfZt/iDxc9zWsOFSO8a/jcY=;
        b=du2IZNtMJAX82lCbzkBbjEno9JuepPB1vzEFTLcN14tVNV2+Ksa5032jDa8Ki/UUCg
         V4kK2NC2itAOJMSw9HF6cnqHZQz5RpitrXu/XUhpVPuPQFl3opUkcWed0kUB3uNP5LiN
         0+ib4+/Mf+rdc4HLZWKeu0M4xEsg8AQ4bxO2g1G+KESONSGRpTfXV8okDjTC1uve8hsA
         5jGKgOpNsQ6SiFDveG4v/93D1QQBOUA/c3O6Bdc4ri69cdWVGxMC00wP2wPJMltMtpOB
         WbwdVmFsSgG62+lsS6QdvXNM/uE+eW2Sl6nepCU2MUsZlDuvOMN0z/avsK1gS+KlVky0
         YpZg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796050091; x=1796654891;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=itd8Y+uchN2HJrYq4RSPlfZt/iDxc9zWsOFSO8a/jcY=;
        b=w9+zbbqierBSriCnhuCmd0acW9Oy259RSjtwf1/M4GsRiwnQzYsG3wd+SJ0zECIeH2
         GP77kvd/ZpYVtiiqOG+BHWEmi9lavJLXtW26CQ+7ku7XnGTH8RQx9+gA1xTX6lYOR2NO
         YJHoOnyn0tCf9EtPjUXnAvk7Ybx6Aw+QVRk+Lz8CRRW4nslUse7bnzaDUn0PTsE10Ff4
         AbP/UF0KVrFh+wjl6a/nxNcbqkBVoBkAAU0IxbSVu0FqTYLiqhS1UsxNOFXs5k469TqK
         bvoWfWnEMcmj3+jhfkjJjBQjqoRCjjTJGMOJd2N3CKVuzjpajdqzJPFNq75Oh/31rS2E
         35gQ==
X-Gm-Message-State: APuU4Z/gbh2eXQDcHm4xT24BXsub2Vr7MJ7Gp3Ah2hvJ4d2U0laTHY1N
	2g848FlYTinQUGNdelC1Mhew7S38GLATblF5ThkiwS3FUtrkuahCmIkTTa0IrXKVsbTKICcWKoh
	gvrwxQS1M/jFVmYbLA99xLAo9VQxJurOL+oaZj0l7COmqAyuYJAlrWGpRmB7Sm4qE
X-Gm-Gg: AZFdTZeJ8ucapXXohqlNMUl0cLYJHp3oiq3v0sy8gDVvDtQdjMffsjy6azGmL36grr3
	+Hdl4PYT/ZH5DCyRYz/soK0m1Lo/jXQ7V3EVK2CIVCWdDcthE34Du/u5ol8D7RE9pr6j7ic3TIW
	+/kXtL8k/9p714yTUJ7wXb1Whpffh8v1sfwSYemtlRdRoqsOhyvXKStsU3ApqqxgAOC8+9RFhbo
	fzNch/mLOzpgZNmTfG5kvxDx8zvywsNuKvxK7A3H7dJnBYlaAB1qa9RHBoHTdgrwdB3PzaacTdi
	Wcd+SqJpfg9r/GDM0jnEh1OECkdVdH6d9fu/LAZPt0uPNyIi/G2YSqWDO1xy6K7fS5SxqWtp6hG
	f9YqS2Au/GSe23QStkmxNgS77auQmMLMknTmvX1FxsHGkzDNh8Lxc83B7edlyiTypSzpIglVkTn
	jS3p7xyZd2LhA1MhyrHA7O5jtOHHyp3t/WECUHDrs+Bfyyvy6mDUZOCjlqe7q0N48=
X-Received: by 2002:a05:690c:6986:b0:8b0:a30a:7f05 with SMTP id 00721157ae682-8b5204ef015mr128620077b3.84.1796050090551;
        Mon, 30 Nov 2026 06:48:10 -0800 (PST)
X-Received: by 2002:a05:690c:6986:b0:8b0:a30a:7f05 with SMTP id 00721157ae682-8b5204ef015mr128619547b3.84.1796050089899;
        Mon, 30 Nov 2026 06:48:09 -0800 (PST)
Received: from brgl-qcom.local (2a01cb1d00dc7e0089167b9b97a26c96.ipv6.abo.wanadoo.fr. [2a01:cb1d:dc:7e00:8916:7b9b:97a2:6c96])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6baa397asm65816214f8f.48.2026.11.30.06.48.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 06:48:08 -0800 (PST)
From: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 15:47:55 +0100
Subject: [PATCH v5 06/10] fwnode: define the count_references() fwnode
 operation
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
Message-Id: <20261130-fwnode-for-each-prop-v5-6-2eac6c4937f9@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1638;
 i=bartosz.golaszewski@oss.qualcomm.com; h=from:subject:message-id;
 bh=uLLErtVyyBCCkNg/MASZUF+mZGiOHH8LUrLC/RKjXs4=;
 b=owEBbQKS/ZANAwAKAQWdLsv/NoTDAcsmYgBrDYybO+jNymqH48z4XQYfUmMrJKVLriU9ZfZ9z
 6sC9UXVcWyJAjMEAAEKAB0WIQSR5RMt5bVGHXuiZfwFnS7L/zaEwwUCaw2MmwAKCRAFnS7L/zaE
 w+v+D/9224gn5P42CAWURgLdRxFkMPxN+iRuD+QwfsxJpd9nQy0HNJm7lG2klzDV5Tc8xUCFNLR
 uJry/GCbsJ46IAv/c3Jnp3RvR4t+MhiC/wEo+jmUGTfhbSKH9KDtZWYcQjuqN3nJ/svhQ/W8YLZ
 4dv3j7HzENbC9gM9lVH+iSriIkRNBa/BmRUsXloGj7aNoB6VCJFGpUBOTlKsipmbd2emgE94+Io
 0SL6dXousODGJIeNmli7ClNiVke1N7/GO6EvQoVYGwhgr9klWa87uv1sA4Hj7QxfRV8MGVKEGuB
 4Qo/zzJL1yWN9NSrfAXfKlLHN5G5PcDlw71s1/YLpcjcVZt6IhYiu9MxpKyBjNCYa3qPkthPx/2
 RxSwHE4uMPcFfoqpZvxh5rM0mg4Zx4S4vD5xO7j+lhvP0a2yyMBic592hM9Skr8nESZW23PQd9S
 haZ2eldAnl+aYqNX4qDA5nwPhogqGxdsZDxipMJeU691EhovsxxvqPn+Sx+Euh+3D+qiBPIiEjS
 bsTWJ9VOwKFh0IcVJCMD9wVB++qONdNm2BHss10iA4HQVIUC7iPF4S47s/o++l9/iVzZCz1+Hgg
 NkhRg1BYptJVGotBKFb8lRp1TmP7JPFrN4my27C04t2R9WEKHXJUu7Mxz9MCylSQP9x+JATZFay
 +I7Et08DbtWtLJw==
X-Developer-Key: i=bartosz.golaszewski@oss.qualcomm.com; a=openpgp;
 fpr=169DEB6C0BC3C46013D2C79F11A72EA01471D772
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA1OCBTYWx0ZWRfX4Uj/sGK6Zhtt
 3eE3fqtEwI2pY0FaqP5uX1fnOFWglAFno2HjIPtChBj/NUwUUnx1txCsAeZkmr7jEi2L/NAXMxi
 LwjO63H378REBANrAjqeXF9qo5mncdNxkxBcWOPGuSAi0THzlpicmkwvpAuYLwkehfi2Zl6N6bo
 7EL7Gi9ho3/jri/m8O+6icVHvWMKDVQdrIAPNwGVeN93D0hRZScgzusiivrI6Kg0tPi0K2bF3JV
 gOIQixCu0UuW1rQd93qLH/8kdbep0mezVgO1+PQpeZanK84ChbcUvKjeMAUyqY9WwaBCmqCSapW
 sCgGW2JTagH/g6F48du99mLTPC2h73n3xabifiOjeAlomuu85SuPlvWBPpNqMoTeZPaONNJJS94
 1hLyo0+87lWS0jOoIir5jNN6y159DkNYdFhP4nkUxuRVt5xbrxb1XPsvYgCWEi5jczpaYX47ft2
 Dc1ToxmbuLDaCPAoAdQ==
X-Proofpoint-ORIG-GUID: jIzEZ9rZrn5ydhY8sDJC2uVfVL3eioxe
X-Proofpoint-GUID: jIzEZ9rZrn5ydhY8sDJC2uVfVL3eioxe
X-Authority-Analysis: v=2.4 cv=NepzRGD4 c=1 sm=1 tr=0 ts=6b0d8cab cx=c_pps
 a=72HoHk1woDtn7btP4rdmlg==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22 a=EUspDBNiAAAA:8
 a=pu8Hlg4PHyDR7New1bsA:9 a=QEXdDO2ut3YA:10 a=kA6IBgd4cpdPkAWqgNAz:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA1OCBTYWx0ZWRfX7HdX/8/UojUl
 CJoImPJLbl9t57iP3kJ6NhUhHWT7izjFLBTxh2sDIxwI3v28LNWAh6vyvmpNhPNdmZmm9W2EUF/
 Yd9Fj1ta/x8sOnyl1yjCEezS3jL1J/U=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_04,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 lowpriorityscore=0 malwarescore=0 phishscore=0
 priorityscore=1501 suspectscore=0 clxscore=1015 adultscore=0 spamscore=0
 bulkscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2611300058

Add a new fwnode callback allowing to count all references of given
firmware node.

Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
---
 include/linux/fwnode.h | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/include/linux/fwnode.h b/include/linux/fwnode.h
index 2d7e0b9245d445d473c7317bd27058abe5750b40..15acade60564ddb5f5a48f2235b626466d77dbdf 100644
--- a/include/linux/fwnode.h
+++ b/include/linux/fwnode.h
@@ -137,6 +137,10 @@ struct fwnode_reference_args {
  * @get_parent: Return the parent of an fwnode.
  * @get_next_child_node: Return the next child node in an iteration.
  * @get_named_child_node: Return a child node with a given name.
+ * @count_references: Return the number of references in a property, including
+ *		      empty ones. @nargs_prop names the property in the
+ *		      referenced node holding the number of arguments, if NULL
+ *		      the references have no arguments.
  * @get_reference_args: Return a reference pointed to by a property, with args
  * @graph_get_next_endpoint: Return an endpoint node in an iteration.
  * @graph_get_remote_endpoint: Return the remote endpoint node of a local
@@ -180,6 +184,8 @@ struct fwnode_operations {
 	struct fwnode_handle *
 	(*get_named_child_node)(const struct fwnode_handle *fwnode,
 				const char *name);
+	int (*count_references)(const struct fwnode_handle *fwnode,
+				const char *prop, const char *nargs_prop);
 	int (*get_reference_args)(const struct fwnode_handle *fwnode,
 				  const char *prop, const char *nargs_prop,
 				  unsigned int nargs, unsigned int index,

-- 
2.47.3

