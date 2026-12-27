Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.72.65
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798354575;
	b=XyCxzqGCo6V6Q+W79QV/m134glLMr9SoX7+NKQRQWs/XkUSJZVjPN4Br10U33/ivvCij
	 hnmaxQMqFOepoOWYoVPBt1qkfS57MOGxqdMvWJHRKPlGOM34UJGXOolZnL8IRBqkDVpxB
	 oD+/jt+hda8hbiL7pVAbwV2wt/HTVf1HW5EUzTUnGvN5za2XPQ3MEiLR2mPEWw9Yr7CQJ
	 hSGyZ8JkOGTHhFHxUNNWD56NUXCDZvAESD/1fKC2mFqDEMmf0HOtvP4mJFIetstxL8+tm
	 ct0Xmjluxgp0e20ApaKzpLDRPG3gKTugOLAmAGnHUQyeFTtKiUwv0CQxFR/3/91ZhHg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798354575;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Face:Face:In-Reply-To:References:Content-Type:
	 X-ClientProxiedBy:X-Microsoft-Original-Message-ID:MIME-Version:
	 X-MS-Exchange-MessageSentRepresentingType:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=cGacoil/fGde5j+YwdROCjpxN/sFeqNPaZ2eGqatuC8=;
	b=3ABSG+GuZWpdhJrSWkWzSQ3ecJq/d2AcSCBclKcXLKe7Y+cF/IzrsxNUgzH4zrNzNV9s
	 lpzjdZn38o9sL0kBvWaulNz/F+1gxS80JrDhsEG4m5fzAuNtuZbpfo9XJbjvFYL40Dmdw
	 BGvg0SLd5+xDRRKaaSCWEWBsQbW7CshUFeAQTf4B2KObbK23EpM1Nf4hI354/eEJPKXrg
	 GasLwOyfEUJpvTOZqbOt3bZnfkbKiIzbxua3pdEskUOEPTRVEYVzyLc9liksLlLxOtQRD
	 gkYTIQ80ny5WoGk0/Beaya69+5sY6vCDSVIk4VdiqfZHBA4BeYiriOuauV+I7bKw13A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=outlook.com;
	spf=pass smtp.mailfrom=outlook.com;
	dkim=pass header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=cSs1C5F0;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.72.65
Received: from SY5PR01CU010.outbound.protection.outlook.com (mail-australiaeastazolkn19012065.outbound.protection.outlook.com [52.103.72.65])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7F31B606A320;
	Sun, 27 Dec 2026 06:56:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7F31B606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=outlook.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=outlook.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=cSs1C5F0
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=rm1sybPg+d1AJGlcNNmONlMjG0i1IIJVbzJaox1tU8AR+PMn4M/ysR7Hsga2td4iKRHynrvxXVpK+lfm4a6d7JXygyfJ6ob8CJSe0t8zOHYTI75RWfFhaQItMbXdhJX6vcSd5JQUwL0/U097nNBAaJore+T6j6L0fGY47sQhrp2csqdDroUvg707veCMfNwCUClyfuW4g8Pq1s19uGKjTqXpr1YuqmPR1gp/KIO4Nna5LjGuO5UpoxvPSwBNIbU+Q4YhtNHUnce5iqZVJhzKGnkWJBKmPQYFm85JYoxrBi8A8t6vddlgs/uLEyYci1Bga53QWWIRqeEmIn9jeRU4fA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=cGacoil/fGde5j+YwdROCjpxN/sFeqNPaZ2eGqatuC8=;
 b=JPzX3ENB5afHX1O08H1gHUenuwD493MQpf0qei+pWqEHtZMQVoaAbW55aj1wCv9xa0l7Kuo+2yU269Q9bV+wNOqgA9+KucwACc1QSswc0rf4dGH2LMEwIDE7X9G6dy4ivbS82h4zMIdN1Zg9CX7Cm+wqajm6blINxE52zLkzkZhi0bS35APxSq6jwanhB/UW4pU6xCOnjRvQ2lnLSk3uAhZ1I+fQ/rYPsMbI6CIsGodx3AhdsSBRJ++mliwblCELDP3AfkM2ZFOjIOTsE9rsJOiILWkc4NYGz7sQ+hdO3FJuyipBn0Ol23xelOgzrQuTkzMwQ6m/nIVMCjOzOKrM5w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=none; dmarc=none;
 dkim=none; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=outlook.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=cGacoil/fGde5j+YwdROCjpxN/sFeqNPaZ2eGqatuC8=;
 b=cSs1C5F03axsGrTnitr2nFKfFZZkrR6ujxepSCdNiael3niyMH5O8S8x9VQqmvJuWQjtPNrlW1bFYP3PuC+4PbIWmt8ZFOT6z4AjjAfd0pTlFcoYnA1tFLafBOJD29cCZpjsNF24MUP/dejAVMEgWrE0+pxzw6esRo1+gWvvDWDdTPk+oQmxrDzrYCih5c86j2InkoDVeigq2nWXAs7moiL+mhdq9AClcMEA28uG60/GWYWoR/jxDP1SNfKQEYiCAjHd8iAC/uOxRi2lEPFEsrtAOkNoEBuYUhGW0l30DM9qXWs1C3KqQc4JYvaTupKnB1rwzNgdWKCRrVMWTdkwkA==
