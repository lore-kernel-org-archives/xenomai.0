Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797027108;
	b=lHGTzgujMvOtbBu0r1yYY8a4HPQ9GLSfAK+r3Adho8XLaWTz116bs2G/ZA9MSOg14kPr
	 hInK0GKmdFURLLkscUixwu21BAXL26gS0AbAD1GrghzJvbSIQY04ZWzHIomBTeKk9zff3
	 pmygmMt+kpKhMRdbc2Lnj1OpdP6yEQuMzx9XS2X9hVZ0P9K8kIDZ3+cGZ/5dF5vPF81q3
	 UdPbwtIa1THYwd63B4cfxsE+jGA8bppfwBMKI4FTQyzlnmmwviN+PldSa/C/LWzjQJEnK
	 16JoWVM7w7hlX+nvWm8c41udKr9y6+p+6iMxPM9X+enIB9bqrhRyexfguieKqReRFaQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797027108;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=eD+P9bIoQ+Tg1hNgcNdAQvGCkwHKxf/3dFvARr5WRDE=;
	b=I4txcGSUan5QGGXMGrSvt0a7uy+HDulLb0l2TAA49K+KngzYk/B0xIU/wk0V4pCnWnPM
	 lOj01Ljql+/e8Z5NZZbewXZ2oZY3JMJA6WP39Y4tli1GYXoRWjH5/mRZuDHBLwHyFauw1
	 xHIG7wuYfanl1nQoLFbZSe67SYuTBJzbe+9y/uMmj1cPbebdgBypQl2I9IpPhlXHA32Bb
	 9hhOjXuTTAGsdluskdvjSsMSiUFi/k7IsTRJfTZ+hmuHp0ZAWmN002ZcuEO5O0Eb5uznX
	 9ZluqvtZny6ZfJ3OZt5MSo9E05UVVz77TIsGY3wkVs6D1Ez7JW/L7vu7sIulRvl/x2A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="M/6PUS1I";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE178606A31A
	for <xenomai@lists.linux.dev>; Fri, 11 Dec 2026 22:11:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=M/6PUS1I
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 792E71F01563;
	Fri, 11 Dec 2026 22:11:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797027108;
	bh=eD+P9bIoQ+Tg1hNgcNdAQvGCkwHKxf/3dFvARr5WRDE=;
	h=From:To:Cc:Subject:Date;
	b=M/6PUS1IzcChTPpN4rVsyv5j1kYBLAS8dV/3wwwsG1mRuvSUa2KDA1xgVEIsizijo
	 ErOPG1ZhQDfL7uQWzKa2qj66B60svqfycGMisFnKYRb9jHaUgQthJrYJhMm8A1gkS6
	 AkTQw+P7oI/PRiBbRy6pKJiIGuWdWIKSkgBnUMAIn0EZyOH1cxe+Ijv7jQvwFeSmmD
	 9gs5aycVeKoCI3joEq2Wryk9EDVWmLkTaYCVnz64HWxcQK9/RdXbCjKAZEjbyiCi1K
	 pLciDLmQ7TL/kGiEyOCaeS+FJYNkvmoVnSgm3vb56O8/8MbVK/Q3v4zFeOnfJScViX
	 yVAFQvhBEflSg==
From: "Richard Weinberger (sigma star gmbh)" <rw@kernel.org>
To: xenomai@lists.linux.dev
Cc: upstream+xenomai@sigma-star.at,
	Richard Weinberger <richard@nod.at>
Subject: [RFC PATCH] cobalt/sched: account per-CPU time spent in Cobalt threads
Date: Fri, 11 Dec 2026 23:11:42 +0100
Message-ID: <20261211221143.3854560-1-rw@kernel.org>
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

While a Cobalt thread runs on a CPU, Linux does not run there and
cannot tell how much time it lost.

Count the time between leave_root() and enter_root() per CPU and make
it available in nanoseconds. This is meant to feed the steal time
accounting of Linux later on.

Signed-off-by: Richard Weinberger <richard@nod.at>
---
 include/cobalt/kernel/sched.h |  7 ++++++
 kernel/cobalt/sched.c         | 46 +++++++++++++++++++++++++++++++++--
 2 files changed, 51 insertions(+), 2 deletions(-)

