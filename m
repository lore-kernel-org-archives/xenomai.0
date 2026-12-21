Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.69.17
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797866703;
	b=sHFTkatOMqGnMRG0bHWOp6u8gIP4jIdTe4Nwngkp8i6bYBQ/x+ITu9ucx6oOd8VcVHjJ
	 5OzURZ3yEoT5bunvs8tXOCa7m59IO3Kah8Tr5KDKTvVxnAvbIYAkOxbczFrv3+V6F+05G
	 GV1OJLGIy0f/2HQnXPfvbqeijZw3cz4s9VDPM9kixH4cwLzhX+tGpX1rSXrRuzg51yd2F
	 aN3apAiEu8EAWoTrY3Xq0Yiw9EwsRHrhl83RmXZ9bUkEanuXAF6/WMgo21tf1dyd7R35n
	 KdExtVvfy1EK1SvM9rQKd972G12jjANHbxzXlk6c4cx4sjJAL+RUgOcix3FmZDLuCNQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797866703;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:
	 Content-Transfer-Encoding:Content-Type:X-ClientProxiedBy:MIME-Version:
	 X-MS-TrafficTypeDiagnostic:X-MS-PublicTrafficType:client-request-id:
	 request-id:X-MS-Office365-Filtering-Correlation-Id:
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
	bh=sIR1bOYBtWoX/iFePPiv33VoDussNK+eI+puVdld3os=;
	b=Dpcr+Uwb6s1nNxxpevScA13cEGi/6bBJZv3wR1pVrclJ4eVxMF2UwITYCQ0zi1m86CqO
	 dg2TWYTt9pJiNTsG2DKjVtN/YCJZvN5v0mVx3VKe1yTiLaU+TncOHFsgklN7XpHT9UDEz
	 snC6TQ0V/gPBUzRQRTpoPjCyDVclMEkaT1eTphyLzOl/VDODEaxXXr9tTwuHutljvEGn5
	 B9rDGqHr4Bgcp5M0FdMnkf5OWdc7m9ys8avEKUQpLH8D8TjKrZP2akArUhNO2m3fdTgt3
	 OWFz/YtAEsPKgJxzQVqHAIpadcKlrSt+eDBppCHC7i9p0TOuKXyatIc9mY6NLsXNFIg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=siemens.com;
	spf=pass smtp.mailfrom=siemens.com;
	dkim=pass header.d=siemens.com header.i=@siemens.com header.a=rsa-sha256 header.s=selector2 header.b=HkdN1PQ1;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.69.17
