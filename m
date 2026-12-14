Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797242838;
	b=fCku27aQgU8lOKpHwBwNhcy1ZgvmrbSuRbpE9jyq5GHwPUiPrkQjJmVtv6UYCdt/lug6
	 j5oNIIQnrTgMBA2+JRIrHoqirVnIpUlNP44niBWVtm0NmM+1+VTULjO5zadLdx1XLdG/P
	 K0ajxT6KgWCp7jsNa57DxQs9fvQuAYTT4mdbIVA8fm7J0VDAXrfi8YzYiDeA+NRcSs6KZ
	 qhSY73UrNU4bA9Y31y+gUQymI4OjkBxV0wGN78PIsoqLgnpNhpObI5psd8q7H9vhcXOTD
	 YfIwkNWfjdDhAsMT1LwU3x4+bGSrhXdKOmngzy+uyM7tNXyAkXORivjk89JPC7cofjw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797242838;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding:Content-Type;
	bh=qO7vQo8aC/X7/zc5f8vdq/5wsOKRmmxEugz7KCOME5s=;
	b=FgS3qbfLpxcqvFc3d2N2c4zsVbhwrIFw1A+UUzTUoOXr//0b0colqZaA/Wjc3+Cw0ylT
	 cjtnFYB4oqA5cz23/aTdJ9YZWdLTuYqMlW+aQT/TPGIV8NHIpydIpiGIf+3doH6wwqHt8
	 J3/jxHcnj5y8DnrrmCpXka2vMmLCSL8lUiuyTT8HWKfZQgXl1Y3+yozb2Ig+IoVNtlYIt
	 RY0kR51pqrUFrT8ABo46UvDi6mtDlbPwLvm8OqGCE0iTgciS0jpfN4bBtKDeMW05SdRMg
	 vuStEiF4KN6fjZTCN8hPI2DEKblwcDhN5bhYG6hJt5tTVV/5YQdvInCy5D9o/AgHaSQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=sigma-star.at;
	spf=pass smtp.mailfrom=sigma-star.at;
	dkim=pass header.d=sigma-star.at header.i=@sigma-star.at header.a=rsa-sha256 header.s=google header.b=MTzC5l+K;
	arc=none smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 05C8E606A329
	for <xenomai@lists.linux.dev>; Mon, 14 Dec 2026 10:07:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 05C8E606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=sigma-star.at
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sigma-star.at
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=sigma-star.at header.i=@sigma-star.at header.a=rsa-sha256 header.s=google header.b=MTzC5l+K
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4bc1bb3e785so13853475e9.1
        for <xenomai@lists.linux.dev>; Mon, 14 Dec 2026 02:07:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=sigma-star.at; s=google; t=1797242835; x=1797847635; darn=lists.linux.dev;
        h=content-type:content-transfer-encoding:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=qO7vQo8aC/X7/zc5f8vdq/5wsOKRmmxEugz7KCOME5s=;
        b=MTzC5l+KBXEMb6ms2FbsoUbNc2TsE7gLxXl2bajzLoCsao0Bgg4wZt6johoV3Z0SeI
         2HxcKrj3YVoCOFdSMD90fnGlgPFEYJzf5MtP243ueotihyOA3qz7pUHSAmsWMJNK3nzg
         46MGbMhkT8O91EJ0KGd1d4u3yBYclSFVvX0cwBGvhIn0FIZDBxh2RDAVJkvgwndw9Sjk
         4FAONTGVo74VDOGhK/LezrgOHgkvrz9NDEm1WNoBRgTdlYlKIb/+nAPQ0VpdBheXTecG
         c6V60HYJwUs9SaJAo7ifCbgZ2Yekgr7R5jIZzp34YfzsGCiaqVuLFuknXbdhsVuib583
         65+Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797242835; x=1797847635;
        h=content-type:content-transfer-encoding:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qO7vQo8aC/X7/zc5f8vdq/5wsOKRmmxEugz7KCOME5s=;
        b=Ej/XND73GpuahasAgnTRiOmFEQ9PvVuGpE6a6E+TCdDuw2VeWZs/23qMkCNDKNcL+P
         /02OEJOyhMxSOfWrCVKgRSbfB/RcROXYC8LYkbfj54I2v///4gdN4EBMrgxEw/jQn12J
         jXvjj30GUFAs1JC8BKzBaoJdP9vruwEP2u70u9iKAVr0pfx075I/peL0yu9p3TvMejP1
         10dZuTUkcU83lZlp7QKDVu4dF4/F69eGKywYPlhys9hxBH8QyZgr4PeJCpxWw9yDy+FI
         HL8b5u5+Qq8bmvFzTYD+6BSW6Jz8BN7CG5xwqmyilHRJ1nLvOM2X+vxDECODiy78SxQk
         tZIA==
X-Forwarded-Encrypted: i=1; AL+hErHOMhMKz/wWohZqLkZ9z7vVTgodrimaQbFody9Xugm8ZPCuHihoNxDOtgK2FPuijRw9x/hvrO7e@lists.linux.dev
X-Gm-Message-State: APuU4Z/itHM7gU1orIW1VU+VjjXP+WmjD0Bz0aqNNmPmP4rwQOCSVNNI
	LZ6RDE6E2rg71gUotatlKdgRMiUtazBbCsnWPXaBYzrh76m98KMQ/+gO4NW9/xIqZlY=
