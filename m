Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.65.49
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797001257;
	b=ci/QfLhS42RuWA+PHRal5JopyNizLvp86W6MqDkajxOm2XnGtfCfTVVmTmwufhNva0Jm
	 /y4oCAPAFc/tlh8d1gI7Rf6sTjF3PnbahwXUifC/WlepNE1WU+XiUZhNEUlaVqTKMPeM4
	 IZ0UYfqYBwcL7j5hqwxe41Bjig6XiE9IivDjgRtRkU6cUCksAVjnLl7VYV03gCdZUIbNz
	 YiOy17+xsnhoEEKh2x+sMBDN0pTo53JkIjB7Je7IDCCBkm1O98O5UwzPPkTg7/ydSoTvT
	 VDhNu7QA+7MqWOWptSwlrzfrg+JRK5nJMt6LVAVcCHThiDRsVa/R+KfcIwNeibDiVXQ==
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
	bh=6jl/QOH6O8oMDdfEKwgof7vo8VIxMWwViSmA+7vP4bs=;
	b=1LE1g6wCQP+/4lQM3GbXq/+zpgNQ+mxt3aWqf+PdfWjhhkm65bYJh4nzk46nnIBuxOsD
	 W0WpOHAqGafjT+7Kp9g8K4OYpyH74ewv+DdVSzbeys7C8RI6aAnle0fQHZHG0+shJqopa
	 5HGSZvG1xcehu7E/ygsU2gprv8t2+GHTTHIx5EWWLCw873/lP27DJbkgSwU3NEiekL4EA
	 CslIftvEWKAy4r7s/z8zVadWzw8Flcq+BDQW70ryJXTMpZQue6gwuHTm/sL2nUqVnlwCA
	 7ddSKLVUsOkB04FDah5ETUovcxyxHYKzzFiqhhcSf/kDETuBCh7pihrb961ld2W9PdQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=siemens.com;
	spf=pass smtp.mailfrom=siemens.com;
	dkim=pass header.d=siemens.com header.i=@siemens.com header.a=rsa-sha256 header.s=selector2 header.b=B9Wsppl2;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.65.49
Received: from DU2PR03CU002.outbound.protection.outlook.com (mail-northeuropeazon11011049.outbound.protection.outlook.com [52.101.65.49])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8203A606A31D
	for <xenomai@lists.linux.dev>; Fri, 11 Dec 2026 15:00:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8203A606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=siemens.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=siemens.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=siemens.com header.i=@siemens.com header.a=rsa-sha256 header.s=selector2 header.b=B9Wsppl2
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=dbf8wRUAX5F/9P/4/vTEZJgJf7ixp7UwiB7gQsng/KoFH2oLcVnr0fY7ICepoeD4Yf5fO1evOcT8bNH0D4rvS61/W4YvFSZ42qJJWs3W8d1cq32SLl6usyqtlidvNIIR7R9R6YLGaEkZbCJeztTYVTr0fdI6TwJBPjo+Osg8iS5hFZXYqt3sIeaXkSt6FDJO7dGdXDZmZcRZZ6+5XngPv748Q5195OvPP+CgdjS9pNdq7icD/tAlUZ1RBd/U4NP1+wFwpxI0PT7+bRW4stO8mPwaJbKawfO5euxowMCeJqKkJM0xewgfrUrKxdBoCmi7on1YPw+U+B9Lzoy6UMzHPQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=6jl/QOH6O8oMDdfEKwgof7vo8VIxMWwViSmA+7vP4bs=;
 b=wpmAG7sK3FNzo7ZYDxc1CqK4xbzcjTb10oziDcBBDoNMOLKCf6UisnJwClAeanMSc3/ZhkPGF/rFxjWyFc46aaqKiNs4jychpD72NIq4bvtuFDE9X0FBmZZ4jSyp2IJvkJeLIdtDA6wow70Q6OjywWOokyPIlYcxJpFJpIvOffXhzYiEiIsHxbh2Nz0xzMq1Hl6mF7+bsHY07jw5k1iVHR5dNXI89WlR6y0MSfDnc07g7gxKMDsmQ5kzLQPhhcIxbf2zqvXmIXqc7/mB72uE8qYlQvKWMoRzVxCPzU9obcd6tD86HjehjnUq5l7yZdXrj0YBuZtM/hqmae+1M7LxxA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=siemens.com; dmarc=pass action=none header.from=siemens.com;
 dkim=pass header.d=siemens.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=siemens.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=6jl/QOH6O8oMDdfEKwgof7vo8VIxMWwViSmA+7vP4bs=;
 b=B9Wsppl2T66FroWNSENk2g+JefJfAQDFj3ABhm1dydB/s8j4A0sj6fWFg55dnw+z4tkOdgxzm4RjD4edaTkIzou/1lgCZFdmuDt4XUjNJR5QPjmDJ/hPUR2136JaRaGQ0S5kcSsQOpTF5u9N5QDhacObO6GeMznfhN0vlN+hHY8Nqehd1k+H9uGPUsTnRDcuEBr5TTI2UaZAxNubVh0JBqrRkVQKMkj3Ui5m72CZ4pNrGf4sKi+3oQ6KQAFCz650cGvfKlc8SQRuMg4jrzzV30c1ksBBLbUCoykbQZzmdL1HGRYKydZBo+ZGz+v4wbtNmh2etyjNwrT3we95lYuTdw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=siemens.com;
