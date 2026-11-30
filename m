Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.83.2
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796018446;
	b=HYViiOSVTGTEP3ByLgGH8vC+2BewqAEyXt7WgGSrb1VgwBJdmEr+2XPzbXiwaLXC0Yh+
	 WAX2qMxf2jSt5/u+LmyJYNIiZ6gd9UCh+xu+hZ0Uaeo4GcekJqnUvLyZkhhNZTXbERneE
	 02T8t3KT62ENamxlMUY79UMw7X9YtUoMxNieHjnDbAYxZvD0jqzKFLIMU97vH/+CfQoPm
	 kp3FxA6nWemFBklTtCWdEesS9+LA1qUfhyBpzu+CVDnXTIJgZbh7iE8Jb2zizIVrf/Xvu
	 A1GdEDBjyq2nwqCC2KjFvHLv1F197oD1P+ZN0sIwQVtvBK8Ys5JIc0oDpY3ZoF3Ei2Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796018446;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Message-ID:Date:
	 User-Agent:From:To:Subject:Content-Language:Cc:Autocrypt:Content-Type:
	 Content-Transfer-Encoding:X-ClientProxiedBy:MIME-Version:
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
	bh=PNqCHnTpE//gFh4SYpXCAUc+Vb+D+ZCkGei7EKoSm+E=;
	b=WT6SdJ/1dtenlhsbDg52r0LvqZLHsle7ioRHJiI7yP1Am4k9sWL4cqlmDKltirF8XGKS
	 krZetJEA1BSkKVox4t/F2LnRvkoslccU0BWBZ4XM2ZVXwsigPHXvhfrzmpq7S/8cBOQXS
	 WS3oMLHujGPY5iQXXt/Koboz8odFV7R4xT9jNJP4jMdSv5B6s3uB0Io8s8a42b9sYEWeH
	 A1s2of6i1ZEOVUrF7AUKrwy1x/6eLFBMNnL5Rfax1Nd5P9IA9ORtE+fhVcjknnElkdwPB
	 Tm+8HpET0nJz8mFba7xGfJwrEAbmOeizhFHwt8ijG4S9cRNtoStonlwFGIYtBZR1R/Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=siemens.com;
	spf=pass smtp.mailfrom=siemens.com;
	dkim=pass header.d=siemens.com header.i=@siemens.com header.a=rsa-sha256 header.s=selector2 header.b=QSGo+Lgm;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.83.2
