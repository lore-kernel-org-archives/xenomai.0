Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.65.26
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796389198;
	b=KFpeXb4ZZ/TSQqR8h+TDyk9Gu1OHyC6wNMIShv8ashM9ipSF1/8sV/j97pVhkvFTv2hz
	 gtBCglOkGgvMhj6yeBM9ivW4qnkwr4626519Qfyg9Qas/dNFd4kQIRuOVJZc1HHNVPHxS
	 4QJgaaZ8u+qT3u3h9NNqqG41oyvnnmtePs7/fqeqesef9XRwjJXJoqnryqa9qbEQiOCqq
	 MZHi0xt2moiTtMCeI9tzrZmM4OUX2zSRu1s58ddCU/bArV4A8MTcOXTXgfC2H0z9E0/Lb
	 b28eCqRb5wSQUAqqqYYOIcv8Zc7e8i8CZNaAuFM+nM40oXSu6mvSsxRulWvdO4YTnQQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796389198;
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
	bh=xsVw0nT53kdLm30cPtExi/KLFlsc6rQtA+Ad8CUjw50=;
	b=5lqvdvr9FEiC09Yd6jq17f1cgpbZ9vsrU2Zb7It9ThUQnijAOMzJd6h6NZpNS+NGuBGd
	 AAC0ul2TNJ/IK1a7Eqb5O+KHpvheQZdmpyeJOqrenJvoi5RvlKybmp01ClzLL/y3dAJTy
	 vWrFFEdaveQ26iz9Z/tDc8nzipfumExnpf8K23udwJK5rYZkqAB8utGU3kzi22QlE+/fu
	 kJ7IYYaKSPL5b/M654huPtEfcYSdod8UGgsOnTMoVoNOoMRxYkE5DXFy4R1RbJoaJvTFu
	 O41WaYehMzypbl1WPTIMrQaN2ey6nWmNXxvRk4RsOkL/WzsDza6GNh3h+J+2DBiwKwA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=siemens.com;
	spf=pass smtp.mailfrom=siemens.com;
	dkim=pass header.d=siemens.com header.i=@siemens.com header.a=rsa-sha256 header.s=selector2 header.b=0Cmp5u91;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.65.26
Received: from DU2PR03CU002.outbound.protection.outlook.com (mail-northeuropeazon11011026.outbound.protection.outlook.com [52.101.65.26])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 47A39606A322
	for <xenomai@lists.linux.dev>; Fri,  4 Dec 2026 12:59:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 47A39606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=siemens.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=siemens.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=siemens.com header.i=@siemens.com header.a=rsa-sha256 header.s=selector2 header.b=0Cmp5u91
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=hfommofuE9r5cxTHzas3c6918MC890jxcY1cE6LWzgNYSnM6UuNvRUQtSPnKPs3zq7GKp5XSudct/Dx7T1d0eadplplyw23bjaU5Hd7k1yIKnEaFYsyFbnvIhMVC0uUoKRDYBSDVepk9e3YM8nO2t/bWwILEM3S+4lR2VGckpKthRb1Y0C7D083iGz6fGZ1P8Nwt4YvaNLa7uI1oj3iNR5MD5mSRtDwd/dToFjyR0GnE7jbYkgmeqL5alEfqUIh6Ti1QRM+K/5RElOZugO0pkb9hWagssYR5MY9wpTKRndWyjxBQnstMKR8m/eRmQc2+xzcMss8i6dpdEAAKl3HWiA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=xsVw0nT53kdLm30cPtExi/KLFlsc6rQtA+Ad8CUjw50=;
 b=AdwaALfsSSO8cCABbk4E42p9Y7gm3PzM1CHyFiP8FHNHHBs19Bi9jzM9Y5lJDCOSFPxU6maami6x7DjdQCI+QamBVvwRfvJfw59XJj52PXxuUBjuKS4/bd1gp2QLRquSdo56aMbndz8vhEEJSJILj+D/52ayCPp8HIsFFdSsnHWFhROoTs8Dm++N7YpiKNviLiCkSmSGlU9NVe0e6ZTtWoGmZI4YBd9H/06lZvVOrNk/WTDbJ8SbLE08PqDW05MikEkWUPtgrH45UoE2bfPWED4tQqBWQzPEKWSrxa9i9h6hMALiqUFjlvhV8CTTGU7VDiO9pp3EOeP/SDBYcLCJGQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=siemens.com; dmarc=pass action=none header.from=siemens.com;
 dkim=pass header.d=siemens.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=siemens.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=xsVw0nT53kdLm30cPtExi/KLFlsc6rQtA+Ad8CUjw50=;
 b=0Cmp5u91wGjChaY8QTv3MKTuEPi8Kp8qa2WyB9e4fohCW8G21AoSWfizN6Ft7E7ISEcHkwaCN6K8cpjNK9fIkMSiieGZM2M6hTv5sClE7gBfhmRtTvmnIC9sT+HaQw+Y2O/WTGitYLu0xtPzjuJQeKFU11y7LlI6TuYEzBshdQiHBZHu1jo+TbC4d8FESVWXWaWyWkKKcAjEHv7eluwLaq6wzggXEIyRV7rypDMox2Z9lCLcjIh7YYrF6v1AcveF/jqmuEeCaasxKW2zgVJ3S+9puuOVuOUnpaxEORcQBBK8ILBA56TocGt02OLakXBOoobhEUOaiqcqRT8urHVvVw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=siemens.com;
