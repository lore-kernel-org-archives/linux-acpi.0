Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=113.46.200.221
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796980099;
	b=m6lMwPhQVtXQ4XcYSk7d8Kf1K9Mq5ZvyA8XaoYo5mz5rIfh6pJqfafDrjFqM4XCkxUko
	 VbtretuK1T3ywX4o4C28CNKgcd4d7g4mSBo57n+9nXGtUe6tVT4qYckasvXM6IEwD7oRG
	 n/ktJl8DzDw7gyHyEQ+/xxqYp+wjSEC8AfhHJLsJw5/lLWKSrg9Lo/nzJswh+pcsmXFnm
	 ZKlXMbIjPTrebiTieAFJIUi+iOAO+G8VYBy49jtCNzdUZ0+uQeOE8o5VXu2t9TkYPjGsY
	 K+3FYIZa+SWO8fdhNOybQDWcIQKwZeDyCOIGY6zn9n8pfwXn6suApIOvOQOuPITsegw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796980099;
	h=DMARC-Filter:dkim-signature:Received:Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:CC:References:From:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=VCKflTVl4enqerfmpQ7HiE36OI4aQ2cx4fpOUgLX8M4=;
	b=AWh/OYwcOqw/s4ryac4l7XN1qGdKeNdVRp8lEJOp/oiz57tujHOLFZVE52Iktl6TEbF/
	 4pg6kiAjE+ej53Z6ayI1tpN9iK6g0qacvurMmEscyANKJAa3Ud4NsJ4lL1vWBug0+nV14
	 aIT62kTmqFFc5dVZ0LB5CmsqemKWfdurnoy1IQXKY4yT2DpxJCDezccBDzxvhkv/463K/
	 3em5O6bVpZ9e8Ata7HawNtu+SQe/QJUCZXkSxRmUt9H3Oztv7MBakwYSDmck5F4TDWPjq
	 YpIPzxHKVZ/yjOq9bPJ4XsivOogrC3QJMQZ63SAIoj34ubRwf8YAU0ihszTUR/Lz0oQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=huawei.com;
	spf=pass smtp.mailfrom=huawei.com;
	dkim=pass header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=S6nCNtml;
	arc=none smtp.remote-ip=113.46.200.221
Received: from canpmsgout06.his.huawei.com (canpmsgout06.his.huawei.com [113.46.200.221])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0AE56606A31A;
	Fri, 11 Dec 2026 09:08:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0AE56606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=huawei.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=huawei.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=S6nCNtml
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
	c=relaxed/relaxed; q=dns/txt;
	h=From;
	bh=VCKflTVl4enqerfmpQ7HiE36OI4aQ2cx4fpOUgLX8M4=;
	b=S6nCNtmlGPfS7jGpbFhZafmMy56Cpt+o+oB60mlHu8/YD+NGLGXWNVg/5EsoPBDtlcpnogrBS
	qBlBwW+vtOQL8HRB3dSrLwE4T+e0IiNJKRcTH0IcVA4HHL+/nXd8+s93mGzW5AZRPL1d+xAd0JO
	nTs9pGoxryW9k9P58F/ohDc=
Received: from mail.maildlp.com (unknown [172.19.162.144])
	by canpmsgout06.his.huawei.com (SkyGuard) with ESMTPS id 4jm3bg2CZ8zRhR7;
	Fri, 11 Dec 2026 17:06:39 +0800 (CST)
Received: from kwepemr200004.china.huawei.com (unknown [7.202.195.241])
	by mail.maildlp.com (Postfix) with ESMTPS id 6BD444056E;
	Fri, 11 Dec 2026 17:08:09 +0800 (CST)
Received: from [10.67.121.62] (10.67.121.62) by kwepemr200004.china.huawei.com
 (7.202.195.241) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Fri, 11 Dec
 2026 17:08:08 +0800
Message-ID: <f4f29549-3da8-4e67-8147-5c044b441c72@huawei.com>
Date: Fri, 11 Dec 2026 17:08:07 +0800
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
Subject: Re: [PATCH] ACPI: processor: Add acpi_processor_start() back to parse
 _CPC tables before CPU online
