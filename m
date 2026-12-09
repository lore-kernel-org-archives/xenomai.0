Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796800727;
	b=kcGlX2xpgbtJZ5mzSCeKQK2dZTsB0kImTg0PnXMaYJFFvhPxe32RYi18xATl9ccJ2atf
	 JZmLgNqQOkCT7FqVfsuXhAEqrkckUzbd4T2M3fo9JfEdDi+2mslYgiqCmPittL+VHT2Pu
	 Zr4kCwFqNKzwYgqP38wxf0xtBCGLOovwPlC+9R9VDMcAIXrFoZ9Y18CDgXE33jTDjSLCY
	 sb53JM9BsiIQjqGxCrwY7iFuP8+GNGQG6XRvmzMMhc0+yyoS01sHC6ZTjH9y/noTl7nH0
	 kDUGINcApfoGGpdQlOVwZQoZrpjCSRpxWbAWuVFvpyFGLm5Az4XyzKUll31Otp6SCQg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796800727;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=JfjDp4CSEf3ohWbNQEP3b9yZa7YTezUCD13kuggJ1Nw=;
	b=Gldb+WjHhJo6jXfCs280m5H9yLwM4fna5hjs8QU3Eki8C14Hnqr59cbz63qc+5Fbk4h1
	 r9A1VKv4FgjgKpL9R+19MzOv1/ThBUMjdOTG/VQxEztZAB1hHjsZAG75ycdNhSQDvvVyh
	 r4r2Rj9KXyYzeC5XWiPkt/hrp14mlndQ/ooiNl1052qLPGmKXrHr+hW4bP2oSYjWdvgyF
	 V5W0A0wKr3fNTjoAUwuS6v6WkLt5HsdK/xRif2li6ShBMGsZ72p4aCEDnJvvn6IB2wFlP
	 2ZusFXGnr0glun4s+0g5Of8o2qvLmX+UGJlhFtlJvk3xktyJyznC9tPw5RAEABXYhJQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=bWWQKl1Z;
	arc=none smtp.remote-ip=117.135.210.4
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BBCE0606A31D
	for <xenomai@lists.linux.dev>; Wed,  9 Dec 2026 07:18:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BBCE0606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=bWWQKl1Z
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=Jf
	jDp4CSEf3ohWbNQEP3b9yZa7YTezUCD13kuggJ1Nw=; b=bWWQKl1Z8nnHBtuOrv
	ThCFrNEfGakiDNOgY38lA3Si1Y5/zb6LRR8S/Tekm1AAebJ42ZD0V51CaCURT4RC
	zVCeWdK1eNymagrAnfIe8NTQ3R2qgi900E6buG9HfGaOH+1CnHDSm6ua8TYVJ4jv
	xgjbUorbOzOVkL1jCUIj/+E6U=
Received: from debian.localdomain (unknown [])
	by gzga-smtp-mtada-g0-4 (Coremail) with SMTP id _____wDnh0XKABlrcJD4OQ--.31143S4;
	Wed, 09 Dec 2026 15:18:40 +0800 (CST)
From: Guangfeng Wang <guang_feng_wang@163.com>
To: rpm@xenomai.org,
	jan.kiszka@siemens.com
Cc: xenomai@lists.linux.dev
Subject: [PATCH 2/2] TEST ONLY: smokey: Check SCHED_QUOTA runtime accounting
Date: Wed,  9 Dec 2026 15:18:34 +0800
Message-ID: <20261209071834.35980-3-guang_feng_wang@163.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261209071834.35980-1-guang_feng_wang@163.com>
References: <20261209071834.35980-1-guang_feng_wang@163.com>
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
X-CM-TRANSID:_____wDnh0XKABlrcJD4OQ--.31143S4
X-Coremail-Antispam: 1Uf129KBjvAXoW3tFWxuF1DKw4ftryrtw45Awb_yoW8Gw4kto
	WfKFWFvw1fW3W8KF1rJFn3WF98Xwn0yFyxX3y5Cr4DJFnrZr48Ww1rJwsxJ34xJFW5GFy5
	Xa48urZIvFWIyw4fn29KB7ZKAUJUUUU8529EdanIXcx71UUUUU7v73VFW2AGmfu7bjvjm3
	AaLaJ3UbIYCTnIWIevJa73UjIFyTuYvjxUcH7KUUUUU
