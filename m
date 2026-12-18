Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.72.52
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797576264;
	b=XFlBbeUHn3iF29shHJIU3eLlK3RKhCDlzu2zHqMScXxLG4QvrnYuTtUJLf1lvVoAZVgq
	 PICPpGYU8mOW4+eQOFGPb2O2y2i8ISB+RL3Ap1sR+CnVfjZqUH6wThQ7J+GrpKDqvz2SV
	 G6FP8PxXpfBORx7Vhq83CxgLw+iey5YhUACnZhsATOzitKy3jhLEdbNDTD23/wWhh/fJe
	 7fFVaR+gHpv7fq5SH1aPEyQSeXikTiehgFULO+yQY4u/f09sfXS4Z8072j9dOQkM1RfD7
	 yKF5EQSSDNf2gXOwbKhtJone0KSK1FBQPZBiMUcCMrN2TUU15fcxGSwvzP5QaOD7euw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797576264;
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
	bh=mqf6L92buToZuoagxPjPk9II7BpRR16LZFB/eIykfE8=;
	b=ay8OmqZcHT27YiMNu4VDaoazoSNJfVNX56e4OaLgMfPk2T1L8O1KCdg3EDolwIaQrzQa
	 7R+H5KTO7bDdD8HHSF3dj1xnY4OgQZVuNAxgQC909UMio8fYzTniDMYMn3GQ7lCZPUw+H
	 g96X6RuN/nzUoCW0yviiem9fcwDVm+cMXPVLV+Ijoi4yZIdzLQEkkuDUc9eDLxgtwqnym
	 pNU6g7y4bApPKyjbd1hpgguRRKOMpReoLXgNyZG14P8YcLO+9MpKrgEHTkpTsrLWKVDVj
	 9G9dRarskbGHpcynR1Xu4/GfDfsq/3pXIaT+abJ1w7Sc8V4HuGMU63cE5EYc6ywb+qg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=siemens.com;
	spf=pass smtp.mailfrom=siemens.com;
	dkim=pass header.d=siemens.com header.i=@siemens.com header.a=rsa-sha256 header.s=selector2 header.b=P0pvbded;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.72.52
Received: from AM0PR02CU008.outbound.protection.outlook.com (mail-westeuropeazon11013052.outbound.protection.outlook.com [52.101.72.52])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 348AC606A32D
	for <xenomai@lists.linux.dev>; Fri, 18 Dec 2026 06:44:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 348AC606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=siemens.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=siemens.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=siemens.com header.i=@siemens.com header.a=rsa-sha256 header.s=selector2 header.b=P0pvbded
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=hZvo2MZPrkPo4SAKeLIAZMfrwo2v6Yxg32bdL3R6LdTGUa8Dd6a12wat1QbrdQINxwISPLZUfQb2i5sLlwi4zI8pAqSTSB+oMiY/0duRst9sjfllPTmQtNyN9+P7gJF4yugnzse/1P7q9M9RsskhgjW5B4+fAOpmn8M45JOfVzhBH77NBP9wSgjJWGPhK+ZFfWhenhBFJ1pSRZosTXLfBvQP2oMCS/WUPZYDmxdbEY6+WB2xXct7T51kVzgVZzHBXa1NDYY342A2hz8lytVXJKFMbgkE+SQdwyb/i+SQVXUG5RodgsVYewZ0QblHuFl7Sshf/dQ4w9fpN7o7pv8wCg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=mqf6L92buToZuoagxPjPk9II7BpRR16LZFB/eIykfE8=;
 b=gNffXQYD34yKw7O+0FHG4Ea9obKRApVy2Ry+Q+SYEEu6Vwkht/bfjEZ8cmwBfBeqF2o1Z8sNkpe6SHZCjB6RCIu5nkvTER7gfnl5PVN/Ld6nzQrWeU5KhLxoGsqXrpgkb+oFH1HVGeOPhSQUf2EJ/3fm4hBow2lXPqSMvgSFyr4hJf0e8yK9FQwOM8qfA6u1MLvSf14LAMNDXtJwJoIR4jL7DIG98STVnSloByXYsrpJFM8sdk3xZ89qTL1bChRey0BZ03lFzDYgnDJnIzxxOA/Ed1Lf5YaDgepzJId8eYHt32oL1r4ThWTydBzMrGREvpIkq/I9h3QbExn+jaXNyQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=siemens.com; dmarc=pass action=none header.from=siemens.com;
 dkim=pass header.d=siemens.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=siemens.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=mqf6L92buToZuoagxPjPk9II7BpRR16LZFB/eIykfE8=;
 b=P0pvbdedKft6H7Tibx05NsEHDuINjj8NoRFvccUtjRXlBnacGLS0YqsdONvPScHqh6pdBCX0Bt/JVsJAmX/lKR9DDUdiKoKrb0HGQEJ6W0LCxUmPmg05m1lElNTHD7XfJ3Wd5ZxS60kkqF99urHjF1R3dxHzX+Ya2ih+he6KRJeGnBkPsOkzYGZM7OKKsrazmQnIeHQszC3QCqnuuO0A2RbOx1BgWmv6eBaL63q3DD2lpCTdXTNAJqU+cvSmRUqAUcO3q/T+spJFGWo2dukeGraxdJ7FNMTZ8JOLj1mZjBh/9Z0ML/dNbgjrzP6snkWP+3ZrBt5cWUNC5CnbKP97jw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=siemens.com;
