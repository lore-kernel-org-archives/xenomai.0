Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.136.64.227
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796390897;
	b=2Cw72ddSjzuImoThDpBdnB1ug90nZwC9YaKGGBWzn8S19g/9YeQPpXCTYIZ/OoTmOcka
	 lANe3CIl5u7f1SdAYVICwu/vZY2Q8Sr9tVhQhd9kTwwl07exobZ403XjvOm1vyOlo3uht
	 Uc1SfEDDUBdg1VNv4iVA2uXKquYtkR5xuYC7NKd6zQpiG7c5aaCebZDoFaXiePvQ3yfFP
	 7YupKQbptkf82oJtFExAYHq5Y/aYlRqv1Nq26Y/iCCeaktDc8gSXHyCHGAIOqaxQDJjoM
	 i9RN2PHtC/rncZ56SgsqTw/S8iZ/1li06Pr5g1+L8AGpoKioaZM1b8vkJ/imQ8ClRCA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796390897;
	h=DMARC-Filter:Received:DKIM-Signature:Message-ID:Subject:From:To:Cc:
	 Date:In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:X-Flowmailer-Platform:Feedback-ID;
	bh=YYCmsAaddK6qYdXSfGz+Gqelj52UBaAUZ7CRhPTXEpk=;
	b=fuTuOMyl4jNLUVq4bV020fKrgCUO95K1l7C3JC9yEBGAhRdUAowsvXnruWJ5l+bLtXeV
	 0HE0RfgBCxysrIqFe9CRZbA4DKdoE+ULaPIKE9dd0S14yVEJ4yQ4VD5s2S2HwUohd/Ze/
	 TDP2TFsgeWknpNLGSqAxjNql0BC1BQp702CCCvgg5ow+0Kje+H6AxW0dSUAmwGiYp0gSj
	 JbKN5z/vhqswrQ3D0/OHt7M71Q7JvklpitsFc2PeVhsUTsO/MJRMWcnd3Ikgwg0wLdJbX
	 TDlOXt29c/q/4xPJsHe1JoTVC6DoMR4QsqhwlI1D1CNO+sKMVfznMGZk7RitBW0d1YQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=siemens.com;
	spf=pass smtp.mailfrom=rts-flowmailer.siemens.com;
	dkim=pass header.d=siemens.com header.i=florian.bezdeka@siemens.com header.a=rsa-sha256 header.s=fm1 header.b=WC1guTWY;
	arc=none smtp.remote-ip=185.136.64.227
Received: from mta-64-227.siemens.flowmailer.net (mta-64-227.siemens.flowmailer.net [185.136.64.227])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F3EE8606A322
	for <xenomai@lists.linux.dev>; Fri,  4 Dec 2026 13:28:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F3EE8606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=siemens.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=rts-flowmailer.siemens.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=siemens.com header.i=florian.bezdeka@siemens.com header.a=rsa-sha256 header.s=fm1 header.b=WC1guTWY
Received: by mta-64-227.siemens.flowmailer.net with ESMTPSA id 20261204132803933f4455700002078c
        for <xenomai@lists.linux.dev>;
        Fri, 04 Dec 2026 14:28:03 +0100
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; s=fm1;
 d=siemens.com; i=florian.bezdeka@siemens.com;
 h=from:from:sender:to:to:cc:cc:subject:subject:content-type:content-type:content-transfer-encoding:content-transfer-encoding:References:In-Reply-To:Date:Message-ID:MIME-Version;
 bh=YYCmsAaddK6qYdXSfGz+Gqelj52UBaAUZ7CRhPTXEpk=;
 b=WC1guTWYXa5pDxOnEVaNfzYq0T/Wxam3rLRdcno9BIxYqK2EnmkhHDnX1DDYafzsvfStM4
 Y9bRp3ayXHjL9CUsc2yrmRMiTmbvonT9P8TBD9WUmHwCiG34nrqVA8VOw7V3m+TsncG2jSLw
 dzITOYyqMAcdrk9hWHG7I4AjRqCGzQQOA36bGDT4ZeX/oEzQwz+2Bba8itJ6oo0TXug2rpKp
 LwDRrpzV5x8AN3zhW/AL6ZQQT9Iu/L8ljMmCHzbTjaRsqawPMZAVFVbYWWkzwmjSd2W+wdNk
 eOwQN78f1o9wrEZA4y5uvvUA/HfjiiYfdsxaL5kVjgs48BxyZdmA/uSg==;
