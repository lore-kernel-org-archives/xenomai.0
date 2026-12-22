Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.162.64
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797978585;
	b=xT4lxuazX09Qao7UyExZaJu5ounxuA6XJ7DAs7YDV0uZujzSRQ7nOGvO93eoMJUxhfdJ
	 Z4Ajg9Iv2SAEf62bNE++v6Lw6yEfiV09W9IIQlaybv5+iCwyjZ0GzyKONB37Ez8XOzBEH
	 sJfuQibZ3tFvycPw8J8qceX2yU9yeaMirf+fQAtnyXPwsCJZlSXfvl+rcPNx2rr7K+fGZ
	 pKdNkOdWDChFdiINwNdai0glxTepd4G88SvJtKYeLt9EJg5kyZAoIcbpkbFki4CyQsOlK
	 SYgSrrusFgwDEIgsZLApNsuyCfbFHoZe7euTjefjkW+KnpgboHd/bN18kao8UXQwGlg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797978585;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Message-ID:Date:
	 User-Agent:Subject:To:Cc:References:From:Content-Language:Autocrypt:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding:X-ClientProxiedBy:
	 MIME-Version:X-MS-TrafficTypeDiagnostic:X-MS-PublicTrafficType:
	 client-request-id:request-id:X-MS-Office365-Filtering-Correlation-Id:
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
	bh=q8QHC7jqREdHl0nPoKI37ksH1g33R1EO/IT40VXhJD4=;
	b=iBlksrlhd9LaUPrdIJOvtuv7bZscFjIVDtiTQiYUN9WJGxGb8mOkzce5Oa+RYtcAamEH
	 +5Zk/afXq/ia1UcY8xFxfI9Erp+om8YLgVVJxB6zi//eydbSCVtKe2LeLPTVpLxnLWTNm
	 t46jvq/qLM6LPq247pye871f8q2isooQyWwaxJxGs4q3DDWuTgr+mJBZlFKFF9ePjoncQ
	 t38GhPKlVuQ2QFwiu19jJ0DtBk2M9/C3AJqeNhqedkvsTrlWtl6lE2aeaWjVOAXlTykOz
	 aFX3ldBQlzlGgtcfCMZ3BsKXucQxeWojubWJX4ajvAIoYuALbikAcemRrIiV7FIxsNA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=siemens.com;
	spf=pass smtp.mailfrom=siemens.com;
	dkim=pass header.d=siemens.com header.i=@siemens.com header.a=rsa-sha256 header.s=selector2 header.b=mQdyCiMz;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.162.64
Received: from PA4PR04CU001.outbound.protection.outlook.com (mail-francecentralazon11013064.outbound.protection.outlook.com [40.107.162.64])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B4DEB606A31A
	for <xenomai@lists.linux.dev>; Tue, 22 Dec 2026 22:29:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B4DEB606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=siemens.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=siemens.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=siemens.com header.i=@siemens.com header.a=rsa-sha256 header.s=selector2 header.b=mQdyCiMz
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=OZJddoaQFVETwUpm1FJa9btPKlGLa+CBK6jKNY+aiKcHNPHBs+l2f87rTZ5hB00TRzojP21EHJwu8R+H87ua9POxwKeZe1/RS+kTuGZ+qzL4cWKughiAB1FRtxoBq4WrAlmJE5H3cTwtqBi0TmjL+cHrx8gdXURFdqtAQiJw4AazsLqJIjm5Zy7XM33p2c/qUnl4hE6Nm/cMcxQv6f/3vN6X1Q2sJs4/a4WvcgtUEXIdBLWD7RHRYnaP/JWbT9cuxaoU15bAxUe+hfDluaKgs+9UvYc98cC1TsXLZQvkHbF2jV7N5F7x12SKmwPkJ8hY1irFI7InjLKfd8g8w6PI6Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=q8QHC7jqREdHl0nPoKI37ksH1g33R1EO/IT40VXhJD4=;
 b=ch+X8WNVpauoKglOC5Gp8OeAAuXELPaz/BlkqsIEMzo7mGrNOPPABgXogKPxS6NZ7kACYpeGDNGZjk+yxY65rADJoYQ5Thh032k/+sfT0T4bXAgMVTz7pax73rbc3qYeTdCmXAKenFFSq+J1nQ/3rrNiRVAyRUBCmDrEwj4Cv/HVZM50Zi2HhxzpmS0u0zm6wT/lIkXKcvg9wS5mMXgKDVigPwOK/Xql/gWs5mdXlKnJg1jhWutqcZcxC/SfWuGQUjbd5c3ADHJCnE78Z+LnOrQHrXToQ4TWeFVq+zeUI+/8Jglc60+OPwhnvA3FqX1PkXbSl/5OfCs4fwDXbV8i5Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=siemens.com; dmarc=pass action=none header.from=siemens.com;
 dkim=pass header.d=siemens.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=siemens.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=q8QHC7jqREdHl0nPoKI37ksH1g33R1EO/IT40VXhJD4=;
 b=mQdyCiMzzmwY30ceRt8l1PPaQfgI5igbTMb17fcXulH4Gbrxk4HNNQfJaJYk9d1LZtrcB8zhuaXX047MiK+aZl2SH5YjNcWxhGNvVfTGmsnXAhJbxlPEmGJm0lwqcnJzoVQXCMODSZBvHTB4duZD4y9V2zX4Z18Bjy08SNcAaYBsYBIz8pwnL1IpTzPwXkMwHWKmeLlGdIvzOOF3gvEks42Hxf83u6PPtrZjlETzPlp9DZJIUDQupKqyVqyzbRDYcsqIe1oMVl01TMXgrt2CFmfmYvwZePfQL6j8efVGPl/1A4a48buE4ZyiTqfkCIpa02hht6sVX1D7Ydz6CcbGxQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=siemens.com;
