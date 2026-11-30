Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.84.38
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796018423;
	b=giKXwzmyF/cC1JY8ghnXN2Jv/3Kwd+5h60fVskI0wKQGDkcIGn/3+PIWw4ZfGK9VW476
	 /iu25QQYJcm8oJGlPDNZscGA9cyDUDIIvx1TGgTEZc070+966LKWY8Ya3xxs+kmHe/Iln
	 vhqbccLYsrvFLhlZsZ8nGUm7mLMnOoitVuRnC4F+zPJQjT5FFaw4BtF57D6JktK/UdFWx
	 9fL3pYrqAwS8P20JePtB5g6nvWaG8jdBO5FScXyhCvjKMODSq5pwo52FPgXNQ7JJ+6WQz
	 b4gAox1zQZq4Bf1omxxSHwG2zE3fzIwYzac/9U0gSOWqF94pineJBNZVM/6oL77+4qg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796018423;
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
	bh=nB+VTsTw5Tw0mg40q0V60QysIOMnGihcOazts9nVQcE=;
	b=5oDd/niAG4VVdTOinCX+rxkPpBYJrKPZ0HmnozFQSSnvd3rSX3q7/cgdaM7maQaGOeGN
	 /Q7/rigfXo71qdb4RBTPGgcwfBG6Wk118wk+k/W+o0Mbk18/00ZkotXoBeXvqRJxlaI05
	 /LY0gcfe1CscUjw2U3Jr5YyVRkoa33oqLHM9qe5vCS9B6KdpHAmOX45SUmhc/ayUGydqb
	 pujPzq3RmMPevGeMyDUFxAtCE5SIEXTExTd36NFqtsx4LvjY6lxQW7kucq41/63uo+g9A
	 b6U+Mkwcpn8GeTJhjkapHfMdNTwUCsRjXTbL5B+nz1RGFYhFLNxQch/KcJ0VD57+66w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=siemens.com;
	spf=pass smtp.mailfrom=siemens.com;
	dkim=pass header.d=siemens.com header.i=@siemens.com header.a=rsa-sha256 header.s=selector2 header.b="DX/hb0de";
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.84.38
Received: from DB3PR0202CU003.outbound.protection.outlook.com (mail-northeuropeazon11010038.outbound.protection.outlook.com [52.101.84.38])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9D618606A31C
	for <xenomai@lists.linux.dev>; Mon, 30 Nov 2026 06:00:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9D618606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=siemens.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=siemens.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=siemens.com header.i=@siemens.com header.a=rsa-sha256 header.s=selector2 header.b=DX/hb0de
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=doNX4J3a/C1XLKxw4lKErgTf8W98++IjQdSPV/2gDXp2nKExdMJ1DRkvzVPSofw8gx6LPpxp7IwDrL8CAKhPtZJf3WZFiyFvkEdwlX0FgB+uav51M0SJkNalivpjgFONTvwE4I8iJmYkEfD2imiliuS9d4NrdvzlOOeZ5b0n2+XyShbbdXe8ZcvwSMRVDg178Zfel54ee5f+eVGXi7t0ypUND4J4gqvsSyzt1MERb/uWY36dUPiUnlR2U0KJ+qgy8oaHI5Wi2CsDa1RIESRe1gc5vrKsV8qRei399kVrekeFabJw0FlxBa5Oe5A/4/5xX4GT1JMizx+qjgKFQvdpZQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=nB+VTsTw5Tw0mg40q0V60QysIOMnGihcOazts9nVQcE=;
 b=QWnzj0yeb3WcP+g9cZC88k4yVnJCNnkM8t2YppCa9XJmHtH27twl4onqzyj0/CPLHCtZWYzGvMmYG79vQPOnzxcj1PqOUvqLly86Cw/b5Ney2quHttmfkAS3eFKk1gWh09gI5h7xqYgns0czTfBS8efHIPAgcZlPfSIXc2mKrmvNVCkE9Mu8nPz0ECa9Rq8ryvJBdkrBWCVxRtf1lf2iVQG3qRB2EuiWVsHimltUzOa9wWjxTzITa/w/mNFHJ2aQCGD8peFhW/0gAM/9c2knYwuMPDP1f8WsbwwK5fQxwDvuT4ahOEkrpLTYQo6BI6drchyd0Gd3E8WkyQ0MYuyhCA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=siemens.com; dmarc=pass action=none header.from=siemens.com;
 dkim=pass header.d=siemens.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=siemens.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=nB+VTsTw5Tw0mg40q0V60QysIOMnGihcOazts9nVQcE=;
 b=DX/hb0decMRrJiH/WtI2gSfU+f5B2UfR+U5a9Onvf99MYY6VURgeKoyE2SwkKNpxdZgeG+deNP8TG8CtgigF1+UpviIbGCPNQZQ5SeFZ0GH5ZgS/2wwYC0j3BWruK0jhb5JAob7kf2Sf90bLzE3sawYdAAj/KZxif76ppNsVTtr2E0CKUAxqts5210btZ0HvX2vMQUcsu7WOrbtjO4MIW3tx0HEfeECAigcvMQnol9SQsqFAh8cDlvgTTIEiXwf4Dn5nqOVlCIAywKkQSg3zkf7UtOk/lOUP99BE/5JJfOC2u5TGCZfBQkbSTQUSBMVS5MJhAQ/TaifgMQynmsqJwg==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=siemens.com;
