Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.83.48
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797001257;
	b=JJp7RH6z28TofR5RsERuh/sBnK+bl1drYJNRLOxjQ3SAiBHQMpfrF8d/f6K0SS+/VF5x
	 H2V+VFaVSThaC59Fh76qywG7dMqwqFJd4ry+y93x4hMdlls3N6X42/FzVxVVZjuYJcpKU
	 VoTr1RLhwMAiQ9fGOb6kwWQBFruEF1hTu8QLn36IIn4UPFkswIOLBUU4VRdPJvAuomD78
	 MWj0Q0bsVBIx+8lfev+dYLz9b9E3GBpQ91TSer6147MqjCsEMwQheE+oOZ4mXm1yblqF/
	 7ueexoFqtEfLsahoJfthf/RcC012XAkJQgO7qur6xxnIuAbHPS5aeYBJe0V34JrAyVQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797001257;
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
	bh=YYaYzRjHlYiAJPlGQcjN66zt7ZV5mgMUisq2xzF2ggg=;
	b=KyRP1IFnHE8obhh3DtH/EI4wgdfx1A/GgVbpKE/ufHsp0AiW6Bn2BM2pi61AmmhV9Np4
	 RIC6stEHfAqmuVdsgA5SLhOOF+dlzFr/VboC8owj38lWLbE+DlBmaVLNkeTbv/LTNxXtx
	 8MkkFLWBdcEKpDqmi+y9/KIiGJ5Weg5wPBQxiPFzgHF9qPU0GcK1yND9rg3bycBuyxywd
	 v9LJ/4mfOIBeQiovMrwLiHfmj/hubE+3TIRBH+4vjycmH/LzOWkLgl7a506yJgqQEkYi8
	 FMPag+fA5YioseD1gT+H6EjQ8v9BDX/58zjnIL0dIrZ7h0v6267tRjjTyPE77Fe/5xw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=siemens.com;
	spf=pass smtp.mailfrom=siemens.com;
	dkim=pass header.d=siemens.com header.i=@siemens.com header.a=rsa-sha256 header.s=selector2 header.b=PVoc1WT9;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.83.48
Received: from GVXPR05CU001.outbound.protection.outlook.com (mail-swedencentralazon11013048.outbound.protection.outlook.com [52.101.83.48])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E0DAF606A31A
	for <xenomai@lists.linux.dev>; Fri, 11 Dec 2026 15:00:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E0DAF606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=siemens.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=siemens.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=siemens.com header.i=@siemens.com header.a=rsa-sha256 header.s=selector2 header.b=PVoc1WT9
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=RUff3ncKkDiJczP68DGo2Yr7SUgEMqmO1x7brd5kFrbulsL9bJTHn6iUdGKA6KvCnEJ1SSJAEEs13a/OX/BTWMU1XBZ4IzodA0eeDX4QtysmQr7FDNXiz3QhVsD166Sxv6NR5m4cfWq9U+zvh6oZLUXkxkrmfmZfxqTNJC8EE84I/0E7B7T3kHeAhagnAiOJIuuf/Zk3aOT9JLVpXWaW3Q0/RlLcoS+93AKGZpduMV1avC+FeDlrPDpfx8gaJzcKl18XlFe+BUmO0Qe2z4UBS4gNUVxKXFYr+UkpzEJ7GRBmF34kkybx77hF78YvdxhIfSuAW/w+m6LAVaQ95gfxyw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=YYaYzRjHlYiAJPlGQcjN66zt7ZV5mgMUisq2xzF2ggg=;
 b=mkyRlHiO4GFaBx2MnNkKmENdcv4s2YZJp6a3DBvydv9t8g1h2pASge7XqQTtrW67pUZ3/LE5W5IMkswVANpPhT8WxmSnNn/kUdRpOK73MHAVE8xpl1vy4ZxfQ5Bry76iWJFORLU+fUbxkeKtVrLkWZCYKZV77yZmlVIaBvrTL9tmeYLcREOCqxM6bf++Ad7AScLPNeq+uyWMszYRTa/vs2pNRy/cJ3/J+ZtX/PGD+lST7xvh77DhbMEQ38E6aVuD5wUZ7YLs4uaMWOqH+mTZn/6cNtj68XJ4ojyGUvJVZXkCz43cLo7zKhCMFj1xM+0YeqrV6Gin2K94YxcsLxt4Yw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=siemens.com; dmarc=pass action=none header.from=siemens.com;
 dkim=pass header.d=siemens.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=siemens.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=YYaYzRjHlYiAJPlGQcjN66zt7ZV5mgMUisq2xzF2ggg=;
 b=PVoc1WT9DnXAX1SwOlx4r2mdH3qyTMfV/qdqqjByj3OMlftscrCJfXySoq+8OrgrVoswPjFx96X/4frnBKmvc4gkvr/p4SN4C/Qomsx6ONMS0amjut9PouOUthNOvFY6g+TmEO12Zn9uCgHo1T0ao0joLWUG/B9pWbMJScI/9DxD1E0D/BYSu/BwDPhy8bfPQHZXQj8wGq6lNtY5UU57FpROamI2zZVk88gdNzMrfcgdVSAHyVCDrAfK/t/juQE1D91aavPvPwsT9zB3qJbtvIfTIEliL5WGaky31kdbV2JROn4oGAyrUDJ4i55JZUW7/yUMia3JUMfacXkelDJKeg==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=siemens.com;
