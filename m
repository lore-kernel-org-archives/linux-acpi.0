Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.41
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797572908;
	b=pHlcfsuVG77WDnj8ZM3SdL8vRX0Oy+n60K45pQ4OFji2n2nOjCmo4pJvNFW/UtROjjth
	 CcBt/3Xl6MzcVYXae08RZOmYZysKnRVwbaSa5N1y9rIiluvi4X+1xjni38AM5BkzUFM94
	 k/Dq8ziMWa8k0TSsjYtKWaWwWvggL4uguOvEcNL0B5a0X6O+qc++jbIXYfzFbW1T/OOqo
	 dLdW6umqLS98dMdYRVACaSuyDnAqapk7bEZcuYtHbX9qK/rt1LX3gqkpizvBhfJ3Gh6Rq
	 udYs7KafGUS5zWzpb1byRsqBvUIv3wKZEMqP6aoXargSpiEQnLO0EhLZRf9Fci1+lDg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797572908;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=H0TgqZH/+AVq2gj9OuPhoxc58pXYk1JzOKgj1HWPBy4=;
	b=0qhcdz/dk5P/9Y9t+yPwx3vEI3Vbdj0NOx2uRfOwo/RWGd4oT4e6jYocHM9/GtfruOx1
	 6QGOKCp3ft2acGvbMuUNvxQIkxqcRYy+KiYz3fdBAC7CFmoZILVCXfWdTWRo32HFoWHXT
	 9R2TsPkjvIEbECR3rfeeTV4Ks4rt58CJdn2gXTh9rIJfft+mKuT6DN/MO2gLk6Xh2DhWH
	 dIg+uFnloy9VzFqI6X66kTdRsTZ5nFsfUeVMhRJS/gFXXx4Lw2qvTd+6fCskTTD7Vwdj6
	 EfVEgaLssOSg2nd+G+Syu4ZawReG0NHPYDPbepfV1FBn+feGNMi5GwLvc3qVvxpEiWw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=brainfault.org;
	spf=none smtp.mailfrom=brainfault.org;
	dkim=pass header.d=brainfault.org header.i=@brainfault.org header.a=rsa-sha256 header.s=google header.b=mcH6x0Os;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F2FCC606A32D
	for <linux-acpi@vger.kernel.org>; Fri, 18 Dec 2026 05:48:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F2FCC606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=brainfault.org
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=brainfault.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=brainfault.org header.i=@brainfault.org header.a=rsa-sha256 header.s=google header.b=mcH6x0Os
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4bd85564de9so12237625e9.2
        for <linux-acpi@vger.kernel.org>; Thu, 17 Dec 2026 21:48:27 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797572906; cv=none;
        d=google.com; s=arc-20260327;
        b=sBPCP/XEddCTjUjZ8q5vD/8IeQVA2FmlrnxCkhY2Cct8+2PFF5PMhf1NFsNisOFDbr
         BZbPjz1iGCdJU2otkZDx4uemlOHbqhcNuBjgxkc331VHB59D4ofbJ+Pjy0e+KM5TafBr
         VklC4Wpb/3wcMvVVvJQB/IAa6JeaXC0J7IuPErC4TKjp1pId0PKfce4ux24hBD3du/Be
         wR/Zt3pgMMH7BIJ+rE9iMquBhoEdvTqMgMwRx7bp+DrAyTZ9P3eyrSkf+pcmsGPwNZsX
         KhJhctKM63OivlOwo587hQzmCelhDoqc+qX8wiY3FZOYr74dLhonuh3yZZaozqlJOGRL
         Vflw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=H0TgqZH/+AVq2gj9OuPhoxc58pXYk1JzOKgj1HWPBy4=;
        fh=1sND5Rdf2h7zIWvpvxlyg3GLYHrIR7FOc+WQdAld8Sw=;
        b=HpVDCVuVNYD4d2CYrMpY/59GKXBiLRa3fZKaxRrF+XzCYddgUuNAa0Dy+p0rt7ZaxG
         VFoPFka8WJu56loUTmrXz/2im2JuExMlkVzPKC55nuo88mzbGgNzl89DYJ1Li3Acfja6
         tNU9ec1luYW1K4V0bH7fh5JWEXRJapw8i1Np/dgldiOevH1taddnBmAk92CgPBOw0mi0
         RQGJEtGP0I6G64mWr28IY8/l5gnA2ZiZ+Tjg0KknJtoYLXjT4S7yumenW5O3jtMGrHd+
         frG09Z1+dSUZCwiIqAfuJCiIC2Sn8F1eyQJGrXn8n5vXSdXJARazbYfDz7RfiJ3sCb03
         yfUw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=brainfault.org; s=google; t=1797572906; x=1798177706; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=H0TgqZH/+AVq2gj9OuPhoxc58pXYk1JzOKgj1HWPBy4=;
        b=mcH6x0OspciUKkSlh6GWq/zQUjkkeC/kFa40lhTJxUp+NpmmgeZ2Zg4PfI3BpAiOWk
         ZgSIbSZmcZz0h/snFphXrDycRb65J1M5QoLjrMqOieshKTTseVunF6if9OnDDKuGN1Cv
         c6pzEMVBFbRCXVbViZV1J325zmHtHgXl9a/o4WHzaKcFzIUnk8vFh47cQx6j5y8xphM1
         FK0ykyCNdFRUAyLC/f5yqP8DMcYrFwtAFjwAPlhVIViJjVcnqmmr8ddRSeHg90i2GlDq
         Qgkwilm2i29MVa/31yvR8VUD3I0SBPRGQtyjkfrRxvXGPrsI3mpUUNVJFmNfM9vWlvQU
         l6eA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797572906; x=1798177706;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=H0TgqZH/+AVq2gj9OuPhoxc58pXYk1JzOKgj1HWPBy4=;
        b=ZgPj3AyfdDKIC0flcMXp698sutbU/YxlRH4ptwfDeo82JJ2Pzb+KbXcbHhfvjVyjT8
         wHDJePny7m19W8JFiS3uq8woMGqNSNVgbK3cMD8y04r+JutPz7fHCw9uBFqYUkWoxUzE
         GVRf3qz82znkp93lxoaCl2y6fJvsl48cM/YETG6NllQVUuNDAg/zXarWE506NJoAFdUg
         9/vw1/kXTvtFFWi8l3Jf79ZRsZH5ujUROw2gnJmcl12LmQw0YXD18rw8sY+B2+S/uC6T
         oMthfVswypDbzZWwFVxAyLwKLhh3zVlJUI/9LVdcnKBJ828e3RK+N4cBAh3JqDpwNGcE
         OKJA==
