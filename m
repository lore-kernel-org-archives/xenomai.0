Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.83.38
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796993764;
	b=VAHPoZ1zxM/2hqFLAgeenKNhCOlBRQfUscdUntbcdfV/E5RV+NP6sZsfQ7vCSB+NdvUA
	 lEOHGyFGkad1Fawov38mKbPacsy3zmqs6a+KouON3ViFSBBbGztX69hPRSsswLdruvXYm
	 badP9OHVnzIhlFTaSDU32czFvp5XsLS8EXgDOy3caFuqt4xdTbs/hy5EIDYGlEFEJF6R7
	 FYlYfEIqaqwfVJGAvH5oynd08ARDqMXEJJNu+2K2wVqNZdwp6bYRwcBwxE/do645TRclz
	 cuoi63kJY8k0488YRu9/L1PFf4JJFQmiY8lk+CLhK3MlMuQ8CcR3sUqxF9xFpdvVuGA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796993764;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:
	 Content-Transfer-Encoding:Content-Type:X-ClientProxiedBy:MIME-Version:
	 X-MS-TrafficTypeDiagnostic:X-MS-PublicTrafficType:client-request-id:
	 request-id:X-MS-Office365-Filtering-Correlation-Id:
	 X-MS-Exchange-AtpMessageProperties:X-MS-Exchange-SenderADCheck:
	 X-MS-Exchange-AntiSpam-Relay:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:
	 X-MS-Exchange-AntiSpam-MessageData-1:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=CIoir+yV3nGx+uK99ObAGrp3kYHo50KSjkGBR1HaxYI=;
	b=amUpcrw4GwcSrisaSPE9rNEaf92q7U5s49PQ4tK1UlEjk5Tzr7IK16arrTNqufFIpN8p
	 7tjKOjNaPiK9wTVfB0wdA7TAfC439LuckGn7FHCpqHqWVNT1qMXUWv1knY2N7a1B5DYs6
	 VAX2UkjGoq4S4CaXCjcbWli+6QwlVUBI8LfF/3EKm7Jw5iSO05ZzJlCBDZJIXv21xKPic
	 fIUUSm+nS5oaOvA+BZUgDnBkY0bO07ob1U42VLS/BJMDNfhd/m7jq2T/q16Vc/MAcmFvo
	 PnrtS/5im8E5F3Q6k1qkBTl6ikOB2um4fIY+WWk5ce1I2KSFLLiw5H8RnoCYNFOsRbg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=siemens.com;
	spf=pass smtp.mailfrom=siemens.com;
	dkim=pass header.d=siemens.com header.i=@siemens.com header.a=rsa-sha256 header.s=selector2 header.b=Iazcnrxv;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.83.38
Received: from GVXPR05CU001.outbound.protection.outlook.com (mail-swedencentralazon11013038.outbound.protection.outlook.com [52.101.83.38])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BEEF8606A696
	for <xenomai@lists.linux.dev>; Fri, 11 Dec 2026 12:56:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BEEF8606A696
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=siemens.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=siemens.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=siemens.com header.i=@siemens.com header.a=rsa-sha256 header.s=selector2 header.b=Iazcnrxv
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=mbYLFYww1tk8YSWMyF2oT99eTtCFaDE0LuF59+6G1eW6TvVbAkOpsWUJ8+wQ39D3VCZlZ/CvELLUyvIIZ4EX8EyjZNUbYsBXF9PiVLA+GcaqUaI2E5TdaKv8bpMBNvHo5qOQbengDy+VgfxYJCPr7JuTKKOWC2t3qE0uU5mWFivh8eKUHfhNHJxbkrhwqYwQXrffCQYNDtPNEJFUYaWq+35kJsN/t3f+pjl2IGEibLtmHUF6MzxcZCkgepL14vOl0ngAflluMEJuc51S9Uxjk1wzn7U6ibKx7AlVj7H684QZzqWhFQ6Uus1751gX+Cmz1Y1z1q5k7uMshct2WVgCwg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=CIoir+yV3nGx+uK99ObAGrp3kYHo50KSjkGBR1HaxYI=;
 b=qyUPvCZb/aOmla3npUilRWPatE+PMpmvI0snHiCLXti/aZvG9Em5z0ySyeaKLoIG2S3OsyXBOuN0Z7XnM6yNSlC2X0qC1BvIWyxNbrxWmXxQDdrJawN/jZgknSG17TiIWZCmqztcntOhklIVKgrgKF7UzWTPwg7Zpg7WGta6MjUFShvP3DcKu1xNReKAvVJ4YEsi+ruvteHz+EjWbVEusxgN9seCV1N/zfDQyTRLBKfKuHj3+4zu2nMbN4CSUdGkcLN3WvKjz5YnwPb55S8Jk5cHeaEHZeBfEiGynOsji3Ai523MwTn/6UD720YvqQ5D0Xp6PVV0XLre7z3acD2zjQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=siemens.com; dmarc=pass action=none header.from=siemens.com;
 dkim=pass header.d=siemens.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=siemens.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=CIoir+yV3nGx+uK99ObAGrp3kYHo50KSjkGBR1HaxYI=;
 b=IazcnrxvmYxoNWG9kWITg5TW8JskKnhckPsptIPY3VAzuHgJ2yxqNHZ396wt46PpqBu8zcy8oiiKJkgpdPz6Ly0fHtqfHiPm8VOhD2ozaaK19JDelBDRPcuwyIiwHRrdwx9nhceoLVm+q+qUr9YpiBNxxEJUNhPTR+3lyewVfIh7QWoWOFdtu6t7Zjz0y/6rbJYXZaGH6VN0d++RElRzbH5oOimgsyge1vjghYOPidxln10mNrg2m5KpEHUWlg9bgtlk4TtUVabvvdH3rBJKKLWBQq5gDMZT3h9EBaD9KBpmBJotT3MorA18LFuBB1YL1a8o4wCXjV2mzr5SQO1N5g==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=siemens.com;
