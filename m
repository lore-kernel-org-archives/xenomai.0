Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.136.64.227
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796278972;
	b=nbiV37cvUJaPUjNEwbbK60BNcSbczVxD51534XDrmMmcDSqbzk7XtbaELzW02DmFN/Dh
	 QAXRPlI2yoWkOuzBbRaQILVqTgLxS2EUAJtS3F84ZVCrmS7tsyVpA2h2H1qR8vjd7ihr2
	 GL93RNaLQ5YqW74RtRRX6Zf4udTJuv40x/xfMBaDGqkxnXPwYe8iJYiM5BggxubA9KfHL
	 ukz70/OTHzA4CXms36KEEfXV0tRotgbrwERSAHpZG3jmGJrhi72XZm8fi/o1U++nIzBoG
	 VY3hMhkhNaLwtyzoIx7Q7qk+yqSEhwME+iTSM/b2YqDmEiRFB2IvNTolVgQ+cnqQX3A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796278972;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Subject:Date:Message-ID:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-Flowmailer-Platform:Feedback-ID;
	bh=RpuguoSZ9cnjq+6Hns5XNSqSP79xxqHkydtsT39g158=;
	b=GHrZygBDjXCPx4NUf2zboEVNrMPkf/p2UXtuUsd9yy0Xi3XTBvJDCt/YhOdm4idqiPBZ
	 AnkC4eA3W4ZxvoyA9iLvEiC7A4Uv18j0pMXQ/yvycTc3XnUAJw4N2yYfwiZmizsFVi2hi
	 afgoNPVArlA6LaySNhPz8JwMVbJdC1t805k3ZNLQbfimf2w47F0iLTV/DhK1isDZ5OVUy
	 vo1B3Ct5uJ3ZrxL9Aee/7mAXW3wpEed6A+fKF9y4xrl7ffHxApnWUw4uPjbKXHRu81bWz
	 OwfgcyxzsMjLWm+YY4/UNTL9nTExnjmCVoTW5aGXBMVbe6dZ0opDtyySwOHCyOSKtRA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=siemens.com;
	spf=pass smtp.mailfrom=rts-flowmailer.siemens.com;
	dkim=pass header.d=siemens.com header.i=jan.kiszka@siemens.com header.a=rsa-sha256 header.s=fm1 header.b=exeKZ9qs;
	arc=none smtp.remote-ip=185.136.64.227
Received: from mta-64-227.siemens.flowmailer.net (mta-64-227.siemens.flowmailer.net [185.136.64.227])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4EAFB606A32C
	for <xenomai@lists.linux.dev>; Thu,  3 Dec 2026 06:22:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4EAFB606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=siemens.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=rts-flowmailer.siemens.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=siemens.com header.i=jan.kiszka@siemens.com header.a=rsa-sha256 header.s=fm1 header.b=exeKZ9qs
Received: by mta-64-227.siemens.flowmailer.net with ESMTPSA id 202612030622471b9f3bda4600020711
        for <xenomai@lists.linux.dev>;
        Thu, 03 Dec 2026 07:22:47 +0100
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; s=fm1;
 d=siemens.com; i=jan.kiszka@siemens.com;
 h=from:from:sender:to:to:cc:subject:subject:content-type:content-transfer-encoding:content-transfer-encoding:References:In-Reply-To:Date:Message-ID:MIME-Version;
 bh=RpuguoSZ9cnjq+6Hns5XNSqSP79xxqHkydtsT39g158=;
 b=exeKZ9qszod7GAv2R2SJ0YlhFe9E/kBWKwBlZPW4VxXJ/z+nrbx1Xvo+AhHQJg9XCcQ0uP
 66skGQswJ80xXqNHydIxnOvFANxz5xJhaO6XIgttmQ5B9RE74ERKjCPFOmJsMAg66Rwra3wv
 oG1h4uuU/9Y0RLphXwzfJVOAZceHi9K8o3Q3icwPIltXfbNqbmDDmMwxqUv8aAvM1xbl2Bb9
 MNyuIGFWsU4/Gov6Q7F0Pi47xCP2bdQpxODJfGBHSa44chD5V6uM7cFlgplY6IjPtYgPsKtV
 AIcK9ee8Gxb6PxIBxwzEv2dpzNT3GriowhM+hm28BB6qmaDcnejklOog==;
From: Jan Kiszka <jan.kiszka@siemens.com>
To: xenomai@lists.linux.dev
Subject: [xenomai-images][PATCH 2/6] linux-xenomai: Improve search for latest branches/releases
Date: Thu,  3 Dec 2026 07:22:42 +0100
Message-ID: <2cfe00fc4a17729350a65d7c942f31c21e487a89.1796278966.git.jan.kiszka@siemens.com>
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