Received: from AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM
 (2603:10a6:20b:785::10) by AS4PR10MB6256.EURPRD10.PROD.OUTLOOK.COM
 (2603:10a6:20b:58f::14) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Mon, 30 Nov
 2026 06:00:19 +0000
Received: from AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM
 ([fe80::fbce:789a:27cf:d1e]) by AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM
 ([fe80::fbce:789a:27cf:d1e%5]) with mapi id 15.21.0662.001; Mon, 30 Nov 2026
 06:00:19 +0000
Message-ID: <8b410dd7-63d7-4bb6-b9fc-d53791e9b9b8@siemens.com>
Date: Mon, 30 Nov 2026 07:00:19 +0100
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 0/2] smokey: y2038: Fix false success in syscall tests
To: Guangfeng Wang <guang_feng_wang@163.com>, florian.bezdeka@siemens.com
Cc: xenomai@lists.linux.dev
References: <20261129160841.37966-1-guang_feng_wang@163.com>
From: Jan Kiszka <jan.kiszka@siemens.com>
Content-Language: en-US
Autocrypt: addr=jan.kiszka@siemens.com; keydata=
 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
In-Reply-To: <20261129160841.37966-1-guang_feng_wang@163.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: FR4P281CA0419.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:d0::18) To AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM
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
X-MS-TrafficTypeDiagnostic: AMCPR10MB992291:EE_|AS4PR10MB6256:EE_
X-MS-Office365-Filtering-Correlation-Id: a2ec9145-e1b3-41c3-b3c0-08df4ea736cb
X-MS-Exchange-AtpMessageProperties: SA
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|23010399003|1800799024|376014|55112099003|10067099003|56012099006|261028144727099003|261026121527099003|261102123227099003|261026140227099003|261021123027099003|261021121427099003|261022075727099003|261022105027099003|261009223027099003|18002099003|22082099003|11063799006|6133799003;
X-Microsoft-Antispam-Message-Info:
	XSHLkWUDvTeCq39IohDfmHKxjTiGSuwzQwSF/AZyKzRoJ6qLisSHW+CKthP+hGWLeZq1l7zPzfdRoaj9unqwVpdAHKIKct6iqYEhBnmKGex4rBwi3wK6f8n06pk5xWFj9Q/r8tNrWJ4qxr4DwsC2R9iOX0jFUWfK5IFcQIi/aCjTkPaaeiThldvGryqFIopZrnsBYnl3IIvGSzZVMdWtt2piw4twXcIfV+BGZWInkNSvl+PCpefYsWmML3fCmxjdff2IRuCIMHfSvt9f8Gdal0cMQXL3R5Vsk2xJlGE2Wzpq8RJsltIwsXooxoF/gfNt9UQ8HIOlv9GYss7qXnBaAJOkajA6eXIv2N7lpferpu9fyLqXXYiYgglkyDp5fugRZNjyeaR/9J1dB/CM7F0n7daNp59k4AL4qxzNRYAfUZJcXgz5jkvJ78u4OBVWX02by4a04rpnoo7XhV933B+1QL+fWy28crwiQl16c4uXVovGg/C9VmxTm1btH1HfTKFCei/pmtkqIYmItj4dNT32jUTkoY0woHQwBrm2Tt3lS3d2Fi1IDQeWt8Ot8vRohXbfdFiY/QpL8xgb4eAiy25SD1cghKoee0lYgX6SRy2HqbrbMEEbFnRLHjf2M3TXJD+wEkSObFlitN3URb3i3W5BJUN2A6jd+fMr6YmqzoIKOe0=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(55112099003)(10067099003)(56012099006)(261028144727099003)(261026121527099003)(261102123227099003)(261026140227099003)(261021123027099003)(261021121427099003)(261022075727099003)(261022105027099003)(261009223027099003)(18002099003)(22082099003)(11063799006)(6133799003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?YTcrLzRuWlNwZXVzTzl6N2Y0WW9nTWFUTWxVZGJ3V25UZVg2aFBSQ0hXbmRO?=
 =?utf-8?B?UXU1RTdxaXV5NTY3d1FYRWZHdVJkbHJLNk5WM2hxT3pkcTVFUXdOb0lmeWdR?=
 =?utf-8?B?RzFDQ0c5Y2g1MnF1eWxjY05vYSsvVXpVRXJUUWRJNkpDMHpDb3FEZ0NpSmsx?=
 =?utf-8?B?clZ6dEpKaW8wY1ExYjV4cUo1WW0xdTZiRUZGWUMxczRhTUhaWkgxbHh0TEVl?=
 =?utf-8?B?NDhwbVc1UWtJclA2djVqTldaSk4wZld3UlB2TWdhdmo1RlZnVFEwZDBBZXhy?=
 =?utf-8?B?UTIwRnNsQmpsREl3UFc4RFJjSTJsK096TlFMUnpkZDd2L3JnMHowdGFnTlFJ?=
 =?utf-8?B?OGhmWmZtaFV1WGdLTjIxbm9jYkZFQjNhNEhxQTBPVG5HbVNsQ3EvcmV0RVox?=
 =?utf-8?B?dGs4Uk8zZERjY0VoblpIWVBobmI5WWZXcU1nSitiY2Rpd1hrajB5U3owNzFz?=
 =?utf-8?B?M3ltbDdXWFBrcDhiVTBiNUtYM3BvSDhaNzV1TDI2cHBjcHR4QkVlZVlIWHBO?=
 =?utf-8?B?Ly9ac0lSZmZYUzNUWDhQMk9PcXRxcGtSdk0rd0xWSG5GaHdIVmhMN1JDTVIv?=
 =?utf-8?B?bkZWc3lkSDlZSXpvWXNGWG9RdS9KR01SRWdLeWFnQmIwWjB2c1NubnhNVlNx?=
 =?utf-8?B?OWR5cWpVRG9xdDNJMXh4QkplSm12Q3U2ekp6TXZwKy94SjBybWJRTk5aWUdn?=
 =?utf-8?B?Wm51SGRmaTRRSjczMXFDY2hGa1JEK2NUVTVZc1VhUXhISksyN016em9iM3Bu?=
 =?utf-8?B?RUw5cXNNdzkzc3haeFNKa1Z1bjFyajBOTm9EemN4UDhmVnBUaGRiQklqRGZn?=
 =?utf-8?B?aUZ4Q1VRYXREMXptNUp1SkRiN0VSVDlFczB2aStDYUo4MVhudTNRQWpacW0w?=
 =?utf-8?B?ZnBzMW5lWUdGSFRmcTRxbkczYkNubEd5TVBRd0RDRFc5clJzWlNFNS9ZZG81?=
 =?utf-8?B?UUN3cVBDSGFKRk5KbkJ3Uyt6RDkyUU5HaC9KNGZGaWdGZVlLOUlRTVdWOUFq?=
 =?utf-8?B?V2QzSGx4SkFsRE1ITnpRbi8rZ0xjQjVUNy9iN2VEY2JrdGhxVUtUZUJTQys4?=
 =?utf-8?B?d0ErOXNKZkNkTjNVSldVd254K1psQWh5L3p4TkVFYkNnblF5MjBLNTBncFNO?=
 =?utf-8?B?Ymw5Ymx4Z01GNU9WK0gvQktTcko3cGIrVUh3Y1VHZnJQRVRoa0UvajIyVGM0?=
 =?utf-8?B?dWE4REhqcTJxMk9EQ1JuWTNHeW1BdTJGdUQ4dktzcThjV3hWeDlwRHF1SmZw?=
 =?utf-8?B?TFBZOEZOb1FSSWwxZDZkeHd1QnZqRlI1REs4OWZDM2ZKRWozcHJURXpoWnhG?=
 =?utf-8?B?WGo2OTd2NFdVQkVVdUtiaE9jandKZG81b3ZXVGVrV1ExNkxJcW9LQVpZenJF?=
 =?utf-8?B?WlIwaVZVbmJBbkxXdzMrWlBzVUFFNlIxZ25VL3dscDE5cDZqV3ZTK1BYclhn?=
 =?utf-8?B?NDdJSUJ6bDdJOEg2SWwwMmp3K1BSazhzb1RZWTg3dXp0dFlBS0c0MEhlUkFX?=
 =?utf-8?B?UzE4YTZUNnY5NWxCL29hTTlMV0FVMncvY2Q0ZDUzdDU5T1NNbEJIeHB1OW9u?=
 =?utf-8?B?K1RWS3FQMUM2bUREazM1NklhMEdDVzBjZFAyL2hQaVZqd0NySi9CWVVUREtC?=
 =?utf-8?B?RW9rSzgyeUlBTFhpK01qSEZmdEhoWkNQMHhVSitqQjNyZ0VrS1BtVWV6WTA2?=
 =?utf-8?B?UEtRUzJHeHVHNno0Ly82bDhldlFURFc5VnVJb2hZSjIyQ1VkOTlKQnpRRnhC?=
 =?utf-8?B?THdhWjdxSHRxZFovTDdKLzUyUEVCLzVnb3dHL1JYNytVdHIrUmdMZWFQOTlU?=
 =?utf-8?B?Ti9ON3VZZUVXUE5pTVVuNFZCcThXQUdZY05sYk5DWkVCZW5malF5SHZqN2tF?=
 =?utf-8?B?N1I1Qm9rcnFmS0ZnQitoWm9vaXdseEVEdTliRmFaOU9VbzhFTDFocE50eG9T?=
 =?utf-8?B?UFp1VWtsNUg5Zlh1bUhKTW5HV2Frb01NMFJNQ2VuWnFIMFdOZ1R2dkxrblVi?=
 =?utf-8?B?ZkNvSlJLQVhoWWZIaisvc1lqYjhmZHAwMldaM2g1TFJBTXZmSjVVS1hRS3B4?=
 =?utf-8?B?TGxmZU40dkJQOC96S1gxTDMvd2FjcS9xTTZ0b2xsMGQ2QzQ0NEZSa0VZS25q?=
 =?utf-8?B?aU51eXdPYmVnOE9OOWFoQ0dxbXBqeEd0RVNiVC9NSmY2S00xTFlVcHpUMnV5?=
 =?utf-8?B?elhlL0w2OGo1aFE1OW9EY0tPTkZPQ2lPMGF4ZU1ibkZxaHJ0THBVTktEbjJ3?=
 =?utf-8?B?SHRBRlZwR0hZNzg5NHQ1aE12L25kbmRhK2NNSUpxN0FrR1U0eGtvTFBZYUhB?=
 =?utf-8?B?aXIvaWVCbUhiNzl2MWpXOEhiYS9VSFdtd3dzU3ZSV2ZVQ0hxL3Fidz09?=
X-OriginatorOrg: siemens.com
X-MS-Exchange-CrossTenant-Network-Message-Id: a2ec9145-e1b3-41c3-b3c0-08df4ea736cb
X-MS-Exchange-CrossTenant-AuthSource: AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 06:00:19.6364
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 38ae3bcd-9579-4fd4-adda-b42e1495d55a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: wXYdjnJpA6zGSl9g/iRDhCovD/K05BX/ev2hwndWPvhcODIipe+DqfC7N2sVSXxLo6RczlUGQxT2eaTdhrx+Cg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AS4PR10MB6256

On 29.11.26 17:08, Guangfeng Wang wrote:
> This series fixes two cases where the y2038 tests may report
> success despite an unexpected system call or thread result.
> 
> In both cases, a zero return value is propagated to the test
> framework even though the actual result does not match the
> expected result.
> 
> Both fixes ensure that an unexpected zero result is converted
> to -EINVAL.
> 
> The issues were reproduced using fault injection, and both
> fixes were verified using regression testing on an LP64
> Xenomai Cobalt environment.
> 
> Guangfeng Wang (2):
>   smokey: y2038: Fix false success in run_thread()
>   smokey: y2038: Fix false success in sigtimedwait64 test
> 
>  testsuite/smokey/y2038/syscall-tests.c | 4 ++--
>  1 file changed, 2 insertions(+), 2 deletions(-)
> 

Thanks, both applied.

Jan

-- 
Siemens AG, Foundational Technologies
Linux Expert Center
