Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.136.65.227
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796076047;
	b=buFWOn/AvaWC+OWW9k4cqHevNZUtf+QYMG+WBVfER1Rrmzxzd8skxUb7HUT0Y4uOpwGF
	 y5LfR8bUbGTDiDxyKhgWv83JirxFJsh36m6m3vkaM+DX6h4MvDZDDiybBvtZw1NpRgWlk
	 Mhu72AlnvP98+5p9T22c2u1RB8hcqe8YPI5QXldQZfj0TG1R48SXolgB4PJH0DVrUgX8m
	 rCCTl96PT1BTMYfRLga1LWLs7ax8nUb8pyAMcO71wOi+9eMToPrtJkm1E3Uk7m7BKPmuI
	 /m71G6QmyjiSRcguAAd1KQ7+kwhGQzjqUPYRF+nSH+1gET90tih0DPsKTJd87qZHpKw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796076047;
	h=DMARC-Filter:Received:DKIM-Signature:Message-ID:Subject:From:To:Cc:
	 Date:In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:X-Flowmailer-Platform:Feedback-ID;
	bh=hQe0ajeM0pBzq0dxou8aEGDVLGUzX6KnKTNrpSd8gxA=;
	b=GxSiXjTHhPDJiQYozj7V+9VBHtZH4l4h0vqfXBy0b+j4CG4/5RkRl7/qofQzQgEkD9Tj
	 Nz5vsFvqG7rQZIBCSJ5o0E/8JXqpD7YQpq2+aLXFjrkqn5Sd7jHDww0oKPvZSwsjye9T1
	 +sNtWT+qmv3Mp4Bzm2QxTCSyhZgfroBJWpXTMBYWzUDv3x+/3LH+gfBNGKaHYLxw1gdhU
	 WKRcC0FrEXQ1WlnUFnROhyX3IIITQLgl+dEs96W35/qOeph5gOSfsto7vNx2PRc+WdT1V
	 f+Vfx+8jFNgY/91i1hNatlG/1U5yKqoXprDP9Pv7bFbrITQzuk20l8MgnDv3TgCpTfw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=siemens.com;
	spf=pass smtp.mailfrom=rts-flowmailer.siemens.com;
	dkim=pass header.d=siemens.com header.i=florian.bezdeka@siemens.com header.a=rsa-sha256 header.s=fm1 header.b=RVKKzq+8;
	arc=none smtp.remote-ip=185.136.65.227
Received: from mta-65-227.siemens.flowmailer.net (mta-65-227.siemens.flowmailer.net [185.136.65.227])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0F5F2606A31A
	for <xenomai@lists.linux.dev>; Mon, 30 Nov 2026 22:00:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0F5F2606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=siemens.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=rts-flowmailer.siemens.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=siemens.com header.i=florian.bezdeka@siemens.com header.a=rsa-sha256 header.s=fm1 header.b=RVKKzq+8
Received: by mta-65-227.siemens.flowmailer.net with ESMTPSA id 2026113022003566c09082560002076c
        for <xenomai@lists.linux.dev>;
        Mon, 30 Nov 2026 23:00:35 +0100
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; s=fm1;
 d=siemens.com; i=florian.bezdeka@siemens.com;
 h=from:from:sender:to:to:cc:cc:subject:subject:content-type:content-type:content-transfer-encoding:content-transfer-encoding:References:In-Reply-To:Date:Message-ID:MIME-Version;
 bh=hQe0ajeM0pBzq0dxou8aEGDVLGUzX6KnKTNrpSd8gxA=;
 b=RVKKzq+89EbHHQtjzdK50VzJugyAVo+5GSS7gwfQj5Id5+u/+eeqERx+CYA/1948jzQuNk
 LS9yuH4P1wJ34kfwqWnwP4LnKuJc5KFedf1qJTZmONMz+Kqxto4AQzbPYfSqVwZQ50i3ZYRS
 kE7URIR5bEm5xl0pJScNR8DccpUJ7xL044uxbnDmkSYah4FVl1H9ger07vjRBWD6ePPnOuMf
 p2LRovWS65TiJ9wQom/FiPxR9p5V2LefJEnGz29HN/7/0IB6mXt9hH/1LSZXZIhkojore8w4
 6hup5eELqhqxaTYMNVKGwitEUr7Ye6cNwMGr3VHDIpm2goRnp/dzM5sQ==;
