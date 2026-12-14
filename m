Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797247404;
	b=YuHkNIrodhUQLuEvIEAFUuNjeuU60t/AWCBuIAhZnHuYN3s2Hkg+YmfUoANT7I7V9tfz
	 kSCcUqPm8t6wM4Hsx24stXO81S3hOLathO/abIZzjpO9CXH9z0Pgxts+8R61R+DsjEvnx
	 BsSOvAzs4aJuMMtdsxN/PYCd3Z47wWe5XhIAmwVQlEAONoMx/0N0noxq+p+TiiUrFtts+
	 VR82scHh1yFgK/ob04peIUhSmOHJYh4xjBlsCKN1eDXzAvxWBqJ1wM/SvTp7LoxkuRacf
	 YMholdv/Xh6+gBona51jgNhAdKQnceXksfdAfWDPLssvp6EOoBViT1+gX8lBXzsylGA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797247404;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:From:Subject:To:Cc:References:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=RaqOPtpVTFbgmR8NbVYpjOXzbf0eu50J67F8jn556Fg=;
	b=ST737sjduNTH2CL92BdHiY94nPXR85IElf2EDnCaRqU+FmkefulGh1AgQ2Gb7XyQr6LC
	 M8pfNX//R8V620f5QhqAECMObjavA6jONvetGdRysWep5Y1MfndRZcVzEzE3UPpPX8thK
	 jgUoV301eUbEpPcdM6lpuSD4T1hjLU5Ya0XA0H8EbuqQtVRlaeHIHjxAkWmrSGrzXirmk
	 /o/owzCs41Z2KBsVnGcNi264FLoI3S5qHJaiRbejRl3jE7w0n2uGzmLM/BZYivL1fBVKC
	 wSDBaVkRHVgiCaHQDOIQawWNKKtQK02Q6vk52yoCfcsIQkEAqWRCmSeEHilpB9TYu5w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=SMVXke2M;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=I5fq98V0;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CE22A606A336
	for <linux-acpi@vger.kernel.org>; Mon, 14 Dec 2026 11:23:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CE22A606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=SMVXke2M;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=I5fq98V0
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEBHJh63307645
	for <linux-acpi@vger.kernel.org>; Mon, 14 Dec 2026 11:23:23 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	RaqOPtpVTFbgmR8NbVYpjOXzbf0eu50J67F8jn556Fg=; b=SMVXke2Mw3ZQfWbR
	Q2DDkH0Exs8LYn6SfpyyKYwTECS3/xw3z1Syni6tolG3uIEJkrjrJL+rdl072iUU
	SHdOfJ2dTYWSluG5z3juc7x6ksJdVSnol6fx3evZwvEm4x9P/DnvygRjHBlRpOF3
	B62WFNSJOe01veqlDPl1lTtAMnisXAvP/+zugn3Jy6CTLGr7ok8aj/n/h83w3o3o
	QzDz1XMGwAK0GjLgUrpdZKcfB7OlL4KUbhEfoqt0c7WWaFXZ3+CgtfIqyr8qxFtq
	7JU92PVn4XRh+7aHjqEL7ZbG6bCKlkw0HJHkHQUETIXEMGhqwYUeevGXPPnkXD5J
	nFBGRA==
