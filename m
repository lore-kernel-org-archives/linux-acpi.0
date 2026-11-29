Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.45
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1795957458;
	b=cZrLo9wZeGDoOZ0ph0qptt+sRC2Z/8WehHtRpGQ1Dqdt8HCMPZZ7KuH1Qtr24XnWnAAg
	 ZIKO0vEhDJM8gdP/HZuRUXwZGkb76+ylAm3nt/moeYdi1Hrjg8sbzGzVIDBuhDHkliHLn
	 /a6W7zEkz0Uz61xmbiXBNFh3MfTB6qRSMfsVQD8BJsK4ngaW8ifEcLAUbGMHyhx5hgN5S
	 XgDb9HE9qNGqCgcThDcQ7+BIwAkg5yckKXsCsfY1ESX9aC67cnSoOj+YuxJMOvQlNNmZi
	 KohejnmxFG+PkSNdrirF9uH3RLC0qPcrOQbRVU8Vt5b6TcIRKr11X5qpa/FnED9ywVw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795957458;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=Rfl2Bk7hc1IPwvCQ8HSv/rEzQn4BjIEjJHUmd1emTYw=;
	b=r3w3uKjShKiUpJR2tEwiY2qa12K7TZSEGJOro22+MNfU69mags+JSqHocYXa7os+uWJ4
	 1UMfg3AmdYstoSswgxwSBK0qYYy4HTkGCWxT14Bs3YO5GiThG/rN5XM/KwafExk99uz/J
	 pPK7dKGFvk3jkh1+Ueb4cqGUFtQ967lHiPVjLVMAzeynzoCdfemG8KKhR6jwlwciBu1hx
	 Y3CDVQvZ9gnJkvUAn212CELQk0+sCdqiul0YqXGiFAiaVgJA//BGTo0jnzZCE0VnO4xU3
	 pBdTnmHItU9zq/RuEaKoHVvJy/eIDj76qh+fuDJHUx65wqYdH5H1NFD1yiy0CV4kPkw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="k73Ck6/B";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.45