Message-ID: <e634d1a129e9e6c6bf80df6d0c269635ffe04207.camel@siemens.com>
Subject: Re: [PATCH] arm64: dovetail: Allow for fixed-up undef user traps
From: Florian Bezdeka <florian.bezdeka@siemens.com>
To: Jan Kiszka <jan.kiszka@siemens.com>, Philippe Gerum <rpm@xenomai.org>, 
 Xenomai <xenomai@lists.linux.dev>
Cc: "Kowalsky, Clara" <clara.kowalsky@siemens.com>
Date: Mon, 30 Nov 2026 23:00:35 +0100
In-Reply-To: <5e9c444b-2c99-478f-9340-a7a19369168d@siemens.com>
References: <5e9c444b-2c99-478f-9340-a7a19369168d@siemens.com>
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

On Mon, 2026-11-30 at 16:22 +0100, Jan Kiszka wrote:
> From: Jan Kiszka <jan.kiszka@siemens.com>
>=20
> a26701e265e51 added an early return from the arm64 do_undefinstr while
> the actual interception happened only later in the function. The LLM
> suspects that this hunk was actually meant for 32-bit ARM, but there is
> no prove. ca33f993e tried to complete/correct the arm64 trap handling,
> but missed this wrong pattern:
>=20
> mark_trap_entry assumes that there is no fix-up possible and actually
> BUGs if it is attempted. That makes running_oob is pointless. To permit
> a fixup, we have to use mark_cond_trap_entry, and we must return
> immediately, skipping the mark_trap_exit call.
>=20
> Signed-off-by: Jan Kiszka <jan.kiszka@siemens.com>
> ---
>=20
> The LLM noted that 5.10 and 5.15 are inconsistent here and said that=20
> 5.10 was bad but the actual issue was mark_trap -> mark_cond_trap.
>=20
>  arch/arm64/kernel/traps.c | 10 ++--------
>  1 file changed, 2 insertions(+), 8 deletions(-)
>=20
> diff --git a/arch/arm64/kernel/traps.c b/arch/arm64/kernel/traps.c
> index c4b29129022fa..306907ece8e33 100644
> --- a/arch/arm64/kernel/traps.c
> +++ b/arch/arm64/kernel/traps.c
> @@ -457,14 +457,8 @@ void do_el0_undef(struct pt_regs *regs, unsigned lon=
g esr)
>  {
>  =09u32 insn;
> =20
> -=09mark_trap_entry(ARM64_TRAP_UNDI, regs);
>=20

Let's separate the hunk here.

> -
> -=09/*
> -=09 * If the companion core did not switched us to in-band
> -=09 * context, we may assume that it has handled the trap.
> -=09 */
> -=09if (running_oob())
> -=09=09goto out_exit;

Agree. The part above - up to the separation line - looks a bit strange.
In case CONFIG_DOVETAIL_DEBUG is set, running_oob() will always be
false. But: In case it's disabled - usual for production kernels - it
might still be true. mark_trap_exit() should be bypassed in this case.

> +=09if (!mark_cond_trap_entry(ARM64_TRAP_UNDI, regs))
> +=09=09return;

Why should we migrate to _cond_ here? There is only one user in
arch/arm64, and that is mark_trap_entry().

What exactly makes this trap different from all the others?

Looking at all the others, and especially the missing return value
checking, I assume that the overall assumption is, that
mark_trap_entry() - on arm64 - is never returning false. Seems we rely
on testing with CONFIG_DOVETAIL_DEBUG set.

If I'm right, I see=C2=A0two ways of fixing:

a) Rely on testing. Assume mark_trap_entry() returns true. Always.
   Remove the running_oob() check as proposed here.

b) Migrate all users and add the necessary checking of the return value.

> =20
>  =09/* check for AArch32 breakpoint instructions */
>  =09if (try_handle_aarch32_break(regs))
> --=20
> 2.47.3
