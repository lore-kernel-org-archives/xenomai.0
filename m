Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.65.37
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1795896821;
	b=aPG5z7n56NSCMj4ll8nVr6EHtygecjPOwdO6uUTqdvudpzdK60M2gI+nydxla5mL5080
	 1wPRQu++LVtBYVxip0knQ++RpsMge6cswtLxid4R203atPoIcMVNY7eMuxnsSzIVCjVZM
	 lMs3sxVztulE9Ka2a95hhCxvnEhb4upxWpO0PIyT1+RLYVYOsKpOrk2zQHTujzq0wq3nt
	 DCOh0stjOMLhq3NrMco3+blhBa0AnuQqSakLaGTJnM/r8ayXRFLzvJJDqUXECoSMOKuEd
	 Ysfg/cGuzqMVVOYiJvi7+u4JPYqfnc4iAHs1gqnxh4JcAO4HqGDNxw+psHGbRiBCs5Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795896821;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Message-ID:Date:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-ClientProxiedBy:MIME-Version:
	 X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
	 X-MS-Office365-Filtering-Correlation-Id:
	 X-MS-Exchange-AtpMessageProperties:X-MS-Exchange-SenderADCheck:
	 X-MS-Exchange-AntiSpam-Relay:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:
	 X-MS-Exchange-AntiSpam-MessageData-1:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=yQZxDB8IqzUTqwNMwYE9JYy4nMoE1SjyHm33uZnEzbc=;
	b=pj5RntVbD2gp+nMxDdT1KfOylH3QtR1sks3380eB1g8pWtL1A+eY3KYb75vr5ZFEmjqa
	 7AG/n+WWQvI6hDWQbEkYOqdrjoB8tR7xpcAuvLWhH8aYLg4MQ3+i46CPZ0nxIhWRfEWNP
	 Bhenq4t7uXtmi/akz1TBYcZotyf0+Sx/eufn6weQci3X+GRiotUISyOdJ3Oe9I3wykkDF
	 /+N/mylLSBejd42RzMeDuY68vSHoiqpEoZUIW1DhWrBidmwaddBf9nvnNGIZWkPQ3rGvy
	 unefErCjFhKLskAlmCTYeTWYDaU0ZxjA9bPzUo8aj1/vsKVQti4Sj82g84QRMFDcq3g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=siemens.com;
	spf=pass smtp.mailfrom=siemens.com;
	dkim=pass header.d=siemens.com header.i=@siemens.com header.a=rsa-sha256 header.s=selector2 header.b=TUX9NBFk;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.65.37
Received: from DU2PR03CU002.outbound.protection.outlook.com (mail-northeuropeazon11011037.outbound.protection.outlook.com [52.101.65.37])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 49184606A31C
	for <xenomai@lists.linux.dev>; Sat, 28 Nov 2026 20:13:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 49184606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=siemens.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=siemens.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=siemens.com header.i=@siemens.com header.a=rsa-sha256 header.s=selector2 header.b=TUX9NBFk
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=HVi3nHThA1WvH2JYro/2qNY+Xv4ET3NLJjjOps+2rAvKbBBLMux4qfWokhPmo/V3IjbPH5ucVwz+TN5wffw1Gj2CIGjSFWEm9EC0/CxZjMCR7u5pt9+dkQoFXRjH2C+3Rt8W90SmfUgNY94/kuGB+uM83Osa1oV1mm/20Ax3UGnBmgOuQXnNG1jZytXye8DABapC5sICjtVAlYGC5M0VymI5KobfNiMupj520luyf8IFCHl6YUnrYj1c4kMqhhO5/xdtVC3Wd7+V2F80Es8gZWDml8sEwrXNKkiL7bNKUP2Al8S38KNQBO+TEwEn7JQfNaUPYnaDNB9zO0XcXGhUFw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=yQZxDB8IqzUTqwNMwYE9JYy4nMoE1SjyHm33uZnEzbc=;
 b=Ma/c08uNDxVPnyj4CGlLM7AoymFxtrlwtKslgXF92yDsqbJNvE2UCIGH3pjexAlijierOVjyd5yWJ9WFLa02lQvSEKmKgtd5zOGKWgg06D7QbuSc0vjewZQNyL/vj50e/r8kfMPTh1iCZJQJAnnYCLQJrhHWTUMJGpIRLzlnkOmYDnZUCpZWyjPSQCRUumozuGstxXWBttPLQli1Oa1X3tPCZBAUndDeIHkZp7+15dUZ9sw8P3gwadTMHQwmuuNsxY4B14XAIMVZ5/2aZvcsQzuRn+cqr8zvYMXKrqTNNAfKG8Ijdq0eJp8YHX7U3eI2Ge0i9bVXK8j3XottH5N8Nw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=siemens.com; dmarc=pass action=none header.from=siemens.com;
 dkim=pass header.d=siemens.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=siemens.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=yQZxDB8IqzUTqwNMwYE9JYy4nMoE1SjyHm33uZnEzbc=;
 b=TUX9NBFkXEGDzKRPeJyO7mWBWLaRvx1Kie1PwFAOttpCzaW3xFSseFjLdYGLHIpLHMVrBVyi320RtJ5NjAcbiCS+vdeeFfEEmo1AC79cKrbQWIZv69Lidvi6FSKH3kWFxbWiekh33ozXsO/XgCpuI9VrnFlzgvOux8CFErzwl5EZ5zmza+jBUFjXa97AsnHMnzbThVBQyVzsZhk1oOkivCyI7Fr+FHbMyx4KTB0Bd/NJ3GEO41fGSOuVNbxY2Z6z5TGhTv+APJhP4+pkBbCFaQHVi+Uwfd88cQLz792xH+zmKFVmv1dwRijJ/LlekVkzra5CIViA5YzoTagywI1zMg==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=siemens.com;
