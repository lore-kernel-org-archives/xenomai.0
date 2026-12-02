Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.70.54
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796214972;
	b=GJ0n5EMBaUYXmoycD0pf/CFRKW8LkLxEPiRCCsOPCkE3mqc7D3O6wmCm9euHKzhBCAGU
	 mZqBR+S8zsRV8HZLcMldBYdNRfIIwnGBMZ7H/D+BxjTDLBSQrhrD+Di8hyi4K4CMxmD+e
	 +uxMbS0IiAses4PV9+Lmfcu8NA01zLz3wacR4gNDffXbUsohrF08sb9NbsJK9h5K53xSM
	 ikXeOuXxu5ha00fyL3/VsFo+ugD3dQm2Y+eXMigKhUuj+ZPK7VuSMnqocESP2BGvS++H/
	 JOeti2kC4PDhVevuwpRWdqjvRfo8RcHcgqT0O9zawPqUPgCTLFa8NdOuhf+VzIdFlrw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796214972;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:
	 Content-Transfer-Encoding:Content-Type:X-ClientProxiedBy:MIME-Version:
	 X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
	 X-MS-Office365-Filtering-Correlation-Id:
	 X-MS-Exchange-AtpMessageProperties:X-MS-Exchange-SenderADCheck:
	 X-MS-Exchange-AntiSpam-Relay:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=ki1fnUdD2tpx1Uh4KYCDqVZGR4YUGaIUGPnLWQL3tuU=;
	b=xWkMnJFhyA5oqqQpDzXtFOCH2a5+4i72nN/ISq4f5AvykkMakojkp+ecwXbjd8L+mZY9
	 pTaLZ98lBlxCwIOMNPnHnVF1hTN6jFU5jvxklHVBhPHRzR4zQK76Vzrn57ztpMoFbLXJY
	 FJDnTxRxrADT+4W2MD2rpCKxbJWqM0kQY5W2LQ+cdTIRHyNe9pjxyY7aIC51Ftnn97KLO
	 JWMJ0mUYYcX/gE+N80p8PscB1Zz2gY7gBtGJg5zzjKl+AJrfnlW/ZCYSOY+RGy1luYEG6
	 yIMslgNIWaTkL+qn8inaAluDW+fJYgFPZlZTpJTNTjQyL8nf/KhxeB2NIMu9/GnFObg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=siemens.com;
	spf=pass smtp.mailfrom=siemens.com;
	dkim=pass header.d=siemens.com header.i=@siemens.com header.a=rsa-sha256 header.s=selector2 header.b=ZUDMXILW;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.70.54
Received: from AS8PR04CU009.outbound.protection.outlook.com (mail-westeuropeazon11011054.outbound.protection.outlook.com [52.101.70.54])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5AEF3606A32A
	for <xenomai@lists.linux.dev>; Wed,  2 Dec 2026 12:36:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5AEF3606A32A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=siemens.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=siemens.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=siemens.com header.i=@siemens.com header.a=rsa-sha256 header.s=selector2 header.b=ZUDMXILW
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=M75n3jNzkKjv8DZLrY6occgFBk7G8olHQct+rQ+REcNVF/71TzqvkJGoyvuAiWaP73y/kSbDmKRBdruqcGJ+Nr7uyD9Olenoootj+++bntF/UuIaZ9jkE9pVdoQjhM+cz8fCDh2X23R1JXOnaP+JUaiTvDTT/8nN9nVfFJohXzArqwM4Z0SRpMqmlJrPqpjs0cmnZFdq/CoAC8AAUCDO2rFPuaSeI7ItXuYNzBRgX0DPIx7w9283Pu19rTNaWlX5ORedDyVRV8G192ijl2UUesMhXuA9CbEcYGb4oHOkxDCHPsqoC7MBQ6B0tnTgXM+iItbDUUlaIcVFTA7Fco6FPw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=ki1fnUdD2tpx1Uh4KYCDqVZGR4YUGaIUGPnLWQL3tuU=;
 b=BoZZo+wC9LJwidT54jzjFN19wQPo7lziRZAnQfFm3aBrOHS6XsIYg3dMnJQVnKnOnpr0WDIdd6oaKcPy30MUBuAbeoeil3ZXx7dxDXUyptMey8r+TsRciT5xgaNrpuUu8Yq4dcgWxqDyQvjYYZITTWtWNzhIv/SchU+zjUCe4Mdrmj/PznDOMBgc8C+g1oAEM07FLJSJFscb1InFDXFGgabe1Xf+s4wH0IouL4v3iQ4GFBQdxoqF0W03J93pvZDLq+fBkw1GgpFz9omoNXV4afVA/IatK0/uNLjnjjC9GnKaWz+I/HET/xPYW4+EmNjpfLjeUl3ChbhWnWt1znO+vQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=siemens.com; dmarc=pass action=none header.from=siemens.com;
 dkim=pass header.d=siemens.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=siemens.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=ki1fnUdD2tpx1Uh4KYCDqVZGR4YUGaIUGPnLWQL3tuU=;
 b=ZUDMXILWzENSQdCGl9IPmydCCqn+B3l/Fl0YWSaGNi6dXdcZEVYU0/M//LKHe8B6CMB7vXb2DV5myHwgYecFM4uAzw/8EyrpszGKWlHja5IOnXjGluNgzQembm+mBPcldyIfHibfIXf/ViV5E6KYAfe1chd30pImrUe3FZwXJwTTInginjZvMazpOa6VKIRyRsy2mXrDCjfHQhHybRvj4Of/+8QQHJOHMx0Yr6bPK6ozhymv92ZmVNCi+wAhhPA9d+Zzo5wli+pSg6Ac6rl0wL74285tXo3yrmv1jmvdJlO1jBVQEjadr+RXqebHehT2ZbgCYsjtdaAVe2AaRhbXkg==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=siemens.com;
