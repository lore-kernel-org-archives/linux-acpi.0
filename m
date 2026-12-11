Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797002006;
	b=thMKlHVGUziZi7/Kb1/ymnzGivsF/OG4Z3lfmEdb/jIrvYmnVc8eHSidaU0o1cWvIyPK
	 cMHIHqePlSqvjSFzCVEfzgXGTdODEmxTh78w8MaDmKz379RPkIVO6+k0q9TiuJVaPgrvc
	 zGS3C7LkRKpDDNDnNid+Y144wb1ttmvxRdcD7UDMqaWWLu7vzO84upKcofozeCzbktsbj
	 Muu9Mo5YqvNXnZgWsWVFvgNP4fQ1b63FUruV+Mhe2nS7O7XCVabMRKPqPbtTzO0pCnmbc
	 +MBTSOq+mVh3muqltNRn7bEs8s4+elEt3SzLYDObDo3elwB57Niy5vm1WfRKjDcs/Pg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797002006;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=HZ4aEM2ko9C0juWQ5PLqhE/a9u5QOIyemdaJGg7sr9Q=;
	b=iEZTnEUP6/J1S4vAE6CPpW2hJ9fmSaUZ11tCJV7twbxXINXXsGT+CCbmVItE7K1HXL1d
	 jZyV/ccJKtDYC7jC8bH2VrmMVXJ/mns5+YM+x8iClh2JOC6lLjHhvxIf6AvDrlmBYVsD6
	 zbpNk/AEvwS3aHrzFzgdTHg+OzPa0zUdfwRsotozk8a8foLESkYtZddLYpGQmkkXuqx6R
	 nxZ/CBmjsydN9guRDqtijJWQqBHvPklchcreilWNFpZ4hK5jCm0IfK4nTPHcFZTBG3RsE
	 uuKg+/ALjfwV1E5o25DxAvYCk932qvvFDmsYA+U1c9F559kd1T4XkwcD6qiF4uMKJPQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QJU8FPJ5;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C392E606A329
	for <linux-acpi@vger.kernel.org>; Fri, 11 Dec 2026 15:13:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QJU8FPJ5
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 59F611F0156A
	for <linux-acpi@vger.kernel.org>; Fri, 11 Dec 2026 15:13:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797002006;
	bh=HZ4aEM2ko9C0juWQ5PLqhE/a9u5QOIyemdaJGg7sr9Q=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=QJU8FPJ5+KqzeZYzD6mD1lKQaaWKtr8cZfpgqGXwNXXeijVkFnJUrxUzu/Go8MbS3
	 W+KZjWNBmBPY6wXmcIyzA4Q/Ye6c0IyGKtXVe13bffZGLy01rkovDGarLSxtMeubKh
	 PkVf4iM4et4X3exP4z4KsiU7iWeW8novMGVxw7+NGS9cnfwoG+xgcccURuCar36EDD
	 x+QSjLjAvDsBk2A/ilYBn0sdzzJ8AWyd1qeoTxEAYvHUNnmxzkjfqAAUhlbzhY153S
	 HstCn9RBx4mLTkopgoXZIfGowfwC27oRz3yLzcgLCcN/fzSR0VXdo0NBvwwMqnd/Jy
	 5etoX04knyGTQ==
Received: by mail-lj1-f179.google.com with SMTP id 38308e7fff4ca-3b0082525edso9721541fa.1
        for <linux-acpi@vger.kernel.org>; Fri, 11 Dec 2026 07:13:26 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErEuvsAparwuuWTQ19/Md5fQdcd51k3VSxKiQTXM/oi4DKeV6QL3P39tvpWZXi0rTGrYuCQTOCf1Xihq@vger.kernel.org
X-Gm-Message-State: AB4q+uE0bQ/RwqqUWCG70apQ2wWCxuIGdbK1kUyxqDknwNC4tU2QHzaj
	YDD3WtkU4tIvZRGJSHSu9zUZh3CMk1DqX2ht1vCZizHrwwW6BLUcfEgWeTxv+Winm3o7akJm9Oe
	hjIa50yf2m36xQw4OSl36pG25wESuFQ8=
X-Received: by 2002:a05:6512:3b07:b0:5c1:ad16:20fe with SMTP id
 2adb3069b0e04-5c50555daa3mr788564e87.46.1797002004690; Fri, 11 Dec 2026
 07:13:24 -0800 (PST)
X-Mailing-List: linux-acpi@vger.kernel.org
List-Id: <linux-acpi.vger.kernel.org>
List-Post: <mailto:linux-acpi@vger.kernel.org>
List-Help: <mailto:linux-acpi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-acpi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-acpi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-acpi+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20260120113242.3843463-1-zhenglifeng1@huawei.com>
 <e83096fc-d6f8-46bf-91e6-2922ac35b751@huawei.com> <CAJZ5v0gyQvmyS4gXS-b6HT7arkO0sqt8EgjWBTrWDJ8L-Tp=rA@mail.gmail.com>
 <f4f29549-3da8-4e67-8147-5c044b441c72@huawei.com>
