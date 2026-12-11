Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.65.29
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797001259;
	b=1KuXXxgHZ2sdach7I5asP7JlIw1TIh385sT5uRVUcla6TxqZfitybSebyEbebWunrGAD
	 CXvOVz1GToSs4D8BXZ1fD0IZkDU4NnI2vwshQqsMRhtSqwedFAUQw+ibxFgIjAf4mbeML
	 zGoWv0tMn0vvkP3EWLpBSEZqVIgNQExN9zUs8mFtZmoGBJkMTyCjshZs4QCIJSKA/s7Uu
	 gHsDa4yWR299lvPCpOk2Q17oXdSLp5vr2vB0VSDhoqFONUUTSZ8DL58XRRBy5rslNOkvf
	 jptUe2H6cLhNKxvB4B3GCJoXFeA8b2o0PNQcK/sNde/Tn9PnqSd6lgCyAhHrtsAexxQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797001259;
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
	bh=TmkLHOXBmXRL4D/rfwB3IQeOWYhgI44day6P6zPsdmE=;
	b=yMfmvUHqrjuOllVDlTcQ+124OZ34/jQEYfZW3tOlXXG/Jm/7I101WxAIay56D7bxQyw2
	 wVzfpH+tBQkVwYAtJjKQci1aWrSqWgrjl3xU5Nse16bNKVo+QpNhOsmpgWZbSncr68BLA
	 jlaj7oryl24QhDBuXsyT5vmYs6RQ6BaQ8ebE0I3DmWOZigLnqVhsCLNZWAJC+DzUf9NUP
	 i6hVNHW8dph5RwnDuFMaVc+JeoC/HpO83XOhrz+wCIROP5nGDBtVh0kyFtEstxnZzt+X9
	 vEa3H+XL5XJB9YkJSRmwPcaxcMOj+YjWF49VvrcH8zd/joC7JgK5NsLogugBb/pWnSw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=siemens.com;
	spf=pass smtp.mailfrom=siemens.com;
	dkim=pass header.d=siemens.com header.i=@siemens.com header.a=rsa-sha256 header.s=selector2 header.b=O3i+yoPu;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.65.29
Received: from DU2PR03CU002.outbound.protection.outlook.com (mail-northeuropeazon11011029.outbound.protection.outlook.com [52.101.65.29])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9C753606A31D
	for <xenomai@lists.linux.dev>; Fri, 11 Dec 2026 15:00:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9C753606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=siemens.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=siemens.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=siemens.com header.i=@siemens.com header.a=rsa-sha256 header.s=selector2 header.b=O3i+yoPu
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=O8aPIplOgA2YURTP1KcRuTOXVP/ASDDUGPPCbtMZw3py3cA0Cdpk8seenFTzVNheS6CQqX3N0c8a1XND/WHqKWIJoXCaBIY7qppuqF8IAi8zw95aRqVrIPfUGIV2l8lYjJBdAOgJ+RsFCDk7VvXEDu02tH/Ig7a34+wU71Tbfw/frf1xekAMUhgkuoBo/GfwFgtvBnVp3TmE81+gDWGJNht7hgrFPT5a6fcMD7QM7tsRNOca5oVzpJTQyJBx12TFB5c31FDb0MGZ/hMunPxa/+6MgxfktP14E4HO3hPYfKzvL6G4fhPC2lNlA+p4m44uDlW7pgglLk0WgJONLuwRkQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=TmkLHOXBmXRL4D/rfwB3IQeOWYhgI44day6P6zPsdmE=;
 b=kbodrpis1lF4FnMsMfFy0ggB4WrNqHJOtYv/sDJm4A40+OPKfonOw/nWia+7PxVyyDPmGzGNMdrLjOqnYVPI/EokSvhVAAZ4aViWTd8YJBiD6uDvn5P97Rdx4Iqp7dGUJK0dDvSv75QrkUQeNsZoVvgydTkqvFOFv2hRaCADwud6e2FfIPWOuVTs9qFGhXc4RO0+DZKSHp1CEtQQ0kEo8rPgeu5ThGAaSbOiT/+NgiBBPziAVYmZeUMeIt/N0ajeQKlqrz4nO0nooZVdZK/BnRXVKnchSPZ3XJ3tV+lylaBZj5BOwKfvgqnBAHs+ghKhYv4qdChzz6F2pBMXb71zRw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=siemens.com; dmarc=pass action=none header.from=siemens.com;
 dkim=pass header.d=siemens.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=siemens.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=TmkLHOXBmXRL4D/rfwB3IQeOWYhgI44day6P6zPsdmE=;
 b=O3i+yoPu3nDIY7d/qEY89IE1Ls/3nDRkqObOghiJhgWh0Eq5wAUVaW+koEOjeJGydJ50J5R1PF7Z3QBteH2ug2mNnM8muChPz/qT5b4tHU6+BTUvAURtFVZmqhjNxtiWkirhO4h+OY/hetqRxj3ho+6LD/4zSQAfx+xsZY7V/92eKXunD4CGSkL/WMgb41u6ZRE1Y69EqXeq5Vt0WHN4Hckx57jHJgA7UKR66BueC62jDLzAH7JfhSFy60nbQP3R5vhNwuuYwfawoy4d3vXFNsYedwE0R6/TaS67+eF7uFZJPHFpMlyGKPnsQoWZjtpopRpX0XIaG3H7V64Q58nd0Q==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=siemens.com;
