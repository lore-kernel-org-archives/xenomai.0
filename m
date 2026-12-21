Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.72.29
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797866704;
	b=DJbuG6lBIgXRn24ock72uZda1nGAZf5tQXJ4lYVGfMirO4baB5Rcle3qVrckX8y2P1JN
	 CyE8yIbgiKOx/wTJP6a2g9n94goeLFeM3PZMluwDlrXhpByvYYMDoG5x1YR6QWV1qVQRY
	 d54hN/V2GERWGHR+EUkATyL75IN+NEfqjFKNjd9PEVfLS2ep/KFsfWoDqxEpQ0yUclYXc
	 23Kghij5MX2iAUTVV4m4fE1MV6amNJ+qvb+y42k5BwlwoSbNHTXlZ3l+elANTzGCSr4II
	 QurRx2+0NZQmYPDFbhu+O+nY8z7WuNbAsRmfMLSs/emwgv8w09nt1/2Mf8PlJjAs4sA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797866704;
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
	bh=79v71jMJaaz697LjiBPFpxJ9MJ9M6tQXvqE1lTsNyTI=;
	b=lkQlo0E0R2QN6lPdnRSZew5Q5SCX+aDKIWPRlFT7mirhPq8Q1ZfQqEVV4YotYJ1j5G7h
	 +iBe6mGZTpT5k0N6MKq4RHi8TSRECjCpI9tjNg5LwTu4R+m5fvEmz5Og23o+yuXAU1zdr
	 yzw9YJOGwrCdg1VvMi3XcCx3f2Xiyo38Gu1Tj3uIZKTqTrXr4dmUn3ROffizHt2qVH29g
	 T5oi51oP4rnSzUA5R9t4EfLXZIEpeWbozRyBb+mwTJo2HNDubqeK0uOUbL2yw8zPQmhDq
	 iVUSvr2Ru+nIijYviKdWkgaJQXS+6DziN06yeSx6e7sge2wHZ5+GnIXxe0q1dUiS/+Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=siemens.com;
	spf=pass smtp.mailfrom=siemens.com;
	dkim=pass header.d=siemens.com header.i=@siemens.com header.a=rsa-sha256 header.s=selector2 header.b="A/fAQUR7";
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.72.29
Received: from AM0PR02CU008.outbound.protection.outlook.com (mail-westeuropeazon11013029.outbound.protection.outlook.com [52.101.72.29])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3C606606A31A
	for <xenomai@lists.linux.dev>; Mon, 21 Dec 2026 15:25:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3C606606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=siemens.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=siemens.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=siemens.com header.i=@siemens.com header.a=rsa-sha256 header.s=selector2 header.b=A/fAQUR7
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=sxFiYNUZW7d2n+onlnshP1O7QxSyZIH3MnCgWZ7iK8OVXU2hz71nd47ZdStR3EufH3rzqG5StHElxdCYVIyXSi7aYOwyVz6g7gbPiNf0p+u+M3Y+OJkv7JWkomZ3jJFqrvrxzINKDTR2KZcnUZy77Tl/SyR6giShc09rHLVcduTbvgSEm/dz9gYFpwp2r0l9ryE91o5uNr7yoxWPd9Lmdji4l/Zsl++S5KD/Lx1sG+DC5MXgYhtu2fxZ8FnvhkgxDsE/0S04OsS2+qsqZK8OmHNl0p4XbQ6+HRVUr7BsVVMrQz9J7HljXLIGOIVo5AobcWU3HITrVA/Uye6eHnoKAg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=79v71jMJaaz697LjiBPFpxJ9MJ9M6tQXvqE1lTsNyTI=;
 b=XugPYDR1WW1VGnHreIv+V4N9CSZqkszVFfMeUghtxDao6brOLBG/oeMKdgWjzhCJdNskxlnYkNtJjbf+7vJIHvAwLkgvufCjHjLWI7I9tn6mX7m9D/Tn7pV/PcoxIy7hRCfbwPkn4rscgenR/6pNA4IYntwEibg8tFVxktSQVw7kgfJ5n07xagSKGR8r81eG3O2F4zRylXFIkCWOYHfXAR9/+AuHpftSIBDaOH2f3z4g1Se3nrYYYva9nbfNDRvDdBLFP4TcUH1Zu0CEjgbv6RDTLPRm9EHiRWxHTM3qx21K3QT77JHVnLqTghNzEcaDpHI+gyluVIYSwukfkK+6VA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=siemens.com; dmarc=pass action=none header.from=siemens.com;
 dkim=pass header.d=siemens.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=siemens.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=79v71jMJaaz697LjiBPFpxJ9MJ9M6tQXvqE1lTsNyTI=;
 b=A/fAQUR7YRbjg1l8kYcyYA6LRQR6e/npbB8b5SjkMbZmzK3zZnqeeYNyrN3Nxr0RpGl7WjBL4qPtlgjc58IwbRbmhSHksYufXp7oALN4V7j++Qx9qVOaFzFqcvugftYxSsBvYQMYBMsnYqCzghk3DQc7C3CkK1OZgszb8IHzarcO+if4Pl3ksRmzEz/EswAIIe2Bj+jVOtZhVqrpYEiahAVOsxlwUWnEwPsUqSxerg50R7DGmv/DPgqAQRc6OLks/Izj9riuezZjYEmI1LyaErTQGAUjqapGvv2l3+fERwWlDC1AKOYLqd8V8UDTot19wfG8AOkN+rfJQyuYDl79GA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=siemens.com;
