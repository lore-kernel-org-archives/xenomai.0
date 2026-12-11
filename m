Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.72.68
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796992779;
	b=lMi7FXLeBl6joeViaHoKqULMSUiyKPkYzy/3Ajfo7zVztcu8wSgcqz9mAhPf5/JU56Kj
	 DAI29WpDZTnd3M4JSKOcoYza2lnS3SgN6KtYneN/JDaE2CYb+6J9x14BSuP76y+KWVBS9
	 8IN34I5xdXe1KmV4qcf2g1OssfB3f2TdwpzgNlSgnnHjmfkJr58dreVeDaEJPl+fruSRV
	 EnOPXO8ufDFVhKPjJF9V3+NjvPlAkemdkNxqGtFxxTnOqwi2zMxeyOKvEM31hq4xpc7kx
	 y9kiVb+3rmk43U91URhgw8QWQgIZb7OYR65QSGdsOriEtnJPF0maJEF+fDXzDo+PBlA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796992779;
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
	bh=E/Aj+1YrWESrOtbx1CdwHbVky9VjaYN/C1BPyrZEZHk=;
	b=BCHY60iS7oukTTrrj3adtqFxmKrOR1eVCwdE7USqj7rD8kSn7qwzvBUU5qHjO2hR/Tfz
	 pfzxbs5Yaeiv45PCds3VHmUlP4thmjRW1+NPtws2ilpl8mhxxpuCYwpyywZpZZQK/nSpK
	 5o+dUuPNKRY7cuZFUBx6MABfBd6bfHRCnVIGQ7un4k8bU3eUjhSII/b3RNRmPCS5r0VuV
	 KVHjlbXFvCdBFCFta+nyD5DaPDPZJwvmm7Q9+yqkZHJNS455BomwjPV1Fcfj10On0c2y+
	 x75rePNaJeyjG3HonYaBMRil+wBj117AL2FzNy5r7a1E/bFqztjGDd3qIiJjjTKsKrg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=siemens.com;
	spf=pass smtp.mailfrom=siemens.com;
	dkim=pass header.d=siemens.com header.i=@siemens.com header.a=rsa-sha256 header.s=selector2 header.b=EdUAein9;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.72.68
Received: from AM0PR02CU008.outbound.protection.outlook.com (mail-westeuropeazon11013068.outbound.protection.outlook.com [52.101.72.68])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4019B606A689
	for <xenomai@lists.linux.dev>; Fri, 11 Dec 2026 12:39:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4019B606A689
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=siemens.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=siemens.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=siemens.com header.i=@siemens.com header.a=rsa-sha256 header.s=selector2 header.b=EdUAein9
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=qaXMOMDtwzJ9NCGgZxkbSro7VyCdMgy00PPaFnKUJLHu1w5xnf1WmBzcrfT/E/KyTQHpMYNc0ILkVNMOufCggZpRhaAXRah35nKUsuyf5/XfXub68Ry9jYAMDftH5eGrHULsWpjsEbWAqldzt+wVG0U3u4oD9o8u56t0tP7Nx97xG+ir8f/csek7TKkT+EfYNAEh/WnEFmnu6p7YHgIQSL6HskjdqqKhN9QiQ1v2qPopAiv3FM6j/NQahlKZkcO9S+SXRGX7Y0x2W46IUpTc0Ov1aUrE0DLv/Qjz88dJGBEEodlU1rdoskSDcQu4D2QMhnq18pDGG7f/zlMT2PMoyw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=E/Aj+1YrWESrOtbx1CdwHbVky9VjaYN/C1BPyrZEZHk=;
 b=ByxE5VzCZYGJvXGdLAMjB1NPGISxQKXzzQsZkFcdniVGgAsv8F01rcNiSlo+V4vGyHHTO8URae8h3V0+xxVZzwv/qDR+zCxxT0NqEv1RW0J6qtLjRxNWaOj0dl5g1yEtWNBA16HuCjFDeHTrejYZ7Sb6ofpqw25F1e+Z27FAle5yKmXDnhkNBP8Rc51GHF43qAw+Lz3AGGOOuRP3j6pthsTyKCJhyc96mWYqjkH/sBDrSpCoZF8P1huEZQGFrPid5V9t2YV2X+Pb2u6l4ER3zgFpTKckrJUGkErekr61bhVGizxac6w3Z+6jvYZEaZG66rpb4WsEyJj3Jv6B6zmlzA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=siemens.com; dmarc=pass action=none header.from=siemens.com;
 dkim=pass header.d=siemens.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=siemens.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=E/Aj+1YrWESrOtbx1CdwHbVky9VjaYN/C1BPyrZEZHk=;
 b=EdUAein9R+m9H/IFc/sEK4mFqh9OTe4TEaGkRPhB77rjRl9roetiirzjtbDXBy9SH4XTEBy5qZ9X2XcwgffZA8Vae6ZCMkaYPhkvjkqoikqdXCPPB7peAZvUG4bk0t0mBzgm/EEexH1ZbZMFymsmAXv5DHSxBpO3oqdKQapfguH6ioktUMCjH6otvmJGs7TJNKm1MsrU+uZwe7wyHO4fQW6t3fC6QIHsc0klBo+nmt+K69sjSJq5kgMYFud0N05SJcW60DGF+tKXBq/ad1IISFtjbhuHUU1jT/HsXA/snGD/oDUNgYVblzvOJf1chMJRiIju6zTEfFwdhXDgFsPlcA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=siemens.com;
