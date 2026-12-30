Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.165.32
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798630750;
	b=WNd+J05ZoG+TBOVtufKRM0OsvUJ3ikaAertmPO4FM6+bh/86dF/zIxIHXrIu+psgaBxS
	 s6irRKoKjAVyjmGavKdatx2sqcxSksXPpqmOsHrcSwm+E5crtzO8ydsvsEvJf2OV07FG+
	 ki6hT86gMfZmAfUPN1kgRGo4nQ1k1Sz6iF8EWfMkKZw9fmvHdqy4hhGpQxaySrPbjz9Us
	 bO7X/l0kwTu9GL+BVhoZyT0wlxNFy2llHP4mdkR1iya871k5vEJk7cwSQqDPtu9qR2jnH
	 gfujs6Y1mXOPN3SnIkwtgkZ40MaOOSQYRcR15LOpg71YE2afW8WRb4e6EhrfKXpAWkQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798630750;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 DKIM-Signature:Received:Received:From:To:CC:Subject:Thread-Topic:
	 Thread-Index:Date:Message-ID:References:In-Reply-To:Accept-Language:
	 Content-Language:X-MS-Has-Attach:X-MS-TNEF-Correlator:msip_labels:
	 x-ms-publictraffictype:x-ms-traffictypediagnostic:
	 x-ms-office365-filtering-correlation-id:x-ms-exchange-senderadcheck:
	 x-ms-exchange-antispam-relay:x-microsoft-antispam:
	 x-microsoft-antispam-message-info:x-forefront-antispam-report:
	 x-ms-exchange-antispam-messagedata-chunkcount:
	 x-ms-exchange-antispam-messagedata-0:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:
	 X-Exchange-RoutingPolicyChecked:
	 X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-AuthAs:X-MS-Exchange-CrossTenant-AuthSource:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-originalarrivaltime:
	 X-MS-Exchange-CrossTenant-fromentityheader:
	 X-MS-Exchange-CrossTenant-id:X-MS-Exchange-CrossTenant-mailboxtype:
	 X-MS-Exchange-CrossTenant-userprincipalname:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Info;
	bh=in5icS4KLqKOzK5Po+YtwvVay68qNnMaIhPxaJr1VB8=;
	b=L+Mamg6mB3HRgcnHfkSkQUw7WEIckAW83SwroydSUXEuoA5CDer/944oFcODrCKtSGjU
	 aE2Xs+hrvUqQ4WFJI57hRv1SnLkpr0H2k7nStO60fcHnMNfxrWZgJP+Sbi3V47QkAD5i3
	 qn3zhWLs03HJ+TRyJRBNLoImfE4UiST9/9u+nb75nZ3Vyh8CaS9GxMMeN5p2kmhM5o+bB
	 X295xPgv/I7Si8zSN8R8NjuiBB/8MmmfEQphEF/Cwf+Khw4SiJjeQmW7+Vm4qm5f81eiO
	 KQRdHGx2RfOMUCiroowXfmfdeZbbdrLL7SL6M5aJC+uPnfrlBnQG2jjcYJ3EV5w1Aeg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oracle.com;
	spf=pass smtp.mailfrom=oracle.com;
	dkim=pass header.d=oracle.com header.i=@oracle.com header.a=rsa-sha256 header.s=corp-2026-11-19 header.b=JhwSx6ly;
	dkim=pass header.d=oracle.onmicrosoft.com header.i=@oracle.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-oracle-onmicrosoft-com header.b=SmSaw0qQ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.165.32
Received: from mx0a-00069f02.pphosted.com (mx0a-00069f02.pphosted.com [205.220.165.32])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1AD41606A682;
	Wed, 30 Dec 2026 11:39:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1AD41606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=oracle.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oracle.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=oracle.com header.i=@oracle.com header.a=rsa-sha256 header.s=corp-2026-11-19 header.b=JhwSx6ly;
	dkim=pass (1024-bit key) header.d=oracle.onmicrosoft.com header.i=@oracle.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-oracle-onmicrosoft-com header.b=SmSaw0qQ
