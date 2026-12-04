Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.69.6
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796373269;
	b=KBCMJ0mZQ18UGsVNEQBS9HIhBP+cuOmd9U0+aLqS/DcC1A/XVTG0mSJq05fPnVgwtCUY
	 nQA+eVPQToZ067RcGCik+kE1cXm/o7l4/iQO98UlDN1OpZdX9sGgMFQw73b4gxHksb1Mo
	 XaR/yL9Dw3RvJOaMPeH7TMKpBs0iyy1kBHXfY6trfSKJOeAuAjYXWkZWCNJESZa2udDLq
	 OB6NGBAdjEQQ9VKSmnd9qhqcHCofyAkW03W101/61DtN2SYDxE+SeuHiFYMc1t5EEaKKg
	 ywrzfpBVSeS+TgU/0Zjq1qegS8WfVLQE9uDluzlFYpJNn4KzAg0sQlIw5JhvuoI94Xw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796373269;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Message-ID:Date:
	 User-Agent:Subject:To:References:From:Content-Language:Autocrypt:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding:X-ClientProxiedBy:
	 MIME-Version:X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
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
	bh=LD8UOScSnq+4nuVxjzVBjQMM6EYdl0Vf2DAHQ5yJnDc=;
	b=0/BlxZuHbsZgmWzPKCBmPiKXgoEPg5QmqKqZwrmHrI9KsFp3qL+qoGttu8gyvxA7PN9v
	 CVrbVkIHcF1abLycFlUJ5MoFCXCIjlNSncPc1XG7flctYuMWLBxvTzWEqy8nHbr7TFJO5
	 Eam5S5P8xUTksAju3OR7ocjjehB28PWPykX5sEhzqGfq8DRGaPBYpp7xIMOiW/iVVrY8N
	 rRBJqDFS38XK602wPR4gpAuCKOGaMDFjBeDn4f32HmID8vtSMic3SLMWtI7ifZKR+Tac2
	 hdNQexktDbGd8W8uKjoemo9EzyEmF5bPMdvhEidfH4WkFHg/s8U8Gp1tBGDj/v9RmVQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=siemens.com;
	spf=pass smtp.mailfrom=siemens.com;
	dkim=pass header.d=siemens.com header.i=@siemens.com header.a=rsa-sha256 header.s=selector2 header.b=rFWgubMW;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.69.6
Received: from AM0PR83CU005.outbound.protection.outlook.com (mail-westeuropeazon11010006.outbound.protection.outlook.com [52.101.69.6])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 44E0B606A32C
	for <xenomai@lists.linux.dev>; Fri,  4 Dec 2026 08:34:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 44E0B606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=siemens.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=siemens.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=siemens.com header.i=@siemens.com header.a=rsa-sha256 header.s=selector2 header.b=rFWgubMW
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=mkneSAN6I+ma19mWvMUh5KceN0bCqxlkcabml2prHgY/NVIuj/l/cPMd4GAuJEy7uBUi1B9dOc+ouk3sYM21XXhADHcXuceUNqSYOiYSHnF6pd1kizvP32D4IazYwPmGQ8ouvlbE3jX+5yitt1uUn3iUL0oJjIlB+TJokUfisLgS/Z2ubONpe5gr3cS0fD1/MeCTre2uiVcylawCBz2sIH4Qxzryw0JctxL69iLfDSY5zfrI1+nN/K18OslAnbBBp/MAVGLsgpccgdWtpr3umFLOlDgzXe+RvsMHR8qQJllabn4kHqhw2z6TJdp+J6sOSh4vTrrHK4AGR1/jSAg5gw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=LD8UOScSnq+4nuVxjzVBjQMM6EYdl0Vf2DAHQ5yJnDc=;
 b=PXmdNZx5dpovGfAGvXdDaLGHy2CzO/53sJvjzejmrQYiloNtIAzOprZx6uBlu9rxR3H3/3jGYNQTUSrFuPY0rlxUqst+mQ5uCG4dVbgUHhQA0uwVIuVqaker7wTdIUlIvgn4UBGk921MVb8RvYETN2aoZAwhgNkW8s0xNnVV4sh8YLk3/BkMQLo6pNoW8ar9NGRM+AcRieq2O09TxHVdEBmFMzgEHuvT9galvX5TVhjktOURKo+Mpj2HcGiJ5iBBUwmccOGblC67DhfMUnGoB+ymYcftcqoujz9v4kNV9T3rKamVDpZF8z1CXNwrRs0RULxqZj9DQBojQRDs+ZwnBw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=siemens.com; dmarc=pass action=none header.from=siemens.com;
 dkim=pass header.d=siemens.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=siemens.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=LD8UOScSnq+4nuVxjzVBjQMM6EYdl0Vf2DAHQ5yJnDc=;
 b=rFWgubMW1iG9ZY/9qg5qiKKzAahrQiBBmXjcsrw5k3Mtl0NatmIJhliXZ1ebDUlG7yltHYN40ofdUWuKnWIpNaPQLwRTZd8AS2lUtmYwPeNvSbGEJLCfjvEyT2864IaZFg2ty4VNNlSVz2udnlNXWFnB5MkYjG2Lx17hRutMIyr86OhYC7tRjMFcIhyoyNtIsiR5DdXsZGj3sXkkHO5uJHICGwIhgANyQalRS68kGqp5mf0HJHI3ZsdM6K2zkpfogVYMxZ+LSTM4//Jtjc+O64qqjP0hb+l4ZNqSv1HOovmA/ad0Q1jlQJvZsPo0tSlI9UDiUHZ4vWWpUBd8Ip/XVQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=siemens.com;
