Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797340920;
	b=IOwa4B60DSEgp/tSmWIlg9/tUfEoRYdtrK4OTknexG/QSJQPg09Bos2PgV7F7RWmrTAR
	 n5+JtiXJkZMCZf5I8y9cU2JlH6NhiOwL/+oRSkqUzgzKcUud9bHXj7V2eHPMjAORAfKzT
	 AzPhrP6gMfNJJv0MnzbSwjhJr8YMdgGsFjNsdauIMWhLgpe+JKJ6bck3bFvqTpoq0Q3N5
	 +m6+SlzHFmVRVuN1Bz9sMtSpBmIz1Sz5LJoCiyhzrInV9k8NqQJnopcqmN4/Dt46knc5h
	 vFqnCGanLCZ5RwWJdNwm+Tn29ugalCLTNTs8zhIJ+uVgmD6il3ZYnRsKoDajYrzPUyw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797340920;
	h=Received:DKIM-Signature:Received:X-Gm-Message-State:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:
	 X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=B/x5LeJ3ui0WaKQp2GrcKfyn3ZBEjbhZi/PLzLD8Dbw=;
	b=c532v+F8E1PQ7m9L2SuZZXyBQy2hye10hKURDqZDhDSixKMdSw8kuyXx4fTqjp5X6pzo
	 ieIYbBv6GBugJmyU8QW/lWKZo/cYUnVbOu1tuJlS+XvyaXxrzMleoxReqzzWguQWH0kY8
	 Xvt9B/ZaUaYGbUa/DZSU6N7CPHQVLNkRlNPkXEOJefV1RFjgSwmVenjEBujizkvi9SOzJ
	 hELWc29FfCJ1Vqjd63dLBAcbgl9haCq67gRWSxHXrwyRwNVBq+8n4amrA/f8Q7JyUMXM1
	 dPEl5D0Uq417tHyX+HOD+JCgXSg4vyyKwuds/B/pI2eNm5IywvcCOeJ+C9pudKmUUrQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="ll/VjsG+";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ACA17606A322
	for <linux-acpi@vger.kernel.org>; Tue, 15 Dec 2026 13:22:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ll/VjsG+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 824851F01568
	for <linux-acpi@vger.kernel.org>; Tue, 15 Dec 2026 13:22:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797340920;
	bh=B/x5LeJ3ui0WaKQp2GrcKfyn3ZBEjbhZi/PLzLD8Dbw=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=ll/VjsG+rA18sobHijibymP+suaQygU4Yu5qe30IGcqXQPGDzVB/Lxn+kxMh/yP4o
	 YtNoL60arkK8L2ukytrj6LupHielciTnBtEGmAPEf2NXeB7RJNrOGN6zJa8hryflFe
	 001gz/CxL+EsO4BzlpCybzZX01Ey4TKfyldFIgtLI1S5mZkPblEuD46EYF8RBaTZCX
	 yV777MQIDJRKgHTeetU0H9dFeCAtSTnOlrycSCUj4zypeWXoUU3R8ERZVec6Ww3FdK
	 Rg+rsk4e1hEGvvylRlGi2e7ty+DWpB3W6xOP8jHJLlh0/SalVKExnx2GWFRP7QSeXR
	 miLRveR0UYXRg==
Received: by mail-lf1-f48.google.com with SMTP id 2adb3069b0e04-5c39cf38c31so406195e87.3
        for <linux-acpi@vger.kernel.org>; Tue, 15 Dec 2026 05:22:00 -0800 (PST)
X-Gm-Message-State: AB4q+uEsTEHi53degf7ZoUJFJOAchqY851mmW8gEm+kRzy6BvaF/r3aV
	WMgHQrWI9olsYmvtRAy5p/uHZc+q/wtduE78IYOgJDhfTMmb2aFfArFPJjb3cTT78ZHD1N/vAHD
	YUfvGyKiEyQHSRqPu6KwfPFA3F4Z8yPY=
X-Received: by 2002:a05:6512:33d1:b0:5c3:9ff8:3eb4 with SMTP id
 2adb3069b0e04-5c53f063d54mr705286e87.41.1797340918947; Tue, 15 Dec 2026
 05:21:58 -0800 (PST)
