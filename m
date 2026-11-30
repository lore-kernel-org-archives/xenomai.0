Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796031856;
	b=BcMSiFlIEv6YpVHu32P2YWwyA+pCxYFPSRfwLq+l1bON3CHV3glN+FKvUX7oHPg1dkeW
	 wSoRR0/c/PVvPr4tni//KMNWRcGJwPk110yhkZ+K6Pv6erC7He5RkZuFeIw4BYDR//RFR
	 l2lDOtax1LRiKIM2tyfrpZ/XaUDrZt+Uto6VOZV6MR6dh5o2fIf3WjnZ6LD4MLsGti09H
	 wo2X4y5WocdP3CSTqKi6F9StCqU9RmCiPLqD4S1OveaFccBQ2iryEu9IdZWK5h4RuTS0h
	 PMZHjsM23oZ5blxevsnuhc1pxbbmZBmmCYXl9T9+T4rD+1apNkhfCK200wUFv5XJnuw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796031856;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=NgofwjeJ4ryG00y5OaPNUbT5brS33lq4SwdyUpuUrXA=;
	b=o4W7Tb6/hELqBiK/kLYPubuVM4aDnBimAE1z2sd04PSJrCJNgPFTVOF5zl+JXiTOX4fG
	 Fiy6lx4DapzP4Q2ZglQfHKuFJNA/xbackj+Y1Y9WZhsseQqnATrDVAXb+SmGg+mp9TYhI
	 N4J0h0olUghQw0JfvfXCKu4+MOHCr3SGjVarpmExlUlvY7BHLIHpR8mpfbFCpNAkcQOQ4
	 X7dUqmQALzGf8qmtwsi+hovJzZRZqeC4VIcFZyrGaldDoZPl3RUqB+EUA7I32GDyBqg5S
	 htIzsdiyJGl9mVlZkRJThspWMmz+DJowsUovBMT5Fi/C1s93EZc/Uo3vy753lnAq+Qw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=googlemail.com;
	spf=pass smtp.mailfrom=googlemail.com;
	dkim=pass header.d=googlemail.com header.i=@googlemail.com header.a=rsa-sha256 header.s=20260707 header.b=ctm6kifn;
	arc=none smtp.remote-ip=209.85.218.46
