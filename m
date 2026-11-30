Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796031857;
	b=h/7QbOCNgW70lUTFEYi5xwCueOQf4Sl8BObyx9g+MDSK715RKiPrs1Pp27mogU/43HvS
	 yNSK/mdYT2SshxftNvqLxz92syC2QBBGOvKuJfql13mXqS/u+tcZ4ReXnDogAJB+Nf9Lk
	 6p6znsI3av+ojeA1hkbyQAyCOcq4LMB6UsYv2u6aI+L0HCHP8QTWrYNgoi6rpD/OpU4aK
	 VtkCbw3bNUWZ0XRZMyXdyBgyS0f+VH8nrsNypUKH+Z9tAuRZ5I2ddVQmRvTM0htJ3A95Y
	 e/M64tF9FMbdci8YINJO0jOP/3erXs1MHqPsVPDx9GK1nusYzgGlx1PFsTEkVFLCCIg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796031857;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=2yX5hmA7aBjbXAfY2UXz9SZtljDVxLPmBmlLrwtOa6A=;
	b=lzvbe4RG98qOXvZC7rQu2OjWSQ35zq1vV6fwe2xOzUq8JQwrPgAWiTDETa5hFjQIbpN1
	 L+KqWbjpAC5D8r4Fo3zU1Pk+WnTLtETFCKGViNbzXFeqMP4wDf/UNdyUTD4/vCZigWMTU
	 lZumlL1Gov+4YzgZSXkLtBtoc2Uxgvf5q+KD/Clxw1927c8Ps7y7HZJ2u9Eo62jsJCKZA
	 NomXhvI9Xl+WUB+tuU8zX7Gx7KgbCdBhZSdJrjrnFgFh8ZL9yWH24FzYvKN7NECnPgWJY
	 /sQZv0s8trlEMN6SBT9sHhb5KVXgwF9oCXuCUmD4HLn6NN0B1VBQrulONwibrQbgXmw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=googlemail.com;
	spf=pass smtp.mailfrom=googlemail.com;
	dkim=pass header.d=googlemail.com header.i=@googlemail.com header.a=rsa-sha256 header.s=20260707 header.b=mCX8ctWA;
	arc=none smtp.remote-ip=209.85.218.49
