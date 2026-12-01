Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796139145;
	b=3JUtYKK41GIVnO96zGJ1E/bQfHUl5yESYft26pPMscdnAEk2YJ4HyPd4ltcoeUv6zf8X
	 WFSNHSOlYc0P3/a5SYDpn6kdGyDgEGFG6eNbzitYFwKilL9Sx/IYUavp+SimGhag5A/rn
	 jYUymnocQwBZH/aanmCrVP9HVJyObosV/BHKCLNz5RkDW41FQ7OrOFzGHDHoAbNt6g0FT
	 pZzn1/KC+Z4bVgQwbJN/KwLCjqqzDYQILoyAZ+aCmGTps4/vaOJwqZEF8g2mzHTvfNHQw
	 RNqklz9gKbs06xk8ZlyiUOrpfkWVGBH0tQ97NhHBg2+USLGGt6I6Hu+nPZ3BEiw97kQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796139145;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding:Content-Type;
	bh=v4JLYCfztIwJeHWH8JQAClUHeyTNUfBauOf8SvMg2lc=;
	b=qxFyaSTuNKgFhq30wp55J/pNcYvSs/lxZnv33EQ0IS637uX7JP+1kM3gYt6rUu7nDyko
	 sTbVBeMB0gzMh6aXkVQL+LPFb3zW7tpa/3t9GQ5fB45RPlGi109o+67rFO5eskHDZ8Nl2
	 p/gwgMrl3jHN3txX9FvzrWmoV9HlmeY2YAOecR/+Qh2C6csdebThqzEr9n+IXpUwgcA8Y
	 UjLwFUwfNzoerl33SL0FqC/5P2UftqdLJ8VzDD2DMFr1fUCsSMsjzprQzFnlIssf6DOI3
	 9qMJnPts3vcgZtuo4lhFqYhBkAM7nEpiEUUT5/Qs+5J13xRIMhOZ7uZAC/Ln5g7jx5w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=sigma-star.at;
	spf=pass smtp.mailfrom=sigma-star.at;
	dkim=pass header.d=sigma-star.at header.i=@sigma-star.at header.a=rsa-sha256 header.s=google header.b=MzDHqQQ3;
	arc=none smtp.remote-ip=209.85.128.48
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1C371606A32A
	for <xenomai@lists.linux.dev>; Tue,  1 Dec 2026 15:32:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1C371606A32A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=sigma-star.at
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sigma-star.at
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=sigma-star.at header.i=@sigma-star.at header.a=rsa-sha256 header.s=google header.b=MzDHqQQ3
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4bb64c99d2fso106271195e9.3
        for <xenomai@lists.linux.dev>; Tue, 01 Dec 2026 07:32:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=sigma-star.at; s=google; t=1796139142; x=1796743942; darn=lists.linux.dev;
        h=content-type:content-transfer-encoding:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=v4JLYCfztIwJeHWH8JQAClUHeyTNUfBauOf8SvMg2lc=;
        b=MzDHqQQ3/gQSa08dhh37TWrkgUDEQqv3t2OpEOgRv3EwbQ39lwLVqkFYtf4fTUPfNr
         LkOrbWEa7yIBtRK4Gphv40GF96fa9cvo65iVVJDd4W+FX4bOHxxWmoIZXJQ6TX0DGQhT
         2UdE7fYw3unvUoAoxPlDF4YTYoV2djL8JN/Z0ShhVVXorMyysKNnN1vALgWWiaRXLg9G
         FFXIEUESbzPpYGWXDw90i3TITO5bPPj2pwo0LaH2tP4eJo5tBjrLJCsEq1N5/0KC7I7K
         Clrrv4+rpjNCnU4d4Mwdg4T+yvxFjBZNUGRTT9b1pVZDZKOsIupWLNKjY8yT+31FBGdn
         LWPg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796139142; x=1796743942;
        h=content-type:content-transfer-encoding:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=v4JLYCfztIwJeHWH8JQAClUHeyTNUfBauOf8SvMg2lc=;
        b=BKrKFi7iiQfauV2Ohdsbsx8dPRAE7y1x+TR2J+s4yk7qt5HIHx33XRPyx5me9cutef
         lsHxyD48yoPOr2bkUrPcBEbj5d1HmCp9vBfHcvXClyCHx61W1mTVkiiosZ3eMaR+i+Wr
         Orw31D1jMK/bTG+yDM5Biev3M1S1bEMfQpIYpihVowRE3I463ladj+620klwGCuGX8H4
         SxqW751sFRMuy57yywAO38O56r/qx/CoiJVF8lT/J2HUmW82U5rIhwWMmHkwPoe56pib
         rokv/8WSc8Jb5Df4O2Vu/w/l7/DCfBlKmaOroSx9mNkfVu8mXaOoHuRNjnFfZDgyiX+j
         CPqQ==
