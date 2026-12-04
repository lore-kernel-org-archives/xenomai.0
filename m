Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.162.48
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796387676;
	b=pLFb0CnHmAxVZUcZaKYNewbqs5wcoLG5MTEPNr5XOBT8WtwGdigS+cntfX3qQw5g3xAW
	 ykQds0q7xfoeUx5sp7iweOO6TbTyZTJ/Mdf2k77ImIQVfJE9zxUz4BvvwXMeFzf1++WNN
	 fC8qyn0opcXxwOX8W+lFiFCn5DgcTSJdWPBtRYd+kwPZ11BaUv2bVWILX+0QdYGu28jCV
	 lX9ZF4AkowAOvcrs0BG444AF/zv6eeVZWGl7LvWeotq0NBfukVxcdSxDwI4g7tVnveG89
	 VFz8x7knDIDpKt0VuqbQjLxAwYVtHkwUhOW3gA4c/AobIRlieyvObHeflE7xeikpj2w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796387676;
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
	bh=uRaOGQkpfJ8fUsmuckHDBSMw6rgqkPFh4K6mN3ErtEo=;
	b=S/pmlF8dXxeMim0mqJ7DQESuVNhS/BxCr9oTz+CsMA6i2MpuZufagXgfXsDJZJ9bHpZX
	 vD0y+zADSHa45cGiCa5HKJWkUTPJzjbI67O381li4+DqJwRu5uzxe7MAHPwCsWI4GpUjI
	 WCzyT65UaR1TpTnOB1wtQRiEqbb7rt/TU66KUMoYvO/m59IEbLDDujaEcfBS51ueiXiKN
	 y+bkdUrhRJDAmL5rxh9lAhtGwzlxDYPiy45tu6hZWIdVh5w4WNsW9lCgIRjoqqBlpYn9R
	 ZwzMFdd1oq2ZxPGNo/xdsvLIMr/qtu+uazgf0hNeJcRwvlzzXGPXLFNEWmc958DzZog==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=siemens.com;
	spf=pass smtp.mailfrom=siemens.com;
	dkim=pass header.d=siemens.com header.i=@siemens.com header.a=rsa-sha256 header.s=selector2 header.b=blJpyBCq;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.162.48
Received: from PA4PR04CU001.outbound.protection.outlook.com (mail-francecentralazon11013048.outbound.protection.outlook.com [40.107.162.48])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1BC8C606A330
	for <xenomai@lists.linux.dev>; Fri,  4 Dec 2026 12:34:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1BC8C606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=siemens.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=siemens.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=siemens.com header.i=@siemens.com header.a=rsa-sha256 header.s=selector2 header.b=blJpyBCq
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=mkpja5TBBBL7K2Z8aUnlGLZWH06orjNKuf0VT8mPvZ6v97PsCr4hYOnBWKWJAzQDZwoNCLRXB0p5Z23M+vSNh1UhIH8DWU2D/KZRICQTpcyIYueEUpziIuiM74NJcRg3eCU+NoeBSXovpMaQznXTVETFAmyXmJOuHLKJnG/1hVcUd6jJotMHlQft4w0pUWVJnbTEdRSzWoBqiEr9LlecifYFE89L+C6jDaW8E0o8AqZ+cM4RkyRaEk7pqZlyB5B4OykOqa7c75A8uIpk+nskgoxxbS/hSVV/vlo4Wz3Giz6yUS/TShYWMRs8LnkYdOr/MYUHQt7syf6SQ9U3KRSqUw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=uRaOGQkpfJ8fUsmuckHDBSMw6rgqkPFh4K6mN3ErtEo=;
 b=kzaRIM0jL1mxeuer/lJdN9NgIzMND3CREjzlrh615G3rDEQCaDK2V4CHULCoq62rLjdVfbstQ/oUrUXYDi6M1MDzaVQlZ97fZ1AWdMy2qJIm+OZqe6GH6z1g75v+9S3XOGlSakDLsUdYx4CNDtmZjXE6kY0qSFuli8FnJWdMoh104SnOqtkYhRBzNC01zX82NporFWPeXvhtSfRoIlkjnlgI5xUxQMj8Irv+jJa90xyvIREm+gf4HZbZ89XCERN5D9svxEHw+PRTHmDBWov9OuMdvkpAKLj+GNqZrjTYr5PYu9UAsZHImm3C8rGlMRXut8nquYhPUG65L0GMuB6miA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=siemens.com; dmarc=pass action=none header.from=siemens.com;
 dkim=pass header.d=siemens.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=siemens.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=uRaOGQkpfJ8fUsmuckHDBSMw6rgqkPFh4K6mN3ErtEo=;
 b=blJpyBCqYNJeBxXrqVpc2Mf7oRsI1y7zSnb3KoG4ViQZ71l5wJHFoXPYwI/ostbqRN91ttzOokTe5mAyQBAljE2k+IHiGQ94PDsZZX4K+v6nWGUGXGWu/QwYUD8plVWbala9pdMPxCnnM1uORX+sB98NCctw3txYcS9XPoOihq7QheVw76GH46A9KgCwmj71GRSislyXTsQ8K44JIPZ6HhPiZDg9W6NQv8wOsrcfBAFDC8JRxF6sb79scE/FAYr9LW+fsp49aBNG90sETC1/uiSIIV2uQ7rEA5HtLURG+1pNJ7AgE1uhRjKo+i5Op+ZKzvwW0rwPoc1fiXCRnIfoRA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=siemens.com;
