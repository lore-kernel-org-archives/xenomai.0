Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.70.178.231
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796313720;
	b=nsFePUPbJ+YuC3Obbo3IYwAYDiIxwXOzhmoYGqv91/ejvH4HZr8LD/rPTSCtmoGxXWt4
	 TsC+h6pLVj1b5TZW2reIOi6H8WXVl3sv+xaJLZe1Li1AYBcwmZ/vxLDTTrIVka7vl31ev
	 m6yHQweHWhURgMcz61TUNHDQ7xq55olGknbEa9mcNTHE5Dptr6ZDrxRGK9GHKBiF8Ek2+
	 7mKxRtPO+sw8UwRNHiHik/n2iBh8uCT3OXEWx6w4lmw5/PyK2i2hHTWotdHFLU63H9vhz
	 cmD/+0Q84RGIReYu0rRiRA8iy8Qp18XIU6zCxcacf3GNdO8dJW5vECLSu5A54WUGgeg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796313720;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:Message-ID:
	 Subject:From:To:Cc:Date:In-Reply-To:References:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:X-Flowmailer-Platform:
	 Feedback-ID:X-GND-Cause:X-GND-State:X-GND-Score;
	bh=GWwgOXAr/vWGBjIX0GxHJF7YjV3LW44YzaD+1scJo+Y=;
	b=RtYC/hApWt/PGoj5CYKSPJ7kYzpp64lfkJUfwx1psZ+8d+rutEzaTg6ZGepBZbZlZRZ9
	 l1l1t88vQaWXIvdhzvNeEF2NqVUEknQMKH7rsBPekuN1mBfhmDaI/HyT1GsLSv8be+buU
	 sdpfVCtSBfGiiFFJWF4EAArQKNKF8WbW34ze7I2XqhWo4I2NZnBpAaJPAORIIrZJnMNMc
	 +nCrcngOtjpy9r5r9iKtLYKkx5APR0BC6YkwbmwgS/xveUhFGnBOXKnI3zWAA2n9aTfUD
	 8VM5aR7X3KcelE95EHV0FLgiOqzIdbRRkmebJx25niNfHV/0VGxzq3uALxxFHD8LbZw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=siemens.com;
	spf=pass smtp.mailfrom=redirect.mail.gandi.net;
	dkim=pass header.d=siemens.com header.i=florian.bezdeka@siemens.com header.a=rsa-sha256 header.s=fm1 header.b=k+Z3Epzd;
	arc=none smtp.remote-ip=217.70.178.231
Received: from redirect.mail.gandi.net (relay11.mail.gandi.net [217.70.178.231])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B9BA6606A32D
	for <xenomai@lists.linux.dev>; Thu,  3 Dec 2026 16:01:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B9BA6606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=siemens.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redirect.mail.gandi.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=siemens.com header.i=florian.bezdeka@siemens.com header.a=rsa-sha256 header.s=fm1 header.b=k+Z3Epzd
Received: from spool.mail.gandi.net (spool4.mail.gandi.net [217.70.178.213])
	by relay11.mail.gandi.net (Postfix) with ESMTPS id BB1393F4A7
	for <xenomai@lists.linux.dev>; Thu,  3 Dec 2026 16:01:55 +0000 (UTC)
Received: from mta-65-227.siemens.flowmailer.net (mta-65-227.siemens.flowmailer.net [185.136.65.227])
	by spool.mail.gandi.net (Postfix) with ESMTPS id 559445601C3
	for <xenomai@xenomai.org>; Thu,  3 Dec 2026 16:01:55 +0000 (UTC)
Authentication-Results: spool.mail.gandi.net;
	dkim=pass header.d=siemens.com header.s=fm1 header.b=k+Z3Epzd;
	dmarc=pass (policy=reject) header.from=siemens.com;
	spf=pass (spool.mail.gandi.net: domain of fm-68982-20261203160154fdba7d57cf00020736-nCMGv1@rts-flowmailer.siemens.com designates 185.136.65.227 as permitted sender) smtp.mailfrom=fm-68982-20261203160154fdba7d57cf00020736-nCMGv1@rts-flowmailer.siemens.com