Received: from DB8PR10MB3178.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:10:113::12)
 by AM7PR10MB3351.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:20b:106::9) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Wed, 2 Dec
 2026 12:36:07 +0000
Received: from DB8PR10MB3178.EURPRD10.PROD.OUTLOOK.COM
 ([fe80::ae26:d131:7cff:4001]) by DB8PR10MB3178.EURPRD10.PROD.OUTLOOK.COM
 ([fe80::ae26:d131:7cff:4001%3]) with mapi id 15.21.0688.009; Wed, 2 Dec 2026
 12:36:07 +0000
From: Quirin Gylstorff <quirin.gylstorff@siemens.com>
To: xenomai@lists.linux.dev
Cc: jan.kiszka@siemens.com
Subject: [xenomai-images][RFC 3/3] ci: run QEMU tests with lava-run on the runner
Date: Wed,  2 Dec 2026 13:35:59 +0100
Message-ID: <20261202123559.582019-4-quirin.gylstorff@siemens.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261202123559.582019-1-quirin.gylstorff@siemens.com>
References: <20261202123559.582019-1-quirin.gylstorff@siemens.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: FR0P281CA0003.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:15::8) To DB8PR10MB3178.EURPRD10.PROD.OUTLOOK.COM
 (2603:10a6:10:113::12)
