Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.66.12
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796300660;
	b=ZxPVsmO6wyXKtyePNCyJC6fTE4MgRzfScyJBtQfWcF3eo3G+L7y0dwyAkOaOp6jV5Fsq
	 pd7I7Fy/yQAbM5j54RbRGx48X0qtdxtmlfZ/34I6IL1MkNibH/bcYMBvHPJsuo9ROSQ+i
	 U3NdRPer/I8eRw0pozyJd1TovEFaa5zxGmSUwkIo+PFCEUTlzAlJAQbBKnnDes+w2ttI5
	 7HXyqe8P9R49fY0furF4ErpqFJXik5pe8Q3qJoE3DRN+rXFZs8SM90biGaWnlfEBuBv54
	 jPyz8kBm2JqEWVT6VlKiv8qsMGBoOcY+UF0Z4cq4TyUd845cwMBy4m3/1lYnhsr0jkQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796300660;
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
	bh=B8lPIjwL/8KHowVrzE2QQC2VcQPIwe4xglFZw0cMyMA=;
	b=u5BG+Nv0ffvtfk2PL73aCaTNdsUErcUbjOQgrfENnA0OmwPcrW0U7dA9vOSTIwWKOz+y
	 vPoVFCU9LQ3bUOctEbTRIb1Lr5vywalntFdmm90KRZzYHnRkLoa+IH+yQ81l4M3mYPDG1
	 qlxXKlPzre+cKXP7zqVWLqLstY3adLhsZzu7tk9DBgYZRL6F6Bd5rkifovdEhmb4+dOPp
	 7+AQBxrMhPx9b4MzpJyNwlPPkfYj8M+3K/rsACicRm18uACbC6iJAs0RUhi4CjOINuR0P
	 QFbhUSFIstAYNlcjUNeF0BIDM/SIlapyj0GdU4GEH5+Pf5FoiyIXfjsqt2CodvJpv8Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=siemens.com;
	spf=pass smtp.mailfrom=siemens.com;
	dkim=pass header.d=siemens.com header.i=@siemens.com header.a=rsa-sha256 header.s=selector2 header.b=P3C+8JNm;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.66.12
Received: from DUZPR83CU001.outbound.protection.outlook.com (mail-northeuropeazon11012012.outbound.protection.outlook.com [52.101.66.12])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1772A606A698
	for <xenomai@lists.linux.dev>; Thu,  3 Dec 2026 12:24:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1772A606A698
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=siemens.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=siemens.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=siemens.com header.i=@siemens.com header.a=rsa-sha256 header.s=selector2 header.b=P3C+8JNm
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=UU8H05MeIod4AHEdERWqzTZQu6LWeEliiJ1S5KjNqmbX0yh7zbDz8h9NJdegxKkxRmVmbD17xSO440nd9XzJ4VR0yRAXh7XH3ZwnCDXbJXmgzdRFeA5v8Wya1q1iD1Bdhxo3yAuw0cqmepyE/U/AoF0Zg0RH/QT3+dOW2omzTtQJT/oQbZ1EmQvXOIbpMkasnU7ssdVYjpM4vu5izURmqtYlwL/0bSqorxh0Gii+f/o8qNOqLh2VEsA8+tHfMEaQz5WtHiAP4kYwgD+GfkEzIHvCt9cq+imrBDAuhX9AlVU59d5y4V3FvWqjiMu8U7kLeY2+hBBewTPpDPUG2YHxnQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=B8lPIjwL/8KHowVrzE2QQC2VcQPIwe4xglFZw0cMyMA=;
 b=KXTLXPYvNsKtQBfeThAS98uaxTygB9NGVw8dxSxj09cjfM5JCQhiMwr53bdjE5/Kl80xqlwr54od6L5AK1/X37IwnK5JTBThHdWGEvzeHm2Ti97UHZQwJPZtwq72BwSOE1HgNgWovAZD6PM+16v6Pg+ycFjd2tbLjdaqENPzFPUCuAe+vpp2RbBViDFmxb95eO4mTuxEC2KkKg6ST5694KeIRI5XquzWxra8u8mnTXyjRvew9udq3afRaCaQerNcUM/XtVx//S7gBDDirGNgiYOygHmd0bi8JoUQX/O7SdiQpJYpiijjp+RYmJMlqBjNfI5Vq/fHthzKHg/wbRsnfw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=siemens.com; dmarc=pass action=none header.from=siemens.com;
 dkim=pass header.d=siemens.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=siemens.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=B8lPIjwL/8KHowVrzE2QQC2VcQPIwe4xglFZw0cMyMA=;
 b=P3C+8JNm+PuN3lD08a8S47KaFDpjUYwuHLRawjm4caNFfMOCkNpuGhfCDkCrloZdVwNKcJiHH9PHNBXGt+MWUZUnxhUl0dYDNgIC3mDNxxOqGXF4GLBBiENMxdj5d3LGUlHjih4pravinAyW0GtAKQt+MHIx8DCSSdsgxNxBSVbxlVvLO+y8TCVxdm4smv+lCc2u0wp1h8Uhkupwg02LNwUHwYUOPEF4aWa9IpO5GKQ5lK7Z5NXWWwTGNPpsS4ZxoG2dOkXUYF0ddUVQcLHqrZ82xDAPm1ULocp4tNPDg43yG8Ho+ydQ2fDYztOz50sxMOuDXcSeVtKP+nijKKXuYg==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=siemens.com;