Received: from AM9PR10MB4992.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:20b:3dd::5)
 by DU0PR10MB6107.EURPRD10.PROD.OUTLOOK.COM with HTTP via P2P; Fri, 11 Dec
 2026 12:39:35 +0000
Received: from AM9PR10MB4992.EURPRD10.PROD.OUTLOOK.COM
 ([fe80::5f49:b0e9:d295:22d8]) by AM9PR10MB4992.EURPRD10.PROD.OUTLOOK.COM
 ([fe80::5f49:b0e9:d295:22d8%6]) with mapi id 15.21.0731.000; Fri, 11 Dec 2026
 12:39:35 +0000
From: Tobias Schaffner <tobias.schaffner@siemens.com>
To: xenomai@lists.linux.dev
Cc: Jan Kiszka <jan.kiszka@siemens.com>,
	Quirin Gylstorff <quirin.gylstorff@siemens.com>,
	Tobias Schaffner <tobias.schaffner@siemens.com>
Subject: [PATCH xenomai-images 6/7] scripts: s3-cache: take the cache name and directory as arguments
Date: Fri, 11 Dec 2026 13:39:31 +0100
Message-ID: <20261211123932.568075-7-tobias.schaffner@siemens.com>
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
X-MS-TrafficTypeDiagnostic: AM9PR10MB4992:EE_|DU0PR10MB6107:EE_
X-MS-PublicTrafficType: Email
client-request-id: 5e2f774b-a78f-4dbb-88c8-a1a2fde2a3f5
request-id: 53f1e5ed-115c-44b6-8d6c-08df5783d025
X-MS-Office365-Filtering-Correlation-Id: 53f1e5ed-115c-44b6-8d6c-08df5783d025
X-MS-Exchange-AtpMessageProperties: SA
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|376014|10070799003|23010399003|1800799024|11063799006|22082099003|18002099003|3023799007|10067099003|55112099003|261102123227099003|261026140227099003|56012099006|261022105027099003|261021121427099003|261026121527099003|261021123027099003|261009223027099003|261028144727099003;
X-Microsoft-Antispam-Message-Info:
	r0bGnGDeXd0eFIEN8KG1RVoNKOIbK0Qm/X62EPdzSBFiLMuO2U0ryX8rCYRd2W+SWtzcErfOXkaJy1uAWMi8LqzbYJg9Luw54JNS3rm6UaAIsK4dqvw7CbDbnktot72L0G5VJ8glMfzEH6dAs8n5mzwF8vpIT8DISg1mzGDBk9867H8w+YYb5eT0IZLdQ3aVlrCV7XScIeuE7AYY7rRX3Own4Gwr8HMucZd6wsLS8bY7QbF06aBG3DJNX7fXQnEs25aA1oS+iM7JvPyJgybj+OAdlx/U8WEzWXnk3qUeGhMFSCSvWjaoIFVK8vp1xbBicpiKWdPZ2FGw2tGL341E5yE+J6eWpiFqSiHctAT1x69mqq/oQUSKx/FcWi8CPa1FP3rwafeWFqg52Dp/buL8lpJOCBSeFuVON8h9nRahk+aoEu9zMykH+8QvoTuJQ8Q0j/W718OzVJ4rFSaDT8wCBEJduM0umieCGZoKbRZgY+ZCYdUS9LTDhA0jzYOGlMgmLTlt/HJNOmDbcyZDhoUFNXfYEhKxqX8WvnT7iBXjFdRxVGYdcBGTABa9kaF/IR4nWKbmK+4UDjeUMtmixB5YlaP1/HDPTs+J6BktfSr2mGjyOv3fV4VkzoBnhWVRXyiQEoz98HmMdPZqw6Are109aUc8p5mGlNRqEaDWLRGSQFc=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(366016)(376014)(10070799003)(23010399003)(1800799024)(11063799006)(22082099003)(18002099003)(3023799007)(10067099003)(55112099003)(261102123227099003)(261026140227099003)(56012099006)(261022105027099003)(261021121427099003)(261026121527099003)(261021123027099003)(261009223027099003)(261028144727099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?TSr3SUqt5Zcu/LsBi1gAsbLq6fv3tjqcLkjPHuyHrubEpXnMT+UL5mJkTyvy?=
 =?us-ascii?Q?i+32VLTdc703zjvYI95cVUu2WKfTpH3tuYra79HyGHdNbHQaQtdqi0NOVbDG?=
 =?us-ascii?Q?TsQcTgq14xyRG1HmlLrKsY15/le6BsFHVXzRgnprn+feP87S0StPPUo1WwMD?=
 =?us-ascii?Q?qqK8yVagJ+eS0qZPNHwdKylKY7YsrBwapcX9ViHBCaEBzJFG+2/5CfaxbGUT?=
 =?us-ascii?Q?0L6VbeJCw6SZGfJrEnXyAAnXewTQ6WKXSPKliZoj8TrBb2SVH8yhbol1n71D?=
 =?us-ascii?Q?1Scn1g29oru7N3JVz/xoum2/DTaN1F4vabGAD2ZICt1fYFcS/flp6lHP9pu7?=
 =?us-ascii?Q?H5LEu07Pxx9/+R4lo9D66HvkUH2Cg9Km+NmhiL7c3dzbUMxcyfieZbaldIeg?=
 =?us-ascii?Q?B1cfbFxPNw/ZERhh5I8+DoftvkSqeXW6HYmyLZow0P5QkCIpa5bXZiM5T+aZ?=
 =?us-ascii?Q?LxQEUa96hho3thEnStjD+6BAlCfIEgaiXgsIECTSIGgAPOpztoczrOZojW0L?=
 =?us-ascii?Q?/cSu8qD2O73hiCFXtG1w9VAGQYfnBXhOMrRgIJdAK3EpaUJHCiSpsK2YF5em?=
 =?us-ascii?Q?qt/7T/HOyGkW7xioMvnrQE55onpBeS8qD/VQKQeJa3kS/2XzEEeTfiPClnzj?=
 =?us-ascii?Q?RnSAX/4tILxqqTjgSt6nbak7G4N1LaIGQTIt01+KMM7IKXjekYAC7rcUsgXt?=
 =?us-ascii?Q?jRuzgM8dslsPu0faa4AKCepyElu/5LmMGwNIqAKV7ObIo1huDLsomML9FcA+?=
 =?us-ascii?Q?NzrP8A76/orE7qDn04TDWlgdW2Iy8nCK5hT3nafiQlEyd9634YKSzzSaXjpQ?=
 =?us-ascii?Q?KwVa6m62/v3RddlQ+Z29R30SEmNrWV6vjOVoa8uwY6z7LRq8+4VJtgm5L3Hj?=
 =?us-ascii?Q?ks6/VgJ2ecn69Q1tS5HBFJYHq1hVGzmT/ekcqm1ofl4F9lG8mSAb83och8j0?=
 =?us-ascii?Q?hAbv++roaJwFhjyW2DVp8mjEh/lySBLBn1WZfGL/DglBS5Ah+L1SOWJNF2Il?=
 =?us-ascii?Q?BEAfWHTfbmFJz4A0qghM2UZdOyrxe4x87GptyY36qO3HhTjOIXN2LZfofi8I?=
 =?us-ascii?Q?VV30BayPtkzWSHRAysTRYxqqZ8PbA0gAnDCinG5g8trZBoY3tOVVPfjDtj2+?=
 =?us-ascii?Q?0+EbzodvyEccIxT3re9So8Bxrdq6+TVqC7b/IBXKZWx5ITiapDUbhmm7aaMt?=
 =?us-ascii?Q?JbQsAeJgCZaKxE07ipLzsHMnaNpB2QgiiXUENvpjPWuQrxY20IDX8pS/TI/o?=
 =?us-ascii?Q?WTWJ8rAbje37eMeiJQTtTu9cTHKY84MNDQbQ2Whl4NKVyDtGHl8mlEU9R/YU?=
 =?us-ascii?Q?kHtELusdrMMKBUgBm65d2fmRMTJGkD6sP0vNys5/gGAaOlIkPvsepf54Zd5V?=
 =?us-ascii?Q?P0cbYJm5cxCOTcgCIMuTH9YLx9HBQt0+iqn5oGfLQeZdGfzSsRR7ATJY9lsC?=
 =?us-ascii?Q?TOCIZ9/KY20uL+OaRmf5w8Np3undBdJAnQ4QSpoREy4u+c2ht4rB45sT+NA9?=
 =?us-ascii?Q?TptBsRYo070HKl2m0xqFe/z+/e7j6Miq497AsQOmWIP6eVIk+u5r5WiWpkxc?=
 =?us-ascii?Q?/qCoa5rgPSEyg5eNyqb9TLVDrcRRPOy1sQhdkxo1ChSne1O9TwzZiCkDY6eh?=
 =?us-ascii?Q?TZoGm1VuwdXMrlwdmt4g4aPYrpGJFcFkdgiB0vsgL/qkJNi7dUIHYgTz+o9Y?=
 =?us-ascii?Q?NgMzuRypeUsjQnp7GRF6njnuagXFyfT2Y5UUOTen0FD1qH1r3/pGagsrxRYC?=
 =?us-ascii?Q?mW4a5XbVQfDuuBPWjQHiUJo2acSxD/TkJygHLkOkLwJtK1a+X23MtsRSV9z8?=
X-MS-Exchange-AntiSpam-MessageData-1: LOf3+onwU2oCBmD2miKwSEgr6vgAbllahwY=
X-OriginatorOrg: siemens.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 53f1e5ed-115c-44b6-8d6c-08df5783d025
X-MS-Exchange-CrossTenant-AuthSource: AM9PR10MB4992.EURPRD10.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 11 Dec 2026 12:39:35.7581
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 38ae3bcd-9579-4fd4-adda-b42e1495d55a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 9IJWBzeH74IOoKMUzhTnOGCgBj4th5luoOM/JFuTXGzyLVYTi6e81+ORFCDr9zOO9pYL8Zz7MDvdmRFDuuGdosckBdeOy8ZhfFZlrc7EbdI=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DU0PR10MB6107

The script could only cache build/downloads. Pass the name of the S3
object and the directory instead, so it can cache other directories as
well. The downloads cache keeps its object name. No functional change.

Signed-off-by: Tobias Schaffner <tobias.schaffner@siemens.com>
---
 ci/lib/gitlab-ci-base.yml |  4 ++--
 scripts/s3-cache.sh       | 35 +++++++++++++++++++----------------
 2 files changed, 21 insertions(+), 18 deletions(-)

diff --git a/ci/lib/gitlab-ci-base.yml b/ci/lib/gitlab-ci-base.yml
index 9b3232b..3736110 100644
--- a/ci/lib/gitlab-ci-base.yml
+++ b/ci/lib/gitlab-ci-base.yml
@@ -55,11 +55,11 @@ default:
 
 .s3-cache-restore:
   script:
-    - scripts/s3-cache.sh restore
+    - scripts/s3-cache.sh restore "downloads-${CACHE_ARCH}-${CACHE_KERNEL}" build/downloads
 
 .s3-cache-save:
   script:
-    - scripts/s3-cache.sh save
+    - scripts/s3-cache.sh save "downloads-${CACHE_ARCH}-${CACHE_KERNEL}" build/downloads
 
 .common-config:
   script:
diff --git a/scripts/s3-cache.sh b/scripts/s3-cache.sh
index e4fd024..8d29649 100755
--- a/scripts/s3-cache.sh
+++ b/scripts/s3-cache.sh
@@ -7,19 +7,20 @@
 #
 # SPDX-License-Identifier: MIT
 #
-# Best-effort build/downloads cache in S3, authenticated with the static
+# Best-effort cache of a build directory in S3, authenticated with the static
 # AWS_ACCESS_KEY_ID/AWS_SECRET_ACCESS_KEY CI/CD variables.
-# Usage: s3-cache.sh restore|save
+# Usage: s3-cache.sh restore|save <name> <directory>
+#   <name> selects the S3 object, e.g. downloads-${CACHE_ARCH}-${CACHE_KERNEL}
 #
 # Defaults are built in; each can be overridden by a CI/CD variable:
 #   AWS_CACHE_BUCKET, AWS_REGION
-# Provided by the job: CACHE_ARCH, CACHE_KERNEL
 # Set on demand for clearing the cache: CLEAR_S3_CACHE
 # Any failure only warns: the cache must never fail a build.
 set -o pipefail
 
 action="$1"
-downloads_dir="${CACHE_DOWNLOADS_DIR:-build/downloads}"
+name="$2"
+dir="$3"
 state_dir="${CI_PROJECT_DIR:-.}/.s3-cache"
 
 warn() { echo "s3-cache: $*" >&2; }
@@ -31,14 +32,16 @@ for t in aws zstd tar; do
     command -v "${t}" >/dev/null || { warn "${t} not found - cache disabled"; exit 0; }
 done
 
-key="xenomai-cache/project/${CI_PROJECT_ID}/downloads-${CACHE_ARCH}-${CACHE_KERNEL}.tar.zst"
+key="xenomai-cache/project/${CI_PROJECT_ID}/${name}.tar.zst"
 object="s3://${AWS_CACHE_BUCKET}/${key}"
 
 fingerprint() {
-    (cd "${downloads_dir}" 2>/dev/null &&
+    (cd "${dir}" 2>/dev/null &&
         find . -type f ! -name '*.lock' -printf '%P %s\n' | LC_ALL=C sort | sha256sum | cut -d' ' -f1)
 }
 
+[ -n "${name}" ] && [ -n "${dir}" ] || { echo "usage: $0 restore|save <name> <directory>" >&2; exit 1; }
+
 case "${action}" in
 restore)
     if [ -n "$CLEAR_S3_CACHE" ]; then
@@ -49,31 +52,31 @@ restore)
         warn "no cache object ${object} - cold start"
         exit 0
     fi