Received: from pps.filterd (m0246629.ppops.net [127.0.0.1])
	by mx0b-00069f02.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BUBKvmi587278;
	Wed, 30 Dec 2026 11:38:38 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	corp-2026-11-19; bh=in5icS4KLqKOzK5Po+YtwvVay68qNnMaIhPxaJr1VB8=; b=
	JhwSx6ly3ScTVtDmPJtOdaZhs1yHZm7Z7FkjUbpBSyAif3aawu7PckvQA68P3GRC
	r0z3W4FrUrP1RyE/ckJjyGR8f1frjQZWXJLoLZdg4lAYd6j0E28fE0lNFBb5jRS8
	T8zIz4YYWFL9rHimc0ZCH0FkokEFcVGBqzQsIpYsz60pzbP682LFiRmHlWMbh3G4
	/uNzycpuuBvI3N9HBjR+9ltSY48VUyISui5KPJlTuswL+6DFrracCjOQYE0YoROf
	fKfbmCxaS15xik4M7JTrQdGowMyVzYSzh2LOOFPmI98TDNLTTCxgSNnzef5Ly94d
	0gr54L5Z95MES01Vgnm6WA==
Received: from phxpaimrmta03.imrmtpd1.prodappphxaev1.oraclevcn.com (phxpaimrmta03.appoci.oracle.com [138.1.37.129])
	by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 4jt5f7bjuf-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NO);
	Wed, 30 Dec 2026 11:38:37 +0000 (GMT)
Received: from pps.filterd (phxpaimrmta03.imrmtpd1.prodappphxaev1.oraclevcn.com [127.0.0.1])
	by phxpaimrmta03.imrmtpd1.prodappphxaev1.oraclevcn.com (8.18.1.11/8.18.1.11) with ESMTP id 6BUAAbok1256539;
	Wed, 30 Dec 2026 11:38:37 GMT
Received: from bn1pr04cu002.outbound.protection.outlook.com (mail-eastus2azon11010011.outbound.protection.outlook.com [52.101.56.11])
	by phxpaimrmta03.imrmtpd1.prodappphxaev1.oraclevcn.com (PPS) with ESMTPS id 4jvyykhdbj-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=FAIL);
	Wed, 30 Dec 2026 11:38:37 +0000 (GMT)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=sjRxJ+XFuOdWdltiZYim5okbMUCp0pUYn9rueRHwi13CTAn/n+m5IzVx9S0IL6+LTb9+t+GoAlDJRsm8dafOJq0TajSxEhYoUIh+LsPyQCvlbvJNPIONcvuWESheOBDe4+0PTLxOA0toArSaLT5oMrK0kKbY6cX3JlcVqXeXR25W2s7GzGWnJ9GjCIszvhwjaVm7vKnvn+7lMBbz/iuccx9t0AAcSMa5oKvSFQh3haID4PGGdJ9V2pR52NhI4thbhyKrnNhumcW+Eskd6eN1RKpCC3+QVplKS30aZQL/DgbeEmXMvtjp9e7ND0E4zTAiUjuhu/fOrvJPAh0p4JHPyg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=in5icS4KLqKOzK5Po+YtwvVay68qNnMaIhPxaJr1VB8=;
 b=wslKQ1HccoFxyqPw5DqZtSb/pHUtRzW/rqQ+wml+5ihnL29boZaKzuADAor5oEKyT3f5jjRFeyvN+c/Rm/Lxq0TVtfCiOFK8q2vbWvvSKn+MuxhSEu15uBnuRlUlSqIqQpQhUdRJ3g+K9ugW2fa8P2hpYViJo160ST2e5X+WYC+ZVAbR96YlfnIZKIa41k3+e7/CIjKooxzfNErmr0SbxjJhFxggJ1TVqsHWu7g0ferSdKxkOlTcT3eSl+huonPF8wWmkl2dDwNwVTRAeXJ0Ot4YOSiYYrAsQJpsxggPsqXLgqbUIZMaEX+9TElLsiONe09gsoOfvqzPqHkHnAIXhA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=in5icS4KLqKOzK5Po+YtwvVay68qNnMaIhPxaJr1VB8=;
 b=SmSaw0qQgz6uNb9hUL7yTwS40RwNrUD2aDmwnWUFc5WCv3N9ZavpiBoFcS6OzuFf1tP60ikhpfEQ+lAssewVpMM4n46xYpPzi17rsBTkKHCaN8n/ppyTC2G7AvzCENHALa4m2t91kTVeu0W8u3QK0Sz/ePVlQ8UoSivX5/W149A=
Received: from DS7PR10MB4990.namprd10.prod.outlook.com (2603:10b6:5:3a5::8) by
 CO6PR10MB5791.namprd10.prod.outlook.com (2603:10b6:303:14c::22) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.779.9; Wed, 30 Dec
 2026 11:38:32 +0000
Received: from DS7PR10MB4990.namprd10.prod.outlook.com
 ([fe80::48cd:32fd:985e:239e]) by DS7PR10MB4990.namprd10.prod.outlook.com
 ([fe80::48cd:32fd:985e:239e%2]) with mapi id 15.21.0779.007; Wed, 30 Dec 2026
 11:38:32 +0000
