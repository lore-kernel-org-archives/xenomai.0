Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796312857;
	b=22Rkbeb6NFAPtFm/JJ5S2rdymqE3f2v0rDgoOoey4QDNZBVZ9uAHswzWEORqEp37zl6W
	 BJ2MHM7a+dUj1Ebmazg5YyiAtNHOTiL0cG2FoXyHcBl+2UvV0LGwxQ8ndTwV+L25yCCdu
	 8ZC5XOJi00CogxWlrlA0Y1+6xZbCHkuPiXZnjOj1TzK/CvJ5K2lZ2Co4bgg/moC5y9se/
	 A6vLTkAHIMDi/VhE3p868YyIKZsQUZzOL91Xp1Ofc7ngVjjzx8HjG5dsppjd7CKY+RyS4
	 gECQ/FACVXRJSqQkIFDLYq21zoMXxhzmUJCbRooIM13W7KAxuuL0/uN2KPnOceDcDVQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796312857;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=UwnCf9+YZjXYcY0mfXXV52m/3WLEwLlSBX5fDu9r0MU=;
	b=z/In/xCzTJDXmrA/OL2OJdcug4qNKz/VIRMg5PSiZeIF1UIfkaQPMAmCNrRFVdP4qMcF
	 syadkJja6rRumf9ovctRPtaD1F/ILva2KJcTNurXAlJj+XUiRl22s+A4G/fCunecHRwwz
	 fKTmIJrF+vmhHFu6xOsryiaPq1SmcMgUD9gSsaj8AOzJuNLgMNJCyplHDdZo5/VbFT59B
	 P+mxTbbAWL7XT//kAGvugairLnRHS5tUd6mS//WTRIQpcRoZRb3bELpuSV5Hj0+yQY1UX
	 BSgdKg5VMAANhjtHqwo+Vp8pVsNAvHNzEPn7bpsmpMUdlaUMU5CbYVnMyX2T9G4Okjw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=googlemail.com;
	spf=pass smtp.mailfrom=googlemail.com;
	dkim=pass header.d=googlemail.com header.i=@googlemail.com header.a=rsa-sha256 header.s=20260707 header.b=aSrN+eWv;
	arc=none smtp.remote-ip=209.85.208.46