Received: from AM9PR10MB4992.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:20b:3dd::5)
 by DU0PR10MB6803.EURPRD10.PROD.OUTLOOK.COM with HTTP via P2P; Fri, 11 Dec
 2026 12:55:59 +0000
Received: from AM9PR10MB4992.EURPRD10.PROD.OUTLOOK.COM
 ([fe80::5f49:b0e9:d295:22d8]) by AM9PR10MB4992.EURPRD10.PROD.OUTLOOK.COM
 ([fe80::5f49:b0e9:d295:22d8%6]) with mapi id 15.21.0731.000; Fri, 11 Dec 2026
 12:55:59 +0000
From: Tobias Schaffner <tobias.schaffner@siemens.com>
To: xenomai@lists.linux.dev
Cc: Jan Kiszka <jan.kiszka@siemens.com>,
	Tobias Schaffner <tobias.schaffner@siemens.com>
Subject: [PATCH xenomai-images v2 3/4] scripts: add a worst-case latency report with a regression check
Date: Fri, 11 Dec 2026 13:56:20 +0100
Message-ID: <20261211125621.571369-4-tobias.schaffner@siemens.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261211125621.571369-1-tobias.schaffner@siemens.com>
References: <20261211125621.571369-1-tobias.schaffner@siemens.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: FR3P281CA0087.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:1f::9) To AM9PR10MB4992.EURPRD10.PROD.OUTLOOK.COM
 (2603:10a6:20b:3dd::5)
