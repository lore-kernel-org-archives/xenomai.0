Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.70.54
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796214971;
	b=Wr9LlqZU4cU8IGH+m9HArvIUzHJbSDpvMs9juC1VfjOB5h4NgOvcdsFNM5j+w3A0Mdkw
	 dSgeLTVlj6kpi28iUrhacSekep/O3mpiSCPg1z2T3spsOWozbcLGs5eot2DH+DKPh86WE
	 EW9XJoMwo/5LYpWm9BNFj/VgEiqAOUoeZGms9gjsHlRsjzwRgftii2fr1kYW/PBfFUXb0
	 w12hmgO7UttwZHcleqmStkPnsiPck8c92lGlsuui9GPDuiW088izfBsTX9pXVHU2yWUts
	 4gVCV8qocS0mEmR9ZiArg0kDFwDzGOQDHdNutoA9IwOYuE7ccF+MtrIsWGeFlXoVhXQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796214971;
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
	bh=fn9qmfU2xyoMSGkWGY3RrMj8r02KVgrLqQwMHODtHE8=;
	b=rKvftEjKYGeCstTDIP3oj9eIo++krUGtk1A5ZivQUUZt1Y61UbVO0q5EAvznqnrF4fXC
	 PwakXK7r884mt5v3ijdEsfVxwT5C3RSWN2i/OG9dHNPTPQoNIBJD7DWOblJP4suCkwFhW
	 is1g452S7izuA2q1GmYvRIcKLIhlDHZb7H5u7nZ12/rh1vtnv5Xf4WOt6bNfhanTTnlY7
	 BR/Jo/ATxdyzthRVKfwu3Hkg7ibPKd6IJglw8WLXrBHnUhz8q1Rrb0bn5PqCFuVHKLdA0
	 O6fAAFIYvhbVShMl93nnpdvk19te5OTAuCLBogdI8stEWhOtX/zSYQiWokGLm+tLzrA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=siemens.com;
	spf=pass smtp.mailfrom=siemens.com;
	dkim=pass header.d=siemens.com header.i=@siemens.com header.a=rsa-sha256 header.s=selector2 header.b=OjEoTlU1;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.70.54
Received: from AS8PR04CU009.outbound.protection.outlook.com (mail-westeuropeazon11011054.outbound.protection.outlook.com [52.101.70.54])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8A3A1606A32D
	for <xenomai@lists.linux.dev>; Wed,  2 Dec 2026 12:36:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8A3A1606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=siemens.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=siemens.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=siemens.com header.i=@siemens.com header.a=rsa-sha256 header.s=selector2 header.b=OjEoTlU1
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=rC3iAK2acXdSYf/E/PKKgdyOr+NG07Hh0Ohlu3/0813nTznwV+6J6Ri9oqUhhv58a7SIInigBqbS2w8dUspXTmIzoaaYq0dhfcrgcK+FGzdI5Jd/sTkXpH/mCJgNY5VjbEO1EZZhD2QWpuHbLhZTZdLpjaxGOezsigTiAKkYp74MO6GTkbAOeQ5RcxIw0/beIGPGZmvj18ae28MRyx+Nw29Xqy0SM92551U+lDx+XhxT66a/PCgXDzc1ig4weeMDU8WwVB96AjOYNf18/hxwsPnHSZO+lNFq/bMqZTRtVyYkD0vPOoal+Ffzs2IL5uBOhO4QduauTgdj+uky8z5WrA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=fn9qmfU2xyoMSGkWGY3RrMj8r02KVgrLqQwMHODtHE8=;
 b=lA857eOTZiZadHvA/4A/00ax0ulYJIW46MXFmHOzklWh+Sf0rWn8TGohxpwFpECBHYATP7yDR4M5bR3IE7oL0NPitib14AvBwEBGtSZM6WlojnxaYFqZz29QWiA3o6EqZlFsi116c7wuPnMoDA4CB+8rvr6tcG83fF9bN4IPfF+/fFca746sF2VD2Ez0FDSQcBYgzt7uihDdqC9QzUv6HFI/8Vls34/9PMrVzB2X6iZ13zIluqGc4KVmWm0vRRzrA4mJDH5X3e1Q79EA/KXtAgmqRoJF4MMXYTUhyzhnoVm/1fPiWfw1bv0bETb7q/QHaAQOAxBqkn9fkCDWNizrnw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=siemens.com; dmarc=pass action=none header.from=siemens.com;
 dkim=pass header.d=siemens.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=siemens.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=fn9qmfU2xyoMSGkWGY3RrMj8r02KVgrLqQwMHODtHE8=;
 b=OjEoTlU14r9XyBdylMxEDx2Bps8jmbaoL2thFPjeMjnLnjJK7lhSXuUUelIHmkgFcmdlCl069x4BUPkEu0AmaHNmLsLEqueCuaMuwxFxygQkR5xGqRKFHoGRb1Y9GdxwBPshb/waAtE93lVTShxuOsArbMGd9UM/SL9M5slogMytmywQ8AvMg0XtQPWg2rzIZ9Hn+kKYxfARj3nfUHYcgO7IaHXR6R4BMRXMiaDr2abTxX/Rs8P+0dlT+rPD3ucQYphPL22tqCpZ+jGvInGKNcG+trR9FzZfHYddh8I06MpcweaI2NRrBM0WYzmBvkM0cnfgd8Q/p/zc5fcs5wo5mg==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=siemens.com;