Received: from mail-ed1-f46.google.com (mail-ed1-f46.google.com [209.85.208.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F2FD9606A322
	for <xenomai@lists.linux.dev>; Thu,  3 Dec 2026 15:47:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F2FD9606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=googlemail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=googlemail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=googlemail.com header.i=@googlemail.com header.a=rsa-sha256 header.s=20260707 header.b=aSrN+eWv
Received: by mail-ed1-f46.google.com with SMTP id 4fb4d7f45d1cf-6b8977f2785so19441896a12.3
        for <xenomai@lists.linux.dev>; Thu, 03 Dec 2026 07:47:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=googlemail.com; s=20260707; t=1796312855; x=1796917655; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UwnCf9+YZjXYcY0mfXXV52m/3WLEwLlSBX5fDu9r0MU=;
        b=aSrN+eWvT3vizr89JpBePmG9gfOg6H4xGDa7hLDOtmoJVbSjUTcDXeo3zi6IsbQinp
         WdP+pQ1fL37rlnElfOE81x6QwFL6L7sBLIxd4CEernix6Zyi4yt8i9jblVQjrGm7F6Yv
         egQEE8RyPFaAAGiVu+F9qoY15+YfMzWB8UU+T70uuyyYYeF00bAbiP6vXGhFFseSGsrL
         ZU1vMfRcqE7z/iLljiPkqxKou3LpZt+47yAGRlAMqbNHp/fdD4PCG/iSDGmOJsbVoEVP
         75lMBvGLSd8Rk8h80oWFJOJYi+L7ZvahVWf4GKrX4gU5O8ZZnuUWbp9PlFnqZM24zRxT
         POxg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796312855; x=1796917655;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=UwnCf9+YZjXYcY0mfXXV52m/3WLEwLlSBX5fDu9r0MU=;
        b=aWBRMp2mqVAwtnFsDkPB7/ttVItCsy3I2xFAgKG2L3uApG/XJuKf1RxjjRbuz1UkoW
         BZgqczjrA4U1jGZIIZaUpgF4pm/+UBx2omOMkWcpnx6rxdVBojjuN/seREdqvj1JJBRg
         qavRonOWEc4uFeIwlpfILF4M+jrXtFVvh68YGU3mm9yArer5YHsZUwZLsEcsk7VpF0pQ
         nPamofegmFxXQbwA0KvCsBEWJc5t5wVtMuBjWG1/uatl8EYwqncD7YpOxt79ZmW+2rd4
         UkjSABMS7QC+qXQUedVkp5fpZwemiVJoy+VTZrplq+UxxlTSD1xQIST1akYNIpcOPn5w
         vYjQ==
X-Forwarded-Encrypted: i=1; AL+hErE1HkVHusW568IyAAflulVurmI3mNRxh8L/L2YNqu7I0hPirHUORzpuvXa0wn0km0Ht1+5NMKjD@lists.linux.dev
X-Gm-Message-State: APuU4Z9kL+ky1/SVGsJiDDQiInqy/WMdkx2RzMhCuYXXQO1UQG9NLD/T
	+BaVnzDRhVkDgKc2cNgclWbsggE0mvEKpv3S4+RFmExW9bww1nfeoARO
X-Gm-Gg: AZFdTZeNXJVtFWBfX3ArKndF1SQhyEXC71l07MrFPh72/5OpVDuvtKxUOiJoqG0ICQf
	rgPXUiBd8XDOV98IDXIQxTImSj93MhyKUhB++45BC5rgQVL8BoyDOQlSs2uADc10iud0rRZ6/Ut
	jC5+/d9Y+eBgqarSYK8KJwK3Y9hAVG/dYj459ZFBNkgtMWWDFASquYtATEcPa0rLrLqiv2ZN93U
	lz+I7kZjfKC9tumPyYoo+sphBaHUdBVMCEYsMr9+oa/z7xDNNawSzjp1lUNwTHKk2cybGZ8HDRh
	s+VBv7VkeUPwvUgWI3c9qkd2A4A+8gBhY3HEmQTEQNpZJ6NMRrzAsRVmDLMY8FoHRJCYq+m9L0A
	wzOTjy10nr/E6mCxKg+XJHBr4QRZMpir5B9RQODqX/uPC5iwZuKt+eJDs1l7ZTiIaUlEihanSu2
	0bT9KHiZVsbvCfImGlQsHpOK4YcBGwv88XJ3pSt5KUInrmWZhQ03ENvvfDOnJ8KJg+Oy42cQI1p
	EpRasJ+17/i+corvtGXCuCfxs0VRoURXjzAVh3ucamEKpFwgjAR2U88r9oHUBC0Fc/yU11YzvH4
	njnpev818kZxaoqObom2xHzjK0bfLQFGxSUFC/2676AGx9HjLWV1yuXDdwUTM4lion3+PZYhIAj
	OzUDcCAXF9g==
X-Received: by 2002:a05:6402:5516:b0:6ba:857e:ae8b with SMTP id 4fb4d7f45d1cf-6ba857eb5f4mr27019197a12.44.1796312854897;
        Thu, 03 Dec 2026 07:47:34 -0800 (PST)
Received: from development2.visionsystems.local (mail.visionsystems.de. [213.209.99.202])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6ba370e78a7sm16640245a12.16.2026.12.03.07.47.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 07:47:34 -0800 (PST)
From: Yegor Yefremov <yegorslists@googlemail.com>
To: Florian Bezdeka <florian.bezdeka@siemens.com>
Cc: Yegor Yefremov <yegorslists@googlemail.com>,
	xenomai@lists.linux.dev,
	Jan Kiszka <jan.kiszka@siemens.com>
Subject: Re: [PATCH v3 2/5] lib/cobalt: Select the time64 vDSO call without __TIMESIZE
Date: Thu,  3 Dec 2026 16:47:33 +0100
Message-Id: <20261203154733.2377095-1-yegorslists@googlemail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <df3926e85fa125dd5d49e9a401b556bd9da3fe5f.camel@siemens.com>
References: <20261130094412.1802041-1-yegorslists@googlemail.com> <20261130094412.1802041-3-yegorslists@googlemail.com> <df3926e85fa125dd5d49e9a401b556bd9da3fe5f.camel@siemens.com>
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

On Thu, Dec 3, 2026 at 10:17 AM Florian Bezdeka
<florian.bezdeka@siemens.com> wrote:
> If we need to go this way we should convert all users at the same time.
> Means: Search for __USE_TIME_BITS64 and migrate to our own define.
> Proposal for a better name: XN_USE_TIME64.

Before I respin, I'd like to agree on what the define(s) should mean,
because the current users on next test two different things:

1. "time_t is 64-bit" - plain #ifdef __USE_TIME_BITS64:
   lib/cobalt/cond.h, mq.h, internal.c and most of wrappers_time64.c.
   All three libcs define __USE_TIME_BITS64 for this, including on
   64-bit targets (glibc: _TIME_BITS=64 or __TIMESIZE == 64; musl:
   always; uClibc-ng: with UCLIBC_USE_TIME64).

2. "64-bit time_t on a 32-bit target" - __USE_TIME_BITS64 &&
   __TIMESIZE == 32: the glibc __REDIRECTs in wrappers.h and pthread.h,
   pthread_timedmutex_lock_interruptible_np_time64(), the select()
   fallback, the vDSO selection and clocktest. Only glibc has
   __TIMESIZE (it also provides __USE_TIME64_REDIRECTS for this case),
   so on uClibc-ng and musl this is always false today.

There is also XN_USE_TIME64_SYSCALL in wrappers_time64.c, which is
1. plus an explicit 64-bit word size check (glibc before 2.34
has no __USE_TIME_BITS64 at all).

So my question: should XN_USE_TIME64 replace only 2. (and 1. stays on
__USE_TIME_BITS64, which already works for all libcs), or do you want
two Xenomai defines, e.g. XN_USE_TIME64 for 1. and another one for 2.?

Regarding your comment on 3/5:

> That seems wrong. __select64() is glibc specific, right, but still has
> to be used when glibc is being used.

On glibc, __STD(select) still resolves to __real___select64 via the
COBALT_DECL_TIME64 redirect, I checked the generated object. But you
are right for musl: there the "select" symbol is the time32 compat
one and the time64 one is __select_time64, reached via an asm label
in sys/select.h, so __real_select would be wrong with --wrap=select.
I'll handle that in v4.

(The header survey above was done with Claude's help and checked by me.)

Regards,
Yegor