X-CM-SenderInfo: xjxd0wxbih0wxbzd0wi6rwjhhfrp/xtbC+hBVzmsZANAkAAAA33

The test measures the CPU usage of a SCHED_QUOTA thread across
two phases: a baseline phase and a test phase involving quota
updates to another group.

For ease of testing, this patch temporarily replaces the existing
SCHED_QUOTA test. It is not intended for merging in its current
form.

The regression test should eventually be integrated into smokey
in a suitable way while preserving the original test.

Signed-off-by: Guangfeng Wang <guang_feng_wang@163.com>
---
 testsuite/smokey/sched-quota/sched-quota.c | 381 ++++++++-------------
 1 file changed, 144 insertions(+), 237 deletions(-)

diff --git a/testsuite/smokey/sched-quota/sched-quota.c b/testsuite/smokey/sched-quota/sched-quota.c
index f9e64e37f..3051acf29 100644
--- a/testsuite/smokey/sched-quota/sched-quota.c
+++ b/testsuite/smokey/sched-quota/sched-quota.c
@@ -1,334 +1,241 @@
 /*
- * SCHED_QUOTA test.
+ * SCHED_QUOTA runtime accounting test.
  *
  * Copyright (C) Philippe Gerum <rpm@xenomai.org>
+ * Copyright (C) 2026 Guangfeng Wang <guang_feng_wang@163.com>
  *
  * Released under the terms of GPLv2.
  */
 
 #include <stdio.h>
 #include <unistd.h>
-#include <math.h>
+#include <time.h>
 #include <pthread.h>
-#include <semaphore.h>
 #include <sched.h>
 #include <errno.h>
 #include <error.h>
 #include <sys/cobalt.h>
-#include <boilerplate/time.h>
-#include <boilerplate/ancillaries.h>
-#include <copperplate/threadobj.h>
 #include <smokey/smokey.h>
 
 smokey_test_plugin(sched_quota,
-		   SMOKEY_ARGLIST(
-			   SMOKEY_INT(quota),
-			   SMOKEY_INT(threads),
-		   ),
-   "Check the SCHED_QUOTA scheduling policy. Using a pool\n"
-   "\tof SCHED_FIFO threads, the code first calibrates, by estimating how\n"
-   "\tmuch work the system under test can perform when running\n"
-   "\tuninterrupted over a second.\n\n"
-   "\tThe same thread pool is re-started afterwards, as a SCHED_QUOTA\n"
-   "\tgroup this time, which is allotted a user-definable percentage of\n"
-   "\tthe global quota interval (CONFIG_XENO_OPT_SCHED_QUOTA_PERIOD).\n"
-   "\tUsing the reference calibration value obtained by running the\n"
-   "\tSCHED_FIFO pool, the percentage of runtime consumed by the\n"
-   "\tSCHED_QUOTA group over a second is calculated.\n\n"
-   "\tA successful test shows that the effective percentage of runtime\n"
-   "\tobserved with the SCHED_QUOTA group closely matches the allotted\n"
-   "\tquota (barring rounding errors and marginal latency)."
+		   SMOKEY_NOARGS,
+   "Check for double charging of the SCHED_QUOTA runtime budget.\n"
+   "\tCompare the observed CPU usage of a quota group across two\n"
+   "\ttest phases.\n\n"
+   "\tA successful test shows that the group receives comparable\n"
+   "\tCPU time in both phases."
 );
 
-#define MAX_THREADS 8
-#define TEST_SECS   1
+#define QUOTA    60
+#define BUSY_NS  1000000LL    /* 1 ms, must be less than QUOTA% of the period */
+#define NAP_NS   100000LL     /* 0.1 ms */
+#define PHASE_NS 1000000000LL /* measure each phase for 1 s */
+#define ROUNDS   3
 
