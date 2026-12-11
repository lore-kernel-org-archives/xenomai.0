Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.70.21
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796993763;
	b=PdWMgjVlqC0w3REWi6IUBWUjCzF7Bb/CB+k9vFPN5P6KG6BMRJYiQ6WmHirPYopPnbBo
	 zMcWHlthBP7rJcugq4RGRv6PSlmHgKec6hdFDBGLPuePSc/EqBuifVwBBa8HaLh+QLPVw
	 A0R5MhyPwhcNKYtdgRTMkC/zRBMy3dq6BhbrCyAsFjcry39Vlhd84SzvCI6/8/IPdwNRY
	 jWHPj4vyFda3toEgcxLwMxaDvf9yj65qbNsk33EVfGy2Gkkf74gtDZ988lADyxqlgayte
	 4bYXdNyXa2nrZ71UcKADzaN6Uo6oSI3SYcA+iCSbi8uMileKL/i1ivpB2cbgf0CRHCQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796993763;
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
	bh=P5/qlmvgaBbnA+LbhzzY4bkyyzSV4mBez7FXN5qANTc=;
	b=rDrBcMFqxgcVTrRKx9E+5TarA6xVtDTWDiX5VD+71m1DIe7CDqRKjP5Q6/f4qny7UXdo
	 2jll9k1F5TYLscRNst8foA5eRMvUoXKfXmlknzN+WvOROnx47xByBnk79dapPbVjcmj0B
	 NXa5bwKKAjF7hjfNnH7P+VaTTa9Z46Vnv2/2GER/eBQduHsd6jz+Os0G20sSmlt4RrQmf
	 P1XSn2hubeWcXM29aE5zbCP5k5Be8sy8opfo0w5zfX9bNmPSm1/LuRkrEm4l8WTYc4OFo
	 abBB9zyxC5FE+aW6WKr/QVMz29QuRiUQyoq+PJzZjpFvxxBlkWcTddndpskYWZ/ejPw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=siemens.com;
	spf=pass smtp.mailfrom=siemens.com;
	dkim=pass header.d=siemens.com header.i=@siemens.com header.a=rsa-sha256 header.s=selector2 header.b=w93RDWaR;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.70.21
Received: from AS8PR04CU009.outbound.protection.outlook.com (mail-westeuropeazon11011021.outbound.protection.outlook.com [52.101.70.21])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C3732606A6A4
	for <xenomai@lists.linux.dev>; Fri, 11 Dec 2026 12:56:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C3732606A6A4
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=siemens.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=siemens.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=siemens.com header.i=@siemens.com header.a=rsa-sha256 header.s=selector2 header.b=w93RDWaR
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=o3Wfg+tLV4MPW0HWb3bkznBccUrls9eIZio/m5SyU6IUgR9qzgRT1KZLRlzHScmzKSOhCWkj6lmW3IfB0abXdJ0nvIHElEX9Y4/Arx3QdmaELC9Pk9peJwh2vulN8ee3ULdbUFDclj10aBjA1mz2FlkloVoueJ+9yQmIJPjl74kxSJs0pJUWqT/qiTV5zCUbL8tDpRHS7pCHximTVd4jk0SiuNFkqLIdPIUt7IoJtO/txPmQ9ZTz9UkcHMhDijBy6ZZc8NE+bg3WPXVRt0G0J70kTUSxZQXMUU/dWCwGK0AfPKlw9WJdAW3mTLBunsSy+Y299OEk+JPLZwbeR3MLjg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=P5/qlmvgaBbnA+LbhzzY4bkyyzSV4mBez7FXN5qANTc=;
 b=xQRB5orpmd74QvZTBXK9I6Wpnc7CfQp0Bdo/uC5qnqCv1+SmsHvy7Lp/O1NYddjZwClvdPhGAEAFDoBpZRq1qH6x8rlss3Djsi0Nw0QX905F3vMZHliYBdkZ8lLXZn+yVpYwo3QH9sBee9QyOjRZnfv8FFAks2RNUOrPrv53T3Hbv9OWYCx+U2Iq/io6iI8H4ETCuGNHCiFmFVO/TxnIOzwzoL72lYMeRQjxadONpzlwKenPgF1PE7CnOwfCc1csaeaqimum0jZCUgUBzFjGj6W4wpW6xo3lYaOyWB/0VsHnKnFaBjryEPjKdzv73id53Ml2RVt1YIKoTem7dahKcA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=siemens.com; dmarc=pass action=none header.from=siemens.com;
 dkim=pass header.d=siemens.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=siemens.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=P5/qlmvgaBbnA+LbhzzY4bkyyzSV4mBez7FXN5qANTc=;
 b=w93RDWaRirHMU66wbLJU/eZ0QUq8wZYmbFCItLzh3LayA0QzUUYVbIJKtKE5gRzTWb1tMmiqBOOQBdksCkgrEehRFgwe+ttTMR+np9QW97YKUQ/NX9NKfhr7v3mU6y8D/k+zCeE14LYopZMh5p5jsZeu4i9L/nq7jBVI+mURofUoWKHVn1xWl6GDtu2t8++iwc5mxaj2moQBz+q9FKVRXINp4Poc/W7SaqrPJgiELOr2faIoYE2gAYFSZYbRgqeecm1bNSfT9ev6QbRxC7Ta0EXWUoZ241lbgFM5xRagiSom1Bj4dFqdsS/6DT1v+HaA7cPtQbzezIODKdNryPiX1A==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=siemens.com;
