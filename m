Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.65.30
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796043722;
	b=LQwT4AuiyvCPX4QlSBsewLXr0ta7Ktwje6pPs+1AOmSgGPyK5NKgL9ZUn+sMlMzYndZJ
	 +MAsQjYftpN68EBQq190oSIW+qQeibnEUZ8gWdDcE5olwDh/5W5PovP18XUPwWoEn7Ukb
	 tTPCSFf0+Z6SVscd6dKbdaibHyfq2QVcSBc8+nQJOwRyoTOTUjeFXPyfi5w7gt6QI6irF
	 lTR9HvTPjd8OuZpVf29GOQA5le5v8uVhVVatWkNGVL3J6v7mMMYitqfobrTE6SkXqa4MM
	 8FpkaU6FBezsrTrpLdqy40I+x2mXUMBrf0XJWNjQGfeG1VK+VfbMl8nbAhFah/Y/Afg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796043722;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Message-ID:Date:
	 User-Agent:Subject:To:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-ClientProxiedBy:MIME-Version:
	 X-MS-TrafficTypeDiagnostic:X-MS-PublicTrafficType:client-request-id:
	 request-id:X-MS-Office365-Filtering-Correlation-Id:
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
	bh=Lgg0Bz4pJT1H/L7MzIxLiQYMpVBHFkf/++BJF+PI9yM=;
	b=jKh+hJ1qy9nn6sXyqTt1Qa75XTM3ubQoBL0NvVdWb3CcvPka53+ekfVd8IraaNkqrJai
	 LLX4BbfTBZHcvup7aBM9brDHVmwLZ20Iw/k1FhCiCfmt9aJxpZS3kue6BLv8kRDNi9h1l
	 ejUNP/2WUR9msJlEAu50iH7VdArXPGpD5qaeXq88ylpqJKO8bGZQg79iaj+tM9uE/8DjC
	 wiZxATo1oX7buaGk9SiFY1y5WlnW3EF1WhO4SboIoPh4PSoyMe1LaXWj8pPLlsnrcOUos
	 pG10R89O9WOq5EQB9KtyCxOypguhq5nuFCYrwtc6Yvi8uFf4JlytGwsY7J0EkH6TwbQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=siemens.com;
	spf=pass smtp.mailfrom=siemens.com;
	dkim=pass header.d=siemens.com header.i=@siemens.com header.a=rsa-sha256 header.s=selector2 header.b=f84TvVeT;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.65.30