Received: from AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM
 (2603:10a6:20b:785::10) by GV2PR10MB6068.EURPRD10.PROD.OUTLOOK.COM with HTTP
 via P2P; Fri, 4 Dec 2026 12:59:51 +0000
Received: from AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM
 ([fe80::fbce:789a:27cf:d1e]) by AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM
 ([fe80::fbce:789a:27cf:d1e%5]) with mapi id 15.21.0709.005; Fri, 4 Dec 2026
 12:59:51 +0000
Message-ID: <d131906a-7be6-41db-87f3-88a796d6b07f@siemens.com>
Date: Fri, 4 Dec 2026 13:59:50 +0100
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH Dovetail v4 5/8] genirq: irq_pipeline: Decouple
 kernel/irq/pipeline.c from irqstate bit definitions
From: Jan Kiszka <jan.kiszka@siemens.com>
To: Florian Bezdeka <florian.bezdeka@siemens.com>, xenomai@lists.linux.dev
Cc: Philippe Gerum <rpm@xenomai.org>,
 Tobias Schaffner <tobias.schaffner@siemens.com>
References: <20260707-wip-flo-v7-1-arm-pipelining-fixes-v4-0-057b8af5a2ca@siemens.com>
 <20260707-wip-flo-v7-1-arm-pipelining-fixes-v4-5-057b8af5a2ca@siemens.com>
 <d1bb6941-ab71-43ba-ab35-de21e09b9293@siemens.com>
Content-Language: en-US
Autocrypt: addr=jan.kiszka@siemens.com; keydata=
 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
