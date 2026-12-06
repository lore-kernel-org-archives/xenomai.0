Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.65.40
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796546370;
	b=DKQy+9UA0s07Gg43HrxEHzejIztohNKkpq1uNugDb1eISmmlSuBVRJlGAk4tFGtW4OKY
	 32c5LZBZ3gzSFIvxZjEESpHdpbYSfbaCdAetqH00of++6YV2c0PhA2hJ5slb5wAib3N7P
	 CsCCTbwbKWmu8FB2LlR5rJihgDVRL9gNVcij7GXrxdIlbs70vGTWttTksVJK8EgdZKLSB
	 rNGTp2qrrw8hgI1c8vfM47gDRIueFa2l//HLYdy2hoarFxpE6bC6WMTbCm+kjkADZK4Hi
	 peAMUvoH5NqL5M2omnuTE/sX7K75qPbUWWnsU6ZliJplm65ao4Gtmv4HDyaJhIjQhQQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796546370;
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
	bh=ZKl4DRTc7XKAunrJnAXKy0gAiCsetIK/+BesG0sozwU=;
	b=CpHXamdecJnTYLel4LhTZ7LmyRr2t3yMUQdLl+/1WC86bvCYnMxBzOOovNiua4tACBcY
	 f5zzfZ8PyPuE+Zn2BW43caPzuRE+P8lp7HkIDXevwwK5iAR+QEYRuAlCtCkeUTx4Khwqv
	 dbB8rNidS8qgN+Z6H68xwJGJzimsW9jEnhPFLeaOFyhrs3f2MnzAlwDdvxO2hp0Db9ATS
	 q1urv/jZpW9aQzF76YA1MYKj/yS+MxuwFcAH5z07CWC8C8QJA16Rzb6VlWayeNjAkPUz2
	 J1z4b3TJsfvSLAO3AeiW7Ol/8f4bzsiX8M099cAHbaEO8FWtOgX8Vm7zSOfLm9Czo/w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=siemens.com;
	spf=pass smtp.mailfrom=siemens.com;
	dkim=pass header.d=siemens.com header.i=@siemens.com header.a=rsa-sha256 header.s=selector2 header.b=ArtGNLdu;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.65.40
Received: from DU2PR03CU002.outbound.protection.outlook.com (mail-northeuropeazon11011040.outbound.protection.outlook.com [52.101.65.40])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2C335606A31F
	for <xenomai@lists.linux.dev>; Sun,  6 Dec 2026 08:39:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2C335606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=siemens.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=siemens.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=siemens.com header.i=@siemens.com header.a=rsa-sha256 header.s=selector2 header.b=ArtGNLdu
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Zx9HbIn5C8cmmFDG1hvpIk6IIzFcP9Nl2pgUd3/SH5EMJEDnP3uVvEyS8Lm2vWAbToevG89ujBADdl1Q8fjK1WcdIok+GQIZd8gRsrk981llcSKRQS9VYiLyYmd0ab+pW4ACzTt5+mQr8t7aXzK5ysOfBX7mAGAY7iq3eK5cqeucw1kD8FCnjYm0b3HmIBQgTwbTuFeBZFEDPJwcrZ/BIB7V3uttDhWrASaDZCyupAZa+LpRzXB9A/0tsiskJI0ESq0QAycRtTzeyYvu78DclrRuYmDc2GZSkaoteDWQbxrzugkbz6/Y8bMXtkgGJzGU2U4/byrONd50r72lwNq2dA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=ZKl4DRTc7XKAunrJnAXKy0gAiCsetIK/+BesG0sozwU=;
 b=FXmbsTyObTeEPYWTr/x54aNyQml3N18C9p/loXmt+DmyLKmIANGZSUrzUM/dr27TOqBmEhHSXfJ7CmhQ18CLfy617404QZJdPTklVfz/cPgDL10bIJxOgJwxruf3dtt5Eaz+hrUsZkjhoMUj1T50vpDRnJn3vip+FjYb2n8p0Yo9oc+NGWbNeBwYCWk/NSeNhRYJnUsyyFrlJ7XJV8KxWrraNsKFLgbGgkuT0k39zfnmGYGB1/OpOEykTe8gQZ8MOYf1sEWZhVnaedcKfSyZV9WlgcP3cf+greGA0+6iyyjBHDLuWG0jijtkXRbfM47K54/BpgzYbwn1Ln++2Zy6RQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=siemens.com; dmarc=pass action=none header.from=siemens.com;
 dkim=pass header.d=siemens.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=siemens.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=ZKl4DRTc7XKAunrJnAXKy0gAiCsetIK/+BesG0sozwU=;
 b=ArtGNLdu+YOHC2a/CSMrOxPKPeIK1D7jq8xhWxHK+Fi3EPMN4J7AbAWRpFQiwrC41AQ8lmcPPA5IKrqhfsjZhXoV8VeoDhNcmEJ0WlkOW17vXyYvkazSMixV1B514zfcfEDHe69fJv5kJifdXYt270d8C6mZrdCsgo+xqWJ7V99D6rKIKPHQSlvR9xS4wPvEUx2wD6W6s6oUfFwqRLI+IdcAZHKj6/V6kIngAgbdJc2cl/Xdqc4qlImLkF/eHMk8q8zowqhiBZGvUioRvI1dR3TR2o7jGiO8lyBuoMsVnidQDdHB3ZIvlL48dCG6WPhYcWB+0xaoGzxDhP+0/O09Kg==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=siemens.com;