Received: from DB8PR10MB3178.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:10:113::12)
 by MMZPR10MB155272.EURPRD10.PROD.OUTLOOK.COM with HTTP via P2P; Fri, 4 Dec
 2026 12:34:32 +0000
Received: from DB8PR10MB3178.EURPRD10.PROD.OUTLOOK.COM
 ([fe80::ae26:d131:7cff:4001]) by DB8PR10MB3178.EURPRD10.PROD.OUTLOOK.COM
 ([fe80::ae26:d131:7cff:4001%3]) with mapi id 15.21.0688.009; Fri, 4 Dec 2026
 12:34:32 +0000
From: Quirin Gylstorff <quirin.gylstorff@siemens.com>
To: xenomai@lists.linux.dev
Cc: jan.kiszka@siemens.com
Subject: [xenomai-images][PATCH v3 1/3] ci: extend lavacli container to run LAVA QEMU jobs on the runner
Date: Fri,  4 Dec 2026 13:34:22 +0100
Message-ID: <20261204123424.78279-2-quirin.gylstorff@siemens.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261204123424.78279-1-quirin.gylstorff@siemens.com>
References: <20261204123424.78279-1-quirin.gylstorff@siemens.com>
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
X-MS-TrafficTypeDiagnostic: DB8PR10MB3178:EE_|MMZPR10MB155272:EE_
X-MS-PublicTrafficType: Email
client-request-id: d57b8dcc-7470-4efd-8f3e-9db4db03ae54
request-id: 7edaa5a0-a61e-4079-b910-08df5202f233
X-MS-Office365-Filtering-Correlation-Id: 7edaa5a0-a61e-4079-b910-08df5202f233
X-MS-Exchange-AtpMessageProperties: SA
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|1800799024|366016|23010399003|5023799004|11063799006|261009221227099003|3023799007|261009223027099003|13003099007|55112099003|20052099010|22082099003|18002099003|261102123227099003|56012099006|10067099003|261021135927099003|261028144727099003|261022113327099003|261022105027099003|261021121427099003|261021130227099003|261022075727099003|261026130827099003|261026140227099003|261021123027099003|261021133027099003|261026121527099003|261022115727099003|261026135527099003;
X-Microsoft-Antispam-Message-Info:
	0S6YRw5w2DZi2nE/CqVaGzQallk+AoLIrN6iPJg4mlK1yRgAh8AaPjwFWDdXsPai8oyURN5TX3E/FCmVPIclpv1eEwzPIKEujuuN6PSz9n4H+i1t0fsGhg7rQ9ulG0FB0vuXx+VAEP0t+LeeDuvIubecKV+W5Qd+/3mQmM7SphogYFCsIarRxEp7kj6DRIpOc93awRdLXU3w1nL3IdBR8kyUYNkpb/CkJRQ1C7ZLSGWWhbhhizxYy4NJwDjo5QroWnvI4Is9y+xbW+G8dxEFFP80C4W6pstS5TLdzDBZFp4uEKgOzxWlPr0FVsSlKK64STqN8I/oDTdN/pagDM5DNjfQpbVpXrcBKyQo4K0OQkm5xsuVDhd33WjKeWeWDJdyvJyyodjMLAn/4apsIEn5td3Ce2bHKAPKWr08EdRxAt6Xdl1teFK8b4F2QOeKFF9b5SmIMGEFwQSi8+CBA0R1QTM9y6JDj1WbzzymbfKOt5mnlkeTAN91X/6QSrcH10BmmJg0fPWAE9zm8Pk0u+51X2tt9TERHAigq3CABJaFi2LtbA0+0FvaKBU0CMwfiuOXkIFM53LtQjPYwJPE+N/wkrYN31Hg2m1LJDADDVWAacXiZLmXDByJ+66AUTjy2DlX
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(376014)(1800799024)(366016)(23010399003)(5023799004)(11063799006)(261009221227099003)(3023799007)(261009223027099003)(13003099007)(55112099003)(20052099010)(22082099003)(18002099003)(261102123227099003)(56012099006)(10067099003)(261021135927099003)(261028144727099003)(261022113327099003)(261022105027099003)(261021121427099003)(261021130227099003)(261022075727099003)(261026130827099003)(261026140227099003)(261021123027099003)(261021133027099003)(261026121527099003)(261022115727099003)(261026135527099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?Y8jAP7LQQ5y6F/18JSZPW+++MyUdfL8EsXBNCeTF0vSSf+K8TelBTODcbVUf?=
 =?us-ascii?Q?me25rNilP1JPnFFIP07a+y3+DweX7hXBkpwlSSZPR31P8hDpjnWC5bszAVU7?=
 =?us-ascii?Q?t+9MmWqCw3x3UpgJ10QbBJizTvV2ESPnjCxIr8THvOldHqFiCLIqrHzQY/mz?=
 =?us-ascii?Q?ZcTfYWY6ZzRbys+/OkSCjU1FrsxtqwD/HFQST50bDpa0BL0rBbJgzIhAfPPl?=
 =?us-ascii?Q?VilN1S13doOTa0eNr8rDewq6Z+SZxrddpQG4upy/xnYGk5KKa9c1attpyAks?=
 =?us-ascii?Q?eujlc0kowaQCc+OPm4uWkEy+e7SKGzkxf7bvOOHPUIp+CZJLeSptJtrA7Df+?=
 =?us-ascii?Q?eSPs/sK8ZlwX4kFwgURFhnhsQxSNyYHZx7SFk0G1WTxhNmZYKoAzGTh5M+EN?=
 =?us-ascii?Q?9H42mbWG8QP/nTr09xjhfmTxlPfnZJw/nsycKRIcY6TRrYVJw7sA42Jr3W/c?=
 =?us-ascii?Q?Yxp3kBR6/tcLdDFGT/5tzHciTj8qUz6Q1IFDGyx0OCHCUAfLFzgZtg6a/pwn?=
 =?us-ascii?Q?bCjjynZdqkcU1LLpU3arAHM6rcVb2mqf5UTps6w07DZe3tEPAYNT9jVOZz0v?=
 =?us-ascii?Q?m4TU0OlcXFtAcHv3b0dSM0cXC863q16zx1FHk0f8TpizuAHkeraf98yoMZIL?=
 =?us-ascii?Q?E96qS9X19k3E6tFKn6PN0V6xpNIOitTWau5pWULGdUYPK3iV1ANZbP0U0bxs?=
 =?us-ascii?Q?q9U14AyxZM1GRS0Tp2NK6Tnpiw3C3bnOrwHN33te2Inlptk5vByJcbXPJQQH?=
 =?us-ascii?Q?fusfjsDaKrkWHGWdamz49hhh7du6mBsbLcgKiHkX0OgASwqtgnlQhElud+EG?=
 =?us-ascii?Q?sk1EentnmAxMfYo6BrJAiDsQNfTMsp27wXtxQvBrXgO8HLwFlcl/W+DeQdH7?=
 =?us-ascii?Q?827ZRaO9dcL4Hme9QJJky5Aazrz93PtBPiImAlm3/EZeZoFkn9K+9HoE6GA9?=
 =?us-ascii?Q?nOzaIAsLn7+QLk2YZ0hOu4j4xQTrbFZzbb088JDax+gh2Y7y+t6e18beVkkZ?=
 =?us-ascii?Q?Lrb3KaPjnJvIyoJB7el3HEcAGvl4EDhsDjd3cJv10oEHhvSlSIOKEtWrAIKZ?=
 =?us-ascii?Q?044nZfo6GXstylgAqddZjmPL+jajlathFh1zGFRnfPk1sRA1kEs62tHSNLJf?=
 =?us-ascii?Q?fZzAVElAynOfzA5fbHZnVKCqyHvzs/Jocy6+lETJVghmxmxhTqocuDAPkrm4?=
 =?us-ascii?Q?Mf31GHlkGosfkDspY61YJUb4tsR0WzaMs20Hi2Q9hTne4/K44gabG/o2gJRp?=
 =?us-ascii?Q?uNE+4IThDyjKkJrIbPm2vfj3ZxZSSe9XTp03j9mOVz3PwksUVpzbh2z5fkrb?=
 =?us-ascii?Q?/Q82mYvpJ0RJaSZcIGaofCx+Bjeykt4fh1FaqeF8qO+H45Ut+6Wr8a/BeWHf?=
 =?us-ascii?Q?QHXozUNpe7V/+YiUblh4LJtVmW2KKCDrnFMP5e+oTlomecJeTtNEBeG1EBH9?=
 =?us-ascii?Q?jIm6lx2yDDFddSBTO/yGlz2oYTnuQIe8JBLWbDObyUmEkh5DFLIQfuzbbW1j?=
 =?us-ascii?Q?fPB2Cc42/qrMzdg+K7jbelUiTD+qjEA1bPFD2emaw95/WcaFx11kKF7P5g0m?=
 =?us-ascii?Q?ub27q7rwV37xo5PRRwN4pqaWxMKF3f8SNJ97Niy7KFWircnPZWfDrzBoeNqr?=
 =?us-ascii?Q?27Q8zDgwm+dxc5fKPCohYN8eUDcirOahZJHjT6dH8JneTlq1LpeGXbeHXnQ5?=
 =?us-ascii?Q?f176sQ8hUtIwwkCRJtfDk57kwfkRlgyWCUZe1UVJU8pst+4SsS1SCmsli/yA?=
 =?us-ascii?Q?jI2NqagVDRYSLxpoaDqxL3iQSSdl3kY=3D?=
X-OriginatorOrg: siemens.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 7edaa5a0-a61e-4079-b910-08df5202f233
X-MS-Exchange-CrossTenant-AuthSource: DB8PR10MB3178.EURPRD10.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 04 Dec 2026 12:34:31.8533
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 38ae3bcd-9579-4fd4-adda-b42e1495d55a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: Xn1Okk3xFC5mxbtLM6ThwNT7qfiHsp6gPhzCjJOrwQDUe3fKTnFdlwkbny111bTOmvgnKzpRCJBpJ5ZEDeeshkfXr3EdWYeTg+mm81f7OnU=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MMZPR10MB155272

In preparation to run the QEMU test directly in the pipeline to
avoid the bottleneck of only two QEMU instances in the lava lab.

Extend the existing lavacli container instead of adding a second one,
so only one container needs to be maintained and built. It is now based
on the lava-dispatcher image and keeps lavacli, sudo, curl, jq and
xmlstarlet. In addition it contains lava-run (lava-dispatcher), the QEMU
system emulators for amd64, arm, arm64 and riscv64, the LAVA QEMU device
templates and a small wrapper, lava-ci-run. It runs a LAVA job
definition without a LAVA server or worker, fails on any result other
than pass or skip, on a failing lava-run and on a run without results,
and writes a JUnit report.

The image is also built for pushes to the default branch that change
ci/lava-ci and for web pipelines. ci/Dockerfile.lavacli is dropped.

Signed-off-by: Quirin Gylstorff <quirin.gylstorff@siemens.com>
---
 .gitlab-ci.yml                      |  8 ++-
 ci/Dockerfile.lavacli               | 17 ------
 ci/lava-ci/Dockerfile               | 44 +++++++++++++++
 ci/lava-ci/junit.py                 | 75 ++++++++++++++++++++++++++
 ci/lava-ci/lava-ci-run              | 83 +++++++++++++++++++++++++++++
 ci/lava-ci/render-device.py         | 45 ++++++++++++++++
 ci/lava-ci/trixie-backports.sources |  5 ++
 7 files changed, 259 insertions(+), 18 deletions(-)
 delete mode 100644 ci/Dockerfile.lavacli
 create mode 100644 ci/lava-ci/Dockerfile
 create mode 100755 ci/lava-ci/junit.py
 create mode 100755 ci/lava-ci/lava-ci-run
 create mode 100755 ci/lava-ci/render-device.py
 create mode 100644 ci/lava-ci/trixie-backports.sources

diff --git a/.gitlab-ci.yml b/.gitlab-ci.yml
index 51da0ed..bf60c78 100644
--- a/.gitlab-ci.yml
+++ b/.gitlab-ci.yml
@@ -101,7 +101,13 @@ lavacli-container:
   before_script:
     - buildah login -u $CI_REGISTRY_USER --password $CI_REGISTRY_PASSWORD $CI_REGISTRY
   script:
-    - buildah build -f ci/Dockerfile.lavacli -t $CI_REGISTRY_IMAGE/lavacli .
+    - buildah build -f ci/lava-ci/Dockerfile -t $CI_REGISTRY_IMAGE/lavacli:$CI_COMMIT_SHORT_SHA -t $CI_REGISTRY_IMAGE/lavacli ci/lava-ci
+    - buildah push $CI_REGISTRY_IMAGE/lavacli:$CI_COMMIT_SHORT_SHA
     - buildah push $CI_REGISTRY_IMAGE/lavacli
   rules:
     - if: '$CI_PIPELINE_SOURCE == "schedule" && $ONLY_RUN == $CI_JOB_NAME'
+    - if: '$CI_PIPELINE_SOURCE == "web" && $ONLY_RUN == $CI_JOB_NAME'
+    # keep the image in sync with the scripts used by the test jobs
+    - if: '$CI_PIPELINE_SOURCE == "push" && $CI_COMMIT_BRANCH == $CI_DEFAULT_BRANCH && $ONLY_RUN == null'
+      changes:
+        - ci/lava-ci/**/*
diff --git a/ci/Dockerfile.lavacli b/ci/Dockerfile.lavacli
deleted file mode 100644
index 58f3cc2..0000000
--- a/ci/Dockerfile.lavacli
+++ /dev/null
@@ -1,17 +0,0 @@
-#
-# Xenomai Real-Time System
-#
-# Copyright (c) Siemens AG, 2024
-#
-# Authors:
-#  Jan Kiszka <jan.kiszka@siemens.com>
-#
-# SPDX-License-Identifier: MIT
-#
-
-FROM debian:stable
-
-ARG DEBIAN_FRONTEND=noninteractive
-
-RUN apt-get update && \
-    apt-get install -y --no-install-recommends sudo gettext-base curl jq xmlstarlet lavacli
diff --git a/ci/lava-ci/Dockerfile b/ci/lava-ci/Dockerfile
new file mode 100644
index 0000000..abcc2b4
--- /dev/null
+++ b/ci/lava-ci/Dockerfile
@@ -0,0 +1,44 @@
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
+
+# LAVA CI container: lavacli (for submitting jobs to a LAVA server) plus a
+# standalone LAVA dispatcher that runs qemu job definitions with `lava-run`
+# directly on the CI runner - no LAVA server, no worker.
+#
+# Device-type templates live in lava-server, not in the dispatcher image.
+FROM docker.io/library/debian:trixie AS templates
+RUN apt-get update && apt-get install -y --no-install-recommends git ca-certificates && \
+    git clone --depth 1 https://gitlab.com/lava/lava.git /lava && \
+    test -f /lava/etc/dispatcher-config/device-types/qemu.jinja2
+
+FROM docker.io/library/debian:trixie
+
+COPY trixie-backports.sources /etc/apt/sources.list.d/trixie-backports.sources
+
+RUN apt-get update && apt-get install -y --no-install-recommends \
+        -t trixie-backports \
+        qemu-system-x86 qemu-system-arm qemu-system-riscv qemu-utils lava-dispatcher && \
+    apt-get install -y --no-install-recommends \
+        gettext-base sudo curl jq xmlstarlet lavacli && \
+    rm -rf /var/lib/apt/lists/* && \
+    qemu-system-x86_64 --version && qemu-system-arm --version && \
+    qemu-system-aarch64 --version && qemu-system-riscv64 --version
+COPY --from=templates \
+     /lava/etc/dispatcher-config/device-types/base.jinja2 \
+     /lava/etc/dispatcher-config/device-types/qemu.jinja2 \
+     /etc/lava-server/dispatcher-config/device-types/
+COPY render-device.py lava-ci-run junit.py /usr/local/bin/
+RUN chmod +x /usr/local/bin/render-device.py /usr/local/bin/lava-ci-run \
+        /usr/local/bin/junit.py && \
+    python3 -c 'import yaml, jinja2, lava_common.jinja'
+LABEL org.opencontainers.image.licenses="MIT AND GPL-2.0-or-later" \
+      org.opencontainers.image.source="https://gitlab.com/Xenomai/xenomai-images"
+ENTRYPOINT []
diff --git a/ci/lava-ci/junit.py b/ci/lava-ci/junit.py
new file mode 100755
index 0000000..76e920a
--- /dev/null
+++ b/ci/lava-ci/junit.py
@@ -0,0 +1,75 @@
+#!/usr/bin/env python3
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
+"""Convert a lava-run log (one YAML/JSON record per line) to JUnit XML.
+
+usage: junit.py <job.log> <report.xml> [results.txt]
+
+Every result other than pass and skip counts as a failure. A run without any
+result is reported as failing testcase 'job' so that it matches the check done
+by scripts/run-lava-tests.sh. The exit status is 1 if there is a failure.
+"""
+import sys
+from xml.sax.saxutils import quoteattr
+
+import yaml
+
+OK = ("pass", "skip")
+
+cases = []
+try:
+    lines = open(sys.argv[1], errors="replace").readlines()
+except OSError as err:
+    print(f"cannot read {sys.argv[1]}: {err}")
+    lines = []
+for line in lines:
+    try:
+        e = yaml.safe_load(line)
+    except yaml.YAMLError:
+        continue
+    if not isinstance(e, dict) or e.get("lvl") != "results":
+        continue
+    m = e.get("msg")
+    if not isinstance(m, dict):
+        continue
+    cases.append((str(m.get("definition", "lava")), str(m.get("case", "?")),
+                  str(m.get("result", "unknown"))))
+
+if not cases:
+    cases.append(("lava", "job", "fail"))
+
+failures = [c for c in cases if c[2] not in OK]
+
+with open(sys.argv[2], "w") as out:
+    out.write('<?xml version="1.0" encoding="UTF-8"?>\n<testsuites>\n')
+    out.write(f'<testsuite name="lava-local" tests="{len(cases)}" '
+              f'failures="{len(failures)}">\n')
+    for definition, case, result in cases:
+        out.write(f"<testcase classname={quoteattr(definition)} "
+                  f"name={quoteattr(case)}")
+        if result == "skip":
+            out.write("><skipped/></testcase>\n")
+        elif result not in OK:
+            kind = "JobError" if case == "job" else "TestError"
+            out.write(f"><failure type={quoteattr(kind)} "
+                      f"message={quoteattr(result)}/></testcase>\n")
+        else:
+            out.write("/>\n")
+    out.write("</testsuite>\n</testsuites>\n")
+
+if len(sys.argv) > 3:
+    with open(sys.argv[3], "w") as out:
+        for definition, case, result in cases:
+            out.write(f"{definition}/{case}: {result}\n")
+
+for definition, case, result in failures:
+    print(f"{definition}/{case}: {result}")
+sys.exit(1 if failures else 0)
diff --git a/ci/lava-ci/lava-ci-run b/ci/lava-ci/lava-ci-run
new file mode 100755
index 0000000..e24e4c3
--- /dev/null
+++ b/ci/lava-ci/lava-ci-run
@@ -0,0 +1,83 @@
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
+# usage: lava-ci-run <job.yaml> [device-type] [device-dict key=value ...]
+# Renders a local qemu device, runs the job with lava-run, fails on any
+# test case that is not pass or skip, on a failing lava-run and on a run
+# without results. Output in ${LAVA_OUT:-lava-out}, JUnit report in
+# ${JUNIT_REPORT:-$LAVA_OUT/report.xml}.
+set -e
+if [ $# -lt 1 ] || [ ! -f "$1" ]; then
+    echo "usage: lava-ci-run <job.yaml> [device-type] [key=value ...]" >&2
+    exit 2
+fi
+job=$1; dtype=${2:-qemu}
+shift
+if [ $# -gt 0 ]; then shift; fi
+out=${LAVA_OUT:-$PWD/lava-out}
+mkdir -p "$out"
+
+# QEMU options (KVM, machine, smp, ...) come only from the job's context:
+# the device itself adds no -cpu host/-enable-kvm (no_kvm=true).
+render-device.py "$dtype" "$out/device.yaml" --job "$job" no_kvm=true "$@"
+grep -A12 'options:' "$out/device.yaml" | head -14
+
+# Fail early and clearly if the rendered qemu command needs KVM.
+if grep -q -e '-enable-kvm' "$out/device.yaml"; then
+    if [ ! -e /dev/kvm ]; then
+        echo "ERROR: job needs KVM but /dev/kvm does not exist"
+        exit 1
+    elif [ ! -r /dev/kvm ] || [ ! -w /dev/kvm ]; then
+        echo "ERROR: job needs KVM but /dev/kvm is not accessible for $(id -un):"
+        ls -l /dev/kvm
+        exit 1
+    fi
+    echo "KVM available: yes"
+fi
+
+# lava-run logs one YAML/JSON record per line on stderr; keep the raw log
+# and print a readable console. The exit status of lava-run is kept in a
+# file because it is hidden by the pipe.
+rm -f "$out/lava-run.rc"
+{
+    rc=0
+    lava-run --job-id 1 --output-dir "$out/run" --device "$out/device.yaml" \
+        --skip-sudo-warning "$job" 2>&1 || rc=$?
+    echo "$rc" > "$out/lava-run.rc"
+} | tee "$out/job.log" | python3 -u -c '
+import sys, yaml
+for line in sys.stdin:
+    try:
+        e = yaml.safe_load(line)
+    except Exception:
+        print(line, end=""); continue
+    if not isinstance(e, dict):
+        print(line, end=""); continue
+    lvl, m = e.get("lvl"), e.get("msg")
+    if lvl == "target":
+        print(m)
+    elif lvl in ("info", "error", "exception", "warning"):
+        print(f"[{lvl}] {m}")
+    elif lvl == "input":
+        print(f"[input] {m}")
+' || true
+
+rc=0
+run_rc=$(cat "$out/lava-run.rc" 2>/dev/null || echo 1)
+if [ "$run_rc" != 0 ]; then
+    echo "ERROR: lava-run exited with status $run_rc"
+    rc=1
+fi
+# summary of the results, results.txt and the JUnit report; fails on
+# any result other than pass or skip and if there are no results
+junit.py "$out/job.log" "${JUNIT_REPORT:-$out/report.xml}" "$out/results.txt" || rc=1
+echo "result: $([ $rc = 0 ] && echo PASS || echo FAIL)"
+exit $rc
diff --git a/ci/lava-ci/render-device.py b/ci/lava-ci/render-device.py
new file mode 100755
index 0000000..c117507
--- /dev/null
+++ b/ci/lava-ci/render-device.py
@@ -0,0 +1,45 @@
+#!/usr/bin/env python3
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
+"""Render a LAVA device dictionary into the device YAML lava-run needs.
+
+usage: render-device.py <device-type> <out.yaml> [--job job.yaml] [key=value ...]
+
+Like lava-server, the job's `context:` is passed to the device template
+(e.g. extra_options, machine, memory). Explicit key=value pairs win.
+"""
+import sys
+
+import jinja2
+import yaml
+from lava_common.jinja import create_device_templates_env
+
+TEMPLATES = "/etc/lava-server/dispatcher-config/device-types"
+
+if len(sys.argv) < 3:
+    sys.exit(__doc__)
+dtype, out, *args = sys.argv[1:]
+ctx = {}
+if args[:1] == ["--job"]:
+    if len(args) < 2:
+        sys.exit("--job needs a file")
+    with open(args[1]) as f:
+        ctx.update((yaml.safe_load(f) or {}).get("context") or {})
+    args = args[2:]
+for p in args:
+    if "=" not in p:
+        sys.exit(f"expected key=value, got '{p}'")
+    k, v = p.split("=", 1)
+    ctx[k] = {"true": True, "false": False}.get(v.lower(), v)
+
+env = create_device_templates_env(loader=jinja2.FileSystemLoader(TEMPLATES))
+with open(out, "w") as f:
+    f.write(env.get_template(f"{dtype}.jinja2").render(**ctx))
diff --git a/ci/lava-ci/trixie-backports.sources b/ci/lava-ci/trixie-backports.sources
new file mode 100644
index 0000000..271f62f
--- /dev/null
+++ b/ci/lava-ci/trixie-backports.sources
@@ -0,0 +1,5 @@
+Types: deb
+URIs: http://deb.debian.org/debian
+Suites: trixie-backports
+Components: main
+Signed-By: /usr/share/keyrings/debian-archive-keyring.gpg
-- 
2.56.0

