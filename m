Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.65.8
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796043124;
	b=LiH5tT2eRhV3LfLaRWQXhhgfZeCsbG7sdYdBdaMhg7xP/zsJNDSRVw0wEndlayfrwx6w
	 VyXYXcfROIqB8z4PAjX+gKQOlSMfQwipHGTEM7kTAQQZf32q/o4hE5xzil01BWlGgO18w
	 hc+oLXn21q3XvmC8LIQmRe8N3s7e3XrDPWcHxFH74F0drl4cV0dflka8i+M9wq3U+eswT
	 JESWfTlqi4niswV3mdBftGjnU+pP8GyJcCe/iP9IVYvG6iEGS1lFcxpc/E1S3NqM4XCV3
	 vzkIgY205/0fl81+PB7xzb2GiCo59Y4w9EmzSdPyyvybdPBkHe9HOsa0142MwrW57tQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796043124;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:
	 Content-Transfer-Encoding:Content-Type:X-ClientProxiedBy:MIME-Version:
	 X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
	 X-MS-Office365-Filtering-Correlation-Id:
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
	bh=P5/qlmvgaBbnA+LbhzzY4bkyyzSV4mBez7FXN5qANTc=;
	b=nVZ7VB57RrmFK+3FxoF3KDk96UKdMCKcHMbBfALZ4i1q4Zx21befTTGMMyvHgOIPfqgf
	 DuGVmQ2ZYrOIzMqszBxvtqxJVBSQ9Go3ZBvv2ec12TafwfSjVDIXnAxO42/ZOg+J+N3sf
	 ywKcBnoaYi2/+aRMjfA1DIFGwDa9wpgicuHKG4FZZ02sCkMhWhVNhA7fEyxJ5rwlxMa2G
	 p2K1etQ1otG0aaVIJfPTjiWyvSoLErqJgqgNbW2FzopXfDZlJs7ACgZtJAWHQCEG2esqU
	 RC6mCD75TWrMIVrFZxaoYefAgHVRRUDDxLF24tg53paMp7JV49Bfr59rQR4WaSOni9A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=siemens.com;
	spf=pass smtp.mailfrom=siemens.com;
	dkim=pass header.d=siemens.com header.i=@siemens.com header.a=rsa-sha256 header.s=selector2 header.b=kFDAoS6n;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.65.8
Received: from DU2PR03CU002.outbound.protection.outlook.com (mail-northeuropeazon11011008.outbound.protection.outlook.com [52.101.65.8])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9EA82606A327
	for <xenomai@lists.linux.dev>; Mon, 30 Nov 2026 12:52:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9EA82606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=siemens.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=siemens.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=siemens.com header.i=@siemens.com header.a=rsa-sha256 header.s=selector2 header.b=kFDAoS6n
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=yR29G2J+e6L4wW3EOY0NeuTb6o13dtMszALq7vPgV9Shw4o6GwbMkOT3+LXPSAO1gjLtAjOwB6WwFf3EVwyq7DLM0oV73gbCxrCp4pNnvEakGdh60VStgrH82vUN9Y6zdlK6M5qCgjMhyrly8fl2rpYYuHmylgzFU1fBpDroJiYviETb3Qzqpd31SnFEqacK4zzBhFLx9vp6DoNpjVpDW/mZzpwOIjtZb2pSsUHFL6I/EePd1yTo6kFsfCc32Uk/HxxMhN6O+Zms2NA+8OuwsQSXsrpYWVIRB/V9VfCZxrtHckymK/GmdDfBOgJZanINMC0Zb1V8TDMZtF0pfjG3Jw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=P5/qlmvgaBbnA+LbhzzY4bkyyzSV4mBez7FXN5qANTc=;
 b=fNl8J+k42Sb4vBjtsQbWRk8sT0cCdZdgMKn/pT7uRVeig5+4bl3jBrYNg6MQI+lB7k9KMyGTJI/AuGWjNKPRT090CvY18W8ub7KoQ9tzeF/NQvR0jIQhO1B/9uY4ztzgN15Fco8iAHJ1LiPFsuDB+fyPKojJ52siWbERkv+CjsxuAtUuh8SgK69HS4LHGptMTv66uFLVzDY0wLpjo5jIjyK75jw6NvblqZsflQVsf+FAYARYPHxTNtIO2VclR5ZdZpxB/DFMm+iYFGbCAjbiQvm+YPss427xSMzNmDNEcAQAcO+E8MEcuG+zhfGwTWeha76UoMfao6ZuLXNX4iLKTw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=siemens.com; dmarc=pass action=none header.from=siemens.com;
 dkim=pass header.d=siemens.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=siemens.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=P5/qlmvgaBbnA+LbhzzY4bkyyzSV4mBez7FXN5qANTc=;
 b=kFDAoS6nIO4H3zzl+krx/fmw+paNQ5qU/knI7eXxMV/mTta8oXpx8dbc/itH6phHLR3RT/V0H2NR4zuirp1VbJYOeihGc7ic3HrPeGfmfSL4TGbx/tnr+M5ps1fOehz+BYXafz+EfevMo99/Q3kJa6+KxLHbfDu0gSjXlv5njELelA1BKn5nbyM/G1j7+ZswR2rvKYk8NMjyDtAuG9tqp+ECIOiwAL3LRiQdWHOqHOm6nAlkuaSqO0/pZAEJkbS5UHL24bT8PXJzaJ6fNIuhLjoV/v+PucLidflEm2BhFl+Vr9SG+W1QiApcU9oizN4rWc0Kf2vcKPPpYNsZ+tdcAQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=siemens.com;
