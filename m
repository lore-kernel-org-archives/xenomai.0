Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.136.64.228
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798027439;
	b=xAjkOcTV5xe3X/gZjiaoWdOYql3WCynHGXKf2my+lC5rPiZWFS30ECTvfSj6crerF5vj
	 ITUm/ugrsYmRMZ0unpGVl2o8VDKxQ49BoQf3cKrOmdOLHs5aG1q7pm6eH7RaZbwdZqmpN
	 SVefJCQo9VAVJmvepAHhQfdNLZhpTsUmYrBe/+JKDmIAWgJBR1ra7iLhKwgu5FeCAI/3O
	 /DW+C8w6oB5lHXaNMibmv9s0R4RtTuOEaDwK8Ta3IsY3CMkN+zOCnhTuu4Uk5gAstQf4S
	 PZ4+/8pvOgQXve6azrqV3U6t4L52r5g53+ZumegIJs0sx65oY6LrjyZ+ykiirwORljQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798027439;
	h=DMARC-Filter:Received:DKIM-Signature:Message-ID:Subject:From:To:Cc:
	 Date:In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:X-Flowmailer-Platform:Feedback-ID;
	bh=9a3Ldlln/W4q+Nc7Uc1lvxubLLySmn9J+kT2sam+96U=;
	b=RjRAj9uTdgzhz0Gk5fzlquG0UM/d6dXBhUPFzXDPNkqShSf03iJWjOtY03wiQPuW+jz8
	 CkVFYKvIuMD+h+P+I1WNZaiqNA7nTTulXoCRmJZjmLqApzf3vpo5NCGrM8TgIEa5SuFPX
	 N91i54TMrPzoTn2AQ59jpwuvDbex34kIYpHfOAaiYsSfpl2Yvltn0hnS2kSmMbsCiBoQT
	 S1obk+A5nuMUed88KieTuAINYD+IEufj7XbLEdI78fekJt654mi6/3qCAucHQ5Y8FEeBL
	 SJSndI0YY1G6kLj44M+HGBHbFlsLvsjXe9w3C6n4s2w7Ej0i6Q4hrGaZxql8UYKkErQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=siemens.com;
	spf=pass smtp.mailfrom=rts-flowmailer.siemens.com;
	dkim=pass header.d=siemens.com header.i=florian.bezdeka@siemens.com header.a=rsa-sha256 header.s=fm2 header.b=DI2mroEN;
	arc=none smtp.remote-ip=185.136.64.228
Received: from mta-64-228.siemens.flowmailer.net (mta-64-228.siemens.flowmailer.net [185.136.64.228])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0AB81606A31A
	for <xenomai@lists.linux.dev>; Wed, 23 Dec 2026 12:03:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0AB81606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=siemens.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=rts-flowmailer.siemens.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=siemens.com header.i=florian.bezdeka@siemens.com header.a=rsa-sha256 header.s=fm2 header.b=DI2mroEN
Received: by mta-64-228.siemens.flowmailer.net with ESMTPSA id 202612231203485d9df4bf0f000207d2
        for <xenomai@lists.linux.dev>;
        Wed, 23 Dec 2026 13:03:48 +0100
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; s=fm2;
 d=siemens.com; i=florian.bezdeka@siemens.com;
 h=from:from:sender:to:to:cc:cc:subject:subject:content-type:content-type:content-transfer-encoding:content-transfer-encoding:References:In-Reply-To:Date:Message-ID:MIME-Version;
 bh=9a3Ldlln/W4q+Nc7Uc1lvxubLLySmn9J+kT2sam+96U=;
 b=DI2mroEN/2Er2DWkK+uNGJx1+YOP3EHmjWsr3DVmDfNnjBYy7ubLgmKTLq0zgn2U9N4uk4
 Okc24ykN9EXqHewuIeF1BMPT/B2LoiCzJwitgr3VeoqvxKyKzXEoiWG9pqlmAOO4CyFfGwTy
 eL+0TbYLnTpu6IWAedS1b0g+VE3Og5eWJHlXDe+aqz3SDWpXsLsZtQ64mCssK4G92NA1tHHp
 HBItyulwXgiAJnDDoigebY5NmJCLvp1udpAzDEMY4uDFeR7SpAti/ED10Zq3v/w29ylz8Xas
 AmYhZvoShJPOrOaGQ5g2eTL0E5Btm8GepVo1P9CZC1MAAIfVVwZ/dLBg==;
