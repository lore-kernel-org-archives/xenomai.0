Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.70.183.201
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797528189;
	b=OKBW6kH/xnB6RX/kW5GWsTa4ZHDcK/9puwM03liFjjHHJIAiWkzXrS69cG/aJuyyDrU+
	 wqTNIb/BfGiKqMGTZ4+HTXc1V8jJ1gFuZjuWrSFVkNj4t4EUJZAAXK8n0cvcde/ADAJSc
	 LtgaE9ki7g9Exy03PheNWJ2822mCMlDSE+uMPQe1OYayPuCr4iwC2jQtAc+SDMhpPMghJ
	 O7QzCQ13u59hLRj2Sb9x2vmhC8o+t1Eb+YfIg7wxWZAG1V3jYBlQfJwliHpV+iAdi02mQ
	 D2sltHhE3H7c1VJ3xTIkojVFBFAuAu0iYsmGdIR1+8MYtrQUQm94LVWCBN5fzj1Dz0w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797528189;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Subject:User-Agent:Date:
	 Message-ID:MIME-Version:Content-Type:X-GND-Sasl:X-GND-Score:
	 X-GND-Cause:X-GND-State;
	bh=F/U+OJpvMMx+I+AZF9OsObXmrpAtkY1VcwmfOYxxIcw=;
	b=FGwsEP1Ah6rtfwt74jwwhRXfE1rBDp3qH++kIeLdnKd3+fUyn9wTf3FrqD22kveFAHM2
	 7SHBO6/DUdY4Gf7d+qtMRxglZXjI6F3CwIiqBaU45zzyuGDLW2w9RDDt3s77+JdjuA9e7
	 l76qt1wn3X+pQ+vYiB2rXtEehqSlt4uzeoS0QY/6XZ4IpqQISjJ1ibNb7saa/xRSgsh5W
	 P0Yl/TwvdWdTE4X1bGd6MaGV1cb1AGQUXk6ygt7HEyXtJbNE3iT1ecOFK/QJS1I9qWgn7
	 dXF5gVY9zkJMrzA4htC7+uoA8W0KKufRNUlbBGVb/EZa+2sgGCTG2gjuhOl71fx/ypQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=xenomai.org;
	spf=pass smtp.mailfrom=xenomai.org;
	dkim=pass header.d=xenomai.org header.i=@xenomai.org header.a=rsa-sha256 header.s=gm1 header.b=k42J5RrI;
	arc=none smtp.remote-ip=217.70.183.201
Received: from relay8-d.mail.gandi.net (relay8-d.mail.gandi.net [217.70.183.201])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BCD72606A33C
	for <xenomai@lists.linux.dev>; Thu, 17 Dec 2026 17:23:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BCD72606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=xenomai.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=xenomai.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=xenomai.org header.i=@xenomai.org header.a=rsa-sha256 header.s=gm1 header.b=k42J5RrI
Received: by mail.gandi.net (Postfix) with ESMTPSA id E765F3F502
	for <xenomai@lists.linux.dev>; Thu, 17 Dec 2026 17:23:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=xenomai.org; s=gm1;
	t=1797528186;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:mime-version:mime-version:content-type:content-type;
	bh=F/U+OJpvMMx+I+AZF9OsObXmrpAtkY1VcwmfOYxxIcw=;
	b=k42J5RrI88SrD9gNx40SNj+dQGZDwIN+aJN51JNLEuqBEHAjDIgxBrlsYhJ68z8cAl97As
	SCXujML/miz8qTHzTqlZAspiMllvUewjTxNM9yFwJ5gPqcmiIPW2lVOFULTJtFuTuuSO5A
	myFNtWVA1Z+O+SFbr1W/gJfXgItP9VdDvwhxwHuKTnnqgcAL91MsAJmBeHh7VAgfPAhl83
	u93QRwxhwn65I8yIacIqWkSmplav6EKrfvRICdM0PKrOCyNBCfe4aT3h/czemjzlxF48t6
	gEqL2yLcZwI7pgBbjsySGLif4do4Cb8x2nz9eBjkngai9j2MGfM6LF1/UEj3DQ==
