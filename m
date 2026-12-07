Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.216.42
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796650151;
	b=nDeUItDmhz8C1uzJePMl+ayLw6L+q5NoztawQHcyaytq18WXbHKQmwIlW4SZ5h9/m8hs
	 0YgMPqkjRiwcExkqrCGB4o5H75KO1lKF+hEsVP5hZi+vcPvKgO7KAV29mgukVLMzr+urf
	 IQ2+9gW5igjLjK/IGQC93VssjyN45MPIx0nm5avg6wrTFkfEi4oodwpR3syohvHV/oVDq
	 LyqMnaPWP2ZSJahCY34kPrVaax2awct+WQKzXnClhTLNlhh2rKFhLOk3vpiTc75NbuZRi
	 4eqklDZi7tMJgNK6Qov+BmI9asFRLC2I493F8i50XDxWUEnJ/t2uS3z82HaD4VRVe4Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796650151;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Content-Type;
	bh=rxrlv0fPQpifde0UuBoQur0PmUzohVgVYJX3f5/j2AQ=;
	b=QD9cZ1+2qrpi/PffdvVm6I+wXJNVOuWXvkLO+WAGNWo80SjFgDBi/oj8J/hqNy56MBsh
	 xCflbOOZ2T3OKcCqXXCEPk1DMWKIoodFqDsOI/HGZFha7xGRL4ervG/ysnqK9gw9Uesyu
	 p/LABy5/3GftSZ21eZgkQ1zNSqhu2ixCTmUeldgJ+24HU45MbIqOj3T6mwEFA5juzwKPZ
	 4DWEKGbIJXK9mpDnCkdYokHgnWc5F29t8/ox/lXAbJuZVCteGL8VfZeA0aH7NQr0iHgcL
	 FB0TfcR7S9gwy3fzFxY2l7Evs9j+ltbUtUiwg9FyNjq4Mbr6Xt9Q24Bhd5e2yTUnwCA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lmi3d.com;
	spf=pass smtp.mailfrom=lmitechnologies.com;
	dkim=pass header.d=lmi3d.com header.i=@lmi3d.com header.a=rsa-sha256 header.s=google header.b=eMXIRFeP;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.216.42