Received: from AM9PR10MB4992.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:20b:3dd::5)
 by PAXSPRMB0021.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:102:285::5) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.4; Sat, 28 Nov
 2026 20:13:34 +0000
Received: from AM9PR10MB4992.EURPRD10.PROD.OUTLOOK.COM
 ([fe80::5f49:b0e9:d295:22d8]) by AM9PR10MB4992.EURPRD10.PROD.OUTLOOK.COM
 ([fe80::5f49:b0e9:d295:22d8%6]) with mapi id 15.21.0688.006; Sat, 28 Nov 2026
 20:13:34 +0000
Message-ID: <6f346468-d3c1-4137-9b12-bf4f5e547b59@siemens.com>
Date: Sat, 28 Nov 2026 21:14:00 +0100
User-Agent: Mozilla Thunderbird
Subject: Re: RISC-V CI regressions
To: Jan Kiszka <jan.kiszka@siemens.com>
Cc: Xenomai <xenomai@lists.linux.dev>
References: <d6bfdfdd-01b1-41cb-acf8-d0d641e94c7c@siemens.com>
Content-Language: en-US
From: Tobias Schaffner <tobias.schaffner@siemens.com>
In-Reply-To: <d6bfdfdd-01b1-41cb-acf8-d0d641e94c7c@siemens.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: FR4P281CA0203.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:e5::6) To AM9PR10MB4992.EURPRD10.PROD.OUTLOOK.COM
 (2603:10a6:20b:3dd::5)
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
X-MS-TrafficTypeDiagnostic: AM9PR10MB4992:EE_|PAXSPRMB0021:EE_
X-MS-Office365-Filtering-Correlation-Id: b14a4cfb-b7a6-4498-e51a-08df4d8c1432
X-MS-Exchange-AtpMessageProperties: SA
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|376014|1800799024|23010399003|10070799003|261102123227099003|10067099003|260925021311599003|260925021911599003|260925022911599003|56012099006|261028144727099003|261022105027099003|261022115727099003|261022075727099003|261021121427099003|261026140227099003|261009223027099003|22082099003|55112099003|18002099003|11063799006;
X-Microsoft-Antispam-Message-Info:
	87DlYeRxTElV26JDrxSMHAjlklLlIvhDwYZbHyJ4w8QVx0Wrmby8THDD5/CuP1MaRqdr3eXlu6H7g0PCfaFBrI0vsQn5FLyHR4v23DsL/TTL/9RPIaR4TYAnLhXRjTi9IE09x78ohi3R5nI1kBie3Jyrvk1OjP4k1kPZTEPq84AJOu7zyPD1pPq9vdeDPSX8FH9vTzng1775VAH2+EEcdyaIMWVwDGyCV/VCielpBwWdbiBLwhHgQP8PdsObSImf9wqyc5XI3venD1+ALW0Vk+sRQ8bl4N8EXtRlfq08jiWexsWJJ8quebAV+XvHVyMcd975vrugD6SRCfxKmpnkp/dHMIYM6ExPhFnMjDpBSJCwDZKdfNZjd4zE/G/ASCpfc8E5jGf4dUh5RHOpXwSnNHKe0EMYcYdIh8z8o1fR81SwFNyvdstvNREc68f0izLTMaXBSPXCE6yZ7/8AMgn11iVEFomImYWXAL1zMaG537QwWSX7uGx909Gkxnc1A3c48E9jvT18rDhmKYilB37QIdqxud2tkIyQSc9/DtXEujCNJRRgEmIdVmjYDnbDrkb/j9dND93ZAJrz1pXZk6gTELMXQFZjZcXfwn7wJEQ5HjD95Xq/+2mHV45+5ppvVJPkPnVOnyZ2n78S2sg/I2ru1pNWfMXrhXXXufEe9lE4Xvk=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:AM9PR10MB4992.EURPRD10.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(366016)(376014)(1800799024)(23010399003)(10070799003)(261102123227099003)(10067099003)(260925021311599003)(260925021911599003)(260925022911599003)(56012099006)(261028144727099003)(261022105027099003)(261022115727099003)(261022075727099003)(261021121427099003)(261026140227099003)(261009223027099003)(22082099003)(55112099003)(18002099003)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?VmozMnpSRitRV3ZHYkJ4UnU2RkhLR2p5QTJnUElhVk1ja0ZDUmVzYm1NZk1K?=
 =?utf-8?B?ZmhDQTNETVJjVFBzeCtMbjduTEllVGIycm8zM1FoU2VWQ0k2c21IUU4rK2ky?=
 =?utf-8?B?NEtNcDBDREpzMzZ2T3pETXVTT01CZEluMWExTWVwQW5ENkFQUzArdmxqdExn?=
 =?utf-8?B?dS8wdnVhNDlYQUlWOWl2NjFIOUZHRWJNZ3pNMFczY3VvNXYyVEEzSHFHVFBz?=
 =?utf-8?B?NFJKSlFnTzlLSGdRblM0OHBxSUppV2FJNGdhc1ZYVGdUTjRUWWJZcFdaNmVx?=
 =?utf-8?B?ellqeHV1bVkzTHlkN2VQdVowTVBKN255U1puVkdDWitMUDJHTWZ6ajQ5OHBr?=
 =?utf-8?B?VFZaemdZK2pHTExuazBVMXJZbm9XWVhUa1FJMFlhU0hGeXFSaE8vOHFjSzRX?=
 =?utf-8?B?bXNlL2dZTTBnRU84RGxVa0txUlhKMXJQektyQlBiYUNreHIvUkFVb1VRVENh?=
 =?utf-8?B?SlEyOWZlcGNxRlVLeElHQWJxNk9VWU5YdkhtdjR0MlArWmU2U2pFVVJzVGdB?=
 =?utf-8?B?YXlNclAwSm11L0g3eEhMWDdWUzBCazRhTzZETWhwUDUwTW5sbjJyUDF6Wmwx?=
 =?utf-8?B?V212L2poelY1b1RObXpFSzJYN1dKWm1JMVJJTHBuVitYSXJBU1lhYi9BMHBL?=
 =?utf-8?B?REVLMWFPQ0lUSkJYS1g3Y1VIUU0rWC9KQ2xZeGRWUzkxclNiTFh4YW1mYmNG?=
 =?utf-8?B?aEpmVDBSdjRPN1ZWNFZvbkYwa0txa2FuaFNhODg3TmNtNWg2NW5Ua1JsNHFL?=
 =?utf-8?B?cUZiU1RKcGhWQThlMVM5TmxTa2I1ZDVleW5FRnhhOVdYT01vZDROVEtUbGs2?=
 =?utf-8?B?MVVPMGhSYjdGWEp3c1RTQWxiNzRGZkJjSE9xcWtYWkwvZWZUdEcrUG00d3FO?=
 =?utf-8?B?WUloamlzeC9EK3B0clV6NnNUUmJMcHptaXArbEQzRlU2aXlBNGtocGJzdEg2?=
 =?utf-8?B?dGxWR3VhQVN4M1V5WGZMaUFPUTlBVk9OODE3dnViN2d6cFNjZlVJSWxOTExR?=
 =?utf-8?B?ZUlEbUx6b1RJVll6K21JT1BGS1VTem53YUxvdGtLMGt2bkZMQ25sR2lxSHZF?=
 =?utf-8?B?amFVNEdvRkMwKzcySU5yRG84Y1FTSXF2ZExtTHVMSFBRcG1rN3VyOUpxbFkr?=
 =?utf-8?B?aXZCNEY3M0xhZTB3bERlVlB1YldId2ttMzFmUlloVEYvaE50RzVyS3NNVVF3?=
 =?utf-8?B?RzM5TThkMVU3STVWMUxYSE5ySW9jOXp2dnRGUXF0dXovcXNJS3V4d0pHUVNp?=
 =?utf-8?B?THJoNlJrYWcxc1N1WVZVZ0xXNkkzL2dOYlppK1BlOVNtak1pWUVnZEVZcTJ2?=
 =?utf-8?B?a1Y3M2RwZm9NS2JwYzJyMWtoZWdLQmJoQ0V3NHZEdVJZVVRVWWhsakhqbkUy?=
 =?utf-8?B?QWp0Qjc0Mm94aHl6ZG0ralUvRmNxL1RKMlZYbXhNNTlHLzY4S1NLRGgxWmM1?=
 =?utf-8?B?SXFJYnJkRDJlQkQxSFJGcGNNUkwwYUxmUnN2dXN1aTdyNVUwc3RaeEdMQ3k2?=
 =?utf-8?B?Q0NPZlRzT055ZzBZVFJ2Y0hlSzZaUFVyYy9zU1pCR3pqa0YxTzJJNEd1TWQ0?=
 =?utf-8?B?RkQvaHhVZWRSTStKRkR2bnJtUG5UTndRYUVCYlBKQmpKWG9vVXhzY2xHZWti?=
 =?utf-8?B?ZW5FREt3K3V4MUNXMzVZcVlMVGZ0NjdXaEZMZ2lyWHI3UVV0dUJNcVhmM0pB?=
 =?utf-8?B?ODhZaGdEMDVVYnlGQ1VrQSsxc1M3RUIyOG9WODJkTVR5WTBDcy9ENnROdm1t?=
 =?utf-8?B?bnRMOUJtUkxET0gyeWM3L0pYaGdYY29uWFhhTG5zSWZBTENZVnAwL2Z4NG1l?=
 =?utf-8?B?Qm5DcGF1ZC9wU0xqWlV1cmxiVU1FMDBVN0I2Ym1WNi9hT3JTZXQ3SlNKbGdQ?=
 =?utf-8?B?MUFaUHFSL1VxZElGaWFwU3F3djRLWTRRdjM0ZlVCbjUrRDBXekFLLzJlSE92?=
 =?utf-8?B?MFVEN3Y3SUtNVjZTb3FiVEFmK2RWZXozRXN4cDB0UjRhemNYODNGL0xkRnlB?=
 =?utf-8?B?d2MyRTJ2RWdSN09pZFJVMTg1S0hOc09jOWwvUE90UkJnSXB5SWFqT3lXeWZu?=
 =?utf-8?B?WnNGVlB0YS9tQnNlNDlaZ1JCNVc4SmxFLzhGaW5GQVdPU3YwWXpRMjNwbmhS?=
 =?utf-8?B?OVhldVEwblJDMmc4b2xVN3FvajYvcjNSSzAranNIL081eHE4NVpEV09lVTRm?=
 =?utf-8?B?am1FNEd3eDJ2R0Q2aHVvdkEyNVFYTld5Q251UUZudHp4YUF1YXIvMXF4M2hj?=
 =?utf-8?B?Z0VJaEtyQk9ZSzkzMklNdmlxR2tXdDVJaG4vNFdVNWpQRDlYN0JPU2tZc2Qx?=
 =?utf-8?B?WjlxaXVGQzJnd0FmMFBkNjdDTDZ4OFpVTko0c0t6dUJaNThWalFJekx0c3Nz?=
 =?utf-8?Q?60Glts0qomvLNhRdG2UIVXMb1z0WwLlkrMtU7QATy/ZuZ?=
