Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796031859;
	b=NkVgNb7LkSc71jdSZEKRWTR3/747VlmnWHPSqM/1j61Bk8OIPcxprzh1i1QgtvKX+tNR
	 5tUBqzxpXewgJudcJtQIKR1gJFBOkp744Yu4O2gXJUajPxrI/BQ8+DqvXCtxFlZIpLtKY
	 Iy5ZMYONqoILd/A/uSy1uaJHUm6aYA3Rq8tlMpUptlqdk6DWa6U0sH9VlF5szpVKqL8BD
	 5Ld3ZvYomVjZz2XYvbIN5vTLp+b09ZQEmRqLsQDSYy2nv0o48dqIH7CcANKD0qmT9v7Fr
	 c3CPfryQE8LRuzKbXyGyiu/EZV325ZKBR0AGHnKtuRIc5YfQiUAL/2FuFHmh7/3GmJA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796031859;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=J8Q8SKe5hilKWaGtY28YzC7S4WJgHJDnQHh2YcqrDyI=;
	b=rsvRlxI5E2nBqTaSZP7FCXpunXriUPK9wmY4htqgroIpi/Ij862JGWnNJUrt0o/ZqznO
	 SSlOMenqfefSakjpcCFFXpnp2CzcQUyurqALMn/P8TaLLGY4p3EwTe54hQBdMJFNPon9Q
	 QD/9GJ29G1P+iAVJJrXCno2K7S07gIsW3sdIYqUBStt69oTBsMGHzNTBJXM23xnGWon4+
	 3ITFk6LckHM4i/1GcyfZOZfKhzUZ49YhJ5FU+4z5nV6V7EAJvSpwa9vOjAAKRQqPiO4sC
	 iGfuIeAZKkYpHAS2LFATn7IsVyyOGj2uLzvXs0DI/ZCSb8wRaEYT9LiP/PMGLi/WWdg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=googlemail.com;
	spf=pass smtp.mailfrom=googlemail.com;
	dkim=pass header.d=googlemail.com header.i=@googlemail.com header.a=rsa-sha256 header.s=20260707 header.b=ci8uggF6;
	arc=none smtp.remote-ip=209.85.218.50
