Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798720415;
	b=C9OgQqiz/T//VhxhZMv5QjteNG+YG5RRh6dGnVSPhfpIlpSl/wsVMreO558TbdKmPGT4
	 QdmaPEDsSpFhir9cJOaLHvxH0kwcj8rzXZ40G+l7yjJIAcYizqq0exgD+VtimzHGGW2pw
	 bDIaLJ4FQe4IDIdEqwxAYtoN1pe2dGQJmA2hquts506eb2XBzLxeGDYcEijHhJHc+Lv6w
	 3kkxZ4kQRFmK9VC+ejMVAUCVQhiMUSjRfbmnZiLln2KHQT9XSlnfgjVFYWDqnbPnXFVzr
	 W/EIKjDgELwY7rtBvICFfp86Db41lCO0IsQcZVKUlZvsGh7aTJHvGRcbI9SMIvZiJxw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798720415;
	h=Received:DKIM-Signature:Content-Type:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:From:Content-Language:
	 In-Reply-To;
	bh=DmK6I0Bi43p7mROnlOSPZd0NC/KR/PAIbFKwFgXHgIo=;
	b=lBrmb75tN6Zaecx1ugpqZBIPjNHLiTnEXHkBCmHXmtzvbzzyMfijnlrY5AfsQc1LweaV
	 rQfulzJNAcuHuJdR9q1uBbIKzpXftwGJo8Vh5MzFATrH/SmJUacAKk7OJpQxruVltW45X
	 7lUqeS8jj67ZmhdwYR9i6cAboczRR1cVqtZAZU03K845/4UdkxpVjLJLNaDLR+MeeroPo
	 Vx5DnVDKs/lkPSuY8zNsVBL2Jw46t1IoHngtnNCsyuidXSPURk6k05PVZGHOYCBtWFEs6
	 um0uqC7uK3rnwcmr3A9Hxh9FSMtBV/K+6h5iylBcFLmEVCk0JbSX+neGl59/qGY7d2w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=P9++D05K;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9C67D606A31F;
	Thu, 31 Dec 2026 12:33:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=P9++D05K
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 00A211F000DB;
	Thu, 31 Dec 2026 12:33:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798720415;
	bh=DmK6I0Bi43p7mROnlOSPZd0NC/KR/PAIbFKwFgXHgIo=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=P9++D05KvrTI4rFVbMexQsTMGDCtf1ICxTbLmpHhxUEMNrMIlbpvjppLlhZnNvqc5
	 ydv50YFs/MeBeXcrJDnopp0oL0OpWqvXhfmsihQyLzMsAMKruSbYGx8/Q2Ctfdemo6
	 fsMmbZ/YA6D5dcqrYPjlceilJ2MQ5+RiQb4bjqbW2takkepuMwGko+ApogJWNkitaz
	 PizJtteLIADFZ1DfSgoECa5bQIaIbq160XQE/GwlFR3Ma3qlCgvqnnFEFxNmihvH+n
	 2eHG8/gD5k03raER7WtbNPfUbWOKXPV4RVJwiaDECYwCsG20QytIskRyIg8CTk7Yt2
	 sOrwsR+rkP5pw==
Content-Type: multipart/mixed; boundary="------------mzwrW0yVppMqgb6dGwgkYAiq"
Message-ID: <1d182635-6f6d-4cc7-9fb8-a804713c9879@kernel.org>
Date: Thu, 31 Dec 2026 13:33:31 +0100
X-Mailing-List: linux-acpi@vger.kernel.org
List-Id: <linux-acpi.vger.kernel.org>
List-Post: <mailto:linux-acpi@vger.kernel.org>
List-Help: <mailto:linux-acpi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-acpi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-acpi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-acpi+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v9 2/3] ACPI: x86: Skip DRV2604 enumeration on Lenovo Yoga
 Book X91
To: Maurizio Casciano <mauriziocasciano7@gmail.com>,
 ilpo.jarvinen@linux.intel.com, rafael@kernel.org
Cc: linux-acpi@vger.kernel.org, platform-driver-x86@vger.kernel.org,
 lenb@kernel.org, i@rong.moe, dmitry.torokhov@gmail.com, jekhor@gmail.com,
 andriy.shevchenko@linux.intel.com, bartosz.golaszewski@oss.qualcomm.com,
 dakr@kernel.org
References: <20261229231729.1593026-5-mauriziocasciano7@gmail.com>
 <20261229231729.1593026-7-mauriziocasciano7@gmail.com>
From: Hans de Goede <hansg@kernel.org>
Content-Language: en-US, nl
In-Reply-To: <20261229231729.1593026-7-mauriziocasciano7@gmail.com>

This is a multi-part message in MIME format.
--------------mzwrW0yVppMqgb6dGwgkYAiq
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