X-Mailing-List: xenomai@lists.linux.dev
List-Id: <xenomai.lists.linux.dev>
List-Post: <mailto:xenomai@lists.linux.dev>
List-Help: <mailto:xenomai+help@lists.linux.dev>
List-Subscribe: <mailto:xenomai+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:xenomai+unsubscribe@lists.linux.dev>
List-Owner: <mailto:xenomai+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: AM9PR10MB4992:EE_|DU0PR10MB6803:EE_
X-MS-PublicTrafficType: Email
client-request-id: 2556fa5e-0f9f-4d95-b08a-66a15554066e
request-id: 602cd237-b2bf-4e30-5df3-08df57861aa1
X-MS-Office365-Filtering-Correlation-Id: 602cd237-b2bf-4e30-5df3-08df57861aa1
X-MS-Exchange-AtpMessageProperties: SA
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|10070799003|1800799024|23010399003|366016|376014|18002099003|261021121427099003|22082099003|55112099003|10067099003|261022105027099003|261021130227099003|261028144727099003|261021123027099003|261022075727099003|261022113327099003|261022115727099003|261021133027099003|261021135927099003|261026135527099003|261026121527099003|261026140227099003|261026130827099003|261102123227099003|261009221227099003|261009223027099003|6133799003|56012099006|11063799006|3023799007;
X-Microsoft-Antispam-Message-Info:
	Sy/ZbFH7DJv82cDMWin4Z+BWl/o3exv9I2IlmdPZcZOtQ5gSnRRCFXqgK+4cSNxt/RuEm6b2mRQKRof1Pb5I/mEEY1qBBsr7ANCZsm7vtd7QY32v1q+cvJO0MHt97mujShUQe7naHjvELCU40jRtaBfF7Ovw3JFqw50IEps8dmvx6V9b2XV6WR1y32HaxI3SeR+X3IPn1o4mfFSRAcQvgZufhUaaPMIagmnV5m1LO+kxyQoD2oX63FNDSnhaxrdiGSpmZoI+mqn0kNMGS9n8blGVYnD1VMQ0qoDrUeJm0aTLSKc3dxB+qPvlNYa4eMkBqfR1aZXF/9gCgyTB+vinH2d9Op1B7x6zarKnh9I+ip2A6zAotyLhrcx+MyQmh8KhSpWs/QERxrp0PoY5nTHs826yAQQSR8hq6szbOA12GsqdNJIlMTgLFzTxuDRxORBaayGmI6mu2LWdUasaWe7saejclqw7wQM8FniikPteziqfrvfmszrJoGEjW07xymoFOzyd5hzfxMPLNLWypy+LGyZgUZueosz0leLYYRIXPZn87FhNHlAPrGCvDot/gSDBti/3liiOVgXm1ko36AeSM6sY7L+i7jVpO/UilYijKikz+fVcYz8ld6MsgVUpntTPmFqpzIOFkEy4Bkp8RnnPa3W5iCoQ/Ipu5XOx8E/spXs=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(10070799003)(1800799024)(23010399003)(366016)(376014)(18002099003)(261021121427099003)(22082099003)(55112099003)(10067099003)(261022105027099003)(261021130227099003)(261028144727099003)(261021123027099003)(261022075727099003)(261022113327099003)(261022115727099003)(261021133027099003)(261021135927099003)(261026135527099003)(261026121527099003)(261026140227099003)(261026130827099003)(261102123227099003)(261009221227099003)(261009223027099003)(6133799003)(56012099006)(11063799006)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?rbe5BrWsY5fJCRQoZHsm6YX/sHTrl0W3a3eoYYkHI2yoaGdm1OzUZyYM2ApQ?=
 =?us-ascii?Q?8mi8C6AwQRgcq0dbtuoGN0ChEo2EXzR7qxBejG088ZAyWHCPYhLpyyADLmdU?=
 =?us-ascii?Q?171rFEDeBYjU7x81YhqsP8mYCnvPlY0zmM//3fh22a0u7wM5aOhV77dfkQXS?=
 =?us-ascii?Q?KVhAQIXsXqoeMa/Of+JqZsHuV5plHg4OL1rllWQiqYciK99j9OBKQ5izzEcj?=
 =?us-ascii?Q?A4zSvP6bpva0S02irnjMo3PZ5CJy6iJDVhXf4LERjEuQUSSYLFdKqsKrLap7?=
 =?us-ascii?Q?Ll7o94SPNL0QH3fK3eI3U+d6ni4KF8zs23v3+Renn7nMsBmcDCq+uMpI9ENf?=
 =?us-ascii?Q?57ILJofEE6PND8kA3VC7Ej6k0fkvkP990CXmynVLz669mfOPqnzUpdmi3zPj?=
 =?us-ascii?Q?cVWpJZxLDR8FQPwNJx4Pdurvr0NEBkfqe7cXjVx9PR9gzYsB5jkTzInFK/sX?=
 =?us-ascii?Q?mKo9o3tqOp3cjZpHt0VGQ/nDrIdY8R5dOYNpc3/YQwJJV4CUxJ1patQABx7P?=
 =?us-ascii?Q?a7OiO94BgSoUyQw8cH4KSe7wiIE7QIfJFLB0cb7FLULq0CbV01ZVFx5hmKap?=
 =?us-ascii?Q?MNQ4kkYDrWkGFlCSTxSTbW7YlC4NYm/23+DPtKTKLmFm4MfNECjDemBldycT?=
 =?us-ascii?Q?clGxDTIXylWsBPPA3aCOhL2V840N8L5ydctzjngt0ALnjrwvPBSEfXJBbIxv?=
 =?us-ascii?Q?2TTgKlvpYPkKN8brpPuVCtXmawoTRCaxK8BfZmhx6CQUjMtQFo0ossvhe5ln?=
 =?us-ascii?Q?bPOsoo/hmE978e3LHbXaVgD7+9s8uut8/XZvGQpa0Kp96XxbHqDzx+GrO+oI?=
 =?us-ascii?Q?xN/WFnLOeoDc/r6B7sZ5M/K8sQenO94pP3kZ0cS9JSJeCE+z3xohD1VwTLzF?=
 =?us-ascii?Q?6PYNR4oAnUZyPUXPNNXsYEdFD5RltsJi2++SLfJloadzWeqEDcf/sb87AEPU?=
 =?us-ascii?Q?ijdvO9sIzKLk87Ni8At4t+w1Bpw+mGqaVaSwxXiMbNxhl7Lii/rnnvntsB2e?=
 =?us-ascii?Q?J2atsmhICLEJJFafrBtBHSNZXHQRVh4lew2MpcnuEMQCa4Ky0CzYiP9iFKlB?=
 =?us-ascii?Q?Xja+Lojrax08gynpu/1HsaGqaehR4BzJOsRntvYDyhxbf1jVgw+EGdbp17YD?=
 =?us-ascii?Q?AN069kDr0lQI3xVP2koZAJZMIVWxmQjhRCxOCPqK6AIYb1GVq3MBlyfUjTXL?=
 =?us-ascii?Q?tTqhPF6ttbS0V1Yjziml6kh4sFzz4RS4wHTVdpk+7Vmb3K0YXbET7tIRb86i?=
 =?us-ascii?Q?H+ML9AvemSMZ+Mch6QwYp27/mA3qlnOhluNXq+7qltvhNFwokYPZ1bcIShYJ?=
 =?us-ascii?Q?kGZyKuYjq/ywZ4T4m1rkguHybNpws86S6ZABbqDHlBYualPnm3pvCy1RHWWq?=
 =?us-ascii?Q?SaHv3SjG95AxyUf0W9wieT0MJoytVkxW0MyJgN+ME9CuLDML6UzbJ52QeM1U?=
 =?us-ascii?Q?HTA99iHLKtLLMFP5TxRYJXCzfZIHRcreaNNCggTBPR8n/34iAHvkrI/161vH?=
 =?us-ascii?Q?UqvEEdk50QAX8Mv6HxG08m0tg3MTeSvNicuMwdvhYfyPt5yUc0Bu+o3erCpv?=
 =?us-ascii?Q?OznaSiw++umsHSlSqnETvMg1kNv4fRf4PfrX4adSBFUmc2R/W7Q19kMAxo+4?=
 =?us-ascii?Q?b+TBVjGk2LRMVaBzAMpIwpsXRysRjEhz7UrBQOQ/kUJwnJ0gL9GpC3HDj8Sd?=
 =?us-ascii?Q?Ei+19UzFIfVZNI2kutxFVLmIx9erO7krw0C8pJr2Dpizy6TBgmUo3HGqS+ir?=
 =?us-ascii?Q?KZFObLtckx8Qcwx4ofV7meYOlBcuRpUcft7UOX5/wiNz3lDdaK3hLOW2Ryov?=
