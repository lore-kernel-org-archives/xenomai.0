Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.162.2
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797059239;
	b=rTxpNbf5W/0NDXehaIqoNwCO2KGrY35qIrKELgHojAm4z8nHEu5sezJ2mhnEj2AGLaf7
	 3D9veJr6G+9TcuRXcUjIiQYZ2Md17e0GTUuizcnbyt+ksvgow+fZELaYhvy2TQT2CCHIs
	 493z2CMYQZs/GzK4y6k+NgGD+Pi74xmxFlzpquy5xj0T30SnemnhKx/YsSpCDAmOFkpKP
	 hRf9NBQ6Bb3qMMfS1JhhuyPz2ywlvXQ6CsUfov59Xw7VZXDjy5adbc5iMPvpVbCaD9w2N
	 QCwYJtnFYT1L9/eWsr4APyvVbuWnIB7NAjZQdWmKUKVgsoYn4Sst1St4gcSmkhTsuZQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797059239;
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
	bh=taSThKa/hmokfBwPFXkctDCCnrcXrUjLqFKPKRi0a2c=;
	b=R+bQsU4NEK/vU7UsvpsfVvezsJAyPx3Gre3u193VJR6m5mIvAwNSajJbVcDJIgnScx9t
	 h/spQkX8N+Vq92GgVJlVnF7p9e8iMMZ8o2QnVk/SxBxfiCHekwOU7r4e0wnpVAWsTLM7w
	 joTWwEkjJkBCGBhlji0WUkZZ/Or6dB4zqFGViYezinkwU4VNQUs0mzV2r9oAGF1tQ/N8o
	 lyc1jHmDePH7v/LhFkBziGDoVIbr6/LhNWBefwTsqUDcPZdu4KOgBKKG75fZ/hA6U6kqQ
	 oyhphl5jcoLzt+QlmJAGoCbfVIDDuYdEq0XGeePjv4guOb0Hb2x5Wn9+BE9FQpW0/FQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=siemens.com;
	spf=pass smtp.mailfrom=siemens.com;
	dkim=pass header.d=siemens.com header.i=@siemens.com header.a=rsa-sha256 header.s=selector2 header.b=bOwlRnHt;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.162.2