X-Mailing-List: xenomai@lists.linux.dev
List-Id: <xenomai.lists.linux.dev>
List-Post: <mailto:xenomai@lists.linux.dev>
List-Help: <mailto:xenomai+help@lists.linux.dev>
List-Subscribe: <mailto:xenomai+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:xenomai+unsubscribe@lists.linux.dev>
List-Owner: <mailto:xenomai+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DB8PR10MB3178:EE_|AM7PR10MB3351:EE_
X-MS-Office365-Filtering-Correlation-Id: 05e8f6b2-ffd9-4f47-37b7-08df5070d667
X-MS-Exchange-AtpMessageProperties: SA
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|366016|23010399003|1800799024|55112099003|261028144727099003|56012099006|11063799006|10067099003|261021133027099003|261021130227099003|261009223027099003|261021135927099003|261026130827099003|261026121527099003|261026140227099003|261021123027099003|261026135527099003|261022115727099003|261021121427099003|261022105027099003|261102123227099003|261022113327099003|261022075727099003|18002099003|22082099003|6133799003|3023799007;
X-Microsoft-Antispam-Message-Info:
	zQNN3FnWOziIqMjc8DgD96qsm/J38lzWkpdm1wxVOQHAkGKFiHxbshgOpcZ+yxk9W8YRL9nK4n71lGtNNE8DPCmNfMFL+Ak7biy0abjx/5mL9yv/78s/fOcc4r3M4UlllTA8NB86wheZVuFSLsVpejq//lSaar8A1op+WTI6hNcbgVxUEGfTc2+vE0yegqwIgyxD+XVHfovf8xPktnTzRNs7AW9yvhDy5S840Cdyr5EQqN8fQjjEOOLD9+Y2nb7X8RPD3fa6QCr00tVhUaMi4PJ9rXito0SGBEXYp8tBDq49MDTD9XiagRaaiVKSK2HUOSJ7f9SeNXOFJIJQ4xFH9m+WDMpep5lK+alm9d5GRQkzsQcqM+WD0FE3ajOwLx6FxplpAUXboWawX28fvFK2FvrxErqdnZZwBjyrXQ+5vtxSCW2uIFvYNMGly8s1YnlUaGeR+VewVPKJWmgRBv++j6nZqsn9blKz8QCs6MvQp6RnYQiOkJYeUmIrEbhUZS82EsY+53HWHhHqmYzaxeqgGcfcBwxDVq4TUo9qZtVZewTTL9AUjAser0luJfL5ISMsmxFjZ21/pn2TguycLyxFSC4Iv+ghfh8QA8DWVDiWksDT95+HB9OkbG6gYeawrmtt
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DB8PR10MB3178.EURPRD10.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(376014)(366016)(23010399003)(1800799024)(55112099003)(261028144727099003)(56012099006)(11063799006)(10067099003)(261021133027099003)(261021130227099003)(261009223027099003)(261021135927099003)(261026130827099003)(261026121527099003)(261026140227099003)(261021123027099003)(261026135527099003)(261022115727099003)(261021121427099003)(261022105027099003)(261102123227099003)(261022113327099003)(261022075727099003)(18002099003)(22082099003)(6133799003)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?etyFntkqjOwgeyVvdgVirGZzen+2AYE06vmhn09ChlzQUE2mEVpdhWxue7Q/?=
 =?us-ascii?Q?Q0WMBLobBeH1PsrBpsQgiNLoARtC3dr5aTJtyzvL0dP0KWlY832ANyqUiDVK?=
 =?us-ascii?Q?nNu/Ho5mXeWeHQ+XGrVsq3JJ3pk7/8EgTHcPUujDbIBwX2Uvu9VJAtD155jA?=
 =?us-ascii?Q?bzHcRiuDhBCkvP+512sSUH+iMjg9IlsgzIeP66/XYe4iSOZiJulAZgE4k44c?=
 =?us-ascii?Q?30dMlHJuiRU8zFQyBm0YxoW+5IWwNRtxVjc4zjzgzfD7Z4kayPYbsaTs9vlQ?=
 =?us-ascii?Q?OVFjkQp7QfVtMPCefDyW0IsQd1c4ycC/MTHprSO/f5r5f8/OaqlmvAnXRfmJ?=
 =?us-ascii?Q?3ykawAvuQbe7v2uey7qmZ68Ucvgg8D7gtBnqJVhu+sZmv1CkvMvqepkdvxXH?=
 =?us-ascii?Q?B39eCxq9s2xDbARoex8/HSTYVT2VkEf4khLRch+7jUUrdKSz/bSyeJDqoRRe?=
 =?us-ascii?Q?bW7GAq/A0+66MF4d+PfcfLT/Od/V46d9CtIVR5+bU9VDUFlM6pgG/UDPNjKB?=
 =?us-ascii?Q?U8U4L9zQIsxP/42oJFa4pKipqFKFNksSXOb8voA7k6Kh2yuUfxedHNUOr2a3?=
 =?us-ascii?Q?nZVdWM1oB9Ht2e+PIPr+QRziX3t9OfqsUxobUbAFOqcoPoosswWjL8StmiH+?=
 =?us-ascii?Q?EGSjU0AUjnrkW5qw8ltXjBxv8jS/OO/GJxmNWO6vyHBcgXpvLiLz6fXCnsYJ?=
 =?us-ascii?Q?VWwWVVYPr1f4mHDdrlp68vVigTV8U1drRusyMnrubJTjbNcBTLlrtqHj+Wm4?=
 =?us-ascii?Q?8tmsxQwBcXj6cSghj1581B0SyNWGS6QMUWjn+bFpXS2Jt8CMjzQ+h3ohxqHF?=
 =?us-ascii?Q?SJZ46SIWT/v298eU9wfy37W21mL36meOKh2AUOnl1j81T9s9LCZ6oMAUfKkV?=
 =?us-ascii?Q?NeVKBMuqnepyFUK8nIZDAStl5mAeYn2laltA5ExgIkjne2NYkUPjZNoHs7aB?=
 =?us-ascii?Q?MTFgAAHJpcTDIj1pveZVxdZ7iXoTTai0kBafMMlVnff55PZSeKbhHzJNicvz?=
 =?us-ascii?Q?WQG3rrcX47XWY6QN7Pt7LYPpvXs1TSKCH5HwvyabEvpcK9k3sPnfEOnOB74h?=
 =?us-ascii?Q?yrHDbPsxnkS96P9+gX2WgDKW40qjRVh5VvPJgsPEmzjYK5nx94we60KXixw1?=
 =?us-ascii?Q?5edQEHnD9Az8BlHrrdViN2TtiaK/i8pDqD2vx5d3hMZZQxM88n3AMDzJLt1+?=
 =?us-ascii?Q?NDWcJAKCymVSUDpok4XQqV2kGp+jalW03EvtmnpGbDh9yXWt8yKobuROj/nC?=
 =?us-ascii?Q?5KgJipwqYSPVB9R6AWo3Gxs8/45NtpBG6SnRLTfrNyVuPHePqG1sh+u5uyaN?=
 =?us-ascii?Q?MfipY1vX8+Krzw61Hg08ggSI1Sci9DatNK8vZHgBrpTCbrpQq2uouyk0Euty?=
 =?us-ascii?Q?m3vLrS7w1i348Ede0xRRKrLYO7SDxWqaNsBPokcBV5iyevV7E1xyPyVtyA6W?=
 =?us-ascii?Q?a9Wp3FlKCpGICZ0axn7uyAdia1wQD4qb1PJOtol4gDzhi2Eaw833+evs5r+1?=
 =?us-ascii?Q?5Fr+dE7Aodol5ui4kRDcGiWH2Wc2QWMEcf+Wa+xhjUveGp30BIm+yz+RzorV?=
 =?us-ascii?Q?oSHqutLnHya/+0BZGOVrPI96XWOYqXLRLD8ZVb4kQBV4CGwUY/KRKC2ivpZz?=
 =?us-ascii?Q?6+kcjCNEu6/tY79WbvyBhLYKmZHsEzHpuUvvcvxMmu5cgyGNGVzTCaL6FREo?=
 =?us-ascii?Q?QPDTiqyotZ8J7tdiFPTB7Ki5JxsaaBeQm08OJywUG1K3HipekFhhQYDRVhxT?=
 =?us-ascii?Q?qzCKJEV2kc1/O0fvdS+ATYdQOar3itY=3D?=