From: Philippe Gerum <rpm@xenomai.org>
To: Xenomai <xenomai@lists.linux.dev>
Subject: [PATCH] entry: irq_pipeline: synchronize in-band irqs on user exit
User-Agent: mu4e 1.12.12; emacs 30.2
Date: Thu, 17 Dec 2026 16:01:03 +0100
Message-ID: <87a4m3yg7a.fsf@xenomai.org>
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
X-GND-Cause: dmFkZTFPf0atxWYnGRcoyGNGDSULwddMzPVuTI3Pq+jBgQqPxJzenq5LyVDZtLs8KHGQOrgVQ1NzhbEs1KbAaoLrZ+Dm6qLGa+5cDg43GxwsB3xAh4OozTsVNMI05UccMIY5LntDhIOqDNf49nWAoHVhOAIMVij/7HFDWsLUi6zZvIZr05rTYYlOtG8/nQfbbGnj+DG9Qw9ILIUzgcV/uFKwOd7TSWUHeVJt1suoeZcjpeiwI156Tl8iN1TU092eU8LFXDEugz8e3zcKTvTlqz64Ig/fdnA38xNRE56oDBPG3TPaB/t/kVNErEjwTPb3aqB0B4v5HTmut9LkyZAvS/5Jd/BdXGXSnnFn0MKEvc/jBhYXHdaocxTcSpu9hemzQitI8UAjvJEi1P/FYoII2QEIv95FAdmsHWUYPZ823VOM953Lot8CAXjZycJMxlqXVnlyOx9bBrtyHZfBS6pKHCXO7230IcklUX2SJSe4/OVtO7qIzr/C+8ttapmzMgRPPMpeaJ0hyCm/tB8TfPAWCK467VoXCHSquKITh/H5tfCJnG8xeR+0aPTUw4MeTSnVvrzKeAy9KSg6qYz2yvhUsBzfewAPb06QFrmsERw9gN8E6+YryNqC3yYYAaa0pbWfDdDzlXdFELH9Wx7/16uwG89VL63WNbiFHgkOdqdS6KqLyjCtDA
X-GND-State: clean

In-band interrupts may be logged while the in-band stage is stalled
with hard irqs on before returning to user mode. For instance, the
core may turn hard irqs on from its RETUSER handler, with the in-band
stage stalled.

Synchronize the log on the exit path to user mode, the way we already
do on return to kernel mode.

Signed-off-by: Philippe Gerum <rpm@xenomai.org>
---
 include/linux/irq-entry-common.h | 24 +++++++++++++++++++++++-
 1 file changed, 23 insertions(+), 1 deletion(-)

diff --git a/include/linux/irq-entry-common.h b/include/linux/irq-entry-common.h
index 5e91fbc60d502..1cc43d1cde3f1 100644
--- a/include/linux/irq-entry-common.h
+++ b/include/linux/irq-entry-common.h
@@ -179,6 +179,22 @@ void arch_do_signal_or_restart(struct pt_regs *regs);
 /* Handle pending TIF work */
 unsigned long exit_to_user_mode_loop(struct pt_regs *regs, unsigned long ti_work);
 
+/*
+ * In-band interrupts may have been logged while the in-band stage was
+ * stalled with hard irqs on, play them back before leaving to user
+ * mode.
+ */
+static __always_inline void sync_inband_log(void) /* inband, hard irqs off */
+{
+#ifdef CONFIG_IRQ_PIPELINE
+	if (unlikely(stage_irqs_pending(this_inband_staged()))) {
+		hard_local_irq_enable();
+		local_irq_enable();
+		local_irq_disable_full();
+	}
+#endif
+}
+
 static __always_inline bool do_retuser(unsigned long ti_work)
 {
 #ifdef CONFIG_DOVETAIL
@@ -216,10 +232,16 @@ static __always_inline void __exit_to_user_mode_prepare(struct pt_regs *regs,
 
 	lockdep_assert_irqs_disabled();
 
+again:
+	/*
+	 * Synchronize the interrupt log before the work flags are
+	 * read, since an interrupt handler may ask for rescheduling.
+	 */
+	sync_inband_log();
+
 	/* Flush pending rcuog wakeup before the last need_resched() check */
 	tick_nohz_user_enter_prepare();
 
-again:
 	ti_work = read_thread_flags();
 	if (unlikely(ti_work & work_mask)) {
 		if (!hrtimer_rearm_deferred_user_irq(&ti_work, work_mask))

-- 
Philippe.