-static unsigned long long crunch_per_sec, loops_per_sec;
+static int tg_a = -1, tg_b = -1;
+static volatile int stop_b;
+static double share[2][ROUNDS]; /* [0]: baseline, [1]: trigger */
 
-static pthread_t threads[MAX_THREADS];
-
-static unsigned long counts[MAX_THREADS];
-
-static int nrthreads;
-
-static pthread_cond_t barrier;
-
-static pthread_mutex_t lock;
-
-static int started;
-
-static sem_t ready;
-
-static volatile int throttle;
-
-static unsigned long __attribute__(( noinline ))
-__do_work(unsigned long count)
+static long long now(void)
 {
-	threadobj_spin(1000);
-	return count + 1;
-}
-
-static void __attribute__(( noinline ))
-do_work(unsigned long loops, unsigned long *count_r)
-{
-	unsigned long n;
-
-	for (n = 0; n < loops; n++)
-		*count_r = __do_work(*count_r);
-}
-
-static void *thread_body(void *arg)
-{
-	unsigned long *count_r = arg, loops;
-	int oldstate, oldtype;
-
-	pthread_setcancelstate(PTHREAD_CANCEL_ENABLE, &oldstate);
-	pthread_setcanceltype(PTHREAD_CANCEL_ASYNCHRONOUS, &oldtype);
-	loops = crunch_per_sec / 100; /* yield each 10 ms runtime */
-	*count_r = 0;
-	sem_post(&ready);
-
-	pthread_mutex_lock(&lock);
-	for (;;) {
-		if (started)
-			break;
-		pthread_cond_wait(&barrier, &lock);
-	}
-	pthread_mutex_unlock(&lock);
-
-	for (;;) {
-		do_work(loops, count_r);
-		if (throttle)
-			sleep(1);
-		else if (nrthreads > 1)
-			sched_yield();
-	}
+	struct timespec ts;
 
-	return NULL;
+	clock_gettime(CLOCK_MONOTONIC, &ts);
+	return ts.tv_sec * 1000000000LL + ts.tv_nsec;
 }
 
-static void __create_quota_thread(pthread_t *tid, const char *name,
-				  int tgid, unsigned long *count_r)
+static long long cpu_ns(void)
 {
-	struct sched_param_ex param_ex;
-	pthread_attr_ex_t attr_ex;
+	struct cobalt_threadstat st;
 	int ret;
 
-	pthread_attr_init_ex(&attr_ex);
-	pthread_attr_setdetachstate_ex(&attr_ex, PTHREAD_CREATE_JOINABLE);
-	pthread_attr_setinheritsched_ex(&attr_ex, PTHREAD_EXPLICIT_SCHED);
-	pthread_attr_setschedpolicy_ex(&attr_ex, SCHED_QUOTA);
-	param_ex.sched_priority = 1;
-	param_ex.sched_quota_group = tgid;
-	pthread_attr_setschedparam_ex(&attr_ex, &param_ex);
-	ret = pthread_create_ex(tid, &attr_ex, thread_body, count_r);
+	ret = cobalt_thread_stat(0, &st);
 	if (ret)
-		error(1, ret, "pthread_create_ex(SCHED_QUOTA)");
+		error(1, -ret, "cobalt_thread_stat");
 
-	pthread_attr_destroy_ex(&attr_ex);
-	pthread_setname_np(*tid, name);
+	return st.xtime;
 }
 
