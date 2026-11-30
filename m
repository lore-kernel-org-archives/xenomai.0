Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.65.8
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796043123;
	b=VCKwdjBE4YlcJ5FIqZd6CtFCnUZfJLI3Yh2nG/cgUJZNW25xROBtzQSQ0ppaXx9h/FuZ
	 OfbDqqPuhq3NHoz+KLhQDh6jHdCIT+c0o1HLhL/38GWx9UOW3ou8l3Z0nT6qC7wY/wuL3
	 Qk6MhpbYizf8hHhVwWxyzZUh31BrOi/LH60ZPJRRno9g/qzwKLfWCLJUx7097csVZM1nS
	 Vxh7P1ipbJ73PiuLls2mM9/REmFMXS+bqYsqsDsZ6/msXLXgN2SgZWA+YTt/SsdE+YAtP
	 lHWrLCRevN4RDA40ZvfXsMVWuu8ncZ+5HISJkW77hiWr3KbB3MLKDoS6wuhA61k737w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796043123;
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
	bh=oTiU7BotSCJeQERTQYIT7j0m4DDv9RSKSKvp0Baw5UY=;
	b=aHXw84ieUGLXq7ECfUP3nd7reGXJidp5h6QjJLSpfUBHxczitENjHcAWC87fEcLZm7vO
	 Qec0kjPfwlMc2IEN3LEnd+/UmQK3dP9hYUhhRcb8eeuTiWNCLnsREkmrmspT2P+k6oZYN
	 W9jsKTbNUv0foLlHlepYCxr/m/M/p7cAuG3cBUJXwQe1q3OpGdlgoKyc9Avz3ja+GmuWa
	 R2BOjmTTjPa/LecokU4jnvzhL9A9X70TR9XE/vJp5wdq24+FqJjTLkD1FtyUK2evSNvTA
	 51zQ5D5bW/fdA0fXwNxy7Fv7fStQcPvQ1sXV8yQmdSpXeXaACdRVGWt4GStidP0wPjg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=siemens.com;
	spf=pass smtp.mailfrom=siemens.com;
	dkim=pass header.d=siemens.com header.i=@siemens.com header.a=rsa-sha256 header.s=selector2 header.b=zhOWhxlX;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.65.8
Received: from DU2PR03CU002.outbound.protection.outlook.com (mail-northeuropeazon11011008.outbound.protection.outlook.com [52.101.65.8])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C7BF3606A338
	for <xenomai@lists.linux.dev>; Mon, 30 Nov 2026 12:52:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C7BF3606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=siemens.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=siemens.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=siemens.com header.i=@siemens.com header.a=rsa-sha256 header.s=selector2 header.b=zhOWhxlX
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=OyBjQAPT59mszXZtZ1JsxqUNMBzQZyn5ybPre8IrE+xIVx/t8Xc8HLIRVHgFkhAg5vllXfzwQd36N1YSxGYa7vAsieYpeXKND0eAHZoV7vuX46tBMWqEm2lF+bmoCoSgc34lwaeAf50gf/uv4MFvAksKOw6Z7nIK7pYieqZrfNkFYTNcVQzAjju7Qw0AYRdWZxrIRA4YFI7eNEQlN1Hsf1X/q1t4UumEC0lTBtGxk7bMqTP/dRytqnqossLVd+i+bPxQjIfbuqsl8s9Urah3w08ktfiLCWPw49pd93lEYHsWOL3bVTIEQav27Mr0+zCFqC49khQsnXiz3I0vww19NQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=oTiU7BotSCJeQERTQYIT7j0m4DDv9RSKSKvp0Baw5UY=;
 b=Xd00c2J1TQmz+47/NotJ8z0v5Xxc7GJXKBVCfGUUOX+5nGCQGt/Ao5nzLXbTRzt1oDNpLQqZhq/4OORHWDc6CuB15SA2qmR7FJMXC5vo4yK16XLeoTVgpC8oFK5lfgWTmfK5m3jdBjMC3uUtpxaVKPXCvtAK2zONVfXCNSAV2tzwqBq6v1wBap7Y01pTCRfmtlq2SkRqQ3sNHeDNJPNzsyotEX5xNBUSDCw1PHyQoeyM2Us3aBP5nfsQsKKRQm4642b7KQJtc2b88nkRmi21XSaXoc4/g5gt1Zi/WGylRA2B2Dsu6GuW75ccEJLAx9vToZPdVFlK6wQGY5y3tR8Q1Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=siemens.com; dmarc=pass action=none header.from=siemens.com;
 dkim=pass header.d=siemens.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=siemens.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=oTiU7BotSCJeQERTQYIT7j0m4DDv9RSKSKvp0Baw5UY=;
 b=zhOWhxlXChYTA3P0B30jLkPfYPOofn27Kx491i9LcCf2A0dedy8beQG1vG2ZrIrrbTdzDiXs/4llHAC5KB7KpDADhH9XNMJ3NqJ2V7iRKETXt+mHCjc1ZVg0Y04C2IkWOxvZR30U7DBXnPZCz8E4UzjzVN7rHcl3LQ7qCmpjEqkD2ontidQF5oEIa2pZtz7gMablQbyDqn+KYhtQfzLrF3zqWLG8A9Lq0MNlFvFE17+R0PEidXHEesQRFbgZQTAAIXo6sfxtFrlGG7HPp+Er58xmEmqwdj/6e0Wxa8pd4rqBBZyIARijh6GWY1E6pWu4QfyszMjDxaUFyDb3H7MyRA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=siemens.com;
