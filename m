Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.130.51
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796993764;
	b=tthUmrqPDG4uXvJTBb1x5C+nTVl2tIMhn5Ny/Pb+hYoPKYnuFHOXdEnlxXew6lc/dEEE
	 04d6ZCWbAaPsohAUp+V+emq+73Utupz2al5gG0byo/rBUx7OUNGmorILreGn9uqOtKfQS
	 PmYAS6rp1yE3whiP1WFUIn1v/8NX73XeLyaegieaym7gpjLANbbI30NWlJVmkTmTICLPS
	 1d+aSbmsFjtr439Ikmx5cspEC+1eOK/qiuGtyDP1K2M/liu2lxqYR1c9Y/M8vdqLc/8hB
	 BlRMTcmVxCna4jdN7sFekBotRPhZseGZ0IBxpQ1OkE9VJXVXl7mjhwN0pUL53WJRSJw==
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
	bh=z00fp3gj+8oflnCbhU/uhPVmc01HqSV8hyGLnTNekOU=;
	b=sfu+8q1f56FkUQWhXJ4lGJq5szcLLliOUOB34Fq6RPhXTa5flaUkcEOVrnvF1be5BpzE
	 b8JMOXo3nAst/hmG9ZmHm015hXAVnmEwu5McUrrHzPYnfZJCo+3N4KcDAK/uC/Nw+W8lL
	 Cbl9DAUMKQhyzZBnOvVG2tftW5b6AzsWc6CAenGeGZrnKGAXk10ViBZ9H0R4HAySPOiSH
	 JACdvaMUl5JqwhKaPtC5JIcAnYLNpeL5tEHwEh0j0UG6++AX5uRbJMi150+FRjgTUuxvd
	 cHeKBqNgX0c5xJ0h2Dtgd7iwlq1uR2USzBaNNSxl9utV/sCn17EvCY7Awr7EyqTr72A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=siemens.com;
	spf=pass smtp.mailfrom=siemens.com;
	dkim=pass header.d=siemens.com header.i=@siemens.com header.a=rsa-sha256 header.s=selector2 header.b=N8sFg0ID;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.130.51
Received: from MRWPR03CU001.outbound.protection.outlook.com (mail-francesouthazon11011051.outbound.protection.outlook.com [40.107.130.51])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B1317606A684
	for <xenomai@lists.linux.dev>; Fri, 11 Dec 2026 12:56:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B1317606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=siemens.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=siemens.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=siemens.com header.i=@siemens.com header.a=rsa-sha256 header.s=selector2 header.b=N8sFg0ID
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=WAy1HewXAttGYmlQ0ZrciqATa21UcM6wPBKOKXL3dh2LNN2ZC+N5WseXUtCi+s5NehoO06Szoufz2L48zCOfNIs9G1zV0h8zY7zhpSSj6Y2tq4AgybSzKMO8FKhbqd3gDU1mVy1LKfkSOYaLtufnkvQlnBwNHYCwYuHrnCPk1NA8Xpx+hKZFJzlulSO5h2O60lxZA6CB8c7xANn8CeIL0Irzn4SWuW9vNarqcP9RDi9xy3Hc0CTQnL350kH9OiSAyR5C3M08Glb+W8LxyINKWL+7+m/QilJ1oWFWJN3MJr5H2YVsMz+L5UzBI5BEpe5j+VCGE+Ls/jB1DmKtMMD3HQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=z00fp3gj+8oflnCbhU/uhPVmc01HqSV8hyGLnTNekOU=;
 b=UgtRCjlbM/Sci+mz9sqKVEfpJtJesgHc7fHZTkNj2JkAGPuzXGBUS9f8WKk0CSBv3oOgoUiVN6TJ0Sh3YMYNROURkG+EenOwAdsWbPDVEwubm/q25XSxi6ks4vEI8laSgqCXmNPQQoGvUypsnqB2jKOb4SRaaXz8zwc6ceHK9Zy7VH+t29hHzwJ61EUh7ToQsk2q+5fKEv6JsrtXPebnoRgPuC8HdHZNmuZxofOnkdogu+Edix/CVaVjySpD/syqjbgVMc5ScVUnJpkZSVIBXxg9WC/0dFK2IIyItaRK9p/AfPIdtLzuxiiYIbhQrpFyO0CIc61Mc81m0NZqVMN7Lw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=siemens.com; dmarc=pass action=none header.from=siemens.com;
 dkim=pass header.d=siemens.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=siemens.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=z00fp3gj+8oflnCbhU/uhPVmc01HqSV8hyGLnTNekOU=;
 b=N8sFg0IDSj9xRLgsZPGUy9/vaVtAtdi9HxhKokoxH4U8IxmWn4q4iPAqsp5lIcWEk0HQI3W9ktSZF6ntkjqYwddXhl/3XEU1Vt+5YNc8J2SxoT2zkZeCEuCtrifdxesLlAz0Z2igbVheDf7B6B2oYHtHK8pgGsrn9uXNyWnpikrRjBbtfKsRtfG7vPlR2/a0hOpqfUSZ7soQgFiK4xFNON1GXki9DhLu+G8xKAwZx0zk/8iQzEjzGIH3Y5e1S7aScfzvRiSzENL+4QAjNdjhMz4DSuCmXgVHkgxP28uuoD/p3kfNbwmoCpuguvvYsJV+kw7zVAFFEi8KV5xK+G2BDg==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=siemens.com;