Received: from mail-ej1-f50.google.com (mail-ej1-f50.google.com [209.85.218.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D274F606A320
	for <xenomai@lists.linux.dev>; Mon, 30 Nov 2026 09:44:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D274F606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=googlemail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=googlemail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=googlemail.com header.i=@googlemail.com header.a=rsa-sha256 header.s=20260707 header.b=ci8uggF6
Received: by mail-ej1-f50.google.com with SMTP id a640c23a62f3a-c4cac7a7d3cso1512162066b.3
        for <xenomai@lists.linux.dev>; Mon, 30 Nov 2026 01:44:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=googlemail.com; s=20260707; t=1796031857; x=1796636657; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=J8Q8SKe5hilKWaGtY28YzC7S4WJgHJDnQHh2YcqrDyI=;
        b=ci8uggF6xxKjnELAbSj/7dcpIOYRq+LVPHa4yNgNpJFu1qThh3A4agm7MwUVa4KKa5
         JgLjyMMj9VUyuOcT/FZZedVz22afB0+sgY1zJx4V2On+5sA6aOsXgvX6+KCjsLaFJ9pJ
         mBOgz78cWf9nDr2tbtlguKjTmpV/8o3IJ00qUR2OZleJT4IT+G4ujNvFYn2XyznxcBuK
         u3y7DTo59RajZobW0zoxVfL5B3DcXlN5vJCXv0V+ris+SI5RbU0pz01HDqNHX4yLi3XV
         r+0Pkp097UK9s9k3yxFi5nGcUXq0RX/NlwqxMC5xa7Wj0kOhLrrfEreIIELi0B/qgC86
         52eg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796031857; x=1796636657;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=J8Q8SKe5hilKWaGtY28YzC7S4WJgHJDnQHh2YcqrDyI=;
        b=e+k9reo2I7/PXoEyssvj1vb+Q7/2BEtpUDDj72ZowzTap5H/c3XzsWY5WaKawsPs58
         hvoh5B5uqau4/MJMZtvbjp5v9YVeNQ0wYwEYu8vj1BKN4MHkNxQ0295xplOyeVildFVb
         CDw4TF5Y20CbBSMtOgTOddUbQP0qy41PTn4Uu0KQco6pf1aeETntCBn68RLJbym+08HA
         7/KYpV6m1Zniuz9kMf+MNk+EywXixCuDv1tlZaUlloBDUM8M5tU2NkOBi1cfkG1LnMH0
         6baE4qb589nMccS6GVwKe3rL8qYZmZIF5ILYJIl1ts6sNKZdJbawOjEk3iaL1yFqhuZx
         v3Dw==
X-Gm-Message-State: APuU4Z8Ya+vZNTrDI8xc79GjoM0eT/a+hD85M5An6CeV1wR6zrpJEi4a
	9+CweijbGMr0InBfx8B57IBPcZwgeWsRvLF3YL2frdQFhfPctuaUYd41i4FmpA==
X-Gm-Gg: AZFdTZeul9lY9BIU0ZTaObTyY/s85Xtl84hoAe86IUG4UX13lYtjQaeCvMFkoKM2vE4
	WvIAw7eAWfNoLnnBrG2DDyagH7hBNDQZ9j6o/2LzGcRZx1Mei3TeCcAcO1S50v6p63B4vr2zwzR
	xvXKaZ8v0L7CKmJdvRR3QFoFZYvlPagHO1IP3RoKeot7D84mt5qsSM7hPbHDiEJ/2jOmWqxtHEL
	xcBEq2Z+dKhXR8wCjKdRuYL2cYjbEjfFVvcpGhCbP/iSI3GiXX31COLNwrF3EabeFIeD20TK+RC
	W6gRZfcLsLlJzmtWpzYN0VcEiWD7x7KdERDQQuZLo2OQeVAfja8tbXxR+ZEKsQrGm0k9CeXUu4x
	610i2yKWIGSJTGnh3am1ejhKbMWW/wcp5ifmHCG2ykHX9aVoWSv4TB5UIT6rFhNAtONKxhcLBcH
	vmcFV5V04Wid4Z5GhCJQTDKw3i6BPZ+KpsFOUkLgcHWon8BCdtHTpAGmfArYDQ/KEHYCzVcAsiQ
	QxSqgNnJgOj22jRvTFIKXkkG3SyK+5YHNFa57+E6J/f+UmvkbjbftngELGuiWYBg0FAcwX70OEV
	DhmbqC2AHjgxtFftxCussibsuoVChdvdPCTGRlcRiIDBJLLqgBv1ZIcg4YllZ4AqB12ZZr39m3g
	PkBmyPWbu
X-Received: by 2002:a17:907:ea90:b0:c50:5e90:5ea7 with SMTP id a640c23a62f3a-c513ac9dac3mr2556320566b.49.1796031857014;
        Mon, 30 Nov 2026 01:44:17 -0800 (PST)
Received: from development2.visionsystems.local (mail.visionsystems.de. [213.209.99.202])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513acfe25asm1137439566b.11.2026.11.30.01.44.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 01:44:16 -0800 (PST)
From: Yegor Yefremov <yegorslists@googlemail.com>
To: xenomai@lists.linux.dev
Cc: Jan Kiszka <jan.kiszka@siemens.com>,
	Florian Bezdeka <florian.bezdeka@siemens.com>,
	Yegor Yefremov <yegorslists@googlemail.com>
Subject: [PATCH v3 4/5] testsuite/clocktest: Read the reference clock with time64 without __TIMESIZE
Date: Mon, 30 Nov 2026 10:44:11 +0100
Message-Id: <20261130094412.1802041-5-yegorslists@googlemail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261130094412.1802041-1-yegorslists@googlemail.com>
References: <20261130094412.1802041-1-yegorslists@googlemail.com>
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

On 32-bit uClibc-ng and musl with 64-bit time_t, the __TIMESIZE check
fails, so the reference clock is read with SYS_clock_gettime into a
64-bit struct timespec, which the kernel fills in with the old 32-bit
layout.

Use XN_TIME64_ON_32BIT to pick SYS_clock_gettime64 instead.

Fixes: 1e63f3ea4f0a ("y2038: testsuite/clocktest: Fix reading of reference clock")
Assisted-by: Claude:claude-opus-5-5
Signed-off-by: Yegor Yefremov <yegorslists@googlemail.com>
---
 testsuite/clocktest/clocktest.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/testsuite/clocktest/clocktest.c b/testsuite/clocktest/clocktest.c
index 283d33ccd..92adf4292 100644
--- a/testsuite/clocktest/clocktest.c
+++ b/testsuite/clocktest/clocktest.c
@@ -86,7 +86,7 @@ static inline uint64_t read_reference_clock(void)
 	 * Make sure we do not pick the vsyscall variant. It won't
 	 * switch us into secondary mode and can easily deadlock.
 	 */
-#if __USE_TIME_BITS64 && __TIMESIZE == 32
+#ifdef XN_TIME64_ON_32BIT
 	syscall(SYS_clock_gettime64, CLOCK_REALTIME, &ts);
 #else
 	syscall(SYS_clock_gettime, CLOCK_REALTIME, &ts);
-- 
2.34.1