Received: from PAXPR10MB4977.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:102:204::20)
 by FRWPR10MB9321.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:d10:186::14) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Mon, 30 Nov
 2026 12:51:59 +0000
Received: from PAXPR10MB4977.EURPRD10.PROD.OUTLOOK.COM
 ([fe80::cb59:4914:5780:9cbe]) by PAXPR10MB4977.EURPRD10.PROD.OUTLOOK.COM
 ([fe80::cb59:4914:5780:9cbe%5]) with mapi id 15.21.0688.006; Mon, 30 Nov 2026
 12:51:59 +0000
From: Tobias Schaffner <tobias.schaffner@siemens.com>
To: xenomai@lists.linux.dev
Cc: jan.kiszka@siemens.com,
	Tobias Schaffner <tobias.schaffner@siemens.com>
Subject: [PATCH xenomai-images 2/3] scripts: add a worst-case latency report with a regression check
Date: Mon, 30 Nov 2026 13:52:16 +0100
Message-ID: <20261130125217.1391611-3-tobias.schaffner@siemens.com>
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
X-MS-Office365-Filtering-Correlation-Id: e6737d4c-b214-445f-7f2a-08df4ee0b85a
X-MS-Exchange-AtpMessageProperties: SA
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|1800799024|376014|23010399003|10070799003|10067099003|56012099006|261026135527099003|261026121527099003|261026140227099003|261026130827099003|261022115727099003|261022113327099003|261022105027099003|261022075727099003|261028144727099003|261021121427099003|261021123027099003|261021135927099003|261021130227099003|261021133027099003|261102123227099003|261009223027099003|18002099003|55112099003|22082099003|11063799006|3023799007;
X-Microsoft-Antispam-Message-Info:
	Eqkws4l6lQgvnbdFcJtn1k94H9vV+LpxyJEgB6rSXDlqNiuMTAWzFJG9t+CtIUY/eEuJStT3IEA3taR9385qYvEtXEIX3SPmKHN52hR6RR7OWXI6vbe1g7rFPKNmnAPOYoyabG4b/PGz0TrwRHkhtKseKawICNizaf/JfE/iOgGMfnK6cUu3CarWBi6mXj1WkJWWE+xdLhdm4WtBu5eFuaO+o4/V6O1JhcrD0xUQ0Bzp1T+FCzh6nkkUeE3Nr5yLwFL9+fIwgoi+TdRPViuQ0QGEaZKu9YFTnTKweYiS/ai+1VwppFKD20mALl7qYbLL+AFw23WDGt9SrOWFka63ykskM7FECGHDReYF4JnP4t26UpXSJLxry8pz0CFIJJF+McidUipiiQ2My6zH6pE7uFi2ITvWt0yYJ1F0BHjSMvi186+ukFR/ukYrJbL7XvXHY90HWQw5qfh2KfUjEFHsTMBgOomV0zDK2ZevPnFe3bA3WDE7MnE5+VVLMI/fi5KqWKtJB+EYxVVirHOO9dV745o+aWChJfONlXl3vNoSWF8D1q+79BbWsGU557+zcVtIrhxk35zwU61rxkPraWQ5+iW/J72MEOQPdlWO6dqEVUJU4hqdY9M2X41MBbMJ0TnuxlAeZKDzHFiHg47b+oNyUWzIAacYZe4yapiPO+ydgQ0=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:PAXPR10MB4977.EURPRD10.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(366016)(1800799024)(376014)(23010399003)(10070799003)(10067099003)(56012099006)(261026135527099003)(261026121527099003)(261026140227099003)(261026130827099003)(261022115727099003)(261022113327099003)(261022105027099003)(261022075727099003)(261028144727099003)(261021121427099003)(261021123027099003)(261021135927099003)(261021130227099003)(261021133027099003)(261102123227099003)(261009223027099003)(18002099003)(55112099003)(22082099003)(11063799006)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?oq5pYENK03BN7+BXFE3PmbcPV/0OqLoG29EosdF4KVJxk66S3uYVxOmm+Ssr?=
 =?us-ascii?Q?xc2bIO6VUaui5CxWY5QoB8ul1akbjB3BhXTZKBD+XDpTQw70b1EaqxW4xXlI?=
 =?us-ascii?Q?bzA17fE9MZAc1+qFR69uOllz7zsLqLREPT5q4/KExwxo7+YHKPVjG28Kc0f/?=
 =?us-ascii?Q?2HUKcb/CmFNO1IdQMfbz6E3OY87vH1bdbOX2rr+KcavDaCQRjgrPd7shnsSK?=
 =?us-ascii?Q?Xmw9tEYLrj60zNI5BVLJpjVSEjblCQ6VdTUd8dPYO0xdh8eeCsoo6pUR0SXH?=
 =?us-ascii?Q?ov7dae+3DPW/gWj4m8BvDgBEw64UygFgk/XVNuds9LvtcMvMZWqb69B4c0jN?=
 =?us-ascii?Q?zf5AlCvmUAtDd0SHS+SL7NoZXZBH1v+toY4ImoGaV4dEy/5mPa85OWvuAkIK?=
 =?us-ascii?Q?8n7qjm47Dc/l+IfjFG493Rk8CiGZ1o+q6YXVloHxfAhX/U76TBigNy/m/7IC?=
 =?us-ascii?Q?5MLq0i6OGOpSSSaYzCCo+2icipImE04o932/fvNtYkbey6SLdvSNdRnn1Iu0?=
 =?us-ascii?Q?ksjLyfeYb5U2xo8HvIJKru/1bnNgxoUx8sp5ZHmkQxat/KtxsHbBO740A2Ql?=
 =?us-ascii?Q?XVN8Fjs7zZ+uqoL2pGglYo8O2A+jSRARerF8ZOuCNYZRxMYPNRRbzMF6gD6x?=
 =?us-ascii?Q?POlUvqIxssrhwnb56N6qS4pI+dSP8T3tzTNbRuUPOj3OKF86tMAcxAB57s+r?=
 =?us-ascii?Q?4PuRYCFg5hpCah5Vi3uwBtlr6UFfp62KvU/uZh/Zoh5bWyUrt9snHMzY2dcq?=
 =?us-ascii?Q?qOFEpO+bgOaNzyjxe8IpLBzDcxSoSUESULWm4cZUnuRoqmT7041oTOOq6h7E?=
 =?us-ascii?Q?cNDZT6RgJ/BunPUnsL0QTSQXwaU6nV14KWMVhB1F6qcW8/6okO2wI/e7vLDE?=
 =?us-ascii?Q?VENnOUBZ/ITvvCPVjk8NrRQMAVemEjl0FNWmfypHx0Wasgto12Fikx+uSgpd?=
 =?us-ascii?Q?pmWSHEK++1/du87nantLmvDUjafdBV8rMQ4qCBb3LBnF8sFGlAKTmyxOHbyT?=
 =?us-ascii?Q?1xDsodBl9lm0RbDrUEghTYiPAMpISq99WN2V4ZQ/laNxLGsKRL2J7p2Rg8SQ?=
 =?us-ascii?Q?VyT7Ym6wrXH72UBKKITsu9kqo7o94H9Bgk34v7gB+rmrn1ZdQ6OmymnyyYFv?=
 =?us-ascii?Q?rOZqR757l31jGJmD/pRH2EyPpqQxYujcFI01XeZSOurR5fJ8+SbdG/0TFiH2?=
 =?us-ascii?Q?NgxiJgY00uN5YHW+CliXK6HcfFov0ljEooSNp9ksSQa2audjC5P5LdWsFwKS?=
 =?us-ascii?Q?i5lgFaEA6UcTZXo1dabovBC3LZsAg6KCRw2lekLwipiSqE35x6KjTUQP0f7T?=
 =?us-ascii?Q?1GjrAQk7EbddL6JTkbsdhYCbMmtuUzmsLZ1sQRChx0FsL3HYU5gfD0ylOHXW?=
 =?us-ascii?Q?seEE+rNzPZdN3AKy7FH5sXA/G1kLNk1MnY1XHMAX9tJ+SiRn2wLxSFwPPdT0?=
 =?us-ascii?Q?eP78ArKi4lHhGk97Zpj9mPVr9Q6drOHDkbSRJn0Qh+rt3TB+4YWShL4FyfY3?=
 =?us-ascii?Q?YslWofVZkeLQluOJ/RNPqPH4WiaF6kyRdL8Rpm5mEU1CPGgJzls4sKZ0AnSt?=
 =?us-ascii?Q?wklEanpfp5C48p6CfBdS4mR1I6Dfww5nYHPvuocpfR8g22OSj7taExYIYVf6?=
 =?us-ascii?Q?G2scpVcdfGGq6tmkhwqSmxZdufF14I/67XbpOyCwLAPS5t4ZS/kZ2MAq3h31?=
 =?us-ascii?Q?iw60rmFaBIL9IqnJ+kUCBz8N4SpPmqewWhNguS2vLS11HUsxvBxtjdNKhDlD?=
 =?us-ascii?Q?lzmFJMzhcolIeZ27mOrBmTzPRisTVL+e8918TmedIexonGV4Yy5W6LJO9KKU?=
