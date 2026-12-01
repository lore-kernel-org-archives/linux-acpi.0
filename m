Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=67.231.157.77
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796150208;
	b=APjmZfpLz4yeWX4eKhchNM+tLiCTNZxxcNB2765MsjuicRhXGxKXlEMO3rV2sfXh6kpW
	 ZmipNGJxeNxblDDeyAkpy3ttpwXV3vi6GUkuS5VW/U9gNRC6OZZGFuRIBHNhEhWmZ6nF0
	 BpKCylxTZQJvMSNaDm1G5kmV6UXXqc+Ve0UHyfLlSaI0UurewZPAK4k4zk092oOsSixds
	 GcSMTlSh1eol6qLPgBc/1/rRSpvu3kQSIXgnc6T1jbFu2iPL/aRKiPhp1whv+6w912iBB
	 /HJjtDoTsRyCs2ZITxhxTZhE8Aqjfla8DuaiHMwabLRIEPllPYqmn3KzJHfEFhv2vTg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796150208;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:From:Subject:
	 Date:Message-Id:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-B4-Tracking:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-Reinject:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Reason;
	bh=t1QGlFOZZpGyiQpAO4pRBBiz0IpVoo4Kgf4AfL3ulyY=;
	b=Ci7s5AKvjq9L+qJOj7bXsXzVTuxiEIXpJSMGA3Hi6vQbzmZhHXFixyQdLNE5QmxvE1O7
	 cYIxp3ZHVtBIu+2fhWKI/lzJRfYHjyeZTbWrFXf5d19tvrEaKVuYhCrRF0GnlimP2bx1n
	 H4P/Byd+WPIQCTFYE/zofIKviAY+vEAYrs2i0mLJS70VUAOgY4rJI+YNlwE08Yzz4tR5K
	 R8DUjxCpGweVyPAcDj5OtoZNUyFmtMZUfrQn/93oqdSfFTyg0/NOjAFhQ3Tpdbw6zYW0K
	 8cRdHjO8xQpBDc1qQfSu1tub1Jrb0umGRV3AmoEWee8cpW6QYxHPRCmWSoF/D3pSC7g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=plexus.com;
	spf=pass smtp.mailfrom=plexus.com;
	dkim=pass header.d=plexus.com header.i=@plexus.com header.a=rsa-sha256 header.s=pps1 header.b=UbcyjvHd;
	arc=none smtp.remote-ip=67.231.157.77
