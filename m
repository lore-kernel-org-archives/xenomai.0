Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.72.24
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796281658;
	b=LHSdVDo/c8hk+AJazdNLFJbRvGnzIsnqVe2YHwuqd7gNzq1cemMW+PyDvsRsE8sIhufi
	 b6C/S99FMex+GrQ/oa3AKMUOJg184fuZOYjlVzPRAw4G8MU54W0Al0qIdj819DJHa7fIa
	 eQoHy+X42PlMQ3G6S1G1kmnFxxN2YOAjudvKSKmg8FRouLJClzRcHD1FETCuP9Lc6Uqjx
	 nD6ZZ1PbNVbtfneMr0DArk9UurGjypXYBcwwm1iq8/SBHhvfPGLAJ8WV5LxweUSlqypZx
	 U4jlnoS3Q8WrzqHjxC/HIvPauT8WuV7m0gCyfL2mLQaQiuo5swAPH5xBpA4DBWZpglg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796281658;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Message-ID:Date:
	 User-Agent:Subject:To:References:Content-Language:From:Autocrypt:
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
	bh=pTrbRFxj2Ylwtvt3wMt/XFqMpxFA3ZELACVoGcTKRAc=;
	b=DT6wQpB1+11SjKm+WGd9X/f7Otg6rQ5kfX4acM4tfBwf0UPUbyfCtRm98UZwiE4a0ft6
	 6YUaG9GhByHr22359u2V5aFSzKLkcjo+ffwk3ny8Narst7vJpcpa5MzNJY5jBfdDVJK13
	 rTSC0tR0cG7BXtzksi7isNgBmjot+ZDtwk4vYmO6pXhWf3ItgXE40qVYEWR8OjMYw1Or/
	 YJuoad9Nu7Hj7/AeuOO01rstRoTWwG9Xsat76Ub9mHJWxZ+0ajplWgipd8biGEVrGm5po
	 TdfTEyF0w8sv4sNykJsv57bTvul2NX+hiRzwlLJiHmD0+ZYo0HQ2EEaPbafwdDzRpoQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=siemens.com;
	spf=pass smtp.mailfrom=siemens.com;
	dkim=pass header.d=siemens.com header.i=@siemens.com header.a=rsa-sha256 header.s=selector2 header.b=xDQonSwt;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.72.24
Received: from AM0PR02CU008.outbound.protection.outlook.com (mail-westeuropeazon11013024.outbound.protection.outlook.com [52.101.72.24])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BD3F7606A32C
	for <xenomai@lists.linux.dev>; Thu,  3 Dec 2026 07:07:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BD3F7606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=siemens.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=siemens.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=siemens.com header.i=@siemens.com header.a=rsa-sha256 header.s=selector2 header.b=xDQonSwt
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=JBF3Bp5d8ubXljXw5XdiYkTemHQSIJt6wbpUhRjlE8X4I8m6HHGeEI3MR5zXe73lzxa9oO+Dl2LIAT94BlIdyNcs5BufvCvmdLEE3AQNsQ5i76SOA42WBMpZyNVapl5RPb7BsU2jQgkjVOIzKDUuFIaqLcg0IFErQXv4TZXr+vO8awWXfsAFKOP8k6CluKnKuYx1oFeXI6ztEGxtPG+eJSnmn/Bl3ItY9BofTiGuoTvuruwaCvQKtG+/Bk0woEgKKSiZhXnK9PA0iGqkYP0oDwEmczjtaeJZWxbhJlvtYZ5orSyqHfbUAogLQxg4Fz8Q15gtz2m2vIGTJ+X0Rb/BFw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=pTrbRFxj2Ylwtvt3wMt/XFqMpxFA3ZELACVoGcTKRAc=;
 b=JoCPmNTWj3TB2Pdj40Xse7YEZde4pI5/4OVdRy7l+I/HmT2OwZeRWHOz5Tdylictfb3KEOQH2pgrZ/DSwM8FzMvlDMpH527hbniEvlEXtwWUKuddYCuv2RVrSMnTl6AVGGIY8LP4Mpb5ZQb+01uiIh3SUKrMa4BJI+qPJ0vFth3yXmUZh7Zlhnqjb3TFcsnSiZNHWJu2Wbtk7v50nspSPRG8b6ZEqPiJVfAB8psYcuCgqTAqhsmSmx6fLdYhNI+a4+e9HXXFCL8R07RVQzzYrlsLfT4U+Rx1AtVQdDTQ1uj7BAEhqII8h2qvy8nQ1tnzWrjawSgJnkPVwtgevg18Ig==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=siemens.com; dmarc=pass action=none header.from=siemens.com;
 dkim=pass header.d=siemens.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=siemens.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=pTrbRFxj2Ylwtvt3wMt/XFqMpxFA3ZELACVoGcTKRAc=;
 b=xDQonSwteUIK5ct9elEPEOuPv2H5/Nvtl8J0VjOLEZ6hsvmj1DAbC7yz5VDlUpr71KnNfW+lJkwQKhruGaI1tNP+ec/0VkOfRkzYtmzLQrzlTDzKncsdaoMAxoi1MfhWo3RUjRJ6UrHRWMa6gHO6ka30De4WaUq4uo0XagKOSC4bTP+dimYsWxOzUfEU30UyaTASda2Ubuy3e3RBKRBPsqmPrwPQ5hvdq6KHMnMIpZ0/Ed1PUDgysYszMiT2nSRRtwiOgwiTQcBxknmWPPhSpb1WHy2cG72UTHIWprCYMUBf1vjTIfHLjRFG+qO1Q23+ByTFyBcgErkFG6PXlua/bA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=siemens.com;