Received: from DB8PR10MB3178.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:10:113::12)
 by VI1PR10MB7714.EURPRD10.PROD.OUTLOOK.COM with HTTP via P2P; Mon, 21 Dec
 2026 15:24:58 +0000
Received: from DB8PR10MB3178.EURPRD10.PROD.OUTLOOK.COM
 ([fe80::ae26:d131:7cff:4001]) by DB8PR10MB3178.EURPRD10.PROD.OUTLOOK.COM
 ([fe80::ae26:d131:7cff:4001%2]) with mapi id 15.21.0731.011; Mon, 21 Dec 2026
 15:24:58 +0000
From: Quirin Gylstorff <quirin.gylstorff@siemens.com>
To: xenomai@lists.linux.dev
Cc: jan.kiszka@siemens.com
Subject: [PATCH v4 2/4] scripts: add run-qemu-lava-tests.sh
Date: Mon, 21 Dec 2026 16:24:49 +0100
Message-ID: <20261221152451.899315-3-quirin.gylstorff@siemens.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261221152451.899315-1-quirin.gylstorff@siemens.com>
References: <20261221152451.899315-1-quirin.gylstorff@siemens.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: FR4P281CA0085.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:cd::10) To DB8PR10MB3178.EURPRD10.PROD.OUTLOOK.COM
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
X-MS-TrafficTypeDiagnostic: DB8PR10MB3178:EE_|VI1PR10MB7714:EE_
X-MS-PublicTrafficType: Email
client-request-id: 7d035732-b637-4023-b0e5-07adcc3b0cb2
request-id: faebea4f-5371-4c28-c2cd-08df5f7692cd
X-MS-Office365-Filtering-Correlation-Id: faebea4f-5371-4c28-c2cd-08df5f7692cd
X-MS-Exchange-AtpMessageProperties: SA
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|1800799024|23010399003|376014|22082099003|18002099003|55112099003|10067099003|261021133027099003|261026130827099003|261021121427099003|261026121527099003|261102123227099003|261022105027099003|261028144727099003|261022115727099003|261021135927099003|261021130227099003|261021123027099003|261026140227099003|261026135527099003|261022075727099003|261102130727099003|261022113327099003|261009223027099003|56012099006|11063799006;
X-Microsoft-Antispam-Message-Info:
	JHNvnRVHkUdxMSQOv1l8hzmm80NxkpBWICnLeJBrRQc0GoyldDbvhq0OdfOnfrlVHpYWKdC+UzGHV6c1D5VnL2YSqYaRZwfTexVKzqTYzr8v/0jEWOHrwe8CFS3inxxFZdLNDXnfRrSw/jGw9E/oT74F9klc1dWPPkJOmlVxclvpQ/RSVm7x0jfntfv17/NlQQVrrhJ0n1UhMon1vNd8MR7NXXnwMrgxPKlytt9+NT2Di9G48r1EDU3MfcX3dim1lt3hKJVD2kr5SPSyQgZ5q1SkB++N3xiUwJ4EEijxBnN0YwkurbExz6Uz2HVzXMD2OyiDXVD7YAPJQBCFgLuy6ur43DZfhIeVu1ZuKG8rcHQUBj0QZOgvMlOAgVuJab76XpGwufA9iXlHDSyTHP1GOTk5rkKeiHAAFSWCFU/AW7v1LZgyslTh8rYWHwd4GQrhfIndG6PMbO9EpIFUi6Wh6sgN3hM/gCbbQYwafQ7KTJ9G6AR5ZXCQ0J4LW1ZA0tqXu5wN4hKS15FK48miYdfCE8Kqi+hc1Y+9Xhe1h7amzqOB+87x2QnRLFlVtzTS6s1uORppxh6RT+HSuXZFU98YtRK6qqPJhoQi3ASRoMRUpXKIr3JPIeda6/eEeeiLvkVv
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(366016)(1800799024)(23010399003)(376014)(22082099003)(18002099003)(55112099003)(10067099003)(261021133027099003)(261026130827099003)(261021121427099003)(261026121527099003)(261102123227099003)(261022105027099003)(261028144727099003)(261022115727099003)(261021135927099003)(261021130227099003)(261021123027099003)(261026140227099003)(261026135527099003)(261022075727099003)(261102130727099003)(261022113327099003)(261009223027099003)(56012099006)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?RFuCXwII1bIbhP3eXFxZQIC+jmD63NABK3nIEqTYKvIHeN7HCRhBOPmNu0Wy?=
 =?us-ascii?Q?uODQQbTfylbcy9HdRW9u7aORAumaAovoVG1sknGkmxmTlmGui4RIJ7xO3ZIO?=
 =?us-ascii?Q?ZxcG/HlEUIp0hIDv02fv0yuRPGK4unmuYIk4rx8qJAd8ZGLQk4fdV53TDUJf?=
 =?us-ascii?Q?QlQCqz9SmVxmuyTpnRMjCn2ki10gEQlNGnLh2Lr8xiUyCxB0mvrW9cFNya6y?=
 =?us-ascii?Q?qUhdl3I2bIxW8SI7NAyu8yF5lBKtaX4T9uQaMoJ4NvNKusNMFBwXtbTHLsk2?=
 =?us-ascii?Q?Iz2egOgdcaK/u+7KBz88r/bku0ZiuBC2AwKI1IrK6mWNY2aG4SCAK+N2OlqP?=
 =?us-ascii?Q?OLZI7EArdHWyjCbWLiK4Rk5O5A98eDZeMEO8v9/TQwdy9h47GnTnA+dCjXw1?=
 =?us-ascii?Q?I/mnCk3m0q3UANFXSKyS7koLJ6s8K8PslOW6T5LOXrjx60lOMhUFQ6wq8g7W?=
 =?us-ascii?Q?WXHqYacSA5jbDXOlF9UE4O3U3bprLyrd4pkYqze71WxZw796uaWp+9Ss/aqG?=
 =?us-ascii?Q?RW5jFERXooWBWYUuuYO28iqyIxeLlR9neY2EaTpeiNx2QxT5oTzh5p4PWLLV?=
 =?us-ascii?Q?zp0VGdig3bS9WaakMnJmv5A901yPM774jchjvq1pVkNFQymlZbcKuJG1LFo6?=
 =?us-ascii?Q?1oXjmbIIh0p/bLunn4WGQh+h6BxnM5MHoy+2O5nSOqWFAc0D1nHsyyEIUdHR?=
 =?us-ascii?Q?gA/5wMV+lwP5ZgQq1NR7gEkYM06puPRWkR7FDznHeKvsBQc68POj7FlQFeJu?=
 =?us-ascii?Q?pl0ubk8Un1ctLt+S8UTLeSWY4jJUHjG6c/T3AJ7tWIuDhi91ZkeJCpe/fdy/?=
 =?us-ascii?Q?BFStSG192j0Vs7sAcNlsknfZ0xwF20V5S6hH5ULep0FdN4ytVzkJ1Y9qd5SV?=
 =?us-ascii?Q?WkJNZ+CxcxPng2zjVPZ382wvrR24xKKBiErojNqCWmjskfSDAIeEmEwCQ5T1?=
 =?us-ascii?Q?33IklJ7sUKhW/3gGITFsPyTcHYUKF7tFCgPcq7AHpghEq14MYVvmJsazSHPy?=
 =?us-ascii?Q?zEQyFKw5XRZp0Qs08So/wHawL4KHz/y4McgqwcGemA5hgvj75BpXioh4XjOu?=
 =?us-ascii?Q?20cPlhIujy/p5MSELTytxUEXvNKTSicnf/tJVB4lJKe29wAA2NL/J7G9CoCv?=
 =?us-ascii?Q?azjqZp3dQqbtjJNtwc8fVNkoZBugpIFjzF1iwBuC96vroTjKg3DiD0Uv62FS?=
 =?us-ascii?Q?WsWgKwsPOA2exLxwL5J6S26cCmWp5AC44967rrT0xm/Rsh2nsBi6w7ovBhjz?=
 =?us-ascii?Q?glClR3YlLha1IFfhiPajGkRGx5RJf1EwevG84v5DcaGLt0YT1UtnLPCSlVKH?=
 =?us-ascii?Q?Jax4MIFdyZXKnMqcAy8Tcn3VqDhhaOZz3gcOOK/1qovo2k/kJsQ12IpLKG9A?=
 =?us-ascii?Q?djdOkvlkAQ26e9PcJ0JzQX3IETKtlil6DueuOb0YSMTwn/vaAWkf62Fpyfg2?=
 =?us-ascii?Q?D00zakM0DJl/AB09GsLgaL9w/kylN7HmyduUiAE29UZsSGY7EU5BThWy1jyv?=
 =?us-ascii?Q?eUCUNIKG+8p/z4urQKxj4zWjzoh8kZOD5RTtr1FgMllYIIXMeXgmgv2ab1sP?=
 =?us-ascii?Q?9uOTWuLGpXIg+oOUfqEcqx3cwr9b2t/waI6kTELEjLTd86av51eUIvy3oDqx?=
 =?us-ascii?Q?oVRy1RknGxmh3TtnK4ajxUV52DMloLcv/YCqwN4zNJUj7LM0jFUIYlIl7FqA?=
 =?us-ascii?Q?LdTWAehkIzsrlwGhNZtd3SDch8VwzhG4rBcCz+D6ax+Dy49rkYHXLjRS8yFU?=
 =?us-ascii?Q?W2YQDzOdGsvlSnPWoTpiAOzNpEUOAAY=3D?=
