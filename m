Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.130.50
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796300648;
	b=FLA8PmS6mraaUiLQZsKYRWTcjEIVN263TFpuFlHzBjji0vC0SKhYLwkGD0YQPiCtRJlY
	 mC4J899GmNRVgjlOMz0oQk8j/qvO3WBKcNlyuaB0NRW1hmwIcBfZA6TEIYt3Pi51XDHmX
	 AIK7D/c0YADwaWD7r/WBD5QzezRpJroJQhRsTNw+CwdyiQG5SSaAp8gCKc3fGQ8lUwqUs
	 Q32cn1HCm/7MbPG8ubJFOZrZTzxipPKJwPE6fH1zrVQaQB0UXf4t5MZKhY+/s3STJTL4t
	 dmcMZAj7n0zAPwLtP9Q2w6qQiT010rxuCH+tSNFXYGgOJlF7w3I4Diri1PvOMRK7lXQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796300648;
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
	bh=Be7TQ8yJT4vE6DtkS1yCWXt7SuaVbTUh9DjynSiycAk=;
	b=Do6DljmUnJlrAULq1jMTbtjhvOvq4BzX8qxqHDLPDKqBWeBDlqE4jzhjt0TzHdGPkoHd
	 jhJzOg8YldI8YBbVrgGlqWwfpkhXJqWsIgJhElC3T3FGlwNf5nsuaByuDkrPW/Ek3N8ND
	 mo1qpVUCfkwVw4W56D9TcAcojSCvfFPUrB6T/KGz4r6E/7eEPSU0E8l4o5Ij1STglMEop
	 NvdqNSakCkFmoLCNUP26kth0Mzhz60u4gpFNeACDN6vtrA/G9BrV4TKleK480/Or0Q+/4
	 VJsHDKnjhcU5iRuxS9ajqYKeno7ai8A9eeseHN4P7LWxZe9JB668SL5Im5vqPeVslQQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=siemens.com;
	spf=pass smtp.mailfrom=siemens.com;
	dkim=pass header.d=siemens.com header.i=@siemens.com header.a=rsa-sha256 header.s=selector2 header.b=ICey+pb5;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.130.50
Received: from MRWPR03CU001.outbound.protection.outlook.com (mail-francesouthazon11011050.outbound.protection.outlook.com [40.107.130.50])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 748B5606A68B
	for <xenomai@lists.linux.dev>; Thu,  3 Dec 2026 12:24:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 748B5606A68B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=siemens.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=siemens.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=siemens.com header.i=@siemens.com header.a=rsa-sha256 header.s=selector2 header.b=ICey+pb5
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=R8b3GBKAnGAORqVuaySQsNQ3BWFqvoARxcsB3+0jYXnWlmck9lsGV2b8Yc5PLbg36J1CeHKgvKX5w7Lay6u+NOQC0stUT9Z2PRfBJrZV7hBJhhyhDFb877VQo5raRuYAQL1Qv00EGxRkxn39g/X2upLCUXvySB8jURrFcJPg3a7HIFL1oqotyiWgROqPMxofTT37HCpj8dZUenXWfdBBoidFDiActgTYckpOyEbATaJ6/7CuxvpQRm6lH/SU0gTDfOQH63BWq2gWBmyTfVAelcr+m0xDQVRfyetYQHZiPThSlW+CdAxQqvfVq1n0poCzGlJXei2qA+7zFmNOH+Nofw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Be7TQ8yJT4vE6DtkS1yCWXt7SuaVbTUh9DjynSiycAk=;
 b=Uufpa1zFmxEspOFCPHRzYVS189u8xrrTiKLOtfAEgEHqfc/wTEuD+AfsCclbzXGSHW67CbSGP0/fSjnDNjUarYXVJL2Cf84OSX6A+zWM47JOQ8rpa0+4gjD3MNir9rjtOGJWIK+nlqNHdJM8PB6MXmiwIg2nuMeUj1wTHAluoJZKdh2GXq3jnMg5Eqpc8VZLdcnE+LCOkilbfT/Vyqmmxsn4GPdD8CJiknUZr0gE/UlqJQOBI/LNTgMHRGka+KnmJLwOc2oCtG7OySrpqo7uZ1zsnKqTPr+XXSn3RrrY8jGBf9e8plwXG6SL2kSxGPAYgOBqBN7Pm+rO2xKZqjvYyQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=siemens.com; dmarc=pass action=none header.from=siemens.com;
 dkim=pass header.d=siemens.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=siemens.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Be7TQ8yJT4vE6DtkS1yCWXt7SuaVbTUh9DjynSiycAk=;
 b=ICey+pb5tyzJ3i4D31yD6guULPOLpiy06AJunoIzxYGsZvBagQaClf0trpEory6gDGU8s/q9t7WQYGmUY2vsGHa1dHqzHPX16Q6KptYIi/ygKXf53FlwOlMgDMmffyggPgsBC/4fevt1jv/yxSghY0UDGK/QbkPqjQYkHgB0UhG090lQ5Kf2W5E+hSPYypRFdgz2caEIwA7t2XxZs5O43cMm95L59onF3ySK7txefA+nhcjwActLH4sBv0FZBo8QAqSLkiNsfY/4w9oVLXX/LW1fCHzJB/NQNqz1aNwWLluialyEW7OBDdLp6fErXotd9+0alhNfHrPoUUj6vW3OmQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=siemens.com;
