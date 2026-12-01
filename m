Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.159.37
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796139621;
	b=j8hO7aUg/17rdyKy+vQ2zB3dD1yxq6dJ2NeXrihe4Ln3oVhI+RXaWFUc9Z4+ytCppSaG
	 odI93tjsAXCJy2o4Y5eSFQbu/PjkTkRkFHqyrsGdsscjHf9+xEIy1avsSAsbI+cyCInx4
	 I3Hg9zBe2guX6CEMUMlRHzRMBtpHW1aEp3whzkGXuwb4Kt7y3PbhjZj0kr7Zuz2OkhApg
	 1W0KG4KrzLol0+J9oFKKogF5Ph5Z2Bc/+LLnFm0DjIvBf4kxuk0Spa20Ge9blHa4O25uB
	 cmqtJ2w+J52ndmqjk2VxyYEZvoUXAxZmB5nXp4++ewbQbZCfsZZvHF87FBX9VJWJQ7A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796139621;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Message-ID:Date:
	 User-Agent:Subject:To:Cc:References:From:Content-Language:Autocrypt:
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
	bh=/8pM8dvmcmBCYa6vDnTLDt98hBJsGmHf9mgTOZgAcN0=;
	b=QB+iGcsPsQhZN6NLpjBH9e+1om2DesNYS0ZSFk1JzvKAO3Uv4nvCqxz2Oh2tEc0OqG3o
	 eebcg2AD3gGxB3nTGPutWb3fp6ShRtIUTbapvbZSb9PE4yj+RBvu6JxGZsxjfi9yeMZIh
	 CVcMiABFIpmdhkGdCH5hJsKtQkv5PY3hO+gAa2xgE08SGGVkmfd3dtFVwlB1UfyomnJXf
	 8DLg1DP8ptFEBRiRG/wGD/7NfuCcaXz4c++og+yIQ6vcuRPEX3DJwutUHmnikpCZSyF4W
	 Noy4ChrNwxp7jVKWTAhgsYqxzcFMpVBqjN52gOd1td2MSgYD1huISjEVyWYV1TD5w7g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=siemens.com;
	spf=pass smtp.mailfrom=siemens.com;
	dkim=pass header.d=siemens.com header.i=@siemens.com header.a=rsa-sha256 header.s=selector2 header.b=sMqhzVNL;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.159.37
Received: from OSPPR02CU001.outbound.protection.outlook.com (mail-norwayeastazon11013037.outbound.protection.outlook.com [40.107.159.37])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 81446606A31A
	for <xenomai@lists.linux.dev>; Tue,  1 Dec 2026 15:40:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 81446606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=siemens.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=siemens.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=siemens.com header.i=@siemens.com header.a=rsa-sha256 header.s=selector2 header.b=sMqhzVNL
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=WoH5ixbpRGXOCg11jGQwzV4I7CBL7HqJdIASdV5re34Zz0BZot1nshlW1JgGwWS/sfH9U+xJauwr80nkXXOTSRgP0SZd3+IUpr37VnFt/Ij5oD76N3gqUSdbwmr1Fqb5/+R8KhHBFwwYTjmaKKm5eWhb0AvgkrJJXrccNcsrI/P7hh2+MOAKPvjKr/XI8G6sxUSiOSZECi0S1NsaRRwgWhmXyBpyAAM7WgAZFTpXETfattPnMMRdkZQMs67VBYUI+53fb20KMbaEsk/BAAt8EBeBrms+EeH5smI+1avURdXFVsOvz9pddRoFawaZ+H3IQXrbsSLjnz14d3zvbkj+Qg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=/8pM8dvmcmBCYa6vDnTLDt98hBJsGmHf9mgTOZgAcN0=;
 b=AFPeGGjHBjlsi+c8fXSJJoCQhFbqlvhlQp76GXYfAgXYciYYPzNd439EAt/+vU7Y3QByOiI/5jc4dubsSMxJbTRfUXT587DCVV0wozCNkSScSVtlyE4qEOA24Quw72WCj0Uy6gBi5aYuURO26N7VJkSz30PKcpzgvj35vR9zxQN8n9tKmDOKk9xgVSB2B3lNSeKT7zVDCI9oESSebBHDGqRhnRNA65kH3TCVHjCgdIrdbHaXpyLJOrq3JZerCjTQTJCPtv8ICf3Zxkm4NfwmrkoxUeK/oVs9l0+t2a+GaGbkCpZTukZs3i/hIMBQqcT7C2n/Sd59/o5G8N70hTkE5g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=siemens.com; dmarc=pass action=none header.from=siemens.com;
 dkim=pass header.d=siemens.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=siemens.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=/8pM8dvmcmBCYa6vDnTLDt98hBJsGmHf9mgTOZgAcN0=;
 b=sMqhzVNLsvbP2e1WYdnbwrGHxsToSUgPuQoLSLEvhkYIMzuoO6RjZG6RkcFCj57vyVwJbvbr7KAHMc5iUmF6L71MNelEYdFYRa4uO5vEPbDFtagrSQ99tDePgdszqi8/Y/mYd6PT11S4TdU81uc/vGrLHTfZYEjSKu15JDCBAftRMNL+eELlDGS3GjKd3jZ9y+3FBSe7ItBTNomYJVBXtnimvlOaKddHNjuWgVqgGv4IWujO+5pk3pe9yFlFrpzxzlW+WQ0CPcz3yHP7yMKjZoKwI0nGcISEWz0WGMlh4FvYF9dn6BIlEm6GhEdvOijNOHToF/idSARno3rH+IcRRg==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=siemens.com;