Received: from DB8PR10MB3178.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:10:113::12)
 by PA1PR10MB9122.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:102:440::9) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Thu, 3 Dec
 2026 12:24:03 +0000
Received: from DB8PR10MB3178.EURPRD10.PROD.OUTLOOK.COM
 ([fe80::ae26:d131:7cff:4001]) by DB8PR10MB3178.EURPRD10.PROD.OUTLOOK.COM
 ([fe80::ae26:d131:7cff:4001%3]) with mapi id 15.21.0688.009; Thu, 3 Dec 2026
 12:24:03 +0000
From: Quirin Gylstorff <quirin.gylstorff@siemens.com>
To: xenomai@lists.linux.dev
Cc: jan.kiszka@siemens.com
Subject: [xenomai-images][RFC v2 1/3] ci: extend lavacli container to run LAVA QEMU jobs on the runner
Date: Thu,  3 Dec 2026 13:23:53 +0100
Message-ID: <20261203122355.788811-2-quirin.gylstorff@siemens.com>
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
X-MS-TrafficTypeDiagnostic: DB8PR10MB3178:EE_|PA1PR10MB9122:EE_
X-MS-Office365-Filtering-Correlation-Id: 3ff2f77c-173c-4ba1-7dcd-08df513850d6
X-MS-Exchange-AtpMessageProperties: SA
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|366016|1800799024|23010399003|11063799006|5023799004|261009223027099003|261009221227099003|22082099003|18002099003|3023799007|20052099010|55112099003|56012099006|10067099003|261102123227099003|261021123027099003|261026121527099003|261021130227099003|261021121427099003|261022105027099003|261022113327099003|261028144727099003|261021135927099003|261022115727099003|261026130827099003|261021133027099003|261026135527099003|261022075727099003|261026140227099003;
X-Microsoft-Antispam-Message-Info:
	CzFM3qqsxZnuN7bNfg3+Nbw1LenJDaqydWVXGhGmo2LOBa6vfRtUNjV+RwAJMN4WlLf+6XEy+P7bMKX9U2ZOLwWcgsXgeAQ3lD8FJoJ240XunQqnkrNzCjAaCTqFRKtwvJg9r8nIM9/vN2ryv28wAZFjH8FX6QdJjpMaowwAGK93g793qQhrAX0bmd6i9HOPNPcXsfPKBl2yYa10Q9eoxX6yW5/yB8ZSpUx4xvkbQbwye5oKSsoFd9dadX/3JTlzPqJaoAqzCWez633ogyw6GWv3DLEnfgMlFAg+j+RlxBK5BEEErhO6/S6+L+A+lE3XkqKVrN87aieIDoCwuc42wGhf+RpmwVCAOslOmj8VuC+2Ij05Zo5cDhHpuky9KCAqVAL+aaSkls6hIWOLu8twQbaHJ3N93Rme0s50/bV7GHJ2Q0vHLSvRYOTMU1N/WJmgnnpXOT8vwgtlqGhzT01yuCUafPz35jdZvjevC5TEnkQBbg08CoRLhu9vQ5imN3tEFQA+QBmT9lCZ9m5IJfFT0wqQ+vJjR/5out66/vRo7aCWcwkAEjfOCkS0F6LT2T2Xp9bwlqBDrSYIFcgti4iWzyUSqwFi/jDMRwXYqrBics6oLRSQsx4tQmXEf75jpyc6
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DB8PR10MB3178.EURPRD10.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(376014)(366016)(1800799024)(23010399003)(11063799006)(5023799004)(261009223027099003)(261009221227099003)(22082099003)(18002099003)(3023799007)(20052099010)(55112099003)(56012099006)(10067099003)(261102123227099003)(261021123027099003)(261026121527099003)(261021130227099003)(261021121427099003)(261022105027099003)(261022113327099003)(261028144727099003)(261021135927099003)(261022115727099003)(261026130827099003)(261021133027099003)(261026135527099003)(261022075727099003)(261026140227099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?Sgv/tuIqgAuNQX3xFmt3wRr/D1KaxqmxLptKO1DhgRunVJegP51wMObFlll/?=
 =?us-ascii?Q?l5tFQvzZl+V2RyvU59CgRt2y6/8n7q40p1hhwyhVOlcLuL9Biq+KSHmvxkAE?=
 =?us-ascii?Q?wlQll9+AhVLJYCGIdNPmAHGg4d8ToOVD/V2orSqTMH24p9MwE5+nouCOYoQR?=
 =?us-ascii?Q?hTIC280KU0Kl7Cs3h8pZQSgDQrIOsKJPbsmZqv4sH4byuf9YFL2VguiFXgYI?=
 =?us-ascii?Q?eCECZoOcCGdVmXRSoN2dDN2roRkr8geS9b1Nwhr43UgNsy6toCH2c30+I8DD?=
 =?us-ascii?Q?8GQghCW6GzG05QJi/5NfIQkcV2pfb4lqHoB+AWmnTdHNDyPzIt8Ci2aFcSB5?=
 =?us-ascii?Q?EcEHhgBHTusEJA3RHj6qh6a4aU7rjxVuJRVZE+FVKe2BaLWlgRlRbzInbrdr?=
 =?us-ascii?Q?SUEdBuxVBIn4FRxo9yai0AKgZtV8C0imZKdeU1rfod/eSdFRtG4yOo2bHsYI?=
 =?us-ascii?Q?p0mV+uZGJrpIco8TZsrXTHkQsQepK0f+2I+8Bomoo9kfyKJRLG6f7zrfx9Aj?=
 =?us-ascii?Q?GNPJa5NbfyX1CN3OiPJqkeLryy6CXDzWqJMWjaZsR5z0+9GBWdNOposo8Y0+?=
 =?us-ascii?Q?kd3Xuk2BqWwpb+Av5Gc4VwYQ6sAXjavow3wmht6uE13BZpSZ2FOxn5nNBz17?=
 =?us-ascii?Q?+5dDSJfAuSSWI1SJByeDZI5Hm39ns/Hk2hodyITpqlg3l04EZo9W6ueB8ec8?=
 =?us-ascii?Q?xDfKRJmJ8vWT0HvdK5Dg0DTlObbpd2kZOecepU8CtBfNdMTb4whNhm8NJisq?=
 =?us-ascii?Q?bsMam8v6sSlnNWoQGQRpWX6fEVbVqD3X+we/MLQfWn3+dN9Uw3EkmWMPqEtd?=
 =?us-ascii?Q?v5oeKFUg8iOOOhwiT69RfZ71LvbH0cREDLs3RWdCAPm02iL8zFxBhCedqwqG?=
 =?us-ascii?Q?Xnwx/ohPIatt9MX2DKQgvid9PUe/p+yinw7/cO9PjWdJtL2OJd/uMqLgP2tQ?=
 =?us-ascii?Q?Cx43TtVGTK73KMs7Q0ZfgePYZHvHn0SWQt+EaeeWBxYpZ/iJ2Y+LU5D6iCVe?=
 =?us-ascii?Q?KS5DMXeHxLVMiFk/4Abw+wOaTCPN+blJl8kG+impJietipmGdVc97EFDb2US?=
 =?us-ascii?Q?8Kp0+A5TKJs+FEM56rvbgWMTTH3zCt215lnCvimPH/P6LmJODEHYcdoFEoYu?=
 =?us-ascii?Q?0a1+pEzC2MrtE3AX4DTPwnhkEY0P31RYDddC5kKJWSXX8s5TNEwUAQxDOe/t?=
 =?us-ascii?Q?lmEAOCsnRGeU3Y/yNo73/kC3q3QGc+Ta7ZrP+xRSAcKc0ajUx/h1t1I9qKRt?=
 =?us-ascii?Q?TRmalwSpJ8tW4qJzSS/PfGfz16Cj1LCScxcZmKuCg4nd5cS6WWmuKyEdYHIi?=
 =?us-ascii?Q?f54b5nKNqG35VnOS7Q49jhQfkpdqwYbckMM84+skkNYN50HUIn7upZUhe3ZN?=
 =?us-ascii?Q?NLy5VbNU17k2uUXCpypkVOoUda/iCVsxnzwqyxCRIsbxXfACNVZf8N/NlgvW?=
 =?us-ascii?Q?DxtDYHLsf7YHp1DmR+V/o67ek5LoShYQPjCjbew8NA0geS9DZSVAJFid5so1?=
 =?us-ascii?Q?0OLzmUQdNJ0c1KInzca7sxrVT8GAlchg8j5z3gbDRsBqouGCw4ysO6DHNJcu?=
 =?us-ascii?Q?DsIdtgi4163JG76lSRtyzQ/jhXxbVIxR2JySx9Xlwdblx4JQhMbX/aEx1bh3?=
 =?us-ascii?Q?UUXIbG5rtpPcwjZZ0WWzTGpRGIYjw0w/4RZyAKuKHUgRtjfBwabIo4IRoPOV?=
 =?us-ascii?Q?OwYQZf0ySKXTQnMcOyOVmsOeFQOo+Dzw4hTAM0EX2lszUDguIkYrnsztLw+E?=
 =?us-ascii?Q?VBht65z6OfzzkdxgxKMJ1LHHURNA5wo=3D?=
X-OriginatorOrg: siemens.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 3ff2f77c-173c-4ba1-7dcd-08df513850d6
X-MS-Exchange-CrossTenant-AuthSource: DB8PR10MB3178.EURPRD10.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 03 Dec 2026 12:24:02.8704
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 38ae3bcd-9579-4fd4-adda-b42e1495d55a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: l548D6GLY5VnGZwWBCwFYRN8Dh1hjC3Q3pIwx7xhVEny+vT+db6m9ocUvbDknMxYfl1El1RwbHtKIjlBJ7V/QX3rGZzUPttu4ZohCP0NYBg=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PA1PR10MB9122

In preparation to run the QEMU test directly in the pipeline to
avoid the bottleneck of only two QEMU instances in the lava lab.

Extend the existing lavacli container:
It is now based on the lava-dispatcher image and keeps lavacli, sudo, curl, jq and
xmlstarlet. In addition it contains lava-run (lava-dispatcher), the QEMU
system emulators for amd64, arm, arm64 and riscv64, the LAVA QEMU device
templates and a small wrapper, lava-ci-run.

It runs a LAVA job definition without a LAVA server or worker, fails on any result other
than pass or skip, on a failing lava-run and on a run without results,
and writes a JUnit report.

Signed-off-by: Quirin Gylstorff <quirin.gylstorff@siemens.com>
---
 .gitlab-ci.yml              |  8 +++-
 ci/Dockerfile.lavacli       | 17 --------
 ci/lava-ci/Dockerfile       | 49 ++++++++++++++++++++++
 ci/lava-ci/junit.py         | 75 +++++++++++++++++++++++++++++++++
 ci/lava-ci/lava-ci-run      | 83 +++++++++++++++++++++++++++++++++++++
 ci/lava-ci/render-device.py | 45 ++++++++++++++++++++
 6 files changed, 259 insertions(+), 18 deletions(-)
 delete mode 100644 ci/Dockerfile.lavacli
 create mode 100644 ci/lava-ci/Dockerfile
 create mode 100755 ci/lava-ci/junit.py
 create mode 100755 ci/lava-ci/lava-ci-run
 create mode 100755 ci/lava-ci/render-device.py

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
index 0000000..c321cc2
--- /dev/null
+++ b/ci/lava-ci/Dockerfile
@@ -0,0 +1,49 @@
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
-- 
2.47.3