Received: from mail-pj1-f42.google.com (mail-pj1-f42.google.com [209.85.216.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ABEE9606A31D
	for <xenomai@lists.linux.dev>; Mon,  7 Dec 2026 13:29:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ABEE9606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lmi3d.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lmitechnologies.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lmi3d.com header.i=@lmi3d.com header.a=rsa-sha256 header.s=google header.b=eMXIRFeP
Received: by mail-pj1-f42.google.com with SMTP id 98e67ed59e1d1-3b41e5a1719so1504197a91.3
        for <xenomai@lists.linux.dev>; Mon, 07 Dec 2026 05:29:10 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796650149; cv=none;
        d=google.com; s=arc-20260327;
        b=N6zsE1Mh4yD81TBK7tG3mmRHyfa9titSDylgcqvyG1SUa7CCLVk09Y/ePDR81fi8rG
         Kim2GKBTomkCkuJXnaFPcPWC1A7+l1nAcP6VpAOrGYWs9Bvxu42kJYxiBP8tl2Cko6GH
         GDUYz2gaXWPO+RNtgWaYMGrLls4YdxPW8LLkB3yi6VPceokMc2u3cJjLqYOg1qk+Kl/y
         uENacR7q4UW7WM7GvPFKvTrvcXvs1Di3vmaVaGMTOUm7wojOwz4NxVgPIh+roFd4dv5z
         9/y2epTWT9AnqDSXB7dypXdamnk08WBymoSMB2NT2l6Vu9nD0gLimjYzdeC8dzDeVBC7
         Ds7Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=rxrlv0fPQpifde0UuBoQur0PmUzohVgVYJX3f5/j2AQ=;
        fh=O15oOK5VJ7+HnQyR0P4j8h8E3vdYlzLasLiICAHXHME=;
        b=mHmrKPYknQ//gYCL+FHTGMLEku0dVxHjdbRhKeMcZLDctPbIyxo2X8pT4nkVp5r4sS
         NZvVqXoCCchaJfM9/u/6NM8cRnUBGEmglhdlHhKTd+3HEAJVXQMJWqCHlwcgAqalIEFq
         zoTSSgqS6G3wbKX/uXCM9kqpMHYz7WR2MV+/z3ibtbbXCMkdsvoLVvan2Z4hNFTfOcRn
         ovzVIaiyy3XXAbmE3vnBfh7InaCLZcvuNxyNYYS/Z3QLbstEzAury6AMHlMTPSzKIix3
         ArRPzAHHMX2EOs1C7fuuxVfRQQTQoKc+PnbxE+HoFyQs6YlZ2+XZJHxbSd+OIelTQ8sx
         rJQA==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=lmi3d.com; s=google; t=1796650149; x=1797254949; darn=lists.linux.dev;
        h=content-type:to:subject:message-id:date:from:mime-version:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=rxrlv0fPQpifde0UuBoQur0PmUzohVgVYJX3f5/j2AQ=;
        b=eMXIRFePdoFs+xJ8JacI80oPnua7pKKhObl1dv/MeYJKvLAMEZ2e2YEcSkfSVfExJf
         tu4lKhYtqrsKQZjvmcEuX/ByW6gLG7kuqsqnT8Cy76lcoYzi6MbtWhHbsbLuiPc8SedU
         Ib6N+uBjwAH/sRxwxEf6xwEGL1/ix1qgIv68s=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796650149; x=1797254949;
        h=content-type:to:subject:message-id:date:from:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rxrlv0fPQpifde0UuBoQur0PmUzohVgVYJX3f5/j2AQ=;
        b=mvGT7RPEuo0X87PWBcHriwseIacZCOFQOJlPdsKEj9LZlF99lGO+OHMYxqHlYlpaqY
         blKYUayMpzU77OyRliJykKEeTy5gOGlcZ3x+RaniEstk0SOlSJv8t22vtNeCCsJKckOT
         JBH5+TQfwv5ijitokJRrUf+F96Cvbz25YsT6iFUYoN0gNNPiqZ/KF/rQ4iB/HLnmvM7H
         KA9aCl0SPqh5a6Vd7uyd7Vis4CmRsvBPMeh34Mkg1chCMrnTwWLvRumqXdIWHmpnLObZ
         vBkta1ADuAV0l/+fvDUoEKwifwMGf+M5yMjgeQc/rvvNeM3crOe2KAra8CyVzZ9KW9HL
         y2Lw==
X-Gm-Message-State: AB4q+uErrEPy2hgAFhlTcyWMJyt+ozN8uyW34UFYTIRgtbfY5Xefpgj9
	AqORtUD9W7vw11cVGqgl8jjF7maaHtc0nvBhf3N0Vp61x9xlMhwsBQVtFjSO8zTSxdSoV925vlg
	OZOgTc7q/KcQPBpoGcqIeD+v2rNhXAOYGvTUNmQWGeRzRlN0LPDkAdXc0f1p2/Aln2/nZELuT3M
	nf4OuvTm4t7DikFgUCPr25nDgy7kEW6bkLGY33fWqtY18TD+RsO7Euj/pzx/DjFXCpd/IPmSByv
	UGoBwN2Co8KNpbA6sFzmhGlb6y1eFr0BzpYteLlkpBlIIPOdw==
X-Gm-Gg: AZFdTZd2yGqgcEk97PoJ60XHsR2KJDOngGSXqxtK0bMAdOzKeX+ohxQxivY2hDFV/JY
	hF+bCDlcl1BkW4gT0vLoAqQyB2OT8O4ChRrbVczPLolRV/TjW4GDuPYDbC1RJwnlS4E7g9g6C13
	ayAhJRLLPnYWTE1p5GONuH4b3bQf47tu1YKn2X4N9a7u1M9fy7R6cDdYfguyVJsPjezRJr2phSD
	C86P+IvqVoqzOWpOWYUgV4YocgrJ9AiIV6yTz8L2+Y+j8GbDVi7rXAp7+NkPNSiqUgrxAMluTyH
	eWtc+L5f0r/TKVvFOn1GDWz+saT0TCkOArxGxFLYquPOqGkApjoAD5Iks0qpkYxHkAEFCbb78f5
	bIiKB+e09hbSE4wBG0duKuzk71GB50CFCcCOgMPVyRleTCOMnyj+L6CqPi0o+52QPUdrVRt1XXh
	otd+cpjGF+PjiyJ5SEVpV3jZn1ohacvQUUoOJ7Fu/2qxxtyoGVRJoFp83ZrcMJ1VoMKMkWjX1l8
	lttb8GffxL/Mmea3jciM0FcTkybdQD0cQ==
X-Received: by 2002:a17:90a:d607:b0:3b4:7cf:5e5b with SMTP id
 98e67ed59e1d1-3b5e0652b3emr7785685a91.31.1796650149299; Mon, 07 Dec 2026
 05:29:09 -0800 (PST)
X-Mailing-List: xenomai@lists.linux.dev
List-Id: <xenomai.lists.linux.dev>
List-Post: <mailto:xenomai@lists.linux.dev>
List-Help: <mailto:xenomai+help@lists.linux.dev>
List-Subscribe: <mailto:xenomai+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:xenomai+unsubscribe@lists.linux.dev>
List-Owner: <mailto:xenomai+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
From: Gerte Hoogewerf <ghoogewerf@lmi3d.com>
Date: Mon, 7 Dec 2026 14:28:57 +0100
X-Gm-Features: Aa3M54oxVjoOjH_EG1SQkN1Zl4BiJzG-qA_Sno3xCLzQhJvjtF-iSKQJtnAATos
Message-ID: <CAKndYJH_7sxwDj9ohgGmrZwx12=imUUP+7j7GWxmOe+z65k86w@mail.gmail.com>
Subject: vDSO: two bugs keep user-MMIO clocksources unused (ARM32, CS_RAW)
To: Xenomai <xenomai@lists.linux.dev>
Content-Type: text/plain; charset="UTF-8"

Hey Xenomai team

While trying to make clock_gettime() syscall-free on Zynq-7000
(Cortex-A9, no arch timer, ARM global timer as user-MMIO clocksource),
I found two small problems:

1. arm_vdso_hres_capable() only checks CONFIG_ARM_ARCH_TIMER, so on
   configs where nothing selects it, do_hres() bails out and the
   user-MMIO path is compiled out. Every clock read is a syscall.
   Present in all Dovetail branches from v5.10 to v7.3.

2. update_vsyscall() passes &vdata[CS_RAW], but vdata is now a single
   struct vdso_time_data, so CS_RAW never gets its clocksource info and
   CLOCK_MONOTONIC_RAW always falls back to the syscall.
   Present in v6.18.y and all 7.x.

With both fixed, clock_gettime() on Zynq-7000 goes from ~380 ns
(syscall) to ~200 ns, for MONOTONIC, REALTIME and MONOTONIC_RAW. vDSO
readings stayed between syscall readings taken just before and after
them, on both CPUs.

Diff against v7.3-dovetail-rebase (9125525d67a9):

diff --git a/arch/arm/include/asm/vdso/gettimeofday.h
b/arch/arm/include/asm/vdso/gettimeofday.h
index f1b3d4576137..1530c26913b2 100644
--- a/arch/arm/include/asm/vdso/gettimeofday.h
+++ b/arch/arm/include/asm/vdso/gettimeofday.h
@@ -162,7 +162,12 @@ static __always_inline long clock_close_device(int _fd)

 static inline bool arm_vdso_hres_capable(void)
 {
-       return IS_ENABLED(CONFIG_ARM_ARCH_TIMER);
+       /*
+        * Dovetail: user-mappable MMIO clocksources (e.g. the Cortex-A9
+        * global timer) can be read from the vDSO without an arch timer.
+        */
+       return IS_ENABLED(CONFIG_ARM_ARCH_TIMER) ||
+               IS_ENABLED(CONFIG_GENERIC_VDSO_CLOCKSOURCE);
 }
 #define __arch_vdso_hres_capable arm_vdso_hres_capable

diff --git a/kernel/time/vsyscall.c b/kernel/time/vsyscall.c
index 6a117e7b53e0..d876dfb294b9 100644
--- a/kernel/time/vsyscall.c
+++ b/kernel/time/vsyscall.c
@@ -74,11 +74,9 @@ static inline void update_vdso_time_data(struct
vdso_time_data *vdata, struct ti
        vdso_ts->nsec   = tk->tkr_mono.xtime_nsec;
 }

-static void update_generic_mmio(struct vdso_time_data *vdata,
-                               struct clocksource *cs)
+static void update_generic_mmio(struct vdso_clock *vc, struct clocksource *cs)
 {
 #ifdef CONFIG_GENERIC_VDSO_CLOCKSOURCE
-       struct vdso_clock *vc = vdata->clock_data;
        u16 seq;

        if (cs->vdso_type == (vc->cs_type_seq >> 16))
@@ -110,8 +108,8 @@ void update_vsyscall(struct timekeeper *tk)
        /* copy vsyscall data */
        vdso_write_begin(vdata);

-       update_generic_mmio(&vdata[CS_HRES_COARSE], tk->tkr_mono.clock);
-       update_generic_mmio(&vdata[CS_RAW], tk->tkr_raw.clock);
+       update_generic_mmio(&vc[CS_HRES_COARSE], tk->tkr_mono.clock);
+       update_generic_mmio(&vc[CS_RAW], tk->tkr_raw.clock);

        clock_mode = tk->tkr_mono.clock->vdso_clock_mode;
        vc[CS_HRES_COARSE].clock_mode   = clock_mode;

Apology for some LLM text here. Perhaps this is useful.

Thanks,
Gerte

-- 


This
email and any attachment(s) it may contain is confidential and is 
intended
solely for the use of the individual(s) to whom it is addressed. 
If you are not
the intended recipient of this email, you must not take 
action based on the
contents, nor distribute, nor expose any part of the 
content(s) to entities or
person(s) beyond the original distribution list. 
Please contact the sender and
delete the email if you have received it in 
error. Thank you.
