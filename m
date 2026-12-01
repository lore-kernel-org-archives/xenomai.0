Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796158683;
	b=YybIEjBdr3AGK7C4uheE8RRoXEujFR/iRYwiI4+RcCHra5eL+exHvnYj9QptmZAT3EpK
	 EDtjCW5/7A5VNYKL3ZxE/QkmzDd3lSV0ZWEAUE4H5MxS/kIDmoAT/wh/jrmaxNdpgeMr1
	 9hQcrIFPVlTnCq4lwzKsUeMAlZS6V2lCn90cofmTuyjR6vbPYTgHLcGA7F+d7z4TF3sYW
	 Fpd8taN6zXPjopqxa5gTThHpzeFOaEZR/AppHRXjIc59j0tvBw9sttEyTaHT7PRzUXSh+
	 ZObopFVG7fzFr/NxnyBrnBbkwpiY/MD8/g91S39FKGjZyTG15ggJTn7cD80G5AiSMCw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796158683;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=HYspXForuKU8sRdF2BQ7fkwt/0QuJcVLCq/XvRqP0go=;
	b=LDHCC7d/LsoyzpVWhXgWC0JR0Wcr0aZ5BzSmRnZ4qVKUYN1TMjdxbnLESINljqfAnFeW
	 YmQnjO5YMC/E0Md9/2bzOanJtqNer+VsMv00N9CDFadUYrsd0zQx4n9hGf6EY6rCbNtlk
	 Njb2zmZTOhj7NJUn2yLtGTXTslQ3fQXY1k0XnGm/Y8mG9/OfAtudDu90HoaGNu5d3JeHH
	 K7ngN3iEH/FCEjeGM7zTwHZlj7KqAi7CmXt46cu98DDQ2/9K+QYTQRp8ifXh5vM/1H9AA
	 S2xRuSasTrJRq3w53sTeaZGysDXDoIRb278EtmLBvHiIBsZFikhxhH9aWrjd6th3rXQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZMtrsBqw;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E9CBE606A31A
	for <xenomai@lists.linux.dev>; Tue,  1 Dec 2026 20:58:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZMtrsBqw
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 242BE1F000C1;
	Tue,  1 Dec 2026 20:58:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796158682;
	bh=HYspXForuKU8sRdF2BQ7fkwt/0QuJcVLCq/XvRqP0go=;
	h=From:To:Cc:Subject:Date;
	b=ZMtrsBqwH6OJMZ1DrgWRf+/y/PekFFG4ynIH2idcV9bGUgStc3f3YoGAR9mxX6MuG
	 kAbo272Y5jDKtgyFSVR+VMYWV1FY6HF/gAiREZMagktx516c9Ob4ZTq3jiAEkgtBXd
	 CqvlTN8RczuCl4rLDHUlZ7n2hWkTSTew5rABzHBV8JDRMobd5RQCb/NtpY2+UMMH4B
	 t4VBi4FTl1Msp0QHoHR4WB0gWzQYQ/Zc83kv4mH8J43PIr+xWX+W/E2moP9GGs1Ws+
	 T3M1+V7dX4/ZYxyMtmq4y9HfOx58zrbAmlEJYkVBItCYIDL+t0T4F9J2TNLhjXOQwP
	 twKs1W4CqdaJA==
From: "Richard Weinberger (sigma star gmbh)" <rw@kernel.org>
To: xenomai@lists.linux.dev
Cc: upstream+xenomai@sigma-star.at,
	Richard Weinberger <richard@nod.at>
Subject: [PATCH] lib/alchemy: update documentation on thread personality
Date: Tue,  1 Dec 2026 21:57:57 +0100
Message-ID: <20261201205757.2921621-1-rw@kernel.org>
X-Mailer: git-send-email 2.55.0
X-Mailing-List: xenomai@lists.linux.dev
List-Id: <xenomai.lists.linux.dev>
List-Post: <mailto:xenomai@lists.linux.dev>
List-Help: <mailto:xenomai+help@lists.linux.dev>
List-Subscribe: <mailto:xenomai+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:xenomai+unsubscribe@lists.linux.dev>
List-Owner: <mailto:xenomai+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