From: Partha Satapathy <partha.satapathy@oracle.com>
To: "David Hildenbrand (Arm)" <david@kernel.org>,
        "Rafael J . Wysocki"
	<rafael@kernel.org>,
        Shuah Khan <shuah@kernel.org>
CC: Len Brown <lenb@kernel.org>, Oscar Salvador <osalvador@suse.de>,
        Greg
 Kroah-Hartman <gregkh@linuxfoundation.org>,
        Andrew Morton
	<akpm@linux-foundation.org>,
        Lorenzo Stoakes <ljs@kernel.org>,
        "Liam R .
 Howlett" <liam@infradead.org>,
        Vlastimil Babka <vbabka@suse.cz>, Mike
 Rapoport <rppt@kernel.org>,
        Suren Baghdasaryan <surenb@google.com>,
        Michal
 Hocko <mhocko@suse.com>,
        "linux-acpi@vger.kernel.org"
	<linux-acpi@vger.kernel.org>,
        "linux-mm@kvack.org" <linux-mm@kvack.org>,
        "linux-kselftest@vger.kernel.org" <linux-kselftest@vger.kernel.org>,
        "linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>
Subject: RE: [External] : Re: [PATCH 0/4] ACPI: prevent memory onlining during
 dock undock
Thread-Topic: [External] : Re: [PATCH 0/4] ACPI: prevent memory onlining
 during dock undock
Thread-Index: AQHdl17j9/+/+BLY/0GeY1Q7NR6iFbd0MPeAgAFEgzA=
Date: Wed, 30 Dec 2026 11:38:32 +0000
Message-ID:
 <DS7PR10MB49900CDE3540B09EF55FDE9BE020A@DS7PR10MB4990.namprd10.prod.outlook.com>
References: <20261229063605.3697802-1-partha.satapathy@oracle.com>
 <8efaa3e2-e73a-44a9-a27f-d08128aba088@kernel.org>