X-MS-Exchange-AntiSpam-MessageData-1: vEQy31YBfM0gAuSAdB81dt2+V3VS5WYzF0g=
X-OriginatorOrg: siemens.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 602cd237-b2bf-4e30-5df3-08df57861aa1
X-MS-Exchange-CrossTenant-AuthSource: AM9PR10MB4992.EURPRD10.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 11 Dec 2026 12:55:59.5081
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 38ae3bcd-9579-4fd4-adda-b42e1495d55a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: oKrVB41bIyZq5131lqq/fL726LnHFo+J5iwszU+kdt/1lUhXi1O7Ys0oSkTZgswIWqN6FNvEcHF80M6m5DcrastDKxdTBR9INXjA5i9frZw=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DU0PR10MB6803

With LATENCY_REPORT=true, run-lava-tests.sh ends with latency-report.sh.
It reports the worst-case latency of latency or latmus as JUnit test
long-term-latency and keeps a history per build and job in S3, with the
kernel and Xenomai versions the LAVA tests now print. A run more than
LATENCY_MAX_INCREASE_PERCENT (20) above the median of more than 5
results fails. tests/README.md describes the setup.

Signed-off-by: Tobias Schaffner <tobias.schaffner@siemens.com>
---
 scripts/latency-report.sh                   | 114 ++++++++++++++++++++
 scripts/run-lava-tests.sh                   |  11 +-
 tests/README.md                             |  37 +++++++
 tests/jobs/xenomai-beagle-bone-black.yml    |   2 +
 tests/jobs/xenomai-hikey.yml                |   2 +
 tests/jobs/xenomai-qemu-amd64.yml           |   2 +
 tests/jobs/xenomai-qemu-arm64.yml           |   2 +
 tests/jobs/xenomai-qemu-armhf.yml           |   2 +
 tests/jobs/xenomai-qemu-riscv64.yml         |   2 +
 tests/jobs/xenomai-rpi4.yml                 |   2 +
 tests/jobs/xenomai-starfive-visionfive2.yml |   2 +
 tests/jobs/xenomai-x86-64-efi.yml           |   2 +
 12 files changed, 178 insertions(+), 2 deletions(-)
 create mode 100755 scripts/latency-report.sh

