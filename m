Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.66.61
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797459186;
	b=ezZZOmpA38C8gO+Mv/UEeksHXxsu8XYcXGpvuNBF4AVhXx6RDQyx4Ckgp8s5/gBkQMdb
	 c2cj2HqmRAutC6niOsPQRUnd9RMZcJTc1OaWVdraVEAcAvKOuHMdQeXqKLLiKRTzdWkF2
	 ql0a9OZUuBiYd/CTW9vOmoHZwxtT24pPVqQ/07PLBJ3IxcZ2ZUICd048c3iRQFN2G4yjY
	 F0ZuKAUbBKyxYzYwuZYDgSIe7FCL7HGgthVKhvFPiCm54FvT4GEY2QArDkBRsXjBgXMvl
	 RaPDVc5yJFSiqoRNlkr4OJO52axgNQyw95GH9vPmH2sE2SV65gmQmij1sFudcFBZeVA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797459186;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Message-ID:Date:
	 User-Agent:From:Subject:Content-Language:To:Autocrypt:Content-Type:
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
	bh=TzxR7bSjhb8rXflhgEAXljadA/2y0uYdjxC0EOMKSso=;
	b=YHRKe+RYJ6pFMCQlkbH7Zwt8XUZTe2XsO7BxsRYNr2NTzMZVFqRS1I7nH6eHy10sh3Ka
	 81JMIPjEztAWOMWtpbYo6xoUe+pcaNT9jLjuJGs/v3QfGbrj08+mFh2rOHDdZiTk+P2qi
	 52TH6ADnRMh02e5rK0ZxH9woiO8ifhhLHvHprCS5mG+LhbQqmHr9K6hlO/1gpSuS/HC+X
	 RFIVT4cbfo+cJm+ouLZ5O0/Je+LCMu451JqnDqo62rl8WWKcD/gNxfIW8lG1CJPM2KZSB
	 cPjZGyfYsF44p6bdt5buEjarkmccXX4gYHYnMEVu8LaAPWsEbzzarMofmzWiDb/TvJQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=siemens.com;
	spf=pass smtp.mailfrom=siemens.com;
	dkim=pass header.d=siemens.com header.i=@siemens.com header.a=rsa-sha256 header.s=selector2 header.b=K7rfkb0x;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.66.61
Received: from DUZPR83CU001.outbound.protection.outlook.com (mail-northeuropeazon11012061.outbound.protection.outlook.com [52.101.66.61])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 38A91606A31D
	for <xenomai@lists.linux.dev>; Wed, 16 Dec 2026 22:13:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 38A91606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=siemens.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=siemens.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=siemens.com header.i=@siemens.com header.a=rsa-sha256 header.s=selector2 header.b=K7rfkb0x
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=a7pdVcaSPKax+OC00mhGJWZ9DMfph3pmPAckRWCsbZACYHqWtBOPpZYHfkvljKTlbfXsg+TJz7jkzT9wsCnXSdAU1gmGkN1iz9P4oUYmpOX8IWfLShb6sDtBi2e3oOzh0XOKQXABLH0AXwTLJDJF4ccF/5NptoP31z3AoCImeU7Nd1KMUzryoxNJSw1OI+SQBnorhhELYl5rCGSTYdwrDHLRgijk47K+AiSsHu1aW3go74d5gu6L2cFXSyR8RDP3RVVZejBeNpB+LpDoy7tCXOl22VjgpZc5Px1YvEh8+GE9TkzpFh7jBMdpnolNa0ucUiHN91zVd+Rsj+ULYayYQw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=TzxR7bSjhb8rXflhgEAXljadA/2y0uYdjxC0EOMKSso=;
 b=sZYLH8MhdYdZ1ZMcLCLjdtoHBkEHUc6NklrGVx91Luz4sbeeRYiN8eWBDbc9f0S1Z1Rambhs07JSed6RhKj3Wa5e2Iu+1QIaPBQlQLidp1bp3OS9HDSgPqmn5UTfWRYKZEUduaXljfeIVIJG+I4usjBgDigdcmg0GTgAX4QPC7gEx61Y8bumhWYWT8bobeTQQkgeZfCqtoCC5/eL9FC1KUW817jBXu8uiOCvF8D+DnxUf4NYpniLsiNAC9knmiSn3Ojjz8mpERAvVS7V5W4jh5RrE6IGkb/1MBLd2W5fewX8jfG3Vn9GmxteAQ6dccBs3GcJ8bh1UDTuep/ZE0yQmA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=siemens.com; dmarc=pass action=none header.from=siemens.com;
 dkim=pass header.d=siemens.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=siemens.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=TzxR7bSjhb8rXflhgEAXljadA/2y0uYdjxC0EOMKSso=;
 b=K7rfkb0xJ1y6chnDrb3THuU1IZ96GlacMWJ2nZUDXQG3syO1tVoksPSVkc2vGkGEUwhXEAc78sTy2hNPljsL6vAieqBLrPdmoszSHZQ+OonP6b2lqOIouuscoHYKRQ2MCjwWK+dbQSs/XFdXS8V1iyuAyFvJzg7//JokKG6ygEFHJgZkxmPjIELiWbxUEQcUxQF769k3NBMG+aogX8wzY7OopsIV1K6OOfpwhvhHozy52xhw00BEbdggg1dhpUgLEQZp7tWklStcpT0I673rYlPEvVWzgCjPKy7BtHSIn/p8DcFtC/o48lhb+iPDe3p/tsgQq24OHgfhx9uk9cWDFA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=siemens.com;