diff --git a/include/cobalt/kernel/sched.h b/include/cobalt/kernel/sched.h
index 539d4148e..123700cd1 100644
--- a/include/cobalt/kernel/sched.h
+++ b/include/cobalt/kernel/sched.h
@@ -20,6 +20,7 @@
 #define _COBALT_KERNEL_SCHED_H
 
 #include <linux/percpu.h>
+#include <linux/u64_stats_sync.h>
 #include <cobalt/kernel/lock.h>
 #include <cobalt/kernel/thread.h>
 #include <cobalt/kernel/schedqueue.h>
@@ -102,6 +103,12 @@ struct xnsched {
 	struct xntimer rrbtimer;
 	/*!< Root thread control block. */
 	struct xnthread rootcb;
+	/*!< Date the root thread was last switched out (ticks). */
+	xnticks_t oob_start;
+	/*!< Time spent running Cobalt threads (ticks). */
+	u64_stats_t oob_time;
+	/*!< Protects oob_time against torn reads on 32-bit. */
+	struct u64_stats_sync oob_sync;
 #ifdef CONFIG_XENO_ARCH_FPU
 	/*!< Thread owning the current FPU context. */
 	struct xnthread *fpuholder;
diff --git a/kernel/cobalt/sched.c b/kernel/cobalt/sched.c
index e0e01a222..c7ae2b8ac 100644
--- a/kernel/cobalt/sched.c
+++ b/kernel/cobalt/sched.c
@@ -185,6 +185,8 @@ static void xnsched_init(struct xnsched *sched, int cpu)
 	sched->lflags = XNIDLE;
 	sched->inesting = 0;
 	sched->curr = &sched->rootcb;
+	u64_stats_init(&sched->oob_sync);
+	u64_stats_set(&sched->oob_time, 0);
 
 	attr.flags = XNROOT | XNFPU;
 	attr.name = root_name;
@@ -893,10 +895,19 @@ static inline int test_resched(struct xnsched *sched)
 
 static inline void enter_root(struct xnthread *root)
 {
+	struct xnsched *sched = root->sched;
+	u64 ticks;
+
 #ifdef CONFIG_XENO_OPT_WATCHDOG
-	xntimer_stop(&root->sched->wdtimer);
+	xntimer_stop(&sched->wdtimer);
 #endif
-	xnsched_throttle_enter_root(root->sched);
+	xnsched_throttle_enter_root(sched);
+
+	/* u64_stats_add() would truncate the delta on 32-bit. */
+	ticks = u64_stats_read(&sched->oob_time) + xnclock_core_read_raw() - sched->oob_start;
+	u64_stats_update_begin(&sched->oob_sync);
+	u64_stats_set(&sched->oob_time, ticks);
+	u64_stats_update_end(&sched->oob_sync);
 }
 
 static inline void leave_root(struct xnthread *root)
@@ -908,6 +919,37 @@ static inline void leave_root(struct xnthread *root)
 		      XN_INFINITE, XN_RELATIVE);
 #endif
 	xnsched_throttle_leave_root(root->sched);
+
+	root->sched->oob_start = xnclock_core_read_raw();
+}
+
+/**
+ * @fn u64 oob_steal_time(int cpu)
+ * @brief Return the time a CPU spent running Cobalt threads.
+ *
+ * The time is accumulated whenever the CPU is handed back to the
+ * root thread, so a thread currently running on @a cpu is not
+ * accounted for until then. Out-of-band interrupt handlers preempting
+ * the root thread are not counted.
+ *
+ * @param cpu The CPU to query.
+ *
+ * @return The accumulated time in nanoseconds.
+ *
+ * @coretags{unrestricted}
+ */
+u64 oob_steal_time(int cpu)
+{
+	struct xnsched *sched = xnsched_struct(cpu);
+	unsigned int seq;
+	u64 ticks;
+
+	do {
+		seq = u64_stats_fetch_begin(&sched->oob_sync);
+		ticks = u64_stats_read(&sched->oob_time);
+	} while (u64_stats_fetch_retry(&sched->oob_sync, seq));
+
+	return xnclock_core_ticks_to_ns(ticks);
 }
 
 static inline void do_lazy_user_work(struct xnthread *curr)
-- 
2.51.0