diff --git a/scripts/latency-report.sh b/scripts/latency-report.sh
new file mode 100755
index 0000000..f1126a7
--- /dev/null
+++ b/scripts/latency-report.sh
@@ -0,0 +1,114 @@
+#!/bin/sh
+#
+# Xenomai Real-Time System
+#
+# Copyright (c) Siemens AG, 2026
+#
+# Authors:
+#  Tobias Schaffner <tobias.schaffner@siemens.com>
+#
+# SPDX-License-Identifier: MIT
+#
+# Usage: latency-report.sh <target> <exit status of the LAVA job> <LAVA log file>
+#
+# Reports the worst-case latency of a run in latency.xml, keeps its history
+# in S3 and fails on regressions. The result of a failed job is not uploaded.
+#
+set -e
+TARGET=$1
+MIN_RESULTS=5
+HEADER="worst_case_latency_us,date,pipeline_id,job_id,build,xenomai_images_commit,kernel_release,kernel_version,xenomai_version"
+
+# "lat max" of the RTS summary line printed by latency and latmus
+get_worst_case_latency()
+{
+	grep -ao 'RTS|[^|]*|[^|]*|[^|]*' "$1" | tail -n 1 | cut -d'|' -f4 |
+		tr -d ' ' | grep -E '^-?[0-9]+\.[0-9]+$'
+}
+
+# the value of a "build-info:<key> <value>" line printed by the LAVA test
+get_build_info()
+{
+	grep -aoE "build-info:$2[^[:space:]]*[[:space:]]+[0-9][^[:space:]]*" "$1" |
+		tail -n 1 | awk '{ print $2 }'
+}
+
+get_latency_history()
+{
+	if ! aws s3 cp "${latency_url}" latency.csv 2> aws.err; then
+		cat aws.err
+		# a missing file means a new job; without s3:ListBucket, S3 reports it as 403
+		grep -q "(404)" aws.err || return 1
+		echo "$HEADER" > latency.csv
+	fi
+}
+
+get_median_latency()
+{
+	tail -n +2 latency.csv | cut -d, -f1 | sort -n |
+		awk '{ v[NR] = $1 }
+		     END { if (NR) print NR % 2 ? v[(NR + 1) / 2] : (v[NR / 2] + v[NR / 2 + 1]) / 2 }'
+}
+
+# more than max_increase percent above the median of all results
+is_latency_regression()
+{
+	results=$(tail -n +2 latency.csv | wc -l)
+	if [ "$results" -le "$MIN_RESULTS" ]; then
+		echo "only ${results} results in the history - latency not checked"
+		return 1
+	fi
+	median=$(get_median_latency)
+	awk -v w="$wcl" -v m="$median" -v p="$max_increase" 'BEGIN { exit !(w > m * (1 + p / 100)) }'
+}
+
+# the history, with the result of this run highlighted
+plot_latency_history()
+{
+	gnuplot <<-EOF
+	set terminal png size 1000,400; set output 'latency.png'
+	set title '${BUILD_IDENTIFIER} ${CI_JOB_NAME}'; set key outside
+	set datafile separator ','
+	stats 'latency.csv' skip 1 using 1 nooutput
+	set ylabel 'worst-case latency (us)'; set yrange [STATS_min - 10:STATS_max + 10]
+	set xdata time; set timefmt '%Y-%m-%dT%H:%M:%SZ'
+	set format x "%m-%d\\n%H:%M"
+	plot 'latency.csv' skip 1 using 2:1 with linespoints title 'history', \
+	     '< tail -n 1 latency.csv' using 2:1 with points pt 7 ps 2 title 'this run' \
+	     ${median:+, $median with lines lc rgb 'red' title 'median'}
+	EOF
+}
+
+write_latency_report()
+{
+	job_status=$2
+	latency_url="${LATENCY_RESULTS_URL:-s3://xenomai-latency-plots/latency-data}/${BUILD_IDENTIFIER}_${CI_JOB_NAME_SLUG}.csv"
+	max_increase="${LATENCY_MAX_INCREASE_PERCENT:-20}"
+	wcl=$(get_worst_case_latency "$3") || { echo "no latency result found in $3"; exit 1; }
+	get_latency_history
+
+	failure=""
+	if is_latency_regression; then
+		failure="${wcl} us is more than ${max_increase}% above the median of ${median} us"
+		echo "FAILED: ${failure}"
+	fi
+
+	# the job artifacts show the result of this run also when it is not uploaded
+	kernel_release=$(get_build_info "$3" kernel-release)
+	kernel_version=$(get_build_info "$3" linux-image-)
+	xenomai_version=$(get_build_info "$3" '(libevl|xenomai)')
+	echo "${wcl},$(date -u +%FT%TZ),${CI_PIPELINE_ID},${CI_JOB_ID},${BUILD_IDENTIFIER},${CI_COMMIT_SHA},${kernel_release},${kernel_version},${xenomai_version}" >> latency.csv
+	plot_latency_history || echo "cannot plot the latency history"
+	echo "${TARGET} worst-case latency: ${wcl} us"
+	printf '<?xml version="1.0" encoding="UTF-8"?>\n<testsuites><testsuite name="latency"><testcase classname="long-term-latency" name="long-term-latency">%s<system-out>worst-case latency: %s us</system-out></testcase></testsuite></testsuites>\n' \
+		"${failure:+<failure message=\"${failure}\"/>}" "${wcl}" > latency.xml
+
+	[ -z "$failure" ]
+	if [ "$job_status" -ne 0 ]; then
+		echo "job failed - latency not added to ${latency_url}"
+		return
+	fi
+	aws s3 cp latency.csv "${latency_url}"
+}
+
+write_latency_report "$@"
diff --git a/scripts/run-lava-tests.sh b/scripts/run-lava-tests.sh
index f8c070a..5a9b5c0 100755
--- a/scripts/run-lava-tests.sh
+++ b/scripts/run-lava-tests.sh
@@ -82,7 +82,8 @@ echo "Submit lava job"
 test_id=$(lavacli jobs submit "${template}")
 echo "URL: ${lava_master_uri}/scheduler/job/${test_id}"
 