Received: from AM9PR10MB4992.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:20b:3dd::5)
 by PAVPR10MB6987.EURPRD10.PROD.OUTLOOK.COM with HTTP via P2P; Fri, 11 Dec
 2026 15:00:54 +0000
Received: from AM9PR10MB4992.EURPRD10.PROD.OUTLOOK.COM
 ([fe80::5f49:b0e9:d295:22d8]) by AM9PR10MB4992.EURPRD10.PROD.OUTLOOK.COM
 ([fe80::5f49:b0e9:d295:22d8%6]) with mapi id 15.21.0731.000; Fri, 11 Dec 2026
 15:00:54 +0000
From: Tobias Schaffner <tobias.schaffner@siemens.com>
To: xenomai@lists.linux.dev
Cc: Tobias Schaffner <tobias.schaffner@siemens.com>,
	jan.kiszka@siemens.com,
	rpm@xenomai.org
Subject: [RFC PATCH dovetail v3 4/7] dovetail: trace out-of-band trap notifications
Date: Fri, 11 Dec 2026 16:01:03 +0100
Message-ID: <4735d9c8902ff9b714d295ed092e330974fe000f.1796046828.git.tobias.schaffner@siemens.com>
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
X-MS-TrafficTypeDiagnostic: AM9PR10MB4992:EE_|PAVPR10MB6987:EE_
X-MS-PublicTrafficType: Email
client-request-id: 3621f907-1e0a-486d-8fdc-03cead168acf
request-id: 23b871b9-46ac-46f0-e4d5-08df57978a2b
X-MS-Office365-Filtering-Correlation-Id: 23b871b9-46ac-46f0-e4d5-08df57978a2b
X-MS-Exchange-AtpMessageProperties: SA
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|10070799003|366016|376014|23010399003|55112099003|10067099003|261028144727099003|261026121527099003|56012099006|261021121427099003|261009223027099003|261026140227099003|261022105027099003|261102123227099003|22082099003|18002099003|11063799006;
X-Microsoft-Antispam-Message-Info:
	gMl8isRXBUhUdxI3/+mi/nk/87P9mMemqzUUFZ0IUkUmOwRtFEonpfRdpJ4X2MpPlzjkjQmi0xxe3OYOK7ge1yW+zBYY9CsHv1/2uihvElEBc+1IBeDuKrMpV76+GMVt6emuV8aaxxec3L0ISEyvUCgM5KoJTG0wd/gdF+I+e/TeKCpjKBmdLCk1olRJD4cvmaZMUxJC+kQthyU+howXFvdEIeLz3BrLHmEuaMfol8QwxOHIQIURUoVr+TX2GlDUAI9PJmgS1rZB7Uxx+AlhTMVyH1/SPQhvPmRjpTjs/inhs78DQMwOI2hpCQ3nAUqTaO6keJWm7yuTbPynXhTkJEaG4cCT1LC6124qFZqjskf6AoJRIA1L5Zg3E/X+LuI09dR2ynfB4zg6V7StdOFUivJslvvAYRvvqhbN4jZneUfVq5nDGEFjKyI0sjpQ6wpIvVsui/NqSam8hcNDnmOHX35mIpcNRN75I9/+fjmLR8LDtHAEZFARAx+ftlG8cZUNo+c+qjz2hf/AukBWfaCO4ovU0SmQ+4DWAuYX/5N06/ijOiRFhFIe7np8lS0rd8KSc7IC5+z3vuE9rZTYTcdWU/LLtRmC39HxsjfDI2PFd69Ijl1/zWCW/1/RrZHOyuVBMimBnd0XMyoXmg0XaunrBAFDXsi0vdoN529MKOMsdho=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(10070799003)(366016)(376014)(23010399003)(55112099003)(10067099003)(261028144727099003)(261026121527099003)(56012099006)(261021121427099003)(261009223027099003)(261026140227099003)(261022105027099003)(261102123227099003)(22082099003)(18002099003)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?XwFWaHmto9t3fHvKReP3oKwol2Fz3NR9xb1r6ggnd9R3TPldR6CMpZbJkLww?=
 =?us-ascii?Q?w81Xzq2qxMrKOeer4IwPIVWN5FHnOo9rBEpdhPVgILJ5GyIA+KCxNhQZ9HtP?=
 =?us-ascii?Q?MqEIf/dK6o9q/hE6az2X9W3WbfPGitHribfqyl740b47s6xCpAkrGpcGvdPd?=
 =?us-ascii?Q?M1rj6pMukSYHGcFZVlXWTdRjxDbgIR6s/FAeCRNo9Y2bvL9YrkSgnbOVgAy2?=
 =?us-ascii?Q?ZpSVH7f8N4WXG1hLPFjPQLbRKfaf0hTjx9DWK4syhJMiMkmq51N+Idp4kKzD?=
 =?us-ascii?Q?mYsVuhvHsQjbSnZHnql1xTXUu7wjyAAvm87a2o9/at2WnpjgrsU+GA1/aB2R?=
 =?us-ascii?Q?IYZLToCP5Z9p+8RFr6tDsmZrCjZBL+EgZU7yigGuyt1C/EdCpAhaBBG21vw2?=
 =?us-ascii?Q?SmAp8c3Rd1vYCsKxVrDAKaWtnhkgTC0KfRL6zsPQVfVZv83DqFDv0eFuFNmy?=
 =?us-ascii?Q?/0B+e1/tD8fxWaLHVNC2x3kXSkTI/Rgd0aNwucXtSLu7WdV9gYQfvob93/sJ?=
 =?us-ascii?Q?qOKWbIkmIadNHUe9BF4WlJ38thCvkxp4mJuUfndixmAPN/EbvbQrGgslMaSs?=
 =?us-ascii?Q?KIL9aEEwuztf1DiIfyKdSfVT+6c+SKRus9581wrhr3tJ6Gnpa+7+s5aV2Vk3?=
 =?us-ascii?Q?SK1/B0GyiLEs8ZQnYhRKqk2c6FjqapIHa9MA/jIxyRRCVEXdc2erZbEmmFt+?=
 =?us-ascii?Q?dN9D19v5lYbPagoyqYY4zGNAphdRhVk8PgSAtXeFkUy+l81PilcWorTnmWR7?=
 =?us-ascii?Q?0p0WwBppHQN+sSS5HJbtBN/Sqtrd/SwEI+tuOkeZ8bE7PgT5zFntbqeoTr8w?=
 =?us-ascii?Q?sYih526Tu8DuLWxKzhhHJQp4pIeJEEvabIgoPd33TMTzyuzKL8mHN0dd4F8i?=
 =?us-ascii?Q?sPE2K5r/VZtwDAoSlpcWjuLeth3//SlmwD4s1Fw/iDg5DjaK4ZOUR+DN9Sza?=
 =?us-ascii?Q?0lqnR/bliSgc8NbgwTcY5MNEiUxJ+fUXGT4/JIIf5fewATyGsCvguBIxNF3I?=
 =?us-ascii?Q?uGPBNfl1vKRPUcVw3xSbdQAtlB15jNDjtvP88ix6wRPFLzZAGBszdvfSS5fM?=
 =?us-ascii?Q?PUqpJxRBBzYzdBmo79YnUtbacu+VglOXthpZ6fUPovQt6VIzlRkGYCr5C/Wl?=
 =?us-ascii?Q?ymCv2FuX5EbzpwbekB9MQw95dXTgYhVMYh2KNK+j2irztWUvaGDdbbZbZUTb?=
 =?us-ascii?Q?ej8qIRP6e3d+sq8YkkoVwLRe2yKfomUK7NBJXodvxOCkL1ub6Nf+D3SZewuL?=
 =?us-ascii?Q?cM75zcxVuNDJJl1yiEM7YEr1R5f3L7PyZl9GnWn627Ezwvw0tBr2YfibdrOE?=
 =?us-ascii?Q?I+iMU+zenK7FwqDMFl0CsO6EfO21cfhG4+Cf1JF8nHfLVy+kmkgMYQn/IDAG?=
 =?us-ascii?Q?LyzRJVqTLouIUZusLuH4fh0ufMbVChqpfWoHUGsfuDrFzX4EVTFg+Jb23H9o?=
 =?us-ascii?Q?9ci6KQOAl65K/C57/1XF+Q3ef9xAebEbNQrbr96kG8yMegSylKZsKynLb9lB?=
 =?us-ascii?Q?BVc1lkYp7aaBQcTsIkdAGQmcpjux0j6qTjE8yGvm4IcahXKuhSs4h1N0YzzW?=
 =?us-ascii?Q?ONFxzrXlsm+J5sY80swDq/YXV6m1F9FAJ3IM570+hp4qiIz7e63+I6qNDCqa?=
 =?us-ascii?Q?M0K+uNZ8SFlHxLOv2nc58GaTCa8paWemu9Jcq9KS/u4YAg5NrchU1MSaRjv0?=
 =?us-ascii?Q?fpJh0IHGZOXP8u9TqdIExxSTZI/8fZ0LFdvl6uI4pg0KwRw3apvfd+/iC5QR?=
 =?us-ascii?Q?519ICyIPV4KRCwv5uXbv3BlhzJf3OpouoQZFeIqEbJI698fLmyRIUd4L6Ra/?=
