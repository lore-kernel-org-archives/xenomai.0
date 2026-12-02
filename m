Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.70.54
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796214970;
	b=lr0PbOmvJ9kLF9t+HAZgphW7hw6tmXqq7orqG273GUJRVoNEEOvIugSK89/LzJOcaXnx
	 q4HWpAb4l/wHEYofWDOchvjCYz2wX6S/qUVd574fZPCjPK6FqzxhknNdmbm4jx09sH2km
	 c27Bz7zyV54Mgh1dGLirx1sHdaXzltAmR4ucqE7KG3l0aVSDXtjxMVqGNA6WqT5JOeuQ7
	 dnzpFjrwNRAMT1q6f/xQerDnAEboY3uBNIyuQ6sLM3VijSlVnXa/P044IwVZ+h8Icnpek
	 PHbMTaxIjadQb/gR8XHHxZvcyYlebDGaLe10kMesiJjB12ZpIjdr8iO5x5OSokOsKgw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796214970;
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
	bh=SFZoqHsGwTAKHOCny9L2mZdqX1/WNCEcKA7ucgJ2y3c=;
	b=YwXScTngZL6Z+WKqJ+Cv8XvUidsqOvDiThceVBTFIRe3LCCcRo3d8DAVmXzIgZ3cbPLE
	 5tfrUw8rJSl2sUEibIZqJJKbAQlSZwV7ccWYWQdiRLAuVCGPXmoJdh1L9U0Ta8LW228h8
	 HyhM1+Hc6BCeuPYRJGeStcuksmZoq6xeG8PfAWBAYXG/rp/e3X8waSbiI7BoUhqrUYKpf
	 +Df00WC5Gfd+F0UZUIf/LDz9x8wQ9hAPwEPPlFXskBEmJ1rnmbHAK+Lt5zCS9z+OjlGfo
	 ThT/hSq2l86F4u/90JDaVdJu38cipB/QdhBZaIwgesETWA/U8IxvBH9LWPUT34KWWgw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=siemens.com;
	spf=pass smtp.mailfrom=siemens.com;
	dkim=pass header.d=siemens.com header.i=@siemens.com header.a=rsa-sha256 header.s=selector2 header.b=OGzzjTyT;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.70.54
Received: from AS8PR04CU009.outbound.protection.outlook.com (mail-westeuropeazon11011054.outbound.protection.outlook.com [52.101.70.54])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 52A2F606A322
	for <xenomai@lists.linux.dev>; Wed,  2 Dec 2026 12:36:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 52A2F606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=siemens.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=siemens.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=siemens.com header.i=@siemens.com header.a=rsa-sha256 header.s=selector2 header.b=OGzzjTyT
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=KtizjpeXUzygArIPFsSmwk/Eo6b3IvWiaJLhRVhjZtCPPuvl4GMm87PK6rhlnPETo6tmn9aCvFhS3OY+NTvSdCn+Nsbz8w1v9PyBn3fAMH50QjVSFatRSiIFrujpYXiRShhXrKKvU7zDSV3qKfVK0BeaHhoKPGQkHSQWHox60jjDeNLko19+Mm3SdxL9sCUPNlNBFQ403EbFs9L6KUDrd8i1uOkb044x3U2D7+bHKxd95kk1ybkhrBPOYV8lzvL6+PFBaPKEAtch60xxEVjWi6qBlRudAQyy5uWM8JQVZz4KkAN2T33SKkc+8to9FNU70CKXurjvN4od9tjEuvU83g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=SFZoqHsGwTAKHOCny9L2mZdqX1/WNCEcKA7ucgJ2y3c=;
 b=ONGrx+3RKBlq+v01aqcY6X+BAMLMSxyIMq9TjZDkPnCKI5PM+g2nSZ9dTL3JvKzMzVAOW2JjqHRi0ILtWRUIowu2bJkeryYaTzFrigAYg/avD6xKl79qUbvdJ7aM+MU5mTCwjWJdDU40MdWnCZU5V5u/rprZKAdF3Sht4UQz1lD6cK5BLa5FOf6jgaSaJlqYtwjfGWVyStZkV2yQQ7VBCRVFv8AH/Rv7ED4cJWCUi0OWe0Q0MQCILKZ72KQD/MmsdpiddsyqOo/3q3aX2GeG/YncViCUMd579b0izE0KsPBGphVRTKiitfFtdwmAQxRuZ5CeOUovVYzQ94mPG7vZEQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=siemens.com; dmarc=pass action=none header.from=siemens.com;
 dkim=pass header.d=siemens.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=siemens.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=SFZoqHsGwTAKHOCny9L2mZdqX1/WNCEcKA7ucgJ2y3c=;
 b=OGzzjTyT3rG0xR4enbGjCd+JDOiITdUZvDDSYtlklRgdhXbf5s9htQlJSTuPe3oTNRXLJd+G41hNcur67D8NZHJP6s0QkoHItMRHaCAog5RzuK5u0dO+IN0prMjT4L7Y5fSbmQEwqer91ZwjCqsejYr36dgw2XoS8WVZU429GXXcw/eZ3qwGBW71PhBzvaxjJ7uQ9LTm5E3w3Tvgr0QFDQ7Yz7PCleNIjLfK07mntCqe8BAeuPASIMma7i1VeGjJsguYd9sCQdL23KL4S+FkGRRrsUa5F2/nYrX33MvD/YZ9ZSnZqsRbjNX6CCuiixKFWn3C1SOQuufljKBhVvNEgA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=siemens.com;