Received: from AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM
 (2603:10a6:20b:785::10) by DU0PR10MB7025.EURPRD10.PROD.OUTLOOK.COM
 (2603:10a6:10:41c::19) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Sun, 6 Dec 2026
 08:39:27 +0000
Received: from AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM
 ([fe80::fbce:789a:27cf:d1e]) by AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM
 ([fe80::fbce:789a:27cf:d1e%5]) with mapi id 15.21.0709.005; Sun, 6 Dec 2026
 08:39:27 +0000
Message-ID: <f70ba08a-daf5-4a55-b383-e61de18fa884@siemens.com>
Date: Sun, 6 Dec 2026 09:39:26 +0100
User-Agent: Mozilla Thunderbird
Subject: Re: [xenomai-images][PATCH v3 2/3] scripts: add
 run-local-lava-tests.sh
To: Quirin Gylstorff <quirin.gylstorff@siemens.com>, xenomai@lists.linux.dev
References: <20261204123424.78279-1-quirin.gylstorff@siemens.com>
 <20261204123424.78279-3-quirin.gylstorff@siemens.com>
From: Jan Kiszka <jan.kiszka@siemens.com>
Content-Language: en-US
Autocrypt: addr=jan.kiszka@siemens.com; keydata=
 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
In-Reply-To: <20261204123424.78279-3-quirin.gylstorff@siemens.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: FR3P281CA0020.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:1c::21) To AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM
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
X-MS-TrafficTypeDiagnostic: AMCPR10MB992291:EE_|DU0PR10MB7025:EE_
X-MS-Office365-Filtering-Correlation-Id: d70cce59-5bbf-4021-c14b-08df5374705a
X-MS-Exchange-AtpMessageProperties: SA
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|1800799024|376014|23010399003|55112099003|10067099003|56012099006|261022113327099003|261022075727099003|261021121427099003|261022105027099003|261009223027099003|261102123227099003|261028144727099003|261026140227099003|261026121527099003|22082099003|18002099003|11063799006|4143699003|6133799003;
X-Microsoft-Antispam-Message-Info:
	Kk8rWMFP/7RBZxB+uEaniTaCzhSOM5Nyy4scbKlH149bctOLODVRUYvUExI8EmvCxdoRrUoKYqinAHfiJsw/hs1OFqeDgpjli3wnALaCZ/k5ZZuCKhWE9fq0fDGoKzqKqdrCbgSlJYUJPCbOxWhQjiyrq7NGLCzTGbRbX3CzrXoKjD4slq6I58tSeHmIhvswmsm3TFdJUVP0Hy15Tv1r/ZHOdPM9WnLDPRlcqO6Fnr18OB7hApacfu5O1gdNCh41NUW3sGFCz/TcNi7f/Pu7PQVUzpayPmteurwDpskBmhSiD6K9r1Lv2nUdyq7Vji6SfaI9yc93ZvIELmJifskN3cklqPQcl2H+EzNfI8D8vHH+AWbRhJI3BOQb781loocwHcDo4/OZrRZbqd0EgsaxofPlfTOXmDaDP7VzaHRD08qCGXN1yYzdnrcdf+ddX9an4p0to7N0xkaPOZE88Cj3uMl03V6RFKccXf2qrcc7JaULRfIpM9LfZ1v11T7gevhuylCL17bad6P4XEj9FcJ8NPneCKfYOub3RQV3+23wXgdfKtGpNbbTgZYhSVf2DVfpVCed+d0+Ly9+CPmv9p82B1r3OzhktS0ymLFxI7pZKNbhScDg64AGparPIzTO45XK5Y5NXsAMykEzQJiiIS3lt82GBKVcJ1v4kwIRs2nB7nw=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(366016)(1800799024)(376014)(23010399003)(55112099003)(10067099003)(56012099006)(261022113327099003)(261022075727099003)(261021121427099003)(261022105027099003)(261009223027099003)(261102123227099003)(261028144727099003)(261026140227099003)(261026121527099003)(22082099003)(18002099003)(11063799006)(4143699003)(6133799003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?WEx0bTlBcDNTd283bjJRczQ4TC94QVJ4T3NKbFZnM2hYdGl2ZHl4VExsSVJN?=
 =?utf-8?B?RXRZMHE4S2tobU8rOTlrTlI2aEVjZzBLWDJBSmNKT1ZZSFk1TzVpN1JtL0dM?=
 =?utf-8?B?ekVIb0xxM3FHK3J0Q1FXYWIyTGRwcGpmR2F3UlR2QmV2ZUZlQVVLZHF6L1dk?=
 =?utf-8?B?N3piS2tYWm8wbkJYL2NhTkhWb3NzVGZVN1IvYzVVbzVtZGRsckVkSC9hYnJr?=
 =?utf-8?B?RDRFUy9VeHF1WW50RFUwUHBMRi9Ua0FXVjdHUC90UEFoSTNTVkh6RFhBdzVu?=
 =?utf-8?B?NlRPN3YyRW9lazhJclpONzh4aXAvaENyaWQvdUFQcDZ1cTdBdUJkK1BtY2tF?=
 =?utf-8?B?MFlUZ3RXM0NGT2hFL2pBMmVvMjhRNTNFQVlhUGo2REdlb2hxUDIwSUZ4VkFN?=
 =?utf-8?B?ckxxRUk1Z3hKYzRXMUl2UDN5UzNPY0g0anhNN09sMGlnSzNBcGFKYWlISGpa?=
 =?utf-8?B?MHI3L3VxdndoRmovdUlWM3NIZTRDSmpHZEJIZ01tNi9jRzVXREl3VnZ1eHRZ?=
 =?utf-8?B?Tlk3aXJWMGJTU1FhTWZGTHU0Y2VxQnpjNVllai90R1NPUE9pRy9lS0VmeUdX?=
 =?utf-8?B?SVBycGIrR2xUN2ZaLzFCQXNhcDlaVWIyUHVRZHpNcVprelRoTGFxSkxmQmxa?=
 =?utf-8?B?Um5QUTRucjBKWmpEc1ZScmpydVU5Wlpwd3o2WWRseXNiV1lBR3FudUROWGNx?=
 =?utf-8?B?aGRCSzFGWVJOeVZNb05EUStDOU9VQkRsckRnZkFtSXpmR1k0SkZ0L0lpV0JY?=
 =?utf-8?B?OHJ0eGFQWnJYMnVQSVpJcWtpUG83d0Q0WjViRWlTaFRTaUpieTFwTUJyMy9G?=
 =?utf-8?B?N3NncUp1UEM2blZVbzJqTE9yWlljSjR3VTcyUzVSUFk3bWhhRVRyMWhkRC9n?=
 =?utf-8?B?SklUY255ZDBaKzRIMFNXT2JIbmpiMFJCVkNEMUxrUXo2VjR1bk0vZ1c1V2V2?=
 =?utf-8?B?ei9NaHZ0bXo3UzRXSWRNWHRtMXpISDlRaFhTWVUreUNHVmtlRWN2U3ZRYStM?=
 =?utf-8?B?YjJYTjRTS015R0RoMHlqU1BPTzdiRlcrVG9WSUQ1MXMxNDFGd2NnWDJMendm?=
 =?utf-8?B?OVFvWGpFQUdFNklqSWMyNnQzS3M2L1dGMURDUEo1REZES1o2eG9QR3BkNk9n?=
 =?utf-8?B?MitsS2RwZmNDWXJqSXR0Y3dQakFVTGRacTVsaFlNWk1DL0hHQWNGMUtJbWdl?=
 =?utf-8?B?S20xN29wQnBaR1J3aXkzcm9jbFNRdmQwbUJXdW5IY1pXdG9IM0lCd0l1dm9i?=
 =?utf-8?B?R2tkcE9nUDFrbXFPdXhUUlRzcW5LVk1GY1g2WkVUMEp3ZkllVnAxVmhSc3ZZ?=
 =?utf-8?B?d093UUhndy9JUG5pd0RBOWMrcUgzdzFrUW1JcHRhZHhVSGRvNmFPRzkwOVMr?=
 =?utf-8?B?blk0NzV1ZEFmRmpqSGlYcE5IdlFFU2ZwRmh3U081Vndyc1Y3MlAzckhoR3N5?=
 =?utf-8?B?aWxzT29vT0t0KzN4VkpaL0l4UkJsZStxem92RWJjUGkyZTNuWW4wUFQ2UHdj?=
 =?utf-8?B?RlZqVXVGWWVaV3RmWjJDQklXeis1b3hVb1JWQm15Y3JXOUVYb21Oby82dEhW?=
 =?utf-8?B?U09NdEJFV0d1d2pBOTdROE5lbkltdk55bFpyY3FwUUlramhmYy9uSjgvNDY5?=
 =?utf-8?B?RzhkUlZQSmxYaWRZNmtUbnZoNzRFaTV6R3lIVVhMVEZ6OWZHSFZwdlo1UEJO?=
 =?utf-8?B?VEc2ZFF1aXh5M1VzYzVaYWQ2UnV5WXM1NVZ1QVpEYStSRUVYcEh0RVlOb0pM?=
 =?utf-8?B?R3A3cVI5VFN3VjZDNlh1RGdBcXYvbEpVN0RtcjhVQ044ekF3L0Q0cldoMDNS?=
 =?utf-8?B?c3R6UDZTNEFxV2pmOUdzWE54OUV4cFlMWHRmbzJFRWk3OTVMOG9PZFBLSHU3?=
 =?utf-8?B?VlFybExBN1p6L2VHOXNMa3NtQmRObjdQSXVnUExQRklYS2lNMmxhUjlmN1hT?=
 =?utf-8?B?YWhVd1dSSkZhZjlFb3BXSDhtTVp2c1dZSDRva28wNDJBeEpHNEE0dmExaUVl?=
 =?utf-8?B?N3N0c0tqU0txSTNteW01MlZjWTNrWmpTb0NiNElGNktQR0gzUTZ6SXBjUmE0?=
 =?utf-8?B?VmFVWlRIUjdmWVJxbE11RTN0MEx0MGhkZWlORUtxS1lNWDYxSmxOaFR4WDFI?=
 =?utf-8?B?RXB2ZWxHaDJLNnlRZWVOZVRXMUdTQ1JiUmRMdUdpcG1PRkpDZHRLVEtjVVQx?=
 =?utf-8?B?QzZtaUo5KzVDSTNFZ3h0aUtmSnloZHBzWDlUdVlqOXNDaEgvNEFacm9PYkRO?=
 =?utf-8?B?SWJ1RHB3S0c3T0IxeTB6RlRlNUp1R2ZQRmFSVjdLVkNxbTB1ZXpXSmhWT3pL?=
 =?utf-8?B?dTNReUVmNTRzTEVJT1BHRFZvZUZQQkVISVlvVjR4VmFPU3JqSHJ1dz09?=
X-OriginatorOrg: siemens.com
X-MS-Exchange-CrossTenant-Network-Message-Id: d70cce59-5bbf-4021-c14b-08df5374705a
X-MS-Exchange-CrossTenant-AuthSource: AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 06 Dec 2026 08:39:27.7174
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 38ae3bcd-9579-4fd4-adda-b42e1495d55a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: Zfb4+tMozbuBHKXnkJlg+4DQl/ODSxjltiASp0/UwdygqQ+++eSU2OEs+7sW733KBVYiGThtyKToqtPCHdkQ/g==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DU0PR10MB7025

On 04.12.26 13:34, Quirin Gylstorff wrote:
> The QEMU tests are to run on the CI runner instead of waiting for a
> LAVA worker. Add a script that runs a job definition from tests/jobs
> with lava-ci-run instead of submitting it to a LAVA server. The
> environment is the same as for run-lava-tests.sh. The job file is
> rendered with envsubst for the variables of the template only.
> 
> Boundary conditions: the script runs the job with lava-run on the
> machine it is started on, without LAVA server and worker. It is limited
> to QEMU jobs, as lava-ci-run only provides the QEMU device types and
> the emulators in the lavacli container. Jobs for boards, e.g. the
> Raspberry Pi, cannot be run with it, as the script cannot access the
> hardware. Running them without a LAVA server would require a local
> lava-worker with the board attached, which this script does not cover.
> 
> Signed-off-by: Quirin Gylstorff <quirin.gylstorff@siemens.com>
> ---
>  scripts/run-local-lava-tests.sh | 52 +++++++++++++++++++++++++++++++++

run-qemu-lava-tests.sh - same reason as in patch 1.

Jan

-- 
Siemens AG, Foundational Technologies
Linux Expert Center
