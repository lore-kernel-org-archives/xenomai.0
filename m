Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.66.12
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796300656;
	b=2cD7XZsGH1Ddx1VDjlsreDZ6fyVV6w//5h522mKrZJT1gMG/QqLA7GvxIMGr2neX4phY
	 YdpJAEwApIckfCjuovNFk1d8MvdbH6i3rG571CdmPcyeNFUlOgXWvGfCI8TJPWsZXC1b0
	 ZsDmoMsxpFxlJSEp3oi6/qpRGIRH/DTuo2+nYbwQqvi/bt0J7+YbhzemTKUyZWAP/OQ65
	 ghBwwg5Y1VKXzfDYbGvFGNleeN0oYduuXk7f5M5fyZJ/vADz+ztRgWmemjx/oQrdLK3kW
	 WhlBfC4zhiyRgjVlNj5gKuA00RhmJyQ4dNCjIBBFhMrVSyP7PuARzfMRTFh24nqJocA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796300656;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:Content-Transfer-Encoding:Content-Type:
	 X-ClientProxiedBy:MIME-Version:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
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
	bh=iXP4K1TzRVOMdWYuaqj5ghLyGINV1ciHYfYfyxZo+iA=;
	b=MadNPupThI2ZukS/Rok/PaeXvtf6w6zIQspK0pSlgbtBnZkUtI+AZ0VLQnb4/JibpmRf
	 Hsq80lfsinSRQ7IGvmQJq0EXBx0boVizh+C/K7XmBEBb+6KQmr6kEZwkJU3MQSjSBxzTy
	 TI+JbL5dVHfgJ6jHp7KFog+E2CJkPBVZAriV/akwID9ja4jBNUaxvakHQF22pmxM3d8XX
	 YY5XUN8Ih0O+kXJHpb635NzQ2hclH1cIKfvKB6bmbCEn17rZ8bFUgiyYmNo1ZDQt0fuU4
	 QLiHKVjxxG8XXzdB5T9Dki0DKCAoMdh5t7oKomo20GWEepZMTxgX9m0i8UELmv8Kmjg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=siemens.com;
	spf=pass smtp.mailfrom=siemens.com;
	dkim=pass header.d=siemens.com header.i=@siemens.com header.a=rsa-sha256 header.s=selector2 header.b=qTNK2KOg;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.66.12
Received: from DUZPR83CU001.outbound.protection.outlook.com (mail-northeuropeazon11012012.outbound.protection.outlook.com [52.101.66.12])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 73AF2606A68A
	for <xenomai@lists.linux.dev>; Thu,  3 Dec 2026 12:24:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 73AF2606A68A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=siemens.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=siemens.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=siemens.com header.i=@siemens.com header.a=rsa-sha256 header.s=selector2 header.b=qTNK2KOg
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=T7CzTR3MbZ1WnYxIs4mqoBZOiquRGVL89HFV/xUEKnJ8UYsYNatCGpb9o39f9eNXCdzAaTA98bBBSSj6Jc7n+NZQcsf9LZpDqWGSBTc5uIJoDyAk8JZnFkPkjk1JN930SZA96DJ8cFNBXiSVR3gKRWEBilPT12gF78JdwwpGt8vSZ1ER5IkAXEZkvHREikkbPuaklKnkf4y8AIZrYeAWKsdxSNpmvZVKT5fDzPqJBHSP11o5sv7pevT6rc5H98shcynncZFYgDHOBXeZZoQevzxNb4IYF1EQehkoXg9WSbvtt1nQYXhyoLf0M9tDN1kzYBcBi/QuljrzTP6iyKStxQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=iXP4K1TzRVOMdWYuaqj5ghLyGINV1ciHYfYfyxZo+iA=;
 b=jrXaQwLHKBvst8R3p3VVfe6xug/w+AxHrYvFKLdkLypJixpsy9Ib5bogV2wnrXV6vrYZ4EBJUFJz0hk6KQZMmXgTA0GR5CfFjWJY5VqX4Uvt52A5n1sGfqaIgZs+nBf2hssunEPXsEYLJPEK4gT7SnsoUgKpCVFc9KyMkzaVwme6mQXHnikcigL9WfE+WR0Hn7ZbmEywERgo/I7qO+h9dd9CzacTYYqFVL4Bl0zM1tsihwSVTPKV6qlzwTx8ojs/7KNGXE0rRidS5HD5VMB4tkBR1dmQKtg5bDHUQBPAskYrLcIrG8etB38AbQRNTEWPOXsZLUxgcocLwhbZPlIx1g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=siemens.com; dmarc=pass action=none header.from=siemens.com;
 dkim=pass header.d=siemens.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=siemens.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=iXP4K1TzRVOMdWYuaqj5ghLyGINV1ciHYfYfyxZo+iA=;
 b=qTNK2KOgCW+n6dz5zNRn/+RMJ5QgvoDr40pgZ1yBKXxb57CgjJ2R+uYPgGiiUDXgC/Aol51ludvchQjfyaB8sHQ80wtC2Id+wMig1ksWLIKtcfQMG+PMhSog1aMUFiil+lqoqdjc7y3gw/93M8W0umL2T3K8iro3L/MlxqvCiOENSzhJBUI3l6JXPLjg4yMg0UM/+eWR0XUJ8OVjaeGzG1MTRC01kG9W/MLwSQtA12LTeJ95sFEuc36nM8bHX3UFVqwtusrdbBfaeSgBEEfwyl993O10SAvUaQz3BKEbz+Iey2rmhhqEO9bDHzjD/oImRno/AK7s79sYVZ96p09k5g==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=siemens.com;
