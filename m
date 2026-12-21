Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.70.178.232
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797873271;
	b=RD5GJLvhon36fJKxg9VWBqXUyfo19lM73aU7fRILhYQEk/t7w/5BvKoRnX/tQk9BOjTz
	 qQWqUIDwu/MB/x1kaCuuFk0PYaXfStDmPxlnZYbdB/Qckkp/LhRUnC6KXLAdXe1c7aS1I
	 y4jVaxHqWlHSXRIEmrlFmFnLMjtbSxYBVxoPTI/eSBLSECPD0HWtAN8Y0BIfmPiSBVG/d
	 Hrk5VFfzAKSGH9AJiNcQzWzB6KcaCwqbYMafjk0e/pQXuU1AbR+kGwvOlMN4We6wvTzmi
	 aPDH5NJL1MHDiSX978AGsk1M16voD5qBqwPSrXRRrjD7ywvKUjCWxZEMVMiIOf4s+Gg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797873271;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:To:Cc:
	 Subject:In-Reply-To:References:User-Agent:Date:Message-ID:
	 MIME-Version:Content-Type:X-GND-State:X-GND-Score:X-GND-Cause;
	bh=zs7+rwtnfsCOIV1HZzCzeoQmOA+yDODFwKTHm4WTfsI=;
	b=n+4HB6Ntsp+eQqkJEhnKkQbCU849QgeZh0dl/lsYz+L8zCfXXk7bjDQ2TcNxlG8AltnD
	 v5XgpdEnTMlVceW4qGh/j/BHCuMjOitrXxNMy0DxeVn7PhC6S+hLwcj14h1DYEjTWnqvh
	 EKgdMTKKydUkaXzDKzcO0fnfPgZ48NYlLcSovt0FRdThcwqTBNFjBrocs9nXfIl9KTu+9
	 hB4rAUDqRnNxIgvb05BQ57QgJh8ezw+3Yl2DPhceOoDet4ByYxNfQA1BD1ZYXxIzNoZCD
	 PX2WPjqmQ48yC51tR5Eclpc224d2S6tMknHalySaGwR5uqEUqxDOVOv2zSQcqVEnEUQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=xenomai.org;
	spf=pass smtp.mailfrom=redirect.mail.gandi.net;
	dkim=pass header.d=xenomai.org header.i=@xenomai.org header.a=rsa-sha256 header.s=gm1 header.b=a6WjqnFl;
	arc=none smtp.remote-ip=217.70.178.232
Received: from redirect.mail.gandi.net (relay12.mail.gandi.net [217.70.178.232])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 804C560A3804
	for <xenomai@lists.linux.dev>; Mon, 21 Dec 2026 17:14:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 804C560A3804
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=xenomai.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redirect.mail.gandi.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=xenomai.org header.i=@xenomai.org header.a=rsa-sha256 header.s=gm1 header.b=a6WjqnFl
Received: from spool.mail.gandi.net (spool1.mail.gandi.net [217.70.178.210])
	by relay12.mail.gandi.net (Postfix) with ESMTPS id DE60C43AB8
	for <xenomai@lists.linux.dev>; Mon, 21 Dec 2026 17:14:22 +0000 (UTC)
Received: from relay6-d.mail.gandi.net (relay6-d.mail.gandi.net [IPv6:2001:4b98:dc4:8::226])
	by spool.mail.gandi.net (Postfix) with ESMTPS id 884D0C004F2
	for <xenomai@xenomai.org>; Mon, 21 Dec 2026 17:14:22 +0000 (UTC)
Authentication-Results: spool.mail.gandi.net;
	dkim=pass header.d=xenomai.org header.s=gm1 header.b=a6WjqnFl;
	spf=pass (spool.mail.gandi.net: domain of rpm@xenomai.org designates 2001:4b98:dc4:8::226 as permitted sender) smtp.mailfrom=rpm@xenomai.org;
	dmarc=pass (policy=none) header.from=xenomai.org
Received: by mail.gandi.net (Postfix) with ESMTPSA id 2305B3ED79;
	Mon, 21 Dec 2026 17:14:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=xenomai.org; s=gm1;
	t=1797873262;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=zs7+rwtnfsCOIV1HZzCzeoQmOA+yDODFwKTHm4WTfsI=;
	b=a6WjqnFlbGcFtqxaHFnCnJp9xmgqD3V1xRQCFrWaOiIsz7bo8hA9tLRX6U4z+OnY8Kk9ij
	aWzDNaN9RcUsLTHOSUXMS1EohyScOmumJYznUedKJbeSEa/n5qZUWii1yIB/vWONYDv2qv
	L84SEe32r6hzMWo3Zk5xTfDfL97t5+EKh6sA0hDn8tOA+sKkbdlud5A2CwwsvEp5g+hNls
	XoNoYQkXLcaU6sOaRbvafm6dWsICx3Al9sl9CiZedTDvn7Y3NGOVuehnb0YVoZWKvur+no
	0JcoxXaCEBUbmVzUF7Ez0hLVY3qH9wMwu04yqxmLOzBpOH6yr50GmF4vxSrEoA==
