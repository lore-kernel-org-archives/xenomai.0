Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.130.68
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796992766;
	b=gSdbdHeUxU5VubmIecM5vEJiFmKhJt5EFXP1Ysf6e1Q4HySz7NU+tnxJ5oqc4gcl2/ZU
	 SjEHUa7/Gt3rZhrYxWzFR4h14LzLcbawqqJf11Fa06VmWjoK7TFZndN8JAB+VWP5YFMSj
	 recy/TqWuuKKd4P63Xkt/JXarXX7WEcmeVpkXa51fLUVjdqaxlwVIwNIUyfEW70/JkLF9
	 iFtEKCFPrzYE+w6qC/cmk8C+08n2O4IVNZjYLBzrdH+17gUisZow+QcUzUlr9JlC8Orsx
	 QAdMaBAbNU3JIMj3JjFgbajwdaZek1t2amdmO0bZQ2O5+a7tXeKjvsqkcajyXRisDKw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796992766;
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
	bh=lP+lxlu7Pxm/h9t2JQpZP/mETrYhXTh4mPf0Vmy2kzs=;
	b=O3D1ITKtZ1ZRdhfDaFsiC8qnX9bm0BsdORcjKX6tWte34DynUMsye0PDYz5/AaBslBru
	 IVN8vzbCvF7AckA4CYjKP6YNrPqvjUq0/EZz0xbrv3WbAFt+1db9ZK4HTRs2IjcQxTScA
	 jabgr0PvrWaw2Vt2C9c/ofRw/hPqvGm1XHtVHdVE5Cy5DGiC7fO3CUF6tLbtdMJKlVFjO
	 OPQClZibajaTpBv+VPlMvDldByi/cHXsq4gWRuYUdH2ERW+X2WjNhm2H6Cb1Y9PWgl70R
	 7UvPJlLm3rR0VNTS08YX3DYqrq8Ym3wCcKJgCOEZXh8DgVSWKKLuySVkGmU3eT/I1kQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=siemens.com;
	spf=pass smtp.mailfrom=siemens.com;
	dkim=pass header.d=siemens.com header.i=@siemens.com header.a=rsa-sha256 header.s=selector2 header.b=i+4B3hQH;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.130.68
Received: from MRWPR03CU001.outbound.protection.outlook.com (mail-francesouthazon11011068.outbound.protection.outlook.com [40.107.130.68])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BD97F606A695
	for <xenomai@lists.linux.dev>; Fri, 11 Dec 2026 12:39:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BD97F606A695
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=siemens.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=siemens.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=siemens.com header.i=@siemens.com header.a=rsa-sha256 header.s=selector2 header.b=i+4B3hQH
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=fnOb6MtWkVyUacrlIZsCGiMjOUW6f13sO80VsY0bsGWJzC9Xfcr7uFIQNObputUhYogXkPmDouRUOBRPkteXOCKNv1HXATZRvG2YskGUyHhY+Nawl6l2FX7eypYBoOUE8CD0L5lp0MsHddW/NRaiSkOGaw9wm84/XcgfWPZNKFLOut2gdBRFIsll2pNHbLphiBjp9um2dTzhT7l66mKfB/cVQVrEsDj7RLtep8Cw85l055Ez/8NMgPcPoVV7ncgYCNcEiss1L0LQylGWYQ1qr4C1eJ16ec/vULSEft+iB80VBr/uCZuo16SMDzz+i/+FBTx2VlvdqyWo0Zsthb5dqA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=lP+lxlu7Pxm/h9t2JQpZP/mETrYhXTh4mPf0Vmy2kzs=;
 b=owKnFArqdiyCyNsx22tZxLDznLHk4VQdetE+QPjcAQqDpYrjm7+T5dXaQDgpbgpe+6eIwQYtLtDxqxltkbvNh9y0ZJBB/aH8j6AUWK4HMqKurq/e17j3fjggpISGE+NBfiY1N1W2WBdC3Zuj6jy36Bbwu7oTDj8YK2NYPb1jy4IBp0z6OZ2dDq/im9toNtUky8tlroEtICdyVXQpOOHuiiaa9ecRbbqtduSil/oHiXjl3HfbeXhJzNs8lAIHbtTAN2bixTC9I06sGDtl6FnS2qpckjLYB7XXkxP9UqxxtftJIbx1sIRRE5P8ZxPdanD5xBoKD8gByPhIl2s9bEbeig==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=siemens.com; dmarc=pass action=none header.from=siemens.com;
 dkim=pass header.d=siemens.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=siemens.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=lP+lxlu7Pxm/h9t2JQpZP/mETrYhXTh4mPf0Vmy2kzs=;
 b=i+4B3hQH4VQ54BP8hcELDnrd429yUPKnW8YHRL2W+iiGb/0Bs+/Ss870TaR+EuAiYQ2aBbOugZTq7qkebWIeiutaU3SO/UOJdGYdV4MXtx74f6l9kGJKSyD7fui4iH9/ExrQglMWUYBfPJjTaNJtF+VbRTTXWCOTUe8Asn/GC4sfWjXTpXUU1JnjnjH8/yeWgRa8QfKptrC+JFX/ewSXoWLFNCOKE5t7CQYKaGLjWSJB8/FyiYVs7dAEAmmqnCq5CMwms5IhG9wZ1BWFTlquYw7hcJNYcuX/X3rXlferZrARxBdbPubdYIfrIgX6DXmKrj49SviHOQwjP5cEU0HTVQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=siemens.com;