Received: from DB8PR10MB3178.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:10:113::12)
 by PA1PR10MB9122.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:102:440::9) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Thu, 3 Dec
 2026 12:24:02 +0000
Received: from DB8PR10MB3178.EURPRD10.PROD.OUTLOOK.COM
 ([fe80::ae26:d131:7cff:4001]) by DB8PR10MB3178.EURPRD10.PROD.OUTLOOK.COM
 ([fe80::ae26:d131:7cff:4001%3]) with mapi id 15.21.0688.009; Thu, 3 Dec 2026
 12:24:02 +0000
From: Quirin Gylstorff <quirin.gylstorff@siemens.com>
To: xenomai@lists.linux.dev
Cc: jan.kiszka@siemens.com
Subject: [xenomai-images][RFC v2 0/3] Run QEMU tests with LAVA on the GitLab runner
Date: Thu,  3 Dec 2026 13:23:52 +0100
Message-ID: <20261203122355.788811-1-quirin.gylstorff@siemens.com>
X-Mailer: git-send-email 2.56.0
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
X-MS-Office365-Filtering-Correlation-Id: 1c656a81-b72e-4953-f303-08df51385064
X-MS-Exchange-AtpMessageProperties: SA
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|366016|1800799024|23010399003|11063799006|261009223027099003|18002099003|3023799007|55112099003|56012099006|260925022911599003|260925021911599003|260925021311599003|10067099003|261102123227099003|261021123027099003|261026121527099003|261021130227099003|261021121427099003|261022105027099003|261022113327099003|261028144727099003|261021135927099003|261022115727099003|261026130827099003|261021133027099003|261026135527099003|261022075727099003|261026140227099003;
X-Microsoft-Antispam-Message-Info:
	2TzJ5zY+Jekw0ydinR8VXyB6G9wwZ54f28xvhoAFYizoFcOM6YoqhQY+ZZhHItt8xhjqJAq5fHudThm9X7jrDvJ1012O4oxIUSSgxZMcEHATi75ymbwqULycO+4uU3IDybuJb8/0E6AES/rZRcd8CejTSTZtqe1WS8SkWBygkygTt7baDG+9Q1Nj6l9OVpYkHjx+AS8Ck/h02egE0u6ZPpd7TkzWM7MJMcdm3DnLE6eP+0dtl/EnVD58//AwyYJ6a2fwiB8YbrJMKxpegozp9PtsqE8XTH9seR2TaSl69nQ45A4gslAQMU2tCp7WqlJaiPxSPsxsbMzOciRxfrFFdzUfCc+BU1Nd+r1bs87zkSC3W3o1/jXxU/wQSmDSwSsB8FYjhKaLc6/i4reKbxqDXng+k/v7155+gy4lSuLXKNIjf9XbNOXjQy56WT5TddFmYlF6KDMpEDgAgIv1VEcnG2+05GP9yk7fmlew6/cKmKvG8NYf7Gxd3ksdyYqkgqoDvuVyQO+lIxgnWmbLmi34Lh2LiX0WrKyYtXqlwoMVsB+4KTOQ3jQjtpBRf909FAClk5PAxHyn2tdzZBimoGaVd+f7OmxNuQ2h0msnAZD4ez3VaP6/Oti2nXywxcpZ+yZWai4Z/m4Byeurvy48lQbBk45A2BWkIkC7oGDmDZuLw8I=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DB8PR10MB3178.EURPRD10.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(376014)(366016)(1800799024)(23010399003)(11063799006)(261009223027099003)(18002099003)(3023799007)(55112099003)(56012099006)(260925022911599003)(260925021911599003)(260925021311599003)(10067099003)(261102123227099003)(261021123027099003)(261026121527099003)(261021130227099003)(261021121427099003)(261022105027099003)(261022113327099003)(261028144727099003)(261021135927099003)(261022115727099003)(261026130827099003)(261021133027099003)(261026135527099003)(261022075727099003)(261026140227099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?UVtJ7DGSnihYKMEZM9PT5nMn5JriG7CZNiV54YdIgQJUPtRszYxJX9KKw+6y?=
 =?us-ascii?Q?+O9XNPXf9Zrp6G0H2zAoz2RpG8O9rw22av/P9gRrB/J7JxifOJyTiKc9yJxy?=
 =?us-ascii?Q?bR1gtx1mXdraOB+x5tbmJtbYbituP0oSTAZ29uTuABBgzD1A7eu7AzjyXThU?=
 =?us-ascii?Q?FEDNXsXsLA0CX1hGf8qz+C45IjvAL29hOIl8iFbV2KPy2wNgvKdEbIX4Hrba?=
 =?us-ascii?Q?U62TJT0ITMAud4s2rpIFR4IGD5Q1hskv/uGV5e2QWqcyYaMI39lLdsit/HTp?=
 =?us-ascii?Q?KZ654kUo1LQzF1gOIz83/z3WH4K7ttNk3p8SooGB6FM+YIbojMC+T+cWN2Nt?=
 =?us-ascii?Q?SVe6Jy870DumaKddLlmRWCiH/2Mdhyl5Z4F8TPyxW+fy4zT2f+phqP90tVlE?=
 =?us-ascii?Q?/4FjGI4yrB+GcD4Wm6X7WF8XUAtu7gjqvu3bWNFuEWYD3vQIDxcTVt8Bod2E?=
 =?us-ascii?Q?cRDhUzN4m2yvKv6VWf6IX7JpH+1RcBBwZxunYe0zw9Ui/6VBsZ9JkQx7Hk4E?=
 =?us-ascii?Q?hPBqgdwyyddWkfnH4vo1Zz5uXLlF9dT3HnxCrJL+c+NoY+rgLnhTIt3G3G6f?=
 =?us-ascii?Q?lv4b2wTKopBB+/ZFJXuIOUOzHBMF5SP5s+oMVvd7/8wHbGncJjZfJp/+Mk7x?=
 =?us-ascii?Q?Mv6wYR7oJ/7kjvrSsR0YNDG1zD4bh5T2k5DUVp8ez/jeE0Mm/6YPutga/X03?=
 =?us-ascii?Q?tPVr8Xe3QKLpssD01XqEhqfGP4SkcpJJhBIH6p18mRkVWFDoZWTlHfzRfNDS?=
 =?us-ascii?Q?c9VVIiZum4HtgQRDp6zmp7qZ6nbjij+AszSB3rZI4g5WyMnGCgTQW9oh+z5x?=
 =?us-ascii?Q?+woViYogWsAMRT+u6jT7a5URu4JJV9a3M4tA6N5rDNTDXdCmS7goTP4N6FUN?=
 =?us-ascii?Q?pb6sfjHy4Btd/Gu4h1Z0Yv3igQ4TSLD6rFzzzl0VYEpIPTGucqOeuC/7pd9d?=
 =?us-ascii?Q?xT7mBlb43YbaCyWwVI5SiarHk+mX3HKLCvlenkz3IoGKldXc0yNexmjpi70g?=
 =?us-ascii?Q?TzfS4ysrST1bnbcvH8pE2ErE+RiuWpjn908lQ66TiwShurPw65mcops3AvOi?=
 =?us-ascii?Q?oQMMay+aVGOgbM9HCvpbA8flCE81R4xuH9X+cjm9CvtVEIvz8vYROn0f0whh?=
 =?us-ascii?Q?JfkCICL499QlUlndDLEMQ5O49Xz9vNGeIgTgwbuxXrHh8UX4Jo3bB4r7fiyD?=
 =?us-ascii?Q?9/HnpyqbWPG9qdVedI9J16gltWoD74kT9DQkaJi2BNLK6WRYYhXr26RzrEMU?=
 =?us-ascii?Q?p5AlI1oOTDEWu/gCsy3D3eM484FjRIB9yLcZgAtTfM8B6pk8zKaDknwHTO82?=
 =?us-ascii?Q?xWaGomwPWt3pNtFynVP0Y1YTUnEPrKcmYQg0xyFF5vyN8jwQnvtIM2gPd7aJ?=
 =?us-ascii?Q?8wSIbQxDEJ60uQAn3raG3bRC+5TSYc+ceWyzy7+CDJNGA2GTQ7yyGOUMLzhM?=
 =?us-ascii?Q?u9BC8zZ7hF3ibAxl5WDuLLwz/2TJUJYdeW1qg623TcAjbajgvuvV/ldqjsui?=
 =?us-ascii?Q?vvsM/Byobp/Xpw5i6MdaK3sp2A4Zvnx5Lr+OCIdjnFh71Z9xO0K42C8AZ8r4?=
 =?us-ascii?Q?EpFAebkR/xxerFZcqPXE9CmjSGEQvgpehp8f+ApzfKeS0ritKHwH5ag/QUUG?=
 =?us-ascii?Q?BwFQr++/rtJ4dW2EsvWfQ4Lm6/r4uR9LqkaWAckc0iUFLoTtum2zMxNfoyZs?=
 =?us-ascii?Q?EjlZzqHWGJuN/bnGZ7EYYBfsfEAvfZd6TKY63wqpi+X3eoz9zHvDUmDB8ask?=
 =?us-ascii?Q?89+8F2CW4COVT1vtflzWP4q1YhplVNA=3D?=
