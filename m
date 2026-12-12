Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.72.52
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797059241;
	b=TEYHgPJ/WXx1xJSN8MYEbsI9WUIXFzPf39MI57WQVe5nTrpY1k1xhd14R2DvxAgu4bMI
	 JRLFb9VPa0ELCCnW5jvL2pQvu6qMd+jIfPH3VvUkZtvN7oCAgohsaFDYpESUD7zzjzrAb
	 RrScsMIxxlrXzZmMex0gGVgEl85SnI29A+EhfhgPFUFvw2XOUbtpmg1ePFOlKSQqEX04w
	 9KxO1Rn0JBHE0qN4ky+zM7fdZUPGvDMkSFs4XraUK0QbJhENULTifm9jNZv94udqYT1Z0
	 UPUH3Pn/FA1aw8LRSY2Ge238oY1lklx6FmEnvcLWRwN7l2WXa+AiWoPEt+u3hF+Nw0Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797059241;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Message-ID:Date:
	 User-Agent:Subject:From:To:Cc:References:Content-Language:Autocrypt:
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
	bh=gwZTuCiC9KuqZ6SO2c7oR4NR3pAiB4HsDuvjTjRqlXk=;
	b=iU5ocTUrkAAH8qj/v+PVw9c7YASOtyIkjm+5vsOoYF5LDyCGtn18hDXN+TxAmy9IRSxb
	 16m6XES+MdF+12pswA6ESyYSHlL2Mw2otsO0dC1Z5sfO/WGandCh617af6JD6fKd+LboU
	 UIEtU1v8ZPEntdodQZOJ+mnP3sMi45eZ23RlnwoRNOgfILn92XUTa2W1y7G7/lGKBPrar
	 PEqEVy6qdnbuHrpqfwyixZjv/544HUQUEtK5Ei0kbNTVE5snZU8p/mlIaBAjatJI6z4v6
	 I8yEeQtaVY5EeaH6ssaU0FpBRFSJ09zb7scRZKHVlv3dW4+ecVDEItdVTV2s0Z7bfCA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=siemens.com;
	spf=pass smtp.mailfrom=siemens.com;
	dkim=pass header.d=siemens.com header.i=@siemens.com header.a=rsa-sha256 header.s=selector2 header.b=vzGCoISB;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.72.52
Received: from AM0PR02CU008.outbound.protection.outlook.com (mail-westeuropeazon11013052.outbound.protection.outlook.com [52.101.72.52])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D437E606A31A
	for <xenomai@lists.linux.dev>; Sat, 12 Dec 2026 07:07:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D437E606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=siemens.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=siemens.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=siemens.com header.i=@siemens.com header.a=rsa-sha256 header.s=selector2 header.b=vzGCoISB
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=A+DPRerhn4bzv7/XMies37TVaK9JIjo7Im9qlYvQ+YVvJ7VFXqYlJ28Na6VKojhA41temPyAp5JFL/VBz1hPMqW27dwog4oyrFZD+TEHOx6i2qxvjAUSSzLcqESYZYGMC6ahECQC45Kkazf6gmAMvuQS9AjD0CEbuYq90v7WqCtbVytMFJUMDQ+Rso9RfPYOoJcDKWUrNTN8Y8zsUpDVKuBx5+1bIp9J/8Owp8E3oFQ+61DUyEYYE3dgG24ki6iLpzhxOufpfJLYnSjisyudq4UcNrCM26KggCF9RutowYWScfatjYRRSAh6QUXI+noNe1AjwhIGkf0UmVUZEptJBQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=gwZTuCiC9KuqZ6SO2c7oR4NR3pAiB4HsDuvjTjRqlXk=;
 b=pvKg17SxqrI9/iZKpGJsmyP4L8Ek63+EsirF22BD2BWpvcr8HdzAR5bFKkDPUDkniqmOhCrAhMBgkfbNWtD3Q6enhpMtJPnaHMKKpusKcBJdm6IDNWhaoU4Zu1ehsPtSMIxGrighnOKDGL8I9On8zg44re7oUWhV+1JMVqBwct01g59eF3ACdonoDTP/Ty1UamLZFVVet4Wst8HY3njalORt979n2vBu8z8HgZFdUHYpqMeRrh2uISO3r/gEWhhZjUPVHBXJEQRkt8NaVg4rTYZ/H0SERvB2aBgZjA/IeSpM0mAdswxCfFaB1Wy6+P53kKfWjOt7p0wsIUm+IGlG7g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=siemens.com; dmarc=pass action=none header.from=siemens.com;
 dkim=pass header.d=siemens.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=siemens.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=gwZTuCiC9KuqZ6SO2c7oR4NR3pAiB4HsDuvjTjRqlXk=;
 b=vzGCoISB4ktIxw//QdPPqZLOjMQBw6L/jfrD661t6w7aNBHvDDbo+0onNjT6SpYBYO/oA/seNiUIO+1vsM805XT0xSJn9pUqlKfP53OJXtkR6639J9z24w5njQ8tTOaf4/UMEJzjsUEgXegP0CudHSaBtN3hvYp07QH1nYVSyQzIbzYJuU/Vkq6Qf5ieKceQcCIRQKdx/CIVvqU1G5vr9SqrxwRFOGgFlXIypA2ooXLXhWL1+1dTTWVIQW0XV4FPYkx3fJrmeEw63wR5h3lnyf3ZekdrtaHzgqTrHYQeXgRDotISTVj3fcfrAtTtC8qoUGjSDTv7+4FXi49HhqZzpA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=siemens.com;