Received: by mta-65-227.siemens.flowmailer.net with ESMTPSA id 20261203160154fdba7d57cf00020736
        for <xenomai@xenomai.org>;
        Thu, 03 Dec 2026 17:01:54 +0100
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; s=fm1;
 d=siemens.com; i=florian.bezdeka@siemens.com;
 h=from:from:sender:to:to:cc:cc:subject:subject:content-type:content-type:content-transfer-encoding:content-transfer-encoding:References:In-Reply-To:Date:Message-ID:MIME-Version;
 bh=GWwgOXAr/vWGBjIX0GxHJF7YjV3LW44YzaD+1scJo+Y=;
 b=k+Z3EpzdNBtIYFivg6yVOUeAx3oCC7FRG9e+gTBwf7PiLzSHbD2PWPMexERonfvEgnkpWc
 RYJ59GV/ODUtUJT3x7Rfpqk6EonFfrP8ENCn/V0ddRe7E49/nuEWZY4YuWpuCEq3oMoM5Dab
 nPlrC2V+3BwTc/IjbdtpBnfQSB6YDbbz6SQ8wOZTtM5B+1kCpB2plRo0Ox7u1IZvByYnRFb9
 7mOlW/nVq7IdwMfByUxdOOOI9HDsIIQ+spj3CMkbH5YqDYziMXjPwOuNS199a1mZErWzHzSj
 ctdrDEXo+0Cb6+UPcRgKbwsgCjLQXmCm89pyFv+uBTeV+7zMQCkEazmA==;
Message-ID: <15ead3358fc738f2048c92ed970b37f817d60873.camel@siemens.com>
Subject: Re: [dovetail][PATCH 3/4] ARM: dovetail: Notify the core about
 undefined instruction traps from user mode
From: Florian Bezdeka <florian.bezdeka@siemens.com>
To: Jan Kiszka <jan.kiszka@siemens.com>, Philippe Gerum <rpm@xenomai.org>
Cc: xenomai@xenomai.org
Date: Thu, 03 Dec 2026 17:01:54 +0100
In-Reply-To: <d425108b1f1a00c99f9dc474ff5a3f72d58806c0.1794208364.git.jan.kiszka@siemens.com>
References: <cover.1794208364.git.jan.kiszka@siemens.com>
	 <d425108b1f1a00c99f9dc474ff5a3f72d58806c0.1794208364.git.jan.kiszka@siemens.com>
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
X-GND-Cause: dmFkZTGzToqdJGcHh5cv4mOoMMmFZF1LkdX9Wsz6Qm8+OjIQzqZBQRcfUjUJYbqcsrVtHpi1/lUlECYluYBJaNlQTpvzF05Uj1oHmndQmWx9QWvcSKEwrmLf+Vyzzty5rRO4Pv2QpZPCGaiorlLbQe6yAfScRcL2QZCWhaKfOfs7F77jvW1/1oHY6MlpuvnnwdIMLiHdg9aT3MDvNkg6SLRwj9hCOqS6F1UrcWToebXboKICDrOE0lJCezXjpNBSeDlexZpTEsMLVOm0LT9JI6WtvtBlq+lUukc4CV8XcEGLI2+KRFvOsEVXHOOLpq+OXGmsnEd2YykNqps/EWvJjo2x+IJAG/kCP+EjpvO3LjaXt7Roqs+NZCcYAZXZY+Iw2ORDSlegKjLF67QOZm8WWD114w3/gJjxqDOyGhmEM4rw9WalMjU6pSxQ3IEDaFHYY/nLPF4+bOe/WUXbFT9cef8zW333iWP7JDWKTL4MP7RQjxV74D43aLf+1gF110PeVFwwx5Ez/ttPenLEjjuWpfIjZKHn5YmdcwVQWGQCpaE+1+mEwkqHRNEkawMyKN9/W565qEphWGpmxJbXaYRZWhnnPXUOpB8zclCSYkWYu3d/EzqUgX3TKGGyn95XdhSBvXXWDrlF7/8Wzxwldy9eYXyWxynmdBgjSoZ3JXBEmbz48iDkeg
X-GND-State: clean
X-GND-Score: -100