Hi,

On 30-Dec-26 00:17, Maurizio Casciano wrote:
> The two keyboard actuators on the Yoga Book YB1-X91F/L lack the
> properties needed by drv260x. The driver fails to probe the ACPI
> clients because the mode is missing.
> 
> Leave the I2C addresses free for x86-android-tablets to register
> clients with the board properties. Skip only DRV2604 I2C enumeration
> on these two models when tablet support is enabled. The X91L firmware
> has empty _PS0 and _PS3 methods and no actuator power resources.
> 
> Suggested-by: Dmitry Torokhov <dmitry.torokhov@gmail.com>
> Link: https://lore.kernel.org/r/aae33d9b86ed44c6147cc178167e2459@gmail.com/
> Signed-off-by: Maurizio Casciano <mauriziocasciano7@gmail.com>

As others have mentioned hard-coding this like this is not really nice.

For the next version of your series please replace this with the attached
patch.

Regards,

Hans




> ---
> 
> I asked OpenAI Codex to simplify the board changes following review,
> verify firmware assumptions and test in KVM and on an X91L. It
> helped write the code, tests and descriptions and analyze traces.
> 
>  drivers/acpi/x86/utils.c | 6 ++++++
>  1 file changed, 6 insertions(+)
> 
> diff --git a/drivers/acpi/x86/utils.c b/drivers/acpi/x86/utils.c
> index b6ef5dfb662a6..183028a657851 100644
> --- a/drivers/acpi/x86/utils.c
> +++ b/drivers/acpi/x86/utils.c
> @@ -478,6 +478,12 @@ bool acpi_quirk_skip_i2c_client_enumeration(struct acpi_device *adev)
>  	const struct dmi_system_id *dmi_id;
>  	long quirks;
>  
> +	/* x86-android-tablets supplies the missing actuator properties. */
> +	if (acpi_dev_hid_match(adev, "DRV2604") &&
> +	    (dmi_match(DMI_PRODUCT_NAME, "Lenovo YB1-X91F") ||
> +	     dmi_match(DMI_PRODUCT_NAME, "Lenovo YB1-X91L")))
> +		return true;
> +
>  	dmi_id = dmi_first_match(acpi_quirk_skip_dmi_ids);
>  	if (!dmi_id)
>  		return false;

--------------mzwrW0yVppMqgb6dGwgkYAiq
Content-Type: text/x-patch; charset=UTF-8;
 name="0001-ACPI-x86-Skip-DRV2604-I2C-client-enumeration-on-Leno.patch"
Content-Disposition: attachment;
 filename*0="0001-ACPI-x86-Skip-DRV2604-I2C-client-enumeration-on-Leno.pa";
 filename*1="tch"
Content-Transfer-Encoding: base64