Received: from AM9PR10MB4992.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:20b:3dd::5)
 by VI0PR10MB8597.EURPRD10.PROD.OUTLOOK.COM with HTTP via P2P; Fri, 11 Dec
 2026 12:55:59 +0000
Received: from AM9PR10MB4992.EURPRD10.PROD.OUTLOOK.COM
 ([fe80::5f49:b0e9:d295:22d8]) by AM9PR10MB4992.EURPRD10.PROD.OUTLOOK.COM
 ([fe80::5f49:b0e9:d295:22d8%6]) with mapi id 15.21.0731.000; Fri, 11 Dec 2026
 12:55:59 +0000
From: Tobias Schaffner <tobias.schaffner@siemens.com>
To: xenomai@lists.linux.dev
Cc: Jan Kiszka <jan.kiszka@siemens.com>,
	Tobias Schaffner <tobias.schaffner@siemens.com>
Subject: [PATCH xenomai-images v2 2/4] ci: add awscli and gnuplot to the lavacli container
Date: Fri, 11 Dec 2026 13:56:19 +0100
Message-ID: <20261211125621.571369-3-tobias.schaffner@siemens.com>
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
X-MS-TrafficTypeDiagnostic: AM9PR10MB4992:EE_|VI0PR10MB8597:EE_
X-MS-PublicTrafficType: Email
client-request-id: 4957f60d-10c2-4428-8ab0-816adc3b423f
request-id: bfd5c86b-3d73-40cd-927e-08df57861a4b
X-MS-Office365-Filtering-Correlation-Id: bfd5c86b-3d73-40cd-927e-08df57861a4b
X-MS-Exchange-AtpMessageProperties: SA
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|376014|1800799024|23010399003|10070799003|55112099003|261021133027099003|261026135527099003|261026140227099003|261022105027099003|261022115727099003|261021121427099003|261022075727099003|261102123227099003|56012099006|10067099003|261021135927099003|261021123027099003|261021130227099003|261022113327099003|261026121527099003|261028144727099003|261026130827099003|22082099003|18002099003|11063799006;
X-Microsoft-Antispam-Message-Info:
	PJR98s3xcoSt/H3kuvcm+0PmzgaFb66VkGZxDF87VreISRKg32gNEJ9jSSaK7sPyj6j8O2fuPY3Br6ABsmiLdDghJ10zFz1HMbgoNyRUoov9b35J8iWiB9g/aw0hfr/IuovEovo8ScsgeeQlyGGBQbE3He9x61AOXTqHZMOtZhIaLvrFxJShN62nIg1Ew2LOw/NjW01Hs1TyO+EIeiFRV7COy77eokz+5YBdFkSQvT2HDkecbl+fWuX0hAhvDiZVHxLcLqYIZXeIggflrmZOJDuZRMvpp6EVr7irIoAvphAgKoh3wl2B3ZimBfu9AVueJl4lZWp9dQgCGRfWggbbjP4JjjKKJkEaq+0Qypa4g/8SEa5BcVBdt9TEv4cCHF5bKGyFmkdLub8MSmU6ddOQr3VveELDiSJFxBs8n8HQAadROA5jxduZ+eYt4NawGliebtl7Iz827STCf7P6WEeLKOY1+/d5K2j3zmIcGziKw6cKVTvnjo+cH+s6lwpp7a5qmLrNV8e/7CF+P+OdJ5BK3MN4Z3qjPphL+7RKv0hUBT5P5QMGCURwKdjmXzL7wjsFpucLFuBO12FfNEU+zNuP2QNQZiLG9tNWRwlfBEM5yEDwXQvGvaYQKyJDk/I+77TolAih817+fynUQwwZbzXOHdXBImJDouY9BvTJcGGocDk=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(366016)(376014)(1800799024)(23010399003)(10070799003)(55112099003)(261021133027099003)(261026135527099003)(261026140227099003)(261022105027099003)(261022115727099003)(261021121427099003)(261022075727099003)(261102123227099003)(56012099006)(10067099003)(261021135927099003)(261021123027099003)(261021130227099003)(261022113327099003)(261026121527099003)(261028144727099003)(261026130827099003)(22082099003)(18002099003)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?iuBEgZ70lyRpN+onzqB22ALADzYUHbRg8vdVIzpkHyBDVhABPq3md3giuqL5?=
 =?us-ascii?Q?P1F34F7BW0enl/FTtDZwmLdi67QxxjPwoJ56HBkyCTCJ1u62SZEWz2KBo+RR?=
 =?us-ascii?Q?iDzEFFWAbGZZ3K+/rWfrml7ffYgmS1ID6mGrdlcPepG3Kq4SKT87WuGk+QXe?=
 =?us-ascii?Q?Nhrs0DKnhyi2YXLrdzvjxmZNDBL9b5dB6MxcBluOTUGQjjGNORT/uhnZV2YY?=
 =?us-ascii?Q?CzcZ98cLXrHxBRwsvLh4clgDseouzTuahiO63Uh28yz2LZFWq5ytdme3BuDz?=
 =?us-ascii?Q?Z7yKTsYePbJQLkeMPCr8K9sNHBj+wrRJLAeZ42N+FrR0jEVWLNbB0t+64agO?=
 =?us-ascii?Q?UfMwWYaxaRS9lywBNyf150OzgyUXAbyxZtSKBz4InS2hT9V49IsGCSAs1GaY?=
 =?us-ascii?Q?W6ZeET6ZSWMsLSQNw+6P2soe1znHmCF+fv4JN0Xd0RjJlgaeScVj9Zjba46p?=
 =?us-ascii?Q?ItqxZGI8TaQ8LdIX6zluVbXs7eL9ZEZHqRyj2DdQVlM363lmRTuOxss0Cyz3?=
 =?us-ascii?Q?4f+7m9dlRe3iTVDbIsHKeIh4vzXoRqKLQLL8D51oOEDjgrhlz1RXgSYRBn62?=
 =?us-ascii?Q?c3IrRq1l3aHk8LgU5+RByVcGw+3+CGJ+0nSleE8/P5xF7DgXQibVhpXy582b?=
 =?us-ascii?Q?HgTbftCvOOAGGozx/ae97xw7RmHzVrCSZEv3fHMw+pLhzdECH4gfIKCZq7fl?=
 =?us-ascii?Q?wGZBNrcCzOVR84Pr9JvcoVrBEo5sy74C3eybrbBdvCgNFH8/9tzSm7WjSRLO?=
 =?us-ascii?Q?LScYHBkPMBXAN/q3GMo6zk3mfraSiURPw3sZfVGt0WYjsnGM/X3nbI7CEocG?=
 =?us-ascii?Q?N13YewKgNXqTok3qKqRq0SZSKoUwxF4+Qw0JyeNSen0vmSKqagtcieNpBwO4?=
 =?us-ascii?Q?Lm57nT77AhCXZyBY+DvYUnbIGmFYwdokp/IEdPTm8qc5y54esGZT3W62rIdl?=
 =?us-ascii?Q?BYpE5saKqvBxbc0CkkmMovsk8alng7xDC4plKTe7XFjjKduV7klXk2kuFiKu?=
 =?us-ascii?Q?V73WoA/1H6iXdhRWse0UaBXiYcnmKX5NytDHoWn948Jpm1TzO6bCdoMqONfk?=
 =?us-ascii?Q?O6fQOvKk+wL1x+WSSh6/ToUCqnQaKqO3bCV3hXElf+TbVb7IGZA+3KPAW34D?=
 =?us-ascii?Q?MlM1AUY2bEEnJPjhzEy1U+187Jv0MDV0P75l9RRIW/YU3wIpUl7rErDbPJsj?=
 =?us-ascii?Q?nX3C3enlj4qs+LBDTlb25xN3jAoTXo6f5h3xIQBD+Igz7/ehyIDFnoDaOv3A?=
 =?us-ascii?Q?WNXJ4lXDQfPQLrNgZgjr7a4TqmjgWsSqyRHtc+STzsxy25l2jyA0w/lLq/4V?=
 =?us-ascii?Q?GtPsW1C8VjOAWR8LX9bL8WiVCQTW+fd6DxOlQkFtiTg58KipcMZ0Q3U7TyLI?=
 =?us-ascii?Q?YvPT6y/D3bArWvdHXVsnIgB4IRB2FK2cadq6i56XvSz5Tj944A/OGwlKpLWB?=
 =?us-ascii?Q?mSUg/GEs6+PQac/qtzI9qOzjw9w3jnPX6c4sCZe4RKchrUyGmLPqLfwdTt6+?=
 =?us-ascii?Q?zDGSwxuUgdoxyNfQJv5Xumdroow1wxvtic6cO+ebRVAYguEMg7v4QcjlUK3J?=
 =?us-ascii?Q?cLGBoazw3Vwyw+RqBFRRrO7QLSfx013fDu7iZW0fk6rILxXJFVuoii5J4xa7?=
 =?us-ascii?Q?x+Xp+H4ibrvQAzw3SAN+x4kdGzGh7tejFDdQoftZYK/DLTthtN53eVDew4jh?=
 =?us-ascii?Q?WO72lNL5qDXlC9Vs46SWQ/8rUii8OYeTg74gucRCpxJL+30sduhFR6UEX3E9?=
 =?us-ascii?Q?Su4ocqyd3br/hlOva7Ai3HsPdSDw6x0SZmkKjRm5o2vchI1GDENe8V20F5wf?=
