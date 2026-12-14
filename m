Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797258678;
	b=4ybjurcon2ECXpzuVxbUU3cRFJCcP5JC2t8q+HficDipLky4gxWVmlekhYNxt9KZE82g
	 fYaXowvitRkPJH5tMFHGekBMqZCPmMeZiOdmy1RsrgJnHaY6FHxHhG5RFFhaWHZWHNb3N
	 AKa0FjmulNm68xZ/gKOCbWklhlDb18NtJWyI2W40hksKU0bNapJrv5mZpv+iPyF6b/Mg3
	 2sMvLRgwQ2UlJd6buCcZg0FIeyYCbcy56/1kfcTAmuBsbKIS7JxA5PGCbgJIFl51nQvAn
	 G5SVnKNEN8tN+3aKSajGy4Tp2JOyD71053mAbEPBYonTiF/6GSR5CIijS7xi9+5R5vw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797258678;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 Organization:MIME-Version:Content-Transfer-Encoding:Content-Type;
	bh=tmz4Xq0Zxe2ftQDwxivy8ElyOT5skWBI5UmVyftW/TM=;
	b=eLK2Sy1llNXRrcXSZk1dAkwBLjk8S4GFxFEBbC66CVzoC7C+mJZ58C2qSuU9nrOQ+Z6M
	 v5rRDZSWs6hi2WYHVNGn7IL4ba1ARAhbu2DNAn46KyknZBvqP5/84zD2hPoZ1+lHgw/xr
	 keY89TTcGoMIpr+81XojVGH+d0oE3hiAzcxWYKnBmPo+lxfYLSJVQCefnCFzrkpQfbofT
	 vGfY3k3svpUkAWBjtYXAQgs3Gk5PIlKIvONyLnBzwNAhMW4gU3TIS8b4Kwbw89oD0HA1z
	 +6eleVvMTbQNru8JB+Qgf79OS1K8xzAkHCZkfk15agctWoh6tTXdS2ZCl5FqyBF1kaQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bZM2fr5s;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 39D5F606A31D;
	Mon, 14 Dec 2026 14:31:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bZM2fr5s
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 186DC1F01563;
	Mon, 14 Dec 2026 14:31:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797258678;
	bh=tmz4Xq0Zxe2ftQDwxivy8ElyOT5skWBI5UmVyftW/TM=;
	h=From:To:Cc:Subject:Date;
	b=bZM2fr5spZmErUoYHJhVfubgRUf3nmHGh+mgVv+L3pn20eMrJbrgf/2N93zKq0SvO
	 8HO5oGiuqN0kA0qTPHMPE/vmelbO3DT1g7PysHHWmtwjzmu+YuQp4EfraSjBAoh7gR
	 cuzNLHLg6J1DEhG6RUcRjg74Sk3GXFmohMBZNaZ4THgSC4wMZhbwAGTw2qKOn+Gwl2
	 1Bk38Sf7Iskvs3YrzXWkqTZLuxY2HatOsWmx1IOjVleS2Gb2Ca+WEFF4sJnQjFFBUH
	 xgzwmcPPESJn17yt7W1+Q3NuSQPLS2+MlHcC3oqsrmFOr00ppTTlUTNisnDAji59zo
	 XiS0fksmeKU7w==
From: "Rafael J. Wysocki" <rafael@kernel.org>
To: Linux ACPI <linux-acpi@vger.kernel.org>
Cc: ACPICA develompment <acpica-devel@lists.linux.dev>,
 Maciej Wieczor-Retman <maciej.wieczor-retman@intel.com>,
 "Chmielewski, Pawel" <pawel.chmielewski@intel.com>,
 Andy Shevchenko <andriy.shevchenko@linux.intel.com>
Subject:
 [PATCH v1] ACPICA: Make acpi_evaluate_object() free buffer on copy failure
Date: Mon, 14 Dec 2026 15:31:15 +0100
Message-ID: <5137545.GXAFRqVoOG@rafael.j.wysocki>
Organization: Linux Kernel Development - Intel
X-Mailing-List: linux-acpi@vger.kernel.org
List-Id: <linux-acpi.vger.kernel.org>
List-Post: <mailto:linux-acpi@vger.kernel.org>
List-Help: <mailto:linux-acpi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-acpi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-acpi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-acpi+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 7Bit
Content-Type: text/plain; charset="utf-8"

From: "Rafael J. Wysocki" <rafael.j.wysocki@intel.com>

If an acpi_evaluate_object() caller requests return buffer allocation
by passing a buffer with the length set to ACPI_ALLOCATE_BUFFER to it,
and the buffer is allocated successfully, but the subsequent
acpi_ut_copy_iobject_to_eobject() call fails, the buffer is not
freed.

However, many callers assume that they need not free the return buffer
when acpi_evaluate_object() returns an error and the buffer memory may
be leaked.

Even though the above scenario is quite unlikely to occur in practice,
update acpi_evaluate_object() to free the buffer and clear its pointer
in that situation.

Note that acpi_evaluate_object_typed() frees the dynamically allocated
buffer on failure, but only if the return object type does not match
the requested one.  On other errors it returns without freeing the
return buffer and the acpi_evaluate_object() change above makes it be
more consistent in that respect.

Also note that acpi_evaluate_object() callers need to check the
return buffer pointer for dynamically allocated buffers even on
success, so clearing its pointer on failure should not be problematic.

Signed-off-by: Rafael J. Wysocki <rafael.j.wysocki@intel.com>
---

Normally, this would first go to upstream ACPICA to follow the usual
rules, but since many Linux callers of acpi_evaluate_object() assume
that they need not free the output object allocated by it on errors,
it is better to make this change in Linux first and backport it.

This is "stable" material, but it is hard to a specific commit fixed
by it, as the problem has been there forever.

---
 drivers/acpi/acpica/nsxfeval.c |   12 ++++++++++++
 1 file changed, 12 insertions(+)

--- a/drivers/acpi/acpica/nsxfeval.c
+++ b/drivers/acpi/acpica/nsxfeval.c
@@ -166,6 +166,7 @@ acpi_evaluate_object(acpi_handle handle,
 		     struct acpi_buffer *return_buffer)
 {
 	acpi_status status;
+	u8 free_buffer_on_error = FALSE;
 	struct acpi_evaluate_info *info;
 	acpi_size buffer_space_needed;
 	u32 i;
@@ -395,6 +396,10 @@ acpi_evaluate_object(acpi_handle handle,
 					 &buffer_space_needed);
 	if (ACPI_SUCCESS(status)) {
 
+		if (return_buffer->length == ACPI_ALLOCATE_BUFFER) {
+			free_buffer_on_error = TRUE;
+		}
+
 		/* Validate/Allocate/Clear caller buffer */
 
 		status = acpi_ut_initialize_buffer(return_buffer,
@@ -414,6 +419,13 @@ acpi_evaluate_object(acpi_handle handle,
 			status =
 			    acpi_ut_copy_iobject_to_eobject(info->return_object,
 							    return_buffer);
+			if (ACPI_FAILURE(status) && free_buffer_on_error) {
+				/*
+				 * Free a buffer created via ACPI_ALLOCATE_BUFFER.
+				 */
+				acpi_os_free(return_buffer->pointer);
+				return_buffer->pointer = NULL;
+			}
 		}
 	}
 



