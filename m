Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.83.49
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797059237;
	b=2Rpz5NaozPftxR7kw+Ml64blpSfUccNbmcer/u3cg7C0xef5aZk/zA+kTovJ9CIx5iqY
	 TUcCImd7FUtHHWywzsxpD9Qd/G/2e8SoDVkM9bxZjqrnX9KLxn9kDV2h5B61U2mv3Bisa
	 LCKIhGARPUUxH20FYDNjhYgfeZf2vv1VUAfEmvIjhF+hfonNEIGpzi7W2+m8duGaafdki
	 cITj1gR7Cb1xifjnSzijobJBBZM9IttSwtDG+ddQpOk9TD+PJTLKp1zq+YjAd2Zbm5fQs
	 niBKuNjwJBfIUbSzmolnMa5ptJW5Py9n6S27LiURmq2oVOOQugidQtxOCfnA/ceJK6Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797059237;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Message-ID:Date:
	 User-Agent:From:To:Subject:Content-Language:Cc:Autocrypt:Content-Type:
	 Content-Transfer-Encoding:X-ClientProxiedBy:MIME-Version:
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
	bh=+jguNT2/3cd5+SOUkDXKeK/XZXefzp9FC/JP68xn1Q0=;
	b=mt28sexqjCHy/TPqf3VpQ7acAbNAAIek1JDEsek+BNwI2tZgVDTSYTVAF8JkU19g3l9n
	 z9QRBBo/3cNgivTdfotPvBYdR4EDthChK3NA98YHGwyi0/IeBtqTbopb8p5q0P26XMxkm
	 HUWSxR1FXDB1hZim0jAdtwsdC0OEmRxuTFB1eDwqP8DkLR33SQrifZkKlUR2aNY6Aj7aW
	 v4EoV7QQ1+9tTdyB09+xJD0yCRbX8X3gAOZC7UIYaqqbcJydQ5C3I9zznKm20e6UurqgF
	 /+y7SStrm1tHNiY84BeLSPBaT0Do3x0wVXp4foz91CzyclGST6PvqrR+qqjdkT5gytw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=siemens.com;
	spf=pass smtp.mailfrom=siemens.com;
	dkim=pass header.d=siemens.com header.i=@siemens.com header.a=rsa-sha256 header.s=selector2 header.b=FbF0CAYU;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.83.49
