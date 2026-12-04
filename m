Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.136.64.228
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796389404;
	b=BUrsEMT5eDNH81TbtHt0kYqV2yX8Sn+kPjzNDOr8Pu9yrskNCtMDfsIrshpUS22C5IJE
	 KWWTfmXNO0CgfPUk11dBugHYYZ5M/q/Ua+oEjpqBEnX/c7xZ2yFi+8HEtUP8yJ8Gtz3oj
	 dRCrscRdyHAujV+b122pKNYKsaWG1x0DOjY8Yj0MlNnkgx5uW5wU9BvoXm4nGoQAkv9g6
	 M8D1gbfXlS2I7GAmgni8DW/ZWGPlX+Lionk8vuu26WeqStGEooNSJ96Yf0gbzbBwK1nwv
	 Ip9e9kZ9cf8iPxlY/kNxqbaa5jRHYA32BgA1W3NXPaaivRkU+bNQyptTW3VT4CSTblQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796389404;
	h=DMARC-Filter:Received:DKIM-Signature:Message-ID:Subject:From:To:Cc:
	 Date:In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:X-Flowmailer-Platform:Feedback-ID;
	bh=6VXBg0xekx2DdV24hD3byMjIPS3UMDdL2/J8HNlrU+k=;
	b=Q56PycxQj4YGXj+NVYPYdwq6ItL9+lauR36qyWxUX3xw/tG2vWLTquEPFnPfKFLcam24
	 TK4J9BaKJ4xjBtgsfpgmzkEipBLKwh86mOVPwOATumvmWjczQFTdThm6/b3VQbLcN6q9E
	 DwO7sDlnJohxAijGEgULe/L96hZUZeHQYPYBJk4NQgUO+ajliSk+7W0873471D+3BGuBQ
	 wwOHbHV1hz42tOByJUE6ZX2ky/PmjWhssz4PWtWTn7G4W09DGP57KQ79wzZCF79QEdhAe
	 p8EVwBEVGjCCE8bUEeFcBAxespBA4MM+mEQw/nygviRrFuDYzhkPP0pCaZmWkmVO/TQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=siemens.com;
	spf=pass smtp.mailfrom=rts-flowmailer.siemens.com;
	dkim=pass header.d=siemens.com header.i=florian.bezdeka@siemens.com header.a=rsa-sha256 header.s=fm1 header.b=aIoUsXyv;
	arc=none smtp.remote-ip=185.136.64.228
Received: from mta-64-228.siemens.flowmailer.net (mta-64-228.siemens.flowmailer.net [185.136.64.228])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D65E2606A322
	for <xenomai@lists.linux.dev>; Fri,  4 Dec 2026 13:03:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D65E2606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=siemens.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=rts-flowmailer.siemens.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=siemens.com header.i=florian.bezdeka@siemens.com header.a=rsa-sha256 header.s=fm1 header.b=aIoUsXyv
Received: by mta-64-228.siemens.flowmailer.net with ESMTPSA id 2026120413031331340dba2000020753
        for <xenomai@lists.linux.dev>;
        Fri, 04 Dec 2026 14:03:13 +0100
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; s=fm1;
 d=siemens.com; i=florian.bezdeka@siemens.com;
 h=from:from:sender:to:to:cc:cc:subject:subject:content-type:content-type:content-transfer-encoding:content-transfer-encoding:References:In-Reply-To:Date:Message-ID:MIME-Version;
 bh=6VXBg0xekx2DdV24hD3byMjIPS3UMDdL2/J8HNlrU+k=;
 b=aIoUsXyvv7Trb9+wBeow/qbiVasDSngikqo8fnbHox0YFsiNFo3bJ6CA3TtBfARoxPJboK
 RXjPHT/yqDAkyJurlo/ORBMply9MxuiP5azGAQ6Y+aqYNHX0p0g1w9om80WdXCWCnADYEdzr
 hHvB/EvE9PLCYnkzGdPXjpOSOgm3dJeDonol9sq2Zt8ws1e68eT4mwsZBZ7hMqt4ZnvJfGbA
 xJsxbbj0eu4JQIah4FVvs3zoMyAc/7SStqrrwUwU6HiNuGRR/4yBPYVIX/mSG8ome8J8RSOo
 RSHMv5q1N+uH0A6FzVKji/EUdCx8QJUtfddgdK2XWFlhNtCAYMxvZaJg==;
