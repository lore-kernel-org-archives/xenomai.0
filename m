Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.130.38
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796387676;
	b=zxXOjBS4LL0vr/Ldn1mhZgFatBSn22DDGg/KNbIiUqjuFGWL3fCZYQoys1fFqqdeHwBY
	 z8oKVZMmELIuM3LEBsQOqb475NrWD57JatYX0QqzxXBsh2KxaIqKUeHcyVJLTZ11i9wkI
	 x7iJYCqGdwIwI9r19YCRAxSFar4rPdjjNIF8d5veweEqiKC34GH5EvZc03xjXhsu4hIh+
	 +THkyozq4tIyK4fcRJeOQ8UaImh9kcHSsI8I0j3ah9ZqLS+t8sLyyI4jZhmjBYlCiJA2G
	 rGkE9QlDUNjgl0NO0BSlWz9nlhZGsXupiB4+TH5lpg1Y/uVgCig/fpZFn+1ScJk39Ug==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796387676;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:Content-Transfer-Encoding:Content-Type:
	 X-ClientProxiedBy:MIME-Version:X-MS-TrafficTypeDiagnostic:
	 X-MS-PublicTrafficType:client-request-id:request-id:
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
	bh=e1zSeKbeOyRW5PPtDZJbV5d4hQ3hjpxBZfXV13KrQO0=;
	b=X1GAD+RKuE0d/YCPB3j9syy5i+5SJT17gLl3YYF94R3elDNzgA4hqIBjJi+z6VYXzA+L
	 Ej1WzYytM0fFftQ8YXf6tPTSJZvkxugFGR7MD7SwmZwp4x1Xb2HIoDlUokEFPKohMO3vq
	 fEAG0mQJNZ1v6Nx41uITxwwuNLOBAywahByBIbO4eNmk6CvMEaTAmLgpvfmWGqHbPzkLB
	 IqpmY05JTvS6ukUzEfoHlsOdzH/0NTADFL18YZVonhfhcewReZAc70mgEq/c7M5CBeiOG
	 8wVL1R2sn1JyibBTVodE7hYjpSP2veqiz6oPhmvGgsoRJshzeYDoAXb90WGyZuJEQTg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=siemens.com;
	spf=pass smtp.mailfrom=siemens.com;
	dkim=pass header.d=siemens.com header.i=@siemens.com header.a=rsa-sha256 header.s=selector2 header.b=Wuz3L3LV;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.130.38
Received: from MRWPR03CU001.outbound.protection.outlook.com (mail-francesouthazon11011038.outbound.protection.outlook.com [40.107.130.38])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D3E66606A322
	for <xenomai@lists.linux.dev>; Fri,  4 Dec 2026 12:34:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D3E66606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=siemens.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=siemens.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=siemens.com header.i=@siemens.com header.a=rsa-sha256 header.s=selector2 header.b=Wuz3L3LV
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=J0SuPAq7YTtFHkJkembHJ3f9rjwuyMVHlz86YkuBjAU/7FjQ1pztlPwnzB9uwpcNUXa8FciE0ccyiEmcAlhijVEplC0c8r25CBL0o3ppAKlyhjrKKPpOJe7pk19s5hg9+0m6tWMVGnY3fSWH9Cv+z0HosK+/PwrkPl8KoyAyztlU7y3VK+4QEnkvW0BJoSNvOFtS0OOKJpDtUtlR2R/eGhjn8im4IiirByrGZnMhpaHv/L8GZUR6iK6d4sRa35TbFgsMojrWHwaOPq0NTPzSX0thrRBR0Rc4ynTLtTMYe5/AU6isFWlCrP5gdbNFsZNEVg5yJGqYOJ/4GKsZ86LiyQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=e1zSeKbeOyRW5PPtDZJbV5d4hQ3hjpxBZfXV13KrQO0=;
 b=Q91lpGLYRr+BO5fXT4YLd6lPB0XRd+etFbUdJXOoNHVblF4ZokPJI4xSgs8g60NI52hDEEHSBwQ8jy1ncLXgLzbhk6wauuh/TxK5iMxrxztX3CLqFr3sO2+tRItUet+suNozCUwT9tGLrRiT/TxrYfZJxqr6j/MPiTv64KWr1iKFX/CAWGxmJy/AfliZ6a6Ao/U+ZitBdXJLz3VdKgQsoTlNtAhQwMvpsT+NjnS5Z5N1EmsKLagtEnOs1SQErji/8muJEtsDgMxfBw1P7IdQ2X/sEX+IIx9ecsuWFz2bJsvdcPUc7TsjKWa4oXTBvlAItVL6TwcbKkWYTabldFPkKQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=siemens.com; dmarc=pass action=none header.from=siemens.com;
 dkim=pass header.d=siemens.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=siemens.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=e1zSeKbeOyRW5PPtDZJbV5d4hQ3hjpxBZfXV13KrQO0=;
 b=Wuz3L3LVbJPuQqpBF1t24J7kCMWN4yUOXNtDXaGhSDgrOKGesXrGtdQevpB0pgSkQoRi1FWL6Lu7uIXtvPsLMWAtXZ/FPsuVY40BW4IHkfGzDwNvhEiniN2sJdF3H1qe/w6EqGYIBG7qz46CgRuwc9bDagScNuRmceU7ysO3ZrKBG+e6jxGL/M3y4CCAMZs8g6GsyVIosyRrTvEHCFWLc5kBiCQmitvm3m1kyEsZ84yo0HYKFu2G9k9mTNUlNBLBP+5Utn8l7WugKJr3hN20Ourp1ZaxRXRdKSdO2DpxFG4XxqyZ+OrfxZqyA8CWNXAKPc4zN7DDNPLOjvkI9tiqFQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=siemens.com;