From: Richard Weinberger <richard@nod.at>

The documentation says that many Alchemy services can be called from
a Xenomai thread. This suggests that any thread personality works,
e.g. a Cobalt/POSIX thread. In fact, most Alchemy services work only
when called from an Alchemy task.

Signed-off-by: Richard Weinberger <richard@nod.at>
---
 lib/alchemy/buffer.c |  8 ++++----
 lib/alchemy/cond.c   |  6 +++---
 lib/alchemy/event.c  |  8 ++++----
 lib/alchemy/heap.c   |  6 +++---
 lib/alchemy/init.c   |  6 ++++++
 lib/alchemy/mutex.c  |  6 +++---
 lib/alchemy/pipe.c   | 12 ++++++------
 lib/alchemy/queue.c  |  8 ++++----
 lib/alchemy/sem.c    |  6 +++---
 lib/alchemy/task.c   | 14 +++++++-------
 10 files changed, 43 insertions(+), 37 deletions(-)

diff --git a/lib/alchemy/buffer.c b/lib/alchemy/buffer.c
index b9526304d..dc031792b 100644
--- a/lib/alchemy/buffer.c
+++ b/lib/alchemy/buffer.c
@@ -203,7 +203,7 @@ fnref_register(libalchemy, buffer_finalize);
  * registered buffer.
  *
  * - -EPERM is returned if this service was called from an invalid
- * context, e.g. interrupt or non-Xenomai thread.
+ * context, e.g. interrupt or non-Alchemy task.
  *
  * @apitags{xthread-only, mode-unrestricted, switch-secondary}
  *
@@ -425,7 +425,7 @@ out:
  * of this service.
  *
  * - -EPERM is returned if this service should block, but was not
- * called from a Xenomai thread.
+ * called from an Alchemy task.
  *
  * @note A short read (i.e. fewer bytes returned than requested by @a
  * len) may happen whenever a pathological use of the buffer is
@@ -665,7 +665,7 @@ out:
  * upon return of this service.
  *
  * - -EPERM is returned if this service should block, but was not
- * called from a Xenomai thread.
+ * called from an Alchemy task.
  *
  * @apitags{xthread-nowait, switch-primary}
  */
@@ -914,7 +914,7 @@ out:
  * the specified amount of time.
  *
  * - -EPERM is returned if this service should block, but was not
- * called from a Xenomai thread.
+ * called from an Alchemy task.
  *
  * @apitags{xthread-nowait, switch-primary}
  *
diff --git a/lib/alchemy/cond.c b/lib/alchemy/cond.c
index 4409e3f5b..dbed500eb 100644
--- a/lib/alchemy/cond.c
+++ b/lib/alchemy/cond.c
@@ -96,7 +96,7 @@ static struct registry_operations registry_ops;
  * registered condition variable.
  *
  * - -EPERM is returned if this service was called from an invalid
- * context, e.g. interrupt or non-Xenomai thread.
+ * context, e.g. interrupt or non-Alchemy task.
  *
  * @apitags{xthread-only, mode-unrestricted, switch-secondary}
  *
@@ -357,7 +357,7 @@ int rt_cond_broadcast(RT_COND *cond)
  * more valid upon return of this service.
  *
  * - -EPERM is returned if this service should block, but was not
- * called from a Xenomai thread.
+ * called from an Alchemy task.
  *
  * @apitags{xthread-only, switch-primary}
  */
@@ -458,7 +458,7 @@ int rt_cond_inquire(RT_COND *cond, RT_COND_INFO *info)
  * the specified amount of time.
  *
  * - -EPERM is returned if this service should block, but was not
- * called from a Xenomai thread.
+ * called from an Alchemy task.
  *
  * @apitags{xthread-nowait, switch-primary}
  *
diff --git a/lib/alchemy/event.c b/lib/alchemy/event.c
index 8ba76f333..4b21b000f 100644
--- a/lib/alchemy/event.c
+++ b/lib/alchemy/event.c
@@ -37,7 +37,7 @@
  * user-defined event flag.
  *
  * When a bit is set, the associated event is said to have