Received: from DB8PR10MB3178.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:10:113::12)
 by AM7PR10MB3351.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:20b:106::9) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Wed, 2 Dec
 2026 12:36:06 +0000
Received: from DB8PR10MB3178.EURPRD10.PROD.OUTLOOK.COM
 ([fe80::ae26:d131:7cff:4001]) by DB8PR10MB3178.EURPRD10.PROD.OUTLOOK.COM
 ([fe80::ae26:d131:7cff:4001%3]) with mapi id 15.21.0688.009; Wed, 2 Dec 2026
 12:36:06 +0000
From: Quirin Gylstorff <quirin.gylstorff@siemens.com>
To: xenomai@lists.linux.dev
Cc: jan.kiszka@siemens.com
Subject: [xenomai-images][RFC 1/3] ci: add lava-ci container to run LAVA QEMU jobs on the runner
Date: Wed,  2 Dec 2026 13:35:57 +0100
Message-ID: <20261202123559.582019-2-quirin.gylstorff@siemens.com>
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
X-MS-Office365-Filtering-Correlation-Id: 6b0263cb-93f9-46fe-1752-08df5070d5a1
X-MS-Exchange-AtpMessageProperties: SA
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|366016|23010399003|1800799024|55112099003|20052099010|5023799004|261028144727099003|56012099006|11063799006|10067099003|261009223027099003|261026121527099003|261026140227099003|261022115727099003|261009221227099003|261021121427099003|261022105027099003|261102123227099003|261022113327099003|261022075727099003|18002099003|22082099003|3023799007;
X-Microsoft-Antispam-Message-Info:
	bnP6DIg4wwZ9a4wP1mQErTNzLjX8zGOYt4nudkNIecZPeKo1Vnhcb65TOP+taN5S9rMRNZlDcNMNV6KwfZYwll6JhZYPOOINKN0G06q4O46qc5qiBht49YAi8Fae6BPB7reu0JalGoMB29mRkKxOIit8BwgmITLZrgwxLsOQN5cfV5jasVzyRTbZg7HHGIKpxr+JJmg/jVGjkrsGm72xD4dvho29uT+ZLL7ijXjUwCnGAZ/sTK/AxUBcBZZoYjceqnq+5I4V/SQ3Msb/N0fW5J0HxtDSsCCdAepy/1CZ+D1Q4zceGrv+P31JCDtbQbGBRRsYA0f/9Rovdqgenvc2v9RcWFkCpvislzK2Yp1Jpj3TqmY8NBg3m9fG2o4nZTMJeBXGq9uU3WzVBBiKXiPaUnel1ks2s6Z3QCG6GizdCyEIeZfFce5rzUaBISigdL8FBGa0XuOcm8KkzgSg5QdPeuaJxt6oJgOpjcwT2uXaSlqxMCOi49YEF5LtdWI5ypoVqOxPMG5hkP59GResZdbbkp2tVvxbKzzo/xp2B5piioa8KOlP3oOJ124hpJ57npa60MA4P83wWWFj5xxECakgCJQSZytat6YgKtrg5qTWxMPebPfVIvk1MF//DItcrCiG
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DB8PR10MB3178.EURPRD10.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(376014)(366016)(23010399003)(1800799024)(55112099003)(20052099010)(5023799004)(261028144727099003)(56012099006)(11063799006)(10067099003)(261009223027099003)(261026121527099003)(261026140227099003)(261022115727099003)(261009221227099003)(261021121427099003)(261022105027099003)(261102123227099003)(261022113327099003)(261022075727099003)(18002099003)(22082099003)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?vUpGkc9N3lpMZePJy/08qt14j8oOCO5/vAyrkpGikTiPzMmHbCwoulXqCqAq?=
 =?us-ascii?Q?dGGIn94lSzfHmIXZsymaELM3OI5QSlClpFZLKvkTltDG2EpdRlJON49VqooW?=
 =?us-ascii?Q?0UTaSKYjIDRBZyD/vPqaWW6vHO+kHVmLkwDpAzZ0m8k7QKdM4Tu6zeRf4oHY?=
 =?us-ascii?Q?b100OjxVpwioA4W5nvAiaquagmLOctTlKl9lChB75CWQ4CBBM+lGVFD9Nt4H?=
 =?us-ascii?Q?mbH2lRZ1xFpatvFeZGjgOdCaIm43nSJZt0Om3+TnNTHlP1FwTuJSsZGJte8d?=
 =?us-ascii?Q?ME26H5jN3VNnKGelW1iGK4X9YjdZp2e0TXEgnECTAC25QiNCqWxQyOmHqGHa?=
 =?us-ascii?Q?25U9V3b2GC1iAYdNjVAP6szldDCU92sTCKiJler0YFSGpNqACyYL9+0imKYT?=
 =?us-ascii?Q?lPfoPutUs+expm+S50Wb+ZqemI6uRS9Vnj38SKGC6BcnZRikKlIQuUT+d1o6?=
 =?us-ascii?Q?wXyKWwYBPUhLsfeZaZab8lIOYRJgSVeklQYLua0mm20bzFqyMAFsyjeOdIoM?=
 =?us-ascii?Q?tJ3jRoiZ1TYLjra3Uyb1vgnsFvpQmbkTCtESCi+o7kRv0OLVA/zY3fHaxZEm?=
 =?us-ascii?Q?2y/8hf7P2oDoEVeNfXSVd/+qx3ChyfnDkrUef82gWtw9+u+fmk+QDUkc4sUr?=
 =?us-ascii?Q?X/iQlmy6CdRIPVQ8Fdf7W2SMiEQpkQNTw/fYSf7WxWAJkgN4qvs5p8cyyofa?=
 =?us-ascii?Q?6RjbQaSLTlaLFrODJQH3qrgkA8cXnmRISUl2V9TUnOoJQUng40LtrVO/75ZP?=
 =?us-ascii?Q?o9lb9O4VX/+Q0IPFku9mgx4FGJkPRXFcRl+z2o/UQx0Z/EZ9tZkX7a3vfRc2?=
 =?us-ascii?Q?5DUMxt6CHx6Q8b879Fyw2GLiNPNR0jvoghnEuH5DyuGBwy8+fbmJuDzRsrl0?=
 =?us-ascii?Q?nsPFOUKbN4zXRfcju4ycwSogyfzQ+ymhDi8k5KeXeoetK15A+yuVf1W6rjMn?=
 =?us-ascii?Q?ZbQzvaeXBJ5MH5/ABO7MUdZnE+8RDhdi2EZxwk18jtHNM6IYw4kALm8KmfjK?=
 =?us-ascii?Q?hGh3vWiNdb7NM6WvTnJNrY3fzbMN9A7t5d9aVjqpzNHUgV+VX7Gf5zruGmiN?=
 =?us-ascii?Q?rMBVXkTsv9UxpVkX6FUNiQ28RmbKr3N1dTqGBu9IS78MyngIpHoqFPHfWMld?=
 =?us-ascii?Q?OchG/D7XEXUxeQzp0c11Ev9iK0b8LPAtdGwJf1yiymJxtfxXjooEJEtgo2AY?=
 =?us-ascii?Q?+E5/id5rd3H+QDmvD60LYcPFvEKDgLJJhACm7dR0uGrX+DyvwLY80c/BdxX6?=
 =?us-ascii?Q?FUzLsKQXLGQFr/BEBzaJ71gtoMdsY2FcTdVnkaMNp316pxqtX289T55xM+vX?=
 =?us-ascii?Q?+1KFn888mIGQH6z2/EmGe1d7lrtnb8OFiiMqYlrMzq0RWBGmIkEBxWh3jmFe?=
 =?us-ascii?Q?ErSDm4oY0+KaJYy42pa+gq2KsSJunJE/vgN636O42ty0a7vfw6LkFfyyKog7?=
 =?us-ascii?Q?R4h4X3qVtjx5iXchDxCzJvOIzNh8f8C1rmvpIhIO8I9lE/tguYqf15d6DGdL?=
 =?us-ascii?Q?L2yN43dGzRm5iA4d2SaALspg3EA279aKo7pNrP/W0qs0eH0xqrVI9FeK6AMZ?=
 =?us-ascii?Q?KWSOPhMYFl7NAyJMH877Ry/p6S04cenveip6yrX9nz5DDzvXjel99cYvUldF?=
 =?us-ascii?Q?cME6q3109XXTmdlSVCjai8p6qvczPl2WHyel+IGTEHKr0qmoNQzk+aSSKqxv?=
 =?us-ascii?Q?pqnxOSc+FnfCn1iqIVcQpGNrjXqpCcHPDeTk50Sd7jA5oF6Y7x5cLewlIg4S?=
 =?us-ascii?Q?81g3jxoj55VLqcWFN4BqOMyxD5EH/bY=3D?=