X-OriginatorOrg: siemens.com
X-MS-Exchange-CrossTenant-Network-Message-Id: faebea4f-5371-4c28-c2cd-08df5f7692cd
X-MS-Exchange-CrossTenant-AuthSource: DB8PR10MB3178.EURPRD10.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 21 Dec 2026 15:24:58.4964
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 38ae3bcd-9579-4fd4-adda-b42e1495d55a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: YKanLgUiCIeX0FgcTvpe8g1SoZUPTz8dobPuU9Pxsqrr85oNqqXPyeDzP2t1Le3rrMcPYPsyd/YlC6LpGMZSOTKMELUBBUkzNUsmjOs5oJM=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: VI1PR10MB7714

Run the QEMU test jobs on the CI runner instead of submitting them to
a LAVA worker. Boards cannot be run this way as they need hardware.

The script runs the job with lava-run on the machine it is started on,
without LAVA server and worker. It is limited to QEMU jobs, as the
lava-ci container only provides the QEMU device types and emulators.
Jobs for boards, e.g. the Raspberry Pi, would need a local lava-worker
with the board attached, which this script does not cover.

Signed-off-by: Quirin Gylstorff <quirin.gylstorff@siemens.com>
---
 scripts/run-qemu-lava-tests.sh | 52 ++++++++++++++++++++++++++++++++++
 1 file changed, 52 insertions(+)
 create mode 100755 scripts/run-qemu-lava-tests.sh

diff --git a/scripts/run-qemu-lava-tests.sh b/scripts/run-qemu-lava-tests.sh
new file mode 100755
index 0000000..78386d0
--- /dev/null
+++ b/scripts/run-qemu-lava-tests.sh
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
+    lava-qemu-ci-run "${job}"
-- 
2.56.1

