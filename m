Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.66.12
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796300663;
	b=VyK4Ql9L18IUDaQg0WPIRdGcZmErVHeBqaX0KqyH16RPGZJB/Z29S8yM5Z15ZtImcO5N
	 uueOKFiJBl3VrTWjI4MKaleDRfgSbtuW424blcRj9nJBu9x7Qvp7RHxJsFzoGkLGVVuGj
	 DDgr+/hV18oy4zW/4XyEjJkEGFRyXOQ2SAcJI6q+iSpYFtJSYrx0evdC3aF/sLuZlEIV0
	 bFUrswTtmJB9S5lT34Te7hSXvLx5f/Rxbm0z0N7x18AfZ93KENhRcwHrvWzn5E2OXbps9
	 1h5Jhyx5Jpp+6syfsjkrJpmTrQXfaVGNDR6rnU2726nJ420VDYr20OGBMYacITqeayQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796300663;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:
	 Content-Transfer-Encoding:Content-Type:X-ClientProxiedBy:MIME-Version:
	 X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
	 X-MS-Office365-Filtering-Correlation-Id:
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
	bh=3FJo213I3n7Xmt68viHGCD9XyTOSW/c0ctsP7xqytvA=;
	b=2QruDeWtfbk9QEYziQKxsaLXr1h9VfEqSRpQkqQ+GHt0pNk6gZP4wFCW13kYSM5S21Pg
	 KjFhX67645GdVdlQlK1iPaglrUFy081TPz2IEQTa1q4pBYl0Yg+jnQOl7RkPIaifX0VaC
	 6ZRX5td9rQgJkE+DpNmUBZRpy6P95ZJa5mIs6ufT2jNjRf3lQJ7tmRuhyGdBp5Ubztj9l
	 1qSiARcC7lQMxO737/B7j9yBdOpxo9wFH+ncGWNPyPvv7JrkXbY0uIIo/6OCx2Djmtbmt
	 YmUdzV1XtzDBkZsWQWBOZZq15e7wXFC03jZqEwVRVL752a+rFC39Rmbxpo6Vowc193Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=siemens.com;
	spf=pass smtp.mailfrom=siemens.com;
	dkim=pass header.d=siemens.com header.i=@siemens.com header.a=rsa-sha256 header.s=selector2 header.b=YlY7srH2;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.66.12
