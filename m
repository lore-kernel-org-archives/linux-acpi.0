Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.165.32
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798526224;
	b=1zmcPTNR6KoyJw17JL1xsRZ5BM8uapwG46QVoQV6hly/JXRa8Vu9VMh3nncRYsGyQOJn
	 Tj6HEwGHRUMfCuz9kCMVGaTLl17hATROYUHJL6dI1bLMK8NtcemCP6oE5r/LJcwR78Gnv
	 6UBTrl8eA64R7YJU2xe8hfGVwDRZdfYGMzKH2d5pyzychOBFHUrjb5Zse+W1IBG85VYhj
	 ecJ1Jv+YxbGKjLI18Zm7cYMj6URMfvxnlWiOmMU1bkwfTy6Ly6UsSt7KLZ0/zrMG3ecU5
	 lktQlNlF+cx+5NHMFDGe5BWNA+xbzeprguwoCQ1nUUjOAqTyRvlLhgyna5rN8AaBM9Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798526224;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:From:
	 To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding:X-Proofpoint-Reinject:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Info;
	bh=aT4pQcN3ti7Ips4YWGYMCithRgTMM2dnVQfb7h9n58k=;
	b=Ta7UQf6QxPfV6QLLXnWHTFlVxO/8joXVV3utmfELYvHJvHb9yegpEMh22r0PJOzp5lq0
	 6HB++3oWSINGoX9nOL4g5EQ8LTzcdBpxRuRngu9BeQtN1xY0UbxYheGbTTgJ/DXfGSrG2
	 SPAXUiCFNmGkWUKEAE7i0uXQ34N0eIl1pDVq/av6DRQ1gKwIH+ViN1zhAEECLSGjOQJrS
	 mFqFDIr46ggO6zhZUC0wj4z2w5BnsjTolLxXKyJ1Ar7jgO7b8gXJIzlsgRUOaqWyjzyAE
	 UZgDVUqYykbXbjAZs9EP1Kmdic6AiBJESef+GsSBjWg40NYSVR7f4qq8aJjA9JrtPXQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oracle.com;
	spf=pass smtp.mailfrom=oracle.com;
	dkim=pass header.d=oracle.com header.i=@oracle.com header.a=rsa-sha256 header.s=corp-2026-11-19 header.b=sAbqCARK;
	arc=none smtp.remote-ip=205.220.165.32
Received: from mx0a-00069f02.pphosted.com (mx0a-00069f02.pphosted.com [205.220.165.32])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 82FD3606A31F;
	Tue, 29 Dec 2026 06:37:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 82FD3606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=oracle.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oracle.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=oracle.com header.i=@oracle.com header.a=rsa-sha256 header.s=corp-2026-11-19 header.b=sAbqCARK
Received: from pps.filterd (m0246629.ppops.net [127.0.0.1])
	by mx0b-00069f02.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BT2DW0T1462954;
	Tue, 29 Dec 2026 06:36:08 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com; h=cc
	:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=corp-2026-11-19; bh=aT4pQ
	cN3ti7Ips4YWGYMCithRgTMM2dnVQfb7h9n58k=; b=sAbqCARK2Tmr3p6rEh1WB
	9aqbaW1yvYlOZJQJpRDQGPD45EdCIVPfg9HGwnOmQmMyQoiG0qjdxzvl21g8Y5d/
	Jl8Kqa3CaFPaVdnHAeyk4vspJpoWaKltL0UPDV2QduIWTRS0BGL0YMwk+n3KKURJ
	2LMyMYUAvKAHdhv6VjyRGr2jtOvAojX6HLaO+/yY+Q0+VPmCgVvQFvYoLLMp0aA1
	QOsPEGP1MmVRzOaO9gAnW5yE81oSl+BOuLXefTo4OqfoV8VJa3hbvc90HFDDB0pg
	q85JhsRMjwekQJBn8t7ENocAq14MXhVBOMkh2ZS/50XJw9AHu2GbkysnPXvBp0pU
	g==
Received: from iadpaimrmta01.imrmtpd1.prodappiadaev1.oraclevcn.com (iadpaimrmta01.appoci.oracle.com [130.35.100.223])
	by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 4jt5f7aa5n-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NO);
	Tue, 29 Dec 2026 06:36:08 +0000 (GMT)