Message-ID: <9111557abd46ed79ae1f7ff009652737c1f258d4.camel@siemens.com>
Subject: Re: [PATCH v4] lib/cobalt: Introduce XN_USE_TIME64
From: Florian Bezdeka <florian.bezdeka@siemens.com>
To: Yegor Yefremov <yegorslists@googlemail.com>, xenomai@lists.linux.dev
Cc: Jan Kiszka <jan.kiszka@siemens.com>
Date: Wed, 23 Dec 2026 13:03:47 +0100
In-Reply-To: <20261223110506.648039-1-yegorslists@googlemail.com>
References: <20261223110506.648039-1-yegorslists@googlemail.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: xenomai@lists.linux.dev
List-Id: <xenomai.lists.linux.dev>
List-Post: <mailto:xenomai@lists.linux.dev>
List-Help: <mailto:xenomai+help@lists.linux.dev>
List-Subscribe: <mailto:xenomai+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:xenomai+unsubscribe@lists.linux.dev>
List-Owner: <mailto:xenomai+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
X-Flowmailer-Platform: Siemens
Feedback-ID: 519:519-68982:519-21489:flowmailer

Hi Yegor,

On Wed, 2026-12-23 at 12:05 +0100, Yegor Yefremov wrote:
> The time64 variants of the kernel interfaces are selected either by
> __USE_TIME_BITS64 alone or by __USE_TIME_BITS64 && __TIMESIZE =3D=3D 32.
> __TIMESIZE only exists in glibc, so on uClibc-ng with time64 support
> and on 32-bit musl the vDSO, select() and clocktest paths pick the
> time32 interfaces although time_t is 64-bit. Plain __USE_TIME_BITS64
> is also defined on 64-bit targets, where the native interfaces are
> 64-bit already.
>=20
> Add XN_USE_TIME64 for "64-bit time_t on a 32-bit target", falling back
> to the size of long without __TIMESIZE, and use it for all of these
> checks. The glibc symbol redirects (COBALT_DECL_TIME64, the _time64
> variant of pthread_timedmutex_lock_interruptible_np() and the
> __select64() fallback) stay glibc-only, as other C libraries provide
> the time64 functions under their usual names.
>=20
> On 64-bit targets the native syscalls are now used instead of the
> time64 ones; both take the same 64-bit struct timespec there.
> XN_USE_TIME64_SYSCALL is left alone, as the native variants of those
> syscalls only accept 32-bit time structures.
>=20
> Fixes: fb112c2fdc69 ("y2038: lib/cobalt: Switch vdso to gettime64")
> Fixes: c2b883446b80 ("y2038: lib/cobalt: Implement necessary wrappers for=
 y2038 support")
> Assisted-by: Claude:claude-opus-5-5
> Signed-off-by: Yegor Yefremov <yegorslists@googlemail.com>
> ---
> Changes v3 -> v4:
> - 1/5 and 5/5 are in next, dropped from the series.
> - Fold 2/5, 3/5 and 4/5 into one patch and convert all
>   __USE_TIME_BITS64 users to XN_USE_TIME64 (Florian).
> - Keep the glibc symbol redirects glibc-only, and call __select64()
>   in the select() fallback on glibc only (Florian).
>=20
> 32-bit musl is still not covered: its time64 functions are exported as
> __clock_gettime64, __select_time64 etc., which the --wrap lists don't
> match. That needs a musl counterpart of cobalt-glibc-time64.wrappers
> and is left for a separate series.
>=20
> Build-tested with Buildroot (OVERRIDE_SRCDIR on next f7d1b9b1c) for
> arm uClibc-ng with and without time64, armv7 glibc 2.44 (time64 and
> native libcobalt), aarch64 glibc 2.44 and aarch64 glibc 2.25. Which
> path each file takes was checked per toolchain, and libcobalt.so
> imports only clock_gettime/select on uClibc-ng and additionally
> __clock_gettime64/__select64 on armv7 glibc. Not runtime-tested.
>=20
>  include/cobalt/pthread.h                      |  2 +-
>  include/cobalt/wrappers.h                     | 24 ++++++++++++++++--
>  .../arch/arm/include/asm/xenomai/time.h       |  4 ++-
>  .../arch/arm64/include/asm/xenomai/time.h     |  4 ++-
>  .../arch/x86/include/asm/xenomai/time.h       |  4 ++-
>  lib/cobalt/cond.h                             |  2 +-
>  lib/cobalt/internal.c                         |  4 +--
>  lib/cobalt/mq.h                               |  4 +--
>  lib/cobalt/wrappers_time64.c                  | 25 +++++++++++--------
>  testsuite/clocktest/clocktest.c               |  2 +-
>  testsuite/smokey/y2038/syscall-tests.c        |  2 +-
>  11 files changed, 54 insertions(+), 23 deletions(-)
>=20
> diff --git a/include/cobalt/pthread.h b/include/cobalt/pthread.h
> index b6a6d7a58..4b291baf7 100644
> --- a/include/cobalt/pthread.h
> +++ b/include/cobalt/pthread.h
> @@ -176,7 +176,7 @@ int pthread_mutex_lock_interruptible_np(pthread_mutex=
_t *mutex);
>  int pthread_timedmutex_lock_interruptible_np(pthread_mutex_t *mutex,
>  =09=09=09=09=09     const struct timespec *to);
> =20
> -#if __USE_TIME_BITS64 && __TIMESIZE =3D=3D 32
> +#if defined(XN_USE_TIME64) && defined(__TIMESIZE)
>  int pthread_timedmutex_lock_interruptible_np_time64(pthread_mutex_t *mut=
ex,
>  =09=09=09=09=09=09    const struct timespec *to);

Why did you keep the __TIMESIZE part here?

>  #ifdef __REDIRECT
> diff --git a/include/cobalt/wrappers.h b/include/cobalt/wrappers.h
> index 9dd022a75..c238091bc 100644
> --- a/include/cobalt/wrappers.h
> +++ b/include/cobalt/wrappers.h
> @@ -29,9 +29,29 @@
>  =09__typeof__(T) __STD(FN) I;                                           =
  \
>  =09__typeof__(T) __WRAP(FN) I
> =20
> -#if __USE_TIME_BITS64 && __TIMESIZE =3D=3D 32
>  /*
> - * Make __RT() and __STD() usable in combination with time64_t related s=
ervices.
> + * XN_USE_TIME64 is defined if time_t is 64-bit on a 32-bit target, i.e.
> + * the time64 variants of the kernel interfaces (syscalls, vDSO) have to
> + * be used. On 64-bit targets the native interfaces already use a 64-bit
> + * time_t. Only glibc defines __TIMESIZE, other C libraries (uClibc-ng,
> + * musl) fall back to the size of long.
> + */
> +#ifdef __USE_TIME_BITS64
> +#ifdef __TIMESIZE
> +#if __TIMESIZE =3D=3D 32
> +#define XN_USE_TIME64
> +#endif
> +#elif __SIZEOF_LONG__ =3D=3D 4
> +#define XN_USE_TIME64
> +#endif
> +#endif
> +
> +#if defined(XN_USE_TIME64) && defined(__TIMESIZE)

Same here.

The idea was to only use XN_USE_TIME64, everywhere, consistently,
whenever time64_t support was requested / is necessary.

> +/*
> + * Make __RT() and __STD() usable in combination with time64_t related
> + * services: glibc provides both the time32 and the time64 variants and
> + * redirects the latter to *64 symbols, follow suit. Other C libraries
> + * only provide the time64 variants under their usual names.
>   */
>  #define COBALT_IMPL_TIME64(T, FN, FN_64, I)                             =
       \
>  =09COBALT_IMPL(T, FN_64, I)
> diff --git a/lib/cobalt/arch/arm/include/asm/xenomai/time.h b/lib/cobalt/=
arch/arm/include/asm/xenomai/time.h
> index c260acf46..6d452c7d1 100644
> --- a/lib/cobalt/arch/arm/include/asm/xenomai/time.h
> +++ b/lib/cobalt/arch/arm/include/asm/xenomai/time.h
> @@ -10,9 +10,11 @@
>  #ifndef _LIB_COBALT_ARM_TIME_H
>  #define _LIB_COBALT_ARM_TIME_H
> =20
> +#include <time.h>
> +

Why is that necessary? Because of __TIMESIZE in the glibc case?
As that is now included per-arch we should most likely move it to the
file that actually uses something from time.h. wrappers.h?

>  #define COBALT_VDSO_VERSION=09"LINUX_2.6"
> =20
> -#if __USE_TIME_BITS64 && __TIMESIZE =3D=3D 32
> +#ifdef XN_USE_TIME64
>  #define COBALT_VDSO_GETTIME=09"__vdso_clock_gettime64"
>  #else
>  #define COBALT_VDSO_GETTIME=09"__vdso_clock_gettime"
> diff --git a/lib/cobalt/arch/arm64/include/asm/xenomai/time.h b/lib/cobal=
t/arch/arm64/include/asm/xenomai/time.h
> index 06992e709..6e96b1299 100644
> --- a/lib/cobalt/arch/arm64/include/asm/xenomai/time.h
> +++ b/lib/cobalt/arch/arm64/include/asm/xenomai/time.h
> @@ -10,9 +10,11 @@
>  #ifndef _LIB_COBALT_ARM64_TIME_H
>  #define _LIB_COBALT_ARM64_TIME_H
> =20
> +#include <time.h>
> +
>  #define COBALT_VDSO_VERSION=09"LINUX_2.6.39"
> =20
> -#if __USE_TIME_BITS64 && __TIMESIZE =3D=3D 32
> +#ifdef XN_USE_TIME64
>  #define COBALT_VDSO_GETTIME=09"__vdso_clock_gettime64"
>  #else
>  #define COBALT_VDSO_GETTIME=09"__kernel_clock_gettime"
> diff --git a/lib/cobalt/arch/x86/include/asm/xenomai/time.h b/lib/cobalt/=
arch/x86/include/asm/xenomai/time.h
> index 36e027329..a009b37d6 100644
> --- a/lib/cobalt/arch/x86/include/asm/xenomai/time.h
> +++ b/lib/cobalt/arch/x86/include/asm/xenomai/time.h
> @@ -10,9 +10,11 @@
>  #ifndef _LIB_COBALT_X86_TIME_H
>  #define _LIB_COBALT_X86_TIME_H
> =20
> +#include <time.h>
> +
>  #define COBALT_VDSO_VERSION=09"LINUX_2.6"
> =20
> -#if __USE_TIME_BITS64 && __TIMESIZE =3D=3D 32
> +#ifdef XN_USE_TIME64

It seems we can remove the __TIMESIZE part, so wondering why there are
leftovers.

>  #define COBALT_VDSO_GETTIME=09"__vdso_clock_gettime64"
>  #else
>  #define COBALT_VDSO_GETTIME=09"__vdso_clock_gettime"
> diff --git a/lib/cobalt/cond.h b/lib/cobalt/cond.h
> index 88b252cb7..fc4a0e000 100644
> --- a/lib/cobalt/cond.h
> +++ b/lib/cobalt/cond.h
> @@ -73,7 +73,7 @@ static inline int do_sc_cond_wait_prologue(struct cobal=
t_cond_shadow *cnd,
>  =09=09=09=09=09   int *err, int timed,
>  =09=09=09=09=09   const struct timespec *abstime)
>  {
> -#ifdef __USE_TIME_BITS64
> +#ifdef XN_USE_TIME64
>  =09long sc_nr =3D sc_cobalt_cond_wait_prologue64;
>  #else
>  =09long sc_nr =3D sc_cobalt_cond_wait_prologue;
> diff --git a/lib/cobalt/internal.c b/lib/cobalt/internal.c
> index dd3da0855..536ef1190 100644
> --- a/lib/cobalt/internal.c
> +++ b/lib/cobalt/internal.c
> @@ -255,7 +255,7 @@ int cobalt_monitor_wait(cobalt_monitor_t *mon, int ev=
ent,
> =20
>  =09pthread_setcanceltype(PTHREAD_CANCEL_ASYNCHRONOUS, &oldtype);
> =20
> -#ifdef __USE_TIME_BITS64
> +#ifdef XN_USE_TIME64
>  =09ret =3D XENOMAI_SYSCALL4(sc_cobalt_monitor_wait64, mon, event, ts,
>  =09=09=09       &opret);
>  #else
> @@ -480,7 +480,7 @@ int cobalt_event_wait(cobalt_event_t *event,
> =20
>  =09pthread_setcanceltype(PTHREAD_CANCEL_ASYNCHRONOUS, &oldtype);
> =20
> -#ifdef __USE_TIME_BITS64
> +#ifdef XN_USE_TIME64
>  =09ret =3D XENOMAI_SYSCALL5(sc_cobalt_event_wait64,
>  =09=09=09       event, bits, bits_r, mode, timeout);
>  #else
> diff --git a/lib/cobalt/mq.h b/lib/cobalt/mq.h
> index 82d18f6fb..f41a479b7 100644
> --- a/lib/cobalt/mq.h
> +++ b/lib/cobalt/mq.h
> @@ -15,7 +15,7 @@ static inline int __do_mq_timedreceive(mqd_t q, char *b=
uffer, ssize_t *len,
>  =09=09=09=09       unsigned int *prio,
>  =09=09=09=09       const struct timespec *timeout)
>  {
> -#ifdef __USE_TIME_BITS64
> +#ifdef XN_USE_TIME64
>  =09long sc_nr =3D sc_cobalt_mq_timedreceive64;
>  #else
>  =09long sc_nr =3D sc_cobalt_mq_timedreceive;
> @@ -27,7 +27,7 @@ static inline int __do_mq_timedreceive(mqd_t q, char *b=
uffer, ssize_t *len,
>  static inline int __do_mq_timesend(mqd_t q, const char *buffer, size_t l=
en,
>  =09=09=09=09   unsigned int prio, const struct timespec *to)
>  {
> -#ifdef __USE_TIME_BITS64
> +#ifdef XN_USE_TIME64
>  =09long sc_nr =3D sc_cobalt_mq_timedsend64;
>  #else
>  =09long sc_nr =3D sc_cobalt_mq_timedsend;
> diff --git a/lib/cobalt/wrappers_time64.c b/lib/cobalt/wrappers_time64.c
> index 024d22704..05e16b56e 100644
> --- a/lib/cobalt/wrappers_time64.c
> +++ b/lib/cobalt/wrappers_time64.c
> @@ -65,7 +65,7 @@ COBALT_IMPL_TIME64(int, clock_getres, __clock_getres64,
>  {
>  =09int ret;
> =20
> -#ifdef __USE_TIME_BITS64
> +#ifdef XN_USE_TIME64
>  =09ret =3D -XENOMAI_SYSCALL2(sc_cobalt_clock_getres64, clock_id, tp);
>  #else
>  =09ret =3D -XENOMAI_SYSCALL2(sc_cobalt_clock_getres, clock_id, tp);
> @@ -81,7 +81,7 @@ COBALT_IMPL_TIME64(int, clock_getres, __clock_getres64,
> =20
>  static int __do_clock_gettime(clockid_t clock_id, struct timespec *tp)
>  {
> -#ifdef __USE_TIME_BITS64
> +#ifdef XN_USE_TIME64
>  =09return -XENOMAI_SYSCALL2(sc_cobalt_clock_gettime64, clock_id, tp);
>  #else
>  =09return -XENOMAI_SYSCALL2(sc_cobalt_clock_gettime, clock_id, tp);
> @@ -177,7 +177,7 @@ COBALT_IMPL_TIME64(int, clock_settime, __clock_settim=
e64,
>  =09if (clock_id =3D=3D CLOCK_REALTIME)
>  =09=09return __STD(clock_settime(CLOCK_REALTIME, tp));
> =20
> -#ifdef __USE_TIME_BITS64
> +#ifdef XN_USE_TIME64
>  =09ret =3D -XENOMAI_SYSCALL2(sc_cobalt_clock_settime64, clock_id, tp);
>  #else
>  =09ret =3D -XENOMAI_SYSCALL2(sc_cobalt_clock_settime, clock_id, tp);
> @@ -262,7 +262,7 @@ COBALT_IMPL_TIME64(int, clock_nanosleep, __clock_nano=
sleep_time64,
> =20
>  =09pthread_setcanceltype(PTHREAD_CANCEL_ASYNCHRONOUS, &oldtype);
> =20
> -#ifdef __USE_TIME_BITS64
> +#ifdef XN_USE_TIME64
>  =09ret =3D -XENOMAI_SYSCALL4(sc_cobalt_clock_nanosleep64, clock_id, flag=
s,
>  =09=09=09=09rqtp, rmtp);
>  #else
> @@ -651,7 +651,7 @@ static int __pthread_mutex_timedlock(pthread_mutex_t =
*mutex,
>  =09=09}
>  =09}
> =20
> -#ifdef __USE_TIME_BITS64
> +#ifdef XN_USE_TIME64
>  =09ret =3D XENOMAI_SYSCALL2(sc_cobalt_mutex_timedlock64, _mutex, to);
>  #else
>  =09ret =3D XENOMAI_SYSCALL2(sc_cobalt_mutex_timedlock, _mutex, to);
> @@ -683,7 +683,7 @@ COBALT_IMPL_TIME64(int, pthread_mutex_timedlock, __pt=
hread_mutex_timedlock64,
>  =09return ret;
>  }
> =20
> -#if __USE_TIME_BITS64 && __TIMESIZE =3D=3D 32
> +#if defined(XN_USE_TIME64) && defined(__TIMESIZE)
>  int pthread_timedmutex_lock_interruptible_np_time64(pthread_mutex_t *mut=
ex,
>  =09=09=09=09=09=09    const struct timespec *to)
>  {
> @@ -723,7 +723,7 @@ COBALT_IMPL_TIME64(int, recvmmsg, __recvmmsg64,
> =20
>  =09pthread_setcanceltype(PTHREAD_CANCEL_ASYNCHRONOUS, &oldtype);
> =20
> -#ifdef __USE_TIME_BITS64
> +#ifdef XN_USE_TIME64
>  =09ret =3D XENOMAI_SYSCALL5(sc_cobalt_recvmmsg64, fd, msgvec, vlen, flag=
s,
>  =09=09=09       timeout);
>  #else
> @@ -768,7 +768,7 @@ COBALT_IMPL_TIME64(int, setsockopt, __setsockopt64,
>  =09return __STD(setsockopt(fd, level, optname, optval, optlen));
>  }
> =20
> -#if __USE_TIME_BITS64 && __TIMESIZE =3D=3D 32
> +#ifdef XN_USE_TIME64
> =20
>  #define USEC_PER_SEC=091000000L
>  #define NSEC_PER_USEC=091000L
> @@ -805,8 +805,13 @@ static inline int do_select(int __nfds, fd_set *__re=
strict __readfds,
>  =09pthread_setcanceltype(oldtype, NULL);
> =20
>  =09if (err =3D=3D -EADV || err =3D=3D -EPERM || err =3D=3D -ENOSYS) {
> +#ifdef __TIMESIZE
>  =09=09err =3D __STD(__select64(__nfds, __readfds, __writefds,
>  =09=09=09=09       __exceptfds, __timeout));
> +#else
> +=09=09err =3D __STD(select(__nfds, __readfds, __writefds,
> +=09=09=09=09   __exceptfds, __timeout));
> +#endif
>  =09} else if (__timeout) {
>  =09=09__timeout->tv_sec =3D to.tv_sec;
>  =09=09__timeout->tv_usec =3D to.tv_nsec / 1000;
> @@ -900,7 +905,7 @@ COBALT_IMPL_TIME64(int, sem_timedwait, __sem_timedwai=
t64,
> =20
>  =09pthread_setcanceltype(PTHREAD_CANCEL_ASYNCHRONOUS, &oldtype);
> =20
> -#ifdef __USE_TIME_BITS64
> +#ifdef XN_USE_TIME64
>  =09ret =3D XENOMAI_SYSCALL2(sc_cobalt_sem_timedwait64, _sem, abs_timeout=
);
>  #else
>  =09ret =3D XENOMAI_SYSCALL2(sc_cobalt_sem_timedwait, _sem, abs_timeout);
> @@ -924,7 +929,7 @@ COBALT_IMPL_TIME64(int, sigtimedwait, __sigtimedwait6=
4,
> =20
>  =09pthread_setcanceltype(PTHREAD_CANCEL_ASYNCHRONOUS, &oldtype);
> =20
> -#ifdef __USE_TIME_BITS64
> +#ifdef XN_USE_TIME64
>  =09ret =3D XENOMAI_SYSCALL3(sc_cobalt_sigtimedwait64, set, si, timeout);
>  #else
>  =09ret =3D XENOMAI_SYSCALL3(sc_cobalt_sigtimedwait, set, si, timeout);
> diff --git a/testsuite/clocktest/clocktest.c b/testsuite/clocktest/clockt=
est.c
> index 283d33ccd..92025e630 100644
> --- a/testsuite/clocktest/clocktest.c
> +++ b/testsuite/clocktest/clocktest.c
> @@ -86,7 +86,7 @@ static inline uint64_t read_reference_clock(void)
>  =09 * Make sure we do not pick the vsyscall variant. It won't
>  =09 * switch us into secondary mode and can easily deadlock.
>  =09 */
> -#if __USE_TIME_BITS64 && __TIMESIZE =3D=3D 32
> +#ifdef XN_USE_TIME64
>  =09syscall(SYS_clock_gettime64, CLOCK_REALTIME, &ts);
>  #else
>  =09syscall(SYS_clock_gettime, CLOCK_REALTIME, &ts);
> diff --git a/testsuite/smokey/y2038/syscall-tests.c b/testsuite/smokey/y2=
038/syscall-tests.c
> index d03225224..c0dff7da7 100644
> --- a/testsuite/smokey/y2038/syscall-tests.c
> +++ b/testsuite/smokey/y2038/syscall-tests.c
> @@ -1576,7 +1576,7 @@ out:
> =20
>  static int test_function_wrapping(void)
>  {
> -#ifndef __USE_TIME_BITS64
> +#ifndef XN_USE_TIME64
>  =09/*
>  =09 * We're testing some functions here that are wrapped only for 32 bit
>  =09 * applications with y2038 support enabled. If that's not the case we
> --=20
> 2.34.1