Received: from SY0P300MB0771.AUSP300.PROD.OUTLOOK.COM (2603:10c6:10:284::7) by
 SY7P300MB0412.AUSP300.PROD.OUTLOOK.COM (2603:10c6:10:287::9) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.755.14; Sun, 27 Dec 2026 06:56:09 +0000
Received: from SY0P300MB0771.AUSP300.PROD.OUTLOOK.COM
 ([fe80::93b8:8610:a0e1:8286]) by SY0P300MB0771.AUSP300.PROD.OUTLOOK.COM
 ([fe80::93b8:8610:a0e1:8286%6]) with mapi id 15.21.0755.013; Sun, 27 Dec 2026
 06:56:09 +0000
From: DeepChirp <DeepChirp@outlook.com>
To: "Rafael J . Wysocki" <rafael@kernel.org>, Len Brown <lenb@kernel.org>,
 linux-acpi@vger.kernel.org, Fedor Rodichev <fedorrodicev@gmail.com>
Cc: Saranya Gopal <saranya.gopal@intel.com>, linux-kernel@vger.kernel.org
Subject:
 Re: [PATCH] ACPI: x86: s2idle: Arm GPE 0x02 for wake on ASUS TUF Gaming F17
 FX707VV
Date: Sun, 27 Dec 2026 14:55:57 +0800
Message-ID:
 <SY0P300MB0771E8AE6271A8219008CAA08823A@SY0P300MB0771.AUSP300.PROD.OUTLOOK.COM>
