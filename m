Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=217.70.178.230
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796020909;
	b=cX/MuwjekhniUFtypdhO7tW/P5EeIWz4ZYn0Qgkl074rcDbmNJ365hJ2O74oltW5HkFS
	 cmlhOtacQfIdF+juqCLqlZ0iAGdqU7z1BZC7gInY8g5boOy5/vPv0YoEQuTwUA2gnfIKZ
	 j9YTjvuGtNF6sElRPCzEtBaUyJvwj7ey8MdyAdTOqe1xkX4tJxvAckBsh3Vzk8gd+MUJm
	 xAg797rW5c3TiTSiRztoum1SruKGf0bWIwD9UCGU4+ZcBvhAAV+5nMpnBF3tiZORFgzZU
	 vusoMzQrF+HxgNksFh2zkgOHzRePOvrm9vbV5Dwdek0V5e6LXKDEdjlfSAel+ZBvprQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796020909;
	h=DMARC-Filter:Received:Received:DKIM-Signature:Received:Received:
	 Message-ID:Date:User-Agent:Subject:From:To:References:
	 Content-Language:Autocrypt:In-Reply-To:Content-Type:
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
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:X-GND-Score:
	 X-GND-Cause:X-GND-State;
	bh=9g+p/dek0We+JOQ2l7gfY/oiYSszzykN+Q+GALXtafw=;
	b=GRXhyh9SZfbIXmrTA2ijsLW6WhP4nhLkbeyISdbjHYjd0hn/nDD6+i4alV4fNC1evCze
	 8aXAi8odUu+RbmBHIA6hGuo53rd8bbraJF3Ct0VaRJ1//0umnDPI9/aGBEqdW5W1ekrXC
	 Yj5baMdCZOJKH2s5AYi8q0TM9XD+7+fmBdq3ZLouig2U+qw45teq0DGiIKh/vmsHX74tt
	 YP7un6UuipYDnGyYr/kGgqQIqKh9Ig8a/NBlqx1XY7O1rG1ePNcD9yWfMd9BHMogeTXWA
	 lC5YBPSFG/XTXgtnn5R1mS01DsDLp9hqmh579XcdRprHZuHymARKtQMLcrkajJUTgHQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=siemens.com;
	spf=pass smtp.mailfrom=redirect.mail.gandi.net;
	dkim=pass header.d=siemens.com header.i=@siemens.com header.a=rsa-sha256 header.s=selector2 header.b=gNF50FLT;
	arc=pass header.oldest-pass=0 smtp.remote-ip=217.70.178.230
Received: from redirect.mail.gandi.net (relay10.mail.gandi.net [217.70.178.230])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A6910606A31C
	for <xenomai@lists.linux.dev>; Mon, 30 Nov 2026 06:41:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A6910606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=siemens.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redirect.mail.gandi.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=siemens.com header.i=@siemens.com header.a=rsa-sha256 header.s=selector2 header.b=gNF50FLT
Received: from spool.mail.gandi.net (spool1.mail.gandi.net [217.70.178.210])
	by relay10.mail.gandi.net (Postfix) with ESMTPS id 81BB142486
	for <xenomai@lists.linux.dev>; Mon, 30 Nov 2026 06:41:41 +0000 (UTC)
Received: from AS8PR04CU009.outbound.protection.outlook.com (mail-westeuropeazlp170110003.outbound.protection.outlook.com [IPv6:2a01:111:f403:c201::3])
	by spool.mail.gandi.net (Postfix) with ESMTPS id 404A9C00CB2;
	Mon, 30 Nov 2026 06:41:41 +0000 (UTC)