Received: from DB8PR10MB3178.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:10:113::12)
 by AM8PR10MB4033.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:20b:1ec::12) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.5; Thu, 3 Dec 2026
 07:07:34 +0000
Received: from DB8PR10MB3178.EURPRD10.PROD.OUTLOOK.COM
 ([fe80::ae26:d131:7cff:4001]) by DB8PR10MB3178.EURPRD10.PROD.OUTLOOK.COM
 ([fe80::ae26:d131:7cff:4001%3]) with mapi id 15.21.0688.009; Thu, 3 Dec 2026
 07:07:34 +0000
Message-ID: <7287d9d1-64b6-4435-8f9b-1ccd232fe457@siemens.com>
Date: Thu, 3 Dec 2026 08:07:32 +0100
User-Agent: Mozilla Thunderbird
Subject: Re: [xenomai-images][RFC 1/3] ci: add lava-ci container to run LAVA
 QEMU jobs on the runner
To: Jan Kiszka <jan.kiszka@siemens.com>, xenomai@lists.linux.dev
References: <20261202123559.582019-1-quirin.gylstorff@siemens.com>
 <20261202123559.582019-2-quirin.gylstorff@siemens.com>
 <2b910e74-f6c2-4207-8ac9-763b977e95b1@siemens.com>
Content-Language: en-US
From: Quirin Gylstorff <quirin.gylstorff@siemens.com>
Autocrypt: addr=quirin.gylstorff@siemens.com; keydata=
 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
 Z2NBPBZUysw=