-lavacli jobs logs "${test_id}"
+{ lavacli jobs logs "${test_id}" || touch lava.failed; } | tee lava.log
+[ ! -f lava.failed ]
 lavacli results "${test_id}"
 
 # add test report download
@@ -93,6 +94,12 @@ url="${api}/${auth}"
 curl --silent --retry 3 "${url}" -o report.xml
 
 # change return code to generate a error in gitlab-ci if a test is failed
+job_status=0
 if xmlstarlet sel -t  -v "/testsuites/testsuite/testcase[@name='job']/failure/@type" report.xml; then
-	exit 1
+	job_status=1
 fi
+
+if [ "${LATENCY_REPORT}" = "true" ]; then
+	"$(dirname "$0")"/latency-report.sh "${TARGET}" "${job_status}" lava.log || job_status=$?
+fi
+exit "${job_status}"
diff --git a/tests/README.md b/tests/README.md
index 214d55b..9c0422d 100644
--- a/tests/README.md
+++ b/tests/README.md
@@ -118,6 +118,11 @@ The following variables are used and set by the CI system:
   - `AWS_SECRET_ACCESS_KEY`: Secret access key for uploading.
   - `S3_BUCKET_URL`: S3 URL where to place the artifacts (synchronize with `LAVA_ARTIFACTS_URL`).
 