Authentication-Results: spool.mail.gandi.net;
	dkim=pass header.d=siemens.com header.s=selector2 header.b=gNF50FLT;
	spf=pass (spool.mail.gandi.net: domain of jan.kiszka@siemens.com designates 2a01:111:f403:c201::3 as permitted sender) smtp.mailfrom=jan.kiszka@siemens.com;
	dmarc=pass (policy=reject) header.from=siemens.com
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=w/BJAsS0aGIDu4WDtB0fwHkZAhe53YqcOj3HPGbHYHlEKm8dX/dcir/xcpgNezN2/NZCyv8I1w31W7JRdBIyTZUODWx8q3RpwYVdU012BKkgmq9BTZBlIKKJiZTyeLSrDKiA3bBcVORjVNBE2D/DkMRjpECxwVT3e2LHIhXg7QnDI0pQBaD4NqlMzFGNoq4oHInrC9pok5Jm/glcZh/kSPeUVoKb30VjEbe93hUqpHsg7vUkrCQ/vpFioEwUXlJ23cq2JYxGt0YGQtPxBp9+8JsTDsSM07ebmlw19Trw5SV7xAX5SP702+co0oWhrL5yoZetsr89SUFLm29EK66Isg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=9g+p/dek0We+JOQ2l7gfY/oiYSszzykN+Q+GALXtafw=;
 b=Tl3C0K3NQ+xz1U+LZPKaYZm/FPshsgrjQ4DtLNrm/boulXqMqcfsw+VCvxhhnsUBR1ASiLHBKOumfy66raIa3PpDmJAMpDBGLC6Q0APYDKX7K75n9gtJnKq5JaP7AHS6+D32SZiW/vdo3m0CZe0/3ph6pJneRJ9sL0TAZlRKTR/vrjTYCRtROTFEMa1e+ozFgCLu1aHJWSse65UFQh78Jv4ZB0x2NkeyWbkli+nM6PNZ0BH/DU6x+OTrdlA+TQ9xXk3mjhF7C44P9f7TmqWhWEKPtLX5yXLhuP5xhgoDacAzSaBKRvc6JYwzgSOKuX6tDQZVRQ637YujrLK3VKhN8w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=siemens.com; dmarc=pass action=none header.from=siemens.com;
 dkim=pass header.d=siemens.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=siemens.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=9g+p/dek0We+JOQ2l7gfY/oiYSszzykN+Q+GALXtafw=;
 b=gNF50FLTn02kzBb5PM0YM2oBw8c/zq00uHyqH1JwO5sp29IVeTSWeS58Wu3949PhmlyZC8vpOWmTkq3FTzpOEBwjF6ER3PP3xLZ+J815ojC1TiXsPTvvS0hltH+xDWp+5B7ouGK/Xkd2hTCuDcMS1crQYUMLBVWc9c+r1wnEer6Qor+w13tZ2YvKsA00q/TtH9slGR1zf462HwFej5fU87w9FNmNtfHinTW5Q47SMX9+BLlZnJoWwlydYzoGDQeHWFuUK90DXd+6JXaxQ+/hoqog0mrI5Bacs5wNRcg7coxv3OFUa/fYzt+/nqTfqGKcEBZ7puVeOyjrSoVD0dMQQw==
Received: from AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM
 (2603:10a6:20b:785::10) by DB4PR10MB6288.EURPRD10.PROD.OUTLOOK.COM
 (2603:10a6:10:380::14) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.9; Mon, 30 Nov
 2026 06:41:39 +0000
Received: from AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM
 ([fe80::fbce:789a:27cf:d1e]) by AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM
 ([fe80::fbce:789a:27cf:d1e%5]) with mapi id 15.21.0662.001; Mon, 30 Nov 2026
 06:41:39 +0000
Message-ID: <81387618-c55c-43c7-9c93-e9f808d2f208@siemens.com>
Date: Mon, 30 Nov 2026 07:41:38 +0100
User-Agent: Mozilla Thunderbird
Subject: Re: [dovetail][PATCH v2 4/4] ARM: dovetail: Fix VFP exception trap
 notification
From: Jan Kiszka <jan.kiszka@siemens.com>
To: Philippe Gerum <rpm@xenomai.org>,
 Florian Bezdeka <florian.bezdeka@siemens.com>, xenomai@xenomai.org
References: <cover.1794399047.git.jan.kiszka@siemens.com>
 <d37403e68eecae282d169dafe0a582acc273a607.1794399047.git.jan.kiszka@siemens.com>
Content-Language: en-US
Autocrypt: addr=jan.kiszka@siemens.com; keydata=
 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
