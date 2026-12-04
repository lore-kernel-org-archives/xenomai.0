Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.83.68
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796387678;
	b=RUkQVlud6guGgzZLa0GEG9lsZ+GHpJ3bzAeqpJKjqpZpjcn44LIQx1BEI8yZXsSj2Ws+
	 xEax1dBjtB01XkQarCp2c+XB29uT9hrQ5b1WoM3StHPoczufJiajztxWXesAlAqhawiJO
	 /Xzhh7iy3XhN8Mk1bpyF+EQsHcaVTeBPMgO3XRUCbiLteKvP99J1AJHB8nQx14MJRQnkM
	 J81IRGOm7ADXvTbStPfVpVTrRDwEQfn27UJSBz96zfgK6g7wcnKYohWeqdE3Jogn1W+Ka
	 1ATx+MbPkHDR3T7Ra1WxAAo0x9JOt3cM2Zx1I3w/RtdHAufBnyseEKynvo3p2X0wWhQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796387678;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:
	 Content-Transfer-Encoding:Content-Type:X-ClientProxiedBy:MIME-Version:
	 X-MS-TrafficTypeDiagnostic:X-MS-PublicTrafficType:client-request-id:
	 request-id:X-MS-Office365-Filtering-Correlation-Id:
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
	bh=oFOn/dAwyphlInFxsttTJyBxV5VqLdpvnpekPHiTpWE=;
	b=zYv8ourBAiKOk0CmCBdTA+VIqMuUiHnpto4pcPkao+jigA2m3EKz/RcfVNuES3+a6OGH
	 MU/j7Q3JsRkTwWi4aol9H0ZD/5XwEpQP7aeRkDhAPLd3uW1lpxmg+Mo0njbR9B6MbOimr
	 Xm0RWon3a0WFFhzEF4JV280SKzxaS+DkuVCVw/NSv6cv6cqFJUZlFi2d09pV4zkT1rH82
	 DWmJT4StQEIdfxiTb6ZghJChpVGPcQi7Jv4f+/RtGf8vegiuZL4RjVf8BVfr4yvlqaqnx
	 xQ9yk3AIWvSkImBIZextvLXchk8XLDqVVP5QACVpNftUlTQ+9gkO5W4PdaNPMDibaNA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=siemens.com;
	spf=pass smtp.mailfrom=siemens.com;
	dkim=pass header.d=siemens.com header.i=@siemens.com header.a=rsa-sha256 header.s=selector2 header.b=PJS5fsSZ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.83.68
