Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.66.2
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796368379;
	b=iqEP4x2PN8RGatUwkMYXHkQGoVPhq0GRC9/Ai7nvdzRTUcuF2jeYytzq7yAX1bLWdw6I
	 FwvzuXjTXxl25P/IvaIzTEMKQeM3O8xV0BVyCCjj67rRn3WsjjmkNB4AJVjMPOsj4pt7q
	 Kvu6fwGeFiXUcFGnSBCficccHHr1yNMR4d4oPB9XRF9uX8Vbyu0g9yQ4rJIBteQCXyWIK
	 gVADtNAPqQp6aqmmZUEwq8aOm8Vg+uJ8uMzANJI1pn7Hqz/IblfXmNHgrKFnXZfgUTYVQ
	 1xUDzE2OpYyAnLp76N/jXkd/0nE9+Ya5UV91bRa+g5LbJSpVX3HaUWOTxHCCLVT2tUw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796368379;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Message-ID:Date:
	 User-Agent:Subject:To:References:From:Content-Language:Autocrypt:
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
	bh=LAkx0Lza8KYOZf11soIM+2Y02RWwAa7GamN4bU4WBW0=;
	b=YXgTjKszhHUMmua3dg0x6zUjWBAPvn+kJv0xsi8hwMokniZRiJ0GuXBZw9U6oDobJFgy
	 Ju85B3OpH+e7TZsU8QZ1UVmeRoqIVXUZhaxPpvABJJigBQys/JW47b0FMdazp5MSUtfda
	 fOIoCY1HVkPwqbY+f12EgQY1R1/u9mDFPf1mRQoVWTWDVoqR5yv0vFqIomw05uLHRvQek
	 NhCAHpHPJsIQGaBkO/OqXZB/cW3KbfZS0IpWXrsrM/HHmjoAoCNZQmNDoinN9h0R+hY5w
	 xUGZL1QLmB5wWEPqlHTRvNDeueIvDOxVmsisQpaQQ2y98QJVw2b+LvaZ8ivbxq3f+Cw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=siemens.com;
	spf=pass smtp.mailfrom=siemens.com;
	dkim=pass header.d=siemens.com header.i=@siemens.com header.a=rsa-sha256 header.s=selector2 header.b=icD01kJx;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.66.2