In-Reply-To: <d37403e68eecae282d169dafe0a582acc273a607.1794399047.git.jan.kiszka@siemens.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: FR4P281CA0067.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:ce::18) To AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM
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
X-MS-TrafficTypeDiagnostic: AMCPR10MB992291:EE_|DB4PR10MB6288:EE_
X-MS-Office365-Filtering-Correlation-Id: d6bcc25f-afc6-4cca-557a-08df4eacfcd0
X-MS-Exchange-AtpMessageProperties: SA
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|1800799024|376014|23010399003|10067099003|56012099006|261026121527099003|261026140227099003|261022105027099003|261022075727099003|261028144727099003|261021121427099003|261021123027099003|261021135927099003|261102123227099003|261009223027099003|18002099003|55112099003|22082099003|11063799006|4143699003|6133799003|3023799007;
X-Microsoft-Antispam-Message-Info:
	VYlhlK8ITTypJH2v1YKcwoSaR7oQ7jmj5a1rVrGVe4jdWcargKdNT8XA4/c2e40N6plsAXVRaODQXAbXrV3bYKmPI9DIGfdbxAEZ+mqp4Z6tXH9ReCMNk2QISzRRvKmFR9WmgQXpHXJAf3Yy2GmWmAC9tbZb+kSpYlWDVTZQTPe6i0VwQwMfCh9xJc9F0M/G4i5aXnCoZpUJqjCNIccdq78Vx4/2z1TEYKO/DEo4eEcrthxoNC5xu4ZZtsZj1Ne/vNQf7Nx99dFgBG0yH4E1vYTyVpqytTLuWNItfueVCwvmHJ++xku+RFtuKOO9YvPnOQMZ78H0EqYFVRpOpKvmjwa7ZXBGqsorEu2xjghjXGVDOVJuh/P/aG1shiZ0mVtaQinpS3J1Ujv3HufZGyAc8GHYKuZUdF1hmZJ0rFxh2DtGVomgds6JSu0GHxCXJ1sQfAZwIEKjEu1GcxUQLHDnN3Ks8LfIhz2IgZ4k+OizAG34TuMWwHfvD9mdK362GJN9Giy6J1dSGnw6TV9hTZb5Sc7VyihEPJ16PRUcWqV2VGV0tHoV1m1dQfUxyOYkkxev+LmvnukWtX+tpH09JNtbOXLOTh1XFbHpCvLs4vcpL30=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(366016)(1800799024)(376014)(23010399003)(10067099003)(56012099006)(261026121527099003)(261026140227099003)(261022105027099003)(261022075727099003)(261028144727099003)(261021121427099003)(261021123027099003)(261021135927099003)(261102123227099003)(261009223027099003)(18002099003)(55112099003)(22082099003)(11063799006)(4143699003)(6133799003)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?dHIyNm5CbUVmR3R1b2ZlNUNtTGUvNStUNnBySzgrczhEbllndlJjN2EvSm84?=
 =?utf-8?B?WDJSY2JjUjZIdUtWYno0b0JzVHROWUoxNnY4ZmtVZlhYdVJJWm9VU2h3RUhu?=
 =?utf-8?B?c1ArU1I1Nzd3bSt0UFF5NWx1amdUTjE0OWNhLzZVRWtjU2oxOW01Tm9iaHZa?=
 =?utf-8?B?VjhpbTFZaUdETmxJS0NJMDdyUWduS1MrNWgza1VnSUV3MERNSG43amptL1VC?=
 =?utf-8?B?L2R6eUZZaGtIcDFKN2FZRHpUM3l0UUxxbmUvRUFFNllReXNock9nVU0zc08w?=
 =?utf-8?B?TlVDSzNKNUQ2b3ByUlVPNmdrREU4V0NLMVlHbDAwNWtkWitPR2FjNkwzRlQ1?=
 =?utf-8?B?bFgxSE9rZGVYZHl3Tkp3RjNBYU5FcHVUWHRpM1NSQjRNaWpSZTVYdGhoaFln?=
 =?utf-8?B?SlFIY1JreDJRUHhQQVZjeFVkV0pXSGphT2g2THJPdUlvRzI4Wm9YMVdjSkZG?=
 =?utf-8?B?TVJGL1JaUHM5bTNLWVY3bTBHOFVsbm5pZTY4NDFqWFVrTzJOZFdMUHZhczQ1?=
 =?utf-8?B?TlVMSTB4aXFQeSswMTgramY3NHpTSkRKQXJieFdhb0JEc2RBcFNxa0FuelR6?=
 =?utf-8?B?bEhmaUVwUjcrRlR2cklKUDk2QWxQVFhKTTBVZUNIS0RvdURxSlhTWU42ZE44?=
 =?utf-8?B?RUt2cUx6ZE1hQnhXNFdVNVVURTdvbUxldkNESXlIVUZRN05JT2xIVlNOTjhH?=
 =?utf-8?B?d1VESHpEY0xQRm5qT2RKczMrLzVON2loWU9JT01YZFlDaThDQXNjL3RKazlL?=
 =?utf-8?B?OU1TaUFqUGVlcjZjb25XNWZJNk5IRElJelFmTUJtb2xqbHdwSVB4REg5NFpW?=
 =?utf-8?B?aXZDa1ZXb3Znd0tWRWhnbjZ2MUNCVGoyam9jK05BYUhCZHlab2hwSUdzdUND?=
 =?utf-8?B?eVEzTGhDckpWRGNtanp0MGRmeDFEU1k2QnREOEdqc01rY0hDUnJJNFU2Rm5R?=
 =?utf-8?B?djV6Y25NdEliYkpNa1l0MFVER09Wem1vMlQybWRxUjY2SHc5Y21BemRqbkho?=
 =?utf-8?B?cmRrazg1RVpLSlNNRmdQd0NvdkZyQit6SldYd3N4VjV2eE9ucS81VGtsZGEz?=
 =?utf-8?B?VDBFdW45M3JvZk9tWE40WjgvUWZHSEJ6bndtSEVtQWZqYmY1N0ZYWUdaMjY4?=
 =?utf-8?B?RTN3bWRGdFArSVFPRlQzVUpuRG9XSHl4UHA0WWhQMERHWHMyTEZic1RMclcz?=
 =?utf-8?B?Vm5RVk9GRGJoZTRGTWdCODMwUE5pcDNGQmY0TU51bEZQUGVEby85NTRGRXI5?=
 =?utf-8?B?Vk14bDdoaXUzODlBK1FESGlNR0FmYVNwNDhqUGpmOE9kL3JpM0IvT3U5RG01?=
 =?utf-8?B?RU5xMmVRV1JwZjB1WjVKL0lLbFFLcndtMGVmVUVtYy9YbkdwcVdwWU96UzdV?=
 =?utf-8?B?Mit1Q3NlbE0waGdJVnRWbDd5YnZ3dHk0dlJjcWRmdWg2UGNyT2Nwa1dpMVRp?=
 =?utf-8?B?NHAzZGgyazBNaGN5ZFRkTTFkRUJIaDhpSFFXU2pyTEtLZW8rRk4xMTJ1bWo4?=
 =?utf-8?B?bk1JR0VDWXNGeTNGMHR1SG9yRW9kMVNhUFFkNlpZYWtWMzJVRGZPY0FzK25E?=
 =?utf-8?B?ZmdQUSt0M0Q4aG04RW9GcVdXZTN3VmNBb1I1ZWJaWWZmV21FblA0WUYwWFFO?=
 =?utf-8?B?R2RGUk50SHJpWFNXa2VTVmVlaE5scUs2QlBvQlBBaElRYk5NakNIWlI3UzdZ?=
 =?utf-8?B?UjY2UlVCUVVZdlFnbDdWTjdtWlExY3BOc3ZLL3M3ZGhteEdHQkdMRU1CQWZp?=
 =?utf-8?B?T256Nnp4ZDdoQTJRelMrM0tXNU9rTXJYaWxRZ29iL2FlOE81NkdHYm8vOHR6?=
 =?utf-8?B?KzBRTVNXc08rRmpVbG1nZitrRWlWK1NvY0FKWGFNVnpuUU1XNzhRL3pHVmdO?=
 =?utf-8?B?TmZ4Y3RsNUozVkFuaStiS0dIcjBZTTZhait1cDU1eFFkSTI4djU4SjFGRkxE?=
 =?utf-8?B?MTRQZHQ2TW1mQy8rQ3pXSDNkL3Q3ampabXZ1dWFwMU9xYUt0Y2FTNEdkWWNl?=
 =?utf-8?B?OHJMK0pWazRaS1ZmUU5Qbmw4Smx0ZGpkRy96aHJRTlozdzFVN2NOOHdKTmZU?=
 =?utf-8?B?N1JXWWEvUXNwdHdUVmV5SVp0MnBNcS9oZVFIaGZpQnc5RG1CekNGdVc2RzFq?=
 =?utf-8?B?QU11NjB1eFdvSFJUL09SRUxtV0s1YlZJTHJJSW16TVlyZEJQbUh3NS9aM2hl?=
 =?utf-8?B?b0MzcnJsM0RqVFA3TVQzNCtOaEtVV1YyYU9ScFpRR2VITTc0WUNKNm5QKzNp?=
 =?utf-8?B?c3R4ZG5DVVJ2TUJ2aXpYam1QT1Z0Yk1xSmFUZlJzUVpTdzIyRlFORlBxeHo1?=
 =?utf-8?B?c1VyWmdNeWdET1JlRlllb2Q4N1VrNlhvVkZOMlZUZ1NRZGNHejRRdz09?=
