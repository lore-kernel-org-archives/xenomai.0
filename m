Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.162.52
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796387676;
	b=dTKEWLQY9Uy5ykzNG/IkR5L1I70OPEmMmJR42ULVH6GGrbb8eRy3xygnid9yNijNtEQh
	 lT+4KHobb07y2duRsm2kNADJ8yAYI4cUKz4bEwws8QcLGC9698pWEqJXbc2wDJgLyjvMo
	 c+12SsndhRcwGiEftOCajH2owp9dgRr+M0EPb/oj6ej1sPatKNsVHlt4SLXHz8vcksMFw
	 nWvWFNY8h/5HG6ERvIQtDSZesAtUx7qzyKgmuisZvqADHaFQCFku8Mo0bNiAvqSUhpVue
	 XaePCvHV8iy6hnKR2CAKKd/7tn8SAhnt9UPBUtfqLAeRrrHKG1C2ehbC5lI0feu0nrQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796387676;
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
	bh=pGjrV0SPv+B7yMQ0BEaLuDyklMTMEl6s52w5H0qlH8E=;
	b=baoWbde6YECH6nKJI2+eNrX/YMjDilTIGPzWtAkQ2ppFONWmGt3pfkAYRcBCZyT9Xqy+
	 D8z9RZfR5PB/rWSRHHIK1KmFuNQr+9MKP7tL8JFiaHSkIGh4XqdTVxVtJmft8hKGBjVa1
	 G4XvP7V3osfxE+dFlq6obcyklP3aSp4rbqDjhJ62IpHhKHWbDh1BWbylIBgT5Xbb9f6FS
	 iPN5mL1Ww/+EGV2ZYP/ZZcnQZ0yJeX4IwgFKZpHoMe89N0tHThOIBDUFpVyNHnWETuHOZ
	 GBPm7eJNa0cxWCTbyS+NpQ1xxLPaWK2X7HWGrk0OU8jsJMRx84SBR514n3B4LZcaxqQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=siemens.com;
	spf=pass smtp.mailfrom=siemens.com;
	dkim=pass header.d=siemens.com header.i=@siemens.com header.a=rsa-sha256 header.s=selector2 header.b=lUZrSoZs;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.162.52
Received: from PA4PR04CU001.outbound.protection.outlook.com (mail-francecentralazon11013052.outbound.protection.outlook.com [40.107.162.52])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1DEC5606A332
	for <xenomai@lists.linux.dev>; Fri,  4 Dec 2026 12:34:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1DEC5606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=siemens.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=siemens.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=siemens.com header.i=@siemens.com header.a=rsa-sha256 header.s=selector2 header.b=lUZrSoZs
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=sqJrfBJZDVoda3lDlGMLH8YbAeC/YeQjIwzbOtUnxS+vlhoscPTEqr//DrfEsJ+cmifbSYROqOBf/orkGrOEQAIMMXlBcLdpVUrtYmtLXlgPhus38B72RI4iu01IJLH9sZ3ka4HPT9u4XdVc4zDfi5ZcWs3bua3a7IOwu6IrIv16qHH2nEJAf3HW4qtcUWC1AEeYqtOpUeWEBydkqXGTXcthfoacAtGlAr3Y6pczT3T7YpSX++eOiAph8lFi5cBcYQuuD09I/7biC18SnzmvmKQCLZQy3Aa0+1ovf2ZirG6kFEp9HkEs33zPz5d3QNl1hwMscPSpukW4LqcGLtrhSQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=pGjrV0SPv+B7yMQ0BEaLuDyklMTMEl6s52w5H0qlH8E=;
 b=D2zUMX5K3M6iGfMMTA2NLUGVeB0ZSH1D/malFDptTQjFBIz1CGUcE7UQSNnS1XxEOE+5ZgoLw78mHnbZagt7tmqUnN72Y1u063LnwmjlyX4kE7sL/GCJTXeIOEOF9dM4zvb/ZZ55gBes+mVLEJTrJCiOH/OG2ve1ofPgZugWpxDlr5GgRbNtUO04l7LMpwm1pGynBBekwWbfel009kkpz7YPxMFMpvHvBmVxhNixyC6MKqXjV7EUK+sYwhmUSXOHWdPQCZaqSI4KQrcMJB+esKRw3HKXFLSbGjFaeR+cMwuzDNcqcLbNytOT3LDc+XB8B6t0dx9BarNA3Fs3jNIs2g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=siemens.com; dmarc=pass action=none header.from=siemens.com;
 dkim=pass header.d=siemens.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=siemens.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=pGjrV0SPv+B7yMQ0BEaLuDyklMTMEl6s52w5H0qlH8E=;
 b=lUZrSoZsWVTYBlpHkF8xt10D8ANL6tjilSbTsAA/FqxqB3mGeFNXG/yWHYfe5QdEV7poPtgpaOki/Ez0hK/xoD2QPLts6o2B7eaMICUDb1V58MR6hhQ8/eiKWMlAG+jjVMjH/HxfcL3VsImcTR/Juise9l9IG75yJRIu7uRgkkVABYu/QDWw90TZTsGQF8nYTgpZiDhPXUI8N64LanffdRhejKE2RC3GoTwUd5IKTVtgwvZLCuVn6zMisHWiftSkn7e8PXbeew0/44FA0M4nfAtYHSwYjNUwsNJCuX9a5pzPORtUPq9S25HzB4Xzbo19ldP1GgsAMO6j0VY4fH8taw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=siemens.com;