Received: from AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM
 (2603:10a6:20b:785::10) by VI0PR10MB9010.EURPRD10.PROD.OUTLOOK.COM
 (2603:10a6:800:232::15) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Tue, 1 Dec
 2026 15:40:15 +0000
Received: from AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM
 ([fe80::fbce:789a:27cf:d1e]) by AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM
 ([fe80::fbce:789a:27cf:d1e%5]) with mapi id 15.21.0688.009; Tue, 1 Dec 2026
 15:40:15 +0000
Message-ID: <ab307502-acaa-4ef1-b8c4-b52a10b85842@siemens.com>
Date: Tue, 1 Dec 2026 16:40:13 +0100
User-Agent: Mozilla Thunderbird
Subject: Re: [RFC PATCH 0/5] RT throttling
To: Richard Weinberger <richard@sigma-star.at>,
 "Richard Weinberger (sigma star gmbh)" <rw@kernel.org>,
 xenomai@lists.linux.dev, upstream@sigma-star.at
Cc: upstream+xenomai@sigma-star.at, Richard Weinberger <richard@nod.at>
References: <20261201141207.2876277-1-rw@kernel.org>
 <FbjCFB5SSKylA6hCNmvZPQ@sigma-star.at>
 <f7c9e248-fd02-4e09-be6c-7090987e724d@siemens.com>
 <6diQ66-0S6KsQCaHNeSI5w@sigma-star.at>
From: Jan Kiszka <jan.kiszka@siemens.com>
Content-Language: en-US
Autocrypt: addr=jan.kiszka@siemens.com; keydata=
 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
