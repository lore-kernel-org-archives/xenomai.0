Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.159.16
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796993890;
	b=BMymCEMv6jdpluCbsup4pRqh9uMwNkIKFT4SXPJuC2itYmTcDYiYadjbsn6W8ev2K9ZK
	 T7O4BQYj4BmDsgXSWDnidrrD3aE1YGdV0duIa3HBp29YZiqZYqnvrPe79tgQTBJZYHIrn
	 CXiLL5ztw/PpdxobhFf8p9fImbcFloa9oW8gfVrbxqK4aeKjY4c8VWF2GinnJyeK3Ip3U
	 +Bb3yP0XhfFaQ1NX0pRRJ1mF3cN4qYndVYX9fhe6Z+HPes49o/zFlWBxtgK8UjvUCcuQb
	 o4zoh34+MQSjdyathlaYoqAIRYHWsMKAPZUUqcYB8Dai+ym1ypnBIvlDld50M0zXvbg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796993890;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Message-ID:Date:
	 User-Agent:Subject:To:Cc:References:From:Content-Language:Autocrypt:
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
	bh=yQ5OF550HaFQoKeO7GIvYix2OiaV3QEgsvj/jhyz2pE=;
	b=RpGoIIBvTcrT2e1QazXEegqmd2KrE36A7fx6V8F89G3MImOFZCD+1E1ylja3dB6ltO8X
	 XWi8StNQwXxZb27IKCVX/E17sccMvX5MwtDfrTrKP+VAY6F3oLHO1aGX+WKLyDkAO+TU9
	 S44tkZ2xLU+Vqia9Z9nMGN2/z5IOs7K//EqLf5bgTTfHT3jAelfw4KHszoT5RoZnL+THs
	 C2DLYODj5R9ZlNsNAJ5A7KSVB+rpz5ut8Wq40KMxJ2s+SBwBQOVLuzXz/LEciP5YmeM+V
	 0x/weP0R6BAp3goC9D0oiFbNO6xCONG1SlCiYiTSTOMpQs6AnpL+ZtM2OsEhtmINg2Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=siemens.com;
	spf=pass smtp.mailfrom=siemens.com;
	dkim=pass header.d=siemens.com header.i=@siemens.com header.a=rsa-sha256 header.s=selector2 header.b=xob5AyVW;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.159.16
Received: from OSPPR02CU001.outbound.protection.outlook.com (mail-norwayeastazon11013016.outbound.protection.outlook.com [40.107.159.16])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C5C90606A31D
	for <xenomai@lists.linux.dev>; Fri, 11 Dec 2026 12:58:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C5C90606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=siemens.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=siemens.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=siemens.com header.i=@siemens.com header.a=rsa-sha256 header.s=selector2 header.b=xob5AyVW
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Rt/UUeQzuZKTkUcUEIBMqvUcxJUTXPkk8Uf8KokFly0n2oIUxUaT/ErbYctz6ZbIbRjhdR8MUbvKB5H31a+SMqLNZtK9cyeiY3EyIyOYaoPsyUwdDE509aexAQD4M9uOSDWVaW9pNza+8aPs1z2JUzG70ZkR/qE1hBDxYlT5hpt2wJhHxY6tPzXmyDg/4Jn4LVDfS3thSsrT9G2TRRpAN5hUNt3+NvRc59+FQZNmfLqs+ils7sqoj0sXIi9aW29dCZkY7VNtM728CWheJIYQuph70tk+YLE7V42eP+c9p5Lp2owQtghGOFYexbxiKE7erR1KWanD2M/ZtaHecYEk0A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=yQ5OF550HaFQoKeO7GIvYix2OiaV3QEgsvj/jhyz2pE=;
 b=IxBzzcn3A6XiBYkNKlbk9t0/OMKMY6RdsNK6AQNLFaJDsmSNpXT2RAG48RXz1425htR2DOvftS2YZUUEBCJA/aV3b5PgaMOSTRxOn2E9VaMUdLY4YJW5x9kTgQCp/digH1tCj4+JAbG/8IdtDB2Vvc/TNEg1iXYV0a4OeaCvdsukXSKHXX3BnhsA5H+grVDuE+kqlUkLTrz8t9ixpLbF/M+k4n4XJjcpCStJHwOxrKjH5zJr/WlCPGzRIXSPsYUV71gS4Hx2yvJQDJmtkkw54JZJZ1/wAVu7bLTykEmFt3NSYUatkHVDPr33DSpePeFg+SKxDhuM/KePFr+HBwUrtQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=siemens.com; dmarc=pass action=none header.from=siemens.com;
 dkim=pass header.d=siemens.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=siemens.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=yQ5OF550HaFQoKeO7GIvYix2OiaV3QEgsvj/jhyz2pE=;
 b=xob5AyVWtamlcW0lF00fJUWQMzBs0FmudoAlq2x6zY9gozLGmo417Mzu4KvYWBKkO2Tv9RANzpMk05tcOdBlCmukjhEtrBk97M88/8mwIn872t4WXL6EOZGubcQcISTjkBfEvSN63L6EIqp1hyAB3yyKnLNn6MaGJ65i5aJD/JifAWu5PgFGdxaeurO3N1qibx43inLOjp47qlsuJ8c1FNEtPS+2PXjVB04QSohlpYJpoFuWEDuyd6uuAyNdPReaJrjnpBlDwZr5TJisNah/yPCQ6JtCLNaCj7ko++sO+7x6iSWYQ/7/17rYA9G2XzPJL6kwl1P5GIXumqcDVM9b/g==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=siemens.com;
