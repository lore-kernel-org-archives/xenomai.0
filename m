Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797065481;
	b=TUzdJm4P/fQle57qd+ZH7hGd5oZiPMq6n1RG/e8tyX9ptPIRysWfxdg0MJNacE74OJo+
	 W0BfC6XVKp0a5LCd/WhledQczwP8N7lZS29yj7t1LhwN4aXUHzPk15sbUpoTCCHmFdruS
	 mzlur/T6NrMf2uhR1jBawK9dsBCcy8EsS7rusVh8zYPFQn1JCPzZxDbi3nv8hWZqBGRYB
	 DISIietADVmbB1G6iFjL0bIWJsbuAzoXkhFC1AQfE6Br5HFdH4GLZ2h0pGlspiECeUDBp
	 qdj7QGHS8vemXGxEBGk8YlXlS7D+nW8eoIXjsz69dxYXvIV61A4TTHIG/nSOAQVONlQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797065481;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:Content-Type;
	bh=M6WM1EeVBZxXMIFM3N/xxuQVBUkXwwTd7HwUcplh8Ww=;
	b=hmNP15te0DstfIiLUlblsHOJjjM9rsZgIuQM7yTAKVpngcjLui0C7hRm4IkXKQbdNU9d
	 uXEmRyFTeWmFUCToFPu+4bCc5F6o+bCNk0SD25VeCXYx790wJ+FjN0YCbIjVV2LxhuLCP
	 PEOKtH/wWNvfis0xdgNeMkS3IoAXsRzKiGRBDg7qUcv04qzFRpLeeWBv/oP+kGk6HiS/B
	 Yqme7bUHWuYIpXZNpy7gjD8c76ky+u/rjhxMhkg/wQAtlsE11YY5B8AYAAVzGcUR7dQso
	 w1Yz5rsFodgp5P6vpHCniCQG9ZQHl/TSvObB+Nmkb5d+1wRDVKd2lpxTDy+WdD6kbfw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=sigma-star.at;
	spf=pass smtp.mailfrom=sigma-star.at;
	dkim=pass header.d=sigma-star.at header.i=@sigma-star.at header.a=rsa-sha256 header.s=google header.b=Wt1p+D8d;
	arc=none smtp.remote-ip=209.85.221.48
Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com [209.85.221.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7C15E606A31A
	for <xenomai@lists.linux.dev>; Sat, 12 Dec 2026 08:51:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7C15E606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=sigma-star.at
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sigma-star.at
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=sigma-star.at header.i=@sigma-star.at header.a=rsa-sha256 header.s=google header.b=Wt1p+D8d
Received: by mail-wr1-f48.google.com with SMTP id ffacd0b85a97d-490d59c3edaso963373f8f.1
        for <xenomai@lists.linux.dev>; Sat, 12 Dec 2026 00:51:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=sigma-star.at; s=google; t=1797065479; x=1797670279; darn=lists.linux.dev;
        h=content-type:content-transfer-encoding:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=M6WM1EeVBZxXMIFM3N/xxuQVBUkXwwTd7HwUcplh8Ww=;
        b=Wt1p+D8de+Un0nUZMMVgbWrVHtxEnDT0VpnIKRMYJxmRNdqYGCLZyx3wZbJ7bRhP+w
         8Ct9EqnXSbquaulZI0cByalVvvGBFpWJEnSImr9YKY3BqX43OYpHrBLoKX51crdJds2E
         JjP3vwGmVdlD3UUADKRQo2ABvlGaaDnxcTep2fRQfxRRDEOpifn8zivd4zvFjo/5daZq
         9ALt4gfpGLbmzLNAI66qDj+h0hISnpXWLgkz3EtLaGFdcaemQF2IaRNYPFPsNLQFcqiF
         lFFTMOXYqgkLG51LjfGTbOm1gOV/m5if8pY+eMBrJHdRLG6jsZlVBG2Pp1+hKj/GymWn
         UboA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797065479; x=1797670279;
        h=content-type:content-transfer-encoding:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=M6WM1EeVBZxXMIFM3N/xxuQVBUkXwwTd7HwUcplh8Ww=;
        b=FqkEDfGs3dEiXFTXlvflnP8O54+9+GGIeCkp4OC/TEbjzMFSiDMEZoSH6MMHo47P08
         uY3OEJliTEatMhZSWb/ZpIH9tWiuuGohSh0YjUu8MC9iRPWDdGTyDTAHLFRqulgBFVLd
         hCFn6GTyCQcruYKS6W/mBM06eezHEMkwpw3XTE60i/yFCWJtAWfBeZPDdrWxAkPqlIj5
         EK5HidXPnvWQckY4AHucs8IQ6qcvqsQU+Tz5FJpoYGvU15iLAQBKig5A2nxE5uz1QjFm
         3G2eedDzU9rJrqbHioVr0aWPQa7ejl+2K4zKq2HqZfOUx3v8umDl/GHpdYEZxB7IC7zk
         oIHQ==
X-Gm-Message-State: AB4q+uEsUZI+r3dvPYJg7n3Lx2MPx5QCOBg5ZyfWoPCC6910vBD83UFB
	b0/lGNmqD4+QwteC4dyCBjiOU/xe2kKJ4x4qvAfmUOWThoRg1EBCe6XXo4KYlysvGGi+WWLpcxj
	nHvih
X-Gm-Gg: AZFdTZdz60FsNH1qfDC8vCTUgW96s+6u8xp1snJh2eVTznlcjyjqZP+GUjOypGnU2d2
	iyQ6ui5IcWB1KvUAdbxohz6cNPFxWgJbqRsaVduu3Vrr3GWsKiYabKSntzC/HjjkNdHt3ZZieaa
	i9QKcWf2gc1i76LYprq+ajwG3M1Lr+ipUJYBjik5KPiywLjQGyi8Rr1acs/4NfqYY+YQ8x0EiJE
	AFy5Uz5urZxLlNaK3P2u8CVDpr4RNioIDpz8rBOGt4fo8WrmSkDysfvuUetxnVwU+FW4p/+PheD
	60JBbCDtc/l0mVfJCy189qw2Bt1Z3YuzATggegPlneQQ6Gdqt9HCx68T3ZqNaGKW7gpoBGQhpT1
	v77+SUN5D+8L0Xc3zzwpZ+U2XzKrcUCMMyfgsyUo6ziCOiYg2/DUv3CutnbYXJApKCLSCg1bSad
	2fznyVR4uuJO0Xq6GbQsyVCTpFPkWrMEh9N7vly/f8jc6f9v2qve1bGtfFs3X9qtS9WbIYjjwaJ
	/Tp+3WeEse6XvBdzi/iJFZbrwjAkLjYEkdjC2JEfGuNxnMnsNg1gVidbn8V8vWdrNmYh1SwCQFy
	Dpiwa/zpmEnwE/RBTtLNTCNLzcgzHXG5O/qyiMupNQqQ7liA8xSbSwSUYOC3wj7pUW2efEZ/Cmb
	ShX2X+MmLMSAB8T5Q
X-Received: by 2002:a05:6000:4916:b0:4e1:4a7b:d489 with SMTP id ffacd0b85a97d-4e4b7c83be7mr3754057f8f.28.1797065478635;
        Sat, 12 Dec 2026 00:51:18 -0800 (PST)
Received: from somecomputer (85-127-104-29.dsl.dynamic.surfer.at. [85.127.104.29])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e3418b1e7bsm11228485f8f.10.2026.12.12.00.51.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 00:51:18 -0800 (PST)
From: Richard Weinberger <richard@sigma-star.at>
To: xenomai@lists.linux.dev, upstream@sigma-star.at
Cc: upstream+xenomai@sigma-star.at, Richard Weinberger <richard@nod.at>
Subject: Re: [RFC PATCH] dovetail: Account out-of-band time as steal time
Date: Sat, 12 Dec 2026 09:51:17 +0100
Message-ID: <IGZGWBbrR_2k23QPzLW16w@sigma-star.at>
In-Reply-To: <20261211221143.3854560-2-rw@kernel.org>
References:
 <20261211221143.3854560-1-rw@kernel.org>
 <20261211221143.3854560-2-rw@kernel.org>
X-Mailing-List: xenomai@lists.linux.dev
List-Id: <xenomai.lists.linux.dev>
List-Post: <mailto:xenomai@lists.linux.dev>
List-Help: <mailto:xenomai+help@lists.linux.dev>
List-Subscribe: <mailto:xenomai+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:xenomai+unsubscribe@lists.linux.dev>
List-Owner: <mailto:xenomai+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset="utf-8"

On Freitag, 11. Dezember 2026 23:11 'Richard Weinberger (sigma star gmbh)' =
via upstream wrote:
> From: Richard Weinberger <richard@nod.at>
>=20
> While an out-of-band thread runs on a CPU, the in-band kernel is
> frozen on that CPU. Linux's CPU statistics do not show this time as
> such, so tools like top(1) give no hint that out-of-band load is
> eating Linux's share of the CPU.
>=20
> Report the time spent out-of-band as steal time. A high out-of-band
> load then shows up in the steal field of /proc/stat and in the "st"
> column of top(1).
>=20
> Signed-off-by: Richard Weinberger <richard@nod.at>
> ---
>  include/linux/dovetail.h |  4 ++++
>  kernel/dovetail.c        |  5 +++++
>  kernel/sched/cputime.c   | 17 +++++++++++------
>  3 files changed, 20 insertions(+), 6 deletions(-)

I forgot about the tickless case. A change like this is needed too.
Otherwise idle and steal time have an overlap and top(1) reports not enough
steal time.

diff --git a/kernel/time/tick-sched.c b/kernel/time/tick-sched.c
index d1f27df1e60ef..e01292371326c 100644
=2D-- a/kernel/time/tick-sched.c
+++ b/kernel/time/tick-sched.c
@@ -753,14 +753,25 @@ static void tick_nohz_update_jiffies(ktime_t now)
=20
 static void tick_nohz_stop_idle(struct tick_sched *ts, ktime_t now)
 {
+	u64 oob, deduct;
 	ktime_t delta;
=20
 	if (WARN_ON_ONCE(!tick_sched_flag_test(ts, TS_FLAG_IDLE_ACTIVE)))
 		return;
=20
 	delta =3D ktime_sub(now, ts->idle_entrytime);
+	oob =3D oob_steal_time(smp_processor_id()) - ts->idle_oob_entry;
=20
 	write_seqcount_begin(&ts->idle_sleeptime_seq);
+
+	/* out-of-band time of earlier periods, as much as fits in this one. */
+	deduct =3D min_t(u64, ts->idle_oob_pending, ktime_to_ns(delta));
+	delta =3D ktime_sub_ns(delta, deduct);
+	ts->idle_oob_pending -=3D deduct;
+
+	/* out-of-band time of this period, to be deducted from later ones. */
+	ts->idle_oob_pending +=3D oob;
+
 	if (nr_iowait_cpu(smp_processor_id()) > 0)
 		ts->iowait_sleeptime =3D ktime_add(ts->iowait_sleeptime, delta);
 	else
@@ -777,6 +788,7 @@ static void tick_nohz_start_idle(struct tick_sched *ts)
 {
 	write_seqcount_begin(&ts->idle_sleeptime_seq);
 	ts->idle_entrytime =3D ktime_get();
+	ts->idle_oob_entry =3D oob_steal_time(smp_processor_id());
 	tick_sched_flag_set(ts, TS_FLAG_IDLE_ACTIVE);
 	write_seqcount_end(&ts->idle_sleeptime_seq);
=20
@@ -802,6 +814,8 @@ static u64 get_cpu_sleep_time_us(struct tick_sched *ts,=
 ktime_t *sleeptime,
 		if (tick_sched_flag_test(ts, TS_FLAG_IDLE_ACTIVE) && compute_delta) {
 			ktime_t delta =3D ktime_sub(now, ts->idle_entrytime);
=20
+			delta =3D ktime_sub_ns(delta, min_t(u64, ts->idle_oob_pending,
+					     ktime_to_ns(delta)));
 			idle =3D ktime_add(*sleeptime, delta);
 		} else {
 			idle =3D *sleeptime;
diff --git a/kernel/time/tick-sched.h b/kernel/time/tick-sched.h
index b4a7822f495d3..253094c218a01 100644
=2D-- a/kernel/time/tick-sched.h
+++ b/kernel/time/tick-sched.h
@@ -100,6 +100,11 @@ struct tick_sched {
=20
 	/* Clocksource changes */
 	unsigned long			check_clocks;
+
+	/* OOB time counter when idle was entered (ns) */
+	u64				idle_oob_entry;
+	/* OOB time not yet deducted from idle time (ns) */
+	u64				idle_oob_pending;
 };
=20
 extern struct tick_sched *tick_get_tick_sched(int cpu);

Thanks,
//richard

=2D-=20
=E2=80=8B=E2=80=8B=E2=80=8B=E2=80=8B=E2=80=8Bsigma star gmbh | Eduard-Bodem=
=2DGasse 6, 6020 Innsbruck, AUT UID/VAT Nr:
ATU 66964118 | FN: 374287y


