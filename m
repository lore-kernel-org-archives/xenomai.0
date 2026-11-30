Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.136.64.225
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796060356;
	b=abC/IEE6f5E61ppaED7cqu+PzZqCbYS4xydZwEkhQzJ3G3elz7OnhH86Vj451P9gQly+
	 ZWVSQdaEaFXzYJX6SS6Rjuxa8l1OCUFmHNd5ISzpA22VnR6djQTDfuD3Bt1PSaCanOdDa
	 Y8DEthAVYGEtwfpIN3CgDORkSDb2srmysD2Mg2ssHKCsYukJ/IMYJUbdvqogsCOloodeZ
	 Tz3hmb7YevZqcGHm8jegjdZgEVQ3DaXCsbpKIqCW59BM5csEa2VG3XYYG8jqdwFm3AYNU
	 yV+0740UDMa+8Fb5YodLyUBd3zyZGl8OtDVxbbODlr4oMaBX8yvEUpOxCzOoFlhr4jA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796060356;
	h=DMARC-Filter:Received:DKIM-Signature:Message-ID:Subject:From:To:Cc:
	 Date:In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:X-Flowmailer-Platform:Feedback-ID;
	bh=IlhTMCTx9VRVa5fO187D9I2FIuGJQjD+8YGkK5LO9QU=;
	b=po/5Omhc69x5RtDHDcKQSmag3aYt2AdRZpaP+AlnoC2Tthru7OYo9brbqQS2y6KUuzle
	 6qS9ZRu5rmP0r8J145OXq2zvNw3RmT5gL8yOsQlgw9YjtuhLNQ+m+uIBWfFlXFeT2BMRL
	 MgmUVrowH9k2xnkMr+V3j5hEIjVrhWGS8UAr+QVsR6qsJOHZDZVMaRmUQgyjJ4hfKZiSS
	 EDcYfHuNVBYv1n1jxBMYhgPO5Wewpy8/xmff2b+lEbGj5aNlPlE9RuhJPP8J5eCmsLZKN
	 fMgEBC/uIjscP4UI9/mmYLnsvMnymNMZdOhUZKNdp0G4TOoIAr4/spH0dnMXk59P4xg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=siemens.com;
	spf=pass smtp.mailfrom=rts-flowmailer.siemens.com;
	dkim=pass header.d=siemens.com header.i=florian.bezdeka@siemens.com header.a=rsa-sha256 header.s=fm1 header.b=Ajvfojqu;
	arc=none smtp.remote-ip=185.136.64.225
Received: from mta-64-225.siemens.flowmailer.net (mta-64-225.siemens.flowmailer.net [185.136.64.225])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2662D606A31C
	for <xenomai@lists.linux.dev>; Mon, 30 Nov 2026 17:39:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2662D606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=siemens.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=rts-flowmailer.siemens.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=siemens.com header.i=florian.bezdeka@siemens.com header.a=rsa-sha256 header.s=fm1 header.b=Ajvfojqu
Received: by mta-64-225.siemens.flowmailer.net with ESMTPSA id 202611301739103d840770170002075c
        for <xenomai@lists.linux.dev>;
        Mon, 30 Nov 2026 18:39:10 +0100
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; s=fm1;
 d=siemens.com; i=florian.bezdeka@siemens.com;
 h=from:from:sender:to:to:cc:cc:subject:subject:content-type:content-type:content-transfer-encoding:content-transfer-encoding:References:In-Reply-To:Date:Message-ID:MIME-Version;
 bh=IlhTMCTx9VRVa5fO187D9I2FIuGJQjD+8YGkK5LO9QU=;
 b=AjvfojquBEhvDcrADhGgNKd9Qn3z3FyXYEJ3zhP5erBK5p7eY9Lunl8L3NngVA8medR6TO
 S2HeD/oLI/dGkKTl2d0AzMVuwO/3+gs37vas31cjR4KrDl1XLNTHh6VSs+Uv6omRFQ96h537
 cYp6uFByPXNnRYY7npe3JMwxvlGNWB7raf/sX4VniS8gwUw2a1+KPvQZU0XomV5W9ygOyDiZ
 1Ni7KsvcDP1mwc2nJTyleYxylFmwi2q/LewiDInzx/RGF51VKVO0c54bmXDIBrmTDc/94p7j
 DhrrNV6YwTTbzBW1xQEz4MzTjiV32jzhAjnRSwNtrpcXEpXwwszKiTdQ==;
Message-ID: <db4d39c2a37faf433b446be99a956ae27c7a852f.camel@siemens.com>
Subject: Re: [PATCH] smokey: y2038: Fix up error cored
From: Florian Bezdeka <florian.bezdeka@siemens.com>
To: Jan Kiszka <jan.kiszka@siemens.com>, Xenomai <xenomai@lists.linux.dev>
Cc: Guangfeng Wang <guang_feng_wang@163.com>
Date: Mon, 30 Nov 2026 18:39:09 +0100
In-Reply-To: <515dcd72-054b-472e-9d33-2c73bf237e24@siemens.com>
References: <515dcd72-054b-472e-9d33-2c73bf237e24@siemens.com>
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

On Mon, 2026-11-30 at 07:00 +0100, Jan Kiszka wrote:
> From: Jan Kiszka <jan.kiszka@siemens.com>
>=20
> clock_gettime is returning the error in errno, and pthread_mutex_unlock
> is using positive error codes. The caller expects -errno.
>=20

Fixes: 037495e487b5 ("y2038: testsuite/smokey/y2038: Adding test cases
for mutex_timedlock64()")

> Signed-off-by: Jan Kiszka <jan.kiszka@siemens.com>
> ---
>  testsuite/smokey/y2038/syscall-tests.c | 6 +++---
>  1 file changed, 3 insertions(+), 3 deletions(-)
>=20
> diff --git a/testsuite/smokey/y2038/syscall-tests.c b/testsuite/smokey/y2=
038/syscall-tests.c
> index 49903cb3ad..35887aaa42 100644
> --- a/testsuite/smokey/y2038/syscall-tests.c
> +++ b/testsuite/smokey/y2038/syscall-tests.c
> @@ -429,7 +429,7 @@ static void *timedlock64_thread(void *arg)
>  =09int ret;
> =20
>  =09if (ctx->timedwait_timecheck) {
> -=09=09if (!__T(ret, clock_gettime(CLOCK_REALTIME, &ts_nat)))
> +=09=09if (!__Terrno(ret, clock_gettime(CLOCK_REALTIME, &ts_nat)))
>  =09=09=09return (void *)(long)ret;
> =20
>  =09=09t1.tv_sec =3D ts_nat.tv_sec;
> @@ -443,7 +443,7 @@ static void *timedlock64_thread(void *arg)
>  =09=09return (void *)(long)ret;
> =20
>  =09if (ctx->timedwait_timecheck) {
> -=09=09if (!__T(ret, clock_gettime(CLOCK_REALTIME, &ts_nat)))
> +=09=09if (!__Terrno(ret, clock_gettime(CLOCK_REALTIME, &ts_nat)))
>  =09=09=09return (void *)(long)ret;
> =20
>  =09=09t2.tv_sec =3D ts_nat.tv_sec;
> @@ -457,7 +457,7 @@ static void *timedlock64_thread(void *arg)
>  =09=09=09=09       t2.tv_nsec);
>  =09}
> =20
> -=09return (void *)(long)pthread_mutex_unlock(ctx->mutex);
> +=09return (void *)(long)-pthread_mutex_unlock(ctx->mutex);
>  }
> =20
>  static int test_sc_cobalt_mutex_timedlock64(void)
> --=20
> 2.47.3
