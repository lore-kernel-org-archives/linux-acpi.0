Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.231.201
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797831555;
	b=bMN4U6TdwQIXa0neg8IWfCX90bPnjeUWoQSF0vcE9DO5S9aTf9z46KbabW9Z8C0UIxTq
	 UNtsB48xoRNZVsyg2yL0nRa8TcPsQpy/IZup1HBlhdv1qHXcj5aK7RrNSE/BcZdTysms1
	 UUpgjg90pa6p5L9ywr+l9rQzxP9/hAhUykJglgypPdXS7WC+pQM+/Mkmmxuz0xz1n880k
	 xnfBzftfkeMZHY0wLp/ySgLqb7Y6VWW8reWjpGut0hKz5trnIKxkZYL83IMGVexYZEraU
	 5Lnzy2C5pDN/yPPfRjrKK7+HcZZVqKAl7fRJ4vTp8JD1gtAi0Kf2mm+6+gkwtqe6+dQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797831555;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=DF9+zCpnBEw3nvQvBnIuZkLfuK0XovKT18DKYMBlcmo=;
	b=KmLSlxdOdpT0QkiK6Zdt/OvO2B31SXKqQVZQiqBCc3TBWYfblA6G2lJY7quMb4NiIagV
	 0fKSU00ryqXrCsLkuYP1ZNz+4HA8Znfqz0cU53JKPkfJvffJCsvP5iRPagN8NMtH9dz93
	 UhRvpwkqWq3nrEOvETlO5PrvdPODjNsgOVMYDKhq7kpPktYWknsV4DkpFqBsK6XRDhk67
	 YE8T4uGqcvQXv3JfThaZ0Ozj/SYK62snbDZCUtInNP1SnYkVEs6qsZ8ggQdga/zIroxbJ
	 qEsoSB8RDvWRerzwptg8XgxsK84+8ugQuMAzCwJ1hRDx/PeyMuQyCdTk0oW1sNK6/jg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JWlMcRwm;
	arc=none smtp.remote-ip=74.125.231.201
Received: from mail-oi2-f9.google.com (mail-oi2-f9.google.com [74.125.231.201])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 80D11606A335
	for <linux-acpi@vger.kernel.org>; Mon, 21 Dec 2026 05:39:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 80D11606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JWlMcRwm
Received: by mail-oi2-f9.google.com with SMTP id 5614622812f47-58050214aceso516123b6e.1
        for <linux-acpi@vger.kernel.org>; Sun, 20 Dec 2026 21:39:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797831554; x=1798436354; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=DF9+zCpnBEw3nvQvBnIuZkLfuK0XovKT18DKYMBlcmo=;
        b=JWlMcRwmQCMU2SP7zuzPXsY2ZcVR947RzXqXUONau6nrcuyLOG6BIrlhY+QYjTemRG
         +bZ0g7JHFudh6AwLjwhtv/5duWBzraZ3/S2wVvFaJmGf0r6iWtc00FVucBC/Mp1WM9id
         hx2cPw+Dan/XMSZebpD+m6oXhun0BkM6NL2fv+0Ngq7CgaGuoGTFZJGiwdLs5grA5mnd
         +VRugHKu1hI9WGrLa6/VyySg3XgKwKB02TWCEa+LJ8eJ8vbqJsVYylL53e5GrXPD7Skm
         vfZR21zWYPPZ4O+jmHa13z0ehFS/oU3NXTgINRqAOY439ztqYWUlsUaGACPTI2Hytyyo
         qoxQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797831554; x=1798436354;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DF9+zCpnBEw3nvQvBnIuZkLfuK0XovKT18DKYMBlcmo=;
        b=U1RUZAdzQijG5OPqmWWB1eMBnMm6I3qQ6i94uKAqAiytqJ7g45mOlp8+k4Pxbkqeiv
         G2eA/xcwpeXJ3ApnHNXowLnRmebVbseee07Oz+jYVwmucgpkclNXrVK+nN5fYmmNj/wS
         C6+RFKo2H2N3ph4v84IMLh1vBHuFeJEodx6W1u8zK7r7+Hhg4/+m92W7x5vNe2MkSV6z
         CZoQG+IF5QL3d6ln3nUjHHvXb+/vGIkrPUS4BDeWd/Wh7U7uGXFLf5i71BGGyyYOO91V
         W02MSOCGPNu1+vrgwB4k4KpimX+3g5e9DDqUOjcOq6Sj3hogOKvzhi1Ql7o6U1LWzcHK
         ebiA==