X-OriginatorOrg: siemens.com
X-MS-Exchange-CrossTenant-Network-Message-Id: d6bcc25f-afc6-4cca-557a-08df4eacfcd0
X-MS-Exchange-CrossTenant-AuthSource: AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 06:41:39.3951
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 38ae3bcd-9579-4fd4-adda-b42e1495d55a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: mT7NNuw6CGx2QwwrIK3CKh2hASHBA3toGV8nRjzPWQ4q9PkxjxSSoaph6RF+seZR/mAsUAWJ/4FR815VLQ2grA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DB4PR10MB6288
X-GND-Score: -100
X-GND-Cause: dmFkZTE45oe/s9kvIye8NT4P0lG4rjqs4Qmz5ECxlCkOptNH8zGwKI32GP5S2l7K+9bLtwFMNSiNF091C6dDPxmlhmxfrlqu5n3HcApk5Er7T4zaDq8IotcAoaESs+FWOmZ14jil6SY9SXEQ4kbAoB24rZtqZoWbDQriG7PZCUGTSQRmUCF2+tHL4gcLRlebXPyTgXMT32ta8fCRGgl93tFKYeSNNAMyNFE5Z0OMnqnangaJPr7cj/twdyEJYJhLUh68z3THkZqvPbhb22OBsrWHf3G+W3iazD53jBShvCeGTfX+o6UYmH5JXm79Lf3XMDmHGvDGq3KRRZlvS5+0NzwFV3C3rFSazyNWwFCXvqTJllPU4XiCSAWBTIEUZyWQuS2qatAcDojOYzBCF2kSTDq/2vs5Y4OEY8AcVcFhmDhB8Z+tT3bNAbcKKDBUKqACC/o7rqC0q2Z+dncGtd9LvKit0pbI6oVUN085WoVk9i2s7QpPE8ppQ1D6Ned3s24sF6jztP2x/bfxt/FSQiOy6m6cNl03zfM9Ei1pGiKzfI/C7QnrDoqKjmrJz7lim+UpD4wrbFBqrjn8pdecYGYmvg/LTMWute2bEw4E/B/Jte2WCFzemozYCjj69xAxPZ7sJSQdGstVkZtPMjjixmDBsFrNa8qKBlT/GjfUOxUBZiMwMdHQSA
X-GND-State: clean