Received: from DB8PR10MB3178.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:10:113::12)
 by WA4PR10MB605662.EURPRD10.PROD.OUTLOOK.COM with HTTP via P2P; Fri, 4 Dec
 2026 12:34:32 +0000
Received: from DB8PR10MB3178.EURPRD10.PROD.OUTLOOK.COM
 ([fe80::ae26:d131:7cff:4001]) by DB8PR10MB3178.EURPRD10.PROD.OUTLOOK.COM
 ([fe80::ae26:d131:7cff:4001%3]) with mapi id 15.21.0688.009; Fri, 4 Dec 2026
 12:34:32 +0000
From: Quirin Gylstorff <quirin.gylstorff@siemens.com>
To: xenomai@lists.linux.dev
Cc: jan.kiszka@siemens.com
Subject: [xenomai-images][PATCH v3 2/3] scripts: add run-local-lava-tests.sh
Date: Fri,  4 Dec 2026 13:34:23 +0100
Message-ID: <20261204123424.78279-3-quirin.gylstorff@siemens.com>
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
X-MS-TrafficTypeDiagnostic: DB8PR10MB3178:EE_|WA4PR10MB605662:EE_
X-MS-PublicTrafficType: Email
client-request-id: 05bc1773-9a59-4af1-98ce-16fb5bdf8987
request-id: b5c9fe41-2b11-44cd-aa22-08df5202f28d
X-MS-Office365-Filtering-Correlation-Id: b5c9fe41-2b11-44cd-aa22-08df5202f28d
X-MS-Exchange-AtpMessageProperties: SA
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|1800799024|23010399003|376014|55112099003|10067099003|261022113327099003|56012099006|261021123027099003|261102123227099003|261021133027099003|261021121427099003|261022105027099003|261022075727099003|261102130727099003|261026135527099003|261021135927099003|11063799006|261021130227099003|261022115727099003|261026140227099003|261026121527099003|261009223027099003|261028144727099003|261026130827099003|22082099003|18002099003|6133799003;
X-Microsoft-Antispam-Message-Info:
	zEZ6LkpSEyXByuvLSf1fROE1Fqnc4PIyR8v3LlVzGgGls38VrvjFusBW24nEHAlaI3sYyjdSS55Xtnh9HZ8CtokwVhZS9zvgV3aocHTv9PlLL3zkDmQWtJ5DWrSiiHw2hFB2OVZqM6PCVTYnbLgRs8oyv3u0TSz4+KkBx/u40r8w4CxJLl/Bp9ajxCG7/CF1Rs5192eOn77vp41Q/bzm1iTH400zpxPTz4vRNnmvXAmyg1phc6tqj5gnT8GPKiFTbVA82uit/I4nUSO2mR+uIBC6wt4xDrK+RgG6DH2OG4snakfp/2R1gc/SaAxAmnTU8JocrUBrcQzyvTfqXHPSNp4oHACDVOYq0uT+Knzb62rfNQ84hGJtgeddU5k1VDSQluJUg/N1xD4I+od6evBc2YP/bSmgOhi5AYWNUU+pPR1o0Uc9CwlMOvbNCpgQlFwdd8W7h4cW+vpU8Odyk1FwKtq/io9ZvRc1+kzQkBEzXmP6Jnqjf8/mNwPXay+KH6WV153FgPMAPzGMb3Bhp//4PRnoIhteg1oZs6bE2Nr5JUdpcU6bnF7+a5LOjc5U5BnlNKzvInHTHXDo12dEKvYbfR9g9JoC9ZzyyK5lm2up9sk=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(366016)(1800799024)(23010399003)(376014)(55112099003)(10067099003)(261022113327099003)(56012099006)(261021123027099003)(261102123227099003)(261021133027099003)(261021121427099003)(261022105027099003)(261022075727099003)(261102130727099003)(261026135527099003)(261021135927099003)(11063799006)(261021130227099003)(261022115727099003)(261026140227099003)(261026121527099003)(261009223027099003)(261028144727099003)(261026130827099003)(22082099003)(18002099003)(6133799003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?xrpyJpOoNk6xWNoiv0/H5gv0oEgV1c/hPw0ckoIHHoy3PqW5AXaiEVaFXzmm?=
 =?us-ascii?Q?PjpqkRrHWRbgUbF/ZBHRIoSf63HDrwCvjQoed6Mwu3pPIx2I+KCMeZyD2mdp?=
 =?us-ascii?Q?6zkMFcXDvWgAIDTPx2BqtVmQrWUb/fnHBqTffM81M6fPxe7YXVJV2rJCCGAU?=
 =?us-ascii?Q?1Vl4w4vgh0/Jx9R+MqSwXyAXcdAj+GptWKfAeKJdqIfulE8HhWv+VZaa101V?=
 =?us-ascii?Q?KrUL8ki4+Om1Ehm5sD4g0mqgCoPHygwxi+IIAn+pcH96bmQ/AYsTksDjYypO?=
 =?us-ascii?Q?Mg1jPek43w8QxZOrVL5SQbdCfLljG/R8x2NAzW52OxW0vJkc9jLsxxcShgRy?=
 =?us-ascii?Q?zKA6zw+QPWbVKGDm4GH3fS99AtwDLZtLnR1wyt8MxNLsYWJOOE3VbEmkBb12?=
 =?us-ascii?Q?FQR47idDihBKNlAbrXBDks2lMJsnQ9urXrrodOkJAU1xYsnImpgYQlAFIdhC?=
 =?us-ascii?Q?c9Cs1W36QCECH1p0bbLo6b2IrMGCKqbC78VYahtCY5LUvvwrn0ABbdDnh2Ba?=
 =?us-ascii?Q?OOUX7unGgmi6wMZ5y3EDsZI4EI2hW+GNVJuVLhwgw4lYYNmdHowkKEn45T9e?=
 =?us-ascii?Q?DySLWYMLbRdmtWtN3sW27IEQ8TsUvMlVrIjGQBuxAiuBLbfVViXxGG7ACIEi?=
 =?us-ascii?Q?Txv5W7JWkz+yOlHZdWFNfaSm+tV1WEj8n7E8S69bDnM6VpI234cn9yGgJxXn?=
 =?us-ascii?Q?zHeGR+eefM5YfYKPNCOIPxGWe+kzgFEBzzudQ3r6NPNAjhr6RnkeAdict7xU?=
 =?us-ascii?Q?WRuxJjiQ79KdVmfhWKZHSjCFRIih7jSJYfeIqrlb+p6KMd51CQwYL6B3Iq8A?=
 =?us-ascii?Q?EsMzAKJkWHoHYLNg4N+rfCeMnZlgTKZy83IXLcn7wGXLzL+NB6G87JMk5n/W?=
 =?us-ascii?Q?8wirOyarNEI10jY0hMunXNP0k++JPHwyJbGaibW54SUZd5zDCcpbe851gMg1?=
 =?us-ascii?Q?PgwO6YoEE5rCN8O0xley0Gzv9v2h0YBvLqW/bsdXkV9GgkkVXS690CsoMoP1?=
 =?us-ascii?Q?BAjCCFuZnkCTcvzg9GEY2wqzI2APfepCrNqfmsKBzSLltpFiVYcwlLuPJ+o/?=
 =?us-ascii?Q?F83ZqLv8Ka+hbknBecvorQIet/GAUUxvOAi3Jnb3rXDQOtCpgmPJBGd0wEx7?=
 =?us-ascii?Q?U3HyPhJt0/9qR/kNnZx+w9i5w02fax+lOOyB3ecW/bCHrlayXt7NWWLKbQBZ?=
 =?us-ascii?Q?FQEjpxGLeIyaQQaLgpPXWnCyFneEqsxgKEaE06sy1P8v9pOspYwVG1v4PvIw?=
 =?us-ascii?Q?h4V5qC5/hpQ8fgdauP/j9EyaeoWu4mQNa5bYx7VMWO8PxN7Mnl+newq7qtTh?=
 =?us-ascii?Q?RCRzi4qm7POgPcULm2eESKE0biEus148cQ380xfZwU/DcOdCDfjglt+IEvgQ?=
 =?us-ascii?Q?Wf6TTw5D+h55w/G9id4mr1FC/9qnUhnTkh396Zype/zoJ3U4ylVT1jsF9n54?=
 =?us-ascii?Q?yJKkaCfx9vXPkpDvz8AbsrhYruZA6hLaDQX+cGTmIn2RUEGMI10I4bQr9qTK?=
 =?us-ascii?Q?rG4MALm56r7tfuhMM4oON8tIEe3YWMZPHkui6DSyJbnJ24+VPb0AKbXDyMJv?=
 =?us-ascii?Q?sqbJ+7+/RKIO5yLRAvdMVWmSaQh0tlC70VsyPaJBtv818kzh15RAH1leDyNa?=
 =?us-ascii?Q?0SbKOe6qghXczVzxU9ci0gr48eQlaruY5QFkxAIXqnOSFtJA0mHP9GFUzHY5?=
 =?us-ascii?Q?eE4i0hyvXazv78XKX28YD3qEo6PFNU9GIOl1iQSke+DV0JSjJRjjmk9wVlt/?=
 =?us-ascii?Q?MXHM67CIUtdB/baWM5sB9uCl+C1cfg4=3D?=