X-OriginatorOrg: siemens.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 6b0263cb-93f9-46fe-1752-08df5070d5a1
X-MS-Exchange-CrossTenant-AuthSource: DB8PR10MB3178.EURPRD10.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 12:36:06.4230
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 38ae3bcd-9579-4fd4-adda-b42e1495d55a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: xAN0wVEDNDuVUStl8eDBH1WrMMfYitAS3d+p23h7WbcWdjzKtqRHpBCIRcIhN2vk4BTxSEl7YX3BWwBbGWx8BxQR4d5Eop3O3ZTg12VdzQE=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AM7PR10MB3351

In preparation to run the QEMU test in directly in the pipeline to
avoid the bottleneck of only two QEMU instances in the lava lab.

Add a container with lava-run (lava-dispatcher), the QEMU system
emulators for amd64, arm, arm64 and riscv64, the LAVA QEMU device
templates and a small wrapper, lava-ci-run. It runs a LAVA job
definition without a LAVA server or worker, fails on any result other
than pass or skip, on a failing lava-run and on a run without results,
and writes a JUnit report.

Signed-off-by: Quirin Gylstorff <quirin.gylstorff@siemens.com>
---
 .gitlab-ci.yml              | 19 +++++++++
 ci/lava-ci/Dockerfile       | 47 +++++++++++++++++++++
 ci/lava-ci/junit.py         | 75 +++++++++++++++++++++++++++++++++
 ci/lava-ci/lava-ci-run      | 83 +++++++++++++++++++++++++++++++++++++
 ci/lava-ci/render-device.py | 45 ++++++++++++++++++++
 5 files changed, 269 insertions(+)
 create mode 100644 ci/lava-ci/Dockerfile
 create mode 100755 ci/lava-ci/junit.py
 create mode 100755 ci/lava-ci/lava-ci-run
 create mode 100755 ci/lava-ci/render-device.py