On 11.11.26 13:10, Jan Kiszka wrote:
> From: Jan Kiszka <jan.kiszka@siemens.com>
> 
> The trap annotation of the VFP bounce path predates upstream
> commit c0b5195bad63 ("ARM: 9426/1: vfp: Move sending signals outside of vfp_state_hold()ed section.")
> which turned vfp_raise_exceptions() into returning the si_code,
> deferring vfp_raise_sigfpe() to the exit of VFP_bounce() after
> vfp_state_release(). The Dovetail hunk was kept in place verbatim,
> which is now wrong in three ways:
> 
> - for VFP_EXCEPTION_ERROR, SIGFPE is sent twice: once from the
>   annotated block in vfp_raise_exceptions(), once more from the exit
>   path of VFP_bounce() via the returned si_code,
> 
> - the deferred signals for regular FP exceptions enabled in FPSCR
>   (divide by zero, overflow, ...) are not annotated at all, so an oob
>   thread sends them from the oob stage,
> 
> - the annotated block runs within the vfp_state_hold() section, which
>   under Dovetail is a hard_preempt_disable() section. If the core
>   demotes the thread to in-band from there, hard_preempt_enable()
>   pairs an oob-stage hard_preempt_disable() which did not touch the
>   preemption count with an in-band preempt_enable_no_resched(),
>   unbalancing it. Besides, that was the very reason for the upstream
>   change on PREEMPT_RT.
> 
> Move the notification to the exit path of VFP_bounce(), after the
> VFP state was released: if any signal is to be raised, have the
> companion core demote the thread, or skip the signal if the core
> decided to handle the trap from the oob stage. This mirrors what
> arm64 does for ARM64_TRAP_FPE in do_fpsimd_exc().
> 
> vfp_raise_exceptions() does not need the register frame anymore,
> restore its upstream signature.
> 
> Assisted-by: opencode:Fable-5.1
> Signed-off-by: Jan Kiszka <jan.kiszka@siemens.com>
> ---
>  arch/arm/vfp/vfpmodule.c | 27 +++++++++++++++++++--------
>  1 file changed, 19 insertions(+), 8 deletions(-)
> 
> diff --git a/arch/arm/vfp/vfpmodule.c b/arch/arm/vfp/vfpmodule.c
> index 4bbe92c619f2d..5589eb76379b5 100644
> --- a/arch/arm/vfp/vfpmodule.c
> +++ b/arch/arm/vfp/vfpmodule.c
> @@ -283,7 +283,7 @@ static void vfp_panic(char *reason, u32 inst)
>  /*
>   * Process bitmask of exception conditions.
>   */
> -static int vfp_raise_exceptions(u32 exceptions, u32 inst, u32 fpscr, struct pt_regs *regs)
> +static int vfp_raise_exceptions(u32 exceptions, u32 inst, u32 fpscr)
>  {
>  	int si_code = 0;
>  
> @@ -291,10 +291,6 @@ static int vfp_raise_exceptions(u32 exceptions, u32 inst, u32 fpscr, struct pt_r
>  
>  	if (exceptions == VFP_EXCEPTION_ERROR) {
>  		vfp_panic("unhandled bounce", inst);
> -		if (mark_cond_trap_entry(ARM_TRAP_VFP, regs)) {
> -			vfp_raise_sigfpe(FPE_FLTINV, regs);
> -			mark_trap_exit(ARM_TRAP_VFP, regs);
> -		}
>  		return FPE_FLTINV;
>  	}
>  
> @@ -437,7 +433,7 @@ static void VFP_bounce(u32 trigger, u32 fpexc, struct pt_regs *regs, unsigned lo
>  		 * unallocated VFP instruction but with FPSCR.IXE set and not
>  		 * on VFP subarch 1.
>  		 */
> -		si_code = vfp_raise_exceptions(VFP_EXCEPTION_ERROR, trigger, fpscr, regs);
> +		si_code = vfp_raise_exceptions(VFP_EXCEPTION_ERROR, trigger, fpscr);
>  		goto exit;
>  	}
>  
> @@ -462,7 +458,7 @@ static void VFP_bounce(u32 trigger, u32 fpexc, struct pt_regs *regs, unsigned lo
>  	 */
>  	exceptions = vfp_emulate_instruction(trigger, fpscr, regs);
>  	if (exceptions)
> -		si_code2 = vfp_raise_exceptions(exceptions, trigger, orig_fpscr, regs);
> +		si_code2 = vfp_raise_exceptions(exceptions, trigger, orig_fpscr);
>  
>  	/*
>  	 * If there isn't a second FP instruction, exit now. Note that
> @@ -476,13 +472,28 @@ static void VFP_bounce(u32 trigger, u32 fpexc, struct pt_regs *regs, unsigned lo
>  emulate:
>  	exceptions = vfp_emulate_instruction(trigger, orig_fpscr, regs);
>  	if (exceptions)
> -		si_code = vfp_raise_exceptions(exceptions, trigger, orig_fpscr, regs);
> +		si_code = vfp_raise_exceptions(exceptions, trigger, orig_fpscr);
>  exit:
>  	vfp_state_release(flags);
> +
> +	if (!si_code && !si_code2)
> +		return;
> +
> +	/*
> +	 * Dovetail: the companion core may handle the FP exception of
> +	 * an oob thread entirely from the oob stage, in which case it
> +	 * does not demote us to in-band and we must not raise the
> +	 * signal. Otherwise, we run in-band from this point.
> +	 */
> +	if (!mark_cond_trap_entry(ARM_TRAP_VFP, regs))
> +		return;
> +
>  	if (si_code2)
>  		vfp_raise_sigfpe(si_code2, regs);
>  	if (si_code)
>  		vfp_raise_sigfpe(si_code, regs);
> +
> +	mark_trap_exit(ARM_TRAP_VFP, regs);
>  }
>  
>  static void vfp_enable(void *unused)

What do we do with this one? The AI failed to find a test case that 
allows to stress this on virtual or even real hardware. But the current 
code looks wrong.

Beyond that, these are still in my queue:

- https://lore.kernel.org/xenomai/4d7b7926-4a09-40c0-b4e8-d5512f8107ef@siemens.com/
- https://lore.kernel.org/xenomai/ca829aa7-2caf-493e-be78-e5a97e624e0e@siemens.com/
- https://lore.kernel.org/xenomai/ccf75b59-e0e0-45c7-a7bc-7d3bfaa3ee3f@siemens.com/

Jan

-- 
Siemens AG, Foundational Technologies
Linux Expert Center
