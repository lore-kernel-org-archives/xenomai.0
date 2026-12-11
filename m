Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.70.39
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796992786;
	b=r/MHRnvZJCgT5/Stt4P6Q6HnOFQe6dOj6nLiBT43vb6/J0KWvloQ5NnVzVJEJNW5KpiJ
	 +VaqSg4pw/SiLDN9DYq3Nnqa9/u3t0G/6YNFVMF6RcL+EK3KmrJPRCgzJP4bAu7mnccHl
	 n8yIQ/1AiXITi1qQShDGMxs/TORF8Mrp/gko0tvnmAEb0ajBJf4NY1g5Gfr8bU2swOkAh
	 2fOAvgCpySrPbVxbFckeQ9rANKyy36LZOGECKgLr6mJOhPZch1M8Ulkjt8GTLSH9CH+o/
	 oi39Yqj6D49HJYfMxd1ng/QMY9Y9nnj51zFkX2BCRMC4SL8BWmemJUa0HNTjuPhq34g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796992786;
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
	bh=BhZ0r2Vqrr+4AR6KzeDpKZrRqAqcyZCHMs+N5olDvgc=;
	b=GijaA3SZl0a3q2f4hMyB/bW0x7H3gDSNtLN4enz/yVt1Xch2VroUs/nji6khq8bN5WZh
	 6uTypvYH90SL0zg9PVGNMAB5WrKXpxpumsnrGfuOnZsc+/dHvxW6ggIzg2XshA+uE2sUX
	 mnRwVRNUrDIRbFothpVCW2OkOY7ZwJJV/TMn12/BOZdgcbkbHrWWaf0JYwTbZ1ZfZYxTg
	 ogfpJATVm7w2VbgDUFHbtm3qk5Pyrv399phRvPvqzryeELRsxZnZCvZjhdMCh2HYspKYR
	 Yk5eqMZJ9Y83g04ApnPOgbYZNYIm6YTTzMNXQkSThbAzXWf24p+P9a1lEHF96Hw8iyg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=siemens.com;
	spf=pass smtp.mailfrom=siemens.com;
	dkim=pass header.d=siemens.com header.i=@siemens.com header.a=rsa-sha256 header.s=selector2 header.b=oVdBn5Ur;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.70.39
Received: from AS8PR04CU009.outbound.protection.outlook.com (mail-westeuropeazon11011039.outbound.protection.outlook.com [52.101.70.39])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9A0BF606A31A
	for <xenomai@lists.linux.dev>; Fri, 11 Dec 2026 12:39:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9A0BF606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=siemens.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=siemens.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=siemens.com header.i=@siemens.com header.a=rsa-sha256 header.s=selector2 header.b=oVdBn5Ur
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=fSH1zIk4SN2QctdQ6JQ77bvgPXuYROPpqRgHIL3Dw7aEVhwbFkwr1If+RaXjlpfdp8I9CHdQXeguDKRP7bdmhvs1tf0WBYeLEGEW2xpPVM1S0EnDOioQQl1wd6HSFwFmSE5Jn0NyqMBATLegCQFcaStYyeqFvx4zq+nbfsQXmfin5yInymh0VWAopCEXA481XNDSvr966AAUodYF1Nq2khrUul7Rn3GQTqTJyDXSRywtajqcWIuu6jsTqprYD2iW7V36Q0Ix8WTbeazHMwK8UUy5it8mYUZ29i2lNw7W4LMEIcPpgkQ/yWyGMhz0VwD4oQ6C6cmaPF8fN7S+lBrtyQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=BhZ0r2Vqrr+4AR6KzeDpKZrRqAqcyZCHMs+N5olDvgc=;
 b=sfw/L1Q4Ty8DCqlwX1fJs7VExQ+hGUQt8uoVADRiqm6J7AiqPALm09JEvX3sYyuclhtP+YsNHG58OXxod7fIOdiUg1jtW/yVcnX/5V7d7s0/S2CON4OlrpJdelO2D+aXv17TaJCU00o3ip8nRF2OVNLJG8l2+GUxD+U6PHK+8foR99/LUpSCUwL1CzVLlQ0qzUArbp/JH/6Nu8PSJcgPr/NE0Pl31+SZ4piwvE8NKCALolDnKc8LvtcagpxxYwjF96m8ZBcEIiSnc70yxkdYRrfpJ4VFaRFotS6CDeIvhxUIBjzKsySMSVngpivqVzNrTzRv9yN1jikBDYvBvwin/Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=siemens.com; dmarc=pass action=none header.from=siemens.com;
 dkim=pass header.d=siemens.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=siemens.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=BhZ0r2Vqrr+4AR6KzeDpKZrRqAqcyZCHMs+N5olDvgc=;
 b=oVdBn5UrmpvbkdIuJK2O3SxrVzuJS/4pXJEL6UiX4sKXvrCSSxMVcxQdCrK1IjueLF8GuZVF9tmCQc9iGjxbpJNai7EwRvJyVLMUeukiqm4KLS9QRHSitWxFdlGAYBmQN2K4yPflWzHou0EQDOyXnf8+N6n5VvqXMkqdtVGk8g9p9r56O2JiWJ/jZJ75pVRXzxPyN+z9AGM+upOHCYrGZupwA2wcfJFO7gosvuBRB7gRAkJ9z2UHrE5HKSCgsToQh1GzGYwQGXmih8WfkL3FOuLNc0yXV24Bb0cHR8/XpwSN8LWE/gB8CZEBLfJjHIBnbT3hvOMoXVFCzUnpB2KEag==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=siemens.com;