Received: from AM9PR10MB4992.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:20b:3dd::5)
 by DU4PR10MB8513.EURPRD10.PROD.OUTLOOK.COM with HTTP via P2P; Fri, 11 Dec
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
Subject: [RFC PATCH dovetail v3 3/7] rv: add dovetail container and offstage monitor
Date: Fri, 11 Dec 2026 16:01:02 +0100
Message-ID: <4208ec47f6ae72fc1bdab237865761602409d6e3.1796046828.git.tobias.schaffner@siemens.com>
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
X-MS-TrafficTypeDiagnostic: AM9PR10MB4992:EE_|DU4PR10MB8513:EE_
X-MS-PublicTrafficType: Email
client-request-id: c4895ca3-cfd1-496d-b4e5-bbd9cb1cd0e6
request-id: 80b876a6-30fb-4b20-5f68-08df579789de
X-MS-Office365-Filtering-Correlation-Id: 80b876a6-30fb-4b20-5f68-08df579789de
X-MS-Exchange-AtpMessageProperties: SA
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|10070799003|366016|23010399003|1800799024|376014|56012099006|11063799006|6133799003|22082099003|18002099003|55112099003|10067099003|261026140227099003|261026121527099003|261028144727099003|261021123027099003|261009221227099003|261009223027099003|261021121427099003|261022105027099003|261022075727099003|261102123227099003;
X-Microsoft-Antispam-Message-Info:
	GElxTs1cwprMjwKqMoqV4BDsJmzgim36qoG5B+2SMXE4mioupmcnfEuusFxEIw5BVZgs2lJgN0wsupSBzQyQf0C62OagtrZlf+hEtOLUNTARb2qcSCvz+GApCAoRRLw4+rXCQDORdRWGJM4A9YCGruLKdK+inJGlY/t4I34RHFy/7dHnH792tvpmnekLz3fiEF8Ig7LE3+Xt1RPsvBVvVB7CbhZNvuM27wlpJoAr0bRPRG1RcvYDbakpIB3ZWq/ElvhJKB8UKBlYvnGdrcTe+rgnxWaLdBrsn379VWFWrF4BlIGZG7AL496D8ceqP/d8Zr0eTVtBuiS8X8+a8syFlVQX0FLDhP/8Cd319svF4l7fvfcokwT0RvUmyDvZ3SjnqzQokkOnWiAYZy2rjQYBYSpj1/U1ZzKSVHi1/C/FXAOd6MIh6mSw1iczAScWqEr+o2fYZO2hPIHjccQBPsOgzOIJkvDGcWh7ZTkPuTzl932XoRyLKUIOXlUNuKosQnHnnTQHhqicmOKsEwoOZfHOlGn+xRe5VNCXq1LQFs+i+rd7n3+Lg6g4xXNjLVlmxfYM3bbMys8Ob0AiXoYGrfAVbLhcU6eu6zwDVbw5m33aoAwNUPpYE8wXqZZIX8jPz/t4Ch/sqUrg5V4FucqzFV8UE62rKg+4N3DqgxAuKcWnPl4=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(10070799003)(366016)(23010399003)(1800799024)(376014)(56012099006)(11063799006)(6133799003)(22082099003)(18002099003)(55112099003)(10067099003)(261026140227099003)(261026121527099003)(261028144727099003)(261021123027099003)(261009221227099003)(261009223027099003)(261021121427099003)(261022105027099003)(261022075727099003)(261102123227099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?rycGv3MXnlyaUeNGJQiu8xsop9Ck0TkC2xqchWBRwipg2nX20mxGh0YehJdv?=
 =?us-ascii?Q?+NfLUyMSTQMeRb1jaNv4U9RAC1WBfHowIEKflf0Pgx0tUf9Rx6gFX7mcW/v4?=
 =?us-ascii?Q?JOw0+wyWijhNWlw+/rIpgnYz6DKkCVR47vSKST4diL3Y1Wj8SeF1wpf36V3f?=
 =?us-ascii?Q?Vf+9QTomrhedw/nsBtSbNpQb/v69NspZ36fPMJyLumm5mCPtqF2BRUvUZ+Yn?=
 =?us-ascii?Q?NlrGzqtLwp1MrJveMs5o2rUpK/eui6U7URP79CmM6jSB/RDW21OJ+RlnfcZM?=
 =?us-ascii?Q?zx9F9V8OQn5qFud1rJOsJnlyhEzQDQzB9jROCZaoQ3syKCjWuu5rCM2YC6AL?=
 =?us-ascii?Q?DzzFV4Z+WKy0pkZRGDYNQ7NwqF+xa1/b35J8PN8PlzHQ9krJDvG1eC5IM5eH?=
 =?us-ascii?Q?HBplv3mZAa3/XvnbHIVLCTuSB9k1VMdcFen6NmiVTuws3NvZ/KOrd0LdqGVj?=
 =?us-ascii?Q?jie2kKrPE0x2r3Q7TjlqaG6ZjTOJT7MV3jMWHK8zFcZmR0tysqf7Z1tsVcmQ?=
 =?us-ascii?Q?HszMt40KE+oPZ3PC9IKnZEKB/QaxgqSRtuaoPRUYEqb6J3ZjVuZf/kFyDNHG?=
 =?us-ascii?Q?SXe20Ih83ptaDbwXvqv/8XvUjX8/OF4CvnGN6fU/Tf2dKWuZnKXatX0rso16?=
 =?us-ascii?Q?ZGSOEgENAniFFPAdFW7+ISDMvizGtSr29DSIsaBWyzxZBBwAzpT9ILi3gZ6O?=
 =?us-ascii?Q?/VKg9OEdmBD/0ILTa1ZW7mkOsZ3uKA064BWj0Gm2JM9cpBf5PONHzB3PrXw+?=
 =?us-ascii?Q?MLCD+WqTCmVFiZw2/aeyBlLqiZz0DZW7vRXetsOmA9HcEL2hCxEwymTrDjC3?=
 =?us-ascii?Q?ObSZMkR3XE3C06gHKAruGYZ4JPXJ18SMvKaxRi9pt3nuXFEB09Sw9JW9dsv8?=
 =?us-ascii?Q?q6W2hGGdMRk9XFyFbop5IvbMvHlUrweQprKMm1VnuC+1De8JAYAszd+L2+Ob?=
 =?us-ascii?Q?26aY7y799e0Uu94bWJA+MON9hvytWxVJ7Q6B3HECjxqA+TDeLxAg1NySjyEz?=
 =?us-ascii?Q?nvtL4g89f+5gM0zx5WuaipesXEmKRtGj/Blh/xwicTgmORfn1hilOuWrqPpy?=
 =?us-ascii?Q?NxgVesJcV5Br2XLvp7hP6aRW9D+QNqGL1pJCIH17ri737tPFXLEcyaHo29jv?=
 =?us-ascii?Q?Lr+BtLIwE+uksKxT8Pf6Azg38advKdjx50xE5C4PSCjoynarPTWjZavuAKWf?=
 =?us-ascii?Q?Ga+Hf4CpJEvLBR87AaV5ab8ufx1N0UTsg51kpNKnMS/rxCNC1/Pjk4luIaR5?=
 =?us-ascii?Q?GXdfE5H7oHHSc7vEUxJF8RYh6GyNbbCUAiNGMqn2sD/9PSGqYahRddLcZXva?=
 =?us-ascii?Q?CWN2ZWkL9q7qvD/3birDHdVWtxMmsKHnxItEtUgc4QCec05GPYcpo4Tqt21b?=
 =?us-ascii?Q?lQvXAQhCAl/Ak0R+JHCNwUPG5YFVRNmgfe/B3iCLmIjTfgPn0plQmZdMeKfQ?=
 =?us-ascii?Q?XprzafZ8tJMtCsg/UKweCi6yDRRCzTDMgx7uWbqbBg1P+Jp9/LPLv4rhKo76?=
 =?us-ascii?Q?5OoDurhwJJmT6HeCMYl+cENRAfTQu1lnuCQccMS5QQja6pstP94QWxKVHF+z?=
 =?us-ascii?Q?gjmYi7lRKKXQuLS2kj7dzY4ENmbBVZvrwDJIPSUhxio1QsEQbyyLuHcnVYkW?=
 =?us-ascii?Q?bJPeq673KCmAJ6KBBJoVrk1oe+9E0xOFerFzzylfMI3Q3FduMt3GdzmvrCMb?=
 =?us-ascii?Q?BJJcppP1DAu+tnmGWqJ4cR/tVHHVSwIBvTIfDKDDNmIOdnK3XrZ0mOrUXW0T?=
 =?us-ascii?Q?aiQt5+LCxRlWnNvFX22jK0kA5ij5IKIwzqynIUH9IGjOnRLojUJAAtNC5/M2?=
X-MS-Exchange-AntiSpam-MessageData-1: Q4RUu6LiEZvOHzCv6knP9Jh18cy8EQjpF1M=
X-OriginatorOrg: siemens.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 80b876a6-30fb-4b20-5f68-08df579789de
X-MS-Exchange-CrossTenant-AuthSource: AM9PR10MB4992.EURPRD10.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 11 Dec 2026 15:00:47.6335
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 38ae3bcd-9579-4fd4-adda-b42e1495d55a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: Hdte8GjH9lEWgbIMAxlw+Ri4MkbZhsf0uX1+PSPShJ7ZWh99o8FWVQM4nSxJfOz3o34/U0D+AODTeOl+j1PRQhX08UMTmuEiURlqZdqHw0Q=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DU4PR10MB8513

Add a container for monitors verifying the interaction between Dovetail
and the companion core, and CONFIG_RV_DOVETAIL to enable it with RV.

Add the offstage monitor checking that Linux neither schedules a task
nor lets it signal itself while it runs out-of-band.

Signed-off-by: Tobias Schaffner <tobias.schaffner@siemens.com>
---
 Documentation/trace/rv/index.rst              |   1 +
 Documentation/trace/rv/monitor_dovetail.rst   |  64 ++++++++++
 kernel/Kconfig.dovetail                       |  14 +++
 kernel/trace/rv/Kconfig                       |   3 +
 kernel/trace/rv/Makefile                      |   2 +
 kernel/trace/rv/monitors/dovetail/Kconfig     |  13 ++
 kernel/trace/rv/monitors/dovetail/dovetail.c  |  41 +++++++
 kernel/trace/rv/monitors/dovetail/dovetail.h  |   3 +
 kernel/trace/rv/monitors/offstage/Kconfig     |  15 +++
 kernel/trace/rv/monitors/offstage/offstage.c  | 114 ++++++++++++++++++
 kernel/trace/rv/monitors/offstage/offstage.h  |  61 ++++++++++
 .../rv/monitors/offstage/offstage_trace.h     |  15 +++
 kernel/trace/rv/rv_trace.h                    |   1 +
 tools/verification/models/offstage.dot        |  14 +++
 14 files changed, 361 insertions(+)
 create mode 100644 Documentation/trace/rv/monitor_dovetail.rst
 create mode 100644 kernel/trace/rv/monitors/dovetail/Kconfig
 create mode 100644 kernel/trace/rv/monitors/dovetail/dovetail.c
 create mode 100644 kernel/trace/rv/monitors/dovetail/dovetail.h
 create mode 100644 kernel/trace/rv/monitors/offstage/Kconfig
 create mode 100644 kernel/trace/rv/monitors/offstage/offstage.c
 create mode 100644 kernel/trace/rv/monitors/offstage/offstage.h
 create mode 100644 kernel/trace/rv/monitors/offstage/offstage_trace.h
 create mode 100644 tools/verification/models/offstage.dot

diff --git a/Documentation/trace/rv/index.rst b/Documentation/trace/rv/index.rst
index 29769f06bb0f..8e2b4a270670 100644
--- a/Documentation/trace/rv/index.rst
+++ b/Documentation/trace/rv/index.rst
@@ -14,6 +14,7 @@ Runtime Verification
    da_monitor_instrumentation.rst
    monitor_wip.rst
    monitor_wwnr.rst
+   monitor_dovetail.rst
    monitor_sched.rst
    monitor_rtapp.rst
    monitor_stall.rst
diff --git a/Documentation/trace/rv/monitor_dovetail.rst b/Documentation/trace/rv/monitor_dovetail.rst
new file mode 100644
index 000000000000..e46cd0ab0b8d
--- /dev/null
+++ b/Documentation/trace/rv/monitor_dovetail.rst
@@ -0,0 +1,64 @@
+.. SPDX-License-Identifier: GPL-2.0
+
+Dovetail monitors
+=================
+
+- Name: dovetail
+- Type: container for multiple monitors
+- Author: Tobias Schaffner <tobias.schaffner@siemens.com>
+
+Description
+-----------
+
+Dovetail runs a task either on the in-band stage, scheduled by Linux, or on
+the out-of-band stage, scheduled by a companion core. The monitors in this
+container check the contract between Dovetail and the companion core. They
+are per-task monitors fed by Dovetail and generic tracepoints only, meant for
+validation: while enabled, they add work to out-of-band hot paths.
+``CONFIG_RV_DOVETAIL`` enables them with RV and the printk reactor.
+
+The Dovetail tracepoints fire in the context given here, so their probes must
+be safe there:
+
+==========================  ======  ============================================
+Tracepoint                  Stage   Context
+==========================  ======  ============================================
+dovetail_leave_inband_tp    oob     after a successful switch; oob stage
+                                    stalled, hard IRQs off, the core may hold
+                                    its runqueue lock
+dovetail_leave_oob_tp       oob     before the switch to in-band, in the core
+==========================  ======  ============================================
+
+Monitor offstage
+++++++++++++++++
+
+Linux leaves a task alone while it runs out-of-band: it neither schedules
+it nor runs signal code for it, as a trap handler raising a signal before
+the companion core demoted the task would::
+
+                 sched_in
+                 signal_self    leave_inband
+                  +--+  ----------------> +-----+
+                  |  v                    |     |
+                 +--------+               | oob |
+                 | inband |               |     |
+                 +--------+ <------------ +-----+
+                              leave_oob
+
+``sched_in`` is a ``sched_switch`` to the task, ``signal_self`` a
+``signal_generate`` by the task for itself.
+
+Usage
+-----
+
+::
+
+  # cd /sys/kernel/tracing/rv
+  # echo printk > monitors/dovetail/reactors
+  # echo 1 > monitors/dovetail/enable
+  # cat enabled_monitors
+  dovetail
+  dovetail:offstage
+
+Violations are reported by the selected reactor and as ``error_*`` events in
+``events/rv``. The models are in ``tools/verification/models/``.
diff --git a/kernel/Kconfig.dovetail b/kernel/Kconfig.dovetail
index 29c46e06e435..26478d9112d9 100644
--- a/kernel/Kconfig.dovetail
+++ b/kernel/Kconfig.dovetail
@@ -18,6 +18,20 @@ config DOVETAIL
 	  running a high-priority software core on the out-of-band
 	  pipeline stage (aka "dual kernel" configuration).
 
+config RV_DOVETAIL
+	bool "Runtime verification of the Dovetail interface"
+	depends on DOVETAIL
+	select RV
+	select RV_REACTORS
+	select RV_REACT_PRINTK
+	select RV_MON_DOVETAIL
+	help
+	  Enable the runtime verification monitors checking the contract
+	  between Dovetail and the companion core, with the printk reactor.
+
+	  For further information, see:
+	    Documentation/trace/rv/monitor_dovetail.rst
+
 config DOVETAIL_LEGACY_SYSCALL_RANGE
        depends on DOVETAIL
        def_bool y
diff --git a/kernel/trace/rv/Kconfig b/kernel/trace/rv/Kconfig
index 3884b14df375..3f43cdfcbb32 100644
--- a/kernel/trace/rv/Kconfig
+++ b/kernel/trace/rv/Kconfig
@@ -54,6 +54,7 @@ config RV_PER_TASK_MONITORS
 	int "Maximum number of per-task monitor"
 	depends on RV
 	range 1 8
+	default 3 if RV_DOVETAIL
 	default 2
 	help
 	  This option configures the maximum number of per-task RV monitors that can run
@@ -83,6 +84,8 @@ source "kernel/trace/rv/monitors/deadline/Kconfig"
 source "kernel/trace/rv/monitors/nomiss/Kconfig"
 # Add new deadline monitors here
 
+source "kernel/trace/rv/monitors/dovetail/Kconfig"
+source "kernel/trace/rv/monitors/offstage/Kconfig"
 # Add new monitors here
 
 config RV_REACTORS
diff --git a/kernel/trace/rv/Makefile b/kernel/trace/rv/Makefile
index 94498da35b37..a684b0c9af2f 100644
--- a/kernel/trace/rv/Makefile
+++ b/kernel/trace/rv/Makefile
@@ -20,6 +20,8 @@ obj-$(CONFIG_RV_MON_OPID) += monitors/opid/opid.o
 obj-$(CONFIG_RV_MON_STALL) += monitors/stall/stall.o
 obj-$(CONFIG_RV_MON_DEADLINE) += monitors/deadline/deadline.o
 obj-$(CONFIG_RV_MON_NOMISS) += monitors/nomiss/nomiss.o
+obj-$(CONFIG_RV_MON_DOVETAIL) += monitors/dovetail/dovetail.o
+obj-$(CONFIG_RV_MON_OFFSTAGE) += monitors/offstage/offstage.o
 # Add new monitors here
 obj-$(CONFIG_RV_REACTORS) += rv_reactors.o
 obj-$(CONFIG_RV_REACT_PRINTK) += reactor_printk.o
diff --git a/kernel/trace/rv/monitors/dovetail/Kconfig b/kernel/trace/rv/monitors/dovetail/Kconfig
new file mode 100644
index 000000000000..59faf165d0ec
--- /dev/null
+++ b/kernel/trace/rv/monitors/dovetail/Kconfig
@@ -0,0 +1,13 @@
+# SPDX-License-Identifier: GPL-2.0-only
+#
+config RV_MON_DOVETAIL
+	depends on RV
+	depends on DOVETAIL
+	bool "dovetail monitor"
+	help
+	  Collection of per-task monitors checking that Dovetail and its
+	  companion core keep their contract: stage switches, out-of-band
+	  traps and signals. Enable this to enable all of them.
+
+	  For further information, see:
+	    Documentation/trace/rv/monitor_dovetail.rst
diff --git a/kernel/trace/rv/monitors/dovetail/dovetail.c b/kernel/trace/rv/monitors/dovetail/dovetail.c
new file mode 100644
index 000000000000..c14e37d0ff17
--- /dev/null
+++ b/kernel/trace/rv/monitors/dovetail/dovetail.c
@@ -0,0 +1,41 @@
+// SPDX-License-Identifier: GPL-2.0
+/*
+ * dovetail: container for the Dovetail monitors.
+ *
+ * Copyright (C) 2026 Siemens AG
+ * Author: Tobias Schaffner <tobias.schaffner@siemens.com>
+ */
+#include <linux/kernel.h>
+#include <linux/module.h>
+#include <linux/init.h>
+#include <linux/rv.h>
+
+#define MODULE_NAME "dovetail"
+
+#include "dovetail.h"
+
+struct rv_monitor rv_dovetail = {
+	.name = "dovetail",
+	.description = "container for the Dovetail monitors",
+	.enable = NULL,
+	.disable = NULL,
+	.reset = NULL,
+	.enabled = 0,
+};
+
+static int __init register_dovetail(void)
+{
+	return rv_register_monitor(&rv_dovetail, NULL);
+}
+
+static void __exit unregister_dovetail(void)
+{
+	rv_unregister_monitor(&rv_dovetail);
+}
+
+module_init(register_dovetail);
+module_exit(unregister_dovetail);
+
+MODULE_LICENSE("GPL");
+MODULE_AUTHOR("Tobias Schaffner <tobias.schaffner@siemens.com>");
+MODULE_DESCRIPTION("dovetail: container for the Dovetail monitors");
diff --git a/kernel/trace/rv/monitors/dovetail/dovetail.h b/kernel/trace/rv/monitors/dovetail/dovetail.h
new file mode 100644
index 000000000000..279806cd8e00
--- /dev/null
+++ b/kernel/trace/rv/monitors/dovetail/dovetail.h
@@ -0,0 +1,3 @@
+/* SPDX-License-Identifier: GPL-2.0 */
+
+extern struct rv_monitor rv_dovetail;
diff --git a/kernel/trace/rv/monitors/offstage/Kconfig b/kernel/trace/rv/monitors/offstage/Kconfig
new file mode 100644
index 000000000000..2b9c6869b315
--- /dev/null
+++ b/kernel/trace/rv/monitors/offstage/Kconfig
@@ -0,0 +1,15 @@
+# SPDX-License-Identifier: GPL-2.0-only
+#
+config RV_MON_OFFSTAGE
+	depends on RV
+	depends on RV_MON_DOVETAIL
+	default y
+	select DA_MON_EVENTS_ID
+	bool "offstage monitor"
+	help
+	  Per-task monitor following which stage a dovetailed task runs on,
+	  in-band or out-of-band. It reports a task that Linux schedules, or
+	  that raises a signal on itself, while Dovetail has it out-of-band.
+
+	  For further information, see:
+	    Documentation/trace/rv/monitor_dovetail.rst
diff --git a/kernel/trace/rv/monitors/offstage/offstage.c b/kernel/trace/rv/monitors/offstage/offstage.c
new file mode 100644
index 000000000000..940c5175e46d
--- /dev/null
+++ b/kernel/trace/rv/monitors/offstage/offstage.c
@@ -0,0 +1,114 @@
+// SPDX-License-Identifier: GPL-2.0
+/*
+ * offstage: Linux leaves a task alone while it is out-of-band.
+ *
+ * Copyright (C) 2026 Siemens AG
+ * Author: Tobias Schaffner <tobias.schaffner@siemens.com>
+ */
+#include <linux/ftrace.h>
+#include <linux/tracepoint.h>
+#include <linux/kernel.h>
+#include <linux/module.h>
+#include <linux/init.h>
+#include <linux/rv.h>
+#include <linux/dovetail.h>
+#include <rv/instrumentation.h>
+
+#define MODULE_NAME "offstage"
+
+#include <trace/events/dovetail.h>
+#include <trace/events/sched.h>
+#include <trace/events/signal.h>
+#include <rv_trace.h>
+#include <monitors/dovetail/dovetail.h>
+
+#define RV_MON_TYPE RV_MON_PER_TASK
+#include "offstage.h"
+#include <rv/da_monitor.h>
+
+static bool offstage_monitors_task(struct task_struct *p)
+{
+	return test_ti_local_flags(task_thread_info(p), _TLF_DOVETAIL);
+}
+
+static void handle_leave_inband(void *data, struct task_struct *p)
+{
+	da_handle_start_run_event(p, leave_inband_offstage);
+}
+
+static void handle_leave_oob(void *data, struct task_struct *p)
+{
+	da_handle_event(p, leave_oob_offstage);
+}
+
+static void handle_sched_switch(void *data, bool preempt,
+				struct task_struct *prev,
+				struct task_struct *next,
+				unsigned int prev_state)
+{
+	if (offstage_monitors_task(next))
+		da_handle_event(next, sched_in_offstage);
+}
+
+static void handle_signal_generate(void *data, int sig,
+				   struct kernel_siginfo *info,
+				   struct task_struct *task, int group,
+				   int result)
+{
+	if (task == current && offstage_monitors_task(task))
+		da_handle_event(task, signal_self_offstage);
+}
+
+static int enable_offstage(void)
+{
+	int retval;
+
+	retval = da_monitor_init();
+	if (retval)
+		return retval;
+
+	rv_attach_trace_probe("offstage", dovetail_leave_inband_tp, handle_leave_inband);
+	rv_attach_trace_probe("offstage", dovetail_leave_oob_tp, handle_leave_oob);
+	rv_attach_trace_probe("offstage", sched_switch, handle_sched_switch);
+	rv_attach_trace_probe("offstage", signal_generate, handle_signal_generate);
+
+	return 0;
+}
+
+static void disable_offstage(void)
+{
+	rv_this.enabled = 0;
+
+	rv_detach_trace_probe("offstage", dovetail_leave_inband_tp, handle_leave_inband);
+	rv_detach_trace_probe("offstage", dovetail_leave_oob_tp, handle_leave_oob);
+	rv_detach_trace_probe("offstage", sched_switch, handle_sched_switch);
+	rv_detach_trace_probe("offstage", signal_generate, handle_signal_generate);
+
+	da_monitor_destroy();
+}
+
+static struct rv_monitor rv_this = {
+	.name = "offstage",
+	.description = "Linux leaves a task alone while it is out-of-band",
+	.enable = enable_offstage,
+	.disable = disable_offstage,
+	.reset = da_monitor_reset_all,
+	.enabled = 0,
+};
+
+static int __init register_offstage(void)
+{
+	return rv_register_monitor(&rv_this, &rv_dovetail);
+}
+
+static void __exit unregister_offstage(void)
+{
+	rv_unregister_monitor(&rv_this);
+}
+
+module_init(register_offstage);
+module_exit(unregister_offstage);
+
+MODULE_LICENSE("GPL");
+MODULE_AUTHOR("Tobias Schaffner <tobias.schaffner@siemens.com>");
+MODULE_DESCRIPTION("offstage: Linux leaves a task alone while it is out-of-band");
diff --git a/kernel/trace/rv/monitors/offstage/offstage.h b/kernel/trace/rv/monitors/offstage/offstage.h
new file mode 100644
index 000000000000..2b8070ae6d5c
--- /dev/null
+++ b/kernel/trace/rv/monitors/offstage/offstage.h
@@ -0,0 +1,61 @@
+/* SPDX-License-Identifier: GPL-2.0 */
+/*
+ * Automatically generated C representation of offstage automaton
+ * For further information about this format, see kernel documentation:
+ *   Documentation/trace/rv/deterministic_automata.rst
+ */
+
+#define MONITOR_NAME offstage
+
+enum states_offstage {
+	inband_offstage,
+	oob_offstage,
+	state_max_offstage,
+};
+
+#define INVALID_STATE state_max_offstage
+
+enum events_offstage {
+	leave_inband_offstage,
+	leave_oob_offstage,
+	sched_in_offstage,
+	signal_self_offstage,
+	event_max_offstage,
+};
+
+struct automaton_offstage {
+	char *state_names[state_max_offstage];
+	char *event_names[event_max_offstage];
+	unsigned char function[state_max_offstage][event_max_offstage];
+	unsigned char initial_state;
+	bool final_states[state_max_offstage];
+};
+
+static const struct automaton_offstage automaton_offstage = {
+	.state_names = {
+		"inband",
+		"oob",
+	},
+	.event_names = {
+		"leave_inband",
+		"leave_oob",
+		"sched_in",
+		"signal_self",
+	},
+	.function = {
+		{
+			oob_offstage,
+			INVALID_STATE,
+			inband_offstage,
+			inband_offstage,
+		},
+		{
+			INVALID_STATE,
+			inband_offstage,
+			INVALID_STATE,
+			INVALID_STATE,
+		},
+	},
+	.initial_state = inband_offstage,
+	.final_states = { 1, 0 },
+};
diff --git a/kernel/trace/rv/monitors/offstage/offstage_trace.h b/kernel/trace/rv/monitors/offstage/offstage_trace.h
new file mode 100644
index 000000000000..275ba7c78914
--- /dev/null
+++ b/kernel/trace/rv/monitors/offstage/offstage_trace.h
@@ -0,0 +1,15 @@
+/* SPDX-License-Identifier: GPL-2.0 */
+
+/*
+ * Snippet to be included in rv_trace.h
+ */
+
+#ifdef CONFIG_RV_MON_OFFSTAGE
+DEFINE_EVENT(event_da_monitor_id, event_offstage,
+	     TP_PROTO(int id, char *state, char *event, char *next_state, bool final_state),
+	     TP_ARGS(id, state, event, next_state, final_state));
+
+DEFINE_EVENT(error_da_monitor_id, error_offstage,
+	     TP_PROTO(int id, char *state, char *event),
+	     TP_ARGS(id, state, event));
+#endif /* CONFIG_RV_MON_OFFSTAGE */
diff --git a/kernel/trace/rv/rv_trace.h b/kernel/trace/rv/rv_trace.h
index 9622c269789c..9bda8ef3b96f 100644
--- a/kernel/trace/rv/rv_trace.h
+++ b/kernel/trace/rv/rv_trace.h
@@ -156,6 +156,7 @@ DECLARE_EVENT_CLASS(error_da_monitor_id,
 #include <monitors/snroc/snroc_trace.h>
 #include <monitors/nrp/nrp_trace.h>
 #include <monitors/sssw/sssw_trace.h>
+#include <monitors/offstage/offstage_trace.h>
 // Add new monitors based on CONFIG_DA_MON_EVENTS_ID here
 
 #ifdef CONFIG_HA_MON_EVENTS_ID
diff --git a/tools/verification/models/offstage.dot b/tools/verification/models/offstage.dot
new file mode 100644
index 000000000000..79f36efd430f
--- /dev/null
+++ b/tools/verification/models/offstage.dot
@@ -0,0 +1,14 @@
+digraph state_automaton {
+	{node [shape = plaintext, style=invis, label=""] "__init_inband"};
+	{node [shape = ellipse] "inband"};
+	{node [shape = plaintext] "oob"};
+	"__init_inband" -> "inband";
+	"inband" [label = "inband", color = green3];
+	"inband" -> "inband" [ label = "sched_in\nsignal_self" ];
+	"inband" -> "oob" [ label = "leave_inband" ];
+	"oob" -> "inband" [ label = "leave_oob" ];
+	{ rank = min ;
+		"__init_inband";
+		"inband";
+	}
+}
-- 
2.53.0