In-Reply-To: <8efaa3e2-e73a-44a9-a27f-d08128aba088@kernel.org>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
msip_labels:
 MSIP_Label_94b7886c-3e74-443c-a58e-890de065ec46_Enabled=True;MSIP_Label_94b7886c-3e74-443c-a58e-890de065ec46_SiteId=4e2c6054-71cb-48f1-bd6c-3a9705aca71b;MSIP_Label_94b7886c-3e74-443c-a58e-890de065ec46_SetDate=2026-12-30T11:37:11.0000000Z;MSIP_Label_94b7886c-3e74-443c-a58e-890de065ec46_Name=Restricted-Including
 External
 Recipients;MSIP_Label_94b7886c-3e74-443c-a58e-890de065ec46_ContentBits=3;MSIP_Label_94b7886c-3e74-443c-a58e-890de065ec46_Method=Standard
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oracle.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: DS7PR10MB4990:EE_|CO6PR10MB5791:EE_
x-ms-office365-filtering-correlation-id: 9dc3e895-3d3e-430e-a38c-08df66696e90
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|1800799024|366016|23010399003|376014|7416014|261223233116899003|18002099003|22082099003|10067099003|38070700021|261021121427099003|261022075727099003|261021123027099003|261026140227099003|261022105027099003|261026121527099003|261028144727099003|261102123227099003|6133799003|56012099006|4143699003;
x-microsoft-antispam-message-info:
 WFAMRqt7gS4A309kfBN612SY+29HbUlIOk9B1gJDsgs0raKWUFqIY8R7IB/747E+MNl9oEgUBepbGIzS11TwTRhDlD8MR5of6wMSopj5vpvdo/JgPJZI3A44twZO1I99fJJ9OGnOIZh4incLjZ2HsJhrREFcA55z3kw7MEdV0DTKHHwxu8izjmve+Cn7zRtFOv2G7nQ0eFgaplksQZw98c2FUtFCkVPy4+SCBUven7MlETHUWO866MzAKIka4m/bUV1Pj7CzSjmWY7fDoydAI0GoSWhD/HkQAybt1m9S19StRjkOfnjxDwi3JoFT8ed6m4TBtVaNbri5RUZsoU4J400VYXra8XF++FvU2gHFwhfaHu1YR3h5AN5nX57hr6cl7AK13iLBdoAs84FNQiDFZ/XoZrMsTaKyZ4AaKbB5bisynLBcdUVOdXNqMWOtk5unEr+6GGyqS0CWTy/OYF5uEoeuL7fpArjBS2wFHUTcV6FSK1OGOuW+yJvW1m3u3GY10q+iB6+MxJJ7ULolf9B8koaeVgzrsoKiM8Y6cRoIO194dHwjGSz8YejQ9XEKlNeDLFcoSXFsNLdlGb+U0SKbMBYHhs7Xb9b2yNFufXb2Iidoum16f+fGOKOU808Cs5F24j9aJb75FXS9pahgy+ZqlXqdtxsnl5x30/JFWHZzkqSxWVo+vGv+cLBjatfJPxmouQgmTsR5zSDBSk4pBL/kUrU7bnsqj7iR8i51InXYyPc=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DS7PR10MB4990.namprd10.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(366016)(23010399003)(376014)(7416014)(261223233116899003)(18002099003)(22082099003)(10067099003)(38070700021)(261021121427099003)(261022075727099003)(261021123027099003)(261026140227099003)(261022105027099003)(261026121527099003)(261028144727099003)(261102123227099003)(6133799003)(56012099006)(4143699003);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?utf-8?B?bi9MR2c0NjRtL1VYcU1QWmNzRFQ1TCtJYWNhR2l5WXZObEh3UWh1NmwrTGRU?=
 =?utf-8?B?NEE4VkZXSFVPYVZhTHY2QzhhOThZRWRyMGpxd0V6MWtmYmdISTNEU3FFdHkv?=
 =?utf-8?B?WEcrTlBrQ3NXYmF6QVNKODdBTXprcXVrLythVmdHSE1oM1ByOWtMUGt2UFo0?=
 =?utf-8?B?V3Rqb1B3UjM4VG0wbmRMTm5sNExEbEFWTGxZUjZ5RXlBbEU3QlYzbGVmYlc1?=
 =?utf-8?B?ZS9rZ1pIWldzOVl6cWNTOE9zY2NOLzZldG5PYzk4QktuamdWMUdMR2VyNGlu?=
 =?utf-8?B?c0duMnZ6eVJZTENCTElMVFJvZlhwQWdyTHlzWkFkRnJBZ01sV3FUN3VGOGsx?=
 =?utf-8?B?YUNYNVNabytLZHFab2MxanlYRWJrSWZucm94RnptK1kyUnhDZktQOTRiVU93?=
 =?utf-8?B?WkhObWpaZnEvNng0RnJJVlZLblZ6U0g5RmVGYmFOTHJJK2UxOEJ0SER4ZHgx?=
 =?utf-8?B?MnpUbDc2L2VZaXBET2Q2SUZRY2ZWOWVmMHBVaEF3enJxbyszejUyUU5YMEJk?=
 =?utf-8?B?U1JJKy94WDQyREFEYW9GdVFNWXpmNldXYi9UWFh3NFREalhOQkVvNHhpdjFu?=
 =?utf-8?B?OGlnY01BYkhBVWI1VXdsVlhjUGRqUVpieFp5TUpUVXNXamxBRmg4MjdRUlZX?=
 =?utf-8?B?VEFYUVRPNzBCMDU4MnlBdGVZN3dDYzRpaGs3UUwxUUJhK1o4bEE2NGRHSCs1?=
 =?utf-8?B?Y1RzN2tWTnYrUm5ZZzVzQ0k0M2dhU3BpMTVrQVh6SUFLSWNIUkQrZzJHcXJ0?=
 =?utf-8?B?YVltc1JBeURWV05HbzJUbmxsRWt1TGNLSDI2QnNGa2c0TWExUE9FY0ltdEYz?=
 =?utf-8?B?SDQ4SnFIZDNMRXFlR3R3a2lxT2VrcGNEZ3J2TTBjSURvRUhBd2dKVm11aFBJ?=
 =?utf-8?B?TEN0alUzK1hTZzBLd3NicnltOXlsWkFGblNmSEZBYythbUxHM2lBeFB2dnZY?=
 =?utf-8?B?QXN5TkhSZTNCSEhFVTBpaG01NzA3dFc1QWFNQU14RUJMcGxHK09KTVRQWmtF?=
 =?utf-8?B?RlllWVJTMzJzTE5ERkRvdDVvVXQrOW13UDB3SDBTcUtiU2Fva01sZ0xDWmJB?=
 =?utf-8?B?T3h2YUJaOVpjRHM5NGJJdWtYUGlHUUpXMVBDMWtRYU9HdUdmT1JBMGdPbDQ4?=
 =?utf-8?B?cHFkZFBkYTQ0NVQrNXVOV2RUU2kzdk5QQWpzbzZRbEo4QW1HUFdSaDFvQ2lT?=
 =?utf-8?B?RVVJS285Mm1BenpycWVBaFhGajVTcDZDZVRGdWx1VnplLy9CbHFsSTFnemt5?=
 =?utf-8?B?UnpVZUl6ckxMRUFOZFlIRmpWUnU5Myt3a3pJeUpHM3M1U3IyUm5PZ25iZjVF?=
 =?utf-8?B?dnh6ODV2SGhFU2VURFlpL0xqYlI4UnVQS2JkWFlKcU5nMG5Ba0xkTHNQVWkw?=
 =?utf-8?B?QkgvaHZKUmoveC9VcDRMNmYzQ0hqQUlaRS9GT3dBQ292VldUVGxSQS81dVdw?=
 =?utf-8?B?dFNiUGhPY0ZoWjRzejlEMTBJZUJRU0Zramdwb3JNc3ZCRU9WS0ZvQWNlMkVk?=
 =?utf-8?B?VkJScVIxUFRISUI0TjVEUXdybHJrTVdMSE5IMlJweTQ4TFFPQ2ZSMUFyaUxv?=
 =?utf-8?B?NC9mK2pyQnNpS1kzVDk2TmtNWW5yMFlqVHhnaXE4Rkc1THFDMkE2ckdERFo1?=
 =?utf-8?B?em5FWnF2SUJvNFN4aE14S2RDOWRPU3ZKRWp6M1VCSjBFTzBSSHh6Z2xVMlFm?=
 =?utf-8?B?OU1FdGo1M1Btb2wrM0pFejEwU3lHd1FKT3NaSUFGTHFTYWwvRWFudzN2MkVJ?=
 =?utf-8?B?d2FNL2RCeGNKZ2JtZlhXK2gycTJ4UmRIaVo0ZlRYYWY5MzJhLzczaU1uKy8r?=
 =?utf-8?B?bFR1azhmWkprelpaRlRzV2xCd3V2UW9aa1lzbkVzdWNVNEhuSkRVdTR3UU9E?=
 =?utf-8?B?TzFOdHlRQURSUys4VWFXQnY1R0t4eE00WVRQREdvYjZlMVlSeTV6cFJud3VL?=
 =?utf-8?B?OWxxaWJCMlQzZUx0WjFySFN5ZERnQW9obUpyWnR5UG5wYzh5RzZWQVNhR2NO?=
 =?utf-8?B?eW1xT0ErMkkzUndrRkNYMFNyRmRqWUxNTWlPdjZuZ3N3d0JoaVFXYTBFZ3Uv?=
 =?utf-8?B?cGk0enJhY09iOVgzRmxCY0RhenlNT3R1d0VtZ2lJOWVDYndXTTZNcyt5VWxo?=
 =?utf-8?B?Nnd1aGNtaXNSeTRqeGVVblNxZUlJMFpBbzVrNTJZZ3UzWXovQzB3ZVhUVDNX?=
 =?utf-8?B?WmVLNkdQU09lV1I1VnpCYzlBekZ5dGh6SGJ3OWtBTnd1NlY5UmdNZUlQWTd1?=
 =?utf-8?B?Mlc0WkNhbnZEaWhFSU5zRFB2N2RXWHBIaHQ4UEsxNFhjaGFZVE4ranNnSnJ3?=
 =?utf-8?B?VXZPbmo0UHpJWTlFNFNMSkkvbkFEZkJuSVFjRnB0aWJ2TGNOUVlBdz09?=
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
X-Mailing-List: linux-acpi@vger.kernel.org
List-Id: <linux-acpi.vger.kernel.org>
List-Post: <mailto:linux-acpi@vger.kernel.org>
List-Help: <mailto:linux-acpi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-acpi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-acpi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-acpi+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked:
	U8DgxvQuxUIxkJPLYHjmHKaMSSLs0BGyoKENRYJsXMZ0fxDvpogY7jaSq0NnwshCf098YSKd+xAVTpTMtvwCs5RsWG7y5DRACH5dBq51NP91nAoA8k8uL+QeM9sCOMDXKXPYTL1gr4etUZunpdiCjWOFtQQ9omPTq6fHazBuq+u1dp3FbRu0E2peZRHbb8KCp9S9CUJYGoFiy2T1ICydfU8kh8oeM7pv4GYP8s2sDJmkVYdlSeJ4RQE2PjOL/V5OmOW1Xis5rrkaJd26D4gqp7Kh76vLUxKwGD7fRH52HwsKxAJdSRWqLP8BeAXHLH2HMcZ5t/jHQAIxrNHLweZPFQ==
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0:
	hWsxz8G9LeTymhkDF5X07+LBFTORU3yZfnWhZqZ9dT08YjnSJ/4yUBjmg3ADLXxjVTnfcALAUZTDBxJ7NHRhz82m7XKpw9zc3XQnn92YhNGy+IZLIlP1axXThPaqwK+vnevvmVt0ciRTIqv6cxZjyKCq3EFeYmoPJsrENad1uYW8ZF3CUfIgyRYP2eHUqg712pGsXwdkkvlkhCNceH+AoLjl9gtLm8ZFJHVmlaC39nTru/Xzp5nwkyu9Inf3JgRXmdOg3WyjdfjhCTYE0+BZ4AyxXPNcupSfqlt94bln15Uoz45qF5KguSr2g2btzgpnUM4E7VKGwqP/ZL7IshgL80HzfBqSt+JeIc2JAMCpZBeWuMg1kAyrpkXNrcS98V5wsTUwT9FN11lHFdHzkCK67BnnNFSUhf6h8xYji+hztaBX24BhNe8zIJy+ajgCsQvf8+TD39E9KzP+KR7zHqlg6xP/bYwqQai+ussFRSlPMucRCIJvhRjcyPZS3Ri3cnj/YnYVT4CcVrqpQqTmUEwNNxDy204pNoPYdMes5wb0lTkMpgx48jY2gebquPEn1YqHUodHh2i3tPtuRn3DhyIDLMqkTOdqYhy02AEHrzbwPnw=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: DS7PR10MB4990.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 9dc3e895-3d3e-430e-a38c-08df66696e90