Received: from DB8PR10MB3178.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:10:113::12)
 by AM7PR10MB3351.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:20b:106::9) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Wed, 2 Dec
 2026 12:36:07 +0000
Received: from DB8PR10MB3178.EURPRD10.PROD.OUTLOOK.COM
 ([fe80::ae26:d131:7cff:4001]) by DB8PR10MB3178.EURPRD10.PROD.OUTLOOK.COM
 ([fe80::ae26:d131:7cff:4001%3]) with mapi id 15.21.0688.009; Wed, 2 Dec 2026
 12:36:06 +0000
From: Quirin Gylstorff <quirin.gylstorff@siemens.com>
To: xenomai@lists.linux.dev
Cc: jan.kiszka@siemens.com
Subject: [xenomai-images][RFC 2/3] scripts: add run-local-lava-tests.sh
Date: Wed,  2 Dec 2026 13:35:58 +0100
Message-ID: <20261202123559.582019-3-quirin.gylstorff@siemens.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261202123559.582019-1-quirin.gylstorff@siemens.com>
References: <20261202123559.582019-1-quirin.gylstorff@siemens.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: FR0P281CA0003.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:15::8) To DB8PR10MB3178.EURPRD10.PROD.OUTLOOK.COM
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
X-MS-TrafficTypeDiagnostic: DB8PR10MB3178:EE_|AM7PR10MB3351:EE_
X-MS-Office365-Filtering-Correlation-Id: 8ff6da78-d117-4f26-02ca-08df5070d616
X-MS-Exchange-AtpMessageProperties: SA
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|366016|23010399003|1800799024|55112099003|261028144727099003|56012099006|11063799006|10067099003|261021133027099003|261021130227099003|261009223027099003|261021135927099003|261026130827099003|261026121527099003|261026140227099003|261021123027099003|261026135527099003|261022115727099003|261021121427099003|261102130727099003|261022105027099003|261102123227099003|261022113327099003|261022075727099003|18002099003|22082099003|3023799007;
X-Microsoft-Antispam-Message-Info:
	fN5oPC1kM+EFSPON9VoKBsdgsAmD+w94jJaTmNV+QxuAmLcIYL1jAWIpEqDoNCbkJCqUcnGQeeC6HPj+LLojJ1M4XFLFu++FFZ7JBjzvAR7zOFcD8+8t+lKKczl3sIkXls/+28LF1qFIVKcnxJp1b+HAA5QyDLQK/7VAu9HJzi/no6YUb3rVj+oJQbWGQfAc6xhKlcLJ4TNl1X+8tuyWYIgLKVBQMiptdqVxRDcZZ9noCaX9n7EQmuizzGQ5NIDz7z+BDmZ7cNZPRW0VLDX4Y+ZMd82ZrW2IDklDw+Rwz5TJCkmjadLJw4cqrlNRXA2ZMZaKXmSqYykD0TvYOQjs9M5P/zD2I7eGN6nx9YVKUtTDV9cgNXQ8LXAAZBaLCYAWhTZMZRknoF5RS5p1LBNeqTEBoXc2qGtG0gv7KtybpSjNdU9vyKFWA4WTeFVuYLEwjbkjXzw4OTFoLDCo2hCKRPx+ROW10uZe/stW3teG+5OUA5YADSF3IqWOtT4gg1dqB3VQBr5Vm3TBrD97saYQH2buAhcKkKph/82z1cYKTFG097BJJ+w8ERUIADC0bxfMvvO69fsLijC+l3lHH0x0N77JleQBzg3sI+ZiFDYbM2E=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DB8PR10MB3178.EURPRD10.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(376014)(366016)(23010399003)(1800799024)(55112099003)(261028144727099003)(56012099006)(11063799006)(10067099003)(261021133027099003)(261021130227099003)(261009223027099003)(261021135927099003)(261026130827099003)(261026121527099003)(261026140227099003)(261021123027099003)(261026135527099003)(261022115727099003)(261021121427099003)(261102130727099003)(261022105027099003)(261102123227099003)(261022113327099003)(261022075727099003)(18002099003)(22082099003)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?B5XwTmaT/K2KzAjhqYGzGO/FQ0/H1ISE7IWp9kCnTIz6PqZuc3rM5jCUgYbv?=
 =?us-ascii?Q?k5xWJlrX6hlmLLN4tRsmy8PtfSxmNlB4QEk2q8pbq+sfB02B1X0N+d/Jo9Y3?=
 =?us-ascii?Q?Nad7Y4NX8QPHsZXDb1qXbl2v58llOqoNz+zdbSz+WEREE+1Vf0wkePytV6Pu?=
 =?us-ascii?Q?dSZcmkeEje5jbP7OaPeyBNEqm5XqiAAMjV00ufROzF48mluQSJKz5DR32Fuf?=
 =?us-ascii?Q?Yqhq/RhtNxKIHIOe5JZ7xngcmyF13ioI9vR3fQV/ZzKbjv48LPBV3YIggH6W?=
 =?us-ascii?Q?WDTxCFGnG6mKOsqOZxyLcLTNddHtVdCFM+yoERw+MFEHOfX8cASmyZK9oLhv?=
 =?us-ascii?Q?hbyOT8TNEVYogISkn15qOzpl3Tgv37oKobLWnE2J5xbfpo4a2U7ZOsKJAEO+?=
 =?us-ascii?Q?NsSLgzN9O5D0SqDePzo5ok92MO8D7iwDNCopuRO5fMvKj5GWNI+blE7fzAVV?=
 =?us-ascii?Q?7+DudEVMZvv84R8m2anqfSfesu5bAhsTTSvwpXAEnX3HYpXhAQoRR7j0IetJ?=
 =?us-ascii?Q?La5KDg8CpXbwA9deXiuKM/NFw7raaTXaX8RHAcp5vuwqfY1121TetUQuvnfK?=
 =?us-ascii?Q?7y30MA044Fs9AVn2pTktKuHXpxhw5Il933yMygl+5FI9Z3bBH3LIfYbZfHPu?=
 =?us-ascii?Q?ylMXS1LhCP5TkOiKZ1BhI9HwXkXWf9RD+c0B6TluIT33tqBFxwT1uS6An81/?=
 =?us-ascii?Q?TX2XeiM/0SRvbtVmdoDHtksyHN406TLPoQtxe5U6qw2jkHGb+tVV0UwLpMxg?=
 =?us-ascii?Q?4dRjryEp7sMobRhCAxgCCCQj4EAibhub5iINxoTIzSHR/epOA8spFfbRztgR?=
 =?us-ascii?Q?AvSHujq/KCm8gM/ci3PTVu3eyP+ulCqvPA7sVtmhk76G5vDgUmoYv+Yy9vpt?=
 =?us-ascii?Q?ZbW4pvN2ad9ybE6Pq106KXRTtPkVKWBuNXUn4Q8cAYoVD8QzR3Ufp4haOo4s?=
 =?us-ascii?Q?/LO5HInLpOAx6jn0b1ue3up19RHZCt2vCKCjsUR4xMsAljT5DBYk++b0GawE?=
 =?us-ascii?Q?uagQlw8L/RmelhnIL3Ao9wODjv5noKupev0iVKNfBG4tlGob7MMAPUjyODty?=
 =?us-ascii?Q?G9Rz+JxuKvDDUOYQWa6xdGKyP4q+fRhbVNc89cNaZWStwfa5lIxN7/YjNaDE?=
 =?us-ascii?Q?S9PRDNsm1ZuCRptmCOQ5NAf+uqA3oOa76yll5nezt36+mgrI+PHPC/PwuVk/?=
 =?us-ascii?Q?MuHVU0GborCKbwflUVDYf9nQZvZcKTToqe0w7TICB506QwqGsnqTIAscFqkh?=
 =?us-ascii?Q?nRKblpLr+ML2zR4QqW9cUzllaX0qfjuauwlf8IrwoQ5UlBsFUFPwzzwt2J3b?=
 =?us-ascii?Q?sIu3UCiDkp8DEFhvC/n9HZ4alO2R6Fq46jSSfII51kfmdhBLTVorgujUs+Wy?=
 =?us-ascii?Q?jnEoC7IuImtu6i3mNkUO1JXmVDMd71x97jOgduiIf4K38ifcG2cghmsoVRjl?=
 =?us-ascii?Q?o4YtJshPHXgs6HOoH83qzIUFnPUdwltDFdwyVwDAidKFIFwkD8oHF7ibL4nd?=
 =?us-ascii?Q?8hfInutiTpkAQfT5S0mQxAaZt5mMyTR2hp2nuGCMtcx/lMjnfXHAsmAyPZa8?=
 =?us-ascii?Q?y7GwDO2jQY5W186Gb1M8xhCpcQ8/hbcAWAeIEVDYab4g64iXoVw0CWPRCTbO?=
 =?us-ascii?Q?Jusg3AhjtzROPvBXLekqIoFqzbgQXyQDvw7v1DCZXoJQccOMcQcUq3tStlGp?=
 =?us-ascii?Q?7htj+a8nveUbzhwO9OgHfnYDcF4wDcMwxPqUYoxm3i9kZ2Qycp7oo81ZdpeW?=
 =?us-ascii?Q?nTRb/KzXli8YSYXNrx5WwyITPfUlHw8=3D?=