Received: from pps.filterd (iadpaimrmta01.imrmtpd1.prodappiadaev1.oraclevcn.com [127.0.0.1])
	by iadpaimrmta01.imrmtpd1.prodappiadaev1.oraclevcn.com (8.18.1.11/8.18.1.11) with ESMTP id 6BT3nJZM4114641;
	Tue, 29 Dec 2026 06:36:07 GMT
Received: from pssatapa-ol8-test.osdevelopmeniad.oraclevcn.com (pssatapa-ol8-test.allregionaliads.osdevelopmeniad.oraclevcn.com [100.100.253.175])
	by iadpaimrmta01.imrmtpd1.prodappiadaev1.oraclevcn.com (PPS) with ESMTP id 4jv382csus-3;
	Tue, 29 Dec 2026 06:36:06 +0000 (GMT)
From: Partha Satapathy <partha.satapathy@oracle.com>
To: Partha Sarathi Satapathy <partha.satapathy@oracle.com>,
        "Rafael J . Wysocki" <rafael@kernel.org>,
        David Hildenbrand <david@kernel.org>, Shuah Khan <shuah@kernel.org>
Cc: Len Brown <lenb@kernel.org>, Oscar Salvador <osalvador@suse.de>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        Andrew Morton <akpm@linux-foundation.org>,
        Lorenzo Stoakes <ljs@kernel.org>,
        "Liam R . Howlett" <liam@infradead.org>,
        Vlastimil Babka <vbabka@suse.cz>, Mike Rapoport <rppt@kernel.org>,
        Suren Baghdasaryan <surenb@google.com>, Michal Hocko <mhocko@suse.com>,
        linux-acpi@vger.kernel.org, linux-mm@kvack.org,
        linux-kselftest@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: [PATCH 2/4] ACPI: memhotplug: Prepare blocks for dock removal
Date: Tue, 29 Dec 2026 06:36:03 +0000
Message-ID: <20261229063605.3697802-3-partha.satapathy@oracle.com>
X-Mailer: git-send-email 2.43.7
In-Reply-To: <20261229063605.3697802-1-partha.satapathy@oracle.com>
References: <20261229063605.3697802-1-partha.satapathy@oracle.com>
X-Mailing-List: linux-acpi@vger.kernel.org
List-Id: <linux-acpi.vger.kernel.org>
List-Post: <mailto:linux-acpi@vger.kernel.org>
List-Help: <mailto:linux-acpi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-acpi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-acpi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-acpi+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-29_01,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 mlxscore=0
 bulkscore=0 phishscore=0 mlxlogscore=999 lowpriorityscore=0 suspectscore=0
 malwarescore=0 adultscore=0 spamscore=0 classifier=spam adjust=0 reason=mlx
 scancount=1 engine=8.22.0-2612040000 definitions=main-2612290025
X-Proofpoint-ORIG-GUID: 0uP_k3fYUQOAIQkNm6CTpazQozd5ibfS
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI5MDAyNiBTYWx0ZWRfX2KgkO/TJT2tH
 aBUiuGdRdyukzuU8SpNgnW/c/PJLAfhB9A6rkS3L9RexuuPEdTsSUk3ky1G9pZy7D2aktmYK2pC
 O+8jtMAD+PEZ96ehzUFRiwustOTS+uRbrJoW5r6SVTnNOz6BLP0CjqXD3NSxHby5eRPh7TbzvlR
 FFv5XgvctePavexB+j78RQjaakDQ32EuB7kP1EHbSAetSwbrby4KCPbqNNzMHJAtBs97+TpFCCc
 7sWse0ivEYq4FFrDRx7xqZt2DAVC7WijJbDST7/nz1KyZjB5Acc58x6EC2oQWekyJNI2f80zWNG
 dNwIHMvS7T7gDPj0LJB3sGhcWrcQ14c+nbUZW6X1M7LD/NABVxFVcgaUrzu22ftv+DLpxvJib6C
 Qm0cn5f/EGgBbsXojgUwl5fKJgO//KWm1ybSamI9H0rXwHOJdHQ+mLAoYdIIWJQM1ycJOCAvBVH
 h7M2oy31qsrUrWo4IULUXxq7oPVX75ZL4BwyO5K4=