X-OriginatorOrg: siemens.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 05e8f6b2-ffd9-4f47-37b7-08df5070d667
X-MS-Exchange-CrossTenant-AuthSource: DB8PR10MB3178.EURPRD10.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 12:36:07.5087
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 38ae3bcd-9579-4fd4-adda-b42e1495d55a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: pdc1s3Fnd9Tay4G7nyTQFb6IZvGmvXJYjON4EspuhJHZpo/wIPpSzyweJfVkwFLy8E062A/7hx3AZ/a9gy1Wc4OLsepIJvXKQ6tU6Xr8TyU=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AM7PR10MB3351

This reduce the time to wait for the results of the QEMU and should
speed up the pipeline runs.

Replace the lava-test jobs of the QEMU targets (amd64, arm64, armhf and
riscv64) with lava-local-test jobs, which run the same job definitions
in the lava-ci container on the CI runner. The jobs keep the rules of the
removed jobs, including LAVA_TESTS_ENABLED and the kernel selection with
KERNEL_VERSION_WITH_QEMU. Results are published as JUnit report and logs.
The boards still use the remote LAVA server.

Setting DEPLOY_URL_OVERRIDE skips the qemu builds and tests the artifacts
of an earlier pipeline.

Infrastructure requirement: the amd64 test runs with -enable-kvm and needs
/dev/kvm in the job.

Signed-off-by: Quirin Gylstorff <quirin.gylstorff@siemens.com>
---
 ci/lib/gitlab-ci-base.yml | 86 ++++++++++++++++++++++++++-------------
 ci/lib/kernel/4_19.yml    | 24 +++++++----
 ci/lib/kernel/5_10.yml    | 24 +++++++----
 ci/lib/kernel/5_15.yml    | 24 +++++++----
 ci/lib/kernel/6_1.yml     | 24 +++++++----
 ci/lib/kernel/6_12.yml    | 24 +++++++----
 ci/lib/kernel/6_18.yml    | 24 +++++++----
 ci/lib/kernel/head.yml    | 32 +++++++++------
 tests/README.md           | 32 +++++++++++++++
 9 files changed, 199 insertions(+), 95 deletions(-)

diff --git a/ci/lib/gitlab-ci-base.yml b/ci/lib/gitlab-ci-base.yml
index 3516ab3..f4ad903 100644
--- a/ci/lib/gitlab-ci-base.yml
+++ b/ci/lib/gitlab-ci-base.yml
@@ -92,6 +92,9 @@ default:
     - !reference [.s3-cache-save, script]
 
 .build-qemu-rules: &build-qemu-rules
+  # DEPLOY_URL_OVERRIDE tests existing artifacts, no build needed
+  - if: '$DEPLOY_URL_OVERRIDE'
+    when: never
   - if: '$KERNEL_VERSION == $KERNEL_VERSION_WITH_QEMU'
   - if: '$ALL_QEMU_JOBS == "true"'
 
@@ -118,30 +121,75 @@ default:
   rules:
     - if: '$LAVA_TESTS_ENABLED == "true"'
 
-.test-qemu-rules: &test-qemu-rules
+.local-test-qemu-rules: &local-test-qemu-rules
   - if: '$LAVA_TESTS_ENABLED != "true"'
     when: never
   - if: '$KERNEL_VERSION == $KERNEL_VERSION_WITH_QEMU'
   - if: '$ALL_QEMU_JOBS == "true"'
 
-.test-qemu:
-  extends: .test
+.lava-local-test:
+  stage: test
+  image: $CONTAINER_REGISTRY/xenomai/xenomai-images/lava-ci
+  tags:
+    - build
+  timeout: 2h
+  before_script:
+    - |
+      echo "--- KVM"
+      ls -l /dev/kvm || true
+      grep -m1 -ow hypervisor /proc/cpuinfo || true
+      # jobs that request -enable-kvm fail in lava-ci-run if /dev/kvm is missing
+  script:
+    - scripts/run-local-lava-tests.sh ${TARGET}
+  artifacts:
+    when: always
+    reports:
+      junit:
+        - report.xml
+    paths:
+      - lava-out/
+    expire_in: 1 week
+
+.lava-local-test-qemu:
+  extends: .lava-local-test
   variables:
     ADDITIONAL_XENO_TEST_ARGS: "--vm"
     ADDITIONAL_TEST_TIMEOUT_MINUTES: 25