Received: from AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM
 (2603:10a6:20b:785::10) by WA4PR10MB477642.EURPRD10.PROD.OUTLOOK.COM with
 HTTP via P2P; Sat, 12 Dec 2026 07:07:18 +0000
Received: from AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM
 ([fe80::fbce:789a:27cf:d1e]) by AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM
 ([fe80::fbce:789a:27cf:d1e%5]) with mapi id 15.21.0709.005; Sat, 12 Dec 2026
 07:07:18 +0000
Message-ID: <8cd98bad-33af-439a-858f-986325dc0d3d@siemens.com>
Date: Sat, 12 Dec 2026 08:07:17 +0100
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH xenomai-images 0/7] speed up the CI builds
From: Jan Kiszka <jan.kiszka@siemens.com>
To: Tobias Schaffner <tobias.schaffner@siemens.com>, xenomai@lists.linux.dev
Cc: Quirin Gylstorff <quirin.gylstorff@siemens.com>,
 Felix Moessbauer <felix.moessbauer@siemens.com>
References: <20261211123932.568075-1-tobias.schaffner@siemens.com>
 <b023a8d5-d920-4db9-ba96-2a079cbd3808@siemens.com>
Content-Language: en-US
Autocrypt: addr=jan.kiszka@siemens.com; keydata=
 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
