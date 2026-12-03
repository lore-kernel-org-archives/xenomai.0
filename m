Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.136.64.225
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796278977;
	b=h6tuVAQ4m5w5Zy+Av3XNr4eu19Tg0NxRRMdg0zzKHTcF21QYqh/BXAjXkAOgLBnojrDO
	 mHzZDAimdRMQv660oqRFFXr3p//BHnQ9zOod74AYWSX5vFjpwYLu2oAnC/gt8Pnx+HSjS
	 19pM5d5d+xGPIRS+XmOCV+M2y9Lt8pc+tJR5xpL1idW7j1ugR1Ys78CtAQclPrgPPBYDi
	 /m2z8dk5FD4mtEfGP+Im0e9oKMstB/M1d8tGyLmEi78DKwmxZ8l2w46GpxBfpTwLOkGCr
	 HKKm1YcqYXPG2oTy9/4P2MmPntXZaCv1q/2FLWmFv/qoijzG7pJNdxm5mRSzF2ScMvA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796278977;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Subject:Date:Message-ID:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-Flowmailer-Platform:Feedback-ID;
	bh=H7oA7fXhUUgcmlSPQazr9RzYaqN8oDrWUAbhHwyndK4=;
	b=vvsn18+geDqkhYp93gJnPW3LKBYxHMWaE8kiAgcmdTb2pCgtEKwfncXEOGYcJDkov13s
	 hRzNpBvWdkznaEnUP0cWZ7Z8GQ/OSYegC0+/GIto1Mt4/X6R32PaarcP7vRBbiOmadGOi
	 hBWFiFhdVCYG8hl6fsJ6x9t/rrfTjMjEzm7LvQHrL5JuiVk1tC+07pDWgH1PlrHXMspmG
	 mNLmYIm+SfA4GGj6/sLgyqcPVkyfD06ZGkI15Zr6DILN4yBHTAHR0jkDj7OIOFpM6Ezl9
	 ilZHIOi/ZnAB4tnb4HmRccsBMtaBnqQJmX7UGNg+NZz1tT75gDHjYdxO05SgEyAkQBA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=siemens.com;
	spf=pass smtp.mailfrom=rts-flowmailer.siemens.com;
	dkim=pass header.d=siemens.com header.i=jan.kiszka@siemens.com header.a=rsa-sha256 header.s=fm1 header.b=B+fmUWSw;
	arc=none smtp.remote-ip=185.136.64.225
Received: from mta-64-225.siemens.flowmailer.net (mta-64-225.siemens.flowmailer.net [185.136.64.225])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 80C70606A32D
	for <xenomai@lists.linux.dev>; Thu,  3 Dec 2026 06:22:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 80C70606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=siemens.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=rts-flowmailer.siemens.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=siemens.com header.i=jan.kiszka@siemens.com header.a=rsa-sha256 header.s=fm1 header.b=B+fmUWSw
Received: by mta-64-225.siemens.flowmailer.net with ESMTPSA id 20261203062247388d565a270002076a
        for <xenomai@lists.linux.dev>;
        Thu, 03 Dec 2026 07:22:47 +0100
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; s=fm1;
 d=siemens.com; i=jan.kiszka@siemens.com;
 h=from:from:sender:to:to:cc:subject:subject:content-type:content-transfer-encoding:content-transfer-encoding:References:In-Reply-To:Date:Message-ID:MIME-Version;
 bh=H7oA7fXhUUgcmlSPQazr9RzYaqN8oDrWUAbhHwyndK4=;
 b=B+fmUWSwL15znlf5TcRoEizJ+hXCSwEeDOGQl+9dgG0+Sx1AQdtdHQwo0OAwXAF3VncF5D
 Y4rE2a1K4QU8haaLQxRipEKpQX0C7tnewWJXsmZf6fugYq576RXu4KWtaVYJoNq3gJgJfj1f
 7PNTnZbIkRt6wZ8bbUTSiiYPy42OGSV2XN4NIBlYkhReDQ6BBYuUMTqaT4hiPSUAWfQfbfcQ
 drXrAPTVz/O7QvLrgf7eG73piBAK+ymVuqTLsTMxNEnG2vTC+00NPhmXvClZeKAX+PDXy4Ew
 /poRnRBt+gLTPiN+hGe5L2jIGHIftwS+tF1maVdnnQc40vWATiokJxbw==;