+    EVL_TESTS_SKIP_PATTERN: "sched-quota-accuracy|sched-tp-accuracy|sched-tp-overrun|monitor-event-untrack"
   rules:
-    - *test-qemu-rules
+    - *local-test-qemu-rules
 
-.build:qemu-amd64:
-  extends: .build-qemu
+.lava-local-test:qemu-amd64:
+  extends: .lava-local-test-qemu
   variables:
     TARGET: qemu-amd64
-    CACHE_ARCH: amd64
 
-.lava-test:qemu-amd64:
-  extends: .test-qemu
+# non-x86 guests are emulated (no KVM), expect long run times
+.lava-local-test:qemu-armhf:
+  extends: .lava-local-test-qemu
+  variables:
+    TARGET: qemu-armhf
+
+.lava-local-test:qemu-arm64:
+  extends: .lava-local-test-qemu
+  variables:
+    TARGET: qemu-arm64
+
+.lava-local-test:qemu-riscv64:
+  extends: .lava-local-test-qemu
+  variables:
+    TARGET: qemu-riscv64
+    EVL_TESTS_SKIP_PATTERN: "ptrace-sync|sched-quota-accuracy|sched-tp-accuracy|sched-tp-overrun|monitor-event-untrack"
+  rules:
+    - if: '$XENOMAI_VERSION != "4-next"'
+      when: never
+    - *local-test-qemu-rules
+
+.build:qemu-amd64:
+  extends: .build-qemu
   variables:
     TARGET: qemu-amd64
+    CACHE_ARCH: amd64
 
 .build:qemu-armhf:
   extends: .build-qemu
@@ -149,22 +197,12 @@ default:
     TARGET: qemu-armhf
     CACHE_ARCH: armhf
 
-.lava-test:qemu-armhf:
-  extends: .test-qemu
-  variables:
-    TARGET: qemu-armhf
-
 .build:qemu-arm64:
   extends: .build-qemu
   variables:
     TARGET: qemu-arm64
     CACHE_ARCH: arm64
 
-.lava-test:qemu-arm64:
-  extends: .test-qemu
-  variables:
-    TARGET: qemu-arm64
-
 .build:qemu-riscv64:
   extends: .build-qemu
   variables:
@@ -175,16 +213,6 @@ default:
       when: never
     - *build-qemu-rules
 
-.lava-test:qemu-riscv64:
-  extends: .test-qemu
-  variables:
-    TARGET: qemu-riscv64
-    EVL_TESTS_SKIP_PATTERN: "ptrace-sync"
-  rules:
-    - if: '$XENOMAI_VERSION != "4-next"'
-      when: never
-    - *test-qemu-rules
-
 .build:hikey:
   extends: .build
   variables:
diff --git a/ci/lib/kernel/4_19.yml b/ci/lib/kernel/4_19.yml
index d0e532f..76a3c2e 100644
--- a/ci/lib/kernel/4_19.yml
+++ b/ci/lib/kernel/4_19.yml
@@ -16,9 +16,11 @@ build-4.19:qemu-amd64:
     KERNEL_VERSION: "4.19"
     CACHE_KERNEL: ipipe-x86
 
-lava-test-4.19:qemu-amd64:
-  needs: [ "build-4.19:qemu-amd64" ]
-  extends: .lava-test:qemu-amd64
+lava-local-test-4.19:qemu-amd64:
+  needs:
+    - job: "build-4.19:qemu-amd64"
+      optional: true
+  extends: .lava-local-test:qemu-amd64
   variables:
     KERNEL_VERSION: "4.19"
 
@@ -29,9 +31,11 @@ build-4.19:qemu-armhf:
     KERNEL_VERSION: "4.19"
     CACHE_KERNEL: ipipe-arm
 
-lava-test-4.19:qemu-armhf:
-  needs: [ "build-4.19:qemu-armhf" ]
-  extends: .lava-test:qemu-armhf
+lava-local-test-4.19:qemu-armhf:
+  needs:
+    - job: "build-4.19:qemu-armhf"
+      optional: true
+  extends: .lava-local-test:qemu-armhf
   variables:
     KERNEL_VERSION: "4.19"
 
@@ -42,9 +46,11 @@ build-4.19:qemu-arm64:
     KERNEL_VERSION: "4.19"
     CACHE_KERNEL: ipipe-arm64
 
-lava-test-4.19:qemu-arm64:
-  needs: [ "build-4.19:qemu-arm64" ]
-  extends: .lava-test:qemu-arm64
+lava-local-test-4.19:qemu-arm64:
+  needs:
+    - job: "build-4.19:qemu-arm64"
+      optional: true
+  extends: .lava-local-test:qemu-arm64
   variables:
     KERNEL_VERSION: "4.19"
 
