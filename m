Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.70.183.196
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797528363;
	b=DdUQIEhCCGORat2jAS0n+KNLoyu7/lDvZr/5F84Zh5HsTDMYQbZmsHrZKE3fKLTT9zND
	 eqeBR3fNqbKi6PxEQyw/QVbGibY65OLIyUXhh/c8dNVpi2gLUBVK1M+vb0aS8Gmxbw2kc
	 UUFck9SmfcUr5FMsi8K3M7iSbnW5Mn/SN3itaICybjMenlYWra4egFxkCghz/e+6QgOqS
	 pkdnTIAy81l7y3MJJSJ/EixziU9bXcwIrKTd1n+YkhRWFGmZLZbGSnEHTTwWjp9L6Sn5h
	 zPxdW+6AASoVAq10k65K39cs8Sitdd767tujcmVPs68He1Gaq7qlB920Fumzeny9OQA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797528363;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Subject:User-Agent:Date:
	 Message-ID:MIME-Version:Content-Type:X-GND-Sasl:X-GND-Score:
	 X-GND-Cause:X-GND-State;
	bh=KFNxctI0tpObLtEsg5xo/sc5DR5sKl7V0WJgsx8ohC4=;
	b=Rc8+1H31hRCBdOBtD96U+fSjBPbszpZxhDqBr/emC3nrEfLPddMDq8gxpfamrOxDhGv/
	 HghRMiT/QZ8Jfv5lXMmciFmlt8ra5mQHNY6wKTb91kFDjbsLAce7TPiZUTz2VU7ke8yTV
	 3Dcgspx+Nwbzxb6fSWFZeJEzhIp9ME2UaQ+wlBXyGrh03OOlN+0+Up1Laj21cxCA9CSD4
	 ZH4Ys3j2EsSyfcjFgfacx7HaOjl/YbZu++cM6+3NjVzFlLMkhjuTEk6jBJ/ebHq7NqWJT
	 sp5KNTfZlIWHq30efPoqcUSQH5y9NMQWULRTTKq9VGziq3O9wicXoey/VZ+x8A9a8og==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=xenomai.org;
	spf=pass smtp.mailfrom=xenomai.org;
	dkim=pass header.d=xenomai.org header.i=@xenomai.org header.a=rsa-sha256 header.s=gm1 header.b=ihYpX78i;
	arc=none smtp.remote-ip=217.70.183.196
Received: from relay4-d.mail.gandi.net (relay4-d.mail.gandi.net [217.70.183.196])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DBFF1606A334
	for <xenomai@lists.linux.dev>; Thu, 17 Dec 2026 17:26:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DBFF1606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=xenomai.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=xenomai.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=xenomai.org header.i=@xenomai.org header.a=rsa-sha256 header.s=gm1 header.b=ihYpX78i
Received: by mail.gandi.net (Postfix) with ESMTPSA id 193D13EDDA
	for <xenomai@lists.linux.dev>; Thu, 17 Dec 2026 17:26:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=xenomai.org; s=gm1;
	t=1797528361;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:mime-version:mime-version:content-type:content-type;
	bh=KFNxctI0tpObLtEsg5xo/sc5DR5sKl7V0WJgsx8ohC4=;
	b=ihYpX78iMFxI9riYjYGZeNYtLq+3F5aO6RJc7Y0NIxTx6qbFWZKZs5PBYj0CtRNmq1RY6/
	YIGgbYDMJryttvndoR2GXu8EIZUWGAyAg/jRmUY1RKJrhROG30eYZH2wlPawxW5vGudkiI
	DdzwCLY2UE9utEb4IXGE2QStJ00ZHqMF5ZQRgv0yfk8TfTWNnuYde/PhCjItPOwZW5C7NR
	irgJbEu6WRtZmQE7RMdin2H4k6XJ+Q++LWhO5gLoSDPuPpjQj04wa3tT/0b2wFHa9V9lc0
	nJLrZ7+EbfPA+8CuK00yxxCSxTRUOAjjeDc8LiXiwkjOVxjid7UiSiGoKrLYNA==