Received: from AM0PR83CU005.outbound.protection.outlook.com (mail-westeuropeazon11010017.outbound.protection.outlook.com [52.101.69.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 65E55606A333
	for <xenomai@lists.linux.dev>; Mon, 21 Dec 2026 15:25:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 65E55606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=siemens.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=siemens.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=siemens.com header.i=@siemens.com header.a=rsa-sha256 header.s=selector2 header.b=HkdN1PQ1
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=B+n7dGy2Od2zgvHlbjtgkOowX616PbzCvgBdep0afHsb9OqpNhOMZYYalFZmtGkmorJug4or6DFyxlPH95uxDHApif0UrDN5Afy+o7UjcbfgFoU604uw3vlWoSuXlV3tzBs0aQIuDJCy4+PFRfY59z6xK6fugANl343r4TIzn31N320nnNSKMYSoiqR25VsU35RuApUNHsyCwg+3UcaxXP6JtZ9TPnFbqL/gPvtMUczBPLrI0CwdBExyMuFfjXjvdb+DzSmAHMddxhxD/XQMM2lPupnHgUrOU1o7SC3p47vKz2zrWjcNfe3JeyFMxFKS7kHClcXNme8rtdv4C4rzYQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=sIR1bOYBtWoX/iFePPiv33VoDussNK+eI+puVdld3os=;
 b=R928wuRtk1HJw8OGOPfCUukgBAWMLn63OaPqSqnbu/RnHRSTcBhdm5klJhuejJYVoq3P7AxV34ozWj3WMXHNackDM8nrNf+O5R884mBLXdT7QNbL26kghhrMiYanD7B+0wpL9j8xwYwFMyeEwMPNgyy3J8P6rMXR8pcIS7HuyrcATGPwicDsqEWEWWlneMav87d0SyZ8N/nw9IJFfUq6U772ChPP1weBbVFbavD1ommBmjRZkmqmkFnrv1Yah0fHJTtlT4cvXHMHLMqydFtx77dEtNecJxbkhE4H6y+zOcBM3AyyBTCejPaFO975kKYEYq6mxEh7G+zAqk9DVPrV0w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=siemens.com; dmarc=pass action=none header.from=siemens.com;
 dkim=pass header.d=siemens.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=siemens.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=sIR1bOYBtWoX/iFePPiv33VoDussNK+eI+puVdld3os=;
 b=HkdN1PQ1umEh//E3uaC408a34JwZJi7bLpGijcG3h9vXFr7c8c/SimDkiBRb65kVLfhTJIHlowdUunU2ik3i9tiSKX2EA5oAOg8v4xylxcLLNzFw5teBB4KG4W5/cx6D8+hD9o2oj8xr4HvrXRnAEM0CKWtarddjVDmoxWZ0H1T13iykz5cmfeVhKKz5mGnzRigw3lW/kxrTSNu7CXH7ArTNEQyKL8OvxCmOLm2eUtVEeKAoENucEwjM0aYknLEzEGyEsBC0ttGPiVYxGaHSRFgFzltuzgizlkJb3cu6epRWaIbg6R0+Gy2cWRhNieT6cV3uNg0qb9mYf2JFidvYcA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=siemens.com;
Received: from DB8PR10MB3178.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:10:113::12)
 by DB5PR10MB7796.EURPRD10.PROD.OUTLOOK.COM with HTTP via P2P; Mon, 21 Dec
 2026 15:24:59 +0000
Received: from DB8PR10MB3178.EURPRD10.PROD.OUTLOOK.COM
 ([fe80::ae26:d131:7cff:4001]) by DB8PR10MB3178.EURPRD10.PROD.OUTLOOK.COM
 ([fe80::ae26:d131:7cff:4001%2]) with mapi id 15.21.0731.011; Mon, 21 Dec 2026
 15:24:59 +0000
From: Quirin Gylstorff <quirin.gylstorff@siemens.com>
To: xenomai@lists.linux.dev
Cc: jan.kiszka@siemens.com
Subject: [PATCH v4 3/4] ci: run QEMU tests with lava-run on the runner
Date: Mon, 21 Dec 2026 16:24:50 +0100
Message-ID: <20261221152451.899315-4-quirin.gylstorff@siemens.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261221152451.899315-1-quirin.gylstorff@siemens.com>
References: <20261221152451.899315-1-quirin.gylstorff@siemens.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: FR4P281CA0085.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:cd::10) To DB8PR10MB3178.EURPRD10.PROD.OUTLOOK.COM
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
X-MS-TrafficTypeDiagnostic: DB8PR10MB3178:EE_|DB5PR10MB7796:EE_
X-MS-PublicTrafficType: Email
client-request-id: 5aec3d12-3cab-45df-91fb-be5f9f56a6d3
request-id: a78b2403-8ac3-4b05-6206-08df5f769314
X-MS-Office365-Filtering-Correlation-Id: a78b2403-8ac3-4b05-6206-08df5f769314
X-MS-Exchange-AtpMessageProperties: SA
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|1800799024|366016|23010399003|18002099003|22082099003|55112099003|261028144727099003|10067099003|261021123027099003|261021121427099003|261021130227099003|261026135527099003|261021135927099003|261026140227099003|261026130827099003|261026121527099003|261022105027099003|261009223027099003|261022115727099003|261022113327099003|261022075727099003|261021133027099003|261102123227099003|6133799003|56012099006|11063799006;
X-Microsoft-Antispam-Message-Info:
	3qEJxDAWh4m1VumAP7CpvOzFY9Pc8NnEhRC2JI9Nn4YioKNDZ6IR/AYqhokdi0pFXWryrGiEBT/QB95tIJ21G1FrBJoqJWsxCy3NnrsYhL/Ux9U/09HtBN0iDVh4F3LczBpGAHx+N9PgbR8ob+z5ltautDWhSuypKWWV4oVUKLzg/0QonK88b1Pzl9hy1xTisFZqFmJ14ADXR3SrYpqgc8/wINrmPeJXXK/iKYzAf3WBIqHRKXlQJ9DTG6kRb3TZP81bFV0JKQJuMIBVhNGgIlx6VMKGGzpiVsE09wOP8NL7hFB2FLh6t9H5CcYmeO8aV213qF3Y+GtJjnXXTK9U5VXzhUbsC2mw/dY1c3ho/mw2Jen5/3m+xJefNTbPCE48BMOXXa4ycd8VeAucsaTrKsJtcP7rlXrhsBZMLiBNOoU5WdsmPgLQab1TmAVkrHx0SL4piQtPduS2uNN0H7tiJhBouoPv2dgVDP5cFbvLOJC2S3tvPnGgH1kItMPEnv2Idw76GZG7+27GwHrs9jnNMKNa/BQv1Px41fiBW42P6B3VXuUcnyF7ZoZ2IUe7/yCPMHWXt/eVbyan+vDByksEc1s2tEw0hik//KehYXOlD/+9OMofwP5zOzekyW4qQyFS
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(376014)(1800799024)(366016)(23010399003)(18002099003)(22082099003)(55112099003)(261028144727099003)(10067099003)(261021123027099003)(261021121427099003)(261021130227099003)(261026135527099003)(261021135927099003)(261026140227099003)(261026130827099003)(261026121527099003)(261022105027099003)(261009223027099003)(261022115727099003)(261022113327099003)(261022075727099003)(261021133027099003)(261102123227099003)(6133799003)(56012099006)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?2yMV7ThA+uK6BBFcPkAKI3gMoiJwJQNfchKCQExHm1UJbbEWfcLgmcFU8d3u?=
 =?us-ascii?Q?wv5MbeK9O+UwrBp2g5ULLqyHPCUxThvL9uf8lj4qs41BWOt4UApf0YmBW6U8?=
 =?us-ascii?Q?jQs1vrOh8G5AgovAKkOROfaO25qLruV3mBNuq/jmAeMYX9HTMz9Gy/9qalk6?=
 =?us-ascii?Q?Ky2k2jO0SugiqVQmEYEFtrGzV9fEtxrA6yNjl9cshbwYCVMQXP9sIx9X4NHj?=
 =?us-ascii?Q?CxBhKV0TONgCbmSaZNsb5Z6LhmiIerrfS02fk4Ai0/qMW88V8soJefpr58UN?=
 =?us-ascii?Q?qd6j9EkvqZ8cSDsfAPi44Iw1xwiPmscqJ1fvuTiJGWPvKSnNdqg4qoxrLllC?=
 =?us-ascii?Q?kEXF4AT6OeoBEzkI3lTgrq5MJEUaXf6juJ4qiJWACf7KZZVucBj3rA5ipXpU?=
 =?us-ascii?Q?zYhpQC51vX42dosbBbVcRSevprnCrk5o1HHPlCDZaFCl5HjVO6IEMKXpf3kC?=
 =?us-ascii?Q?TR/n910+ZcRYM+/vSqbT1GWsbmGEOD1g6rqre1sKBztBi7+qpK2DIKbt1iCf?=
 =?us-ascii?Q?0k0Z6YPWwg1vrUgHskVNlCeXGAL4CE1LJaKe86sIjkYVD+IpSXo/iwxZc3rk?=
 =?us-ascii?Q?DTt205eYvvTeppqn5MBBiqbf5bNikLdLgsP1vb3qSVhdPnnIzp2myJI0wduC?=
 =?us-ascii?Q?o52FQiA+r7efovIGO1LKbiupZdA/BQm/3AMR6UzxDlTgq7WESrEePuEEP1OR?=
 =?us-ascii?Q?RSepmXF7nBPBE0PJZGrzrFCNnU/8S+9K6vaSjhgan4ko2oFu5xrA6iuZIZ9I?=
 =?us-ascii?Q?sNr7OmVkCEG1r4GnKrOmZ7g0vUas8paDGdH/ycvRRN6X+2nXz8+0QivG7lcz?=
 =?us-ascii?Q?AnkniQlDOTe6KhxktgLrfEn22Pw6+Rj3TFdFITfW2/xJM7X2Wzx4JTgUEBYo?=
 =?us-ascii?Q?aVluOG1ci0ieshvzPESsjROmZq4Frw38CKTpKWuCyrT7e/5wuOSlFVFGdYEr?=
 =?us-ascii?Q?il7Q9Pv0p7/30fpbJOHklPCVZL86YI5SZCkfC9Zg3TGVbOpkAo4N8w+2gZGO?=
 =?us-ascii?Q?fQbeGY1oDgDH21kySo6iKAn7ONbJvQgjPLuvue6XvjULLxogDGTKB+sR7pq9?=
 =?us-ascii?Q?BVaI9VdwZYVsoUHWpqaWssPK7bXI/ZpNGG2F5Q+12wmlSl9s3n9qWRZ+EvaG?=
 =?us-ascii?Q?AU3tYdSZz7XlXApSd4GOk+MrRh4zOzX8owlEgPDxs4uIjz7hLP7WIQHVzmpx?=
 =?us-ascii?Q?IfLVeLmX+A0E0k5AunyEWoRznDlCsmVMtn/BRVMpoCRWq7Pfw61UwxReX9c9?=
 =?us-ascii?Q?KswLhi20TggHhqvQvaqkedjSikumgRPvx7ZemR5BU6pliqKjTW1HaRGeF57d?=
 =?us-ascii?Q?k+/tYB0ZImPEHVIjTyroA1Zrl3N/vb0uQ40tdlSc7cFlxYLVyopGyVv3COR6?=
 =?us-ascii?Q?2DitCHgdM5opLcpq8GHwKYclfrh/kO4Hobpainkq3HCuj+JY3onVmulxb/cV?=
 =?us-ascii?Q?xZsC8Oq7N6vBXnkjusi6/y2BqLfYBlTs195JkSRL/HXxfsuXcMw4iKgBEqJM?=
 =?us-ascii?Q?atgwyou1hPyxiPN9hpG0VqWz5+fusiNTDgjFH1dGjb92p2uPVxiyruM5mTYz?=
 =?us-ascii?Q?uCnjBREaemOkc0nu8v7WggZjwVClk36lnQkii83k2gpWKn/0A9+OdsfnQUq3?=
 =?us-ascii?Q?n7NfgevpooOBE3AKt4WqaWOayIYSIzxXu/pPGHo/QyyrN5Ekxny1w7PwihsV?=
 =?us-ascii?Q?l6IOlABF3UqWKOWXXV+DbA+MtyedEltVjbtnKefgXa+VjYbA0gBU8LOFrYo9?=
 =?us-ascii?Q?4Embk13REzTAodHRwGWNA4QPGhUl9mw=3D?=
