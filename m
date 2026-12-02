Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796240853;
	b=gdNQO2cCKWVv+LCynrU9zd2LYUosmZvO2c8mYahmibjs6B5UNDgNyj02FLAw4XBUg73y
	 Y6sNPImJRW6kGbC8FSzmmFrS+5YxnQ5xNpTkSHHGpLqcKDCL6CWRJGJbucBUkYLPzjB+u
	 ps1HX+a+0ax/iQDn+6/+zS/4b758qkVGTS1aqbWupXltNAlnLB0VqWll/kW9P5as0e7Nn
	 18GqivwqS9eeKhNMxsTC0FNxJA4GvzHUtcYKoet7BbAMxejQpqdjvA4hMsfxWIi61qbS+
	 17n/09PjpLhK5bZzpQgNranmdTK+MV9RFiaP6gy9+y2W/wdYb1B8SfJ7k7u2A19zaEQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796240853;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=olwwR0wv5ezS2xzqfEdluLY8PVuG8INZiomkKgsSmdE=;
	b=fHSSKzWzBaj/VRmy2TU+mSMRHXvC5JE7+ag4Xa5F95lVZB2CbYzc6xBzJVtBgV4yuS68
	 cUcxe81Vv7ajcQhqPal6a1xBACEBsqOHFpKBIoehQLglXtu3hAOqZFRbTJBt8U7elEBZu
	 UEp6407S6a6VimwxhjrLGdUfA2QKWS6XwG40EUF6jfbKSlyydW3xShOtMHUzsYBSsPYYy
	 sE+Ma4G+l8j2oSF/MqTw+XFh8QaJTr6aYiWCJ2QJlp2WTbh3ErGHhte8QC6Ux7NGNU0h2
	 C0yNJ0bpiTJ26VynSqVKnoLK050PG9QJ7ysk2c7ZZ6pAaYZbO6WDWlDjL8VT11aOZqA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MB9ZGvXi;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E1BBF606A330
	for <linux-acpi@vger.kernel.org>; Wed,  2 Dec 2026 19:47:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MB9ZGvXi
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B484F1F0089A
	for <linux-acpi@vger.kernel.org>; Wed,  2 Dec 2026 19:47:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796240852;
	bh=olwwR0wv5ezS2xzqfEdluLY8PVuG8INZiomkKgsSmdE=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=MB9ZGvXiw+/8ukufmg1Wa2BlGmSQreVOuzNkCt7+yOKyIAkNAGZt8hipvyd3SFYEf
	 Ae2N4KA8lnoeowQTeQJDdiQuyzDpJq7+bgdhiQaaQq0OtLEdolW/srMAOI6n9hy92o
	 Dl6r+/HcTxcilCfN5yYQQ3PtvG9Rco9LZlGz8499b6WXdDtDaYm/kM8nNvjzrpTtkN
	 IlGjNc7TNwbsCdl/FT+3d8h3vBANwTxXqpwhVq2O+t4pxnsifz2AEwQrLI5Z5AfNk5
	 6TI9HrNfqih+4CVMEDiriVvxDH+06swbjED5JLy8eJvMW4mgLSpgZwBJGayvVy2o0w
	 80yDFmfhJ6v6Q==
Received: by mail-lf1-f46.google.com with SMTP id 2adb3069b0e04-5c126f80426so12690182e87.1
        for <linux-acpi@vger.kernel.org>; Wed, 02 Dec 2026 11:47:32 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErFi9KtygrKNXbj1sUje/3ewkxVnpof3/0ditzT0R3K7Xe+sR6UMbOmdhmRrUAXqLEFjEUplTiBbq86y@vger.kernel.org
X-Gm-Message-State: APuU4Z8FLX+333K/C7ArYQMGHKUOL/d5Dyf8nfWSLSEeclMWJzZ6ksfa
	cylhFIeadCBAp3JXrvZI5IHCTi1OtMSA/GhqTUD6ss7E2ZOtF8fVef4e6/MTmTAuAv+UdTO0kwg
	51qahSl3FKq0TWDz4dpYjPiuUixtqPpI=