Received: from mail-ej1-f46.google.com (mail-ej1-f46.google.com [209.85.218.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4743F606A31C
	for <xenomai@lists.linux.dev>; Mon, 30 Nov 2026 09:44:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4743F606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=googlemail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=googlemail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=googlemail.com header.i=@googlemail.com header.a=rsa-sha256 header.s=20260707 header.b=ctm6kifn
Received: by mail-ej1-f46.google.com with SMTP id a640c23a62f3a-c4cac7a7d3cso1512154366b.3
        for <xenomai@lists.linux.dev>; Mon, 30 Nov 2026 01:44:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=googlemail.com; s=20260707; t=1796031855; x=1796636655; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=NgofwjeJ4ryG00y5OaPNUbT5brS33lq4SwdyUpuUrXA=;
        b=ctm6kifnW1bLyPFND+SEULy9aHryD5cReU0+BtNDd4pUCwGgGQXwYmZKA8ekzJLTu/
         /yJPGyeHqNXh9qpe4eIhpNrc3dL5TcIM6PXq745xUmah8c91Y34SubmuRYsgXNHzSIlQ
         3R1IuPY3NvDYLdOmn422NM8OT0KgQ9+SojakpyvC4TQswMCLvdFhQY7kFevsyYGXwrpF
         bltZlteKsWYLZH6NNgQDoOVtXbYfeQJRTJN96+zDcg4KTsEki0Alo3SwcDmSOtxQmqt2
         mUbnz0nSajYfofupzWBoxHduyfSoBGDO+d5ftiYMLka7afS/FsKTVk/G8zouKlQw9fpN
         uTCA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796031855; x=1796636655;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=NgofwjeJ4ryG00y5OaPNUbT5brS33lq4SwdyUpuUrXA=;
        b=dQcx75rnUIyAQnNE73F8N1+1zhyk3LpEt2eE1amWd551ZcU6xF6/O+cJzuB5wNX763
         DnEeyOf+blwG1gRrOZoM9H76AgO1hsOgFRd+Trnd1e3d9nnhU0HhSd6q03b5niPc0Tg1
         cp+7YtbTavVvZq2THmYImhku9T5Vgqwm/8bqxZqbonHY1IKPyt8Zj0YAHH25Rv2fOINU
         VlJt/xUN1PBzbU3R03+aWb/G7Lyc+Z2LBfpIFjeMxmfpDOwYqeOTkTDXDuxOEatJj1l5
         vk0KWzpkz0KTomYxd+cTOG8T0HUN7Qs1bWSnUpWONnwxAOD3lQTOXoa3IC+CglSbLJHY
         VZ3Q==
X-Gm-Message-State: APuU4Z8x9xkGpE/oNFxQiJTFABlv3bIOinTv8Psu6WldUtuxP9BEUTJ2
	z0ZzekpV0+EG29MLHek53S+Ky/dBhUyToH3dDu2WnRnmvvPMKZAVlKVPi0z0Qw==
X-Gm-Gg: AZFdTZfbDWJjySVIXvxMWTeH73avEYx/zYpa/tz67lc48OD6mL/ZymikkrGRwfLQMhq
	o8nwH5mkOgtV7T5Xai59NYXhmmKuWHHZNO/fRONny9S+hUoathU72HX6Y+iRK9SLiRMCDhiqE5l
	4jFfkeqC2G7DigcVy+4AXIRIdYHFCk9froTOzKtu4AHZfgDoTEhmZAx+YUz1m8ksyGUMhf3HFPa
	n1ChSLD0XU37dceXmPYq6L8HgEUgK5GMA6QEWmcqC7uWQ1LI9bCzWogIYMfl74sgERszAQ+s8u1
	FaaPAM1z/txbXd3mOCJE49QaujeoQ+LT8Is5AThDOosE8GsbjbHnr/J9mF8iGbTb0XGRM4xr+dy
	ey7Wv3fWH+G+KMo//O+LyyYMtYiEAhB4W6OmPHUrZwnsMvLZSlvg00qptOl2dtMXyJeyxwOzjYy
	Vh5xsXA0zoiDScFBTE2VGFEGzsi69OYPGaf6qfbxTlERnzWD60sZV7eLT+e6JkeSzm+aFwve6NL
	GYfS06gnc8F+iptJjBmkcR8fu+Ap/FFLfinJa5tWegs6F0UaiUf8UhMjLEK2o00t3fgfGQ62KhD
	HXx66nPNOwzAokBEdPKGp+FuflFKI5NWsEwiI9jzfCz3K3AJiKCq1M571Yrpf1YxMyYaZ2kS5M5
	TLiiS9nkt
X-Received: by 2002:a17:906:7d4d:b0:c40:80eb:c54e with SMTP id a640c23a62f3a-c513a47e0c1mr2055081966b.4.1796031854387;
        Mon, 30 Nov 2026 01:44:14 -0800 (PST)
Received: from development2.visionsystems.local (mail.visionsystems.de. [213.209.99.202])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513acfe25asm1137439566b.11.2026.11.30.01.44.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 01:44:13 -0800 (PST)
From: Yegor Yefremov <yegorslists@googlemail.com>
To: xenomai@lists.linux.dev
Cc: Jan Kiszka <jan.kiszka@siemens.com>,
	Florian Bezdeka <florian.bezdeka@siemens.com>,
	Yegor Yefremov <yegorslists@googlemail.com>
Subject: [PATCH v3 1/5] lib/cobalt: Don't rely on glibc's __OPEN_NEEDS_MODE
Date: Mon, 30 Nov 2026 10:44:08 +0100
Message-Id: <20261130094412.1802041-2-yegorslists@googlemail.com>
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

__OPEN_NEEDS_MODE() is an internal helper of glibc's <fcntl.h>, so
libcobalt fails to build with other C libraries such as uClibc-ng and
musl:

  rtdm.c:94:13: error: implicit declaration of function '__OPEN_NEEDS_MODE'

Factor out the check open() and open64() already do into a local
helper and use it in __open_2() and __open64_2() as well.

Fixes: 89f00a2e5458 ("lib/cobalt: Wrap __open_2/__open64_2 to support _FORTIFY_SOURCE")
Assisted-by: Claude:claude-opus-5-5
Signed-off-by: Yegor Yefremov <yegorslists@googlemail.com>
---
 lib/cobalt/rtdm.c | 14 ++++++++++----
 1 file changed, 10 insertions(+), 4 deletions(-)

diff --git a/lib/cobalt/rtdm.c b/lib/cobalt/rtdm.c
index df7aa7eb6..58d943804 100644
--- a/lib/cobalt/rtdm.c
+++ b/lib/cobalt/rtdm.c
@@ -36,6 +36,12 @@
 #define O_TMPFILE (020000000 | 0200000)
 #endif
 
+/* like __OPEN_NEEDS_MODE(), which only glibc provides */
+static inline int open_needs_mode(int oflag)
+{
+	return (oflag & O_CREAT) || (oflag & O_TMPFILE) == O_TMPFILE;
+}
+
 static int do_open(const char *path, int oflag, mode_t mode)
 {
 	int fd, oldtype;
@@ -62,7 +68,7 @@ COBALT_IMPL(int, open, (const char *path, int oflag, ...))
 	mode_t mode = 0;
 	va_list ap;
 
-	if ((oflag & O_CREAT)  || (oflag & O_TMPFILE) == O_TMPFILE) {
+	if (open_needs_mode(oflag)) {
 		va_start(ap, oflag);
 		mode = va_arg(ap, int);
 		va_end(ap);
@@ -76,7 +82,7 @@ COBALT_IMPL(int, open64, (const char *path, int oflag, ...))
 	mode_t mode = 0;
 	va_list ap;
 
-	if ((oflag & O_CREAT)  || (oflag & O_TMPFILE) == O_TMPFILE) {
+	if (open_needs_mode(oflag)) {
 		va_start(ap, oflag);
 		mode = va_arg(ap, int);
 		va_end(ap);
@@ -91,7 +97,7 @@ COBALT_IMPL(int, __open_2, (const char *path, int oflag))
 	 * parameter to the functionality of open(). It may be used when the macro
 	 * _FORTIFY_SOURCE is defined when compiling the application code.
 	 */
-	if (__OPEN_NEEDS_MODE(oflag)) {
+	if (open_needs_mode(oflag)) {
 		const char *msg =
 			"invalid open call: O_CREAT or O_TMPFILE without mode\n";
 		ssize_t n = __STD(write(STDERR_FILENO, msg, strlen(msg)));
@@ -105,7 +111,7 @@ COBALT_IMPL(int, __open_2, (const char *path, int oflag))
 COBALT_IMPL(int, __open64_2, (const char *path, int oflag))
 {
 	/* just like __open_2() and open64() */
-	if (__OPEN_NEEDS_MODE(oflag)) {
+	if (open_needs_mode(oflag)) {
 		const char *msg =
 			"invalid open64 call: O_CREAT or O_TMPFILE without mode\n";
 		ssize_t n = __STD(write(STDERR_FILENO, msg, strlen(msg)));
-- 
2.34.1