X-Forwarded-Encrypted: i=1; AL+hErFp+8TOuO1HrYUVyE/PsKxOe1PKF0WnlLkwP/lBbPW+sUp0Bn/rYBK+rfxL4eNDdFh2iEt4TS6L@lists.linux.dev
X-Gm-Message-State: APuU4Z9h23N8biQ8L5FWN3KjqBkuS9/RWM2VVvwluR6JHMgLRLMaHIC2
	d4V8ZyxZ69mRicG2IFe/kU1zOu+gZYk/HGy0+aqi7RKzNxn6taNMSUagf8B6hJrfFHc=
X-Gm-Gg: AZFdTZf62CaZg40vgNDSTfnBDZZM16yywhuI/FFQM+0RrHqgjUYb+bfxkVahFhZZWO6
	BZrJ8MbA33tojNmesXmlK5trp2nbQbkNy4qSbGdLR26oNiqOpdTRBfEqJjHCd+Da1UVFCj9I7YT
	VPywCIyW7zF3ml6Hc3BY82Qei/cOHkxK9VnchIbgLg4rxWYIeAbMUKNRNI+p0AEkzLs31LkQcmw
	zl9Tm5NZyI7j/kjjBkra3rls4/QbS7DuCDL2nINbplqXVuhFtCfhiYKq0PgskJkZ9vvILdewdSJ
	lg09BmHEB8MCWRuPthb7slm/XQ1Cc/WLsxapgGL6B64qaphRqlBCQbdg8+teJVYFTj6BuSooQre
	7rKeDjWHZjdhZ/cGcPslyWfCjuIOD2JVVrggTLoyJv1Eeiqy9QPIMG9r0XTTsq89SemDtfaFQUb
	UTVu13bwvLVKm8KIamxEBVZDxexdofrZ7/Dwi4pKI8hodm7p+O239iGpOYlvANMR+rH3XeJiFAK
	5GhucFbImezAB0NKRXz7RFAkghvbK8UlAaRDQgT/Q3tRNTCt36mW21pH6faZO+9V1zYFwuCoaOf
	Vcez0Ikiq+Do
X-Received: by 2002:a05:600c:3b1a:b0:4bb:875b:3d91 with SMTP id 5b1f17b1804b1-4bb88820bfamr810013465e9.30.1796139141962;
        Tue, 01 Dec 2026 07:32:21 -0800 (PST)
Received: from somecomputer ([128.204.144.132])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb90655f5asm721137325e9.1.2026.12.01.07.32.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 07:32:21 -0800 (PST)
From: Richard Weinberger <richard@sigma-star.at>
To: "Richard Weinberger (sigma star gmbh)" <rw@kernel.org>,
 xenomai@lists.linux.dev, upstream@sigma-star.at
Cc: upstream+xenomai@sigma-star.at, Richard Weinberger <richard@nod.at>,
 Jan Kiszka <jan.kiszka@siemens.com>
Subject: Re: [RFC PATCH 0/5] RT throttling
Date: Tue, 01 Dec 2026 16:32:19 +0100
Message-ID: <FbjCFB5SSKylA6hCNmvZPQ@sigma-star.at>
In-Reply-To: <05e26a0e-8318-468a-a3ef-77af44e295e3@siemens.com>
References:
 <20261201141207.2876277-1-rw@kernel.org>
 <05e26a0e-8318-468a-a3ef-77af44e295e3@siemens.com>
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

On Dienstag, 1. Dezember 2026 16:29 'Jan Kiszka' via upstream wrote:
> On 01.12.26 15:12, Richard Weinberger (sigma star gmbh) wrote:
> > From: Richard Weinberger <richard@nod.at>
> >=20
> > This patch series implements an RT throttle like Linux has.
> > It allows limiting the total CPU time used by Cobalt threads,
> > if the limit is reached, Linux gets the CPU.
> >=20
> > That way, misbehaving applications won't kill the system and
> > will only get throttled instead of killed by the Xenomai runaway
> > thread detection.
> > The main reason I need this feature is because for a rather specific
> > use case, I need to limit the total available CPU time for all
> > userspace, so Xenomai plus Linux.
> >=20
> > I'm curious to read how much you'll hate this. ;-)
> >=20
>=20
> We unfortunately still have to fix the quota scheduler first. Then the
> test case should operate over all scheduler types.

What is broken about the quota scheduler?
I have never used it TBH.
=20
> And the watchdog should be come a feature on top of the throttling: When
> enabled, also signal the currently running thread. When not, just throttl=
e.

=46air.

Thanks,
//richard

=2D-=20
=E2=80=8B=E2=80=8B=E2=80=8B=E2=80=8B=E2=80=8Bsigma star gmbh | Eduard-Bodem=
=2DGasse 6, 6020 Innsbruck, AUT UID/VAT Nr:
ATU 66964118 | FN: 374287y