Received: from AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM
 (2603:10a6:20b:785::10) by GVUPR10MB9774.EURPRD10.PROD.OUTLOOK.COM
 (2603:10a6:150:35a::7) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.7; Fri, 4 Dec 2026
 08:34:25 +0000
Received: from AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM
 ([fe80::fbce:789a:27cf:d1e]) by AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM
 ([fe80::fbce:789a:27cf:d1e%5]) with mapi id 15.21.0709.005; Fri, 4 Dec 2026
 08:34:25 +0000
Message-ID: <9371818d-df8a-48e8-97be-5b795846fad3@siemens.com>
Date: Fri, 4 Dec 2026 09:34:24 +0100
User-Agent: Mozilla Thunderbird
Subject: Re: [xenomai-images][RFC v2 1/3] ci: extend lavacli container to run
 LAVA QEMU jobs on the runner
To: Quirin Gylstorff <quirin.gylstorff@siemens.com>, xenomai@lists.linux.dev
References: <20261203122355.788811-1-quirin.gylstorff@siemens.com>
 <20261203122355.788811-2-quirin.gylstorff@siemens.com>
 <6728f4b8-8c31-4993-9e56-a298f0f57c14@siemens.com>
 <c4cafbcf-e43a-4649-af7b-00817e9c9f8d@siemens.com>
From: Jan Kiszka <jan.kiszka@siemens.com>
Content-Language: en-US
Autocrypt: addr=jan.kiszka@siemens.com; keydata=
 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