X-Forwarded-Encrypted: i=1; AL+hErGWfaStYeeQrJ4uaS0sOpKwRCxVYwgSD/EKu9Y4/DwSMAlNd7POp3tpYIlomgLL+dLQ9MZG+xfriaht@vger.kernel.org
X-Gm-Message-State: AB4q+uFb6k0hoSkzvlogu3SX39U03vQMco5GPY6/GYfjBrBAKHSG5iXT
	4bbj7H4iwynBJQEsbLvPgNLtHLgJIw7PIAFC76o9/oszlXksPt4CJ3ve
X-Gm-Gg: AZFdTZcG4NYdw9/aMP2ZSlwjV1IJhrY2QQaaCXr3E54nAK199HCOoJ9eSK8P88AkTtI
	Hhjnf+ZvclyiMHHCzN6Kq28/6qdAp9zm9mgyU7qNIIVzgEfpyPAMQSF1RD/SPuSDJnu5n9PHfBB
	lHgA+v2Yf2DDFmfEoVQma1PTSZXDy7WbdhQEeOMaKmzqHOAffs6n+7lQ0+9pmsXn/uwRJfRdsYg
	9ru73cntxrxHQ7kitJvdESBE16MdNoxr+dtRDMUv9RnZXvjEpMc50DDGR8s4N/3VsKjbfsPeQun
	J5viXyVcnrOHX8o1MTQda6BkSXCdXbmkbSH0OE/3y+gE3M44U9OR2FeLVKXejcIMU3CfNWOA20y
	yY6bAorX6A/p9t2bu+IuZvK6VHbWIeMzKjFSDumd7DVQKetOIj82XT3j6gGRa6MWWPYCIzbP4G3
	LLNOEdl60cRd2HXytSVzNEH7C7qWTi/lMqzNRNBPUVipOGiMPY4GPm6Kte27u0Fg37MiLpQFVZ1
	uuzcpcYzbUOutXelGP1h4aFj1q3AqjNe75n5r2FDpBY686x7m8X60HWBQEeT2eFlezIvUT3oQAJ
	Ji8mhkFOZwgj8lTF3PCjxnQ0ljgJOYTuhrsUuoxc9Fg/pRZ0PFRMdFc9Zd4MWgD0F80s1kU0t8U
	Kipk=
X-Received: by 2002:a05:6820:81ce:b0:715:21d1:b87 with SMTP id 006d021491bc7-72eb458058dmr3480930eaf.0.1797831554445;
        Sun, 20 Dec 2026 21:39:14 -0800 (PST)
Received: from [192.168.0.118] ([50.26.120.197])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-732d3ee8ac4sm2263833eaf.8.2026.12.20.21.39.11
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 20 Dec 2026 21:39:13 -0800 (PST)
Message-ID: <6e4fede9-c1a3-4159-83e7-9af130457e29@gmail.com>
Date: Sun, 20 Dec 2026 23:39:10 -0600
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
Subject: Re: [PATCH v2] PCI/PME: Clear stale Root Port PME on runtime resume
To: Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>,
 Bjorn Helgaas <bhelgaas@google.com>, "Rafael J. Wysocki"
 <rafael@kernel.org>, Priyank Rathod <rathodpriyank@google.com>
Cc: Lukas Wunner <lukas@wunner.de>, Mika Westerberg <westeri@kernel.org>,
 Lyude Paul <lyude.paul@maintainer.cc>,
 "Derek J. Clark" <derekjohn.clark@gmail.com>,
 Mark Pearson <mpearson-lenovo@squebb.ca>, Timur Tabi <ttabi@nvidia.com>,
 John Hubbard <jhubbard@nvidia.com>, linux-pci@vger.kernel.org,
 linux-pm@vger.kernel.org, linux-acpi@vger.kernel.org,
 linux-kernel@vger.kernel.org, dri-devel@lists.freedesktop.org,
 nouveau@lists.freedesktop.org, stable@vger.kernel.org
References: <20261217-clear-root-pme-d3cold-v2-1-0180141b1de2@gmail.com>
 <c5817930-2cad-450a-a7dc-48889b9f5eb9@gmail.com>
 <35fcb7ae-a480-4f6e-af10-d6a0838f9df4@oss.qualcomm.com>
Content-Language: en-US
From: Ryan Brue <ryanbrue.dev@gmail.com>
In-Reply-To: <35fcb7ae-a480-4f6e-af10-d6a0838f9df4@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

Hi Krishna,

On 12/20/26 9:29 PM, Krishna Chaitanya Chundru wrote:
> what is stopping us to clear root status with the help of quirk


Nothing -- that's what the quirk does. It clears Root Status from a 
DECLARE_PCI_FIXUP_RESUME for [1022:14ed]. pme_poll only came up because 
it was asked whether pme_poll would already clear it, and it doesn't. 
Since this only happens on this Root Port, I can send v3 as the quirk. 
Thanks for bearing with me :)

Best Regards,
Ryan Brue