Message-ID: <de6898b8db1b45eb6695a1fe8113f376cc31fec5.camel@siemens.com>
Subject: Re: [PATCH Dovetail v4 5/8] genirq: irq_pipeline: Decouple
 kernel/irq/pipeline.c from irqstate bit definitions
From: Florian Bezdeka <florian.bezdeka@siemens.com>
To: Jan Kiszka <jan.kiszka@siemens.com>, xenomai@lists.linux.dev
Cc: Philippe Gerum <rpm@xenomai.org>, Tobias Schaffner
	 <tobias.schaffner@siemens.com>
Date: Fri, 04 Dec 2026 14:03:12 +0100
In-Reply-To: <d1bb6941-ab71-43ba-ab35-de21e09b9293@siemens.com>
References: 
	<20260707-wip-flo-v7-1-arm-pipelining-fixes-v4-0-057b8af5a2ca@siemens.com>
	 <20260707-wip-flo-v7-1-arm-pipelining-fixes-v4-5-057b8af5a2ca@siemens.com>
	 <d1bb6941-ab71-43ba-ab35-de21e09b9293@siemens.com>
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

On Mon, 2026-11-30 at 13:05 +0100, Jan Kiszka wrote:
> On 07.07.26 11:50, Florian Bezdeka wrote:
> > This only affects architectures where CONFIG_GENERIC_ENTRY is not set.
> >=20
> > Moving the stall bit definitions into the architecture specific
> > implementations allows re-use of those definition within the arch
> > specifics.
> >=20
> > Moving the defines to include/linux/irq_pipeline.h turned out to
> > trigger a lot of trouble as re-use will live in asm/ where including
> > a "general" header is quite hard.
> >=20
> > The platform independent implementation will now need the following
> > arch specific hooks, all operating on the platform specific
> > struct pt_regs:
> >   - arch_kentry_test_stalled()
> >   - arch_kentry_test_hardirq()
> >   - arch_kentry_clear_irq_state()
> >   - arch_kentry_set_stalled()
> >   - arch_kentry_set_hardirq()
> >=20
> > Signed-off-by: Florian Bezdeka <florian.bezdeka@siemens.com>
> > ---
> >  kernel/irq/pipeline.c | 20 ++++++--------------
> >  1 file changed, 6 insertions(+), 14 deletions(-)
> >=20
> > diff --git a/kernel/irq/pipeline.c b/kernel/irq/pipeline.c
> > index ced7003a8444125ff38d71bf867ce34cfa0235f1..de401973c623017347468e4=
29e19b45d4b069524 100644
> > --- a/kernel/irq/pipeline.c
> > +++ b/kernel/irq/pipeline.c
> > @@ -1401,33 +1401,26 @@ void sync_current_irq_stage(void) /* hard irqs =
off */
> >   * in kernel context, indexed on the current register frame.
> >   */
> > =20
> > -#define KENTRY_STALL_BIT      BIT(0) /* Tracks INBAND_STALL_BIT */
> > -#define KENTRY_LOCKDEP_BIT    BIT(1) /* Tracks hardirqs_enabled */
> > -
> >  asmlinkage __visible noinstr void kentry_enter_pipelined(struct pt_reg=
s *regs)
> >  {
> > -=09long irqstate =3D 0;
> > -
> >  =09WARN_ON(irq_pipeline_debug() && !hard_irqs_disabled());
> > =20
> >  =09if (!running_inband())
> >  =09=09return;
> > =20
> > +=09arch_kentry_clear_irq_state(regs);
> > +
>=20
> My AI was scratching its head over this while reviewing
> arch/arm/mm/fault.c across all kernel branches:
>=20
> "kentry_enter_pipelined() returns before writing irqstate when the trap
> is taken on the oob stage. mark_trap_entry() then demotes to in-band,
> and fault.c reads that never-written slot through
> arch_kentry_test_stalled()."
>=20
> Valid point, think. Move arch_kentry_clear_irq_state before the
> running_inband?
>=20

Yep, there is a problem here, but that actually pre-dates this patch.
Let me check - again - if moving the clear operation before the bail out
is enough.