- * occurred. Xenomai tasks can use this mechanism to signal the
+ * occurred. Alchemy tasks can use this mechanism to signal the
  * occurrence of particular events to other tasks.
  *
  * Tasks can either wait for events to occur in a conjunctive manner
@@ -158,7 +158,7 @@ fnref_register(libalchemy, event_finalize);
  * registered event flag group.
  *
  * - -EPERM is returned if this service was called from an invalid
- * context, e.g. interrupt or non-Xenomai thread.
+ * context, e.g. interrupt or non-Alchemy task.
  *
  * @apitags{xthread-only, mode-unrestricted, switch-secondary}
  *
@@ -379,7 +379,7 @@ out:
  * return of this service.
  *
  * - -EPERM is returned if this service should block, but was not
- * called from a Xenomai thread.
+ * called from an Alchemy task.
  *
  * @apitags{xthread-nowait, switch-primary}
  */
@@ -583,7 +583,7 @@ out:
  * the specified amount of time.
  *
  * - -EPERM is returned if this service should block, but was not
- * called from a Xenomai thread.
+ * called from an Alchemy task.
  *
  * @apitags{xthread-nowait, switch-primary}
  *
diff --git a/lib/alchemy/heap.c b/lib/alchemy/heap.c
index 140fdc656..80ee3e29b 100644
--- a/lib/alchemy/heap.c
+++ b/lib/alchemy/heap.c
@@ -204,7 +204,7 @@ fnref_register(libalchemy, heap_finalize);
  * registered heap.
  *
  * - -EPERM is returned if this service was called from an invalid
- * context, e.g. interrupt or non-Xenomai thread.
+ * context, e.g. interrupt or non-Alchemy task.
  *
  * @apitags{xthread-only, mode-unrestricted, switch-secondary}
  *
@@ -409,7 +409,7 @@ out:
  * return of this service.
  *
  * - -EPERM is returned if this service should block, but was not
- * called from a Xenomai thread.
+ * called from an Alchemy task.
  *
  * @apitags{xthread-nowait, switch-primary}
  *
@@ -639,7 +639,7 @@ out:
  * the specified amount of time.
  *
  * - -EPERM is returned if this service should block, but was not
- * called from a Xenomai thread.
+ * called from an Alchemy task.
  *
  * @apitags{xthread-nowait, switch-primary}
  *
diff --git a/lib/alchemy/init.c b/lib/alchemy/init.c
index c3da26eb8..80fba2488 100644
--- a/lib/alchemy/init.c
+++ b/lib/alchemy/init.c
@@ -40,6 +40,12 @@
  *
  * This interface is an evolution of the former @a native API
  * available with the Xenomai 2.x series.
+ *
+ * Throughout this API, an Alchemy task is a thread created by
+ * rt_task_create(), or turned into a task by rt_task_shadow(). The
+ * xthread-only and xthread-nowait tags refer to Alchemy tasks: other
+ * Xenomai threads, such as Cobalt/POSIX threads, are not Alchemy
+ * tasks and may not call these services.
  */
 
 static unsigned int clock_resolution = 1; /* nanosecond. */
diff --git a/lib/alchemy/mutex.c b/lib/alchemy/mutex.c
index 6bec2d9bb..1ae77dcd7 100644
--- a/lib/alchemy/mutex.c
+++ b/lib/alchemy/mutex.c
@@ -96,7 +96,7 @@ static struct registry_operations registry_ops;
  * registered mutex.
  *
  * - -EPERM is returned if this service was called from an invalid
- * context, e.g. interrupt or non-Xenomai thread.
+ * context, e.g. interrupt or non-Alchemy task.
  *
  * @apitags{xthread-only, mode-unrestricted, switch-secondary}
  *
@@ -286,7 +286,7 @@ out:
  * of this service.
  *
  * - -EPERM is returned if this service should block, but was not
- * called from a Xenomai thread.
+ * called from an Alchemy task.
  *
  * @apitags{xthread-only, switch-primary}
  *
@@ -492,7 +492,7 @@ out:
  * the specified amount of time.
  *
  * - -EPERM is returned if this service should block, but was not
- * called from a Xenomai thread.
+ * called from an Alchemy task.
  *
  * @apitags{xthread-nowait, switch-primary}
  *