Received: from AM9PR10MB4992.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:20b:3dd::5)
 by DU6PR10MB782191.EURPRD10.PROD.OUTLOOK.COM with HTTP via P2P; Fri, 11 Dec
 2026 12:39:40 +0000
Received: from AM9PR10MB4992.EURPRD10.PROD.OUTLOOK.COM
 ([fe80::5f49:b0e9:d295:22d8]) by AM9PR10MB4992.EURPRD10.PROD.OUTLOOK.COM
 ([fe80::5f49:b0e9:d295:22d8%6]) with mapi id 15.21.0731.000; Fri, 11 Dec 2026
 12:39:38 +0000
From: Tobias Schaffner <tobias.schaffner@siemens.com>
To: xenomai@lists.linux.dev
Cc: Jan Kiszka <jan.kiszka@siemens.com>,
	Quirin Gylstorff <quirin.gylstorff@siemens.com>,
	Tobias Schaffner <tobias.schaffner@siemens.com>
Subject: [PATCH xenomai-images 7/7] ci: keep the ccache of each build job in the S3 cache
Date: Fri, 11 Dec 2026 13:39:32 +0100
Message-ID: <20261211123932.568075-8-tobias.schaffner@siemens.com>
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
X-MS-TrafficTypeDiagnostic: AM9PR10MB4992:EE_|DU6PR10MB782191:EE_
X-MS-PublicTrafficType: Email
client-request-id: 600b7ac3-e7bb-4209-801b-27162ca3cfc8
request-id: 147a6ae9-fcba-4153-73fc-08df5783d1ec
X-MS-Office365-Filtering-Correlation-Id: 147a6ae9-fcba-4153-73fc-08df5783d1ec
X-MS-Exchange-AtpMessageProperties: SA
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|23010399003|376014|10070799003|1800799024|18002099003|22082099003|55112099003|10067099003|261026140227099003|56012099006|261102123227099003|261028144727099003|261021123027099003|261026121527099003|261022115727099003|261022075727099003|261022105027099003|261021121427099003|6133799003|11063799006;
X-Microsoft-Antispam-Message-Info:
	C0Bflim1pl90tLA6KVmDFgSW1/wQJNgwItPmSU5WZEqlO5UNMV65CFqwT0E9RncLGgklGUTd+ztlDfJE7UKsp7YFu8Qu8MefjrV724t7FGUyKcqWe8GDhAunEHVMknS4FLWcqfI04LzjuYAaE6vmwh8Cv0LAXQelL0jytWtwTPjd5v7VAr1Pt7Iak6ZYBVh51laCHO7c8Zo3ly4YyTtENaG15gsF8fv+3Whf9WN92EJHCPcVNXZ9S/ydzmb8s89DCgU9bT3+SRmnohsCOzlNPQ7NRrK11omDP7O1uW1+FDIhhqjsWB2nH/KqRncXGkDwH8ZhTTvOMHvdg0b/u2K1HOT/gWfuZfEUQghf3v2PfVziZn1yD8HJ4csGaTh6MH5uiSF+t2slWpPQIkH0b0SFXtQr/7xIKKBdkwarTm7Tt2bXC+gTCvHG8bgRCN33MwOYfURbk0DACOTLwIBHbUcHjncnll3Mxt89sMcxGs09Cd3LpCztNMKxeeuvQf+iqVhFBRqoCz9lni5ZP0DCZ9KqRAqpuHZzLIwQ72F5K1AWgyvEWQD3urHFlCC46b4D+8XndoRgvENXJAtGJ/CExeHLES1iTUnbSH5ewMprtyuMHgxDnJzyQDallVRd1Wv7dMaFP1qYobRJk5/bNfYJQLZ7NNi9Rtv5R/diGrTtXjMj+vs=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(376014)(10070799003)(1800799024)(18002099003)(22082099003)(55112099003)(10067099003)(261026140227099003)(56012099006)(261102123227099003)(261028144727099003)(261021123027099003)(261026121527099003)(261022115727099003)(261022075727099003)(261022105027099003)(261021121427099003)(6133799003)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?H6xC8f0ZOrwR8hLxdz1qnTsijqWQQLDeBqLYJjDp1JXoXR/OXv7uIvfNFIOe?=
 =?us-ascii?Q?fnTuosXzslSYSnj4ABtojSGIZJ8nxngFqEPzPeRnKs9KpuD/niTBmN96RoZS?=
 =?us-ascii?Q?1lHPjSuWwdbQwgEc3TDowlthHbwBLt56zuERelHYtAKzNpmYZMqb0zv1zqgp?=
 =?us-ascii?Q?69czpWoHYTiHB10JCzYsPGtD2AsZ09f6Tl72KRcPJGtbEzkcU1MCP/Z0x6Kg?=
 =?us-ascii?Q?cdAxT+oxjuMld6198xzDsp+yj/b224KC2/wXT4CBBPhHlMgqn2X6FxH4a9Dm?=
 =?us-ascii?Q?pvM2GuLrdALPUGIbSaVIQjttDoxq5vwIU5+x+xS6JTrV9Y5sTZo3oyAcp7//?=
 =?us-ascii?Q?YFliJcBzfL14tnlqagswu/V5ROSUGWuJW5rhiZ3DYt9d3ybLe+o2tssytvdt?=
 =?us-ascii?Q?KtV/02Iu09Wb5pgCL/9Oram+Dkb8FxYbwVnbDRCkalTiBwXJfmQr6Zt1ycJB?=
 =?us-ascii?Q?TWwAGzHz5Pmn5Kygd0DcOydmpu58s5sgLosHQZE5DrpSZ5ocuExwlrtx+siY?=
 =?us-ascii?Q?+HbIfMLfqjCn4mYXu0LdteQDnmVG2bnXNfBI70vDdO7u29fBJyPHr0EwciQu?=
 =?us-ascii?Q?tSJn+WkSZXRnqm+++MonCFjw4Ucy39Fu0O57E2RhcUBnU5SdInUWolAC3Cfu?=
 =?us-ascii?Q?e3cchHmNxw+mFBC1rYkKG3xMwfGSSuTKcJxvYewG5znV3sjGWbomVlJCrTb2?=
 =?us-ascii?Q?36nWL43zdwfxlnyggxZO5u1tvtG9e7pZBfekJ2YM7KOz99XPF3DfaUXtIHJg?=
 =?us-ascii?Q?DI8zPMKzDlggRuL/sIgO2mY2MxqQ8ABZlgekwralMjGOgjat0r1djvL5+Y0p?=
 =?us-ascii?Q?EhqgUepWoFYRNIEkIDPn6evf1mlg7olOQbd4YzGDPQrkneuNZ9sBn50XvneR?=
 =?us-ascii?Q?CA480pUbprTvaiUilbnmyZm7/WxnjETESt+B4/2XBVcv+c6c5rkEdHpKX77Y?=
 =?us-ascii?Q?0IfdOiOwHAvZhiHROUaHqF+iBcfSgCSjwlrlSV6y67zcj/lkgB82HPXK0/Ye?=
 =?us-ascii?Q?z2Mage0q/s0RKtYhdP6CYufN1Jh+Una8CkvFD/GIvda6cHNYhoTBdAuZ4AUz?=
 =?us-ascii?Q?NF3ynLifvWILFz5PyuKYSrKyEEfWaelV4/+S4GYyJbWYiMszcSyivHxF9PFB?=
 =?us-ascii?Q?xD8DDGG4fo00r/i+gKBp5/xcXd01i/44IHx1eUF2wnd9661Ty5ek1DFr6ByN?=
 =?us-ascii?Q?0fCh09Cg6BqLXLL/qliAYQy7SGg+3Gn/MbWMfMJZnICMmYdHI5S9W5UnsIQ8?=
 =?us-ascii?Q?T1hNWkHbcNAGTqGofpXolSoiYu8JHZZF/zVrJ8FauO8Tlf8B9+7aih/sq2pY?=
 =?us-ascii?Q?dPOIQFAZkl9LFSiE9vCdkTTFNkGtGdivk9poal8N8mA3+OibuYL0484eBpGp?=
 =?us-ascii?Q?k+C5DlK3WSHjwo+tR4cAwB6Z3VvZBBqXnmhkUoByUyNArxmzHghc4I2F1Oj+?=
 =?us-ascii?Q?pRTdtedkNqZrAdg7d6YwkD7FZHE+VRT2xAXLFTjSzakOqPXQJZUsKa/Pf2k4?=
 =?us-ascii?Q?hgbuNGA8hPBvN/tslRLTxH3mMWKiXaa6VS1bLq7fW4qROy2xRXH++ZuU+2gv?=
 =?us-ascii?Q?aRq7u79ZzTPgU2D+VxhFwCJQ8kV8ssz9+C3mW9veg7LKlO/CphGjWf6dfPap?=
 =?us-ascii?Q?H0CK5zPPZrTLHm/PzQEFaJ/hYkexHFTLli3MlXIgRfIKsknvDOQCOAuFctuV?=
 =?us-ascii?Q?MmGMwAaPPNQhO4FABJHHkccwjCH744Y8JqvjMVZHmSSOkFQZZob+QGavlqjB?=
 =?us-ascii?Q?HlaGEgWzi77Am/t4inR/mTNPAr5DzxntCa7p5ltxkkI77zzN/aS4HBPbbv4H?=