X-MS-Exchange-AntiSpam-MessageData-1: N5j94IKRUjriq8usk57ydjfsXHxp5QaUVAk=
X-OriginatorOrg: siemens.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 23b871b9-46ac-46f0-e4d5-08df57978a2b
X-MS-Exchange-CrossTenant-AuthSource: AM9PR10MB4992.EURPRD10.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 11 Dec 2026 15:00:48.5176
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 38ae3bcd-9579-4fd4-adda-b42e1495d55a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: zC5BBda6fg+jcu9nPs7ZQYogddmxhe+8wmtVXhXfzJUTF2WzvpGbJDQiRb36aiyESO8WH51KGUw4I8DzyXmedkZEF8fE04RVMQeQar8NfHo=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PAVPR10MB6987

Add tracepoints to oob_trap_notify() and oob_trap_unwind(), passing the
trap number and its register frame, for use by the oob_trap RV monitor.

Signed-off-by: Tobias Schaffner <tobias.schaffner@siemens.com>
---
 include/trace/events/dovetail.h | 9 +++++++++
 kernel/dovetail.c               | 2 ++
 2 files changed, 11 insertions(+)

diff --git a/include/trace/events/dovetail.h b/include/trace/events/dovetail.h
index 785a653252d3..86d6405e84f5 100644
--- a/include/trace/events/dovetail.h
+++ b/include/trace/events/dovetail.h
@@ -7,6 +7,7 @@
 
 #include <linux/tracepoint.h>
 
