Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.70.178.231
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798227383;
	b=E1ryRWq1tPWqH/tlrpXbzP1wMeV305ZLLpp8+knW8uwy4OMLmZN1RgUwVqYOOsgSu2yo
	 OPsW97uEkac0AoTysqcFl7WgVvt8rxcgKUYWBs4l6S6uQhRMw2lK2PaCldPPNl/NZDLv3
	 uvzXVCagJcDg187u1z2g+pfUs7Xd0Lx+2iSlHwTWhWCQ6ftPzrCa9dXDpq+Y767cr+8J+
	 WR6CiPRJPfNjnjCh9JaR7y/H+J+zzOGCIvjKsTLYH48lA9ftUasASn33isAzHXKCsl2R9
	 jI7zrgJ5lHkEtl4BthLvDpCUVMKBFtWFYlY7mV+fSMVPB1m1jfArFSocQOHUGoUjFPw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798227383;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:To:
	 Subject:User-Agent:CC:Date:Message-ID:MIME-Version:Content-Type:
	 X-GND-Cause:X-GND-State:X-GND-Score;
	bh=sWWi/XLkPnphGfbA3pGnEJDEsJPMIQIE30U12rG3wqY=;
	b=sgTpDFL/fLrRFQptQTH3ymwIEqZwNfHElr0wJR0BM1Px/xoGHAvJgsHVluybMGk+THhK
	 mVPFKwK4kyIuZdfdKqIEtNIIM7KEBi7q9l7GwuwjQpBbYX79fsR5Q4dFtsmBCWRzPA+ed
	 Ff9pocd24fEg6JjdYIVwd1ttu+4APtAPFCvUw8ZT1tO1SKQ3AisfNldIi5rSpa56gFpsP
	 i4u3gEW3NYOp8x92P7OqAAtUayuVAkHeTIsow5r0URc0lw/HFvhZIsl6E5oDeS1LRAJ04
	 pRZi5fCqXWLkGkrEW3u7H0t9tYGzz0ZO4y9ym4eVPJaPVDO/sdduRq22fAnrZhUIcyQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=xenomai.org;
	spf=pass smtp.mailfrom=redirect.mail.gandi.net;
	dkim=pass header.d=xenomai.org header.i=@xenomai.org header.a=rsa-sha256 header.s=gm1 header.b=H9MD2zXC;
	arc=none smtp.remote-ip=217.70.178.231
Received: from redirect.mail.gandi.net (relay11.mail.gandi.net [217.70.178.231])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 07051606A31A
	for <xenomai@lists.linux.dev>; Fri, 25 Dec 2026 19:36:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 07051606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=xenomai.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redirect.mail.gandi.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=xenomai.org header.i=@xenomai.org header.a=rsa-sha256 header.s=gm1 header.b=H9MD2zXC
Received: from spool.mail.gandi.net (spool2.mail.gandi.net [217.70.178.211])
	by relay11.mail.gandi.net (Postfix) with ESMTPS id 569E73F4E9
	for <xenomai@lists.linux.dev>; Fri, 25 Dec 2026 19:36:14 +0000 (UTC)
Received: from relay1-d.mail.gandi.net (relay1-d.mail.gandi.net [217.70.183.193])
	by spool.mail.gandi.net (Postfix) with ESMTPS id 00A9D27E07C2
	for <xenomai@xenomai.org>; Fri, 25 Dec 2026 19:36:13 +0000 (UTC)
Authentication-Results: spool.mail.gandi.net;
	dkim=pass header.d=xenomai.org header.s=gm1 header.b=H9MD2zXC;
	dmarc=pass (policy=none) header.from=xenomai.org;
	spf=pass (spool.mail.gandi.net: domain of rpm@xenomai.org designates 217.70.183.193 as permitted sender) smtp.mailfrom=rpm@xenomai.org
Received: by mail.gandi.net (Postfix) with ESMTPSA id 682DB41D41;
	Fri, 25 Dec 2026 19:36:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=xenomai.org; s=gm1;
	t=1798227373;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type;
	bh=sWWi/XLkPnphGfbA3pGnEJDEsJPMIQIE30U12rG3wqY=;
	b=H9MD2zXCcBiKa7VivYzdw6aY7pF7giDl4D63sD4T6CCdKWX2WZCe8rBHpWtUAqOG1in6iw
	UZilr88h2IPRiN6lQvFmzhLbobQORcONbarTkvyXVTgdtU2f0+Tv+Y+ZWq8m2f5g7MrJcN
	oDvMFcDRGBUIqdM4SqiZSIhBtIdL3cvpvM2Y0JKXrzuAt+aacd3Hi14eZdJQ/SQGrLq+N0
	NP4VDJ1YB+7HcMMPCLbplGWTo1N6Dq9vn4+Sqz2hah8PmplsH0h02lv7B8rkQPU8u1pKKg
	XRpI0QaT1aP0wOV5nmkNYe7D2v1YRVe1U9YBHBhuc9R/EhfyI3tXH3Nqci5eyQ==
From: Philippe Gerum <rpm@xenomai.org>
To: xenomai@xenomai.org
Subject: [RFC] Handling kernel mode faults over the oob stage
User-Agent: mu4e 1.12.12; emacs 30.2
CC: Jan Kiszka <jan.kiszka@siemens.com>, Florian Bezdeka
 <florian.bezdeka@siemens.com>, Tobias Schaffner
 <tobias.schaffner@siemens.com>