Received: from AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM
 (2603:10a6:20b:785::10) by GV2PR10MB8037.EURPRD10.PROD.OUTLOOK.COM with HTTP
 via P2P; Wed, 16 Dec 2026 22:13:03 +0000
Received: from AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM
 ([fe80::fbce:789a:27cf:d1e]) by AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM
 ([fe80::fbce:789a:27cf:d1e%5]) with mapi id 15.21.0731.005; Wed, 16 Dec 2026
 22:13:03 +0000
Message-ID: <b5b30c29-2319-43f4-8f27-41244f346490@siemens.com>
Date: Wed, 16 Dec 2026 23:13:02 +0100
User-Agent: Mozilla Thunderbird
From: Jan Kiszka <jan.kiszka@siemens.com>
Subject: [PATCH] x86: dovetail: Disable also hard irqs before returning from
 faults
Content-Language: en-US
To: Philippe Gerum <rpm@xenomai.org>, Xenomai <xenomai@lists.linux.dev>
Autocrypt: addr=jan.kiszka@siemens.com; keydata=
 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
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: FR4P281CA0072.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:ce::17) To AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM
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
X-MS-TrafficTypeDiagnostic: AMCPR10MB992291:EE_|GV2PR10MB8037:EE_
X-MS-PublicTrafficType: Email
client-request-id: 9d6b8010-87f0-4688-b96a-61947a068245
request-id: e98b334f-ffae-44a9-14c8-08df5bc1c0ad
X-MS-Office365-Filtering-Correlation-Id: e98b334f-ffae-44a9-14c8-08df5bc1c0ad
X-MS-Exchange-AtpMessageProperties: SA
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|366016|376014|1800799024|18002099003|55112099003|261102123227099003|10067099003|260925022911599003|260925021911599003|260925021311599003|261026121527099003|261026140227099003|261028144727099003|261022105027099003|261021123027099003|261021121427099003|261009223027099003|11063799006|56012099006;
X-Microsoft-Antispam-Message-Info:
	SbwUG0azwGuK7szJbX9W1K8F5fwrLRO0O9SOgiuSvaX4Ifm4OMAmLxtFDR97ac9QhHIvsyx4FGPXL/gmwa+O0SqeyLuFlgB6q2qu9HOs8RiysJ0JLZ2b38Y/CgTtMy36j8J1Uz/fERzjr6HcpG2kvT5L+kWDudlbJSv1vRnNcCx9O4Qc+An06TLeoHvvtPPd+T21owvr4PvDFkrHT/R4YAfsJFcctJAzG4T5I+efciAli/XNM7B+HwlikG4zZxIfo0Tj1VssnZyimOA067pBgC5u0DcV36UPhsRxK06sTaLWYpzjxyESpIin57v1QIj8nnU5FlmpwrOaDtWXHwT0IQ0APoYu5jF8s3aN+REZs+jNzxVu8IRM5EJTx95aIUWLt4fz3BbdIfvr85snw/gCsCDzwQRe1+BKJDJGSth094l6lkGDcIO4Wi0In9PPKEoPqOauA71mjxcHNrpamFmyLacC8qdSl+l+E4WtfYKDVRjHEnWxFSwPPml4V0GK6Tl8at3ZWSB91iEHJTzGJfdDcy32gSR3O8HwIpa58DHw7J7gIHsHbDJ2eiH2eRfV/oyObi4ET2zkuSfZn5mCheM8wWIvosMvQZzw8K7abaYOojZfaCuybBaEATXvS6Dyt/kVWXdXqQIYMdCOE5E/IGQd6PmEh/1TfJF0HT3fQ94JWvM=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(376014)(1800799024)(18002099003)(55112099003)(261102123227099003)(10067099003)(260925022911599003)(260925021911599003)(260925021311599003)(261026121527099003)(261026140227099003)(261028144727099003)(261022105027099003)(261021123027099003)(261021121427099003)(261009223027099003)(11063799006)(56012099006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?ams3U0VITHpnZDNnZFBUV2ZPNXJESTBIaTJ6Sm45V2RDYThMUnRmRzAvM29Y?=
 =?utf-8?B?enBNVUpiaGc3SkEyMlpmNkFzNWRjMFlValhkNTAwWmgrSFdJc25HdzVUU0pV?=
 =?utf-8?B?NXVVUjZlVklhYUFRek5MaGVrNzJLYTl0NG9OZmUvZ0ErU3VURDNsWlovYklj?=
 =?utf-8?B?VU4ySUxDajRYQkd4eGFLcXRZNkQyV1hrOHo0L3dhQjlxeFpmL2cyNzJLRVlI?=
 =?utf-8?B?ZTZGZHYvTzBMK2EzZHdYWFlhR1psMUFSYzBwZDhMWHBZb3dyYzhFYTA3UWtj?=
 =?utf-8?B?QWFJWU1tZTd5VjhZZmNQeUpwTTNyYW5kRDJrRjNRNnJIN0o4aUxjc0hSem9t?=
 =?utf-8?B?dkVrSHhhdDJvTUVCQnV2eGRJaFVxeFVlWWlsMUEwVGo3cWJqMzRiQU01TVRH?=
 =?utf-8?B?VEVFMWpmdTNTa2hrSHJGMHRELzR5bjFxcXNhdDlCdVJCNHVRRzB0ZXlwK2JV?=
 =?utf-8?B?VnJ6QkJTa1ZTLzJPMnQyNlYrenVPWmF2KzMrLyt3YU1tSXBYVjg1VGIvNVVN?=
 =?utf-8?B?bnd4TkRLSGRLcThnekFoQmF0cmpYQTB5OFMrVHpvQ0pFU1BzTXRxaWlIRVlu?=
 =?utf-8?B?Rnp3V2ZhcUk4aDhRbW5naG9ZUHlObGhFOWZ1YWpmQnlxOTBGZjZLUG9TZzRz?=
 =?utf-8?B?OVB0YlV6L2x3aUZHd1dPb243dFFnWEFpSG1zMVUzQURwYmhmY3c3QUtIVWZM?=
 =?utf-8?B?eFNIRnZyQUNsZXlBVi85TjVhVGdMVnNNWE5nc1BiTjh4eE1GRWRVRE05em81?=
 =?utf-8?B?NDBMeFNzVGpUNTZNbUl5dVdxMlYyYkoyb3pBUmRIMUI0WXRlZkJBZXNvZGlq?=
 =?utf-8?B?OFN6dXdBOVEwb1FNZDJKTHIrMkFRdjZDaWVMbmxFZDFuMTU1cVNKUHIyRXRE?=
 =?utf-8?B?QTJTcjdtRlVhaS93OWxyMEtPR0ppenpFUXc3OWl6ZU5IaWx2dGpReGIya0ta?=
 =?utf-8?B?SU5PaHgrTTJ0VHJzMmZIV0h1Qk83S1g4NFJmZ2lCSm9wd1NEeFhkbzFzaWZK?=
 =?utf-8?B?RngrSmRGYmRPZ3VzTTZybS90bklSdFV4b0JGVGhreXdsUlZ5VlpzRTNTUkNa?=
 =?utf-8?B?dmN4OFI5QkxkVzBzL1FzNDBLcVdPTFphcS9CZWpaQ0Nocmxqck9TUzdkL05N?=
 =?utf-8?B?UEpMM0F3S3c4TTdNMVRwdFZCaWYyWGo2d05ocDRobG1kMjhzMEp5eitVQUNu?=
 =?utf-8?B?VnJQVGVHRmhhL1lzOExpZGF6K0xwYUdnZkQxZ0hBb3dXcms3VjZOVlA1bHZT?=
 =?utf-8?B?ZmxJRkY2ZzQ2aXozQmROZENoRjlnMHlYZ2U4T05EQ0sxdllJUndLQ3JaNU1Q?=
 =?utf-8?B?aHMxcXhtcmFSSzZRelJqOXJYclhtVW12Q01TSUpCdUV1SEJZYVhjWlpKK0pH?=
 =?utf-8?B?QkgweU1qVWF4eEJhNEczYlo4KzdoT01kZjQ5eGVlTEsxOFpoV1VOcG5BaXJ5?=
 =?utf-8?B?eUg1OVF5UzRsTno3V3FsMXNxNGRPTEQzaGJWaFVJaGs2aXJXNWc0OXRvbExu?=
 =?utf-8?B?Z0tFSEtlWU92STVabHQwRElGYk13eHFwaWRVQUtLQTIwc0kweFBTUFFIb1pt?=
 =?utf-8?B?M21kSXZjOWFsaWJhQ3N1YWQ4Q3pRdVRWaVhJSDE0aGlkUjdHcWFwZzQ2YjNa?=
 =?utf-8?B?TGMxNEsza2hWeFE5NDJ1amI4QlVpeDM4N1BKa0xTUllLM0k3YUUrbEprOEM5?=
 =?utf-8?B?bi9iUjk1c0JGOHY0S0JJZkQ3b3I0S2NLOGVSWmJ6VEF4R20wVDZnbGlSTkdY?=
 =?utf-8?B?Y2lzbm5ySStQSWZ4eWJCRlNSK1l2SDB2aGZ4Vis4UHJ6Q3p1WDZITG5HN1ho?=
 =?utf-8?B?VnpwbXFpd1VQdG9pUTBNNTIwZnEreWwzeExmcGpTYUUwR3JveXUyUEpwRmhu?=
 =?utf-8?B?U3pUMHdJMHQzM3Z3OGlZMmxocFlvM012TW5mZTJUREFXWEFqekkvRkZsQmFM?=
 =?utf-8?B?SFlIb20yT1FuR1laelhRY0U5czkzWmo2L2NxNmxQaTRUQWlGSHZtL1FKa2dC?=
 =?utf-8?B?QkMyVm9qaGI1WDB4Nyt2V3lHVVVyQ05XU25WOGNKNTlxeEpPbENsbzVEQzdY?=
 =?utf-8?B?ekdhc2hKT1luSGtPT3ZyTlVrbHp4SVNjOCtwSmcvUHI3dmExL3ZNV2d1aFY2?=
 =?utf-8?B?czBxbGNWS1RyZm9yTnVqdm5UWDA0TXp2a25DK3Z6MVpGczJCNVBxZHd5Tmlo?=
 =?utf-8?B?S3M2Vk5qMVoyLzBmbjJQZU5JOE1wTTMwOG1rcGZlSGdsL0MxYms4ZHg1THl3?=
 =?utf-8?B?ZXRjUXdCM0VZOG53YStkN3pJRjN6cXRKWWdMeTQrK3F2dlFrK0p3OGdaditD?=
 =?utf-8?B?b0xsd3RabDZVamN2QVRrNFh2L2Fwb09NWHBJdWMxTVZMN0loYVlmdz09?=
X-OriginatorOrg: siemens.com
X-MS-Exchange-CrossTenant-Network-Message-Id: e98b334f-ffae-44a9-14c8-08df5bc1c0ad
X-MS-Exchange-CrossTenant-AuthSource: AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 22:13:03.0095
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 38ae3bcd-9579-4fd4-adda-b42e1495d55a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: vAvkDLexBWUpAZU4zSUlYYMjlg0g12rWKEUWKyMpaKCx3lpLVPvOUvgefxnM2MhiaLnWIem9s2czOHt6+VtyjA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: GV2PR10MB8037

From: Jan Kiszka <jan.kiszka@siemens.com>

The 32-bit syscall my stumble over EPP fetching from userspace and then
returns via the swapgs-iret path. That one requires hard irq disabling,
thus local_irq_disable_full to avoid corruptions via hard irqs.

Reported-by: OpenCode:Opus-5.5
Signed-off-by: Jan Kiszka <jan.kiszka@siemens.com>
---

Another catch of AI while reviewing something "completely" different 
(5.10 backports). The code path is likely not stressed in practice, and 
then it would also need real bad luck to cause a crash.

Affects all older kernels as well.

 arch/x86/entry/syscall_32.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/arch/x86/entry/syscall_32.c b/arch/x86/entry/syscall_32.c
index ed0324198676f..59a04d86aa1cd 100644
--- a/arch/x86/entry/syscall_32.c
+++ b/arch/x86/entry/syscall_32.c
@@ -330,7 +330,7 @@ static noinstr bool __do_fast_syscall_32(struct pt_regs *regs)
 		/* User code screwed up. */
 		regs->ax = -EFAULT;
 
-		local_irq_disable();
+		local_irq_disable_full();
 		instrumentation_end();
 		irqentry_exit_to_user_mode(regs);
 		return false;
-- 
2.47.3
