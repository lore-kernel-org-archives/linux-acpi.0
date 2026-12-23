Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798052782;
	b=P/Tdq0kFqPKobxgggeyjLwdIP44HPOepqKFBqT/jWNfVfXMVs4oVPE36SC5wVBS9rGLy
	 jfj46awmbqZLj82SJUe1gLQLixBHqWfE6yggmC6kwXQF3rDii+Ea29/PbOqwT88K0FgCg
	 kvtvR1leHs1FkYafqBxoqcvBVeoqq1IiaSTyV/BSZ6wox6oyrAco7M8PdScDxmjMNcI+E
	 vTfwSn6qmLvBouvzuiaTrBDHX5hi1j2qsV5gIydygK57u57jqTabeYW1c1kjMvlVsyVlz
	 C1DYtruZK2Ikj8biEYXKHeItRNsSh7H7Jh775Rbtu7P5ECVqLT8Fr2uah+p+SdkeHxg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798052782;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type;
	bh=a+MUS+iGUZqNOoJacXX1oq9H9suuAYqnTquM9V5oiVM=;
	b=aLwIo/qd82+NSssZpIeSnimYCsT9Lt0xxkoFbvgU8dmRY+X9ngh9Gi00H8PV3Pauh/Gi
	 lVvvDE4oG3aOY35jlSCiXGbSiAGfc+99MSjDZwFjsMxOMeffbwWSYmTmo8bQ88XxIU70W
	 XCxsuM9Kt+u9A+viMnP1BclKyZPfi9Pzc6KDmtNuGm1+f7xqaGQ91TFkkrr1PVrkunT3O
	 hf+DxjU0/TGf/LdzsZ5yuSCH7PWW+zTCuNnqLTXF9K8XIdd0E3RSTJfHLgTh1p68YJoEw
	 zHt9f79KDvmgKzJYEUGhD29Eq3DNm/JH8LismT3jxeFbSfPa4nt4NnhUz2GBFb89Kxg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GUxrM9mj;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3C05D606A333
	for <linux-acpi@vger.kernel.org>; Wed, 23 Dec 2026 19:06:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GUxrM9mj
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D14031F000E7
	for <linux-acpi@vger.kernel.org>; Wed, 23 Dec 2026 19:06:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798052781;
	bh=a+MUS+iGUZqNOoJacXX1oq9H9suuAYqnTquM9V5oiVM=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=GUxrM9mjiFVF7je3FX2Wd+I4kcNA+4tZrXY2B839BIzogtg/jQVcHCZ0cbt5Jzx+9
	 JTeUXTqBVm3GAwC3s2j8KEAC1PIchOEoVb927bVLhZaDdAHFbULjiJEJk6Q4/Y5nR3
	 Bvsd1uJuHxMJNF6vp0EOi4aolx+5TjXg9R2rGv4cEXZ2dTU8gSSJE1Wuk6UjGb2hy0
	 eqJewRN9VofUQ7hu6YCUCmVDLJZduwAr8Pq22XhDr/+19JGj8voU0VjlqIou+/+YfC
	 cnJz+ofogiMEqs1E2mu2Ri+Ec1fmzhtLg2QnvNRCz2pC4ynrlR30z116Df16XTr0aT
	 JZpGDeKT+9RSQ==
Received: by mail-lf1-f43.google.com with SMTP id 2adb3069b0e04-5c5c70874c0so620692e87.3
        for <linux-acpi@vger.kernel.org>; Wed, 23 Dec 2026 11:06:21 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErGfNM2AQlOdvRwjup0FwYJzsDvYZykGAzo0DQ0kw8AGIqTHoMRGeCxlDp/QCiGmfB0quOBGYpVLIuDU@vger.kernel.org
X-Gm-Message-State: AB4q+uG6iC7Jy2kY+Ud2SEU/qmGoAp2j6ZaOVMS6I5tBed7RCFNwv/r7
	1GSaOY4++MoLGG33Ooi/Jw7UnJ2oSDu37xvVW6zwlcLGAnWldHcV9cayEhEmJYXJQkCxl+NpZ3l
	NF/hyNR7U3XGYHMGVIVTSbG9LNKUjUx8=