On Mon, 2026-11-09 at 08:12 +0100, Jan Kiszka wrote:
> From: Jan Kiszka <jan.kiszka@siemens.com>
>=20
> Unlike the kernel mode entry (__und_svc), the user mode undefined
> instruction path does not inform the companion core at all. This is
> intended for the undef hooks which must stay oob-capable, like the
> lazy VFP state restore in vfp_support_entry(), but leaves the in-band
> fallbacks of that path unannotated, so an oob thread may run them
> from the oob stage:
>=20
> - do_undefinstr() raising SIGILL when no hook claimed the instruction
>   or the instruction could not be read from user memory,
>=20
> - swp_handler() emulating SWP{B}, which accesses user memory (and may
>   fault in pages), takes the mmap lock and raises SIGSEGV on errors,
>=20
> - uprobe_trap_handler(), which depends on the in-band return to user
>   path for running the probe handlers, a path an oob thread skips.
>=20
> Annotate them. do_undefinstr() uses the conditional form, since the
> companion core may want to handle an undefined instruction of an oob
> thread entirely from the oob stage, in which case it does not demote
> the thread and we must not inject the in-band signal (this is the
> behavior arm64 implements in do_el0_undef()). Kernel mode faults are
> already covered by the notification issued from __und_svc, don't
> notify twice.
>=20
> swp_handler() and uprobe_trap_handler() are restricted to user mode
> by their hook descriptors and always need the in-band stage, so they
> use the strict form like break_trap() does.
>=20
> Assisted-by: opencode:Fable-5.1
> Signed-off-by: Jan Kiszka <jan.kiszka@siemens.com>
> ---
>  arch/arm/kernel/swp_emulate.c  | 22 ++++++++++++++++++----
>  arch/arm/kernel/traps.c        | 12 ++++++++++++
>  arch/arm/probes/uprobes/core.c | 10 ++++++++++
>  3 files changed, 40 insertions(+), 4 deletions(-)
>=20
> diff --git a/arch/arm/kernel/swp_emulate.c b/arch/arm/kernel/swp_emulate.=
c
> index fdce83c95acb0..39b45c598f7f0 100644
> --- a/arch/arm/kernel/swp_emulate.c
> +++ b/arch/arm/kernel/swp_emulate.c
> @@ -23,6 +23,7 @@
>  #include <linux/sched/mm.h>
>  #include <linux/syscalls.h>
>  #include <linux/perf_event.h>
> +#include <linux/dovetail.h>
> =20
>  #include <asm/opcodes.h>
>  #include <asm/system_info.h>
> @@ -161,6 +162,14 @@ static int swp_handler(struct pt_regs *regs, unsigne=
d int instr)
>  {
>  =09unsigned int address, destreg, data, type;
>  =09unsigned int res =3D 0;
> +=09int ret =3D 0;
> +
> +=09/*
> +=09 * Dovetail: emulating the access may fault on user memory,
> +=09 * and failures are reported by signal. We need to run
> +=09 * in-band for this, have the companion core demote us.
> +=09 */
> +=09mark_trap_entry(ARM_TRAP_UNDEFINSTR, regs);
> =20
>  =09perf_sw_event(PERF_COUNT_SW_EMULATION_FAULTS, 1, regs, regs->ARM_pc);
> =20
> @@ -171,12 +180,14 @@ static int swp_handler(struct pt_regs *regs, unsign=
ed int instr)
>  =09case ARM_OPCODE_CONDTEST_FAIL:
>  =09=09/* Condition failed - return to next instruction */
>  =09=09regs->ARM_pc +=3D 4;
> -=09=09return 0;
> +=09=09goto out;
>  =09case ARM_OPCODE_CONDTEST_UNCOND:
>  =09=09/* If unconditional encoding - not a SWP, undef */
> -=09=09return -EFAULT;
> +=09=09ret =3D -EFAULT;
> +=09=09goto out;
>  =09default:
> -=09=09return -EINVAL;
> +=09=09ret =3D -EINVAL;
> +=09=09goto out;
>  =09}
> =20
>  =09if (current->pid !=3D previous_pid) {
> @@ -220,7 +231,10 @@ static int swp_handler(struct pt_regs *regs, unsigne=
d int instr)
>  =09=09set_segfault(regs, address);
>  =09}
> =20
> -=09return 0;
> +out:
> +=09mark_trap_exit(ARM_TRAP_UNDEFINSTR, regs);
> +
> +=09return ret;
>  }
> =20
>  /*
> diff --git a/arch/arm/kernel/traps.c b/arch/arm/kernel/traps.c
> index 8ca5ba26d2598..059a1dc900431 100644
> --- a/arch/arm/kernel/traps.c
> +++ b/arch/arm/kernel/traps.c
> @@ -483,6 +483,16 @@ asmlinkage void do_undefinstr(struct pt_regs *regs)
>  =09=09return;
> =20
>  die_sig:
> +=09/*
> +=09 * Dovetail: the companion core may handle an undefined
> +=09 * instruction raised by an oob thread entirely from the oob
> +=09 * stage, in which case it does not demote us to in-band and
> +=09 * we must not apply the in-band fixup. The kernel mode case
> +=09 * was notified from __und_svc already.
> +=09 */
> +=09if (user_mode(regs) &&
> +=09    !mark_cond_trap_entry(ARM_TRAP_UNDEFINSTR, regs))
> +=09=09return;

