Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796031861;
	b=F21qW4JREO6gZDDx7uIek1x3UrhY3MQQ4a1+m5OrqRFKws8gkRCzqKyErvGUrLWG7Ngg
	 dIYpG55y1Y+SEwC7Va5w8meKYPlndJ0FY9A2crgvO9OUTUc5sOIKIeW7ZZWqu6+/dY+bd
	 KjJ0yDHemSFS2imqvGkLdoLhDMrgLVZGq2ISQ0RMY3SD4udj7qcQ9Pj/X1OCKgSbmM5Wh
	 WhY54trYFAJdtnm40h/Wj8+sJXVas+9pBL9xBJTa8wGdUXY7HUR1RXAjWEi2xBjf1e3st
	 iuLvPOmlTZn/KJqRXT5dslBtSI1beMTuCM1RfMDzgwv9XTemJ4pKBtZrk50UfYFFR6Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796031861;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=BNBl41T24axJj+7RGimeQQqyb/HDH8u6of9d4xxwWqk=;
	b=E810hIp56D49+eSQ0N/qnHy9/wnb7BQr/3vMMIZ4rde+YHtUJmvpdLt/zwRgxFPfcdIs
	 Y+4AOa9VxC0u3iXQ1z3zimmghvPKUQK/4xNWuub9feCwJJLF7qAIw0BkXOdK4KJS+pZ4v
	 BWrEkCAmOHIYLpnraBvSIsgicoBt3DpZWrX563CfkkUhGCjnVb1zJNz6K+ShAea4Doywu
	 lT8aV4y6NAcjx/Gm079lBc+ZMm94CUaOXuU6ZVCvzVEmctiSFP7YIvk/NauDVh4yTixCy
	 F0FYsP/umalPb2LhRfdnSiNkV7AARJbtU9hHZdNDMBpjFEILKgFgKO7n37O9ZBPCrqg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=googlemail.com;
	spf=pass smtp.mailfrom=googlemail.com;
	dkim=pass header.d=googlemail.com header.i=@googlemail.com header.a=rsa-sha256 header.s=20260707 header.b=gmpTmuki;
	arc=none smtp.remote-ip=209.85.218.44
