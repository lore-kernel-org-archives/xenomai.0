Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.136.64.225
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796289443;
	b=u58VXc5L9ZC4vsVQ7dC239hP4ehsOpNOX6QwvOz6ox0zOjNx8Nx6gpoMCnXrIGQ/OcEs
	 0R+yTWFs7So2o/FTJbSC24/XXHhg0s0l+PnzHJKbmoMMVmbeDMjx1TQtV4G9dBFtVGCCJ
	 RDNDH9n7RGBdqfXlXhHNUV5W7uvG+lQsrXUquofbtXCcVT4HvRA1loODpvhzAIKg12ttz
	 b5nB7vfFhX5kbg+d5RCkJACeQdgP3oFuh6NNlmh86WEj0ql9kQsUmtx7Ctmgg/Cuw1as4
	 9pfpmF8t3buvK9j1BHAq9CTVpakf+6C9dmuYQNFSGx6VrCFtHBnGBofnQfedRVipkAQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796289443;
	h=DMARC-Filter:Received:DKIM-Signature:Message-ID:Subject:From:To:Cc:
	 Date:In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:X-Flowmailer-Platform:Feedback-ID;
	bh=+2rb93KO6aJE9Pnm5LlVzA2mYowhwlo3BGnRtm7LH9s=;
	b=it7sWQ2XLouQxZiv9U8DUJHF2yKJUNb49TMkIamyvZDw7Wb+yi5ENvWs7YUtLBgTlzPC
	 QEnIfW9T1YvfWOlNByy/WGHEtxrewhybbh38Op8KYia7+ufKDjVk+1miZ1jeYah/VgtQn
	 kFN+XWKDDp4kcLg1Jq/G4A7yAfIckvQwENl0xYcdOJ49F32Yd0p6te9GOIgEbeBiGNu3/
	 sMct9tU1p1UcIOtS8tSJaNgjShWrStsPf66lehdnRlCyHgdDsfupRNpPJEQtlXLzr/9Ch
	 jL/kRWbM048Rsk0FZSIDeytaNuMm1eoi02que2S26DVmIANJXsL5NiCx7TNnAacOm0g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=siemens.com;
	spf=pass smtp.mailfrom=rts-flowmailer.siemens.com;
	dkim=pass header.d=siemens.com header.i=florian.bezdeka@siemens.com header.a=rsa-sha256 header.s=fm1 header.b=WAd7JoQF;
	arc=none smtp.remote-ip=185.136.64.225
Received: from mta-64-225.siemens.flowmailer.net (mta-64-225.siemens.flowmailer.net [185.136.64.225])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 60B82606A68D
	for <xenomai@lists.linux.dev>; Thu,  3 Dec 2026 09:17:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 60B82606A68D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=siemens.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=rts-flowmailer.siemens.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=siemens.com header.i=florian.bezdeka@siemens.com header.a=rsa-sha256 header.s=fm1 header.b=WAd7JoQF
Received: by mta-64-225.siemens.flowmailer.net with ESMTPSA id 20261203091715a0452364ca0002073f
        for <xenomai@lists.linux.dev>;
        Thu, 03 Dec 2026 10:17:16 +0100
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; s=fm1;
 d=siemens.com; i=florian.bezdeka@siemens.com;
 h=from:from:sender:to:to:cc:cc:subject:subject:content-type:content-type:content-transfer-encoding:content-transfer-encoding:References:In-Reply-To:Date:Message-ID:MIME-Version;
 bh=+2rb93KO6aJE9Pnm5LlVzA2mYowhwlo3BGnRtm7LH9s=;
 b=WAd7JoQFXF9FS4Fx+fsE+ZertVvBQGDEeHWfDg+s5zmHXbeJSAIEC+ZQP0UlgLMNqQIccq
 XEJ8lzAF5GqZlk0rYKi8S3M0YGHm/q7KvXTkg7Yd8zWtmFuWzY5hQVgyZeIeirKFEY6MxIRy
 DIetgL2n1nfrXezsLRBYHhJqHqdTuqq/dmVM7vfTBe/yf+qzJb8eLi2ilRK/Fz7UG+MQW1U/
 PJEQyjT393vc94FSD/CegjAVeU3r1tUjinDRKf13g2mhjRJ5JhdU13zCwRwlG3W/Vw5Ys1XV
 izwQZ+EtepqJWEYL65aK3PfrNnMRYgvfD12TpI0ZbC/rYLyMXSldZtkw==;
Message-ID: <df3926e85fa125dd5d49e9a401b556bd9da3fe5f.camel@siemens.com>
Subject: Re: [PATCH v3 2/5] lib/cobalt: Select the time64 vDSO call without
 __TIMESIZE
From: Florian Bezdeka <florian.bezdeka@siemens.com>
To: Yegor Yefremov <yegorslists@googlemail.com>, xenomai@lists.linux.dev
Cc: Jan Kiszka <jan.kiszka@siemens.com>
Date: Thu, 03 Dec 2026 10:17:15 +0100
In-Reply-To: <20261130094412.1802041-3-yegorslists@googlemail.com>
References: <20261130094412.1802041-1-yegorslists@googlemail.com>
	 <20261130094412.1802041-3-yegorslists@googlemail.com>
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