Received: from GVXPR05CU001.outbound.protection.outlook.com (mail-swedencentralazon11013002.outbound.protection.outlook.com [52.101.83.2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9DDF2606A320
	for <xenomai@lists.linux.dev>; Mon, 30 Nov 2026 06:00:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9DDF2606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=siemens.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=siemens.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=siemens.com header.i=@siemens.com header.a=rsa-sha256 header.s=selector2 header.b=QSGo+Lgm
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=kiiJhrDEBtKY1m8AAm6+htdFiijtdCBB8xLdJElJBtZLgbuF3z9tctbA1qjIeWIykAzkTTxSNlYPgAxEjwNZzuf2L4kSp+iGM9cwH0XPKPBiprlWGvfpJIl2maIOnu5dWZljzmjJgeUPVcAjwlrxaU5WgBfvCSWibmEAU8lDygjPQhLGP7yaPIILkD1AlMyX+qh+HHiITofuL3PlnQ0Jh4NU/GLs29haTYHda8TVOJv/A9DNRvRHy8UboNc4F+SpeGOHkeYZJJpynWCwd37n6LeKpTdVkV7ruhKoMNljb0+qm6+i0z837wo/C5dk48ed064nt33NTyZjJvVy8Lq83A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=PNqCHnTpE//gFh4SYpXCAUc+Vb+D+ZCkGei7EKoSm+E=;
 b=NPecOPewkRPIqadWl5ntqCR0l1FHLcP0p4rFVpqfdx+j6SV2Wsf/wv/yhFjzAZ7T3Zd/3RvEEDnNlpaQ/cVoHz9A03VziNPebe1BvTIHn26MZDOhuo7YKXFSjCQdkjNz21EEq6wyku2dNy/y+zPXxQ4JgxPSvxAFmLvfp28isdgW5kE0liEdIqoDSYpbf0JN+RuNj5VnDXtIE/0GZMDsvDYiooh+sB9gRWtMczP7nvj/GDr0lyJGpVGVxPINAEvosEYcDV10KlkD6wJDMAYQJIniXO8R2jtLfq3YQ7P0ST5JkTBnQyI1CDT7uURMtqnS1BfDAw27uOxkYN2+6y1aTg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=siemens.com; dmarc=pass action=none header.from=siemens.com;
 dkim=pass header.d=siemens.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=siemens.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=PNqCHnTpE//gFh4SYpXCAUc+Vb+D+ZCkGei7EKoSm+E=;
 b=QSGo+LgmXz5R/XJIbmMaZpKWegomiRBiQgZP5bFYkXuk/8LhJF6yJBYgLOuJNjdaDf7lyl7cB9MhFC9owGkCZoWTEulLF10b87FZQAECDdmNMWxZdjg6JlCs77oGewgCNmshZKdnC2lePSVBIML7FkQG44okZd9M64aayxWMD5aNzbHOaPdI91cCXhiti9F7mzjHt3oURmhsNTXULTabTqHOvc2tgNAiDAuNfCvoRQJr/Cd2RcZRBvVGdCHoRdY/34LG6OB4Vn0QvWOmWnUY7xBDjjo+jO6rOJBIdGFl2sQ0hkpl1fqI0LuROX0tX3iHu77vIeyqmEae+FyFgfZlYQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=siemens.com;
Received: from AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM
 (2603:10a6:20b:785::10) by AS4PR10MB6256.EURPRD10.PROD.OUTLOOK.COM
 (2603:10a6:20b:58f::14) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Mon, 30 Nov
 2026 06:00:42 +0000
Received: from AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM
 ([fe80::fbce:789a:27cf:d1e]) by AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM
 ([fe80::fbce:789a:27cf:d1e%5]) with mapi id 15.21.0662.001; Mon, 30 Nov 2026
 06:00:42 +0000
Message-ID: <515dcd72-054b-472e-9d33-2c73bf237e24@siemens.com>
Date: Mon, 30 Nov 2026 07:00:41 +0100
User-Agent: Mozilla Thunderbird
From: Jan Kiszka <jan.kiszka@siemens.com>
To: Xenomai <xenomai@lists.linux.dev>
Subject: [PATCH] smokey: y2038: Fix up error cored
Content-Language: en-US
Cc: Guangfeng Wang <guang_feng_wang@163.com>,
 Florian Bezdeka <florian.bezdeka@siemens.com>
Autocrypt: addr=jan.kiszka@siemens.com; keydata=
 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
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: FR4P281CA0406.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:d0::11) To AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM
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
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: AMCPR10MB992291:EE_|AS4PR10MB6256:EE_
X-MS-Office365-Filtering-Correlation-Id: 20938102-8452-4c6c-2f32-08df4ea74444
X-MS-Exchange-AtpMessageProperties: SA
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|23010399003|1800799024|376014|55112099003|10067099003|56012099006|261028144727099003|261102123227099003|261026140227099003|261021123027099003|261021121427099003|261022105027099003|261009223027099003|18002099003|11063799006;
X-Microsoft-Antispam-Message-Info:
	gzK3Vjx0PyNRFuz3owgOf9hZJfwCmf2gKeF6UDiTnG/2cm0pANJF0o4gnL8cDsug8LrfeOmEy4bvFcaAJF7CZm24odTe0nWfGvEgCx0XZykVCPfzwiJGDioYSuQDo50Wq986YBK1urO0KA9IziRiFNz3M66nwn8Vzokrf57M6m4x7Q3nl/uDEsUeMMCjVymIFAUfiUPi5hjQf4M/3pOsswic8UH3HZV93UjSRloFehpJvzzwEvnDTDimzQv4idmin5iJA4HzS2qkn1SMpU8M7AXsFkKaWjOFl3K3YjU2jyt5by1raywaPVHmQxH3/PX0mt6Mu1bbNGuIO8wJ5vIw7CvQXc9gLu8eS2t8FdgTgc4niaZcF2DG9jYShZY1IXpNs1qn/bZBpX7CBs9ks+3IJ7J0KYR4teCaMfZETY4jiL86G0Rq5HM9ZAKF8L3PllnozP2ife+I0RSXwWj+rMhARkF+aWdhsGaG9JZ8gQ62kI+1mAlTEY6P0NesGgdw1TUsAdIe+K/aAp8p74jWF1M9hdC96srC9Xs1Vz/QyDrw59mJiTsjyU/JCpZNDFXjNOEzzmGSPPUwG+Dz9MllmUXPjSg+wKaM7nIigR6w0n42Q8WukViD1egw/L2loAIpKhN62RBUFEEJxmSOJt4FRd7Tij7m+GIr7kRPDxUXe6Hx8sk=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(55112099003)(10067099003)(56012099006)(261028144727099003)(261102123227099003)(261026140227099003)(261021123027099003)(261021121427099003)(261022105027099003)(261009223027099003)(18002099003)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?S2dDZ08zL3dmWEpFVnFRT1oya3JkaXhSMWQrWmhoZ0NOeU52WFNWbFVFcFhD?=
 =?utf-8?B?SjhzWGdKTy90b05lVllwMFZUd2ZOV0w5ZE84UUY2dVZjVmJ0cHVvQ0k0bTZS?=
 =?utf-8?B?MHFaeS9VL3o0R3g3YzdNTnhYSzVYTGtXcDRtYTRCeE9iaTJKM1FyMVJuS2xX?=
 =?utf-8?B?TnhOKzBnTG1raWYrZFR4TUtVU1Q1d2gxZTdtdU51c08rOXNHdzh1SjRQelcr?=
 =?utf-8?B?T3JCOXlPM216YlFYNEF1VDgvQ2F6NVJDellVa21SVUVXazNTRWx2NHFGOEgz?=
 =?utf-8?B?YWJTVTliUXllWTIzUmprLzJRbUdqMVNqYzVYbkxuRHhoUXArVVdYSGZFTHBt?=
 =?utf-8?B?WjVqUWJiaksvTVloeWZFVTlKMVhtZ1k4cTJqS0JnZG5KNTNwYkJNU3FjZnFy?=
 =?utf-8?B?R3VmZ044V2U4WGxVaURPUU9GS1FVR2VYYnR4TFk2bWhWVjR3KzVZWmVvR2Ft?=
 =?utf-8?B?aEUxWWswaU5jZ0Z0RzMzQW9renkwcW95YjNyZGFFeDh4S0h4SkxOcnlUSm11?=
 =?utf-8?B?UVRhV3RNcXMyQlpXeWZTTG5IaklLeEorZ2h3WTh5UmJaemhmTFRrdm44alox?=
 =?utf-8?B?Rk1yVUY2WVlKcHh1UnF4UGs4Umk2eDB5NjZBUWtvbDl5VGphL2o3cjJnNWdJ?=
 =?utf-8?B?Znh2amEybUZRTFVFVUZBV1g1UWNFbGZnZ3BFbXpWRjY3UEs0WE5sWUczTTlE?=
 =?utf-8?B?UVFKTVBIZTRqVWtpVFNaN2JoaTM3MDBOSXRKVWxibHpSTy96VVRaZVhGRW5Q?=
 =?utf-8?B?c3BtcytMbGd1Z1dkQ1hDWU5sL3dLYkNVbVNYSDlOaFltM2krbXVaTWZmN2ly?=
 =?utf-8?B?MEpMYUY4M0tmS053eVZQRnE4V3Y1YVUxZHMvSXJ4eCtRZndXTjQwS2JBTkRY?=
 =?utf-8?B?ODUyZGRFNENuV0xuZ2VmTmwxT2FnMSsvaWxaMGdNNTdXVnhPNE53V2ZUTmhD?=
 =?utf-8?B?SDY1VllCemtiMXZBU1crbTF5cEg1VnBaL0M5cFk5WklGdDNwTDRkOTBDYWVW?=
 =?utf-8?B?akFxZnNoM0dYZTJaOXByQzBTQ2JzaERiV3FDRUV5bGFmVi9CV3duUmJSRU85?=
 =?utf-8?B?dDdkWTNrVVVQcmxNZnpNU0E4U3JWeWwrMmlnN3lLajlLbHRGWEJOdTZaaGRu?=
 =?utf-8?B?aTZFTGxKZk5iMzlJb2VGYklxYTBVL0FMUWdCdnNIL0JQbEQyejIxMlFjN0J6?=
 =?utf-8?B?TU5tbTkrLzR6eGg4WWdKdXY1UVByZXlpeGNlRzJUNklUT2grSytTdmlvVHU3?=
 =?utf-8?B?OTF5eHYzWkdremsrMHdjUklSdXJnUXNHYmNNQWk2eHZobmpUbVVoR25jeUZT?=
 =?utf-8?B?bDAwUGNlOGVqQlIzbXdiK1lnN0I4SGViUEhTSURIREdGMFY2K2lsZzNIYW5O?=
 =?utf-8?B?VDQyYzZXODhHT05INHk0K21uNE55VzNCL25NYmkwNUpZQkZoZ1c1OGw0Sndh?=
 =?utf-8?B?MVV1TXRqSGc5MjJaR0ZtM29RaVdTbE9WMnhYWm9BdXRhZGM0c1hkWHFwNnQy?=
 =?utf-8?B?OFdBekZEL2E3N1UrRndHeDhjYURSeXNyK3NlVTlSVy9aZlhiTDhoUStWcE5E?=
 =?utf-8?B?NEJ5ZytJNWF2ZVBUMFVsU2dhSVJkNHFZVVprL1Y4SVlEZ2dWaHdNR0NUQndP?=
 =?utf-8?B?cnFIb0FKWFdydjFDNXBzbkdYM1NvV2VHSlpocDlodC9PSFpYQi82OE9QNE9x?=
 =?utf-8?B?emdSS08vdWNCT3VtU09pbWFCOXFET2c2OGVoNG4vYUUzaGQvKzhYYW1ITlJ1?=
 =?utf-8?B?SGY5TXFjcVBHYXN0T0N0dmNFTVRzMmdEamlzUjBuMjh3Q2t2RWJSTS9WNjMv?=
 =?utf-8?B?MW45d2ltNDZ6Y0NYMzFqZGpSb3l1cGM1TnUvTVZ6NlRSYjVnaGVIU0J3RDV2?=
 =?utf-8?B?bkhzM3BLd2hOZUdseVBLczJ6ZlhsM1lFUXIzUnJQOTBBeklRcStvNTlWTWxD?=
 =?utf-8?B?LzlOYUtFK01RS3JiV1BGSzVLZFhQUzErRFJ0TXZjM2xYRXJXcit5L1RxOGVJ?=
 =?utf-8?B?ZkFISDJWdE1NK2VBUEFVRUhqbi9TS3VvaVpoM0tCcmNBUkxTN013RVgzVk84?=
 =?utf-8?B?dGlhTnJBTDVEOFVZSVZ6Vzd4SDhud2tzdk9FQTdPOFduVlpXVHNmOUtKeHB2?=
 =?utf-8?B?R21zTHdVcElqNFFUc1E2RzZCOFBKZXcxR2N3bjBWNmZ6ci9UQ3Bpbm5HZ2pr?=
 =?utf-8?B?M1crUEsvWW92bmp3U3BZL2RwaVVxL0tCVW5oMlBYOUlzTWwwcjBPcDNmZkt5?=
 =?utf-8?B?akVHd2FPQ3lhRlc1L1BnY3MvWHByYlFNMERYQmM0QUJEWTExc2FNNnpUaC82?=
 =?utf-8?B?T29pdUhwZkZZdCtkT00vSDExUkllc2I4U2dwNUlJV1RuVS9HKzhiZz09?=
X-OriginatorOrg: siemens.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 20938102-8452-4c6c-2f32-08df4ea74444
X-MS-Exchange-CrossTenant-AuthSource: AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 06:00:42.2276
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 38ae3bcd-9579-4fd4-adda-b42e1495d55a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: jsh3h/jd/hFRgxv246POZOsiQDV5OyY7ZoCIc3alJLNAow2o9c/I7m6LX+zQcaBuwJ1cxiBe+EYvAxPJWfedtQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AS4PR10MB6256

From: Jan Kiszka <jan.kiszka@siemens.com>

clock_gettime is returning the error in errno, and pthread_mutex_unlock
is using positive error codes. The caller expects -errno.

Signed-off-by: Jan Kiszka <jan.kiszka@siemens.com>
---
 testsuite/smokey/y2038/syscall-tests.c | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/testsuite/smokey/y2038/syscall-tests.c b/testsuite/smokey/y2038/syscall-tests.c
index 49903cb3ad..35887aaa42 100644
--- a/testsuite/smokey/y2038/syscall-tests.c
+++ b/testsuite/smokey/y2038/syscall-tests.c
@@ -429,7 +429,7 @@ static void *timedlock64_thread(void *arg)
 	int ret;
 
 	if (ctx->timedwait_timecheck) {
-		if (!__T(ret, clock_gettime(CLOCK_REALTIME, &ts_nat)))
+		if (!__Terrno(ret, clock_gettime(CLOCK_REALTIME, &ts_nat)))
 			return (void *)(long)ret;
 
 		t1.tv_sec = ts_nat.tv_sec;
@@ -443,7 +443,7 @@ static void *timedlock64_thread(void *arg)
 		return (void *)(long)ret;
 
 	if (ctx->timedwait_timecheck) {
-		if (!__T(ret, clock_gettime(CLOCK_REALTIME, &ts_nat)))
+		if (!__Terrno(ret, clock_gettime(CLOCK_REALTIME, &ts_nat)))
 			return (void *)(long)ret;
 
 		t2.tv_sec = ts_nat.tv_sec;
@@ -457,7 +457,7 @@ static void *timedlock64_thread(void *arg)
 				       t2.tv_nsec);
 	}
 
-	return (void *)(long)pthread_mutex_unlock(ctx->mutex);
+	return (void *)(long)-pthread_mutex_unlock(ctx->mutex);
 }
 
 static int test_sc_cobalt_mutex_timedlock64(void)
-- 
2.47.3
