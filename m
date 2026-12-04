Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796409943;
	b=IV7QP4z7TtwxQot/71CNhc2HUxmusU3Feddu8L0LAmy43yThRebAJca1vzR4dfmsf18s
	 KDn8jUoWelSR6jMh9VCn/B/GRFqAiiK+uAtd2ezcLxVWY+PxBE2oDws6BiiJqkWk0CD+c
	 l9DypRfnQzTFCj+jZ4ow1Q2IyAHZxyHM6jLEsYIVl+dU6oG4dprv8QFifoLVLs8fthWtH
	 hvZvl5/oY3J5XP2r9QXgAif16nAwfpGF+9Z9bbE+IT1K9v+sN8F8AQznqbWPrKREvsFN6
	 RNr0tPm99ryxyjEFQs/hokKkv4BonG0Aqq/tQb5OtzS/wY70KBRf8v3Cf639jVN470A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796409943;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=Y44qtcx9/dQXWtaLoflmcEOHmWM84iuW3J5w4qCE/aM=;
	b=bm1UaGAupsflGkXsBWCKApR/MsiV+UxnljAukQ7ZJbIPRVn9BhuqLbOPn4YyGMzSBdvO
	 6wiK7qu2uEFAZOv+7JejVS3hjN9UIEMdR/oCJtmkTa2lXaqJHTrq3nBiYbIJX9UsIefW4
	 ZmwJsiHWvJdc4SSXyrNaQg3FxXXAqmetdVuQ+l0m+1WZvXwI5afYhYe1piP7G/nx3nvwU
	 pPeHQusnIvaNGq3rfSS1/4SVUpb/9mxtccA91PoYNm5qmgGE2XKiCGer6MisXNrIO3zeH
	 XszH8f8dFE1sZzIXR1UxWVGVg71J0HrGxaQf88o8dK0btTMoiKZzZFS/g4VG50w0Kew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IaHaZ2LI;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 128E8606A330
	for <linux-acpi@vger.kernel.org>; Fri,  4 Dec 2026 18:45:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IaHaZ2LI
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A63551F00936
	for <linux-acpi@vger.kernel.org>; Fri,  4 Dec 2026 18:45:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796409942;
	bh=Y44qtcx9/dQXWtaLoflmcEOHmWM84iuW3J5w4qCE/aM=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=IaHaZ2LI427ykXJnFLF83PBRxONckrSs28+zLShzMjY03Vc9dHukiSYVvYeE72j12
	 BXjmR4dw902xbagPSLRTvdzAiJug0jxE0QQgfeBjaqm5bufZijiIgwpQQy3d7mV3xN
	 VKFRfIQzjwC2SFHdElRuzXy1YoC/FfeulyxEvy6Orevlrqqlal1IFeH7qncpKh5Er4
	 BrTHsBov1TU1qNxoKnoRnK01bJn4MPCGAamdmnsp9kWqYQo5bEPaLfs8bRCpPgc9r/
	 pY9OdNKlp6fn1uwig5NXxUDRCI0QQoyC+uJebb0sn/D7YEVUb3IiitPwBW/DvhD+TK
	 DgRPwNRVdwF0w==
Received: by mail-lf1-f44.google.com with SMTP id 2adb3069b0e04-5c37d986d43so805040e87.0
        for <linux-acpi@vger.kernel.org>; Fri, 04 Dec 2026 10:45:42 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErHUwD+C0Nh4ZNjckXBVnAucoh/AevyyQvpDtkb8em4POoFUbbRt2rANdlQ/QdyvqEz8jG9Fxfw9Qek9@vger.kernel.org
X-Gm-Message-State: APuU4Z/J9TdhT8e7AkgKBXcfbR+2YA1iMU8NumXVe6TUTT3tXTtIC03e
	tC85Zk1Mu/nOL8/ya3zltR5TikS+Wp3AGc7SQq6yiEog4RcgkNkb0QLuGWURmN96c9Fyd7WzzGu
	lOWzu1vvgaceLx3rdiArFwX+UeNkPPxY=
X-Received: by 2002:a05:6512:b0b:b0:5c0:d7c:7a1 with SMTP id
 2adb3069b0e04-5c386168e53mr847510e87.25.1796409941132; Fri, 04 Dec 2026
 10:45:41 -0800 (PST)