Received: from AM9PR10MB4992.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:20b:3dd::5)
 by AS2PR10MB6709.EURPRD10.PROD.OUTLOOK.COM with HTTP via P2P; Fri, 11 Dec
 2026 15:00:53 +0000
Received: from AM9PR10MB4992.EURPRD10.PROD.OUTLOOK.COM
 ([fe80::5f49:b0e9:d295:22d8]) by AM9PR10MB4992.EURPRD10.PROD.OUTLOOK.COM
 ([fe80::5f49:b0e9:d295:22d8%6]) with mapi id 15.21.0731.000; Fri, 11 Dec 2026
 15:00:53 +0000
From: Tobias Schaffner <tobias.schaffner@siemens.com>
To: xenomai@lists.linux.dev
Cc: Tobias Schaffner <tobias.schaffner@siemens.com>,
	jan.kiszka@siemens.com,
	rpm@xenomai.org
Subject: [RFC PATCH dovetail v3 2/7] dovetail: trace stage switches
Date: Fri, 11 Dec 2026 16:01:01 +0100
Message-ID: <9312f01d44dad57a6d7bad56614081394d499368.1796046828.git.tobias.schaffner@siemens.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1796046828.git.tobias.schaffner@siemens.com>
References: <cover.1796046828.git.tobias.schaffner@siemens.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: FR3P281CA0067.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:4b::14) To AM9PR10MB4992.EURPRD10.PROD.OUTLOOK.COM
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
X-MS-TrafficTypeDiagnostic: AM9PR10MB4992:EE_|AS2PR10MB6709:EE_
X-MS-PublicTrafficType: Email
client-request-id: 60f9dbda-d3fb-488a-97b5-ddb853c0b8f9
request-id: dfa2a062-d758-44d7-a69b-08df57978999
X-MS-Office365-Filtering-Correlation-Id: dfa2a062-d758-44d7-a69b-08df57978999
X-MS-Exchange-AtpMessageProperties: SA
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|10070799003|376014|1800799024|366016|23010399003|11063799006|261009223027099003|55112099003|18002099003|22082099003|56012099006|261026121527099003|261021121427099003|261022105027099003|261102123227099003|261022075727099003|261026140227099003|261028144727099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	XPIa89s3UGyHPXYEcm35+FQMJiH+UxrveOTV9Qgyiu56d5HPwd07N8go3t09fBgDiu0wULaFF7W9U6DZqytRnLpxVU7fP9caJls16TpZ2P384tP4m+eDoUp2MMb5/4dqPQJELeavhQX1lr5hmRw8xQnXfVnjIlv3vsF2Xby7r27fIJ1m1dqYhoQBjX/A68u+BcruqxvYhHx/rikpRRJNnteu9igha4uBdkkAa1On6k6Sd3ap41d4U5xwd/Jm0xiDSMciOR3aUVH6m5ZFPjZasjKcoceqqB+3JJwdSrMOG8s0ako9NKIKE7nyaxLOjbsnev+QZbvkZ9lC5sfsQYlMccdcsk0B2dnS2wZGIQmSc/RKHh4hqY0LZOWUb5AIGAB4Ap123B4ktOsumvFfQ+SrRRH6S5LCEqvhqlwTvkcF8kolFYPPJdmZFY+yYNqw/efXUQ6WFJ2oyRDGTWIT+1pzGruLmFI0Pyt+H+cDhT5g3iEKKF5yBfzCPweO/QjqE9byLW7Mq2+lGPq2cGc+Koqx33Z+OnKLG7VZTHEnAq9taFb1LXI3j+hxNwT+x7j8FOgHWaXECJ5lRPaVo5gGXc+Tk/nSQrMLfcbK9AKS0nhkLavaM64zzG6Hvu9tQqmCjO2C4551Lx4c+XZwL2VaIIt4svlsY43b0CExHhV1gi83nco=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(10070799003)(376014)(1800799024)(366016)(23010399003)(11063799006)(261009223027099003)(55112099003)(18002099003)(22082099003)(56012099006)(261026121527099003)(261021121427099003)(261022105027099003)(261102123227099003)(261022075727099003)(261026140227099003)(261028144727099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?Pr7vFCIRfYjGYmXHkdNNarcEMlkx18QvY49fYkSIoV2iYvWbnhV8yHK9EoVi?=
 =?us-ascii?Q?3DNoZ23up4i7AbySRlHFShVQcVx0Xq3sSc3Nm6mVnFKgd5xuYJZEMRJIPOTW?=
 =?us-ascii?Q?ZLM70FTr0CRFlMSgotlNBtaGsTvcDjAkUp/thJCtPYg1ZqYHQC0j74cqtVDH?=
 =?us-ascii?Q?pMZ1iUFEcF0GwWQuvQH22GQ/OpNx7IHUO/9488uw8qJ0kwcu320uPZ8e1RqV?=
 =?us-ascii?Q?utmFHF8PvZnhW1e21wPY8/qng210XfVkgRRSSez4c1023GVlpr/nctsc5x0S?=
 =?us-ascii?Q?g7Vl/TW9ZEoK2sPOOknLDh9+XzsLECFJK/9uFBa+tF1SP1iVqt4QE3eAE5N4?=
 =?us-ascii?Q?dPu5agU5Lr9XuqfD1DN2SWKnnlJmLPhkx3lExxKs7Zsed15m/AHzxkNWMOKg?=
 =?us-ascii?Q?3gfNhmdpM4QL+2b0el/uaXEAomtG6foTlSgLwVkE8+j7ATkIfuRGfaI0JNYY?=
 =?us-ascii?Q?RuhD3qVYCYg/XeOL8etCuB7HcFmP+AqAg4RlIMmjdtLU5F3na/5TuB+FTDET?=
 =?us-ascii?Q?EzutUgaGg6p/EcZqNBk12Ft0rOt+GlQJRo1mkmy/jLnj55atJDoQnWLjnMS3?=
 =?us-ascii?Q?ECykuy+chrQpzoybrTipvOFhIC5QGgDzIX9D9TtbiQAG+Zr85iPGK0+Y4IIf?=
 =?us-ascii?Q?o8T2NlY4dIUFKA6H30ucjpF/b+sFw95CnItyZe797DmqOLU9ZaA6XnEw3TJd?=
 =?us-ascii?Q?LL0/zvaby6r9HCRcorNMeACYiKpZB/I463F009LSP8qiXb5hS2s5ux2OVlYK?=
 =?us-ascii?Q?n9b7Hk28FAkZwhPCLudwZyBjXIBn9A5x1rg4fWXw8hnRvpAwR0kCZMJVQLBN?=
 =?us-ascii?Q?55xqTjJVXLZr0xc8A6BOygukPDJTTTXI0cwDUREMJ6Kvihj0TlPkQbbo4vHZ?=
 =?us-ascii?Q?1jbcXMtrQ3ki+AhlXn3W6kuz+59oh5p/dg5AUa9bCXEl8zIK2XQjrDT+9Ns0?=
 =?us-ascii?Q?uzUhaIe6OcK/85i+VGXILBWZM56HnLNlNGKmLNaRBvdghzBqWjYCXl6EIfFp?=
 =?us-ascii?Q?fDKj12jDMepMMjxjUF4oFSdq3uPt7SoiuMDzOTtartuTJGjU8zcp8CNAYSLk?=
 =?us-ascii?Q?rR7jyFsC5QDI4A2oEmuYmtgyuukpghl8BAKxepXon8+efAfWX3O8Y8XG1fKB?=
 =?us-ascii?Q?PLB2hhz5c5+UvgU8eKFVAAvfxxddEm0siksDWBWkpJyY1NjCzdrSDM4m76vz?=
 =?us-ascii?Q?0T7Q6c/S2XqTkzjHm+Ni/MWTssxi7WfpxogjWGj6JGkRNHaSW83GK93I9NPH?=
 =?us-ascii?Q?cNbc+5pnF6jTvG/9jKU1vmcydMv5EZLmh0cfACQLYr8usRkYCRch0lM61NgS?=
 =?us-ascii?Q?IoG4WZIL03TXUPYk6HNGVXuKYB8oCi5RTgX6gxGlAbKDSO2DeNIRtwr9+bVA?=
 =?us-ascii?Q?Pf8wdHdZPOiBNvFpVhZjQp4Hxh0f4MOk5Lig+/+qOE9bQmF7xBPq99ewjjOX?=
 =?us-ascii?Q?vL+pjnoTgZunkGTgMP1K3yDT1FrrvICNbZXvcHIP+IHaemZsX+vE+eYlOR7k?=
 =?us-ascii?Q?Sqof2K7Trm5WCWZYx9iY/K0vMfT7b0qJXg5OrrApinjwsrYZ2OcpCvYE4Flt?=
 =?us-ascii?Q?HUA32pyrMHxBum3ucU3y335A4HtvbK8EBx+t+Y6nDzNnLACs7NrH6VxVGiwU?=
 =?us-ascii?Q?KwSDgJb7FbjijpGtNcyPIBK047tneTjcXXsjWjdELXjnGlmh5y3Unq/0fNia?=
 =?us-ascii?Q?QwoOpVM8H+45HV8Kvcj2tD/LG9ca4T3MaIeyjYQBAgqx/GxBw5MM6WdNZT0v?=
 =?us-ascii?Q?VQaOp/lBrsqZy2mI5V7Wb3yUjSQ2Og+06FZv/N880ScQpLJIsgixA2LJMoOi?=
X-MS-Exchange-AntiSpam-MessageData-1: yYUVHHK4j/rCDNIW8WlL1xIqtvs+rVZ076Y=
X-OriginatorOrg: siemens.com
X-MS-Exchange-CrossTenant-Network-Message-Id: dfa2a062-d758-44d7-a69b-08df57978999
X-MS-Exchange-CrossTenant-AuthSource: AM9PR10MB4992.EURPRD10.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 11 Dec 2026 15:00:47.1455
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 38ae3bcd-9579-4fd4-adda-b42e1495d55a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: yBUf6QonrzIsgJU2tuTo5wa0TiEZ6tTGZSj/lXXPEHeJ0CCTHcvYPPBTi6vZDKwvQBK67eF4vdX4aJwjAHwsKRt1vaGHzHj/hdMGgDhB0vw=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AS2PR10MB6709

Add tracepoints for a task leaving the in-band and the out-of-band stage,
for use by the Dovetail RV monitors.

Signed-off-by: Tobias Schaffner <tobias.schaffner@siemens.com>
---
 include/linux/dovetail.h        |  6 ++++++
 include/trace/events/dovetail.h | 23 +++++++++++++++++++++++
 kernel/dovetail.c               |  8 ++++++++
 kernel/sched/core.c             |  3 +++
 4 files changed, 40 insertions(+)
 create mode 100644 include/trace/events/dovetail.h

diff --git a/include/linux/dovetail.h b/include/linux/dovetail.h
index 127d7a680cc7..a78c2c1662b9 100644
--- a/include/linux/dovetail.h
+++ b/include/linux/dovetail.h
@@ -18,6 +18,7 @@ struct files_struct;
 #include <linux/mm.h>
 #include <linux/thread_info.h>
 #include <linux/irqstage.h>
+#include <linux/tracepoint-defs.h>
 #include <uapi/asm-generic/dovetail.h>
 #include <asm/dovetail.h>
 
@@ -163,8 +164,13 @@ void dovetail_stop_altsched(void);
 
 __must_check int dovetail_leave_inband(void);
 
+DECLARE_TRACEPOINT(dovetail_leave_oob_tp);
+void __trace_dovetail_leave_oob(void);
+
 static inline void dovetail_leave_oob(void)
 {
+	if (tracepoint_enabled(dovetail_leave_oob_tp))
+		__trace_dovetail_leave_oob();
 	clear_thread_local_flags(_TLF_OOB|_TLF_OFFSTAGE);
 	clear_thread_flag(TIF_MAYDAY);
 }
diff --git a/include/trace/events/dovetail.h b/include/trace/events/dovetail.h
new file mode 100644
index 000000000000..785a653252d3
--- /dev/null
+++ b/include/trace/events/dovetail.h
@@ -0,0 +1,23 @@
+/* SPDX-License-Identifier: GPL-2.0 */
+#undef TRACE_SYSTEM
+#define TRACE_SYSTEM dovetail
+
+#if !defined(_TRACE_DOVETAIL_H) || defined(TRACE_HEADER_MULTI_READ)
+#define _TRACE_DOVETAIL_H
+
+#include <linux/tracepoint.h>
+
+struct task_struct;
+
+DECLARE_TRACE(dovetail_leave_inband,
+	TP_PROTO(struct task_struct *p),
+	TP_ARGS(p));
+
+DECLARE_TRACE(dovetail_leave_oob,
+	TP_PROTO(struct task_struct *p),
+	TP_ARGS(p));
+
+#endif /* _TRACE_DOVETAIL_H */
+
+/* This part must be outside protection */
+#include <trace/define_trace.h>
diff --git a/kernel/dovetail.c b/kernel/dovetail.c
index 77be202217eb..b97406387145 100644
--- a/kernel/dovetail.c
+++ b/kernel/dovetail.c
@@ -12,6 +12,14 @@
 #include <asm/syscall.h>
 #include <uapi/asm-generic/dovetail.h>
 
+#define CREATE_TRACE_POINTS
+#include <trace/events/dovetail.h>
+
+void __trace_dovetail_leave_oob(void)
+{
+	trace_dovetail_leave_oob_tp(current);
+}
+
 static bool dovetail_enabled;
 
 void __weak arch_inband_task_init(struct task_struct *p)
diff --git a/kernel/sched/core.c b/kernel/sched/core.c
index 3ec77a682c4a..aa742a4a9464 100644
--- a/kernel/sched/core.c
+++ b/kernel/sched/core.c
@@ -88,6 +88,8 @@
 #include <trace/events/ipi.h>
 #undef CREATE_TRACE_POINTS
 
+#include <trace/events/dovetail.h>
+
 #include "sched.h"
 #include "stats.h"
 
@@ -10689,6 +10691,7 @@ int dovetail_leave_inband(void)
 	 */
 	if (likely(__schedule(SM_NONE))) {
 		arch_dovetail_switch_finish(false);
+		trace_dovetail_leave_inband_tp(p);
 		return 0;
 	}
 
-- 
2.53.0