Received: from mail-wr1-f45.google.com (mail-wr1-f45.google.com [209.85.221.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 285B9606A31C
	for <linux-acpi@vger.kernel.org>; Sun, 29 Nov 2026 13:04:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 285B9606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=k73Ck6/B
Received: by mail-wr1-f45.google.com with SMTP id ffacd0b85a97d-49412eb1474so6300065f8f.3
        for <linux-acpi@vger.kernel.org>; Sun, 29 Nov 2026 05:04:17 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1795957456; cv=none;
        d=google.com; s=arc-20260327;
        b=JOwLDxV7pwxGGFqzFf2fWDREV3DBJI3gR4gwTfP1Yd5Yu7P35lRjXn72/J11uykkZw
         KMgyj7E9deZSno8JcB6+uu3c0Oq3+xYohprPBPuEdpialA8vkc8rLirgrq3JKtGokMDk
         8jvk6GTZNydccaLe0STcgtMIJznutXluz2xp3wbvkB6rZrqchg2qEKYxW5a9na+w4iwv
         aFt6rcjiI+AO3vNeotnwMMuLD9QRJ6PMPNjLwtcq0jqkBICMQnS9SJ/Gc9FTE96wof+1
         w9mlBjtMBKMIesXfYTCV49N/66hJE8zOoBqmBsfqP5kar2YH7Kqtglj6p/IJR2JYHyww
         LWfA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=Rfl2Bk7hc1IPwvCQ8HSv/rEzQn4BjIEjJHUmd1emTYw=;
        fh=PawdD8j1zcRF2UAhvaZq8PTqgOzp7P8XMHh53Eo9cM0=;
        b=G3BbQ7D9yTwORRHgDs3ZTDsGjEydBzI4WEZU2AgnqTGEAlImEv5CNiUoddf/72Wthm
         KWVS/lIUzR1BWpfMzT/7D7JXyxlPmY4aTQAbC7p6BugUzNnxp1bFFcybPQdOkhJbja6y
         yt/kFL4mxLvHonQewFuaKbUMbyEK+6LIzCn5VoB3CuJcfCoLW4GorpClwoPiGZqlnT5R
         FGHNNLcS1JckRbBpGxmGVreujqRlWXdVaJPUT48c1qgnHAfia8rnVQxDNMGbqRIWs5wD
         yRiy2wc+Mvsl09c4BD5LfPZ7cIORsQoO/eoZa/orzQfd5krC97AHCXKCeZXPhY7S1XyN
         e6bg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795957456; x=1796562256; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Rfl2Bk7hc1IPwvCQ8HSv/rEzQn4BjIEjJHUmd1emTYw=;
        b=k73Ck6/BLHcra0iKjm2+qpKi8/hgmTdLoFe3mLb0aTZByHQh06xyk3zu7U3ekxccsR
         xHPdO5hAlNRJR3CV6vUkYKfbmFKm09LkaX+Tsd4S/AtFF095kgD04V/N6fIg9F8Pnz7+
         dx4WY6PydxmazFFE2vCU/pXLnzE8PoWpt1ZKm0BC9I6Iue85UI5DUGzh9O5E7v66ZGAz
         AOZHsLldNyc56w2ubQ8QrAF16zpI4MfoDgIlnM6Rvfob2NmdCsl0FHUyiOQNbPVyN3EQ
         WH3gQ84DL2WuAEtkufCm2ozBKgkZ+XW/pagFKvodi5llEjXZXcSLdE/J2STQhmTEolYR
         N/gw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795957456; x=1796562256;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Rfl2Bk7hc1IPwvCQ8HSv/rEzQn4BjIEjJHUmd1emTYw=;
        b=ILFH7jlBv5wgs7yECUYAF/Yx1OBcEsNOZLN232mkWMniRYzoTD9dM5GBwZ4gvrl5l+
         U72iwUw+Gkpfpgehkxa32K1nZRAjoh64/boF6AcINjwPoDnGDGY40bP0jh8XTtpgtwk+
         ryqdguvvY4Vt/8v94wr8mKFEhLhwGKSJqqOT7xmdc99YKmiliMgsJsM7kOi+CZUprsAG
         o219DqaJvPHT3Q7hpV5MbOb6wjYfH13i7/I8ZAhlkZWNLke86ix9cpxWAMdx7m0lt2Sk
         18MSZ/jo8w8nLCoIKQhA4rHZ2KQE6w0373sYEbfQKldN5LKnxTFs8mBzqzD0e0jRH7Hj
         2hhg==
X-Gm-Message-State: APuU4Z+Y0ha499VXvfD75o8O5J0ymRPFwzaMtwTLN7CLlw7CAeulwpmu
	49Kvw35PM1rUH+ShWiq/N0e31iofBkgKEkmohy6x6HHs7c2qbA5MZs2dhXq/Dp3jHsgrPweg1oz
	HJ+UjWKh0m64mMUN0P7DR3c9TtvXlXTAIQNaHzniaBw==
X-Gm-Gg: AZFdTZfmJiFGNGYRTsl5mWdQ5vjwcZmz19gJ9XlIoAZ6UnQRr/n1D6I3pyNbglZ/xxu
	LXDhW2CRJ6CXrQUGHJqwD7wLHlRAYmykT7V+z942M08PL5zqYxlrn9QSmMjXtOS+07vuPq8unP8
	duoRV2z5QkeZB1agwZD7spkoxyXI6pGR5+YMMx4LbW7ZTKDVzwoaP2oxL9fj4EkApitqJ425LXy
	xGMBWT1APYISmxgprMzRUMl/snH2wiO6HhBOZNnDi/+VLA+SpDrLRmrhN8UKTMKa3RkKSo845KE
	liyhNkJb/IslrQ2TTyI5BR/y7jkbsuQL2SwyXKBpoiSawn9edAGJebXwCtkKxWehVaIIJFnkh56
	VIE8ieJxpDoI1rHSxT1e1LENRXWmWe+RLYKqXkn54r+psBfmibj6sTovmeJF4Q/3ojO2CZg38Xj
	pXfzrhn7AKq9KjrqVxe+dyDGZw8hzNGIu10gHAoDy+ZQ==
X-Received: by 2002:a05:6000:250a:b0:49e:1601:2fa1 with SMTP id
 ffacd0b85a97d-4abb514618bmr69797714f8f.33.1795957456268; Sun, 29 Nov 2026
 05:04:16 -0800 (PST)
X-Mailing-List: linux-acpi@vger.kernel.org
List-Id: <linux-acpi.vger.kernel.org>
List-Post: <mailto:linux-acpi@vger.kernel.org>
List-Help: <mailto:linux-acpi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-acpi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-acpi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-acpi+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <CAAqvKDD_3QbeJb-OKYQn0q9FAHMej3_9UfcaLgDS--4YcPJKHQ@mail.gmail.com>
In-Reply-To: <CAAqvKDD_3QbeJb-OKYQn0q9FAHMej3_9UfcaLgDS--4YcPJKHQ@mail.gmail.com>
From: =?UTF-8?B?THVpcyBEYXZpZCBHYXJjw61hIFdhbMOz?= <luisdavidgarciaw@gmail.com>
Date: Sun, 29 Nov 2026 13:03:50 +0000
X-Gm-Features: Aa3M54qxSZuSqajSM2jAJ4y5_3UdmZmnDBVB8wTwJIet7klYHuI9n1g9o9IYQNc
Message-ID: <CAAqvKDBvm9ZMex22XMwkjEugPeXck0frMEuXXkaPJQEOS2pvSQ@mail.gmail.com>
Subject: Re: ACPI: video: backlight non-functional on HP OMEN 16-am0015ns -
 _BCM/_BCL/_BQC under NVIDIA subtree, native path inert
To: linux-acpi@vger.kernel.org
Cc: linux-kernel@vger.kernel.org, hdegoede@redhat.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Subject: Re: ACPI: video: backlight non-functional on HP OMEN
16-am0015ns - _BCM/_BCL/_BQC under NVIDIA subtree, native path inert

Following up on my message of 19 November, which has had no replies. I
have since disassembled the full ACPI namespace and the picture
changed enough that I owe the list a correction and a much more
specific question.

First the correction, which also makes the subject line of this thread
inaccurate: I reported that _BCM, _BCL and _BQC were parented only
under the NVIDIA subtree. That is wrong. On board 8D2F, BIOS F.14,
they appear three times: once in the DSDT under the NVIDIA subtree,
and twice in SSDT14, in the two child devices of the Intel GFX0 node.
They are reachable from the iGPU side. I apologise for the noise.

I dumped and disassembled all 25 tables (DSDT + 24 SSDTs) and repeated
the dump with the firmware graphics switch in both positions. The
tables are identical, so none of this depends on the boot mode.

What the methods do
-------------------

SSDT14, the GFX0-side _BCM:

  Method (_BCM, 1, NotSerialized)
  {
      If (((Arg0 >=3D Zero) && (Arg0 <=3D 0x64)))
      {
          \_SB.PC00.GFX0.AINT (One, Arg0)
          BRTL =3D Arg0
      }
  }

  Method (AINT, 2, NotSerialized)
  {
      ...
      If ((Arg0 =3D=3D One))
      {
          BCL1 =3D ((Arg1 * 0xFF) / 0x64)
          BCL1 |=3D 0x80000000
      }
      Return (Zero)
  }

DSDT, the NVIDIA-side _BCM:

  Method (_BCM, 1, NotSerialized)
  {
      If (((Arg0 >=3D Zero) && (Arg0 <=3D 0x64)))
      {
          BCLP =3D ((Arg0 * 0xFF) / 0x64)
          BCLP |=3D 0x80000000
          ASLC =3D 0x02
          DBRL =3D Arg0
      }
  }

Nothing consumes the result
---------------------------

The SSDT14 OpRegion field list declares, at Offset (0x200): BCL1,
BCL2, CBL1, CBL2, then BCM1, BCM2, ARDY, ASLC, TCHE, ALSI, BCLP and
the rest.

Across all 25 disassembled tables:

  BCL1             declared once, written twice (both inside AINT), never r=
ead
  BCL2, CBL1, CBL2 declarations only, never read, never written
  ECPW, EWRM       absent
  EmbeddedControl  exactly one region, ERAM (0xFF bytes) in the DSDT, with =
no
                   path to it from any brightness method

So both _BCM implementations scale the level, set the valid bit,
publish it into an Intel OpRegion mailbox field, and return. Nothing
in the firmware ever reads those fields back, and nothing writes the
embedded controller.

Cross-board comparison
----------------------

On sibling boards 8D41 and 8D42 (HP OMEN MAX 16-ah0xxx) the consumer
exists. The NVIDIA WMI LEVEL SET method reads CBL1, ignores the level
passed in the WMI buffer, and writes the converted value to an EC
field. An owner of an 8D42 confirmed by disassembly that this method
is the only code on that board which reads CBL1, and that the EC field
is written nowhere else. Board 8D2F does not expose that WMI GUID
(603E9613-EF25-4338-A3D0-C46177516DB7) at all, and has no equivalent
anywhere in the namespace.

Observed behaviour, for completeness
------------------------------------

The firmware offers a graphics switch with three positions. Results:

  Hybrid                      only intel_backlight; writes accepted and rea=
d
                              back, panel does not change
  UMA (discrete GPU disabled) same; panel displays normally, brightness dea=
d
  Discrete (NVIDIA only)      nvidia_0 appears, brightness works normally

So the panel backlight is driven by the NVIDIA GPU and works whenever
that GPU drives the panel. In Hybrid it registers no backlight,
because the internal eDP is routed to the iGPU.

Questions
---------

1. The NVIDIA-side _BCM sets ASLC =3D 0x02 together with BCLP, which is
the ASLE backlight-control request encoding. Is anything in the ACPI
video layer or in i915 expected to consume an ASLE backlight request
raised by AML in this way, or is that path only meaningful when the
firmware also raises the interrupt?

2. Given that the native interface registers, accepts writes and is
physically inert, and that _BCM is reachable but terminates in a
mailbox field nobody reads, is there anything the kernel can
reasonably do here? I am not asking for a DMI quirk; from the above,
forcing native or video would change nothing in either direction, and
I would rather say so on the record than have someone spend time on
it.

If the answer to both is no, then this is a firmware defect with no
kernel-side remedy, which is how I have reported it to the OEM, and I
will stop taking the list's time.

One note that may be of use to whoever picks up the nvidia_wmi_ec
backlight work outlined in May on platform-driver-x86: that plan does
not mention the OpRegion backlight mailbox or CBL1 anywhere, and on
these three HP boards that mailbox appears to be the actual mechanism.
The sibling-board findings are documented at
https://github.com/ErenEksen/hp-omen-8d41-backlight-driver-dkms/issues/2

Full disassembled DSDT is attached to kernel Bugzilla #221648. I can
send the complete set of 25 disassembled tables to anyone who wants
them. The hardware is permanently available to me for testing.

Thanks,
Luis David Garc=C3=ADa Wal=C3=B3

El jue, 19 nov 2026 a las 21:13, Luis David Garc=C3=ADa Wal=C3=B3
(<luisdavidgarciaw@gmail.com>) escribi=C3=B3:
>
> Hi,
>
> I am reporting a backlight control failure on an HP OMEN 16-am0015ns
> (Intel Arrow Lake-P iGPU + NVIDIA RTX 5060 Max-Q, hybrid/Optimus). I
> filed it as Bugzilla #221648 in June; it has had no maintainer
> response in five months, so I am bringing it to the list.
>
> Hardware / firmware
> -------------------
> - HP OMEN Gaming Laptop 16-am0015ns, SKU BP4Q7EA#ABE
> - BIOS F.14 (latest published by HP), DSDT OEM ID HPQOEM 8D2F, OEM
> revision 01072009
> - Kernel 7.3.4-300.fc45.x86_64 (Fedora 45)
>
> Symptom
> -------
> Panel backlight cannot be adjusted. Brightness keys, GUI sliders and
> direct sysfs writes all have no visible effect on the panel.
>
> Firmware layout
> ---------------
> The _BCM, _BCL and _BQC methods are located under
> _SB.PCI0.PEGP.PEGP.DEDP, i.e. the NVIDIA subtree, rather than under
> GFX0 (the Intel iGPU node).
>
> _BCM does write to the Intel IGD opregion fields BCLP and ASLC, so the
> firmware path is internally coherent. i915 never invokes it, because
> it only searches for these methods under its own ACPI node.
>
> The WMI GUID 603E9613-EF25-4338-A3D0-C46177516DB7 required by
> nvidia_wmi_ec_backlight is also absent from this firmware, so that
> driver cannot bind.
>
> Full disassembled DSDT is attached to Bugzilla #221648.
>
> How this differs from the known quirks
> --------------------------------------
> This looks close to two cases already handled in video_detect.c, and I
> want to be explicit about where mine diverges, so it is not mistaken
> for a duplicate:
>
> - "ACPI: video: force native backlight on HP OMEN 16 (8A44)" (April
> 2026): same family, same reported symptom of writes updating the
> software value without changing physical brightness. There, forcing
> native was sufficient.
>
> - The Acer Nitro AN515-58 / AN515-46 quirk (September 2026): firmware
> advertising the NVIDIA WMI EC backlight GUID on a hybrid system with
> the internal panel wired to the Intel iGPU, where
> acpi_backlight=3Dnative let intel_backlight register and restored
> control.
>
> On this machine, forcing native is NOT sufficient.
> /sys/class/backlight/intel_backlight is registered, accepts writes and
> reports the new value back, but the panel does not change. So the
> usual quirk would register an interface that is already present and
> already inert.
>
> Also tested and ruled out: all acpi_backlight=3D variants (vendor,
> video, native, none), dpcd_backlight, and NVreg parameters.
>
> Questions
> ---------
> 1. Given that the native interface registers but is inert, and _BCM is
> reachable but under the wrong node, is there an existing mechanism to
> point the ACPI video layer at _BCM methods located outside GFX0?
>
> 2. If not, what would be the preferred shape of a fix here? I am
> willing to prepare and test a patch if someone can tell me which
> direction is acceptable.
>
> 3. Is there any diagnostic you would want first - I can provide full
> dmesg, acpidump, or instrumented runs on request. The hardware is
> permanently available to me.
>
> Thanks,
> David



--=20
Luis David Garc=C3=ADa Wal=C3=B3
Ayuda de Solista de Clarinete
Orquesta Sinf=C3=B3nica de Tenerife