In-Reply-To: <6diQ66-0S6KsQCaHNeSI5w@sigma-star.at>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: FR4P281CA0429.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:d1::10) To AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM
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
X-MS-TrafficTypeDiagnostic: AMCPR10MB992291:EE_|VI0PR10MB9010:EE_
X-MS-Office365-Filtering-Correlation-Id: 3c63a5ae-c726-4588-8c2c-08df4fc164d8
X-MS-Exchange-AtpMessageProperties: SA
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|376014|366016|23010399003|22082099003|18002099003|6133799003|261022075727099003|261022105027099003|261028144727099003|261026121527099003|261026140227099003|261021121427099003|55112099003|56012099006|4143699003|11063799006|10067099003|261102123227099003;
X-Microsoft-Antispam-Message-Info:
	cYnrv+I/uH/EOpFDVNLuxX+pL44RZ3nv6rxWdc7ISUU8Fq/bdcRWPFVTW+pVhmjY9nqkzOvrgbTpxIHrlFHjTNJw2qQyTSdO3ebRr4fB4nCLGtT6lkoVAPyxapQ/PM7Xip45c5P1DG+JQCloDU6aZhNmRiPvdwwe+5Kg8SCgBkoLh7QaC1y1QPj37Zrr6Lk+OzePaZzQ353fC4vHszIQjbCOfvKC1Ulv3yW2JIRQAghaVbo3kcD3SleLJgmp2RhAq9eHHeEQ2mQKNlY50/pWmApeb03H+sIbq2g8Skjg/C9KOFJb7rMQ2rz++jQlmmg2YIBgS90kDRHy1Ox+AmBewvrzjWRY2Xwo+y/IMM8OFShqLjFBCLP8GOFVZ8o/+CTtccU3dBr6YVDuQY14WqOWLvrOS9NaOjxbZwE6EojvS0oboifj4aY/tVI8/pi0X147ilR7PNfj6p+bRKiZHOAVv1Dwz8Z748Z7fcrIUQez7b0z2wUJjLkvak0nUC3kSgGvMOU4FG29Dzccb3FjOVv+eenHca9NipNNpEeC0xOh6AXQ3NBTnrSQiKtN6rJC9Egvrpdd7p+rE318z0v+MaFxaozd6ATznlNMzga2gX+e+w9MNt3lZH2SonTNwuqYZbe+jA2FvdUu922X4OjRRCtNa2rL8zBNcxlLLABKW/50Y0I=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(376014)(366016)(23010399003)(22082099003)(18002099003)(6133799003)(261022075727099003)(261022105027099003)(261028144727099003)(261026121527099003)(261026140227099003)(261021121427099003)(55112099003)(56012099006)(4143699003)(11063799006)(10067099003)(261102123227099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?R0ZtV0srUnZUaHlBL2RNY09Lc0Fvd1dqbzllY3V3bG1LUWJzMkpFRUhYVnlh?=
 =?utf-8?B?VW1YaW56ZmlhSVgvVkRSYmhITmdaVnVFZXdpMUI3aDRUdnFmSnZlSk9ETm9u?=
 =?utf-8?B?amg1bnRzK1BpNXR6eHJTcGtRZERsTThJV2JrWXF0OFBSMC8rS3RSbUxueE1C?=
 =?utf-8?B?RG9CbzRkdkM2UHBvTlozampCYjZIdWVSZUtpQlY5MHhIcUprc1pJRnpwTE91?=
 =?utf-8?B?OWQ2ckQ0ZkRCUGQ1NVlMV1Q5SHdpdWZ5NC9COFpkNk9oWG1DNlNKb3FabDky?=
 =?utf-8?B?RE9TOVdydFJLVTN5czJvbDN4b1lzRnFmTFU3WG1xOWVlZG1HN201QkdPOC9C?=
 =?utf-8?B?c2NOSE5MVkRTQUovZitla0RZWTAwWmZUMUZ0VzZHa3NKb29oQ1YyMnJBOGNW?=
 =?utf-8?B?emd5NU9iNE00SUNIZklDRmtzS1ZocEUxVGQyMUZCSlcrRHp5UVVtUU1IdVdi?=
 =?utf-8?B?Qktua0RyZFA1dTNkOTVveDBXTzltMkdXd3RSSDNjTWd6amNURWtqTDMwNFk5?=
 =?utf-8?B?Y0xUNmdBSEt3Q1dPbXA5REdadUQ4Rk4rQU5WaldvaHNPK1M5anJMZ25BUHJ1?=
 =?utf-8?B?eFpKbFpRRGVrY24xM1Z1NXRQV1lnQm5tT1p2bUQvQlBiZmtZbnBtbUxyalRx?=
 =?utf-8?B?U3ZXaktKdlRnVm5NZ0h0L0JEckpJSzdud1d4K0dOd1ZBRzdBTk4yWGUvV3pk?=
 =?utf-8?B?Rkc2ZUkyOHFoS3Nqci9Jc0xwZXhPK3B0YzhhMjZ1cnZHVmZMWXQ2Yk5tVjhl?=
 =?utf-8?B?b2RlcG4yLzIwdkNMZDVGSW1LRS85QlNpU2x3MUFrcDdIc0FtekZrV202cWVl?=
 =?utf-8?B?cmRXSW9nVjhjNjZqVEFyVTJwd2lDdFJ4Rzl3VHpLYXBxaVFpUDhhZmwyanBD?=
 =?utf-8?B?VGZiWUlDK1dQNUFrWjBHN2VwZi9ZbzM1S1ozc25SaEFMMDRZdXA3dU5UQXM2?=
 =?utf-8?B?dXFXQTBUVGhIQTgyTWdJYXpWQ2lpTlBXTnloRjFVYThnNTVienZSUnEyL3hK?=
 =?utf-8?B?SE5hVlFiSmxiK2VabFk5TnY2bzA5N2dHaStqSGRtY0xGMG01NVdHRVJ6aUVq?=
 =?utf-8?B?ZE5GOW9nQXBwVmlZdlY5Z2ZqaVpDRlRYUEtRektUVGFCOFZ4cEcwT3YzZnVD?=
 =?utf-8?B?MW9zWU4wRzFUS2ZkdUtSVmhYdFRGaFlJOEpLSmtsYkVRZUdhQW5NM09EZUVC?=
 =?utf-8?B?TUdWVTJVTkptVFF2Sm8xTDRKcEJQdmZyWmFDY29icWtEaXBEblRNdmhpc0lk?=
 =?utf-8?B?Sy8yUkNWV1VhbFN4clBTVlErWTJrN0pIYXhhbFZKSUIydUNxTEwxcWwyQzNE?=
 =?utf-8?B?TDNmUlFrNFFFY1FwZUQ1dWVibmc4c0syVmZNVElEYnVPTlc5SDEwWElSOU9w?=
 =?utf-8?B?VllDWjVpMDhEdzdneXZ4UlRoenhRTUdrK3l2ZjNCSy9wOFZFZVNZRWltanVi?=
 =?utf-8?B?dmpybDNiUjBveDFTb3h5Ui9XeXRxRjdJV0lnTWN4aUozUFRiZ05JWURnc0hB?=
 =?utf-8?B?eFpzRW1aTlU3MXUzZHhRVXF5UzJrRjhodUpSbUpUUE9tWk1FMHFxeGlLY2pQ?=
 =?utf-8?B?bjBiOHJBM2lVZXp1K05EKzhZdmxKUkFMNHJFa0N2elJKZWtTUzFDRWg2KzNL?=
 =?utf-8?B?aTBFcHZud1RsenoybFdJZVBhbndzSHpaNG9hS3RvekQvUTNZWHQ1UnZXSjhj?=
 =?utf-8?B?MWVtVndvKzF5MUVXeTNDT01VNXRFTnJ5WUhMMkVjZWJBS3JPcENmaUZvMktP?=
 =?utf-8?B?RVNXNHhUdzRyUThLbkkrYXNydlVucGlBY0swbEFGT29GaW5GeGo2d0wzbmF2?=
 =?utf-8?B?SUQvQWRiejNHTmlRQ3o5WnhqMldKbXVFMHZnNHlqR2J2QWRORFROQ09RblFW?=
 =?utf-8?B?a2RTZ3FuRURyTUMxMWo5d1RIWlNkaVpsVVFFN3hxVEdEWUoxaXp6dktCYXh0?=
 =?utf-8?B?emtwc2dGb3RxZk5xaURBa1JDSHpuVllMaGRabzJLZU5GaU0wWkJCY0NnSW0r?=
 =?utf-8?B?Z0tzSGJ2ZUEyTXYyVmtiTUdSR3dwc2p5UWZnbC91QkJSdWtFbkptUW1pS3J5?=
 =?utf-8?B?ZjBKUzBpZkx6UncvRXhIck9oaURMYjVyWGs1M08wN1BXZmdZRzR3QXNESWtt?=
 =?utf-8?B?SndrYXVLd1AwcW4vZEJJZC8wZVk2SGRYMVpKeGNsWnBPdXdzK0VwanlDcXE5?=
 =?utf-8?B?aEV1dng5c1FEQU1hU09naGtIOGlDc3NmTVBZVGpSU3JySWNiYTFRNnk0OTA5?=
 =?utf-8?B?T2hHQ1NlMkdLblMxK3J4TDlYQm1BajVPZDJZdHg1dlgxenZYTkhVeU1jQlVO?=
 =?utf-8?B?QnJLVXA5NjNDbDBRMnJiWi8wKzBnalZiYTc0bFNTWUZQWGhkZjROQT09?=
X-OriginatorOrg: siemens.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 3c63a5ae-c726-4588-8c2c-08df4fc164d8
X-MS-Exchange-CrossTenant-AuthSource: AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Dec 2026 15:40:14.9819
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 38ae3bcd-9579-4fd4-adda-b42e1495d55a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: HKT0ZOTI3Gn7bFIB5eaZC3AyI6BgBjJKaIarnNMAEy1CLUp4v139mD7x+VADU1GUNOewdkBuOhxl1TOmmD+Vrg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: VI0PR10MB9010

On 01.12.26 16:38, Richard Weinberger wrote:
> On Dienstag, 1. Dezember 2026 16:36 Jan Kiszka wrote:
>>>> We unfortunately still have to fix the quota scheduler first. Then the
>>>> test case should operate over all scheduler types.
>>>
>>> What is broken about the quota scheduler?
>>> I have never used it TBH.
>>
>> Everything. Still in my backlock to finalize the fix qualification.
>>
>> You triggered that finding back then via the SIGSHADOW analysis. ;)
> 
> When it's broken all over the place, it has likely no users, so let's drop it?
> 

It's part of Xenomai 4 as well, probably fixed there, but we need to
qualify both anyway.

Jan

-- 
Siemens AG, Foundational Technologies
Linux Expert Center