Received: from DB8PR10MB3178.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:10:113::12)
 by DU2PR10MB7645.EURPRD10.PROD.OUTLOOK.COM with HTTP via P2P; Fri, 4 Dec 2026
 12:34:31 +0000
Received: from DB8PR10MB3178.EURPRD10.PROD.OUTLOOK.COM
 ([fe80::ae26:d131:7cff:4001]) by DB8PR10MB3178.EURPRD10.PROD.OUTLOOK.COM
 ([fe80::ae26:d131:7cff:4001%3]) with mapi id 15.21.0688.009; Fri, 4 Dec 2026
 12:34:31 +0000
From: Quirin Gylstorff <quirin.gylstorff@siemens.com>
To: xenomai@lists.linux.dev
Cc: jan.kiszka@siemens.com
Subject: [xenomai-images][PATCH v3 0/3] Run QEMU tests with LAVA on the GitLab runner
Date: Fri,  4 Dec 2026 13:34:21 +0100
Message-ID: <20261204123424.78279-1-quirin.gylstorff@siemens.com>
X-Mailer: git-send-email 2.56.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: FR4P281CA0441.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:c6::10) To DB8PR10MB3178.EURPRD10.PROD.OUTLOOK.COM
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
X-MS-TrafficTypeDiagnostic: DB8PR10MB3178:EE_|DU2PR10MB7645:EE_
X-MS-PublicTrafficType: Email
client-request-id: 0dcead35-468e-490b-8247-7f0467328589
request-id: 19c68e8f-37d6-444c-1834-08df5202f1ed
X-MS-Office365-Filtering-Correlation-Id: 19c68e8f-37d6-444c-1834-08df5202f1ed
X-MS-Exchange-AtpMessageProperties: SA
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|366016|23010399003|376014|18002099003|3023799007|55112099003|261022113327099003|261022115727099003|11063799006|56012099006|260925022911599003|260925021911599003|260925021311599003|261102123227099003|261022105027099003|261026135527099003|261026130827099003|261022075727099003|261026121527099003|261021123027099003|261021121427099003|261009223027099003|261021135927099003|10067099003|261028144727099003|261021133027099003|261021130227099003|261026140227099003;
X-Microsoft-Antispam-Message-Info:
	88x53fD9zgekXchnf8W/OPSwnqTnhUIEPQGLyEZGUmLCqB/nWcUGF9XVWqcKbDoLZ9ROnf5ccQpEuoZ63aZgrftof6Dxv+MUVBfWGTb9Z/04WlP64dEdgr0PmclXRzw1phhHXbfF+xtM/mgOaWiOeO2+dl4qbFoy4IwaC+ilkvHskR95jxoTgMUCZ0eFoeYtITCt/Z5LbELPCuuUfsrGPacCE1LXRceRsheUkIDbm6L1qStIvnCk2q8CKEsFV/1EyBgvJYXnm6nnpEzZBZ5ibHvc/QJoSBwseCaVNH5O+HXWikedgCp9dokYPWUkSWTX7bUIwloKdsT5G6OYtxFSISio9XXScQC8Gj/+iQtDRQEoUeKMQUn14IOHj2w5xctTtj3Ll3O//17sD8mECot/22/RsXYecTG0vB2y7GsxyQH9leLw0H6zt1j8Mb9WMS/R7dYmeOI1OYfVHDJrRF+z6yUZdnuTSgqSjAvGgDJvKyhbmdNZVJGG3BSGH6h7EgUqVX2pWREf2OOwOs5z9MKQ46NojcCrWbSUn9AsRvXFL/P0frB7lQvnBFJTP6GIZmcnGiBZyutzqghyOBRVoriOEHGmmN9RD83DekAWOe4bENJx59BH9+dbWK9tAsqIA0seKMu33K6dxyX10A1xQwXgw5qWV1En3rNh6ExcMxNkJb4=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(366016)(23010399003)(376014)(18002099003)(3023799007)(55112099003)(261022113327099003)(261022115727099003)(11063799006)(56012099006)(260925022911599003)(260925021911599003)(260925021311599003)(261102123227099003)(261022105027099003)(261026135527099003)(261026130827099003)(261022075727099003)(261026121527099003)(261021123027099003)(261021121427099003)(261009223027099003)(261021135927099003)(10067099003)(261028144727099003)(261021133027099003)(261021130227099003)(261026140227099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?sOPeMwdC//7V/F8KsNAiFcHtfpUvcq2sXCkN2zqWIIPo4u7NqFrMXR4Nfasl?=
 =?us-ascii?Q?L2W8ks2ivAAC/35KUNxNNsavQb7qlCEwMs3Ax5AXkxw9DTL3D6Jd/C4Abn2g?=
 =?us-ascii?Q?Rr0aFQT9MnCOv8hljHgxI6XNnL660F1H9a85vGAKHnq9MYfJukFB2veYCOvv?=
 =?us-ascii?Q?kBVbp44RfiNpFSuRwlwoOhpJWtZphr0RXJCFR64/fA/SUeNURwr8DKhuFdzP?=
 =?us-ascii?Q?NyNnUt5+GhBNN0999W+Z8aW58TMGKGG52qxo+ZuMs0TA/sRckDu3kCdZw4Gt?=
 =?us-ascii?Q?W3SnpOl3JsO6Qxnz27icDRl2syMF0csktvRAABYQpKG4N/A/S+uU/WnfqyF4?=
 =?us-ascii?Q?JW7dl3eVYqTdwjc5fd7CvgnlWeYyXCAaEaqcAzSSsnP7QUUdGDoh0ELB0cH4?=
 =?us-ascii?Q?AcfGsptoHgckh3oXXRNJBkXeZ+5novAm1wijW+/uWp9YnyDBLT+qxUgxDnSC?=
 =?us-ascii?Q?7qgzgFCC+BajVkJT4WKeRB+rfrstaJLy3aT+WZXIbKIYVEN2aKYUs89WK27U?=
 =?us-ascii?Q?+V/HxRbi+toEAzWYzOycGcxChWeVh430EvyBAAWqIUSo2BwlAIAEXmBIC3vK?=
 =?us-ascii?Q?TzIYotYJ3/3YzwI65AVjIWnEOgZA7aJaM7O0EqFF0rBlvw1A9W3ydZL4JMPw?=
 =?us-ascii?Q?8XFKQ+cc/c0uOpP3me3zzXz1CAGABHc63AE8l3DWQI7kvmtMQni2s4+t0AY6?=
 =?us-ascii?Q?hOe0Nx/FYBQHTaTollXY0wuuzxayp+MlOYt/PogcvyCfTgF/9yHK0ygEVtJP?=
 =?us-ascii?Q?z4uY5D+8iaDmUxWKO1VrGiwAW5gOc3Tff6gNYhxTpHvrEk90r3TGifAcH/4g?=
 =?us-ascii?Q?j/7sLhs3xUYAyc7uM/j5lZV4WaJzykr7eAS1p4MpsJj88me14Tf/oMZ9Dm4t?=
 =?us-ascii?Q?/9Awsp0jLnxX7RVXDZK3hVkAo5Cw8V6CLJoqOOJ1gz8lzAfLXOGOGN9/9hjc?=
 =?us-ascii?Q?Q3pdVb8oPDBl2ujwBfi0Jw8FmRpYafn56fKdmIzl4OGKboLuVPueFNa3OeYS?=
 =?us-ascii?Q?PKNMWFVldq5S5v0rF2X41+SYrhlUnqJ0AblMR5jpTjrWz45HuevVvtWgRqrg?=
 =?us-ascii?Q?Cxzlo9JE3FMeGo70RWHRRB1PPHHGUS+EPZOULa4qeJWDX8piPKdDJvM9gUGI?=
 =?us-ascii?Q?Phne8Bo0QNi3oPkxN0ciR2jJGUsR/DE2zN0Rrt2PFBajRmXZ3x6y204KvJs8?=
 =?us-ascii?Q?splgOGFClL5OUkBdC2uf9eWrD0GHxbeI5Z9FjSXl2xOQVpCyQ9RNfzgwENUT?=
 =?us-ascii?Q?47gPezbO8mzIzRYWVWh2+2EH/otbztAah2MzI96EAzUjZ+Fvc0GdwaZ0IIgx?=
 =?us-ascii?Q?n7xcC/PJkEo0xYIBPE/nWx9p1Yxf1McR33IbwlLvnNDPO/dkpjS/rXRCpV7a?=
 =?us-ascii?Q?XYV6H4f25Zs566tR6UlnCyJ5e65azSAC359qRoEaYXboAp4J4CV/8Rn3bCkQ?=
 =?us-ascii?Q?HPfxFRFocka1bomJN8Yd5PGXalyhZcIbYFxjpgbcutGRyfeIHde//2JnJQrs?=
 =?us-ascii?Q?o5Ed+7F1vNv/VF0RZiSgfINcxivm0X7eG1d/kjV8RRGopwDxMrO5JT/teJ1Y?=
 =?us-ascii?Q?24b5OHvYco9CXA0BG7kihmzpwInkjC3An9otZOTVq4yVDIHzQfA2HTlA1Okb?=
 =?us-ascii?Q?RX2hGvV7Z88MWKyrl/pwlh/OmU+tLdBRSK70cC899m+vnae0Jex/+mSKpFpd?=
 =?us-ascii?Q?taw1scKh11/8goiRNR1ir/737RVnwwDOy4iDV/EzIo/AqydLUquHyr3BEI38?=
 =?us-ascii?Q?sPCP2FxQ9njAz9a32eOu7HEXKjI2KDw=3D?=