To: "Rafael J. Wysocki (Intel)" <rafael@kernel.org>
CC: Lifeng Zheng <zhenglifeng1@huawei.com>, <catalin.marinas@arm.com>,
	<Jonathan.Cameron@huawei.com>, <lenb@kernel.org>,
	<linux-acpi@vger.kernel.org>, <linux-kernel@vger.kernel.org>,
	<linuxarm@huawei.com>, <gshan@redhat.com>, <miguel.luis@oracle.com>,
	<guohanjun@huawei.com>, <zhanjie9@hisilicon.com>, <lihuisong@huawei.com>,
	<yubowen8@huawei.com>, <wangzhi12@huawei.com>, <linhongye@h-partners.com>
References: <20260120113242.3843463-1-zhenglifeng1@huawei.com>
 <e83096fc-d6f8-46bf-91e6-2922ac35b751@huawei.com>
 <CAJZ5v0gyQvmyS4gXS-b6HT7arkO0sqt8EgjWBTrWDJ8L-Tp=rA@mail.gmail.com>
From: Pengjie Zhang <zhangpengjie2@huawei.com>
In-Reply-To: <CAJZ5v0gyQvmyS4gXS-b6HT7arkO0sqt8EgjWBTrWDJ8L-Tp=rA@mail.gmail.com>
Content-Type: text/plain; charset="UTF-8"; format=flowed
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: kwepems500001.china.huawei.com (7.221.188.70) To
 kwepemr200004.china.huawei.com (7.202.195.241)

Hi Rafael,

