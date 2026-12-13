Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797199927;
	b=LDcCpWIY48b/kWuS9BJ54rRGnspqtmQ9Y5eEL4IVyfiNGD9GiLgGzgoFdYlMy1RxOsKx
	 7OtTmbeq7m/iFyXMph8LJQd5jmSfLNlBVKHBtJ3q2UZw+cGcLx8by6WsYc3bLbMIM51Sg
	 BcYfE3Y8eyRxuhCI//vLdbjZPSM77ksw9q5t3NCdy0kb1qgjZPAHTWWgCaTI0Il//HZb0
	 sWNE3WW8A+wv/lRooJ1KOJEbM7gzObZkte6C7EAGZE4SY++KA5j759aCSkZNLCJitViKO
	 TirZTuAQVHz1WCw0rAM14OYwlZ/CfyPAV/qtoPOiAdeCFpwXRNGGkjP59NYGDWOltlg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797199927;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:MIME-Version:Content-Transfer-Encoding:Content-Type;
	bh=qyIRoEOAUDrH/Pa7lqoAbUWhLYwveCXoT2wabvcI7Go=;
	b=hdZAiIIvK23wW01DDbS0dRhMJdG7B7iKKd/ZvoQrcR2Ra9uvEhAl7FjH2hDAM9cVL28s
	 Y0iDuLUZN1zgM4NM1EXbCNasD7zk5Ne/v5O26bc16xwDZnjH3rK+RB59Za/rfaePuLbhb
	 UKpJ3GPHhAxvRiEx+klAluJ9NDJr/aFb0jRh1syoJGF/hJ++RXyjJHORAoxUNw7rAUUeE
	 7X0ASUYDrgp9ptcEMOTGqCpVnh7gpXhjakNUJ7Zp3oTSdj7z0LEsflTiunszbIUroMrYu
	 ovMTWopbtv7igF296Jr8FBfhThLov1XLYnAv8pc+gxh8xg8TNHb2WqSvjSeu3fAiBEQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=sigma-star.at;
	spf=pass smtp.mailfrom=sigma-star.at;
	dkim=pass header.d=sigma-star.at header.i=@sigma-star.at header.a=rsa-sha256 header.s=google header.b=YoJgXG1A;
	arc=none smtp.remote-ip=209.85.128.44
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 01291606A6AA
	for <xenomai@lists.linux.dev>; Sun, 13 Dec 2026 22:12:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 01291606A6AA
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=sigma-star.at
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sigma-star.at
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=sigma-star.at header.i=@sigma-star.at header.a=rsa-sha256 header.s=google header.b=YoJgXG1A
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4bc22955e6cso29000205e9.0
        for <xenomai@lists.linux.dev>; Sun, 13 Dec 2026 14:12:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=sigma-star.at; s=google; t=1797199924; x=1797804724; darn=lists.linux.dev;
        h=content-type:content-transfer-encoding:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qyIRoEOAUDrH/Pa7lqoAbUWhLYwveCXoT2wabvcI7Go=;
        b=YoJgXG1AcAz6PBpoAPk8ATFhqaiq4LM8q4IE8faddoGKxSqM6S1y+nYRKWT9oL09sJ
         otiDChNRWGo6b+0b7DkgjgG4Cj23gmZ5NI8J3ZA933kpmaa0h+rCGZoOOTe2EAtoP7Xv
         CkwsyVMs2M8neuj85ExRuKA9jXCKWLbIFrMtVlpp9ICox9JXPymIgYqH9KbWdVLtlOnc
         M5b5KSDb4cq3yxldQBMTuvJAAnvaVwHIzSVhZlEyKNMZemcj8USndHhnStU1Ap0fy3NL
         hsVjGRdEbJDVVjhyeZWsmNzH3PO6/H1RFZBs0YtsnMa/vbWVhxP3lE822AzGU8hzlfwA
         QOOA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797199924; x=1797804724;
        h=content-type:content-transfer-encoding:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=qyIRoEOAUDrH/Pa7lqoAbUWhLYwveCXoT2wabvcI7Go=;
        b=FBTRwytnDuQgfm7nBiMK/WGukMduIBFk0tSsLyWQAekhVbVqC9vhu5LCwSCpbky3Jt
         5cFb1mOs5SxNSf0AXgKW4+KJLceMKcXYAa4yNkgV/Y8Z9GIGNlQDzf6E4hSzOxsnimM+
         v2yvujq8QDjm9YwhWLrHde/Xm/kTUbbNaisu8/NZGA2GxvH3p75krLaqvRJ95UuNrWYv
         rYKW4muxFSVykV9W8Wo6Vcki2YcjDsjgdnS1hqyq6/kC70hn+4hMosv4c0Ur9ZvhnXc/
         KMi5+XQs2t2kS9XSckPDykMaBrr0PLXrxb9AcWFgh1Fc1wb4YUO5ye25ZS5RqAHxDUzN
         QRbg==