RnJvbSAwOGYxNDAxYjlhYThkZDI0MTZhYjYyZjI1MWI3MWEzNDU2YmIzOTM4IE1vbiBTZXAg
MTcgMDA6MDA6MDAgMjAwMQpGcm9tOiBIYW5zIGRlIEdvZWRlIDxqb2hhbm5lcy5nb2VkZUBv
c3MucXVhbGNvbW0uY29tPgpEYXRlOiBUaHUsIDMxIERlYyAyMDI2IDEzOjEzOjU3ICswMTAw
ClN1YmplY3Q6IFtQQVRDSF0gQUNQSTogeDg2OiBTa2lwIERSVjI2MDQgSTJDIGNsaWVudCBl
bnVtZXJhdGlvbiBvbiBMZW5vdm8KIFlvZ2Fib29rIFlCMS1YOTEKClRoZSBkcnYyNjB4IGRy
aXZlciBmb3IgdGhlIFRJIERSVjI2MDRMIGhhcHRpY3MgY2hpcCBuZWVkcyBzb21lCnBsYXRm
b3JtLWRhdGEgd2hpY2ggaXMgbm90IHByb3ZpZGVkIGJ5IHRoZSBBQ1BJIHRhYmxlcy4KCkFk
ZCBhIG5ldyBBQ1BJX1FVSVJLX1NLSVBfU09NRV9JMkNfQ0xJRU5UUyBxdWlyayBmbGFnIGZv
ciBkZXZpY2VzIHdoZXJlCnNraXBwaW5nIHRoZSBlbnVtZXJhdGlvbiBvZiBhbGwgSTJDIGNs
aWVudHMgaXMgdW5kZXNpcmFibGUgYW5kIGFkZAphIG5ldyBpMmNfYWNwaV9rbm93bl9iYWRf
aWRzW10gYWNwaS1kZXZpY2UtaWQgYXJyYXkgd2l0aCBBQ1BJIGRldmljZS1pZHMKZm9yIEky
QyBjbGllbnRzIHdoZXJlIHRoZSBwbGF0Zm9ybSBjb2RlIG5lZWRzIHRvIGFkZCBleHRyYSBw
bGF0Zm9ybSBkYXRhLgoKQW5kIGZpbmFsbHkgdXNlIHRoaXMgdG8gYWRkIGEgbmV3IHF1aXJr
IGZvciB0aGUgTGVub3ZvIFlvZ2Fib29rIFlCMS1YOTEKc2tpcHBpbmcgaW5zdGFudGlhdGlv
biBvZiB0aGUgRFJWMjYwNCBJMkMgY2xpZW50cy4gVGhlc2UgY2xpZW50cyB3aWxsCmluc3Rl
YWQgYmUgaW5zdGFudGlhdGVkIGJ5IHRoZSB4ODYtYW5kcm9pZC10YWJsZXRzIGNvZGUsIHdp
dGgKdGhlIG5lY2Vzc2FyeSBwbGF0Zm9ybSBkYXRhIGFkZGVzLiBUaGUgeDg2LWFuZHJvaWQt
dGFibGV0cyBjb2RlIGFscmVhZHkKaW5zdGFudGlhdGVzIHRoZSBtaXNzaW5nIGZ1ZWwtZ2F1
Z2Ugb24gdGhlc2UgdGFibGV0cy4KClNpZ25lZC1vZmYtYnk6IEhhbnMgZGUgR29lZGUgPGpv
aGFubmVzLmdvZWRlQG9zcy5xdWFsY29tbS5jb20+Ci0tLQogZHJpdmVycy9hY3BpL3g4Ni91
dGlscy5jIHwgMjYgKysrKysrKysrKysrKysrKysrKysrKysrKy0KIDEgZmlsZSBjaGFuZ2Vk
LCAyNSBpbnNlcnRpb25zKCspLCAxIGRlbGV0aW9uKC0pCgpkaWZmIC0tZ2l0IGEvZHJpdmVy
cy9hY3BpL3g4Ni91dGlscy5jIGIvZHJpdmVycy9hY3BpL3g4Ni91dGlscy5jCmluZGV4IDQx
ODk1MTYzOWY1MS4uZDBmM2UxY2QzOThiIDEwMDY0NAotLS0gYS9kcml2ZXJzL2FjcGkveDg2
L3V0aWxzLmMKKysrIGIvZHJpdmVycy9hY3BpL3g4Ni91dGlscy5jCkBAIC0yODIsNiArMjgy
LDcgQEAgYm9vbCBmb3JjZV9zdG9yYWdlX2QzKHZvaWQpCiAjZGVmaW5lIEFDUElfUVVJUktf
U0tJUF9BQ1BJX0FDX0FORF9CQVRURVJZCQkJQklUKDQpCiAjZGVmaW5lIEFDUElfUVVJUktf
VVNFX0FDUElfQUNfQU5EX0JBVFRFUlkJCQlCSVQoNSkKICNkZWZpbmUgQUNQSV9RVUlSS19T
S0lQX0dQSU9fRVZFTlRfSEFORExFUlMJCQlCSVQoNikKKyNkZWZpbmUgQUNQSV9RVUlSS19T
S0lQX1NPTUVfSTJDX0NMSUVOVFMJCQlCSVQoNykKIAogc3RhdGljIGNvbnN0IHN0cnVjdCBk
bWlfc3lzdGVtX2lkIGFjcGlfcXVpcmtfc2tpcF9kbWlfaWRzW10gPSB7CiAJLyoKQEAgLTM1
NSw3ICszNTYsNyBAQCBzdGF0aWMgY29uc3Qgc3RydWN0IGRtaV9zeXN0ZW1faWQgYWNwaV9x
dWlya19za2lwX2RtaV9pZHNbXSA9IHsKIAkJCQkJQUNQSV9RVUlSS19TS0lQX0dQSU9fRVZF
TlRfSEFORExFUlMpLAogCX0sCiAJewotCQkvKiBMZW5vdm8gWW9nYSBCb29rIFg5MEYvTCAq
LworCQkvKiBMZW5vdm8gWW9nYSBCb29rIFg5MEYvTCAoQW5kcm9pZCBCSU9TIC8gQUNQSSB0
YWJsZXMpICovCiAJCS5tYXRjaGVzID0gewogCQkJRE1JX0VYQUNUX01BVENIKERNSV9TWVNf
VkVORE9SLCAiSW50ZWwgQ29ycG9yYXRpb24iKSwKIAkJCURNSV9FWEFDVF9NQVRDSChETUlf
UFJPRFVDVF9OQU1FLCAiQ0hFUlJZVklFVyBEMSBQTEFURk9STSIpLApAQCAtMzY2LDYgKzM2
NywxNSBAQCBzdGF0aWMgY29uc3Qgc3RydWN0IGRtaV9zeXN0ZW1faWQgYWNwaV9xdWlya19z
a2lwX2RtaV9pZHNbXSA9IHsKIAkJCQkJQUNQSV9RVUlSS19TS0lQX0FDUElfQUNfQU5EX0JB
VFRFUlkgfAogCQkJCQlBQ1BJX1FVSVJLX1NLSVBfR1BJT19FVkVOVF9IQU5ETEVSUyksCiAJ
fSwKKwl7CisJCS8qIExlbm92byBZb2dhIEJvb2sgWDkxRi9MIChXaW5kb3dzIEJJT1MgLyBB
Q1BJIHRhYmxlcykgKi8KKwkJLm1hdGNoZXMgPSB7CisJCQlETUlfTUFUQ0goRE1JX1NZU19W
RU5ET1IsICJMRU5PVk8iKSwKKwkJCS8qIEV4Y2x1ZGUgdGhlIGVuZGluZyBGL0wgdG8gbWF0
Y2ggYm90aCB2YXJpYW50cyAqLworCQkJRE1JX01BVENIKERNSV9QUk9EVUNUX05BTUUsICJM
ZW5vdm8gWUIxLVg5MSIpLAorCQl9LAorCQkuZHJpdmVyX2RhdGEgPSAodm9pZCAqKShBQ1BJ
X1FVSVJLX1NLSVBfU09NRV9JMkNfQ0xJRU5UUyksCisJfSwKIAl7CiAJCS8qIExlbm92byBZ
b2dhIFRhYmxldCAyIDEwNTBGL0wgKi8KIAkJLm1hdGNoZXMgPSB7CkBAIC00NzMsNiArNDgz
LDE2IEBAIHN0YXRpYyBjb25zdCBzdHJ1Y3QgYWNwaV9kZXZpY2VfaWQgaTJjX2FjcGlfa25v
d25fZ29vZF9pZHNbXSA9IHsKIAl7fQogfTsKIAorLyoKKyAqIE9uIHNvbWUgZGV2aWNlcyB0
aGUgdGFibGVzIGFyZSBtb3N0bHkgb2sgYW5kIGluc3RhbnRpYXRpbmcgaTJjLWNsaWVudHMK
KyAqIHNob3VsZCBvbmx5IGJlIHNraXBwZWQgZm9yIHNvbWUgZGV2aWNlcyBiZWNhdXNlIHRo
ZSBkcml2ZXJzIHJlcXVpcmUgZXh0cmEKKyAqIHBsYXRmb3JtIGRhdGEgd2hpY2ggd2lsbCBi
ZSBwcm92aWRlZCBieSB0aGUgeDg2LWFuZHJvaWQtdGFibGV0cyBjb2RlLgorICovCitzdGF0
aWMgY29uc3Qgc3RydWN0IGFjcGlfZGV2aWNlX2lkIGkyY19hY3BpX2tub3duX2JhZF9pZHNb
XSA9IHsKKwl7ICJEUlYyNjA0IiwgMCB9LCAgLyogVEkgRFJWMjYwNEwgaGFwdGljcyAqLwor
CXt9Cit9OworCiBib29sIGFjcGlfcXVpcmtfc2tpcF9pMmNfY2xpZW50X2VudW1lcmF0aW9u
KHN0cnVjdCBhY3BpX2RldmljZSAqYWRldikKIHsKIAljb25zdCBzdHJ1Y3QgZG1pX3N5c3Rl
bV9pZCAqZG1pX2lkOwpAQCAtNDgzLDYgKzUwMywxMCBAQCBib29sIGFjcGlfcXVpcmtfc2tp
cF9pMmNfY2xpZW50X2VudW1lcmF0aW9uKHN0cnVjdCBhY3BpX2RldmljZSAqYWRldikKIAkJ
cmV0dXJuIGZhbHNlOwogCiAJcXVpcmtzID0gKHVuc2lnbmVkIGxvbmcpZG1pX2lkLT5kcml2
ZXJfZGF0YTsKKworCWlmIChxdWlya3MgJiBBQ1BJX1FVSVJLX1NLSVBfU09NRV9JMkNfQ0xJ
RU5UUykKKwkJcmV0dXJuICFhY3BpX21hdGNoX2RldmljZV9pZHMoYWRldiwgaTJjX2FjcGlf
a25vd25fYmFkX2lkcyk7CisKIAlpZiAoIShxdWlya3MgJiBBQ1BJX1FVSVJLX1NLSVBfSTJD
X0NMSUVOVFMpKQogCQlyZXR1cm4gZmFsc2U7CiAKLS0gCjIuNTYuMQoK

--------------mzwrW0yVppMqgb6dGwgkYAiq--