Received: from AM9PR10MB4992.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:20b:3dd::5)
 by AMDPR10MB992317.EURPRD10.PROD.OUTLOOK.COM with HTTP via P2P; Fri, 11 Dec
 2026 12:39:21 +0000
Received: from AM9PR10MB4992.EURPRD10.PROD.OUTLOOK.COM
 ([fe80::5f49:b0e9:d295:22d8]) by AM9PR10MB4992.EURPRD10.PROD.OUTLOOK.COM
 ([fe80::5f49:b0e9:d295:22d8%6]) with mapi id 15.21.0731.000; Fri, 11 Dec 2026
 12:39:21 +0000
From: Tobias Schaffner <tobias.schaffner@siemens.com>
To: xenomai@lists.linux.dev
Cc: Jan Kiszka <jan.kiszka@siemens.com>,
	Quirin Gylstorff <quirin.gylstorff@siemens.com>,
	Tobias Schaffner <tobias.schaffner@siemens.com>
Subject: [PATCH xenomai-images 1/7] ci: print the sstate statistics only with SSTATE_DEBUG
Date: Fri, 11 Dec 2026 13:39:26 +0100
Message-ID: <20261211123932.568075-2-tobias.schaffner@siemens.com>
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
X-MS-TrafficTypeDiagnostic: AM9PR10MB4992:EE_|AMDPR10MB992317:EE_
X-MS-PublicTrafficType: Email
client-request-id: 383c0831-f18f-4738-8162-edf2c42be4d9
request-id: b5cdbe38-f061-43ec-15d9-08df5783c710
X-MS-Office365-Filtering-Correlation-Id: b5cdbe38-f061-43ec-15d9-08df5783c710
X-MS-Exchange-AtpMessageProperties: SA
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|1800799024|10070799003|366016|376014|55112099003|56012099006|10067099003|261102123227099003|261026140227099003|261022113327099003|261022075727099003|261028144727099003|261022105027099003|18002099003|261009223027099003|22082099003|261021123027099003|11063799006|6133799003|261021121427099003;
X-Microsoft-Antispam-Message-Info:
	ZlGseLJkpGVILJ62MOZhmGXNVCTAXC71dRk5JkdX4/z+NAwW9lJa/Y3FLTQ3PxKCdFpGr8xDvs44BhlenhURVa/tuZGnhTcBTecXP05LXuvSh3x6dB3eLI7JuDwNFu+ccm9dL4o+KCZYJF+1KYU3gNLFO23S3fUCbiXUB+gMCr5dr3BRuSO8ut/rpLPAMFz3xMwilwX0Ht2SyCAKUcDf/L9edYE1+HdYbaw2aMU5TU5hbMEbR62eiQMoaHxnjSbRxAsz7ymMw9cufRlQn0kZsU8rgkLd7Bo2u5uH7AIl26F0k/I9QUEIrIVJCV2MT7zS/rfVbSZlMBJtV2Qagx9B6ADUr+kK45r2cOU3ajDgEl2PQgYY25lc7ZDGppx8j7DoJhfMj2grf16z19oPehf9xi/tTxz9gNcosPaeNJoLf/yoWqCDMqRMJy6Lp6usUnKb6e3xEILMHRDz6Ia7gNH8eIlzVyfAKYvmqJ9Djl6zrvITNTzdTmPsBFRKp1oZwkfnGlRVaz2Hrd033PWvjjeYe8LcGoFdIjXPWeqw72M+RoRtQRc103YlqIkByDqeUQyqQOABxleAXnyWOrbOkvi47aYRC3SLu3AHBqbH12IneC8vtYIisWYfMp2UK7ikzlVGQxJxQ6rRfDB1gTwygXTSG39WouKfwt2fVNxp/XO7N5w=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(1800799024)(10070799003)(366016)(376014)(55112099003)(56012099006)(10067099003)(261102123227099003)(261026140227099003)(261022113327099003)(261022075727099003)(261028144727099003)(261022105027099003)(18002099003)(261009223027099003)(22082099003)(261021123027099003)(11063799006)(6133799003)(261021121427099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?/gIHkBscthXNSIMq0cw/YKhxH7hETbZVQ7ClV/RiEm8N8XgbVE2J3HRx/dWT?=
 =?us-ascii?Q?d8EdA8SD6m8L2FkHdB89jbqwUHoNUdtkPr6g+0Yj8ytEgzf8SGc8Pv0e9V2L?=
 =?us-ascii?Q?c+bA7FrEX0gUiQ2aICbyw5/AmWUpJ0A/UVG5GpxP/f+d9I6cdV9xocxf3n+6?=
 =?us-ascii?Q?Rvv8Qxun0orH6ee3tSHfIglDtte5xEWs41tETtoLMpy6P5Yb+XmO+hJu7RrN?=
 =?us-ascii?Q?HerO6re2+9UJIyuxwpcnJoU2aXs1ZFb5i37HLjG0z4+I9m9FrxCyxx+hJMWD?=
 =?us-ascii?Q?LrQyZLf5pp5bzAMgWVz4BacXN7v9AElENrxQfEOC+T2ciPsv9F4KDNHAMD1K?=
 =?us-ascii?Q?q6vSghr/OD6hi/ztDUAj26umDx9jTNt0Rn2vHKQtF+9NTIzVfMuPhIRnYyGY?=
 =?us-ascii?Q?7MbRiSzlHuhHZN/DX+uzRf203gd69QYFNjx6mMJhSy0K6b6sFVC/0u2JNfHg?=
 =?us-ascii?Q?soYyzYbm9lymhc7KoJsZQOxcIwL2ywMSiTwP0pi27/bVluCELkloTmNth5uv?=
 =?us-ascii?Q?jGWPN9yedInVLXwDRwoKJdW5ynEL4oRT9SJ7+Lq1a63J4SYvc28jax6q2hvq?=
 =?us-ascii?Q?hyaMvTXuhjfWGfIEtdaH0N116B8Zj91+kX8uc5T33WEmE52yFxuBD8XwN58T?=
 =?us-ascii?Q?2eUs9Qe8P+1VvKJb1ShIv/pjUawabpVNM2TRTVtL8oaGPi8+CJFbv2A9VqYZ?=
 =?us-ascii?Q?o8gOrltVWBG1UFyX74IPtNcPrbVu4V4s4H49Rr5CuWikigDoixNm65sojjjf?=
 =?us-ascii?Q?FgINBmtCxDDornxp9LoIBqgm5Q3nsoy+V3zDqokidPH8UrTu2D8Fl3SZCHY7?=
 =?us-ascii?Q?eozI20fcnDiN3CZOGAM2Ny+iTIaqwacid/rE6hN2xByi4T2JxnSTFjzpzARk?=
 =?us-ascii?Q?nEF27Lgo6dhDlg0FSYSFhNl69UnoNaYJkUVm/nscuDLzmnr+AKd/tv9WOR0b?=
 =?us-ascii?Q?b69tGXYFtuy3iKyKbWLlcSV8UgnEzAWylvCCINhABu4F6y5ocUJxZWUlOduY?=
 =?us-ascii?Q?Yzx1cuNi/8RAejMtDY6wp3AaoWsPsQiAZ/d++4jx8TksXIfpwFKXfXNSKpsG?=
 =?us-ascii?Q?ecMyGX3sVEEUJYTmNkzp/Oo6MStcX5JeT3msGL9IXBm2YNTzDt8USGnSqwT0?=
 =?us-ascii?Q?ez4AKSnJPPceMAWz1QGPP1Niv5oZO1Vbjsoy4a0CwgHM6y3DE4iEtzE1/GDz?=
 =?us-ascii?Q?24xHHI00zvspZPHsD1655rItk7UT18MzyBsJTHAY/YwCJzOCL3BiyVCICj4F?=
 =?us-ascii?Q?hy4Hia66+IMxJasKEKtWI2nTCF0XTvg8OCT1ERJb0Ysq4mGPDq87M2/xZ73O?=
 =?us-ascii?Q?qwizlmso0pq6b74cvz2jjLyDzMCr1aPGN8gYKijQEzNgQBPGAL57+EEvAHEx?=
 =?us-ascii?Q?txdGz/znVIiq20itHHJ3u9yUiSj3HQOrkj8Z86sODG/t9ilE1MtDwzJ2zLx7?=
 =?us-ascii?Q?rQSa5+SirjQ5wopv/Ngolv9x8shy36gpkETvnFpzFnjUCRvVF4l8S3OXy4MX?=
 =?us-ascii?Q?fHn0i8gfqtfV/wqaH0w1O0C/5miATnlMWYEdAJEEw00yneqIquq3jGZkO7Q1?=
 =?us-ascii?Q?BZXkWodbXdrfJmFv78QfvuBmMQnTpFRBEd3jK9pWRAQ+TVvUYZIg2bOF2iDH?=
 =?us-ascii?Q?ATob4k8rUQCVATlf1xDK5vjxvQ4dTMc02P6I5iIMaULrrcV2OAixEVZi2bAK?=
 =?us-ascii?Q?yqmd90NF+xyQF0AeGkopzrhoamBcrv0Bq9GzqDv7RMY64JKjp998n45T2XLG?=
 =?us-ascii?Q?315aRFG7EbnkWOiRcJoG2FJAD9lB9mFmPx1+iO/YD2f14nYYKmWECuYWfbXs?=
X-MS-Exchange-AntiSpam-MessageData-1: BDhsohCE/37Oxr6RbPj6Q70YLON35XVfdls=
X-OriginatorOrg: siemens.com
X-MS-Exchange-CrossTenant-Network-Message-Id: b5cdbe38-f061-43ec-15d9-08df5783c710
X-MS-Exchange-CrossTenant-AuthSource: AM9PR10MB4992.EURPRD10.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 11 Dec 2026 12:39:20.6107
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 38ae3bcd-9579-4fd4-adda-b42e1495d55a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: VoAK336V+u0ejcrlJUUHV6UQkN89zzcrPeEMJIGr2Atv7xu28ClrHNe7vUVcnkuir3vChIc1lk1RjCUPAHiACqz8FoNUOjdq/7Z4qxwtpQM=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AMDPR10MB992317

Every build job ran isar-sstate info on the remote sstate cache before
and after the build. Each run lists the whole cache, which takes up to
3 minutes, and only prints statistics. Run it only if SSTATE_DEBUG is
set.

Signed-off-by: Tobias Schaffner <tobias.schaffner@siemens.com>
---
 ci/lib/gitlab-ci-base.yml | 4 ++--
 tests/README.md           | 1 +
 2 files changed, 3 insertions(+), 2 deletions(-)

diff --git a/ci/lib/gitlab-ci-base.yml b/ci/lib/gitlab-ci-base.yml
index dbc3e26..ab44ba5 100644
--- a/ci/lib/gitlab-ci-base.yml
+++ b/ci/lib/gitlab-ci-base.yml
@@ -37,7 +37,7 @@ default:
     - kas checkout kas.yaml
     - echo "=== Prepare for sstate at ${SSTATE_LOCATION} ==="
     - ./isar/scripts/isar-sstate clean "${SSTATE_LOCATION}" --max-age "${SSTATE_MAX_AGE}"
-    - ./isar/scripts/isar-sstate info -v "${SSTATE_LOCATION}"
+    - if [ -n "${SSTATE_DEBUG}" ]; then ./isar/scripts/isar-sstate info -v "${SSTATE_LOCATION}"; fi
 
 .sstate-lint:
   script:
@@ -52,7 +52,7 @@ default:
   script:
     - echo "=== Upload sstate artifacts to ${SSTATE_LOCATION} ==="
     - ./isar/scripts/isar-sstate upload "build/sstate-cache" "${SSTATE_LOCATION}"
-    - ./isar/scripts/isar-sstate info -v "${SSTATE_LOCATION}"
+    - if [ -n "${SSTATE_DEBUG}" ]; then ./isar/scripts/isar-sstate info -v "${SSTATE_LOCATION}"; fi
 
 .s3-cache-restore:
   script:
diff --git a/tests/README.md b/tests/README.md
index 214d55b..ced3d54 100644
--- a/tests/README.md
+++ b/tests/README.md
@@ -120,6 +120,7 @@ The following variables are used and set by the CI system:
 
 - Build settings:
   - `BUILD_OPTIONS`: Optional parameter. Used for triggers. Overwrite to build the newest ipipe together with Xenomai or other combinations.
+  - `SSTATE_DEBUG`: Optional, set to `1` to print statistics of the remote sstate cache before and after each build.
 
 - Scheduled lavacli container build (not needed if using official container):
   - `CONTAINER_DEPLOY_TOKEN_USER`: Username of deploy token for uploading `lavacli` container to `CONTAINER_REGISTRY`.
-- 
2.53.0