Received: from mail-ej1-f44.google.com (mail-ej1-f44.google.com [209.85.218.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2298D606A31C
	for <xenomai@lists.linux.dev>; Mon, 30 Nov 2026 09:44:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2298D606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=googlemail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=googlemail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=googlemail.com header.i=@googlemail.com header.a=rsa-sha256 header.s=20260707 header.b=gmpTmuki
Received: by mail-ej1-f44.google.com with SMTP id a640c23a62f3a-c50ac25cdd4so1265396966b.1
        for <xenomai@lists.linux.dev>; Mon, 30 Nov 2026 01:44:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=googlemail.com; s=20260707; t=1796031859; x=1796636659; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=BNBl41T24axJj+7RGimeQQqyb/HDH8u6of9d4xxwWqk=;
        b=gmpTmukin9Nx+oruFCtbWbtAdwG4WMrFabAw4OMo2B/EZnZ+DX1NPtdkLwPpPfJOes
         UGNvuDjQ4Pya856PvK32o4OqIYY27Boi50wNrWJSQugw9QJMzzY3jL8kcpvXMb3BfvuC
         YFHFydVzleM3qzEIj02zNbez1AGc+owoqkCvlp6AZdxWZV/xRHt9h/3AS2Yrldl7gUkx
         wjsktc5qbiChufNhSeRPehFoUnGhBzz/Pydv7j0MG3Ij8XX4fW3+O3oMEQWT+NM2Jdoa
         XZV6um5hNuURHNP/N97mM8QOHk4JKWWhpOoDENxnk1leHb0q85SE7R9APM0E+eKSBMqZ
         uw/Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796031859; x=1796636659;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=BNBl41T24axJj+7RGimeQQqyb/HDH8u6of9d4xxwWqk=;
        b=WQQ5Bc5bulNARGHLLVvwUVf0L2ICPNXTcjBuoAT5jAYo/yaYtGwKXAO+fOq7u1UjrR
         YuHA7yyKV/ujfWK79vSiYCP4nuQ9/s+45vq0HxEh7Mvd2ry/tn3k64QEIvOYDo1qpXKI
         uuiy9J3MnbQLcyINaNJmNHS4aHvJXzP/UC9vswgj12zQFcoBWBRWVFtTf4aOhl06N1xP
         ttZNlqJSS1jt8ICXTk2eGm4l6HXYz1m2wVW1ebLnmLLjHaLduQbBEP8RViTLZNnqKu24
         APZQq+1TY5cjBTsRZz5DyqtTmOYEL/KSDRFF5cPAFFUol86e/gmv/Kz4VwXvzGAk0PPB
         LXjQ==
X-Gm-Message-State: APuU4Z8Me0HPK71qT13pMYQ6d1k5WrsJFD5q1nUgMGH2Lerf8ZRJPQPH
	2U24aBLWJ0UDmns6POqyk7yg3atp430Al9PWjNvtTTNC8YXf/lX5udCH4GEWPw==
X-Gm-Gg: AZFdTZctZQTvEA3XoTHRRF/83uUXuZwRNKQU0J/b6S+N0y7Ol+WhpEcOxltAPpJPN/0
	rnaFXCPoAwKaeFZ1+H9jujSN4WtHLtgP/OjmsdN5WugmvEf8gj4dc+Toctn+rwbsOOvKwMU8ABE
	rNcKFqK4jT0++/WfxTCqtdwAI9/8VhW7iLw5L0mVM8XHc3TuGIRmOECmJu7mLgQhhQDt6rFqzG2
	KU9Mn/xCv92oSFw/45RrAcGK1Dy0AX21Z1fhSH00UJwRV+0miTh8qnRfh6j4drs6sEdYqdjH4wj
	URB3AuVZJwUa3GaGsMFIF4DfpZ47gUp8ARnKUxlMQyfkfLMxvYJiuW2pDvjh3CPWpgP/SczAQG7
	DE4yzXj+TX8nlHaWNjJIQy1O3ZNu3DN3xu1q8wnVrdx0e4kHiDNvpC4Brh3TjeM1dK8WVfbFwjx
	3mCaXRrsXe/M1Wy1FQMtgG10akBFDW8X7/D+0hmaSp50J3Akgl2ARnwd9YXyv6x/fwubkGj0GLI
	6e8uge5lupBGcDZWUeyTfEOxHBQZ6gwZUI01YOJ/OaqQDLf5GPMzS04bk7orVlH9DgFT80XE4XG
	i2MiYctNmqUGmITB8+E9xrh2VuALjdWKlV0JYhamEkV7quF0SjcI26Y2Osq/sBV6gIQDnlGLQ0q
	w6d62oGq+Q83Qh+uMuWFEtnxItc+M/w==
X-Received: by 2002:a17:906:f5a9:b0:c51:fd79:890c with SMTP id a640c23a62f3a-c51fd798a6cmr301626966b.5.1796031859465;
        Mon, 30 Nov 2026 01:44:19 -0800 (PST)
Received: from development2.visionsystems.local (mail.visionsystems.de. [213.209.99.202])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513acfe25asm1137439566b.11.2026.11.30.01.44.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 01:44:17 -0800 (PST)
From: Yegor Yefremov <yegorslists@googlemail.com>
To: xenomai@lists.linux.dev
Cc: Jan Kiszka <jan.kiszka@siemens.com>,
	Florian Bezdeka <florian.bezdeka@siemens.com>,
	Yegor Yefremov <yegorslists@googlemail.com>
Subject: [PATCH v3 5/5] testsuite/smokey/y2038: Define ADJ_SETOFFSET if missing
Date: Mon, 30 Nov 2026 10:44:12 +0100
Message-Id: <20261130094412.1802041-6-yegorslists@googlemail.com>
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

The <sys/timex.h> of uClibc-ng and musl lacks ADJ_SETOFFSET, so the y2038
test fails to build:

  syscall-tests.c:412:22: error: 'ADJ_SETOFFSET' undeclared (first use in this function)

Fall back to the value from the kernel UAPI, as the test already does
for the time64 data types.

Fixes: fa89ca44e33d ("y2038: testsuite/smokey/y2038: testcase for adjtime64")
Assisted-by: Claude:claude-opus-5-5
Signed-off-by: Yegor Yefremov <yegorslists@googlemail.com>
---
 testsuite/smokey/y2038/syscall-tests.c | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/testsuite/smokey/y2038/syscall-tests.c b/testsuite/smokey/y2038/syscall-tests.c
index 4318712cc..27deb80e5 100644
--- a/testsuite/smokey/y2038/syscall-tests.c
+++ b/testsuite/smokey/y2038/syscall-tests.c
@@ -17,6 +17,11 @@
 #include <sched.h>
 #include <rtdm/ipc.h>
 
+/* not provided by all C libraries, e.g. uClibc-ng and musl */
+#ifndef ADJ_SETOFFSET
+#define ADJ_SETOFFSET 0x0100
+#endif
+
 smokey_test_plugin(y2038, SMOKEY_NOARGS, "Validate correct y2038 support");
 
 /*
-- 
2.34.1

