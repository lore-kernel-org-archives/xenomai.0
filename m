Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798035320;
	b=lJiPFxozx2+c4ozuAFpnsPSQkHyf/hLt9n9OLs7r9vVy6S2TU4s2+ocL2+zl1PtjMAUs
	 8ClpGzre1DaPcQ2XSVVaitlxUAMnuw97LnX6CucqXvIIA+GXBHi3lCJuIq3oo2/9m7dxd
	 mTnARx3CcRQH8kq6kq6S0tLvbP4RYO1I6yYhU49SaIGll7mq3Q+qmCWjea2eQy2qD7s88
	 D+2JjAqHxZADH867P0p5fSLZF1hZEz6810NKM7GnQr84p8SJxlBlku5kduZK7SlZY+hV1
	 IRlnp2zQJ4bkRAfXkEGmmAKN2J9pNfjLq6iT6cQgInfWgu0+LXYZvSKs+osaG6qx9Sg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798035320;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=SUMmJIzRfsrloI1J3SyQBZLeQ+jvKNfulUOOmKyHUU4=;
	b=MClbmEw4Ow+LPZBePkrjugFtjW08e7PFXvm6Gf3iLcfUVjjmGsLCjjXE0E9J+PGuT1Qc
	 HjPooPdiqxlZbdqIcOguBu/sW6SmD/XHpMO1U7+HXC7Z8xGN0ybwWanqWFQu9W/JG5Nbd
	 qHh6EILzvTtmnj7D92TGwUCLK/GvfsNg1irgOMUnfrvsRLuw81Q1vaeKM/YDnzvdGiKjN
	 o9dWTgDhsJs9SUaVTTn6SBUKwDMBO9Fu1ylLMPvPSM8ihfLhuXGzFgQDEQJ5ZxsTEgOCh
	 NVrMPVbJ/8qs1S+SEhEd1zUauSerEgWPSRBtAC8LFADB9Ksqg5E/P7oto0hdyNq0bOQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=googlemail.com;
	spf=pass smtp.mailfrom=googlemail.com;
	dkim=pass header.d=googlemail.com header.i=@googlemail.com header.a=rsa-sha256 header.s=20260707 header.b=HDcV238O;
	arc=none smtp.remote-ip=209.85.218.47
