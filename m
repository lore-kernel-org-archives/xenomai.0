Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798023910;
	b=XdkCxzJC8amuK9TK3xik7BdWP4MympLqKYtWUSjALKOpU+zJa+lJrRko3LU+ZM6wZieS
	 WeIvomM0/DwwDFYt4kFwB5pIlMVRqEp6yKx3s/rKLHjhvS/9wSbFBJuysjzlO1fNYb94b
	 uJbCC/F5iCfD+Nq40wb1OreU61SdmpdrMVNpTZC3qnuTBdWcXcnv3jYRtw5YY+ZSpGRsG
	 YHb440puOhP4nXGq/zNyxhZaqZ8cmW/TolQ75cKmlBbNXCUNYPf2qYb1lEjrf32w/x9zq
	 Q5+H1nDw510qTdOe6XUduXx2FXT9CgAjbMRxV1JCUAxwj9nYbQXKsD2FgjzC39HDP7w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798023910;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=Ni1cY7UiDfW1BvWZISJji5LDTHHrrCEQkIWTPQovz/M=;
	b=mI2wyTIaneUNB7dPkk4gRIOD/kU1otuzqaZ2uemzRsOC6+YFpmguHR1XTg3v79QC+c+7
	 5SiZRqZ9IbWxEbchqr2gMmNAx5gBgz/zYLH3LwsM6+MoEwf78A7a2u30WXX/QeY2qUM++
	 B4pPSYZ1ZjRkwAriSG2EMdYMLQJCMNeMyb9M0PNymgN1sjTwwU6blpBgtCdbZn6eVRnHb
	 nm68umJIWwki3YccG3gY1wzDK2f9O4AQ+UyitImxe0w+/o1RsjjPc9f8MnawMq6Rm1IE/
	 72kffUN7n9GiOnTKiDjFjDD8Ns5OWqH4n+ZtSaTqwnyKSuxWFG/PMLRNnXKfIQ/Cl1w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=googlemail.com;
	spf=pass smtp.mailfrom=googlemail.com;
	dkim=pass header.d=googlemail.com header.i=@googlemail.com header.a=rsa-sha256 header.s=20260707 header.b=GAihnYqh;
	arc=none smtp.remote-ip=209.85.218.47