On Mon, 2026-11-30 at 10:44 +0100, Yegor Yefremov wrote:
> The clock_gettime() vcall is chosen by checking for __TIMESIZE =3D=3D 32,
> which only glibc defines. uClibc-ng built with time64 support
> (__UCLIBC_USE_TIME64__, as e.g. Buildroot builds it) and musl >=3D 1.2
> define __USE_TIME_BITS64 and use a 64-bit time_t on 32-bit targets, but
> have no __TIMESIZE. libcobalt then picks __vdso_clock_gettime, which
> fills in a 32-bit struct timespec: the seconds and nanoseconds both end
> up in the 64-bit tv_sec of the caller, and tv_nsec is left untouched.
>=20
> Add XN_TIME64_ON_32BIT for the places that have to pick the time64
> variant of a kernel interface, falling back to the size of long if
> __TIMESIZE is not defined, and use it for the vDSO selection. Nothing
> changes for glibc, and on 64-bit targets.
>=20
> Fixes: fb112c2fdc69 ("y2038: lib/cobalt: Switch vdso to gettime64")
> Assisted-by: Claude:claude-opus-5-5
> Signed-off-by: Yegor Yefremov <yegorslists@googlemail.com>
> ---
>  include/cobalt/wrappers.h                        | 14 ++++++++++++++
>  lib/cobalt/arch/arm/include/asm/xenomai/time.h   |  4 +++-
>  lib/cobalt/arch/arm64/include/asm/xenomai/time.h |  4 +++-
>  lib/cobalt/arch/x86/include/asm/xenomai/time.h   |  4 +++-
>  4 files changed, 23 insertions(+), 3 deletions(-)
>=20
> diff --git a/include/cobalt/wrappers.h b/include/cobalt/wrappers.h
> index 9dd022a75..4a7e075e9 100644
> --- a/include/cobalt/wrappers.h
> +++ b/include/cobalt/wrappers.h
> @@ -29,6 +29,20 @@
>  =09__typeof__(T) __STD(FN) I;                                           =
  \
>  =09__typeof__(T) __WRAP(FN) I
> =20
> +/*
> + * XN_TIME64_ON_32BIT is defined if time_t is 64-bit on a 32-bit target,
> + * i.e. the time64 variants of the kernel interfaces (syscalls, vDSO) ha=
ve
> + * to be used. Only glibc defines __TIMESIZE, other C libraries (e.g.
> + * uClibc-ng and musl) fall back to the size of long.
> + */
> +#ifdef __TIMESIZE
> +#if __USE_TIME_BITS64 && __TIMESIZE =3D=3D 32
> +#define XN_TIME64_ON_32BIT
> +#endif
> +#elif __USE_TIME_BITS64 && __SIZEOF_LONG__ =3D=3D 4
> +#define XN_TIME64_ON_32BIT
> +#endif

If we need to go this way we should convert all users at the same time.=20

Means: Search for __USE_TIME_BITS64 and migrate to our own define.

Proposal for a better name: XN_USE_TIME64

Patch 3 should be partially folded in here, patch 4 completely.

> +
>  #if __USE_TIME_BITS64 && __TIMESIZE =3D=3D 32
>  /*
>   * Make __RT() and __STD() usable in combination with time64_t related s=
ervices.
> diff --git a/lib/cobalt/arch/arm/include/asm/xenomai/time.h b/lib/cobalt/=
arch/arm/include/asm/xenomai/time.h
> index c260acf46..886afb957 100644
> --- a/lib/cobalt/arch/arm/include/asm/xenomai/time.h
> +++ b/lib/cobalt/arch/arm/include/asm/xenomai/time.h
> @@ -10,9 +10,11 @@
>  #ifndef _LIB_COBALT_ARM_TIME_H
>  #define _LIB_COBALT_ARM_TIME_H
> =20
> +#include <time.h>
> +
>  #define COBALT_VDSO_VERSION=09"LINUX_2.6"
> =20
> -#if __USE_TIME_BITS64 && __TIMESIZE =3D=3D 32
> +#ifdef XN_TIME64_ON_32BIT
>  #define COBALT_VDSO_GETTIME=09"__vdso_clock_gettime64"
>  #else
>  #define COBALT_VDSO_GETTIME=09"__vdso_clock_gettime"
> diff --git a/lib/cobalt/arch/arm64/include/asm/xenomai/time.h b/lib/cobal=
t/arch/arm64/include/asm/xenomai/time.h
> index 06992e709..3ea0568eb 100644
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
> +#ifdef XN_TIME64_ON_32BIT
>  #define COBALT_VDSO_GETTIME=09"__vdso_clock_gettime64"
>  #else
>  #define COBALT_VDSO_GETTIME=09"__kernel_clock_gettime"
> diff --git a/lib/cobalt/arch/x86/include/asm/xenomai/time.h b/lib/cobalt/=
arch/x86/include/asm/xenomai/time.h
> index 36e027329..538992d79 100644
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
> +#ifdef XN_TIME64_ON_32BIT
>  #define COBALT_VDSO_GETTIME=09"__vdso_clock_gettime64"
>  #else
>  #define COBALT_VDSO_GETTIME=09"__vdso_clock_gettime"
> --=20
> 2.34.1
