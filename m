Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.70.183.193
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797586451;
	b=gW4poEKiRHZsNMolE3gswoIc33auY5DofneJGQ1bRqleDbD2rB+zf8qPgAoaw2l0x7Um
	 w2Kue8hBO5mXRmT38z4gmDXX2MxXEogqUdzLjQYl9fUx28OPpDU+c6CYBL1e9znPvDnk9
	 ZtiJPHiUo9U2NRhMIBTHNr2XxxHFD33SNhw/Gh1voOqj4T+YKyp/R+mEX8Szx9rRP4bHz
	 dBB2fNXq9ZTylqDY615PtIFYDXlgfFPg6a6P6fnGXMvFWEnw0/Jij9CwNkKi4GkWXe6zC
	 uAX4fYeGVutOwCp9wQOqMykdd4lXcxXZhD6KP6Q++LxGVPsm5OQOrPIbw+vu1nrpYRQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797586451;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Subject:User-Agent:Date:
	 Message-ID:MIME-Version:Content-Type:X-GND-Sasl:X-GND-Score:
	 X-GND-Cause:X-GND-State;
	bh=PsuN6eVhIDJNHUOnWrRKcmOGIvo0Cy/nltIB2KX/SJo=;
	b=roSVd/wPuzbl5JcQHmBGfhl3y7dTgtnFwnLDst/9e/vdlMHRCjj2qoLjx3Ao7d8KLXmH
	 mOn16iiBGIqhFES2Zx/XZxUWz+4Oq/fF0w9GdGi9r4j0860Qd/h0ZINOCYl1kFXCEgh/3
	 sAJ9SDi4iQUQwVXYiJqlvDBj6cXzX/eXimuJy9JawFx6I4SduJYOn27Gc0Cg5qj+FsFpg
	 QRXdlbya+V1ZUQ1Zz+f6kUq9AD2rzr4RJ5vMrVp/4TVPERPrfa6FuJXwfYE7VloHA0JNw
	 SfvihQI6H+khDIRlDBJtJK8jumRNygry2uiXunbW97LeizEIDMC76KuO/wHESGLqvjg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=xenomai.org;
	spf=pass smtp.mailfrom=xenomai.org;
	dkim=pass header.d=xenomai.org header.i=@xenomai.org header.a=rsa-sha256 header.s=gm1 header.b=Vnh8AwPn;
	arc=none smtp.remote-ip=217.70.183.193
Received: from relay1-d.mail.gandi.net (relay1-d.mail.gandi.net [217.70.183.193])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8EB5E606A32D
	for <xenomai@lists.linux.dev>; Fri, 18 Dec 2026 09:34:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8EB5E606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=xenomai.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=xenomai.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=xenomai.org header.i=@xenomai.org header.a=rsa-sha256 header.s=gm1 header.b=Vnh8AwPn
Received: by mail.gandi.net (Postfix) with ESMTPSA id 07EF43EB9E
	for <xenomai@lists.linux.dev>; Fri, 18 Dec 2026 09:34:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=xenomai.org; s=gm1;
	t=1797586443;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:mime-version:mime-version:content-type:content-type;
	bh=PsuN6eVhIDJNHUOnWrRKcmOGIvo0Cy/nltIB2KX/SJo=;
	b=Vnh8AwPnrxIa96vcixUnDbDGyk94bhxERavacB0/9woefx5MnxVZDyS5aNYlIbBtBMxp0l
	BuqiCyO0HQ/fA1fW9+k5BS77K3ThIaXO9cbkKgE9nrD405+FBQno1qdfFhZayAJW/2RY0x
	GJl/ny0zgLUQFQncqgMdk5c5DyYDUAw1ejmvsCbSLouK8eVcu1PXKEKEXE9BpvKqdBXeH+
	g288Rw8tPe06tVYJuh1xRcVwATpwJ0MC7PH3P+WsYWPsUTq6zg0xDgx7D6qgNPQm206JbL
	Wk6ORM/RQ0yawEaRCAoi+O0q+1zLiN25q8ePcE+aYRvFhUyrV/8VtiWXV04usA==
