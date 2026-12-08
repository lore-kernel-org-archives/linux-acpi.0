Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.47
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796716981;
	b=XaGHv+9dle8QdEgKSu8uoo9WnmrPd3i8zbE4tSWk1Ux5j8XspkcLAcRJSSvVsgpcEEx0
	 H5XcbVty/RLiuU/t+8GrcLWnBIedKQi3nPZVZBLwGrtweLdC5AkJm427aR+nvNDptj5jH
	 +y64w0emU1aL3hAxB3ecHpwKQT2znQGd77Sv2B5Fs6vgJeqhoqH4wvcYWS1sU8rOkC5Zy
	 zHYCyFr4K7FgyExNx/mpCmgQxNxa02ULvtBThgkMYXc55hNDiRJTACc5O+U4m6J5RsOFs
	 JQws9VaSbAvsabAP0kKf+J3CBgNO77V31+SqUHeha8n0hVKTX4w9KODBKIrUMGZk5ow==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796716981;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=JCH0U6vcimMRCq7sMOxyPWpZsJcJ/ctlR7lJTuRtDVw=;
	b=SK74WsnnxAYGsc5g1wcAelqn7dQM7pQKodSt3IYtUoOK4DIkNR22zqpTLdOKfCeohH9g
	 bbUU19b86n64dPbNznxYPgVZKlcQUl3+lxOf/Mc1fUZCR0hfmKYEaofpbI83v2E4eWcKe
	 6JZ42P0nW2NgGJp9NMVsyYASVsE4Akk7Wc/+xrLRcjkeKGreNbupR53EZ2Fmj5xdBCv8o
	 ltQfejyzC/prA5ZEAHjKPpcey1BuXFUK9WWv3zKpfVbhUbqXWxHL/zolhFYBgZFkUJudb
	 DF39ZqrbU+sz/GM8dLVvnbDh7S6456TvMHB3tbUBoCPsPCO3rkWici9atDuJIDW86ag==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Tyt5NBGE;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.47