X-MS-Exchange-AntiSpam-MessageData-1: K82p65EJEir8QUMVO/abjC/T+E1OLDLDGbM=
X-OriginatorOrg: siemens.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 147a6ae9-fcba-4153-73fc-08df5783d1ec
X-MS-Exchange-CrossTenant-AuthSource: AM9PR10MB4992.EURPRD10.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 11 Dec 2026 12:39:38.7574
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 38ae3bcd-9579-4fd4-adda-b42e1495d55a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: n1tCKnyPMGyV+t6/RcZFCvZHkGZwWfOa/s4Ow+SCfHKGFHIBWrZHDFDRqasdzJhOY1I+gaC2qjYbOmczO/ZVnjsiUVar7taQAHEjVhaSSTc=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DU6PR10MB782191

The ccache was below build/tmp and lost after every job. Move it to
build/ccache and keep it per kernel source and build job, as each has
its own objects. sbuild compiles as other users in random build
directories, so let ccache create writable files, restore their modes,
and ignore the build directory in the hash.

Signed-off-by: Tobias Schaffner <tobias.schaffner@siemens.com>
---
 ci/lib/gitlab-ci-base.yml | 4 ++++
 kas/opt/ci.yaml           | 2 ++
 scripts/s3-cache.sh       | 2 +-
 3 files changed, 7 insertions(+), 1 deletion(-)