Received: from PAXPR10MB4977.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:102:204::20)
 by FRWPR10MB9321.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:d10:186::14) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Mon, 30 Nov
 2026 12:52:00 +0000
Received: from PAXPR10MB4977.EURPRD10.PROD.OUTLOOK.COM
 ([fe80::cb59:4914:5780:9cbe]) by PAXPR10MB4977.EURPRD10.PROD.OUTLOOK.COM
 ([fe80::cb59:4914:5780:9cbe%5]) with mapi id 15.21.0688.006; Mon, 30 Nov 2026
 12:52:00 +0000
From: Tobias Schaffner <tobias.schaffner@siemens.com>
To: xenomai@lists.linux.dev
Cc: jan.kiszka@siemens.com,
	Tobias Schaffner <tobias.schaffner@siemens.com>
Subject: [PATCH xenomai-images 3/3] ci: enable the latency report for the xenomai-3 long-term runs
Date: Mon, 30 Nov 2026 13:52:17 +0100
Message-ID: <20261130125217.1391611-4-tobias.schaffner@siemens.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261130125217.1391611-1-tobias.schaffner@siemens.com>
References: <20261130125217.1391611-1-tobias.schaffner@siemens.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: MA3P292CA0070.ESPP292.PROD.OUTLOOK.COM
 (2603:10a6:250:49::7) To PAXPR10MB4977.EURPRD10.PROD.OUTLOOK.COM
 (2603:10a6:102:204::20)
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
X-MS-TrafficTypeDiagnostic: PAXPR10MB4977:EE_|FRWPR10MB9321:EE_
X-MS-Office365-Filtering-Correlation-Id: acafd20b-20a8-4bd7-0a44-08df4ee0b8bb
X-MS-Exchange-AtpMessageProperties: SA
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|1800799024|376014|23010399003|10070799003|10067099003|56012099006|261026121527099003|261026140227099003|261022115727099003|261022105027099003|261022075727099003|261028144727099003|261021121427099003|261102123227099003|261009223027099003|18002099003|55112099003|22082099003|11063799006|6133799003;
X-Microsoft-Antispam-Message-Info:
	jXHFo1ZbBQ5g7xpZyozFF1W4VVOYk0ADjnwpgm2LLdwtgF2zfcR1CbbzOWYb/NSLfwZIBmxLVBZjzo4Z6Y8OSdS3L7GvVQHmjOyv4MUsCrT8jIEvBvqqsdU5wuD3KmPrGSs1aJdqN2elelTWRmFFfhr4lVYDvmwIFwWqc1CT/T5jDvpyzzfxEdxDtL38EkPsLAV91IQXkmAKU9qVXsfcWvH6kcAsCNMTLpFxypKYe7cHygRLzYfLA+3N41rbii+TQzRuGkUw7iTS1uiZiT6G22k18S+PvX9eeldkpav+wS+PiHGtA64MnMsS7txteJrk2MoFvPOHnWRd3nWIVEGSGvC/ySa97cJvVhtcCLgMbDAwC8QINIZrZsna48WXol8l5FkoMrJIvliApZYz9IYDa5iaJcALb51dt6XEAeVNNtpbvgQQSildj6TmdLvcJQ0J5rmSxGAQcEVwtw9tNvgwPUQC4mjIQJ1gLOBuxosoeOhq80PTQbYW3uStbmM2qoSwf+8XC2MTshY8GYSmhXWNWFR7LmLr7CHC7jlUHgWUlLOiOIpr3WPIYbY5dafM5OttNsy8zPSCPpKui1cnhUtteBapSZrWajFmoxldbXpfqPhOxokUgCjOATRfvoThIgdqVGCTLqjzGrlpmyPDyZQMHPNPycWWXuWvz1bsUwai5Dg=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:PAXPR10MB4977.EURPRD10.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(366016)(1800799024)(376014)(23010399003)(10070799003)(10067099003)(56012099006)(261026121527099003)(261026140227099003)(261022115727099003)(261022105027099003)(261022075727099003)(261028144727099003)(261021121427099003)(261102123227099003)(261009223027099003)(18002099003)(55112099003)(22082099003)(11063799006)(6133799003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?IaCcnkdrk63WHLZ9BZPyGyx85wljGZClKHNca2MRI6gdqV1z4kSQrbw7Rz8S?=
 =?us-ascii?Q?A5Z9Iw7PmJ1Mjzz+Aot/i7hjaD1KBSZ36s1mJDqu27CWIGaPnJHiwn8LMTrU?=
 =?us-ascii?Q?1P6RNqo1HmYnc6Ph5T6TnOlaAy0fQLQsom9MxIaDJveC6opwBJ7ZAgomWN3s?=
 =?us-ascii?Q?XMjzM5e8gn4xC4kKn1qLhLO39Dkb9GEzq5UtPfqpFl3tiQvBlzNBEqjgVXiG?=
 =?us-ascii?Q?DjS6T5jEL1D/SrV+02WpfDJHenKtKiR9R4CXdoeQm6SDBAryjVCvEbU8mQvN?=
 =?us-ascii?Q?JoGoCH6xIgI+W5bVTko1lDYrtL2aO/frv9vC2cykn2uirHw/qY2Ia+yWPPqX?=
 =?us-ascii?Q?Yb10vfZ9QYB4G6e18B3bER+X06CFxMTxXwq/QvVSxqXCJKy28n+6RpWBfJGI?=
 =?us-ascii?Q?QbXW9y6naBO0cVMHOAs/bWhffYA8cCwdcOSue+cqQ9KNZPDNZbUqa/euhFLK?=
 =?us-ascii?Q?9T1OJMU9Wkpefq5RXp0luMfAch6LbW/86Oo4pRBhajve4IiJ3/SS4Lb5DARN?=
 =?us-ascii?Q?7fCrU7hW2k3CcIyymKvY+LdO2sztRekzgskk3uQUDAzJ6mjHLm4XNHqBHd5x?=
 =?us-ascii?Q?GbEmD85xjAHgOsrPOgr7344DHHA0eswgTyN64tQ5VNIrXwXmzri1D+b268pY?=
 =?us-ascii?Q?qa7+IcYey7176P6ptdgwPpo+PFhW6sUZFCdFIXREBXPUlDFsp7lNVMfTw2Pa?=
 =?us-ascii?Q?81gznPwlj6RNzA1sVnZK4ofc3hFHqDSNUvaTcAlKm846e1al1j+PQ9qSLgwK?=
 =?us-ascii?Q?8FtQcEJ9/k264k9O63aDvvcUFXuc4JxgKgIKzQyCXOa4pJSnOckJiTMF3i68?=
 =?us-ascii?Q?B1OAXGV560LMc/Cp8ycddFVSIYq08Aib2ardSHUUxKfIDOUOPZveIQKuHfmr?=
 =?us-ascii?Q?YU+4ldqCtpeV8mAhg/B4AcFDMMtkLoHwPNqAIQxO1Z2vfuNnSwrni3o4PurF?=
 =?us-ascii?Q?tctxKzmFC4rRyh4mS/8qlUM43eIUUJmgB5in3DDrBl1OmifvpwX7cYWJf+e0?=
 =?us-ascii?Q?GPS8bjLyG3NrzVVhRa9BUy5BCRCjCFxIm9DTPhCVa1/9vKmbDTNTSGYIz0zq?=
 =?us-ascii?Q?bDcaHMsD2bu6vHldmgX/dTQfwDt0QxrXktdovBOxSSJPXmo7fsUbxs9q/J6B?=
 =?us-ascii?Q?iCa+xacGvf9Ra3rri9qqdIwCidVixLlZ+8ri/GP/EnzZ2hQOhwXimNlPtXHL?=
 =?us-ascii?Q?yoeYBnMPnf6lOLqiBftRl6m75Kr82CtLoelNUc0EBg9J1Vd0xRaoElKg6MPh?=
 =?us-ascii?Q?ULiCLc2FtEXbBs36oH2x8BTo3EcRM/4LVq0TtJF0pnnOclbcOBk1/onqQv5i?=
 =?us-ascii?Q?cChP0nQhM7HqhOWb83xSFfFj8riIkylUqT32hJ+SW21zPl0eGbFj6cI309gy?=
 =?us-ascii?Q?Kq4LHMhKOVxvZzoS2t06Zzb+OAFbPgCzcLeSgkQSgJplm0C6lzUDgyOzCBoS?=
 =?us-ascii?Q?WJ3ndlTiH0TMdEfSuobNJDH4GpRb+DYFlf+fgDm6HX2L1xNfxXczidUGNJ4+?=
 =?us-ascii?Q?aem+5lVjWgFwC6f7ZNLTB2nIedgU7vUBjAWG9JYd6mNJK1M1YpHvhlpHZiIZ?=
 =?us-ascii?Q?cBWc7W50vs/tnCzbWUjl0C/W2cDTJAzC8ArtAQI+c7QUpv5L7w6k6H9LS6Es?=
 =?us-ascii?Q?OeSLkhw/Y8eGQoYwve4S5dwKuqWCWhdNcbGVX3WQp7iDMQh3oX4q0Rha60Bk?=
 =?us-ascii?Q?s54bGVBTyr1nfyM6HwW+He59riYC1K5aMkxFLpBafbOMw3Dq50Ou6ZzuOIfT?=
 =?us-ascii?Q?4dNRQ/x3vyZs1Qz1CdSh/w6gYH8mElPi/w8ig+Q60cPRAEp4NVfVU9yccO7n?=
X-MS-Exchange-AntiSpam-MessageData-1: YFJO7OiD5qsbX53fXL/EuFSMRWTW4vsli0c=
X-OriginatorOrg: siemens.com
X-MS-Exchange-CrossTenant-Network-Message-Id: acafd20b-20a8-4bd7-0a44-08df4ee0b8bb
X-MS-Exchange-CrossTenant-AuthSource: PAXPR10MB4977.EURPRD10.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 12:51:59.0449
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 38ae3bcd-9579-4fd4-adda-b42e1495d55a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: PIYpYf2zoW2ZaTfYW2fDOJhFV/Xpbg2sJNJ+zHi+SkMhFMMJ3brk3RWvbYMJ7C9lfREkZCL0a8evae4cDGWV0Jy4AnoxFc1hL3uaYqCxtYo=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: FRWPR10MB9321

These runs now record their worst-case latency in S3 and fail on
regressions of more than 20%. Their JUnit reports, the history file and
its plot are kept as job artifacts that never expire. This needs the
rebuilt lavacli image and AWS credentials in the test jobs.

Signed-off-by: Tobias Schaffner <tobias.schaffner@siemens.com>
---
 ci/xenomai_3_next_long_term.yml | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/ci/xenomai_3_next_long_term.yml b/ci/xenomai_3_next_long_term.yml
index da8749e..f8f9587 100644
--- a/ci/xenomai_3_next_long_term.yml
+++ b/ci/xenomai_3_next_long_term.yml
@@ -19,3 +19,15 @@ variables:
   KERNEL_VERSION_WITH_QEMU: "6.12"
   TEST_RUNTIME_SECONDS: 3600
   TEST_COMMAND: "xeno-test -k -l 'dohell -m /tmp ${TEST_RUNTIME_SECONDS}' ${ADDITIONAL_XENO_TEST_ARGS} -- -m ${TEST_MAXIMUM_LATENCY}"
+  LATENCY_REPORT: "true"
+
+.test:
+  artifacts:
+    paths:
+      - latency.csv
+      - latency.png
+    reports:
+      junit:
+        - report.xml
+        - latency.xml
+    expire_in: never
-- 
2.53.0