X-OriginatorOrg: siemens.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 8ff6da78-d117-4f26-02ca-08df5070d616
X-MS-Exchange-CrossTenant-AuthSource: DB8PR10MB3178.EURPRD10.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 12:36:06.9342
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 38ae3bcd-9579-4fd4-adda-b42e1495d55a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: sSop7mB5lOz9XmJ+KAY/ueOzjju5rTi0ld72acz4h+OHf4hfgNm+iZlZ7rs/+CFOVoZysQX7D2FYKiWLUDGOoKhy3gsJQKGpMVQA1+qYlPU=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AM7PR10MB3351

Run a job definition from tests/jobs with lava-ci-run instead of
submitting it to a LAVA server. The environment is the same as for
run-lava-tests.sh. The job file is rendered with envsubst for the
variables of the template only. Setting DEPLOY_URL_OVERRIDE tests the
artifacts of an earlier pipeline.

Signed-off-by: Quirin Gylstorff <quirin.gylstorff@siemens.com>
---
 scripts/run-local-lava-tests.sh | 55 +++++++++++++++++++++++++++++++++
 1 file changed, 55 insertions(+)
 create mode 100755 scripts/run-local-lava-tests.sh

diff --git a/scripts/run-local-lava-tests.sh b/scripts/run-local-lava-tests.sh
new file mode 100755
index 0000000..5396c9d
--- /dev/null
+++ b/scripts/run-local-lava-tests.sh
@@ -0,0 +1,55 @@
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
+# DEPLOY_URL_OVERRIDE allows to test artifacts of an earlier pipeline
+if [ -z "${DEPLOY_URL_OVERRIDE}" ]; then
+    : "${CI_PIPELINE_ID:?CI_PIPELINE_ID or DEPLOY_URL_OVERRIDE is required}"
+    : "${BUILD_IDENTIFIER:?BUILD_IDENTIFIER is required}"
+fi
+DEPLOY_URL="${DEPLOY_URL_OVERRIDE:-${artifact_url}/${CI_PIPELINE_ID}/${BUILD_IDENTIFIER}}"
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
2.56.0

