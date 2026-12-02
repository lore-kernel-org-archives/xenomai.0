Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.159.64
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796214969;
	b=gTGz0Is+0xS0jXGPZiucGUINtSAyWENIjf5MMl/VINQep1BCR0cFRDwD2DdVJwbr9Gr0
	 tS2PFbEc7OmN3XK31k/ZGKWKLOLkuMiouSEN6V10FWQ8nHSz+srfSR9rkkJq2f3az8kkZ
	 Z4bg8kyBkVL7s8gfE3D6zYFpETmpTP4cRjPHIfbaDxDluolaZ7KEqTcxhKLk3wf2Loto0
	 3I5d/L+5Sk8kkqAufDIh0W3AQ+Lqcm6iGlI/MKuIT/YCkrWJSuAb76ei8DDSMnWCeBtp7
	 oSKp1OV/paXpS4Y2Gzs2RdDfdaqTlct9uXfgQNVruXh6eZMfNj8ZUBw2WM9IVNIvoNw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796214969;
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
	bh=V4UF+pWucAOSCGfxnynuDRaZSgjv3i6zoXlJh+GbcRs=;
	b=UTubG83Jvg6zeOdW7oXSftMsFJRIBpgC3os3eYs9ch7w1rRISEXrxbK73yfzJhtBuHO0
	 vE5jmlrspxtc2l1R37HrAbJJtKptOUAaBK5W+keb+/idIAIR5/qbDOPt95LcbtSNZjcRc
	 WwC4WCkPiImovUs0cdTt7gJqtc5D0zPDJpI8SOb5YqoXoRIVFvpJvo5sxnoJgDrMEHZ6K
	 vh29PmlqINCxPj7Yrv2pmkt1CPwIwLgvL76NXijK8S1TdOVFbBsnXN9yAzfJCY9Kuf1ts
	 fgKPIhFB5eV54gx2LEjWF3EKtNjEANuHrlbiAINcyl4BgQ2m+aed8Hdfzqg4cisIstw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=siemens.com;
	spf=pass smtp.mailfrom=siemens.com;
	dkim=pass header.d=siemens.com header.i=@siemens.com header.a=rsa-sha256 header.s=selector2 header.b=tDixZUt1;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.159.64
Received: from OSPPR02CU001.outbound.protection.outlook.com (mail-norwayeastazon11013064.outbound.protection.outlook.com [40.107.159.64])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C9712606A323
	for <xenomai@lists.linux.dev>; Wed,  2 Dec 2026 12:36:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C9712606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=siemens.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=siemens.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=siemens.com header.i=@siemens.com header.a=rsa-sha256 header.s=selector2 header.b=tDixZUt1
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=fl2OYOAMkqMuSzQF8S0RDFChEiLxuUB6pEobXjY73tRCb6Q53GI26aRC3wVkEmVt0dADlo6c7/slJxF02QvNG3swBvwbv/xM/TUWAdkNRQyhYPTfBTsFwqDNtiCdTvO6Q99x2Hq+Ei4Co2Qv4lOPv3shy8jFUgIyHxTmscCNd8g9adaHbP2na4M5Nur7EtwsYGSiPkjciuueiPA83S62j+la8G/PcheB/C9R2XMsi0WTZyhGWvbEutSohTL8nesrhQjoXFduzkdMNSZOn4FC1Kjgxk9o4Wkz5bt5jnpgZKHLxh5VFkiBFCW3A2VVtBU1juWnIh8rUNnHanLFI7/USw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=V4UF+pWucAOSCGfxnynuDRaZSgjv3i6zoXlJh+GbcRs=;
 b=p8pdkFs8l2SFbBR8zad6prfsb2nCVpVw5JxVpz1ldP+QWJnFN28xXljakjYLAN6JfSkwt1BJPLJGZJzf6wfFNUKRMtrvz/DRcqbgtYMsAumGNInnx/3ic1TRXt7DOtWmHLUOYKK+jHj/hdXRY/WEHjUooeBJtO9B/HyuJTH3dH5iA1emjxsjkpOk8cLvhgx3Zf0qlqW1LGJxwE75Mk4Lihi7qt9500fBvODfLVKf18punnl4+w1hGDkAW8JgOZMaMyzDMQjwChyDbv0ESS5NPen5sOKQz9Vy854Xw8ozb61JFS/Fn3b7hzB6qK9XfdhJ0udT6N405vYeA1cl9O4BoQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=siemens.com; dmarc=pass action=none header.from=siemens.com;
 dkim=pass header.d=siemens.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=siemens.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=V4UF+pWucAOSCGfxnynuDRaZSgjv3i6zoXlJh+GbcRs=;
 b=tDixZUt1rMRariomqcaTzEfoPi62h7GiaVdO730K4tFbFqqoaLjprikpH+egfg4YkhXi04x53T19EHWGlAknX9tmXRR+Hsm5Nv6KxJ1wJrRcjRvToT80ixnqTrjuO40O8GmrVfcPi7qYVVOZI3fvHPVr//t9sFrsxu7i+BSNjxs+lQQbecZHgo00RQPu4u7Q6T1ngBKGR8SJLCp5XcPXCsq90wavBEtBL4aJswRQOM64FklGHHmc0z4SbPwQNqPqJjSXPTDVX4hN4iuT0fwL3iOMXb37eNJ54VNmH8j2J/H+8U1Cs8rOpQrawzmtye0anuihwDOUoNH9Gy/mg/CEjw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=siemens.com;