diff --git a/ci/lib/gitlab-ci-base.yml b/ci/lib/gitlab-ci-base.yml
index 3736110..af885ba 100644
--- a/ci/lib/gitlab-ci-base.yml
+++ b/ci/lib/gitlab-ci-base.yml
@@ -56,10 +56,14 @@ default:
 .s3-cache-restore:
   script:
     - scripts/s3-cache.sh restore "downloads-${CACHE_ARCH}-${CACHE_KERNEL}" build/downloads
+    - scripts/s3-cache.sh restore "ccache-${CACHE_KERNEL}-${CI_JOB_NAME_SLUG}" build/ccache
+    # sbuild compiles as other users in random directories below /build
+    - mkdir -p build/ccache && printf 'umask = 000\nhash_dir = false\nbase_dir = /build\nmax_size = 2G\n' > build/ccache/ccache.conf
 
 .s3-cache-save:
   script:
     - scripts/s3-cache.sh save "downloads-${CACHE_ARCH}-${CACHE_KERNEL}" build/downloads
+    - scripts/s3-cache.sh save "ccache-${CACHE_KERNEL}-${CI_JOB_NAME_SLUG}" build/ccache
 
 .common-config:
   script:
diff --git a/kas/opt/ci.yaml b/kas/opt/ci.yaml
index e5e1909..d945c18 100644
--- a/kas/opt/ci.yaml
+++ b/kas/opt/ci.yaml
@@ -27,6 +27,8 @@ local_conf_header:
     # CI rootfs are packed and thrown away: skip fsync in dpkg and the man-db trigger
     ROOTFS_APT_ARGS:append = " -o Dpkg::Options::=--force-unsafe-io"
     IMAGE_PREINSTALL:remove = "man"
+    # outside of tmp, so that the CI can keep it between builds
+    CCACHE_DIR = "${TOPDIR}/ccache"
 
 env:
   AWS_ACCESS_KEY_ID: ${AWS_ACCESS_KEY_ID}
diff --git a/scripts/s3-cache.sh b/scripts/s3-cache.sh
index 8d29649..f030958 100755
--- a/scripts/s3-cache.sh
+++ b/scripts/s3-cache.sh
@@ -55,7 +55,7 @@ restore)
     mkdir -p "${dir}" "${state_dir}"
     echo "s3-cache: restoring ${object}"
     if aws s3 cp "${object}" - --only-show-errors |
-            zstd -d -T0 | tar -x -C "$(dirname "${dir}")"; then
+            zstd -d -T0 | tar -x -p -C "$(dirname "${dir}")"; then
         fingerprint > "${state_dir}/${name}.fingerprint" 2>/dev/null
     else
         warn "restore failed - continuing with a possibly partial ${dir}"
-- 
2.53.0

