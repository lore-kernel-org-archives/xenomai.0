Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797027111;
	b=XI8GzWSAohqNYxPjYpPlD2jrgkcIlDZ0gAKvl8BUzGZyVfhbbZNvJqZV1lDn8trKfpS7
	 /DXiHb1gDbzgzn9qJSEXfPHyPvzgBqZIce/3rk0uqDPXNaUybUkFfMwIMMY4Wg6US7EWs
	 INZ9+bnNSqIiGxb3P+63MJXHW+0Qfoo7MaIIjd2ZwdZj1oqLi+J/sInbnAEbxLI25vUh0
	 ikGVT53j5bdfuNPKYfeM28iB4IFKbNTXFiJo9DHNDDtYc6LlNqKHgjQZwc9KGYw4QyWoK
	 G18Ch+NlT4ssmTgFSeYLCrBgJwr394Z/nn30mKVGvg0dO6hUUl1ghfdiUc9UEbDyZQQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797027111;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=q/h8MOHsQQlfyBGSwohm6VU0Vcvq+57cUKwpH3wFkV4=;
	b=TkgQapJqkTlxYTIf2i9wyXAK9tGhwHrOsa85YCpziK+FzzIhOeODyGcB7H+I71KEgOsP
	 1i5heb7yZURjheCC+hDb16TWvyN+AyWCj9lrpcx9MXW4UTEBzRN8giExPCCEX76fJI043
	 iuDEzpq+oe8dbi6hM1KIMsth9/8IlMWUjnhN2q2piRwG0dfaFoKl8kkYB+Z1vmVts192k
	 RhKWhfSYp8ucB8Yv+fZhleyjnmHMKX8OoKOCjn4vaX8p/mwBm0BoIHQjI2j6szh8MSIJa
	 LjvI126aabtZJpEP6Op1JFJNpQjnG+Zb4V+rPZeGUAA9puMvQLtIJlIUKDpmUJeb7+g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ma1dBZ0C;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 47EE6606A31D
	for <xenomai@lists.linux.dev>; Fri, 11 Dec 2026 22:11:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ma1dBZ0C
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 665001F01562;
	Fri, 11 Dec 2026 22:11:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797027110;
	bh=q/h8MOHsQQlfyBGSwohm6VU0Vcvq+57cUKwpH3wFkV4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Ma1dBZ0CSQijr5yelXv/lTlwQ0yVEL97V4FBlBfOfH5Zm5ya63DJ2agWqcNGNoF93
	 Rk85IdoMfaqOxRsF0ho5+jGuejfshLppZEKO+rNV5meuugycpq04/y2p5tw1RqwrkT
	 iTkXDUsjZTvWcCM1/a7SrPrnZo40sqsv2sqaZbkW/0R+3+IjuXzrTfe+ke2T07tViv
	 TW40JvFzj1+NrhAVBpB1fPZ0a9NJeRJnl3ayCBRCUHGJjUcnGchVOtli1dq3p6q2Gz
	 dDyUACGHkO4wOLowakZm8eAGHT2s+TQEV4ai9bl57iwOlK8+19OsXmfAy+TP9An6TM
	 c+oqsR+vFdzuA==
From: "Richard Weinberger (sigma star gmbh)" <rw@kernel.org>
To: xenomai@lists.linux.dev
Cc: upstream+xenomai@sigma-star.at,
	Richard Weinberger <richard@nod.at>
Subject: [RFC PATCH] dovetail: Account out-of-band time as steal time
Date: Fri, 11 Dec 2026 23:11:43 +0100
Message-ID: <20261211221143.3854560-2-rw@kernel.org>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261211221143.3854560-1-rw@kernel.org>
References: <20261211221143.3854560-1-rw@kernel.org>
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

While an out-of-band thread runs on a CPU, the in-band kernel is
frozen on that CPU. Linux's CPU statistics do not show this time as
such, so tools like top(1) give no hint that out-of-band load is
eating Linux's share of the CPU.

Report the time spent out-of-band as steal time. A high out-of-band
load then shows up in the steal field of /proc/stat and in the "st"
column of top(1).

Signed-off-by: Richard Weinberger <richard@nod.at>
---
 include/linux/dovetail.h |  4 ++++
 kernel/dovetail.c        |  5 +++++
 kernel/sched/cputime.c   | 17 +++++++++++------
 3 files changed, 20 insertions(+), 6 deletions(-)

diff --git a/include/linux/dovetail.h b/include/linux/dovetail.h
index 1140c5b7c99f3..3bf862d4d936f 100644
--- a/include/linux/dovetail.h
+++ b/include/linux/dovetail.h
@@ -84,6 +84,8 @@ void inband_event_notify(enum inband_event_type,
 
 void inband_clock_was_set(void);
 
+u64 oob_steal_time(int cpu);
+
 static inline void inband_signal_notify(struct task_struct *p)
 {
 	if (test_ti_local_flags(task_thread_info(p), _TLF_DOVETAIL))
@@ -322,6 +324,8 @@ static inline void dovetail_clear_ucall(void) { }
 
 static inline void inband_clock_was_set(void) { }
 
+static inline u64 oob_steal_time(int cpu) { return 0; }
+
 #define arch_dovetail_is_syscall(__tsk, __nr, __regs)	false
 
 static inline bool in_oob_syscall(struct pt_regs *regs)
diff --git a/kernel/dovetail.c b/kernel/dovetail.c
index d2ea78913fb63..ea922d2d15a3d 100644
--- a/kernel/dovetail.c
+++ b/kernel/dovetail.c
@@ -446,3 +446,8 @@ void dovetail_stop(void)
 	smp_wmb();
 }
 EXPORT_SYMBOL_GPL(dovetail_stop);
+
+u64 __weak oob_steal_time(int cpu)
+{
+	return 0;
+}
diff --git a/kernel/sched/cputime.c b/kernel/sched/cputime.c
index fbf31db0d2f3c..926b9b7684e32 100644
--- a/kernel/sched/cputime.c
+++ b/kernel/sched/cputime.c
@@ -267,20 +267,25 @@ DEFINE_STATIC_CALL(pv_steal_clock, native_steal_clock);
 
 static __always_inline u64 steal_account_process_time(u64 maxtime)
 {
+	int cpu = smp_processor_id();
+	u64 steal = 0;
+
 #ifdef CONFIG_PARAVIRT
 	if (static_key_false(&paravirt_steal_enabled)) {
-		u64 steal;
+		steal += paravirt_steal_clock(cpu);
+	}
+#endif /* CONFIG_PARAVIRT */
+
+	steal += oob_steal_time(cpu);
 
-		steal = paravirt_steal_clock(smp_processor_id());
+	if (steal > 0) {
 		steal -= this_rq()->prev_steal_time;
 		steal = min(steal, maxtime);
 		account_steal_time(steal);
 		this_rq()->prev_steal_time += steal;
-
-		return steal;
 	}
-#endif /* CONFIG_PARAVIRT */
-	return 0;
+
+	return steal;
 }
 
 /*
-- 
2.51.0

