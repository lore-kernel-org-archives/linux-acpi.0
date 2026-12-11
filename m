Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797018538;
	b=Im9dh8G+xm4MQWN9FsZ94hVhahYGxIEsNJpAdIYqm9apclGZye5Rzog3EfyaffUTpadJ
	 4P6t8uSTIi+6o5PTG8kq5qMxHBo1eTIWv8DMgiYtqvJtnTH130yEWobIpap201DTS2I67
	 zzxuN1OEXdXzsY2xhGchftqEAuPTfUThIWP+s/az0qVdJ2MOwJARA/Y8kbBmyvCPrWN5Y
	 MnppOtduh9eKIonc61TGDw2mbYMCQpaO+DcM+RgD8rPmLfIkWJqANvIGPDY3nljq+d+AN
	 N0sPcY954RtOOGxEppkq2QnWthYLsNAuElqgBUPkiBna3VzmDQxnyALyH8uZBzCc8bw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797018538;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=BTAhB6dyMIvbmdmP2/egPsPPvgiyjtlYonQifoRILUs=;
	b=dQrjDNu//+ve/TRFv/cd3QwqmEJJ93VmI7RDRC58OYPjcNUshZUUoW1rCSNwVNcuYMAu
	 KL5LT5+y6YwelCE20I9El8gJZwJdc6LmmN4xLUtd+A9L1Ni/tuirrNeZQabzRZudsJ8ad
	 NUmXC0Mn3nwYvSfmdw40BwPfbTjzndX/Khv5c8skn85+KiBVDGMBTYqR5PmWu9Uj6vLXM
	 BlDgp7BgT6tqfXw7A3dM3F6YCOeCpiyt+0lH1o58k/66vVRpz37n0U1sE+4/GiQM0njLp
	 v+jwld8aha7WExABx+wJ7bVpzbRgr0ieXSY6dCeddqHwKKQlUJHVI75ZJcQ1/cpL0Yg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="g/IdIq/n";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 40A1B606A31A
	for <linux-acpi@vger.kernel.org>; Fri, 11 Dec 2026 19:48:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=g/IdIq/n
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1D6611F01563
	for <linux-acpi@vger.kernel.org>; Fri, 11 Dec 2026 19:48:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797018538;
	bh=BTAhB6dyMIvbmdmP2/egPsPPvgiyjtlYonQifoRILUs=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=g/IdIq/nm9SqnTPKjKB29N4gxpQBEsU6lgdXNxakvG4iQpyoe+MWx1x+R8REv15+6
	 Rr/yM6EB0LwlhwtnAs1iQ6HkxDsdAaPWEfagijPq56UVBIUaPopocSiaPZ/ApOKDPv
	 JnrFl8hisnePI7Z4vPZ3eMlg0S+EAD/LVU6EdQG2igaNNSMi3jV4+uXP7W0x0G66dd
	 Vf9fllsQArdWxQcM0iz0dHsfJ1qnTt6VpdapFC3IYwNV2Y+8SiiVBhm2lrapcAb670
	 SKyc716127aoRL8gPfiHO6eG9adAwo3o7hFkI88tvBzHSpFAAC78w7L8x1mEWeZ5Gn
	 ziW1FYYhO4jaQ==
Received: by mail-lf1-f50.google.com with SMTP id 2adb3069b0e04-5c39dfe8f97so896696e87.0
        for <linux-acpi@vger.kernel.org>; Fri, 11 Dec 2026 11:48:58 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErFo4+hgBJk+nDQI2ZUu+NvKGZ2hVxVYQkeN+2CYK7yupuVyHytLu0PHp59XalwN/PMEpRwnfxXXdSBc@vger.kernel.org
X-Gm-Message-State: AB4q+uFW9UAsJ50+sVT5NAZlPPZu5wzZ/uY6EvJ1/7+X9V6o7Qgza6gf
	3kUPw+1cKbhr0DDUaRr5SbwuxB6WnNM490erak1x8Xw4yQs1fisT3b1wfuBYRbF3Lgfkaa/Bbqe
	yD8wBaQhksUVBY1k74MLLHyTu4W7Lzzg=
X-Received: by 2002:a05:6512:340f:b0:5c3:b83e:c577 with SMTP id
 2adb3069b0e04-5c50556db16mr861471e87.47.1797018533609; Fri, 11 Dec 2026
 11:48:53 -0800 (PST)
X-Mailing-List: linux-acpi@vger.kernel.org
List-Id: <linux-acpi.vger.kernel.org>
List-Post: <mailto:linux-acpi@vger.kernel.org>
List-Help: <mailto:linux-acpi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-acpi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-acpi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-acpi+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261210033426.45484-1-abhishektamboli9@gmail.com>
In-Reply-To: <20261210033426.45484-1-abhishektamboli9@gmail.com>
From: "Rafael J. Wysocki (Intel)" <rafael@kernel.org>
Date: Fri, 11 Dec 2026 20:48:41 +0100
X-Gmail-Original-Message-ID: <CAJZ5v0iqPY_WbNSsthNDGQJH5YPS5RqMbZ6XKUNVFO3zOcwM0A@mail.gmail.com>
X-Gm-Features: Aa3M54o0e4VsUhGIhfkRkko6r3bS54--CxpjnzHHsAIryofrZ-EmDcRzoAMydag
Message-ID: <CAJZ5v0iqPY_WbNSsthNDGQJH5YPS5RqMbZ6XKUNVFO3zOcwM0A@mail.gmail.com>
Subject: Re: [PATCH] ACPI: EC: Add quirk for the Lenovo 82C5
To: Abhishek Tamboli <abhishektamboli9@gmail.com>
Cc: rafael@kernel.org, lenb@kernel.org, linux-acpi@vger.kernel.org, 
	ing.martingaldeano@gmail.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 10, 2026 at 4:34=E2=80=AFAM Abhishek Tamboli
<abhishektamboli9@gmail.com> wrote:
>
> Add a GPE quirk entry for the Lenovo 82C5 (V15-IIL) laptop.
>
> This fixes the SCI interrupt storm, lid events, brightness
> and mic mute hotkeys.
>
> Link: https://bugzilla.kernel.org/show_bug.cgi?id=3D222331
>
> Tested-by: Martin Galdeano <ing.martingaldeano@gmail.com>
> Signed-off-by: Abhishek Tamboli <abhishektamboli9@gmail.com>
> ---
>  drivers/acpi/ec.c | 11 +++++++++++
>  1 file changed, 11 insertions(+)
>
> diff --git a/drivers/acpi/ec.c b/drivers/acpi/ec.c
> index db24a9a252a8..04003e438414 100644
> --- a/drivers/acpi/ec.c
> +++ b/drivers/acpi/ec.c
> @@ -2007,6 +2007,17 @@ static const struct dmi_system_id ec_dmi_table[] _=
_initconst =3D {
>                         DMI_MATCH(DMI_PRODUCT_NAME, "HP 250 G7 Notebook P=
C"),
>                 },
>         },
> +       {
> +               /*
> +                * Lenovo V15-IIL (82C5)
> +                * https://bugzilla.kernel.org/show_bug.cgi?id=3D222331
> +                */
> +               .callback =3D ec_honor_dsdt_gpe,
> +               .matches =3D {
> +                       DMI_MATCH(DMI_SYS_VENDOR, "LENOVO"),
> +                       DMI_MATCH(DMI_PRODUCT_NAME, "82C5"),
> +               },
> +       },
>         {
>                 /*
>                  * Samsung hardware
> --

Applied as 7.5 material, thanks!
