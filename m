Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.46
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796380895;
	b=LfjGJAl7G6C/BTFUXq4UqH6WgeF/V2wKy0yjIbph/0RbAsNKPoTJOsu59dmOv8Lx56/i
	 7E0APkKqpAlUf4082NJV1+PniqzLM4Un0dYUR0lyqkhkV45j4tKi1BWp+npXhCq4nKGzN
	 4UVpGQZQ6Hkdivc1yfGBs5Sg0ihQaeuGi2wcbKTWq3JDuRPbTBbb2DLTcOD4nFMIyRhAB
	 yxWEoLySNsgdxDie4B3/p7Bn9BPoREaRVIfkuR3shC13PRUErXRSOuZPFalrxoFteGoDD
	 64MnW/11lS5s+d3xKypTQn1QjnLz2pVwfGMw0aqrAWmyeob5Lwh3L94xu06bgk9R0+g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796380895;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=+H1BYrCEDf3Ut0K7SiafJh5on6peKkMnGIlxiqw71UE=;
	b=F3DHELJm1KBCvzHR9zFzxCnoC00gruteLELShsaYh3Gm5iLLgwRG7yOKikomNss+WLl9
	 kByT4kH5lEddNLMYwubkdz+iQ2/JxYbxmdbt1W+Pt36bcdT9kfGGUS3Wrfyj8BJJSo8sg
	 RYnLTD0yfiVSZLLo43vYw6+AtSpqgj+mpPx9Bei/+C8JcluI5fPlPW+htCQSbWiPCcVqC
	 Oo4clPb5mqoZHce5q3yc+Uoy9gdtrd/Bnh+93QxptlVGsUhl7cwlHYCeo+F5yHQuil5eh
	 UKXp7c9z7o8qy9rTOExMpnDmycbyCb5bXiNJm0/dEGTf8NviLeCLV9UfGzK7UKmYzqA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=h4GcjjKb;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.46