X-MS-Exchange-AntiSpam-MessageData-1: Y0bj+KtPO1tzPY6AHO5pJ75/9+Wxmj2GVAU=
X-OriginatorOrg: siemens.com
X-MS-Exchange-CrossTenant-Network-Message-Id: b14a4cfb-b7a6-4498-e51a-08df4d8c1432
X-MS-Exchange-CrossTenant-AuthSource: AM9PR10MB4992.EURPRD10.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 28 Nov 2026 20:13:34.1914
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 38ae3bcd-9579-4fd4-adda-b42e1495d55a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: UVvRWT2pXiSRt0bBYXP+pkii249d3e8kIgS8CSNm60sQngD/VEdDrfcF1zdsn5/jI2UogrbV/uPirKnDomtFRJPwxocZ9/n6sVBZFtjYy2g=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PAXSPRMB0021

On 11/28/26 14:34, Jan Kiszka wrote:
> Hi Tobias,
> 
> could you have a look at CI regarding RISC-V on Xenomai 4?

Hi Jan,

sure.

> https://gitlab.com/Xenomai/xenomai-images/-/jobs/18450211216
> -> stuck testsuite on starfive

On it. I think this will have to be fixed in libevl.

> https://gitlab.com/Xenomai/xenomai-images/-/jobs/18450211215
> -> missing qemu-system-riscv64 - please fix on both QEMU targets so that
>     we can drop that tag

IIRC the other runner was missing a distro upgrade at the time. There is
a good chance that this has already been solved in the meantime. I will
care about it on Monday.

Best,
Tobias

> Thanks,
> Jan
> 