-#define create_quota_thread(__tid, __label, __tgid, __count)	\
-	__create_quota_thread(&(__tid), __label, __tgid, &(__count))
-
-static void __create_fifo_thread(pthread_t *tid, const char *name,
-				 unsigned long *count_r)
+static void set_quota(int tgid, int percent)
 {
-	struct sched_param param;
-	pthread_attr_t attr;
+	union sched_config cf;
 	int ret;
 
-	pthread_attr_init(&attr);
-	pthread_attr_setdetachstate(&attr, PTHREAD_CREATE_JOINABLE);
-	pthread_attr_setinheritsched(&attr, PTHREAD_EXPLICIT_SCHED);
-	pthread_attr_setschedpolicy(&attr, SCHED_FIFO);
-	param.sched_priority = 1;
-	pthread_attr_setschedparam(&attr, &param);
-	ret = pthread_create(tid, &attr, thread_body, count_r);
+	cf.quota.op = sched_quota_set;
+	cf.quota.set.tgid = tgid;
+	cf.quota.set.quota = percent;
+	cf.quota.set.quota_peak = percent;
+	ret = sched_setconfig_np(0, SCHED_QUOTA, &cf, sched_quota_confsz());
 	if (ret)
-		error(1, ret, "pthread_create(SCHED_FIFO)");
-
-	pthread_attr_destroy(&attr);
-	pthread_setname_np(*tid, name);
+		error(1, ret, "sched_setconfig_np(set-quota, tgid=%d)", tgid);
 }
 
-#define create_fifo_thread(__tid, __label, __count)	\
-	__create_fifo_thread(&(__tid), __label, &(__count))
-
-static double run_quota(int quota)
+static int add_group(void)
 {
-	size_t len = sched_quota_confsz();
-	unsigned long long count;
 	union sched_config cf;
-	struct timespec req;
-	int ret, tgid, n;
-	double percent;
-	char label[12];
+	int ret;
 
 	cf.quota.op = sched_quota_add;
 	cf.quota.add.pshared = 0;
-	ret = sched_setconfig_np(0, SCHED_QUOTA, &cf, len);
+	ret = sched_setconfig_np(0, SCHED_QUOTA, &cf, sched_quota_confsz());
 	if (ret)
 		error(1, ret, "sched_setconfig_np(add-quota-group)");
 
-	tgid = cf.quota.info.tgid;
-	cf.quota.op = sched_quota_set;
-	cf.quota.set.quota = quota;
-	cf.quota.set.quota_peak = quota;
-	cf.quota.set.tgid = tgid;
-	ret = sched_setconfig_np(0, SCHED_QUOTA, &cf, len);
-	if (ret)
-		error(1, ret, "sched_setconfig_np(set-quota, tgid=%d)", tgid);
+	return cf.quota.info.tgid;
+}
 
-	smokey_trace("new thread group #%d on CPU0, quota sum is %d%%",
-		     tgid, cf.quota.info.quota_sum);
+static void remove_group(int tgid)
+{
+	union sched_config cf;
+	int ret;
 
-	for (n = 0; n < nrthreads; n++) {
-		snprintf(label, sizeof(label), "t%d", n);
-		create_quota_thread(threads[n], label, tgid, counts[n]);
-		sem_wait(&ready);
-	}
+	if (tgid < 0)
+		return;
 
-	pthread_mutex_lock(&lock);
-	started = 1;
-	pthread_cond_broadcast(&barrier);
-	pthread_mutex_unlock(&lock);
+	cf.quota.op = sched_quota_remove;
+	cf.quota.remove.tgid = tgid;
+	ret = sched_setconfig_np(0, SCHED_QUOTA, &cf, sched_quota_confsz());
+	if (ret)
+		error(1, ret, "sched_setconfig_np(remove-quota-group, tgid=%d)", tgid);
+}
 
-	req.tv_sec = TEST_SECS;
-	req.tv_nsec = 0;
-	clock_nanosleep(CLOCK_MONOTONIC, 0, &req, NULL);
+static void spin_for(long long ns)
+{
+	long long end = now() + ns;
 
-	for (n = 0, count = 0; n < nrthreads; n++)
-		count += counts[n];
+	while (now() < end)
+		;
+}
 