Received: from AM9PR10MB4992.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:20b:3dd::5)
 by DB8PR10MB3484.EURPRD10.PROD.OUTLOOK.COM with HTTP via P2P; Fri, 11 Dec
 2026 12:56:00 +0000
Received: from AM9PR10MB4992.EURPRD10.PROD.OUTLOOK.COM
 ([fe80::5f49:b0e9:d295:22d8]) by AM9PR10MB4992.EURPRD10.PROD.OUTLOOK.COM
 ([fe80::5f49:b0e9:d295:22d8%6]) with mapi id 15.21.0731.000; Fri, 11 Dec 2026
 12:56:00 +0000
From: Tobias Schaffner <tobias.schaffner@siemens.com>
To: xenomai@lists.linux.dev
Cc: Jan Kiszka <jan.kiszka@siemens.com>,
	Tobias Schaffner <tobias.schaffner@siemens.com>
Subject: [PATCH xenomai-images v2 4/4] ci: enable the latency report for the xenomai-3 long-term runs
Date: Fri, 11 Dec 2026 13:56:21 +0100
Message-ID: <20261211125621.571369-5-tobias.schaffner@siemens.com>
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
X-MS-TrafficTypeDiagnostic: AM9PR10MB4992:EE_|DB8PR10MB3484:EE_
X-MS-PublicTrafficType: Email
client-request-id: 6e4abe3e-ce97-47e5-b273-8c6464bfc12e
request-id: 67990f96-79eb-4bc6-823c-08df57861ae4
X-MS-Office365-Filtering-Correlation-Id: 67990f96-79eb-4bc6-823c-08df57861ae4
X-MS-Exchange-AtpMessageProperties: SA
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|10070799003|1800799024|376014|366016|23010399003|11063799006|56012099006|18002099003|6133799003|55112099003|22082099003|261026121527099003|261028144727099003|261022105027099003|10067099003|261022115727099003|261021121427099003|261102123227099003|261009223027099003|261026140227099003|261022075727099003;
X-Microsoft-Antispam-Message-Info:
	IHVNNtL0bnw777Z/wWIEjyLHKlIDrg+B/q6BQHlxHQuLOO1tDj1lRx6diTmPIw2+u2lq2IT/1xwQjeBWybhE90iNEc0L1kuYSxCjnQUkeVuoO11GlfGkesna5zLpob4Qnp+iOydYykP5BX8grwetqdyN8x4FZXtsFduxnWg8+qa/5JAD4JRqGPoV5/Udlr38b76l5Lk2e9+Ud1H0HQn4h22SiahOt60N1tAkHlwwbfwa+H7vkJhNi11d1S4WFRJne1ohCvnTGSi11DPQEotm3ZR7X2//kYYuZy0i4FGvpgguGO26iwrRg3YFxE7JPsqJfb1hUOh9CySf0/rso765B83HXNg/XXhWvU1iDDiR0StxjPWBo36MdAakjVlBMhtv7AiZ0fOD7RQQvKH0FH4qeUJhJDbUCLHon20mRWjM+uEJZxUG9+/CrM92UbLTacpzDM1UyXmb5QN9oOrVCn+CPElNv1epJT/VwBHfy2AXlHCTdw6eVUOVS6M8VV+nkkdQ6oMYhSw+j1f87GPex6ZF762uoD9QEjyhQGoWeVhhRNAg5CvoOObEn+lIOH80J/bImQYXqHofYHO/vmoQ0AnPLmbaPHuXjaVtX1pefh2yPoU95tJo3MCUtOz+wT2rygBcHC0a2HdkNXRSxqNIm5/Qy6+ntGGPjAApOTvGuHI7hU4=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(10070799003)(1800799024)(376014)(366016)(23010399003)(11063799006)(56012099006)(18002099003)(6133799003)(55112099003)(22082099003)(261026121527099003)(261028144727099003)(261022105027099003)(10067099003)(261022115727099003)(261021121427099003)(261102123227099003)(261009223027099003)(261026140227099003)(261022075727099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?r/iqjZdWO3Ae34x/b1qnkoaEq6OXGF/eUZR1gWMbetJRHqAfdtNEeyUZbU5S?=
 =?us-ascii?Q?qkcL2wXs15qFbo6Y7x+0eGdIDEgbTMtH6IsMi0GQYQRJhToeVQ1afMqMjgtt?=
 =?us-ascii?Q?hrYZW/iJmmT3S/NYOb8pjg/nMvvSfjVPT7HILy8aGa+fLEO/uosKPKSC4/L9?=
 =?us-ascii?Q?JDbDwnQr69nrgV/CX2ML3HZd04N7Gg2bvrHoPVbkQeM1n4kistXM/cujFYAA?=
 =?us-ascii?Q?3mpefpz8aFA82TjpHdv4XpERjD12gL5YHA2U1c7qBpBcpNBE+UBAlNuR23Qu?=
 =?us-ascii?Q?h0Itv/ilPPEaVzF2gi8BD+e0YwBomKkmZReTZJJ67jqiyaE4F9TcQTNyEqd+?=
 =?us-ascii?Q?ItzO3/R8lgwL/Sey1uwZFif66mjoM7QmZiRsptiXZmJGdZkZbZkvgA8yHc0I?=
 =?us-ascii?Q?MvgGTYCDZoJDt18JNoFPEgY615Lc+GJYO6xyMssufJZBWLuo9hv/3tay7kCD?=
 =?us-ascii?Q?nS5ESJH+GHzc0DN6/X6SVrWmyUE2HJ7XrLy+SsJVZSYkdsKEAIGX5vh20CmA?=
 =?us-ascii?Q?qDddtnLsfBpnDbqkO6I1UCxOg8lsxMNUKkPlVPku4P28MRsJVAUqxWvGJal0?=
 =?us-ascii?Q?HJaCuXG+b4sy9p1ukK8+f4g847JvCSPp5urhpOxhyeBjCqiZw+XVtKqa7juk?=
 =?us-ascii?Q?5z1Q1L/ASRdOVGHPtP6zcMWPEhNOqcq2+CjB0/0c9OqLgNxnHajbV27AG/f/?=
 =?us-ascii?Q?IRkUzd2mLTcrlMMoptrrzY5sfdzh4WGCJTck8TJ+LG/F/hKHWfRLFKRzOq5s?=
 =?us-ascii?Q?blsLYSt6KXIkxhwssvsB7AULkvqtNIEmUcvKxIXKyQAWPC3+O+LVkZfko2Mw?=
 =?us-ascii?Q?S503toy488p1Q9TjKPskFLb3XibLbQNLikpNIHn084A9O6bTIhdMxewxXMEk?=
 =?us-ascii?Q?wga//+AeQtHLTCzJg5eroUUBpzTjR8sGKBn58JJNW1ceOePs9DFORyLc6yYW?=
 =?us-ascii?Q?JT6Sy2VuEWdj9yI8hKUvXwZ9EPnA9oEV4wRaMypQTEtlIjFYsJ3Gwc4IKxkS?=
 =?us-ascii?Q?2vEow+Hunju5l8ImDfG6212eoaB6gcFt8br02zO8/hEGGIBgeeMXi2eckVJf?=
 =?us-ascii?Q?q6FgmruTxaRGGGR8HSU8omwM6a29P0Ok4fsyHHcHbNn3zi5p+FqqbV15wsP/?=
 =?us-ascii?Q?sqbZkf4dizy7CYtVw0a/CwmZwgbPrpXU+P6BFl0BkAs8yn7q/kYlNT4QAkuo?=
 =?us-ascii?Q?TlvHDtOhZFe/eKP5Bgff1oxgBC7XOD5x9t99IDwEcUz6M06jsR6gxgIzrwAv?=
 =?us-ascii?Q?J536ktzidGStKdBDPP5EHDPF162nVxj4MBJNk5E6CwncA93WkAxccQUlcbAn?=
 =?us-ascii?Q?VxL0IUnR5h/9zBpYYNtvucGEfKsawkIRxi0XTyEIMBcxANxrDc85wzEMIAVW?=
 =?us-ascii?Q?cVBEpw3ph49mnBJOUvjj49F3kus/hrAl2L6fnc/6kKh8yMJdOS1vg04GJwmT?=
 =?us-ascii?Q?AcLwX+HmEtOTWAHtaOb/y5RHPQrEHkWYZRwXgOeYZAnWtS3k0zNST5SLfzGp?=
 =?us-ascii?Q?ciuLsoVZ3cO/rR8k2f+9144J1k4ZtMc2piJ2jxA2QauUgEh8opJP6eNgrLeZ?=
 =?us-ascii?Q?qFfuU/YlmoWaRwquHP6cVSpa754kJrVbkMWI4T0DRsNmG9XF3WTBfgzhOrdF?=
 =?us-ascii?Q?B7kM4r7vIo9lecDKdWkXL0E0XZFgMfmvuxycJnWGeNRaF/kHZsyPLhz1IDrG?=
 =?us-ascii?Q?m1hx48wX2PXqD1oXL6YIch6uwPaJG4veyMufRqzntFvW9RNjYyd98fPhTFcX?=
 =?us-ascii?Q?iA/D0sl9MmqdOoBMJPEHrPcKm+n6N+5q+QVb3SldMnNXJSxAAoILbz2Je7j2?=
X-MS-Exchange-AntiSpam-MessageData-1: G1/XeCt3HwE/NVCzmMRvq5BKEykYXfBQoVc=
X-OriginatorOrg: siemens.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 67990f96-79eb-4bc6-823c-08df57861ae4
X-MS-Exchange-CrossTenant-AuthSource: AM9PR10MB4992.EURPRD10.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 11 Dec 2026 12:55:59.9429
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 38ae3bcd-9579-4fd4-adda-b42e1495d55a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: RmMfcabxV9CcTYQ66VsJNl9Q1FxTfsv8mxYs86N//Cd1Ug6JcCIugo1XHnGAz9b6s2ATHxU2kIGlsjNAMe0scqKzb3s10Mm6WJ80ztjA1rk=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DB8PR10MB3484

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