X-Received: by 2002:a05:6512:1394:b0:5bf:d004:a84d with SMTP id
 2adb3069b0e04-5c1bc6d11ebmr11278089e87.5.1796240851134; Wed, 02 Dec 2026
 11:47:31 -0800 (PST)
X-Mailing-List: linux-acpi@vger.kernel.org
List-Id: <linux-acpi.vger.kernel.org>
List-Post: <mailto:linux-acpi@vger.kernel.org>
List-Help: <mailto:linux-acpi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-acpi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-acpi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-acpi+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261130-acpi-lpit-residency-overflow-v1-1-baa9d8b085ce@gmail.com>
In-Reply-To: <20261130-acpi-lpit-residency-overflow-v1-1-baa9d8b085ce@gmail.com>
From: "Rafael J. Wysocki (Intel)" <rafael@kernel.org>
Date: Wed, 2 Dec 2026 20:47:17 +0100
X-Gmail-Original-Message-ID: <CAJZ5v0h4qNBoV1vL5DJ_k1a--TK-zTnBzk-T7z-nGWyeiOde1A@mail.gmail.com>
X-Gm-Features: Aa3M54qdRVe_Ofdv3S46dYRmbC_KG-jGUJiLRAy6VkA7iik7tuVoC1pGf1UG7yo
Message-ID: <CAJZ5v0h4qNBoV1vL5DJ_k1a--TK-zTnBzk-T7z-nGWyeiOde1A@mail.gmail.com>
Subject: Re: [PATCH] ACPI: LPIT: Avoid u64 multiplication overflow in
 residency counters
To: moncef.mechri@gmail.com
Cc: "Rafael J. Wysocki" <rafael@kernel.org>, Len Brown <lenb@kernel.org>, linux-acpi@vger.kernel.org, 
	Srinivas Pandruvada <srinivas.pandruvada@linux.intel.com>, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Nov 30, 2026 at 6:06=E2=80=AFAM Moncef Mechri via B4 Relay
