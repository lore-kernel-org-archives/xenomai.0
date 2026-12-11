Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.130.68
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796992767;
	b=yEJ5s28lPoViCgQCYaKyYbot0KkIBrKKwONN1Gqn7p7r8F7x1vSMinymsLSS8EyPzs6d
	 yx/Hy5h6z1oWQbW8Apvant/60UiRpuOdjc3VUJ0RerbyglluBXs8U6nPxcfY6TI1Bg1JL
	 ypATydWXBFFRHIKrZK0FIPhXfiuFDOkYjjTxE7a61pRfF4Adk89H76yr5qHzzJ9nKaSm1
	 WVEbPAlXp4BHC4m3Fr0LKG8AfZO+53EdVsuIGHrvPcPrBTFE1y77juzyeD2b2nTo6z6ZC
	 9xeM/eAbfL2pUfOtVgD6Fc98ZTgXQicnK/ppSRae9Dhu8HzknESzXX8bv8QbfDsxN7A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796992767;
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
	bh=N3t5tjgTcM7SahytKmofTfu79FwKWYkNw67OjKqYxhI=;
	b=TNztmA9+2GhFwSuPjIM6CpRYUg1xj9+e0z4MYSbW8pV6LbwbkSvSxRGJqo7ny9W/gZmR
	 nIaJm1PZOW5hiv7Bxb3iTYdD/PxN2usCSDP3zGz7uIzrTePNYBJUSKj9qh/JXi4EdP32h
	 2pHLp/v8Q3/K1IUOcqF4vCbQsC/p7FA/6RSbl3vKqQ2xlqk5TGZ3yvO3A8ARsZ+Q4Ulkr
	 laDf5moK2+CFydLnKw4skhHM9DZyDTAkmhCdVPmG/0VA24MTKqnsDKXVsVs1zLmPIzP5M
	 W+daOhbemavhh1IPZpxrxeSBaGy1pcjr4wLzn8M2XnZsV3t94pVYDb4c/Tw99oOpmLQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=siemens.com;
	spf=pass smtp.mailfrom=siemens.com;
	dkim=pass header.d=siemens.com header.i=@siemens.com header.a=rsa-sha256 header.s=selector2 header.b=aK6a7j3a;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.130.68
Received: from MRWPR03CU001.outbound.protection.outlook.com (mail-francesouthazon11011068.outbound.protection.outlook.com [40.107.130.68])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 78C8A606A69B
	for <xenomai@lists.linux.dev>; Fri, 11 Dec 2026 12:39:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 78C8A606A69B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=siemens.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=siemens.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=siemens.com header.i=@siemens.com header.a=rsa-sha256 header.s=selector2 header.b=aK6a7j3a
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ddxg2ubgrKgA7rsg/WR32/Afnpo6OU48LPa1TEhS1CCvglhXNpcoxaWc18AsRui9AO8wBUhokjCfTShWKUNqi4oahZVYvq3Jlx4eameDiCChnhS1lmhaNPhNrFxIbe+w6Ov16KJhhQXuo1ou3yGAno7tmljEy0wruY4kC7eveiJyy9AivTYneaP8mu6IGSo3DdJlfKPLitdzM3bTukSYvT5h0ldx914BR9FBMT/vkQNpUxvsUXdfrKbxVwuJV4JY5+HsIB27gmJ/Mm11Vf+0+2dBjsGgAo2dbXVkCxXlVmb81To4xFEFPiHMn/jEPNypdqHU1/LYeIKx1ycOTyXsOw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=N3t5tjgTcM7SahytKmofTfu79FwKWYkNw67OjKqYxhI=;
 b=urIsna/985WTh3efqRDTBtUUjG+XV2CE/Sw213EuZQZNCp4v3myc2NrOiHEaWOXFYTMZJBzI+h8ooZmx2+MkUnyY9ymS3Eg3/0dzOe3uUXxsepTbmuSZcdTt20ss4Qs9VZ8Cw2EIGaoJq80GKd0B7dJIFG9DqcIGa6yqzKtCe+YceHAdT1rqfESgEVB/Yag7QYpuWVbnKuzee9sSkSzpcS6CbBvFouGJhBJ4xa2RuPAs3J4aPtvWiCPYObivCCk0FbMoRBKeGfutTSlR0YxeanE2yemcOt10L+cqTtrWYecVxXf5AoEYHkX1ZKjOF6rndcSNDx8FH7m5cfuGf+rtYQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=siemens.com; dmarc=pass action=none header.from=siemens.com;
 dkim=pass header.d=siemens.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=siemens.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=N3t5tjgTcM7SahytKmofTfu79FwKWYkNw67OjKqYxhI=;
 b=aK6a7j3a3Vn5uZR+oMOFRk4zQnH/FKbU88R4ljqa12ws+ejzuT08ObJiD3OgLjArsv+Q8SvD6tYLMYgV0DLo+aaNwx/d68x8elJY8BxQiN2s8HgD7pLhTXrvonyuUGhNedp6U0wVdwn2WgVpZ6xbwVPVzbVubaSeIBVOwADlyzE9RTK8gw841A7WBKrkk9XjDU65Lnoomg7iiIN7UMXNOcS6iGE2XaZ7Y5UkBW3dQ9XjszZF0+kTMXV+xJE5Lc1T5dfMJZeP99fj/X35XE4KD42dVt6YsppXM9bKVMlJi52lCS0/BJ5kLvrvqXyhdhwkrcTDAtplkS+O33U6KKyJ9A==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=siemens.com;
