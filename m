Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.136.65.225
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798015221;
	b=hJfS8jSTRR42b8QOd3o15l6zGpPMVkSgsUFvl6EvjnPvsRfryQTd3cCqYITT7cEaTE1f
	 zh7lXYBcmB6vIVAC9fHul3/SxqxjIKXT/cSs8bVrKV7NHpDcbe7/zXpUNDCuM8wE/hvQE
	 tcT2APsB+ramr0QCMlPw/DP2IUjm71ymV4OvjeFE1LUULwO7/oljm/h8etFFX5mLTK4f7
	 dTXOz/VQnRs1K4qyBEmaT8eV7lnq2wjWha8gptNsS4LBi4f/4pVLS7TgvfOgczONO4COJ
	 PTgY5KcMcG4MW1UoC4cpIawFxLc1JL4hIKtZPzySEbDjC2dmHZjkmFovtq5DNnG4pNg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798015221;
	h=DMARC-Filter:Received:DKIM-Signature:Mime-Version:
	 Content-Transfer-Encoding:Content-Type:Date:Message-Id:Cc:Subject:
	 From:To:References:In-Reply-To:X-Flowmailer-Platform:Feedback-ID;
	bh=PNnw4J5Q3ldhdYt1sfHTJL4vQQQVW9oczV830IcYhMA=;
	b=FwBUhjmbq3e8T1bM+nOImI4hV1AHOnpVH6YbzHZHxuUR9HS0cIm+CZkGIlKY9bKj350V
	 5AAxeLb+fxSebCGCTVVs3YUJcXP4CD0OC1yXTudBN6U19sccc2KmgCQokYYo0h9ZqysB7
	 icd9j7G2JClt4HCEhjdZLjbsQd6+NloRjko3X4FCU6zpLGA9dMFv3/xqTfEs9K+nO4fWC
	 dNs927wTh2rlhlN+o2DfxroNCFlczSJiv2NkgT6ZuY0Umtc5t+W8mrTrv2fn2gBdKoZrG
	 1MajG04XXqchCz9BRWz56o1QlgjoKgrY7Cx+OSy8SB8WpQlHff7RmG5zGLD9dff5oeQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=siemens.com;
	spf=pass smtp.mailfrom=rts-flowmailer.siemens.com;
	dkim=pass header.d=siemens.com header.i=florian.bezdeka@siemens.com header.a=rsa-sha256 header.s=fm2 header.b=IB4LRDwO;
	arc=none smtp.remote-ip=185.136.65.225
Received: from mta-65-225.siemens.flowmailer.net (mta-65-225.siemens.flowmailer.net [185.136.65.225])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4223E606A333
	for <xenomai@lists.linux.dev>; Wed, 23 Dec 2026 08:40:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4223E606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=siemens.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=rts-flowmailer.siemens.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=siemens.com header.i=florian.bezdeka@siemens.com header.a=rsa-sha256 header.s=fm2 header.b=IB4LRDwO
Received: by mta-65-225.siemens.flowmailer.net with ESMTPSA id 202612230840104bf804dd65000207e1
        for <xenomai@lists.linux.dev>;
        Wed, 23 Dec 2026 09:40:10 +0100
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; s=fm2;
 d=siemens.com; i=florian.bezdeka@siemens.com;
 h=from:from:sender:to:to:cc:cc:subject:subject:content-type:content-type:content-transfer-encoding:content-transfer-encoding:References:In-Reply-To:Date:Message-ID:MIME-Version;
 bh=PNnw4J5Q3ldhdYt1sfHTJL4vQQQVW9oczV830IcYhMA=;
 b=IB4LRDwOOL4y6Ihyz5H70OQB93XXCMylcm86R12APQExy8ij3dijgzH/CadULZgdzRGDfZ
 P26ul1seST6uogCYgwOEkoCf7kcoDQ8rloyrWT3iy+Z+WNvR64fNvJcUg+5Uti7wYTem72aG
 tbrIlnLxVDHxs1wMn3IUK+weFN3P/CEYcdnaa9KvpAL+Ld7jN5Dlzzf2UoN76pPzjcGmh3g5
 IswtjLrZuXJHKB+b8XvS2ajAE/t00VkNit5EyppdyEKHeO5HA/qDticLS+PQ0w3UwH0OK1jx
 83UMxhFU7g7Dfr/wy9ZcGe8E+x8vpx+S+qeAA3K1SCh1rWtvTFV09btA==;
