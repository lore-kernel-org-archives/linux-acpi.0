Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796238476;
	b=YqAX1iKPm08MAH6HmGYII59EWER0s1k8LreS98KqYpONq72TveOxlSmv+jvK+y87AUs9
	 dZzdNoEramQSs5m3R/KUAgPhhuzqZnJQUsrNOFURbzbl3aNw75r4PqECIbNUtIoICCXsP
	 RgH8hlApC/vmg4nthDhYaJOBGoqIUIAatZD3XWrOS4FLEja4AgeM4ZKW5sUYzNkBIfA5h
	 ALEby8SZbxgHEg3Iqy+0sElhb1w3hx0QOrwywRsGMrk+5J65WJ70NAtMJQeEfW9OBoIuD
	 qDdRXZ3lofipCSlIa9nNwMAHDXIYiVpnvLIN8blIjza25aC4W1rj7nN+sCRUgPJqDQw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796238476;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=2phGB1Vxb0s7SuypSwRybs3PJtgjnZ2PifIeiGO7LAQ=;
	b=gZpvihICRG3ocVxp2eKTiPD4p6qTh0OOSSpqntNB2H6swKuLzoWQi763oi2RNYa06+bd
	 LR1lyVPuZYVsMHFOiBOTZlDeonENjza/xv9PNLetaxMiRjsaxdbXyXN38su0l/pVUqLJZ
	 q08kSoyB+IEkDFXUy5RL5fdj9CiFoqZcG2bKGXXXwBIwcxWZtOmpH5N+Bpg9XmSPiiYNI
	 RUbl0SZ3RdnBigCebPbwHB+bHyukIw5N2ZM2VprAs0/ZZtNG8qWN94dEXtdAPUp8uGZ9S
	 lThqbmaHxqxg/UT0ky5kExHuX3danpxdqsCS/SGQU6+Bt7ch/8OVDGv9b8rkndHEtIQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jHJaIME0;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5761F606A32D
	for <linux-acpi@vger.kernel.org>; Wed,  2 Dec 2026 19:07:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jHJaIME0
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E8F0B1F000C1
	for <linux-acpi@vger.kernel.org>; Wed,  2 Dec 2026 19:07:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796238476;
	bh=2phGB1Vxb0s7SuypSwRybs3PJtgjnZ2PifIeiGO7LAQ=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=jHJaIME0IsNQ0axUQcdnwNON5gPWjbeXdX42fSU4xve2or4m9yQA6RG10Nzj6fEGB
	 M9Sxs1E67hyySH+ZHcFQEVDtZc/EHPbEStDj9Z6MdSUAP/tLHUscPV0VxhCsZ4zgbD
	 DHz68xmksb9JUnB2mQMOwv871slz0YIqvKsT64X2uY7seDmvToL0Ozr9ZAd+QLfxT2
	 BZ8+BZ+nqxBYDofc74CtTIOwOFvYsTAAemcQ55iTlRFCn4vvsCPU9ODEL6LWnPLq7C
	 OrtFJD2XvhjAn3IKE7wy/aI5buQpK3b6fwmO70HZF9Crhns9dJLJHbw9HghT7v61AX
	 HpW4TnyQ83tCA==
Received: by mail-lf1-f50.google.com with SMTP id 2adb3069b0e04-5c10dc41270so13905424e87.2
        for <linux-acpi@vger.kernel.org>; Wed, 02 Dec 2026 11:07:55 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErEP0/c6KPfPo3qjikYQIJRVRGT9Fj6VhNRZkanvi95M3tjc/Ch5iBaHvrxGMgwymVI3Z8hnOIryWgOQ@vger.kernel.org
X-Gm-Message-State: APuU4Z/S/3cT90lJIDPy5ni6G/6haoMYxTWZPEM0xQuY6DJG2yTuLPgQ
	x4eLApQkEc+uTQdh2pGaIVGHtNsuWnn0iEd+C1lOjqut/rXqqXVkeOO5tHuILt8CI6iTjXM30Q4
	YXgyz+sm0dSGF4KODHv0LnPouot5GUTQ=
X-Received: by 2002:a05:6512:a351:b0:5c1:c192:906 with SMTP id
 2adb3069b0e04-5c1c1920e40mr8187429e87.4.1796238474469; Wed, 02 Dec 2026
 11:07:54 -0800 (PST)
X-Mailing-List: linux-acpi@vger.kernel.org
List-Id: <linux-acpi.vger.kernel.org>
List-Post: <mailto:linux-acpi@vger.kernel.org>
List-Help: <mailto:linux-acpi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-acpi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-acpi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-acpi+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261121215841.1286-1-atharvatiwarilinuxdev@gmail.com> <20261130085251.1268-1-atharvatiwarilinuxdev@gmail.com>
In-Reply-To: <20261130085251.1268-1-atharvatiwarilinuxdev@gmail.com>
From: "Rafael J. Wysocki (Intel)" <rafael@kernel.org>
Date: Wed, 2 Dec 2026 20:07:41 +0100
X-Gmail-Original-Message-ID: <CAJZ5v0juz_3WO1U+hzf_btNMsAjyy77ijOAbKFVOuWeCy08_8Q@mail.gmail.com>
X-Gm-Features: Aa3M54rSbqXMhC_IKeQV3J_4fQa3n4UYKBqqhaA5Y9haVCAQaEtNzV8l5jIL6MY
Message-ID: <CAJZ5v0juz_3WO1U+hzf_btNMsAjyy77ijOAbKFVOuWeCy08_8Q@mail.gmail.com>
Subject: Re: [PATCH v3] ACPI: processor: Use Apple-specific methods for P/C-states
To: Atharva Tiwari <atharvatiwarilinuxdev@gmail.com>
Cc: lenb@kernel.org, linux-acpi@vger.kernel.org, linux-kernel@vger.kernel.org, 
	rafael@kernel.org, sidemantoine@gmail.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Nov 30, 2026 at 9:53=E2=80=AFAM Atharva Tiwari
<atharvatiwarilinuxdev@gmail.com> wrote:
>
> Hi,
>
> Can I get an update on this, please?

There is Sashiko's feedback that is readily available:

https://sashiko.dev/#/patchset/20261121215841.1286-1-atharvatiwarilinuxdev%=
40gmail.com

It makes sense to me, at least the second part regarding cx.type.

Thanks!