X-Proofpoint-GUID: 0uP_k3fYUQOAIQkNm6CTpazQozd5ibfS
X-Authority-Analysis: v=2.4 cv=MKH1C8Zl c=1 sm=1 tr=0 ts=6b3354d8 b=1 cx=c_pps
 a=zPCbziy225d3KhSqZt3L1A==:117 a=zPCbziy225d3KhSqZt3L1A==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=jiCTI4zE5U7BLdzWsZGv:22
 a=EIcjfB9IiI4px24ztqRk:22 a=yPCof4ZbAAAA:8 a=1fdGjD3a7E3---wOf5AA:9
 a=5yU3S35YU4bGjq-dph-N:22 a=Bho9c0fBagfJEIQBS7DQ:22 cc=ntf awl=host:12035
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI5MDAyNiBTYWx0ZWRfX2C9XRaxXA/9J
 7wHQ1NFItTq40SBIQB0oCNh4Y/DNA5ayIRnifi34AEsTb5FW1ZSkbWRlK+Vk454PKyJk9OEAYhD
 6IoQeWGyrVf8zPslwURmn6O5/F3Xz5atk19QvnOSKnbt3HntjP1N

From: Partha Sarathi Satapathy <partha.satapathy@oracle.com>

Dock removal can detach an ACPI memory device and call
__remove_memory().  Prepare each offline memory block covered by an
enabled ACPI memory resource in the dock subtree before removal callbacks
run, so that a concurrent state change cannot online it.

Use the device physical-node list only to find the bound memory blocks.
Skip non-memory companions and blocks outside the currently enabled
resource records.  Roll back partial preparation on failure.  Only use
this preparation for a subtree that dock removal will trim completely;
ordinary ACPI memory eject continues to use its existing automatic
offlining path.

Signed-off-by: Partha Sarathi Satapathy <partha.satapathy@oracle.com>
---
 drivers/acpi/acpi_memhotplug.c | 140 +++++++++++++++++++++++++++++++++
 drivers/acpi/internal.h        |   2 +
 2 files changed, 142 insertions(+)

diff --git a/drivers/acpi/acpi_memhotplug.c b/drivers/acpi/acpi_memhotplug.c
index d0c1a71007d0..aad0da76a7de 100644
--- a/drivers/acpi/acpi_memhotplug.c
+++ b/drivers/acpi/acpi_memhotplug.c
@@ -55,6 +55,7 @@ struct acpi_memory_device {
 	struct acpi_device *device;
 	struct list_head res_list;
 	int mgid;
+	bool removing;
 };
 
 static acpi_status
@@ -167,6 +168,136 @@ static void acpi_unbind_memory_blocks(struct acpi_memory_info *info)
 			   acpi_unbind_memblk);
 }
 
