Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.130.4
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797866701;
	b=x9eZ8/k7yMpaqv88VRpT8wwfvJG6B7LT0GmIf2GvqiSo8EZUnsr7Pc5qsn4bU/SUO1HA
	 HUjBdhPrj2+WmY5wOjYiIUmGPe7friKjtKAMAWVBaI8P3UqSARQLkGBydddI2JpunMVkC
	 CP8Ok47vsdPSKyRBFiBlnIKg/gUK4pjt0J8EcXxAX60CFIBWek9t5t348zUqqf0wj4AgL
	 wwSK3wX/DhkT2Dk/dUUWZUgSYSKL/w+3eciymikX75nz7EUuVgQqolExRUm+tafmGb26u
	 4YXzs29kxVxbPrhEr/dHpur41uRcQoQX+8YxA4/YaFXhP9LCdz9wdwrMuWWbFvYlYHQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797866701;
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
	bh=jL0Sen23/p0QZ/XMOyhbWpYuLqChqDG5jKfr+8DLnkw=;
	b=NP9DsTcjI0iQpOCplS4w6WkWukgWaD4RPnaBjGpWJKmzjmZUGETlJCzJGegwjO+UKSIO
	 OPS8XA3hprQssr11ldYUueLIWQ1Al3AbVu1zb4GBfHp9CdOnWAQ0VQkAtW8hc2AVx7fh4
	 IfnGW7tgX6iafj0SMMSgPRPdkOkX25EVn1tKxIYrIkH97fzsqWcg6ZTjvC5DRx93srw+B
	 ahiIlJxL2iIBBxzw8DHOQosdSgImYkyQlu74dNd8YNmnq4BdgWXtmJ5eLA0bOVdGqXpJr
	 ozmcF7XsLIkbMcBi8Fq6vDP15P835lpHV0yl4s0V7mW1/JoPhtc3Vqw7Tj8q7eCix9w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=siemens.com;
	spf=pass smtp.mailfrom=siemens.com;
	dkim=pass header.d=siemens.com header.i=@siemens.com header.a=rsa-sha256 header.s=selector2 header.b=HJ7EtLVp;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.130.4