X-MS-Exchange-AntiSpam-MessageData-1: d3gYXti2zCIvox8sBpIx/Ma3FVUwOCKs0JQ=
X-OriginatorOrg: siemens.com
X-MS-Exchange-CrossTenant-Network-Message-Id: bfd5c86b-3d73-40cd-927e-08df57861a4b
X-MS-Exchange-CrossTenant-AuthSource: AM9PR10MB4992.EURPRD10.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 11 Dec 2026 12:55:59.0480
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 38ae3bcd-9579-4fd4-adda-b42e1495d55a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: pp3Y6qQohJI/BmdKXWLMIP+XgAYIFyreeklJajrVoubcn1h8ghbhFFd8RVLLg17WHZo+i6DInKf4QS9vq2Jjf61UMB0F4jkiS9eH8vvkilg=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: VI0PR10MB8597

The test jobs need them to keep the latency history of the long-term
runs in the S3 bucket and to plot it.

Signed-off-by: Tobias Schaffner <tobias.schaffner@siemens.com>
---
 ci/Dockerfile.lavacli | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/ci/Dockerfile.lavacli b/ci/Dockerfile.lavacli
index 58f3cc2..d67539e 100644
--- a/ci/Dockerfile.lavacli
+++ b/ci/Dockerfile.lavacli
@@ -14,4 +14,4 @@ FROM debian:stable
 ARG DEBIAN_FRONTEND=noninteractive
 
 RUN apt-get update && \
-    apt-get install -y --no-install-recommends sudo gettext-base curl jq xmlstarlet lavacli
+    apt-get install -y --no-install-recommends sudo gettext-base curl jq xmlstarlet lavacli awscli gnuplot-nox
-- 
2.53.0