Received: from mx0b-0046e701.pphosted.com (mx0b-0046e701.pphosted.com [67.231.157.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2C376606A31A;
	Tue,  1 Dec 2026 18:36:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2C376606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=plexus.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=plexus.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=plexus.com header.i=@plexus.com header.a=rsa-sha256 header.s=pps1 header.b=UbcyjvHd
Received: from pps.filterd (m0425993.ppops.net [127.0.0.1])
	by mx0b-0046e701.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B1IXMDt282994;
	Tue, 1 Dec 2026 12:36:31 -0600
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=plexus.com; h=cc
	:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=pps1; bh=t1QGlFOZZpGyiQpAO4pRBBiz0Ip
	Voo4Kgf4AfL3ulyY=; b=UbcyjvHdUmKQ+vmxxSiZRVEksw8+bWJfefEhH2QDzve
	WN/PeWZZyy43yFHn+h0MXpqt93ojIJXrfCb75XFGfMNcQAfowMfxiwvdUV4Gm6Su
	MsqiF55DLgh8REht5eXpxOqd1lsEZn24/QWr+RVUsll6tJ+Hj4ivg1Ho7UZlxUiI
	cpqmuPqG2lvOjaE/t5gS3dNf8vl7ZoZSqU/THplBLydPv1/Z8mUQFlAbWgzaWDc/
	SGSTXVUXIiiKC0qHaKlE+HlhaHSFf6rAudVz2qMjr2vWoO8shtKalXxWrtnq/Qni
	CHt97RPN0vCmxdYVRWK2zFOak5R5FC41uVXY9/POK7g==
Received: from intranet-smtp.plexus.com ([64.215.193.254])
	by mx0b-0046e701.pphosted.com (PPS) with ESMTPS id 4j8ewyf2vp-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Tue, 01 Dec 2026 12:36:31 -0600 (CST)
Received: from LNDCL34533.neenah.na.plexus.com (unknown [10.255.48.203])
	by intranet-smtp.plexus.com (Postfix) with ESMTP id 1D0E13C92A;
	Tue,  1 Dec 2026 12:36:30 -0600 (CST)
From: Danny Kaehn <danny.kaehn@plexus.com>
Subject: [PATCH 0/2] Documentation: ACPI: Document CP2112 enumeration
Date: Tue, 01 Dec 2026 12:35:02 -0600
Message-Id: <20261201-cp2112-docs-v1-0-92156113ac84@plexus.com>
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
X-B4-Tracking: v=1; b=H4sIAFYTD2sC/x3MQQqAIBBA0avIrBMcEcWuEi1Cx5qNikIE0t2Tl
 m/x/4BOjanDKgY0urlzyRO4CAjXkU+SHKdBK20R0clQNaKWsYQuQ/LGKeOtQYJZ1EaJn/+27e/
 7AbLTc+1dAAAA
To: "Rafael J. Wysocki" <rafael@kernel.org>, Len Brown <lenb@kernel.org>,
        Andy Shevchenko <andriy.shevchenko@intel.com>
Cc: linux-acpi@vger.kernel.org, linux-kernel@vger.kernel.org,
        Danny Kaehn <danny.kaehn@plexus.com>
X-Mailer: b4 0.14-dev-d4707
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796150104; l=1422;
 i=danny.kaehn@plexus.com; s=20260127; h=from:subject:message-id;
 bh=JPoSbOzG1Gl9vzjoNZZoti9k3JnaK0YdaPBB+fnMr7I=;
 b=vxF5edZqpB19YMabip1PF9z5iUtTvhQbc46NTyziAcqa90PHI/h/YUVsjeF/rXkEFrSf56P43
 ld32c3pRG0qCjRpSb9nTwu+JCBF8Ldt+GNmwypWBdqyROaXOjl9QMo0
X-Developer-Key: i=danny.kaehn@plexus.com; a=ed25519;
 pk=cbcR30mXg2VNyXtpE2SxVSXEDWLYwrxgnPCjJZn6A8s=
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA3MyBTYWx0ZWRfX+Tw+KaZGvFlH
 Nxc3NsIxGQ6udzoLqRYFL5y7/Qon+czwSZBusS9eb23I2xrNa6xsSvgOH6GzNJlPFuEs2rfAixK
 vO0wtWo4WQQyb+QvYqB7K2Cwx41x6Pwvh/IUmYuDCf/aCKEyYBfVlA2jn4xxgVngwt+U8I38QiQ
 8WdV0g9niWojd7Vsrte7IofVGNy6U6iP45INxGliPNz3aSNn1eDzrrOM8AQMzz9T29/57ZB5Lz0
 WShiAz9crWbvR+uqlyx2pXmSNJ+XBjjmWume0GZn4PLrOGLoHJaDI9gWIjgo2zZWu2k9D++jh+5
 scPb/Dknhf/p0wKPbmRk1ojq7Eu02+qC0S3iM/W9B5nKyIuz4R1hGIhigsWCL7uCW1etv8Mcnlp
 vbkWUezP6uAUx8JpRbhGsmbljpvct4iouZmd4uWPfT+V7ZR14JLTf3/g724SBrdUEmt1Fsl/vVM
 AyAVPOfKOqwylQYHZLw==
X-Authority-Analysis: v=2.4 cv=BIQmP1QG c=1 sm=1 tr=0 ts=6b0f13af cx=c_pps
 a=356DXeqjepxy6lyVU6o3hA==:117 a=356DXeqjepxy6lyVU6o3hA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=SL0Da4cj2IsybHzvybfz:22 a=bWp6hkYQOWa87JmFC6wa:22 a=VwQbUJbxAAAA:8
 a=Y_joWELsAAAA:8 a=wTfAPQds5R4Q5AlWLNUA:9 a=QEXdDO2ut3YA:10
 a=g_BQsM8wYJVSTWLOHH1t:22
X-Proofpoint-ORIG-GUID: JN8y8MqCS9TppIOwHHXS2zxI27PMYLe0
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA3MyBTYWx0ZWRfXz3zQ0sNxcF6K
 CUfmJpdM0BCQHegis6isq0oFigYDNtpHigMNQhSbeOOCbEXNUAkHWgBeZRzjV+DgIB2tlt+lq/C
 QnRJ3lTGRi61dVnYRtRt8hPxYbNxg7q4Z1UPgLKRPN5IOxsQHzW9
X-Proofpoint-GUID: BeigBEJ6uBzyibxmBXD_rWg5JsD_q2GK
X-Proofpoint-Spam-Reason: orgsafe

The hid-cp2112 driver supports describing the CP2112 and its I2C and GPIO
functions via ACPI, but there is no documentation of how the device is
expected to be described. Andy requested such documentation in [1].

Following Andy's suggestion in [2], the first patch moves the existing ACPI
I2C muxes document into a new i2c/ subdirectory of the ACPI firmware guide,
and the second patch adds the CP2112 document there, named after its
DeviceTree compatible string.

The example ASL in the CP2112 document compiles with iasl without errors
or warnings, and the firmware-guide htmldocs build without new warnings.

[1]: https://lore.kernel.org/linux-input/autpMnQT8t0Ecu-m@ashevche-desk.local/
[2]: https://lore.kernel.org/linux-input/avN2zfSvXs3OOFX4@ashevche-desk.local/

Signed-off-by: Danny Kaehn <danny.kaehn@plexus.com>
---
Danny Kaehn (2):
      Documentation: ACPI: Move i2c-muxes to i2c/ subdirectory
      Documentation: ACPI: Add Silicon Labs CP2112 enumeration document

 .../firmware-guide/acpi/{ => i2c}/i2c-muxes.rst    |   0
 .../firmware-guide/acpi/i2c/silabs,cp2112.rst      | 123 +++++++++++++++++++++
 Documentation/firmware-guide/acpi/index.rst        |   3 +-
 3 files changed, 125 insertions(+), 1 deletion(-)
---
base-commit: 756a3f9e02913ca1616ee8ed4598b1208ab8e9fb
change-id: 20261117-cp2112-docs-cf947049641e

Best regards,
-- 
Danny Kaehn <danny.kaehn@plexus.com>