diff --git a/lib/alchemy/pipe.c b/lib/alchemy/pipe.c
index a266a380f..17bbdc82b 100644
--- a/lib/alchemy/pipe.c
+++ b/lib/alchemy/pipe.c
@@ -42,7 +42,7 @@
  * byte-oriented streaming mode from real-time to normal Linux
  * threads for optimal throughput.
  *
- * Xenomai threads open their side of the pipe using the
+ * Alchemy tasks open their side of the pipe using the
  * rt_pipe_create() service; regular Linux threads do the same by
  * opening one of the /dev/rtpN special devices, where N is the minor
  * number agreed upon between both ends of each pipe.
@@ -69,7 +69,7 @@ DEFINE_LOOKUP_PRIVATE(pipe, RT_PIPE);
  * @brief Create a message pipe.
  *
  * This service opens a bi-directional communication channel for
- * exchanging messages between Xenomai threads and regular Linux
+ * exchanging messages between Alchemy tasks and regular Linux
  * threads. Pipes natively preserve message boundaries, but can also
  * be used in byte-oriented streaming mode from Xenomai to Linux.
  *
@@ -77,7 +77,7 @@ DEFINE_LOOKUP_PRIVATE(pipe, RT_PIPE);
  * opened the associated special device file yet. On the contrary, the
  * non real-time side could block upon attempt to open the special
  * device file until rt_pipe_create() is issued on the same pipe from
- * a Xenomai thread, unless O_NONBLOCK was given to the open(2) system
+ * an Alchemy task, unless O_NONBLOCK was given to the open(2) system
  * call.
  *
  * @param pipe The address of a pipe descriptor which can be later used
@@ -126,7 +126,7 @@ DEFINE_LOOKUP_PRIVATE(pipe, RT_PIPE);
  * - -EBUSY is returned if @a minor is already open.
  *
  * - -EPERM is returned if this service was called from an invalid
- * context, e.g. interrupt or non-Xenomai thread.
+ * context, e.g. interrupt or non-Alchemy task.
  *
  * @apitags{xthread-only, mode-unrestricted, switch-secondary}
  */
