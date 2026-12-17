Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.162.42
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797489059;
	b=Ui5kAJk98wC93T1xeY6Xrdu8fr2k7nxc3h8TBw4RxQr1uIDZncW71AkbTZ2HbLILSQqk
	 1lsP25mhkxUKe90u2Fuc2egjNIFF+jeDljj94mXRlAEQJZ1xbkYJsnOtYirWWELT2EmwE
	 gasqOGYRH7NoIZEmCq5zOiHpSOdxuhzgq6lmKDuvUOXyOqMAy6g3HKY6fO/8D1YK6MN+R
	 9B/uhsKG4jwu9lO5wrzhUsaL1F+EH8lKF6ZtdbwvZ0YJ0lFcJGie3c1MgvHpFYGK8pQWU
	 ZzfRWwEoYE4kIFPn5FOoNSWx7tyrvVeGgzv8KA46vvseMkP5wRcYZwIN4tWvmHTck6g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797489059;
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
	bh=/c6cXJQ9Fs7IBc0MovszXjgFlFke2REmM8ZHrASOq6c=;
	b=jfPLQWwKJwtt5JRL5e2oCNiQa3wYUN0g0onUAP0uMR1SI0+CZ1DY2joZeqM/ScGv4wS7
	 f8wxiqmp7dQsGqfP+lZCVn6dovopMl41/WVqGXptUU/iQmNy7UmH+Bj8FiXkLXJVGyLQT
	 fh3yrNLMZ/PRBR58DDjzwh/FFAcyirhb/xhNAwHyy222ax0urtpEBkjtu2Bpz2tQZ/2yR
	 N2g/wibgJZeSetRvUD5SUKz8ilpaeRTpNwTC3bld4aT3R8py+pCtjuRiyLG9SAmEJCttD
	 rp8WTMXcYCJL98c8sFNNA4k+MCaA6euiaJMkzTbU06S2X2XWfEJfWl+eqnrr8YCIG0A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=siemens.com;
	spf=pass smtp.mailfrom=siemens.com;
	dkim=pass header.d=siemens.com header.i=@siemens.com header.a=rsa-sha256 header.s=selector2 header.b=wC+42Mt4;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.162.42
Received: from PA4PR04CU001.outbound.protection.outlook.com (mail-francecentralazon11013042.outbound.protection.outlook.com [40.107.162.42])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 137C4606A321
	for <xenomai@lists.linux.dev>; Thu, 17 Dec 2026 06:30:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 137C4606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=siemens.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=siemens.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=siemens.com header.i=@siemens.com header.a=rsa-sha256 header.s=selector2 header.b=wC+42Mt4
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=FIUSjY7Dtu+Mo08hycwueAYBBhCJfc7gVvZC3bjcNUBNqsYB3E9AvnB9aXaH9EIhVLaY6NM9NM3lRVHiGzy40j10L89A9BJjy04BJFdhrHzUFPCXMtSUDI0gA2OoTnGX1z3Se3g5GV9GfbWBGDiRYufsDH3SKDPyNLhW2zLCqwt/rTCeAgcAPYBMeRjc2pGPYLl09bJLkW6M4XvXhUlx3jGV+ZYfuFK2N8O4q6qajWXo0xqMDmuqRlJKSYA69N4vpYn64uqWJh7tBiNfjIKLY08WDzCYxgw1Qr4SiiQilDFVfJnYAwNGa5HeW9LV69n5gsWUVEAvPxkNl+FuNoXjYA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=/c6cXJQ9Fs7IBc0MovszXjgFlFke2REmM8ZHrASOq6c=;
 b=TmAIMePlPqSO+udtZDa9XZZ8PrWElOxAgrL/AHHfsfciif2hBoJSjohtVRB68Ah50Ihs4VzrO/c/x1kvPWWVNaA/qW7wiv/kL+oDymPHMnI9fVVc7QTwhoirs2YQ6WVn0h/+2P7vEIcD8NnYkZMBcHw38qiQX7YeFUhh0lPM0P1BfYl6p2G7QqdgcxTokUrRF4ktdYhnW2oxlHHWpX40fo8wLC27s6e8p0PrnJm11RnK59s65TcyTaR54iFxYDEywbArKHsWtr7aMYo33/O3nCGcgzEVLtW9SUZ2+EFUxb9yUB4vJr6TKDZCOYg1Pty6CxVDDDhNyvWjgQVVu1qvow==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=siemens.com; dmarc=pass action=none header.from=siemens.com;
 dkim=pass header.d=siemens.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=siemens.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=/c6cXJQ9Fs7IBc0MovszXjgFlFke2REmM8ZHrASOq6c=;
 b=wC+42Mt4RcelAbnNIpWR17BWQLQC3LSBCnRp9pHVhmcQzkByDB2peMgUqYQp0gb3JsMgXEKhtR1t9agy5WG2FTw+bokfXAhtnFyQeIpj1wLdMwTPUowRwnBbMcVaYo7Fzzp/Aj0CY/DBjt2i2mCIHt/0XKwUkXVPf8OVVu2qw8B0VJ+ny421bq5G2JIvsjJEL1zcVSxlJ+DtBvPAkjxs6jex31n7axkrk3GLahnOzEOlihLUS0HQPRORjm45ZEUF6j2sRhAk0wyL01pGiPi8YPdrDB+oODBG0/3RXHr6ugK+XgIE59arNy3lQO8/sEXIdZKmdFBCBYdGq6kPKHz2PQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=siemens.com;