X-Face:
 #--}4&\,?~QV$[mO@&]Pcp)=,Iz9&,jUhXr,WB2`AphZ.WSuaj6,P\,&}>!?(T'gS(KMn^
 cD.O(HsjeXX[*W~`9lKlS(k/;r[P+Rkd3tNT$g!MC6L)9_XWgg5D"<Ku
Face:
 iVBORw0KGgoAAAANSUhEUgAAADAAAAAwBAMAAAClLOS0AAAAMFBMVEX////29vWOqNbg2eD5
 /f3Mx9S5s8auqbdPa5zEvM+Yk57+/v5JR07Lvr3fakpnstsL1xTMAAAAAW9yTlQBz6J3mgAAAhZJ
 REFUGBnNwcFLk2EcB/Dvy7s5WETvy3QjuuUf4DtedePFatELQYcxmb+9PS9EDtmGO20sNzQFrQ4T
 ukQ81ruTY62aDEryVLcuguxgeAsKI+hmBCF4e9PD6965ztHng/+GjBPD6CXIAFTAE0OPQSAgAyqA
 y3ARhVTlWBoJcRlu4VyGjj0rihLcpNCcRUQsu6CE4ZbAEDFrbTYpySJcvBeJTdLQKABBeosuMcu4
 xYmS6hibF9A1liFmcs6s7Cw3ZHSliCyTE1mMWCaNU4I1T8kQ8aShMmrOxODwsibl2zOt8fY2p5dM
 gmMg1YzsLJZa2ddti1dYAo7g+JxR9vJyQxP5XC43DUeqbGk1D8+/21Aok689gcNqVkITO80FsdNR
 1byWhiPHm4877adLN1qLnRd5rQRH3qx34ojR5ldlol7WGnBEzEYhfrAvbP082NdWrSIcY7XVQvzL
 N+jfrxbgKxXhMNeC9+NyAfrelUEd9XtweBvBpa0AoAuj+q3d+hROVX4kNy8BOCd7RJ+BLmN78oMO
 H7ClGxUJXTfNCHQc0/3ROlx8gdvrOCG+Giigh1F9GMZ1rdrwo5cflZ1PnzfWE+gTfaQpzxX0EavL
 bKr6QMJZd49WFLX65jfOEEdGVgT/R9tW0Mtr20dK1LbtYfS6cPjenr5mz9u/4CKSGtk935CHaogE
 iBJwu7MHQFd30c8TAwT8TQz/2B9qxKeu/jc8owAAAABJRU5ErkJggg==
In-Reply-To: <20261213140633.7889-1-fedorrodicev@gmail.com>
References: <20261213140633.7889-1-fedorrodicev@gmail.com>
Content-Type: multipart/signed; boundary="nextPartlgJUWxxZTVmuJ1pxGP8qCQ";
 micalg="pgp-sha512"; protocol="application/pgp-signature"
X-ClientProxiedBy: PH7PR10CA0020.namprd10.prod.outlook.com
 (2603:10b6:510:23d::18) To SY0P300MB0771.AUSP300.PROD.OUTLOOK.COM
 (2603:10c6:10:284::7)
X-Microsoft-Original-Message-ID: <CaYtji4zSKSgwyGvCVc_hQ@outlook.com>
X-Mailing-List: linux-acpi@vger.kernel.org
List-Id: <linux-acpi.vger.kernel.org>
List-Post: <mailto:linux-acpi@vger.kernel.org>
List-Help: <mailto:linux-acpi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-acpi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-acpi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-acpi+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-MS-Exchange-MessageSentRepresentingType: 1
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SY0P300MB0771:EE_|SY7P300MB0412:EE_
X-MS-Office365-Filtering-Correlation-Id: de9b6545-0d4d-45f6-dc3f-08df63e67c9b
X-Microsoft-Antispam:
	BCL:0;ARA:14566002|25031999004|23021999003|25010399006|4140399003|24021099003|37011999003|12121999013|15080799012|261223233016899003|5072599009|24071999003|39105399006|20031999006|19110799012|8060799015|3412199025|440099028|40105399003;
X-Microsoft-Antispam-Message-Info:
	=?utf-8?B?bW4wOHhRSTFsdHpsVEw4eFVRRmoydkxrT1dYOFl3TldhRHpIci9DVDA1ZnRE?=
 =?utf-8?B?STk1QU1PQUFiTW1kZ2c5ZHNNeWhlRFVCWHdNWXVRR3U3dG1DZE43SUJTbmdr?=
 =?utf-8?B?ZjRGeDM5MzdLRGdmUGxOTHdWVVIyVGtPTVhybEx4OU1VQU9ER3dCc1Rya1JQ?=
 =?utf-8?B?UFlzVzJ0ODN1REpEOE4wN3BFZTVWYmN1UVZzSjJCU0huTU5rWUpoY3lUTklw?=
 =?utf-8?B?Sm5mVVRsK2psSjZqcjRMNU5HSE5rZWxTVkxKTWdlTUN6MlcrUlJIWktGQzZX?=
 =?utf-8?B?RHBVcEd5TmtUcXROZVozWWhVVXpNZ01seXVoYTZUU1BXWkEyM0lZdS9XYXV4?=
 =?utf-8?B?SzlPMk9md0dPM1ExRFFibVYrVEphanh2YUhkWmhrS3Q0aUdzdWU5alVzUHVX?=
 =?utf-8?B?OGR6ZVFXbi91ajVCZTNpWVF1ZzFFelByeTRlRVNObERHV3kwdkR5RXhoNi84?=
 =?utf-8?B?dURCQ3BHaU8wbC94OExSMGt4MWpHUlhzRE1UbmJKNFp3am5DR2poTXcyd0Q5?=
 =?utf-8?B?VGplL2pEQ3Q5d3hZcVViOWVXQ2V6YzJuUXdRcWxGTE1lNVN2MVcwVlQxNWlN?=
 =?utf-8?B?U28xL2RsaVRpdUJsR2wycUd3Z3RRaDhZNGFWUWVJV3A4ZU5NSDlITVViUmpJ?=
 =?utf-8?B?Qm1iNm03T2FVdW91dkhkWitiLy9sSHBSZkJ1TDMzbW1Qa2ZUUnVGWGpJempW?=
 =?utf-8?B?YXdtS2t3RHI2TFZsUGRmRzdnT1IvRENhTzB5cHZVVElMcjVLRzBZa0lYYlRT?=
 =?utf-8?B?WWx6Y2ZYcy8rUkhsLzBWaFE0TVhLNlc1VXRmSDg3TFVUT0Zlek5USjZoQm1W?=
 =?utf-8?B?QXNadCtaK0NzY0VFQnN1UStpQVdmYSsrSjRPaHNwcWNqa0VaRXc2MEtDZHo0?=
 =?utf-8?B?SWNSb0JQNUFlL3VIYVNDN0l2Q2JmdGMxQmVPWmlGSDdhTk5DL3dZQzZwNjlH?=
 =?utf-8?B?ckd4TkI4SzRhalFqUGprRTNWS1RXWkRNZlhOSFAyTHJWdXE2OVZMd0NzRHE0?=
 =?utf-8?B?WWZDL3BSUFdIa000Y1Rwd0R3UWtTanJKc3h0Mkk3Nll6c0s0bGdqVkJZdjVm?=
 =?utf-8?B?cHlUQ0ZpNTFkTHFPeGRpVGVsRE5ZUUxtUXpBeFVXMXdtQVhmTDhPUHFqcXRl?=
 =?utf-8?B?Ry81N25pV3hEdVpjZi9OTmxVM3l6S05UN2g3U3h6V0l5MExuUE1lTkdlNkZt?=
 =?utf-8?B?Vk1QUmozdGJGQmszT0VCRTJ0ZDkrNzNienN4bkVvRDRUZDhVSzFxWHhlbjMv?=
 =?utf-8?B?L2lIanVZa1VuUDhxeHRsR21XemFrbHpZQ1dic0dsNXllNmRmK3NxSERCaDFi?=
 =?utf-8?B?VFVzcjF6VkNKanl5MGIwdmxJOWdlLzhrZXY3WEN5ZlgwU3ozTHRyU29wVllN?=
 =?utf-8?B?RFlOaXZUMkZZMkorb1RRNnlzaUJPRGUxSGc4UU5vbno0TWtmOFBZcnN2dDJj?=
 =?utf-8?B?NWtZTVFaMHN6d0JkWHU5U3VyWGNDdXlraWFsY3dpOTBNUExUamZHN2c2RmZZ?=
 =?utf-8?Q?Hjuh0w=3D?=
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?Tjh5eWlwaUhLTzFaS2lUU0MxVExxMi9ra3lJWHoycnZwK2F4WjZOSzZ1a210?=
 =?utf-8?B?ZldTSlI2ZUl6UjB0azhKMStDeUYyV05wL1dtVEJFM2lRSEJMTENFN3lYSWpC?=
 =?utf-8?B?VjU4aTU1a29aRnB6M3owL1JNTFRod0cxR05wTGhuTktUOHpxMno2SjlVd0RV?=
 =?utf-8?B?YmtibDE1d1RQcU5CdDFZMjE3SWYwT1VhWkxuLzNWaU92RVJYakRhT2Jvc1Y1?=
 =?utf-8?B?cnpGOUhuWEdqVE80dWVhOGZyZXdsRGliOTJWbERyTlBwL20wMGc2UTdzRWJY?=
 =?utf-8?B?L0pyVTRvQ2pFdHB1VnRRVExLNFg1dlIwaGN5ajlsSzdyZXRiT2xBR0M5d1pZ?=
 =?utf-8?B?NnM5aGdzSHB3RmYzOHBhVFlmbFZLbm1HSWlSZXVVYTJxaldTVjNXd0YwS0Na?=
 =?utf-8?B?emw1cjcxcitRUysrVUxZL3JhL0JPekswVVVldmhkOGZ2VFZzZDNrSzhReDFq?=
 =?utf-8?B?eGhpTktSK29TUVQvNTdCRk53NlF1THR2T3ZxZmhGN3RTY2ZsbkVENTZXeS9J?=
 =?utf-8?B?NWQ0SjhUS3ZJQ3VZQ2JiQjRDbjlKZktqa3dMQU1zTGZDV0g2RFdacEZYRUtM?=
 =?utf-8?B?OG9xS2k0Mzhad1A4N1RRTlRWRVg0MUVvb09xNDA1b09hUVIwYm9mYm10cENI?=
 =?utf-8?B?K0JNUmZ4VmplTEJhLytxdWJKVVIvNDh5c0FJZ3pvQktwTmdxNUF4Rmtyc3lq?=
 =?utf-8?B?dUVESTg5YmRnb1NSWXZkV3E5ZVpsbTNNT0ZwaVhrRW81MStXMElPTXNNaStw?=
 =?utf-8?B?Uy9oQzZ4dXlQZG9hT2lHYmhtYXVPbDZiYWdtanJCR1RWUHczZU5HWmsvc1Y4?=
 =?utf-8?B?a001Ti9QWWlnSlJXdmRKbDdPMkpBcEN5Z3ozSVQ3dGRSdktQb2VteEpPdGFV?=
 =?utf-8?B?dTlIK0twanpib3lPMVIvSGEzbXcvM2haaHE0dk9MeGF1WnZFNTVySnBVNG9p?=
 =?utf-8?B?NkExbGdEcjJyN1hSUmVrQzREZXluenlSOENKSm1EcE9ZcFc0VFQ2RjNDd2ZQ?=
 =?utf-8?B?TDkwc2RVbERoQzZuUGtPeFljcEkyNFZvT3IvbkNzbHZPcU9pb2hQYWQzMUFK?=
 =?utf-8?B?M0lEUjBxS0ZoNmhoNTZ5KzdMR1ZYL2VpbkNrMVUvLzI5b01jTWRpczcxcXh1?=
 =?utf-8?B?MEhCZnE5eHArbUVnenE0Q0J6NTI5N3pBaVgwclpPTHZBUzZ2ckttWWk1SDZM?=
 =?utf-8?B?ME1OKzdmR05EckZnWjhhNDQ4bTZBeFJhNGVFUnlMc0p4b3k1cGFscWZwWUJ4?=
 =?utf-8?B?d21HT0VZNnQwYzc2OE0zK0hzbkFSRGpZNEcrVG1BSHU4RXpiMmFXTGJDZ1Bn?=
 =?utf-8?B?NXd0cHR6Z0tqRkZkRUtPcVhlOGFPWXp5U05LR25GMHZIaEY0ZVNaNHJjT3dX?=
 =?utf-8?B?VFJNeGY3cnNhRzQ4WC9na0dlZlMvVEJPbGVFTWhvK3N3cjRWNGtFQTVMNTVH?=
 =?utf-8?B?YithSDZUNUwyK0VtWHJaRDBwMnJNL0RKRzJ1dmtqdmtTTUJXMmFuWDFKUlpa?=
 =?utf-8?B?cXdRL1A1d05hemIyRzZvdUFpVWtHaXZnaVd3cG9GVFNLNXEwL0J2bnBheXFw?=
 =?utf-8?B?TGhGa3lMUnhsc1J3dWRpUDMzYnQ4Y1JBSElDcG1ndElmRmQ0V0pQQjRvM2N4?=
 =?utf-8?B?R0hsaVFjSjQyRXhoOHNRbnpaTkQvMlJkOFFmZW9WZ04xVVQ2aTRZTFBQRnZn?=
 =?utf-8?B?b0FRcWpNZTJYRjBNR3RGYjRSczVzdlpUeUt1WSswRkdkN0FyVXArTWw2UG9n?=
 =?utf-8?B?TEQ4d2J4REFIcmFobnlRK3BRcTdwL0JUMDNMR3Y1ZjJEQ1lFM292bEdCdkZO?=
 =?utf-8?B?RkJpL0Z6c2pvWWVlWlJMODNVejdKc1Rsd0dHd3pmM21DVktkci8zdlkwTVFK?=
 =?utf-8?B?eDFHdk81TUZHbkhGNWJpOW5YZ2lGSUZUYStPbDIrZldNWTBWTldUTTZSZWVS?=
 =?utf-8?Q?7Js2fn0SKSuRBvPq1AeXxkIC9RrCYMMZ?=
X-OriginatorOrg: outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: de9b6545-0d4d-45f6-dc3f-08df63e67c9b
X-MS-Exchange-CrossTenant-AuthSource: SY0P300MB0771.AUSP300.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 27 Dec 2026 06:56:09.7333
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 84df9e7f-e9f6-40af-b435-aaaaaaaaaaaa
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SY7P300MB0412

--nextPartlgJUWxxZTVmuJ1pxGP8qCQ
Content-Transfer-Encoding: 7Bit
Content-Type: text/plain; charset="utf-8"; protected-headers="v1"
From: DeepChirp <DeepChirp@outlook.com>
Cc: Saranya Gopal <saranya.gopal@intel.com>, linux-kernel@vger.kernel.org
Date: Sun, 27 Dec 2026 14:55:48 +0800
Message-ID: <CaYtji4zSKSgwyGvCVc_hQ@outlook.com>
In-Reply-To: <20261213140633.7889-1-fedorrodicev@gmail.com>
References: <20261213140633.7889-1-fedorrodicev@gmail.com>
MIME-Version: 1.0

Hi Fedor,

I have an ASUS TUF Gaming F17 FX707VVN (BIOS FX707VVN.332, board_name: 
"FX707VVN", sys_vendor: "ASUSTeK COMPUTER INC.") with the exact same 
\_GPE._L02 / missing _PRW issue.

I tested this patch on Linux 7.4.0 after adding an extra DMI_EXACT_MATCH 
entry for "FX707VVN", and s2idle wake via lid, power button, and 
internal keyboard all work cleanly.

Could you please also add FX707VVN?

Tested-by: DeepChirp <DeepChirp@outlook.com>
--nextPartlgJUWxxZTVmuJ1pxGP8qCQ
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: This is a digitally signed message part.
Content-Transfer-Encoding: 7Bit

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQQd8ia2ouf7hbLmyPH4uz3YWQPZggUCazC2dAAKCRD4uz3YWQPZ
gqthAP4+QxTSLF2xePipDJyqBTv7Z9qAkyY7m5dm2cszfn4V2wD+OknKaBE83wq6
2v3EK3pUSc0p1bT1A7otD2PPPQKfqg8=
=S0hd
-----END PGP SIGNATURE-----

--nextPartlgJUWxxZTVmuJ1pxGP8qCQ--
