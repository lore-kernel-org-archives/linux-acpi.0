Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.165.32
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798526213;
	b=EGEJPw9HlQITUliTJXN48iPbmZAjNtPbt/shWKWpseEffAwLB03vNGnv0VvozbhBBW5+
	 HJ4uyFwhqvgM+TR22oBqBW27MfsI1KldGr1YlcE6HrtT5Tmzo2lXLOBngYD4xmIkczBU9
	 0nf7q72lLwWMCwiscJ7jxI8NxoYgoOhBqyh6WIYXHboGExkaLNyQMhsi03NgmKjsCCa+s
	 pEBup4wgTLB2zywq7W9lttkCztlkCiHanyqLwLtJtIOq4BFyBgv1BXAovjAHPsek6ZvoV
	 /mur1QFQ/WnUGVN8AF1J5Viw+zsC6sYbbA3mW8c25+CjlmGb3KsO+KQRgj+tPXYayKQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798526213;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:From:
	 To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding:X-Proofpoint-Reinject:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info;
	bh=ofazIyUI+h6YZNiY5aNTToXSa8FEcOkY8E/rn6YUb/E=;
	b=c3mC4xfulkmYcedjcCHevVHZXGdhWb32Zrag/c/QuQtq2XcaBzC0YbGi6bCDJyOi26LF
	 npfWaevj7pJaFGCJ40tQ4qtI9LL6IrHnA2iEsRdL4lrMvLi7aKOPMZC2jvjMXWtCwjtx4
	 RNLDF9OrFGdwas6bSbIVZADdanX66pfV9E7vyI6wNtMuRsV/JnmZhYCdienmbyFlyOSYQ
	 X17kjKhmoHAW1BJ7kyKiMX9vShjr6s8wGHsZ8prFTHzBNu9jQpPJe1b/eTTwToGxbVpaI
	 +7Z6+GsAPnGpoDp15xQCpRKYYJeqVxZG9I4aTSxwwc1ExgoYuig5yQCkPd9UDU5f7Lw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oracle.com;
	spf=pass smtp.mailfrom=oracle.com;
	dkim=pass header.d=oracle.com header.i=@oracle.com header.a=rsa-sha256 header.s=corp-2026-11-19 header.b=nGHBV6Ug;
	arc=none smtp.remote-ip=205.220.165.32
Received: from mx0a-00069f02.pphosted.com (mx0a-00069f02.pphosted.com [205.220.165.32])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 91301606A330;
	Tue, 29 Dec 2026 06:36:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 91301606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=oracle.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oracle.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=oracle.com header.i=@oracle.com header.a=rsa-sha256 header.s=corp-2026-11-19 header.b=nGHBV6Ug
Received: from pps.filterd (m0246627.ppops.net [127.0.0.1])
	by mx0b-00069f02.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BT0xmDa3005458;
	Tue, 29 Dec 2026 06:36:09 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com; h=cc
	:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=corp-2026-11-19; bh=ofazI
	yUI+h6YZNiY5aNTToXSa8FEcOkY8E/rn6YUb/E=; b=nGHBV6UgmUB8iLYCUT42R
	sNH+nN7/pnE07a+osI3O47xrq3Hfc25Ex+KjFvfeOyLziNTKNwfCAzdvlRup1aqx
	xkPy1GetZTgUhggjjFce1oL9I488XbixnE8RUCJmOcn76A8ExaOkqqS5/pHl6UNk
	o2yRDBsnBkVxYgQHyqs99TNAleZxdAUTEUUUPm0+P/ejAj0O1ldVMBdyz4i8cPRy
	dAsyARZjUNiHpbPssPuMcIci2p2C8OhLtLkSTApzkmcXCqKdDIBPks0gy7fyLxAB
	Kfufd+BoldUM9EaC7r2hMHYxs5uhgrVTxygMeUkyHHKxGHBktsIb+USmTPu+IFX5
	g==