In-Reply-To: <c4cafbcf-e43a-4649-af7b-00817e9c9f8d@siemens.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: FR3P281CA0073.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:1f::17) To AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM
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
X-MS-TrafficTypeDiagnostic: AMCPR10MB992291:EE_|GVUPR10MB9774:EE_
X-MS-Office365-Filtering-Correlation-Id: 2f3a12f6-f082-46a9-a580-08df51e16717
X-MS-Exchange-AtpMessageProperties: SA
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|23010399003|1800799024|376014|55112099003|56012099006|10067099003|261021130227099003|261021135927099003|261021121427099003|261021123027099003|261021133027099003|261026121527099003|261022115727099003|261022105027099003|261026135527099003|261026130827099003|261026140227099003|261009223027099003|261022113327099003|261022075727099003|261028144727099003|261102123227099003|18002099003|22082099003|11063799006|4143699003|6133799003;
X-Microsoft-Antispam-Message-Info:
	Zqoc79XeU6YQXijTTOofqD2Wx6fvASwn0/dRtHGzlHFKmTJAXIeqUTQsAQCzi/a697ni0c+m5l8g1qxP5v1CB+HrBp8EyLxroK8xcIUmVY84/JBsUAz1Rsm7aTnyBWaR0z9u8HhjTq0wczSI0110CbOfGtm/SpQN1nH9rgaw+WoBqVLOCeLTGNL8mFQz2zjAZEhTx61NvK2uG0CZlKiWwhGi5vg6Jmf81K7GgnI/LrtIR18RGJexwCO9q2bgo7SQlGsqPD7/FUmdOzAuUAYic4rZffhh7iwiDG7bhlRICAzvdtddY5r0CEiujHQunxvBBIQlA5Ni61dmmPxw2Ys7aOePEIdgmnQb+l1O7eqJkj7Vno5rodu2T807paPIOn1IEMfjwft2waiXeMo+r34MhrXk13wqzBFrA7GVW/edflfgjKeRSR2cbkncAUw8u0VcFhdUWsc6huzmgjhWXDkMw5DNKTOW3ssTFSwuD7NqNm5I2t6oz9ZJU5sf26Q2voxA58+Wmn9nUMMuT9FGAiUhx+LnQdxBiQy1E49v8x6l9s1turZY9laWfkMjkEy3SmG6x43/Z2H96X+hHv2WK51oLCHeUiNBvkV6eEWBNTZGFwTLgnbkydoyWBzald2i9KDY1LXDLZQiiJUDhkmF4B8gShodqNOCDgFrFZNsk/R9/n8=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(55112099003)(56012099006)(10067099003)(261021130227099003)(261021135927099003)(261021121427099003)(261021123027099003)(261021133027099003)(261026121527099003)(261022115727099003)(261022105027099003)(261026135527099003)(261026130827099003)(261026140227099003)(261009223027099003)(261022113327099003)(261022075727099003)(261028144727099003)(261102123227099003)(18002099003)(22082099003)(11063799006)(4143699003)(6133799003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?NlZYWi9Vem1JakNMNUc0Y080YWFaTFBDQytFVmVDTnFwaWRnZnpOSExsdmQw?=
 =?utf-8?B?YmEyWGVWYjNxcE5yTk56K0E5MHRxQXBqbk1ZcVF6Zm1yWmZxZ1hGd21VbEtO?=
 =?utf-8?B?dlFlTzN5VmxGZTZiTk9CK2NGWVgzZlpYK2NNUFd3a2ZrK2lDeEJib29YRlJx?=
 =?utf-8?B?Nm5ldHhtSGkwMDk5MFZ1bTVmWXozOTcrUFBvVmZveEZGcTNYWDBUaitudjBR?=
 =?utf-8?B?bXFjSm9ka2E3c2lhbDN0cVFZRk5kL1pMU1J1MldLRU5GdUg0RGg3dTZIckNF?=
 =?utf-8?B?OVA2bFdoeWU2TWhTY0sxeHNTelY4L1I4aGJhZlo5SUpxb3NpeGE5ZUdGakZn?=
 =?utf-8?B?V3RlRkh0b0c1Umk1SHo5dGZTckdXSkhuZHdmdGd0K3hsUEY4RlZNY1lPcW1J?=
 =?utf-8?B?VkFmeTFCbGo3UnBDQXdiNUhBUDdXelR4TWdiTmFYOFgzVHhKNmduZm9lMzIr?=
 =?utf-8?B?bE51eHlualE4THI1L3hvNWNIcjcvQ3Z3RlVUUlZqTkhQaVVkSC9SUlhRd3V6?=
 =?utf-8?B?UUlMQXVnN215TVlvNVMwVEJnYlpmMkVhZWJQOU5Nd2V4ZnVWSUx6c2cwL2NM?=
 =?utf-8?B?WCtSMUxIak04M1hHNCtmcnN0ZnJQRnpCWCsxRXl6Z0MyOXFtbkV3U2p1R2pR?=
 =?utf-8?B?eWUzRmZ6bTRaMnpKT0pBekpuL1BhR1lFLzM3d3FJVWllRzNON1UyVXFMY05C?=
 =?utf-8?B?b252OFJoYldvYjltNmRIMmFGSFJ5TU1XazE0ZWEwb3FrYjk5QkVwc0tMVFYv?=
 =?utf-8?B?ZWU5K2tBNGZ3T2JqNmR6cXpvamxFT2NiRGhTTUhtTUcvOGN3WXZFdFNwQmZI?=
 =?utf-8?B?dlZOaTVGQVE2NHllMDFPTmNLOTdlSWhVS1ZjT3RESFpSZmpvUE04OHN5b1BX?=
 =?utf-8?B?R3FZNDJzY3Y2Nkc3ODdFVXl6QStOdjNEVEE1bUd6c0YvSDZtT1VGU0ZRZXJR?=
 =?utf-8?B?bkp1Q1VwNWNnTGdNdXpUTk4rTFJMNUtwYUJpdkJndi9RRFEzdE1BUWhlOUVy?=
 =?utf-8?B?ZXJLOFRzQk82OUFJN1N6VnJVRjBxcS9vWjFWOEV0dEpXd2lVbGRqM2ZWNUE0?=
 =?utf-8?B?R001RllITTdlNXVleUk3WmgwalJGWVEvaVF6MlZnc3pOcDE2aTRjRUxZWXhm?=
 =?utf-8?B?VmlYK0hPRTZMQy96dHMzbk0vRkFTWFo0dTRNVHpIblpLN3AzZ1lneWZPODg3?=
 =?utf-8?B?YUJ2QncybjhSck92TE5ENjBQVmcwUWg5UEVMQlhOeGtFODFHMXB5QllmRU5K?=
 =?utf-8?B?blNpZWY2SXJET2V1T3dlQjFVVzhOSWNSNENJZ1FuMGFNK2J3ckd1UHhPaTN5?=
 =?utf-8?B?VzZrSERvOStPQnYycFg5SXhzVEdmWFFvVDduaGFYT2VpVktJTmdMRXJ3SnVY?=
 =?utf-8?B?ay9KZVpON3NOc1QremdkbHVtL2pyNzdOa1RnS0dIbDNpdUQyZkJUVDNEOUNC?=
 =?utf-8?B?UjFSVDZIL0o0WjNRSFZ1VldHVUFsRkszTWFuY1dPb0p5ZENEcVVTeU9hSUFG?=
 =?utf-8?B?SE1lMjFFc3QrQ1d0MWM0OHQ1TktTVlZXM3JmRERVUWYzWkcrTHpIQVBHYTYz?=
 =?utf-8?B?WGpNaC9DdjRyMVRWWExEcEJmb1JvNVF0L1VHYXhTeEhDOWpNc2tRU1NsWDNB?=
 =?utf-8?B?SWZMZWdKaXU4ckhZVy95cU1YNjQ3RGVlUmFFZWZnZDFjMWgyYW5rMGhmdFp3?=
 =?utf-8?B?OHc0TGJnM0NUcml4Sy9FWXExb1BmY2hTQmI1RUZUa3RBb1VRK3NHcFFNL3BR?=
 =?utf-8?B?bEdIWTZZK1ptZGhCdUY5SlA5ZTJRZGt4czNxY3Fhb3o4emZrMVJiRjNHWU9n?=
 =?utf-8?B?VUgycXdWdWZLNEswa1hLMEh3TXZsRTdQNTRKYzhoeTN1S0c2L0tVR2s1ODd5?=
 =?utf-8?B?NSswWDdsaUlCck5IUHpWV1I4dnJiWmZOZXZpa3l2TkFPTXQ0RnVVamRoSmFD?=
 =?utf-8?B?NHJvR0w3TEUzNWtJOGpkWllNM3BWUW1zdXBOMjRxOFA3S2J2dXhCWGFBbVF2?=
 =?utf-8?B?Zi85cDJETjhHUTVlSG5QSkJRYitwQkc2LzF4ZDNSN25DSVZUWVpDMEtmNWow?=
 =?utf-8?B?SlVtTUNUcU1CVDhRQmN0SnowbzlhMVZVbXozcm9nVGtmYjhrdW1HYlk5YlFr?=
 =?utf-8?B?QlJnUVFxMTBEZHZ3Z1lsRkdiWHVKckduWkRBWjVsSDJGTE0xRjhKM1hlUWFM?=
 =?utf-8?B?aVpjb3lZeGxvejZPdXU1YnZTZnMrUS9rbWFkYjBqbWlxTklsVHZXdHVuNEds?=
 =?utf-8?B?Zy9PVWJlTDRXNmZ1K3N0L0RlZ0R5ejNsZG10QVNhcHd5YW1keHBteFZ0dmtM?=
 =?utf-8?B?SldLU2hDaG1yQm55cUt3TWl6V2NvYjN3VFF2eEYzaVdORFVuSjVFdz09?=
X-OriginatorOrg: siemens.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 2f3a12f6-f082-46a9-a580-08df51e16717
X-MS-Exchange-CrossTenant-AuthSource: AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 04 Dec 2026 08:34:25.0033
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 38ae3bcd-9579-4fd4-adda-b42e1495d55a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: NWtBm2b/i4ZllHBPEWGm8occniXRMw+tBaTleS2M/bziLrZmyx+kdCGDiSfjYHCwIkn03k5WuIqwg0ZoLsRthw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: GVUPR10MB9774

On 04.12.26 08:48, Quirin Gylstorff wrote:
> 
> 
> On 12/4/26 8:12 AM, Jan Kiszka wrote:
>> On 03.12.26 13:23, Quirin Gylstorff wrote:
>>> In preparation to run the QEMU test directly in the pipeline to
>>> avoid the bottleneck of only two QEMU instances in the lava lab.
>>>
>>> Extend the existing lavacli container:
>>> It is now based on the lava-dispatcher image and keeps lavacli, sudo,
>>> curl, jq and
>>> xmlstarlet. In addition it contains lava-run (lava-dispatcher), the QEMU
>>> system emulators for amd64, arm, arm64 and riscv64, the LAVA QEMU device
>>> templates and a small wrapper, lava-ci-run.
>>>
>>> It runs a LAVA job definition without a LAVA server or worker, fails
>>> on any result other
>>> than pass or skip, on a failing lava-run and on a run without results,
>>> and writes a JUnit report.
>>>
>>> Signed-off-by: Quirin Gylstorff <quirin.gylstorff@siemens.com>
>>> ---
>>>   .gitlab-ci.yml              |  8 +++-
>>>   ci/Dockerfile.lavacli       | 17 --------
>>>   ci/lava-ci/Dockerfile       | 49 ++++++++++++++++++++++
>>>   ci/lava-ci/junit.py         | 75 +++++++++++++++++++++++++++++++++
>>>   ci/lava-ci/lava-ci-run      | 83 +++++++++++++++++++++++++++++++++++++
>>>   ci/lava-ci/render-device.py | 45 ++++++++++++++++++++
>>>   6 files changed, 259 insertions(+), 18 deletions(-)
>>>   delete mode 100644 ci/Dockerfile.lavacli
>>>   create mode 100644 ci/lava-ci/Dockerfile
>>>   create mode 100755 ci/lava-ci/junit.py
>>>   create mode 100755 ci/lava-ci/lava-ci-run
>>>   create mode 100755 ci/lava-ci/render-device.py
>>>
>>> diff --git a/.gitlab-ci.yml b/.gitlab-ci.yml
>>> index 51da0ed..bf60c78 100644
>>> --- a/.gitlab-ci.yml
>>> +++ b/.gitlab-ci.yml
>>> @@ -101,7 +101,13 @@ lavacli-container:
>>>     before_script:
>>>       - buildah login -u $CI_REGISTRY_USER --password
>>> $CI_REGISTRY_PASSWORD $CI_REGISTRY
>>>     script:
>>> -    - buildah build -f ci/Dockerfile.lavacli -t $CI_REGISTRY_IMAGE/
>>> lavacli .
>>> +    - buildah build -f ci/lava-ci/Dockerfile -t $CI_REGISTRY_IMAGE/
>>> lavacli:$CI_COMMIT_SHORT_SHA -t $CI_REGISTRY_IMAGE/lavacli ci/lava-ci
>>> +    - buildah push $CI_REGISTRY_IMAGE/lavacli:$CI_COMMIT_SHORT_SHA
>>>       - buildah push $CI_REGISTRY_IMAGE/lavacli
>>>     rules:
>>>       - if: '$CI_PIPELINE_SOURCE == "schedule" && $ONLY_RUN ==
>>> $CI_JOB_NAME'
>>> +    - if: '$CI_PIPELINE_SOURCE == "web" && $ONLY_RUN == $CI_JOB_NAME'
>>> +    # keep the image in sync with the scripts used by the test jobs
>>> +    - if: '$CI_PIPELINE_SOURCE == "push" && $CI_COMMIT_BRANCH ==
>>> $CI_DEFAULT_BRANCH && $ONLY_RUN == null'
>>> +      changes:
>>> +        - ci/lava-ci/**/*
>>> diff --git a/ci/Dockerfile.lavacli b/ci/Dockerfile.lavacli
>>> deleted file mode 100644
>>> index 58f3cc2..0000000
>>> --- a/ci/Dockerfile.lavacli
>>> +++ /dev/null
>>> @@ -1,17 +0,0 @@
>>> -#
>>> -# Xenomai Real-Time System
>>> -#
>>> -# Copyright (c) Siemens AG, 2024
>>> -#
>>> -# Authors:
>>> -#  Jan Kiszka <jan.kiszka@siemens.com>
>>> -#
>>> -# SPDX-License-Identifier: MIT
>>> -#
>>> -
>>> -FROM debian:stable
>>> -
>>> -ARG DEBIAN_FRONTEND=noninteractive
>>> -
>>> -RUN apt-get update && \
>>> -    apt-get install -y --no-install-recommends sudo gettext-base
>>> curl jq xmlstarlet lavacli
>>> diff --git a/ci/lava-ci/Dockerfile b/ci/lava-ci/Dockerfile
>>> new file mode 100644
>>> index 0000000..c321cc2
>>> --- /dev/null
>>> +++ b/ci/lava-ci/Dockerfile
>>> @@ -0,0 +1,49 @@
>>> +#
>>> +# Xenomai Real-Time System
>>> +#
>>> +# Copyright (c) Siemens AG, 2026
>>> +#
>>> +# Authors:
>>> +#  Quirin Gylstorff <quirin.gylstorff@siemens.com>
>>> +#
>>> +# SPDX-License-Identifier: MIT
>>> +#
>>> +
>>> +# LAVA CI container: lavacli (for submitting jobs to a LAVA server)
>>> plus a
>>> +# standalone LAVA dispatcher that runs qemu job definitions with
>>> `lava-run`
>>> +# directly on the CI runner - no LAVA server, no worker.
>>> +#
>>> +ARG LAVA_VERSION=2026.10
>>> +# commit of the tag LAVA_VERSION, checked at build time
>>> +ARG LAVA_COMMIT=9c1b4c2c679667cbf252ebb9658c6de4f27ccefa
>>
>> Using both version and commit is logically redundant and even harder to
>> maintain. Maybe it is better then to rebuild the container, including
>> the original Dockerfile in our own.
>>
>> But now this whole thing is pinned, and we don't get implicit updates
>> anymore via the monthly CI runs that are scheduled for this container.
>> Question is what we want here. If we pin, we need a renovation job
>> instead, not just a scheduled rebuild.
>>
> Mhm, i can use latest + master branch. The commit is only for the
> device-template which we can use free floating.
> 

I would rather suggest to use releases for the repo but better rebuild
the image ourselves, rather than relying on the pinned Debian version of
LAVA.

> The only thing i cannot change is the bpo selection of qemu.
> 

That is regularly updated along with bpo updates.

Jan

-- 
Siemens AG, Foundational Technologies
Linux Expert Center