In-Reply-To: <f4f29549-3da8-4e67-8147-5c044b441c72@huawei.com>
From: "Rafael J. Wysocki (Intel)" <rafael@kernel.org>
Date: Fri, 11 Dec 2026 16:13:11 +0100
X-Gmail-Original-Message-ID: <CAJZ5v0iNX3+dU6ovgJOdMZeUxqCenKsNxOk7YLRC=tX7-J+9Zg@mail.gmail.com>
X-Gm-Features: Aa3M54oKK0uPfkfY2DsqSFZkLjniBQzM9EYdHFsEiCJBNZJGcbZbis26myLwyRA
Message-ID: <CAJZ5v0iNX3+dU6ovgJOdMZeUxqCenKsNxOk7YLRC=tX7-J+9Zg@mail.gmail.com>
Subject: Re: [PATCH] ACPI: processor: Add acpi_processor_start() back to parse
 _CPC tables before CPU online
To: Pengjie Zhang <zhangpengjie2@huawei.com>, Lifeng Zheng <zhenglifeng1@huawei.com>
Cc: catalin.marinas@arm.com, Jonathan.Cameron@huawei.com, 
	linux-acpi@vger.kernel.org, linux-kernel@vger.kernel.org, linuxarm@huawei.com, 
	gshan@redhat.com, miguel.luis@oracle.com, guohanjun@huawei.com, 
	zhanjie9@hisilicon.com, lihuisong@huawei.com, yubowen8@huawei.com, 
	wangzhi12@huawei.com, linhongye@h-partners.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 11, 2026 at 10:08=E2=80=AFAM Pengjie Zhang <zhangpengjie2@huawe=