Received: from GVXPR05CU001.outbound.protection.outlook.com (mail-swedencentralazon11013068.outbound.protection.outlook.com [52.101.83.68])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2A81E606A32D
	for <xenomai@lists.linux.dev>; Fri,  4 Dec 2026 12:34:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2A81E606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=siemens.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=siemens.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=siemens.com header.i=@siemens.com header.a=rsa-sha256 header.s=selector2 header.b=PJS5fsSZ
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=aKpnwhSMCEkwaXhVn30H5ZgbZM20HYu3vIiykokeZPA7AmX8mn4NPFn94XBavjo88rOP3l1PnYA4JqKqMWUUVzk2o4hXMBxXnhrqjJNbjsp/XPu0rJZbmZfPtEKhEfGv1TDkMwns/JGSetSXBi4JBpqWjlHz5tspbouY33TmSPZ7UcSp2hN8BXKVytCwaIImGIeRwjnhXd0MTPBFL8Z4wYo54VMj/ZrluY1WeHWYhk5WN+4l6qzJesV9cEnL6OS9GADPhTVzVQiTK3L95UL47nqAh8sqXmvWuW3G8RNSFoT3tju/Tu5Yyxg5DCTQcHGqrrRr2r91N1j8PTfW8u37BA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=oFOn/dAwyphlInFxsttTJyBxV5VqLdpvnpekPHiTpWE=;
 b=YeVADE2U/UDLefrzhW7GR9xJTY4xskBHMqUU08agXNY6TpFHM1nDgvTYAKz9Nc5jB0y6mjgZxuUs09GYKQ1yBWyT0CZLv50HNSAEu4kRxNae0Vcy3eIVmMXxKun6s0ewl38Z/7efwi/YPXcakHQturZn0V12XrSteltXV0VBqDl9nueE7b+fc0zfYIvcBPzybADgMejMGKvjnG0KIMHPzttCWeEMc7aGeLZO74hQGm+b3Yi3XcpH+ZNE64KnsjQI/tyYZSrcElofcZ3zNDbXAT3FMWoGEw8Ojy5XTBAI82vkzx2pbPp7EZInxE19dl5RsojKADlC7kZabNyDtRyJ3A==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=siemens.com; dmarc=pass action=none header.from=siemens.com;
 dkim=pass header.d=siemens.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=siemens.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=oFOn/dAwyphlInFxsttTJyBxV5VqLdpvnpekPHiTpWE=;
 b=PJS5fsSZ3j80sKF3twfabB8D5GZ92tQ9kXQ/nd7/650B6463AE+GAgGESpjwzveseMnpU5CsSe/iCSi5JEyeaf7ClieODOka7gVLoKT0NEaYXDVtmWH05h32G09D4gI/+DM2txPswOyXVJFAi7yeHL4xIELKsD7yUaZ36z9Ek7oHZxAZ1nduHVG+EMaHjzfkhTV006AVE+O2AlffGFQr39ZHn9HFuRkf4viYFLjy0GXpdSW07b7BcSjtntjbpYpFgGIE8oCvYmAzHNjg3txSY0rWq/fW7icuA3fuuzpEtSnij46jDsDzfPko5bW7dDEevmNzlc9uao30X/dzlrXiMA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=siemens.com;
Received: from DB8PR10MB3178.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:10:113::12)
 by VI1PR10MB3294.EURPRD10.PROD.OUTLOOK.COM with HTTP via P2P; Fri, 4 Dec 2026
 12:34:33 +0000
Received: from DB8PR10MB3178.EURPRD10.PROD.OUTLOOK.COM
 ([fe80::ae26:d131:7cff:4001]) by DB8PR10MB3178.EURPRD10.PROD.OUTLOOK.COM
 ([fe80::ae26:d131:7cff:4001%3]) with mapi id 15.21.0688.009; Fri, 4 Dec 2026
 12:34:33 +0000