From: Jan Kiszka <jan.kiszka@siemens.com>
To: xenomai@lists.linux.dev
Subject: [xenomai-images][PATCH 1/6] Drop Xenomai 3.1 support
Date: Thu,  3 Dec 2026 07:22:41 +0100
Message-ID: <b1a4baa03ec5380e03abf7ea415389c453047fa5.1796278966.git.jan.kiszka@siemens.com>
In-Reply-To: <cover.1796278966.git.jan.kiszka@siemens.com>
References: <cover.1796278966.git.jan.kiszka@siemens.com>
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
X-Flowmailer-Platform: Siemens
Feedback-ID: 519:519-294854:519-21489:flowmailer

From: Jan Kiszka <jan.kiszka@siemens.com>

There are no more official updates planned for this series. Reduce our
test matrix accordingly.

Signed-off-by: Jan Kiszka <jan.kiszka@siemens.com>
---
 .gitlab-ci.yml                                |  6 ------
 Kconfig                                       | 13 ++----------
 ci/xenomai_3_1_x.yml                          | 18 ----------------
 conf/distro/include/xenomai-version.inc       | 18 ++++++----------
 kas/opt/xenomai-3.1.x-head.yaml               | 21 -------------------
 kas/opt/xenomai-3.1.x.yaml                    | 21 -------------------
 recipes-core/images/demo-image.bb             |  6 ++----
 recipes-xenomai/xenomai/xenomai_3.1.7.bb      | 17 ---------------
 .../xenomai/xenomai_stable-3.1.x.bb           |  1 -
 9 files changed, 10 insertions(+), 111 deletions(-)
 delete mode 100644 ci/xenomai_3_1_x.yml
 delete mode 100644 kas/opt/xenomai-3.1.x-head.yaml
 delete mode 100644 kas/opt/xenomai-3.1.x.yaml
 delete mode 100644 recipes-xenomai/xenomai/xenomai_3.1.7.bb
 delete mode 120000 recipes-xenomai/xenomai/xenomai_stable-3.1.x.bb

diff --git a/.gitlab-ci.yml b/.gitlab-ci.yml
index b3d025e..51da0ed 100644
--- a/.gitlab-ci.yml
+++ b/.gitlab-ci.yml
@@ -45,12 +45,6 @@ stages:
   rules:
     - if: '$CI_PIPELINE_SOURCE != "schedule" && ($ONLY_RUN == null || $ONLY_RUN == $CI_JOB_NAME)'
 
-stable/v3.1.x:
-  extends: .parent
-  trigger:
-    include:
-      - local: '/ci/xenomai_3_1_x.yml'
-
 stable/v3.2.x:
   extends: .parent
   trigger:
diff --git a/Kconfig b/Kconfig
index b574c8c..e09b040 100644
--- a/Kconfig
+++ b/Kconfig
@@ -116,13 +116,6 @@ config XENOMAI_3_2_HEAD
 config XENOMAI_3_2
 	bool "Latest 3.2.x release"
 
-config XENOMAI_3_1_HEAD
-	bool "Head of stable/v3.1.x branch"
-	depends on !TARGET_RPI4
-
-config XENOMAI_3_1
-	bool "Latest 3.1.x release"
-
 endchoice
 
 config KAS_INCLUDE_XENOMAI
@@ -132,8 +125,6 @@ config KAS_INCLUDE_XENOMAI
 	default "kas/opt/xenomai-3.3.x.yaml" if XENOMAI_3_3
 	default "kas/opt/xenomai-3.2.x-head.yaml" if XENOMAI_3_2_HEAD
 	default "kas/opt/xenomai-3.2.x.yaml" if XENOMAI_3_2
-	default "kas/opt/xenomai-3.1.x-head.yaml" if XENOMAI_3_1_HEAD
-	default "kas/opt/xenomai-3.1.x.yaml" if XENOMAI_3_1
 
 choice
 	prompt "Kernel version"
@@ -185,11 +176,11 @@ config KERNEL_5_10
 
 config KERNEL_4_19_HEAD
 	bool "Head of 4.19-cip I-pipe branch"
-	depends on !TARGET_RPI4 && (XENOMAI_3_2_HEAD || XENOMAI_3_2 || XENOMAI_3_1_HEAD || XENOMAI_3_1)
+	depends on !TARGET_RPI4 && (XENOMAI_3_2_HEAD || XENOMAI_3_2)
 
 config KERNEL_4_19
 	bool "Latest 4.19-cip I-pipe release"
