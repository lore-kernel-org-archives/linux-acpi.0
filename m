Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=67.231.157.77
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796150213;
	b=dxvMKpXgnnbgSOHhSjiHaiCeLh8x6XHUhwJeLHVNw80UVfMPLoawfcWCkIXMdAIRxc/p
	 i2LnEzeWCLMDMvMQG1R/I9hGrserNnMd/93SDsldMx1aiyfLW2/6mnWPn/ISIHrpDfx56
	 VIWDvtSV1uDHS0RnmE1gr+vEIOM/heJ0Geae5JnsU+QHGK07V9JXcCAqZBvnXyBxj6IBd
	 8qX+EqDlrrAodvFJQfh6v78HPsGUNvdyKlyJMf9cBYbrJDWr1IpVAYQDlci2XArFVDw66
	 hXaqRcT/KYxOmtvkWXQPELxcJBgCcNhlJZE17kWqKmMssykBL/YhjKJxzq8irhu0jUw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796150213;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Reinject:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Reason;
	bh=v9ylzGk5jsrN/ACuPrSINZ3jHotrkf6ShD2kMfd1fms=;
	b=3sl+U2dFcxeo2I4fhLwB4I3bHcaqqzWI1dTVenGyNN4xw/pEzUivY6Xbapusreo7hAvx
	 oWjbzPNA1EqK4kVbEudoG835dW+e2MUF7/gXYTCiNfOk2p+72OO9+V2hjcybtpuy5PUJp
	 0LZDzBiGkO01Mzh2cwh3PlONV0mZSQ6X4F88uU8Pp7RKevzu/K0uF0RWrGC0FskXVnNmH
	 8pRAsfEt4Fd66FFlJY/iHVsqayibKPcIhi+1jw4O+GOi5jED4/08ZPydtumean/7sLYyJ
	 zlzrP58J/uEeQ3cbi1mxNjwMivGG3X3Lq4j7JuWnin/17bHtRNXQbV4PzKeBIiLsTog==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=plexus.com;
	spf=pass smtp.mailfrom=plexus.com;
	dkim=pass header.d=plexus.com header.i=@plexus.com header.a=rsa-sha256 header.s=pps1 header.b=ThaEoe2t;
	arc=none smtp.remote-ip=67.231.157.77