X-MS-Exchange-CrossTenant-originalarrivaltime: 30 Dec 2026 11:38:32.2018
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: 4dhewwpW8JyTLYBI5dLJmVk5U6YFHj+etlW3X9cX0gJiul3IehNKQL/LHrCPEbxs4y78jiCBoASIC1q8MkuEDgc1Q7/tFh2orZiaG92PG2Q=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CO6PR10MB5791
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-30_02,2026-12-29_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 mlxscore=0
 mlxlogscore=841 adultscore=0 spamscore=0 bulkscore=0 phishscore=0
 lowpriorityscore=0 suspectscore=0 malwarescore=0 classifier=spam adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612300043
X-Proofpoint-ORIG-GUID: fD3PdUvdDqjkI0tqk_28s5uaiTO_Vtmq
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMwMDA0NCBTYWx0ZWRfX47+WG+D7F3FK
 3WJoRySi9WsnprTYsbSBBYj6bPg0vhROLBTi827tjN+qqYR+CynudEXRY0sq5vSjm7vsGtZEP/j
 xA3mE/7f/RSnz61+ppMUYRGoQdIaCOQ67GDdKXOJ5ORe+vxZw6PyvZc+10DA7EuQxM1NhUy4W40
 cIVRu1yVI9JVDwWSxV8tBCm4U6hjAWLh8c0+U4HnUA4syOyZc9hhw0yMqu8DNToa3iLbScphJe8
 iHSCVjAoD0Kr8tpCAz1A1DH43yopK/IjmZeWcbWQaYXpYxCGdFRNvTn1JhyohyZ7vfu+JwWwAqm
 5kSmPZJLZAQiekC8WMmv4TPqs9cQRo3wKLklwP4UWDyIgtLAktkP2LdVny2lbNh5mSsItvG4qlD
 J+HGbWIs2/KrH3DcFR14iZDLMKz7yVfMzadmpWlERDZSeeZrCxPS9sQ2leXVQM8JmXePxjAXfWg
 CQu7eSKoIuAW8trzh7w==