Received: from AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM
 (2603:10a6:20b:785::10) by AS8PR10MB7302.EURPRD10.PROD.OUTLOOK.COM with HTTP
 via P2P; Thu, 17 Dec 2026 06:30:56 +0000
Received: from AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM
 ([fe80::fbce:789a:27cf:d1e]) by AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM
 ([fe80::fbce:789a:27cf:d1e%5]) with mapi id 15.21.0731.005; Thu, 17 Dec 2026
 06:30:56 +0000
Message-ID: <01c74398-bff4-4e17-98b3-f5e1278651a5@siemens.com>
Date: Thu, 17 Dec 2026 07:30:55 +0100
User-Agent: Mozilla Thunderbird
From: Jan Kiszka <jan.kiszka@siemens.com>
Subject: [PATCH v2] x86: dovetail: Disable hard irqs before returning from
 faulting 32-bit syscalls
Content-Language: en-US
To: Philippe Gerum <rpm@xenomai.org>, Xenomai <xenomai@lists.linux.dev>
Autocrypt: addr=jan.kiszka@siemens.com; keydata=
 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
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: FR2P281CA0072.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:9a::11) To AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM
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
X-MS-TrafficTypeDiagnostic: AMCPR10MB992291:EE_|AS8PR10MB7302:EE_
X-MS-PublicTrafficType: Email
client-request-id: 192e3335-db68-4d3d-b4ab-f90fb88b949a
request-id: 33384ebf-9c8b-40af-a93a-08df5c074e75
X-MS-Office365-Filtering-Correlation-Id: 33384ebf-9c8b-40af-a93a-08df5c074e75
X-MS-Exchange-AtpMessageProperties: SA
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|376014|23010399003|1800799024|11063799006|56012099006|261009223027099003|55112099003|18002099003|260925021911599003|260925022911599003|260925021311599003|261102123227099003|261021121427099003|261021123027099003|261026121527099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	PaZ9GktHfSDk/2qV9pc1RuIvLrZL4wQGxgMvgnYNpg+XxLkVKykavjlAbSZcEKBrfhhFB1O8uRgBVMxCry+EV0WmBmOhkWMYlREqBTEON5vQhPDq65q436bi9otkL8W1NantkB1Qj9BZQYI2Oan8Mli6KbhE3wU+wt0yPaa3AQ4uQEZEGatDZASJDXRyCp/RMOk6/Pt/4NfbM0KzYKnIT1hu8+vjQR1CPGGuQlKv6KxNATwGhsVF8ta1d2gQUXGVDGQp8gH6P9Td0hhzW6yexMhuc054YpJB3ryt+UvQaxF3PhVlLonntisJuzbHI0FTFtNt2MuDQS0MHV7Z72kCJYKVUS2UZtnnnlZEsiOiLZT9JVVi4LsCDs5h9noOFfjGgALbvAa51snwXS/aMF+hLfED9j3bb+DSwtcZQGACwjCz9Zbu5dU+JnnPnesb3TiiM8rAF0ljxlP6CutOnRw3X4NBGBD3kVwnAq0tojd+w1sOFYIZ9zRvg0itWfthSCe31B0eNCt0ldEPzodeKjmZuN2VEV4CkmtMTbCENtzUIgNBBaYp2SWozH4dJ28UtNFiH9s3XxOFPeUIOcv5uWh7zdPtoSi4wc2qMfv8uZbQey0l1dKWpzjLdgzUTOdRk5PVcm9Xv271dInj5JKE3ZHW75nnKI+t/Zvvrojhx2yDtQI=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(366016)(376014)(23010399003)(1800799024)(11063799006)(56012099006)(261009223027099003)(55112099003)(18002099003)(260925021911599003)(260925022911599003)(260925021311599003)(261102123227099003)(261021121427099003)(261021123027099003)(261026121527099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?L0xyV29vVk1FbmJUN2Z0RWZOOVRidmFPa1RPOUJNcThyMENTbUsyM01aNTdr?=
 =?utf-8?B?M1lqcUdIMmM5M0tTMVo1RkNWYWFGWTZNVHhtZERzVS9TdElWQWhTWWFYNHRP?=
 =?utf-8?B?Nytkek10Q3lJbVdBOGJFYnFydUtudUF5UDFzUWhtZlM2ZFhGTnhIeHhXcTZT?=
 =?utf-8?B?aWtPMXpmQ1lWMVlpcWtpMU1oNjlDR2pJOEhaenhKUC9QaW9NSTBqNXJJWEFR?=
 =?utf-8?B?RGRwR1EvNXZTYk43eXJ2aloxWGU4eGJLYmJhTHdUT0s0Umo4ZHpVK3U0OXN3?=
 =?utf-8?B?TkdGdE1vK0p0Q1dvZCszNjRuR3J2KzNsVEwvNk9qc1NtaUY2WFFNazcvVVNp?=
 =?utf-8?B?V3VXbWNGS1hZSU91L05ZM205ZTc0c2l6Mk85KzFIMXNwWGNSSVBFTy9LRFJi?=
 =?utf-8?B?ZHZjZE5mb2hzMGpUMnB4VVoxWERLM3NmaXRNREFUYVZhQkJYSVpSRnk5VlZy?=
 =?utf-8?B?MzVPcjNFeUtpSFdGeGd2WkN6WnZ1dHBPSHhXTnhkeW1KSkFGQ0JwSzUyRFJL?=
 =?utf-8?B?bzErSEFQemFsc0Y4NjZkZHZrdXpSMjRUWEpma1Y4UjhyNnBwNlViZFE3K29E?=
 =?utf-8?B?bmVFNlpRVndaZGo4bk1xTDJqR1dIdTJwclBtNFVQK2Y2RWFaRWRhdFFxVE1E?=
 =?utf-8?B?eFNHWXlwUDg0bDZUdEwrQ25GTUloWnZQR0pZc3ZWZUh1eHM2WGR1bDhpc0I5?=
 =?utf-8?B?Wi9SMVY1VmR5SC9qWTF4L3JncnJhTkxSV3JLK1MrQjg2WkZpYkF6NXpOUktz?=
 =?utf-8?B?L1c1SW5MQXd4VXowNEpyUFpWbzMydFZyRFozNjRTM1R2djNYTVIvb09HbkYw?=
 =?utf-8?B?S3hEaVlMcnNHUzBSYjhQamh2dFJTeGlxUUhOV1JXZDR4WDZOWWs4WCtGam5k?=
 =?utf-8?B?dllQNE5lY3oyeW5PSEpmU0Q0bVFnajNFNEF4L0NlM2JuSDdGRXZIaktiRmli?=
 =?utf-8?B?TmRxMU5ycnlrdEo5MXcyY3R1R0xNd3U3a3JLZUpFelMzRHNoQXZnS2p2Njgz?=
 =?utf-8?B?SnZCVzYvMTVTbmhFNnlHU0lPNWpBcTY4MkpxUjJ2Si94ZGtDRENTZG52andD?=
 =?utf-8?B?enErUEIzaHBWbFh1TG9UODN0bVR0YU1wTC9OMmNQaWJMZkQrbUhleEtveGZn?=
 =?utf-8?B?UU9HYXRYM2J5WGQ5azdaak9pelhXQkNvRTk0UWN6RnE3TTdkQ2V3M2tPQ2Fu?=
 =?utf-8?B?ZXpmZHNFSVlqMktGNXM4S1ZYZlNHSTl5Y1JvZHRQUGZGWXpWNlUvT2NIYVBt?=
 =?utf-8?B?KzIwWGRsN2RZejVKbGJNUDEvUTFNTzVLN3NQUlQ1a1BIb05rd0FOaTJsd2ty?=
 =?utf-8?B?dmpFdW42aE8ybGhyVjZ3TkxoYUpKajgzdXkyem5RRlhOMUFxVFVrL01IOXlV?=
 =?utf-8?B?dU1xd3hmZWplRThCa1BmanRjUUhMK1dEMC9xam56RGdiSG5NTy9RWEhyZWZW?=
 =?utf-8?B?ZkREK3QwYXBYeTU2cDAweHVNZGE1UmpYZnFWRE00TUVBdndZd2ZwckNISEY0?=
 =?utf-8?B?bWdXdi9vWXExMC9GZlhuZytFUW9RR21mdHc2amEzSGFBVTQxREN0WFcxb25U?=
 =?utf-8?B?Z0VBanV2TTVDZUo5L1dDU3RXdTZBTHAwTnpSWFZMMnM2SmVvdkhtZitncmc1?=
 =?utf-8?B?bjhYSHVVeUFkY1NmNkVJdWZaSncrZ0JUeHE4dEZHZFpIaFl5NnRvVzZhTW10?=
 =?utf-8?B?aUZpSWJSVVoxVXBRR0pmTEluZFFXU3VCZjVEcisvcmp5bXhaelltZXlaVU8w?=
 =?utf-8?B?UXloQ3BlZytYRVYzakpjcGw1SHlTWHBZNnlxUGlvN0NFcU54amtCMkxDeXZs?=
 =?utf-8?B?dXQza3I5aTlqU0h6VG55bXZVSmhmb1pOUEdWdkREeCtQVVFRdWtRTVZ4b3Fx?=
 =?utf-8?B?VjFudlJWMjdzZnFoTDlTcS9mTklhY1RnTm0xN2FubDlXeGttZmdyR0FSZncv?=
 =?utf-8?B?T25kZXdweUlETXZvY2hxcnhLQmxFNkdaazZJR1BDczlSL2pwcUVSa2NoV0s2?=
 =?utf-8?B?WTRKclRvWVhzUXhBREFlVWRXUUZLYzNqaFU3QUQxeTFQK0IvZjJJOGQ4OGZH?=
 =?utf-8?B?aVF4QWJYN2FFY2hhbHlhNGpWM0xtbjZvV21IY2h1K05Nam5NdnVQQXZrRkc3?=
 =?utf-8?B?ZDdKR2dKY1ExWWZIY3FsZ05pVlFzVXVUUWM1K0dncXVXL3o4QnVNSkhkSll3?=
 =?utf-8?B?aUcyTnNtYXhjZFcrb2FEYVFSb1NFTWFUb05XNTlDM2J2NVFkbWF2UDgrWnpU?=
 =?utf-8?B?WmFRcnpzajNiSFBxZkVvMFJHQTNpSU9vWVBJSk92STVySzVGbk1qRXdGREw1?=
 =?utf-8?B?b2J2UVNrQkQvbDJYcnkzV3RBVE5OeTVxWTZTamNRK2tnaWt3VWRUUT09?=
X-OriginatorOrg: siemens.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 33384ebf-9c8b-40af-a93a-08df5c074e75
X-MS-Exchange-CrossTenant-AuthSource: AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 06:30:56.1582
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 38ae3bcd-9579-4fd4-adda-b42e1495d55a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: gnSOxrk2Djmr+r77amPYn76v70AQNYnVWOTld64dmwXqjoOdEBoaMASGTyv0Qfo31WrpU+yCwGVxugm1q5BQxw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AS8PR10MB7302

From: Jan Kiszka <jan.kiszka@siemens.com>

The 32-bit syscall may stumble over EPP fetching from userspace and then
returns via the swapgs-iret path. That one requires also hard irq
disabling, thus local_irq_disable_full, to avoid corruptions via
interrupts hitting the window between swapgs and iret.

Reported-by: OpenCode:Opus-5.5
Signed-off-by: Jan Kiszka <jan.kiszka@siemens.com>
---

Changes in in v2:
 - massaged subject and commit message (was too late yesterday...)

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