X-OriginatorOrg: siemens.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 19c68e8f-37d6-444c-1834-08df5202f1ed
X-MS-Exchange-CrossTenant-AuthSource: DB8PR10MB3178.EURPRD10.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 04 Dec 2026 12:34:31.3359
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 38ae3bcd-9579-4fd4-adda-b42e1495d55a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 7CxGbNl36dNREthjGIZGVEh2nM9NC/RitO1dpALIvuTGuM1PlGCpoTHbKBaYfG1Qtw7QumHQ9DUiikM+vZjGYyguCwdH8YHzf8Gg/Ydb9vA=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DU2PR10MB7645

The main reason for running the QEMU tests on the CI runner is the
instability of the QEMU jobs on the shared LAVA workers. It also reduces
the time waiting for the workers, as currently only two QEMU instances
are available and the workers have limited hardware resources and are
often busy with other jobs.

The QEMU tests are run with lava-run in the lavacli container on the
CI runner, without LAVA server and worker. The boards still use the
remote LAVA server.

Changes in v3:
    - Rebase to origin/next
    - switch to plain debian and install lava-dispatcher from bpo

Changes in v2:
 - Extend the existing lavacli container instead of adding a second
   lava-ci container, so only one container needs to be maintained and
   built. ci/Dockerfile.lavacli is removed.
 - Drop DEPLOY_URL_OVERRIDE, as suggested by Jan. The optional needs
   of the test jobs, which only existed for it, are dropped as well.
 - Fix typos in the commit messages.