Date: Fri, 25 Dec 2026 20:36:12 +0100
Message-ID: <87qzf5p2z7.fsf@xenomai.org>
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
X-GND-Cause: dmFkZTG050uOc0UXmE3F+Gpuzhabjsfspva1AqkgfY7fulD23d8H3iNIcXeFNfTekcjp58AFU7N+Dj1ARJN+3EPR/9HYfJMGqHWt7JqYCk/DQ8cnMSlKG24B968NEYs3rhwB383Aq3hrd2LTDcac2LPh+flKspsV1ojr3HZr+1zHoR2OT7ar++jpgdI6jJ/Tew2DBxvw/zBs0+viGlDqj4DmN9yBWDJtNHZt0z7uhpGwkJbAT0vavPN3eH1gduNHypbXsxsqImnf9WEnasU8VCHc8warhna4zAp35F0ReQ+NPL0ViNkQqmF0PF6FmnmfRKNgpfHLzvCQ5/1Ywwq4+3iFYjwXK4FydxwoT0yq3aYviNnI0XcFP1NEPUaH3bfOFxvTdnZPBPXu3adA9/ZwtQVDvuwgsvRdsvps56IQe9aqOrNNMuTXQPT2B1PqKha+dRA7gg+K81763RsB+DWLy+dTGNkbC3oPui+RJt/zEqnz8JFXqJ2UE/cskWeE5H0ANYFJioXkhsLP+O1FbdntewuLgs074RtfTMpfzT2DWaLuxbAMhNt1EOqXygYLk4B7VnmClc2M3QzRgICSEs3VAEDHSTvvKsxvN5Qy9JvbrkkhapnpHU+R4af9Y+kfBP87k3LWsDd3uADa3JYGCpI1n4I+LcPtR4sb15teE37j+wZ99S5hpw
X-GND-State: clean
X-GND-Score: -100


Dealing with faults taken from supervisor mode over the oob stage is
currently unsafe in all architectures, depending on the kind of trap
and/or context hitting it. To sum up:

- the EVL/Cobalt core may decide _not_ to switch the task in-band for a
  kernel trap handled as an NMI. On riscv, the trap handler skips the
  kernel handler, so a WARN or BUG on the oob stage traps forever on the
  same break instruction with hard irqs off. x86 does the same with int3
  and most debug traps. As a creative variant, in the same situation,
  arm32 may run in-band only code to try fixing up things (aka YOLO mode
  enabled). On arm64, a WARN with DEBUG_DOVETAIL enabled nests
  indefinitely, since switching in-band triggers a warning there in the
  context switch path - precisely because it detects an inconsistency in
  the kernel state.

- the core may be asked to switch the task in-band from places where
  this is not safe, e.g. while handling another trap, or from code
  running with hard irqs off such as an oob irq handler or a section
  holding a hard spinlock.

- an oops on the oob stage may try to kill the current task, which
  cannot be done from there (x86, arm32, arm64 and riscv). A typical
  trigger is a Cobalt/EVL thread oopsing in supervisor mode while
  running oob.

- some fault handlers turn hard irqs on regardless of the state of the
  faulting code (arm32 and riscv), so an interrupt may break into a
  section running with hard irqs off.

In short, depending on the arch and the trap, the outcome could be a
recovery, a crash, or a CPU looping forever on the same trap.

The following is a summary of the various aspects which a general fix
should address.

The rules
---------

The oob stage is logically an NMI context with respect to the in-band
stage. x86, arm64, arm and riscv should handle a kernel mode trap taken
on the oob stage the same way:

- the core should be asked to switch the current task in-band only from
  a safe place, i.e. when all of these conditions are met:

  * we are not already handling a trap raised from the oob stage,
  * the trapped code was not running with hard irqs off,
  * the trap is a fault on a user address, which switching in-band
    may resolve.

  No other kernel trap should be notified to the core: breaks (WARN,
  BUG, kprobes), illegal instructions, misaligned accesses, faults on
  kernel addresses and so on run the vanilla handler from the oob stage,
  the same way they would from an NMI in the upstream implementation.

- the core may still deny the switch, when running on an NMI path, or
  over a context which is not dovetailed, e.g. an oob irq handler
  trapping over some random non-EVL/Cobalt task.

- if the task still runs oob after it has notified the core, the trap
  should be handled from that stage: it should be fixed up if possible,
  otherwise this should oops. Since the current task cannot be killed
  from the oob stage, the oops should be turned into a panic in that
  particular case.  This may look a bit harsh, but this is actually the
  only consistent option: traversing the in-band kernel code on the oob
  stage to kill the current task would not make sense, so What Else?
  [at this point of the discussion, readers may need a coffee].

- if the task was switched in-band, the trap should handle it the
  vanilla way. An oops is still fatal there, since the kernel state may
  be inconsistent, so there is no point in trying to hope for the best:
  the worst usually follows. At the very least, we would get a clear
  panic message to debug the issue.

As a result, over the oob stage: a failed WARN should be reported and
execution should resume, a BUG should always panic giving a backtrace
reliably, and a kprobe handler should be allowed to run from that stage
- the rationale is that we may want to have probes on the real-time core
code, and that should work.

User mode traps should not be affected: the core should be notified, and
switch the current task in-band.

Open points
-----------

- a nofault user access from the oob stage with hard irqs on (i.e.
  under pagefault_disable()) is currently notified on all archs, so
  the core switches the task in-band before the fault is fixed up.
  Should faulthandler_disabled() count as another unsafe place for
  switching?

- as I mentioned in a recent post, in_nmi() should logically return true
  when running oob, since the oob stage is an NMI context for the
  in-band kernel. This would close non-NMI paths which oob contexts may
  take by mistake today, but the blast radius of such change might be
  significant, so this could be 7.3 material only.

Comments welcome.

PS: Since I feel like Santa these days, I'm finalizing a patch series
implementing these rules on the rebase/v7.3 branches for all archs so
that we have some actual code to test and discuss. I picked some of
Tobias's commits in this area (v2) to reconcile both efforts.

-- 
Philippe.