Received: from DB8PR10MB3178.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:10:113::12)
 by AS4PR10MB5800.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:20b:507::18) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.4; Thu, 3 Dec 2026
 12:24:04 +0000
Received: from DB8PR10MB3178.EURPRD10.PROD.OUTLOOK.COM
 ([fe80::ae26:d131:7cff:4001]) by DB8PR10MB3178.EURPRD10.PROD.OUTLOOK.COM
 ([fe80::ae26:d131:7cff:4001%3]) with mapi id 15.21.0688.009; Thu, 3 Dec 2026
 12:24:04 +0000
From: Quirin Gylstorff <quirin.gylstorff@siemens.com>
To: xenomai@lists.linux.dev
Cc: jan.kiszka@siemens.com
Subject: [xenomai-images][RFC v2 3/3] ci: run QEMU tests with lava-run on the runner
Date: Thu,  3 Dec 2026 13:23:55 +0100
Message-ID: <20261203122355.788811-4-quirin.gylstorff@siemens.com>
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
X-MS-TrafficTypeDiagnostic: DB8PR10MB3178:EE_|AS4PR10MB5800:EE_
X-MS-Office365-Filtering-Correlation-Id: a94d3c7f-fded-4b8c-76ff-08df513851a4
X-MS-Exchange-AtpMessageProperties: SA
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|366016|1800799024|23010399003|11063799006|6133799003|261009223027099003|18002099003|22082099003|55112099003|56012099006|10067099003|261022115727099003|261028144727099003|261026140227099003|261021121427099003|261022105027099003|261022075727099003|261026121527099003|261102123227099003|261021123027099003;
X-Microsoft-Antispam-Message-Info:
	sNLO5hBtGdlR9sBkXCLb2y7IEr7N8R4fA2a8CDDFJROhWj2jY1lL2elHcjaopzoNcEqEm/Sud3Z8BTaaoC+tpg6nlXRNJoL2XZpY1iKem7S4C63fVMXUvI93q7spja+dHw2Y3VKQ7teOIqO4dIyJYbD1FnVRxOQEiAFoj+AH/xqal7iaNgFa8crlyoFbQicmvTYMwYQ6p/g9YT9tTU2ChOlbtk9h9Fq/1kgSmh0/n1oItrGPXtP9eU9Vaw77p9lLjHVoiFbalskU1b3IUS/Vf87ZUTJE1pjXBOoZ/ZTgT5+bHX0pMR2v72/iTaFnzc0US78vcrij5Hq7oeUn4Hl8kv7DRt3rOVv9a0cGrDC4D/1Tps4xYIdM0VRs2VKTwUPDoBOO2fRFt9DweSBAIDPuFD/v88jShw084z8HUjUsjQuU6Waoewzr5BmcL7BmzAp9uTY1KSGb6kBICwKsPRJK5uDQGnN2LEqQgZS6arXzIuRe2w4geIejxYK7l0qrEqQVAwXNdTuCrbSnjpNDKsboKOTIcNJiD3k9/1SOJgIG0n0dme5vtI2FOSp9T97Zm2JMWcMNAT9fOljJg+8TGzgLrX81FnCDp/FSbfv7ElPMfF8JCp+Juc0GzjSZ98ap0Dvo
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DB8PR10MB3178.EURPRD10.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(376014)(366016)(1800799024)(23010399003)(11063799006)(6133799003)(261009223027099003)(18002099003)(22082099003)(55112099003)(56012099006)(10067099003)(261022115727099003)(261028144727099003)(261026140227099003)(261021121427099003)(261022105027099003)(261022075727099003)(261026121527099003)(261102123227099003)(261021123027099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?NMAEWKXxKhKKmjF0Ou6iR04OdaV2qZUgnLCPxqbFF60MpskRIFpuwQFeEXqk?=
 =?us-ascii?Q?B0xAnLQijeKwYa6qEbXAViW7Zw4ChrcAXp/WRdE6iCOK+vK9xo5Oeqt8SIx6?=
 =?us-ascii?Q?/Ak6Vz7zUgEprYZlQj/00QFtXcSHkPHzs66mHZD5Rk+d0lSXoUmGX9TLJkvH?=
 =?us-ascii?Q?plTEYbdAKKUazfTrd/hlf2Gi6vudzD/MlA5FmMrQD/BzINsWqTahxI0gkbcu?=
 =?us-ascii?Q?AxeyFyuw3vFzySSehRDWLQy/83ylyiCOb9M2/l8kPamHU0SHicvGSiBMQ67U?=
 =?us-ascii?Q?vzRUvDw5nAQ4WA/K866SQsOJ917CVEsYLNVLNbMe/EPEJngYpsAgqTFq0qHa?=
 =?us-ascii?Q?m2u78vjJzTWWJ/id/6SgWhxixSIyuJ3ZEJ2dKvKL+cWWNxrHvu87qCro3Gz1?=
 =?us-ascii?Q?dZJnHRSHlTynd3fxXYaCLZiixU4W6xNKUvMv9oRPZ4s3vjFRwiO1xdylw8ah?=
 =?us-ascii?Q?Gqp/iwDNDu09Z/v12ZDD49RMmOPaeTHR+M+lMgYEVFe8TfBIjw+44lIuMDNZ?=
 =?us-ascii?Q?HImSnRltxK/MkXWW2LFuBS06klqKR5CQIWs4O00qeIKZ0LV4wMmRNxrV/9+0?=
 =?us-ascii?Q?cxBsG5Ij0CfOilJq87jRIeJoKBZ7MtIiFUwHiiCg95ok5npgxuMzWtrXpMpJ?=
 =?us-ascii?Q?8vVOtVrPX4+6A81EkVCG9NwpnGCWRYU8osCVur/TlDAEXcqN/rzahllSPxt+?=
 =?us-ascii?Q?H81mqkTJCiulbsUgw5GLIoAOSL2WXcXkQnI1qmPqURVVrL7WK91lw4PMLkMX?=
 =?us-ascii?Q?R1uaYdnufWd7nbMILsaHz+AJ/Sjeo4ktxWlINhn4BYCXCZH4/4bLJUCK68dN?=
 =?us-ascii?Q?VPawJzl5PKiqn3zUm/ciFyfzxUVzyXo65bjcyM900QnMSAhBlP62t6kGhbKA?=
 =?us-ascii?Q?ff/l4fffy9VGxKiyfuwveaHS6gtZE/uyobwW+bqDWC/7J+2UlIksMAZAYD8o?=
 =?us-ascii?Q?94kDtuYwg373aFCEGqnErJzoIFw0gAnl7SB37KuO8LH1vFKw8tZsRwXO1lxe?=
 =?us-ascii?Q?fjbmqLZN5iuMUJAquKJnALEGCzZrmhpvm6WcV2NGdaposVgj3CHAzNbnjKrt?=
 =?us-ascii?Q?/wfcb6cqNIeD4V1wuyD2B8A3+iIqeB2sAx/ZzK3sBTbeHLF56vUyfhEq7Ndz?=
 =?us-ascii?Q?rkw9qMV/WzZE+T+TnkhqGd1PvpVZ0SWsCORYN91mtwgEi0pMqt+ZUnkujicN?=
 =?us-ascii?Q?CVHwev96SfpAvunir8iZzxxzjneUSIeKP9210CL8IdtjgU2fFfC7PgsGtuyi?=
 =?us-ascii?Q?v9EJ34Nm5S1U13vWeeChrmxzFKOt1D02vlus8Nam/wT/cqmbun+QK017BiyY?=
 =?us-ascii?Q?xagqx2ybedExXxSRQz39juDswuULeJ/DUnxxDo2hJjRw7zM8mMzfmiXuTg03?=
 =?us-ascii?Q?6O+1lTUqHjqXumh505eUMs2uLfwnlReXZwwlskVpApHaJ6olrKzRoDDqqelI?=
 =?us-ascii?Q?XSCpd5+wgWo2OH9ibatEeCCIG4xl1Eya32hNpos4wZkwXfmnuG4ysXgmlb2q?=
 =?us-ascii?Q?e+7lzYrgqwMGcvvyahNxCP+qss016b46mJ2LuJ6eicpiYlYt7//fxiWysSdE?=
 =?us-ascii?Q?AIsEMQftVxX7o3YmbWhfUeR59jv4veEcPzB3uPBTLb7PbLOV3oZyG4seoIAj?=
 =?us-ascii?Q?isrhG730KdqRCym3emsIrVaSDLVWjOQ0frJcvB90Nk1eyc614dTfhHjcq26C?=
 =?us-ascii?Q?UNRszAJOMmFnuk5vn4hFTyFNqDUXFMJw6vDMw6+gw0OBpgYrVlRTUcnDE44K?=
 =?us-ascii?Q?mm/WO4sJHhSSL6c2ZyibVLYct0Vkdgw=3D?=
X-OriginatorOrg: siemens.com
X-MS-Exchange-CrossTenant-Network-Message-Id: a94d3c7f-fded-4b8c-76ff-08df513851a4
X-MS-Exchange-CrossTenant-AuthSource: DB8PR10MB3178.EURPRD10.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 03 Dec 2026 12:24:04.1070
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 38ae3bcd-9579-4fd4-adda-b42e1495d55a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: GNaEofZLd4NtencqTkfughB34aU1dfIvwFUZaMVT5Ve1bQ7GjoQ9SSrOta50MPxAvaqaJXgdL+YD2Tp1n+q4dbXM+T4g59estBX7Y9D2n+Q=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AS4PR10MB5800

The QEMU jobs are unstable on the shared LAVA workers. In addition, only
two QEMU instances are available in the LAVA lab and its workers are
often busy with other jobs, so the QEMU tests wait a long time for
results and slow down the pipeline runs.

Replace the lava-test jobs of the QEMU targets (amd64, arm64, armhf and
riscv64) with lava-local-test jobs, which run the same job definitions
in the lavacli container on the CI runner. The jobs keep the rules of the
removed jobs, including LAVA_TESTS_ENABLED and the kernel selection with
KERNEL_VERSION_WITH_QEMU. Results are published as JUnit report and logs.
The boards still use the remote LAVA server.

Infrastructure requirement: the amd64 test runs with -enable-kvm and needs
/dev/kvm in the job.

Signed-off-by: Quirin Gylstorff <quirin.gylstorff@siemens.com>
---
 ci/lib/gitlab-ci-base.yml | 82 +++++++++++++++++++++++++--------------
 ci/lib/kernel/4_19.yml    | 12 +++---
 ci/lib/kernel/5_10.yml    | 12 +++---
 ci/lib/kernel/5_15.yml    | 12 +++---
 ci/lib/kernel/6_1.yml     | 12 +++---
 ci/lib/kernel/6_12.yml    | 12 +++---
 ci/lib/kernel/6_18.yml    | 12 +++---
 ci/lib/kernel/head.yml    | 16 ++++----
 tests/README.md           | 32 +++++++++++++++
 9 files changed, 129 insertions(+), 73 deletions(-)

diff --git a/ci/lib/gitlab-ci-base.yml b/ci/lib/gitlab-ci-base.yml
index 3516ab3..c6265e6 100644
--- a/ci/lib/gitlab-ci-base.yml
+++ b/ci/lib/gitlab-ci-base.yml
@@ -118,30 +118,74 @@ default:
   rules:
     - if: '$LAVA_TESTS_ENABLED == "true"'
 
-.test-qemu-rules: &test-qemu-rules
+.local-test-qemu-rules: &local-test-qemu-rules
   - if: '$LAVA_TESTS_ENABLED != "true"'
     when: never
   - if: '$KERNEL_VERSION == $KERNEL_VERSION_WITH_QEMU'
   - if: '$ALL_QEMU_JOBS == "true"'
 
-.test-qemu:
-  extends: .test
+.lava-local-test:
+  stage: test
+  image: $CONTAINER_REGISTRY/xenomai/xenomai-images/lavacli
+  tags:
+    - build
+  timeout: 2h
+  before_script:
+    - |
+      echo "--- KVM"
+      ls -l /dev/kvm || true
+      grep -m1 -ow hypervisor /proc/cpuinfo || true
+      # jobs that request -enable-kvm fail in lava-ci-run if /dev/kvm is missing
+  script:
+    - scripts/run-local-lava-tests.sh ${TARGET}
+  artifacts:
+    when: always
+    reports:
+      junit:
+        - report.xml
+    paths:
+      - lava-out/
+    expire_in: 1 week
+
+.lava-local-test-qemu:
+  extends: .lava-local-test
   variables:
     ADDITIONAL_XENO_TEST_ARGS: "--vm"
     ADDITIONAL_TEST_TIMEOUT_MINUTES: 25
   rules:
-    - *test-qemu-rules
+    - *local-test-qemu-rules
 
-.build:qemu-amd64:
-  extends: .build-qemu
+.lava-local-test:qemu-amd64:
+  extends: .lava-local-test-qemu
   variables:
     TARGET: qemu-amd64
-    CACHE_ARCH: amd64
 
-.lava-test:qemu-amd64:
-  extends: .test-qemu
+# non-x86 guests are emulated (no KVM), expect long run times
+.lava-local-test:qemu-armhf:
+  extends: .lava-local-test-qemu
+  variables:
+    TARGET: qemu-armhf
+
+.lava-local-test:qemu-arm64:
+  extends: .lava-local-test-qemu
+  variables:
+    TARGET: qemu-arm64
+
+.lava-local-test:qemu-riscv64:
+  extends: .lava-local-test-qemu
+  variables:
+    TARGET: qemu-riscv64
+    EVL_TESTS_SKIP_PATTERN: "ptrace-sync"
+  rules:
+    - if: '$XENOMAI_VERSION != "4-next"'
+      when: never
+    - *local-test-qemu-rules
+
+.build:qemu-amd64:
+  extends: .build-qemu
   variables:
     TARGET: qemu-amd64
+    CACHE_ARCH: amd64
 
 .build:qemu-armhf:
   extends: .build-qemu
@@ -149,22 +193,12 @@ default:
     TARGET: qemu-armhf
     CACHE_ARCH: armhf
 
-.lava-test:qemu-armhf:
-  extends: .test-qemu
-  variables:
-    TARGET: qemu-armhf
-
 .build:qemu-arm64:
   extends: .build-qemu
   variables:
     TARGET: qemu-arm64
     CACHE_ARCH: arm64
 
-.lava-test:qemu-arm64:
-  extends: .test-qemu
-  variables:
-    TARGET: qemu-arm64
-
 .build:qemu-riscv64:
   extends: .build-qemu
   variables:
@@ -175,16 +209,6 @@ default:
       when: never
     - *build-qemu-rules
 
-.lava-test:qemu-riscv64:
-  extends: .test-qemu
-  variables:
-    TARGET: qemu-riscv64
-    EVL_TESTS_SKIP_PATTERN: "ptrace-sync"
-  rules:
-    - if: '$XENOMAI_VERSION != "4-next"'
-      when: never
-    - *test-qemu-rules
-
 .build:hikey:
   extends: .build
   variables:
diff --git a/ci/lib/kernel/4_19.yml b/ci/lib/kernel/4_19.yml
index d0e532f..175be39 100644
--- a/ci/lib/kernel/4_19.yml
+++ b/ci/lib/kernel/4_19.yml
@@ -16,9 +16,9 @@ build-4.19:qemu-amd64:
     KERNEL_VERSION: "4.19"
     CACHE_KERNEL: ipipe-x86
 
-lava-test-4.19:qemu-amd64:
+lava-local-test-4.19:qemu-amd64:
   needs: [ "build-4.19:qemu-amd64" ]
-  extends: .lava-test:qemu-amd64
+  extends: .lava-local-test:qemu-amd64
   variables:
     KERNEL_VERSION: "4.19"
 
@@ -29,9 +29,9 @@ build-4.19:qemu-armhf:
     KERNEL_VERSION: "4.19"
     CACHE_KERNEL: ipipe-arm
 
-lava-test-4.19:qemu-armhf:
+lava-local-test-4.19:qemu-armhf:
   needs: [ "build-4.19:qemu-armhf" ]
-  extends: .lava-test:qemu-armhf
+  extends: .lava-local-test:qemu-armhf
   variables:
     KERNEL_VERSION: "4.19"
 
@@ -42,9 +42,9 @@ build-4.19:qemu-arm64:
     KERNEL_VERSION: "4.19"
     CACHE_KERNEL: ipipe-arm64
 
-lava-test-4.19:qemu-arm64:
+lava-local-test-4.19:qemu-arm64:
   needs: [ "build-4.19:qemu-arm64" ]
-  extends: .lava-test:qemu-arm64
+  extends: .lava-local-test:qemu-arm64
   variables:
     KERNEL_VERSION: "4.19"
 
diff --git a/ci/lib/kernel/5_10.yml b/ci/lib/kernel/5_10.yml
index 5561e6b..9406ede 100644
--- a/ci/lib/kernel/5_10.yml
+++ b/ci/lib/kernel/5_10.yml
@@ -16,9 +16,9 @@ build-5.10:qemu-amd64:
     KERNEL_VERSION: "5.10"
     CACHE_KERNEL: dovetail
 
-lava-test-5.10:qemu-amd64:
+lava-local-test-5.10:qemu-amd64:
   needs: [ "build-5.10:qemu-amd64" ]
-  extends: .lava-test:qemu-amd64
+  extends: .lava-local-test:qemu-amd64
   variables:
     KERNEL_VERSION: "5.10"
 
@@ -29,9 +29,9 @@ build-5.10:qemu-armhf:
     KERNEL_VERSION: "5.10"
     CACHE_KERNEL: dovetail
 
-lava-test-5.10:qemu-armhf:
+lava-local-test-5.10:qemu-armhf:
   needs: [ "build-5.10:qemu-armhf" ]
-  extends: .lava-test:qemu-armhf
+  extends: .lava-local-test:qemu-armhf
   variables:
     KERNEL_VERSION: "5.10"
 
@@ -42,9 +42,9 @@ build-5.10:qemu-arm64:
     KERNEL_VERSION: "5.10"
     CACHE_KERNEL: dovetail
 
-lava-test-5.10:qemu-arm64:
+lava-local-test-5.10:qemu-arm64:
   needs: [ "build-5.10:qemu-arm64" ]
-  extends: .lava-test:qemu-arm64
+  extends: .lava-local-test:qemu-arm64
   variables:
     KERNEL_VERSION: "5.10"
 
diff --git a/ci/lib/kernel/5_15.yml b/ci/lib/kernel/5_15.yml
index 768200c..5f87b51 100644
--- a/ci/lib/kernel/5_15.yml
+++ b/ci/lib/kernel/5_15.yml
@@ -16,9 +16,9 @@ build-5.15:qemu-amd64:
     KERNEL_VERSION: "5.15"
     CACHE_KERNEL: dovetail
 
-lava-test-5.15:qemu-amd64:
+lava-local-test-5.15:qemu-amd64:
   needs: [ "build-5.15:qemu-amd64" ]
-  extends: .lava-test:qemu-amd64
+  extends: .lava-local-test:qemu-amd64
   variables:
     KERNEL_VERSION: "5.15"
 
@@ -29,9 +29,9 @@ build-5.15:qemu-armhf:
     KERNEL_VERSION: "5.15"
     CACHE_KERNEL: dovetail
 
-lava-test-5.15:qemu-armhf:
+lava-local-test-5.15:qemu-armhf:
   needs: [ "build-5.15:qemu-armhf" ]
-  extends: .lava-test:qemu-armhf
+  extends: .lava-local-test:qemu-armhf
   variables:
     KERNEL_VERSION: "5.15"
 
@@ -42,9 +42,9 @@ build-5.15:qemu-arm64:
     KERNEL_VERSION: "5.15"
     CACHE_KERNEL: dovetail
 
-lava-test-5.15:qemu-arm64:
+lava-local-test-5.15:qemu-arm64:
   needs: [ "build-5.15:qemu-arm64" ]
-  extends: .lava-test:qemu-arm64
+  extends: .lava-local-test:qemu-arm64
   variables:
     KERNEL_VERSION: "5.15"
 
diff --git a/ci/lib/kernel/6_1.yml b/ci/lib/kernel/6_1.yml
index e79365e..daac943 100644
--- a/ci/lib/kernel/6_1.yml
+++ b/ci/lib/kernel/6_1.yml
@@ -16,9 +16,9 @@ build-6.1:qemu-amd64:
     KERNEL_VERSION: "6.1"
     CACHE_KERNEL: dovetail
 
-lava-test-6.1:qemu-amd64:
+lava-local-test-6.1:qemu-amd64:
   needs: [ "build-6.1:qemu-amd64" ]
-  extends: .lava-test:qemu-amd64
+  extends: .lava-local-test:qemu-amd64
   variables:
     KERNEL_VERSION: "6.1"
 
@@ -29,9 +29,9 @@ build-6.1:qemu-armhf:
     KERNEL_VERSION: "6.1"
     CACHE_KERNEL: dovetail
 
-lava-test-6.1:qemu-armhf:
+lava-local-test-6.1:qemu-armhf:
   needs: [ "build-6.1:qemu-armhf" ]
-  extends: .lava-test:qemu-armhf
+  extends: .lava-local-test:qemu-armhf
   variables:
     KERNEL_VERSION: "6.1"
 
@@ -42,9 +42,9 @@ build-6.1:qemu-arm64:
     KERNEL_VERSION: "6.1"
     CACHE_KERNEL: dovetail
 
-lava-test-6.1:qemu-arm64:
+lava-local-test-6.1:qemu-arm64:
   needs: [ "build-6.1:qemu-arm64" ]
-  extends: .lava-test:qemu-arm64
+  extends: .lava-local-test:qemu-arm64
   variables:
     KERNEL_VERSION: "6.1"
 
diff --git a/ci/lib/kernel/6_12.yml b/ci/lib/kernel/6_12.yml
index a9bed87..e9fb79e 100644
--- a/ci/lib/kernel/6_12.yml
+++ b/ci/lib/kernel/6_12.yml
@@ -19,9 +19,9 @@ build-6.12:qemu-amd64:
     KERNEL_VERSION: "6.12"
     CACHE_KERNEL: dovetail
 
-lava-test-6.12:qemu-amd64:
+lava-local-test-6.12:qemu-amd64:
   needs: [ "build-6.12:qemu-amd64" ]
-  extends: .lava-test:qemu-amd64
+  extends: .lava-local-test:qemu-amd64
   variables:
     KERNEL_VERSION: "6.12"
 
@@ -32,9 +32,9 @@ build-6.12:qemu-armhf:
     KERNEL_VERSION: "6.12"
     CACHE_KERNEL: dovetail
 
-lava-test-6.12:qemu-armhf:
+lava-local-test-6.12:qemu-armhf:
   needs: [ "build-6.12:qemu-armhf" ]
-  extends: .lava-test:qemu-armhf
+  extends: .lava-local-test:qemu-armhf
   variables:
     KERNEL_VERSION: "6.12"
 
@@ -45,8 +45,8 @@ build-6.12:qemu-arm64:
     KERNEL_VERSION: "6.12"
     CACHE_KERNEL: dovetail
 
-lava-test-6.12:qemu-arm64:
+lava-local-test-6.12:qemu-arm64:
   needs: [ "build-6.12:qemu-arm64" ]
-  extends: .lava-test:qemu-arm64
+  extends: .lava-local-test:qemu-arm64
   variables:
     KERNEL_VERSION: "6.12"
diff --git a/ci/lib/kernel/6_18.yml b/ci/lib/kernel/6_18.yml
index 88e3915..18ec6cf 100644
--- a/ci/lib/kernel/6_18.yml
+++ b/ci/lib/kernel/6_18.yml
@@ -16,9 +16,9 @@ build-6.18:qemu-amd64:
     KERNEL_VERSION: "6.18"
     CACHE_KERNEL: dovetail
 
-lava-test-6.18:qemu-amd64:
+lava-local-test-6.18:qemu-amd64:
   needs: [ "build-6.18:qemu-amd64" ]
-  extends: .lava-test:qemu-amd64
+  extends: .lava-local-test:qemu-amd64
   variables:
     KERNEL_VERSION: "6.18"
 
@@ -29,9 +29,9 @@ build-6.18:qemu-armhf:
     KERNEL_VERSION: "6.18"
     CACHE_KERNEL: dovetail
 
-lava-test-6.18:qemu-armhf:
+lava-local-test-6.18:qemu-armhf:
   needs: [ "build-6.18:qemu-armhf" ]
-  extends: .lava-test:qemu-armhf
+  extends: .lava-local-test:qemu-armhf
   variables:
     KERNEL_VERSION: "6.18"
 
@@ -42,9 +42,9 @@ build-6.18:qemu-arm64:
     KERNEL_VERSION: "6.18"
     CACHE_KERNEL: dovetail
 
-lava-test-6.18:qemu-arm64:
+lava-local-test-6.18:qemu-arm64:
   needs: [ "build-6.18:qemu-arm64" ]
-  extends: .lava-test:qemu-arm64
+  extends: .lava-local-test:qemu-arm64
   variables:
     KERNEL_VERSION: "6.18"
 
diff --git a/ci/lib/kernel/head.yml b/ci/lib/kernel/head.yml
index e5af966..8572e8c 100644
--- a/ci/lib/kernel/head.yml
+++ b/ci/lib/kernel/head.yml
@@ -16,9 +16,9 @@ build-head:qemu-amd64:
     KERNEL_VERSION: "head"
     CACHE_KERNEL: dovetail
 
-lava-test-head:qemu-amd64:
+lava-local-test-head:qemu-amd64:
   needs: [ "build-head:qemu-amd64" ]
-  extends: .lava-test:qemu-amd64
+  extends: .lava-local-test:qemu-amd64
   variables:
     KERNEL_VERSION: "head"
 
@@ -29,9 +29,9 @@ build-head:qemu-armhf:
     KERNEL_VERSION: "head"
     CACHE_KERNEL: dovetail
 
-lava-test-head:qemu-armhf:
+lava-local-test-head:qemu-armhf:
   needs: [ "build-head:qemu-armhf" ]
-  extends: .lava-test:qemu-armhf
+  extends: .lava-local-test:qemu-armhf
   variables:
     KERNEL_VERSION: "head"
 
@@ -42,9 +42,9 @@ build-head:qemu-arm64:
     KERNEL_VERSION: "head"
     CACHE_KERNEL: dovetail
 
-lava-test-head:qemu-arm64:
+lava-local-test-head:qemu-arm64:
   needs: [ "build-head:qemu-arm64" ]
-  extends: .lava-test:qemu-arm64
+  extends: .lava-local-test:qemu-arm64
   variables:
     KERNEL_VERSION: "head"
 
@@ -55,9 +55,9 @@ build-head:qemu-riscv64:
     KERNEL_VERSION: "head"
     CACHE_KERNEL: evl
 
-lava-test-head:qemu-riscv64:
+lava-local-test-head:qemu-riscv64:
   needs: [ "build-head:qemu-riscv64" ]
-  extends: .lava-test:qemu-riscv64
+  extends: .lava-local-test:qemu-riscv64
   variables:
     KERNEL_VERSION: "head"
 
diff --git a/tests/README.md b/tests/README.md
index 5ad52fe..5b599e2 100644
--- a/tests/README.md
+++ b/tests/README.md
@@ -22,6 +22,38 @@ After the [LAVA setup](#lava-setup), a test can be deployed with the `lavacli` t
 lavacli jobs run tests/jobs/xenomai-qemu-amd64.yml
 ```
 
+## Qemu tests on the CI runner
+
+The qemu targets (amd64, arm64, armhf, riscv64) are run without a LAVA server
+with `lava-run` inside the `lavacli` container (`ci/lava-ci`). The job
+`lava-local-test-<kernel>:qemu-<arch>` fails if the test fails, and publishes
+`report.xml` and the logs in `lava-out/`. Physical boards use the remote LAVA
+server.
+
+amd64 runs with `-enable-kvm` and needs `/dev/kvm` in the job: the runners with
+the tag `build` have to provide it, either on bare metal or with nested
+virtualization enabled. The other architectures are emulated without KVM and
+are much slower.
+
+As before, the tests run only if `LAVA_TESTS_ENABLED` is `true`; this applies
+to the qemu tests and to the boards.
+The container is built by running the pipeline
+with `ONLY_RUN=lavacli-container`.
+
+Locally (needs `/dev/kvm` for amd64), with the variables of the CI job set; the
+pipeline id and build identifier select the artifacts of an earlier pipeline. Add `:Z` to the volume on
+SELinux hosts:
+```
+podman run --rm --device /dev/kvm -v $PWD:/w -w /w \
+    -e CI_PIPELINE_ID=<id> -e BUILD_IDENTIFIER=<identifier> \
+    -e ISAR_IMAGE=demo-image \
+    -e ISAR_DISTRIBUTION=xenomai-demo -e TEST_RUNTIME_SECONDS=300 \
+    -e ADDITIONAL_TEST_TIMEOUT_MINUTES=25 \
+    -e TEST_COMMAND="xeno-test -k -l 'dohell -m /tmp 300' --vm" \
+    registry.gitlab.com/xenomai/xenomai-images/lavacli \
+    scripts/run-local-lava-tests.sh qemu-amd64
+```
+
 # Tests
 
 Currently, the following tests are executed on each target:
-- 
2.47.3