Received: from mail-yx1-f46.google.com (mail-yx1-f46.google.com [74.125.224.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 56973606A32C
	for <linux-acpi@vger.kernel.org>; Fri,  4 Dec 2026 10:41:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 56973606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=h4GcjjKb
Received: by mail-yx1-f46.google.com with SMTP id 956f58d0204a3-67c58f18765so498782d50.1
        for <linux-acpi@vger.kernel.org>; Fri, 04 Dec 2026 02:41:34 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796380893; cv=none;
        d=google.com; s=arc-20260327;
        b=f8khxxoi954t7J2LpuTu3U7SUF0PlKAYvhh8CwYKxDNr7AnspwA2NsgVU320Gjzc2w
         HOVqToDHdSSCxGTytQZNpbrHK2nHm6VzkzoCvCwmjZFm8XcefFCHNOJcWxKOMk6BHN57
         jjO0vKsTAIovYCOhXNKGFhUA9x7l2Xtl3YBgEc1AAw24EqPb+jR0lUrGIfJE8dOkuc96
         f1EsB2Qw8SB8/Tz5ohaKUq7fIpCxO4dbXeg5lVJywFumlQigoCM6KZaMMf4jh3PqdukO
         EX8SPY4LzrtpSFm06mViMiqrPGEBQntOtB4Yy66qBftVp3Fwk+hPO3SIxDsHXDs+EMTl
         ys4Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=+H1BYrCEDf3Ut0K7SiafJh5on6peKkMnGIlxiqw71UE=;
        fh=ds3mgnPD//i8e3ILQeUnOSj2+maTWJUjEsntYrRmjU4=;
        b=AwfN2/KtLEbLHpi727xWIJ7UzucluAKFpm272ToJ4nOdQTXXv+56uatM3i+RNDX/Zr
         RgcGAnZd+t65cUEE5meZKeW7Ke6nHGAAlGJ6fNDGM3EKfQfIenkmOJ8fjiTuZ2UrcqEx
         +apspXOXQSuV8hUyGjC1kphsvnAIgSs4WlHKfH3SD/SRCp1kx4OlrCF5ekDzHwCuTU6G
         5Z3PcSft+OwuyrdNr3NFILVeoCd0t4zhrJJGeK6MrNXGct0cYDPKAlmjDIiKDqo1P9zy
         +k+bLq6IUtD9/58i4KXc96lAtOAQeLvRweyOMg1QlLet0KBptHJx3/gf1duOhZr2KeGT
         /q8Q==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796380893; x=1796985693; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=+H1BYrCEDf3Ut0K7SiafJh5on6peKkMnGIlxiqw71UE=;
        b=h4GcjjKbBkOwYu5BS/ym7L2yK2jVgHuMftL+6clQWBAcC83biXNe2PdwMHWiKbq4m2
         xV0eZcFUlf0S18K+YGnRvCCcfcxS3oNj13Vira7CSudxf+AbF+w9Z3ZI4k7FitdU4kSf
         MCmvzxPGh7TD1fcQ3STfQ55k+hLAPwPJn/cOwdznjKhI7chvGdl4VQBT/VSWbh6GBu0r
         xJyze/vh13fz+z6PcLaTu21pxk5ytFEtcb/ULv4Bigtd0mLcgAP7i14MdefOdXsnQjpy
         BRZ3XT10zp7siJZLp4NlyXdyJY7kBvvGOvWyrBcL2NojbMimjEqluaSJf8aWMIcgZRM7
         lSzQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796380893; x=1796985693;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+H1BYrCEDf3Ut0K7SiafJh5on6peKkMnGIlxiqw71UE=;
        b=0blj/cz4XQ7AJZ76mBk1zv6zLz3lUj2GV/2l07qgDm/jBFk2rN4NXTcQ6u3dgCfkHF
         zTUphgNK4zfNXZiM0OjWseQ8THmEDGC5FzT5exVaTvfNcwWbWqxxUJ1d/UhLFX+2zQJS
         3Nc1q1aCq5CuarYUDg0O6pi/eS7nXwEtg+5XuA3hR1liMAYpFflxOEuT5ZJhHqCUMaza
         MBuGrJ1IwYLYREZ2UkaHZDShxYxQtiPbu8xJF57R6/BTGncuPK7TJqgHzfZkmlhRigsB
         bz6QRasDLXFsAHvlvMRTqQ5ft93ERIoF8iUeNgcHOVXXzlG5aFz5sTQsyfEeGZaC8Abv
         fFjg==
X-Forwarded-Encrypted: i=1; AL+hErFPxoEmBdFzzNjgH13Z3a3GF9Nuzt8528BbJsesKScBWCS1/9zsr4yW4uRmmVfWZKTBZVt9nRx/tkjn@vger.kernel.org
X-Gm-Message-State: AB4q+uExyOULtsQO/D+0BNvukt0NBDCwwGlVR9S84Y07W4kGMsQCTREL
	2sp78y1e2JD9eRP5zaKFwBB902W+zNb3iXkBDRp/lOHKdaTZqKwK2jynFOx7NAiVNz2nz41ngqB
	xGKMG305zCJHB39AEcn+wJyUqfBgd0FQ=
X-Gm-Gg: AZFdTZfEr1ZjnP3n9qZG640ov9tCFuYQGVnNKOVoXeJ77jspXB3+DseiL1jJ/Snxdc8
	QRnEsOR5Uu8NBhw+VREECN/dheKcKwnnOUYRnWLqLYyo5mQ68z7SJjBlF/7j+Kvs3SGm/4k1f8x
	gBs0Y671/B9sWotd+wqn/H13kylmmz2kZ0HGwh6GGurfC1NuO//fru8h8BhYWJ4AomnUMLdOET7
	qMtELASDattZnWESyJ37LqXjUDHqdp6QPCDz8jSUt5UdzEJ5eRamd90NQlk38ePScjPIVB60zK+
	X+HmgXVlKGqMHQE5Rh8j2FzvfIEuiYF110F3ZQqLE0OH93IubjSn2fCkTJDSpsoqzi0cUpvy8RJ
	wMo3wnAoWfg6lcfMW87EHcZ9/f5KygO/4ZCc=
X-Received: by 2002:a05:690e:11cd:b0:67e:d925:f584 with SMTP id
 956f58d0204a3-67f7245e3bcmr612977d50.93.1796380893357; Fri, 04 Dec 2026
 02:41:33 -0800 (PST)
X-Mailing-List: linux-acpi@vger.kernel.org
List-Id: <linux-acpi.vger.kernel.org>
List-Post: <mailto:linux-acpi@vger.kernel.org>
List-Help: <mailto:linux-acpi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-acpi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-acpi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-acpi+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <CAMnz_-Dgg2eCgZxcCaGuKPV=3-kCfg7ajd9w=vs2fGL-Cb6hvw@mail.gmail.com>
 <f1b7d729-771a-4fba-89c0-996a8a168126@linux.dev> <ce46d69f-2a3e-45fe-abe2-f643f683d09f@gmx.de>
 <CAMnz_-Dztuj3CRsxcVnfe2=OCB3tTJzK6Lu7-AKfkbuqn5N-UQ@mail.gmail.com>
 <DSVPR12MB66402023AE5250384B26515942BC432@DSVPR12MB664020.namprd12.prod.outlook.com>
 <CAMnz_-C02J6CznPD68GgWCPCWEDSGsq6hoC+AJhsZjw39H+hhQ@mail.gmail.com>
 <DSVPR12MB66402044074D6A8B1EDC584825BC432@DSVPR12MB664020.namprd12.prod.outlook.com>
 <94785b4d-c807-4465-84a1-25ae317df4b8@linux.dev> <20A82893-B458-43A0-A3B9-0C090BAF7F00@nvidia.com>
 <CAMnz_-Bah1bg9mR-t+oTnDVMXBwwm9n3GJ3cPB=q-X2y+_=YUQ@mail.gmail.com> <DSVPR12MB664020DD633E4E2333D22C35C5BC4A2@DSVPR12MB664020.namprd12.prod.outlook.com>
In-Reply-To: <DSVPR12MB664020DD633E4E2333D22C35C5BC4A2@DSVPR12MB664020.namprd12.prod.outlook.com>
From: =?UTF-8?Q?Riccardo_Zangh=C3=AD?= <riccardo.z.dev@gmail.com>
Date: Fri, 4 Dec 2026 11:41:22 +0100
X-Gm-Features: Aa3M54qygFbpxVTXIw2zVj0-DYXKdEOZYz_RaMqxY7toxrwXG7R6P3_eng-AJMg
Message-ID: <CAMnz_-D1tuK1th52nOUDX0FCF6dpzuXAbaacmVAtviMf5-NhiA@mail.gmail.com>
Subject: Re: [BUG] ASUS TUF Gaming A16 FA608UM: working backlight device
 differs between MUX modes
To: Daniel Dadap <ddadap@nvidia.com>
Cc: Denis Benato <denis.benato@linux.dev>, Armin Wolf <W_Armin@gmx.de>, 
	"platform-driver-x86@vger.kernel.org" <platform-driver-x86@vger.kernel.org>, "hansg@kernel.org" <hansg@kernel.org>, 
	"ilpo.jarvinen@linux.intel.com" <ilpo.jarvinen@linux.intel.com>, "luke@ljones.dev" <luke@ljones.dev>, 
	"linux-acpi@vger.kernel.org" <linux-acpi@vger.kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, 4 Dec 2026 at 05:59, Daniel Dadap <ddadap@nvidia.com> wrote:

> I've attached an updated version of the patch. I'll wait another couple o=
f
> days to see if the reporter on the launchpad bug has a chance to test on
> FA608WI as well.

Hi Daniel,

I retested the updated patch on my FA608UM (7.3.7-2-cachyos-a16test3).
Brightness control works in dGPU, Integrated and Hybrid modes with no
acpi_backlight parameter.

(It's "test3" because I accidentally built test2 without the patch,
which I only noticed after compiling it.)

Tested-by: Riccardo Zangh=C3=AD <riccardo.z.dev@gmail.com>

Thanks,
Riccardo