X-Gm-Gg: AZFdTZdXrmHmWY2VCO5e07+bWGWkwhwSGZcwCzkm3sSj1799pTBqmSitaUEF5+gwIzL
	GO0Y44IhjddcIlJEPcAu1+qMO4qllNzBohucaWjsst9+/GzDGxh8mvPIPLIZ5o5G8ydkk9rY4Xe
	AHYq/YyAJy2wSRbOw4CImYGDBvLcC1qZkVrG3xDWu7pz8YNyhCcfakum2uQGXGCwbQ/s+azaeKP
	Kh+LrBWQGK3L9BMBag1NHIFYqArq9T8CmxcbMIqUy840TaPylT/Areh2x7pBtc/AzOCh9Bectyr
	PP5OG7BwRxoiyVPELnwwJAkyri7IHkQIDUR1gQnGSZ7xRfgDrLcgfR1MVqFskl9N0eX7fo2Z2ix
	VnkyeM7kyKeEplaSdQKv0qb1rgujTs0vr90WbSVwlax+02QdUm845XYyolV6uZCBlhBwH7xRxsf
	3+Vr114+ow3SGNsqINSsFaiL4UTSZb1Lev+wkSm9pAecq16o1Nrf/gf5eshN5/ifu31OeQH15AB
	ZEVKnErBNHKHGlkmbtq3ayZ55SLozaufakHcjQc86IeUg3ApPIu7GQS2h9GB+CNQ2FOuCbKz6Po
	k2FxrZkCu3AW/ZybyFsJjsM2rV9d3d8ZaQdGofhrVF8qmWgE4Ow=
X-Received: by 2002:a05:600c:3c89:b0:4bc:21d1:6aed with SMTP id 5b1f17b1804b1-4bc34d7db05mr117034995e9.24.1797242835130;
        Mon, 14 Dec 2026 02:07:15 -0800 (PST)
Received: from somecomputer ([82.150.214.1])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc2a4960absm349204875e9.8.2026.12.14.02.07.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 02:07:14 -0800 (PST)
From: Richard Weinberger <richard@sigma-star.at>
To: Jan Kiszka <jan.kiszka@siemens.com>, Philippe Gerum <rpm@xenomai.org>
Cc: "Richard Weinberger (sigma star gmbh)" <rw@kernel.org>,
 xenomai@lists.linux.dev, upstream@sigma-star.at,
 upstream+xenomai@sigma-star.at, Richard Weinberger <richard@nod.at>
Subject: Re: [RFC PATCH 0/5] RT throttling
Date: Mon, 14 Dec 2026 11:07:14 +0100
Message-ID: <NFwj8YvVRvGAqF88qhPkMg@sigma-star.at>
In-Reply-To: <87ik13o924.fsf@xenomai.org>
References:
 <20261201141207.2876277-1-rw@kernel.org> <87qzfroe1d.fsf@xenomai.org>
 <87ik13o924.fsf@xenomai.org>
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

On Dienstag, 8. Dezember 2026 20:40 Philippe Gerum wrote:
> Philippe Gerum <rpm@xenomai.org> writes:
>=20
> > Jan Kiszka <jan.kiszka@siemens.com> writes:
> >
> >> On 01.12.26 16:38, Richard Weinberger wrote:
> >>> On Dienstag, 1. Dezember 2026 16:36 Jan Kiszka wrote:
> >>>>>> We unfortunately still have to fix the quota scheduler first. Then=
 the
> >>>>>> test case should operate over all scheduler types.
> >>>>>
> >>>>> What is broken about the quota scheduler?
> >>>>> I have never used it TBH.
> >>>>
> >>>> Everything. Still in my backlock to finalize the fix qualification.
> >>>>
> >>>> You triggered that finding back then via the SIGSHADOW analysis. ;)
> >>>=20
> >>> When it's broken all over the place, it has likely no users, so let's=
 drop it?
> >>>=20
> >>
> >> It's part of Xenomai 4 as well, probably fixed there, but we need to
> >> qualify both anyway.
> >>
> >
> > No, quota is not correct in x4 yet. I'm on it.
>=20
> Specifically, there is a truckload of conditions created by PI handling
> which happily break the logic in several places, and all schedulers but
> FIFO may be affected. SCHED_QUOTA is, definitely. These issues predate
> the latest rewrite in many cases, although the new sched_switch()
> handler adds more to the bill.
>=20
> I'm fixing them piecemeal, so that backporting each separate commit to
> x3 should be a tractable task.

So, how shall I proceed?
Reimplementing the watchdog feature on-top of the throttle makes a lot of s=
ense to me.
I'd start with this.
In the meanwhile you could work on SCHED_QUOTA. I don't see SCHED_QUOTA as
a hard blocker for this feature.

Thanks,
//richard

=2D-=20
=E2=80=8B=E2=80=8B=E2=80=8B=E2=80=8B=E2=80=8Bsigma star gmbh | Eduard-Bodem=
=2DGasse 6, 6020 Innsbruck, AUT UID/VAT Nr:
ATU 66964118 | FN: 374287y