X-OriginatorOrg: siemens.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 1c656a81-b72e-4953-f303-08df51385064
X-MS-Exchange-CrossTenant-AuthSource: DB8PR10MB3178.EURPRD10.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 03 Dec 2026 12:24:02.2341
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 38ae3bcd-9579-4fd4-adda-b42e1495d55a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: JdshnZyz0l6W274rvaFfyI677EGCkgBN7fi7O0lGa0MN7Pj1wToYrj80EqK/lEp6qH6ZaGDkPTLHvsNHeLkOWs4Xmpko+MyPTT3Qi7bIkwk=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PA1PR10MB9122

The main reason for running the QEMU tests on the CI runner is the
instability of the QEMU jobs on the shared LAVA workers. It also reduces
the time waiting for the workers, as currently only two QEMU instances
are available and the workers have limited hardware resources and are
often busy with other jobs.

The QEMU tests are run with lava-run in the lavacli container on the
CI runner, without LAVA server and worker. The boards still use the
remote LAVA server.

Changes in v2:
 - Extend the existing lavacli container instead of adding a second
   lava-ci container, so only one container needs to be maintained and
   built. ci/Dockerfile.lavacli is removed.
 - Drop DEPLOY_URL_OVERRIDE, as suggested by Jan. The optional needs
   of the test jobs, which only existed for it, are dropped as well.
 - Fix typos in the commit messages.

