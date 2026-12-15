Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797342127;
	b=dCVTtqjQkMyHx7h/EqvVqQx4cNjcHNag+X+ZymZhncItQ68cUz4q7XwyCAO+TnFVkZtG
	 qiSrDeYZZGwSXzM9Otqs5G+Wp1sH7zzwUKmyaxODZfARsDJFKHhvoqK9d0Bv0Q5mdSTiX
	 ae9dYW8kEGDJbB2Za4ZrkdZLUDLakHRp0LzbnG+kfJhD9Dy75zTM+Ru8LNCWr2UgNxr+N
	 wC/ecpfbpUXx/hlF448k7XrFTu5lwk1Tz7hYMeI2J0SGwkRqWC2D2nI6fRi/Dte2HPPFd
	 rVaRfgtRQS/jLVWrpJpubV9FUVl+Q/lSjuJqJjEH+JQtEo7dd16Em4A5o9inXC14/6g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797342127;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 Organization:MIME-Version:Content-Transfer-Encoding:Content-Type;
	bh=BDNu+aCgrNR+cWmZ7mqN6dnvSFl+KK52AQhTpngDoeg=;
	b=Y+UYg28kEuv7QVX3B7cxE0bgxMgFqrSxps/rID2IyAtwnqcYrNcVTRmhxgN4x2E+Sa2Q
	 tJiHZWoTXGbgu418mztxA45sVWlFuafwo1gk2JoEMH7gBTgIvNvpquToaGlDGXJQXYT1o
	 /KhLB/AJjozw62oGCFDLtr08FXdQ+emkgVKPj+e0pOQc75YKYOrw2wTT3609PpYb+Rq6y
	 Z7yjoLrvMbDyslfG5GqBSApmZl7RKHTSL0nRIDXo4dp83zI9K9wdHKOKd6tWzjIbFY1qi
	 m4mc7jU5R8JlUF+vkkDQv763kq0fGQ0zTDIp1oGTXN+OERDXugftZ0pAV0GgqyUZTIQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bsEzq2il;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8BD9A606A31D;
	Tue, 15 Dec 2026 13:42:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bsEzq2il
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 63E311F0156C;
	Tue, 15 Dec 2026 13:42:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797342127;
	bh=BDNu+aCgrNR+cWmZ7mqN6dnvSFl+KK52AQhTpngDoeg=;
	h=From:To:Cc:Subject:Date;
	b=bsEzq2ilxXFAb1qXzwFC0gmmFeGYrfx0MoLaxMy8o6d9LylX3zexJ8/ArCQCavUFz
	 wpFvUygSxwWRzP7/vDfQY5ueDv30CAtzOu5gFpE9JVmWV8PQkZT42VjxcSeEz7xL+P
	 wH3IykXR7WrhB6TFHIkgwXt0C3WMfug6CQUEd53ONfsxMgVBC9cBXIbE4eZI6foau6
	 XFDJtz2loshbPyruua7b28Zv3iqT2/RJi9r12pgO68b/oPbz3mMtjRWRhtI4EJsKjw
	 TV6SsksUXDC9RTzN671DafpdGJyCIx8g0Zh+5a49o0r52BXuDX0FZumCYnt4G1RS+l
	 YbisidZjzDXFg==
From: "Rafael J. Wysocki" <rafael@kernel.org>
To: Linux ACPI <linux-acpi@vger.kernel.org>
Cc: ACPICA develompment <acpica-devel@lists.linux.dev>,
 Maciej Wieczor-Retman <maciej.wieczor-retman@intel.com>,
 "Chmielewski, Pawel" <pawel.chmielewski@intel.com>,
 Andy Shevchenko <andriy.shevchenko@linux.intel.com>
Subject:
 [PATCH v2] ACPICA: Make acpi_evaluate_object() free buffer on copy failure
Date: Tue, 15 Dec 2026 14:42:04 +0100
Message-ID: <13028427.O9o76ZdvQC@rafael.j.wysocki>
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
return buffer and the acpi_evaluate_object() change above makes it
more consistent in that respect.

Also note that acpi_evaluate_object() callers need to check the
return buffer pointer for dynamically allocated buffers even on
success, so clearing its pointer on failure should not be problematic.

Signed-off-by: Rafael J. Wysocki <rafael.j.wysocki@intel.com>
Reviewed-by: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
---

v1 -> v2:
   * Also clear return_buffer->length when clearing return_buffer->pointer
     (Sashiko)
   * Add R-by from Andy

---
 drivers/acpi/acpica/nsxfeval.c |   13 +++++++++++++
 1 file changed, 13 insertions(+)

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
@@ -414,6 +419,14 @@ acpi_evaluate_object(acpi_handle handle,
 			status =
 			    acpi_ut_copy_iobject_to_eobject(info->return_object,
 							    return_buffer);
+			if (ACPI_FAILURE(status) && free_buffer_on_error) {
+				/*
+				 * Free a buffer created via ACPI_ALLOCATE_BUFFER.
+				 */
+				acpi_os_free(return_buffer->pointer);
+				return_buffer->pointer = NULL;
+				return_buffer->length = 0;
+			}
 		}
 	}
 



