Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.136.65.226
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796304783;
	b=Q/xOx6INnz/WCyOhOeW6xDX2kppFHtzg/pPWWsE7sMaYQNL5HXtSOlMHJEDN9pn9/T+d
	 YXuGG/tBIGJcrtRw0w8wZKID8stOq2GigxdEbxN4Tf40JERQNDX7qkZhTxkA4tJxO2kAV
	 Qo6lvVxy8AIl6K+f8RWhkgmsCwbYgumMDDWfIc4V5zH3P8+oA4WFdpJT+NP6tEi5oY+cc
	 s7zwYn832GOIQ3MNR6cI23lWOJGqYP2xRvqkHS9AsvyXH3Y14e/cVL6tpOF0+D9d9yyqv
	 wP4V2q5GZkF2pl+Q/F2ol5/Evm3+J26J/DIOPmN6h9BUWgEbxAPJb10lqBX21PIZ0Tg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796304783;
	h=DMARC-Filter:Received:DKIM-Signature:Message-ID:Subject:From:To:Cc:
	 Date:In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:X-Flowmailer-Platform:Feedback-ID;
	bh=BdeBsCs4CifGArMLOGRPYdncydzwEFWMt7DDLT7AqR0=;
	b=i/v2NfNgQyxNsQbsB0rtK7FQ4CsvchoEdKwe+SQ1unhAJsR/jMvNW6sEZxRWM8GS6G+m
	 /Y3rjkIbQ4tk77p48OWXNUq6CoiHCZK4cL1bremT8C+L3Op899sGv0Y/3PWfYw+JfYF2w
	 sscReuIAZBnAsUWgdA4DWBQjsrbgbGWHy/R3HA8Ga0gKkhVKmCkG8CODxFZjPJEgZNl1H
	 PK7/l1mbXPZoGDNcU6vtTW46ohAFLyrXBuqosbXTJVCW+NjvqMCofBb7owA6w5RLNru4S
	 SMJ3iC6gzvA0ibp1ggmauAgS76d/f79FG3JWTOIkZpNT9WGk2tyIMF6vjP4qOqgQm/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=siemens.com;
	spf=pass smtp.mailfrom=rts-flowmailer.siemens.com;
	dkim=pass header.d=siemens.com header.i=florian.bezdeka@siemens.com header.a=rsa-sha256 header.s=fm1 header.b=mbAXQu0G;
	arc=none smtp.remote-ip=185.136.65.226
Received: from mta-65-226.siemens.flowmailer.net (mta-65-226.siemens.flowmailer.net [185.136.65.226])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6D59F606A322
	for <xenomai@lists.linux.dev>; Thu,  3 Dec 2026 13:33:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6D59F606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=siemens.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=rts-flowmailer.siemens.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=siemens.com header.i=florian.bezdeka@siemens.com header.a=rsa-sha256 header.s=fm1 header.b=mbAXQu0G
Received: by mta-65-226.siemens.flowmailer.net with ESMTPSA id 202612031332576ceda3c5b900020728
        for <xenomai@lists.linux.dev>;
        Thu, 03 Dec 2026 14:32:57 +0100
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; s=fm1;
 d=siemens.com; i=florian.bezdeka@siemens.com;
 h=from:from:sender:to:to:cc:cc:subject:subject:content-type:content-type:content-transfer-encoding:content-transfer-encoding:References:In-Reply-To:Date:Message-ID:MIME-Version;
 bh=BdeBsCs4CifGArMLOGRPYdncydzwEFWMt7DDLT7AqR0=;
 b=mbAXQu0GEX+sIjad+axV/PVQlD7VWNNux5iA54UK2ECozHVWAFWj1N3qYmJDAy+VkpzbUK
 yX0Y0t+MLu92s+X3r7o6sQuydp3YTzefhphX5CUpSQA8kSQc2BtkKdEJFnqLwTSeIr1lUpK/
 tsiZZGGwSFmJJ+nNr/fRLtbh7KYCmfOhiBPXtoD67/i1AgDs73fJSWciLpsNbvGE2K+L4J+z
 5FH6Kl+bBVLhYN70IUglPTPcf+8ILieky/bQ1+zvjmgVgES39MbumLhnT4Jyn1QQ3xYpprgF
 FF89hRJ1eEPZjOTxHc3tF3rMiTQaSE5c0J3Q20xaPzCGcfwbu585G3bw==;