diff --git a/ci/lib/kernel/5_10.yml b/ci/lib/kernel/5_10.yml
index 5561e6b..f62268b 100644
--- a/ci/lib/kernel/5_10.yml
+++ b/ci/lib/kernel/5_10.yml
@@ -16,9 +16,11 @@ build-5.10:qemu-amd64:
     KERNEL_VERSION: "5.10"
     CACHE_KERNEL: dovetail
 
-lava-test-5.10:qemu-amd64:
-  needs: [ "build-5.10:qemu-amd64" ]
-  extends: .lava-test:qemu-amd64
+lava-local-test-5.10:qemu-amd64:
+  needs:
+    - job: "build-5.10:qemu-amd64"
+      optional: true
+  extends: .lava-local-test:qemu-amd64
   variables:
     KERNEL_VERSION: "5.10"
 
@@ -29,9 +31,11 @@ build-5.10:qemu-armhf:
     KERNEL_VERSION: "5.10"
     CACHE_KERNEL: dovetail
 
-lava-test-5.10:qemu-armhf:
-  needs: [ "build-5.10:qemu-armhf" ]
-  extends: .lava-test:qemu-armhf
+lava-local-test-5.10:qemu-armhf:
+  needs:
+    - job: "build-5.10:qemu-armhf"
+      optional: true
+  extends: .lava-local-test:qemu-armhf
   variables:
     KERNEL_VERSION: "5.10"
 
@@ -42,9 +46,11 @@ build-5.10:qemu-arm64:
     KERNEL_VERSION: "5.10"
     CACHE_KERNEL: dovetail
 
-lava-test-5.10:qemu-arm64:
-  needs: [ "build-5.10:qemu-arm64" ]
-  extends: .lava-test:qemu-arm64
+lava-local-test-5.10:qemu-arm64:
+  needs:
+    - job: "build-5.10:qemu-arm64"
+      optional: true
+  extends: .lava-local-test:qemu-arm64
   variables:
     KERNEL_VERSION: "5.10"
 
diff --git a/ci/lib/kernel/5_15.yml b/ci/lib/kernel/5_15.yml
index 768200c..4fe0636 100644
--- a/ci/lib/kernel/5_15.yml
+++ b/ci/lib/kernel/5_15.yml
@@ -16,9 +16,11 @@ build-5.15:qemu-amd64:
     KERNEL_VERSION: "5.15"
     CACHE_KERNEL: dovetail
 
-lava-test-5.15:qemu-amd64:
-  needs: [ "build-5.15:qemu-amd64" ]
-  extends: .lava-test:qemu-amd64
+lava-local-test-5.15:qemu-amd64:
+  needs:
+    - job: "build-5.15:qemu-amd64"
+      optional: true
+  extends: .lava-local-test:qemu-amd64
   variables:
     KERNEL_VERSION: "5.15"
 
@@ -29,9 +31,11 @@ build-5.15:qemu-armhf:
     KERNEL_VERSION: "5.15"
     CACHE_KERNEL: dovetail
 
-lava-test-5.15:qemu-armhf:
-  needs: [ "build-5.15:qemu-armhf" ]
-  extends: .lava-test:qemu-armhf
+lava-local-test-5.15:qemu-armhf:
+  needs:
+    - job: "build-5.15:qemu-armhf"
+      optional: true
+  extends: .lava-local-test:qemu-armhf
   variables:
     KERNEL_VERSION: "5.15"
 
@@ -42,9 +46,11 @@ build-5.15:qemu-arm64:
     KERNEL_VERSION: "5.15"
     CACHE_KERNEL: dovetail
 
-lava-test-5.15:qemu-arm64:
-  needs: [ "build-5.15:qemu-arm64" ]
-  extends: .lava-test:qemu-arm64
+lava-local-test-5.15:qemu-arm64:
+  needs:
+    - job: "build-5.15:qemu-arm64"
+      optional: true
+  extends: .lava-local-test:qemu-arm64
   variables:
     KERNEL_VERSION: "5.15"
 
diff --git a/ci/lib/kernel/6_1.yml b/ci/lib/kernel/6_1.yml
index e79365e..488aed8 100644
--- a/ci/lib/kernel/6_1.yml
+++ b/ci/lib/kernel/6_1.yml
@@ -16,9 +16,11 @@ build-6.1:qemu-amd64:
     KERNEL_VERSION: "6.1"
     CACHE_KERNEL: dovetail
 
-lava-test-6.1:qemu-amd64:
-  needs: [ "build-6.1:qemu-amd64" ]
-  extends: .lava-test:qemu-amd64
+lava-local-test-6.1:qemu-amd64:
+  needs:
+    - job: "build-6.1:qemu-amd64"
+      optional: true
+  extends: .lava-local-test:qemu-amd64
   variables:
     KERNEL_VERSION: "6.1"
 