On 8/26/2026 6:31 PM, Rafael J. Wysocki (Intel) wrote:
> On Wed, Aug 26, 2026 at 10:00 AM Pengjie Zhang <zhangpengjie2@huawei.com> wrote:
>> Hi Lifeng,
>>
>> On 1/20/2026 7:32 PM, Lifeng Zheng wrote:
>>> Currently, if boot with maxcpus less than NR_CPUS, the cppc_cpufreq driver
>>> will fail to register. Because it requires the domain information of all
>>> possible CPUs to construct shared_cpu_map, which shows the CPUs that share
>>> the same domain.
>>>
>>> Commit c1385c1f0ba3 ("ACPI: processor: Simplify initial onlining to use
>>> same path for cold and hotplug") removes probe() of acpi_processor_driver
>>> and makes acpi_cppc_processor_probe() only being called the first time CPU
>>> goes online. This means that CPUs that haven't yet gone online will not
>>> have pre-parsed _CPC objects and causes cppc_cpufreq driver register fail.
>>>
>>> Add acpi_processor_start() back as the probe() callback of
>>> acpi_processor_driver and call acpi_cppc_processor_probe() in it to make
>>> sure all _CPC tables will be parsed when acpi_processor_driver registered.
>>>
>>> Fixes: c1385c1f0ba3 ("ACPI: processor: Simplify initial onlining to use same path for cold and hotplug")
>>> Signed-off-by: Lifeng Zheng <zhenglifeng1@huawei.com>
>>> ---
>>>    drivers/acpi/processor_driver.c | 30 ++++++++++++++++++++++++++----
>>>    1 file changed, 26 insertions(+), 4 deletions(-)
>>>
>>> diff --git a/drivers/acpi/processor_driver.c b/drivers/acpi/processor_driver.c
>>> index 65e779be64ff..c8b4daf580b0 100644
>>> --- a/drivers/acpi/processor_driver.c
>>> +++ b/drivers/acpi/processor_driver.c
>>> @@ -33,6 +33,7 @@ MODULE_AUTHOR("Paul Diefenbaugh");
>>>    MODULE_DESCRIPTION("ACPI Processor Driver");
>>>    MODULE_LICENSE("GPL");
>>>
>>> +static int acpi_processor_start(struct device *dev);
>>>    static int acpi_processor_stop(struct device *dev);
>>>
>>>    static const struct acpi_device_id processor_device_ids[] = {
>>> @@ -46,6 +47,7 @@ static struct device_driver acpi_processor_driver = {
>>>        .name = "processor",
>>>        .bus = &cpu_subsys,
>>>        .acpi_match_table = processor_device_ids,
>>> +     .probe = acpi_processor_start,
>>>        .remove = acpi_processor_stop,
>>>    };
>>>
>>> @@ -162,10 +164,6 @@ static int __acpi_processor_start(struct acpi_device *device)
>>>        if (!pr)
>>>                return -ENODEV;
>>>
>>> -     result = acpi_cppc_processor_probe(pr);
>>> -     if (result && !IS_ENABLED(CONFIG_ACPI_CPU_FREQ_PSS))
>>> -             dev_dbg(&device->dev, "CPPC data invalid or not present\n");
>>> -
>>>        if (!cpuidle_get_driver() || cpuidle_get_driver() == &acpi_idle_driver)
>>>                acpi_processor_power_init(pr);
>>>
>>> @@ -192,6 +190,30 @@ static int __acpi_processor_start(struct acpi_device *device)
>>>        return result;
>>>    }
>>>
>>> +static int acpi_processor_start(struct device *dev)
>>> +{
>>> +     struct acpi_device *device = ACPI_COMPANION(dev);
>>> +     struct acpi_processor *pr;
>>> +     int result;
>>> +
>>> +     if (!device)
>>> +             return -ENODEV;
>>> +
>>> +     pr = acpi_driver_data(device);
>>> +     if (!pr)
>>> +             return -ENODEV;
>>> +
>>> +     /* Protect against concurrent CPU hotplug operations */
>>> +     cpu_hotplug_disable();
>>> +     result = acpi_cppc_processor_probe(pr);
>>> +     cpu_hotplug_enable();
>>> +
>>> +     if (result && !IS_ENABLED(CONFIG_ACPI_CPU_FREQ_PSS))
>>> +             dev_dbg(&device->dev, "CPPC data invalid or not present\n");
>>> +
>>> +     return 0;
>>> +}
>>> +
>>>    static int acpi_processor_stop(struct device *dev)
>>>    {
>>>        struct acpi_device *device = ACPI_COMPANION(dev);
>> I reproduced the issue described by this patch on the latest kernel at
>> commit 45c13f3f9e3bb15f.
>>
>> On my system, CPU0 and CPU1 belong to the same software-coordinated
>> frequency domain. After booting with maxcpus=1, CPU1 is present but
>> offline, and its CPC descriptor is not parsed.
>>
>> Consequently, acpi_get_psd_map() skips CPU1 and constructs an
>> incomplete shared_cpu_map containing only CPU0.
>>
>> When CPU1 is subsequently brought online:
>>
>> echo 1 > /sys/devices/system/cpu/cpu1/online
>>
>> the cpufreq core creates an overlapping policy and attempts to create
>> the existing cpu0/cpufreq symbolic link again, resulting in the
>> following warnings:
>> ...
>> sysfs_warn_dup
>> sysfs_do_create_link_sd
>> sysfs_create_link
>> add_cpu_dev_symlink
>> cpufreq_policy_online
>> cpufreq_online
>> cpuhp_cpufreq_online
>> ...
>> processor cpu0: cpufreq symlink creation failed
>>
>> freq_qos_add_request() called for active request
>> WARNING: kernel/power/qos.c:658 at freq_qos_add_request
>>
>> The affected CPU masks are also inconsistent:
>>
>> $ cat /sys/devices/system/cpu/cpu0/cpufreq/affected_cpus
>> 0
>>
>> $ cat /sys/devices/system/cpu/cpu1/cpufreq/affected_cpus
>> 0 1
>>
>> After applying this patch on top of commit 45c13f3f9e3bb15f, the CPC
>> descriptors are parsed before the CPUs are brought online. The
>> shared_cpu_map is constructed correctly, and CPU1 can be brought
>> online without triggering the duplicate sysfs link or active QoS
>> request warnings.
>>
>> This patch fixes the issue in my testing. so，
>>
>> Tested-by: Pengjie Zhang <zhangpengjie2@huawei.com>
>> Reviewed-by: Pengjie Zhang <zhangpengjie2@huawei.com>
> Thanks for this information!
>
> I'll consider queuing up the patch as a fix for 7.3-rc next week.
I noticed that this patch has not made it into mainline or your
linux-next branch yet.

The issue I reported in August still appears to be present in
the current code. CPUs that have never been online are skipped
by acpi_get_psd_map(), which can lead to overlapping cpufreq
policies when they are brought online later.

Is there anything still blocking this patch?