Received: from mail-qt1-f198.google.com (mail-qt1-f198.google.com [209.85.160.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjdd98jme-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-acpi@vger.kernel.org>; Mon, 14 Dec 2026 11:23:23 +0000 (GMT)
Received: by mail-qt1-f198.google.com with SMTP id d75a77b69052e-55ea074cb4fso32354221cf.2
        for <linux-acpi@vger.kernel.org>; Mon, 14 Dec 2026 03:23:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797247402; x=1797852202; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:subject:from:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=RaqOPtpVTFbgmR8NbVYpjOXzbf0eu50J67F8jn556Fg=;
        b=I5fq98V0Wb1H39hWcJYkgS4OCXU4gU4bUmn65Fe6Ib54WS8DxQA48hTeMn5EXrVw6A
         VB8kVmiIv9VoO7W6N94U+ISG10cu7PBg+kShK3rTuIBi6zzVa98U7Ii+qibE1ZvGiPqW
         Smi5rCOA1NbU8Bx+IhssV7BjNlVBUmJG4JIN2cPlJEJAHeMvIXSgnJOftiDnFBqusb9a
         F2uNaeFrr/0E3us/r53GDwKaYSaURA1Og6fZ2gsv/1UuA/V6iVLJ0xjqHqxJCb2Oau9A
         c/eWu7WLbKKMB6Ibvsl5WlxdIFerkHp8M6Vazx2vQvD9HONh4Y2jleUrKXZ+ZvIbqEI+
         jvwQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797247402; x=1797852202;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:subject:from:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RaqOPtpVTFbgmR8NbVYpjOXzbf0eu50J67F8jn556Fg=;
        b=vS/kdxo7lvGXMoplugxKLOp0D8tjYhFDDLqx9wpte+y8u9PbkgwbPDFPK9Es5l72gG
         qE7ZChtYjMho0j6FBVGUxjojC+Yut6n96bRwrrpKa2+XwCBFn6YeEmU9R4XsUHXMX9OT
         YuA7WuVcrmEpTfV98OUMtSUUF0f5FosKW1oGoWb2nRHzrLr10fufLc+F3CR96QsizYBL
         B96ulV0S8ql4XG3rylLOjaT8jTYkUSViVtm95ijccGXWf/Ta8HLipv8CiH1dbQlmSvSz
         WF3RnZl60fFSMoCKyqJw5ThfVOb6cEbcfnqHZxT3iEI+yvSaxxaVquJOKxuGdmRNEhFW
         e6Yg==
X-Forwarded-Encrypted: i=1; AL+hErHB6Xxd1zqLWrsdkXJ5rHWCZpytNvsutboTjg/uoNdFtPn6e3se9QCvr6yz9WiN3qtEj6ey0QImc9J/@vger.kernel.org
X-Gm-Message-State: APuU4Z+8Rylet9+Sd0Fq/WYGuh0N2og0c9CwpUi2Jo7Yk3bP1Pdg7Tko
	7gi5f0ji2Djvs6uYasAxliujOItDWbSYgtvCNJIa8Eo1Mv2EvCy4+ys6B+wFtG/Hhc3hz0O29vV
	Oi0erpTu5+wVhNNYSWJTO6UZDJ+pdvXvofh5F2RkcaLgNTdtWiTQXNa8vBY4sMMBU
X-Gm-Gg: AZFdTZcjwSTWFmClqFIn5JWu7v19oBpnjj48vFicMGhfGoWyUL5iQ5SWnXU4jNkcFZD
	DOE66NwAVkvSYx15nZVbSqsYx0k12BfUwnq/UczCHkPfk707jYRPcBRPxbLO5qAwdJDWAk8WKzG
	lBY8ejy67cq8USKW7q2OE0AWAZmTavZuMl3cKBv6fRghkrR4GwsiDYvwaj2r27GBKN2lmhznoHY
	rngUavQ0gxELMK+BLVw8VGGncXvzIDEVJRhxHVor73oFzkCDaRzz1xJqhfdvCS3EsRZrozZA9Dr
	mreiNueoEq0wYxxAql57JNqd76cTYrN7vDtg5yQUyUMKx8h30WIF4pWZefuED5J2jKvispBQyBz
	aK8cuVa3VWqY37voZwRy/VGfjpkMgyXmK60I1BCbShD20eotimG24NQUCuh0OYPi6rkcErHw/cx
	ttPHB15g==
X-Received: by 2002:ac8:5e0e:0:b0:55d:84c7:7d7e with SMTP id d75a77b69052e-55eab574374mr121754241cf.23.1797247401824;
        Mon, 14 Dec 2026 03:23:21 -0800 (PST)
X-Received: by 2002:ac8:5e0e:0:b0:55d:84c7:7d7e with SMTP id d75a77b69052e-55eab574374mr121753851cf.23.1797247401328;
        Mon, 14 Dec 2026 03:23:21 -0800 (PST)
Received: from [10.40.99.77] ([78.108.130.194])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c40e0faa0dsm2049985a12.32.2026.12.14.03.23.20
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 03:23:20 -0800 (PST)
Message-ID: <b487a92d-3cc4-4086-a265-e823ac8e2bcc@oss.qualcomm.com>
Date: Mon, 14 Dec 2026 12:23:19 +0100
X-Mailing-List: linux-acpi@vger.kernel.org
List-Id: <linux-acpi.vger.kernel.org>
List-Post: <mailto:linux-acpi@vger.kernel.org>
List-Help: <mailto:linux-acpi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-acpi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-acpi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-acpi+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
From: Hans de Goede <johannes.goede@oss.qualcomm.com>
Subject: Re: Plan to fix nvidia_wmi_ec backlight issues, help wanted
To: Armin Wolf <W_Armin@gmx.de>, Daniel Dadap <ddadap@nvidia.com>
Cc: Lee Jones <lee@kernel.org>, Daniel Thompson <danielt@kernel.org>,
        Jingoo Han <jingoohan1@gmail.com>, Helge Deller <deller@gmx.de>,
        "Rafael J. Wysocki" <rafael@kernel.org>,
        "dri-devel@lists.freedesktop.org" <dri-devel@lists.freedesktop.org>,
        linux-fbdev@vger.kernel.org, linux-acpi <linux-acpi@vger.kernel.org>,
        "platform-driver-x86@vger.kernel.org" <platform-driver-x86@vger.kernel.org>
References: <f10c039b-e9ef-4aae-8291-8f1e71074586@oss.qualcomm.com>
 <afoR5jUHLPXpYJ8a@ddadap-lakeline.nvidia.com>
 <8542a7cd-2be7-4c51-b843-658d312ad1c8@gmx.de>
Content-Language: en-US, nl
In-Reply-To: <8542a7cd-2be7-4c51-b843-658d312ad1c8@gmx.de>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Authority-Analysis: v=2.4 cv=ApN7T+9P c=1 sm=1 tr=0 ts=6b1fd1ab cx=c_pps
 a=mPf7EqFMSY9/WdsSgAYMbA==:117 a=rrvG0T/C2D967D07Ol03YQ==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=VwQbUJbxAAAA:8 a=GHR8O2WEAAAA:20 a=e5mUnYsNAAAA:8 a=iox4zFpeAAAA:8
 a=y0RUXVbT2wVl6FlTPagA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=dawVfQjAaf238kedN5IG:22 a=Vxmtnl_E_bksehYqCbjh:22 a=WzC6qhA0u3u7Ye7llzcV:22
X-Proofpoint-GUID: uVfeE_czHpKjNtLpirPuFJ7voVZ-bZGM
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA0NSBTYWx0ZWRfX9F/mXXqlfC5u
 QAqGhDN1OFE3mxd6vx38Y8k8aESHyCH1R+43MLlWnjw0s6jnNQCjJS4W2ih44yx/rnydK+KDTTl
 A4ss+ASw7ud2i0g7wYuSZS7WVEmundGG8CfxiP5w2aZ9t/zjdJNjdRlVaLRxYk3ZQ4voTs3Ih3h
 kFAf7jLM4cUJs4c5uKVdag4C6+WCUNkb1Cd2pv/AaCkcghO3mGXWRonAqE/ZeALtG3Sox/ENZNm
 3Df6DEx4gLZ/wu+m0nARH3AMBFsvZJ+ZAdldn+ejO1B7Y59lI63+gaFM7E5C4BH/D8igph6n9Sl
 b+mlCfO4t5QRd7zPnpaUGqq56s7l+eNSndelk406TwYBfDL04ZlXq3/UiFGqyTX48NUoORD4miI
 hmOIKYKXLrH1qXZEe+/lgvdQDUAy+HjhXRbn0/jlGUbl2CPAF9KvjbD43Y+kmNWactgt70TDRyJ
 q99cbeoWOHubyYWo7tw==
X-Proofpoint-ORIG-GUID: uVfeE_czHpKjNtLpirPuFJ7voVZ-bZGM
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA0NSBTYWx0ZWRfX3WRATVM8uDhZ
 TpGPr/zahCWAFl36As4Gda/wQYM+h0LhF5+cOC/Y/RWBzVT7SQSwEWkxjlKMxkfjse96vLY5MEo
 xF7gnexwjgKDl/Lqd/7MbYo8t3ICheg=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_03,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 clxscore=1015 priorityscore=1501 phishscore=0 impostorscore=0
 lowpriorityscore=0 adultscore=0 suspectscore=0 bulkscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612140045

Hi,

On 6-May-26 09:46, Armin Wolf wrote:
> Am 05.05.26 um 17:51 schrieb Daniel Dadap:
>> Thanks, Hans -
>>
>> On Tue, May 05, 2026 at 11:52:55AM +0200, Hans de Goede wrote:
>>> <resend adding pdx86 list, sorry>
>>>
>>> Hi All,
>>>
>>> A while ago Nvidia introduced a new Nvidia specific firmware method
>>> for controlling the backlight on laptops with runtime switchable
>>> Nvidia hybrid graphics.
>>>
>>> This is supported through the nvidia-wmi-ec-backlight driver, but has
>>> never worked 100%.
>>>
>>> The new WMI firmware interface has a method to ask the firmware if
>>> the backlight is controlled though the EC and this the new WMI interface
>>> should be used; or if it is directly controlled by the GPU and the GPU
>>> driver's native backlight support should be used.
>>>
>>> There are several bugs in the implementation of this on various laptops:
>>>
>>> 1. The method to get the backlight control source sometimes does not
>>> report the correct value.
>>>
>>> 2. On some laptop models which method (native-gpu vs nvidia-wmi) works
>>> changes at runtime, e.g. when plugging in a charger.
>>>
>>> Known affected laptop models/bug reports about this:
>>> - Acer Predator PH315-55: needs acpi_backlight=native
>>> - Dell G15 5515 with RTX 3050: *needs* acpi_backlight=native
>>> - Dell G15 5515 with RTX 3060: *breaks* with acpi_backlight=native
>>> - Lenovo Legion Slim 7 2021
>>> - https://bugzilla.kernel.org/show_bug.cgi?id=217026
>>> - https://gitlab.gnome.org/GNOME/gnome-settings-daemon/-/work_items/784
>>> - https://gitlab.freedesktop.org/drm/amd/-/issues/4512
>>> - https://bugzilla.suse.com/show_bug.cgi?id=1217750
>>
>> I believe there were also a couple of cases where different builds of the
>> same notebook (as far as DMI quirks tables could detect) would be driven
>> by different methods, exacerbating problem (1) because adding a quirtk to
>> fix one notebook would break other versions of the "same" notebook. (Oh,
>> maybe that's the two G15 5515 bugs linked above.)
>>
>>>
>>> It turns out that under Windows both a WMI backlight driver and a GPU
>>> native backlight driver get installed and Windows simply always calls
>>> both when the backlight changes working around these kind of firmware
>>> bugs.
>>>
>>
>> Yes, it's frustrating that so many notebooks have implementations of this
>> interface that have bugs that get masked by Windows always using both of
>> the interfaces. I wonder whether Windows behaves this way because bugs of
>> this type are so prevalent, or if the bugs are prevalent because Windows
>> always behaved that way so nobody noticed.
> 
> I suspect that both scenarios apply :(
> 
> That being said, i am asking myself if "both interfaces" also includes the backlight interface from the iGPU. If not then we could simply use a notifier to dynamically tie the WMI device to the Nvidia GPU backlight interface.
> 
>>> When this first came up, about 2 years ago, I came up with the below
>>> plan to fix this. Nvidia was supposed to work in implementing this,
>>> but so far an implementation of this plan has not happened.
>>>
>>> Note I do not have time to work on this myself. I'm posting this here
>>> in the hope that either Nvidia will pick this up after all; or that
>>> someone else can make this happen.
>>>
>>> I'm more then happy to help answering any questions which may come up
>>> while implementing this; and to review the resulting patches.
>>>
>>
>> Sorry about that - I totally forgot about this proposal. I'm still happy
>> to help here, although if someone else is especially eager to implement
>> these changes, I'm also happy to answer questions, test, review, and help
>> in other ways as bandwidth allows. I have some clarifying questions about
>> the plan - it's been some time since we talked about this, so I apologize
>> if I've already asked these questions and you've already answered them.
>>  
>>>
>>> The plan
>>> ========
>>>
>>> 1. Modify the core backlight code to allow registering a backlight-device
>>> for in kernel use only, disabling the registering of a class device under
>>> /sys/class/backlight .
>>>
>>> 2. Add a new backlight-aggregate.c backlight driver, which exports a
>>> devm_backlight_aggregate_register_or_add() function. Drivers can call
>>> this passing in an existing backlight-device (with its sysfs interface
>>> disabled). This either creates a singleton /sys/class/backlight/aggregate
>>> device, or adds the passed in backlight to the existing singleton instance
>>> if it already exists.
>>>
>>> This new driver always exposes a range of 0-255 to userspace. This acts
>>> as a proxie for any backlight-devices registered to be part of
>>> the aggregate, forwarding any brightness set calls to all backlights,
>>> scaled to their actual range. For reads this will report the last set
>>> brightness value (starting with the value of the first registered
>>> backlight-device).
>>>
>>> 3. Add a new nvidia_wmi_ec_and_native type to drivers/acpi/video_detect.c
>>> for both DMI quirks and commandline handling.
>>>
>>
>> So by default both the native and GPU drivers would register a "normal"
>> backlight handler, and if the "both" quirk is set (or if requested via
>> kernel command line) they'll register with the aggregate device?
>>
>> Would it make sense to make this more generic, with a parameter which
>> can be set via command line or quirks for which backlight devices to
>> aggregate? And then maybe instead of a new "nvidia_wmi_ec_and_native"
>> backlight type in video_detect.c, it could be called "aggregate" or
>> something else along those lines, used in combination with the list of
>> backlight types to aggregate.
>>
>> Have we seen systems where both the iGPU and dGPU register their own
>> native handlers? I vaguely recall seeing such a system, but I do not
>> keep careful notes about this sort of thing, so I'm not certain. If
>> there are indeed such systems, then "native" might not be specific
>> enough, and it may be necessary to explicitly name backlight drivers
>> individually in order to aggregate them.
>>>
>>> 4. Modify acpi_video_backlight_use_native() to also return true if
>>> the __acpi_video_get_backlight_type() call there returns the new
>>> acpi_backlight_nvidia_wmi_ec_and_native.
>>
>>> 5. Add a new devm_backlight_device_register_native() helper which
>>> calls __acpi_video_get_backlight_type(true, NULL) and if that returns
>>> the new nvidia_wmi_ec_and_native type then registers the passed in
>>> backlight with the flag to not register a sysfs class interface and
>>> then on success calls the new devm_backlight_aggregate_register_or_add()
>>> with the just registered backlight device; and if the returned type
>>> instead is acpi_backlight_native register the passed in backlight
>>> normally through devm_backlight_device_register()
>>>
>>> 5. Modify the i915 and amdgpu drivers to use the new
>>> devm_backlight_device_register_native() helper. Since this new helper
>>> checks the backlight-type itself, drop acpi_video_backlight_use_native()
>>> checks *if* the registration is the only thing guarded by that check.
>>>
>>> 6. drivers/platform/x86/nvidia-wmi-ec-backlight.c to not return
>>> early from probe when acpi_video_get_backlight_type() returns
>>> the new nvidia_wmi_ec_and_native type and for that type make it
>>> registers its backlight with the flag to not register a sysfs class
>>> interface and then on success calls the new
>>> devm_backlight_aggregate_register_or_add().
>>>
>>
>> There still isn't anything tying a particular sysfs backlight interface
>> node to a specific display panel, right? Is there a plan to eventually
>> support this? How would this interact with that plan? I'm just a little
>> worried about designing ourselves into a corner that makes things harder
>> to untangle individual devices later if the need arises.
> 
> Good point. I think it would be better if the GPU drivers themself figure out if a given DRM connector belongs to the internal panel.
> They could then register with a notifier that notifies the WMI driver whenever the "official" backlight interface was changed to update the EC state as needed.
> 
> If only the Nvidia GPU is supposed to interact with this WMI device, then we could implement this as a private interface inside nova/noveau. Otherwise we might need to come up with a more generic API.

See my reply to Daniel, the problem is that when in dynamic mode, and the iGPU
(which may be AMD) is driving the panel we may need to use the amdgpu driver's
native backlight control even though the WMI interface claims it is in control.

Adding hooks to all native GPU drivers to call the WMI backlight method to have
it mirror their setting is an interesting proposal.

But I'm not sure this is a good solution because it is not really generic and
it will not work when dynamically switching the panel from one GPU to the other
GPU, while userspace expects there to be only 1 backlight device. Desktop
environments do deal with there being 2 native backlight devices on hybrid
GPU setups but they only detect which one to use at startup and then open
a single backlight device. At least this is what GNOME does.

Regards,

Hans