X-OriginatorOrg: siemens.com
X-MS-Exchange-CrossTenant-Network-Message-Id: b5c9fe41-2b11-44cd-aa22-08df5202f28d
X-MS-Exchange-CrossTenant-AuthSource: DB8PR10MB3178.EURPRD10.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 04 Dec 2026 12:34:32.3605
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 38ae3bcd-9579-4fd4-adda-b42e1495d55a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: uyLhIRw0y0Y/lFQRP3gpxy6XaahQMNIhuT3yq5330yDEzEpiZIxrIY2dqPHTxPbnFSoCCpxhpEvOOlSa2wU32kyLXkr5FJU7c+fDAnGHUiE=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: WA4PR10MB605662

The QEMU tests are to run on the CI runner instead of waiting for a
LAVA worker. Add a script that runs a job definition from tests/jobs
with lava-ci-run instead of submitting it to a LAVA server. The
environment is the same as for run-lava-tests.sh. The job file is
rendered with envsubst for the variables of the template only.

Boundary conditions: the script runs the job with lava-run on the
machine it is started on, without LAVA server and worker. It is limited
to QEMU jobs, as lava-ci-run only provides the QEMU device types and
the emulators in the lavacli container. Jobs for boards, e.g. the
Raspberry Pi, cannot be run with it, as the script cannot access the
hardware. Running them without a LAVA server would require a local
lava-worker with the board attached, which this script does not cover.