Received: from mx0b-0046e701.pphosted.com (mx0b-0046e701.pphosted.com [67.231.157.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AAD66606A32D;
	Tue,  1 Dec 2026 18:36:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AAD66606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=plexus.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=plexus.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=plexus.com header.i=@plexus.com header.a=rsa-sha256 header.s=pps1 header.b=ThaEoe2t
Received: from pps.filterd (m0341555.ppops.net [127.0.0.1])
	by mx0b-0046e701.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B1IXF4M2283446;
	Tue, 1 Dec 2026 18:36:31 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=plexus.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=pps1; bh=v9ylz
	Gk5jsrN/ACuPrSINZ3jHotrkf6ShD2kMfd1fms=; b=ThaEoe2trnTE5ok/V2vuH
	8syZxKE5wksf0pWq/m6+o/qiHeBm4UtFVuZ64U525ZyHCjt4CDn8peko4g0maJqF
	yo0AlZoyonYQw4kVBIu/KAJwdPnzFG/1DtDmSfR6TNJSZj/55q/hqMJDGLuQWG0H
	JSCuizZg5VtL5W377ez29tV/Wmwyrgvd+yEcqd4XQ/NJCUg5b0+Mb11QmOzBzn9q
	zC0FNHcIXzqJ2jZesZwOumDhUmykN1cEu6wIwo0uQGuSzgAj6fpIue1xfrJAoBXv
	1p6jVmQTK4OtudNmX+MTCAu/Y0YqNWsm6RyHk0TpEdmRVKr0O8XAhyJ+8xseQp/i
	A==
Received: from intranet-smtp.plexus.com ([64.215.193.254])
	by mx0b-0046e701.pphosted.com (PPS) with ESMTPS id 4j8d72qcnk-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Tue, 01 Dec 2026 18:36:31 +0000 (GMT)
Received: from LNDCL34533.neenah.na.plexus.com (unknown [10.255.48.203])
	by intranet-smtp.plexus.com (Postfix) with ESMTP id 212683F18E;
	Tue,  1 Dec 2026 12:36:30 -0600 (CST)
From: Danny Kaehn <danny.kaehn@plexus.com>
Date: Tue, 01 Dec 2026 12:35:03 -0600
Subject: [PATCH 1/2] Documentation: ACPI: Move i2c-muxes to i2c/
 subdirectory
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
Message-Id: <20261201-cp2112-docs-v1-1-92156113ac84@plexus.com>
References: <20261201-cp2112-docs-v1-0-92156113ac84@plexus.com>
In-Reply-To: <20261201-cp2112-docs-v1-0-92156113ac84@plexus.com>
To: "Rafael J. Wysocki" <rafael@kernel.org>, Len Brown <lenb@kernel.org>,
        Andy Shevchenko <andriy.shevchenko@intel.com>
Cc: linux-acpi@vger.kernel.org, linux-kernel@vger.kernel.org,
        Danny Kaehn <danny.kaehn@plexus.com>
X-Mailer: b4 0.14-dev-d4707
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796150104; l=1392;
 i=danny.kaehn@plexus.com; s=20260127; h=from:subject:message-id;
 bh=voKApeMnYv4AEUACUusPbD1R0WJzVb3bHRdpG0/g6TQ=;
 b=uqg4JUGjvUZJA0p7yVnQ05rTF7268Nk8djrFlT78tqybTKoBHO7bgwa6cQF1x7pJ0Iloqff79
 eA+X3ji3nD2A2ZQq7BMPVp35v4rNALkcNkldM9HRtmf+FMbp5KjY6vI
X-Developer-Key: i=danny.kaehn@plexus.com; a=ed25519;
 pk=cbcR30mXg2VNyXtpE2SxVSXEDWLYwrxgnPCjJZn6A8s=
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA3MyBTYWx0ZWRfX2ap6uY1K6R4n
 sjHNoTSi3kuekfiMEtMpB4rqzSQDcO7OH3kvqD+yiQvKH6Xu6yB+wavjS6xHglM/aoHsdB1axQG
 HTsLewDz3Sle3DxekQXdoqlGUytHZchqX+f29xENVqd88fvG+ppWRhvJBVDma8WpWhP9+jrcS3t
 wPDR3/YOBi6Znl3sW2wvAff7455cRMKZdcsPzS9/dwmFlWgB7zmCO5i00Iu2EVjeTmpUWZtmuIc
 6k3HaL/Dw6WEwDknUPh7e2NBS08aQCfWtcXXO/FnkcyX/qj2z4r2C1OEQO/S8PO7ySRpwXuR3Av
 jEfnOF1iU964rwedkzxglsqYcVI0jn7AtXDxNo+iTfC2AsQ6QVTf6nksIS9JNvgiRFnlUORhvoF
 /0q0xObk38ZFXsMetlvg5Fj3JThZm244C52pctqJuJyJ9td6B0aC43WuVU/l3QZfw7DYEMSaWzA
 QHUXzhzZ5uQc9P5rN2A==
X-Proofpoint-GUID: N__LzNdwmvGUX5Wv0ouNszRKXPTnyVwQ
X-Authority-Analysis: v=2.4 cv=EIGTQFZC c=1 sm=1 tr=0 ts=6b0f13af cx=c_pps
 a=356DXeqjepxy6lyVU6o3hA==:117 a=356DXeqjepxy6lyVU6o3hA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=SL0Da4cj2IsybHzvybfz:22 a=uz2h5BhN_QEJtdgmBzib:22 a=VwQbUJbxAAAA:8
 a=QyXUC8HyAAAA:8 a=Y_joWELsAAAA:8 a=GSjuWK9rmibi6JAr6ZAA:9 a=QEXdDO2ut3YA:10
 a=g_BQsM8wYJVSTWLOHH1t:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA3MyBTYWx0ZWRfX6/6mfxmDr/YB
 GsZspD8W9JTHogTkwfPsai7ZGFrmC51iYn+P34u0Gz9XjUWYFCf5OBE6aLJvu88msmnRis4dgyl
 scdvRpExufz9+j8/nLisdQxHlVFzdyRVESjRoruFON7tM4ydSk4Y
X-Proofpoint-ORIG-GUID: _TIzZ6lG7dGe94hc_8DPDgBDjIOG0XH2
X-Proofpoint-Spam-Reason: orgsafe

Move the ACPI I2C muxes document into a new i2c/ subdirectory of the ACPI
firmware guide, and update the index accordingly. This provides a place
for upcoming documents describing how to enumerate specific I2C-related
hardware via ACPI, which will follow the DeviceTree naming scheme.

No content changes.

Suggested-by: Andy Shevchenko <andriy.shevchenko@intel.com>
Link: https://lore.kernel.org/linux-input/avN2zfSvXs3OOFX4@ashevche-desk.local/
Signed-off-by: Danny Kaehn <danny.kaehn@plexus.com>
---
 Documentation/firmware-guide/acpi/{ => i2c}/i2c-muxes.rst | 0
 Documentation/firmware-guide/acpi/index.rst               | 2 +-
 2 files changed, 1 insertion(+), 1 deletion(-)

diff --git a/Documentation/firmware-guide/acpi/i2c-muxes.rst b/Documentation/firmware-guide/acpi/i2c/i2c-muxes.rst
similarity index 100%
rename from Documentation/firmware-guide/acpi/i2c-muxes.rst
rename to Documentation/firmware-guide/acpi/i2c/i2c-muxes.rst
diff --git a/Documentation/firmware-guide/acpi/index.rst b/Documentation/firmware-guide/acpi/index.rst
index db9eb7229948..cd29e180410e 100644
--- a/Documentation/firmware-guide/acpi/index.rst
+++ b/Documentation/firmware-guide/acpi/index.rst
@@ -22,7 +22,7 @@ ACPI Support
    apei/output_format
    apei/einj
    gpio-properties
-   i2c-muxes
+   i2c/i2c-muxes
    acpi-lid
    lpit
    video_extension

-- 
2.25.1

