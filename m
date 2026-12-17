Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.70.183.195
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797528152;
	b=qqdYWq9QkgN4rHVbn4YW2Db3xFkCitLGyub65EGxgB237j3Ozx77VjXCz99FBTtYsheY
	 Nsrtq44AoLnJoiBBNKDxu49eqXIdiCxAdq8bNE/oAeVimxFvi1ioxnpK06P5XsUoitUAa
	 ObDFN/dVt1HPZzAUjGeOBGgBBxo3LGFINg7lPhjHyBGPZHdgMxtaLYQOWv7KfB+Gxgxz3
	 Qcg1NGavQTj148Rfxc7BAIWp40iE2KDt1x2u1FlIrCTlj1/aBI1HAZSI6EMHw3kGLkMlh
	 WMmAjHZDmrWfNMFN8WOJk4qiehA5ZKLXUE075XaV1FvXjPHYG6ef63NyPFipWvcSIPQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797528152;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Subject:User-Agent:Date:
	 Message-ID:MIME-Version:Content-Type:X-GND-Sasl:X-GND-Score:
	 X-GND-Cause:X-GND-State;
	bh=2CuQx50enHY+sXvIMz8lj/4Sa1i9ptPtH4Z+z8JoxoI=;
	b=Yu/wXNpFzg8NTTimCgIPr73qYaXIeSxL2duXLngS2fomGPpC4kZb7LsyAXmhkW0HLD02
	 vQ53Os5nQ0P5xUPnqBq9IM7lX/6uSLD9wCoOd+/K8R0qJcBdalEJfLKg/DHb2MUNxG7Z5
	 KqLjKzwIG40FK1Fo2Qv+Qs4H5fbSRAO/Ev9SdVpHbKUfkl9cJYz1XJmnkSGAh1EftxlHb
	 /ZVbAr4fcFCzyukvfcodth1hR01FVrz0LQEIzhHtx8fBs1SSfGZ5iZ2PfagMot9AB8iFN
	 Nftdu/th0kCH7AsDwHwgO3HEpvktXajVGzqMMWqVCQhS5+nNc+YbdM5CrhR+sGat9bg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=xenomai.org;
	spf=pass smtp.mailfrom=xenomai.org;
	dkim=pass header.d=xenomai.org header.i=@xenomai.org header.a=rsa-sha256 header.s=gm1 header.b="eR/BEtUP";
	arc=none smtp.remote-ip=217.70.183.195
Received: from relay3-d.mail.gandi.net (relay3-d.mail.gandi.net [217.70.183.195])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D51E3606A683
	for <xenomai@lists.linux.dev>; Thu, 17 Dec 2026 17:22:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D51E3606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=xenomai.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=xenomai.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=xenomai.org header.i=@xenomai.org header.a=rsa-sha256 header.s=gm1 header.b=eR/BEtUP
Received: by mail.gandi.net (Postfix) with ESMTPSA id EE96521FEE
	for <xenomai@lists.linux.dev>; Thu, 17 Dec 2026 17:22:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=xenomai.org; s=gm1;
	t=1797528143;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:mime-version:mime-version:content-type:content-type;
	bh=2CuQx50enHY+sXvIMz8lj/4Sa1i9ptPtH4Z+z8JoxoI=;
	b=eR/BEtUPKP5Sz7aL4yOdaZlWPxgSY8EwYFzSg0uc1dGRMQHlyj0tNFxSz7HoYAyCzrl0s/
	ojrDsbUw/9EAgPinFnQV+qkXFUV9rYlk7C8N+AQ+gt+n/96/jKVUUE3KBf5szIKTTNEbyP
	+MeJhjvwkSwXOnZ8xh9KSkGkX0mJ087toaL+v34frb4kQK8yynhtNBa+CxjPE1RGPH3hda
	kxxKzz/6POukH9bpvUGNAZYSv4sWD8kCuTjJm+sDI9IBZfwfxMP3ozKGAzNPdKh/VoSw7r
	sY8ism6R0b8ymHHATonYvHbLsT0iU3aVgYs9azeO05ZmRo8LsK71WsYOa1AWAA==
From: Philippe Gerum <rpm@xenomai.org>
To: Xenomai <xenomai@lists.linux.dev>
Subject: [PATCH] riscv: irq_pipeline: fix stranded interrupts on page fault
User-Agent: mu4e 1.12.12; emacs 30.2
Date: Thu, 17 Dec 2026 13:53:53 +0100
Message-ID: <87ik0ryg8h.fsf@xenomai.org>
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
X-GND-Cause: dmFkZTFPf0atxWYnGRcoyGNGDSULwddMzPVuTI3Pq+jBgQqPxJzenq5LyVDZtLs8KHGQOrgVQ1NzhbEs1KbAaoLrZ+Dm6qLGa+5cDg43GxwsB3xAh4OozTsVNMI05UccMIY5LntDhIOqDNf49nWAoHVhOAIMVij/7HFDWsLUi6zZvIZr05rTYYlOtG8/nQfbbGnj+DG9Qw9ILIUzgcV/uFKwOd7TSWUHeVJt1suoeZcjpeiwI156Tl8iN1TU092eU8LFXDEugz8e3zcKTvTlqz64Ig/fdnA38xNRE56oDBPG3TPaB/t/kVNErEjwTPb3aqB0B4v5HTmut9LkyZAvS/5Jd/BdZtb33PLKpF9h5ZPcYc/+/bTpgrB1zmb/OqHYnrsBGu7ohVs3d4Kr2N3mutBDlADE06UHghHnePxT0+pln4eZSh24imjBsP5SwEutOXnqIWVqLbrEc43HgPAQeCBGvmOGFr6OMd1yMsXMppcAZli9WFH/DuU0L7KuIdLcUe9Llr9Jvh415S4U2lD57hjXnW9cEWTpDGIT0nV36IRPcSrF5nk9yW0mjc5kr57wa0EVllIXgNEWDeSpE0P5SRMOFb1GP/4DmkhgmjGBuKYUqto3tyHrdkpnO+8AynCneavZFrbCN+LDhvE1ITgygdeJqliOoDEP6vxIN9nsKJOa3PX7Sw
X-GND-State: clean

do_page_fault() enables hard irqs before calling handle_page_fault(),
with the in-band stage still stalled.

Problem is that local_irq_enable_full() does not synchronize the
interrupt log, it assumes that hard irqs were off until then, so that
nothing could have been logged in the meantime.

As a result, any irq received while stalled could be stranded in the
log. To fix this, use local_irq_enable() instead, which plays back the
interrupt log when unstalling the in-band stage.

Signed-off-by: Philippe Gerum <rpm@xenomai.org>
---
 arch/riscv/mm/fault.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/arch/riscv/mm/fault.c b/arch/riscv/mm/fault.c
index c5709112c3463..42e928ec4c2bc 100644
--- a/arch/riscv/mm/fault.c
+++ b/arch/riscv/mm/fault.c
@@ -318,7 +318,7 @@ void handle_page_fault(struct pt_regs *regs, irqentry_state_t state)
 	/* Enable interrupts if they were enabled in the parent context. */
 #ifdef CONFIG_IRQ_PIPELINE
 	if (state.stage_info != IRQENTRY_INBAND_STALLED)
-		local_irq_enable_full();
+		local_irq_enable();
 #else
 	if (!regs_irqs_disabled(regs))
 		local_irq_enable();

-- 
Philippe.
