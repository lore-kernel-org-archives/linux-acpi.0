Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798816366;
	b=i5IRl4F6PQU+WbEeiVXSIdINDP3dPfFqkJpVgm0j5oB+yd+7dr1KpnN965NJ3nC+x7eV
	 14hNnSF3r1/Nblamv3HS7hamFw5SelsKzwSrQssuUkmd+/69Wz7Tyd5LdsAAkTX9xKKEX
	 tcvKZaao2FbT0Nl0BHnFllMJxwuVYXr4Hb7OW2g3aZS9yCVObnD1gJ/6UR9yb+rAgmSaM
	 anGBjYNHPmBbPCdt60zCP2OfMdJkYCdHNWHfUljQCr2hipCdYpP2g8sZcH/LibSscg1N5
	 Psd1bDOY6nM0QMHIPocrAlSFLhU6WEKlWlreevNbYy4qwRw4a4un2Knx0Z9D7JCTugw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798816366;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Received:
	 X-Forwarded-Encrypted:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=GLjq0aPjKSKtDcua/vwegpxZM//5LXVPCDEVPZ2v5Zs=;
	b=r0iv5gbn6M+z6nOrEmSfe5h42Yy9NLa6UOLr3++Sjh4Azwp+xy+E4ebzn9f6WsAp6Az7
	 F3J4JpSQ+1BF5R07Y4dieJ/sAOh+ZeUnOl3jeRTxusmTpZRtbSoOf5y/rgtKjhEvF+Zvx
	 Eo29HHImlA3uLHzdujEVSp0/SyLLd6pDaJsp01IahPM2Lpxy7GA+pM3qhYpDm2Q+iuGLE
	 zGx6I5CKZ2n8ic99OjRzCtUuKmqiRkCEDXf1NXMF/K31A6XHy5jLJBhpz7RWI9qNxPb3k
	 HjbJ1SjkegS0X5lKYMOw+CQtXR4Y3VglpHVab5wWQHD2Yh6kcPsUfQX+XAbfotG/cag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=joshuagrisham.com;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.222.177