X-MS-Exchange-AntiSpam-MessageData-1: 3ACwGNntj8iMVwvrjGTOXwNtjImPbNFHSWU=
X-OriginatorOrg: siemens.com
X-MS-Exchange-CrossTenant-Network-Message-Id: e6737d4c-b214-445f-7f2a-08df4ee0b85a
X-MS-Exchange-CrossTenant-AuthSource: PAXPR10MB4977.EURPRD10.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 12:51:58.3848
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 38ae3bcd-9579-4fd4-adda-b42e1495d55a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: SaNcyFv+sCBUG5IC7LqUZhMwV7wcnMpBjuO0jDKif3SADIMRrd9Aze/BUoggZERpq6i9blOkwb+X5i7xXC+0VsOYWx2SmhX8yf9XLImmKjg=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: FRWPR10MB9321

With LATENCY_REPORT=true, run-lava-tests.sh ends with latency-report.sh.
It reports the worst-case latency of latency or latmus as JUnit test
long-term-latency, keeps a history per build and job in S3, plots it
and fails a run more than LATENCY_MAX_INCREASE_PERCENT (20) above the
median of more than 5 results. Failed runs are not uploaded; to accept
an increase, move the history file away. Runs without a result fail.

Signed-off-by: Tobias Schaffner <tobias.schaffner@siemens.com>
---
 scripts/latency-report.sh | 101 ++++++++++++++++++++++++++++++++++++++
 scripts/run-lava-tests.sh |  11 ++++-
 2 files changed, 110 insertions(+), 2 deletions(-)
 create mode 100755 scripts/latency-report.sh