-	percent = ((double)count / TEST_SECS) * 100.0 / loops_per_sec;
+static double run_phase(int trigger)
+{
+	struct timespec nap = { 0, NAP_NS };
+	long long t0 = now(), c0 = cpu_ns();
+
+	while (now() - t0 < PHASE_NS) {
+		set_quota(tg_b, trigger ? 100 : 0);
+		set_quota(tg_b, 0);
+		spin_for(BUSY_NS);
+		clock_nanosleep(CLOCK_MONOTONIC, 0, &nap, NULL);
+	}
 
-	throttle = 1;
-	smp_wmb();
+	return ((cpu_ns() - c0) * 100.0) / (now() - t0);
+}
 
-	for (n = 0; n < nrthreads; n++) {
-		smokey_trace("done quota_thread[%d], count=%lu", n, counts[n]);
-		pthread_cancel(threads[n]);
-		pthread_join(threads[n], NULL);
-	}
+static void *thread_a(void *arg)
+{
+	int r;
 
-	cf.quota.op = sched_quota_remove;
-	cf.quota.remove.tgid = tgid;
-	ret = sched_setconfig_np(0, SCHED_QUOTA, &cf, len);
-	if (ret)
-		error(1, ret, "sched_setconfig_np(remove-quota-group)");
+	(void)arg;
 
-	return percent;
+	for (r = 0; r < ROUNDS; r++) {
+		share[0][r] = run_phase(0);
+		share[1][r] = run_phase(1);
+	}
+
+	return NULL;
 }
 
-static unsigned long long calibrate(void)
+static void *thread_b(void *arg)
 {
-	struct timespec start, end, delta;
-	const int crunch_loops = 100000;
-	unsigned long long ns, lps;
-	unsigned long count;
-	struct timespec req;
-	char label[12];
-	int n;
-
-	count = 0;
-	clock_gettime(CLOCK_MONOTONIC, &start);
-	do_work(crunch_loops, &count);
-	clock_gettime(CLOCK_MONOTONIC, &end);
-	
-	timespec_sub(&delta, &end, &start);
-	ns = delta.tv_sec * ONE_BILLION + delta.tv_nsec;
-	crunch_per_sec = (unsigned long long)((double)ONE_BILLION / (double)ns * crunch_loops);
-
-	for (n = 0; n < nrthreads; n++) {
-		snprintf(label, sizeof(label), "t%d", n);
-		create_fifo_thread(threads[n], label, counts[n]);
-		sem_wait(&ready);
-	}
+	(void)arg;
 
-	pthread_mutex_lock(&lock);
-	started = 1;
-	pthread_cond_broadcast(&barrier);
-	pthread_mutex_unlock(&lock);
+	while (!stop_b)
+		;
 
-	req.tv_sec = 1;
-	req.tv_nsec = 0;
-	clock_nanosleep(CLOCK_MONOTONIC, 0, &req, NULL);
+	return NULL;
+}
 