Signed-off-by: Quirin Gylstorff <quirin.gylstorff@siemens.com>
---
 scripts/run-local-lava-tests.sh | 52 +++++++++++++++++++++++++++++++++
 1 file changed, 52 insertions(+)
 create mode 100755 scripts/run-local-lava-tests.sh

diff --git a/scripts/run-local-lava-tests.sh b/scripts/run-local-lava-tests.sh
new file mode 100755
index 0000000..f84e592
--- /dev/null
+++ b/scripts/run-local-lava-tests.sh
@@ -0,0 +1,52 @@
+#!/bin/sh
+#
+# Xenomai Real-Time System
+#
+# Copyright (c) Siemens AG, 2026
+#
+# Authors:
+#  Quirin Gylstorff <quirin.gylstorff@siemens.com>
+#
+# SPDX-License-Identifier: MIT
+#
+# Run a LAVA qemu job definition from tests/jobs on this machine with
+# lava-run (see ci/lava-ci) instead of submitting it to a LAVA server.
+#
+set -e
+TARGET=$1
+if [ -z "${TARGET}" ]; then
+    echo "no target was given"
+    exit 1
+fi
+
+test_definition="tests/jobs/xenomai-${TARGET}.yml"
+if [ ! -f "${test_definition}" ]; then
+    echo "no test definition '${test_definition}' for target '${TARGET}'"
+    exit 1
+fi
+
+# S3 artifacts, same location as used by run-lava-tests.sh
+artifact_url="${LAVA_ARTIFACTS_URL:-https://d1a54g2tyy2hl.cloudfront.net/artifacts}"
+: "${CI_PIPELINE_ID:?CI_PIPELINE_ID is required}"
+: "${BUILD_IDENTIFIER:?BUILD_IDENTIFIER is required}"
+DEPLOY_URL="${artifact_url}/${CI_PIPELINE_ID}/${BUILD_IDENTIFIER}"
+export DEPLOY_URL
+
+: "${TEST_RUNTIME_SECONDS:?TEST_RUNTIME_SECONDS is required}"
+: "${ADDITIONAL_TEST_TIMEOUT_MINUTES:?ADDITIONAL_TEST_TIMEOUT_MINUTES is required}"
+TEST_TIMEOUT_MINUTES=$((TEST_RUNTIME_SECONDS / 60 + ADDITIONAL_TEST_TIMEOUT_MINUTES))
+export TEST_TIMEOUT_MINUTES
+export ISAR_IMAGE ISAR_DISTRIBUTION TARGET TEST_COMMAND
+
+echo "Deploy artifacts from '${DEPLOY_URL}'"
+
+tmp_dir=$(mktemp -d)
+trap 'rm -rf "${tmp_dir}"' EXIT
+job="${tmp_dir}/job_${TARGET}.yml"
+# only substitute the variables of the template, the job contains shell code
+envsubst '${DEPLOY_URL} ${TEST_TIMEOUT_MINUTES} ${ISAR_IMAGE} ${ISAR_DISTRIBUTION} ${TARGET} ${TEST_COMMAND}' \
+    < "${test_definition}" > "${job}"
+
+out_dir="${CI_PROJECT_DIR:-$PWD}"
+LAVA_OUT="${out_dir}/lava-out" JUNIT_REPORT="${out_dir}/report.xml" \
+    lava-ci-run "${job}"
-- 
2.56.0