From: Philippe Gerum <rpm@xenomai.org>
To: Florian Bezdeka <florian.bezdeka@siemens.com>
Cc: Jan Kiszka <jan.kiszka@siemens.com>,  xenomai@xenomai.org
Subject: Re: [dovetail][PATCH 3/4] ARM: dovetail: Notify the core about
 undefined instruction traps from user mode
In-Reply-To: <15ead3358fc738f2048c92ed970b37f817d60873.camel@siemens.com>
	(Florian Bezdeka's message of "Thu, 03 Dec 2026 17:01:54 +0100")
References: <cover.1794208364.git.jan.kiszka@siemens.com>
	<d425108b1f1a00c99f9dc474ff5a3f72d58806c0.1794208364.git.jan.kiszka@siemens.com>
	<15ead3358fc738f2048c92ed970b37f817d60873.camel@siemens.com>
User-Agent: mu4e 1.12.12; emacs 30.2
Date: Mon, 21 Dec 2026 18:14:20 +0100
Message-ID: <877bh2y2s3.fsf@xenomai.org>
X-Mailing-List: xenomai@lists.linux.dev
List-Id: <xenomai.lists.linux.dev>
List-Post: <mailto:xenomai@lists.linux.dev>
List-Help: <mailto:xenomai+help@lists.linux.dev>
List-Subscribe: <mailto:xenomai+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:xenomai+unsubscribe@lists.linux.dev>
List-Owner: <mailto:xenomai+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain
X-GND-State: clean
X-GND-Score: -100
X-GND-Cause: dmFkZTENuMb+ETEOwZce5Z2YdW08USXnAD2ajD6MpS500y2lZGQM9rqAgovDR0AdD1qKJRfmYWPsdrvbCukH9sgRv9+bzAtcWv3I8tKOsZQDszJQmvOY2SoA33HxV8OHrZiiAx/ANaJZ/GBcVZZ5rDTEkAYWR6M1Qjd0VEJtrtX0T0LVpzWmL2qtmsu4NjdVtIhAHjDaK2EsYXK8D6LGkdPDF+tJX1Uo0hYvfOJ8pfp0YzSWcpaFFFfq/70uT3X5JkkwaMVQiSt58F68f28LSgK91wGlNJdoqA1ILADyWxY3wl8pNRnDkSS/lxLCmDWZVX7sLL2O89P6QpoUXZN5MWSuZ6U6Ke9I7TupjGvND7xmOL5lux9YM98I6thrv6q32xl3s2982q5DzJGcGPyeWGfJCJeXlNEUSJE9I+AKGT18HAnokfB89VohUc4A8tO/5+LG/xKa6/wxdeh8oaLsjfe5fHd55tZYsW4Bl6+sSrAqV4KLwT3BlpuMwYkzikvSTREVxlV9x7Lkon9PZJeEbq0fshWrFNi756w/kCCWjxFxp6aPCOuZLaMNg9ufhiRsJS+tiT3ByOp/p8FMdl1whYPgcBwYuCohRNrNMR5VVu+lAkXrsC+ixmcYI0W6YjI9DgUDllcHSIKxYw2wYLmYDf+5l8uQVY/XnYm4oSL6/PM6ccOuwg

Florian Bezdeka <florian.bezdeka@siemens.com> writes:

> On Mon, 2026-11-09 at 08:12 +0100, Jan Kiszka wrote:
>> From: Jan Kiszka <jan.kiszka@siemens.com>
>> 
>> Unlike the kernel mode entry (__und_svc), the user mode undefined
>> instruction path does not inform the companion core at all. This is
>> intended for the undef hooks which must stay oob-capable, like the
>> lazy VFP state restore in vfp_support_entry(), but leaves the in-band
>> fallbacks of that path unannotated, so an oob thread may run them
>> from the oob stage:
>> 
>> - do_undefinstr() raising SIGILL when no hook claimed the instruction
>>   or the instruction could not be read from user memory,
>> 
>> - swp_handler() emulating SWP{B}, which accesses user memory (and may
>>   fault in pages), takes the mmap lock and raises SIGSEGV on errors,
>> 
>> - uprobe_trap_handler(), which depends on the in-band return to user
>>   path for running the probe handlers, a path an oob thread skips.
>> 
>> Annotate them. do_undefinstr() uses the conditional form, since the
>> companion core may want to handle an undefined instruction of an oob
>> thread entirely from the oob stage, in which case it does not demote
>> the thread and we must not inject the in-band signal (this is the
>> behavior arm64 implements in do_el0_undef()). Kernel mode faults are
>> already covered by the notification issued from __und_svc, don't
>> notify twice.
>> 
>> swp_handler() and uprobe_trap_handler() are restricted to user mode
>> by their hook descriptors and always need the in-band stage, so they
>> use the strict form like break_trap() does.
>> 
>> Assisted-by: opencode:Fable-5.1
>> Signed-off-by: Jan Kiszka <jan.kiszka@siemens.com>
>> ---
>>  arch/arm/kernel/swp_emulate.c  | 22 ++++++++++++++++++----
>>  arch/arm/kernel/traps.c        | 12 ++++++++++++
>>  arch/arm/probes/uprobes/core.c | 10 ++++++++++
>>  3 files changed, 40 insertions(+), 4 deletions(-)
>> 
>> diff --git a/arch/arm/kernel/swp_emulate.c b/arch/arm/kernel/swp_emulate.c
>> index fdce83c95acb0..39b45c598f7f0 100644
>> --- a/arch/arm/kernel/swp_emulate.c
>> +++ b/arch/arm/kernel/swp_emulate.c
>> @@ -23,6 +23,7 @@
>>  #include <linux/sched/mm.h>
>>  #include <linux/syscalls.h>
>>  #include <linux/perf_event.h>
>> +#include <linux/dovetail.h>
>>  
>>  #include <asm/opcodes.h>
>>  #include <asm/system_info.h>
>> @@ -161,6 +162,14 @@ static int swp_handler(struct pt_regs *regs, unsigned int instr)
>>  {
>>  	unsigned int address, destreg, data, type;
>>  	unsigned int res = 0;
>> +	int ret = 0;
>> +
>> +	/*
>> +	 * Dovetail: emulating the access may fault on user memory,
>> +	 * and failures are reported by signal. We need to run
>> +	 * in-band for this, have the companion core demote us.
>> +	 */
>> +	mark_trap_entry(ARM_TRAP_UNDEFINSTR, regs);
>>  
>>  	perf_sw_event(PERF_COUNT_SW_EMULATION_FAULTS, 1, regs, regs->ARM_pc);
>>  
>> @@ -171,12 +180,14 @@ static int swp_handler(struct pt_regs *regs, unsigned int instr)
>>  	case ARM_OPCODE_CONDTEST_FAIL:
>>  		/* Condition failed - return to next instruction */
>>  		regs->ARM_pc += 4;
>> -		return 0;
>> +		goto out;
>>  	case ARM_OPCODE_CONDTEST_UNCOND:
>>  		/* If unconditional encoding - not a SWP, undef */
>> -		return -EFAULT;
>> +		ret = -EFAULT;
>> +		goto out;
>>  	default:
>> -		return -EINVAL;
>> +		ret = -EINVAL;
>> +		goto out;
>>  	}
>>  
>>  	if (current->pid != previous_pid) {
>> @@ -220,7 +231,10 @@ static int swp_handler(struct pt_regs *regs, unsigned int instr)
>>  		set_segfault(regs, address);
>>  	}
>>  
>> -	return 0;
>> +out:
>> +	mark_trap_exit(ARM_TRAP_UNDEFINSTR, regs);
>> +
>> +	return ret;
>>  }
>>  
>>  /*
>> diff --git a/arch/arm/kernel/traps.c b/arch/arm/kernel/traps.c
>> index 8ca5ba26d2598..059a1dc900431 100644
>> --- a/arch/arm/kernel/traps.c
>> +++ b/arch/arm/kernel/traps.c
>> @@ -483,6 +483,16 @@ asmlinkage void do_undefinstr(struct pt_regs *regs)
>>  		return;
>>  
>>  die_sig:
>> +	/*
>> +	 * Dovetail: the companion core may handle an undefined
>> +	 * instruction raised by an oob thread entirely from the oob
>> +	 * stage, in which case it does not demote us to in-band and
>> +	 * we must not apply the in-band fixup. The kernel mode case
>> +	 * was notified from __und_svc already.
>> +	 */
>> +	if (user_mode(regs) &&
>> +	    !mark_cond_trap_entry(ARM_TRAP_UNDEFINSTR, regs))
>> +		return;
>
> Jan, that is the patch referenced in the other thread. That is most
> likely where the AI put the mark_cond_trap_entry() pattern from.
>
> Question - especially regarding the comment above, which is right -
> targeting Philippe:
>
> Why do we have that split? In supervisor mode (exception over kernel) we
> notify the co-kernel from assembly already (__und_svc), while we delay
> the notification to do_undefinstr() over user mode.
>

Off the top of my head: we may do this because a user-space trap is
deemed fixable, while taking such trap from supervisor can't be right.
For this reason, do_undefinstr() might skip the notification if
call_undef_hook() was able to handle the event successfully.

-- 
Philippe.
