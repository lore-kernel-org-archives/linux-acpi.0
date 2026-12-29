Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.165.32
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798526213;
	b=NxO1DBsGINu1zflbgBofIc35FYs+h1C6MJgZCajNYUcEABE7CxoRp34c45bY6cvvaf8f
	 j3exa+EcaBc4TZQLTB73Eff382nOsXDa1u6r8KQmjHDOdAcLmRkjAMMUL2mC6OxiJTcCf
	 cuKp/4axYLwdh2UYuj2d4NzmDbcjqhd65wQpMSoaCZ+r2LwDZE8LDcByaJaLIOO1+iCK+
	 SOapc2uWVMAf3B3cwMBHslXfS8dkNKykCJNk4x9ea2ZUvf1WbBrgbNlZ03MxM+OUic6ff
	 XSDoONr/Y9STojVwZolF6rk21WM+vG9KaWnV4QJW7ZeJIC+l5MMimDTfmt6KASC2oXw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798526213;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:From:
	 To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Reinject:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Info;
	bh=QZqQnCJpSkyn0wh6BXqA/ZdjcZpoyZD27j4i4nd+RNE=;
	b=rzpWQ0G3ifmm0gGkRUVXHhkKwZn4aGY4kAh8OMAVZc1CrTv+t9gW4ho1cqgSsi52taax
	 K3n/Z1dF3agCeVJUsLc7kAtvm22ynYulZBmrVEHaV55wEh6GY0h0QnN11m8DzF6t8WPJO
	 lhCz/qWdkPhsqcJhx4Cf28fUjmpC7BRNWUE9w6Jf6B4rEo0MROq9yfg2oMo+aAiaU65e9
	 NNcdUAaO0XNZdeHUk/+QirxnGiPCFH5R6TRrql9lj0muNYALcf1DpK+Z98Y5auVm65/kc
	 s4ipkEWAFT+bCJcHIkxGsWTqYyS01NyweE5xRdx216q+iWCFgqEMMTkxLCUdrZ3lf3Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oracle.com;
	spf=pass smtp.mailfrom=oracle.com;
	dkim=pass header.d=oracle.com header.i=@oracle.com header.a=rsa-sha256 header.s=corp-2026-11-19 header.b=2OYCDzqd;
	arc=none smtp.remote-ip=205.220.165.32
Received: from mx0a-00069f02.pphosted.com (mx0a-00069f02.pphosted.com [205.220.165.32])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6567C606A687;
	Tue, 29 Dec 2026 06:36:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6567C606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=oracle.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oracle.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=oracle.com header.i=@oracle.com header.a=rsa-sha256 header.s=corp-2026-11-19 header.b=2OYCDzqd
Received: from pps.filterd (m0246629.ppops.net [127.0.0.1])
	by mx0b-00069f02.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BT2DW0R1462954;
	Tue, 29 Dec 2026 06:36:07 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com; h=cc
	:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=corp-2026-11-19; bh=QZqQnCJpSkyn0wh6BXqA/ZdjcZpoy
	ZD27j4i4nd+RNE=; b=2OYCDzqdV4X8d42RWTkBKWSk0mXwtZdbE/lstgeqNQTdR
	POnNxQG9d5Ocv79V6p40i5578My3YTHbQUSnWEduudiEKCQCtaKzI7zLSo+3sLzP
	SB3NNo01P7/E59q2UB6GPrT15RpvYCjlCwGBPkIBgOr98XLKsmi6LMw4cuS37oQ0
	koN38KrmJwSqkI9mtHTOW51HMI980njV03xkenRW6KNtHSadq+OISKMb2TyEiIFE
	TNm9vdx0DZH86vuSe6HTCSFyu0vzb6xG/0IfjXcznHp5X5UgAoQLD3uwk3yEnUBW
	/6HUOApPq/Xfb9qTyxm9eyyaE5ife94bH405kiYmA==
Received: from iadpaimrmta01.imrmtpd1.prodappiadaev1.oraclevcn.com (iadpaimrmta01.appoci.oracle.com [130.35.100.223])
	by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 4jt5f7aa5j-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NO);
	Tue, 29 Dec 2026 06:36:06 +0000 (GMT)
Received: from pps.filterd (iadpaimrmta01.imrmtpd1.prodappiadaev1.oraclevcn.com [127.0.0.1])
	by iadpaimrmta01.imrmtpd1.prodappiadaev1.oraclevcn.com (8.18.1.11/8.18.1.11) with ESMTP id 6BT3nJsU4114654;
	Tue, 29 Dec 2026 06:36:06 GMT