X-Mailing-List: linux-acpi@vger.kernel.org
List-Id: <linux-acpi.vger.kernel.org>
List-Post: <mailto:linux-acpi@vger.kernel.org>
List-Help: <mailto:linux-acpi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-acpi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-acpi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-acpi+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261203122817.2151291-1-guanghuifeng@linux.alibaba.com>
In-Reply-To: <20261203122817.2151291-1-guanghuifeng@linux.alibaba.com>
From: "Rafael J. Wysocki (Intel)" <rafael@kernel.org>
Date: Fri, 4 Dec 2026 19:45:28 +0100
X-Gmail-Original-Message-ID: <CAJZ5v0hUVxfNP1-VP04PhyGc30sG_pJXsbrQgitpFN0w4Cw6pw@mail.gmail.com>
X-Gm-Features: Aa3M54rR6kkbFPeVe1YK3WMQfAkJ0WhYio7NlrPV82uAniFGZZVvtzrOtlVbcp8
Message-ID: <CAJZ5v0hUVxfNP1-VP04PhyGc30sG_pJXsbrQgitpFN0w4Cw6pw@mail.gmail.com>
Subject: Re: [PATCH] ACPI: FPDT: Fix ioremap leak in fpdt_process_subtable()
 error path
To: Guanghui Feng <guanghuifeng@linux.alibaba.com>
Cc: rafael@kernel.org, lenb@kernel.org, linux-acpi@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 3, 2026 at 1:28=E2=80=AFPM Guanghui Feng
<guanghuifeng@linux.alibaba.com> wrote:
>
> fpdt_process_subtable() maps the entire FPDT subtable with
> acpi_os_map_memory() in order to walk the records it contains and to
> hand the mapping over to the FBPT/S3PT sysfs binary attributes
> afterwards.
>
> Every error exit from the record walking loop jumps to the err label,
> which only removes the sysfs attributes and groups created so far and
> never drops that mapping.  All of the error paths are taken before the
> mapping is stored in bin_attr_*.private, so it is still owned by
> fpdt_process_subtable() alone at that point and leaks, wasting kernel
> address space on every boot of a system with a malformed FPDT.
>
> Fix this by releasing the mapping in the error path, after the sysfs
> attributes and groups that may point into it have been removed.  The
> mapping is published in bin_attr_*.private only once the whole record
> list has been walked successfully, so it can never be equal to a
> pointer stored there when the error path is reached and no double
> unmap is possible.
>
> The success path is intentionally left untouched: it keeps the mapping
> alive for the sysfs binary attributes by design.
>
> Fixes: a83c68a3bf7c ("ACPI: FPDT: properly handle invalid FPDT subtables"=
)
> Signed-off-by: Guanghui Feng <guanghuifeng@linux.alibaba.com>
> ---
>  drivers/acpi/acpi_fpdt.c | 8 ++++++++
>  1 file changed, 8 insertions(+)
>
> diff --git a/drivers/acpi/acpi_fpdt.c b/drivers/acpi/acpi_fpdt.c
> index 79191ed20f76..f7d3e42f33a4 100644
> --- a/drivers/acpi/acpi_fpdt.c
> +++ b/drivers/acpi/acpi_fpdt.c
> @@ -321,6 +321,14 @@ static int fpdt_process_subtable(u64 address, u32 su=
btable_type)
>         if (record_resume)
>                 sysfs_remove_group(fpdt_kobj, &resume_attr_group);
>
> +       /*
> +        * The subtable mapping is handed over to the sysfs binary attrib=
utes
> +        * only after all the records have been walked successfully, so i=
t is
> +        * still owned by this function here.  Drop it once the attribute=
s
> +        * that may point into it are gone.
> +        */
> +       acpi_os_unmap_memory(subtable_header, length);
> +
>         return result;
>  }
>
> --

Applied as 7.5 material with the Fixes: tag corrected as per Sashiko's
suggestion:

https://sashiko.dev/#/patchset/20261203122817.2151291-1-guanghuifeng%40linu=
x.alibaba.com

Thanks!