X-Gm-Message-State: APuU4Z+VMTkdohLExQYa2+0MrOehBYr2p6UTRvUy2IkVFDWQuTiotH4B
	HhJg4AGLX7QSHNp8bybdWKhnXxSrD4VbSiieHO0wpbCbUUpRYlAUgSjr3+Z0xZOT/5eTCDfUMXC
	yQWBA
X-Gm-Gg: AZFdTZeN2KFWIXDFUuuEkeJGLMhgp8SVPqVTVpJzfqbN9klu3nlnspfzay6mneM9vns
	WgCVdtWJrrYUYWTPzL2X1Zae+1ntY/QntxaOkWfpmYHpQHOAVCM3AfmbUHzB7nvHBOqKjkYhW4R
	TN8GUiWMD97Hcu7X+YUJlHklAvAGY/c2AOcCriO7POCPBJcp4JoWJ5Vk4U9fNzSS9RaJ8xbmz5F
	mBg35SsQfvvct+iVONyYXu5XfHdQ/0DfJRnUmlk9TZlnOgHf2+O7628YwBtEev7w1MnmwTG8q2K
	CGGXHpI9uYBxyo4zgUO9Rg61s+7sk2vEJoHYVRlzFhA/+1n0oSsqxVoHEjK0vG+0y42HctmYVwm
	bq8FSHvwOeOZ+dBMvJiRkh/52xhtnDKW597J64ixcWEj316Q85zqcik2SCT+2Yii01qoi4BdkGV
	XdZJBd4VBjJVsaWH+Jg+4bUyEf7rmV0xC7fiMn+/gD4pXrxXTKiPZnh+aVfWpWRHnahf66NP0TV
	PWvXLcR5bRd2p3uIt6dUmPHanVMwJZdOoTUGPvi1C5PIBsF5iztPn7pM+eupl5XglOqLOssT2yY
	CyuSPTlFBUQprhu2WLIwMHufsGWBa3CDt40NSDvBT/cVzFFijXsj7aSs077uUovFtrU7BO4rxXM
	lGYhJkjY+WTDQd8k=
X-Received: by 2002:a05:600c:350f:b0:4a5:75d2:c104 with SMTP id 5b1f17b1804b1-4bc368947e1mr78632295e9.22.1797199923940;
        Sun, 13 Dec 2026 14:12:03 -0800 (PST)
Received: from somecomputer (85-127-104-29.dsl.dynamic.surfer.at. [85.127.104.29])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc2a7824d4sm198589095e9.7.2026.12.13.14.12.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 14:12:03 -0800 (PST)
From: Richard Weinberger <richard@sigma-star.at>
To: xenomai@lists.linux.dev
Cc: upstream+xenomai@sigma-star.at
Subject: Teaching Sashiko Xenomai
Date: Sun, 13 Dec 2026 23:12:02 +0100
Message-ID: <vYMOW02GReWwHMO_bsAxYA@sigma-star.at>
X-Mailing-List: xenomai@lists.linux.dev
List-Id: <xenomai.lists.linux.dev>
List-Post: <mailto:xenomai@lists.linux.dev>
List-Help: <mailto:xenomai+help@lists.linux.dev>
List-Subscribe: <mailto:xenomai+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:xenomai+unsubscribe@lists.linux.dev>
List-Owner: <mailto:xenomai+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset="utf-8"

Hi!

Lately I found some time to play with a local Sashiko instance and
wondered how to integrate Xenomai.

After a little messing around I managed to create an initial integration I'=
d love
to share with you:
https://github.com/richardweinberger/sashiko/blob/rw/xenomai/designs/DESIGN=
_XENOMAI_REVIEW.md

Xenomai is challenging in two ways:
1. It layers on top of Linux, so existing Sashiko review prompts should
get reused instead of copied. Fixed by adding overlay support to Sashiko.
2. It consists of many different git trees, user- and kernel space,
hopefully addressed by having detailed review prompts with match patterns.

The review prompts have been mostly created using an LLM.
I prepared a document with more or less everything I know about Xenomai,
including pointers to the documentation and let the LLM digest it.
The prompts have been further refined by inspecting the git history
and looking at what kind of bugs various commits fix.
This is also how the Sashiko integration has been tested. I asked it to rev=
iew
known broken commits.

So, please have a look at the prompts, I bet there is still room for improv=
ement.

If you like my approach, I'd ask the Sashiko maintainers to integrate Xenom=
ai.
As a next step we could try getting Sashiko on the mailing list.

Thanks,
//richard

=2D-=20
=E2=80=8B=E2=80=8B=E2=80=8B=E2=80=8B=E2=80=8Bsigma star gmbh | Eduard-Bodem=
=2DGasse 6, 6020 Innsbruck, AUT UID/VAT Nr:
ATU 66964118 | FN: 374287y