Received: from pssatapa-ol8-test.osdevelopmeniad.oraclevcn.com (pssatapa-ol8-test.allregionaliads.osdevelopmeniad.oraclevcn.com [100.100.253.175])
	by iadpaimrmta01.imrmtpd1.prodappiadaev1.oraclevcn.com (PPS) with ESMTP id 4jv382csus-1;
	Tue, 29 Dec 2026 06:36:05 +0000 (GMT)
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
Subject: [PATCH 0/4] ACPI: prevent memory onlining during dock undock
Date: Tue, 29 Dec 2026 06:36:01 +0000
Message-ID: <20261229063605.3697802-1-partha.satapathy@oracle.com>
X-Mailer: git-send-email 2.43.7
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
 bulkscore=50 phishscore=0 mlxlogscore=999 lowpriorityscore=50 suspectscore=0
 malwarescore=0 adultscore=0 spamscore=0 classifier=spam adjust=0 reason=mlx
 scancount=1 engine=8.22.0-2612040000 definitions=main-2612290025
X-Proofpoint-ORIG-GUID: LPoezPsAD8ru1Jta0wmTMs6WMksA_GM0
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI5MDAyNiBTYWx0ZWRfX85u4vw/3ck7e
 cWyQK+13VKlM/wvUxkOuzpDzoj3JBomI+58V0QaFxbZpdYQteAhNlchGEYONSPkTjRh48CAXXl4
 e1EaZQ0Q+ppKiGWQ8whMzLpyAjVTSz+pjGLlFKRnUARyafhAxjQYPMLdmOOolTVJ/J+zdDXGvlW
 Pt/HXBAQv400goxg1wjSIFa7lk4kDCqD3MU6bz2OSrIec4CaAf1Xf7tW0l7NA6gIbms3/ALZI/F
 0pBmhpTc6U9KbE3QQeOErBXhBCjELIoyJXjdO2m7tYHwvEyN+VrYb+fyBt4Z5y2Ct3XYqGqGN0a
 8MbeaQuXNgR0o6Ws+IwmHFXu7VqOI4nGZ8lCfC3pS67EXaz5VsDgqEqZk+TOkeJlAJ173m/s/QP
 RwFTIoBlLBaThIQAeXGmh9MOvbG22wWXPbsyBVeiHvtAmHknqdhy8xuKSWPl1rcmHfnApXiWGXS
 +RbJtDvvo206NkNbeEXHl9D1uRrnJdogeN2uGZE0=
X-Proofpoint-GUID: LPoezPsAD8ru1Jta0wmTMs6WMksA_GM0
X-Authority-Analysis: v=2.4 cv=MKH1C8Zl c=1 sm=1 tr=0 ts=6b3354d7 b=1 cx=c_pps
 a=zPCbziy225d3KhSqZt3L1A==:117 a=zPCbziy225d3KhSqZt3L1A==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=jiCTI4zE5U7BLdzWsZGv:22
 a=EIcjfB9IiI4px24ztqRk:22 a=yPCof4ZbAAAA:8 a=l8MqAr6YThurxnnLxRUA:9
 a=5yU3S35YU4bGjq-dph-N:22 a=Bho9c0fBagfJEIQBS7DQ:22 cc=ntf awl=host:12035
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI5MDAyNiBTYWx0ZWRfX5i8m86lcNVFY
 24Opc+yrn3S/grgKuo8zMxJum3zsVgGa3jISTlCtILswngI088uTtONodCQx9KHB1zHpTvQdFyO
 QvfH4q+wVY/L0zqsmJlHbLGsNByaOLbLWAsUJ+U221thyJWPk7f2

From: Partha Sarathi Satapathy <partha.satapathy@oracle.com>

Hi,

This series fixes an ACPI dock-eject versus memory-onlining race.  A dock
may have an ACPI memory device as a dependent device through _EJD.  The
dock sysfs undock path directly calls acpi_bus_trim(), bypassing the
device_hotplug_lock taken by memory block online/offline operations.

Consequently, a write of "online" to memoryN/state can overlap the removal
of the same range by acpi_memory_device_remove() and __remove_memory().
The overlap corrupted the buddy allocator's per-CPU free-page list and
subsequently crashed in __list_del_entry_valid_or_report().  It can also
produce an ABBA deadlock: the online path holds the memory block device lock
while waiting for mem_hotplug_lock, while removal holds mem_hotplug_lock and
waits for the memory block device lock.

Patch 1 adds a per-memory-block removal reservation.  Patch 2 provides an
ACPI memory helper that reserves blocks only for a subtree that dock removal
will trim completely, with rollback for partial preparation.  Patch 3 calls
that helper before dock removal callbacks run.  The reservation rejects later
online or offline writes with -EBUSY.  The dock keeps acpi_scan_lock
throughout removal, but never holds device_hotplug_lock across arbitrary
driver teardown, so a dependent driver such as virtio-mem can call
remove_memory() safely.  Patch 4 adds a safe, opt-in test for the
online-memory rejection invariant.

The issue was reproduced on Oracle Linux UEK 5.15, 6.12, and a v6.19-rc8
test kernel using the disposable QEMU fixture below.

Reproducer
==========

This is a QEMU-only test.  Do not use the AML table, guest script, or
undock operation on physical hardware.

1. Build and inject a supplemental ACPI table
---------------------------------------------