For preliminary results of the patchset see [1].

[1]: https://gitlab.com/Xenomai/xenomai-images/-/pipelines/3153294423/

Quirin Gylstorff (3):
  ci: extend lavacli container to run LAVA QEMU jobs on the runner
  scripts: add run-local-lava-tests.sh
  ci: run QEMU tests with lava-run on the runner

 .gitlab-ci.yml                      |  8 ++-
 ci/Dockerfile.lavacli               | 17 ------
 ci/lava-ci/Dockerfile               | 44 +++++++++++++++
 ci/lava-ci/junit.py                 | 75 ++++++++++++++++++++++++++
 ci/lava-ci/lava-ci-run              | 83 +++++++++++++++++++++++++++++
 ci/lava-ci/render-device.py         | 45 ++++++++++++++++
 ci/lava-ci/trixie-backports.sources |  5 ++
 ci/lib/gitlab-ci-base.yml           | 82 ++++++++++++++++++----------
 ci/lib/kernel/4_19.yml              | 12 ++---
 ci/lib/kernel/5_10.yml              | 12 ++---
 ci/lib/kernel/5_15.yml              | 12 ++---
 ci/lib/kernel/6_1.yml               | 12 ++---
 ci/lib/kernel/6_12.yml              | 12 ++---
 ci/lib/kernel/6_18.yml              | 12 ++---
 ci/lib/kernel/head.yml              | 16 +++---
 scripts/run-local-lava-tests.sh     | 52 ++++++++++++++++++
 tests/README.md                     | 32 +++++++++++
 17 files changed, 440 insertions(+), 91 deletions(-)
 delete mode 100644 ci/Dockerfile.lavacli
 create mode 100644 ci/lava-ci/Dockerfile
 create mode 100755 ci/lava-ci/junit.py
 create mode 100755 ci/lava-ci/lava-ci-run
 create mode 100755 ci/lava-ci/render-device.py
 create mode 100644 ci/lava-ci/trixie-backports.sources
 create mode 100755 scripts/run-local-lava-tests.sh

-- 
2.56.0