<devnull+moncef.mechri.gmail.com@kernel.org> wrote:
>
> From: Moncef Mechri <moncef.mechri@gmail.com>
>
> lpit_read_residency_counter_us() converts a raw residency counter to
> microseconds as div64_u64(counter * 1000000ULL, frequency). The
> multiplication overflows u64 once the counter exceeds U64_MAX / 1000000,
> about 1.8e13 ticks, so a wide counter can wrap in the conversion long
> before the hardware counter rolls over.
>
> On a Dell XPS 13 7390 (i7-10710U), the LPIT CPU residency counter is
> MSR 0x632, 64 bits wide, with a counter frequency of 0, so
> lpit_update_residency() uses tsc_khz (1,599,960 kHz at that point). The
> exported low_power_idle_cpu_residency_us therefore wraps after about
> 11,529 s (3.2 hours) of total residency. On that laptop, MSR 0x632 read
> 36462035739024 while the sysfs file showed 11259838786 us, which is
> exactly ((36462035739024 * 1000000) mod 2^64) / 1599960000. The
> correct value is 22789342070 us. Across a 20,995 s suspend-to-idle the
> sysfs value went up by only 9,464 s, which made the package look as if
> it had been in C10 for less than half of the suspend.
>
> The memory-mapped system residency counter on this laptop is 32 bits
> wide at 9580 Hz, so its conversion cannot overflow there.
>
> Convert whole seconds and the remainder separately. The remainder is
> smaller than the frequency, so mul_u64_u64_div_u64() can scale it
> without overflowing, and its quotient always fits in u64. Applied to
> the full counter instead, that helper would raise #DE on x86-64 when the
> quotient does not fit, which the frequency =3D 1 fallback in
> lpit_update_residency() could cause. Use the new helper for both the
> FFH and the memory-mapped counters.
>
> The result is now exact whenever it fits in u64. One that does not,
> which takes a frequency below 1 MHz, still wraps modulo 2^64.
>
> Checked in userspace against an exact 128-bit computation, including
> frequencies up to U64_MAX and 2 million pseudorandom inputs. On the
> same laptop, a test module containing the same helper ran it in kernel
> context on boundary inputs and on the live MSR value, and matched the
> expected u64 results, including the wrap when the quotient exceeded
> U64_MAX. The patched file was compile-tested with W=3D1 against
> Fedora 7.3.6 x86-64 headers; a kernel with this patch has not been
> booted.
>
> Fixes: eeb2d80d502a ("ACPI / LPIT: Add Low Power Idle Table (LPIT) suppor=
t")
> Assisted-by: Claude:claude-opus-5-5
> Assisted-by: Codex:gpt-6.2-sol
> Signed-off-by: Moncef Mechri <moncef.mechri@gmail.com>

Applied as 7.5 material, thanks!

> ---
>  drivers/acpi/acpi_lpit.c | 20 ++++++++++++++++++--
>  1 file changed, 18 insertions(+), 2 deletions(-)
>
> diff --git a/drivers/acpi/acpi_lpit.c b/drivers/acpi/acpi_lpit.c
> index b8d98b1b4..cab51d8dd 100644
> --- a/drivers/acpi/acpi_lpit.c
> +++ b/drivers/acpi/acpi_lpit.c
> @@ -8,6 +8,7 @@
>
>  #include <linux/cpu.h>
>  #include <linux/acpi.h>
> +#include <linux/math64.h>
>  #include <asm/msr.h>
>  #include <asm/tsc.h>
>  #include "internal.h"
> @@ -22,6 +23,21 @@ struct lpit_residency_info {
>  static struct lpit_residency_info residency_info_mem;
>  static struct lpit_residency_info residency_info_ffh;
>
> +/*
> + * Convert a residency counter value to microseconds. Multiplying the fu=
ll
> + * counter by 1000000 overflows u64 once it exceeds about 1.8e13 ticks
> + * (about 3.2 hours at 1.6 GHz), so convert whole seconds and the
> + * remainder separately. The remainder is below the frequency, so its
> + * scaled quotient is below 1000000 and cannot overflow.
> + */
> +static u64 lpit_residency_us(u64 count, u64 frequency)
> +{
> +       u64 rem, sec;
> +
> +       sec =3D div64_u64_rem(count, frequency, &rem);
> +       return sec * 1000000ULL + mul_u64_u64_div_u64(rem, 1000000ULL, fr=
equency);
> +}
> +
>  static int lpit_read_residency_counter_us(u64 *counter, bool io_mem)
>  {
>         int err;
> @@ -35,7 +51,7 @@ static int lpit_read_residency_counter_us(u64 *counter,=
 bool io_mem)
>                 if (error)
>                         return error;
>
> -               *counter =3D div64_u64(count * 1000000ULL, residency_info=
_mem.frequency);
> +               *counter =3D lpit_residency_us(count, residency_info_mem.=
frequency);
>                 return 0;
>         }
>
> @@ -47,7 +63,7 @@ static int lpit_read_residency_counter_us(u64 *counter,=
 bool io_mem)
>
>                 *counter &=3D mask;
>                 *counter >>=3D residency_info_ffh.gaddr.bit_offset;
> -               *counter =3D div64_u64(*counter * 1000000ULL, residency_i=
nfo_ffh.frequency);
> +               *counter =3D lpit_residency_us(*counter, residency_info_f=
fh.frequency);
>                 return 0;
>         }
>
>
> ---
> base-commit: 4f069ab1ec243e6b60dc438772905855c60774e8
> change-id: 20261129-acpi-lpit-residency-overflow-62309378de7f
>
> Best regards,
> --
> Moncef Mechri <moncef.mechri@gmail.com>
>
>