X-Forwarded-Encrypted: i=1; AL+hErHRID7j5e9w4xONCWLl8O3cZ9INwggnhvbe9IuyqHqKxd30kWo7TJBqqkAgdpYa25lV936Pb5xJ1Yfk@vger.kernel.org
X-Gm-Message-State: AB4q+uE6vWtJFT+0fc2lMUzpLR+sNilekq/J/TGtAJP2ACO5dWY1FfYz
	35kgWMdGsv+p0oU8ejYK2YHott0cfilPNfuvwxTJw/VIJ6lw2eKuOXT/tJvaPxjn9DuXv7Lb7mj
	fDc752oxgu9pxiE4E32MXfeocDILiKQDqAYzJ1sEfnw==
X-Gm-Gg: AZFdTZdd6dgLTr/pAyZT6lHT3DF+MLxWnUjzOB5IuIWKZmd0ECoji6A3XwsBZVnmAHr
	T7k2QbUnYo8oRssMJQKm/fEFDOojRKwnPE++6bC4cyBg/Dfw33PKBWmE/cUMUD7OIJBR3ykeJKW
	voHZTkZmdNwx9LDCYUSs41ldoWCy1W47PtlsMVG4xTHYltpJeRkRtGDUXJh+0oZdufNwQuAwC61
	Hz3hoRXVKNxQcV5mOvp8GYcijKBVsD9WXGrKX9W/lh7GNu/+9TB9CH2mRz6v0QxwqQXte4EXmGB
	PVZu3sO9GpcFMNk3Wlny50VDRoVDXy+eX929qkFzkOwldrPK9iSSDF5OirrvqeLaaw03bP5QOUI
	etpvGHFTBqu9cJG230h6VUbM61M50Kjb1LROdIYfXKDMrzkgSRsCqI+ao/0bEV+k7cqAESnQyuD
	vArGlKJPU3E+4Ix8wE6WULNH0QLCPmw6fXUaTNXrKAIyw2YuVp1AH/2XrYrd5PNzvY2yCqz/UYQ
	tA7CQ==
X-Received: by 2002:a05:600c:3f16:b0:4a1:fa27:df7c with SMTP id
 5b1f17b1804b1-4bd9e0fa802mr64974765e9.34.1797572906233; Thu, 17 Dec 2026
 21:48:26 -0800 (PST)