Received: from MRWPR03CU001.outbound.protection.outlook.com (mail-francesouthazon11011004.outbound.protection.outlook.com [40.107.130.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F2C86606A333
	for <xenomai@lists.linux.dev>; Mon, 21 Dec 2026 15:25:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F2C86606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=siemens.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=siemens.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=siemens.com header.i=@siemens.com header.a=rsa-sha256 header.s=selector2 header.b=HJ7EtLVp
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=XSQHFpqwcddOUrNrlFSUGRYchKZilEYGTTQc7U5DJxZKDSNx8Fu6wpOt+yOktHbp7DOoK4hW/ddHQqAm60vSK7wfhYUWSWPVQ9OFZp2fnpEJbhIR6T521CPg4vu+OlMjSAW03sJMjn0DUPXIBmHJpLxkAr4nEd1dWC/D/2+49zUaw2CdS8RQDZSaSUejc25oZ2lTiQrftYXMBsy+aCjhyR0/yaPezIYcCsmYdzCkhs3COYQhV9k6w6nwrWUeXExVPeL6xhuXND4oqxZgEnG9gJzcGr0RP9RV7BEeQ8+GHhJa/7MhoONlK5AoxUy+HwLFBfoI2K0lDamExu/wId/xNQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=jL0Sen23/p0QZ/XMOyhbWpYuLqChqDG5jKfr+8DLnkw=;
 b=xPLGOigezZV8xQv5K4E6XX5Z/8njNVsbv/Muj7EuKffHfjNOd0JiorSBLQICDOnX+WNctiaYkak+/QQOkfXys22wsczvy5hU6pCsKBgUaUJroRfJONagfEdu+2/vefblrMy1kLx6BV1IIMyNhmkKNhAKM48qh2DvkjDjuPmVW3gnkfP3fdN0BVoNo+kWWaJ3kzyVvgEWNttGu5V+Fd3ERxZL8ZyS2VWouJuLOJCJtkkhxepJjeV7b7QT/e76NkP7gMg0ytv3/XM3TwpevUKRSXZn0zZPs+wDmzjHnBEdGWA1mUZT6yfoFRT6fjYxvh8DMj0nHlZW3IuyIpFAPw4MTg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=siemens.com; dmarc=pass action=none header.from=siemens.com;
 dkim=pass header.d=siemens.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=siemens.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=jL0Sen23/p0QZ/XMOyhbWpYuLqChqDG5jKfr+8DLnkw=;
 b=HJ7EtLVpR9RQ4/bviik0oKIKG6rNtb0goHmO2y35mmmBZpp8e61xp7X6yrDCY6POLYbLX/qqVj/BA2tR2HuOJPdp2pey7wjZCSO69c381Mgh9DBMc4J8opNsU0QEaQrXDeaAsAT1k80awX/TFMcyUMVfnCg3SdtnxSPKs1KRtMDKEoX/hQ33bIpHYYBV+EtMePbOpW1K8j3lCgLY4eSNBn7sRVT6oWPIlJRDGaTpOWobwB1wsSne/rX1WpX5etkgaXE5ChfRuyqaPVwaw0AbACJ+6WseiutDp09WnWv7HqiKaOZSk5ea69SnnzhStymN7lfsjE3FkU/2S7I36LgPBg==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=siemens.com;
Received: from DB8PR10MB3178.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:10:113::12)
 by CPJPR10MB205057.EURPRD10.PROD.OUTLOOK.COM with HTTP via P2P; Mon, 21 Dec
 2026 15:24:58 +0000
Received: from DB8PR10MB3178.EURPRD10.PROD.OUTLOOK.COM
 ([fe80::ae26:d131:7cff:4001]) by DB8PR10MB3178.EURPRD10.PROD.OUTLOOK.COM
 ([fe80::ae26:d131:7cff:4001%2]) with mapi id 15.21.0731.011; Mon, 21 Dec 2026
 15:24:58 +0000
From: Quirin Gylstorff <quirin.gylstorff@siemens.com>
To: xenomai@lists.linux.dev
Cc: jan.kiszka@siemens.com
Subject: [PATCH v4 1/4] ci: extend container to run LAVA QEMU jobs on the runner
Date: Mon, 21 Dec 2026 16:24:48 +0100
Message-ID: <20261221152451.899315-2-quirin.gylstorff@siemens.com>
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
X-MS-TrafficTypeDiagnostic: DB8PR10MB3178:EE_|CPJPR10MB205057:EE_
X-MS-PublicTrafficType: Email
client-request-id: a7810f6d-83d2-4831-b582-9f3f3b507388
request-id: d65d3b15-9b3c-4af2-335e-08df5f769276
X-MS-Office365-Filtering-Correlation-Id: d65d3b15-9b3c-4af2-335e-08df5f769276
X-MS-Exchange-AtpMessageProperties: SA
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|376014|366016|1800799024|261009221227099003|261021135927099003|261021130227099003|261021133027099003|261021123027099003|261009223027099003|261021121427099003|10067099003|3023799007|13003099007|261026135527099003|261022075727099003|261022105027099003|261022113327099003|261022115727099003|261026140227099003|261026121527099003|261026130827099003|261028144727099003|261102123227099003|5023799004|11063799006|56012099006|22082099003|18002099003|55112099003|20052099010;
X-Microsoft-Antispam-Message-Info:
	046XgNmAvv8/sQxCV3HpEHL+AkJsE1HuIjxEeQ7DRIRSG9dA49pYN+LI74tHRo3CxFf2fvLrs9reSiMk0i1N1OKcrHnx8V/TtXBjnGcAy467SFWd2D9oqDSd2f8HhLnOi/CVDEr8LHZnKMf5xgfYj1IxtKIwErLNt8q4CwH+IE2SJVqTUwL4jND69UuIbDOmA2oLxefBtxtQYbJ1A1OKK+952KR0y40ue4t+BawAPIOq5L2nGfbkVxTKmszJxs8XWmwz3J+1f/p/1Q/zeYg7DEcyQ18QQwOMdi5oK9FgmhFOMVjG/dKETBzQlvsfbIYMbAPloRBXhnBxd/Ce9TjlXm9SpELBPPJprmqTkigilsDUZlnXqlPlV3/py5zZ0J07IaAEEeWNSOkp6KEonE7avaEEKtwPTgQc7XDvWijWmOkNSdCRwNwqSEN6ANa9orkZYrpHIt3UrywszCozCGxOxLAfR1R49D9PKHbnZMvGCg5ntgMLFVkMZUM/l10XV+dvqbyEYOmjdCTsKFIcRatGOEWeyF9RoH+wU0klUFzj6EIzXlps4fFfumqijqU/R+2Hpl/ShAeP9qiMGm6X2fjlpLtsC4USiFNUz8zeVQzbgU8zjzxiERN2lRl+7WcyOGKj
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(376014)(366016)(1800799024)(261009221227099003)(261021135927099003)(261021130227099003)(261021133027099003)(261021123027099003)(261009223027099003)(261021121427099003)(10067099003)(3023799007)(13003099007)(261026135527099003)(261022075727099003)(261022105027099003)(261022113327099003)(261022115727099003)(261026140227099003)(261026121527099003)(261026130827099003)(261028144727099003)(261102123227099003)(5023799004)(11063799006)(56012099006)(22082099003)(18002099003)(55112099003)(20052099010);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?oebDecZ8R7QWqpMzy0gZ30wsIOUUjZyGLB8zgCGxiBeDzXhl22ArEcSKqXaq?=
 =?us-ascii?Q?GuA43iEfF4fYxRQMVEq9JuQYSgOWu8Go7nHeX1chja/RLe57rzNGcd2w6BFt?=
 =?us-ascii?Q?ipYZtUBdlnYGYrxBMtMJjSbBL38/xtqDhDsdWvpM0CUgA46A/SJOH4AelOGY?=
 =?us-ascii?Q?9gjXvQa5+cIPZN1YfjTUcPSX9WbPq/dMGmFacxxavOtOZTGWmnaSd3X2cVBT?=
 =?us-ascii?Q?eL7iqe8SdOm3Xae85GNIlWaOQEVOC1kTC8/6X8a5RRYfhbuHsPDUZO86fQfG?=
 =?us-ascii?Q?Oqrocc4kBoQTzHP2v1kVj6tQDxGw4IMNd/+ODJ5Pd58KCGguXq/SObZ2+PCs?=
 =?us-ascii?Q?fDxvOyXJyc8qQcgb6Ojj5Y5j/h+qBl4OkA5OAyqRnmnHNb5PlEmsxhPRXWI1?=
 =?us-ascii?Q?wHdPUxYDJbc3HH4CM4GQlL+JoPGLvfnjvvRkL4eJDoW8w+5RGJLGVLdQM5+E?=
 =?us-ascii?Q?f2LBmCBMaNLMXqscynV9mAH/ncVPG0bbw0ntUcsOAJ/dFa+TYAJmYUrxK3Al?=
 =?us-ascii?Q?YlPe5/DHrahatuP6uD0JVi9FVBObCHbx/0ohtTGb+K/qGN2rXZ+mQmLnY6/x?=
 =?us-ascii?Q?b0JhLogOyx8mX1Jce3L5zo2XJBZegDc9Y3neUOYKhhcNEs6B3lPqlwiOH9k0?=
 =?us-ascii?Q?zv9EPxd4/13O8CKrMTVTxkNbsYmcXRyE5Ax4qGywO7MUy6HlDP9kHfIaNlGk?=
 =?us-ascii?Q?GR7ayv4oequNphJwjs5v4DJUEZEklvPNe5LbjiKoybFcUXPfirbmQ2KSNdqx?=
 =?us-ascii?Q?XYGn/t3clu5Hons9rGnRvfuU/ySWk1dfqtbuZrp8PM/ZHB+t3cUdtmVvGb7R?=
 =?us-ascii?Q?PcMTZtDYjVfDVjMzNq1cMuvKFXyU7wyWIK7jVw49oGtrIOeKGJHm4vRqsSg3?=
 =?us-ascii?Q?28GlCY+R2D3ht0wO3beyYsnce98g/8nrPI92X0LQEY2+WUjy5A8M7vCW4Wk2?=
 =?us-ascii?Q?kBux1MkrKOLcrI8W91KdstsDoI4GkykDehSaFvV6yROengdHir0hDcediGXx?=
 =?us-ascii?Q?ucr6AkMRc0esLUfhw3JL1wvaOE5xfI5VCCDXFgTuDeSai3B4tLJAwzB2zYBC?=
 =?us-ascii?Q?ikXlDhxwpIkkBjxP9x8nof7RqKsr3ZKsXgAQZ4dGX/WrTVMzblKNSfFCjIag?=
 =?us-ascii?Q?PSSMlSucbg0pAOFgDjWLPC5Vv1kyvh404CwMkvpK8gCSyYPaTBnB8M2N0RlO?=
 =?us-ascii?Q?gNnbQ8VnNhzE+5u+CkkP/yM2wOePib9mqNJ6K4FAlkAWzSo0kgLhq8ZP2Kkm?=
 =?us-ascii?Q?SwXE0zJw1xjhukLAiwJPvsAuV+pt4TQMtwqJNt+8/hzumGkUh7GarTlABxi/?=
 =?us-ascii?Q?B++nQy9SH8i54cM1gpmDchdyNWO5J/9iMyZWRjTVJrZARcX/5Z2S6ciMRNdO?=
 =?us-ascii?Q?tFaZcKTIq4cgyBRrU7d0nD7KBc57LtKY/qyxllO8ukrYQjXamDJuHIplG7wg?=
 =?us-ascii?Q?C6S4bBMTTWbh2iRSk+p32zn81No4JPUOtRr8crDDyqSVwacafbNlciXC/67x?=
 =?us-ascii?Q?btooTn9Bat+BQY0/CqLc1wiVkwqYhmrVjJp6Bf3X14CzVa6x4TTOQReL9OP3?=
 =?us-ascii?Q?1jvxLD4NqdBD61VSv3NG+M7iVlIbXRx6k4mvdMCYE8SZsWNuf9VoRkSczmT4?=
 =?us-ascii?Q?dmSip5ob0NHdyYEHetdqFOOD9DP02VOzyJxB27yt+A+nvOXxZUclvMCQ1W1o?=
 =?us-ascii?Q?L5FYmZkWXcPTmqOVSoW+0OpPxXacmVA3qoq7h7jZC2UCdKUw9XhD2e4d0Bby?=
 =?us-ascii?Q?LyscSjXK4wk7UWuxStJjKSmiCj8Use8=3D?=
X-OriginatorOrg: siemens.com
X-MS-Exchange-CrossTenant-Network-Message-Id: d65d3b15-9b3c-4af2-335e-08df5f769276
X-MS-Exchange-CrossTenant-AuthSource: DB8PR10MB3178.EURPRD10.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 21 Dec 2026 15:24:57.9768
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 38ae3bcd-9579-4fd4-adda-b42e1495d55a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: m4j8wCcSVMa7XwKQH7rX+FqFppU177r37l52pUb8tzxbbY+t0tdJsZksgiCjGbBAVTOOVBTELDJ2a5j0jtYiCYi2yYluUIIz8CKrR2H5YZ8=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CPJPR10MB205057

Only two QEMU instances are available in the LAVA lab, which makes
QEMU tests wait and be unstable. Running them on the CI runner avoids
this.

The container now does more than provide lavacli, so rename it to
lava-ci.

Signed-off-by: Quirin Gylstorff <quirin.gylstorff@siemens.com>
---
 .gitlab-ci.yml                      |  6 +--
 ci/Dockerfile.lavacli               | 17 ------
 ci/lava-ci/Dockerfile               | 44 +++++++++++++++
 ci/lava-ci/junit.py                 | 75 ++++++++++++++++++++++++++
 ci/lava-ci/lava-qemu-ci-run         | 83 +++++++++++++++++++++++++++++
 ci/lava-ci/render-device.py         | 45 ++++++++++++++++
 ci/lava-ci/trixie-backports.sources |  5 ++
 ci/lib/gitlab-ci-base.yml           |  2 +-
 8 files changed, 256 insertions(+), 21 deletions(-)
 delete mode 100644 ci/Dockerfile.lavacli
 create mode 100644 ci/lava-ci/Dockerfile
 create mode 100755 ci/lava-ci/junit.py
 create mode 100755 ci/lava-ci/lava-qemu-ci-run
 create mode 100755 ci/lava-ci/render-device.py
 create mode 100644 ci/lava-ci/trixie-backports.sources

diff --git a/.gitlab-ci.yml b/.gitlab-ci.yml
index bd90fea..7302fdd 100644
--- a/.gitlab-ci.yml
+++ b/.gitlab-ci.yml
@@ -101,7 +101,7 @@ sstate-clean:
   rules:
     - if: '$ONLY_RUN == $CI_JOB_NAME'
 
-lavacli-container:
+lava-ci-container:
   image: quay.io/buildah/stable:v1.41.4
   stage: build
   tags:
@@ -109,7 +109,7 @@ lavacli-container:
   before_script:
     - buildah login -u $CI_REGISTRY_USER --password $CI_REGISTRY_PASSWORD $CI_REGISTRY
   script:
-    - buildah build -f ci/Dockerfile.lavacli -t $CI_REGISTRY_IMAGE/lavacli .
-    - buildah push $CI_REGISTRY_IMAGE/lavacli
+    - buildah build -f ci/lava-ci/Dockerfile -t $CI_REGISTRY_IMAGE/lava-ci ci/lava-ci
+    - buildah push $CI_REGISTRY_IMAGE/lava-ci
   rules:
     - if: '$CI_PIPELINE_SOURCE == "schedule" && $ONLY_RUN == $CI_JOB_NAME'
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
index 0000000..1dc4ba6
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
+        gettext-base sudo curl jq xmlstarlet lavacli zstd && \
+    rm -rf /var/lib/apt/lists/* && \
+    qemu-system-x86_64 --version && qemu-system-arm --version && \
+    qemu-system-aarch64 --version && qemu-system-riscv64 --version
+COPY --from=templates \
+     /lava/etc/dispatcher-config/device-types/base.jinja2 \
+     /lava/etc/dispatcher-config/device-types/qemu.jinja2 \
+     /etc/lava-server/dispatcher-config/device-types/
+COPY render-device.py lava-qemu-ci-run junit.py /usr/local/bin/
+RUN chmod +x /usr/local/bin/render-device.py /usr/local/bin/lava-qemu-ci-run \
+        /usr/local/bin/junit.py && \
+    python3 -c 'import yaml, jinja2, lava_common.jinja'
+LABEL org.opencontainers.image.licenses="MIT AND GPL-2.0-or-later" \
+      org.opencontainers.image.source="https://gitlab.com/Xenomai/xenomai-images"
+ENTRYPOINT []
diff --git a/ci/lava-ci/junit.py b/ci/lava-ci/junit.py
new file mode 100755
index 0000000..10a1a1b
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
+    out.write(f'<testsuite name="lava-qemu" tests="{len(cases)}" '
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
diff --git a/ci/lava-ci/lava-qemu-ci-run b/ci/lava-ci/lava-qemu-ci-run
new file mode 100755
index 0000000..39ef50a
--- /dev/null
+++ b/ci/lava-ci/lava-qemu-ci-run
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
+# usage: lava-qemu-ci-run <job.yaml> [device-type] [device-dict key=value ...]
+# Renders a local qemu device, runs the job with lava-run, fails on any
+# test case that is not pass or skip, on a failing lava-run and on a run
+# without results. Output in ${LAVA_OUT:-lava-out}, JUnit report in
+# ${JUNIT_REPORT:-$LAVA_OUT/report.xml}.
+set -e
+if [ $# -lt 1 ] || [ ! -f "$1" ]; then
+    echo "usage: lava-qemu-ci-run <job.yaml> [device-type] [key=value ...]" >&2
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
diff --git a/ci/lib/gitlab-ci-base.yml b/ci/lib/gitlab-ci-base.yml
index 5666dee..10defff 100644
--- a/ci/lib/gitlab-ci-base.yml
+++ b/ci/lib/gitlab-ci-base.yml
@@ -108,7 +108,7 @@ default:
 
 .test:
   stage: test
-  image: $CONTAINER_REGISTRY/xenomai/xenomai-images/lavacli
+  image: $CONTAINER_REGISTRY/xenomai/xenomai-images/lava-ci
   tags:
     - lava
   before_script:
-- 
2.56.1