X-Received: by 2002:ac2:5696:0:b0:5c5:80b8:cf17 with SMTP id
 2adb3069b0e04-5c5a3aec56cmr2183701e87.1.1798052780183; Wed, 23 Dec 2026
 11:06:20 -0800 (PST)
X-Mailing-List: linux-acpi@vger.kernel.org
List-Id: <linux-acpi.vger.kernel.org>
List-Post: <mailto:linux-acpi@vger.kernel.org>
List-Help: <mailto:linux-acpi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-acpi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-acpi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-acpi+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <CA+WDs20cUSM48PMf5yFuEpot1-Mz6v3FDpCkpnuj7nMSSrUagw@mail.gmail.com>
 <ayr0ZezQFInyqjLb@kernel.org> <CA+WDs22wgKgT3D2XN6JF54RY43R_qKh0WAQThGrddjAA-LPDgQ@mail.gmail.com>
 <aysuYwNC4RNZ8VVR@kernel.org>
In-Reply-To: <aysuYwNC4RNZ8VVR@kernel.org>
From: "Rafael J. Wysocki (Intel)" <rafael@kernel.org>
Date: Wed, 23 Dec 2026 20:06:07 +0100
X-Gmail-Original-Message-ID: <CAJZ5v0ipvau+qJ-ievph_+rGDstAn5X_tbcwqU0tebFWh9L1Xw@mail.gmail.com>
X-Gm-Features: Aa3M54rZhc22Qg968j71ifqnS8Fs3v3MgLoXZCPIgqnq9FfzLQ2lbb-Qu5z_KxA
Message-ID: <CAJZ5v0ipvau+qJ-ievph_+rGDstAn5X_tbcwqU0tebFWh9L1Xw@mail.gmail.com>
Subject: Re: [REGRESSION] tpm_crb: missing /dev/tpm0 on MSFT0101 with _CID
 PNP0C31 after platform_driver conversion
To: Jarkko Sakkinen <jarkko@kernel.org>, Brian Cardozo Unrein <cardozounreinbrian@gmail.com>
Cc: Peter Huewe <peterhuewe@gmx.de>, linux-acpi@vger.kernel.org, 
	linux-integrity@vger.kernel.org, regressions@lists.linux.dev, 
	Thorsten Leemhuis <linux@leemhuis.info>, Jason Gunthorpe <jgg@ziepe.ca>, Len Brown <lenb@kernel.org>
Content-Type: multipart/mixed; boundary="000000000000402e66066351c9bb"

--000000000000402e66066351c9bb
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 23, 2026 at 3:13=E2=80=AFAM Jarkko Sakkinen <jarkko@kernel.org>=
 wrote:
>
> On Tue, Dec 22, 2026 at 09:49:36PM -0300, Brian Cardozo Unrein wrote:
> > Sorry about the previous email, English is not my first language so I
> > used an LLM to write it. Here is a short summary translated from
> > Spanish:
> >
> > On 6.18.66-2-cachyos-lts my TPM 2.0 (Intel PTT) works and creates
> > /dev/tpm0. On 7.3.x (and Arch 7.3.6-arch1-2) /dev/tpm0 is missing and
> > there is nothing from tpm_crb in dmesg, so I can't use the
> > linux-cachyos-eac kernel (eac-setup fails with no TPM 2.0 found).
> >
> > My hardware is a Gigabyte H110M-H (BIOS F28a, i5-7600) with Intel PTT
> > enabled. In sysfs, MSFT0101:00 has hid MSFT0101 and cid PNP0C31, and

If PNP0C31 is listed by _CID, acpi_pnp_handler will prevent a platform
device from being created for the device object in question.

There are a few different things that can be done to work around this
issue, but I'd prefer to start with adding a list of device IDs for
which there is a known platform driver in the tree, including MSFT0101
for starters, to acpi_pnp.c and making acpi_pnp_attach() return false
if the given device matches that list.

I rather won't be able to get to that before Jan 10 though.