Received: from mail-ej1-f49.google.com (mail-ej1-f49.google.com [209.85.218.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B2AE4606A32C
	for <xenomai@lists.linux.dev>; Mon, 30 Nov 2026 09:44:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B2AE4606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=googlemail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=googlemail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=googlemail.com header.i=@googlemail.com header.a=rsa-sha256 header.s=20260707 header.b=mCX8ctWA
Received: by mail-ej1-f49.google.com with SMTP id a640c23a62f3a-c4d2b741ed9so1641627566b.2
        for <xenomai@lists.linux.dev>; Mon, 30 Nov 2026 01:44:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=googlemail.com; s=20260707; t=1796031855; x=1796636655; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2yX5hmA7aBjbXAfY2UXz9SZtljDVxLPmBmlLrwtOa6A=;
        b=mCX8ctWA9ho291BW33lgS4JJNe2NKIS79Uhynb1m4lZ/wM0r/hDYFumIPeGlRiRpXv
         aEbZM7yqPWo4uCN2yqCBl8vM5aKsFprfUgQrC/q6Oueq/lOQWAEnm71wUf3dkfialqGF
         CuSOb7jAQdBr0XXFUHQze7GMW+cx4m9fdBegIwTfX1/iKVVHRZ2v46d/yFcxGU3nfv0N
         RLsYiQYk5EWLjwx5Up2krLYBUKShplhGLfQvc9QwMFb5MvJj4DodFoNPWpJ0QXy+DWiD
         /DjRxfMf8t3ovlNP6fSCuQonCckyvjR3FJTYRVu8y5I45fJ+fYxyoknMGCp5QgfGDKZb
         AhGg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796031855; x=1796636655;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=2yX5hmA7aBjbXAfY2UXz9SZtljDVxLPmBmlLrwtOa6A=;
        b=pi8udHt6voh6rSTDZ7B04jmqYC9q0W6kDUSUJ6qVqebCyKNEppvRBWLD3dpYbXIVg4
         FBkXf2rJWKy6J1HvXQ4ObfDQPnTgaSQs68ggxcBs+SVo5uzTnkmCKqC+cDjWtm3IQwr0
         DW28MV6fxNP/99RpOJ9k+MzxkrwxKOShJzBVeiwf8ViVnOzus0tPcztsn2Lw1Hy2V73p
         DIiaNvj/OzGm/mYr9hOzcQXiFTBOrScszEh1b1iKmzb/8HoXYYN/hpvYwceXhXsJes3I
         Ry6oUJXSKuPu1hgqOJlR1d0R8C7SRNamBTDp4bPf0JzPfagXZiGr6/AUAzJ6L3JUjsby
         pSVg==
X-Gm-Message-State: APuU4Z9xmVjKY2QJOcz2GRlo7BwHo7+GG8KjtDD985e96pHr9VIv3VRO
	njMCl+EkgZ0Ke2kU5QY+6PCe37cQ48BzwdNfGGfykQTuk/BQMZe2Nh50T2j9HQ==
X-Gm-Gg: AZFdTZfHC4M94KiKafK99jIO4jLr3Q7nq6pbrBNzpr3wDX69azBK3EmbKPgefmCtW/m
	zIWwRxB3QDoX9jU3keRcKzKdgAL4Qex4/JQ8r9qcgjaDYOYv1h73DhTvDQXyMArBaxGWfsfTEn/
	1dnaq7wReNUErqnHlxoyOHww0NiXnKoHTTzZCOLuhcH5dafjUbERrYjkZza5KoQ4WxvieR+5iCF
	Lx6yiDeC1bT4YFSDz6l/KkXDhfNfQpgCpGnfyeHWP8r4AjpHJ4kVzhbw0b36vXl4W49uuUp2LZC
	wMH7a4uAbJpP8ao6wf7yIwU/eK7jkpBA36zxiK/qdCQrQOBsRPlBE0fWIInYOcSAmiC7eMuYqR6
	hGUIwpjq6acj9t9Rmow3V2BGTFi4/bA5cb/y5EsDk9KFIxrr0Hfaa/XOUkRF/xMMtXTcuA3TZX9
	H0XV4AvKAPweTIyVBPPJ0TBr9WuAS1c1QDLocq/PoaTY3bfW2rPp1hZfQB3E3rrkBXLzu+XIQHj
	EPsgg6u9nKv1ohRvhMg8z6ZQA7zdcporHp6aS8W/IcE6NYrFMJZdGt6l6xqZSV34yMRLPoGYS0Z
	B3XlHiH/USOXJfqF2mN7DTc1RdeGcZyhl4UPUD0/mYDz/5nts3eKVcxltVXKloGGkDfVBS8KmVu
	6quXcCURe
X-Received: by 2002:a17:907:9283:b0:c51:b3bf:14da with SMTP id a640c23a62f3a-c51b3bf1f93mr1253068666b.39.1796031855014;
        Mon, 30 Nov 2026 01:44:15 -0800 (PST)
Received: from development2.visionsystems.local (mail.visionsystems.de. [213.209.99.202])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513acfe25asm1137439566b.11.2026.11.30.01.44.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 01:44:14 -0800 (PST)
From: Yegor Yefremov <yegorslists@googlemail.com>
To: xenomai@lists.linux.dev
Cc: Jan Kiszka <jan.kiszka@siemens.com>,
	Florian Bezdeka <florian.bezdeka@siemens.com>,
	Yegor Yefremov <yegorslists@googlemail.com>
Subject: [PATCH v3 2/5] lib/cobalt: Select the time64 vDSO call without __TIMESIZE
Date: Mon, 30 Nov 2026 10:44:09 +0100
Message-Id: <20261130094412.1802041-3-yegorslists@googlemail.com>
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

The clock_gettime() vcall is chosen by checking for __TIMESIZE == 32,
which only glibc defines. uClibc-ng built with time64 support
(__UCLIBC_USE_TIME64__, as e.g. Buildroot builds it) and musl >= 1.2
define __USE_TIME_BITS64 and use a 64-bit time_t on 32-bit targets, but
have no __TIMESIZE. libcobalt then picks __vdso_clock_gettime, which
fills in a 32-bit struct timespec: the seconds and nanoseconds both end
up in the 64-bit tv_sec of the caller, and tv_nsec is left untouched.

Add XN_TIME64_ON_32BIT for the places that have to pick the time64
variant of a kernel interface, falling back to the size of long if
__TIMESIZE is not defined, and use it for the vDSO selection. Nothing
changes for glibc, and on 64-bit targets.

Fixes: fb112c2fdc69 ("y2038: lib/cobalt: Switch vdso to gettime64")
Assisted-by: Claude:claude-opus-5-5
Signed-off-by: Yegor Yefremov <yegorslists@googlemail.com>
---
 include/cobalt/wrappers.h                        | 14 ++++++++++++++
 lib/cobalt/arch/arm/include/asm/xenomai/time.h   |  4 +++-
 lib/cobalt/arch/arm64/include/asm/xenomai/time.h |  4 +++-
 lib/cobalt/arch/x86/include/asm/xenomai/time.h   |  4 +++-
 4 files changed, 23 insertions(+), 3 deletions(-)

diff --git a/include/cobalt/wrappers.h b/include/cobalt/wrappers.h
index 9dd022a75..4a7e075e9 100644
--- a/include/cobalt/wrappers.h
+++ b/include/cobalt/wrappers.h
@@ -29,6 +29,20 @@
 	__typeof__(T) __STD(FN) I;                                             \
 	__typeof__(T) __WRAP(FN) I
 
+/*
+ * XN_TIME64_ON_32BIT is defined if time_t is 64-bit on a 32-bit target,
+ * i.e. the time64 variants of the kernel interfaces (syscalls, vDSO) have
+ * to be used. Only glibc defines __TIMESIZE, other C libraries (e.g.
+ * uClibc-ng and musl) fall back to the size of long.
+ */
+#ifdef __TIMESIZE
+#if __USE_TIME_BITS64 && __TIMESIZE == 32
+#define XN_TIME64_ON_32BIT
+#endif
+#elif __USE_TIME_BITS64 && __SIZEOF_LONG__ == 4
+#define XN_TIME64_ON_32BIT
+#endif
+
 #if __USE_TIME_BITS64 && __TIMESIZE == 32
 /*
  * Make __RT() and __STD() usable in combination with time64_t related services.
diff --git a/lib/cobalt/arch/arm/include/asm/xenomai/time.h b/lib/cobalt/arch/arm/include/asm/xenomai/time.h
index c260acf46..886afb957 100644
--- a/lib/cobalt/arch/arm/include/asm/xenomai/time.h
+++ b/lib/cobalt/arch/arm/include/asm/xenomai/time.h
@@ -10,9 +10,11 @@
 #ifndef _LIB_COBALT_ARM_TIME_H
 #define _LIB_COBALT_ARM_TIME_H
 
+#include <time.h>
+
 #define COBALT_VDSO_VERSION	"LINUX_2.6"
 
-#if __USE_TIME_BITS64 && __TIMESIZE == 32
+#ifdef XN_TIME64_ON_32BIT
 #define COBALT_VDSO_GETTIME	"__vdso_clock_gettime64"
 #else
 #define COBALT_VDSO_GETTIME	"__vdso_clock_gettime"
diff --git a/lib/cobalt/arch/arm64/include/asm/xenomai/time.h b/lib/cobalt/arch/arm64/include/asm/xenomai/time.h
index 06992e709..3ea0568eb 100644
--- a/lib/cobalt/arch/arm64/include/asm/xenomai/time.h
+++ b/lib/cobalt/arch/arm64/include/asm/xenomai/time.h
@@ -10,9 +10,11 @@
 #ifndef _LIB_COBALT_ARM64_TIME_H
 #define _LIB_COBALT_ARM64_TIME_H
 
+#include <time.h>
+
 #define COBALT_VDSO_VERSION	"LINUX_2.6.39"
 
-#if __USE_TIME_BITS64 && __TIMESIZE == 32
+#ifdef XN_TIME64_ON_32BIT
 #define COBALT_VDSO_GETTIME	"__vdso_clock_gettime64"
 #else
 #define COBALT_VDSO_GETTIME	"__kernel_clock_gettime"
diff --git a/lib/cobalt/arch/x86/include/asm/xenomai/time.h b/lib/cobalt/arch/x86/include/asm/xenomai/time.h
index 36e027329..538992d79 100644
--- a/lib/cobalt/arch/x86/include/asm/xenomai/time.h
+++ b/lib/cobalt/arch/x86/include/asm/xenomai/time.h
@@ -10,9 +10,11 @@
 #ifndef _LIB_COBALT_X86_TIME_H
 #define _LIB_COBALT_X86_TIME_H
 
+#include <time.h>
+
 #define COBALT_VDSO_VERSION	"LINUX_2.6"
 
-#if __USE_TIME_BITS64 && __TIMESIZE == 32
+#ifdef XN_TIME64_ON_32BIT
 #define COBALT_VDSO_GETTIME	"__vdso_clock_gettime64"
 #else
 #define COBALT_VDSO_GETTIME	"__vdso_clock_gettime"
-- 
2.34.1