Jan, that is the patch referenced in the other thread. That is most
likely where the AI put the mark_cond_trap_entry() pattern from.

Question - especially regarding the comment above, which is right -
targeting Philippe:

Why do we have that split? In supervisor mode (exception over kernel) we
notify the co-kernel from assembly already (__und_svc), while we delay
the notification to do_undefinstr() over user mode.

>  #ifdef CONFIG_DEBUG_USER
>  =09if (user_debug & UDBG_UNDEFINED) {
>  =09=09pr_info("%s (%d): undefined instruction: pc=3D%px\n",
> @@ -493,6 +503,8 @@ asmlinkage void do_undefinstr(struct pt_regs *regs)
>  #endif
>  =09arm_notify_die("Oops - undefined instruction", regs,
>  =09=09       SIGILL, ILL_ILLOPC, pc, 0, 6);
> +=09if (user_mode(regs))
> +=09=09mark_trap_exit(ARM_TRAP_UNDEFINSTR, regs);
>  }
>  NOKPROBE_SYMBOL(do_undefinstr)
> =20
> diff --git a/arch/arm/probes/uprobes/core.c b/arch/arm/probes/uprobes/cor=
e.c
> index 0e1c6b9e7e54a..06b3b5e37e73d 100644
> --- a/arch/arm/probes/uprobes/core.c
> +++ b/arch/arm/probes/uprobes/core.c
> @@ -10,6 +10,7 @@
>  #include <linux/sched.h>
>  #include <linux/uprobes.h>
>  #include <linux/notifier.h>
> +#include <linux/dovetail.h>
> =20
>  #include <asm/opcodes.h>
>  #include <asm/traps.h>
> @@ -185,6 +186,13 @@ static int uprobe_trap_handler(struct pt_regs *regs,=
 unsigned int instr)
>  {
>  =09unsigned long flags;
> =20
> +=09/*
> +=09 * Dovetail: uprobe handling runs from the in-band return to
> +=09 * user path, which an oob thread would skip. Have the
> +=09 * companion core demote us first.
> +=09 */
> +=09mark_trap_entry(ARM_TRAP_BREAK, regs);
> +
>  =09local_irq_save(flags);
>  =09instr &=3D 0x0fffffff;
>  =09if (instr =3D=3D (UPROBE_SWBP_ARM_INSN & 0x0fffffff))
> @@ -193,6 +201,8 @@ static int uprobe_trap_handler(struct pt_regs *regs, =
unsigned int instr)
>  =09=09uprobe_post_sstep_notifier(regs);
>  =09local_irq_restore(flags);
> =20
> +=09mark_trap_exit(ARM_TRAP_BREAK, regs);
> +
>  =09return 0;
>  }
> =20
> --=20
> 2.47.3