Received: from mail-qk1-f177.google.com (mail-qk1-f177.google.com [209.85.222.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 94E3D606A683
	for <linux-acpi@vger.kernel.org>; Fri,  1 Jan 2027 15:12:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 94E3D606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=joshuagrisham.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-qk1-f177.google.com with SMTP id af79cd13be357-94c71ef500aso718275285a.2
        for <linux-acpi@vger.kernel.org>; Fri, 01 Jan 2027 07:12:46 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798816365; x=1799421165;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=GLjq0aPjKSKtDcua/vwegpxZM//5LXVPCDEVPZ2v5Zs=;
        b=hr4iU954ETJxHmKnRkOlgJX1S19O4B5K3lf7b+P89tJYZqBLTuHeLiLDbrl5wdO/93
         /oFZsv8fcExFmSLnYAw7ovxztPHAAN1vYgAhcriIVRWd6t489vQf/kMJ4jN1bMMXWxVk
         x48KT5QQPWNY/HhdtRYDJJ+w6BBMBpod1DXX8IEbbcYHfEEoLa+LVS5+lRdmUGPrCJ7i
         EukC6QmlZhQ/vNgxeuZshHNpXMjSmPI08BunbEeoNAJew+13Hysm2vvwK0HB+HBV8d37
         SgPMQigN0zMC6Mk3cnBRQAYXUaLUrTolB56DojXrKU56Uud5xwWl0i/E4L1Y6cgPyCdo
         Yw6g==
X-Forwarded-Encrypted: i=1; AL+hErG0USKuUWPNY5N9WEFFs+mLnyAF1pGxM1zyu+mLI9FNvl018UkM5d5iiSAbybLe3DOLNNUAT7qAjVhU@vger.kernel.org
X-Gm-Message-State: AB4q+uHuB3MPib/iNWLPC67XJ7B9fsO8D8kcxrtmrOSxfVNGsb3pq4CJ
	Mm5KEF3L3QuK2Oy0vPoCVGoCRG3Szl0oGNH8QriDM/dwKFBkkmLHiyEwiyiP9ufjmgQ=
X-Gm-Gg: AZFdTZdEmE0l4u+s+grPPmD0w0YJ4Yv3eBm47QNMZbeZOnFamHqO46c7ZOEQYVSZ4A3
	M9RWVgxHwt3j+eRSOGwiYbNTV7SJYtUf0xNgMTQTPHutyFzT+Mx4WfYR5QAk0y7TFz3ea3cnMFk
	muJHnrxPoNMBe9rtLlZHH2RXMdnxPtOYYkKNd+eoMrRWZ423g0CP9s+d4VLCQo5AeAGiCykb4zH
	+qit1XIEQRudM80MmRc23wxz0c3nFrM2JUoTiDPtpwvcHPiqlgtij3qNp588gq4A6L9dWpx0VGF
	2ey5pO2/F82EE78K1d4E3GLVU5sp6hfr/gWqrmrpxSB2xShFfMfRaNyAuckv+f4tzGT5pPKKR/F
	IxBk1P9WM3RDfHhIdrvd32RHWrPF868RYrSTzx25bJCHB+ZrFmIQcJRCw7o9280ltI8GTfqPNO5
	DL4/u5sIVlJobLggNKL78MEScXiGjNPuT1ZbYmoSvJxAh/Mih7TrKSXbeSHC5OjdtL9kPzWoCA8
	OcfRW3UV6XfjVVZfA4DGMcld2iBXyAd7fZ2E37xJaUKbJOQrA024vcaC5MNBRB3oiom6RzbMeSA
	GO/lZhhskrCasvzIaHOlTM3vwHP4B+lpxVUk+CJcXbwejfaagmka3ILeguYoL2X6kpSGcAYRkmZ
	HoHeN8/bFtlvUisOePg==
X-Received: by 2002:a05:620a:4005:b0:964:a9b0:16bd with SMTP id af79cd13be357-964a9b016cdmr2831123585a.59.1798816365468;
        Fri, 01 Jan 2027 07:12:45 -0800 (PST)
Received: from mail-qt1-f171.google.com (mail-qt1-f171.google.com. [209.85.160.171])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-95323cac1a0sm2898193385a.37.2027.01.01.07.12.44
        for <linux-acpi@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 01 Jan 2027 07:12:44 -0800 (PST)
Received: by mail-qt1-f171.google.com with SMTP id d75a77b69052e-56225046fb7so48363651cf.3
        for <linux-acpi@vger.kernel.org>; Fri, 01 Jan 2027 07:12:44 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErFXYy807sdP0xKhWeFYq7ibwNbiCjmFdghm80Cqstvo18+wdhUsfjOYHXdLWYygaXLanKEJwz1FP5Km@vger.kernel.org
X-Received: by 2002:a05:622a:454:b0:560:7b86:1443 with SMTP id
 d75a77b69052e-5608f478790mr546500541cf.34.1798816364655; Fri, 01 Jan 2027
 07:12:44 -0800 (PST)
X-Mailing-List: linux-acpi@vger.kernel.org
List-Id: <linux-acpi.vger.kernel.org>
List-Post: <mailto:linux-acpi@vger.kernel.org>
List-Help: <mailto:linux-acpi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-acpi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-acpi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-acpi+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <CAJZ5v0gHuStZ8+rWVGNDEzFBf77Xa_g0P-LvmOU+efgTC+KJkw@mail.gmail.com>
 <20261227235002.8396-1-martin.murilloh07@gmail.com>
In-Reply-To: <20261227235002.8396-1-martin.murilloh07@gmail.com>
From: Joshua Grisham <josh@joshuagrisham.com>
Date: Fri, 1 Jan 2027 16:12:33 +0100
X-Gmail-Original-Message-ID: <CAMF+KebEXUksQaNNRwLUoJQS0tA=eqbp5rv9aZao8GhAuC5mMw@mail.gmail.com>
X-Gm-Features: Aa3M54pSD5Idwn7A9YHjPM64UV7KtqYq9Z5_WfSm5-fOJbPQgI-dkzhTtYiwydY
Message-ID: <CAMF+KebEXUksQaNNRwLUoJQS0tA=eqbp5rv9aZao8GhAuC5mMw@mail.gmail.com>
Subject: Re: [PATCH] ACPI: EC: Skip the clear-on-resume quirk on Samsung
 Galaxy Book
To: =?UTF-8?Q?Mart=C3=ADn_Murillo_Henr=C3=ADquez?= <martin.murilloh07@gmail.com>
Cc: rafael@kernel.org, josh@joshuagrisham.com, lenb@kernel.org, 
	linux-acpi@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Mart=C3=ADn,

Thank you for the patch, it looks good to me!

Den m=C3=A5n 28 dec. 2026 kl 00:51 skrev Mart=C3=ADn Murillo Henr=C3=ADquez
<martin.murilloh07@gmail.com>:
>
[...]
> Add an entry matching "Galaxy Book" in DMI_PRODUCT_FAMILY before the
> generic Samsung one, with a callback that returns a nonzero value, so
> that dmi_check_system() stops there and the quirk is not applied. This
> also skips the drain at boot on these machines.
>

I tested this on top of 7.3.6 on my Galaxy Book2 Pro (950XED, BIOS
P14RGF, product family "Galaxy Book2 Pro"). The entry matches:
ec_event_clearing is now "query", and the "stale EC events cleared"
lines are gone, both at boot and on resume.

3 out of 3 s2idle cycles worked: once closing and opening the lid, and
twice suspending with the power button or from the GNOME menu and waking
with the touchpad.
Hotkeys and AC adapter events still work.

> Resume of devices now takes about 153 ms.

Here it takes 106 to 111 ms with the patch. My laptop did not have the
2.5 s delay from the quirk before, though, so on this model the test
mainly shows that nothing breaks without it.

Great work, thank you again!

Reviewed-by: Joshua Grisham <josh@joshuagrisham.com>
Tested-by: Joshua Grisham <josh@joshuagrisham.com>

Best regards,
Joshua
