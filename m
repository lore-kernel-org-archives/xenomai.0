Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.136.64.225
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796289620;
	b=n9luylUyDa/kgE5eqHhFh4eGLIp7pWTe3fSQWsMaOn6RGuhhPyUeqh9j70+OVwisu1Zo
	 pxgRs8/2qyUCCkEps7Utb6anFuQD56IOUXEZZsZ/KhWa0skf2bfbi5S/G9CtoGPK9E94o
	 13rTDz7o7hl2spBCW/SXuXR+Oug6/IKPBbmQxuKuqw0g+Ehpp9irDUl8aBlrNjsewTggK
	 SSxRCDWugVRfB2owGVRvL3YL6am0LuL0PjuXGNExhNhAGrnItrCZR9CerUbQEpD020FOK
	 KUBiiCD+yFRNgYqlPkiNXRRCxbZ4uPalqBQ02G2n6zZcAXaxPJauIuDbMzC5or4s4sw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796289620;
	h=DMARC-Filter:Received:DKIM-Signature:Message-ID:Subject:From:To:Cc:
	 Date:In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:X-Flowmailer-Platform:Feedback-ID;
	bh=eb78WvWfQzYuJvH1mRD5eW1W84MdpztyFT60O+48WVM=;
	b=1YrsZB1C4uHiiXRIdPC9qvWocmsNB6/vHbP/y6JUwFgk+oyFZZ6x+BPAYBTYCAcmKXB+
	 g/j7FWgxnHKQk+gI8Om18lmqI0f3UQjPu8/+bo/letX6K7j+qRTq3y0i9vaJro3LhRQLz
	 2tRNulllkJwdB7omBZHdL2iAFn0dPfsPPOtJyYdNZQOmF4ah74t1LZI0xBN2Ia+dy5O6z
	 26HDguAGABXQn1JhGjYgGeKSuLXdb5qDJVmFJRIZJw0u2DjAvYA/X+ZQ/MjLQJicVqiwI
	 sRpk5+sD9H+EiOu4LbqLx12I2/0deVi/4R9qKi1BCgfJfF3IbQmUOebswKL4ajY9Q/A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=siemens.com;
	spf=pass smtp.mailfrom=rts-flowmailer.siemens.com;
	dkim=pass header.d=siemens.com header.i=florian.bezdeka@siemens.com header.a=rsa-sha256 header.s=fm1 header.b=kS+odWDG;
	arc=none smtp.remote-ip=185.136.64.225
Received: from mta-64-225.siemens.flowmailer.net (mta-64-225.siemens.flowmailer.net [185.136.64.225])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4D765606A682
	for <xenomai@lists.linux.dev>; Thu,  3 Dec 2026 09:20:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4D765606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=siemens.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=rts-flowmailer.siemens.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=siemens.com header.i=florian.bezdeka@siemens.com header.a=rsa-sha256 header.s=fm1 header.b=kS+odWDG
Received: by mta-64-225.siemens.flowmailer.net with ESMTPSA id 20261203092015c77b82f0e8000207ec
        for <xenomai@lists.linux.dev>;
        Thu, 03 Dec 2026 10:20:16 +0100
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; s=fm1;
 d=siemens.com; i=florian.bezdeka@siemens.com;
 h=from:from:sender:to:to:cc:cc:subject:subject:content-type:content-type:content-transfer-encoding:content-transfer-encoding:References:In-Reply-To:Date:Message-ID:MIME-Version;
 bh=eb78WvWfQzYuJvH1mRD5eW1W84MdpztyFT60O+48WVM=;
 b=kS+odWDGsfJc2tvzAAPWkKopcvNhGD+7UyGnGhq0MCU9B0E+zONFIrJQ6PfQIFUUCwnwya
 co6WbD7A1bB3PX3SU6R/rKqMqZL3Nbp3LTWBOuQoxUBeumNsvXwFOJyU0WBKHRuOM5EIOsMy
 32BWLm9voyeTujOO9ydcFEPR9dJEB46bCcu7a1JIsmKTNPpceaJn/RsCP+uW4/E85syuA6ls
 e6wsTJBqprfuCxQnfHjo0Wy/HgvG0kaIjv9hP089efbxT4lsur2AheJX7+x9miJbsH7teUHi
 vNnYlmheXEXGrRvmXrefCY49Lu42hnfxbsMlio/gS4TIZ+FaP20oe7XA==;