diff --git a/scripts/latency-report.sh b/scripts/latency-report.sh
new file mode 100755
index 0000000..959fab6
--- /dev/null
+++ b/scripts/latency-report.sh
@@ -0,0 +1,101 @@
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
+
+# "lat max" of the RTS summary line printed by latency and latmus
+get_worst_case_latency()
+{
+	grep -ao 'RTS|[^|]*|[^|]*|[^|]*' "$1" | tail -n 1 | cut -d'|' -f4 |
+		tr -d ' ' | grep -E '^-?[0-9]+\.[0-9]+$'
+}
+
+get_latency_history()
+{
+	aws s3 cp "${latency_url}" latency.csv 2> aws.err && return 0
+	cat aws.err
+	# a missing file means a new job; without s3:ListBucket, S3 reports it as 403
+	grep -q "(404)" aws.err
+	echo "date,pipeline_id,job_id,build,commit,worst_case_latency_us" > latency.csv
+}
+
+get_median_latency()
+{
+	tail -n +2 latency.csv | cut -d, -f6 | sort -n |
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
+	stats 'latency.csv' skip 1 using 6 nooutput
+	set ylabel 'worst-case latency (us)'; set yrange [STATS_min - 10:STATS_max + 10]
+	set xdata time; set timefmt '%Y-%m-%dT%H:%M:%SZ'
+	set format x "%m-%d\\n%H:%M"
+	plot 'latency.csv' skip 1 using 1:6 with linespoints title 'history', \
+	     '< tail -n 1 latency.csv' using 1:6 with points pt 7 ps 2 title 'this run'
+	EOF
+}
+
+write_latency_report()
+{
+	job_status=$2
+	latency_url="${LATENCY_RESULTS_URL:-s3://xenomai-images-artifacts/latency}/${BUILD_IDENTIFIER}_${CI_JOB_NAME_SLUG}.csv"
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
+	echo "$(date -u +%FT%TZ),${CI_PIPELINE_ID},${CI_JOB_ID},${BUILD_IDENTIFIER},${CI_COMMIT_SHA},${wcl}" >> latency.csv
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
-- 
2.53.0