Received: from AM9PR10MB4992.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:20b:3dd::5)
 by AMDPR10MB992317.EURPRD10.PROD.OUTLOOK.COM with HTTP via P2P; Fri, 11 Dec
 2026 12:39:23 +0000
Received: from AM9PR10MB4992.EURPRD10.PROD.OUTLOOK.COM
 ([fe80::5f49:b0e9:d295:22d8]) by AM9PR10MB4992.EURPRD10.PROD.OUTLOOK.COM
 ([fe80::5f49:b0e9:d295:22d8%6]) with mapi id 15.21.0731.000; Fri, 11 Dec 2026
 12:39:23 +0000
From: Tobias Schaffner <tobias.schaffner@siemens.com>
To: xenomai@lists.linux.dev
Cc: Jan Kiszka <jan.kiszka@siemens.com>,
	Quirin Gylstorff <quirin.gylstorff@siemens.com>,
	Tobias Schaffner <tobias.schaffner@siemens.com>
Subject: [PATCH xenomai-images 2/7] ci: clean the remote sstate cache in a separate pipeline
Date: Fri, 11 Dec 2026 13:39:27 +0100
Message-ID: <20261211123932.568075-3-tobias.schaffner@siemens.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261211123932.568075-1-tobias.schaffner@siemens.com>
References: <20261211123932.568075-1-tobias.schaffner@siemens.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: JN3P275CA0018.ZAFP275.PROD.OUTLOOK.COM (2603:1086:0:71::6)
 To AM9PR10MB4992.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:20b:3dd::5)