-	depends on !TARGET_RPI4 && (XENOMAI_3_2_HEAD || XENOMAI_3_2 || XENOMAI_3_1_HEAD || XENOMAI_3_1)
+	depends on !TARGET_RPI4 && (XENOMAI_3_2_HEAD || XENOMAI_3_2)
 
 endchoice
 
diff --git a/ci/xenomai_3_1_x.yml b/ci/xenomai_3_1_x.yml
deleted file mode 100644
index 292a999..0000000
--- a/ci/xenomai_3_1_x.yml
+++ /dev/null
@@ -1,18 +0,0 @@
-#
-# Xenomai Real-Time System
-#
-# Copyright (c) Siemens AG, 2020-2025
-#
-# Authors:
-#  Quirin Gylstorff <quirin.gylstorff@siemens.com>
-#
-# SPDX-License-Identifier: MIT
-#
-
-include:
-  - local: '/ci/lib/gitlab-ci-base.yml'
-  - local: '/ci/lib/kernel/4_19.yml'
-
-variables:
-  XENOMAI_BUILD_OPTION: ":kas/opt/xenomai-3.1.x-head.yaml:kas/opt/debug.yaml"
-  XENOMAI_VERSION: "3.1.x"
diff --git a/conf/distro/include/xenomai-version.inc b/conf/distro/include/xenomai-version.inc
index 6053e4e..ebfa8e4 100644
--- a/conf/distro/include/xenomai-version.inc
+++ b/conf/distro/include/xenomai-version.inc
@@ -1,7 +1,7 @@
 #
 # Xenomai Real-Time System
 #
-# Copyright (c) Siemens AG, 2019-2025
+# Copyright (c) Siemens AG, 2019-2026
 #
 # Authors:
 #  Quirin Gylstorff <quirin.gylstorff@siemens.com>
@@ -11,24 +11,18 @@
 
 XENOMAI_DEFAULT_KERNEL_VERSION = "6.12%"
 
-XENOMAI_3_1_VERSION_LIST = "3.1 3.1% 3.1.% 3.1.5 stable-3.1.x"
-XENOMAI_3_1_KERNEL_VERSION = "4.19%"
-
 XENOMAI_3_2_VERSION_LIST = "3.2 3.2% 3.2.% 3.2.6 stable-3.2.x"
 XENOMAI_3_2_KERNEL_VERSION = "6.1%"
 
 XENOMAI_3_3_VERSION_LIST = "3.3 3.3% 3.3.% stable-3.2.x"
 XENOMAI_3_3_KERNEL_VERSION = "6.12%"
 
-# If PREFERRED_VERSION_xenomai contains any item from XENOMAI_3_1_VERSION_LIST use
-# XENOMAI_3_1_KERNEL_VERSION. Same for the other XENOMAI_*_VERSION_LIST.
+# If PREFERRED_VERSION_xenomai contains any item from XENOMAI_3_*_VERSION_LIST,
+# use XENOMAI_3_*_KERNEL_VERSION, otherwise use XENOMAI_DEFAULT_KERNEL_VERSION.
 PREFERRED_VERSION_linux-xenomai-3 ?= \
     "${@bb.utils.contains_any('PREFERRED_VERSION_xenomai', \
-        '${XENOMAI_3_1_VERSION_LIST}', '${XENOMAI_3_1_KERNEL_VERSION}', \
+        '${XENOMAI_3_2_VERSION_LIST}', '${XENOMAI_3_2_KERNEL_VERSION}', \
         bb.utils.contains_any('PREFERRED_VERSION_xenomai', \
-            '${XENOMAI_3_2_VERSION_LIST}', '${XENOMAI_3_2_KERNEL_VERSION}', \
-            bb.utils.contains_any('PREFERRED_VERSION_xenomai', \
-                '${XENOMAI_3_3_VERSION_LIST}', '${XENOMAI_3_3_KERNEL_VERSION}', \
-                '${XENOMAI_DEFAULT_KERNEL_VERSION}', d), \
-            d), \
+            '${XENOMAI_3_3_VERSION_LIST}', '${XENOMAI_3_3_KERNEL_VERSION}', \
+            '${XENOMAI_DEFAULT_KERNEL_VERSION}', d), \
         d)}"