Received: from GVXPR05CU001.outbound.protection.outlook.com (mail-swedencentralazon11013049.outbound.protection.outlook.com [52.101.83.49])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2CC06606A31A
	for <xenomai@lists.linux.dev>; Sat, 12 Dec 2026 07:07:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2CC06606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=siemens.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=siemens.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=siemens.com header.i=@siemens.com header.a=rsa-sha256 header.s=selector2 header.b=FbF0CAYU
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=JhrMapWVQu1T5C1TGqIaYV2tKsTsI2Lc0szTZETKxpdCrG2MdCvpA9whVtVJ4x2ScD6pNfrQD/qv3w3fQGXe/NE544y5IGYoTrUbw4XIUOvGl1zFii8jK4bYZewkUuS8rpSd3wWJJgUPozJJd5kcPcUo29su2P10I4jpthUYu+UG7ajncwOdcYGB+9pEbeGYzMGFPl9pzLfA0byd4H+w0op7aOnj09KDXKHAjarnh3OzLxu4ddoS9e4IX4ctF0hu9+eZp5AUjtIMjBaUkTHVWFyhNfF8PLoOVFFRDQBFdqLB+vNgLn0TYZ9SKSIZW5Mn5KWoPRAcwVe0lbWXjl2NOw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=+jguNT2/3cd5+SOUkDXKeK/XZXefzp9FC/JP68xn1Q0=;
 b=y7CbVhMRmJmPO/PvMdkX8a0wGrXhUUa8D8lVWV8fDUkqbpWik4mewAOQd7KZYm0egEdsnc3actEOZCZuGcV0ONl6h7uQXleTl94UEb6huH7c/BFln4YczHeFlb+F8Ax3fr09Yd0INj3R5D+rlHiyBXnUCAJPo2jb89FK44oJLSGZ6TZJvE/vcfDNM5JQh69c4MPg1TaGxDXqh4UyWyatB+Emsb2fbAeQXnw7RWSo9PrJgD8JWAq0Lfb39joI10yK7RSp8RLoF2Z+jFVg7Zv92arIU1pTMmKhOIS7I6qnK5S1sEJDY0/Us5HTJOZ2dNnHojPclpd/TZ3lmUz8ANheMQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=siemens.com; dmarc=pass action=none header.from=siemens.com;
 dkim=pass header.d=siemens.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=siemens.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=+jguNT2/3cd5+SOUkDXKeK/XZXefzp9FC/JP68xn1Q0=;
 b=FbF0CAYUI5F2Biv5bI+rSa9gdEU0jcyDof4h/RDAYbFm/9funtxyBMOJn4izhhy/eCUupmd9pqmCnMRWP8ixbcWzvermUVAIzTjmBW4Si0T07TId7yGIaWtZP8Mmr0XnZUbDLmPyDlXY/jpEr2PsEqVWGR8z1+HQlCirUv0MM0h/H7c0KO9PmCSyeln0W8dDXTQz6za5ckaxNwnQYdzXLqfJPr9k9cvpOV/FI2d/gdyqFfrQs6xE0YRrXi2+5sehsSXrTrf8EM6f+c9mGmzHwNYhplywhBlP0JfttG0wuowdgka6yThHcPkeTYQD+eXcGRlsYU18dPFLNNtaZLC48g==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=siemens.com;
Received: from AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM
 (2603:10a6:20b:785::10) by AS2PR10MB7837.EURPRD10.PROD.OUTLOOK.COM with HTTP
 via P2P; Sat, 12 Dec 2026 07:07:13 +0000
Received: from AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM
 ([fe80::fbce:789a:27cf:d1e]) by AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM
 ([fe80::fbce:789a:27cf:d1e%5]) with mapi id 15.21.0709.005; Sat, 12 Dec 2026
 07:07:13 +0000
Message-ID: <ce8be203-3db4-4a56-bab9-671958534d9b@siemens.com>
Date: Sat, 12 Dec 2026 08:07:13 +0100
User-Agent: Mozilla Thunderbird
From: Jan Kiszka <jan.kiszka@siemens.com>
To: Xenomai <xenomai@lists.linux.dev>
Subject: [xenomai-images][PATCH] ci: Keep ccache in s3
Content-Language: en-US
Cc: Tobias Schaffner <tobias.schaffner@siemens.com>,
 Quirin Gylstorff <quirin.gylstorff@siemens.com>
Autocrypt: addr=jan.kiszka@siemens.com; keydata=
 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
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: FR4P281CA0194.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:ca::8) To AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM
 (2603:10a6:20b:785::10)