-	for (n = 0, lps = 0; n < nrthreads; n++)
-		lps += counts[n];
+static pthread_t create_quota_thread(void *(*fn)(void *), int tgid, int prio)
+{
+	struct sched_param_ex p = { .sched_priority = prio };
+	pthread_attr_ex_t attr;
+	pthread_t tid;
+	int ret;
 
-	throttle = 1;
-	smp_wmb();
+	p.sched_quota_group = tgid;
+	pthread_attr_init_ex(&attr);
+	pthread_attr_setdetachstate_ex(&attr, PTHREAD_CREATE_JOINABLE);
+	pthread_attr_setinheritsched_ex(&attr, PTHREAD_EXPLICIT_SCHED);
+	pthread_attr_setschedpolicy_ex(&attr, SCHED_QUOTA);
+	pthread_attr_setschedparam_ex(&attr, &p);
 
-	for (n = 0; n < nrthreads; n++) {
-		pthread_cancel(threads[n]);
-		pthread_join(threads[n], NULL);
-	}
+	ret = pthread_create_ex(&tid, &attr, fn, NULL);
+	if (ret)
+		error(1, ret, "pthread_create_ex(SCHED_QUOTA)");
 
-	started = 0;
-	throttle = 0;
+	pthread_attr_destroy_ex(&attr);
 
-	return lps;
+	return tid;
 }
 
 static int run_sched_quota(struct smokey_test *t, int argc, char *const argv[])
 {
-	pthread_t me = pthread_self();
-	int ret, quota = 0, policies;
+	pthread_t ta, tb;
 	struct sched_param param;
 	cpu_set_t affinity;
-	double effective;
+	double baseline = 0.0, observed = 0.0;
+	int ret, policies, r;
+
+	(void)t;
+	(void)argc;
+	(void)argv;
 
 	ret = cobalt_corectl(_CC_COBALT_GET_POLICIES, &policies, sizeof(policies));
 	if (ret || (policies & _CC_COBALT_SCHED_QUOTA) == 0)
 		return -ENOSYS;
-	
+
 	CPU_ZERO(&affinity);
 	CPU_SET(0, &affinity);
 	ret = sched_setaffinity(0, sizeof(affinity), &affinity);
 	if (ret)
 		error(1, errno, "sched_setaffinity");
 
-	smokey_parse_args(t, argc, argv);
-	pthread_mutex_init(&lock, NULL);
-	pthread_cond_init(&barrier, NULL);
-	sem_init(&ready, 0, 0);
-
 	param.sched_priority = 50;
-	ret = pthread_setschedparam(me, SCHED_FIFO, &param);
+	ret = pthread_setschedparam(pthread_self(), SCHED_FIFO, &param);
 	if (ret) {
 		warning("pthread_setschedparam(SCHED_FIFO, 50) failed");
 		return -ret;
 	}
 
-	if (SMOKEY_ARG_ISSET(sched_quota, quota))
-		quota = SMOKEY_ARG_INT(sched_quota, quota);
+	tg_a = add_group();
+	tg_b = add_group();
 
-	if (quota <= 0)
-		quota = 10;
+	set_quota(tg_a, QUOTA);
+	set_quota(tg_b, 100);
 
-	if (SMOKEY_ARG_ISSET(sched_quota, threads))
-		nrthreads = SMOKEY_ARG_INT(sched_quota, threads);
+	tb = create_quota_thread(thread_b, tg_b, 1);
+	set_quota(tg_b, 0);
 
-	if (nrthreads <= 0)
-		nrthreads = 3;
-	if (nrthreads > MAX_THREADS)
-		error(1, EINVAL, "max %d threads", MAX_THREADS);
+	ta = create_quota_thread(thread_a, tg_a, 2);
+	pthread_join(ta, NULL);
+	stop_b = 1;
 
-	calibrate();	/* Warming up, ignore result. */
-	loops_per_sec = calibrate();
+	/* Restore group B's budget so that thread B can exit. */
+	set_quota(tg_b, 100);
+	pthread_join(tb, NULL);
 
-	smokey_trace("calibrating: %Lu loops/sec", loops_per_sec);
+	remove_group(tg_a);
+	remove_group(tg_b);
 
-	effective = run_quota(quota);
-	smokey_trace("%d thread%s: cap=%d%%, effective=%.1f%%",
-		     nrthreads, nrthreads > 1 ? "s": "", quota, effective);
-
-	if (!smokey_on_vm && fabs(effective - (double)quota) > 1.5) {
-		smokey_warning("out of quota: %.1f%%",
-			       effective - (double)quota);
+	for (r = 0; r < ROUNDS; r++) {
+		smokey_trace("round: %d: baseline: %.1f%%, observed: %.1f%%",
+			     r + 1, share[0][r], share[1][r]);
+		baseline += share[0][r];
+		observed += share[1][r];
+	}
+	baseline /= ROUNDS;
+	observed /= ROUNDS;
+
+	smokey_trace("quota %d%%: baseline: %.1f%%, observed: %.1f%%",
+		     QUOTA, baseline, observed);
+
+	/*
+	 * Allow up to a 25% reduction from the baseline to account
+	 * for timing variability in virtual machines.
+	 */
+	if (observed < baseline * 0.75) {
+		smokey_warning("unexpected reduction in group A runtime");
 		return -EPROTO;
 	}
 
-- 
2.47.3