Received: from iadpaimrmta01.imrmtpd1.prodappiadaev1.oraclevcn.com (iadpaimrmta01.appoci.oracle.com [130.35.100.223])
	by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 4jt45y2b6m-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NO);
	Tue, 29 Dec 2026 06:36:09 +0000 (GMT)
Received: from pps.filterd (iadpaimrmta01.imrmtpd1.prodappiadaev1.oraclevcn.com [127.0.0.1])
	by iadpaimrmta01.imrmtpd1.prodappiadaev1.oraclevcn.com (8.18.1.11/8.18.1.11) with ESMTP id 6BT3nJnR4114627;
	Tue, 29 Dec 2026 06:36:08 GMT
Received: from pssatapa-ol8-test.osdevelopmeniad.oraclevcn.com (pssatapa-ol8-test.allregionaliads.osdevelopmeniad.oraclevcn.com [100.100.253.175])
	by iadpaimrmta01.imrmtpd1.prodappiadaev1.oraclevcn.com (PPS) with ESMTP id 4jv382csus-4;
	Tue, 29 Dec 2026 06:36:07 +0000 (GMT)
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
Subject: [PATCH 3/4] ACPI: dock: Reserve memory before undocking
Date: Tue, 29 Dec 2026 06:36:04 +0000
Message-ID: <20261229063605.3697802-4-partha.satapathy@oracle.com>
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
X-Authority-Analysis: v=2.4 cv=O7asLx9W c=1 sm=1 tr=0 ts=6b3354d9 b=1 cx=c_pps
 a=zPCbziy225d3KhSqZt3L1A==:117 a=zPCbziy225d3KhSqZt3L1A==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=jiCTI4zE5U7BLdzWsZGv:22
 a=RD47p0oAkeU5bO7t-o6f:22 a=yPCof4ZbAAAA:8 a=zAitfqRGh-EE0hsLOMMA:9
 a=5yU3S35YU4bGjq-dph-N:22 a=Bho9c0fBagfJEIQBS7DQ:22 cc=ntf awl=host:12035
X-Proofpoint-ORIG-GUID: ODJQL1stcmfGs3d6PsvcTw0NLFCBMBJ5
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI5MDAyNiBTYWx0ZWRfX963U1dvue/cs
 6YbZjuaYIA1jHQxhL8EKr74TtD44sbh+TsStAs95Mg1vj+7UdtqWATwxG4jiXOnb1+Z8ZvFYfq8
 6hiTpuFjJr2C8CYGRC4vDK/urzhbcFsI5rtspfrrscogP82JiAw8fSYieDf6ucLUhYmxGQlvl3h
 7LRf9uaIK5yyF9LGIclNBBw4AXbuD9rDHSZTXpsDcM4MJcs3vwgSVNEy+mbi6uhTvNOaYGZajU9
 kOlYXC6JCzkk/4vnKX0LNp8TXUthFRq/zCeqtWWndC9kCp5Qvwdx+Av014VV7OrlBRfbbd/iSkN
 XuMOUs1c4MKmHycpi9ieR3Q9VhyAGwTmpiyGX2r1ndKPyMKGyG82+529/wUiCjKtS0k8SbwL21C
 ngiE2Syq78p+RJahYrkVwx1U3wsjsEh8wWMYeEbeNabomF5OFePYd1tPgUgSXcx7ppy5IuV1c+f
 qZQcxqrIwl13l0jMOhCeKktl9bFDmvEJ79tI7yA8=
X-Proofpoint-GUID: ODJQL1stcmfGs3d6PsvcTw0NLFCBMBJ5
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI5MDAyNiBTYWx0ZWRfX8og5A2023iL/
 IWhiJyq6ifGeiHIlMihSq2OIs00pvakCI/eIoe0EcFRMGdxlmXP07QyGjEUusYr/N0oi20IUBsF
 qu+BQvODMJm9VBnHC3RPmwFgALWy3QVMwURWslAf13urmAWeItbm