In-Reply-To: <b023a8d5-d920-4db9-ba96-2a079cbd3808@siemens.com>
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
X-MS-TrafficTypeDiagnostic: AMCPR10MB992291:EE_|WA4PR10MB477642:EE_
X-MS-PublicTrafficType: Email
client-request-id: 17176910-9be8-4c39-b301-9e8a2bb1cb6e
request-id: 13ead648-ec87-48b6-87d5-08df581e8ee2
X-MS-Office365-Filtering-Correlation-Id: 13ead648-ec87-48b6-87d5-08df581e8ee2
X-MS-Exchange-AtpMessageProperties: SA
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|366016|1800799024|376014|56012099006|11063799006|4143699003|261009223027099003|6133799003|55112099003|18002099003|22082099003|260925022911599003|260925021311599003|260925021911599003|261102123227099003|261028144727099003|261026140227099003|261026121527099003|261022115727099003|261021135927099003|261022105027099003|261022075727099003|261021123027099003|261021121427099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	yzuLTolzTDogDnnGnfcbF6iYA4tQY9KtRMckBYF6ShRyKJ/puGYuyLXq0VdV2dHWPeJGc/HAG3N14rjfeAhYP242qwu9QY21rh9wDZ3pK9C5gf389I27J+m4lzB/cwmxWTjSDXABLcr5+Z1ptzSTLzXoYGGvjujS0Yu6UwI10NJukgFTm9MimnXS4pd+zMQqvdTYM1WwtUuSrBtAyOtX0TE2YZ5XXCiHq/JN+znkxN/iykn99uGCGGoy0zxbsqpatnDUQYSpb5At5q4e5kacvDaFAOCiHVND7xMeU2boFRYKfhehHaph+nGY2IS0fB0H7TzlYIsI+O8Z2OxM/37UQCiggHCrCVcRN4l6Ai3hE6ynwt9WoqtUPTyAwWHQOTDjfc2p2o4QE+cnkV+sWIsWdpdKADYzxLQLG641wMeXA41DzzAVmbCRG3nmLtprO2K9Yghs6IoPkJTdYfI/3S2VuZPiaqPAG46BrPKMLV6XYaQ/3X7KjZOY9t5NsuNsEXGJWFphxIYo7vF2iAkafbIAZIprx9npNMeA3a5/sM7tVZWiEN0+HgHQZIT3Pmgj1EwK/EVAT14IroEqzlzd7hB/34kC0t99MUV5HJHBfnTooK7lhjUjo5cjIQ8aSnBbIJBR5v4jnikeRhDP3OcZqESNkge4T/V4ls3pvSm7iblsrkw=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(1800799024)(376014)(56012099006)(11063799006)(4143699003)(261009223027099003)(6133799003)(55112099003)(18002099003)(22082099003)(260925022911599003)(260925021311599003)(260925021911599003)(261102123227099003)(261028144727099003)(261026140227099003)(261026121527099003)(261022115727099003)(261021135927099003)(261022105027099003)(261022075727099003)(261021123027099003)(261021121427099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?YWNsODFPRUN3dFM3UTVpTDBxbzZaNFVGeUp6S0JwNmNkUzlHMnpPemo3RjM1?=
 =?utf-8?B?U2VQVE81bGFsZDl5ciszZkNkV1ZXMmVXZkhQbmI1SU9VRnVIU1RCQmpGSWo2?=
 =?utf-8?B?emZSTHJ2Z2lFbENaTmVBU2s3b3BtSk0rdmtCQkV5Z1hGUm95cEJLaG5PTmo4?=
 =?utf-8?B?V3pDK2YvaE9BZFV1ZElyOExhM3hiekh3MEtnODQxUTV2bk44aGNrMnV0VzNS?=
 =?utf-8?B?NXpZK0ZuZllYd1NmY3kyb3NnbVpTcC9SQ1dPQTFVb3d3Q2NJNDlaRFJJRzJy?=
 =?utf-8?B?QlFDYWtscm1rTE0xdUtVWGtSQktXTUVJMXkxSzB5TlJCNEVBb2NhdDJRRmRC?=
 =?utf-8?B?Myt2eEdmVXpPOFZwemZGQzNqSzI1ZUlpZUFzdlBFcUoyeU9HMEo5enZrZ1ph?=
 =?utf-8?B?UFFLL3NySGZpUlNTOHVYUzI5MEt6c3BIU1lJanZjRFBiNWhZRUZBMHpGMkNm?=
 =?utf-8?B?TEZ3M0thd1VyYkJvSDhjMnZGS0tpMXVYQzNURlVhU0JXbDloMmJlV0JKbkdr?=
 =?utf-8?B?ZXRvTDFGVzkwNE5Hb0tnZ0h3bE1QQmtZS0hnMHdxNHl3MVRrRFhHdmdoTElF?=
 =?utf-8?B?aDM4bk9yRjNULzJveWwrOHhyWk03c3ZLNWVjNWN6S094OFBadERhWWhGNVBi?=
 =?utf-8?B?c3BJcVVYM3pvejBJSUtXVVlZWUQvZjFvUVVvelNFYVgxQjQyTEpPWDVzUFVz?=
 =?utf-8?B?RjhPdC9mVGZwYVVHMWlDUEFNNkhDVm1GeFdJTE9peXNMQTJLMi9mUkwxOElM?=
 =?utf-8?B?eXR0SENtT1pBTGcwNmYzWUtndVpEWDlGZ0tRb0MvbzZoL2dpcW5RUldVTXRz?=
 =?utf-8?B?OVQ2eEVSL0NjejdmekhEYlByRTlVUUF6ZkJGZnJUVGlla0hzMDFMYnQvbTFy?=
 =?utf-8?B?S21HN1FWYm5RSXg5eDJTQVRUcFhoMVBxbXJaVFRCcjc3Y09wT2QxeWYwTnBj?=
 =?utf-8?B?ZDhNOEJNL0VWT0R5V281Tk1HOFdsY0EzQ2NWdUVSb1gzcnU3TWliSklucC8z?=
 =?utf-8?B?WVdCYzE4MlIvK3JZcWhGZGhLT3k3SjZiOExESVhkYUNDejU1c2RKMDRGYWgz?=
 =?utf-8?B?N1hyK0RTTEJkeExMQURmQ2gyTUtkbXUvNkdvWW0rY0l3QmFPWnBmVmtydEZ6?=
 =?utf-8?B?QlQvb010MHRSMEJXZ0NJb3g5aUJjZzlIWU5hZDRlNGtoWWJNeGNvKzRiU3cw?=
 =?utf-8?B?aEhTaVVOQXpsTUtZUHo4K21hNWZSQ3F6N29ZWEVKUVR2Ni9Id21iZm82MVV4?=
 =?utf-8?B?cmdYYW9JdW9GRk5lY0xhOVIycEtINTBzOEFuT2ErTHI1UTVpNGkyZkJLSjZO?=
 =?utf-8?B?ZXpTSk9uVlZ2a01UWXBBdzErY2FFUUxqT2wxR2x5dmhVbitGOVIzWlR1SVB2?=
 =?utf-8?B?Nkk1cTNDMmxMOWdpY1BnWHNIWWpoQ1pZNUt0VEtuYkdSaHp0SjhDaU45V29i?=
 =?utf-8?B?Z0N0MmVUL0NCZDFjeWFid2I5amtYTjBLMkE5eDdnVW1wS2FvLzdDOGZnZW1k?=
 =?utf-8?B?enQzZ21qdHI2RzFROGYwU3VlKzJFdGVRQjl3ejZkU0xVWjNMSGJBM1ZxL1VV?=
 =?utf-8?B?cHFaMEdlVFhHdER6SEZVMHNTWXFWdlVMTHdsOHFSdTF1enlyOFB5MFFybGM0?=
 =?utf-8?B?WXFOVlNkMzNFdHV2RmlyUUVleDloTmhrMXFwYkRUeFJTb3pJWUZJNkFMbDRF?=
 =?utf-8?B?NHJUQ0Y1OWYxOTBwQVF3NzVMa3JRQ0x1eG9FMzM4aG9mSmdUenhZRE1iYW9C?=
 =?utf-8?B?VTZsd2RXank3RUNHbHR4a0FIQmR6RDRna0Y1SjBaSGZpWSs2TUJPaXh0bTRX?=
 =?utf-8?B?eVVZN09GR2YvRythWmJ0NmdxajhCc0czaVovOGRUTmV1dmF5eTlyRW5LRFh3?=
 =?utf-8?B?T1YzVGZScWFRMTZIdWprYTZFR1FJNnBJZFR1SU5TQm1zWm9uRWU5dlljOHEy?=
 =?utf-8?B?V3pCSWd0ZDlvTmtQNGNBOGx6eVRvVWNBME5wTWhCMnRzL1VwRm1NWGtMNFM2?=
 =?utf-8?B?d01uMk5NTkcxMUNqeDg1SmpuQzdpL01pOU9mV0FoUi9vNENwbDN6V0Uwcmd2?=
 =?utf-8?B?SnJOd2FtbFh5eXJ1aVdDOUlRWmtaNE5GeDQxSHo2ZHJSa0p3anFBa2MzMEJz?=
 =?utf-8?B?dm5pY3hDcTByVE00dFVFdWRRNHRRUlhWOEFBZFV5aFM4dTBmeFlzS2lKYlB6?=
 =?utf-8?B?TlFlTVlyL1lLNmV0VTZVRTdtc1ljVUo0U0ZKc2FWKzRjL20yTlNrZkltWlZ3?=
 =?utf-8?B?Ui9mOFJlWFE5c2hnNmZQRi95bUZhVHp2MFhXS24xZnROS09OMlFxdnlxTmZE?=
 =?utf-8?B?NTROTGJ3cks5L2d0QkxnYVphcVRzYjNSRHNhaEIvZEFvVHE2SUE3QT09?=
X-OriginatorOrg: siemens.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 13ead648-ec87-48b6-87d5-08df581e8ee2
X-MS-Exchange-CrossTenant-AuthSource: AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 12 Dec 2026 07:07:18.0053
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 38ae3bcd-9579-4fd4-adda-b42e1495d55a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: YU4WQQfzs8PoluN8T1tJuo73yXHUp/zr7uMS9+zw0kQaSjaC4ibQAtgpKu5N7EKdKFSPGSlBR63N+99DnZNExw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: WA4PR10MB477642

On 11.12.26 13:58, Jan Kiszka wrote:
> On 11.12.26 13:39, Tobias Schaffner wrote:
>> Hi all,
>>
>> this series cuts the time of the CI build jobs. On our runners, a
>> rebuild of an unchanged state took 14 minutes and a cold build 49.
>> Most of that was spent outside of the build itself:
>>
>>  * three full listings of the remote sstate cache per job (~3 min each)
>>  * one aws process per sstate object (~20-30 s each)
>>  * gzip -9 of the image (1:30)
>>  * the kernel compile after every new commit, as ccache was lost with
>>    each job
>>
>> Patches 1 and 2 drop the sstate listings from the build jobs: the
>> statistics only come with SSTATE_DEBUG, and the cleanup moves into its
>> own pipeline (ONLY_RUN=sstate-clean), which should be scheduled nightly.
>>
>> Patch 3 compresses the test images with multi-threaded zstd. LAVA
>> supports it, and lava-dispatcher depends on zstd. In a local test,
>> gzip -9 took 524 s on a 5.8 GB tar, zstd -T0 7 s, with a 6% smaller
>> result.
>>
>> Patch 4 skips fsync in dpkg and the man pages in the CI images to speed
>> up the rootfs preperations in the ci build.
>>
>> Patch 5 reads the sstate cache through the existing CloudFront
>> distribution instead of aws, so builds without AWS credentials can use
>> it as well. Uploads still go to s3://.
>>
>> Patches 6 and 7 keep the ccache of each build job in the S3 cache, next
>> to the downloads. Doing this per arch does not really pay off so I decided
>> do it per job which brings great improvements even with the limit to 2 GB
>> Still this comes at the price of 2GB of ccache per Job which results in a
>> maximum of ~170 GiB of space used on aws as well as generated traffic in
>> this order of magnitude of download/upload for a full pipeline.
>> Feel free to drop this if this will get to expensive.
>>
>> Note that patch 4 changes the sstate hash of all rootfs, so the first
>> pipeline after it rebuilds everything once.
>>
>> Tested with internal runners.
>>
>> Best,
>> Tobias
>>
>> Tobias Schaffner (7):
>>   ci: print the sstate statistics only with SSTATE_DEBUG
>>   ci: clean the remote sstate cache in a separate pipeline
>>   ci: compress the test images with zstd instead of gzip
>>   ci: speed up the rootfs installation of the CI images
>>   ci: read the sstate cache over https
>>   scripts: s3-cache: take the cache name and directory as arguments
>>   ci: keep the ccache of each build job in the S3 cache
>>
>>  .gitlab-ci.yml                              |  8 +++++
>>  ci/lib/gitlab-ci-base.yml                   | 17 +++++-----
>>  ci/sstate_clean.yml                         | 25 +++++++++++++++
>>  kas/opt/ci.yaml                             |  8 ++++-
>>  scripts/deploy_to_aws.sh                    |  6 ++--
>>  scripts/run-lava-tests.sh                   |  2 +-
>>  scripts/s3-cache.sh                         | 35 +++++++++++----------
>>  tests/README.md                             |  3 ++
>>  tests/jobs/xenomai-beagle-bone-black.yml    |  4 +--
>>  tests/jobs/xenomai-hikey.yml                |  4 +--
>>  tests/jobs/xenomai-qemu-amd64.yml           |  4 +--
>>  tests/jobs/xenomai-qemu-arm64.yml           |  4 +--
>>  tests/jobs/xenomai-qemu-armhf.yml           |  4 +--
>>  tests/jobs/xenomai-qemu-riscv64.yml         |  4 +--
>>  tests/jobs/xenomai-rpi4.yml                 |  4 +--
>>  tests/jobs/xenomai-starfive-visionfive2.yml |  4 +--
>>  tests/jobs/xenomai-x86-64-efi.yml           |  4 +--
>>  17 files changed, 94 insertions(+), 46 deletions(-)
>>  create mode 100644 ci/sstate_clean.yml
>>
> 
> Nice! Let me give this a try soon - I have workload...
> 

Applied the following:
 - 1
 - 2 with further cleanup
 - 3
 - 5
 - 6 with fix

I factored out the man-page removal from patch 4. Its rest needs to go
via Isar. Patch 7 has been rewritten.

I still have the feeling that our cluster runs with breaks-on most of
the time. Startup of instances is often taking minutes. And then the
nodes are overloaded, either compute or I/O-wise. An uncached build
should take 20 min. at most, not 40 or more.

In order to test ccache, I ran sstate-clean with MAX_AGE=0, dropping all
artifacts [1]. The result were failing builds, e.g. [2], because the
sstate database is apparently still pointing to some of the dropped
bits. Looks like an Isar issue as well.

Thanks,
Jan

[1] https://gitlab.com/Xenomai/xenomai-images/-/jobs/18907733447
[2] https://gitlab.com/Xenomai/xenomai-images/-/jobs/18898211079

-- 
Siemens AG, Foundational Technologies
Linux Expert Center