X-Mailing-List: linux-acpi@vger.kernel.org
List-Id: <linux-acpi.vger.kernel.org>
List-Post: <mailto:linux-acpi@vger.kernel.org>
List-Help: <mailto:linux-acpi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-acpi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-acpi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-acpi+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20260924073714.1650588-1-himanshu.chauhan@oss.qualcomm.com> <20260924073714.1650588-8-himanshu.chauhan@oss.qualcomm.com>
In-Reply-To: <20260924073714.1650588-8-himanshu.chauhan@oss.qualcomm.com>
From: Anup Patel <anup@brainfault.org>
Date: Fri, 18 Dec 2026 11:18:13 +0530
X-Gm-Features: Aa3M54qlzhUBurwzO2Exo4I7gpnDkDgcFH5klTpSWnBaodKZggUpd5eA1oRd5pk
Message-ID: <CAAhSdy2AxtRdQtgYv0AzBd21pfkxgDDf3OWeLap0rhgiFyyoAw@mail.gmail.com>
Subject: Re: [PATCH v5 7/9] riscv: Introduce HEST SSE notification handlers
To: Himanshu Chauhan <himanshu.chauhan@oss.qualcomm.com>
Cc: linux-riscv@lists.infradead.org, linux-kernel@vger.kernel.org, 
	linux-acpi@vger.kernel.org, linux-efi@vger.kernel.org, 
	acpica-devel@lists.linux.dev, anup.patel@oss.qualcomm.com, ardb@kernel.org, 
	conor@kernel.org, james.morse@arm.com, lenb@kernel.org, palmer@dabbelt.com, 
	paul.walmsley@sifive.com, robert.moore@intel.com, sunilvl@oss.qualcomm.com, 
	tony.luck@intel.com, zhangzhanpeng.jasper@bytedance.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Sep 24, 2026 at 1:13=E2=80=AFPM Himanshu Chauhan
<himanshu.chauhan@oss.qualcomm.com> wrote:
>
> Add config option to enable SSE in APEI. When it is enabled, functions
> to register/unregister a ghes entry with SSE are avilable along with
> low and high priority event handers. If a SSE notification type is
> determined, a ghes common handler to handle an error event is registered.
>
> Signed-off-by: Himanshu Chauhan <himanshu.chauhan@oss.qualcomm.com>
> ---
>  drivers/acpi/apei/Kconfig |  5 ++
>  drivers/acpi/apei/ghes.c  | 99 ++++++++++++++++++++++++++++++++++-----
>  2 files changed, 93 insertions(+), 11 deletions(-)
>
> diff --git a/drivers/acpi/apei/Kconfig b/drivers/acpi/apei/Kconfig
> index 428458c623f0..895a843d0e36 100644
> --- a/drivers/acpi/apei/Kconfig
> +++ b/drivers/acpi/apei/Kconfig
> @@ -46,6 +46,11 @@ config ACPI_APEI_SEA
>         depends on ARM64 && ACPI_APEI_GHES
>         default y
>
> +config ACPI_APEI_SSE
> +       bool
> +       depends on RISCV && RISCV_SBI_SSE && ACPI_APEI_GHES
> +       default y
> +
>  config ACPI_APEI_MEMORY_FAILURE
>         bool "APEI memory error recovering support"
>         depends on ACPI_APEI && MEMORY_FAILURE
> diff --git a/drivers/acpi/apei/ghes.c b/drivers/acpi/apei/ghes.c
> index fe10ab0e02f6..1a6d21f7992b 100644
> --- a/drivers/acpi/apei/ghes.c
> +++ b/drivers/acpi/apei/ghes.c
> @@ -17,6 +17,8 @@
>   *   Author: Huang Ying <ying.huang@intel.com>
>   */
>
> +#include <linux/err.h>
> +#include <linux/riscv_sbi_sse.h>
>  #include <linux/arm_sdei.h>
>  #include <linux/kernel.h>
>  #include <linux/moduleparam.h>
> @@ -100,6 +102,11 @@
>  #define FIX_APEI_GHES_SDEI_CRITICAL    __end_of_fixed_addresses
>  #endif
>
> +#ifndef CONFIG_RISCV_SBI_SSE
> +#define FIX_APEI_GHES_SSE_LOW_PRIORITY __end_of_fixed_addresses
> +#define FIX_APEI_GHES_SSE_HIGH_PRIORITY        __end_of_fixed_addresses
> +#endif
> +
>  static ATOMIC_NOTIFIER_HEAD(ghes_report_chain);
>
>  static inline bool is_hest_type_generic_v2(struct ghes *ghes)
> @@ -1682,6 +1689,63 @@ static int apei_sdei_unregister_ghes(struct ghes *=
ghes)
>         return sdei_unregister_ghes(ghes);
>  }
>
> +#if defined(CONFIG_ACPI_APEI_SSE)
> +/* SSE Handlers */
> +static int __ghes_sse_callback(struct ghes *ghes,
> +                              enum fixed_addresses fixmap_idx)
> +{
> +       if (!ghes_in_nmi_queue_one_entry(ghes, fixmap_idx)) {
> +               irq_work_queue(&ghes_proc_irq_work);
> +
> +               return 0;
> +       }
> +
> +       return -ENOENT;
> +}
> +
> +/* Low priority */
> +static int ghes_sse_lo_callback(u32 event_num, void *arg, struct pt_regs=
 *regs)