+struct pt_regs;
 struct task_struct;
 
 DECLARE_TRACE(dovetail_leave_inband,
@@ -17,6 +18,14 @@ DECLARE_TRACE(dovetail_leave_oob,
 	TP_PROTO(struct task_struct *p),
 	TP_ARGS(p));
 
+DECLARE_TRACE(dovetail_trap_notify,
+	TP_PROTO(unsigned int trapnr, struct pt_regs *regs),
+	TP_ARGS(trapnr, regs));
+
+DECLARE_TRACE(dovetail_trap_unwind,
+	TP_PROTO(unsigned int trapnr, struct pt_regs *regs),
+	TP_ARGS(trapnr, regs));
+
 #endif /* _TRACE_DOVETAIL_H */
 
 /* This part must be outside protection */
diff --git a/kernel/dovetail.c b/kernel/dovetail.c
index b97406387145..fb61d84e140e 100644
--- a/kernel/dovetail.c
+++ b/kernel/dovetail.c
@@ -292,6 +292,7 @@ noinstr void __oob_trap_notify(unsigned int exception,
 		set_thread_local_flags(_TLF_OOBTRAP);
 		flags = hard_local_irq_save();
 		instrumentation_begin();
+		trace_dovetail_trap_notify_tp(exception, regs);
 		handle_oob_trap_entry(exception, regs);
 		instrumentation_end();
 		hard_local_irq_restore(flags);
@@ -313,6 +314,7 @@ noinstr void __oob_trap_unwind(unsigned int exception, struct pt_regs *regs)
 	hard_local_irq_disable();
 	clear_thread_local_flags(_TLF_OOBTRAP);
 	instrumentation_begin();
+	trace_dovetail_trap_unwind_tp(exception, regs);
 	handle_oob_trap_exit(exception, regs);
 	instrumentation_end();
 }
-- 
2.53.0