X-Mailing-List: xenomai@lists.linux.dev
List-Id: <xenomai.lists.linux.dev>
List-Post: <mailto:xenomai@lists.linux.dev>
List-Help: <mailto:xenomai+help@lists.linux.dev>
List-Subscribe: <mailto:xenomai+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:xenomai+unsubscribe@lists.linux.dev>
List-Owner: <mailto:xenomai+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: AMCPR10MB992291:EE_|AS2PR10MB7837:EE_
X-MS-PublicTrafficType: Email
client-request-id: 1e8dce09-2dca-4f88-bdb0-9ed3d53c0165
request-id: 20b2a68a-9b12-4315-c6d0-08df581e8c47
X-MS-Office365-Filtering-Correlation-Id: 20b2a68a-9b12-4315-c6d0-08df581e8c47
X-MS-Exchange-AtpMessageProperties: SA
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|366016|1800799024|376014|56012099006|11063799006|55112099003|18002099003|261026121527099003|261022075727099003|261026140227099003|261102123227099003|261022105027099003|261028144727099003|261021121427099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	EWlyYeaOlXNNy34Et/QwhPkyjFM3UG4t249mAo7YMdcUbV3KLG4t1YdhsUjaFsx35aohfI/OEK7ZJ+2QR7BrN/YGPj3kmp1fRHpnHTUpgWuexjF7OnlayrvaqVSrnikiZhPk3ptgNgXSXzAkAC0oM5C24JwkxDR1NxZurNYliGzGIeLEW/jaxxWtdjz/AIiNmajXb2XrbzX4prSGMlmjjgc7GnkyZmKOelVRBRjuG5rA6Mo2qd2uDYgv4uyHvLCEnj9dTx9oR7nM8aY/HTXkePS/b63AlxUTp8LwYvmMxIHcZwmddXl5k0kBOlA0XQPc4aSaX56KvXrnUUyoLYPS+A6WoGTTrl1nFFNgMt31dTxIjl5YmbjVOmo4Bd+cgX2+WPdpc7pCYLq5y0zR2fKysWIogjKXtu0vAnXg833XMfKsxazBmLXNNZtz0RZ1YoBz52tK4B9Cxwzguq+Fzb+yamcmuhjdGGffThYZVkUIOjy9smYyYqGJY381C7dn9PeBkKzYosWNebfEgW5TPED+URd/iB2SclfA4rpFLp6jTUHgJWyHC8/v2AG1JaYBDgLEjp/o/g/P75rGHvL0eVY9oSlWsVGjPRf2LdCIKIvITBnO6qdofx8Z5CKkvBNPVXQiA3LD9fR/EeYAXtH5f/JvrcERqbQQGnlXb5zNXyOxRcI=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(1800799024)(376014)(56012099006)(11063799006)(55112099003)(18002099003)(261026121527099003)(261022075727099003)(261026140227099003)(261102123227099003)(261022105027099003)(261028144727099003)(261021121427099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?Y2QxcE1oelhEN2x6VmFkaHdsYUdrRWs4N2pMR1VsUjN6M251ZXZLMFo3S1M4?=
 =?utf-8?B?dnlHMmJjVUpuRU9kTnRwTWlqeWIzYWpPei9ZTXV1SGk4aVRBLzVIRUwwc1pq?=
 =?utf-8?B?QjNDZXRGRTNwbnoxQ0VxWnVlaE0zY2Rkb1hjWlVJNGdzS2JLUmUxWFg2bWdG?=
 =?utf-8?B?Sm8wNFh3SzMvaWkrNlNTbnptZnlyRHNpK0tVUUJ3Y1NjUmMvUUFQdjN6TWdZ?=
 =?utf-8?B?QmpCT0N4cVlyUkp4amV2YzJXZmJSYnY0NGdNdVFKeDhXbld4NkcyMFk5d2Ur?=
 =?utf-8?B?KzFhRm5vS0ZIMVIvUzVVa2ZCTG9uTmNLbVlBMTJlQnZNRFFzdjZpenZrMTlm?=
 =?utf-8?B?UndJd3ViUG5Nakd4R0wxUUVxdThUU3F6d3pzZXZjQndYd2lvY3V3OWNlNVcz?=
 =?utf-8?B?cElBUEFXUnpNd2xmVkt6aTlucUFRNzZ6dmZyUDQzZXU3VWM4R3c2KzVpYzZD?=
 =?utf-8?B?WGRJZUxtZC9yMGIrYzdVM0VQR3BWNmVZSlRHekpJMFN4VSt4MkluWkR1TEZ6?=
 =?utf-8?B?Q2RnZVdJeGczajhzc0RnL3NJM2FOY0FRM0NUbkNWTmRzY3BmcTZpMkxLVVFq?=
 =?utf-8?B?dy9PZVFoRDlNV2ZPYjBDOXA4YTVKQmtLRStJeHJRV1d4RHI4a1ZINmM2UVNa?=
 =?utf-8?B?ZkowNWp1eWdNRnQ0SVhNemtHdW9FMUIxRGVRbGRIUysyckdRWFFmMzIyYm4v?=
 =?utf-8?B?WGorLzMvVjFxZlFxc1daQ1E3dWZXckM1SVVIV28zTHRaQ05OcDVsaXYyaWpG?=
 =?utf-8?B?L2ltQ05LLy90ZGRnQ05lMzRsQ3VWenU4MHd3UktyUkt0dWt4dXJQMktrVzRD?=
 =?utf-8?B?aHpRL0p4aXdaWVlzdEVnVWVjYnVWV0lRM05hcjBYaE1DaWJMVVBkMFpLUk4x?=
 =?utf-8?B?MHlucXVjVC8zZnJBZXR3djhiZU9sL1Vqa1FKdTI5S0RTN2dVcUNKZC81c2xh?=
 =?utf-8?B?OHBjdFdiVEdxaGNPN0ZCSXcvSTVNY0d6SFJsNU1xaU1kMWtlUVI4UTFITGVj?=
 =?utf-8?B?bEVzb0xjL2hRdFMyOWcxS1k1S3cydHBCWjZPQ0tLNmFSOGxEaHU2THJIR09r?=
 =?utf-8?B?QUhlRFpGOHNJbFY0NDVJL1hwZmZ3VWZiMnhYRjBSZm1oVFl0ckkxdEdZYm8v?=
 =?utf-8?B?QkVFMFdxNHJ2YVJpNGFxRGxJRWZCUWdHWjhHU0J2ZHdLdldZRVJQd2l1amRP?=
 =?utf-8?B?RUJuNTdjaFRZQVhzcHdDM2FSOTNMU1RqMjRVaHE5SkNDd1hHU3IzbjFRUWw4?=
 =?utf-8?B?blY1ZHRmWXQ0L3RDRHB0NmpVbTJrcUdWbXJKb1lVMGtGV0ZCSE9Jd1VpdndP?=
 =?utf-8?B?TmR5WlJ5K1VrdG45ekRjRE1HbndKUFJZMnczZEVvVmkyaWZnd0QvMUFhT1hM?=
 =?utf-8?B?amNVTktPSi8rclR2cXJxS3RRU0d5Y1V3cGd5WE9YMDhBOUJqZFpLMGgvZnF1?=
 =?utf-8?B?c1BuYnAxemJGY0hBZjN3Z3VrWFhZTGlTbTVVbGNBL2dBVjJKLzNVVVAySmtp?=
 =?utf-8?B?R2ppTDFGWDMwWEFRZmdMS3orMEFEQTc4YjBQc3EwSXBDcDZkbjZ1cEhHaHlJ?=
 =?utf-8?B?NytQMm44bVR2L3YrN1dleCtWWXkvTGZRN2xFejFZa1ZKU1Q2Nkg0WnpYY0t5?=
 =?utf-8?B?MExuYUN3eTlSUzQrRGxORVlQYnpHYkxPUytQZWFxb3FSeDRwUHhMenRNNVlS?=
 =?utf-8?B?QU15czJGa1BJSjFVdzJkejBBRmJTY05Vdnk0QXRBV0w0b2VJSk1WQkRDOGZv?=
 =?utf-8?B?aG5RK081UzVmMXVKNGE5dkhGcWU4M0orb0RwZFN3Mm43S29OeEF2U1lrMm5I?=
 =?utf-8?B?V0kzdmx4RW5NS21RaXhOV0RHWDk5Vkl2K0FkL2U5SHJYSmw1NlZNVHdjSWht?=
 =?utf-8?B?VG52bytwNmhzUEREY1Uxc3NodjBuOVFVZ1R0ZzFpNVY1cW1EYWJjWGRnMjk3?=
 =?utf-8?B?VnE4ZTIzdXM0c1poUVZRS0I5L3hSSGxHMktaWUhZNkxraHZkY0lJUXE0cFZ0?=
 =?utf-8?B?RTV6UGdjZnVoeTYwQ05HNm5CRXczNm5MVnQ5OGZQSmo3aG1sMlFBcGNxME1x?=
 =?utf-8?B?UWYydFQxaUVSUTRQQ1VCMmQrSWVtU1RPWlpZckRZTUVCYTBWNW1jSkxDTmVJ?=
 =?utf-8?B?TUpRamZJVndhdlZzU0g5NkpUeGgvWnBFemxUeUJxQzJaTjJsVmY5RnZPNktK?=
 =?utf-8?B?MHh0VWt3V3ZGdlAwdVJVTGNEd2hUa2JvbzRBeG8wWWZ2a3lFcDZUK21aa29B?=
 =?utf-8?B?RVdmNHJGYWhMQlFRYXN4cWYrdXlycEFoV3ZUR1JCM3htaGx6VUhFNnJSS2hU?=
 =?utf-8?B?aVdLUkNnbnNlVXBVYWszQXlGZlRKblRzRTUrYnVvQ0VYLzlHRGxRUT09?=
X-OriginatorOrg: siemens.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 20b2a68a-9b12-4315-c6d0-08df581e8c47
X-MS-Exchange-CrossTenant-AuthSource: AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 12 Dec 2026 07:07:13.6317
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 38ae3bcd-9579-4fd4-adda-b42e1495d55a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: Z+JG/fHhYJaPFI4+4JaGqM6pPlRPK4R2/Vcd+J3jksYH5xH8GciOAzPzVVzIS9UdLXULbT8WkErwdeA01VGBcg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AS2PR10MB7837

From: Jan Kiszka <jan.kiszka@siemens.com>

This accelerates specifically kernel rebuilds with only small code
changes. Maintain the cache per kernel type and CI job name.

Signed-off-by: Jan Kiszka <jan.kiszka@siemens.com>
---

On top of 

 ci/lib/gitlab-ci-base.yml | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/ci/lib/gitlab-ci-base.yml b/ci/lib/gitlab-ci-base.yml
index c9ea6f1..5666dee 100644
--- a/ci/lib/gitlab-ci-base.yml
+++ b/ci/lib/gitlab-ci-base.yml
@@ -58,10 +58,14 @@ default:
 .s3-cache-restore:
   script:
     - scripts/s3-cache.sh restore "downloads-${CACHE_ARCH}-${CACHE_KERNEL}" build/downloads
+    - unshare --map-auto --map-root-user --keep-caps
+          scripts/s3-cache.sh restore "ccache-${CACHE_KERNEL}-${CI_JOB_NAME_SLUG}" build/tmp/ccache
 
 .s3-cache-save:
   script:
     - scripts/s3-cache.sh save "downloads-${CACHE_ARCH}-${CACHE_KERNEL}" build/downloads
+    - unshare --map-auto --map-root-user --keep-caps
+          scripts/s3-cache.sh save "ccache-${CACHE_KERNEL}-${CI_JOB_NAME_SLUG}" build/tmp/ccache
 
 .common-config:
   script:
@@ -86,6 +90,7 @@ default:
     - echo "Building kas.yaml:kas/board/${TARGET}.yaml${XENOMAI_BUILD_OPTION}${LINUX_BUILD_OPTION}${BUILD_OPTIONS}:kas/opt/ci.yaml"
     - kas build kas.yaml:kas/board/${TARGET}.yaml${XENOMAI_BUILD_OPTION}${LINUX_BUILD_OPTION}${BUILD_OPTIONS}:kas/opt/ci.yaml
     - du -ah -d1 build/downloads
+    - du -sh build/tmp/ccache
     - if [ -n "${UPLOAD_BUILD_ARTIFACTS}" ]; then scripts/deploy_to_aws.sh ${TARGET}; fi
   after_script:
     - !reference [.sstate-lint, script]
-- 
2.47.3