The following ASL defines a dock (DCK0) and marks the QEMU memory device
MP00 as dock-dependent using _EJD:

  DefinitionBlock ("", "SSDT", 2, "TEST", "MEMDOCK", 0x00000001)
  {
      External (_SB_.MHPC.MP00, DeviceObj)
      Scope (\_SB)
      {
          Device (DCK0)
          {
              Name (_HID, EisaId ("PNP0C15"))
              Name (_UID, Zero)
              Name (PRES, One)
              Method (_STA, 0, Serialized)
              {
                  If (PRES) { Return (0x0F) }
                  Return (Zero)
              }
              Method (_DCK, 1, Serialized)
              {
                  PRES = Arg0
                  Return (One)
              }
              Method (_EJ0, 1, Serialized)
              {
                  PRES = Zero
              }
          }
      }
      Scope (\_SB.MHPC.MP00)
      {
          Name (_EJD, "\\_SB.DCK0")
      }
  }

Compile it with `iasl -tc dock.dsl`, then inject `dock.aml`:

  <qemu:commandline>
    <qemu:arg value='-acpitable'/>
    <qemu:arg value='file=/var/lib/libvirt/images/dock.aml'/>
  </qemu:commandline>

2. Use a 4 GiB base guest and attach a 128 GiB QEMU DIMM
---------------------------------------------------------

  <maxMemory slots='1' unit='KiB'>138412032</maxMemory>
  <memory unit='KiB'>4194304</memory>
  <currentMemory unit='KiB'>4194304</currentMemory>

Attach this live DIMM:

  <memory model='dimm'>
    <target>
      <size unit='KiB'>134217728</size>
      <node>0</node>
    </target>
    <alias name='dimm0'/>
    <address type='dimm' slot='0' base='0x180000000'/>
  </memory>

  virsh attach-device pssTestVm1 dimm.xml --live

QEMU exposes the DIMM as MP00 (PNP0C80:00).  On this setup it supplied
1024 memory blocks, memory48 through memory1071, with 128 MiB blocks.

3. Race the guest operations
----------------------------

Boot with `memhp_default_state=offline`.  The guest reproducer finds MP00's
physical_node* links, offlines all its blocks, then starts concurrently:

  # Child 1
  printf 'online\n' > /sys/devices/system/memory/memory48/state

  # Child 2
  printf '1\n' > /sys/devices/platform/dock.0/undock

In the test guest:

  ./guest-dock-race.sh prepare
  ./guest-dock-race.sh race

Before the fix, the resulting crash was typically detected later by an
allocator user:

  __list_del_entry_valid_or_report
  __rmqueue_pcplist
  rmqueue_pcplist
  get_page_from_freelist
  __alloc_pages_noprof

The concurrent eject path was:

  undock_store
  handle_eject_request
  hot_remove_dock_devices
  acpi_scan_prepare_remove
  acpi_bus_trim
  acpi_scan_check_and_detach
  memory_device_handler.detach (acpi_memory_device_remove)
  __remove_memory

Testing
=======

* Reproduced allocator-list corruption before the fix with the QEMU/AML
  fixture above.
* After patch 3, memory blocks are reserved before removal callbacks.  If
  onlining wins, reservation fails and undock returns -EBUSY; otherwise,
  onlining is rejected until removal completes.
* Patch 4 uses KTAP output, runs from a separate output directory, and has a
  standalone-install path for the helper and fixture document.
* Patch 4 requires hotremove before onlining offline memory with
  online_movable, waits past dock_in_progress()'s cooldown, verifies EBUSY,
  restores the original block state, and captures diagnostics in memory.
* Fixture/setup skips exit with KSFT_SKIP so the outer kselftest runner
  reports a skip rather than a pass.
* `git diff --check` reports no errors.
* `scripts/checkpatch.pl --no-tree` reports no warnings or errors for patch 1.
* `bash -n tools/testing/selftests/memory-hotplug/acpi-dock-memory-hotplug.sh`
  passes.  The new selftest must be run only with the described QEMU fixture.

Partha Sarathi Satapathy (4):
  drivers/base: memory: Guard state changes during removal
  ACPI: memhotplug: Prepare blocks for dock removal
  ACPI: dock: Reserve memory before undocking
  selftests: memory-hotplug: Add ACPI dock undock test

 drivers/acpi/acpi_memhotplug.c                 | 140 +++++++++++++++
 drivers/acpi/dock.c                            |  49 +++++-
 drivers/acpi/internal.h                        |   2 +
 drivers/base/memory.c                          |  70 +++++++-
 include/linux/memory.h                         |   9 +
 .../testing/selftests/memory-hotplug/Makefile  |  16 +-
 .../memory-hotplug/acpi-dock-memory-hotplug.md | 107 ++++++++++++
 .../memory-hotplug/acpi-dock-memory-hotplug.sh | 203 ++++++++++++++++++++++
 8 files changed, 587 insertions(+), 9 deletions(-)
 create mode 100644 tools/testing/selftests/memory-hotplug/acpi-dock-memory-hotplug.md
 create mode 100755 tools/testing/selftests/memory-hotplug/acpi-dock-memory-hotplug.sh

-- 
2.43.7

