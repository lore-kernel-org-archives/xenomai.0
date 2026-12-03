Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.136.64.225
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796289776;
	b=mGv5rV7vC6z62IEQhfeO67oL709ZAuB7afzVGw1U/duvDINtyJGxSwuXgGXpmwW1OeB6
	 oLFgS9FF/S4bjxuJUHQYZn0BSouAUmr/BOsLUleVZhmbPSn7WqDQUUdXIr/+Xj2ecN/cb
	 Z1wUmkeME45RA3QTHBqDDcN2F74zNAIGKmMtYjsE7MqXk+obbzS7u08ljg5602bvPQ6bM
	 GX6nYVLo8kG+OpwqDDgXBJG9bbd77YsvqDnnuD5lvKAOO3AUZ3Ik6yoK1Vkx+e/adnfi9
	 ghUSkJN0+TgGeEUFpSoy1D21p1s+U05rbFP+kky95501iOSCdW81AeDQxYv3yoqzO4Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796289776;
	h=DMARC-Filter:Received:DKIM-Signature:Message-ID:Subject:From:To:Cc:
	 Date:In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:X-Flowmailer-Platform:Feedback-ID;
	bh=uzcfJ/e5MYNC1RM0QHrGFmpdvUnxUbvGx02mP47Pm14=;
	b=tC7ale6z5ssyijsggljlKRLRyygyISGtM6waamsevccrQsIxLi07RFaWETN0PZFbLy7I
	 Obpk6JJoP72fQm4RUSiHJYvSVCWL2iUM0kAI1YmG3EnnpK1pDp2bkonrIwm5GuKHZRPyp
	 cn1yUyDLVjsIgXghNuhY/zYxqlVTWXNHRXgL6prQN7OIbgt5ax5LfMwopRDylHkGBIJKb
	 2bPrZpBgyruykJTkODN8X8r4xNspqjDmpnpLE+kvV39i15bT5kAddr50QBJGwv+LO/UTT
	 9Inp8sJmQ7ugOyde4FrQ4XpV73L2UNiZMKgkSe1t7HvCtAaKqylujnxns2Uw0q8cdPw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=siemens.com;
	spf=pass smtp.mailfrom=rts-flowmailer.siemens.com;
	dkim=pass header.d=siemens.com header.i=florian.bezdeka@siemens.com header.a=rsa-sha256 header.s=fm1 header.b=JSZh8qN3;
	arc=none smtp.remote-ip=185.136.64.225
Received: from mta-64-225.siemens.flowmailer.net (mta-64-225.siemens.flowmailer.net [185.136.64.225])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 334CC606A33C
	for <xenomai@lists.linux.dev>; Thu,  3 Dec 2026 09:22:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 334CC606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=siemens.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=rts-flowmailer.siemens.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=siemens.com header.i=florian.bezdeka@siemens.com header.a=rsa-sha256 header.s=fm1 header.b=JSZh8qN3
Received: by mta-64-225.siemens.flowmailer.net with ESMTPSA id 20261203092252c99bdc53de00020716
        for <xenomai@lists.linux.dev>;
        Thu, 03 Dec 2026 10:22:52 +0100
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; s=fm1;
 d=siemens.com; i=florian.bezdeka@siemens.com;
 h=from:from:sender:to:to:cc:cc:subject:subject:content-type:content-type:content-transfer-encoding:content-transfer-encoding:References:In-Reply-To:Date:Message-ID:MIME-Version;
 bh=uzcfJ/e5MYNC1RM0QHrGFmpdvUnxUbvGx02mP47Pm14=;
 b=JSZh8qN30EEl9gHIBAYOVc23+0XOypswHpHSHjlJOsFuWTod8aXjDWPm0Q/I1bMndPMRJs
 vm1cyV+YuNQXdYx66TqaD4Jrwa0DYe+/EyHWQroYqG2foqVILoYwrE10BUb2QYsFY74hOD9N
 /XNzMz1gGRlSjB+Ktw4Ef19QJNJCvbQ+Ki4iVqrI95Rtyk/Vwff8l47DMWMLdYrvsQ+Tw5bj
 a/4HvYS4sw6zH2DRp9EyQMm6o+Ls/V6N5jXC+GF/W9ZcqnFTbXSr1/BoBNGs5ENA+DU1UrUN
 fgUZRFuI+CZb2YLnEIM3iL0zCwzNU5b+vtMQx/ln34Z++dv/N3H3INQg==;
Message-ID: <dc3b56a9780a3ca402b8e835e8e3b3cccf09314b.camel@siemens.com>
Subject: Re: [dovetail][PATCH] x86: dovetail: Notify the core before
 emulating UMIP and vsyscalls on #GP
