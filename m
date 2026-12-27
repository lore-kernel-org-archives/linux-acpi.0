Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798415403;
	b=Tlu/WD+JnRrnwTPDnStH9ZUYMvcGQehKBOHU7e3YgmvBMztIHBSVuAdX0qLyyiDKY7uL
	 kYHyqiKkmCNlFthaeD8PPD67i4CTxiI/pPYDh6p2b3PtRr3xBl9BoUv5PIwYzMAagReqh
	 nizezpet0o4275cpZUTfZ+E9TqrnppTxiwTtxDRsRxg6SpB1f+nlln03GpRBRf7azCnpP
	 IYt6G2XjyHUlRgGmYLZK8mnkVDnYQJtSLaPEc1XVwL4hoMoqaThc57In9j8p4YfvWPXBl
	 R70nhOY3dovJHGxo+Mo/waDqRi7yn434f1SrtCHrwtzKSCgswTGGtmJpqcdiE2djwRw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798415403;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=AoIFW+6iqtBkXrtf4PCeA6XLjoFan3mEaZHy/IfGowQ=;
	b=f5di2W18gDIjs6/x0W+XHrSxf65thvQiHBT9MsKaTLTtTMi6TxzFTnhCw8Gm5zzTTlIR
	 KCbmkNVIOSg6oKJNOzrsAyPo0bhqV/7w3EeT+iZE0YqcDKNgNbfwugdTFQLXI0fVBLtb1
	 xEktrs6BNCHUm4eT4WyZAo5dWuNMDj4AyYySIEV+7yHRcb5EEdBUcKzs6x/Ac8SzaxBIV
	 6L4u+IABwVKy3RISnfSpHOAzBFtTUNOBAOaLiSG6JzM//aFZY+BUS5j1QG2czUktWCrMt
	 Bf2PoxjnFiOLUQvtQqTfOsyzyEa7ViY+QYszj6oNLaErT/U2QFcdqbcu8IToIIMLz3w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MWbzbyUi;
	arc=none smtp.remote-ip=74.125.82.51