Received: from DU2PR03CU002.outbound.protection.outlook.com (mail-northeuropeazon11011030.outbound.protection.outlook.com [52.101.65.30])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 81F26606A325
	for <xenomai@lists.linux.dev>; Mon, 30 Nov 2026 13:02:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 81F26606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=siemens.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=siemens.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=siemens.com header.i=@siemens.com header.a=rsa-sha256 header.s=selector2 header.b=f84TvVeT
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=n+ujVpCvEyaZmYr3JoJRtdRJFpPMCz2q8kuUMU+Xbm9iBuYgzrQOt3SmkEVcBTEKPqTI2HIRZSvP+0ztqy+oI+Ivw9mrfmbdhHzj9+luNlkWQC4j+UYJESAdQdoy9Fuhi0XdjqyF1r5AYUPDK1mrpDMMQeEONe5xs/vuJBYMxVmTqlmNYTU/282C99g79UAuHw7Bj3IvfpMcaueMJ56/b85LCJw6vY3uwPkUzsuABQiEDkV5faPigb1f5FDjGW9AsitPP72LtfQGMyQjnLUF32QxlvK6pqj1sbSDpfIM10aQx7N8cPBkQke5F+nJxmq9pYPTI/3zXvUA0v0hdGDc2A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Lgg0Bz4pJT1H/L7MzIxLiQYMpVBHFkf/++BJF+PI9yM=;
 b=svRS4lrftoadcY6u0dHy5Ts3tg1//h+SyIX7epOtUHaOeJL9bkh1FWNhj9Er4VwiogWiyelwIn297RrgXoEbgFxd7XHvh5qqgMT0B7YaZ5V8HqgFQaPijlQJiGvEjwBb1PPhSl/A4jxR2qlle73TAL5XyErZiO8jl28eRT+37BmnqgzUVyt5Wco8HxmPURmqR2TvvogG/VaiZ+KkE5g/KW3qpHEusZel61rQDHzquMmKYXGlefjCri3jCj1EHN1Rgq3MA2tKxxay7WqGZnSh+dG1l9WtqOFjXvJXIZAfBMNwsbMaZ1iR/tPT6Hn+wMyBDYHY6BDWrUANY85LzS2IrQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=siemens.com; dmarc=pass action=none header.from=siemens.com;
 dkim=pass header.d=siemens.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=siemens.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Lgg0Bz4pJT1H/L7MzIxLiQYMpVBHFkf/++BJF+PI9yM=;
 b=f84TvVeTwlH9ZaPTyyZ0MFPLz5KJptwWaxIewVci04T7DfOQYAjAQ9IDWqRhx82IBm1zkljV6Vhq3HQmOB5XKJ2ygGdavxPiwjpYkiplbtbD7Wum0HjFrVmJzkXnn44PkjHTXJmw73zZ2H9OVj77DEzFY2Ab5z6ovIF6z/+O7HDeJNNSFHLzBoNkpMtfbEm18Z2uaz+UQZJgazYopXJQq7AxJvriVPUOhwE1KYuUoxjemxRZEam+flkl6nFwCXQr/aZ/MgJ06HoHHYf8SL0vnbU0acqpW4YvSyTOdDxSqMkQdu9RCuPyAWrSMkM6urp1TNQw4jG8ndkZmA9lUueGIA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=siemens.com;
Received: from PAXPR10MB4977.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:102:204::20)
 by DB8PR10MB3708.EURPRD10.PROD.OUTLOOK.COM with HTTP via P2P; Mon, 30 Nov
 2026 13:01:57 +0000
Received: from PAXPR10MB4977.EURPRD10.PROD.OUTLOOK.COM
 ([fe80::cb59:4914:5780:9cbe]) by PAXPR10MB4977.EURPRD10.PROD.OUTLOOK.COM
 ([fe80::cb59:4914:5780:9cbe%5]) with mapi id 15.21.0688.006; Mon, 30 Nov 2026
 13:01:57 +0000
Message-ID: <57a90143-2250-48fa-bab1-0430eb11b743@siemens.com>
Date: Mon, 30 Nov 2026 14:02:25 +0100
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH xenomai-images] lava: riscv: run qemu tests on all lava
 runners
To: Jan Kiszka <jan.kiszka@siemens.com>, xenomai@lists.linux.dev
References: <20261130103917.1345829-1-tobias.schaffner@siemens.com>
 <0c12ca4a-d07d-46a8-a0c4-9eb380163692@siemens.com>
Content-Language: en-US
From: Tobias Schaffner <tobias.schaffner@siemens.com>
In-Reply-To: <0c12ca4a-d07d-46a8-a0c4-9eb380163692@siemens.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: FR2P281CA0065.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:93::11) To PAXPR10MB4977.EURPRD10.PROD.OUTLOOK.COM
 (2603:10a6:102:204::20)