@@ -421,7 +421,7 @@ ssize_t rt_pipe_read(RT_PIPE *pipe,
  * return of this service.
  *
  * - -EPERM is returned if this service should block, but was not
- * called from a Xenomai thread.
+ * called from an Alchemy task.
  *
  * @apitags{xthread-nowait, switch-primary}
  */
@@ -637,7 +637,7 @@ ssize_t rt_pipe_stream(RT_PIPE *pipe,
  * the specified amount of time.
  *
  * - -EPERM is returned if this service should block, but was not
- * called from a Xenomai thread.
+ * called from an Alchemy task.
  *
  * @apitags{xthread-nowait}
  *
diff --git a/lib/alchemy/queue.c b/lib/alchemy/queue.c
index 0dba63f2b..76941dd6d 100644
--- a/lib/alchemy/queue.c
+++ b/lib/alchemy/queue.c
@@ -183,7 +183,7 @@ fnref_register(libalchemy, queue_finalize);
  * registered queue.
  *
  * - -EPERM is returned if this service was called from an invalid
- * context, e.g. interrupt or non-Xenomai thread.
+ * context, e.g. interrupt or non-Alchemy task.
  *
  * @apitags{xthread-only, mode-unrestricted, switch-secondary}
  *
@@ -793,7 +793,7 @@ out:
  * return of this service.
  *
  * - -EPERM is returned if this service should block, but was not
- * called from a Xenomai thread.
+ * called from an Alchemy task.
  *
  * @apitags{xthread-nowait, switch-primary}
  */
@@ -953,7 +953,7 @@ out:
  * return of this service.
  *
  * - -EPERM is returned if this service should block, but was not
- * called from a Xenomai thread.
+ * called from an Alchemy task.
  *
  * @apitags{xthread-nowait, switch-primary}
  */
@@ -1159,7 +1159,7 @@ out:
  * the specified amount of time.
  *
  * - -EPERM is returned if this service should block, but was not
- * called from a Xenomai thread.
+ * called from an Alchemy task.
  *
  * @apitags{xthread-nowait, switch-primary}
  *
diff --git a/lib/alchemy/sem.c b/lib/alchemy/sem.c
index e88c6e4d6..f25f74262 100644
--- a/lib/alchemy/sem.c
+++ b/lib/alchemy/sem.c
@@ -167,7 +167,7 @@ fnref_register(libalchemy, sem_finalize);
  * registered semaphore.
  *
  * - -EPERM is returned if this service was called from an invalid
- * context, e.g. interrupt or non-Xenomai thread.
+ * context, e.g. interrupt or non-Alchemy task.
  *
  * @apitags{xthread-only, mode-unrestricted, switch-secondary}
  *
@@ -361,7 +361,7 @@ out:
  * return of this service.
  *
  * - -EPERM is returned if this service should block, but was not
- * called from a Xenomai thread.
+ * called from an Alchemy task.
  *
  * @apitags{xthread-nowait, switch-primary}
  */
@@ -536,7 +536,7 @@ out:
  * the specified amount of time.
  *
  * - -EPERM is returned if this service should block, but was not
- * called from a Xenomai thread.
+ * called from an Alchemy task.
  *
  * @apitags{xthread-nowait, switch-primary}
  *
diff --git a/lib/alchemy/task.c b/lib/alchemy/task.c
index 73844d34a..0ab2b9335 100644
--- a/lib/alchemy/task.c
+++ b/lib/alchemy/task.c
@@ -389,7 +389,7 @@ fail_syncinit:
  * registered task.
  *
  * - -EPERM is returned if this service was called from an invalid
- * context, e.g. interrupt or non-Xenomai thread.
+ * context, e.g. interrupt or non-Alchemy task.
  *
  * @apitags{xthread-only, mode-unrestricted, switch-secondary}
  *
@@ -563,7 +563,7 @@ int rt_task_join(RT_TASK *task)
  * @return Zero is returned upon success. Otherwise:
  *
  * - -EINVAL is returned if @a task is NULL but the caller is not a
- * Xenomai task, or if @a task is non-NULL but not a valid task
+ * Alchemy task, or if @a task is non-NULL but not a valid task
  * descriptor.
  *
  * - -EINVAL is returned if @a cpus contains no processors that are
@@ -661,13 +661,13 @@ out:
  *
  * Set the calling thread personality to the Alchemy API, enabling the
  * full set of Alchemy services. Upon success, the caller is no more a
- * regular POSIX thread, but a Xenomai-extended thread.
+ * regular POSIX thread, but an Alchemy task.
  *
  * If @a prio is non-zero, the new task moves to Xenomai's real-time
  * FIFO scheduling class, aka SCHED_FIFO. If @a prio is zero, the task
  * moves to the regular SCHED_OTHER class.
  *
- * Running Xenomai tasks with zero priority is useful for running non
+ * Running Alchemy tasks with zero priority is useful for running non
  * real-time processes which may invoke blocking real-time services,
  * such as pending on a semaphore, reading from a message queue or a
  * buffer, and so on.
@@ -810,7 +810,7 @@ undo:
  * @return Zero is returned upon success. Otherwise:
  *
  * - -EINVAL is returned if @a task is NULL but the caller is not a
- * Xenomai task, or if @a task is non-NULL but not a valid task
+ * Alchemy task, or if @a task is non-NULL but not a valid task
  * descriptor.
  *
  * - -ETIMEDOUT is returned if @a idate is different from TM_INFINITE
@@ -1127,7 +1127,7 @@ int rt_task_same(RT_TASK *task1, RT_TASK *task2)
  * @return Zero is returned upon success. Otherwise:
  *
  * - -EINVAL is returned if @a task is NULL but the caller is not a
- * Xenomai task, or if @a task is non-NULL but not a valid task
+ * Alchemy task, or if @a task is non-NULL but not a valid task
  * descriptor.
  *
  * - -EPERM is returned if @a task is NULL and this service was called
@@ -2147,7 +2147,7 @@ out:
  * the specified amount of time.
  *
  * - -EPERM is returned if this service should block, but was not
- * called from a Xenomai thread.
+ * called from an Alchemy task.
  *
  * @apitags{xthread-nowait, switch-primary}
  *
-- 
2.56.1