In-Reply-To: <d1bb6941-ab71-43ba-ab35-de21e09b9293@siemens.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: FR3P281CA0017.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:1d::20) To AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM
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
X-MS-TrafficTypeDiagnostic: AMCPR10MB992291:EE_|GV2PR10MB6068:EE_
X-MS-PublicTrafficType: Email
client-request-id: 0432b3df-8c16-468b-95d5-2c3675728a8d
request-id: 1e76e397-46d6-4371-be33-08df52067bda
X-MS-Office365-Filtering-Correlation-Id: 1e76e397-46d6-4371-be33-08df52067bda
X-MS-Exchange-AtpMessageProperties: SA
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|23010399003|366016|1800799024|55112099003|10067099003|56012099006|261021121427099003|261021123027099003|261009223027099003|261102123227099003|261026121527099003|261026140227099003|261022075727099003|261022105027099003|261028144727099003|18002099003|22082099003|11063799006|4143699003|6133799003|3023799007;
X-Microsoft-Antispam-Message-Info:
	KppJ8LFdgtJXeHHbI6ZYjHnW7aCi/QSoasDATJ1t6//qYceSSHUM3wFECfUQ3xNLkax56l+qsMKxZTsYpr1x2LT5JkBoBJbpzpP4rsmGZP126mbsMlNHimzQTy+ja3rdB6qTRqZ2hn1an9y6nMgwCihW2eAz5MIBl35n9ehJm2SVVCf6YfQ9fWhbpBVRpDjkSQifPW6SBd/Yz+g4cgVqaPUYaBti9+2EsCT3PV8Q6pluaMpdVzfn/ALkNSw5i9Rsx1RDK4TgXfLtCkGBmySwYhR/NoqGT7CE5ltMHN88sljoc15mhV1d+khGA3y94RcMTtqqF2EWzAnKKN8Czjx64CGRCbAC4/AbQDoiL4PSw6XX+pMHy5XaG99L8dnHFmBiuuRBCNKQLLUbwTS5pu1UzYz/B/mAn72U5PGViGHwYuvpkBRZXaohxAM3BlWVPeXNsruX/XgP4d5UWZBu4Z7dp5T+9IvWsaVTAJQea6ar8MtTcw+WfwPLa00aafhrracdLCKv/UQniJI8sMr36dIgeljMvzvs27CogPFTXucyFlPsXUlkOtsVGrqAPDjiUWi9yNZNDXOMde1jU3HUUBqK+OMtue/aMQdK8d+qh9HKJnOuRwo4kwjFBhf4T5l08yfz6DXLwLZ4fiOlgF7SEVm8LmMvozw+fgUr2W4ftuFzW4s=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(376014)(23010399003)(366016)(1800799024)(55112099003)(10067099003)(56012099006)(261021121427099003)(261021123027099003)(261009223027099003)(261102123227099003)(261026121527099003)(261026140227099003)(261022075727099003)(261022105027099003)(261028144727099003)(18002099003)(22082099003)(11063799006)(4143699003)(6133799003)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?UDBkTUtnQmtQcDN4NXZwbkdPM0tnVk5JdEorMmdUMS9CZFNwN1phSkt3YXg5?=
 =?utf-8?B?ZEphWUdUTFVQMHJtTmdtNklMQTdCTGhKSG9Ya3JaZ1l4c25EZ2lJNU1ZNXFZ?=
 =?utf-8?B?TWl4THdxS2dka1k1cG15eHZpMkRReDF5TFNEWmZNTFpiRmJUb1FXR3dOcHJF?=
 =?utf-8?B?UTl6S2NremVtL0NGcTFreFFtN0JxQ0tJd1pLOEpuTEthbGVCbWdNclo5UnY0?=
 =?utf-8?B?ZzNJaitKRmEwVFRYQVFRTk1Pa0x1bVVMUWdQeFd5K0FGaHoxS0FuYThmY0tP?=
 =?utf-8?B?MmV1OUtRN3c4Njlkd3JrRlJKSVJ5a25hcnhSNjkzV0dLVmVTU1hMZko4MUdB?=
 =?utf-8?B?SU9lT2pFUVpMMmdyU3FZZ3dweFYvajNTbVdPT2pxSVhxMi92K0FJZ3NvZGhh?=
 =?utf-8?B?STVCaUVXaEJhR3NCUW53V1lBNlN4OTZRUW9SSUdPLzh1emh2dHo1MGVOdkkv?=
 =?utf-8?B?a3hsZGlYODcyTHNieUZlZWNCUWpXMFlqU1owVW5Fc21jOEU5L1NkS3d6QjN3?=
 =?utf-8?B?b1dLOHRDcmtqczAxMGpIdXlmQWVNV252Vlg5ZXBVNE5Yb2Z3L3k3aFpvT2c1?=
 =?utf-8?B?S2ZWWEZDb0c0S1RMaHRrVW9vVVNiL0RsWkdkMXo3ZWpNZ2pEbjFJVVRWTGIw?=
 =?utf-8?B?bW9RcWhqSXJNNlp1YmowVXhGVEVrUnNnTXV5MHZNVXRYOGtFdzJmSFN2N1BC?=
 =?utf-8?B?OXFwYy9XblpxbUFiS1VaTXpKQ244YXR1MU5Dd1RsSlphOTh0ZmdkZER5K2x3?=
 =?utf-8?B?YWkxS0txWjJ4YjNrTVY0RVhQYVJDSzh4Q0dxdFVyZGcvUmhwbEo1NjNYYndW?=
 =?utf-8?B?Q2NHMG0yb1ZoUCtpbEt1T0x3WWFPM0lqRllNTVhHTm1LUU5pV0JtQUQvSTBx?=
 =?utf-8?B?eHpndUNUQmVXeUdOd2lxSkxpWlJGV0E2RDRTNEZRQ1FxZDdPSm9MSHBxZGJ4?=
 =?utf-8?B?dDYwZng2cGQ3YVBZbWV3dVpaMEpYS1pjam1zb01XV1MxYTdMd1JjbmhMSm9Y?=
 =?utf-8?B?NU1kUTh0REcxRXNjYzF2STV4azRPWDUwNUdJVkFkSTdMUnk5bTRDaDV2OWtW?=
 =?utf-8?B?SUwwTW5OdUxBZGZCTmtWb1lZSGRUd3NuS0ZlMTFkMm56am5KcnJLQjJqQTVY?=
 =?utf-8?B?TkgxeDlGMmd0WW01RHZ3YXlUT1g3RE1VZjZqa2dFTlhBL1hwQnNsM240ZzQ3?=
 =?utf-8?B?YklWQzlvSVlyUzIwQmtnem9PSXFlVUVLajFPR0tZeEVveGdBc0Mvb083RGpP?=
 =?utf-8?B?UEJXZ050SDNzcnBVSmhHTEpXaUo3QVM5YjQ1V2VpVGltOUFibWt5TkVod00z?=
 =?utf-8?B?Yko2dFBBRUtsQmJYMXMwMFpjTmU4bnMyZFlBWlVTNVZPUmNSVjNSV3lCZVJI?=
 =?utf-8?B?RzZvSEVmNm1zRHFjMldHMjhsOHk2ZFpBKzBEb1diK0pWMGFvREMyVjRIMll2?=
 =?utf-8?B?ck8wN3dtWmk3b2EzM3AvaHBtc0RPVTF1YWloTmFrMDl5eFBQclc2amdidFVG?=
 =?utf-8?B?Ukk4U3JmY3hTS2JiS01aVzllZFB4d29MUlY1SUlKQzhOazVRVWltRGFzNURl?=
 =?utf-8?B?YUJheXdYbUk1K3hFWUtYcFZHZHBPWmorVUVNVkd0YVM4Qlkxdm1OWSsyWm1j?=
 =?utf-8?B?eW5ld0lIdElxdnd5YkhQV2YwUS9UYkxOUmVCL1pUZTJaZGVnL0Y5QlhSakpP?=
 =?utf-8?B?Rlk4S3NsdlFFUUlSRHBGQjR3RHVKbGVLL0RndnNGV1dGSDNIQjVQdU1lTEll?=
 =?utf-8?B?UmRkMmRXaUF5SldYTTJQd0MycEJ3RmNJWE4wRTdCMGc3a0tqbWVlMVZYc1RV?=
 =?utf-8?B?eXhZc0JPeDNhT3kzT2NiZWhjZ0xialFrRm12U2h6YlJ3MHdvZkZtWGJudElo?=
 =?utf-8?B?YXoraGJDZkVmcnc1TGQvcmVORy9DdkZOSHM1aklaYzFENjdGY3VIdE9IRjVE?=
 =?utf-8?B?QkFTb0FHNFFJdkhWMGlpM0ZDUEx1elZxVDl3RnJqQitWVnRoa3QrUC9TMnRQ?=
 =?utf-8?B?SjY1MjVNWmZISlEzTk15ZkhCSWcyYkpwNklaR0ZGVnZTY0hWMlFVWk43eC83?=
 =?utf-8?B?VWJvcExFQnhtZlFrcWJGazh2OXNFb3BrQTlHUlhZWHZadVUwYXJWOWJmRmsx?=
 =?utf-8?B?Y29NRGY3MGRwMCtDcktTSkVBb1VjMkRuMTM0N1kyang2K2FhZzZkTHNjSkxW?=
 =?utf-8?B?TThaR2V0ekpickd1bGNlejhRSUN2VGRacTExT1hzaG1iV28yd3NLZFhwdUFR?=
 =?utf-8?B?Z1M2RVRnNTRVbDZqbGJnblMzT3pBT3RnVkRhbFFjajFnWVpPWDVaK3RYTlBw?=
 =?utf-8?B?Z1BaODQ0ekdHRXdoU1h4OW11Nm44bmROU044SW40azJwVisvT2tWdz09?=