From: Partha Sarathi Satapathy <partha.satapathy@oracle.com>

The dock undock sysfs path directly calls acpi_bus_trim().  A dependent
ACPI memory device can consequently reach __remove_memory() without the
device-hotplug serialization used by memory state changes.

Reserve all offline ACPI memory blocks in dock-dependent subtrees before
issuing removal callbacks.  This prevents memory onlining from racing
removal, while avoiding device_hotplug_lock across arbitrary driver
teardown.  Keep acpi_scan_lock held throughout to prevent a dock lifecycle
gap.  Clear the undocking state if eject processing fails.

Signed-off-by: Partha Sarathi Satapathy <partha.satapathy@oracle.com>
---
 drivers/acpi/dock.c | 49 +++++++++++++++++++++++++++++++++++++++------
 1 file changed, 43 insertions(+), 6 deletions(-)

diff --git a/drivers/acpi/dock.c b/drivers/acpi/dock.c
index 34affbda295e..c257d04e5b55 100644
--- a/drivers/acpi/dock.c
+++ b/drivers/acpi/dock.c
@@ -207,9 +207,29 @@ static int dock_present(struct dock_station *ds)
  * hot_remove_dock_devices - Remove dock station devices.
  * @ds: Dock station.
  */
-static void hot_remove_dock_devices(struct dock_station *ds)
+static int hot_remove_dock_devices(struct dock_station *ds)
 {
 	struct dock_dependent_device *dd;
+	int ret;
+
+	list_for_each_entry_reverse(dd, &ds->dependent_devices, list) {
+		if (!acpi_scan_is_offline(dd->adev, true)) {
+			dev_warn(&ds->dock_device->dev,
+				 "Dependent device %s is still online\n",
+				 dev_name(&dd->adev->dev));
+			return -EBUSY;
+		}
+	}
+
+	/*
+	 * Prevent memory blocks belonging to this dock from being onlined
+	 * while the dependent drivers are notified and removed below.
+	 */
+	list_for_each_entry_reverse(dd, &ds->dependent_devices, list) {
+		ret = acpi_memory_prepare_remove(dd->adev);
+		if (ret)
+			goto err_cancel;
+	}
 
 	/*
 	 * Walk the list in reverse order so that devices that have been added
@@ -222,6 +242,13 @@ static void hot_remove_dock_devices(struct dock_station *ds)
 
 	list_for_each_entry_reverse(dd, &ds->dependent_devices, list)
 		acpi_bus_trim(dd->adev);
+
+	return 0;
+
+err_cancel:
+	list_for_each_entry_reverse(dd, &ds->dependent_devices, list)
+		acpi_memory_cancel_remove(dd->adev);
+	return ret;
 }
 
 /**
@@ -374,8 +401,12 @@ static int dock_in_progress(struct dock_station *ds)
  */
 static int handle_eject_request(struct dock_station *ds, u32 event)
 {
-	if (dock_in_progress(ds))
-		return -EBUSY;
+	int ret;
+
+	if (dock_in_progress(ds)) {
+		ret = -EBUSY;
+		goto out;
+	}
 
 	/*
 	 * here we need to generate the undock
@@ -386,16 +417,22 @@ static int handle_eject_request(struct dock_station *ds, u32 event)
 	 */
 	dock_event(ds, event, UNDOCK_EVENT);
 
-	hot_remove_dock_devices(ds);
+	ret = hot_remove_dock_devices(ds);
+	if (ret)
+		goto out;
 	undock(ds);
 	acpi_evaluate_lck(ds->handle, 0);
 	acpi_evaluate_ej0(ds->handle);
 	if (dock_present(ds)) {
 		acpi_handle_err(ds->handle, "Unable to undock!\n");
-		return -EBUSY;
+		ret = -EBUSY;
+		goto out;
 	}
+	ret = 0;
+
+out:
 	complete_undock(ds);
-	return 0;
+	return ret;
 }
 
 /**
-- 
2.43.7

