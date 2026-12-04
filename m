Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.136.64.228
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796391365;
	b=qbpvcAa7d5/7M4Lny91X+Lv38aghOO9fQDN5PbVdI9sIUeWF8N8PlHPFRuiYW1qsDa1Z
	 1++gv3CqGUrRQFuycvvx8mpl9Bc0o9leH+qjHTuZ6QjvmFU4570VL+3kjWXxjj97vM/uM
	 m3iDSGhsHXr919YYR5ao0SKfH7MJTO0qEUYOjNaeBmgZDKaSKUohAxSM5d7V+6qesj9+l
	 Mbi4NIn1VdFcX96jyzmhd4mXa5T4xtnOYoYnIheIMCrMgykFVclMB1xhl7J5nQvKDU7rf
	 YmuUXaPikRPAAmKK+3zgbINxDZ1gNW1E1riVhSqmszFlEhpGdhvTwEUdar24iULM1yA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796391365;
	h=DMARC-Filter:Received:DKIM-Signature:Message-ID:Subject:From:To:Cc:
	 Date:In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:X-Flowmailer-Platform:Feedback-ID;
	bh=zGCrFrgdZKAraqaJEpWEPyNuDq07xll7YtglJoGiFcw=;
	b=0JzlKcMq/Hfw1rxs9Zxcvt+Fs4C/6Xjy1JiSJv+2yYNdNoQPld3ZR6N/MABXX7ku35xO
	 heaeegjKB5t4a1mPLhR6GK6DmEL9AQosaE+ZGJkyUTd+gD2A1ZsZ8d2KXMaCbWQ2p7mS5
	 d7F+pogqPewJFfWBkpq0HLjSOwdc3jsrjLgHzX6aJ0VsbYtTFGqT2ZcGeKJk950VkBQKQ
	 w3bp0e+ZJCbR9qMtphVBd+h+XSIcGH7W/MmVuMmznB82obGmqydj5/7ik9dO7xgO1kAvs
	 VGMA5ySgjvbYlEjd4uLVfmJN170TFcpEZyW2qJ+E04U9ydV70nGEJoyhxZYEGFKJv4A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=siemens.com;
	spf=pass smtp.mailfrom=rts-flowmailer.siemens.com;
	dkim=pass header.d=siemens.com header.i=florian.bezdeka@siemens.com header.a=rsa-sha256 header.s=fm1 header.b=AqD0BMm7;
	arc=none smtp.remote-ip=185.136.64.228
Received: from mta-64-228.siemens.flowmailer.net (mta-64-228.siemens.flowmailer.net [185.136.64.228])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5E35C606A322
	for <xenomai@lists.linux.dev>; Fri,  4 Dec 2026 13:36:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5E35C606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=siemens.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=rts-flowmailer.siemens.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=siemens.com header.i=florian.bezdeka@siemens.com header.a=rsa-sha256 header.s=fm1 header.b=AqD0BMm7
Received: by mta-64-228.siemens.flowmailer.net with ESMTPSA id 2026120413360160b4508046000207c1
        for <xenomai@lists.linux.dev>;
        Fri, 04 Dec 2026 14:36:01 +0100
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; s=fm1;
 d=siemens.com; i=florian.bezdeka@siemens.com;
 h=from:from:sender:to:to:cc:cc:subject:subject:content-type:content-type:content-transfer-encoding:content-transfer-encoding:References:In-Reply-To:Date:Message-ID:MIME-Version;
 bh=zGCrFrgdZKAraqaJEpWEPyNuDq07xll7YtglJoGiFcw=;
 b=AqD0BMm7MlJkpJMo7Jc9DuuM5SEmp9uFe6UI/Atq8n+j4obViDQLe1/jdrPXdy14XvJdDQ
 ZysZ9UO5RItkYjUVMNcIrm2UN/VjHOr7hA7TaabaxJSkOrFEyR8KL3iHpwF8ChX8ICieFFNq
 7z1W70L4Sc2a7dFxvAqTw7+qDPBa6kGYP1d5qACEdOin2HoGO2VTZVpC76AkW+jA2nOydKtp
 x96+RErDIE4gl8u16Asp/ecxn1obuiX07eyxMTFgnb5AyaFYziYHeks3X021poOU4a81IQ6x
 8RdPVUpRym6gG0w1jjctaUeeyMulXKJgT1F8jfUpRyGe0Zrb7Cdweyww==;