Received: from AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM
 (2603:10a6:20b:785::10) by PAWPR10MB078087.EURPRD10.PROD.OUTLOOK.COM with
 HTTP via P2P; Tue, 22 Dec 2026 22:29:41 +0000
Received: from AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM
 ([fe80::fbce:789a:27cf:d1e]) by AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM
 ([fe80::fbce:789a:27cf:d1e%5]) with mapi id 15.21.0731.011; Tue, 22 Dec 2026
 22:29:41 +0000
Message-ID: <64ed1815-0a58-4c60-9655-620088e29ccf@siemens.com>
Date: Tue, 22 Dec 2026 23:29:41 +0100
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3 0/5] Cobalt build and time64 fixes for uClibc-ng
To: Yegor Yefremov <yegorslists@googlemail.com>,
 Florian Bezdeka <florian.bezdeka@siemens.com>
Cc: xenomai@lists.linux.dev
References: <20261130094412.1802041-1-yegorslists@googlemail.com>
 <f0ff8b21-e6a4-47ee-a46c-c83407f28c71@siemens.com>
 <20261218235816.2290071-1-yegorslists@googlemail.com>
From: Jan Kiszka <jan.kiszka@siemens.com>
Content-Language: en-US
Autocrypt: addr=jan.kiszka@siemens.com; keydata=
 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