-    mkdir -p "${downloads_dir}" "${state_dir}"
+    mkdir -p "${dir}" "${state_dir}"
     echo "s3-cache: restoring ${object}"
     if aws s3 cp "${object}" - --only-show-errors |
-            zstd -d -T0 | tar -x -C "$(dirname "${downloads_dir}")"; then
-        fingerprint > "${state_dir}/fingerprint" 2>/dev/null
+            zstd -d -T0 | tar -x -C "$(dirname "${dir}")"; then
+        fingerprint > "${state_dir}/${name}.fingerprint" 2>/dev/null
     else
-        warn "restore failed - continuing with a possibly partial downloads dir"
-        rm -f "${state_dir}/fingerprint"
+        warn "restore failed - continuing with a possibly partial ${dir}"
+        rm -f "${state_dir}/${name}.fingerprint"
     fi
     ;;
 save)
-    [ -d "${downloads_dir}" ] || { warn "no ${downloads_dir} - not saving"; exit 0; }
+    [ -d "${dir}" ] || { warn "no ${dir} - not saving"; exit 0; }
     new=$(fingerprint)
-    if [ -f "${state_dir}/fingerprint" ] && [ "${new}" = "$(cat "${state_dir}/fingerprint")" ]; then
-        warn "downloads unchanged - not saving"
+    if [ -f "${state_dir}/${name}.fingerprint" ] && [ "${new}" = "$(cat "${state_dir}/${name}.fingerprint")" ]; then
+        warn "${name} unchanged - not saving"
         exit 0
     fi
     echo "s3-cache: saving ${object}"
-    tar -c -C "$(dirname "${downloads_dir}")" --exclude='*.lock' "$(basename "${downloads_dir}")" |
+    tar -c -C "$(dirname "${dir}")" --exclude='*.lock' "$(basename "${dir}")" |
         zstd -T0 -3 |
         aws s3 cp - "${object}" --only-show-errors ||
         warn "upload failed"
     ;;
 *)
-    echo "usage: $0 restore|save" >&2
+    echo "usage: $0 restore|save <name> <directory>" >&2
     exit 1
     ;;
 esac
-- 
2.53.0