> > points to pnp0/00:00 with no driver. Booting with pnpacpi=3Doff still
> > doesn't create /dev/tpm0.

Definitely a mistake.  The attached (untested) patch should at least
make this work.

> > Other users on Intel 100-series boards (H110/Z170) reported the same
> > thing in my CachyOS issue:
> > https://github.com/CachyOS/linux-cachyos/issues/1200

--000000000000402e66066351c9bb
Content-Type: text/x-patch; charset="US-ASCII"; name="acpi-pnp-disabled.patch"
Content-Disposition: attachment; filename="acpi-pnp-disabled.patch"
Content-Transfer-Encoding: base64
Content-ID: <f_my0i38050>
X-Attachment-Id: f_my0i38050

RnJvbTogIlJhZmFlbCBKLiBXeXNvY2tpIiA8cmFmYWVsLmoud3lzb2NraUBpbnRlbC5jb20+ClN1
YmplY3Q6IFtQQVRDSF0gQUNQSTogUE5QOiBEbyBub3QgdXNlIGFjcGlfcG5wX2hhbmRsZXIgdW5u
ZWNlc3NhcmlseQoKRG8gbm90IGJ1aWxkIGFjcGlfcG5wLmMgaWYgQ09ORklHX1BOUCBpcyB1bnNl
dCBhbmQgZG8gbm90IGFkZAphY3BpX3BucF9oYW5kbGVyIGluIGFjcGlfcG5wX2luaXQoKSBpZiBw
bnBhY3BpX2Rpc2FibGVkIGlzIHNldC4KClNpZ25lZC1vZmYtYnk6IFJhZmFlbCBKLiBXeXNvY2tp
IDxyYWZhZWwuai53eXNvY2tpQGludGVsLmNvbT4KLS0tCiBkcml2ZXJzL2FjcGkvTWFrZWZpbGUg
ICB8ICAgIDIgKy0KIGRyaXZlcnMvYWNwaS9hY3BpX3BucC5jIHwgICAgMyArKysKIDIgZmlsZXMg
Y2hhbmdlZCwgNCBpbnNlcnRpb25zKCspLCAxIGRlbGV0aW9uKC0pCgotLS0gYS9kcml2ZXJzL2Fj
cGkvTWFrZWZpbGUKKysrIGIvZHJpdmVycy9hY3BpL01ha2VmaWxlCkBAIC01MSw3ICs1MSw3IEBA
IGFjcGktJChDT05GSUdfUENJKQkJKz0gcGNpX3Jvb3QubyBwY2lfbGkKIG9iai0kKENPTkZJR19B
Q1BJX01DRkcpCQkrPSBwY2lfbWNmZy5vCiBhY3BpLXkJCQkJKz0gYWNwaV9hcGQubwogYWNwaS15
CQkJCSs9IGFjcGlfcGxhdGZvcm0ubwotYWNwaS15CQkJCSs9IGFjcGlfcG5wLm8KK2FjcGktJChD
T05GSUdfUE5QKQkJKz0gYWNwaV9wbnAubwogYWNwaS15CQkJCSs9IHBvd2VyLm8KIGFjcGkteQkJ
CQkrPSBldmVudC5vCiBhY3BpLXkJCQkJKz0gZXZnZWQubwotLS0gYS9kcml2ZXJzL2FjcGkvYWNw
aV9wbnAuYworKysgYi9kcml2ZXJzL2FjcGkvYWNwaV9wbnAuYwpAQCAtMzU5LDUgKzM1OSw4IEBA
IEVYUE9SVF9TWU1CT0xfR1BMKGFjcGlfaXNfcG5wX2RldmljZSk7CiAKIHZvaWQgX19pbml0IGFj
cGlfcG5wX2luaXQodm9pZCkKIHsKKwlpZiAocG5wYWNwaV9kaXNhYmxlZCkKKwkJcmV0dXJuOwor
CiAJYWNwaV9zY2FuX2FkZF9oYW5kbGVyKCZhY3BpX3BucF9oYW5kbGVyKTsKIH0K
--000000000000402e66066351c9bb--