Received: from mail-ej1-f47.google.com (mail-ej1-f47.google.com [209.85.218.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D4711606A31A
	for <xenomai@lists.linux.dev>; Wed, 23 Dec 2026 11:05:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D4711606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=googlemail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=googlemail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=googlemail.com header.i=@googlemail.com header.a=rsa-sha256 header.s=20260707 header.b=GAihnYqh
Received: by mail-ej1-f47.google.com with SMTP id a640c23a62f3a-c59fa9b695aso116402866b.0
        for <xenomai@lists.linux.dev>; Wed, 23 Dec 2026 03:05:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=googlemail.com; s=20260707; t=1798023908; x=1798628708; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Ni1cY7UiDfW1BvWZISJji5LDTHHrrCEQkIWTPQovz/M=;
        b=GAihnYqh6v0As1W4MjoQMhPHDLiok06Ntb7QFr/VlTbPfNlMOxiviiMulh0C/WllSF
         rJ3aqVr2S3mjs9Guh8+Hfam+gu3n+qF1eRjOa8ajMqlikxXAVvKmpU30Ou1dGtbObBBr
         MX2TGS2yodOWrK1XKx0FCItM8Ww9mylp9+HGc87+XohQinYVkvcam+mt65MEDII/3L0K
         giiKOLU5P91fMh9LtqKicfyW6csuYl7PCuAWakWZ35DvduXCk2Z+aPjVuR5WBiiZYxdu
         1NryhTrBLeqgfp3iwe4pscUEKbPyss+EtaSqNLVZ7yMXsAemMiFbIv2X+GTF2ifBVSej
         d73g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798023908; x=1798628708;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Ni1cY7UiDfW1BvWZISJji5LDTHHrrCEQkIWTPQovz/M=;
        b=HUYEGjfJPcTD0Do7WXnNIuIaWYQAQhEWR40lQ4ES9Te1+OAMFXFRpHEjgZ/RgihWXK
         g0NkePkg2TVTEojI4KkGp64NXZ7Ws7NAVJvX0/YzLH2OwMKjDUnlBz2WNlcg++d8Fkt1
         CHtx+we4XrWeplcguqQEi4nTrmAtBF4toMjottypPsA6i9j9rYNRH3QR7iObxruLE4L3
         h8h7buIBbkZWW1w3GMeJS+h27S5j6iuTV4Eiy0ieca2DHoTmbGc8MZT1mQRZt3XtbIrD
         Enc+EjsKEx6ECqPseoDJO9aOCgmEz7grKYOMoXrIzOae+l4uRZkhxEEJhTgvtVHerquX
         TKlg==
X-Gm-Message-State: AB4q+uHRiB/AAnvEJtvKVS01iw7oDhp6QsHKOfsovjxigXx95fpItr6U
	b1Jh8dkN3PESICx1L/tbiy2284Fa8JuDFLYVceZiMGPnYLSMbTtEi6oQGQk5Gg==
X-Gm-Gg: AZFdTZfkQON700KXOpx3vGdTBAukazSNG1/jMZGfZ+giyE6MDJXYlSXJR4E15+tm5eE
	xVVj1njMu/IJpKR1czDV4jddra/DPJqQ95oiw7BHzI4O0h7tXlWNdSbs8E7veZ4xLenVgbrb9jU
	oFrlNMazUWenrFVn7Cwlqas4ZsYHoEzX2EDVFLjC6CWGAuJx3l23tMet3BmXWXjw1E8uw/aghJa
	kfjbWMWv263yoldXzTB2tuhglzez8Ul560zUNxf2UPwKuCZ8wMw6LFNOqQaycWluL73RjIrS7m4
	CHEOZ2yPtYnQewUOd+8Fw5uCsp43jGTf+tdLzfR/LtnWLlSU7lcetzJUmf2eGbVMqDyR2os4OOd
	x5BtO86qUjc3BOZWpAfkx5txWWGTdF92KW55Hr0+XWZNf80Dm1tmpsNSkSfIa5B3Af09XsO2Rxu
	tc2smXr6QuTjvg0YQHym/geZYRokyAZAHHpyRyNUnm6LdI6Jgg8Wu56EYAltRPFf5HWyg9dpZDy
	bMxwC/p2TyyuGwSHFrA5FszWtmE5z6mofjmBNcX5JMrdfX4mM2sev/28Evp4i8/x6Yk+slWRj9X
	RzdRTLWhiwu0xIlrhgRVqyjZT6pYP+oQOPntIKwYkZAv9rmQcCDael+NgEgLvGbCuL5SlnSv1lC
	54wmL4zV89XNvswv0wZz0C8kByU9WIQ==
X-Received: by 2002:a17:907:3e9d:b0:c51:249f:7331 with SMTP id a640c23a62f3a-c59ea5d848dmr376304966b.1.1798023907728;
        Wed, 23 Dec 2026 03:05:07 -0800 (PST)
Received: from development2.visionsystems.local (mail.visionsystems.de. [213.209.99.202])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a6374basm321310766b.63.2026.12.23.03.05.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 03:05:07 -0800 (PST)
From: Yegor Yefremov <yegorslists@googlemail.com>
To: xenomai@lists.linux.dev
Cc: Yegor Yefremov <yegorslists@googlemail.com>,
	Jan Kiszka <jan.kiszka@siemens.com>,
	Florian Bezdeka <florian.bezdeka@siemens.com>
Subject: [PATCH v4] lib/cobalt: Introduce XN_USE_TIME64
Date: Wed, 23 Dec 2026 12:05:06 +0100
Message-Id: <20261223110506.648039-1-yegorslists@googlemail.com>
X-Mailer: git-send-email 2.34.1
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

The time64 variants of the kernel interfaces are selected either by
__USE_TIME_BITS64 alone or by __USE_TIME_BITS64 && __TIMESIZE == 32.
__TIMESIZE only exists in glibc, so on uClibc-ng with time64 support
and on 32-bit musl the vDSO, select() and clocktest paths pick the
time32 interfaces although time_t is 64-bit. Plain __USE_TIME_BITS64
is also defined on 64-bit targets, where the native interfaces are
64-bit already.

Add XN_USE_TIME64 for "64-bit time_t on a 32-bit target", falling back
to the size of long without __TIMESIZE, and use it for all of these
checks. The glibc symbol redirects (COBALT_DECL_TIME64, the _time64
variant of pthread_timedmutex_lock_interruptible_np() and the
__select64() fallback) stay glibc-only, as other C libraries provide
the time64 functions under their usual names.

On 64-bit targets the native syscalls are now used instead of the
time64 ones; both take the same 64-bit struct timespec there.
XN_USE_TIME64_SYSCALL is left alone, as the native variants of those
syscalls only accept 32-bit time structures.

Fixes: fb112c2fdc69 ("y2038: lib/cobalt: Switch vdso to gettime64")
Fixes: c2b883446b80 ("y2038: lib/cobalt: Implement necessary wrappers for y2038 support")
Assisted-by: Claude:claude-opus-5-5
Signed-off-by: Yegor Yefremov <yegorslists@googlemail.com>
---
Changes v3 -> v4:
- 1/5 and 5/5 are in next, dropped from the series.
- Fold 2/5, 3/5 and 4/5 into one patch and convert all
  __USE_TIME_BITS64 users to XN_USE_TIME64 (Florian).
- Keep the glibc symbol redirects glibc-only, and call __select64()
  in the select() fallback on glibc only (Florian).

32-bit musl is still not covered: its time64 functions are exported as
__clock_gettime64, __select_time64 etc., which the --wrap lists don't
match. That needs a musl counterpart of cobalt-glibc-time64.wrappers
and is left for a separate series.

Build-tested with Buildroot (OVERRIDE_SRCDIR on next f7d1b9b1c) for
arm uClibc-ng with and without time64, armv7 glibc 2.44 (time64 and
native libcobalt), aarch64 glibc 2.44 and aarch64 glibc 2.25. Which
path each file takes was checked per toolchain, and libcobalt.so
imports only clock_gettime/select on uClibc-ng and additionally
__clock_gettime64/__select64 on armv7 glibc. Not runtime-tested.

 include/cobalt/pthread.h                      |  2 +-
 include/cobalt/wrappers.h                     | 24 ++++++++++++++++--
 .../arch/arm/include/asm/xenomai/time.h       |  4 ++-
 .../arch/arm64/include/asm/xenomai/time.h     |  4 ++-
 .../arch/x86/include/asm/xenomai/time.h       |  4 ++-
 lib/cobalt/cond.h                             |  2 +-
 lib/cobalt/internal.c                         |  4 +--
 lib/cobalt/mq.h                               |  4 +--
 lib/cobalt/wrappers_time64.c                  | 25 +++++++++++--------
 testsuite/clocktest/clocktest.c               |  2 +-
 testsuite/smokey/y2038/syscall-tests.c        |  2 +-
 11 files changed, 54 insertions(+), 23 deletions(-)

diff --git a/include/cobalt/pthread.h b/include/cobalt/pthread.h
index b6a6d7a58..4b291baf7 100644
--- a/include/cobalt/pthread.h
+++ b/include/cobalt/pthread.h
@@ -176,7 +176,7 @@ int pthread_mutex_lock_interruptible_np(pthread_mutex_t *mutex);
 int pthread_timedmutex_lock_interruptible_np(pthread_mutex_t *mutex,
 					     const struct timespec *to);
 
-#if __USE_TIME_BITS64 && __TIMESIZE == 32
+#if defined(XN_USE_TIME64) && defined(__TIMESIZE)
 int pthread_timedmutex_lock_interruptible_np_time64(pthread_mutex_t *mutex,
 						    const struct timespec *to);
 #ifdef __REDIRECT
diff --git a/include/cobalt/wrappers.h b/include/cobalt/wrappers.h
index 9dd022a75..c238091bc 100644
--- a/include/cobalt/wrappers.h
+++ b/include/cobalt/wrappers.h
@@ -29,9 +29,29 @@
 	__typeof__(T) __STD(FN) I;                                             \
 	__typeof__(T) __WRAP(FN) I
 
-#if __USE_TIME_BITS64 && __TIMESIZE == 32
 /*
- * Make __RT() and __STD() usable in combination with time64_t related services.
+ * XN_USE_TIME64 is defined if time_t is 64-bit on a 32-bit target, i.e.
+ * the time64 variants of the kernel interfaces (syscalls, vDSO) have to
+ * be used. On 64-bit targets the native interfaces already use a 64-bit
+ * time_t. Only glibc defines __TIMESIZE, other C libraries (uClibc-ng,
+ * musl) fall back to the size of long.
+ */
+#ifdef __USE_TIME_BITS64
+#ifdef __TIMESIZE
+#if __TIMESIZE == 32
+#define XN_USE_TIME64
+#endif
+#elif __SIZEOF_LONG__ == 4
+#define XN_USE_TIME64
+#endif
+#endif
+
+#if defined(XN_USE_TIME64) && defined(__TIMESIZE)
+/*
+ * Make __RT() and __STD() usable in combination with time64_t related
+ * services: glibc provides both the time32 and the time64 variants and
+ * redirects the latter to *64 symbols, follow suit. Other C libraries
+ * only provide the time64 variants under their usual names.
  */
 #define COBALT_IMPL_TIME64(T, FN, FN_64, I)                                    \
 	COBALT_IMPL(T, FN_64, I)
diff --git a/lib/cobalt/arch/arm/include/asm/xenomai/time.h b/lib/cobalt/arch/arm/include/asm/xenomai/time.h
index c260acf46..6d452c7d1 100644
--- a/lib/cobalt/arch/arm/include/asm/xenomai/time.h
+++ b/lib/cobalt/arch/arm/include/asm/xenomai/time.h
@@ -10,9 +10,11 @@
 #ifndef _LIB_COBALT_ARM_TIME_H
 #define _LIB_COBALT_ARM_TIME_H
 
+#include <time.h>
+
 #define COBALT_VDSO_VERSION	"LINUX_2.6"
 
-#if __USE_TIME_BITS64 && __TIMESIZE == 32
+#ifdef XN_USE_TIME64
 #define COBALT_VDSO_GETTIME	"__vdso_clock_gettime64"
 #else
 #define COBALT_VDSO_GETTIME	"__vdso_clock_gettime"
diff --git a/lib/cobalt/arch/arm64/include/asm/xenomai/time.h b/lib/cobalt/arch/arm64/include/asm/xenomai/time.h
index 06992e709..6e96b1299 100644
--- a/lib/cobalt/arch/arm64/include/asm/xenomai/time.h
+++ b/lib/cobalt/arch/arm64/include/asm/xenomai/time.h
@@ -10,9 +10,11 @@
 #ifndef _LIB_COBALT_ARM64_TIME_H
 #define _LIB_COBALT_ARM64_TIME_H
 
+#include <time.h>
+
 #define COBALT_VDSO_VERSION	"LINUX_2.6.39"
 
-#if __USE_TIME_BITS64 && __TIMESIZE == 32
+#ifdef XN_USE_TIME64
 #define COBALT_VDSO_GETTIME	"__vdso_clock_gettime64"
 #else
 #define COBALT_VDSO_GETTIME	"__kernel_clock_gettime"
diff --git a/lib/cobalt/arch/x86/include/asm/xenomai/time.h b/lib/cobalt/arch/x86/include/asm/xenomai/time.h
index 36e027329..a009b37d6 100644
--- a/lib/cobalt/arch/x86/include/asm/xenomai/time.h
+++ b/lib/cobalt/arch/x86/include/asm/xenomai/time.h
@@ -10,9 +10,11 @@
 #ifndef _LIB_COBALT_X86_TIME_H
 #define _LIB_COBALT_X86_TIME_H
 
+#include <time.h>
+
 #define COBALT_VDSO_VERSION	"LINUX_2.6"
 
-#if __USE_TIME_BITS64 && __TIMESIZE == 32
+#ifdef XN_USE_TIME64
 #define COBALT_VDSO_GETTIME	"__vdso_clock_gettime64"
 #else
 #define COBALT_VDSO_GETTIME	"__vdso_clock_gettime"
diff --git a/lib/cobalt/cond.h b/lib/cobalt/cond.h
index 88b252cb7..fc4a0e000 100644
--- a/lib/cobalt/cond.h
+++ b/lib/cobalt/cond.h
@@ -73,7 +73,7 @@ static inline int do_sc_cond_wait_prologue(struct cobalt_cond_shadow *cnd,
 					   int *err, int timed,
 					   const struct timespec *abstime)
 {
-#ifdef __USE_TIME_BITS64
+#ifdef XN_USE_TIME64
 	long sc_nr = sc_cobalt_cond_wait_prologue64;
 #else
 	long sc_nr = sc_cobalt_cond_wait_prologue;
diff --git a/lib/cobalt/internal.c b/lib/cobalt/internal.c
index dd3da0855..536ef1190 100644
--- a/lib/cobalt/internal.c
+++ b/lib/cobalt/internal.c
@@ -255,7 +255,7 @@ int cobalt_monitor_wait(cobalt_monitor_t *mon, int event,
 
 	pthread_setcanceltype(PTHREAD_CANCEL_ASYNCHRONOUS, &oldtype);
 
-#ifdef __USE_TIME_BITS64
+#ifdef XN_USE_TIME64
 	ret = XENOMAI_SYSCALL4(sc_cobalt_monitor_wait64, mon, event, ts,
 			       &opret);
 #else
@@ -480,7 +480,7 @@ int cobalt_event_wait(cobalt_event_t *event,
 
 	pthread_setcanceltype(PTHREAD_CANCEL_ASYNCHRONOUS, &oldtype);
 
-#ifdef __USE_TIME_BITS64
+#ifdef XN_USE_TIME64
 	ret = XENOMAI_SYSCALL5(sc_cobalt_event_wait64,
 			       event, bits, bits_r, mode, timeout);
 #else
diff --git a/lib/cobalt/mq.h b/lib/cobalt/mq.h
index 82d18f6fb..f41a479b7 100644
--- a/lib/cobalt/mq.h
+++ b/lib/cobalt/mq.h
@@ -15,7 +15,7 @@ static inline int __do_mq_timedreceive(mqd_t q, char *buffer, ssize_t *len,
 				       unsigned int *prio,
 				       const struct timespec *timeout)
 {
-#ifdef __USE_TIME_BITS64
+#ifdef XN_USE_TIME64
 	long sc_nr = sc_cobalt_mq_timedreceive64;
 #else
 	long sc_nr = sc_cobalt_mq_timedreceive;
@@ -27,7 +27,7 @@ static inline int __do_mq_timedreceive(mqd_t q, char *buffer, ssize_t *len,
 static inline int __do_mq_timesend(mqd_t q, const char *buffer, size_t len,
 				   unsigned int prio, const struct timespec *to)
 {
-#ifdef __USE_TIME_BITS64
+#ifdef XN_USE_TIME64
 	long sc_nr = sc_cobalt_mq_timedsend64;
 #else
 	long sc_nr = sc_cobalt_mq_timedsend;
diff --git a/lib/cobalt/wrappers_time64.c b/lib/cobalt/wrappers_time64.c
index 024d22704..05e16b56e 100644
--- a/lib/cobalt/wrappers_time64.c
+++ b/lib/cobalt/wrappers_time64.c
@@ -65,7 +65,7 @@ COBALT_IMPL_TIME64(int, clock_getres, __clock_getres64,
 {
 	int ret;
 
-#ifdef __USE_TIME_BITS64
+#ifdef XN_USE_TIME64
 	ret = -XENOMAI_SYSCALL2(sc_cobalt_clock_getres64, clock_id, tp);
 #else
 	ret = -XENOMAI_SYSCALL2(sc_cobalt_clock_getres, clock_id, tp);
@@ -81,7 +81,7 @@ COBALT_IMPL_TIME64(int, clock_getres, __clock_getres64,
 
 static int __do_clock_gettime(clockid_t clock_id, struct timespec *tp)
 {
-#ifdef __USE_TIME_BITS64
+#ifdef XN_USE_TIME64
 	return -XENOMAI_SYSCALL2(sc_cobalt_clock_gettime64, clock_id, tp);
 #else
 	return -XENOMAI_SYSCALL2(sc_cobalt_clock_gettime, clock_id, tp);
@@ -177,7 +177,7 @@ COBALT_IMPL_TIME64(int, clock_settime, __clock_settime64,
 	if (clock_id == CLOCK_REALTIME)
 		return __STD(clock_settime(CLOCK_REALTIME, tp));
 
-#ifdef __USE_TIME_BITS64
+#ifdef XN_USE_TIME64
 	ret = -XENOMAI_SYSCALL2(sc_cobalt_clock_settime64, clock_id, tp);
 #else
 	ret = -XENOMAI_SYSCALL2(sc_cobalt_clock_settime, clock_id, tp);
@@ -262,7 +262,7 @@ COBALT_IMPL_TIME64(int, clock_nanosleep, __clock_nanosleep_time64,
 
 	pthread_setcanceltype(PTHREAD_CANCEL_ASYNCHRONOUS, &oldtype);
 
-#ifdef __USE_TIME_BITS64
+#ifdef XN_USE_TIME64
 	ret = -XENOMAI_SYSCALL4(sc_cobalt_clock_nanosleep64, clock_id, flags,
 				rqtp, rmtp);
 #else
@@ -651,7 +651,7 @@ static int __pthread_mutex_timedlock(pthread_mutex_t *mutex,
 		}
 	}
 
-#ifdef __USE_TIME_BITS64
+#ifdef XN_USE_TIME64
 	ret = XENOMAI_SYSCALL2(sc_cobalt_mutex_timedlock64, _mutex, to);
 #else
 	ret = XENOMAI_SYSCALL2(sc_cobalt_mutex_timedlock, _mutex, to);
@@ -683,7 +683,7 @@ COBALT_IMPL_TIME64(int, pthread_mutex_timedlock, __pthread_mutex_timedlock64,
 	return ret;
 }
 
-#if __USE_TIME_BITS64 && __TIMESIZE == 32
+#if defined(XN_USE_TIME64) && defined(__TIMESIZE)
 int pthread_timedmutex_lock_interruptible_np_time64(pthread_mutex_t *mutex,
 						    const struct timespec *to)
 {
@@ -723,7 +723,7 @@ COBALT_IMPL_TIME64(int, recvmmsg, __recvmmsg64,
 
 	pthread_setcanceltype(PTHREAD_CANCEL_ASYNCHRONOUS, &oldtype);
 
-#ifdef __USE_TIME_BITS64
+#ifdef XN_USE_TIME64
 	ret = XENOMAI_SYSCALL5(sc_cobalt_recvmmsg64, fd, msgvec, vlen, flags,
 			       timeout);
 #else
@@ -768,7 +768,7 @@ COBALT_IMPL_TIME64(int, setsockopt, __setsockopt64,
 	return __STD(setsockopt(fd, level, optname, optval, optlen));
 }
 
-#if __USE_TIME_BITS64 && __TIMESIZE == 32
+#ifdef XN_USE_TIME64
 
 #define USEC_PER_SEC	1000000L
 #define NSEC_PER_USEC	1000L
@@ -805,8 +805,13 @@ static inline int do_select(int __nfds, fd_set *__restrict __readfds,
 	pthread_setcanceltype(oldtype, NULL);
 
 	if (err == -EADV || err == -EPERM || err == -ENOSYS) {
+#ifdef __TIMESIZE
 		err = __STD(__select64(__nfds, __readfds, __writefds,
 				       __exceptfds, __timeout));
+#else
+		err = __STD(select(__nfds, __readfds, __writefds,
+				   __exceptfds, __timeout));
+#endif
 	} else if (__timeout) {
 		__timeout->tv_sec = to.tv_sec;
 		__timeout->tv_usec = to.tv_nsec / 1000;
@@ -900,7 +905,7 @@ COBALT_IMPL_TIME64(int, sem_timedwait, __sem_timedwait64,
 
 	pthread_setcanceltype(PTHREAD_CANCEL_ASYNCHRONOUS, &oldtype);
 
-#ifdef __USE_TIME_BITS64
+#ifdef XN_USE_TIME64
 	ret = XENOMAI_SYSCALL2(sc_cobalt_sem_timedwait64, _sem, abs_timeout);
 #else
 	ret = XENOMAI_SYSCALL2(sc_cobalt_sem_timedwait, _sem, abs_timeout);
@@ -924,7 +929,7 @@ COBALT_IMPL_TIME64(int, sigtimedwait, __sigtimedwait64,
 
 	pthread_setcanceltype(PTHREAD_CANCEL_ASYNCHRONOUS, &oldtype);
 
-#ifdef __USE_TIME_BITS64
+#ifdef XN_USE_TIME64
 	ret = XENOMAI_SYSCALL3(sc_cobalt_sigtimedwait64, set, si, timeout);
 #else
 	ret = XENOMAI_SYSCALL3(sc_cobalt_sigtimedwait, set, si, timeout);
diff --git a/testsuite/clocktest/clocktest.c b/testsuite/clocktest/clocktest.c
index 283d33ccd..92025e630 100644
--- a/testsuite/clocktest/clocktest.c
+++ b/testsuite/clocktest/clocktest.c
@@ -86,7 +86,7 @@ static inline uint64_t read_reference_clock(void)
 	 * Make sure we do not pick the vsyscall variant. It won't
 	 * switch us into secondary mode and can easily deadlock.
 	 */
-#if __USE_TIME_BITS64 && __TIMESIZE == 32
+#ifdef XN_USE_TIME64
 	syscall(SYS_clock_gettime64, CLOCK_REALTIME, &ts);
 #else
 	syscall(SYS_clock_gettime, CLOCK_REALTIME, &ts);
diff --git a/testsuite/smokey/y2038/syscall-tests.c b/testsuite/smokey/y2038/syscall-tests.c
index d03225224..c0dff7da7 100644
--- a/testsuite/smokey/y2038/syscall-tests.c
+++ b/testsuite/smokey/y2038/syscall-tests.c
@@ -1576,7 +1576,7 @@ out:
 
 static int test_function_wrapping(void)
 {
-#ifndef __USE_TIME_BITS64
+#ifndef XN_USE_TIME64
 	/*
 	 * We're testing some functions here that are wrapped only for 32 bit
 	 * applications with y2038 support enabled. If that's not the case we
-- 
2.34.1