i.com> wrote:
>
> Hi Rafael,
>
> On 8/26/2026 6:31 PM, Rafael J. Wysocki (Intel) wrote:
> > On Wed, Aug 26, 2026 at 10:00=E2=80=AFAM Pengjie Zhang <zhangpengjie2@h=
uawei.com> wrote:
> >> Hi Lifeng,
> >>
> >> On 1/20/2026 7:32 PM, Lifeng Zheng wrote:
> >>> Currently, if boot with maxcpus less than NR_CPUS, the cppc_cpufreq d=
river
> >>> will fail to register. Because it requires the domain information of =
all
> >>> possible CPUs to construct shared_cpu_map, which shows the CPUs that =
share
> >>> the same domain.
> >>>
> >>> Commit c1385c1f0ba3 ("ACPI: processor: Simplify initial onlining to u=
se
> >>> same path for cold and hotplug") removes probe() of acpi_processor_dr=
iver
> >>> and makes acpi_cppc_processor_probe() only being called the first tim=
e CPU
> >>> goes online. This means that CPUs that haven't yet gone online will n=
ot
> >>> have pre-parsed _CPC objects and causes cppc_cpufreq driver register =
fail.
> >>>
> >>> Add acpi_processor_start() back as the probe() callback of
> >>> acpi_processor_driver and call acpi_cppc_processor_probe() in it to m=
ake
> >>> sure all _CPC tables will be parsed when acpi_processor_driver regist=
ered.
> >>>
> >>> Fixes: c1385c1f0ba3 ("ACPI: processor: Simplify initial onlining to u=
se same path for cold and hotplug")
> >>> Signed-off-by: Lifeng Zheng <zhenglifeng1@huawei.com>
> >>> ---
> >>>    drivers/acpi/processor_driver.c | 30 ++++++++++++++++++++++++++---=
-
> >>>    1 file changed, 26 insertions(+), 4 deletions(-)
> >>>
> >>> diff --git a/drivers/acpi/processor_driver.c b/drivers/acpi/processor=
_driver.c
> >>> index 65e779be64ff..c8b4daf580b0 100644
> >>> --- a/drivers/acpi/processor_driver.c
> >>> +++ b/drivers/acpi/processor_driver.c
> >>> @@ -33,6 +33,7 @@ MODULE_AUTHOR("Paul Diefenbaugh");
> >>>    MODULE_DESCRIPTION("ACPI Processor Driver");
> >>>    MODULE_LICENSE("GPL");
> >>>
> >>> +static int acpi_processor_start(struct device *dev);
> >>>    static int acpi_processor_stop(struct device *dev);
> >>>
> >>>    static const struct acpi_device_id processor_device_ids[] =3D {
> >>> @@ -46,6 +47,7 @@ static struct device_driver acpi_processor_driver =
=3D {
> >>>        .name =3D "processor",
> >>>        .bus =3D &cpu_subsys,
> >>>        .acpi_match_table =3D processor_device_ids,
> >>> +     .probe =3D acpi_processor_start,
> >>>        .remove =3D acpi_processor_stop,
> >>>    };
> >>>
> >>> @@ -162,10 +164,6 @@ static int __acpi_processor_start(struct acpi_de=
vice *device)
> >>>        if (!pr)
> >>>                return -ENODEV;
> >>>
> >>> -     result =3D acpi_cppc_processor_probe(pr);
> >>> -     if (result && !IS_ENABLED(CONFIG_ACPI_CPU_FREQ_PSS))
> >>> -             dev_dbg(&device->dev, "CPPC data invalid or not present=
\n");
> >>> -
> >>>        if (!cpuidle_get_driver() || cpuidle_get_driver() =3D=3D &acpi=
_idle_driver)
> >>>                acpi_processor_power_init(pr);
> >>>
> >>> @@ -192,6 +190,30 @@ static int __acpi_processor_start(struct acpi_de=
vice *device)
> >>>        return result;
> >>>    }
> >>>
> >>> +static int acpi_processor_start(struct device *dev)
> >>> +{
> >>> +     struct acpi_device *device =3D ACPI_COMPANION(dev);
> >>> +     struct acpi_processor *pr;
> >>> +     int result;
> >>> +
> >>> +     if (!device)
> >>> +             return -ENODEV;
> >>> +
> >>> +     pr =3D acpi_driver_data(device);
> >>> +     if (!pr)
> >>> +             return -ENODEV;
> >>> +
> >>> +     /* Protect against concurrent CPU hotplug operations */
> >>> +     cpu_hotplug_disable();
> >>> +     result =3D acpi_cppc_processor_probe(pr);
> >>> +     cpu_hotplug_enable();
> >>> +
> >>> +     if (result && !IS_ENABLED(CONFIG_ACPI_CPU_FREQ_PSS))
> >>> +             dev_dbg(&device->dev, "CPPC data invalid or not present=
\n");
> >>> +
> >>> +     return 0;
> >>> +}
> >>> +
> >>>    static int acpi_processor_stop(struct device *dev)
> >>>    {
> >>>        struct acpi_device *device =3D ACPI_COMPANION(dev);
> >> I reproduced the issue described by this patch on the latest kernel at
> >> commit 45c13f3f9e3bb15f.
> >>
> >> On my system, CPU0 and CPU1 belong to the same software-coordinated
> >> frequency domain. After booting with maxcpus=3D1, CPU1 is present but
> >> offline, and its CPC descriptor is not parsed.
> >>
> >> Consequently, acpi_get_psd_map() skips CPU1 and constructs an
> >> incomplete shared_cpu_map containing only CPU0.
> >>
> >> When CPU1 is subsequently brought online:
> >>
> >> echo 1 > /sys/devices/system/cpu/cpu1/online
> >>
> >> the cpufreq core creates an overlapping policy and attempts to create
> >> the existing cpu0/cpufreq symbolic link again, resulting in the
> >> following warnings:
> >> ...
> >> sysfs_warn_dup
> >> sysfs_do_create_link_sd
> >> sysfs_create_link
> >> add_cpu_dev_symlink
> >> cpufreq_policy_online
> >> cpufreq_online
> >> cpuhp_cpufreq_online
> >> ...
> >> processor cpu0: cpufreq symlink creation failed
> >>
> >> freq_qos_add_request() called for active request
> >> WARNING: kernel/power/qos.c:658 at freq_qos_add_request
> >>
> >> The affected CPU masks are also inconsistent:
> >>
> >> $ cat /sys/devices/system/cpu/cpu0/cpufreq/affected_cpus
> >> 0
> >>
> >> $ cat /sys/devices/system/cpu/cpu1/cpufreq/affected_cpus
> >> 0 1
> >>
> >> After applying this patch on top of commit 45c13f3f9e3bb15f, the CPC
> >> descriptors are parsed before the CPUs are brought online. The
> >> shared_cpu_map is constructed correctly, and CPU1 can be brought
> >> online without triggering the duplicate sysfs link or active QoS
> >> request warnings.
> >>
> >> This patch fixes the issue in my testing. so=EF=BC=8C
> >>
> >> Tested-by: Pengjie Zhang <zhangpengjie2@huawei.com>
> >> Reviewed-by: Pengjie Zhang <zhangpengjie2@huawei.com>
> > Thanks for this information!
> >
> > I'll consider queuing up the patch as a fix for 7.3-rc next week.
> I noticed that this patch has not made it into mainline or your
> linux-next branch yet.
>
> The issue I reported in August still appears to be present in
> the current code. CPUs that have never been online are skipped
> by acpi_get_psd_map(), which can lead to overlapping cpufreq
> policies when they are brought online later.
>
> Is there anything still blocking this patch?

Apparently, Sashiko cannot find it.

Could it be resent, please?