+static bool acpi_memory_block_is_enabled(struct acpi_memory_device *mem_device,
+					 struct memory_block *mem)
+{
+	struct acpi_memory_info *info;
+	u64 start, end;
+
+	start = PFN_PHYS(section_nr_to_pfn(mem->start_section_nr));
+	end = start + memory_block_size_bytes();
+	list_for_each_entry(info, &mem_device->res_list, list)
+		if (info->enabled && start < info->start_addr + info->length &&
+		    end > info->start_addr)
+			return true;
+
+	return false;
+}
+
+static int acpi_memory_prepare_remove_blocks(struct acpi_memory_device *mem_device)
+{
+	struct acpi_device *device = mem_device->device;
+	struct acpi_device_physical_node *pn, *prepared;
+	struct memory_block *mem;
+	int ret = 0;
+
+	mutex_lock(&device->physical_node_lock);
+	list_for_each_entry(pn, &device->physical_node_list, node) {
+		if (!memory_block_is_device(pn->dev))
+			continue;
+
+		mem = to_memory_block(pn->dev);
+		if (!acpi_memory_block_is_enabled(mem_device, mem))
+			continue;
+
+		ret = memory_block_prepare_remove(pn->dev);
+		if (ret)
+			goto err_cancel;
+	}
+	mem_device->removing = true;
+	mutex_unlock(&device->physical_node_lock);
+
+	return 0;
+
+err_cancel:
+	list_for_each_entry(prepared, &device->physical_node_list, node) {
+		if (prepared == pn)
+			break;
+		if (!memory_block_is_device(prepared->dev))
+			continue;
+
+		mem = to_memory_block(prepared->dev);
+		if (!acpi_memory_block_is_enabled(mem_device, mem))
+			continue;
+
+		memory_block_cancel_remove(prepared->dev);
+	}
+	mutex_unlock(&device->physical_node_lock);
+	return ret;
+}
+
+static int acpi_memory_prepare_remove_child(struct acpi_device *device, void *not_used)
+{
+	return acpi_memory_prepare_remove(device);
+}
+
+/*
+ * Reserve ACPI memory in a subtree that will be removed in full.
+ * Must be called under acpi_scan_lock.
+ */
+int acpi_memory_prepare_remove(struct acpi_device *device)
+{
+	struct acpi_memory_device *mem_device = acpi_driver_data(device);
+	int ret;
+
+	ret = acpi_dev_for_each_child_reverse(device, acpi_memory_prepare_remove_child, NULL);
+	if (ret) {
+		acpi_memory_cancel_remove(device);
+		return ret;
+	}
+
+	if (device->handler != &memory_device_handler)
+		return 0;
+
+	if (!IS_ENABLED(CONFIG_MEMORY_HOTREMOVE))
+		return -EOPNOTSUPP;
+
+	if (!mem_device || mem_device->removing)
+		return 0;
+
+	ret = acpi_memory_prepare_remove_blocks(mem_device);
+	if (ret)
+		acpi_memory_cancel_remove(device);
+	return ret;
+}
+
+static int acpi_memory_cancel_remove_child(struct acpi_device *device, void *not_used)
+{
+	acpi_memory_cancel_remove(device);
+	return 0;
+}
+
+/* Must be called under acpi_scan_lock after acpi_memory_prepare_remove(). */
+void acpi_memory_cancel_remove(struct acpi_device *device)
+{
+	struct acpi_memory_device *mem_device = acpi_driver_data(device);
+	struct acpi_device_physical_node *pn;
+	struct memory_block *mem;
+
+	acpi_dev_for_each_child_reverse(device, acpi_memory_cancel_remove_child, NULL);
+
+	if (device->handler != &memory_device_handler)
+		return;
+
+	if (!mem_device || !mem_device->removing)
+		return;
+
+	mutex_lock(&device->physical_node_lock);
+	list_for_each_entry(pn, &device->physical_node_list, node) {
+		if (!memory_block_is_device(pn->dev))
+			continue;
+
+		mem = to_memory_block(pn->dev);
+		if (!acpi_memory_block_is_enabled(mem_device, mem))
+			continue;
+
+		memory_block_cancel_remove(pn->dev);
+	}
+	mutex_unlock(&device->physical_node_lock);
+
+	mem_device->removing = false;
+}
+
 static int acpi_memory_enable_device(struct acpi_memory_device *mem_device)
 {
 	acpi_handle handle = mem_device->device->handle;
@@ -368,4 +499,13 @@ void __init acpi_memory_hotplug_init(void)
 	acpi_scan_add_handler(&memory_device_handler);
 }
 
+int acpi_memory_prepare_remove(struct acpi_device *device)
+{
+	return 0;
+}
+
+void acpi_memory_cancel_remove(struct acpi_device *device)
+{
+}
+
 #endif /* CONFIG_ACPI_HOTPLUG_MEMORY */
diff --git a/drivers/acpi/internal.h b/drivers/acpi/internal.h
index 40f875b265a9..6eb2411b3d25 100644
--- a/drivers/acpi/internal.h
+++ b/drivers/acpi/internal.h
@@ -81,6 +81,8 @@ acpi_status acpi_hotplug_schedule(struct acpi_device *adev, u32 src);
 bool acpi_queue_hotplug_work(struct work_struct *work);
 void acpi_device_hotplug(struct acpi_device *adev, u32 src);
 bool acpi_scan_is_offline(struct acpi_device *adev, bool uevent);
+int acpi_memory_prepare_remove(struct acpi_device *adev);
+void acpi_memory_cancel_remove(struct acpi_device *adev);
 
 acpi_status acpi_sysfs_table_handler(u32 event, void *table, void *context);
 void acpi_scan_table_notify(void);
-- 
2.43.7