diff --git a/.gitlab-ci.yml b/.gitlab-ci.yml
index 51da0ed..1b0bdfb 100644
--- a/.gitlab-ci.yml
+++ b/.gitlab-ci.yml
@@ -105,3 +105,22 @@ lavacli-container:
     - buildah push $CI_REGISTRY_IMAGE/lavacli
   rules:
     - if: '$CI_PIPELINE_SOURCE == "schedule" && $ONLY_RUN == $CI_JOB_NAME'
+
+lava-ci-container:
+  image: quay.io/buildah/stable:v1.41.4
+  stage: build
+  tags:
+    - build
+  before_script:
+    - buildah login -u $CI_REGISTRY_USER --password $CI_REGISTRY_PASSWORD $CI_REGISTRY
+  script:
+    - buildah build -f ci/lava-ci/Dockerfile -t $CI_REGISTRY_IMAGE/lava-ci:$CI_COMMIT_SHORT_SHA -t $CI_REGISTRY_IMAGE/lava-ci ci/lava-ci
+    - buildah push $CI_REGISTRY_IMAGE/lava-ci:$CI_COMMIT_SHORT_SHA
+    - buildah push $CI_REGISTRY_IMAGE/lava-ci
+  rules:
+    - if: '$CI_PIPELINE_SOURCE == "schedule" && $ONLY_RUN == $CI_JOB_NAME'
+    - if: '$CI_PIPELINE_SOURCE == "web" && $ONLY_RUN == $CI_JOB_NAME'
+    # keep the image in sync with the scripts used by the test jobs
+    - if: '$CI_PIPELINE_SOURCE == "push" && $CI_COMMIT_BRANCH == $CI_DEFAULT_BRANCH && $ONLY_RUN == null'
+      changes:
+        - ci/lava-ci/**/*
diff --git a/ci/lava-ci/Dockerfile b/ci/lava-ci/Dockerfile
new file mode 100644
index 0000000..e5fce34
--- /dev/null
+++ b/ci/lava-ci/Dockerfile
@@ -0,0 +1,47 @@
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
+# Standalone LAVA dispatcher for GitLab CI: runs LAVA qemu job definitions
+# with `lava-run` directly on the CI runner - no LAVA server, no worker.
+#
+ARG LAVA_VERSION=2026.10
+# commit of the tag LAVA_VERSION, checked at build time
+ARG LAVA_COMMIT=9c1b4c2c679667cbf252ebb9658c6de4f27ccefa
+
+# Device-type templates live in lava-server, not in the dispatcher image.
+FROM docker.io/library/debian:trixie-slim AS templates
+ARG LAVA_VERSION
+ARG LAVA_COMMIT
+RUN apt-get update && apt-get install -y --no-install-recommends git ca-certificates && \
+    git clone --depth 1 --branch ${LAVA_VERSION} https://gitlab.com/lava/lava.git /lava && \
+    test "$(git -C /lava rev-parse HEAD)" = "${LAVA_COMMIT}" && \
+    test -f /lava/etc/dispatcher-config/device-types/qemu.jinja2
+
+FROM docker.io/lavasoftware/lava-dispatcher:${LAVA_VERSION}
+
+RUN apt-get update && apt-get install -y --no-install-recommends \
+        -t trixie-backports \
+        qemu-system-x86 qemu-system-arm qemu-system-riscv qemu-utils && \
+    apt-get install -y --no-install-recommends gettext-base && \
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
-- 
2.56.0