Message-ID: <015bff121da4759d67535f1c18ac5c382bfdc6fb.camel@siemens.com>
Subject: Re: [PATCH Dovetail v4 5/8] genirq: irq_pipeline: Decouple
 kernel/irq/pipeline.c from irqstate bit definitions
From: Florian Bezdeka <florian.bezdeka@siemens.com>
To: Jan Kiszka <jan.kiszka@siemens.com>, xenomai@lists.linux.dev
Cc: Philippe Gerum <rpm@xenomai.org>, Tobias Schaffner
	 <tobias.schaffner@siemens.com>
Date: Fri, 04 Dec 2026 14:36:00 +0100
In-Reply-To: <2e86ce2ccca2f5d3ba0eb1f8e5adf1bc333a4184.camel@siemens.com>
References: 
	<20260707-wip-flo-v7-1-arm-pipelining-fixes-v4-0-057b8af5a2ca@siemens.com>
		 <20260707-wip-flo-v7-1-arm-pipelining-fixes-v4-5-057b8af5a2ca@siemens.com>
		 <d1bb6941-ab71-43ba-ab35-de21e09b9293@siemens.com>
		 <d131906a-7be6-41db-87f3-88a796d6b07f@siemens.com>
	 <2e86ce2ccca2f5d3ba0eb1f8e5adf1bc333a4184.camel@siemens.com>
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