In-Reply-To: <20261218235816.2290071-1-yegorslists@googlemail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: FR4P281CA0295.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:e7::9) To AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM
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
X-MS-TrafficTypeDiagnostic: AMCPR10MB992291:EE_|PAWPR10MB078087:EE_
X-MS-PublicTrafficType: Email
client-request-id: 3d254a06-b26d-4f4b-b262-7b1e59e2a249
request-id: 2e4c24a9-79c0-4da3-d387-08df607b1271
X-MS-Office365-Filtering-Correlation-Id: 2e4c24a9-79c0-4da3-d387-08df607b1271
X-MS-Exchange-AtpMessageProperties: SA
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|376014|23010399003|1800799024|56012099006|11063799006|4143699003|261009221227099003|261009223027099003|6133799003|55112099003|22082099003|18002099003|261021121427099003|261028144727099003|261022105027099003|261026121527099003|261102123227099003|261026140227099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	JbSa/Au1pt/HN4VWUzLyFJbZavLO9ZSdd+SA8h00J4j5Huv8Su3lHrJ3puLOcSqk7/wSwfBgDxYQkA0BWls8y8phgl/4ZDbdbF9AMyBSTIUv1hiESOMEaGclWHjsFyXHcskK0TSME+wg38HVmaymxW7AWmcu0OIxkygL+8+ONuIm0vOQTey/U1UXJl4F/PM86hC6txbMZJFJUnqXV9wzchji6s9VfnMw3jxewgzqglzh0tp9Clncn6M0TFq/fR4DvUwOdFAdPJBQdn/BZXhPRp7Ng5lGTsY+lG+dvW2GY9lzijWqZl19h/da5rKe5N5+MVvy7uwqcxpwTo293sfdwz5KYitI1FjrIgUZ1ZaWY9RESdPIsSBu/5Q1Mz5siZ9K2Jg/7quyRWX0RKvsCXYa+bFvQ0KLIdaLmmvcQyoE8418mIN3Gs2wDuTp+4w5wrgSq2+gaB41gKCnAgwrBhSzKBAylq6nNv0TcV3xCxnzVKXLJP7XfVHpH5TtLq/4zo8OwTJ48FJYgKavFTTo3IhD9QDKsdNpWOYn7cUFSW84C5W3Qt9G7+YK5NGtInvo8yDFiEBDk29FrOy2n7m81RXpQOLhukQWnm1+ag29X66QkK8rrmVw/ni5SmdlqOylqP7T
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(366016)(376014)(23010399003)(1800799024)(56012099006)(11063799006)(4143699003)(261009221227099003)(261009223027099003)(6133799003)(55112099003)(22082099003)(18002099003)(261021121427099003)(261028144727099003)(261022105027099003)(261026121527099003)(261102123227099003)(261026140227099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?cWtWVDE0enYweVE5Z1poM1p2ZzR3bi85TE82TXBVVkc1SUJCMTdySUhtZ0gx?=
 =?utf-8?B?aHhGemlFSXdCQkV5UkJtTlE3Qk9TK3czLzJRSmh6NlQ3ZGNDeVlhcG8vbSsz?=
 =?utf-8?B?cGtoMkxQZUxydXF6QU83WjNlcGZ0ZCt3eGVnc2pOT3BpaTREQkF2d0tyYkV0?=
 =?utf-8?B?amRJQUpwWTExN3Fzb0JVZVVVelhxSTJ6cmZHU0hlMkZYNFgxWEJ1TVlIdTBZ?=
 =?utf-8?B?bngxSWk2dTB0bTAyc1FlYTdIeHd0dGZhZEZsVUlobkV3Nm1Sd0pqRXlvcE1z?=
 =?utf-8?B?Z2hiYkVMSHFGWGtvaUFLWjJtVmFudkpVL1E0OVFxT2tKQndXMm4wdi9yRmlk?=
 =?utf-8?B?MW00dlUrRURnamdmNUlFRWl4c1BGRnptT1ozZEljaTJFVmdTbHhCUnRTVVRx?=
 =?utf-8?B?cmt0aTNmOVlnbi9VZVgvL1RJcEVNWFVKZmF4dy9ENVRXVU5tVHdXamYwUmxX?=
 =?utf-8?B?NDlNYmlQTEhJTXBLdjZiZ1ZaNEJ5czZvdW9wQXNLY2k1UUwrRllhenFIVTRu?=
 =?utf-8?B?MHJnOTllMG13aVJvS2lzcS9jRnVsY09XUUlZeEltZEFHL2J5eFJNdzlzMWsr?=
 =?utf-8?B?QWZMTGxOUmdnNDdsbjNXNE9LaWVWZVd3M0JtZC9TVVE3TDZ1NDU5TGwzbHg1?=
 =?utf-8?B?V04xN29WczBmVWM3Tmx2K1JOVXlZRndNNGFhSWVhdmVJdlcvN1ZoczhucHg0?=
 =?utf-8?B?N2xSMzlWM0lEbzRzOWVyRHVOaXNKbnk0VVNmZXh1bGlyWTBnRlB4UTNZQWtP?=
 =?utf-8?B?MlFubDg3dnZISFFMOWdxVzVFcDhHRHFEQjVHMWYvemtGOEJubGorWjBJUlhH?=
 =?utf-8?B?UGQwRnpOY0RnZWlrVDV2K1RhSVROSGo4aGVJTXk5MytuY002WW1TR1gzT0h5?=
 =?utf-8?B?TUkwcytIV0Q2dkpLMXNmQzQ4UHlFTDg1RzErK0ErbWRPQzBLQzBKQU50U0hv?=
 =?utf-8?B?OFhONmxoL1NMbG1VODhnbTVPN2pWSDI0Z0lIdzBTa0J2bWNnRGxEZGhaSm9n?=
 =?utf-8?B?MkpLNmd1L2dITDFBM0VtbjhKeFZaT01GMTl2cUF4SFhEUmFKaWtwVkxCSlJE?=
 =?utf-8?B?NGVSTE1JbDhLRFFZRVp1MlJJeldOYWROVk1kU0FER0JaSENpeVQ0L05Icjcy?=
 =?utf-8?B?RjJ6WDZpNlZ6WExWYUNHcElJOTFXcFpCWDlYcUZTYXpGOFRMV2VibXdXa0Ri?=
 =?utf-8?B?Z0llLzNVZG13T1EyTzV0YlhuN3JENVdkbW1QWlZHRkQwVFdzZllpQkVYd1VF?=
 =?utf-8?B?dWFRai9xaXlLMVBwR1B1OWl5OU5Rb2hpb1pWTHljdWJqemxtd1lwU0VSOGhX?=
 =?utf-8?B?dE55dWlvcTJ2d245QVpQelZlZnROaDBkV092dFdvZkY5dzEwWHEwcXlKWjRo?=
 =?utf-8?B?WFdvL1ZHcWdyUXVGcWM2N3hqY0VRcWVYaDgxdmRLQ2ZXUFVqbzZPMmMzS3ZQ?=
 =?utf-8?B?TnlFMERsSWJsQ1dhY0Y3bEcxNFA5THdNZ0RvcFNMTnJzZVpaYTZBK1E5YXFJ?=
 =?utf-8?B?UENONDFlbytqdmdHVElldGh0cHVrWFNqUDVaNUJsT0Evbmk5MmZJZ0Zpa01D?=
 =?utf-8?B?Y1AzYU5uR1JjNEFmWFU2VEZnK0tnUjJ4YXZINXdpZ21RNDF0K1hQeVcwMGt2?=
 =?utf-8?B?cU5JNnVPMU56MWhMclU5K0FvbzMwSmFOdENMbDMwWHpuSndXT0NHUWpXWlVC?=
 =?utf-8?B?dXVZVVRGR1N4M2FPcUwzdnRPMmthQm9CTmZxMVVvc1BOL3BIVi9HWEc5c3Jr?=
 =?utf-8?B?b1FiWDhkdnRlbWVWUE1ERWp0T1pDVjhOUlFLZGIyL1VpTDNKQVI2YkxsTFQ1?=
 =?utf-8?B?RXVqdVlGcHZEYVZHazJXUDJ4Z3JQaHdhVUIyRWVXYjVlbFlBUjRqVmR3WUhl?=
 =?utf-8?B?aGgxNUE2cStJQi95UHpuWlNQU0tDYk14R2duYzFvcXZmV2lyRDhjRnNKbEt2?=
 =?utf-8?B?cE9aMGQvTmxBamsrck1aYzZoS255QUh6aEJYRWgxZzFLSTlJWm5HdWJFTTVv?=
 =?utf-8?B?VnlCMkpJM2VSWmhhUWVqVW05dXZqZGNhREZFWEJyN3RlUCt1Z0k3elcwVU02?=
 =?utf-8?B?eTc2TnJrd2pKdDE2SlZLanRQa2w2SW5YSkVmMFdQR2p1NEdFeUZ1eHBWcisw?=
 =?utf-8?B?aENJVkptaUwyM2lkd0VwUVgzdlg4NU52d0pDV1M3dkV2UWIwekNwL3d0WjJL?=
 =?utf-8?B?Zlhybjc3THJ2V2ZrRWZPUXhtc3ZFdGQvK1I3NkhjLzIwWDdvdUFjRlZ1Qnlh?=
 =?utf-8?B?WVBBTEZzbGZsd2F6dkpZcWRRd2tKSnFud09zcXlVVEpNbzdXZlE0eEJIUG8v?=
 =?utf-8?B?Njg2QW92aDNrVW1mUjJoVHZUS2tIdkpyRzcrNXR4bExlQ3UvbTNtQT09?=
X-OriginatorOrg: siemens.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 2e4c24a9-79c0-4da3-d387-08df607b1271
X-MS-Exchange-CrossTenant-AuthSource: AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 22 Dec 2026 22:29:41.7283
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 38ae3bcd-9579-4fd4-adda-b42e1495d55a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: F2u1n5EmPsVbma2yZy869FNPCvFDpNTzYaC7AjZ3UVUm/7Ddawmz8WZyINtVI+qMtIReWLx/qQ6xZPJV8XZ5ww==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PAWPR10MB078087

On 19.12.26 00:58, Yegor Yefremov wrote:
> Hi Jan,
> 
> On 18.12.26 14:47, Jan Kiszka wrote:
>> Thanks again for this. Lost track: Where are we standing?
> 
> Florian reviewed v3 on Dec 3. He wants a single define, XN_USE_TIME64,
> that replaces all __USE_TIME_BITS64 users at once, with 3/5 and 4/5
> folded into 2/5, and he questioned the select() fallback. The same day
> I asked him which meaning XN_USE_TIME64 should have [1]: "time_t is
> 64-bit" (__USE_TIME_BITS64, which is also set on 64-bit glibc) or
> "time64 on a 32-bit target" (what the __TIMESIZE == 32 checks are
> for). I haven't heard back yet. Once that's settled I'll send v4.
> 

Florian?

> 1/5 (__OPEN_NEEDS_MODE) and 5/5 (ADJ_SETOFFSET) don't depend on that
> question and still apply to next, so they could go in now if you like.
> 

That's what I done now: patch 1 and 5 are in next.

Thanks,
Jan

> [1] https://lore.kernel.org/xenomai/20261203154733.2377095-1-yegorslists@googlemail.com/
> 
> Regards,
> Yegor
> 
> (Status summary drafted with help from Claude.)

-- 
Siemens AG, Foundational Technologies
Linux Expert Center
