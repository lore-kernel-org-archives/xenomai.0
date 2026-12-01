Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796134337;
	b=zINgB9wlwGWg/lT4XEj/1EcaIEpCiEX3X6kJaMYj2f0eyXFY4P/jG0kVlGiF4t81t8Yt
	 t3n9WPoRU8NQj1eohfxsd/c7GD0Yg2HniYFFZIe/0rVh0yV44zLVddAIiXvnEDFBQJ2U6
	 XKmr8ZvqpHDyqkjD9p1moPaax1ckMXuhLRHN+HUy/7XWi3eCdXNvUMI/PZQOuJMX5PA+9
	 AMXeyDr9bVyy3u6tGnrJ6XWlMZGRThm5AXro3mWFmujJNdAat8e0+IYAC87QkTftdToh3
	 xGEnrWYslmBn4XzijJfegfrj2+ziQefoKucj5h6iA7F+WonDN8993pX187hU0tM2bbA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796134337;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=AeAtSSG/ApteuQr3e0vcgq4qH4vAbgLc4fYg1Ap2kDw=;
	b=bT9k2E3/PQm6tBeQRwvBVV7LvozHJgbMdIvfplv+4L9tYIz4B42f+Z1ReHkaj2/S9iFl
	 bSEYoAx8rq8hoHYBKjAk3/RqqbhEsAjyzrECikIF0yPQy0kUixLOr7eY2Kd48Cjz7DFrS
	 a4f49jWyLRabNMhOeXRDC8VJ9zAsFZ7u4gbmHLs6kTLFy+4BJvs7rqVI7P57r0/4NpvD9
	 ZW+gM2qeLGEuKcqsXZp4NbIBMPptudBzNPyZS6zIqgsxm3lrAMOvzhX2I7ABR03a2zDW8
	 i0lgLVb+ghVI7v3qCvJmEGAwEotYVJmUDL9ePsmVoeS2+Nuc7i2QqXcXnax7qKV/1Qg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZrlWAL8X;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 32915606A322
	for <xenomai@lists.linux.dev>; Tue,  1 Dec 2026 14:12:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZrlWAL8X
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3E5CB1F000C1;
	Tue,  1 Dec 2026 14:12:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796134336;
	bh=AeAtSSG/ApteuQr3e0vcgq4qH4vAbgLc4fYg1Ap2kDw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ZrlWAL8XYdKOpWi5K7iCG1a6RIdiRjulvnWR3hR1faAwajiKUiY9/PXjpKqvtr5t3
	 BfXIjWpW/Fb5pxC4jSKHRMJbaDRdMxBTBCY3fXsBXe+ErBVhqaMgZuzV5FMRk7NHy8
	 QJ+d3FT3SNFjWYClTvAeHnhlD3Ylym58CxuFgvoY8vC72dkb1HlQNWUkG0yKpyRESw
	 ySUnMHkkXL/flKsR/7qmnvUayvGNRDKLooL8DiOMq7aAExL3BkT/xte7ESv7E7DlaD
	 CfRDFgwB6cpvQUczfmohWdLb/iVfwdmeGT7EugpRdnkPAdzvXLkCRuu0JY+eUgM8Uo
	 hCjQmnUw42f8Q==
From: "Richard Weinberger (sigma star gmbh)" <rw@kernel.org>
To: xenomai@lists.linux.dev
Cc: upstream+xenomai@sigma-star.at,
	Richard Weinberger <richard@nod.at>
Subject: [PATCH 1/5] cobalt/trace: add cobalt_sched_throttle tracepoint
Date: Tue,  1 Dec 2026 15:12:03 +0100
Message-ID: <20261201141207.2876277-2-rw@kernel.org>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261201141207.2876277-1-rw@kernel.org>
References: <20261201141207.2876277-1-rw@kernel.org>
X-Mailing-List: xenomai@lists.linux.dev
List-Id: <xenomai.lists.linux.dev>
List-Post: <mailto:xenomai@lists.linux.dev>
List-Help: <mailto:xenomai+help@lists.linux.dev>
List-Subscribe: <mailto:xenomai+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:xenomai+unsubscribe@lists.linux.dev>
List-Owner: <mailto:xenomai+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

From: Richard Weinberger <richard@nod.at>

Add a tracepoint for RT throttling, to be emitted when a CPU gets
throttled and when the throttle is lifted.

Signed-off-by: Richard Weinberger <richard@nod.at>
---
 kernel/cobalt/trace/cobalt-core.h | 17 +++++++++++++++++
 1 file changed, 17 insertions(+)

diff --git a/kernel/cobalt/trace/cobalt-core.h b/kernel/cobalt/trace/cobalt-core.h
index f534121cb..4cd72d5ee 100644
--- a/kernel/cobalt/trace/cobalt-core.h
+++ b/kernel/cobalt/trace/cobalt-core.h
@@ -197,6 +197,23 @@ TRACE_EVENT(cobalt_schedule_remote,
 	TP_printk("status=0x%lx", __entry->status)
 );
 
+TRACE_EVENT(cobalt_sched_throttle,
+	TP_PROTO(int cpu, bool throttled),
+	TP_ARGS(cpu, throttled),
+
+	TP_STRUCT__entry(
+		__field(int, cpu)
+		__field(bool, throttled)
+	),
+
+	TP_fast_assign(
+		__entry->cpu = cpu;
+		__entry->throttled = throttled;
+	),
+
+	TP_printk("cpu=%d throttled=%d", __entry->cpu, __entry->throttled)
+);
+
 TRACE_EVENT(cobalt_switch_context,
 	TP_PROTO(struct xnthread *prev, struct xnthread *next),
 	TP_ARGS(prev, next),
-- 
2.56.1