From: Philippe Gerum <rpm@xenomai.org>
To: Xenomai <xenomai@lists.linux.dev>
Subject: [PATCH] riscv: irq_pipeline: fix endless trap on oob break
User-Agent: mu4e 1.12.12; emacs 30.2
Date: Thu, 17 Dec 2026 17:39:40 +0100
Message-ID: <87mrq32ar9.fsf@xenomai.org>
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
X-GND-Sasl: rpm@xenomai.org
X-GND-Score: 0
X-GND-Cause: dmFkZTFhFRYpDCzbAIcJlBtZV/nBFQh6aCFCmOF8LnidWAasigR4mhKQ9oR65sqZS/2PRGLqT+UYCTaR6P3kz3rT01Z8E8hZh9CyC5Ozvr3+apcB6hir3Y3rYUTQQZRLbkt1SUW/emeB1HRb18hxQGAhmaiA0PXd3wSpu138JIWXzj0ps9ZBjtDWN6CIaq0cNKnu0pS1L8EHPe1pBF2O/Duo+NPLApPoEKaj9pdXIbML4JLCIQxJR19qoQAJinnEqS6olcoFiLOQ+jLF1a8M2OMFeq78IqWJCJPEA7UboOxKoXmhJYCSQGrUB/gxUaxUEIfmcxnL//8G0Ww6UZ5U4KlbuXFTe2cfCygF9pKSCwlCVh5pNRx00OGIqQwSMPhuJnovQuG0NglIV3mzk+aC9rEF+dOdOxDRHh+z7I4ZCEHt/kNuPFdUZmumx2IK5r/FAWmtqs5M797Q38ikVIFj0VcbeceuAMZ2+7BpTQ0igiWPbJusWiv6IHWDZVuMOTJ/m9BKaZoEkcPI5M9bVaZeGqw8NdNCsXgb1iJY7pSuTssXwvhnJkTZsuQvNzL+QvYp0dvafQIFzn7++D8gbj3gwMyR9VT+2USpVS6qVVce/ep2RY1pEHitElJvIhvE/muRi72E513bKxE+OitSnfj/mSsovmKB4ZHFqaZC32CauUZyCCNbaA
X-GND-State: clean

A failed __WARN or BUG assertion on the oob stage locks up the CPU,
trapping forever on the same break instruction with hard irqs off.

do_trap_break() runs handle_break() only if the companion core switched
the current context to the in-band stage. This never happens for a
kernel trap, which is handled as an NMI, in which case the core denies
the switch. As a result, the assertion is not reported, and epc still
points at the break instruction on return. The same goes for any other
kernel break on the oob stage, e.g. a kprobe.

Report a failed __WARN assertion directly from the oob stage, then
resume past the break instruction, the way x86 does. Die from the oob
stage on any other break.

Signed-off-by: Philippe Gerum <rpm@xenomai.org>
---

Supersedes "riscv: dovetail: fix endless trap on oob warning". We need
to handle both WARN(), BUG() and other break insn sources.

 arch/riscv/kernel/traps.c | 45 +++++++++++++++++++++++++++++++++++++--
 1 file changed, 43 insertions(+), 2 deletions(-)

diff --git a/arch/riscv/kernel/traps.c b/arch/riscv/kernel/traps.c
index 897fb63ff10b3..29ba61ca25f47 100644
--- a/arch/riscv/kernel/traps.c
+++ b/arch/riscv/kernel/traps.c
@@ -37,7 +37,7 @@
 
 int show_unhandled_signals = 1;
 
-static DEFINE_RAW_SPINLOCK(die_lock);
+static DEFINE_HARD_SPINLOCK(die_lock);
 
 static int copy_code(struct pt_regs *regs, u16 *val, const u16 *insns)
 {
@@ -109,6 +109,9 @@ void die(struct pt_regs *regs, const char *str)
 		panic("Fatal exception in interrupt");
 	if (panic_on_oops)
 		panic("Fatal exception");
+	/* We cannot kill the current task from the oob stage. */
+	if (running_oob())
+		panic("Fatal exception on the oob stage");
 	if (ret != NOTIFY_STOP)
 		make_task_dead(SIGSEGV);
 }
@@ -356,6 +359,44 @@ void handle_break(struct pt_regs *regs)
 }
 NOKPROBE_SYMBOL(handle_break);
 
+#ifdef CONFIG_IRQ_PIPELINE
+/*
+ * We do not switch in-band upon a failed __WARN assertion, since it
+ * might have tripped in a section of code which would not be happy to
+ * switch stage. Report it from the oob stage, then resume past the
+ * break instruction. Any other break is fatal, the core would not
+ * switch us in-band to handle it, so die from the oob stage as well.
+ */
+static noinstr bool handle_oob_break(struct pt_regs *regs)
+{
+	if (likely(running_inband()))
+		return false;
+
+	instrumentation_begin();
+
+	if (!regs_irqs_disabled(regs))
+		hard_local_irq_enable();
+
+	if (report_bug(regs->epc, regs) == BUG_TRAP_TYPE_WARN ||
+		handle_cfi_failure(regs) == BUG_TRAP_TYPE_WARN)
+		regs->epc += get_break_insn_length(regs->epc);
+	else
+		die(regs, "Kernel BUG");
+
+	if (!regs_irqs_disabled(regs))
+		hard_local_irq_disable();
+
+	instrumentation_end();
+
+	return true;
+}
+#else
+static __always_inline bool handle_oob_break(struct pt_regs *regs)
+{
+	return false;
+}
+#endif
+
 asmlinkage __visible __trap_section void do_trap_break(struct pt_regs *regs)
 {
 	if (user_mode(regs)) {
@@ -369,7 +410,7 @@ asmlinkage __visible __trap_section void do_trap_break(struct pt_regs *regs)
 			mark_trap_exit(regs);
 		}
 		irqentry_exit_to_user_mode(regs);
-	} else {
+	} else if (!handle_oob_break(regs)) {
 		irqentry_state_t state = irqentry_nmi_enter(regs);
 		if (mark_trap_entry(regs)) {
 			handle_break(regs);

-- 
Philippe.