Received: from DB8PR10MB3178.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:10:113::12)
 by DB8PR10MB3243.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:10:11a::8) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.4; Wed, 2 Dec 2026
 12:36:05 +0000
Received: from DB8PR10MB3178.EURPRD10.PROD.OUTLOOK.COM
 ([fe80::ae26:d131:7cff:4001]) by DB8PR10MB3178.EURPRD10.PROD.OUTLOOK.COM
 ([fe80::ae26:d131:7cff:4001%3]) with mapi id 15.21.0688.009; Wed, 2 Dec 2026
 12:36:05 +0000
From: Quirin Gylstorff <quirin.gylstorff@siemens.com>
To: xenomai@lists.linux.dev
Cc: jan.kiszka@siemens.com
Subject: [xenomai-images][RFC 0/3] Run QEMU tests with LAVA on the GitLab runner
Date: Wed,  2 Dec 2026 13:35:56 +0100
Message-ID: <20261202123559.582019-1-quirin.gylstorff@siemens.com>
X-Mailer: git-send-email 2.56.0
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
X-MS-TrafficTypeDiagnostic: DB8PR10MB3178:EE_|DB8PR10MB3243:EE_
X-MS-Office365-Filtering-Correlation-Id: ce68a80a-4ba9-43ba-85b0-08df5070d54b
X-MS-Exchange-AtpMessageProperties: SA
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|376014|23010399003|1800799024|11063799006|261009223027099003|18002099003|260925021911599003|260925022911599003|260925021311599003|56012099006|10067099003|261021121427099003|261021123027099003|261028144727099003|261102123227099003|261022075727099003|261026121527099003|261022105027099003|261022115727099003|261026140227099003|261022113327099003|55112099003;
X-Microsoft-Antispam-Message-Info:
	EFyQ+QvSrclyVMznNXp/CiUuI8NWJ2zdJjTz94KcxJvgOX5kgQ0+ARIe5vda5EWbH6KRttA1e9PVvFzHw7eBW64O2HOhmfzIWgyQGkn5BHXwHUs549PtxsvBH0LioW0NKkU3lev41/KrBsGiw0d1yX7LH2TiKGoW45OclVKzz3Fh1Dm3ysmJPsMVodwuzX9FG6GuSPuP8VLYEJTFITqfP/CNeAuU0hWLu4IEHwNt/gnMECdJYbbGTFWVDT3hXkAzIaPpbDoFoiOJN6h+h6ulFnTow3IyUT99ScIQExGeFV/zHpIgx30MOiQggScrWknaBZ0qU5GERfHKdGmeFUOgWGvZdfEyhZQuPx0ZE6N+rn5i+UI9vYEXdY69MYL4dzHPno0lOViFw7X9d7lhpdXYslb4AV3/f9oL2vA81YMHqcgu3R2Z9R6nkMHzXGNAcM23VAvOsupJoTz9Vwh5mFeR1/0nUB5BWs+/+bboJLIK2dkZXRfQPBjX+56qBXTnNvljRT8r4mNjGAn5vpZc4UqFPh3cTy21Pu7sHbGm2WL97OoqUpm0CjBxKG4h63c7Pyu3nUGGp8WzK3i2KXypUKwliaETZDgO/e6fkaXUE1h/6ajEFbEQxkI8X6Hz6rOLfdMu4Va9Rbgg/X5vza8+H9FeMreYnuy76rYVU6t5QwjVnUk=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DB8PR10MB3178.EURPRD10.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(366016)(376014)(23010399003)(1800799024)(11063799006)(261009223027099003)(18002099003)(260925021911599003)(260925022911599003)(260925021311599003)(56012099006)(10067099003)(261021121427099003)(261021123027099003)(261028144727099003)(261102123227099003)(261022075727099003)(261026121527099003)(261022105027099003)(261022115727099003)(261026140227099003)(261022113327099003)(55112099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?fDQp2pFBeCRAPtlRtQ2IkezG7fmldSYIGaiE+HGd75F9vFb/eTBqpucLgAQX?=
 =?us-ascii?Q?JhcpDf4QoECNpy/f8b5OMV0VLQVVy2SKnxftIUPzPLKUiaQpEO00GPFtDCQZ?=
 =?us-ascii?Q?2DLH4m0xTp9lbFcUCf+wqFoNB4S+0kT4q+0Pw6INdwu5ppawFS2CFPBuZE9f?=
 =?us-ascii?Q?D2wHU5ZQ4Am4Fjy444t2kO+9SO8hCA3Ty5YGd261OTtai3uNMizUWE/fEg5C?=
 =?us-ascii?Q?POSLZzWU89ppTkuCrfPXCYzLiTto2QcVQPHftRV/Tpl78EF6WFiMJldqOrvK?=
 =?us-ascii?Q?KfY6Tb0qGF2q8+/B2FEYMxPVphDqQ3IDEw8guj6C6WiYJMtJA67V5BZEMqc4?=
 =?us-ascii?Q?eebyxx70v9cTbCFYlkXSOcMTjmKC968At2fVYfVqdY8xGLxu1RiBaZTFkP9B?=
 =?us-ascii?Q?6zP14nVowWOHm7icYToNP+MjgOg6wiimVeXDs1pj970JBLY5J4Qi2+U7trfx?=
 =?us-ascii?Q?DbhkkaNgWlEx224ogzYwKF17hHd+BCHGK1314I3BOi7EA3a4ggt68A/pxr7I?=
 =?us-ascii?Q?UfWpONnRfDlLfRWl1gIlJxwaTcymesSr52Wic66D5AnJSv5qQRvScLSNajpN?=
 =?us-ascii?Q?4lZH7P6+RodteMnyjtPOJYy6dobdzsrDEq0uHStvWYRfsEg8q/D/wcjCD27k?=
 =?us-ascii?Q?ElCIwtDTV3tFar5x04NPs/eTPyH9EKHmqLyAEh4xbwNdpMXdzdmo6eQvsZLg?=
 =?us-ascii?Q?We3/V0f53GYs76BfA86uWLB2GwKxLzZ4wmY4FYr8g5kuYRXXwVNunPzIzw43?=
 =?us-ascii?Q?GcRolNiRQ6I6uIsSlaj9NsTffdrDzx1Ekt0C2DbnV/Hi1i+G17hVe4gfiFns?=
 =?us-ascii?Q?PDZ3f44R0s/xbN9IPdCu9sqfxbQ4/JtsFFT2fhXZZ3n9CRNHcwnuf+pFJGva?=
 =?us-ascii?Q?T+cekGKL5iV38shJzANtUxKns0woPV3vJLi+QezN1zLIafnyLF8aqnXL571k?=
 =?us-ascii?Q?EyjWwX7oVER4fBZ36rosftCv6In+o39Oav42AzUNmX6ydRpfc/aYMeIwcmNi?=
 =?us-ascii?Q?FxH2E29K5n/I2l7HJNVjOZjuw7FyVNkLofM9eOBfIAcsyldfbA+27GS0ik/f?=
 =?us-ascii?Q?m3VxH1KYqWXqvfBloAq+pPSvANMv0nfce1c7F9pVk7B+86f/sl/Pu765B7Tj?=
 =?us-ascii?Q?51iu2EBU2dJZ+PB4j636SDc8lOSAQeiurtAtbaaXk2H21PKHpboGZW6jg4sZ?=
 =?us-ascii?Q?7W4jaTYYG9ON5x49vOtaIH3rDqlHzobZAtP8oOIU12OnnHLiLw8LQ6Q3Q95W?=
 =?us-ascii?Q?ffphCtK9hxz2CeXzxvxBrWm5lpdmhnoTAgkAwiPrYjS816lT5K7qvS0k/FsE?=
 =?us-ascii?Q?rd39ziENd8FXAYSRr1xshHHLnHA3cUSRzGD012DtKrxyAi9Xw67NapVaJbb5?=
 =?us-ascii?Q?I9BgrTDdp7V+bTruj0dLUtL/lzsVSrYYR8ugpk4CBvWZCHDuDpozkQC4/3fb?=
 =?us-ascii?Q?08ZtjVRiPq4PnvIoBSPCMr2qAj40ST2JUTJUtBVa2uC6zdbTd9X/P6dJr9Qj?=
 =?us-ascii?Q?jcnmbRGI/e2BC/ULwROjoc2uh00tin4Jddr0xZ4a6CNeJTudnPiwODaFBqzB?=
 =?us-ascii?Q?nLUulNftvl/GsGvYqvgsrznsN1ZWIuPFrZEvXhuNNyA4Pa4WOqV4G0sVrqh5?=
 =?us-ascii?Q?eBhm/0Dw5c5sPUq9yK3PAftJJJlCe5h+2Z80srd3Qas5XQiMvTHYhWxaIrHO?=
 =?us-ascii?Q?CIJ0LuvuqzBhQXSEGMboW6+eDqrRcQithgzWAEzKoE00zE4wYmUJcgHH8Mvf?=
 =?us-ascii?Q?UHlA5FA/bjArvjs2LA3RZB2yRmmEK2E=3D?=
X-OriginatorOrg: siemens.com
X-MS-Exchange-CrossTenant-Network-Message-Id: ce68a80a-4ba9-43ba-85b0-08df5070d54b
X-MS-Exchange-CrossTenant-AuthSource: DB8PR10MB3178.EURPRD10.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 12:36:05.6595
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 38ae3bcd-9579-4fd4-adda-b42e1495d55a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 6t4k8hGD5WMlIlKKdhxsbXGeKmyR97jIg2Jd5RZYvkXnurVDfawIjtQXmTyRt9d+foHjvDjUSs1H3IojrVgY5K0dx2Mqj35KGT2kF6Zjl34=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DB8PR10MB3243

This reduces the time waiting for the LAVA workers as currently only
two QEMU instances are available. Also the workers have limited hardware
recources and are often busy with other jobs.


For preliminary results of the patchset see [1].

[1]: https://gitlab.com/Xenomai/xenomai-images/-/jobs/18561897626

Quirin Gylstorff (3):
  ci: add lava-ci container to run LAVA QEMU jobs on the runner
  scripts: add run-local-lava-tests.sh
  ci: run QEMU tests with lava-run on the runner

 .gitlab-ci.yml                  | 19 ++++++++
 ci/lava-ci/Dockerfile           | 47 ++++++++++++++++++
 ci/lava-ci/junit.py             | 75 ++++++++++++++++++++++++++++
 ci/lava-ci/lava-ci-run          | 83 +++++++++++++++++++++++++++++++
 ci/lava-ci/render-device.py     | 45 +++++++++++++++++
 ci/lib/gitlab-ci-base.yml       | 86 ++++++++++++++++++++++-----------
 ci/lib/kernel/4_19.yml          | 24 +++++----
 ci/lib/kernel/5_10.yml          | 24 +++++----
 ci/lib/kernel/5_15.yml          | 24 +++++----
 ci/lib/kernel/6_1.yml           | 24 +++++----
 ci/lib/kernel/6_12.yml          | 24 +++++----
 ci/lib/kernel/6_18.yml          | 24 +++++----
 ci/lib/kernel/head.yml          | 32 +++++++-----
 scripts/run-local-lava-tests.sh | 55 +++++++++++++++++++++
 tests/README.md                 | 32 ++++++++++++
 15 files changed, 523 insertions(+), 95 deletions(-)
 create mode 100644 ci/lava-ci/Dockerfile
 create mode 100755 ci/lava-ci/junit.py
 create mode 100755 ci/lava-ci/lava-ci-run
 create mode 100755 ci/lava-ci/render-device.py
 create mode 100755 scripts/run-local-lava-tests.sh

-- 
2.56.0