Received: from AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM
 (2603:10a6:20b:785::10) by AMBPR10MB148947.EURPRD10.PROD.OUTLOOK.COM with
 HTTP via P2P; Fri, 18 Dec 2026 06:44:21 +0000
Received: from AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM
 ([fe80::fbce:789a:27cf:d1e]) by AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM
 ([fe80::fbce:789a:27cf:d1e%5]) with mapi id 15.21.0731.005; Fri, 18 Dec 2026
 06:44:21 +0000
Message-ID: <dad32b22-6ade-4fb7-b696-527df73f1707@siemens.com>
Date: Fri, 18 Dec 2026 07:44:20 +0100
User-Agent: Mozilla Thunderbird
From: Jan Kiszka <jan.kiszka@siemens.com>
Subject: [PATCH v3] x86: dovetail: Disable hard irqs before returning from
 faulting 32-bit syscalls
Content-Language: en-US
To: Philippe Gerum <rpm@xenomai.org>, Xenomai <xenomai@lists.linux.dev>,
 Florian Bezdeka <florian.bezdeka@siemens.com>
Autocrypt: addr=jan.kiszka@siemens.com; keydata=
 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
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: AM0PR02CA0133.eurprd02.prod.outlook.com
 (2603:10a6:20b:28c::30) To AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM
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
X-MS-TrafficTypeDiagnostic: AMCPR10MB992291:EE_|AMBPR10MB148947:EE_
X-MS-PublicTrafficType: Email
client-request-id: 883c9a41-54af-4741-927b-7a58570f318a
request-id: 6b320c60-7580-4787-e54b-08df5cd2590f
X-MS-Office365-Filtering-Correlation-Id: 6b320c60-7580-4787-e54b-08df5cd2590f
X-MS-Exchange-AtpMessageProperties: SA
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|23010399003|366016|376014|18002099003|55112099003|10067099003|261021121427099003|260925021911599003|260925021311599003|260925022911599003|261102123227099003|261009223027099003|261021123027099003|261026121527099003|11063799006|56012099006;
X-Microsoft-Antispam-Message-Info:
	Z5dXolq7GESasfU2cgFtz61VDOzPWC32Dmp0A/KJuY5LuBqLrTk1PR1Hc70FBogSskiDdlLNxGzNN4AmxdlvaQmhrg94lOx4vPbvODMfat1/kPg+sIHsziOvHTt9m3ZtBCOQoXhdHAPMb+sgfNVbKe0XTtLeGtK0svZWdsxogx1EYKKjLoRl+VfNqpoif57Cev2cdfudUbUitLXJ07sM2OoEN9e9xE9UoEFJSVQ6p1p5q4AGjIcrU4zHPpQRWFshaXw3rUKWsXNYyzAonwqLmp9GS85W1IRGQikaiVn8llI64uY06frzz4Ntrfgax+KLLH1ldJGvNTMdvAQl/01xYtXZnTawINhZGAvslRImWkhOcfvbbjZQgf+6xhXoTNke00IoepgpaVVQQuKebNOd8o3V74h18rNO7hwuasMYj31662uqU/tQjbhYdO4yFK04fyLI77zJM6dQZDorG/l5OTWVE83rx+HflQtYaPy11ZF6cHFbhnw2RdVwJS0I+xEcsTKxXRkcNGCD+BQAMaOl8uhDkeBZPxkeISeNpRCu/wSfZaDrsYOcYbwg8JQXiC5l/fDXlqOCF8q12vE0muz6LieE5ukHnW7dDj/2E2Zis6NrEi8oWQJLiqHQbWH8lKWfL8xyE6HiDsbQV/+qcRWuP5yLDWLE5YOSXx3vzlFRLKs=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(23010399003)(366016)(376014)(18002099003)(55112099003)(10067099003)(261021121427099003)(260925021911599003)(260925021311599003)(260925022911599003)(261102123227099003)(261009223027099003)(261021123027099003)(261026121527099003)(11063799006)(56012099006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?WUVwdkJ3QUNYZk51ZGgzL29TVmdYV1FKSXg5ZDBpejI5RmZvZFg3YmFTbmVq?=
 =?utf-8?B?NStEemhjb1BqQkJRWHpwQVBwNjFqd1g1MmVBMlBpdnpmdXRybWxUKzVPb0E4?=
 =?utf-8?B?UFFQKzJTZVlvQ3VCQy85RVR6VWs3Q0swNmJ0a0lnT3BBcXpmOWFab2JrdE9U?=
 =?utf-8?B?L0pmb2NkOUxHTkxmVUE3U21IbHVDdUd4Z1hXYXU4dkRndW5ERjNzM0NFd3Ay?=
 =?utf-8?B?bVJSZU1oVCtGVzBHTzQyTXpZWU01Q2NWVWltL0hnd3BUbUtHamMwVlB4SzhN?=
 =?utf-8?B?TlV0MlZEbUs2NWk5akhESWhQOFg0Sy9tVGttYmJ4WXQvenBZMFc0bEh2UG9M?=
 =?utf-8?B?ZG96Sk9YQ1QwWGsvQkJrM1ZTOW5aNXdtbTJoN2JrVjd3N0dkTXZEL3I5OHdY?=
 =?utf-8?B?b0pEUm9OT3c4VGJlSnVnSFJJalZIbTVKTGtBRHRYZ2pGUzRFbktzOEtqejc4?=
 =?utf-8?B?WjFsLzJiWUp1MFhLajBCM3JYZnNBdXVWd1JEczl0ejBXKy83UzNRdkIzcGJm?=
 =?utf-8?B?OEV4eVJFb2J3WGVJMzhCS0RsY05Oa3g4cm8zdS95ck5ucjNFQ2xxRDMzN0Y3?=
 =?utf-8?B?OHZtQkFQS1VFU3B6MDM3dnRZakNqVUhYMGROQ1lueUFjU0Q0Q0J0bkcxc3lW?=
 =?utf-8?B?U0llQnJBTW5LVU42dWxQSllENHdnSUM4U2lsTFNZN25FZlZUcWFGcjdSZzdv?=
 =?utf-8?B?SEdsS2xFNUt0S1VKT2xNU1JzVXY4YSs3QlZ6N2NxY3NEMDJydU40SHRQZTQx?=
 =?utf-8?B?SVJrbXRvZEFNTUhYcnhxbTAwTVBuejA4enE2cGhCY1pSZjBMcFlCelZYeHFx?=
 =?utf-8?B?ZEQ0MEVZZTJDc3FWZnpJNDcxWkdzZ0Z1WDNwYXlqTkJ3dXNsVm5nQnhrYzJL?=
 =?utf-8?B?SFVqZ0lxKzdwYzh4WVNWbnZ2Wm0zSFErdFpWdEsrbXBWc2lZZDhuVVlJYU1D?=
 =?utf-8?B?R2JzZTV1QlBSWjBoMEFqdExINFRueEFSNW40ZGlpT09DMTBxTlhDRngrdXll?=
 =?utf-8?B?SHpNUk9EdXNSTU84Z3dLaDd0ZE5PdmhNWkRoSllsdUtia3BENm44U3lnUGFo?=
 =?utf-8?B?K0xIdFNLYVZoZjBuTklxTTV6Z0UyRU8vcWpDK0hHRWFrNFF3SkhDUE0vMG13?=
 =?utf-8?B?YlJZNVlWQkoxY0FxWFBlakdDTG81NmUwTlJhTzFUcHR5TWE2Z1YrOURzekxs?=
 =?utf-8?B?cUtOcmlJUUE1K2xseXRTYkxJR3htQ2pweTZ4Mk1XazlCYXphMHdxOVo0TCtF?=
 =?utf-8?B?ZW4xYVMvQXJQc0lkbHdydFhoOFZVTDIyMTl2L2c4eDFsWlJhYXNaTXdLK2Rn?=
 =?utf-8?B?QVp6dDh3THFEbS9ycFJBd25XajFnR2QycWVPbnZVNG11by96eThZbDhXRURz?=
 =?utf-8?B?V0NtZlQ5V09LNlJQN0x6RHR2TXZmVkhVU1VmQjZBVC91dTkwY3RXUlc0WmRY?=
 =?utf-8?B?OVh3L3pucHd2VGFIMHBKMU1lSUo0WUw3WmhGMDVNTUxWVjNxa0lGY3VHV0xZ?=
 =?utf-8?B?aXpXVTMwTWNwS3pqY2dycDkzN0pVclZlMzJTaXpFM1FhM0dLc3hiRmRxTlIr?=
 =?utf-8?B?Nk9jMUNZWm90a3p5eHBiWjl6VnhEYVpNZVpIMVhJZmp5cW5yTDdKY2pqWWxX?=
 =?utf-8?B?U1dBSSthSmwzVGkrdkZaOUhOdG14SWlubXdiRDNSKzVWRFplNk40cERuQWJl?=
 =?utf-8?B?ZVZXakUwaWVnQlhFQi9xRjBjRUFIMVV0WnhBK0d3allJblBaSXlZTURWNFcx?=
 =?utf-8?B?UUgvUmk5YVdGNnpVd3lhbVlacDhqQldNNy9QdENPUks5RVFocTRHV2RaR2Zt?=
 =?utf-8?B?WnIzQmtPUStsR1VNRGkwK0FRcGVYUUYwYzlOU2FLRU1JS1d0U2VuWlhrNE81?=
 =?utf-8?B?a2h6ZW1iUlQwdjhJZjNkb1pOL0tpbllJd1RqNFBqZmZOZkxQMGdJc1FmYUQw?=
 =?utf-8?B?Qm9HSjlJVExNLzZjWWtSaDhpMnNhV1lneXhQd3FPZ0ZKdERGcEVnSnNhNjZL?=
 =?utf-8?B?U3gzSHBZdnYxYjRBeDR6SXpiL0szMVR2MVVXVDhad05hM0lucUFOWGdjV0Uy?=
 =?utf-8?B?TFJ0dDhHWERURGpoTXgwUU96Ti9WWDV4Ky9FeTlZdjBwT3AwYlhFQXNmMEt1?=
 =?utf-8?B?ZngrRzZUdDZ6d0VKWjNvREF3RHVFVnZjZDFHaXlZcXA2Vk9vYzNJNWJJSUFP?=
 =?utf-8?B?dW4yUEhzVlZabGZkV1dQdi9OeE5kM0tQS0ptYWpYK0JuZ1o2MkZUQzg4R1Nw?=
 =?utf-8?B?TmxNQW1odnh1alVjdTFCdlRWTHhsdjVNVDRuTGFrU0tSVDhGT04zbHA5OUpr?=
 =?utf-8?B?N1luMmZ5S3h5bDhyM3ROK3ZaY0N5TFFkMXpzRWs2R3lvYk9ZWFQzdz09?=
X-OriginatorOrg: siemens.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 6b320c60-7580-4787-e54b-08df5cd2590f
X-MS-Exchange-CrossTenant-AuthSource: AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 06:44:21.7980
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 38ae3bcd-9579-4fd4-adda-b42e1495d55a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: LCGKfR329RYGbrYEUt7qXcnSLgrwAk7xImCYcLOvykrnBI0dt69o7r9tPjhbdJ1ZWDRXT6nbIAOftLUL3+XGFA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AMBPR10MB148947

From: Jan Kiszka <jan.kiszka@siemens.com>

The 32-bit syscall may stumble over EBP register value fetching from
userspace and then returning via the swapgs-iret path. That one requires
also hard irq disabling, thus local_irq_disable_full, to avoid
corruptions via interrupts hitting the window between swapgs and iret.

Reported-by: OpenCode:Opus-5.5
Signed-off-by: Jan Kiszka <jan.kiszka@siemens.com>
---

changes in v3:
 - more commit message typo fixes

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