In-Reply-To: <2b910e74-f6c2-4207-8ac9-763b977e95b1@siemens.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: FR4P281CA0291.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:e7::17) To DB8PR10MB3178.EURPRD10.PROD.OUTLOOK.COM
 (2603:10a6:10:113::12)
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
X-MS-TrafficTypeDiagnostic: DB8PR10MB3178:EE_|AM8PR10MB4033:EE_
X-MS-Office365-Filtering-Correlation-Id: 15fbfe67-7a93-49ec-5d76-08df510c1a96
X-MS-Exchange-AtpMessageProperties: SA
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|1800799024|366016|23010399003|11063799006|4143699003|22082099003|18002099003|55112099003|56012099006|10067099003|261022105027099003|261028144727099003|261026121527099003|261026140227099003;
X-Microsoft-Antispam-Message-Info:
	Cj0MtKDmoWBo2cYsTjZuzlBVCOhNcx3jF/eXPIvQTxMXxhZwys/K6M6Z34raXPGFuGjmoIkjwfP97i2/P7uxtar6AoxP2xc+O1/hDqRntqljfc/wRrWwGIbQmo7aDmcCTks6zKJrs3jzFz8JmruThfV2rV/y/hQE9LJmFvOEUSoB3WWFoRP8k7NrwBlZ0jR+mpSIbEN8ZsEsUOesToFbLF9Z815yDxwZpy18Jk4ur/TeoWHpY9k2uX4kciO6mMaXC+1st3sg9wnNVwA3JaEsj/OxwxAuymJDbCCnZ+ojwMWgISNdME0eE50tMfLRy0iyHuqDM5nG1kEUX5lM6M7G6m4XpbvR66/be+4gOnLhYN9flzhWS2Y2UTtxmtGLxD1TTsYQP4dee4oROCXLEYbtwJSQlL7O9AQOYOxrSPsG1xOheJOKBGQEt2qYZbjtWFPvNDT8M/PqkNIYwkK8Hn1T9lawNYBqbkiJHzGLZd4PDDGy5RC7IjnnjmXJQZXcLfq0iAiY6jRcgZ43kHvRDtbQYRsGVFypAiEuK1ABceN0omaqUD7eR+/nMkKv8WRY94Pba1oU1fJLEnKsD05dCq1NgYTrHL7vyLJMz+yoEDO7Rrbqmk7g2DuwmHnxO10OTkldUQc0Hc/oTdw4No4Ddo7tneuyGfP5AmvRHfzCAIHj8kM=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DB8PR10MB3178.EURPRD10.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(376014)(1800799024)(366016)(23010399003)(11063799006)(4143699003)(22082099003)(18002099003)(55112099003)(56012099006)(10067099003)(261022105027099003)(261028144727099003)(261026121527099003)(261026140227099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?ZFdrU2pvZHdaRm91OWx4b3hyQkRURnRkK2F1dTJlYkRwMmxvY3Z6U0JwK2xK?=
 =?utf-8?B?QzhyYS85eTI3TWN6K3pVTDdibTZQc2VYSFBtWVRCNTVGRldOaUlacitZT3k5?=
 =?utf-8?B?RG42dEF1TVp0Q1A3dXYrc2RpUnBvY09GbTZpM0xQa09jSE4wanRLcHJOcUpy?=
 =?utf-8?B?MFlvNWNtWEhpVWZTNXpGRWNPTDNBRVE1bWpVbkxSWFQrRHFmb1kwbHNYaUQv?=
 =?utf-8?B?dC96OU5GTGpiNmtuMG54NFJwNXZVZGNOYktOMzhOMm1TcjVhdDhHZHFjMGI1?=
 =?utf-8?B?VW1nSWlnbDJZTWc1V1R0eThJL2N4SUlVMWZWRTVHdjNrT281V1lheEtqNGpF?=
 =?utf-8?B?UC9hUXN2M0FyNzRxeVNubjJoQ0theTBJSTAvOG13S2FNenBVRkk0QW9PWGZF?=
 =?utf-8?B?RWNBdFpheW5vYXQ4K1JXKzBOWmZodFpnbW9GdDljTmx0eHJrRkovN1YycldG?=
 =?utf-8?B?cUZTODNTUVZ5ZXUxTmMwRVZFbGJWMm95LzNNalN2Rm0xc2VaaVFUVHRvMWpM?=
 =?utf-8?B?Rmdxc0JtRDNxR1kwOUpYU2dMNEdMSTlKS0pBaUs4U0RuVUh3QVNKYUNuUkhw?=
 =?utf-8?B?RUFrVXFBcFpiNTNuYzkzaHNXd0V2RjZCY1dTT0dqL1QwbFRuZm0vd2RmdXMx?=
 =?utf-8?B?NFBXTzhTM1JLQ2hTZUJOcVJicC9QcFNiVEFqVTEyT0RvRDlPTWZMY1ZKbk4z?=
 =?utf-8?B?UnhWcUhSZTRGOWdhVEMvT3MydVkwVXBBUlVUNmh0dUlNaUQvL3paaFFoV2xk?=
 =?utf-8?B?ZDg2QnNueFVKSXlFSjFwb20vcEVuZmJ5dTZuT0VDTU92TTVUSjAwLzhQQ1lN?=
 =?utf-8?B?MlV3WmpkL0pKaGR3MDRjVGxLR3Y0OEcrVm5XU3R3Q0lXRTBkbjZLUDRmUUdq?=
 =?utf-8?B?ZHJUTHhKTVpEamR4Qm84QzZSNXk3VHV2bTVhdW5mSDg3aERFczErcEYzM3hr?=
 =?utf-8?B?SHNTcTNWMDhxRTRtWlJxK1NXcXBTNUMwMWdCRGVYSVhzZnNSNHp6UlFzem9Y?=
 =?utf-8?B?L0FFOUZBTWtIZy9mUmpRY25sUmN6MXY2R3p3M3JCaGVISVY5OVNPa2xvS3Vn?=
 =?utf-8?B?MFovQ0tvM1lxeGg3bVdabHhXUG1iVkNhejVJa3plc1JJLzNMTFhZaFU3MXA1?=
 =?utf-8?B?SFYxREVzTStoRUZIV3IvVXJZVXhPVjM4MEh0am5PWm1ZQ0xTSXBIT2tQM3Vr?=
 =?utf-8?B?RnJYcXU5cFVDMmlRREFCaFdqbnV5eDhIUkt2NHBrd0U0Qmtxb1g4ekhaU0F1?=
 =?utf-8?B?TlBsazlMeGZOKzI1Y3JUb2RlL3lJbytMRmJOUm8xU3AwaE9RTHIreGI5V2dr?=
 =?utf-8?B?aGdSVXlyakJZcjF0ZE5weVo0MnRzdUpveUVoZG5CUjhiQmJqR0dnMDRKa1Vy?=
 =?utf-8?B?bmFmNkNmV2ZCNFl0U2tCOFFZM1MxdmJhRDI4NGVxUTBkSHVXclZYQXp0ajlK?=
 =?utf-8?B?VmJqM1hHZ3NNYk4reUhoa0JDWTY5dDR1NnN5QXBPL3dyanlrQ0gzU215Unk4?=
 =?utf-8?B?NjJHWHo3endnMkNZclZBeTFEWC9QRDVvSlBwc0NMRjI5cndpM0MxZEIrbFZH?=
 =?utf-8?B?dWNndzlYSWFNL0VaNFNCc2hZdXVsNlJVeENONys4ZUk2WGhJbkxaQWNTNlJt?=
 =?utf-8?B?bHNvT3kzaTdYb2w2YndNNXJPRnFUSXM4RFMyL3p6VTVCZXRjTWtpRW1kOWNH?=
 =?utf-8?B?dVpUR1hDZkpZcU96T2MxS2plRzZQeldERWxoNnZrc21wVjhIZS9RTEhBWDBp?=
 =?utf-8?B?MkJ0SUJ4RVFlbzg4RXJQR0hKa0RYdElFKy9kSUFSVVdCM2oxWTFvZDNNSXpF?=
 =?utf-8?B?S0NFWUFHajFDK01ydC8rVFFiZ2Z5bUhUL1N1WkYrVkVtcTRLdFhnNE5GdmVk?=
 =?utf-8?B?d0ZMZmVhSFNpUkVIcjZTRVVycmN6eWtmOFpMM2ZpWGVpSjZHWkxFM01UYUhL?=
 =?utf-8?B?bDlHQnpLNVp5dWh0VmM5Nnp1YWZrYkk5MEdzVXBLRVZ5UlhhS1BzaG0vemhV?=
 =?utf-8?B?OEZhVWdKLzNVZWxHcGt0cEdLZVlkVXE2a0pFUkZZVFhMOE95Zi9qTnAvcjF1?=
 =?utf-8?B?alhzRG9aWVM1TUFNMUlhZllTNDUzOTJoRnNmcXhFS21SMC9STDh0SkFMaWhH?=
 =?utf-8?B?Y0Evc3hlSEhOT0xPeXZCTHRodkZkTTlmL1RQOFVlMXpzbFFrNGJlbHZFR0VU?=
 =?utf-8?B?T3M0NDlPcGJqcU5yT1J6alMxRFF5Yi8raFRtU3RBSDF4VS9Eb2ZkMmpXTHpP?=
 =?utf-8?B?UzM5SlA4TFd2dldBT0lDYjdMNWtJM3pUTWswUEVLSzlBVkFGWmtJMVUzam50?=
 =?utf-8?B?Tkw4WTlrTkxudk1ycFJYRWpxQ29jMDlNTEkrQnRmc25wdDMzNllMZkliT2xj?=
 =?utf-8?Q?r27sL8zh3rEC44nU=3D?=
X-OriginatorOrg: siemens.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 15fbfe67-7a93-49ec-5d76-08df510c1a96
X-MS-Exchange-CrossTenant-AuthSource: DB8PR10MB3178.EURPRD10.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 03 Dec 2026 07:07:34.0550
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 38ae3bcd-9579-4fd4-adda-b42e1495d55a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: n51jmGTwH2mcYD2HEnzp53Qe4cI+0Lmw+1WbDmHhvoxSfrMQjY9YCgERy5m0RzsCIZMjONpwAaGPbXV2lysjn3FPQV7unHw8/F/tgvuyoGU=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AM8PR10MB4033



On 12/3/26 7:37 AM, Jan Kiszka wrote:
> On 02.12.26 13:35, Quirin Gylstorff wrote:
>> In preparation to run the QEMU test in directly in the pipeline to
>> avoid the bottleneck of only two QEMU instances in the lava lab.
>>
>> Add a container with lava-run (lava-dispatcher), the QEMU system
>> emulators for amd64, arm, arm64 and riscv64, the LAVA QEMU device
>> templates and a small wrapper, lava-ci-run. It runs a LAVA job
>> definition without a LAVA server or worker, fails on any result other
>> than pass or skip, on a failing lava-run and on a run without results,
>> and writes a JUnit report.
>>
> 
> Do we really need another container here, or can't we extend the
> existing lavacli-container to handle this case as well?
I cloud also extend the lavacli-container - for me it was this way 
clearer. In the rfc it avoided polluting the existing setup.

Quirin
> 
> Jan
> 