Received: from mail-ej1-f47.google.com (mail-ej1-f47.google.com [209.85.218.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 15705606A31D
	for <linux-acpi@vger.kernel.org>; Tue,  8 Dec 2026 08:02:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 15705606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Tyt5NBGE
Received: by mail-ej1-f47.google.com with SMTP id a640c23a62f3a-c55870a139cso1689466b.3
        for <linux-acpi@vger.kernel.org>; Tue, 08 Dec 2026 00:02:59 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796716978; cv=none;
        d=google.com; s=arc-20260327;
        b=VnAm6zZ3si+9DIPDziuVIKwQKL4q3PcOZnrLFdLzQQ1wFr+akQBYF40GqlHLWQG7/u
         LZRVp7FjXhyB4tRMVcGcZ18isbAkp7ZPh2NP05Wd7FRDRzZFRarr7Ma9dHJ46nTQiThS
         6whhRyfFVTka6GX8UvBGcXAIAS+lrnN3P8vT+8jXucgdpnAJKTcV196s7oZt6GxfZ9Le
         5nbxV/osBfgIc5yahlary0XvBpcujnP0cF8sJhDoueMY50lgYye4Y4UkAn/VWwmVAvra
         ank2D4jJa7FSmpd8DgsulKAnhCQNXO7gbzMePgMxYuypkQyTEDd3Yr/TsOUar7u3EPw/
         9ysw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=JCH0U6vcimMRCq7sMOxyPWpZsJcJ/ctlR7lJTuRtDVw=;
        fh=JF1Pgi7r+bAcgIgQH0/7fkG0YFTUkswwOhJsVKBQlPw=;
        b=kbOWcpIgmObyPkZwqhD7dKKWyaudaY9ItVVpvPGV6ikHt615qAhCm+RwuTUsJ5OJBy
         zwM1dLVvuwg+cls5Arvvx+/0L6VzBtJ/OGCf7Ot+v16aU9W9bg8N6bITDvEw5PsPDdEh
         JkoDg29ROhFJki/Wn6VhTGHlwoENiGj1tzBdXnPbM7sGNjkcqckKMphtAYIyeD2WeJNB
         WmYtIhMZm7pXYs4gNoegFJan1xyUqZc8+QSZOi/uXkeuUOkDNZ2LgVyd2bGyKXJcIQEw
         9uqZ9WP4HohEp0R3Y+5PiGi1mDDLLQ1KyacPOJaEpfOYvsduapmthSah+RDyehc/jLu0
         fahQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796716978; x=1797321778; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=JCH0U6vcimMRCq7sMOxyPWpZsJcJ/ctlR7lJTuRtDVw=;
        b=Tyt5NBGE8+IuXcuJ6U3nRNQ3ja8PkmHazigwJISWpSSRhX8mUaFpIJbL50L7RLPERW
         F1CmaNHO2VPtT8jOBj2s8HIj/m+vXvqCUleDwW2YlVtzG1owzDBqqNu4d+9kor7pUpB4
         yRpzx1TAmQgW36P09zzmYLcmmrPGRiaoahLCMQWJwQwcL/cfgOsEbLU7bvw9nmzhwwLm
         KZCFX805H5Ov/C04uXaRkJ0Q0ZT6PoW5Nd2epqRcya61XEZ1GkzbGZSQPr0UT23UzW5p
         a3MEMRQZzOcfVK3cWtksXW+Irx+Ugt1j3zHVY9D2Q0wzM6w+hSM57kt54/tV2fA24zT7
         jJhw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796716978; x=1797321778;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=JCH0U6vcimMRCq7sMOxyPWpZsJcJ/ctlR7lJTuRtDVw=;
        b=BCrHNd5YxJyKzCP5cDWtSK8FI8RhkNM5kJz+qFa4Vhl5p/2abfNyX5lhn/xZwszcO0
         09uGEhlg/+5FaGP12s5cM+Erk6kXfy5jSQpUoFr2ojoLsgGUTOuoBKbvyEfsqmM4mYBU
         96mv2cVi+KOkuNxWgUMTI3UT/Ooz54VoAl4xT2ge7ZpPvOZKs3eAEWqXagvLd62EGwZq
         sjGmtU1Rtti5D3jet+Oa6f4kzWe/qDmgnWt2hP6CermdZdCM+TAO3qcbPq9qKVMFuYej
         3ul3qqC4H+8PO2UB5ILqDI0cO8q31fEO42VUgu1L4aUDk5yHD+FegvhfQMpCuZFDvvT4
         qgBQ==
X-Forwarded-Encrypted: i=1; AL+hErH9CSx23Jt6DvG9nTBbxRmZG1/b5K+MQ+5dkgNg592W5JLq2UKF5oeRSX7cmkUwgkum6aVQ2CHeanoq@vger.kernel.org
X-Gm-Message-State: APuU4Z9JGXUgQVDhb50dzqdDx47pYDFSYFzsfA+uyR15vo9pQybOzGBp
	6BkJ/I8nGV1TimENDenk12PEL4Ujng+8C4VjSrhxNP93tILLB9PrIRJ1cYQ51H9MenBXcVjrWhs
	Men3QdjKm/wVoEnFFfsd2oaCx3cHY9R8=
X-Gm-Gg: AZFdTZctxbvrFGApzVbfW5NlZYPvCLUL5c7Ve3yJKlDaQ9XAkpThv+hfYcZfMBApZjH
	ZQbFF7CIguU/w+yDccdZyT35iEMkCPq3rrdLqurTkcCnIl3915HqfRKW/G4zVt6tVA3drHVhlv/
	TLywENvNZfJ0wPHLDgid7hboyOMqa4A/JZNnbtYmRNatJMVnTfRMAeJ4gDAQInjwHhCCQyLTVoR
	wja6o4GmcKQQyq4Y5ahIQs6IoER3urrvgPtKv3tv/B4ZMHrbRgl3twmfpgAz+Kib7NSyW9TWi5L
	bvagSGZtoZIzdSRYs8guAKTCHRlToO2BUXPxy+8E2zAmCuE7FLfm+sJTBN/w/S3nBK1tdAoCZnx
	p3ynD6QSgNO1vWvPUDjUKb9nu8riSP2y0mn8n
X-Received: by 2002:a17:906:2f8c:b0:c55:8a64:d325 with SMTP id
 a640c23a62f3a-c558a64d9b7mr20220866b.0.1796716978023; Tue, 08 Dec 2026
 00:02:58 -0800 (PST)
X-Mailing-List: linux-acpi@vger.kernel.org
List-Id: <linux-acpi.vger.kernel.org>
List-Post: <mailto:linux-acpi@vger.kernel.org>
List-Help: <mailto:linux-acpi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-acpi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-acpi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-acpi+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <CAPuGFs2V=0hS8RugLFDxtBV4+cneaki3ph9GObwhr1RjhDyWJA@mail.gmail.com>
 <2ee33c62-5767-4a21-9c83-fd64a671ce00@amd.com> <axcvg2JTSQShx2pZ@kernel.org>
 <1fb78539-2710-41fd-9252-a301f764b488@amd.com> <axczYAmJr6l-l50U@kernel.org>
 <CAPuGFs06O_3-6QFBh1saD__1zHLPvaK5KFoaoViR9aRo8gKJoA@mail.gmail.com> <7f177b4d-c06e-47fc-a074-0f1529694e38@amd.com>
In-Reply-To: <7f177b4d-c06e-47fc-a074-0f1529694e38@amd.com>
From: Nasrollah Hilmi <nasrollah.hilmi@gmail.com>
Date: Tue, 8 Dec 2026 08:02:46 +0000
X-Gm-Features: Aa3M54ozgshYaUifQdcy2YeWmCFQRSchI1CsZMYlwxVhBP_OzXWGBSMt1UBE48I
Message-ID: <CAPuGFs1uLUr-jX=8oWzo1Dxk-DRL8bGWuNDytQERx_-_tqELfQ@mail.gmail.com>
Subject: Re: [BUG] tpm_crb: 500 ms delay per TPM2 command on HP OMEN 15-en1xxx
 (board 88D1, BIOS F.30) due to broken ACPI STRT _DSM
To: Mario Limonciello <mario.limonciello@amd.com>
Cc: Jarkko Sakkinen <jarkko@kernel.org>, linux-integrity@vger.kernel.org, 
	Peter Huewe <peterhuewe@gmx.de>, Jason Gunthorpe <jgg@ziepe.ca>, linux-acpi@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Mario,

    Thanks for the follow-up and the DMI-quirk patch!

    > 1) Check for latest BIOS and if you still have the bug.

    Checked hp.com (and LVFS via fwupdmgr) and confirmed that BIOS F.30
    (10/21/2025) is already the latest version available for this laptop
    (HP OMEN Laptop 15-en1xxx, board 88D1, SKU 3B7M9EA#ABE). The bug is
    still present on F.30, so we do still need the quirk.

    > 2) If you confirm you're on the latest version of the BIOS and still
    > have the bug test the patch to confirm I got the quirk right.

    I applied your updated patch on top of vanilla Linux 7.3.8
    (7.3.8-tpmtest2) and booted it with no ACPI SSDT override loaded
    (unmodified firmware ACPI tables). The DMI match (board_vendor=3D"HP",
    board_name=3D"88D1") triggers cleanly and completely eliminates the
    delay, with zero warnings or errors from tpm_crb_acpi:

      - tpm_crb_acpi probe:       ~4.7 ms (0.8486s -> 0.8533s)
      - IMA boot aggregate:       12.2 ms (0.8888s -> 0.9010s)
      - 24x SHA-256 PCR reads (/sys/class/tpm/tpm0/pcr-sha256/*):
          Run 1 (cold):           31.7 ms (1.32 ms/PCR)
          Run 2 / Run 3:          24.0 ms (1.00 ms/PCR)
          All 24 PCRs valid and non-empty.
      - Userspace boot (graphical.target): 2.67 s

    So we still need the patch -- please go ahead and submit it next cycle.
    Thanks a lot for investigating this and putting the patch together!

    Tested-by: Nasrollah Hilmi <nasrollah.hilmi@gmail.com>

    Best regards,
    Nasrollah

On Tue, Dec 8, 2026 at 3:22=E2=80=AFAM Mario Limonciello
<mario.limonciello@amd.com> wrote:
>
>
>
> On 12/7/26 17:22, Nasrollah Hilmi wrote:
> > Hi Mario,
> >
> > Thanks for the quick reply and debugging patch! Sorry for the slight
> > delay in getting back to you =E2=80=94 I got a bit carried away braggin=
g to my
> > friends about contributing to upstream Linux :)
> >
> >> Can you please open up a kernel bugzilla and attach full acpidump.
> >
> > Done =E2=80=94 I opened Bugzilla #222400 and attached the full unmodifi=
ed
> > acpidump (TPM enabled, without any local ACPI SSDT override):
> >
> >    https://bugzilla.kernel.org/show_bug.cgi?id=3D222400
> >
> > For completeness, the TPM2 table reports start_method =3D 2
> > (ACPI_TPM2_START_METHOD) and AMD fTPM firmware version 3.93.2.5
> > (TPM2_PT_FIRMWARE_VERSION_1=3D0x3005D, TPM2_PT_FIRMWARE_VERSION_2=3D0x2=
0005).
> >
> >> Also; please have a try with this debugging patch.  I'm not sure we
> >> really want to do this, but it would be good to confirm your purported
> >> root cause.
> >
> > I applied your patch on top of vanilla Linux 7.3.8 and booted it with
> > NO ACPI SSDT override loaded (`7.3.8-tpmtest`). It cleanly confirms the
> > root cause and eliminates the 500 ms/command delay completely, with zer=
o
> > errors or warnings from `tpm_crb_acpi`:
> >
> >    - tpm_crb_acpi probe:       2018 ms -> ~10 ms (completed at 0.865s)
> >    - IMA boot aggregate (11x): 5566 ms -> 12.4 ms (0.9038s -> 0.9162s)
> >    - 24x SHA-256 PCR reads (/sys/class/tpm/tpm0/pcr-sha256/*):
> >        Before patch:          ~12168 ms (~507 ms/cmd)
> >        With ACPI SSDT hack:     45.8 ms (1.91 ms/cmd avg)
> >        With your patch:         30.9 ms (1.29 ms/cmd avg, min 0.95 ms,
> > max 7.93 ms)
> >
> > Userspace boot (`graphical.target`) finished in 2.68 s.
> >
> > Tested-by: Nasrollah Hilmi <nasrollah.hilmi@gmail.com>
> >
> > Best regards,
> > Nasrollah
>
> Thanks for checking.  The root cause seems to jive.  But the one thing
> I'll point out is that on AMD reference system on my side I checked and
> I don't see this same sleep.  This seems to be an HP BIOS bug to me.
>
> Over-generalizing it to all AMD fTPM devices thus seems wrong.  Before
> we go much futher - have you already looked for a BIOS update from HP?
>
> Note: HP might not publish the BIOS update to LVFS for this system, and
> thus you might be forced to apply it another method.
>
> If you're on the latest BIOS and this behavior continues I tend to think
> we would be better off with an dmi_system_id table match somewhere until
> evidence were to show up otherwise.
>
> Attached an updated patch that matches your system.  Please do the
> following:
> 1) Check for latest BIOS and if you still have the bug.
> 2) If you confirm you're on the latest version of the BIOS and still
> have the bug test the patch to confirm I got the quirk right.
>
> If we still need the patch LMK and I'll send it next cycle.
>
> >
> > On Mon, Dec 7, 2026 at 10:29=E2=80=AFPM Jarkko Sakkinen <jarkko@kernel.=
org> wrote:
> >>
> >> On Mon, Dec 07, 2026 at 04:16:08PM -0600, Mario Limonciello wrote:
> >>>
> >>>
> >>> On 12/7/26 16:13, Jarkko Sakkinen wrote:
> >>>> On Mon, Dec 07, 2026 at 03:52:06PM -0600, Mario Limonciello wrote:
> >>>>>
> >>>>>
> >>>>> On 12/7/26 15:32, Nasrollah Hilmi wrote:
> >>>>>> Hello,
> >>>>>>
> >>>>>> I am reporting a firmware/driver interaction bug affecting the AMD=
 fTPM
> >>>>>> on the HP OMEN Laptop 15-en1xxx (motherboard 88D1, AMI BIOS F.30) =
across
> >>>>>> Linux distributions, where every single TPM 2.0 command incurs an
> >>>>>> unconditional ~506-508 ms delay on Linux (adding ~56 seconds to bo=
ot and
> >>>>>> ~9 seconds to shutdown), while working normally on Windows.
> >>>>>>
> >>>>>> Hardware / System Info
> >>>>>> ----------------------
> >>>>>> - System Vendor:  HP
> >>>>>> - Product Name:   OMEN Laptop 15-en1xxx
> >>>>>> - Product Family: 103C_5335KV HP OMEN
> >>>>>> - Product SKU:    3B7M9EA#ABE
> >>>>>> - Board Vendor:   HP
> >>>>>> - Board Name:     88D1 (version 75.75)
> >>>>>> - BIOS Vendor:    AMI
> >>>>>> - BIOS Version:   F.30 (10/21/2025)
> >>>>>> - CPU:            AMD Ryzen 7 5800H with Radeon Graphics (family 0=
x19,
> >>>>>> model 0x50, stepping 0x0)
> >>>>>> - Kernel tested:  7.3.6-11-omarchy (also reproduced across multipl=
e
> >>>>>> other Linux distros/kernels)
> >>>>>> - ACPI TPM2:      ACPI: TPM2 0x00000000B69D5000 00004C (v04 HPQOEM
> >>>>>> 88D1 00000001 HP 00000000)
> >>>>>> - ACPI Device:    \_SB_.TPM_ (_HID: MSFT0101, _UID: 1, driver: tpm=
_crb_acpi)
> >>>>>>
> >>>>>> Symptoms
> >>>>>> --------
> >>>>>> With fTPM enabled in BIOS, tpm_crb_acpi probes with no errors or w=
arnings
> >>>>>> (only the expected AMD hwrng quirk: `tpm_crb_acpi MSFT0101:00:
> >>>>>> Disabling hwrng`).
> >>>>>> However, every single TPM2 command (GetCapability, SelfTest, PCR_R=
ead,
> >>>>>> PCR_Extend, NV_ReadPublic, FlushContext, etc.) takes ~506-508 ms:
> >>>>>>
> >>>>>>      - tpm_crb_acpi probe (4 cmds):             2.018 s  (~504 ms/=
cmd)
> >>>>>>      - IMA boot aggregate (11 cmds):            5.566 s  (~506 ms/=
cmd)
> >>>>>>      - systemd-pcrmachine + tpm2-setup-early:  20.213 s
> >>>>>>      - systemd-pcrproduct + tpm2-setup:        14.728 s
> >>>>>>      - systemd-pcrphase-sysinit (9 cmds):       4.565 s  (~507 ms/=
cmd)
> >>>>>>      - systemd-pcrphase (9 cmds):               4.564 s  (~507 ms/=
cmd)
> >>>>>>      - systemd-pcrlogin@1000 (8 cmds):          4.064 s  (~508 ms/=
cmd)
> >>>>>>      - Shutdown systemd-pcrphase (18 cmds):     9.127 s  (~507 ms/=
cmd)
> >>>>>>
> >>>>>> Total boot time exceeds 70 seconds (vs. ~3.6 s userspace boot with=
out
> >>>>>> the delay).
> >>>>>>
> >>>>>> Root Cause (Decompiled DSDT)
> >>>>>> ----------------------------
> >>>>>> Disassembling the HP DSDT (`HPQOEM 88D1`, rev 2) with `iasl -d` re=
veals
> >>>>>> a firmware bug in `\_SB_.TPM_.STRT`, which is invoked by `\_SB_.TP=
M_._DSM`
> >>>>>> for TCG TPM 2.0 ACPI Start Method UUID `6bbf6cab-5463-4714-b7cd-f0=
203c0368d4`
> >>>>>> (`crb_acpi_start_guid`):
> >>>>>>
> >>>>>> 1. At root scope (line 143):
> >>>>>>           Name (FIRT, One)
> >>>>>>
> >>>>>> 2. Inside `\_SB_.TPM_.STRT` (lines 5935-5994):
> >>>>>>           Method (STRT, 3, Serialized)
> >>>>>>           {
> >>>>>>               If ((FIRT =3D=3D One))
> >>>>>>               {
> >>>>>>                   Sleep (0xFA)
> >>>>>>                   Sleep (0xFA)
> >>>>>>               }
> >>>>>>
> >>>>>>               OperationRegion (TPMR, SystemMemory, FTPM, 0x1000)
> >>>>>>               Field (TPMR, AnyAcc, NoLock, Preserve)
> >>>>>>               {
> >>>>>>                   Offset (0x04),
> >>>>>>                   FERR,   32,
> >>>>>>                   Offset (0x0C),
> >>>>>>                   BEGN,   32
> >>>>>>               }
> >>>>>>
> >>>>>>               Name (TIMR, Zero)
> >>>>>>               If ((ToInteger (Arg0) !=3D Zero)){}
> >>>>>>               Switch (ToInteger (Arg1))
> >>>>>>               {
> >>>>>>                   Case (Zero)
> >>>>>>                   {
> >>>>>>                       Return (Buffer (One) { 0x03 })
> >>>>>>                   }
> >>>>>>                   Case (One)
> >>>>>>                   {
> >>>>>>                       TIMR =3D Zero
> >>>>>>                       If ((AMDT =3D=3D One))
> >>>>>>                       {
> >>>>>>                           While (((BEGN =3D=3D One) && (TIMR < 0x0=
200)))
> >>>>>>                           {
> >>>>>>                               If ((BEGN =3D=3D One))
> >>>>>>                               {
> >>>>>>                                   Sleep (One)
> >>>>>>                                   TIMR++
> >>>>>>                               }
> >>>>>>                           }
> >>>>>>                       }
> >>>>>>                       ...
> >>>>>>                       Return (Zero)
> >>>>>>                   }
> >>>>>>               }
> >>>>>>               Return (One)
> >>>>>>           }
> >>>>>>
> >>>>>> 3. Inside `SWAK` and `OWAK` (both called during `_WAK` on S3/S4 re=
sume):
> >>>>>>           Method (SWAK, 1, NotSerialized) { FIRT =3D Zero; ... }
> >>>>>>           Method (OWAK, 1, Serialized)    { FIRT =3D One;  ... }
> >>>>>>
> >>>>>> Two firmware bugs combine here:
> >>>>>> - `STRT` sleeps `2 * 250 ms =3D 500 ms` whenever `FIRT =3D=3D One`=
, and NEVER
> >>>>>>      resets `FIRT =3D Zero`.
> >>>>>> - Even after S3/S4 suspend/resume, `_WAK` runs `SWAK` (`FIRT =3D Z=
ero`)
> >>>>>>      followed by `WAK_ -> OWAK` (`FIRT =3D One`), leaving `FIRT` p=
ermanently
> >>>>>>      stuck at `One`.
> >>>>>>
> >>>>>> Because `crb_send()` in `drivers/char/tpm/tpm_crb.c` calls
> >>>>>> `crb_do_acpi_start()` on every TPM command when `priv->sm` is
> >>>>>> `ACPI_TPM2_COMMAND_BUFFER_WITH_START_METHOD` (8) or
> >>>>>> `ACPI_TPM2_START_METHOD` (2),
> >>>>>> every TPM2 command hits the unconditional 500 ms sleep (~506-508 m=
s with
> >>>>>> timer slack).
> >>>>>>
> >>>>>> Note that in the `AMDT =3D=3D One` path of `STRT`, the ACPI Start =
method
> >>>>>> does not even trigger command execution: `crb_send()` has already
> >>>>>> written `CRB_START_INVOKE` (1) to `ctrl_start` (`BEGN`), and `STRT=
` only
> >>>>>> polls `BEGN` waiting for completion=E2=80=94which `tpm_transmit()`=
 already does
> >>>>>> via `crb_status()`.
> >>>>>>
> >>>>>> Verification
> >>>>>> ------------
> >>>>>> Loading an initrd ACPI SSDT override that clears `\FIRT =3D Zero` =
at early
> >>>>>> boot (and in `\_SB_.TPM_._PS0` on resume) completely eliminates th=
e
> >>>>>> delay:
> >>>>>>
> >>>>>>      Metric                                    Before     After
> >>>>>>      ----------------------------------------  ---------  --------
> >>>>>>      tpm_crb_acpi probe                        2018 ms     ~10 ms
> >>>>>>      IMA boot aggregate (11 cmds)              5566 ms      17 ms
> >>>>>>      systemd-pcrmachine + tpm2-setup-early    20213 ms      83 ms
> >>>>>>      systemd-pcrproduct + tpm2-setup          14728 ms      59 ms
> >>>>>>      systemd-pcrphase-sysinit                  4565 ms      34 ms
> >>>>>>      systemd-pcrlogin@1000                     4064 ms      52 ms
> >>>>>>      24x /sys/class/tpm/tpm0/pcr-sha256/*    ~12168 ms     45.8 ms=
 (1.91
> >>>>>> ms/cmd avg)
> >>>>>>
> >>>>>> Userspace boot time dropped from >50 s to 3.61 s with TPM 2.0 acti=
ve.
> >>>>>>
> >>>>>> Suggested Kernel Fix
> >>>>>> --------------------
> >>>>>> An initrd ACPI SSDT works as a local workaround, but is blocked wh=
en
> >>>>>> UEFI Secure Boot kernel lockdown (`CONFIG_LOCK_DOWN_IN_EFI_SECURE_=
BOOT`)
> >>>>>> is enabled.
> >>>>>>
> >>>>>> In `drivers/char/tpm/tpm_crb.c`, a DMI quirk (matching `DMI_SYS_VE=
NDOR`
> >>>>>> "HP" and `DMI_BOARD_NAME` "88D1", or more generally checking wheth=
er
> >>>>>> skipping `crb_do_acpi_start()` is appropriate on affected AMD fTPM
> >>>>>> platforms reporting `ACPI_TPM2_COMMAND_BUFFER_WITH_START_METHOD`) =
that
> >>>>>> skips calling `crb_do_acpi_start()` in `crb_send()` =E2=80=94 whil=
e preserving
> >>>>>> `tpm_crb_has_idle()` behavior so `crb_cmd_ready`/`crb_go_idle` are=
 not
> >>>>>> unexpectedly enabled =E2=80=94 would fix this permanently across a=
ll Linux
> >>>>>> distributions and under Secure Boot lockdown.
> >>>>>>
> >>>>>> I am happy to provide full `acpidump` / `TPM2` table dumps,
> >>>>>> `tpm2_getcap properties-fixed` output, or test any proposed kernel=
 patch
> >>>>>> on this hardware.
> >>>>>>
> >>>>>> Best regards,
> >>>>>> Nasrollah Hilmi
> >>>>>>
> >>>>>> TPM2 ACPI table (hex):
> >>>>>>     54 50 4d 32 4c 00 00 00 04 08 48 50 51 4f 45 4d
> >>>>>>     38 38 44 31 20 20 20 20 01 00 00 00 48 50 20 20
> >>>>>>     00 00 00 00 00 00 00 00 10 05 21 fd 00 00 00 00
> >>>>>>     02 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00
> >>>>>>     00 00 01 00 00 c0 d1 b6 00 00 00 00
> >>>>>>
> >>>>>> tpm2_getcap properties-fixed:
> >>>>>> TPM2_PT_MANUFACTURER:
> >>>>>>      raw: 0x414D4400
> >>>>>> --
> >>>>>> TPM2_PT_VENDOR_STRING_1:
> >>>>>>      raw: 0x414D4400
> >>>>>> --
> >>>>>> TPM2_PT_VENDOR_STRING_2:
> >>>>>>      raw: 0x0
> >>>>>> --
> >>>>>> TPM2_PT_VENDOR_STRING_3:
> >>>>>>      raw: 0x0
> >>>>>> --
> >>>>>> TPM2_PT_VENDOR_STRING_4:
> >>>>>>      raw: 0x0
> >>>>>> --
> >>>>>> TPM2_PT_FIRMWARE_VERSION_1:
> >>>>>>      raw: 0x3005D
> >>>>>> TPM2_PT_FIRMWARE_VERSION_2:
> >>>>>>      raw: 0x20005
> >>>>>
> >>>>> Can you please open up a kernel bugzilla and attach full acpidump.
> >>>>>
> >>>>> Also; please have a try with this debugging patch.  I'm not sure we=
 really
> >>>>> want to do this, but it would be good to confirm your purported roo=
t cause.
> >>>>>
> >>>>> Thanks,
> >>>>
> >>>>>   From a974176207c04c060035de1fdc8df34728d705fb Mon Sep 17 00:00:00=
 2001
> >>>>> From: Mario Limonciello <mario.limonciello@amd.com>
> >>>>> Date: Mon, 7 Dec 2026 15:49:41 -0600
> >>>>> Subject: [PATCH] tpm_crb: Skip the redundant ACPI start method on A=
MD fTPMs
> >>>>>
> >>>>> For MSFT0101 devices crb_send() already writes CRB_START_INVOKE to
> >>>>> ctrl_start itself, and then additionally evaluates the ACPI start _=
DSM
> >>>>> when the TPM2 table advertises ACPI_TPM2_START_METHOD. On AMD fTPMs=
 the
> >>>>> firmware's start method does not trigger anything; it at most polls=
 the
> >>>>> same ctrl_start register that tpm_transmit() already polls for
> >>>>> completion.
> >>>>>
> >>>>> Some firmware makes that call expensive. On an HP OMEN 15-en1xxx
> >>>>> (board 88D1, BIOS F.30) the method sleeps 2 x 250ms whenever a glob=
al
> >>>>> flag is set, which is never cleared, so every TPM command takes abo=
ut
> >>>>> 500ms. A boot issues dozens of commands, adding roughly a minute to
> >>>>> boot and several seconds to shutdown. Overriding the table with an
> >>>>> SSDT is not an option with Secure Boot lockdown.
> >>>>>
> >>>>> Other AMD firmware confirms the method is not needed: an Insyde-bas=
ed
> >>>>> Ryzen 7640U platform reports start method 2 and its start _DSM mere=
ly
> >>>>> returns success, while the TPM works with only the direct CRB start=
.
> >>>>>
> >>>>> Skip the ACPI start on AMD CPUs for MSFT0101 devices that report
> >>>>> ACPI_TPM2_START_METHOD. The decision is made once at probe time and
> >>>>> covers both crb_send() and crb_cancel().
> >>>>>
> >>>>> Reported-by: Nasrollah Hilmi <nasrollah.hilmi@gmail.com>
> >>>>> Cc: Jarkko Sakkinen <jarkko@kernel.org>
> >>>>> Signed-off-by: Mario Limonciello <mario.limonciello@amd.com>
> >>>>> ---
> >>>>>    drivers/char/tpm/tpm_crb.c | 24 ++++++++++++++++++++++++
> >>>>>    1 file changed, 24 insertions(+)
> >>>>>
> >>>>> diff --git a/drivers/char/tpm/tpm_crb.c b/drivers/char/tpm/tpm_crb.=
c
> >>>>> index 46cd753c0cab3..6cb8dea3a2340 100644
> >>>>> --- a/drivers/char/tpm/tpm_crb.c
> >>>>> +++ b/drivers/char/tpm/tpm_crb.c
> >>>>> @@ -104,6 +104,7 @@ struct crb_priv {
> >>>>>            u32 __iomem *pluton_reply_addr;
> >>>>>            u8 ffa_flags;
> >>>>>            u8 ffa_attributes;
> >>>>> + bool skip_acpi_start;
> >>>>>    };
> >>>>>    struct tpm2_crb_smc {
> >>>>> @@ -395,11 +396,33 @@ static int crb_recv(struct tpm_chip *chip, u8=
 *buf, size_t count)
> >>>>>            return expected;
> >>>>>    }
> >>>>> +/*
> >>>>> + * On AMD fTPMs (MSFT0101) the CRB start register is always writte=
n directly
> >>>>> + * by crb_send(), and the firmware's ACPI start method only polls =
that same
> >>>>> + * register for completion, which tpm_transmit() does anyway. Some=
 firmware
> >>>>> + * additionally sleeps unconditionally in the method, costing ~500=
ms per
> >>>>> + * command. Don't call it there.
> >>>>> + */
> >>>>
> >>>> Could be shorter. E.g., even if the last sentence did not exist, we
> >>>> still would get this. Trim this paragraph a bit overall, if by any m=
eans
> >>>> possible.
> >>>>
> >>>>> +static bool crb_skip_acpi_start(struct crb_priv *priv)
> >>>>> +{
> >>>>> +#ifdef CONFIG_X86
> >>>>> + return boot_cpu_data.x86_vendor =3D=3D X86_VENDOR_AMD &&
> >>>>> +        !strcmp(priv->hid, "MSFT0101") &&
> >>>>> +        priv->sm =3D=3D ACPI_TPM2_START_METHOD;
> >>>>> +#else
> >>>>> + return false;
> >>>>> +#endif
> >>>>> +}
> >>>>> +
> >>>>>    static int crb_do_acpi_start(struct tpm_chip *chip)
> >>>>>    {
> >>>>> + struct crb_priv *priv =3D dev_get_drvdata(&chip->dev);
> >>>>>            union acpi_object *obj;
> >>>>>            int rc;
> >>>>> + if (priv->skip_acpi_start)
> >>>>> +         return 0;
> >>>>> +
> >>>>>            obj =3D acpi_evaluate_dsm(chip->acpi_dev_handle,
> >>>>>                                    &crb_acpi_start_guid,
> >>>>>                                    CRB_ACPI_START_REVISION_ID,
> >>>>> @@ -872,6 +895,7 @@ static int crb_acpi_probe(struct platform_devic=
e *pdev)
> >>>>>            priv->sm =3D sm;
> >>>>>            priv->hid =3D acpi_device_hid(device);
> >>>>> + priv->skip_acpi_start =3D crb_skip_acpi_start(priv);
> >>>>>            rc =3D crb_map_io(dev, priv, buf);
> >>>>>            if (rc)
> >>>>> --
> >>>>> 2.43.0
> >>>>>
> >>>>
> >>>> With a quick skim looks ok'ish. Just pre-approving in the sense that=
 if
> >>>> this turns out to be a resolving fix, then sending this won't comple=
tely
> >>>> overturn the implementation.
> >>>>
> >>>
> >>> Thanks, yeah I didn't want to fight with the LLM too much on commenta=
ry
> >>> detail while we're in a debugging phase.  The commit text is also qui=
te
> >>> heavy.
> >>>
> >>> If we do go forward with this approach I'll trim it all up.
> >>
> >> Yeah that type of negation made me figure out the source. That's why I
> >> thought it is better to give "this is ok" stamp ;-)
> >>
> >> Everytime I've ended up using similar negation just by coincident, the
> >> "fooler's syndrome" haunts me the whole day. This year feels living
> >> in some kind of Claude haiku dystopia...
> >>
> >> Br, Jarkko