X-OriginatorOrg: siemens.com
X-MS-Exchange-CrossTenant-Network-Message-Id: a78b2403-8ac3-4b05-6206-08df5f769314
X-MS-Exchange-CrossTenant-AuthSource: DB8PR10MB3178.EURPRD10.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 21 Dec 2026 15:24:58.9629
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 38ae3bcd-9579-4fd4-adda-b42e1495d55a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: lhiRMqYbDBqkjqeNvcER/1bu0t2NQ+cO0wCI806x9Wxjn85bHrmkrfsLb3znqNEE4+yYplKCir12GMFkMQOwEN3lb5crbCInoXkWz92EemM=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DB5PR10MB7796

The QEMU jobs are unstable on the shared LAVA workers and wait long for
the two QEMU instances in the lab. Run them on the CI runner instead;
boards still use the remote LAVA server.

The amd64 test runs with -enable-kvm and needs /dev/kvm in the job.

Signed-off-by: Quirin Gylstorff <quirin.gylstorff@siemens.com>
---
 ci/lib/gitlab-ci-base.yml | 22 +++++++++++++++++++-
 tests/README.md           | 42 ++++++++++++++++++++++++++++++++++-----
 2 files changed, 58 insertions(+), 6 deletions(-)

diff --git a/ci/lib/gitlab-ci-base.yml b/ci/lib/gitlab-ci-base.yml
index 10defff..89114a2 100644
--- a/ci/lib/gitlab-ci-base.yml
+++ b/ci/lib/gitlab-ci-base.yml
@@ -131,7 +131,27 @@ default:
   - if: '$ALL_QEMU_JOBS == "true"'
 
 .test-qemu:
-  extends: .test
+  stage: test
+  image: $CONTAINER_REGISTRY/xenomai/xenomai-images/lava-ci
+  tags:
+    - build
+  timeout: 2h
+  before_script:
+    - |
+      echo "--- KVM"
+      ls -l /dev/kvm || true
+      grep -m1 -ow hypervisor /proc/cpuinfo || true
+      # jobs that request -enable-kvm fail in lava-qemu-ci-run if /dev/kvm is missing
+  script:
+    - scripts/run-qemu-lava-tests.sh ${TARGET}
+  artifacts:
+    when: always
+    reports:
+      junit:
+        - report.xml
+    paths:
+      - lava-out/
+    expire_in: 1 week
   variables:
     ADDITIONAL_XENO_TEST_ARGS: "--vm"
     ADDITIONAL_TEST_TIMEOUT_MINUTES: 25
diff --git a/tests/README.md b/tests/README.md
index 2a1c941..e235e2d 100644
--- a/tests/README.md
+++ b/tests/README.md
@@ -22,6 +22,38 @@ After the [LAVA setup](#lava-setup), a test can be deployed with the `lavacli` t
 lavacli jobs run tests/jobs/xenomai-qemu-amd64.yml
 ```
 
+## Qemu tests on the CI runner
+
+The qemu targets (amd64, arm64, armhf, riscv64) are run without a LAVA server
+with `lava-run` inside the `lava-ci` container (`ci/lava-ci`). The job
+`lava-test-<kernel>:qemu-<arch>` fails if the test fails, and publishes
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
+with `ONLY_RUN=lava-ci-container`.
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
+    registry.gitlab.com/xenomai/xenomai-images/lava-ci \
+    scripts/run-qemu-lava-tests.sh qemu-amd64
+```
+
 # Tests
 
 Currently, the following tests are executed on each target:
@@ -62,7 +94,7 @@ A test is deployed in the following steps:
 job execution on the LAVA Dispatcher.
 
 The LAVA master selects the LAVA Dispatcher to execute the given job on a
-target. QEMU targets are executed directly on the LAVA Dispatcher. For non-virtual
+target. QEMU targets run on the CI runner, see [above](#qemu-tests-on-the-ci-runner). For non-virtual
 targets, the payload (kernel, rootfs,...) is deployed via TFTP to the selected
 hardware.
 
@@ -109,7 +141,7 @@ The following variables are used and set by the CI system:
   - `LAVA_MASTER_TOKEN`: Token to connect with the LAVA master.
   - `LAVA_ARTIFACTS_URL`: Optional variable where to get the artifacts for testing.
   - `LAVA_MASTER_URL`: URL to the LAVA Master.
-  - `CONTAINER_REGISTRY`: Container registry server to pull `lavacli` base image from. Uses `registry.gitlab.com` if unset.
+  - `CONTAINER_REGISTRY`: Container registry server to pull `lava-ci` base image from. Uses `registry.gitlab.com` if unset.
   - `WAIT_FOR_DEVICE_TIMEOUT`: Timeout for device health check. Default is 10 minutes.
 
 - Image deployment settings:
@@ -124,9 +156,9 @@ The following variables are used and set by the CI system:
   - `SSTATE_DEBUG`: Optional, set to `1` to print statistics of the remote sstate cache before and after each build.
   - `SSTATE_MAX_AGE`: Default is `14d`. Age after which the `sstate-clean` pipeline removes remote sstate entries. Schedule it, e.g. nightly, with `ONLY_RUN=sstate-clean`.
 
-- Scheduled lavacli container build (not needed if using official container):
-  - `CONTAINER_DEPLOY_TOKEN_USER`: Username of deploy token for uploading `lavacli` container to `CONTAINER_REGISTRY`.
-  - `CONTAINER_DEPLOY_TOKEN_PWD`: Password of deploy token for uploading `lavacli` container to `CONTAINER_REGISTRY`.
+- Scheduled lava-ci container build (not needed if using official container):
+  - `CONTAINER_DEPLOY_TOKEN_USER`: Username of deploy token for uploading `lava-ci` container to `CONTAINER_REGISTRY`.
+  - `CONTAINER_DEPLOY_TOKEN_PWD`: Password of deploy token for uploading `lava-ci` container to `CONTAINER_REGISTRY`.
 
 ## LAVA Template Variables
 
-- 
2.56.1