diff --git a/kas/opt/xenomai-3.1.x-head.yaml b/kas/opt/xenomai-3.1.x-head.yaml
deleted file mode 100644
index fd82f23..0000000
--- a/kas/opt/xenomai-3.1.x-head.yaml
+++ /dev/null
@@ -1,21 +0,0 @@
-#
-# Xenomai Real-Time System
-#
-# Copyright (c) Siemens AG, 2020-2026
-#
-# Authors:
-#  Jan Kiszka <jan.kiszka@siemens.com>
-#
-# SPDX-License-Identifier: MIT
-#
-
-header:
-  version: 14
-
-local_conf_header:
-  debian-release: |
-    DEBIAN_RELEASE = "bookworm"
-  xenomai-version: |
-    PREFERRED_VERSION_xenomai = "stable-3.1.x"
-    PREFERRED_VERSION_xenomai-compat = "stable-3.1.x"
-    PREFERRED_VERSION_xenomai-native = "stable-3.1.x"
diff --git a/kas/opt/xenomai-3.1.x.yaml b/kas/opt/xenomai-3.1.x.yaml
deleted file mode 100644
index 22e30f3..0000000
--- a/kas/opt/xenomai-3.1.x.yaml
+++ /dev/null
@@ -1,21 +0,0 @@
-#
-# Xenomai Real-Time System
-#
-# Copyright (c) Siemens AG, 2025-2026
-#
-# Authors:
-#  Jan Kiszka <jan.kiszka@siemens.com>
-#
-# SPDX-License-Identifier: MIT
-#
-
-header:
-  version: 14
-
-local_conf_header:
-  debian-release: |
-    DEBIAN_RELEASE = "bookworm"
-  xenomai-version: |
-    PREFERRED_VERSION_xenomai = "3.1%"
-    PREFERRED_VERSION_xenomai-compat = "3.1%"
-    PREFERRED_VERSION_xenomai-native = "3.1%"
diff --git a/recipes-core/images/demo-image.bb b/recipes-core/images/demo-image.bb
index 3133582..ff4bb09 100644
--- a/recipes-core/images/demo-image.bb
+++ b/recipes-core/images/demo-image.bb
@@ -1,7 +1,7 @@
 #
 # Xenomai Real-Time System
 #
-# Copyright (c) Siemens AG, 2018-2024
+# Copyright (c) Siemens AG, 2018-2026
 #
 # Authors:
 #  Jan Kiszka <jan.kiszka@siemens.com>
@@ -18,11 +18,9 @@ DESCRIPTION = "Xenomai demo and test image"
 # Since 3.3.x a new package (xenomai-testsuite) is providing the testsuite.
 def has_testsuite_package(d):
     xeno_ver = "PREFERRED_VERSION_xenomai"
-    v3_1 = d.getVar("XENOMAI_3_1_VERSION_LIST")
     v3_2 = d.getVar("XENOMAI_3_2_VERSION_LIST")
-    all = v3_1 + " " + v3_2
 
-    return bb.utils.contains_any(xeno_ver, all, False, True, d)
+    return bb.utils.contains_any(xeno_ver, v3_2, False, True, d)
 
 def get_testsuite_package_names(d):
     if not has_testsuite_package(d):
diff --git a/recipes-xenomai/xenomai/xenomai_3.1.7.bb b/recipes-xenomai/xenomai/xenomai_3.1.7.bb
deleted file mode 100644
index ed77ada..0000000
--- a/recipes-xenomai/xenomai/xenomai_3.1.7.bb
+++ /dev/null
@@ -1,17 +0,0 @@
-#
-# Xenomai Real-Time System
-#
-# Copyright (c) Siemens AG, 2020-2025
-#
-# Authors:
-#  Jan Kiszka <jan.kiszka@siemens.com>
-#
-# SPDX-License-Identifier: MIT
-#
-
-require xenomai.inc
-
-# Note: When updating PV, also update conf/distro/include/xenomai-version.inc!
-
-SRC_URI = " \
-    git://gitlab.com/Xenomai/xenomai3/xenomai.git;protocol=https;branch=stable/v3.1.x;tag=v${PV}"
diff --git a/recipes-xenomai/xenomai/xenomai_stable-3.1.x.bb b/recipes-xenomai/xenomai/xenomai_stable-3.1.x.bb
deleted file mode 120000
index dc121a7..0000000
--- a/recipes-xenomai/xenomai/xenomai_stable-3.1.x.bb
+++ /dev/null
@@ -1 +0,0 @@
-xenomai_stable-3.3.x.bb
\ No newline at end of file
-- 
2.47.3