Received: from DUZPR83CU001.outbound.protection.outlook.com (mail-northeuropeazon11012012.outbound.protection.outlook.com [52.101.66.12])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5FC58606A690
	for <xenomai@lists.linux.dev>; Thu,  3 Dec 2026 12:24:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5FC58606A690
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=siemens.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=siemens.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=siemens.com header.i=@siemens.com header.a=rsa-sha256 header.s=selector2 header.b=YlY7srH2
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=v9e6A1L96UglbbzJBHL0AVR+fk4ZY+6p9PofNZnzF21eESn7XO5QssOYYiXb9LhjBgE362T/kndO+W1+e3WOtlkREw/idjcwhxjjoFz3xzA/beCTPwSivGJA5zUf6t031pOj0B52m/pbID8FjcYa7/Ma73aDNZRwaq3vNoyHGcL9Ib9fkChMeXyCfT+MAqErquS0BOwQwYAwoEvcsuc2JsibO5K/AUEnMS8K1nKZe6mfjuAVFbAciR/ZtZOPDkispNfIZfZ5tfLTI2DTYTzwiGtDPNLnTGDIy0Wy1mAjhFuBkzB9nLsI9BzMgvmldy+fhj/p7tEPTJXMZ85WCY/lXg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=3FJo213I3n7Xmt68viHGCD9XyTOSW/c0ctsP7xqytvA=;
 b=E8oER4nt0UggwfTtIeiMI+6oT6TX3ANv30DORFM451I5aSLIIvaDg17PnOmTg6I8KeFWonBV7XuaWesSpYZKE+pw4V/z9XE7gbvQX2mtBkPgaMUQLFRovDOFQq4smcOtUA7k1JbW7sYhFOUkPN1kqXpWPJjFYLsqoYWjlHpW7IdlK0EDiFIcUX0wMrAwaDhpLC2Am2WVWlZc+QBdVFgqQZVGTLygXo+JK6Wa5MYCJ1R2hFxlK+5k30UaydkkK+E1Yo8XceNDV3du78hJIrk4T/kAIKio/XGM42LGlNGiIi5hnfvCA/hlbXz8rWTO8ATwOz+ozQUT1iUTVoqzADKlmg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=siemens.com; dmarc=pass action=none header.from=siemens.com;
 dkim=pass header.d=siemens.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=siemens.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=3FJo213I3n7Xmt68viHGCD9XyTOSW/c0ctsP7xqytvA=;
 b=YlY7srH2FE4yv5n0klpsDrlYQ+lPFF64iMWuI/0LS8/O75CeWMhRtQMqD8pUkNittYuqmC4ZyIcNFci/7t53YwqG/KaW+C03GVTnbHPuqL8ZjSNXfyaDW4bm/DKnZU9J1L6MiCvoMZfah+Zot499fG+jPoc0ucoWPPYYp7w6G65LEgl3+iep053H3AIzn031pRXsyQi81CKw84lMjlrKi46b66Bfob4FC2ZbZI5uToYU5yQNYEI3DdWA7S2nv64EX6z59NLoB0GVck/DSZkMYNufJT+PpAS5bdw2fdBEAsr7tNFYWFIvYbUY1w4Gjp7JMbRYFmVNz2VhfwqY06vHUQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=siemens.com;
Received: from DB8PR10MB3178.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:10:113::12)
 by PA1PR10MB9122.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:102:440::9) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Thu, 3 Dec
 2026 12:24:03 +0000
Received: from DB8PR10MB3178.EURPRD10.PROD.OUTLOOK.COM
 ([fe80::ae26:d131:7cff:4001]) by DB8PR10MB3178.EURPRD10.PROD.OUTLOOK.COM
 ([fe80::ae26:d131:7cff:4001%3]) with mapi id 15.21.0688.009; Thu, 3 Dec 2026
 12:24:03 +0000