Received: from mail-ej1-f47.google.com (mail-ej1-f47.google.com [209.85.218.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5D658606A33D
	for <xenomai@lists.linux.dev>; Wed, 23 Dec 2026 14:15:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5D658606A33D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=googlemail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=googlemail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=googlemail.com header.i=@googlemail.com header.a=rsa-sha256 header.s=20260707 header.b=HDcV238O
Received: by mail-ej1-f47.google.com with SMTP id a640c23a62f3a-c56ac34384bso317464166b.0
        for <xenomai@lists.linux.dev>; Wed, 23 Dec 2026 06:15:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=googlemail.com; s=20260707; t=1798035319; x=1798640119; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=SUMmJIzRfsrloI1J3SyQBZLeQ+jvKNfulUOOmKyHUU4=;
        b=HDcV238OnsBHj0AGBN3sUCeUEc81MGEvroyg5SboivcpIQ1NQb30wMYATnHj/cHRn4
         OnfuZRcN00Ea8/0T4dcFY1sAS4ML7MYO9Imzp1aew/l8i1gEhxACrE8khw9cIoMKQ8EP
         AzXpDegq6OhxGTrO7BSZQV6kMYab1RFJNv2LFubBTTcgbPmkiF+ccXqyFSMgYhnhomKH
         GivbRYvjdni46cnST/PBR93K5QOBgTP5fDhWsNOzcpOd3U6MqjKJwe54+RcmXKuKY3A9
         5NtBnHF+PuPqVzDPqavtMd0SMumxiWqGGTg9dkdq66hen8LHa5eWUn0tWhnOt+Kl31GD
         6r6w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798035319; x=1798640119;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=SUMmJIzRfsrloI1J3SyQBZLeQ+jvKNfulUOOmKyHUU4=;
        b=Gv1SvThgNdR45BBKMbjhTsWjX0BwOHO1514qjRbALP2fxYBcRyZbDTWqc9jF99Gl/P
         ei3N1NhzXsuU7RDDj3mjEyleXiAzUP/PoDvk4G0Zs/F4miNq4B69YDKK++uXEKi+S6yH
         3UTWU4uHys3k6RU8++rh7YBvtycqAzyJlaswyzUt497eilS9ZsqMIrx/V5B35BNotI0m
         Ff/qGGIT/PNEeYxAS6M4/wMfSzmc7QEh4draR7PeABl+Dj3VxJjzUP9dAW3MqT88wsBs
         TpAf6eSo7fp3pz1OK/uR88Xx7ZNZzInwk0/KWmgbaRrcnl7fsXoQoSxLHNXjSpGcMdqc
         56XA==
X-Forwarded-Encrypted: i=1; AL+hErHWEj6rlNAqEM3ifcysyOZcvM1OwWnA1TPgyxK4Kfc5Np6PGWp6uNrkVpELpkiKa6GvSbqun3Ym@lists.linux.dev
X-Gm-Message-State: AB4q+uH1jHPukAEIwRYudUTuEIT1GvFAGjEJMe2tNOdG7UeaHJkFAZd7
	eCBAISg3A+DoieSFV2+bekKka8/PpePZAh1370Bt/DVWnU8EMGkSxxMw
X-Gm-Gg: AZFdTZfhO5oEI4rKWJmtDwPfD5/1A9qHshkaA3n/7JQp/kqeQIzoPAL/Lb0vjtPthmN
	r7Gu4Ks0Bw8XbCIdHiwBmlAg6RL+1Fj4ZZeIe2y6B1TlV9Z+miqU5rSRLoVKf6c2hcYUaqtMMPH
	sVSsGUFnnoGW4278S/pp6XXIVzBxnI0cSlJzITW5cTSTR6ZUwrJeoG+43ntlsz4N0k2zjmC1aQy
	WkWRjNS0yh9EIUFFf0yQrfqoA3DEWZCEIMN9lHML9rP/TqwzzqIIlZMSUn1sK8T0x4nKncmn5Rf
	fsMjC3jz7jl9S/62KUJS5X0jXCXWk6Dwq2mwUWNFhN4UWdrdCPEy6+rJTWHQ5hC6c3EeRSk4XRO
	inB7W9Ocsb/cNUCMJiyhJ7S1uTvggWK7FZ0gY2cfJKa9d6VQTwZ87+P2gY+xcteC2i3JwAK3tJO
	OtjeS06md2en7AkUzjIMRaFQNfaoWIqjvnJqu94/Kf0xO8TRL+e3VfW8ZV1ug/SIqCJ9tR8h/u7
	1dje+O4OT253MzreaKdakP1HjhkvNHm1RZLo6YLkQpJjabqbFhG0LU5ecw/VhVGZNlcLnPstb5E
	XD619Zuix3/cNnRezWVJlYJWZQvfhtjGxzGC0/dkpl4bPUPHcp2ZF3yjhMkWkzUBwgCAQvBG+3o
	hyMOlOQK0Lap8AejMDZ6V2RYzACpA7Os=
X-Received: by 2002:a17:907:3e84:b0:c58:7560:6909 with SMTP id a640c23a62f3a-c59ea5fc8f8mr384943166b.2.1798035318566;
        Wed, 23 Dec 2026 06:15:18 -0800 (PST)
Received: from development2.visionsystems.local (mail.visionsystems.de. [213.209.99.202])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a5ca848sm325905066b.18.2026.12.23.06.15.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 06:15:18 -0800 (PST)
From: Yegor Yefremov <yegorslists@googlemail.com>
To: Florian Bezdeka <florian.bezdeka@siemens.com>
Cc: Yegor Yefremov <yegorslists@googlemail.com>,
	xenomai@lists.linux.dev,
	Jan Kiszka <jan.kiszka@siemens.com>
Subject: Re: [PATCH v4] lib/cobalt: Introduce XN_USE_TIME64
Date: Wed, 23 Dec 2026 15:15:17 +0100
Message-Id: <20261223141517.912252-1-yegorslists@googlemail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <9111557abd46ed79ae1f7ff009652737c1f258d4.camel@siemens.com>
References: <20261223110506.648039-1-yegorslists@googlemail.com> <9111557abd46ed79ae1f7ff009652737c1f258d4.camel@siemens.com>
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

Hi Florian,

On Wed, 2026-12-23 at 13:03 +0100, Florian Bezdeka wrote:
> Why did you keep the __TIMESIZE part here?
[...]
> The idea was to only use XN_USE_TIME64, everywhere, consistently,
> whenever time64_t support was requested / is necessary.

These places don't decide whether time64 is used, but which symbol
names the C library uses for it. Only glibc has both variants and
exports the time64 ones as __clock_gettime64, __select64, etc.;
uClibc-ng with time64 only has clock_gettime, select, ... (64-bit), and
xeno-config only adds cobalt-glibc-time64.wrappers when
CONFIG_XENO_LIBS_TIME64 is set, i.e. glibc >= 2.34.

I tried it with XN_USE_TIME64 only: libcobalt then provides
__wrap___clock_gettime64 & co. on uClibc-ng, while the applications are
linked with --wrap clock_gettime, and the build fails in autotune with
undefined references to __wrap_clock_gettime, __wrap_clock_nanosleep,
__wrap_ioctl and __wrap_time.

To avoid __TIMESIZE leftovers, I could define a second macro next to
XN_USE_TIME64 in wrappers.h, e.g. XN_USE_TIME64_REDIRECT ("the C
library has both ABIs and redirects to the time64 symbols", only glibc
today), and use it in those three places. Would that work for you?

> Why is that necessary? Because of __TIMESIZE in the glibc case?
> As that is now included per-arch we should most likely move it to the
> file that actually uses something from time.h. wrappers.h?

It's needed because the arch time.h now uses XN_USE_TIME64, and its
only user, lib/cobalt/ticks.c, includes it before anything has pulled
in cobalt/wrappers.h. Without the include XN_USE_TIME64 is silently
undefined there and the time32 vDSO call is picked again on uClibc-ng
(I checked that with an #error guard). wrappers.h can't include
<time.h> itself, as that resolves to cobalt/time.h, which includes
wrappers.h. I'll move the include from the three arch headers to
ticks.c in v5.

(Reply drafted with help from Claude; the build results are from my
test builds.)

Regards,
Yegor