From: Philippe Gerum <rpm@xenomai.org>
To: Xenomai <xenomai@lists.linux.dev>
Subject: [PATCH] riscv: dovetail: fix endless trap on oob warning
User-Agent: mu4e 1.12.12; emacs 30.2
Date: Thu, 17 Dec 2026 17:39:40 +0100
Message-ID: <87pkuzx1hz.fsf@xenomai.org>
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
X-GND-Cause: dmFkZTG3dBsh/g/3+zN8g6pL2AAS2UUnNF/lQuw5L2iCNVaGzZzSFuErp6aEhtWV+/0juT9YYYHaqIbbOih3f0o55PXWUeihAaaMlZFPJv3N4i0A6MxjhT0lZP5Jz8vdp3qdcjhKOUKi08RSa75DONJd8uSpJM7KQA7NJ+rYOF0jmakj0gxv8J3zHjLv93ltkhBBrQR88as0zXvHb7cO1r4pylKAqcRCDcLXpll1tyBdB9nq7A7zenBitN4XTtbyg10S3HJn5ReugXuP/zNtZOSNrG2yLunWahzDwqKDr5OASJDBp0ylu9LDnmOsyXiA9COyxb6G7HOe2uh2lwEGi/EfRLS0GgIFbZ+69pIXI7Qj07NKrBbZCKUKOKCsWx/hGSbl0wyag6Oe5nIFYXrtUM7QSqxL/hHRHurXARxzI/ZQE8wXD4aYJ0N1Dp54VKr2W5WyA7tEyj29GXwS3JPMF50zyx0YBpbVMB1riCuiBnI1rvXER0QWMvY+KbcZSVjlltvyaTciSaWxdbHn9aaauaWisOofaMpedXDbt08qgi1ySSZ5dljG+6lbGYHfaK6p3qiqT/KA+sz+vVSeQIWRuDJRILIX761SbOwKkb1A3pPvtt7rTfAwwO2/0OI2Glnwpvqr39+kC8hkQQJH+0rXnxNIpq7AD0V/h6vm5NFbH7ZQcUAUvQ
X-GND-State: clean

A failed __WARN assertion on the oob stage locks up the CPU, trapping
forever on the same break instruction with hard irqs off.

do_trap_break() runs handle_break() only if the companion core switched
the current context to the in-band stage. This never happens for a
kernel trap, which is handled as an NMI, in which case the core denies
the switch. As a result, the assertion is not reported, and epc still
points at the break instruction on return.

Report a failed __WARN assertion directly from the oob stage, then
resume past the break instruction, the way x86 does.

Signed-off-by: Philippe Gerum <rpm@xenomai.org>
---
 arch/riscv/kernel/traps.c | 41 ++++++++++++++++++++++++++++++++++++++-
 1 file changed, 40 insertions(+), 1 deletion(-)

diff --git a/arch/riscv/kernel/traps.c b/arch/riscv/kernel/traps.c
index 897fb63ff10b3..c3e43196dd2a6 100644
--- a/arch/riscv/kernel/traps.c
+++ b/arch/riscv/kernel/traps.c
@@ -356,6 +356,45 @@ void handle_break(struct pt_regs *regs)
 }
 NOKPROBE_SYMBOL(handle_break);
 
+#ifdef CONFIG_IRQ_PIPELINE
+/*
+ * We do not switch in-band upon a failed __WARN assertion, since it
+ * might have tripped in a section of code which would not be happy to
+ * switch stage. Report it from the oob stage, then resume past the
+ * break instruction.
+ */
+static noinstr bool handle_oob_warn(struct pt_regs *regs)
+{
+	bool handled = false;
+
+	if (likely(running_inband()))
+		return false;
+
+	instrumentation_begin();
+
+	if (!regs_irqs_disabled(regs))
+		hard_local_irq_enable();
+
+	if (report_bug(regs->epc, regs) == BUG_TRAP_TYPE_WARN ||
+		handle_cfi_failure(regs) == BUG_TRAP_TYPE_WARN) {
+		regs->epc += get_break_insn_length(regs->epc);
+		handled = true;
+	}
+
+	if (!regs_irqs_disabled(regs))
+		hard_local_irq_disable();
+
+	instrumentation_end();
+
+	return handled;
+}
+#else
+static __always_inline bool handle_oob_warn(struct pt_regs *regs)
+{
+	return false;
+}
+#endif
+
 asmlinkage __visible __trap_section void do_trap_break(struct pt_regs *regs)
 {
 	if (user_mode(regs)) {
@@ -369,7 +408,7 @@ asmlinkage __visible __trap_section void do_trap_break(struct pt_regs *regs)
 			mark_trap_exit(regs);
 		}
 		irqentry_exit_to_user_mode(regs);
-	} else {
+	} else if (!handle_oob_warn(regs)) {
 		irqentry_state_t state = irqentry_nmi_enter(regs);
 		if (mark_trap_entry(regs)) {
 			handle_break(regs);

-- 
Philippe.