From: Quirin Gylstorff <quirin.gylstorff@siemens.com>
To: xenomai@lists.linux.dev
Cc: jan.kiszka@siemens.com
Subject: [xenomai-images][RFC v2 2/3] scripts: add run-local-lava-tests.sh
Date: Thu,  3 Dec 2026 13:23:54 +0100
Message-ID: <20261203122355.788811-3-quirin.gylstorff@siemens.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261203122355.788811-1-quirin.gylstorff@siemens.com>
References: <20261203122355.788811-1-quirin.gylstorff@siemens.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: FR5P281CA0056.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:f0::19) To DB8PR10MB3178.EURPRD10.PROD.OUTLOOK.COM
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
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DB8PR10MB3178:EE_|PA1PR10MB9122:EE_
X-MS-Office365-Filtering-Correlation-Id: 77a3f745-befe-4028-22db-08df51385144
X-MS-Exchange-AtpMessageProperties: SA
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|366016|1800799024|23010399003|11063799006|6133799003|261009223027099003|22082099003|18002099003|55112099003|56012099006|10067099003|261102123227099003|261102130727099003|261021123027099003|261026121527099003|261021130227099003|261021121427099003|261022105027099003|261022113327099003|261028144727099003|261021135927099003|261022115727099003|261026130827099003|261021133027099003|261026135527099003|261022075727099003|261026140227099003;
X-Microsoft-Antispam-Message-Info:
	VIThygT8AZ6Vz8fSoyUMY39crwxgc/jaz1666Pcj4rX62B8WFfpbdZvLjCxUT2P6iG82XPR+Mw4oKt80fqGEQN8xJSzrbRzFBDrInObAw48Yn6KZzmk4BsheEt4rPyPpiXFNB5KT1XFKASCG6DaCDxiZu11eSTE6fdZEvyu/0WpJED/Bf97wJ5qZAwqfrdUEeTi1QUKx65XAlfSSxWIIcxIcRBxEZ1YviKaY4xL53C+vselIU63vM/7pBmtCri90qO+bsevt44sbYbJGAU2IW5EEJwV0v1XEIQq12i9zQDV9fqnhcocRHLj9uk2IeTWwW14ubNcKk5OhpFfIh3Ou81beWBpCn8BRB2iYBLPsfD8rLVusj+3p5F6qiQQ6COZOcReSfH9c2FX025N3ggcJCy00K+nOwHgC4A9qXJUQjiIc6WmullkZ/XX7W3r575d8reauT9iSy9uu96wJbaVIO1hwYFLHstKB68r6PTgyfZRs0q9kHzSF7d4J7fPcF94xCjAG1Wm8gtTVj0f1iNcDKKs0/pFcLSx05tACZ1vcMMM4Dmp/ViX/U/av6hDlwEFOqqAVeu2YX2JBwQc2nn94JKRF7TfDj1/vLmwu43QGZGA=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DB8PR10MB3178.EURPRD10.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(376014)(366016)(1800799024)(23010399003)(11063799006)(6133799003)(261009223027099003)(22082099003)(18002099003)(55112099003)(56012099006)(10067099003)(261102123227099003)(261102130727099003)(261021123027099003)(261026121527099003)(261021130227099003)(261021121427099003)(261022105027099003)(261022113327099003)(261028144727099003)(261021135927099003)(261022115727099003)(261026130827099003)(261021133027099003)(261026135527099003)(261022075727099003)(261026140227099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?q2i5Xsuw+BF3Ie2P8kPBTAPKqA0tvv7+ECdiEKRFnQziNhlcJHua5L+k6oyO?=
 =?us-ascii?Q?gekcTRjWih2X8dTCChIseJ+31UKhX4ssZNWl0sqJbRdApNxmM8y3z/NLQMXr?=
 =?us-ascii?Q?JJXYLizceCozOueaEGZKpH3MZYqEiT8PVPwrvyrYjf090LakZ3rxFRlU9BSm?=
 =?us-ascii?Q?lT/RGM2ladaB+MLA/G4X9FjCcrv4A3tcpS0bngBuH2KVYbvaXHky+dVDnBVp?=
 =?us-ascii?Q?oePjF13bNx3PU053IvpU6G44Vr4SZrJtoeK/FhMw8xaaMXgfJ6HF+r7INzQH?=
 =?us-ascii?Q?pqbt3wDjGYFFWvSIYGq0ADCdwMHgg881OSgXlTXewB+yYl76uNmaDv3SqC6O?=
 =?us-ascii?Q?fZxg5U6RQJ/LbPj+NId1/dEQqkdbVh9JvYhoNGkwhtpwwCKJUYKHAPOzhz06?=
 =?us-ascii?Q?Ay37Vni4OZRSjNGmTeVkLfa0J9vjEFtYaNTHNI4A3O24tlTOEDCQIpr6VDvs?=
 =?us-ascii?Q?ar89i1UsBFn8oPq7UAE6GLN3+hBzgbIxv8puOw/9KhWwZiLDdcY3SkB3fuQy?=
 =?us-ascii?Q?30wnQ/jfVcOFMjCmPulaxFLcXHUpwDlg7VilR1cyAVJEWMQqcaWsvcAX6Ay2?=
 =?us-ascii?Q?7Z1Cuh4sruQ2Cn7h0+uMtk7h/Td3D/Q67auD2jzbnh1gt6xnDqTiSL0bYY1b?=
 =?us-ascii?Q?vr48i39O9aOHcPGxZ/xYtYdjUoRIPilgberGFvRcsM9lfnbnAt9vfH7NjNm2?=
 =?us-ascii?Q?y2r146CjGq1YNqVelUM2rkOs+oOm5wOuTt7hJobL3fmX8lDCORnN4M2bBGKb?=
 =?us-ascii?Q?l9bs2nXpBy1LNXUtoRvTiacvRBa0au8b9lv/DvDyxmfGXCHsahPJFwnFyoZB?=
 =?us-ascii?Q?TvbhuHIt0m9SVw15vRDKT9H1pSC5zqNLtU7RdisbXKEox5bIrRg8jDKOoOun?=
 =?us-ascii?Q?hlgIq5U2izFHlmlmnmXzKb8Erj2QGfURMdugUzbdzHbr4RlQJUPl+VmE8tAB?=
 =?us-ascii?Q?n/eiE41XMdF7EvANRjousi4hEQ9Y3vm2GyE8vNs/Xa04mkDwQRaAVQECI+KM?=
 =?us-ascii?Q?lMHkOlrVOduUxMUDkR6fXMLX4km/aJC3E9MkYiguq6/ZufgZiC8KO6PxdFUA?=
 =?us-ascii?Q?x4+Trhe54b/zuecWbyBu0acBMpniNTB/fjw/NH/c3H2g41+MWnZ15SQmW1TP?=
 =?us-ascii?Q?3GEVSemMzLzjpR77zw7EFmNXuU1DefBZacO7Pzlk/bVaKd6V43aiQn4Osqe1?=
 =?us-ascii?Q?j35WQhyzmT7v6bVbR1hYI/GVv+KqoE9P0gvuHpWOoIU2dlD2GEBa9ceCjCsV?=
 =?us-ascii?Q?V+JvRCvAKZOBCdDbDTAJCEXjrv+BtWfzf1FDOmftwMuRoy4yqZxq1cxAdblY?=
 =?us-ascii?Q?Iu9GcM93C6txvE4NZ4FVtvpnU/ggXKWo6y+nOvwT+hKcM2D06zCTSnSTZ6FI?=
 =?us-ascii?Q?tCcVq6htPBdtDQ7N0u6dNln1aFLeKYr0IwyiROsF6AVJ/7YXyVl7YTq5dI7v?=
 =?us-ascii?Q?3NIXAcM30TzT4fWxebn8jQlFL3Vtl09ad/eNmhCe+dCm05NYCK4XGwkilyXP?=
 =?us-ascii?Q?nAV6Z3OdP4OLf+0FGMPJd4uHrxyecNPCah+DsEHbMd+24EEx3Fa/RqwWxOOQ?=
 =?us-ascii?Q?mCbg3YkpGzWtSYXCfz+xvycqt5S2pWBKLTorjm6kqP6fAIAxUejfVMmxpync?=
 =?us-ascii?Q?5PtIgqigvnki4HyVlxmSaMjlWS7Axym0eK4kibtEIvf9mJcUwnkhncr1IJfN?=
 =?us-ascii?Q?bvi0WE1MynMQ/It0ce+KVfKIF6KBT5HeUOKzueBWUlCQvaqzGyReQqJC1WNd?=
 =?us-ascii?Q?kgzV6qKwZlPsZrUvjcSu5FtdvQSq88g=3D?=
X-OriginatorOrg: siemens.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 77a3f745-befe-4028-22db-08df51385144
X-MS-Exchange-CrossTenant-AuthSource: DB8PR10MB3178.EURPRD10.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 03 Dec 2026 12:24:03.5608
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 38ae3bcd-9579-4fd4-adda-b42e1495d55a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 5tLuB0RUxiOz4xoUv0IjP1wsrIrPGtu7ZyLTmfMcWfLW/SBc2Z3jMaTpdOomX+vaEB7ocO/OirhZ3/HX6dmW06GDb03CzrurXWCvBiVWa7Y=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PA1PR10MB9122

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
2.47.3