On Fri, 2026-12-04 at 14:28 +0100, Florian Bezdeka wrote:
> On Fri, 2026-12-04 at 13:59 +0100, Jan Kiszka wrote:
> > On 30.11.26 13:05, Jan Kiszka wrote:
> > > On 07.07.26 11:50, Florian Bezdeka wrote:
> > > > This only affects architectures where CONFIG_GENERIC_ENTRY is not s=
et.
> > > >=20
> > > > Moving the stall bit definitions into the architecture specific
> > > > implementations allows re-use of those definition within the arch
> > > > specifics.
> > > >=20
> > > > Moving the defines to include/linux/irq_pipeline.h turned out to
> > > > trigger a lot of trouble as re-use will live in asm/ where includin=
g
> > > > a "general" header is quite hard.
> > > >=20
> > > > The platform independent implementation will now need the following
> > > > arch specific hooks, all operating on the platform specific
> > > > struct pt_regs:
> > > >   - arch_kentry_test_stalled()
> > > >   - arch_kentry_test_hardirq()
> > > >   - arch_kentry_clear_irq_state()
> > > >   - arch_kentry_set_stalled()
> > > >   - arch_kentry_set_hardirq()
> > > >=20
> > > > Signed-off-by: Florian Bezdeka <florian.bezdeka@siemens.com>
> > > > ---
> > > >  kernel/irq/pipeline.c | 20 ++++++--------------
> > > >  1 file changed, 6 insertions(+), 14 deletions(-)
> > > >=20
> > > > diff --git a/kernel/irq/pipeline.c b/kernel/irq/pipeline.c
> > > > index ced7003a8444125ff38d71bf867ce34cfa0235f1..de401973c6230173474=
68e429e19b45d4b069524 100644
> > > > --- a/kernel/irq/pipeline.c
> > > > +++ b/kernel/irq/pipeline.c
> > > > @@ -1401,33 +1401,26 @@ void sync_current_irq_stage(void) /* hard i=
rqs off */
> > > >   * in kernel context, indexed on the current register frame.
> > > >   */
> > > > =20
> > > > -#define KENTRY_STALL_BIT      BIT(0) /* Tracks INBAND_STALL_BIT */
> > > > -#define KENTRY_LOCKDEP_BIT    BIT(1) /* Tracks hardirqs_enabled */
> > > > -
> > > >  asmlinkage __visible noinstr void kentry_enter_pipelined(struct pt=
_regs *regs)
> > > >  {
> > > > -=09long irqstate =3D 0;
> > > > -
> > > >  =09WARN_ON(irq_pipeline_debug() && !hard_irqs_disabled());
> > > > =20
> > > >  =09if (!running_inband())
> > > >  =09=09return;
> > > > =20
> > > > +=09arch_kentry_clear_irq_state(regs);
> > > > +
> > >=20
> > > My AI was scratching its head over this while reviewing
> > > arch/arm/mm/fault.c across all kernel branches:
> > >=20
> > > "kentry_enter_pipelined() returns before writing irqstate when the tr=
ap
> > > is taken on the oob stage. mark_trap_entry() then demotes to in-band,
> > > and fault.c reads that never-written slot through
> > > arch_kentry_test_stalled()."
> > >=20
> > > Valid point, think. Move arch_kentry_clear_irq_state before the
> > > running_inband?
> > >=20
> >=20
> > "Execution flow (page fault in an oob syscall)
> >=20
> > 1. Fault. An oob thread is in kernel mode with hard IRQs on, e.g. insid=
e
> >    an oob syscall that copies from a user buffer. The page is not
> >    present (no mlockall(), untouched memory, or a copy-on-write page
> >    after fork()), so a data abort is taken in SVC mode.
> > 2. Entry, slot skipped. __dabt_svc runs svc_entry (entry-armv.S:233),
> >    which calls kentry_enter_pipelined (:224). The thread is still oob,
> >    so the function returns early and irqstate stays stale.
> > 3. Dispatch. dabt_helper calls do_DataAbort(). A "page translation
> >    fault" or "page permission fault" maps to do_page_fault()
> >    (fsr-2level.c:14, :22). A section translation fault goes through
> >    do_translation_fault() to do_page_fault() because the address is
> >    below TASK_SIZE.
> > 4. Demotion. do_page_fault() calls dovetail_fault_entry() (fault.c:382)=
,
> >    which calls mark_trap_entry() and from there the core's trap handler=
.
> >    The core must demote the thread to in-band; arch/arm/include/asm/
> >    dovetail.h states this contract, and debug builds BUG_ON if it is
> >    broken. Back in dovetail_fault_entry(), hard IRQs were off on
> >    exception entry, so it calls stall_inband() and then re-enables hard
> >    IRQs.
> > 5. First read. if (!arch_kentry_test_stalled(regs)) local_irq_enable();
> >    (fault.c:385). Because user_mode(regs) is false, this reads irqstate
> >    & KENTRY_STALL_BIT from the never-written slot.
> > 6. Second and third reads. On return, svc_exit (non-IRQ variant, entry-
> >    header.S:218) calls kentry_exit_pipelined(). The thread is now in-
> >    band, so the early return no longer applies. It tests the stall bit
> >    again (pipeline.c:1440); if that is set, it also loads lockdep's
> >    hard-IRQ state from KENTRY_LOCKDEP_BIT via
> >    arch_kentry_test_hardirq()."
> >=20
> >=20
> > Other trap paths: "do_kernel_address_page_fault() (kernel branch,
> > fault.c:350), do_alignment() and hw_breakpoint_pending() read the slot
> > the same way once the trap demotes the thread. A kernel-mode
> > undefined-instruction or prefetch abort taken oob and then demoted
> > reaches the same read in kentry_exit_pipelined() through svc_exit."
> >=20
> > IRQ path: "I found no flow there. __irq_svc exits on the stage it
> > entered, and demotion happens synchronously in the trap handler, not
> > inside interrupt handling. kentry_exit_pipelined() therefore returns
> > early for those frames."
> >=20
> > Then the LLM also suggests reordering of arch_kentry_clear_irq_state bu=
t
> > further notes:
> >=20
> > "A more precise version also derives the stall bit from the saved CPSR,
> > matching what vanilla's interrupts_enabled(regs) uses:
> >=20
> > arch_kentry_clear_irq_state(regs);
> >=20
> > if (!running_inband()) {
> > =09/* a trap may demote us in-band before this frame unwinds */
> > =09if (!interrupts_enabled(regs))
> > =09=09arch_kentry_set_stalled(regs);
> > =09return;
> > }"
> >=20
> > interrrupts_enabled() is ARM-only, the code above is generic. So,
> > regs_irqs_disabled would be better but needs an arm-32 version and
> > backporting. Key question here is if this special case (irqs stalled on
> > entry + oob) is actually relevant.
> >=20
>=20
> As written in my other answer: This problem pre-dates the patch that was
> thrown at AI.=20
>=20
> I spend some cycles today to get an overview of the overall situation. I
> can confirm that there is a problem, patches pending, but I'm not done
> yet.
>=20
> The last part - the suggestion of a more complete version - goes into
> the right direction. But: My current understanding: It's not enough to
> remember the hard IRQ state inside the register set. We might have to
> unstall the inband stage instead (stall_inband_nocheck), as kernel code
> might check the inband stage inside a fault handler.
                         ^^^^^
                         state ...

>=20
> As said... More investigations ongoing.
>=20
> =20