Received: from AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM
 (2603:10a6:20b:785::10) by DU4PR10MB8723.EURPRD10.PROD.OUTLOOK.COM with HTTP
 via P2P; Fri, 11 Dec 2026 12:58:05 +0000
Received: from AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM
 ([fe80::fbce:789a:27cf:d1e]) by AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM
 ([fe80::fbce:789a:27cf:d1e%5]) with mapi id 15.21.0709.005; Fri, 11 Dec 2026
 12:58:05 +0000
Message-ID: <b023a8d5-d920-4db9-ba96-2a079cbd3808@siemens.com>
Date: Fri, 11 Dec 2026 13:58:04 +0100
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH xenomai-images 0/7] speed up the CI builds
To: Tobias Schaffner <tobias.schaffner@siemens.com>, xenomai@lists.linux.dev
Cc: Quirin Gylstorff <quirin.gylstorff@siemens.com>
References: <20261211123932.568075-1-tobias.schaffner@siemens.com>
From: Jan Kiszka <jan.kiszka@siemens.com>
Content-Language: en-US
Autocrypt: addr=jan.kiszka@siemens.com; keydata=
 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
In-Reply-To: <20261211123932.568075-1-tobias.schaffner@siemens.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: FR3P281CA0113.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:a3::12) To AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM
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
X-MS-TrafficTypeDiagnostic: AMCPR10MB992291:EE_|DU4PR10MB8723:EE_
X-MS-PublicTrafficType: Email
client-request-id: 66776874-7d2e-47c7-89e9-c70d2ef4dd78
request-id: 583f6026-4acf-4995-bbaf-08df578665df
X-MS-Office365-Filtering-Correlation-Id: 583f6026-4acf-4995-bbaf-08df578665df
X-MS-Exchange-AtpMessageProperties: SA
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|366016|1800799024|376014|18002099003|22082099003|55112099003|261021135927099003|10067099003|261028144727099003|261009223027099003|261102123227099003|261022105027099003|261026121527099003|261021121427099003|261022075727099003|261021123027099003|261022115727099003|261026140227099003|11063799006|56012099006|6133799003;
X-Microsoft-Antispam-Message-Info:
	kVFzD8op4ey9qXSSOzhg9zVaXs4NxrF52ah2jbuKlg4gMpOoDFzj+21YOrahLTXGEQ7NFKUr3P2d+TJV8tgP6InH3+REmV242IV07gO72jO28UIJgZF9ySOiGEctMViiNiNMv5QxJ4me6T8yRzNCiKEu8fVIIqL8ILknWRc+9TvvWLDXl/9JJQwkYjaB8k1edHqcrXG121+9OlI8odxlZs+u13igYxwgNOfN6w6o7otQU+KePhXF6jzfFicruS6S2OrVoG9Gg8tEN8LqKOty1pPftFgopT756sLx1ff4AcWnGLWsE+g4L2XxXlGmvghUT1kF8GRywQDFwt3NuuHmYnis43CoR03pxbjU94IWpnRHE1tPWJSIEzcTZZSuolA7YzFqnilbGqVly6sFTNxki4lxpYDQMhsZA4xyMEmgE8holvKm8E7EqaxizLaWmXv9dR16LDDjlsAnrSsFT+GtDOsfVJKnfl3AOoAfpTDSDLL64/rkIT88CAWvf0zgWsVEDI2Lt2DzEs3occALaKHSbv3sgJ2b2PEIuSrI1xx0kC1c0SgMDr7RHxAWiWZS/fuIbuNlR9NEk7RBKW3mIF2mB5J3DNz1+959uR0/YOir8Yb6HmmS2Q5x3yXeSXMprX9DqB44hA62/yxLN/fTrK58+BC13D0aYzLJ1dDtcUm1n78=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(1800799024)(376014)(18002099003)(22082099003)(55112099003)(261021135927099003)(10067099003)(261028144727099003)(261009223027099003)(261102123227099003)(261022105027099003)(261026121527099003)(261021121427099003)(261022075727099003)(261021123027099003)(261022115727099003)(261026140227099003)(11063799006)(56012099006)(6133799003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?NGdxWkxlKzRNb1hvZXFLcGRjQkVhVlVNaHJoVHRnNExhRkZjWGJKV2tZekJN?=
 =?utf-8?B?cWVYZEd1UHB1YzZsRnhVMnEvZkppZisrdVFROXEraldvRXpYOWlWTlJTcmRV?=
 =?utf-8?B?LytYUXpWdGZQT2ZTNG10ZU1IVFpFdXJCYzh1Vm9SVlhqV0xNekxtTEJSeTVh?=
 =?utf-8?B?WDJHc01NSElIME5hMEs1Umx0dGtJaDFlQklSeGlFMGlleG1pcE0zbTExUU50?=
 =?utf-8?B?SFhFU1pzeU1RUTM0RkNZaFZNNUd6Z29xNExENlVJU29KV0NreTF5REYyY0ZH?=
 =?utf-8?B?dS81ZGwraXBsREs2SndjK2V3a0VnT3pZb3pBNVYzZ05TQVJzU2NDMWRxZ1BZ?=
 =?utf-8?B?Ni9tclBpODlTajdYTmZpdUpTL2R3SW9BYU5EdkxlVzl5dkNDUURhcVBybkRX?=
 =?utf-8?B?dWlRNlJWZWFZNVZ5eFdveGcvUmU1Zi8xLzkwc3pidnQ3NmpRZ0xmUC9VUHFk?=
 =?utf-8?B?TjN6TzArSTBkQ2l1UFVhUmwvQjh2d3NMWUV6WkZJNm1UQjlzVVE3eDhiZ0Nn?=
 =?utf-8?B?UFIvVlNXSVpqSWJFWldQd2JYMDAxbmcyZkV2VDl5MTMzS2FtNC8raFpaUk1n?=
 =?utf-8?B?MHpEQUs1R3FSQkJ1SVFwSzZVMENCRGJ1dENGV3lBb0k5Y013anRKekg3NWRX?=
 =?utf-8?B?QnQ0VEFPaUxUYVd3ZjB4dmdOM2dhY1Brd21ITngwTE9MRnJzdUVSazFSMVgv?=
 =?utf-8?B?ZmpNWk1yYi80clhwRElCMzVJbTJlQ2prVjB2N01qY1hGNGdwNzVmWi9xU3FS?=
 =?utf-8?B?OHNHT1lOZXpVVkhlTFVPVWg4NXNBL2RDYkpqV3VFUHgwOUh0RkhMZHB6dDFB?=
 =?utf-8?B?WHlHZ1NhVVh0YXVFQk82c01FRnFDN0E5a28wcWxtdi91TUVlSURRMnRKbmMv?=
 =?utf-8?B?NDVDNEhmR0ZuM1RoRFZNQ2dZS3FsQTVrYThWVWZYYkdYMlA4eHB6alVHTUFK?=
 =?utf-8?B?QkxYRlFPZGNkUUJvRW8xcnduYzRWTUNrdUYrNXhiUXo2azVYMW9IbTc3YVJq?=
 =?utf-8?B?U0JzWXlIaUx3ZjFONXVVcW1HUEFGMmtvUkY4clAzQVNaMnlZS2xlVTlXZDF0?=
 =?utf-8?B?VGtKUHVuaEo5bmU3RlFGc3dvNUg1SjRvVFBVbGRCWWVzYStYVFFnb0ZjZzI2?=
 =?utf-8?B?OWttSUlGSVpKdVF4YWd6c213MXVPemQ3S0dyenM4bGdJUXBhSG90QmRMYWtm?=
 =?utf-8?B?ZTc3a2xUZzVoUGF5VStJUTMwU2R1dWJtR29McUR1L28zY3ViS082WGJGWWN5?=
 =?utf-8?B?VGJidU41MmQ0aDBnSmVjQ01TK3RJWndNWDhsV3Bqc2IrTkJHRGkzd2JhMVpF?=
 =?utf-8?B?d3FMNmpyRjBZQWIwbi9zdHhjNDN5WjdZS0JHSkk5NjEzR3VnU2w1RTZ6SFA3?=
 =?utf-8?B?MzVGNEZWVEpTTVpSTDBNR3RKeHFuRDJ0Z1hoLzgwOGZlVHJrZ0ZBbytlWHBB?=
 =?utf-8?B?SUk4aU42dFVHTjcvV1pXRElPVEhFY2JENWxubE4yVDVna1BXb3F6dHc0U29t?=
 =?utf-8?B?ZGNkWm9QWGRVZ1NYM3FzSEE2YTQ0QnVkcVZobitSM3BiMXdieDBCNzZkL0d2?=
 =?utf-8?B?aGdhMlNzSjc0OXpkZGFwTWJEdkNRV3p2SllrUjk5Yzh1dmpuRlI5SzBBU2NT?=
 =?utf-8?B?eEhTeFRVTklBVHJtL3k0a1hDNFVjYVR1T1E0OGZKQjBCU1BRYjlOY256cDFV?=
 =?utf-8?B?K0hhbFdsQXpsMUVsKzFSUVhVY3VWNENXS2FLRkVXcWZMSGljSFJuOStrMnM0?=
 =?utf-8?B?eHhjT0dJRjdGWHJHYjlwMTJGM0d1UzFmekNIeUNQOTdDeHF1RG9memppYjBh?=
 =?utf-8?B?ak5JSXF0MnRUWjhnTVJOTlp6NE9sNmVDblIxeUtDaURzUUQ4THJPYTZ4QUI4?=
 =?utf-8?B?eVZWbkdQdjRrMDJuWjRxVVl3YytRSjJENy82cm5mT2JubWJDdDhUOGYwMko5?=
 =?utf-8?B?akNZN2gycGZJY3h4ZlhldXY1MjJBQWM4bGxwZHdpaUVTZDZQWDJpc1RyM0lZ?=
 =?utf-8?B?cUJiNi9LMVlveHZqUEs0Rm5Ua0ZBVTBQS2pVTlllMTlRdkZBSzNqQ053aUNr?=
 =?utf-8?B?cWFhRmNaTHFVV1M0NWtmOTJSdU5COWRzM3ovL0VsenJxQ00wQlFoR2pJQkFo?=
 =?utf-8?B?QjBBRlZTZldpa1lFWENhU05DREQzUitlU2FGZnI4VWxOd0NJNGgvR2tRemZP?=
 =?utf-8?B?ZisyaC85a1hDSmpaendiTUlwSjVrUUhveW5TZUdpR21rS1FJUU9PRldCYzJi?=
 =?utf-8?B?UWRSS0tHZXJYeGxJUzBPc05UQTFGQzVEajN6QTgyalNjZ2N2ZDRFU3RvYXRF?=
 =?utf-8?B?M0V0OS8wSmVQNkxNNkVQcGFSK1ExZFFJNG5qQmZOc3dJdHExTmdQdz09?=
X-OriginatorOrg: siemens.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 583f6026-4acf-4995-bbaf-08df578665df
X-MS-Exchange-CrossTenant-AuthSource: AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 11 Dec 2026 12:58:05.7030
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 38ae3bcd-9579-4fd4-adda-b42e1495d55a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: +CD1kmFCw+S5lDXBCjebaVJuATAPxl7rtw90O7ig4BScF3W4klXWenLxWM1uSuxWGI2RwHsWECxcHE4Bn5qbIw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DU4PR10MB8723

On 11.12.26 13:39, Tobias Schaffner wrote:
> Hi all,
> 
> this series cuts the time of the CI build jobs. On our runners, a
> rebuild of an unchanged state took 14 minutes and a cold build 49.
> Most of that was spent outside of the build itself:
> 
>  * three full listings of the remote sstate cache per job (~3 min each)
>  * one aws process per sstate object (~20-30 s each)
>  * gzip -9 of the image (1:30)
>  * the kernel compile after every new commit, as ccache was lost with
>    each job
> 
> Patches 1 and 2 drop the sstate listings from the build jobs: the
> statistics only come with SSTATE_DEBUG, and the cleanup moves into its
> own pipeline (ONLY_RUN=sstate-clean), which should be scheduled nightly.
> 
> Patch 3 compresses the test images with multi-threaded zstd. LAVA
> supports it, and lava-dispatcher depends on zstd. In a local test,
> gzip -9 took 524 s on a 5.8 GB tar, zstd -T0 7 s, with a 6% smaller
> result.
> 
> Patch 4 skips fsync in dpkg and the man pages in the CI images to speed
> up the rootfs preperations in the ci build.
> 
> Patch 5 reads the sstate cache through the existing CloudFront
> distribution instead of aws, so builds without AWS credentials can use
> it as well. Uploads still go to s3://.
> 
> Patches 6 and 7 keep the ccache of each build job in the S3 cache, next
> to the downloads. Doing this per arch does not really pay off so I decided
> do it per job which brings great improvements even with the limit to 2 GB
> Still this comes at the price of 2GB of ccache per Job which results in a
> maximum of ~170 GiB of space used on aws as well as generated traffic in
> this order of magnitude of download/upload for a full pipeline.
> Feel free to drop this if this will get to expensive.
> 
> Note that patch 4 changes the sstate hash of all rootfs, so the first
> pipeline after it rebuilds everything once.
> 
> Tested with internal runners.
> 
> Best,
> Tobias
> 
> Tobias Schaffner (7):
>   ci: print the sstate statistics only with SSTATE_DEBUG
>   ci: clean the remote sstate cache in a separate pipeline
>   ci: compress the test images with zstd instead of gzip
>   ci: speed up the rootfs installation of the CI images
>   ci: read the sstate cache over https
>   scripts: s3-cache: take the cache name and directory as arguments
>   ci: keep the ccache of each build job in the S3 cache
> 
>  .gitlab-ci.yml                              |  8 +++++
>  ci/lib/gitlab-ci-base.yml                   | 17 +++++-----
>  ci/sstate_clean.yml                         | 25 +++++++++++++++
>  kas/opt/ci.yaml                             |  8 ++++-
>  scripts/deploy_to_aws.sh                    |  6 ++--
>  scripts/run-lava-tests.sh                   |  2 +-
>  scripts/s3-cache.sh                         | 35 +++++++++++----------
>  tests/README.md                             |  3 ++
>  tests/jobs/xenomai-beagle-bone-black.yml    |  4 +--
>  tests/jobs/xenomai-hikey.yml                |  4 +--
>  tests/jobs/xenomai-qemu-amd64.yml           |  4 +--
>  tests/jobs/xenomai-qemu-arm64.yml           |  4 +--
>  tests/jobs/xenomai-qemu-armhf.yml           |  4 +--
>  tests/jobs/xenomai-qemu-riscv64.yml         |  4 +--
>  tests/jobs/xenomai-rpi4.yml                 |  4 +--
>  tests/jobs/xenomai-starfive-visionfive2.yml |  4 +--
>  tests/jobs/xenomai-x86-64-efi.yml           |  4 +--
>  17 files changed, 94 insertions(+), 46 deletions(-)
>  create mode 100644 ci/sstate_clean.yml
> 

Nice! Let me give this a try soon - I have workload...

Jan

-- 
Siemens AG, Foundational Technologies
Linux Expert Center