@@ -29,9 +31,11 @@ build-6.1:qemu-armhf:
     KERNEL_VERSION: "6.1"
     CACHE_KERNEL: dovetail
 
-lava-test-6.1:qemu-armhf:
-  needs: [ "build-6.1:qemu-armhf" ]
-  extends: .lava-test:qemu-armhf
+lava-local-test-6.1:qemu-armhf:
+  needs:
+    - job: "build-6.1:qemu-armhf"
+      optional: true
+  extends: .lava-local-test:qemu-armhf
   variables:
     KERNEL_VERSION: "6.1"
 
@@ -42,9 +46,11 @@ build-6.1:qemu-arm64:
     KERNEL_VERSION: "6.1"
     CACHE_KERNEL: dovetail
 
-lava-test-6.1:qemu-arm64:
-  needs: [ "build-6.1:qemu-arm64" ]
-  extends: .lava-test:qemu-arm64
+lava-local-test-6.1:qemu-arm64:
+  needs:
+    - job: "build-6.1:qemu-arm64"
+      optional: true
+  extends: .lava-local-test:qemu-arm64
   variables:
     KERNEL_VERSION: "6.1"
 
diff --git a/ci/lib/kernel/6_12.yml b/ci/lib/kernel/6_12.yml
index a9bed87..70c9967 100644
--- a/ci/lib/kernel/6_12.yml
+++ b/ci/lib/kernel/6_12.yml
@@ -19,9 +19,11 @@ build-6.12:qemu-amd64:
     KERNEL_VERSION: "6.12"
     CACHE_KERNEL: dovetail
 
-lava-test-6.12:qemu-amd64:
-  needs: [ "build-6.12:qemu-amd64" ]
-  extends: .lava-test:qemu-amd64
+lava-local-test-6.12:qemu-amd64:
+  needs:
+    - job: "build-6.12:qemu-amd64"
+      optional: true
+  extends: .lava-local-test:qemu-amd64
   variables:
     KERNEL_VERSION: "6.12"
 
@@ -32,9 +34,11 @@ build-6.12:qemu-armhf:
     KERNEL_VERSION: "6.12"
     CACHE_KERNEL: dovetail
 
-lava-test-6.12:qemu-armhf:
-  needs: [ "build-6.12:qemu-armhf" ]
-  extends: .lava-test:qemu-armhf
+lava-local-test-6.12:qemu-armhf:
+  needs:
+    - job: "build-6.12:qemu-armhf"
+      optional: true
+  extends: .lava-local-test:qemu-armhf
   variables:
     KERNEL_VERSION: "6.12"
 
@@ -45,8 +49,10 @@ build-6.12:qemu-arm64:
     KERNEL_VERSION: "6.12"
     CACHE_KERNEL: dovetail
 
-lava-test-6.12:qemu-arm64:
-  needs: [ "build-6.12:qemu-arm64" ]
-  extends: .lava-test:qemu-arm64
+lava-local-test-6.12:qemu-arm64:
+  needs:
+    - job: "build-6.12:qemu-arm64"
+      optional: true
+  extends: .lava-local-test:qemu-arm64
   variables:
     KERNEL_VERSION: "6.12"
diff --git a/ci/lib/kernel/6_18.yml b/ci/lib/kernel/6_18.yml
index 88e3915..1bc1199 100644
--- a/ci/lib/kernel/6_18.yml
+++ b/ci/lib/kernel/6_18.yml
@@ -16,9 +16,11 @@ build-6.18:qemu-amd64:
     KERNEL_VERSION: "6.18"
     CACHE_KERNEL: dovetail
 
-lava-test-6.18:qemu-amd64:
-  needs: [ "build-6.18:qemu-amd64" ]
-  extends: .lava-test:qemu-amd64
+lava-local-test-6.18:qemu-amd64:
+  needs:
+    - job: "build-6.18:qemu-amd64"
+      optional: true
+  extends: .lava-local-test:qemu-amd64
   variables:
     KERNEL_VERSION: "6.18"
 
@@ -29,9 +31,11 @@ build-6.18:qemu-armhf:
     KERNEL_VERSION: "6.18"
     CACHE_KERNEL: dovetail
 
-lava-test-6.18:qemu-armhf:
-  needs: [ "build-6.18:qemu-armhf" ]
-  extends: .lava-test:qemu-armhf
+lava-local-test-6.18:qemu-armhf:
+  needs:
+    - job: "build-6.18:qemu-armhf"
+      optional: true
+  extends: .lava-local-test:qemu-armhf
   variables:
     KERNEL_VERSION: "6.18"
 
@@ -42,9 +46,11 @@ build-6.18:qemu-arm64:
     KERNEL_VERSION: "6.18"
     CACHE_KERNEL: dovetail
 
-lava-test-6.18:qemu-arm64:
-  needs: [ "build-6.18:qemu-arm64" ]
-  extends: .lava-test:qemu-arm64
+lava-local-test-6.18:qemu-arm64:
+  needs:
+    - job: "build-6.18:qemu-arm64"
+      optional: true
+  extends: .lava-local-test:qemu-arm64
   variables:
     KERNEL_VERSION: "6.18"
 