Message-ID: <b3584011e2243ab19843d0e6e4c34c469e109eff.camel@siemens.com>
Subject: Re: [PATCH v3 3/5] lib/cobalt: Use the time64 select() path without
 __TIMESIZE
From: Florian Bezdeka <florian.bezdeka@siemens.com>
To: Yegor Yefremov <yegorslists@googlemail.com>, xenomai@lists.linux.dev
Cc: Jan Kiszka <jan.kiszka@siemens.com>
Date: Thu, 03 Dec 2026 10:20:15 +0100
In-Reply-To: <20261130094412.1802041-4-yegorslists@googlemail.com>
References: <20261130094412.1802041-1-yegorslists@googlemail.com>
	 <20261130094412.1802041-4-yegorslists@googlemail.com>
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
> On 32-bit uClibc-ng and musl with 64-bit time_t, the __TIMESIZE check
> fails, so select() passes the caller's 64-bit struct timeval to
> sc_cobalt_select, which expects the old 32-bit layout.
>=20
> Use XN_TIME64_ON_32BIT instead, so that sc_cobalt_pselect64 is used.
> For the fallback, call __STD(select()): with glibc it is redirected to
> __real___select64 as before, while the other C libraries only have
> select(), which is 64-bit there.
>=20
> Fixes: c2b883446b80 ("y2038: lib/cobalt: Implement necessary wrappers for=
 y2038 support")
> Assisted-by: Claude:claude-opus-5-5
> Signed-off-by: Yegor Yefremov <yegorslists@googlemail.com>
> ---
>  lib/cobalt/wrappers_time64.c | 6 +++---
>  1 file changed, 3 insertions(+), 3 deletions(-)
>=20
> diff --git a/lib/cobalt/wrappers_time64.c b/lib/cobalt/wrappers_time64.c
> index 024d22704..76a30f2ed 100644
> --- a/lib/cobalt/wrappers_time64.c
> +++ b/lib/cobalt/wrappers_time64.c
> @@ -768,7 +768,7 @@ COBALT_IMPL_TIME64(int, setsockopt, __setsockopt64,
>  =09return __STD(setsockopt(fd, level, optname, optval, optlen));
>  }
> =20
> -#if __USE_TIME_BITS64 && __TIMESIZE =3D=3D 32
> +#ifdef XN_TIME64_ON_32BIT

To be folded into patch 2 / the define introducing patch.
> =20
>  #define USEC_PER_SEC=091000000L
>  #define NSEC_PER_USEC=091000L
> @@ -805,8 +805,8 @@ static inline int do_select(int __nfds, fd_set *__res=
trict __readfds,
>  =09pthread_setcanceltype(oldtype, NULL);
> =20
>  =09if (err =3D=3D -EADV || err =3D=3D -EPERM || err =3D=3D -ENOSYS) {
> -=09=09err =3D __STD(__select64(__nfds, __readfds, __writefds,
> -=09=09=09=09       __exceptfds, __timeout));
> +=09=09err =3D __STD(select(__nfds, __readfds, __writefds,
> +=09=09=09=09   __exceptfds, __timeout));

That seems wrong.=20

__select64() is glibc specific, right, but still has to be used when
glibc is being used.

select() would be the native (32 bit time_t) expecting service on those
systems, but we supplied a 64 bit one...

>  =09} else if (__timeout) {
>  =09=09__timeout->tv_sec =3D to.tv_sec;
>  =09=09__timeout->tv_usec =3D to.tv_nsec / 1000;
> --=20
> 2.34.1