X-Mailing-List: xenomai@lists.linux.dev
List-Id: <xenomai.lists.linux.dev>
List-Post: <mailto:xenomai@lists.linux.dev>
List-Help: <mailto:xenomai+help@lists.linux.dev>
List-Subscribe: <mailto:xenomai+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:xenomai+unsubscribe@lists.linux.dev>
List-Owner: <mailto:xenomai+owner@lists.linux.dev>
Precedence: list
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Wed, 23 Dec 2026 09:40:10 +0100
Message-Id: <DNRZ74MJNVJM.2QXR1YWEXZDS8@siemens.com>
Cc: <xenomai@lists.linux.dev>, "Jan Kiszka" <jan.kiszka@siemens.com>
Subject: Re: [PATCH v3 2/5] lib/cobalt: Select the time64 vDSO call without
 __TIMESIZE
From: Florian Bezdeka <florian.bezdeka@siemens.com>
To: "Yegor Yefremov" <yegorslists@googlemail.com>
References: <20261130094412.1802041-1-yegorslists@googlemail.com>
 <20261130094412.1802041-3-yegorslists@googlemail.com>
 <df3926e85fa125dd5d49e9a401b556bd9da3fe5f.camel@siemens.com>
 <20261203154733.2377095-1-yegorslists@googlemail.com>
In-Reply-To: <20261203154733.2377095-1-yegorslists@googlemail.com>
X-Flowmailer-Platform: Siemens
Feedback-ID: 519:519-68982:519-21489:flowmailer

Hi Yegor,

Sorry for the late reply, some mails didn't make it into my mailbox.

On Thu Dec 3, 2026 at 4:47 PM CET, Yegor Yefremov wrote:
> Hi Florian,
>
> On Thu, Dec 3, 2026 at 10:17 AM Florian Bezdeka
> <florian.bezdeka@siemens.com> wrote:
>> If we need to go this way we should convert all users at the same time.
>> Means: Search for __USE_TIME_BITS64 and migrate to our own define.
>> Proposal for a better name: XN_USE_TIME64.
>
> Before I respin, I'd like to agree on what the define(s) should mean,
> because the current users on next test two different things:
>
> 1. "time_t is 64-bit" - plain #ifdef __USE_TIME_BITS64:
>    lib/cobalt/cond.h, mq.h, internal.c and most of wrappers_time64.c.
>    All three libcs define __USE_TIME_BITS64 for this, including on
>    64-bit targets (glibc: _TIME_BITS=3D64 or __TIMESIZE =3D=3D 64; musl:
>    always; uClibc-ng: with UCLIBC_USE_TIME64).
>
> 2. "64-bit time_t on a 32-bit target" - __USE_TIME_BITS64 &&
>    __TIMESIZE =3D=3D 32: the glibc __REDIRECTs in wrappers.h and pthread.=
h,
>    pthread_timedmutex_lock_interruptible_np_time64(), the select()
>    fallback, the vDSO selection and clocktest. Only glibc has
>    __TIMESIZE (it also provides __USE_TIME64_REDIRECTS for this case),
>    so on uClibc-ng and musl this is always false today.
>

It's all about routing the syscalls to the proper kernel services. We
"just" have to make sure the routing is sane.

> There is also XN_USE_TIME64_SYSCALL in wrappers_time64.c, which is
> 1. plus an explicit 64-bit word size check (glibc before 2.34
> has no __USE_TIME_BITS64 at all).

XN_USE_TIME64_SYSCALL is one of those interesting routing decisions. We
have some services (like the timerfd_settime) that can only used by 32
bit systems. That is because of the signature / arguments those services
are expecting.

See
236bd45b2e9b ("y2038: cobalt/uapi: Remove __user_old_{timespec,itimerspec,t=
imeval,timex}")
for some background.

>
> So my question: should XN_USE_TIME64 replace only 2. (and 1. stays on
> __USE_TIME_BITS64, which already works for all libcs), or do you want
> two Xenomai defines, e.g. XN_USE_TIME64 for 1. and another one for 2.?
>

I *think* that it could be possible to migrate all __USE_TIME_BITS64
checks to __USE_TIME_BITS64 && __TIMESIZE =3D=3D 32. The routing might
slightly change but should stay working. Needs careful checking.

When __USE_TIME_BITS64 was first introduced, it was only set / defined
for compat applications. Meanwhile it is set for all targets where
time_t is 64 bit. When glibc changed that, I might have migrated the
problematic locations only, so that additional __TIMESIZE =3D=3D 32 are
missing.

So, if we are able to migrate, it might be possible to handle that with
one define that could take the other libc implementations into account.

> Regarding your comment on 3/5:
>
>> That seems wrong. __select64() is glibc specific, right, but still has
>> to be used when glibc is being used.
>
> On glibc, __STD(select) still resolves to __real___select64 via the
> COBALT_DECL_TIME64 redirect, I checked the generated object. But you
> are right for musl: there the "select" symbol is the time32 compat
> one and the time64 one is __select_time64, reached via an asm label
> in sys/select.h, so __real_select would be wrong with --wrap=3Dselect.
> I'll handle that in v4.
>
> (The header survey above was done with Claude's help and checked by me.)
>
> Regards,
> Yegor