X-Proofpoint-GUID: fD3PdUvdDqjkI0tqk_28s5uaiTO_Vtmq
X-Authority-Analysis: v=2.4 cv=MKH1C8Zl c=1 sm=1 tr=0 ts=6b34ed3d b=1 cx=c_pps
 a=WeWmnZmh0fydH62SvGsd2A==:117 a=WeWmnZmh0fydH62SvGsd2A==:17
 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19
 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=GoEa3M9JfhUA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=jiCTI4zE5U7BLdzWsZGv:22 a=EIcjfB9IiI4px24ztqRk:22
 a=VwQbUJbxAAAA:8 a=yPCof4ZbAAAA:8 a=ag1SF4gXAAAA:8 a=Z4Rwk6OoAAAA:8
 a=JfrnYn6hAAAA:8 a=1XWaLZrsAAAA:8 a=iox4zFpeAAAA:8 a=37rDS-QxAAAA:8
 a=9toU1BzxQghzk8aKMrcA:9 a=QEXdDO2ut3YA:10 a=WmVTiCyuxqgg3mnwYu6p:22
 a=Yupwre4RP9_Eg_Bd0iYG:22 a=HkZW87K1Qel5hWWM3VKY:22 a=1CNFftbPRP8L7MoqJWF3:22
 a=WzC6qhA0u3u7Ye7llzcV:22 a=k1Nq6YrhK2t884LQW06G:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMwMDA0NCBTYWx0ZWRfXyo8Cya/po23J
 dwikdRmPvcln9/7s1apZ/9BDGNRl9paK8nTioDBy8kwL4ctmj1zZrE2by574dSUs2k+qPKVB7Ow
 YEToVxvybNuARMQEYOeRJOSPBZNkusAWgLDWUL6gkUaKCwSxhtyc