For preliminary results of the patchset see [1].

[1]: https://gitlab.com/Xenomai/xenomai-images/-/pipelines/3147232862

Quirin Gylstorff (3):
  ci: extend lavacli container to run LAVA QEMU jobs on the runner
  scripts: add run-local-lava-tests.sh
  ci: run QEMU tests with lava-run on the runner

 .gitlab-ci.yml                  |  8 +++-
 ci/Dockerfile.lavacli           | 17 -------
 ci/lava-ci/Dockerfile           | 49 +++++++++++++++++++
 ci/lava-ci/junit.py             | 75 +++++++++++++++++++++++++++++
 ci/lava-ci/lava-ci-run          | 83 +++++++++++++++++++++++++++++++++
 ci/lava-ci/render-device.py     | 45 ++++++++++++++++++
 ci/lib/gitlab-ci-base.yml       | 82 ++++++++++++++++++++------------
 ci/lib/kernel/4_19.yml          | 12 ++---
 ci/lib/kernel/5_10.yml          | 12 ++---
 ci/lib/kernel/5_15.yml          | 12 ++---
 ci/lib/kernel/6_1.yml           | 12 ++---
 ci/lib/kernel/6_12.yml          | 12 ++---
 ci/lib/kernel/6_18.yml          | 12 ++---
 ci/lib/kernel/head.yml          | 16 +++----
 scripts/run-local-lava-tests.sh | 52 +++++++++++++++++++++
 tests/README.md                 | 32 +++++++++++++
 16 files changed, 440 insertions(+), 91 deletions(-)
 delete mode 100644 ci/Dockerfile.lavacli
 create mode 100644 ci/lava-ci/Dockerfile
 create mode 100755 ci/lava-ci/junit.py
 create mode 100755 ci/lava-ci/lava-ci-run
 create mode 100755 ci/lava-ci/render-device.py
 create mode 100755 scripts/run-local-lava-tests.sh

-- 
2.47.3