From: Quirin Gylstorff <quirin.gylstorff@siemens.com>
To: xenomai@lists.linux.dev
Cc: jan.kiszka@siemens.com
Subject: [xenomai-images][PATCH v3 3/3] ci: run QEMU tests with lava-run on the runner
Date: Fri,  4 Dec 2026 13:34:24 +0100
Message-ID: <20261204123424.78279-4-quirin.gylstorff@siemens.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261204123424.78279-1-quirin.gylstorff@siemens.com>
References: <20261204123424.78279-1-quirin.gylstorff@siemens.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: FR4P281CA0441.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:c6::10) To DB8PR10MB3178.EURPRD10.PROD.OUTLOOK.COM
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
X-MS-TrafficTypeDiagnostic: DB8PR10MB3178:EE_|VI1PR10MB3294:EE_
X-MS-PublicTrafficType: Email
client-request-id: a2184568-8bd5-4f95-948b-9abf51654c3c
request-id: d8185a18-ed38-4228-4030-08df5202f2d5
X-MS-Office365-Filtering-Correlation-Id: d8185a18-ed38-4228-4030-08df5202f2d5
X-MS-Exchange-AtpMessageProperties: SA
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|23010399003|376014|366016|6133799003|18002099003|22082099003|55112099003|11063799006|10067099003|261028144727099003|56012099006|261026121527099003|261026140227099003|261021123027099003|261022075727099003|261009223027099003|261021121427099003|261102123227099003|261022115727099003|261022105027099003;
X-Microsoft-Antispam-Message-Info:
	z9ZpbfxeaZRtX71S4avubsKsom58hIBPZjAPNuNhzDYP7RUUaPNjEAuLQ2Iy0AlUhFrno96Pv1BLjzgDKWrJUyB47S4s2aq+Ig6MsZoyozJg5TannOapEAu9dmQroz/y5BWaxq6pCFWHsIQOT1JMpe5IGKu3laAC7jLPghC2bDgHh/jYP0pC098O7b7q6/5opo3kMvVSYpV6dQPL/H2vnlBrzltZ3zU4cQ3SJRptPWP1ix3zOJGnPUoy8Aka6GXRKmIswl4ssWxt4slro8uY66Grlr+wDpTuTSO1M8MoGs3mVKdzpgAjuZMQI5wK2pWwHcCcoqWXpX52lhnm3mcPGIKHJM57H1pQX14auX0+O6/fPWKEXOLbTVO/2bvkYPmsrJNSCelG+KGXPaC0h5SVv2pMkXeEVqqRjImeCAlJrCoWsgziVdPiO5LX3zK3bAC2Cbi2fQ/G7EJ8NptUnVW9iuMAbiGmTQeWz7NLLkQLAmZpLwYYni9PEl0JVxcBlTMFEBvIHsGKMAs99MLwRR6jdPlUr3u0TRtlMS3yPjXkzZa9F/asgEQN3nQzq0rKRIMhi8SDA/nbqg6QhZERx1hkhmfezLaSf3RyM2urJw222DY1G4tVR+oG2fQjYwAfXIet
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(23010399003)(376014)(366016)(6133799003)(18002099003)(22082099003)(55112099003)(11063799006)(10067099003)(261028144727099003)(56012099006)(261026121527099003)(261026140227099003)(261021123027099003)(261022075727099003)(261009223027099003)(261021121427099003)(261102123227099003)(261022115727099003)(261022105027099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?o08WJVeFRn2OdpAh3x4++fy3aPY8lbCab2OLQIPiU/7P24hlpQ3hSO3K0z9f?=
 =?us-ascii?Q?9vQMUFnamLP2Ug+fE5CPbrdpz/8XYoJraJL0Q30SAuo59rIRyrudaI109svG?=
 =?us-ascii?Q?CGTE+FyiD1IXIFAwXOqp3Jp4btvufPJXYFsamSTNrCJv9PBlUFDt5r2p+F+a?=
 =?us-ascii?Q?AbU4KWn40zb7h2rrkbzl4TVBTJ7t9WP+XTVHIkD2Jtq50pcz7dP9fEGIzsW7?=
 =?us-ascii?Q?I/YQwEXTmo7XrS5EioGLxZro+VUDD8L0ILzjGeXmvnvZyuOuSRqc92JKKVdz?=
 =?us-ascii?Q?vkeRgKB9Mm4FLZSWZIdcTrlUdVHaMDP/LpFbRC3yYZsJCeCV/2sWoFuYKuQv?=
 =?us-ascii?Q?zWt0d/G1L+rE+iISA54lZTCXAA8yXrCxVK7Ib7Al7gJLnuW7YBATh1Q6iL+4?=
 =?us-ascii?Q?+aoxoXWApBtnaqZStZCw2Wm6Nh4W0Juo6IHtnFUcen5u/gkrSmWgLsVnXCso?=
 =?us-ascii?Q?b7gwU0V1CVjaPmvDXap0/rz/cFaTjCAr8jYMuLqIxEl0ruCSUE6Qjin9Nr9E?=
 =?us-ascii?Q?xxrdxhXv/PL5fbpi3m8Yp00Kt0sVyraDwtGyx2PD5vP690fAzrRnaDMHklo+?=
 =?us-ascii?Q?CJuwrdmtjfFt9PgmjZOhwQnxOmCUyCltGT3TKT0+4PSEhUiSpWRzstmrUgrQ?=
 =?us-ascii?Q?anVE+JqG0MDtVWFJfHkYWVoRcjCK6SKnaJHCE4DLNMPeYABFP7t1WwsYOPds?=
 =?us-ascii?Q?sEBGwNbOUGFESs5dFzfBTnVDeHLPFaFHm4NX6AVxa4HVVrIYx6bTOg/LNE8l?=
 =?us-ascii?Q?rJ/KkjswVWZzvw6v+yp4wbhDUoRtMlzwDJS2CYx1/aifjGeALWVtsiuZxB/C?=
 =?us-ascii?Q?bKGipxRUJVQ4z5RDhGlbxAH3kdtscC1ZHvI1FlG6WK2yopeGDYx2XXqN1XX3?=
 =?us-ascii?Q?+VHUAegGnXeUX0EHbkpWWKX61B9Tr6ScNtGdEF6KlJ6pwHcHl/WUo6F9GfDm?=
 =?us-ascii?Q?4k76M3zOMAXGKhYUbTIWD5GLEWO8P3VJ6mUE0t27kyjGMEYa1Do8lkmQHQBe?=
 =?us-ascii?Q?bltW/DHzHqV687P8wYsTJ5sSLhfXLDy5u3QAycdAw7baeR5B1vdFcSywbPb6?=
 =?us-ascii?Q?kTVThhXq4sujK8rJQJsADvqgLxasd+ci3Qs8hjD/nMx4GIsX2VJX548seirI?=
 =?us-ascii?Q?kBLFzIt/k7Pyg2yGJlyvyF/yz0oshGR4mGdZa7HPXBIJBVovZOvVPQchCEH8?=
 =?us-ascii?Q?Xv488dhdfO245LN7LzpFvtze3g2wEPqfSA+AUguFGvoTHgvLYE2Uw9l8AP0T?=
 =?us-ascii?Q?v8377naX/y/l1BEJwqi+qhOHdasywHsPBgMen6O/Bs6MvmWR8VHrLyYhQym2?=
 =?us-ascii?Q?C6ajDyqE7LVDzJWLDbtqyI4/2BV8B5bqx7eJQzgBosqj56PNILSGA/mIfsEJ?=
 =?us-ascii?Q?NNxCzh3/oHC0tu1GUfIoHfs1GObe8RL7br6YnSiv5dV29N5tUghKl71AUpzE?=
 =?us-ascii?Q?rRMWPvnFA20qgXM+f7r8Dzt2I1UY7ggKlWOqpGoqRl6UCARM5vgaDhtQuXZX?=
 =?us-ascii?Q?9lz1vuok8lMD+1RK2087bFrmLupTeGKtQpmIq7ja/5bdMAkGw/mLVFfdDiND?=
 =?us-ascii?Q?6m8fJljf3i4m15zUy7x8VplkC11RsOD/R/xuqhcj2A4C4Llx6E/LYZTLK4iq?=
 =?us-ascii?Q?xEhrWscCcqHG0GFJNQM3GGtRiECrAh7jol9ouQhCZqqqqKxsHPmC9N1FAGzI?=
 =?us-ascii?Q?qk0fsTf0jeXBATt72fXw9cMGTKcfWOnteJnl8EDxyTx2PTv4MxZzQfhVyklI?=
 =?us-ascii?Q?9o2xjgyNyGEYVWxjF19TKOIOthArDlc=3D?=
X-OriginatorOrg: siemens.com
X-MS-Exchange-CrossTenant-Network-Message-Id: d8185a18-ed38-4228-4030-08df5202f2d5
X-MS-Exchange-CrossTenant-AuthSource: DB8PR10MB3178.EURPRD10.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 04 Dec 2026 12:34:32.9531
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 38ae3bcd-9579-4fd4-adda-b42e1495d55a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: BhANFlVozKzEI1q3kGMalurAmdsybAUig0vsOlllYWVxCc7jp++N3FR1UCGKp6ClNlZRay09fN/cDJwDEhIJSHSQRKoYnmZGKmx+UmxkC8I=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: VI1PR10MB3294

The QEMU jobs are unstable on the shared LAVA workers. In addition, only
two QEMU instances are available in the LAVA lab and its workers are
often busy with other jobs, so the QEMU tests wait a long time for
results and slow down the pipeline runs.

Replace the lava-test jobs of the QEMU targets (amd64, arm64, armhf and
riscv64) with lava-local-test jobs, which run the same job definitions
in the lavacli container on the CI runner. The jobs keep the rules of the
removed jobs, including LAVA_TESTS_ENABLED and the kernel selection with
KERNEL_VERSION_WITH_QEMU. Results are published as JUnit report and logs.
The boards still use the remote LAVA server.

Infrastructure requirement: the amd64 test runs with -enable-kvm and needs
/dev/kvm in the job.

Signed-off-by: Quirin Gylstorff <quirin.gylstorff@siemens.com>
---
 ci/lib/gitlab-ci-base.yml | 82 +++++++++++++++++++++++++--------------
 ci/lib/kernel/4_19.yml    | 12 +++---
 ci/lib/kernel/5_10.yml    | 12 +++---
 ci/lib/kernel/5_15.yml    | 12 +++---
 ci/lib/kernel/6_1.yml     | 12 +++---
 ci/lib/kernel/6_12.yml    | 12 +++---
 ci/lib/kernel/6_18.yml    | 12 +++---
 ci/lib/kernel/head.yml    | 16 ++++----
 tests/README.md           | 32 +++++++++++++++
 9 files changed, 129 insertions(+), 73 deletions(-)

diff --git a/ci/lib/gitlab-ci-base.yml b/ci/lib/gitlab-ci-base.yml
index dbc3e26..ce56e32 100644
--- a/ci/lib/gitlab-ci-base.yml
+++ b/ci/lib/gitlab-ci-base.yml
@@ -118,30 +118,74 @@ default:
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
+  image: $CONTAINER_REGISTRY/xenomai/xenomai-images/lavacli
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
+    EVL_TESTS_SKIP_PATTERN: "ptrace-sync"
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
@@ -149,22 +193,12 @@ default:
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
@@ -175,16 +209,6 @@ default:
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
index d0e532f..175be39 100644
--- a/ci/lib/kernel/4_19.yml
+++ b/ci/lib/kernel/4_19.yml
@@ -16,9 +16,9 @@ build-4.19:qemu-amd64:
     KERNEL_VERSION: "4.19"
     CACHE_KERNEL: ipipe-x86
 
-lava-test-4.19:qemu-amd64:
+lava-local-test-4.19:qemu-amd64:
   needs: [ "build-4.19:qemu-amd64" ]
-  extends: .lava-test:qemu-amd64
+  extends: .lava-local-test:qemu-amd64
   variables:
     KERNEL_VERSION: "4.19"
 
@@ -29,9 +29,9 @@ build-4.19:qemu-armhf:
     KERNEL_VERSION: "4.19"
     CACHE_KERNEL: ipipe-arm
 
-lava-test-4.19:qemu-armhf:
+lava-local-test-4.19:qemu-armhf:
   needs: [ "build-4.19:qemu-armhf" ]
-  extends: .lava-test:qemu-armhf
+  extends: .lava-local-test:qemu-armhf
   variables:
     KERNEL_VERSION: "4.19"
 
@@ -42,9 +42,9 @@ build-4.19:qemu-arm64:
     KERNEL_VERSION: "4.19"
     CACHE_KERNEL: ipipe-arm64
 
-lava-test-4.19:qemu-arm64:
+lava-local-test-4.19:qemu-arm64:
   needs: [ "build-4.19:qemu-arm64" ]
-  extends: .lava-test:qemu-arm64
+  extends: .lava-local-test:qemu-arm64
   variables:
     KERNEL_VERSION: "4.19"
 
diff --git a/ci/lib/kernel/5_10.yml b/ci/lib/kernel/5_10.yml
index 5561e6b..9406ede 100644
--- a/ci/lib/kernel/5_10.yml
+++ b/ci/lib/kernel/5_10.yml
@@ -16,9 +16,9 @@ build-5.10:qemu-amd64:
     KERNEL_VERSION: "5.10"
     CACHE_KERNEL: dovetail
 
-lava-test-5.10:qemu-amd64:
+lava-local-test-5.10:qemu-amd64:
   needs: [ "build-5.10:qemu-amd64" ]
-  extends: .lava-test:qemu-amd64
+  extends: .lava-local-test:qemu-amd64
   variables:
     KERNEL_VERSION: "5.10"
 
@@ -29,9 +29,9 @@ build-5.10:qemu-armhf:
     KERNEL_VERSION: "5.10"
     CACHE_KERNEL: dovetail
 
-lava-test-5.10:qemu-armhf:
+lava-local-test-5.10:qemu-armhf:
   needs: [ "build-5.10:qemu-armhf" ]
-  extends: .lava-test:qemu-armhf
+  extends: .lava-local-test:qemu-armhf
   variables:
     KERNEL_VERSION: "5.10"
 
@@ -42,9 +42,9 @@ build-5.10:qemu-arm64:
     KERNEL_VERSION: "5.10"
     CACHE_KERNEL: dovetail
 
-lava-test-5.10:qemu-arm64:
+lava-local-test-5.10:qemu-arm64:
   needs: [ "build-5.10:qemu-arm64" ]
-  extends: .lava-test:qemu-arm64
+  extends: .lava-local-test:qemu-arm64
   variables:
     KERNEL_VERSION: "5.10"
 
diff --git a/ci/lib/kernel/5_15.yml b/ci/lib/kernel/5_15.yml
index 768200c..5f87b51 100644
--- a/ci/lib/kernel/5_15.yml
+++ b/ci/lib/kernel/5_15.yml
@@ -16,9 +16,9 @@ build-5.15:qemu-amd64:
     KERNEL_VERSION: "5.15"
     CACHE_KERNEL: dovetail
 
-lava-test-5.15:qemu-amd64:
+lava-local-test-5.15:qemu-amd64:
   needs: [ "build-5.15:qemu-amd64" ]
-  extends: .lava-test:qemu-amd64
+  extends: .lava-local-test:qemu-amd64
   variables:
     KERNEL_VERSION: "5.15"
 
@@ -29,9 +29,9 @@ build-5.15:qemu-armhf:
     KERNEL_VERSION: "5.15"
     CACHE_KERNEL: dovetail
 
-lava-test-5.15:qemu-armhf:
+lava-local-test-5.15:qemu-armhf:
   needs: [ "build-5.15:qemu-armhf" ]
-  extends: .lava-test:qemu-armhf
+  extends: .lava-local-test:qemu-armhf
   variables:
     KERNEL_VERSION: "5.15"
 
@@ -42,9 +42,9 @@ build-5.15:qemu-arm64:
     KERNEL_VERSION: "5.15"
     CACHE_KERNEL: dovetail
 
-lava-test-5.15:qemu-arm64:
+lava-local-test-5.15:qemu-arm64:
   needs: [ "build-5.15:qemu-arm64" ]
-  extends: .lava-test:qemu-arm64
+  extends: .lava-local-test:qemu-arm64
   variables:
     KERNEL_VERSION: "5.15"
 
diff --git a/ci/lib/kernel/6_1.yml b/ci/lib/kernel/6_1.yml
index e79365e..daac943 100644
--- a/ci/lib/kernel/6_1.yml
+++ b/ci/lib/kernel/6_1.yml
@@ -16,9 +16,9 @@ build-6.1:qemu-amd64:
     KERNEL_VERSION: "6.1"
     CACHE_KERNEL: dovetail
 
-lava-test-6.1:qemu-amd64:
+lava-local-test-6.1:qemu-amd64:
   needs: [ "build-6.1:qemu-amd64" ]
-  extends: .lava-test:qemu-amd64
+  extends: .lava-local-test:qemu-amd64
   variables:
     KERNEL_VERSION: "6.1"
 
@@ -29,9 +29,9 @@ build-6.1:qemu-armhf:
     KERNEL_VERSION: "6.1"
     CACHE_KERNEL: dovetail
 
-lava-test-6.1:qemu-armhf:
+lava-local-test-6.1:qemu-armhf:
   needs: [ "build-6.1:qemu-armhf" ]
-  extends: .lava-test:qemu-armhf
+  extends: .lava-local-test:qemu-armhf
   variables:
     KERNEL_VERSION: "6.1"
 
@@ -42,9 +42,9 @@ build-6.1:qemu-arm64:
     KERNEL_VERSION: "6.1"
     CACHE_KERNEL: dovetail
 
-lava-test-6.1:qemu-arm64:
+lava-local-test-6.1:qemu-arm64:
   needs: [ "build-6.1:qemu-arm64" ]
-  extends: .lava-test:qemu-arm64
+  extends: .lava-local-test:qemu-arm64
   variables:
     KERNEL_VERSION: "6.1"
 
diff --git a/ci/lib/kernel/6_12.yml b/ci/lib/kernel/6_12.yml
index a9bed87..e9fb79e 100644
--- a/ci/lib/kernel/6_12.yml
+++ b/ci/lib/kernel/6_12.yml
@@ -19,9 +19,9 @@ build-6.12:qemu-amd64:
     KERNEL_VERSION: "6.12"
     CACHE_KERNEL: dovetail
 
-lava-test-6.12:qemu-amd64:
+lava-local-test-6.12:qemu-amd64:
   needs: [ "build-6.12:qemu-amd64" ]
-  extends: .lava-test:qemu-amd64
+  extends: .lava-local-test:qemu-amd64
   variables:
     KERNEL_VERSION: "6.12"
 
@@ -32,9 +32,9 @@ build-6.12:qemu-armhf:
     KERNEL_VERSION: "6.12"
     CACHE_KERNEL: dovetail
 
-lava-test-6.12:qemu-armhf:
+lava-local-test-6.12:qemu-armhf:
   needs: [ "build-6.12:qemu-armhf" ]
-  extends: .lava-test:qemu-armhf
+  extends: .lava-local-test:qemu-armhf
   variables:
     KERNEL_VERSION: "6.12"
 
@@ -45,8 +45,8 @@ build-6.12:qemu-arm64:
     KERNEL_VERSION: "6.12"
     CACHE_KERNEL: dovetail
 
-lava-test-6.12:qemu-arm64:
+lava-local-test-6.12:qemu-arm64:
   needs: [ "build-6.12:qemu-arm64" ]
-  extends: .lava-test:qemu-arm64
+  extends: .lava-local-test:qemu-arm64
   variables:
     KERNEL_VERSION: "6.12"
diff --git a/ci/lib/kernel/6_18.yml b/ci/lib/kernel/6_18.yml
index 88e3915..18ec6cf 100644
--- a/ci/lib/kernel/6_18.yml
+++ b/ci/lib/kernel/6_18.yml
@@ -16,9 +16,9 @@ build-6.18:qemu-amd64:
     KERNEL_VERSION: "6.18"
     CACHE_KERNEL: dovetail
 
-lava-test-6.18:qemu-amd64:
+lava-local-test-6.18:qemu-amd64:
   needs: [ "build-6.18:qemu-amd64" ]
-  extends: .lava-test:qemu-amd64
+  extends: .lava-local-test:qemu-amd64
   variables:
     KERNEL_VERSION: "6.18"
 
@@ -29,9 +29,9 @@ build-6.18:qemu-armhf:
     KERNEL_VERSION: "6.18"
     CACHE_KERNEL: dovetail
 
-lava-test-6.18:qemu-armhf:
+lava-local-test-6.18:qemu-armhf:
   needs: [ "build-6.18:qemu-armhf" ]
-  extends: .lava-test:qemu-armhf
+  extends: .lava-local-test:qemu-armhf
   variables:
     KERNEL_VERSION: "6.18"
 
@@ -42,9 +42,9 @@ build-6.18:qemu-arm64:
     KERNEL_VERSION: "6.18"
     CACHE_KERNEL: dovetail
 
-lava-test-6.18:qemu-arm64:
+lava-local-test-6.18:qemu-arm64:
   needs: [ "build-6.18:qemu-arm64" ]
-  extends: .lava-test:qemu-arm64
+  extends: .lava-local-test:qemu-arm64
   variables:
     KERNEL_VERSION: "6.18"
 
diff --git a/ci/lib/kernel/head.yml b/ci/lib/kernel/head.yml
index e5af966..8572e8c 100644
--- a/ci/lib/kernel/head.yml
+++ b/ci/lib/kernel/head.yml
@@ -16,9 +16,9 @@ build-head:qemu-amd64:
     KERNEL_VERSION: "head"
     CACHE_KERNEL: dovetail
 
-lava-test-head:qemu-amd64:
+lava-local-test-head:qemu-amd64:
   needs: [ "build-head:qemu-amd64" ]
-  extends: .lava-test:qemu-amd64
+  extends: .lava-local-test:qemu-amd64
   variables:
     KERNEL_VERSION: "head"
 
@@ -29,9 +29,9 @@ build-head:qemu-armhf:
     KERNEL_VERSION: "head"
     CACHE_KERNEL: dovetail
 
-lava-test-head:qemu-armhf:
+lava-local-test-head:qemu-armhf:
   needs: [ "build-head:qemu-armhf" ]
-  extends: .lava-test:qemu-armhf
+  extends: .lava-local-test:qemu-armhf
   variables:
     KERNEL_VERSION: "head"
 
@@ -42,9 +42,9 @@ build-head:qemu-arm64:
     KERNEL_VERSION: "head"
     CACHE_KERNEL: dovetail
 
-lava-test-head:qemu-arm64:
+lava-local-test-head:qemu-arm64:
   needs: [ "build-head:qemu-arm64" ]
-  extends: .lava-test:qemu-arm64
+  extends: .lava-local-test:qemu-arm64
   variables:
     KERNEL_VERSION: "head"
 
@@ -55,9 +55,9 @@ build-head:qemu-riscv64:
     KERNEL_VERSION: "head"
     CACHE_KERNEL: evl
 
-lava-test-head:qemu-riscv64:
+lava-local-test-head:qemu-riscv64:
   needs: [ "build-head:qemu-riscv64" ]
-  extends: .lava-test:qemu-riscv64
+  extends: .lava-local-test:qemu-riscv64
   variables:
     KERNEL_VERSION: "head"
 
diff --git a/tests/README.md b/tests/README.md
index 214d55b..e4e4505 100644
--- a/tests/README.md
+++ b/tests/README.md
@@ -22,6 +22,38 @@ After the [LAVA setup](#lava-setup), a test can be deployed with the `lavacli` t
 lavacli jobs run tests/jobs/xenomai-qemu-amd64.yml
 ```
 
+## Qemu tests on the CI runner
+
+The qemu targets (amd64, arm64, armhf, riscv64) are run without a LAVA server
+with `lava-run` inside the `lavacli` container (`ci/lava-ci`). The job
+`lava-local-test-<kernel>:qemu-<arch>` fails if the test fails, and publishes
+`report.xml` and the logs in `lava-out/`. Physical boards use the remote LAVA
+server.
+
+amd64 runs with `-enable-kvm` and needs `/dev/kvm` in the job: the runners with
+the tag `build` have to provide it, either on bare metal or with nested
+virtualization enabled. The other architectures are emulated without KVM and
+are much slower.
+
+As before, the tests run only if `LAVA_TESTS_ENABLED` is `true`; this applies
+to the qemu tests and to the boards.
+The container is built by running the pipeline
+with `ONLY_RUN=lavacli-container`.
+
+Locally (needs `/dev/kvm` for amd64), with the variables of the CI job set; the
+pipeline id and build identifier select the artifacts of an earlier pipeline. Add `:Z` to the volume on
+SELinux hosts:
+```
+podman run --rm --device /dev/kvm -v $PWD:/w -w /w \
+    -e CI_PIPELINE_ID=<id> -e BUILD_IDENTIFIER=<identifier> \
+    -e ISAR_IMAGE=demo-image \
+    -e ISAR_DISTRIBUTION=xenomai-demo -e TEST_RUNTIME_SECONDS=300 \
+    -e ADDITIONAL_TEST_TIMEOUT_MINUTES=25 \
+    -e TEST_COMMAND="xeno-test -k -l 'dohell -m /tmp 300' --vm" \
+    registry.gitlab.com/xenomai/xenomai-images/lavacli \
+    scripts/run-local-lava-tests.sh qemu-amd64
+```
+
 # Tests
 
 Currently, the following tests are executed on each target:
-- 
2.56.0