X-Mailing-List: linux-acpi@vger.kernel.org
List-Id: <linux-acpi.vger.kernel.org>
List-Post: <mailto:linux-acpi@vger.kernel.org>
List-Help: <mailto:linux-acpi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-acpi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-acpi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-acpi+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261215113135.1983020-1-zhangpengjie2@huawei.com> <92d3aa06-706b-4959-9b60-10460fa914cd@arm.com>
In-Reply-To: <92d3aa06-706b-4959-9b60-10460fa914cd@arm.com>
From: "Rafael J. Wysocki (Intel)" <rafael@kernel.org>
Date: Tue, 15 Dec 2026 14:21:46 +0100
X-Gmail-Original-Message-ID: <CAJZ5v0hcrbZ4wCNs+zQ34xwF-c2K6FeidJ-BsDFTmJTVOzTP3g@mail.gmail.com>
X-Gm-Features: Aa3M54ogKGE6_dpdJQ3C5nd0sNyHIpqqKf7deuvEAQNV59cBXzqtIatclIXFBno
Message-ID: <CAJZ5v0hcrbZ4wCNs+zQ34xwF-c2K6FeidJ-BsDFTmJTVOzTP3g@mail.gmail.com>
Subject: Re: [PATCH v2] ACPI: CPPC: Tolerate a zero Guaranteed Performance value
To: Christian Loehle <christian.loehle@arm.com>, Pengjie Zhang <zhangpengjie2@huawei.com>
Cc: linux-acpi@vger.kernel.org, linux-pm@vger.kernel.org, linuxarm@huawei.com, 
	zhanjie9@hisilicon.com, prime.zeng@hisilicon.com, wanghuiqiang@huawei.com, 
	xuwei5@huawei.com, zhenglifeng1@huawei.com, yubowen8@huawei.com, 
	wangzhi12@huawei.com, mojunjun4@huawei.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 15, 2026 at 12:50=E2=80=AFPM Christian Loehle
<christian.loehle@arm.com> wrote:
>
> On 12/15/26 11:31, Pengjie Zhang wrote:
> > Commit 32299b29a887 ("ACPI: CPPC: Validate _CPC entry and control
> > semantics") added a range check for Guaranteed Performance when the
> > corresponding register is present.
> >
> > On Huawei Kunpeng servers, _CPC provides a non-NULL SystemMemory
> > descriptor for the Guaranteed Performance register. Firmware leaves
> > the register uninitialized. It reads as zero, which is below
> > Lowest Performance. As a result, cppc_get_perf_caps() returns -EFAULT
> > and the cppc_cpufreq driver fails to initialize.
> >
> > Since cppc_get_perf_caps() already reports zero for Guaranteed
> > Performance when the register is absent, treat a zero readback the
> > same way and only validate nonzero values.
> >
> > Fixes: 32299b29a887 ("ACPI: CPPC: Validate _CPC entry and control seman=
tics")
> > Signed-off-by: Pengjie Zhang <zhangpengjie2@huawei.com>
>
> Reviewed-by: Christian Loehle <christian.loehle@arm.com>

Applied as 7.5 material, thanks!

> > ---
> > Changes in v2:
> > - Describe the firmware behavior on Huawei Kunpeng servers in the
> >   commit message.
> > v1: https://lore.kernel.org/r/20261214130401.2124360-1-zhangpengjie2@hu=
awei.com
> > ---
> >  drivers/acpi/cppc_acpi.c | 3 +--
> >  1 file changed, 1 insertion(+), 2 deletions(-)
> >
> > diff --git a/drivers/acpi/cppc_acpi.c b/drivers/acpi/cppc_acpi.c
> > index f6b457c21b25..d2395023bbf9 100644
> > --- a/drivers/acpi/cppc_acpi.c
> > +++ b/drivers/acpi/cppc_acpi.c
> > @@ -2963,8 +2963,7 @@ int cppc_get_perf_caps(int cpunum, struct cppc_pe=
rf_caps *perf_caps)
> >           high > U32_MAX || low > U32_MAX || guaranteed > U32_MAX ||
> >           nom > U32_MAX || ref > U32_MAX || min_nonlinear > U32_MAX ||
> >           high < min_nonlinear || min_nonlinear < low ||
> > -         (CPC_SUPPORTED(guaranteed_reg) &&
> > -          (guaranteed < low || guaranteed > high))) {
> > +         (guaranteed && (guaranteed < low || guaranteed > high))) {
> >               ret =3D -EFAULT;
> >               goto out_err;
> >       }
>