X-OriginatorOrg: siemens.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 1e76e397-46d6-4371-be33-08df52067bda
X-MS-Exchange-CrossTenant-AuthSource: AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 04 Dec 2026 12:59:51.2085
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 38ae3bcd-9579-4fd4-adda-b42e1495d55a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: wXPax9wf/QcJ/Q0yntZnxE0W3Ny/hCeQRORa+s4xarJFp48KN6ssXcq6iF7rO81PQxc9NGP1r/4gvQlpSw888Q==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: GV2PR10MB6068

On 30.11.26 13:05, Jan Kiszka wrote:
> On 07.07.26 11:50, Florian Bezdeka wrote:
>> This only affects architectures where CONFIG_GENERIC_ENTRY is not set.
>>
>> Moving the stall bit definitions into the architecture specific
>> implementations allows re-use of those definition within the arch
>> specifics.
>>
>> Moving the defines to include/linux/irq_pipeline.h turned out to
>> trigger a lot of trouble as re-use will live in asm/ where including
>> a "general" header is quite hard.
>>
>> The platform independent implementation will now need the following
>> arch specific hooks, all operating on the platform specific
>> struct pt_regs:
>>   - arch_kentry_test_stalled()
>>   - arch_kentry_test_hardirq()
>>   - arch_kentry_clear_irq_state()
>>   - arch_kentry_set_stalled()
>>   - arch_kentry_set_hardirq()
>>
>> Signed-off-by: Florian Bezdeka <florian.bezdeka@siemens.com>
>> ---
>>  kernel/irq/pipeline.c | 20 ++++++--------------
>>  1 file changed, 6 insertions(+), 14 deletions(-)
>>
>> diff --git a/kernel/irq/pipeline.c b/kernel/irq/pipeline.c
>> index ced7003a8444125ff38d71bf867ce34cfa0235f1..de401973c623017347468e429e19b45d4b069524 100644
>> --- a/kernel/irq/pipeline.c
>> +++ b/kernel/irq/pipeline.c
>> @@ -1401,33 +1401,26 @@ void sync_current_irq_stage(void) /* hard irqs off */
>>   * in kernel context, indexed on the current register frame.
>>   */
>>  
>> -#define KENTRY_STALL_BIT      BIT(0) /* Tracks INBAND_STALL_BIT */
>> -#define KENTRY_LOCKDEP_BIT    BIT(1) /* Tracks hardirqs_enabled */
>> -
>>  asmlinkage __visible noinstr void kentry_enter_pipelined(struct pt_regs *regs)
>>  {
>> -	long irqstate = 0;
>> -
>>  	WARN_ON(irq_pipeline_debug() && !hard_irqs_disabled());
>>  
>>  	if (!running_inband())
>>  		return;
>>  
>> +	arch_kentry_clear_irq_state(regs);
>> +
> 
> My AI was scratching its head over this while reviewing
> arch/arm/mm/fault.c across all kernel branches:
> 
> "kentry_enter_pipelined() returns before writing irqstate when the trap
> is taken on the oob stage. mark_trap_entry() then demotes to in-band,
> and fault.c reads that never-written slot through
> arch_kentry_test_stalled()."
> 
> Valid point, think. Move arch_kentry_clear_irq_state before the
> running_inband?
> 

"Execution flow (page fault in an oob syscall)

1. Fault. An oob thread is in kernel mode with hard IRQs on, e.g. inside
   an oob syscall that copies from a user buffer. The page is not
   present (no mlockall(), untouched memory, or a copy-on-write page
   after fork()), so a data abort is taken in SVC mode.
2. Entry, slot skipped. __dabt_svc runs svc_entry (entry-armv.S:233),
   which calls kentry_enter_pipelined (:224). The thread is still oob,
   so the function returns early and irqstate stays stale.
3. Dispatch. dabt_helper calls do_DataAbort(). A "page translation
   fault" or "page permission fault" maps to do_page_fault()
   (fsr-2level.c:14, :22). A section translation fault goes through
   do_translation_fault() to do_page_fault() because the address is
   below TASK_SIZE.
4. Demotion. do_page_fault() calls dovetail_fault_entry() (fault.c:382),
   which calls mark_trap_entry() and from there the core's trap handler.
   The core must demote the thread to in-band; arch/arm/include/asm/
   dovetail.h states this contract, and debug builds BUG_ON if it is
   broken. Back in dovetail_fault_entry(), hard IRQs were off on
   exception entry, so it calls stall_inband() and then re-enables hard
   IRQs.
5. First read. if (!arch_kentry_test_stalled(regs)) local_irq_enable();
   (fault.c:385). Because user_mode(regs) is false, this reads irqstate
   & KENTRY_STALL_BIT from the never-written slot.
6. Second and third reads. On return, svc_exit (non-IRQ variant, entry-
   header.S:218) calls kentry_exit_pipelined(). The thread is now in-
   band, so the early return no longer applies. It tests the stall bit
   again (pipeline.c:1440); if that is set, it also loads lockdep's
   hard-IRQ state from KENTRY_LOCKDEP_BIT via
   arch_kentry_test_hardirq()."


Other trap paths: "do_kernel_address_page_fault() (kernel branch,
fault.c:350), do_alignment() and hw_breakpoint_pending() read the slot
the same way once the trap demotes the thread. A kernel-mode
undefined-instruction or prefetch abort taken oob and then demoted
reaches the same read in kentry_exit_pipelined() through svc_exit."

IRQ path: "I found no flow there. __irq_svc exits on the stage it
entered, and demotion happens synchronously in the trap handler, not
inside interrupt handling. kentry_exit_pipelined() therefore returns
early for those frames."

Then the LLM also suggests reordering of arch_kentry_clear_irq_state but
further notes:

"A more precise version also derives the stall bit from the saved CPSR,
matching what vanilla's interrupts_enabled(regs) uses:

arch_kentry_clear_irq_state(regs);

if (!running_inband()) {
	/* a trap may demote us in-band before this frame unwinds */
	if (!interrupts_enabled(regs))
		arch_kentry_set_stalled(regs);
	return;
}"

interrrupts_enabled() is ARM-only, the code above is generic. So,
regs_irqs_disabled would be better but needs an arm-32 version and
backporting. Key question here is if this special case (irqs stalled on
entry + oob) is actually relevant.

Jan

-- 
Siemens AG, Foundational Technologies
Linux Expert Center