Message-ID: <ca091b1dcdfcebdd79f5cbd036e8a0d9f827fdea.camel@siemens.com>
Subject: Re: [PATCH] arm64: dovetail: Allow for fixed-up undef user traps
From: Florian Bezdeka <florian.bezdeka@siemens.com>
To: Jan Kiszka <jan.kiszka@siemens.com>, Philippe Gerum <rpm@xenomai.org>, 
 Xenomai <xenomai@lists.linux.dev>
Cc: "Kowalsky, Clara" <clara.kowalsky@siemens.com>
Date: Thu, 03 Dec 2026 14:32:56 +0100
In-Reply-To: <6017b069-9519-47ca-887f-602b7ccc612b@siemens.com>
References: <5e9c444b-2c99-478f-9340-a7a19369168d@siemens.com>
	 <7a8b3975d327d77b63c59669d1a1c2e9040ca7bf.camel@siemens.com>
	 <6017b069-9519-47ca-887f-602b7ccc612b@siemens.com>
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

On Tue, 2026-12-01 at 09:07 +0100, Jan Kiszka wrote:
> On 01.12.26 00:10, Florian Bezdeka wrote:
> > On Mon, 2026-11-30 at 16:22 +0100, Jan Kiszka wrote:
> > > From: Jan Kiszka <jan.kiszka@siemens.com>
> > >=20
> > > a26701e265e51 added an early return from the arm64 do_undefinstr whil=
e
> > > the actual interception happened only later in the function. The LLM
> > > suspects that this hunk was actually meant for 32-bit ARM, but there =
is
> > > no prove. ca33f993e tried to complete/correct the arm64 trap handling=
,
> > > but missed this wrong pattern:
> > >=20
> > > mark_trap_entry assumes that there is no fix-up possible and actually
> > > BUGs if it is attempted. That makes running_oob is pointless. To perm=
it
> > > a fixup, we have to use mark_cond_trap_entry, and we must return
> > > immediately, skipping the mark_trap_exit call.
> > >=20
> > > Signed-off-by: Jan Kiszka <jan.kiszka@siemens.com>
> > > ---
> > >=20
> > > The LLM noted that 5.10 and 5.15 are inconsistent here and said that=
=20
> > > 5.10 was bad but the actual issue was mark_trap -> mark_cond_trap.
> > >=20
> > >  arch/arm64/kernel/traps.c | 10 ++--------
> > >  1 file changed, 2 insertions(+), 8 deletions(-)
> > >=20
> > > diff --git a/arch/arm64/kernel/traps.c b/arch/arm64/kernel/traps.c
> > > index c4b29129022fa..306907ece8e33 100644
> > > --- a/arch/arm64/kernel/traps.c
> > > +++ b/arch/arm64/kernel/traps.c
> > > @@ -457,14 +457,8 @@ void do_el0_undef(struct pt_regs *regs, unsigned=
 long esr)
> > >  {
> > >  =09u32 insn;
> > > =20
> > > -=09mark_trap_entry(ARM64_TRAP_UNDI, regs);
> > > -
> > > -=09/*
> > > -=09 * If the companion core did not switched us to in-band
> > > -=09 * context, we may assume that it has handled the trap.
> > > -=09 */
> > > -=09if (running_oob())
> > > -=09=09goto out_exit;
> > > +=09if (!mark_cond_trap_entry(ARM64_TRAP_UNDI, regs))
> > > +=09=09return;
> >=20
> > Ha, just learned that the co-kernel is able to handle ARM64_TRAP_UNDI
> > from the oob stage completely. That's the difference to the other traps=
.
> >=20
> > As we are entering over EL0, we don't have to check for user_regs().
> >=20
> > But what about EL1? Seems we have a co-kernel notification on arm
> > (__und_svc) but I couldn't find the notification on arm64.
> >=20
>=20
> Internally and at Richard's customer, we are using OOB trap handling on
> x86 at least. But ARM and ARM64 are not fully enabled upstream, or at
> least fully tested. I'm pretty sure we will find more corner cases if we
> dig deeper or let the AI do this.
>=20

Just saying that this patch is most likely incomplete as it misses the
EL1 part.

And as I noticed today, the "pattern" was introduced by one of your
other AI patches. Not sure if we can trust the patches for ARM already.
The AI claims that the co-kernel is able to handle this trap completely
from the oob stage. I have to read more code to actually confirm that.