+- Latency report settings (see [Latency Report](#latency-report)):
+  - `LATENCY_REPORT`: Set to `true` to check the worst-case latency of a run against its history.
+  - `LATENCY_RESULTS_URL`: S3 URL of the latency histories. Default is `s3://xenomai-latency-plots/latency-data`.
+  - `LATENCY_MAX_INCREASE_PERCENT`: Maximum increase over the median of the history before a run fails. Default is `20`. Can be set per pipeline, board or job.
+
 - Build settings:
   - `BUILD_OPTIONS`: Optional parameter. Used for triggers. Overwrite to build the newest ipipe together with Xenomai or other combinations.
 
@@ -125,6 +130,38 @@ The following variables are used and set by the CI system:
   - `CONTAINER_DEPLOY_TOKEN_USER`: Username of deploy token for uploading `lavacli` container to `CONTAINER_REGISTRY`.
   - `CONTAINER_DEPLOY_TOKEN_PWD`: Password of deploy token for uploading `lavacli` container to `CONTAINER_REGISTRY`.
 
+## Latency Report
+
+With `LATENCY_REPORT=true`, `scripts/latency-report.sh` takes the worst-case
+latency of `latency` or `latmus` from the LAVA log and reports it as JUnit
+test `long-term-latency`. A run without a latency result fails.
+
+The history of each job is kept in
+`${LATENCY_RESULTS_URL}/${BUILD_IDENTIFIER}_${CI_JOB_NAME_SLUG}.csv`, plotted
+to `latency.png` and attached to the job together with `latency.csv`.
+Once the history holds more than 5 results, a run fails if its worst-case
+latency is more than `LATENCY_MAX_INCREASE_PERCENT` above the median of all
+results. Runs whose LAVA job or latency check failed are not added. All other
+runs are appended; old results are never removed.
+
+Each row holds the worst-case latency in us, the date, pipeline and job ID,
+`BUILD_IDENTIFIER`, the xenomai-images commit, the running kernel release
+(`uname -r`) and the versions of the kernel and the Xenomai or libevl
+package. For builds of a branch head, these versions end in `-g<commit>`.
+The LAVA test prints the last three as `build-info:` lines.
+
+The AWS credentials need `s3:GetObject` and `s3:PutObject` on the history
+files and `s3:ListBucket` on the bucket. Without `s3:ListBucket`, S3 reports
+a missing history as 403 instead of 404, and every run of a new job fails.
+No bucket lifecycle rule may expire the histories, as that silently resets
+them.
+
+To accept a latency increase, for example after a kernel update, move the
+history file away. The next runs start a new history:
+
+    aws s3 mv s3://xenomai-latency-plots/latency-data/<file>.csv \
+              s3://xenomai-latency-plots/latency-data/<file>.csv.old
+
 ## LAVA Template Variables
 
 - `TARGET`: Name of the target in the LAVA Lab.
diff --git a/tests/jobs/xenomai-beagle-bone-black.yml b/tests/jobs/xenomai-beagle-bone-black.yml
index b7a95bc..ac37e16 100644
--- a/tests/jobs/xenomai-beagle-bone-black.yml
+++ b/tests/jobs/xenomai-beagle-bone-black.yml
@@ -64,6 +64,8 @@ actions:
           description: "runs the xenomai test suite"
         run:
           steps:
+            - echo "build-info:kernel-release $(uname -r)"
+            - dpkg-query -W 'linux-image-*' 'libevl*' 'xenomai*' | sed 's/^/build-info:/'
             - ${TEST_COMMAND} || lava-test-raise "xenomai-test failed!"
       from: inline
       path: inline/xenomai-test-suite.yaml
diff --git a/tests/jobs/xenomai-hikey.yml b/tests/jobs/xenomai-hikey.yml
index 27beb07..9554a2c 100644
--- a/tests/jobs/xenomai-hikey.yml
+++ b/tests/jobs/xenomai-hikey.yml
@@ -63,6 +63,8 @@ actions:
           description: "runs the xenomai test suite"
         run:
           steps:
+            - echo "build-info:kernel-release $(uname -r)"
+            - dpkg-query -W 'linux-image-*' 'libevl*' 'xenomai*' | sed 's/^/build-info:/'
             - ${TEST_COMMAND} || lava-test-raise "xenomai-test failed!"
       from: inline
       path: inline/xenomai-test-suite.yaml
diff --git a/tests/jobs/xenomai-qemu-amd64.yml b/tests/jobs/xenomai-qemu-amd64.yml
index cc09205..42c60c1 100644
--- a/tests/jobs/xenomai-qemu-amd64.yml
+++ b/tests/jobs/xenomai-qemu-amd64.yml
@@ -79,6 +79,8 @@ actions:
           description: "runs the xenomai test suite"
         run:
           steps:
+            - echo "build-info:kernel-release $(uname -r)"
+            - dpkg-query -W 'linux-image-*' 'libevl*' 'xenomai*' | sed 's/^/build-info:/'
             - ${TEST_COMMAND} || lava-test-raise "xenomai-test failed!"
       from: inline
       path: inline/xenomai-test-suite.yaml
diff --git a/tests/jobs/xenomai-qemu-arm64.yml b/tests/jobs/xenomai-qemu-arm64.yml
index 50eb1ac..8ebceae 100644
--- a/tests/jobs/xenomai-qemu-arm64.yml
+++ b/tests/jobs/xenomai-qemu-arm64.yml
@@ -84,6 +84,8 @@ actions:
             - quirin.gylstorff@siemens.org
         run:
           steps:
+            - echo "build-info:kernel-release $(uname -r)"
+            - dpkg-query -W 'linux-image-*' 'libevl*' 'xenomai*' | sed 's/^/build-info:/'
             - ${TEST_COMMAND} || lava-test-raise "xenomai-test failed!"
       from: inline
       path: inline/xenomai-test-suite.yaml
diff --git a/tests/jobs/xenomai-qemu-armhf.yml b/tests/jobs/xenomai-qemu-armhf.yml
index 0bfed71..9a13e2e 100644
--- a/tests/jobs/xenomai-qemu-armhf.yml
+++ b/tests/jobs/xenomai-qemu-armhf.yml
@@ -79,6 +79,8 @@ actions:
           description: "runs the xenomai test suite"
         run:
           steps:
+            - echo "build-info:kernel-release $(uname -r)"
+            - dpkg-query -W 'linux-image-*' 'libevl*' 'xenomai*' | sed 's/^/build-info:/'
             - ${TEST_COMMAND} || lava-test-raise "xenomai-test failed!"
       from: inline
       path: inline/xenomai-test-suite.yaml
diff --git a/tests/jobs/xenomai-qemu-riscv64.yml b/tests/jobs/xenomai-qemu-riscv64.yml
index 4d10c1e..d506a35 100644
--- a/tests/jobs/xenomai-qemu-riscv64.yml
+++ b/tests/jobs/xenomai-qemu-riscv64.yml
@@ -87,6 +87,8 @@ actions:
             - tobias.schaffner@siemens.com
         run:
           steps:
+            - echo "build-info:kernel-release $(uname -r)"
+            - dpkg-query -W 'linux-image-*' 'libevl*' 'xenomai*' | sed 's/^/build-info:/'
             - ${TEST_COMMAND} || lava-test-raise "xenomai-test failed!"
       from: inline
       path: inline/xenomai-test-suite.yaml
diff --git a/tests/jobs/xenomai-rpi4.yml b/tests/jobs/xenomai-rpi4.yml
index 4074825..9760644 100644
--- a/tests/jobs/xenomai-rpi4.yml
+++ b/tests/jobs/xenomai-rpi4.yml
@@ -63,6 +63,8 @@ actions:
           description: "runs the xenomai test suite"
         run:
           steps:
+            - echo "build-info:kernel-release $(uname -r)"
+            - dpkg-query -W 'linux-image-*' 'libevl*' 'xenomai*' | sed 's/^/build-info:/'
             - ${TEST_COMMAND} || lava-test-raise "xenomai-test failed!"
       from: inline
       path: inline/xenomai-test-suite.yaml
diff --git a/tests/jobs/xenomai-starfive-visionfive2.yml b/tests/jobs/xenomai-starfive-visionfive2.yml
index 7f8b515..6272109 100644
--- a/tests/jobs/xenomai-starfive-visionfive2.yml
+++ b/tests/jobs/xenomai-starfive-visionfive2.yml
@@ -65,6 +65,8 @@ actions:
           description: "runs the xenomai test suite"
         run:
           steps:
+            - echo "build-info:kernel-release $(uname -r)"
+            - dpkg-query -W 'linux-image-*' 'libevl*' 'xenomai*' | sed 's/^/build-info:/'
             - ${TEST_COMMAND} || lava-test-raise "xenomai-test failed!"
       from: inline
       path: inline/xenomai-test-suite.yaml
diff --git a/tests/jobs/xenomai-x86-64-efi.yml b/tests/jobs/xenomai-x86-64-efi.yml
index 0014429..992df34 100644
--- a/tests/jobs/xenomai-x86-64-efi.yml
+++ b/tests/jobs/xenomai-x86-64-efi.yml
@@ -64,6 +64,8 @@ actions:
           description: "runs the xenomai test suite"
         run:
           steps:
+            - echo "build-info:kernel-release $(uname -r)"
+            - dpkg-query -W 'linux-image-*' 'libevl*' 'xenomai*' | sed 's/^/build-info:/'
             - ${TEST_COMMAND} || lava-test-raise "xenomai-test failed!"
       from: inline
       path: inline/xenomai-test-suite.yaml
-- 
2.53.0