Message-ID: <2e86ce2ccca2f5d3ba0eb1f8e5adf1bc333a4184.camel@siemens.com>
Subject: Re: [PATCH Dovetail v4 5/8] genirq: irq_pipeline: Decouple
 kernel/irq/pipeline.c from irqstate bit definitions
From: Florian Bezdeka <florian.bezdeka@siemens.com>
To: Jan Kiszka <jan.kiszka@siemens.com>, xenomai@lists.linux.dev
Cc: Philippe Gerum <rpm@xenomai.org>, Tobias Schaffner
	 <tobias.schaffner@siemens.com>
Date: Fri, 04 Dec 2026 14:28:02 +0100
In-Reply-To: <d131906a-7be6-41db-87f3-88a796d6b07f@siemens.com>
References: 
	<20260707-wip-flo-v7-1-arm-pipelining-fixes-v4-0-057b8af5a2ca@siemens.com>
	 <20260707-wip-flo-v7-1-arm-pipelining-fixes-v4-5-057b8af5a2ca@siemens.com>
	 <d1bb6941-ab71-43ba-ab35-de21e09b9293@siemens.com>
	 <d131906a-7be6-41db-87f3-88a796d6b07f@siemens.com>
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

On Fri, 2026-12-04 at 13:59 +0100, Jan Kiszka wrote:
> On 30.11.26 13:05, Jan Kiszka wrote:
> > On 07.07.26 11:50, Florian Bezdeka wrote:
> > > This only affects architectures where CONFIG_GENERIC_ENTRY is not set=
.
> > >=20
> > > Moving the stall bit definitions into the architecture specific
> > > implementations allows re-use of those definition within the arch
> > > specifics.
> > >=20
> > > Moving the defines to include/linux/irq_pipeline.h turned out to
> > > trigger a lot of trouble as re-use will live in asm/ where including
> > > a "general" header is quite hard.
> > >=20
> > > The platform independent implementation will now need the following
> > > arch specific hooks, all operating on the platform specific
> > > struct pt_regs:
> > >   - arch_kentry_test_stalled()
> > >   - arch_kentry_test_hardirq()
> > >   - arch_kentry_clear_irq_state()
> > >   - arch_kentry_set_stalled()
> > >   - arch_kentry_set_hardirq()
> > >=20
> > > Signed-off-by: Florian Bezdeka <florian.bezdeka@siemens.com>
> > > ---
> > >  kernel/irq/pipeline.c | 20 ++++++--------------
> > >  1 file changed, 6 insertions(+), 14 deletions(-)
> > >=20
> > > diff --git a/kernel/irq/pipeline.c b/kernel/irq/pipeline.c
> > > index ced7003a8444125ff38d71bf867ce34cfa0235f1..de401973c623017347468=
e429e19b45d4b069524 100644
> > > --- a/kernel/irq/pipeline.c
> > > +++ b/kernel/irq/pipeline.c
> > > @@ -1401,33 +1401,26 @@ void sync_current_irq_stage(void) /* hard irq=
s off */
> > >   * in kernel context, indexed on the current register frame.
> > >   */
> > > =20
> > > -#define KENTRY_STALL_BIT      BIT(0) /* Tracks INBAND_STALL_BIT */
> > > -#define KENTRY_LOCKDEP_BIT    BIT(1) /* Tracks hardirqs_enabled */
> > > -
> > >  asmlinkage __visible noinstr void kentry_enter_pipelined(struct pt_r=
egs *regs)
> > >  {
> > > -=09long irqstate =3D 0;
> > > -
> > >  =09WARN_ON(irq_pipeline_debug() && !hard_irqs_disabled());
> > > =20
> > >  =09if (!running_inband())
> > >  =09=09return;
> > > =20
> > > +=09arch_kentry_clear_irq_state(regs);
> > > +
> >=20
> > My AI was scratching its head over this while reviewing
> > arch/arm/mm/fault.c across all kernel branches:
> >=20
> > "kentry_enter_pipelined() returns before writing irqstate when the trap
> > is taken on the oob stage. mark_trap_entry() then demotes to in-band,
> > and fault.c reads that never-written slot through
> > arch_kentry_test_stalled()."
> >=20
> > Valid point, think. Move arch_kentry_clear_irq_state before the
> > running_inband?
> >=20
>=20
> "Execution flow (page fault in an oob syscall)
>=20
> 1. Fault. An oob thread is in kernel mode with hard IRQs on, e.g. inside
>    an oob syscall that copies from a user buffer. The page is not
>    present (no mlockall(), untouched memory, or a copy-on-write page
>    after fork()), so a data abort is taken in SVC mode.
> 2. Entry, slot skipped. __dabt_svc runs svc_entry (entry-armv.S:233),
>    which calls kentry_enter_pipelined (:224). The thread is still oob,
>    so the function returns early and irqstate stays stale.
> 3. Dispatch. dabt_helper calls do_DataAbort(). A "page translation
>    fault" or "page permission fault" maps to do_page_fault()
>    (fsr-2level.c:14, :22). A section translation fault goes through
>    do_translation_fault() to do_page_fault() because the address is
>    below TASK_SIZE.
> 4. Demotion. do_page_fault() calls dovetail_fault_entry() (fault.c:382),
>    which calls mark_trap_entry() and from there the core's trap handler.
>    The core must demote the thread to in-band; arch/arm/include/asm/
>    dovetail.h states this contract, and debug builds BUG_ON if it is
>    broken. Back in dovetail_fault_entry(), hard IRQs were off on
>    exception entry, so it calls stall_inband() and then re-enables hard
>    IRQs.
> 5. First read. if (!arch_kentry_test_stalled(regs)) local_irq_enable();
>    (fault.c:385). Because user_mode(regs) is false, this reads irqstate
>    & KENTRY_STALL_BIT from the never-written slot.
> 6. Second and third reads. On return, svc_exit (non-IRQ variant, entry-
>    header.S:218) calls kentry_exit_pipelined(). The thread is now in-
>    band, so the early return no longer applies. It tests the stall bit
>    again (pipeline.c:1440); if that is set, it also loads lockdep's
>    hard-IRQ state from KENTRY_LOCKDEP_BIT via
>    arch_kentry_test_hardirq()."
>=20
>=20
> Other trap paths: "do_kernel_address_page_fault() (kernel branch,
> fault.c:350), do_alignment() and hw_breakpoint_pending() read the slot
> the same way once the trap demotes the thread. A kernel-mode
> undefined-instruction or prefetch abort taken oob and then demoted
> reaches the same read in kentry_exit_pipelined() through svc_exit."
>=20
> IRQ path: "I found no flow there. __irq_svc exits on the stage it
> entered, and demotion happens synchronously in the trap handler, not
> inside interrupt handling. kentry_exit_pipelined() therefore returns
> early for those frames."
>=20
> Then the LLM also suggests reordering of arch_kentry_clear_irq_state but
> further notes:
>=20
> "A more precise version also derives the stall bit from the saved CPSR,
> matching what vanilla's interrupts_enabled(regs) uses:
>=20
> arch_kentry_clear_irq_state(regs);
>=20
> if (!running_inband()) {
> =09/* a trap may demote us in-band before this frame unwinds */
> =09if (!interrupts_enabled(regs))
> =09=09arch_kentry_set_stalled(regs);
> =09return;
> }"
>=20
> interrrupts_enabled() is ARM-only, the code above is generic. So,
> regs_irqs_disabled would be better but needs an arm-32 version and
> backporting. Key question here is if this special case (irqs stalled on
> entry + oob) is actually relevant.
>=20

As written in my other answer: This problem pre-dates the patch that was
thrown at AI.=20

I spend some cycles today to get an overview of the overall situation. I
can confirm that there is a problem, patches pending, but I'm not done
yet.

The last part - the suggestion of a more complete version - goes into
the right direction. But: My current understanding: It's not enough to
remember the hard IRQ state inside the register set. We might have to
unstall the inband stage instead (stall_inband_nocheck), as kernel code
might check the inband stage inside a fault handler.

As said... More investigations ongoing.

=20