X-Mailing-List: xenomai@lists.linux.dev
List-Id: <xenomai.lists.linux.dev>
List-Post: <mailto:xenomai@lists.linux.dev>
List-Help: <mailto:xenomai+help@lists.linux.dev>
List-Subscribe: <mailto:xenomai+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:xenomai+unsubscribe@lists.linux.dev>
List-Owner: <mailto:xenomai+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: AM9PR10MB4992:EE_|AMDPR10MB992317:EE_
X-MS-PublicTrafficType: Email
client-request-id: 80d47404-ccaf-4577-9bf0-6cc5f34b21c5
request-id: 230eda48-1a1b-4a3e-b47e-08df5783c8df
X-MS-Office365-Filtering-Correlation-Id: 230eda48-1a1b-4a3e-b47e-08df5783c8df
X-MS-Exchange-AtpMessageProperties: SA
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|1800799024|10070799003|366016|376014|55112099003|56012099006|10067099003|261102123227099003|261026140227099003|261022115727099003|261022113327099003|261022075727099003|261028144727099003|261022105027099003|18002099003|261009223027099003|22082099003|261021123027099003|11063799006|6133799003|261021121427099003;
X-Microsoft-Antispam-Message-Info:
	yK5d35IJBfN8ZBDh5Fo9RG/6/ggsMFA5y/JACCpZAj6H+aZwaUpTSImRzyFrXubz8P3nSE+ALKmiCEX+azdF5IU+eou0Mu9XohLvAUjhTBGboTXbVR0A4WbKbib9Ll5uLW/E15NkZgC98rITjogvjy4GdKNRTgS+dVpaC9RN6qkl7frNW7SvRiv5Nk4iX508RC7D/pbjvJVExBeDedEhq70gSV2B7XnKgznxKRJflASo9/PqgCjEdW5EesvREhIXSEhx0R7kaDTPh38S/fvyWB6zsrJ723nTUwz85CT6jn1a0jbhfNIDA0UDLEHCtwusOIerY/jo6IPgEf/eXxIYGKJRau4Z8Ard7BVgNh0njjQknliYj20E4dqt4/SyTx3R4S9rgYeBfuV7E8WKGprcyCxAGlbHO0WB2kvMNPO2rzRs6DVJFTt4rJI2eRXV/MbQ0S9lLYDgEFCMo8kHlpoTTC7gLZsiuH93aAQ1OSxYfn3oaa4fffVIAzFpF8KzLi1VHt2ZeqBoHrMYQiPDXPpagcpHBnVgnhnzQSZyEox51tiFwtzWsvOtaWdlXVYO2D8ihwl3A5PTAbIJySsXGEUVt6VyTemQWm1KbNaRO+JWriqIriSKER0arT+feADk6bSM
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(1800799024)(10070799003)(366016)(376014)(55112099003)(56012099006)(10067099003)(261102123227099003)(261026140227099003)(261022115727099003)(261022113327099003)(261022075727099003)(261028144727099003)(261022105027099003)(18002099003)(261009223027099003)(22082099003)(261021123027099003)(11063799006)(6133799003)(261021121427099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?1sYie1j350QdYdY+RfK4Q0FfPdzIbHBEoX5guUMOpmg/NZ/sSJ1PiFgXhHqW?=
 =?us-ascii?Q?LYLqNn+13KSvaaQXX390eO2GK0hSfIEL2DaMY9v4/By3YQZp1747JQblcJ1G?=
 =?us-ascii?Q?yw8sas9l5rbAi1u6F1JbDgHdA1gZzXk1OPXwrh4ntW71rsx00cqtbhwalhaZ?=
 =?us-ascii?Q?gLV3q3kjtOMfRREYrgFjf2ip7SI2KC8roxymensyM23BgqB+ujGesb2mok8q?=
 =?us-ascii?Q?M4Faqa/BcXE7BRgZbbZJ75eHA7+I8Nrcwx4K3ObtkOOOakmQ0mLtuCSiRZtf?=
 =?us-ascii?Q?skYmH1ULdEpkYoKKeaNRO5PXLTrDWT7Ingov1UoL/qsjyaW/BU4xsQLaKcq0?=
 =?us-ascii?Q?5/aQ8BqU7EcuTuv9CFRSMex2N9Zo7KM8TowDmLOZ5WAA8CWdwIVU7CN/NDXn?=
 =?us-ascii?Q?sDV1c3uksn1llOH+WF9aXyNLuo5OmbtIrXPtcNFVWlx2VuPmYukuMcGv+JPo?=
 =?us-ascii?Q?F3Gxx9VrwR91ONcooi2XvHmvs91Gs0ZkMTz2xuMfW5vKqCLfJv65Xfld2TKF?=
 =?us-ascii?Q?bS7luULpqyxJxCxTLSyYQcETaDFIIV5QaoPa/Pi3c+4JYbaVcw2bGJqpvXMU?=
 =?us-ascii?Q?EUU4AHN+mVVc1KwOCIIrcu84/yXRs0i7vE6xGcYGhGMcuRQbRvNhviJstALe?=
 =?us-ascii?Q?bI7Th34rihf6vtmysktaPGLOp6PFjQqE06l3CyYlW7dlwtYl97eYuGqs1zIg?=
 =?us-ascii?Q?Qjj1jaHVl1+pbawVyn/Sv1qKJsu9t/rx0bmP4Hhg5AhS1jwvRVKz+GibCMCE?=
 =?us-ascii?Q?xVMmTNoQI2JjjqphYP3qcdwhumQ3+na9stbsQuI4qa/5w9QiNte3yictKUtP?=
 =?us-ascii?Q?BUXs3OoamxFR0n8s+csa0YQPsRGVHiqOw5fBpmEBE84gsD162GilQ5kHGLXM?=
 =?us-ascii?Q?Mn6GxuOJhxvKzPnuMrQJlUtLDf4E4krdzCdoAqhyPo5vaE8N4DOiQSxlWXuW?=
 =?us-ascii?Q?03qT2J4UX2s2foeH3primmhuYhjmeJJvyi7Hz4V9tFtw/Zx3nZwC5hTo/fiQ?=
 =?us-ascii?Q?uhbA+dIcT9OrrzUGni9VWe/Og8b4k7+/aMpyrNKde4lg5YAJPVnC170qOm9s?=
 =?us-ascii?Q?T19FPvuFkKuaNAYwWxNbLtmBO+JpcNaZ5icJbi+87u18Q2kLse8m42+1L/IV?=
 =?us-ascii?Q?4K7pn86RzxUv29GPFcExLNew8/LjtMGAoZZfH3XStqSssMIRwHp9iRSyUxeV?=
 =?us-ascii?Q?NBCVO0qt8mDi0zqIbfd7WviNwzn277nvhkTdejeMFgAvs1HXUE1GT96hjlmO?=
 =?us-ascii?Q?CBZ/2ekT/rgkb7zUF2sNjGlQLF9dNRJSgQHo4xYltCrU6v8lqw6JXy4huKj0?=
 =?us-ascii?Q?UFif9IH15ikoqCRqAWWrrObggLtfdWPsNCIZnifN01AQfizDoYarpFshAFpD?=
 =?us-ascii?Q?SZWSHDWRyiXCJrp91pgcKP7+frS8dNA1QUhg84ljuzSXvt/ZtkKOieeY/GLs?=
 =?us-ascii?Q?Zsn7Q3XxdJaxukgTmvajZdjkHkQbcyV1GYRv+wZKpF2uoMpNb3WjF1T3bkls?=
 =?us-ascii?Q?rvEvNvOcgFVdxC14DoAHtg1/z3DxH2cXgEvAPWPOkijClfNq+ZNP2vWAToIO?=
 =?us-ascii?Q?PwmikmlI2NUfrhiRW9B4OyYjh5StEr2eTwjywhTZwl813oCJC2BP2h8F2UTE?=
 =?us-ascii?Q?ogASOqxUXqmqoJZ0Ng5wiCofExT+X+bPvfOuPJVXg54/du53tALjV3SzCo/Y?=
 =?us-ascii?Q?yzwCWzmglPfc7I5nM1LYqkrID4m3AUf7eOVh8j958710A4r3hJR8u+O9NCwM?=
 =?us-ascii?Q?GYOQfFtcwe9bm0Iyq71nVowS0+lzRktIrrQjjyiLSePDejGbsA3HruCgvJXr?=
X-MS-Exchange-AntiSpam-MessageData-1: rT/FUWX9p9bpE9/Y2wluwaWB5ZdccCYsTlM=
X-OriginatorOrg: siemens.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 230eda48-1a1b-4a3e-b47e-08df5783c8df
X-MS-Exchange-CrossTenant-AuthSource: AM9PR10MB4992.EURPRD10.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 11 Dec 2026 12:39:23.6033
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 38ae3bcd-9579-4fd4-adda-b42e1495d55a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: Pl6ptMed3hXSstsYSf1bD7Vs/C2LHTl8DgjjrBvWPddUeIltYnsFeji9CZFyTV9WC9XhMmfsq7oUxv6Opi3EF8nQL9ZipRxrgM/w4guZcGE=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AMDPR10MB992317

Every build job cleaned the remote sstate cache before building, which
lists the whole cache and takes up to 3 minutes per job. Move the clean
into the sstate-clean pipeline, which runs with ONLY_RUN=sstate-clean,
e.g. from a nightly schedule.

Signed-off-by: Tobias Schaffner <tobias.schaffner@siemens.com>
---
 .gitlab-ci.yml            |  8 ++++++++
 ci/lib/gitlab-ci-base.yml |  2 --
 ci/sstate_clean.yml       | 25 +++++++++++++++++++++++++
 tests/README.md           |  1 +
 4 files changed, 34 insertions(+), 2 deletions(-)
 create mode 100644 ci/sstate_clean.yml

diff --git a/.gitlab-ci.yml b/.gitlab-ci.yml
index 51da0ed..bd90fea 100644
--- a/.gitlab-ci.yml
+++ b/.gitlab-ci.yml
@@ -93,6 +93,14 @@ xenomai-4/evl:
   rules:
     - if: '$ONLY_RUN == $CI_JOB_NAME'
 
+sstate-clean:
+  extends: .parent
+  trigger:
+    include:
+      - local: '/ci/sstate_clean.yml'
+  rules:
+    - if: '$ONLY_RUN == $CI_JOB_NAME'
+
 lavacli-container:
   image: quay.io/buildah/stable:v1.41.4
   stage: build
diff --git a/ci/lib/gitlab-ci-base.yml b/ci/lib/gitlab-ci-base.yml
index ab44ba5..54ee392 100644
--- a/ci/lib/gitlab-ci-base.yml
+++ b/ci/lib/gitlab-ci-base.yml
@@ -35,8 +35,6 @@ default:
 .sstate-prepare:
   script:
     - kas checkout kas.yaml
-    - echo "=== Prepare for sstate at ${SSTATE_LOCATION} ==="
-    - ./isar/scripts/isar-sstate clean "${SSTATE_LOCATION}" --max-age "${SSTATE_MAX_AGE}"
     - if [ -n "${SSTATE_DEBUG}" ]; then ./isar/scripts/isar-sstate info -v "${SSTATE_LOCATION}"; fi
 
 .sstate-lint:
diff --git a/ci/sstate_clean.yml b/ci/sstate_clean.yml
new file mode 100644
index 0000000..a80fe53
--- /dev/null
+++ b/ci/sstate_clean.yml
@@ -0,0 +1,25 @@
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
+
+include:
+  - local: '/ci/lib/gitlab-ci-base.yml'
+
+sstate-clean:
+  stage: build
+  tags:
+    - build
+  before_script:
+    - !reference [.common-config, script]
+  script:
+    - kas checkout kas.yaml
+    - ./isar/scripts/isar-sstate info -v "${SSTATE_LOCATION}"
+    - ./isar/scripts/isar-sstate clean "${SSTATE_LOCATION}" --max-age "${SSTATE_MAX_AGE}"
+    - ./isar/scripts/isar-sstate info -v "${SSTATE_LOCATION}"
diff --git a/tests/README.md b/tests/README.md
index ced3d54..e7a3c00 100644
--- a/tests/README.md
+++ b/tests/README.md
@@ -121,6 +121,7 @@ The following variables are used and set by the CI system:
 - Build settings:
   - `BUILD_OPTIONS`: Optional parameter. Used for triggers. Overwrite to build the newest ipipe together with Xenomai or other combinations.
   - `SSTATE_DEBUG`: Optional, set to `1` to print statistics of the remote sstate cache before and after each build.
+  - `SSTATE_MAX_AGE`: Default is `14d`. Age after which the `sstate-clean` pipeline removes remote sstate entries. Schedule it, e.g. nightly, with `ONLY_RUN=sstate-clean`.
 
 - Scheduled lavacli container build (not needed if using official container):
   - `CONTAINER_DEPLOY_TOKEN_USER`: Username of deploy token for uploading `lavacli` container to `CONTAINER_REGISTRY`.
-- 
2.53.0