Received: from mail-dl1-f51.google.com (mail-dl1-f51.google.com [74.125.82.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 67A03606A31F
	for <linux-acpi@vger.kernel.org>; Sun, 27 Dec 2026 23:50:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 67A03606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MWbzbyUi
Received: by mail-dl1-f51.google.com with SMTP id a92af1059eb24-1bbf8d5afe9so2764786c88.0
        for <linux-acpi@vger.kernel.org>; Sun, 27 Dec 2026 15:50:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798415402; x=1799020202; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=AoIFW+6iqtBkXrtf4PCeA6XLjoFan3mEaZHy/IfGowQ=;
        b=MWbzbyUiY9teeuMneOyElzswUv9HXYGsB+Tn6U6QD85OLFGy5kRIw53UQrMtgCNYG+
         opZTVQKznTOzLKoNZK2jwWvmUCHZGW9tKpYoD6HxH0JhcyrPlqX+yzFvhG8tELVrXmLW
         OlHXPdeiAwTGDKin8d+GRdMkENuT3g7gvtLeA2ss4bGU4EQFIE16Mnaa/bJ0kfZO2r/N
         FVMbJoY3wNcF1ImlCOBKDRUbJytJWK89LvrNLAGGxbze24WKce4FoAz3cEcPWph5yh6+
         VTeEBh0/Jcyseh81/FOL+QJkdm7ocszgzoc/noh09EuH7YoUkfezMK/Hy5spP4V3e14S
         Jwxw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798415402; x=1799020202;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=AoIFW+6iqtBkXrtf4PCeA6XLjoFan3mEaZHy/IfGowQ=;
        b=AwKvGUR6pN27GsLlm9PUyMDA5+idyS0Cd9OzMxhK1wXs4jtbqgz6twim/7BwP4+oxO
         R0IHXq0gT9TAe2Oqwjg1Au7ZFg6TIRfd7ZUadRzvdYOHr3NqRKe6fTFjbblDwE+n2eM8
         rh2MUNDdFk0js/N0aQcaXWXcYmRhlmj7zXDPKnHxqSK8+SzwV9YxT8TEQpPc+nx3/Ebg
         3ZDerGj1z5k39DSgDfoP/x+ile4t2QTjpj3wakJOsHSAVhLKeCiZIXrEW0GmVclDbD4a
         GgOQykLzyP+b/T0dzQkwINm7u33NN3j8SA/z8ieSEVvsVP4XEvoul2dpLoMTBFLAQgXX
         woRQ==
X-Forwarded-Encrypted: i=1; AL+hErGQ5XMTfqk1fZlGALri6Q+p8W3O50lfRfTLsl0mRAtuQTW8uugpP+Cqa8OsJk3QnAtttbzVbDEanJ68@vger.kernel.org
X-Gm-Message-State: AB4q+uHmv9R5hDlFgHd8yWGwWquziswAZp5W5qxM5VRa0WRBVGV8szKi
	GZMfSHDB/XXe3nR6t1AOQdeYb//mcPv8sk+xoniFuejWTeqrmRYSsi0K
X-Gm-Gg: AZFdTZfBVE4zZpNAR57NRlBszYVXiEBD87E62DmKLkOqqo83ue/NNG09z4TUIP3C2tT
	K6rZo3fP9eR+G8xzpw0A7IE+aj8DDh9wObey+VdRP29WVNYVXY4aVvBmA2GZe9BwKdvm6JVdnu5
	GvQcueGuGixDaPKBQQPUkrgmEgM7Heid71docceqrw/fgYD0YwgA02aS0lHoPii6lHEwcDojHF6
	ozQAx91YB9VU1XtZhvun7edUH/vH0ji8in//bhUTPaO2C9YBwJpNas5QCVtyCkeMzxqCC8LmrmI
	j4sT1glZWzJ5N8j449t2XrfmDjvDWpGbikJRfqMbiOypqeNjXH9lNFEay0GG4qefs/1MbLLrTb0
	SvpnLsWkWjD2yTpAkKlUiQHwBdioCSDIjD4Jm/5FlKk4ecpU3KwO6rUgvvPnljKzp2sYMkRISc3
	/WsYFwwVIpGS+ttsgA/M6xN2hOQ6dyt1k3/0QDNNeM1h2xrDzPkPzOdVlkmYTW+WzvxH4NfwgSa
	2rAa376H5yUYSpJ8cNeW3a1Z7Zd/6HzXZCIikejokjBGzgpIce79KGCKgoIWRoz7YSbnUtTeQpY
	GRERJXPXoY4ydKPW0r+heZmTFwXDmcr8hf+ZMsh25qMknAnL2FV30NTOeg+IJ/aNGKg/qh0Qc0s
	XKxeHEBmRBgc1EeOhwYUqFpn740FugazVD28/YYSHFzcDngypvN7ax1mIqk3WGMjoFJhf76DjGP
	n4VLka/TQJlhDpbPYkeSISHLNbSXU=
X-Received: by 2002:a05:701b:464e:20b0:1bb:388e:31bc with SMTP id a92af1059eb24-1c9b40ec13amr15709687c88.1.1798415402247;
        Sun, 27 Dec 2026 15:50:02 -0800 (PST)
Received: from cachyos-muri (pc-31-49-86-200.cm.vtr.net. [200.86.49.31])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15eb472absm86242909c88.8.2026.12.27.15.50.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 15:50:01 -0800 (PST)
From: =?UTF-8?q?Mart=C3=ADn=20Murillo=20Henr=C3=ADquez?= <martin.murilloh07@gmail.com>
To: rafael@kernel.org
Cc: josh@joshuagrisham.com,
	lenb@kernel.org,
	linux-acpi@vger.kernel.org
Subject: Re: [BUG RESEND] ACPI: EC: Samsung DMI quirk breaks s2idle wakeup on Galaxy Book2 (NP750XED)
Date: Sun, 27 Dec 2026 20:45:37 -0300
Message-ID: <20261227234537.6555-1-martin.murilloh07@gmail.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <CAMF+KeYxyA=qinkQjsk1Jn8+TLka_agontgZ27r-FiWGdzTibg@mail.gmail.com>
References: <CAMF+KeYxyA=qinkQjsk1Jn8+TLka_agontgZ27r-FiWGdzTibg@mail.gmail.com>
X-Mailing-List: linux-acpi@vger.kernel.org
List-Id: <linux-acpi.vger.kernel.org>
List-Post: <mailto:linux-acpi@vger.kernel.org>
List-Help: <mailto:linux-acpi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-acpi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-acpi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-acpi+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi Joshua, hi Rafael,

Thank you both for the replies, and thank you Joshua for connecting
this with the Galaxy Book4 reports.

I would like to send the patch myself. It is my first kernel patch, so
please tell me if something is not done the right way. I will send it
as a reply in this thread.

It excludes the machines with "Galaxy Book" in DMI_PRODUCT_FAMILY, as
you suggested. I tested it on my Galaxy Book2 and it woke up
immediately 11 out of 11 times. Joshua, if you have time to try it on
your Book2 Pro, that would help a lot.

I also noticed something else, which happens with and without the
patch. The first time I close the lid after booting is ignored, and the
laptop does not suspend. The cause seems to be that the firmware starts
with the wrong lid state. Right after boot, with the lid open,
/proc/acpi/button/lid/*/state says "closed", even after a full power
off. So the first close is not a change for the firmware, and it
apparently sends no event. When I open the lid again, the kernel logs
"Unexpected lid state reported by firmware", because it already assumed
open (the 750XED has an entry for that in dmi_lid_quirks). From then on
both agree and the lid works normally. This is a separate problem, so I
left it out of the patch.

Regards,
Martín