X-Mailing-List: xenomai@lists.linux.dev
List-Id: <xenomai.lists.linux.dev>
List-Post: <mailto:xenomai@lists.linux.dev>
List-Help: <mailto:xenomai+help@lists.linux.dev>
List-Subscribe: <mailto:xenomai+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:xenomai+unsubscribe@lists.linux.dev>
List-Owner: <mailto:xenomai+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: PAXPR10MB4977:EE_|DB8PR10MB3708:EE_
X-MS-PublicTrafficType: Email
client-request-id: e5345ddc-b431-45dc-9a52-e63d8cabe561
request-id: edcf0fb2-9878-4a2e-d1b4-08df4ee21d94
X-MS-Office365-Filtering-Correlation-Id: edcf0fb2-9878-4a2e-d1b4-08df4ee21d94
X-MS-Exchange-AtpMessageProperties: SA
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|1800799024|23010399003|10070799003|376014|10067099003|56012099006|261028144727099003|261026140227099003|261102123227099003|261021121427099003|261021123027099003|261022115727099003|261022105027099003|261022075727099003|261009223027099003|18002099003|22082099003|55112099003|11063799006|4143699003;
X-Microsoft-Antispam-Message-Info:
	HLZ/64WLvEn20zl6AnssSxXhrhX09BvEiCUrCGDpeWHBuUYifuBjxhshOUhtRFoKP9b9flkWVTjnBEDh0rk1+PqoCXojwLi3OWPe6pNHLSlEhrrzclTDn7OZ1F5wcO7OWW6VllWddeDeHL53Suo+VJiRM2ICzHGfZo+WrlTGLwS32NW37ERYqOUmaei8V+LCJKXI2d4GhljiMDSaHU2LxxDYX6VAC/+D7WCZ9X8MZpjPT3EcCCi8wADiaab5Sl4aNvI+DYoMAAJCLHLFHfTdir+WcUJU9b/C6wS+KPhfuuD74COKv+HKEmSNHbEXyhx4T8ZbOinIW555y5H2FarqQgez0SUwCLKMztTOMBLDVGZu+rScS/+MbikryJ8GOdSwuohIMmGG3yYep4yxNPUsXJKrY1O3iRx2SMczcgu+wYXKmIaSGPU1vOIlGFJwDFyT5nYPhJPel1xh6UDjhlbgmnnb/AQW+2g8vXzj35kHugIOXH7k5FqrbroIZ+SkCdAxPjJz6x9Hi1oVqtJdLLGhv35NmMeOwSKXeTctfvYPTE3U19/kOvA8G8aJUm/0QP4APN8CnfKM+bvbVJHU2WInyYtDT10vnWMgMlDW42gruadsMQzvc4xqQ9kiGF0HW+56Ask6stb75CUMO6ChnLsCKN0m4BKk/4zTesV8fQbBHDw=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(366016)(1800799024)(23010399003)(10070799003)(376014)(10067099003)(56012099006)(261028144727099003)(261026140227099003)(261102123227099003)(261021121427099003)(261021123027099003)(261022115727099003)(261022105027099003)(261022075727099003)(261009223027099003)(18002099003)(22082099003)(55112099003)(11063799006)(4143699003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?Sng5M0w2MFM3Ri9kOGZ4eXUvOE9ZOTZHOHpWY0Z6SkZnc0xSVVlTNTBTQ1E0?=
 =?utf-8?B?WWNHVGo3bnJ4eG1EVUZSaGEzUko2NVN4aXg1Q3BwMk5IZ0x0R1hzUHo4bmJx?=
 =?utf-8?B?WmoyTkg2V1dYRnhVOFN2VWhOYStFL3lFWlU0TFVuSUE3TlZzTGVTM1hXMkZt?=
 =?utf-8?B?d1lSaTFqQW01cjNLbFRDZUZXOURUdXc4ZWZCZUhuYmFjVENtcWtMN0ZLQXg5?=
 =?utf-8?B?a2dKOXliK2RjdWp1SjRlT2IxeUxhcXZKNnpvVEQ2YittN0JvV1ZORktVa2Fv?=
 =?utf-8?B?MHRxN090dnJMTlFwYWNNVXJaUFp5dFpROC9PTURPTEs5R2x6aWVZNHI2TnZG?=
 =?utf-8?B?SC8vRnNMd2pKZHhoODVGTnpoUjRhbzY4ZGtOdEpHRTZBRTNicFJZV2ZURDI4?=
 =?utf-8?B?T0NyUGVnYmdJUkd3ekpmejQrLzFTTVR4RW9hOGIxQXdScVF1UUdNMHJ5TmQx?=
 =?utf-8?B?SkpUWmJUZFpNMlhwdlBSRXh0T1Z5UEd2SVNBOS8wUVhBWUF2SmxZbHlOVCtz?=
 =?utf-8?B?NXg4Tm9LSzBCVlRvcm9zVU14V3hsNTJHQ08zWmw0K28zQXFJd2lBUmhYSnN0?=
 =?utf-8?B?MGtmdjVZQll3ZTl2YXFlUVNQaWZnQ3lsMWUzaVltU3I1ME5IYnlLZ1k1OVkv?=
 =?utf-8?B?aW1YWWsvUlhMSkdzR1RvVmN0eHRqWktzUVc2OG12YnBrc2plaUVSYllDc2R2?=
 =?utf-8?B?RDdvdFdlR3dyWEZFa203bDdFa2F2RE5BVlE2MTdxako1di8yMmxWMUF4ZUlU?=
 =?utf-8?B?Qm9KNkZoRFZPcVhaSVBMMUc5bkJBRC93bU11akNmUkx3NkwwOHlIRXdQbU9C?=
 =?utf-8?B?YTlXUkRTVnE0eHc2Y2M2SGFJM1V1L0JDcldFSnliNURuTVNDZmRxR1hjbmZr?=
 =?utf-8?B?Sjl5WDZZS1B2MTF4cHFJeThjM0xoNW5TbjBMM2NsVU8zVkF4dFBrQUk5bTN2?=
 =?utf-8?B?YXBHeForRkR6U3lFVGFkbUh4V3dzd255V3lHTS9GclFKeUtDaGRQcmxyb2FY?=
 =?utf-8?B?aHdLQlF0UmxlMnJPNldFNDNneDcwb2dwVVV3SDluWTAxOXkzZHhKZlAxejFH?=
 =?utf-8?B?TlkwL3M0MmozZ0lWYk90ak1sWm1sNTgrNGwydGxzeW9zNzhVSmFXbnEzWmpZ?=
 =?utf-8?B?eEtqamRBN1NiWXk5MVk0bmtIZXNhMSszRzd0YkUzOFNTOFl6bnVZZFVVS3BZ?=
 =?utf-8?B?S2Rud29lNklmTm1CcGpzOHY1NUpMYXlPSWtFaGlwSVl3a2o1ei9nKytXREsr?=
 =?utf-8?B?NGFpYVNYQkRTTEY1QlZ1N1NCODZOajRVZTZxSWlOQmZMUExGb2JJNnJ2emY3?=
 =?utf-8?B?cGlCUTRoOVBJUUo2L2N0VkNkQWFCM3ZabGoxcXJONTQyR3NSSDhSeVVHbmZQ?=
 =?utf-8?B?ajhXa2lpUjJ4Qk5uQlA3T2pZUjRqUjN6TmwzK2NuVGFXZHdyRXkxR1JUNGE5?=
 =?utf-8?B?NDRKMnJicTFtWVZNRkFnR254QjhVcW9OUlhkK3lPOFJ5OUc0RjBWY2JVOC9E?=
 =?utf-8?B?ZzRIcGJ6b1RNcUVqdmJtTmdhdE13dEhpUTB5K1NmS05kRGxmQ3pwRzN1dXha?=
 =?utf-8?B?M0VPclF6QldEREx0c3FkbXcyVSs4SFpMZmRTd0lQUmVMQ2Z3TjNvd3FEcnVj?=
 =?utf-8?B?elJrTmV4dW5NOFdldHZLSlMzQURjTERwSnlIWVhjTnJvYmYvMW9samJsZE42?=
 =?utf-8?B?UkhpQ0ZrYmJoazZaWmNuVzkzN3dramM2Nmt4SlJtck5OK3VxVDF6QUtLbFg2?=
 =?utf-8?B?d1JwelJsbmhOWmN3dzI0ZjZDZUF6dmhkVGJzaFVRUkRDVEFXdS9YZVJWU3Nr?=
 =?utf-8?B?dVRyTnBhZ0F2blFpQUhhS3RqZHdlKzdHUDlzNmdha3JPQnVHYzRDZVp2MVFr?=
 =?utf-8?B?VnlDbmlUakNrdGpvMFJOYlJkcDU0OHhOYUxRL05HdyszdGVpYitXUXZMb2lt?=
 =?utf-8?B?MmJxcUNiaW9UYlQwQVIvYmQyZ3NrdXJuckVsaHFQaGM3WkRZRkoxMnR4YytC?=
 =?utf-8?B?alRFNUhtWWMyMVJVc3E0clZFdEFORUdjRTg3cFgvakwwbzlReVduc0dLNlQ2?=
 =?utf-8?B?Vi82VU9PZk15MkM5aDU1YVAwRFd4OUNGVkZWa3o3dW1zR2FNa0s2YVZrbEpU?=
 =?utf-8?B?cWxDNmpYdDZWSjNXZEpGSVlmazdDRzlXUEJBSm5oRWVOdExzVk5LTVVsVEpk?=
 =?utf-8?B?ZHVqVHB2ZTk2bnpmSmNKVmp0aXd0SWxPdHBXZW5oVzdpcDJPTjFJMnZNbytD?=
 =?utf-8?B?aTc5YnpYQW9NTVErWlNmUklCcHNRSlRubXpKc1ZnSG03Qlg3T25heFFoYzU2?=
 =?utf-8?B?ZVFrbTVqaWJJVjVTMU5GSzBCM0FObzdpNGFCNnRDZHJSZDRCeUVsRWJnMXRX?=
 =?utf-8?Q?VJdHh7t35bGYoGj6b1FAG7CFlIMuSIRw+FC1/RpbGYr30?=
X-MS-Exchange-AntiSpam-MessageData-1: B8EPa1YAjTAnV5CQoN9mPSm3FtL16gEW/Hc=
X-OriginatorOrg: siemens.com
X-MS-Exchange-CrossTenant-Network-Message-Id: edcf0fb2-9878-4a2e-d1b4-08df4ee21d94
X-MS-Exchange-CrossTenant-AuthSource: PAXPR10MB4977.EURPRD10.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 13:01:57.7615
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 38ae3bcd-9579-4fd4-adda-b42e1495d55a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 0LdeENFSozBrfpQAz0TIGcBLlqp1I/Fkve2bg4OW4SUPV+kPNfmKR19+GqAnroLe3C/BeDogcjxmPaSxd5oglhNcxIISTAzlasdYHfHAQkE=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DB8PR10MB3708

On 11/30/26 12:24, Jan Kiszka wrote:
> On 30.11.26 11:39, Tobias Schaffner wrote:
>> We temporarily pinned the riscv qemu testing to the SIEMENS_ERL runners
>> because of a insufficient qemu-risv64 version in SIEMENS_GCH.
>>
>> This is resolved now and the pin is not needed anymore.
>>
>> Signed-off-by: Tobias Schaffner <tobias.schaffner@siemens.com>
>> ---
>>   tests/jobs/xenomai-qemu-riscv64.yml | 2 --
>>   1 file changed, 2 deletions(-)
>>
>> diff --git a/tests/jobs/xenomai-qemu-riscv64.yml b/tests/jobs/xenomai-qemu-riscv64.yml
>> index d1f0217..4d10c1e 100644
>> --- a/tests/jobs/xenomai-qemu-riscv64.yml
>> +++ b/tests/jobs/xenomai-qemu-riscv64.yml
>> @@ -10,8 +10,6 @@
>>   #
>>   device_type: qemu
>>   job_name: QEMU pipeline, xenomai-images-qemu-riscv64
>> -tags:
>> -  - SIEMENS_ERL_QEMU
>>   
>>   timeouts:
>>     job:
> 
> And qemu-system-riscv64 is now available on the ERL runner as well?

Yes. It always was. It was just accidentally dropped with a recent
Debian update.

Best,
Tobias

> Thanks, applied.
> 
> Jan
> 