Received: from DUZPR83CU001.outbound.protection.outlook.com (mail-northeuropeazon11012002.outbound.protection.outlook.com [52.101.66.2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7F7A5606A322
	for <xenomai@lists.linux.dev>; Fri,  4 Dec 2026 07:12:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7F7A5606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=siemens.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=siemens.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=siemens.com header.i=@siemens.com header.a=rsa-sha256 header.s=selector2 header.b=icD01kJx
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=yo9uI9yqymBPsnGYC+lsb5nWtcbiH3zIk4ZIJO6aKFycCB2RsTnY9NOI9UyeLrlDAo2zmzF1nisr/i5etP7NkRy2n/fNncpgnCgaiin7OUMLesQrnbEFcGKprjGNpvzXK/DHfHWxCq5CRpErD/6ha4iVrXRm3iWr58wqZzt72gbHKkzFfYncCaY+woAkZsjydYancXTOHZhphSX6l+z52RhVEuNkdzl4Haa4dP8v8s99o8nOQ5t2MLuTCipQHro+AukS4N80my6/zTGX8b4cmjBzOQUlJFvUQ49D2JZ6V+agDo5OWOJimGb29hZB0lYv4BvpXI6zzUsl72OpdY3xfQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=LAkx0Lza8KYOZf11soIM+2Y02RWwAa7GamN4bU4WBW0=;
 b=Z17awPlGCvuwE6WJxPSo3nQYCiH3FlrYsyOLxhdy+eJXUf3U6/H4Zzzg6J4nFDHcSwc40qZbebUFSobvEis2Bg8sy9gjyJdxoWeQ13Eu75UnWXSSmBOTh/cnHwOX51EgFc6+Jn8vIqvtdlpuRJwWfPsrJ6KfA3ziG121WfVQCVepxTTMlHXpv9ewCD3QLAElwhhv5Nuo44OB3nCX0uifZotOEzzM/JqmQvP7N4qRRzgSGYFfds6kZ7VN3eBse7ULSkqNX+eQVLbKgr5dNmg/N03MEH2hUgOME16/+Whk7zzRFDCzPJGxG7yTJWrIbLuadD1K1CEjgOpua5VmPU/ETA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=siemens.com; dmarc=pass action=none header.from=siemens.com;
 dkim=pass header.d=siemens.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=siemens.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=LAkx0Lza8KYOZf11soIM+2Y02RWwAa7GamN4bU4WBW0=;
 b=icD01kJxMu1KJDXq7EvjjkP5C2AoGOK8CB3m6f1usBgPZ3gc70igAq6swIIMdm5Ufu9PhbZJ8PkDKaOzFJTZ1FUC3R+NJ+GecbqzjBYivP7VstqOs/wVUVT7lyAhL7JXhd8p740RJ/axwtI6dAIwUSIDwiQrGsV2zsNWBEjLrRMQe2k0zmHx8LCsDDwakYPCx/JluI2V4Qxl0FtFYdC/EB65QNTz2AgXbqqv2IOwm2Dy+P6DJJtH8Hmly3TKFZ1umwW60TG3AjbXd/CB8SPJJKHP96GX0iyXqDYliXdJl4xLuiLfBdmSH2W0ZOaxHvZGwMn268fOf9EowVCv0E7sFg==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=siemens.com;
Received: from AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM
 (2603:10a6:20b:785::10) by DB4PR10MB6144.EURPRD10.PROD.OUTLOOK.COM with HTTP
 via P2P; Fri, 4 Dec 2026 07:12:55 +0000
Received: from AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM
 ([fe80::fbce:789a:27cf:d1e]) by AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM
 ([fe80::fbce:789a:27cf:d1e%5]) with mapi id 15.21.0709.005; Fri, 4 Dec 2026
 07:12:55 +0000
Message-ID: <6728f4b8-8c31-4993-9e56-a298f0f57c14@siemens.com>
Date: Fri, 4 Dec 2026 08:12:54 +0100
User-Agent: Mozilla Thunderbird
Subject: Re: [xenomai-images][RFC v2 1/3] ci: extend lavacli container to run
 LAVA QEMU jobs on the runner
To: Quirin Gylstorff <quirin.gylstorff@siemens.com>, xenomai@lists.linux.dev
References: <20261203122355.788811-1-quirin.gylstorff@siemens.com>
 <20261203122355.788811-2-quirin.gylstorff@siemens.com>
From: Jan Kiszka <jan.kiszka@siemens.com>
Content-Language: en-US
Autocrypt: addr=jan.kiszka@siemens.com; keydata=
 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
In-Reply-To: <20261203122355.788811-2-quirin.gylstorff@siemens.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: FR4P281CA0222.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:e4::8) To AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM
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
X-MS-TrafficTypeDiagnostic: AMCPR10MB992291:EE_|DB4PR10MB6144:EE_
X-MS-PublicTrafficType: Email
client-request-id: 2fb167ae-d78f-405a-824f-408ffb750954
request-id: 5622a304-e3d8-411b-76db-08df51d604bd
X-MS-Office365-Filtering-Correlation-Id: 5622a304-e3d8-411b-76db-08df51d604bd
X-MS-Exchange-AtpMessageProperties: SA
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|376014|1800799024|23010399003|10067099003|56012099006|4143699003|11063799006|261026121527099003|261026140227099003|261026130827099003|261009223027099003|261026135527099003|6133799003|261021121427099003|18002099003|22082099003|261021135927099003|55112099003|261021123027099003|261021130227099003|261021133027099003|261022075727099003|261022105027099003|261022113327099003|261028144727099003|261022115727099003|261102123227099003;
X-Microsoft-Antispam-Message-Info:
	UyDKWNYpqP5hxSg9NerBHIUZUgs+Lqm8/WmUDXvxZZcsqM32em3IiQMYB0u07eoAzZORJmhoZjc8ofWoFU+ebkQeMyPT4OXcwJZKZXIYp8dSmE7oQWHcEH3YfMqwYkB2Rlt2rV4n+QWGsvYpWeRbB2rZ+LHb7UMdOfBCzA0gDRcq/DoERT3VGcVDykhND9+gfCssdrnLht6WpWtOF8Kd2uBzVNEux0l/bgwiGcFQdKqpms/fhNtdhWgiZwe+L5x9brRhNyzZSCyH23ygZGzb5EyzZzBJzOBhj7KLAyXBFTPGA/C8MKbMrEmIe+W+e1tn9R1M3nMDG8hRJU1rdKrrUY4KBbqyIZEx/tEUAvmQhd4bDCN/dSf42tgnEARF9Asn0tXPA/rsOR/ZswPp6W6ZenU8PPceGBF3FV0pmkn5HKiUgdHinZ/jhU17PPIkmDjthXmam98Y88uy8KhYsea2pIcv3xVpOkE9LfcLKzlzyTe6cOx5a0txZSuJJ0Z65zsnB4j2r2TvRhydh0bcG+rWPQMvCdMnztRu12CK5XINWQW3MtuUYoYf7RP2IhuRdE3W95rUuq9pxhglMRFsNr7+ySrgN9SDqOrhENtfUAyhLoR6vAYLti3ZXCUxR6I6WJnGQLIhQ2MBjYB4K5uUjOTPrbRWwIkm7v+QEpWQn9UiC+4=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(366016)(376014)(1800799024)(23010399003)(10067099003)(56012099006)(4143699003)(11063799006)(261026121527099003)(261026140227099003)(261026130827099003)(261009223027099003)(261026135527099003)(6133799003)(261021121427099003)(18002099003)(22082099003)(261021135927099003)(55112099003)(261021123027099003)(261021130227099003)(261021133027099003)(261022075727099003)(261022105027099003)(261022113327099003)(261028144727099003)(261022115727099003)(261102123227099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?OHh6Q3hzNzlTWkhNRXBHdXdRTXBWL3BPWXRabDVyQ2VvZWp4RG92NnZyaEpn?=
 =?utf-8?B?Z3l0dmZyZnZqVCtNMm9MNWZDRUZTTlJMOC82aUtFbkZqUHpGOWJnbDlRenJz?=
 =?utf-8?B?Y1VMWkNINk4xOTVGTlpOZERKazE5QTQxTGc4b1VLZFdzUmJpUTFpNEIydVhQ?=
 =?utf-8?B?V3BXdngrVUFHTy9VK2pySVFxaTVxUGh4WmF4WnhpRmZJOHlJVUtVc3YxV0oz?=
 =?utf-8?B?ejh1NGtVbXp1bm0yUHZVM3VwdlFSTXdkUzh1N2ErY3FUQVFyYzQzejBzNUNq?=
 =?utf-8?B?d2lZVncweE1NZHN4MVo0ZlpTNEN3SEJvUXRXRHVIVHVDTE5aY3RiTytESkty?=
 =?utf-8?B?aDlmdWpQUlF5Q2djZzBTU25BaTlkc1VRNG9jNFZxYStPQks2YUZpZFFYeUw2?=
 =?utf-8?B?SXdQQVZKcHlYd2k5TE96QytsWFpHaS82NXZtM0tacWYyWURsSEE1YjVPTllP?=
 =?utf-8?B?S2lpSForUkg0cTlJMFRJYmJuTDJLbng2eG9BNEJQNnlSdmM4S2JLNmQ0NVpo?=
 =?utf-8?B?RVNxenFEcWdzaXFEM1plOCt0WFBha2VQc2RhTWphN1ZjMlFKWU90eElFZElI?=
 =?utf-8?B?SzNpSElmRnFGSXdhVWdGQXZSeXVGQUsydUVLbjE0OTMrcm9FZ1Q1YzE2TlRq?=
 =?utf-8?B?ZHlUZ1Y1ellpeEJpRjRtYXF0VVF1S0Z1YmRTZVUzbFRmQ1M4Wm1WTHdUWW45?=
 =?utf-8?B?NStCK243Z3I0YmYxSlE0c0hTU2UzTnFQdStLNzJIVStCZkh4c24wbVUwZnNN?=
 =?utf-8?B?ellUSS9zcHRQaVdkSzRzQlJraFlTMVVzMmtGZm5TcS9yaFpQLzA0WkZyWjZT?=
 =?utf-8?B?Ukx5Zjl4TDVUM0VqL3dSK0RzYmVnTGxEM2Y2ME1oaTdSdmNyOGxYSnBuRnNW?=
 =?utf-8?B?czYwV1pyMEp3ZVllNi9OdytYbTFWNFN6N2lVQ1MyK3BQNUhOaTRNVDh3SXdi?=
 =?utf-8?B?enBsUkR6K24rbVRuajdaVlBaVlUySkNndy9DanlQeGo3MlRONFptcFE2eXNy?=
 =?utf-8?B?T2JyeUhqYTV1Y25lRklCSlM1MjFZZjNuY1RzeWMyRmVRNi8vZjBkSFkvQW12?=
 =?utf-8?B?b21RU1ZaeG1rcVhSaUFCTFdXbzFRWXhwVUZ3ckNBRXZmdDdqVjQwLzlybDJU?=
 =?utf-8?B?OXlMVHJMeUNNQ2R0d1JYSS9sZnBmaHFucDQ5cW9NeUVQZEJNSnpqOTlSRi9o?=
 =?utf-8?B?dmx2a0RoZnNidWFBZXkyQWR5YlBiUHpReEpBTjFIZlZNaXBwallPV2Y1Tk9p?=
 =?utf-8?B?YlplYy9SU0FHYmI0QXdmTmMra2kzak5uR1MvZFArQ2Vwc2twUThzN2dVdm5s?=
 =?utf-8?B?Z0VON05LVVRPSVBaa2Y5dEpuaHNaNnBXL0IySUlCT2o3TjJSTHN0MTMrdFJT?=
 =?utf-8?B?dGs4djBJQUhYNDExS2gwb1JKOEJCTkpyYmc2aXh2bkgyaUpZUTgwemtCeDB6?=
 =?utf-8?B?TE9JbVlxTENhaWVXQjJxdG9RSm1XOXhNbzUyZTZaYWdiVjlWQzI2UW9TaXp0?=
 =?utf-8?B?L1JKTXVrUlc2aThjNlVEZ1MrRVgvNk9HVmhIK2xFVk9NdHpwVjdwRDRTTUZF?=
 =?utf-8?B?RXVnZGg0Y0JLcllCMDd0eVoxeVAxOEErTXhYNGdDS3RNR21rK1JJczJORFpu?=
 =?utf-8?B?RWJ0bmlad0tEbk5JdjZHSXEzYkNqQjUrNXBwb2diK3J2cExxVmo5SlhYYkJW?=
 =?utf-8?B?NStYdDdNN3QyM3padjk1SElPa3luSkxUUDJXN2J6UGUxV3ZWdGpkTCt1M1Ji?=
 =?utf-8?B?QytVTnk2Y2R3MXkzeEV3UHFqdDBVT2ZUZlhvV2V3NW5yQlVzVTByc01TZTFa?=
 =?utf-8?B?eXd4OTJuZ0hLb0ZSc1FQZVloRXlCOXVCSW5OclppTy9jSnhDVU5nOXhkcGhw?=
 =?utf-8?B?c1YrTmxBaUFpdnlzek4xaTBCZ2hlcE95QVFVazhOWVpFZmFlcUFSVStXcytF?=
 =?utf-8?B?cjBLS1RxaXI1RzVrUG5YTkM0NGg5cWltT2hEbVYxSlNBeU5TMFFkeCtHSWtG?=
 =?utf-8?B?UzlxNlFPeHZBTEtLTkFIVWxUWWNielNWZ25KNFlCY29rZ292cVBvdkdwYVNs?=
 =?utf-8?B?c3B5bGx5WWNsY0ZMM0dCTjZTcVBXR2tTUitGMnN2VUVTYnRvZFNzSkZVdnpZ?=
 =?utf-8?B?YmxoWlhTRk1taVlCSEtPUWxBVWtFQUZUcnhxNGtBSDdBaG9BcHltRktNamor?=
 =?utf-8?B?VzE3ZDVSaFFsTE9GdmtIY2RJMlZGSHBHdGFMaVFKUGhLSnQyMU5IU2t5VHRq?=
 =?utf-8?B?WTd1T3hUbk5NUW1KYU9xam16UW5jVW9oMUdDSnV2eFBaYjdjcUZHVzVoYTlu?=
 =?utf-8?B?ejhkQWRERWZpQWI0dmFkRm9NNk5TYWVxR1NOa3UxZENIQUwwWTVjdz09?=
X-OriginatorOrg: siemens.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 5622a304-e3d8-411b-76db-08df51d604bd
X-MS-Exchange-CrossTenant-AuthSource: AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 04 Dec 2026 07:12:55.5428
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 38ae3bcd-9579-4fd4-adda-b42e1495d55a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: mEC4K6uD/DiA5QCk6GFVvVvwneLbUdAUbXX4/f3n1YPXUkuo6snQjo0T2NkiZd8E7PdwoJROxzJ5tyZbl3wACQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DB4PR10MB6144

On 03.12.26 13:23, Quirin Gylstorff wrote:
> In preparation to run the QEMU test directly in the pipeline to
> avoid the bottleneck of only two QEMU instances in the lava lab.
> 
> Extend the existing lavacli container:
> It is now based on the lava-dispatcher image and keeps lavacli, sudo, curl, jq and
> xmlstarlet. In addition it contains lava-run (lava-dispatcher), the QEMU
> system emulators for amd64, arm, arm64 and riscv64, the LAVA QEMU device
> templates and a small wrapper, lava-ci-run.
> 
> It runs a LAVA job definition without a LAVA server or worker, fails on any result other
> than pass or skip, on a failing lava-run and on a run without results,
> and writes a JUnit report.
> 
> Signed-off-by: Quirin Gylstorff <quirin.gylstorff@siemens.com>
> ---
>  .gitlab-ci.yml              |  8 +++-
>  ci/Dockerfile.lavacli       | 17 --------
>  ci/lava-ci/Dockerfile       | 49 ++++++++++++++++++++++
>  ci/lava-ci/junit.py         | 75 +++++++++++++++++++++++++++++++++
>  ci/lava-ci/lava-ci-run      | 83 +++++++++++++++++++++++++++++++++++++
>  ci/lava-ci/render-device.py | 45 ++++++++++++++++++++
>  6 files changed, 259 insertions(+), 18 deletions(-)
>  delete mode 100644 ci/Dockerfile.lavacli
>  create mode 100644 ci/lava-ci/Dockerfile
>  create mode 100755 ci/lava-ci/junit.py
>  create mode 100755 ci/lava-ci/lava-ci-run
>  create mode 100755 ci/lava-ci/render-device.py
> 
> diff --git a/.gitlab-ci.yml b/.gitlab-ci.yml
> index 51da0ed..bf60c78 100644
> --- a/.gitlab-ci.yml
> +++ b/.gitlab-ci.yml
> @@ -101,7 +101,13 @@ lavacli-container:
>    before_script:
>      - buildah login -u $CI_REGISTRY_USER --password $CI_REGISTRY_PASSWORD $CI_REGISTRY
>    script:
> -    - buildah build -f ci/Dockerfile.lavacli -t $CI_REGISTRY_IMAGE/lavacli .
> +    - buildah build -f ci/lava-ci/Dockerfile -t $CI_REGISTRY_IMAGE/lavacli:$CI_COMMIT_SHORT_SHA -t $CI_REGISTRY_IMAGE/lavacli ci/lava-ci
> +    - buildah push $CI_REGISTRY_IMAGE/lavacli:$CI_COMMIT_SHORT_SHA
>      - buildah push $CI_REGISTRY_IMAGE/lavacli
>    rules:
>      - if: '$CI_PIPELINE_SOURCE == "schedule" && $ONLY_RUN == $CI_JOB_NAME'
> +    - if: '$CI_PIPELINE_SOURCE == "web" && $ONLY_RUN == $CI_JOB_NAME'
> +    # keep the image in sync with the scripts used by the test jobs
> +    - if: '$CI_PIPELINE_SOURCE == "push" && $CI_COMMIT_BRANCH == $CI_DEFAULT_BRANCH && $ONLY_RUN == null'
> +      changes:
> +        - ci/lava-ci/**/*
> diff --git a/ci/Dockerfile.lavacli b/ci/Dockerfile.lavacli
> deleted file mode 100644
> index 58f3cc2..0000000
> --- a/ci/Dockerfile.lavacli
> +++ /dev/null
> @@ -1,17 +0,0 @@
> -#
> -# Xenomai Real-Time System
> -#
> -# Copyright (c) Siemens AG, 2024
> -#
> -# Authors:
> -#  Jan Kiszka <jan.kiszka@siemens.com>
> -#
> -# SPDX-License-Identifier: MIT
> -#
> -
> -FROM debian:stable
> -
> -ARG DEBIAN_FRONTEND=noninteractive
> -
> -RUN apt-get update && \
> -    apt-get install -y --no-install-recommends sudo gettext-base curl jq xmlstarlet lavacli
> diff --git a/ci/lava-ci/Dockerfile b/ci/lava-ci/Dockerfile
> new file mode 100644
> index 0000000..c321cc2
> --- /dev/null
> +++ b/ci/lava-ci/Dockerfile
> @@ -0,0 +1,49 @@
> +#
> +# Xenomai Real-Time System
> +#
> +# Copyright (c) Siemens AG, 2026
> +#
> +# Authors:
> +#  Quirin Gylstorff <quirin.gylstorff@siemens.com>
> +#
> +# SPDX-License-Identifier: MIT
> +#
> +
> +# LAVA CI container: lavacli (for submitting jobs to a LAVA server) plus a
> +# standalone LAVA dispatcher that runs qemu job definitions with `lava-run`
> +# directly on the CI runner - no LAVA server, no worker.
> +#
> +ARG LAVA_VERSION=2026.10
> +# commit of the tag LAVA_VERSION, checked at build time
> +ARG LAVA_COMMIT=9c1b4c2c679667cbf252ebb9658c6de4f27ccefa

Using both version and commit is logically redundant and even harder to
maintain. Maybe it is better then to rebuild the container, including
the original Dockerfile in our own.

But now this whole thing is pinned, and we don't get implicit updates
anymore via the monthly CI runs that are scheduled for this container.
Question is what we want here. If we pin, we need a renovation job
instead, not just a scheduled rebuild.

Jan

-- 
Siemens AG, Foundational Technologies
Linux Expert Center