T3JhY2xlIENvbmZpZGVudGlhbA0KDQoNCkhpIERhdmlkLA0KDQpUaGFua3MgZm9yIHRoZSBxdWVz
dGlvbi4NCg0KVGhpcyB3YXMgcmVwcm9kdWNlZCB3aXRoIGEgc3ludGhldGljIFFFTVUvQUNQSSB0
ZXN0IGZpeHR1cmUuIEkgZG8gbm90DQpjdXJyZW50bHkgaGF2ZSBldmlkZW5jZSBvZiBzaGlwcGlu
ZyBoYXJkd2FyZSB0aGF0IGltcGxlbWVudHMgYSBub3RlYm9vaw0KZG9jayBjb250YWluaW5nIGEg
RElNTSwgb3Igb3RoZXJ3aXNlIG1ha2VzIGFuIEFDUEkgbWVtb3J5LWhvdHBsdWcgZGV2aWNlDQph
IGRvY2stZGVwZW5kZW50IGRldmljZS4NCg0KVGhlIGZpeHR1cmUgY29tYmluZXMgUUVNVSdzIG5v
cm1hbCBBQ1BJIG1lbW9yeS1ob3RwbHVnIGRldmljZSAoUE5QMEM4MCkNCndpdGggYSB0ZXN0IFNT
RFQsIGZvciBleDogdGhlIGRvY2suYW1sIGZpbGUgdXNlZCBieSB0aGUgcmVwcm9kdWNlci4NClRo
YXQgU1NEVCBkZWZpbmVzIGEgc3ludGhldGljIGRvY2sgZGV2aWNlIGFuZCBhZGRzIGFuIF9FSkQg
cmVsYXRpb25zaGlwDQpmcm9tIFFFTVUncyBtZW1vcnkgZGV2aWNlIHRvIHRoYXQgZG9jay4NCg0K
V2l0aCB0aGlzIHRlc3QgU1NEVCBpbnN0YWxsZWQsIGd1ZXN0IHVzZXIgc3BhY2UgY2FuIHRyaWdn
ZXIgYSBrZXJuZWwgY3Jhc2g6DQpvbmUgdGFzayBvbmxpbmVzIGFuIG9mZmxpbmUgbWVtb3J5IGJs
b2NrIHdoaWxlIGFub3RoZXIgd3JpdGVzIHRvIHRoZQ0KZG9jaydzIHVuZG9jayBzeXNmcyBhdHRy
aWJ1dGUuIFRoZSBsYXR0ZXIgZWplY3RzIHRoZSBkb2NrLWRlcGVuZGVudCBRRU1VDQptZW1vcnkg
ZGV2aWNlLCBhbmQgdGhlIG92ZXJsYXAgY2FuIGNvcnJ1cHQgYnVkZHkgYWxsb2NhdG9yIGZyZWUg
bGlzdHMuDQoNClRoaXMgaXMgYSBkZWxpYmVyYXRlbHkgY29uc3RydWN0ZWQgQUNQSSBuYW1lc3Bh
Y2UgcmF0aGVyIHRoYW4gYSByZXBvcnQNCmZyb20gYSBzcGVjaWZpYyBwaHlzaWNhbCBwbGF0Zm9y
bS4gSXQgZXhlcmNpc2VzIGV4aXN0aW5nIEFDUEkgZG9jayBhbmQNCm1lbW9yeS1ob3RwbHVnIHNl
bWFudGljcywgaG93ZXZlcjogd2hlbiBhIGRvY2stZGVwZW5kZW50IEFDUEkgbWVtb3J5DQpkZXZp
Y2UgaXMgZWplY3RlZDsgdGhlIGN1cnJlbnQgY29kZSBwZXJtaXRzIGd1ZXN0IHVzZXIgc3BhY2Ug
dG8gcmFjZSBpdHMNCnJlbW92YWwgd2l0aCBtZW1vcnkgb24gbGluaW5nIGFuZCBjb3JydXB0IGFs
bG9jYXRvciBzdGF0ZS4NCg0KVGhhbmtzLA0KUGFydGhhDQoNCg0KT3JhY2xlIENvbmZpZGVudGlh
bA0KLS0tLS1PcmlnaW5hbCBNZXNzYWdlLS0tLS0NCkZyb206IERhdmlkIEhpbGRlbmJyYW5kIChB
cm0pIDxkYXZpZEBrZXJuZWwub3JnPg0KU2VudDogMjkgRGVjZW1iZXIgMjAyNiAyMTo0Ng0KVG86
IFBhcnRoYSBTYXRhcGF0aHkgPHBhcnRoYS5zYXRhcGF0aHlAb3JhY2xlLmNvbT47IFJhZmFlbCBK
IC4gV3lzb2NraSA8cmFmYWVsQGtlcm5lbC5vcmc+OyBTaHVhaCBLaGFuIDxzaHVhaEBrZXJuZWwu
b3JnPg0KQ2M6IExlbiBCcm93biA8bGVuYkBrZXJuZWwub3JnPjsgT3NjYXIgU2FsdmFkb3IgPG9z
YWx2YWRvckBzdXNlLmRlPjsgR3JlZyBLcm9haC1IYXJ0bWFuIDxncmVna2hAbGludXhmb3VuZGF0
aW9uLm9yZz47IEFuZHJldyBNb3J0b24gPGFrcG1AbGludXgtZm91bmRhdGlvbi5vcmc+OyBMb3Jl
bnpvIFN0b2FrZXMgPGxqc0BrZXJuZWwub3JnPjsgTGlhbSBSIC4gSG93bGV0dCA8bGlhbUBpbmZy
YWRlYWQub3JnPjsgVmxhc3RpbWlsIEJhYmthIDx2YmFia2FAc3VzZS5jej47IE1pa2UgUmFwb3Bv
cnQgPHJwcHRAa2VybmVsLm9yZz47IFN1cmVuIEJhZ2hkYXNhcnlhbiA8c3VyZW5iQGdvb2dsZS5j
b20+OyBNaWNoYWwgSG9ja28gPG1ob2Nrb0BzdXNlLmNvbT47IGxpbnV4LWFjcGlAdmdlci5rZXJu
ZWwub3JnOyBsaW51eC1tbUBrdmFjay5vcmc7IGxpbnV4LWtzZWxmdGVzdEB2Z2VyLmtlcm5lbC5v
cmc7IGxpbnV4LWtlcm5lbEB2Z2VyLmtlcm5lbC5vcmcNClN1YmplY3Q6IFtFeHRlcm5hbF0gOiBS
ZTogW1BBVENIIDAvNF0gQUNQSTogcHJldmVudCBtZW1vcnkgb25saW5pbmcgZHVyaW5nIGRvY2sg
dW5kb2NrDQoNCk9uIDEyLzI5LzI2IDA3OjM2LCBQYXJ0aGEgU2F0YXBhdGh5IHdyb3RlOg0KPiBG
cm9tOiBQYXJ0aGEgU2FyYXRoaSBTYXRhcGF0aHkgPHBhcnRoYS5zYXRhcGF0aHlAb3JhY2xlLmNv
bT4NCj4NCj4gSGksDQo+DQo+IFRoaXMgc2VyaWVzIGZpeGVzIGFuIEFDUEkgZG9jay1lamVjdCB2
ZXJzdXMgbWVtb3J5LW9ubGluaW5nIHJhY2UuICBBDQo+IGRvY2sgbWF5IGhhdmUgYW4gQUNQSSBt
ZW1vcnkgZGV2aWNlIGFzIGEgZGVwZW5kZW50IGRldmljZSB0aHJvdWdoIF9FSkQuDQoNCldoYXQg
a2luZCBvZiBoYXJkd2FyZSBhcmUgd2UgdGFsa2luZyBhYm91dD8gV2hhdCBraW5kIG9mIGRvY2sg
YXJlIHdlIHRhbGtpbmcgYWJvdXQ/IEEgbm90ZWJvb2sgbGlrZSBkb2NrIHdpdGggYSBESU1NIGlu
IGl0Pw0KDQpQbGVhc2UgcHJvdmlkZSBtb3JlIGRldGFpbHMsIHNvIEkga25vdyB3aGV0aGVyIHRo
YXQgaXMgcmVhbCBvciBldmVuIHNvbWV0aGluZyB3ZSBjYXJlIGFib3V0Lg0KDQotLQ0KQ2hlZXJz
LA0KDQpEYXZpZA0K