From: Florian Bezdeka <florian.bezdeka@siemens.com>
To: Philippe Gerum <rpm@xenomai.org>
Cc: Jan Kiszka <jan.kiszka@siemens.com>, Xenomai <xenomai@lists.linux.dev>
Date: Thu, 03 Dec 2026 10:22:51 +0100
In-Reply-To: <ccf75b59-e0e0-45c7-a7bc-7d3bfaa3ee3f@siemens.com>
References: <ccf75b59-e0e0-45c7-a7bc-7d3bfaa3ee3f@siemens.com>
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

On Thu, 2026-11-12 at 08:35 +0100, Jan Kiszka wrote:
> From: Jan Kiszka <jan.kiszka@siemens.com>
>=20
> exc_general_protection() runs the user mode fixups before notifying
> the companion core about the trap, so they run on the oob stage when
> an oob thread takes the #GP. Two of them cannot run from there:
>=20
> - fixup_umip_exception() takes mm->context.ldt_usr_sem, a sleeping
>   lock, to emulate SLDT. If the result cannot be written to a memory
>   operand, e.g. because it lies outside of the user address range,
>   which copy_to_user() rejects without faulting, the emulation sends
>   SIGSEGV via force_sig_fault(), taking the in-band siglock. The core
>   is never told about the trap, the thread returns to user mode on
>   the oob stage and re-executes the instruction. If the write faults
>   instead, the core gets notified about the nested page fault rather
>   than the #GP.
>=20
> - emulate_vsyscall_gp(), which handles vsyscalls on CPUs with LASS,
>   runs the seccomp filters, sends signals and invokes the gettimeofday,
>   time and getcpu syscall handlers. gettimeofday reads the timekeeper
>   under its seqcount, whose in-band writer may have been preempted by
>   the oob stage on the same CPU, so the reader may spin forever.
>=20
> Without LASS, vsyscalls trap via #PF, and do_user_addr_fault() already
> notifies the core before emulating them.
>=20
> Notify the core before the UMIP and vsyscall emulations. A thread
> using these instructions or vsyscalls from the oob stage is now
> demoted, as for any other trap requiring in-band handling.
>=20
> The vDSO fixup only redirects the register frame and stays ahead of
> the notification. So does the iopl fixup, which turns CLI/STI into
> NOPs for tasks which called iopl(3): notifying first would demote such
> a thread on every CLI/STI it executes.
>=20
> Assisted-by: opencode:Opus-5.5
> Signed-off-by: Jan Kiszka <jan.kiszka@siemens.com>
> ---
>=20
> New day, new LLM patch. The reasoning about what could go wrong from OOB=
=20
> while emulating makes sense to me. I'm also not seeing any regressions=
=20
> that could be caused by migrating earlier, enforcing inband - no=20
> legitimate OOB call path should have taken this route so far.
>=20
>  arch/x86/kernel/traps.c | 18 +++++++++++++-----
>  1 file changed, 13 insertions(+), 5 deletions(-)
>=20
> diff --git a/arch/x86/kernel/traps.c b/arch/x86/kernel/traps.c
> index a082670f0e1f8..26a30aa31960d 100644
> --- a/arch/x86/kernel/traps.c
> +++ b/arch/x86/kernel/traps.c
> @@ -1030,14 +1030,22 @@ DEFINE_IDTENTRY_ERRORCODE(exc_general_protection)
>  =09=09if (fixup_vdso_exception(regs, X86_TRAP_GP, error_code, 0))
>  =09=09=09goto exit;
> =20
> -=09=09if (fixup_umip_exception(regs))
> +=09=09/*
> +=09=09 * Dovetail: the UMIP and vsyscall emulations may take
> +=09=09 * sleeping locks, run syscalls and send signals, which
> +=09=09 * the oob stage cannot do. Have the companion core
> +=09=09 * demote the current context first, like
> +=09=09 * do_user_addr_fault() does before emulating a
> +=09=09 * vsyscall in the #PF path.
> +=09=09 */
> +=09=09if (!mark_trap_entry(X86_TRAP_GP, regs))
>  =09=09=09goto exit;
> =20
> -=09=09if (emulate_vsyscall_gp(regs))
> -=09=09=09goto exit;
> +=09=09if (fixup_umip_exception(regs))
> +=09=09=09goto mark_exit;
> =20
> -=09=09if (!mark_trap_entry(X86_TRAP_GP, regs))
> -=09=09=09goto exit;
> +=09=09if (emulate_vsyscall_gp(regs))
> +=09=09=09goto mark_exit;
> =20
>  =09=09gp_user_force_sig_segv(regs, X86_TRAP_GP, error_code, desc);
>  =09=09goto mark_exit;
> --=20
> 2.47.3

Philippe, this one is still not applied. Any concerns / feedback?