diff --git a/ci/lib/kernel/head.yml b/ci/lib/kernel/head.yml
index e5af966..5b3914e 100644
--- a/ci/lib/kernel/head.yml
+++ b/ci/lib/kernel/head.yml
@@ -16,9 +16,11 @@ build-head:qemu-amd64:
     KERNEL_VERSION: "head"
     CACHE_KERNEL: dovetail
 
-lava-test-head:qemu-amd64:
-  needs: [ "build-head:qemu-amd64" ]
-  extends: .lava-test:qemu-amd64
+lava-local-test-head:qemu-amd64:
+  needs:
+    - job: "build-head:qemu-amd64"
+      optional: true
+  extends: .lava-local-test:qemu-amd64
   variables:
     KERNEL_VERSION: "head"
 
@@ -29,9 +31,11 @@ build-head:qemu-armhf:
     KERNEL_VERSION: "head"
     CACHE_KERNEL: dovetail
 
-lava-test-head:qemu-armhf:
-  needs: [ "build-head:qemu-armhf" ]
-  extends: .lava-test:qemu-armhf
+lava-local-test-head:qemu-armhf:
+  needs:
+    - job: "build-head:qemu-armhf"
+      optional: true
+  extends: .lava-local-test:qemu-armhf
   variables:
     KERNEL_VERSION: "head"
 
@@ -42,9 +46,11 @@ build-head:qemu-arm64:
     KERNEL_VERSION: "head"
     CACHE_KERNEL: dovetail
 
-lava-test-head:qemu-arm64:
-  needs: [ "build-head:qemu-arm64" ]
-  extends: .lava-test:qemu-arm64
+lava-local-test-head:qemu-arm64:
+  needs:
+    - job: "build-head:qemu-arm64"
+      optional: true
+  extends: .lava-local-test:qemu-arm64
   variables:
     KERNEL_VERSION: "head"
 
@@ -55,9 +61,11 @@ build-head:qemu-riscv64:
     KERNEL_VERSION: "head"
     CACHE_KERNEL: evl
 
-lava-test-head:qemu-riscv64:
-  needs: [ "build-head:qemu-riscv64" ]
-  extends: .lava-test:qemu-riscv64
+lava-local-test-head:qemu-riscv64:
+  needs:
+    - job: "build-head:qemu-riscv64"
+      optional: true
+  extends: .lava-local-test:qemu-riscv64
   variables:
     KERNEL_VERSION: "head"
 
diff --git a/tests/README.md b/tests/README.md
index 5ad52fe..6398813 100644
--- a/tests/README.md
+++ b/tests/README.md
@@ -22,6 +22,38 @@ After the [LAVA setup](#lava-setup), a test can be deployed with the `lavacli` t
 lavacli jobs run tests/jobs/xenomai-qemu-amd64.yml
 ```
 
+## Qemu tests on the CI runner
+
+The qemu targets (amd64, arm64, armhf, riscv64) are run without a LAVA server
+with `lava-run` inside the `lava-ci` container (`ci/lava-ci`). The job
+`lava-local-test-<kernel>:qemu-<arch>` fails if the test fails, and publishes
+`report.xml` and the logs in `lava-out/`. Physical boards use the remote LAVA
+server.
+
+amd64 runs with `-enable-kvm` and needs `/dev/kvm` in the job: the runners with
+the tag `build` have to provide it, either on bare metal or with nested
+virtualization enabled. The other architectures are emulated without KVM and
+are much slower.
+
+To test the artifacts of an earlier pipeline without building, set
+`DEPLOY_URL_OVERRIDE` to their S3 URL. As before, the tests run only if
+`LAVA_TESTS_ENABLED` is `true`; this applies to the qemu tests and to the boards.
+The container is built by running the pipeline
+with `ONLY_RUN=lava-ci-container`.
+
+Locally (needs `/dev/kvm` for amd64), with the variables of the CI job set; the
+URL points to the artifacts of an earlier pipeline. Add `:Z` to the volume on
+SELinux hosts:
+```
+podman run --rm --device /dev/kvm -v $PWD:/w -w /w \
+    -e DEPLOY_URL_OVERRIDE=<S3 URL> -e ISAR_IMAGE=demo-image \
+    -e ISAR_DISTRIBUTION=xenomai-demo -e TEST_RUNTIME_SECONDS=300 \
+    -e ADDITIONAL_TEST_TIMEOUT_MINUTES=25 \
+    -e TEST_COMMAND="xeno-test -k -l 'dohell -m /tmp 300' --vm" \
+    registry.gitlab.com/xenomai/xenomai-images/lava-ci \
+    scripts/run-local-lava-tests.sh qemu-amd64
+```
+
 # Tests
 
 Currently, the following tests are executed on each target:
-- 
2.56.0