Missing termination of the search patterns included also unofficial
branches like "next/v7.3-evl-rebase-flo".

The evl trigger and the stable v6.12/v6.18 builds were looking for plain
branches, not next/* which should mark the new head of developments.

And then the AI noted that sorting was done numerically, not by version
so that 7.9 would once win over 7.10.

Reported-by: OpenCode:Opus-5.5
Signed-off-by: Jan Kiszka <jan.kiszka@siemens.com>
---
 ci/trigger/evl.yml                             | 4 ++--
 recipes-kernel/linux/linux-xenomai-3_latest.bb | 4 ++--
 recipes-kernel/linux/linux-xenomai-4_latest.bb | 8 ++++----
 3 files changed, 8 insertions(+), 8 deletions(-)

diff --git a/ci/trigger/evl.yml b/ci/trigger/evl.yml
index a02873b..2598291 100644
--- a/ci/trigger/evl.yml
+++ b/ci/trigger/evl.yml
@@ -36,8 +36,8 @@ set-vars:
       elif [ "$CI_COMMIT_BRANCH" = \
         "$(git ls-remote --tags --head --refs https://gitlab.com/Xenomai/xenomai4/linux-evl.git | \
         sed -e "s/.*[[:space:]]refs\/\(tags\|heads\)\///" | \
-        grep "v[6-9]\.[0-9].*-evl-rebase" | \
-        sort -r -n -k 1.4 | head -1)" ]; then
+        grep "^next/v[6-9]\.[0-9].*-evl-rebase$" | \
+        sort -r -V | head -1)" ]; then
           KERNEL_VERSION="head"
       fi
       echo "KERNEL_VERSION: $KERNEL_VERSION"
diff --git a/recipes-kernel/linux/linux-xenomai-3_latest.bb b/recipes-kernel/linux/linux-xenomai-3_latest.bb
index f526008..fbd9e3c 100644
--- a/recipes-kernel/linux/linux-xenomai-3_latest.bb
+++ b/recipes-kernel/linux/linux-xenomai-3_latest.bb
@@ -23,8 +23,8 @@ python () {
     if is_kernel(d, 'latest'):
         cmd = 'git ls-remote --tags --head --refs https://gitlab.com/xenomai/linux-dovetail.git | ' \
               'sed -e "s/.*[[:space:]]refs\/\(tags\|heads\)\///" | ' \
-              'grep "^v7\.[0-9].*-dovetail-rebase" | ' \
-              'sort -r -n -k 1.4 | head -1'
+              'grep "^v7\.[0-9].*-dovetail-rebase$" | ' \
+              'sort -r -V | head -1'
         (ret, out) = subprocess.getstatusoutput(cmd)
         d.setVar('LATEST_KERNEL_BRANCH', out)
     else:
diff --git a/recipes-kernel/linux/linux-xenomai-4_latest.bb b/recipes-kernel/linux/linux-xenomai-4_latest.bb
index e0f743b..b3ff140 100644
--- a/recipes-kernel/linux/linux-xenomai-4_latest.bb
+++ b/recipes-kernel/linux/linux-xenomai-4_latest.bb
@@ -22,8 +22,8 @@ python () {
     if is_kernel(d, 'latest'):
         cmd = 'git ls-remote --tags --head --refs https://gitlab.com/Xenomai/xenomai4/linux-evl.git | ' \
               'sed -e "s/.*[[:space:]]refs\/\(tags\|heads\)\///" | ' \
-              'grep "^next/v7\.[0-9].*-evl-rebase" | ' \
-              'sort -r -n -k 1.4 | head -1'
+              'grep "^next/v7\.[0-9].*-evl-rebase$" | ' \
+              'sort -r -V | head -1'
         (ret, out) = subprocess.getstatusoutput(cmd)
         d.setVar('LATEST_KERNEL_BRANCH', out)
     else:
@@ -31,8 +31,8 @@ python () {
 }
 
 GIT_BRANCH = "${@ \
-    'v6.12.y-cip-evl-rebase' if is_kernel(d, '6.12') \
-    else 'v6.18.y-evl-rebase' if is_kernel(d, '6.18') \
+    'next/v6.12.y-cip-evl-rebase' if is_kernel(d, '6.12') \
+    else 'next/v6.18.y-evl-rebase' if is_kernel(d, '6.18') \
     else d.getVar('LATEST_KERNEL_BRANCH') }"
 
 SRC_URI += "git://gitlab.com/Xenomai/xenomai4/linux-evl.git;protocol=https;branch=${GIT_BRANCH}"
-- 
2.47.3