> +{
> +       static DEFINE_RAW_SPINLOCK(ghes_notify_lock_sse_lo);
> +       struct ghes *ghes =3D arg;
> +       int err;
> +
> +       raw_spin_lock(&ghes_notify_lock_sse_lo);
> +       err =3D __ghes_sse_callback(ghes, FIX_APEI_GHES_SSE_LOW_PRIORITY)=
;
> +       raw_spin_unlock(&ghes_notify_lock_sse_lo);
> +
> +       return err;
> +}
> +
> +/* High priority */
> +static int ghes_sse_hi_callback(u32 event_num, void *arg, struct pt_regs=
 *regs)
> +{
> +       static DEFINE_RAW_SPINLOCK(ghes_notify_lock_sse_hi);
> +       struct ghes *ghes =3D arg;
> +       int err;
> +
> +       raw_spin_lock(&ghes_notify_lock_sse_hi);
> +       err =3D __ghes_sse_callback(ghes, FIX_APEI_GHES_SSE_HIGH_PRIORITY=
);
> +       raw_spin_unlock(&ghes_notify_lock_sse_hi);
> +
> +       return err;
> +}
> +
> +static int apei_sse_register_ghes(struct ghes *ghes)
> +{
> +       return sse_register_ghes(ghes, ghes_sse_lo_callback,
> +                                ghes_sse_hi_callback);
> +}
> +
> +static int apei_sse_unregister_ghes(struct ghes *ghes)
> +{
> +       return sse_unregister_ghes(ghes);
> +}
> +#else /* CONFIG_ACPI_APEI_SSE */
> +static int apei_sse_register_ghes(struct ghes *ghes) { return -EOPNOTSUP=
P; }
> +static int apei_sse_unregister_ghes(struct ghes *ghes) { return -EOPNOTS=
UPP; }
> +#endif
> +
>  static int ghes_probe(struct platform_device *ghes_dev)
>  {
>         struct acpi_hest_generic *generic;
> @@ -1728,6 +1792,14 @@ static int ghes_probe(struct platform_device *ghes=
_dev)
>                 pr_warn(GHES_PFX "Generic hardware error source: %d notif=
ied via local interrupt is not supported!\n",
>                         generic->header.source_id);
>                 goto err;
> +       case ACPI_HEST_NOTIFY_SSE:
> +               if (!IS_ENABLED(CONFIG_ACPI_APEI_SSE)) {
> +                       pr_warn(GHES_PFX "Generic hardware error source: =
%d notified via SSE is not supported\n",
> +                               generic->header.source_id);
> +                       rc =3D -EOPNOTSUPP;
> +                       goto err;
> +               }
> +               break;
>         default:
>                 pr_warn(FW_WARN GHES_PFX "Unknown notification type: %u f=
or generic hardware error source: %d\n",
>                         generic->notify.type, generic->header.source_id);
> @@ -1795,6 +1867,17 @@ static int ghes_probe(struct platform_device *ghes=
_dev)
>                 if (rc)
>                         goto err;
>                 break;
> +
> +       case ACPI_HEST_NOTIFY_SSE:
> +               rc =3D apei_sse_register_ghes(ghes);
> +               if (rc) {
> +                       pr_err(GHES_PFX "Failed to register for SSE notif=
ication on vector %d\n",
> +                              generic->notify.vector);
> +                       goto err;
> +               }
> +               pr_err(GHES_PFX "Registered SSE notification on vector %d=
\n",
> +                      generic->notify.vector);

I had mentioned on your previous version to replace this pr_err()
to pr_info() or pr_debug().

> +               break;
>         default:
>                 BUG();
>         }
> @@ -1824,7 +1907,6 @@ static int ghes_probe(struct platform_device *ghes_=
dev)
>
>  static void ghes_remove(struct platform_device *ghes_dev)
>  {
> -       int rc;
>         struct ghes *ghes;
>         struct acpi_hest_generic *generic;
>
> @@ -1858,16 +1940,11 @@ static void ghes_remove(struct platform_device *g=
hes_dev)
>                 ghes_nmi_remove(ghes);
>                 break;
>         case ACPI_HEST_NOTIFY_SOFTWARE_DELEGATED:
> -               rc =3D apei_sdei_unregister_ghes(ghes);
> -               if (rc) {
> -                       /*
> -                        * Returning early results in a resource leak, bu=
t we're
> -                        * only here if stopping the hardware failed.
> -                        */
> -                       dev_err(&ghes_dev->dev, "Failed to unregister ghe=
s (%pe)\n",
> -                               ERR_PTR(rc));
> -                       return;
> -               }
> +               apei_sdei_unregister_ghes(ghes);
> +               break;
> +
> +       case ACPI_HEST_NOTIFY_SSE:
> +               apei_sse_unregister_ghes(ghes);
>                 break;
>         default:
>                 BUG();
> --
> 2.43.0
>
>

Regards,
Anup