Received: from PA4PR04CU001.outbound.protection.outlook.com (mail-francecentralazon11013002.outbound.protection.outlook.com [40.107.162.2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D7920606A31A
	for <xenomai@lists.linux.dev>; Sat, 12 Dec 2026 07:07:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D7920606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=siemens.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=siemens.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=siemens.com header.i=@siemens.com header.a=rsa-sha256 header.s=selector2 header.b=bOwlRnHt
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=wipBSFEuhpf6R+cbOoTv8b28OMpK9xh35GmpqGfOAmiHzH5bQFeSGsJckm04TPaCa85C3dsAAfERTbFUVOMCbteP4WynvuUbs+94vcvxrMn8i0q35q6lSEnKJwyfU7veO5PgoRcgcAgDlIh3xQkc550kQr2t24qTMErnPBnSLgnLMUiL9OqSaTyCpCh91iCxG+i26XcTm2GFDxypjonEUQwe9/VjDjp/yV33tsOnb+AbqXEo8c5JGRlz+/cxfD9odQ4f3a1hJUgtEU0SLs+7HzvVg4TLN0F5zJ5g47QTLi0NulJjOYQ1rt8pN+bwFkymFhZzexlu2kMpBvVgT5bbVQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=taSThKa/hmokfBwPFXkctDCCnrcXrUjLqFKPKRi0a2c=;
 b=eKy6GqxyWZW9oTJIXq0upF3C4o3Mka0WFvAdmkVxGOZEFuQp9LCyN1YNru+xoa3mWl4Pefwn92gwT5Mt/MzSesWOcbzspmqoKv3fCp4SO+dxLjCRvRZcBC47bdzf7f8sS81v8zfi89cbGWIJUrij3H0YDaWlaXyCk7GQ1/q7iFXNRrqVecBH7Pwg/f//3N4bgroZO8NDgY5wXkezZy5DIFgH9CwJtTN+q05q315JlU1wxghUiTYxEAJxAavrSLAFTpnyX556OJec28nN4NQC/AZlmimF2An+bP/YhS+WEdAYpgAp/Jhvj6gS7YlYCJ2mJipGn5kSP4m7mLGapgkXxA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=siemens.com; dmarc=pass action=none header.from=siemens.com;
 dkim=pass header.d=siemens.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=siemens.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=taSThKa/hmokfBwPFXkctDCCnrcXrUjLqFKPKRi0a2c=;
 b=bOwlRnHt/uQ4vRDDW24jnnJ9waXBGQR8rLLd1aaXSt2YIUD8fzQAxaY0Km3DRWXj84OleYvidGFeF5He7i5exgYmE7a1vKYxeJSbtIGwui9KUIBlRnjdPdAmxDl+Ymn92O2WbHFi1R3U1oJ+fJ2umsBmBFR/u60gBRnsNyJQcFGH8UKF1pYEYDHs1z91u9FdxQuOw31JlojwjOyBhcwhpLp3xvU5DZW/56Mp+ac+8rVpbAKr5lcxdfpeiLzTDSvfSSbfIKCNn+NfyBWH/j9Vqr2d5k5Vy5vg4F1hirFLQOKC+Njq2LhYxMS0vagn4VdX9VTEfo3rMTFMcNGoxLIdgQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=siemens.com;
Received: from AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM
 (2603:10a6:20b:785::10) by DB9PR10MB5786.EURPRD10.PROD.OUTLOOK.COM with HTTP
 via P2P; Sat, 12 Dec 2026 07:07:13 +0000
Received: from AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM
 ([fe80::fbce:789a:27cf:d1e]) by AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM
 ([fe80::fbce:789a:27cf:d1e%5]) with mapi id 15.21.0709.005; Sat, 12 Dec 2026
 07:07:13 +0000
Message-ID: <92e644b3-8f93-43e0-851d-3d8b88eaafe0@siemens.com>
Date: Sat, 12 Dec 2026 08:07:10 +0100
User-Agent: Mozilla Thunderbird
From: Jan Kiszka <jan.kiszka@siemens.com>
To: Xenomai <xenomai@lists.linux.dev>
Subject: [xenomai-images][PATCH] Drop man pages from ci image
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
X-MS-TrafficTypeDiagnostic: AMCPR10MB992291:EE_|DB9PR10MB5786:EE_
X-MS-PublicTrafficType: Email
client-request-id: 5f2a2e4e-428b-4c2b-ba5d-b5080f737cae
request-id: 04dcfe66-2aca-4f68-5a9b-08df581e8c11
X-MS-Office365-Filtering-Correlation-Id: 04dcfe66-2aca-4f68-5a9b-08df581e8c11
X-MS-Exchange-AtpMessageProperties: SA
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|376014|1800799024|366016|56012099006|11063799006|18002099003|55112099003|261022075727099003|261028144727099003|10067099003|261102123227099003|261022115727099003|261026140227099003|261021121427099003|261021123027099003|261022105027099003;
X-Microsoft-Antispam-Message-Info:
	pey+eFm4f7hmrd5gLbGbflw2O8LoBdESZr3aLrpMT/C8agfUplGurPnNEKne+Iciz8pHE859YIw2iHov/NxfbmSPxnAtoR/y3EM4F60z5YnK4fRqI4iI0VZnStLAaOcn+0Yqi7M95bIs5N9Fz9l5Vk/0jkarSKap2nUqyYQMKkYcKtHVSGsY68XaU72dVyrjCRCSUlkYGeALro9BecXQz8SKY7fIsHfOfsy2WIybZp+zY1P5tNb12JCyTqbbc1APKboSyO62EGdnr6WZ9JkE59csqL0O9xJhMY1ExYe1++0esXfLdMs5JpDqcXfJwZt72eFE2GiPBMGg0fqZzMZQuCP/OeFFSD6LwLUguWqqG6cBFjDBwgR7HNwwZtIsjnB/5g6uoK0RsieqOZLvduyKckpjD9UTW2X36UtID7fF4Qn8jjLNOTw3uPFeHQnGoHCS5fXO15zWFWPtXIEdpCrqeSlh9thcIj5eZVtlWGx+ykGk8TkR8JDOKErUME1yQiYOhUzHdcuzkzqE+iuQWjzZKkzvr/OAhjYkQ8R9Jch9GHFyUeJ5OLHNnN+bw3cSx5HlnqWlOU7NF6nygwwEuABJHuIFFbA7D3Hwyyerfz8aZu1bmBa8AoNLA52VS1JDS7wSnvtqBJc9xU1oJSTvA75Aj6D0yFsbY1Cvh3vG5upZfXo=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(376014)(1800799024)(366016)(56012099006)(11063799006)(18002099003)(55112099003)(261022075727099003)(261028144727099003)(10067099003)(261102123227099003)(261022115727099003)(261026140227099003)(261021121427099003)(261021123027099003)(261022105027099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?Vm8xZmRxNS9RQkZKaXdVdHV6NFRSSVQ3VFI3aENOdHhHNzBXMGJxVmpFZzRI?=
 =?utf-8?B?TUYzU0xkM3N4NXJMMi8rWDlYZ0JkNW5XeFpYWTZMM1c0eld0blE0Z1JJUk1w?=
 =?utf-8?B?TDR2OSsxSC9DTFU2NzJyZDVpTEZwelZMWHB6NGx5dUNha2s1bHVFdFVVTnpn?=
 =?utf-8?B?eU5OeEY4bjdlNndPQWRCVE80OUZ5M21jeWV6RkZYWDRlUUdPNDZQWVVWSzlR?=
 =?utf-8?B?cjdlNy85NHlvbG9uYTZTWlNhZy95MnZ4ekU5cUxVbTRlekdxTVRQREQxd3hE?=
 =?utf-8?B?TTZEdjZFUnVDWjRSTnRDTXRMR3paS2hRYUp5QnZpMlVQdndkaHFONXJEaW1n?=
 =?utf-8?B?aFQxMDN0anVicmRTN3FUTnl1b1BjZGllU1JWWFBZQnMyN3FoRGRDWWs3eS9h?=
 =?utf-8?B?cWhmYzBnaERSU29nQStvb0ZXdlVleStpa0VHb1dHV1hyYzJvUkpmZUpZSEc2?=
 =?utf-8?B?NVJqSzE3YjhZQ1BDZFBBUTMvdW5CVnoxNG9lUUtmaVJOVnU3TnpVMzZSZDNV?=
 =?utf-8?B?NTVRQWE4Vm4zS1lTa2lZMkRyQk1EK0VqZnVsU0Y2emZFZDFlYjJvbTZJcWZV?=
 =?utf-8?B?bExWbU1HV0FHLzU3VTVMbG54eTlnMUtlRWlHRW9XMzZ4MGpZTjZFWDFLK0l4?=
 =?utf-8?B?OGpiVmFMcTBiMWRkemNDcWl4aXFaR2ZNZFMvckJDQlJIenZpOFFFSjRRb3dC?=
 =?utf-8?B?SjFYZnYrd2swR1hBdUpRejdrRWRna2pnRDRsVXFlUmtvY3hIMldPN3JWbU1l?=
 =?utf-8?B?eVB3NlJCdTVDZmpEWCtEMkRYZkYvNlhQbVRLc2xOS0VLL3R1d3FSSU9nMTNW?=
 =?utf-8?B?Vzd2TWZLbDRCMWtVRElwbkpVL3FWR08wWWhFaFAwaVAxcE82M0F0bXFKQUw3?=
 =?utf-8?B?WUZFT3hITjMraGgya3llR3ZHVE85L3lKcjBzUjBvVC9IUWtCOVlGZFhOdnVp?=
 =?utf-8?B?eEVyVFo2WmJtdnpaQS9XdDl2bHNGMG9EdC96cENGT0VER3JIRml3NUIxbUwr?=
 =?utf-8?B?QWhaYldnbENPNXhHSGxueFlxaytpYVIyWVEybjMxUHFPTWVpcnNGY0czUG5l?=
 =?utf-8?B?NU0vSkxvWlNsR3h4NU1wZ0VsZk1kS0Q5Q2ZjOFZiOWpxTzNGbVhuVWRLa0E2?=
 =?utf-8?B?NHRDMzNLbDhOZU5xZTRDWHZ3dFIremVKSE5meG1rdlRISEVubFJRTzlTbHk2?=
 =?utf-8?B?VXVycXFLN1E2eDdLOVBGb0N1SWJ6Mmp0ekx6UVBYalhFaEg4UWtsbXdDYVBL?=
 =?utf-8?B?aTJhT25PY2RLY2NOSDNodUVTTURSZDhJQzVIODZPdHl3WWJnWG4wZmxyWmUr?=
 =?utf-8?B?SCs1MVRNYng0cFJzdFZkbmRrSzBaaE0xbWFvckg4eEs4QTJYdnRIVnVZTEYw?=
 =?utf-8?B?eG04QTZLM2txRUFvTVRrL2MwdW5aa003T1JJQTc0dUtCaFg4TEpSaGJKeG9K?=
 =?utf-8?B?UXpWNSsxSUtMdHhISHFyZDBsdWpFYlhHZWl2TUROL1Z0cms2U1N4WnhmVW5J?=
 =?utf-8?B?UVd2VHozN1Q2WTR6cC9IQm9acTBWWGtNM1JmcFNpeFV2QWRkZ1dqQXZTSnZL?=
 =?utf-8?B?aFZBKzRFUlFTOWJiam4zSHpLdjRnb2lONHpwdUd0MnM1alJDRUNNdXhqVEdi?=
 =?utf-8?B?L1RieWRidWNZb2pwWGROMzdqcWFLYTdpeS9UMTV3VC9jVGVZVlgwV0pVUEpJ?=
 =?utf-8?B?MlA1T1ltY25sRjQvTStoVmttNTFLUk1Pb0VWZ2prTldOTnJQU1BBM2VnZVVp?=
 =?utf-8?B?elZKVGoweUltbStkYitOZmVZdmFEV3Y1cnpLc2xrS1hBMHQ2aEVEeE1PclBL?=
 =?utf-8?B?b1FnUTVlWTlQZUxTVjRVeDg4c090RjhUV0pOZGloSk15OEY5Yll1UUxtOFFl?=
 =?utf-8?B?Mi81MkhUWXhXYURISG9lY1ZOMm5DbzhBR0RPOW5pRGs0MThSTnpRRnVsV3NT?=
 =?utf-8?B?YUxpSjFLYlU5U2FvK2F1YndRNkJWb2dxOFY0R01uSk1LV3hVMU5yWWR6Y1Jk?=
 =?utf-8?B?KytiaXhJdWUzTkxCbVhzTTNWQWhhMXZKU0ZYa3hJYjBGRUZvK3hXZWl0U2lz?=
 =?utf-8?B?NnV3M0VrYWRpMmUxYWRrM1A5ZjZiMUM2VERpTWhTYnVQVTVZMjJtcDNUVkJJ?=
 =?utf-8?B?cVRIZVBhd016TCtjeTFobFc0V2tYMk14eHRLUHhTa0RXeFd5UjJ6eXhSRzdS?=
 =?utf-8?B?Rmw3d09ucUcrcDM0WHBaQVRZaXl6MVVDcjJFYTE3WGJEck9FMGVmSUxucWho?=
 =?utf-8?B?Uk1Ya0NDWHRIK1psek5BbWt2YmdLYm9xRXMzVTVGRGFuS0M0TzN6MTI0Z3pj?=
 =?utf-8?B?ZHBxR0ZKRm9obm9FSHlhYmFObm1wTjI1b2FBV1FjdnRaZFdwZmN5QT09?=
X-OriginatorOrg: siemens.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 04dcfe66-2aca-4f68-5a9b-08df581e8c11
X-MS-Exchange-CrossTenant-AuthSource: AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 12 Dec 2026 07:07:13.3096
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 38ae3bcd-9579-4fd4-adda-b42e1495d55a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: YeeByHE4yZGb0Y3PMwN54XGInJNNZFuy8gcon+oFu/vJwbw99b1pq/Q2niE2GBELEkzWi6/9JovXUb7RZqb1gQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DB9PR10MB5786

From: Jan Kiszka <jan.kiszka@siemens.com>

Not needed for testing, so we can save its installation time.

Suggested-by: Tobias Schaffner <tobias.schaffner@siemens.com>
Signed-off-by: Jan Kiszka <jan.kiszka@siemens.com>
---
 kas/opt/ci.yaml | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/kas/opt/ci.yaml b/kas/opt/ci.yaml
index 0e5541a..b5f84d4 100644
--- a/kas/opt/ci.yaml
+++ b/kas/opt/ci.yaml
@@ -1,7 +1,7 @@
 #
 # Xenomai Real-Time System
 #
-# Copyright (c) Siemens AG, 2021-2024
+# Copyright (c) Siemens AG, 2021-2026
 #
 # Authors:
 #  Florian Bezdeka <florian.bezdeka@siemens.com>
@@ -22,6 +22,7 @@ local_conf_header:
     IMAGE_INSTALL += "customizations-ci"
     IMAGE_INSTALL:remove = "sshd-regen-keys"
     IMAGE_INSTALL:remove = "expand-on-first-boot"
+    IMAGE_INSTALL:remove = "man"
     IMAGE_FSTYPES = "${@ 'ext4.zst' if d.getVar('MACHINE', True).startswith('qemu') else 'tar.zst' }"
     ZSTD_DEFAULTS = "-T0"
 
-- 
2.47.3
