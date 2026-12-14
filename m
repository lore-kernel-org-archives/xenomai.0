Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.159.28
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797246024;
	b=P5Pqki6xdJ9IBPLFqRxO7ab7UBZeIXWwcebVRtmiII04/veQk3w0NoSadAGKxupQulJK
	 kfakXfNskqtw+9Fusf22Ns5tHWfX0ENOQgkR4WuCmF4GWxBPQ62xRkd3f3az6LKD0rJcE
	 K2IDmPr1plGUEimmMY3tyhx6uFKklFkUenQWAxIn/o2/83Ao0+SzvYnJ1vOaKEVZndZo3
	 cYXHoQ8NY7kfbryrvFsGmTVTQjUCCoHe7arn+iMirtYdWKRQ584iBdHgy636AbzJ4n8nm
	 qPnzgDlbDABY9A0MeENJBfBTNGltWvoMqU2fz1C1aQftaMfllg2II0VPvV+FApQtzRA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797246024;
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
	bh=WaTigyLaCKu8w5imGMEQIy3yjure6p2az+4VOJEIb+k=;
	b=QpCyrIgyt258wjUiSe8JoJb+BY8FJD2kidUYxQi1sT1HM2UkQWUL1KiCEhJ02wytK7Dt
	 Gz1M79GEz/3LJ/q2FccsI+pLMyHYcAjE27GUvvwihp6zXi8wH6Vu3Psjl34HGHV34SnuH
	 fr35deoyibQP3IGW+VhtAD8nbOTV2PcPZVvXAy2DgqJVV7bw2SeOfW+N6yxpCVKUArrtT
	 4X8KohUg1XdTi4VpisA0bEOSlZx0dnKYor5nCUZiaOXhQUcI7EMwqsEDnPNK0E5mVo1Zi
	 2RFFzQ8yHcvOE7mI92f5vnmD6dqS8iewdoPoY2xFBCKydPF6wuiwPoe+tXEHogleV6A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=siemens.com;
	spf=pass smtp.mailfrom=siemens.com;
	dkim=pass header.d=siemens.com header.i=@siemens.com header.a=rsa-sha256 header.s=selector2 header.b=Wmq42HYw;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.159.28
Received: from OSPPR02CU001.outbound.protection.outlook.com (mail-norwayeastazon11013028.outbound.protection.outlook.com [40.107.159.28])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 10548606A330
	for <xenomai@lists.linux.dev>; Mon, 14 Dec 2026 11:00:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 10548606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=siemens.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=siemens.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=siemens.com header.i=@siemens.com header.a=rsa-sha256 header.s=selector2 header.b=Wmq42HYw
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=oWvWR0dvf8rarmkqiFwHJ5NGTxPNiiLuQUYabvK2oJ1lByanRp0n2lItUvIcua9LVOpv2c5x3JIsZpryQ3wnGAe/W6uAuB3FLqwo6c13I8LMsQRQGXVyEEoHlZcT0Kc5y70tUCu6gFD0eU5t5/tZkYyP30ydLKcSqKFctn6VszMdBG8GnJkt0SVCYf/jkDn99F1y5EpcvGf32nI2LTKTjYyE7In7mpL9yqNFYDIo15UDwsrhwy1+GbOBkLca8SUCaAI4Ezu8pt+hkZS5Ww5UVG9kFqCU7tZ/uKHvYRlPVarqEd4zb+OrLw87aeDNDS90PDtGFsuiNhqqKQLz9iaZcg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=WaTigyLaCKu8w5imGMEQIy3yjure6p2az+4VOJEIb+k=;
 b=OuU/7B8cKdwHgqB6cTZctXlreFelkYV33IP+B4s1An9cn/QxjQjeuuVhQoBC2tnGyWgtZqf4p+5Z6Aw4cmm/Bv98SL17qf97p9csZT20oWiYz6p1jF9wn/R0NqFl83j9wqnb2lC6IkQGGk6NPuz62J9DcoaAiyygjmiShs1vPsGVlZVYohIGOlgcV5n4a66tY8paE1Mbr/RQC1GuZ/pp5HJWIjszDvsavaV1bkY5LqnUrOGbQze1uha/vUq6S0avcfyVKTuOi7khIDzX9EfdQnclP0l2Un4NaV5QczvpJVEvP87WhiudBeSZhA1s70SoS+xZlTPj3zpLylb5fNdY8w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=siemens.com; dmarc=pass action=none header.from=siemens.com;
 dkim=pass header.d=siemens.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=siemens.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=WaTigyLaCKu8w5imGMEQIy3yjure6p2az+4VOJEIb+k=;
 b=Wmq42HYwuuDIejUamiiYJ/Xr3l8JtOXRCAf8DLDWs06fll2/d8npOd0k0x9WUWo5lph9i12ODHoJ60wZT24BbquCb3yIUT1kJgs46xnvTa+q7AuRMT8p7uXMSWVaxhyaBnqfqcUrMDrark+hjwB6cVfl0PKiCWhhysiGEUQoatGjy82+my9v9WvLkuRU84CRKYiODvjskt+I4B0iCtTb2jjVjz2bT++RPCKgP7C1bOLKr8hGSO+dND3wgTtue97VrvVsxS+D8NS+wZ50Ro3KuUSj5BT+UxqBgSEBpHYjs1UEn1EHrrJzkB5tm0bcWBOWPpZWXoiQFZHUguj/BuBNsg==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=siemens.com;
Received: from AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM
 (2603:10a6:20b:785::10) by DU0PR10MB5388.EURPRD10.PROD.OUTLOOK.COM with HTTP
 via P2P; Mon, 14 Dec 2026 11:00:11 +0000
Received: from AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM
 ([fe80::fbce:789a:27cf:d1e]) by AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM
 ([fe80::fbce:789a:27cf:d1e%5]) with mapi id 15.21.0709.005; Mon, 14 Dec 2026
 11:00:07 +0000
Message-ID: <e9de94ee-e36e-4cb2-9fa9-b967d79d02c4@siemens.com>
Date: Mon, 14 Dec 2026 12:00:06 +0100
User-Agent: Mozilla Thunderbird
Subject: Re: when enable rtcap the latency growth
To: =?UTF-8?B?5YiY5p2o?= <liuyang@sinsegye.com.cn>,
 xenomai <xenomai@lists.linux.dev>
References: <ed7c43ef85386e7d9b7bfcd2895307dc2948cb81.2fc0a92f.aedd.4806.9b51.cf29d91f1949@feishu.cn>
From: Jan Kiszka <jan.kiszka@siemens.com>
Content-Language: en-US
Autocrypt: addr=jan.kiszka@siemens.com; keydata=
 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
In-Reply-To: <ed7c43ef85386e7d9b7bfcd2895307dc2948cb81.2fc0a92f.aedd.4806.9b51.cf29d91f1949@feishu.cn>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: FR4P281CA0146.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:b8::10) To AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM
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
X-MS-TrafficTypeDiagnostic: AMCPR10MB992291:EE_|DU0PR10MB5388:EE_
X-MS-PublicTrafficType: Email
client-request-id: 32cb31b4-5883-4fb9-bab4-0e0fda165c73
request-id: fa848164-5dd7-40a8-abea-08df59d16a47
X-MS-Office365-Filtering-Correlation-Id: fa848164-5dd7-40a8-abea-08df59d16a47
X-MS-Exchange-AtpMessageProperties: SA
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|366016|23010399003|1800799024|56012099006|11063799006|261009223027099003|6133799003|55112099003|22082099003|18002099003|261102123227099003|261028144727099003|261026140227099003|261026121527099003|261022075727099003|261022105027099003|261021123027099003|261021121427099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	6wwqL9Pk1omSvrtHnb6+4y4pLSCImfefhkY7Drf0nySBDjLuRfzxnbK/6XFPpyfe9MVAbGph4lRpcBCR+9hSiJVS085hppvd/T7C16tQr1h/WOtd68/uubAHIN4PE124r+KH8rhIWa4Ly6F2NfDiUGpUgfrRMvuj9jA7QKB45zHyZ5CwN5CPXqs+sP0PyM1ZxcxhJcbn3FOjqtXEZzc+3NejSH74uRMVbBMIfEbTX1ZmENrxtSakKvmSWW5hJZASrCyoKiD6uAYG49z5YPc5w9GLvJXkZkxqLfKeV81Dy5dJyVdA7SL2LYPgaGkJxaAhnlWruYv+yOYfeKA60bA8xEAM/cPHVDsA2tOG4YOjKp4K4FAMi4A9N6PDVnCa1sFcSBgaJxBk0PQwVkmm4qLfUZTZ6WYk7swiuwEp4WwKARutkJhHya/jsINawzG8wUwzf19X3QvNxmqYhM8dC88ABJnJmcgrksEifSslorz9rZ1i34t1sBQd3QgKvCeDyCaw7MwnE/R4D2Mv8Qwvi06UC2/pM08TgcBc/efwXw40Z102J6M52ykUYyMDAEBXXaXc4LLVOcdmvnDrOdMdz+h16em0qY/WSKkOESO9e7C/yFmBO4+qzVIwSEjQ8ipWKQCfk0Es3vvSK93cqAVcNPBshZXy5r7OVf7T158+t6ztJSs=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(376014)(366016)(23010399003)(1800799024)(56012099006)(11063799006)(261009223027099003)(6133799003)(55112099003)(22082099003)(18002099003)(261102123227099003)(261028144727099003)(261026140227099003)(261026121527099003)(261022075727099003)(261022105027099003)(261021123027099003)(261021121427099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?YkJFR1hGclJaUzFsV2doU1h0ekNqSFBRa3lTWCtvYy9aMDMvVGNwWGpITGtu?=
 =?utf-8?B?YTM3OGN6cUJBYTRHaWI5cERDSmFySjU3R0ZvTDJ6TWxwNXhiQkFVaGtheE1Y?=
 =?utf-8?B?blZaNi9lUGpRVmx3dUdkYjRDRFpmbUZlYVF5RGh3NFVjeVE1eDMzQU1JSkgv?=
 =?utf-8?B?UUJhYVI2dEl4SXFOQjg1MWF2TnF4bkdzWFM3SS9KUit6ajJvUzhQRWNqbmhL?=
 =?utf-8?B?Ump0MWN5Q2ovTUo2dmtlS3liSytpRW05SzJkYzF1NFNRMWcwUlZGdzdXM3JT?=
 =?utf-8?B?cTFKUFc0T1V2eTdJdGpXWTY3eWNLQnhheVRRLzVEWmdTc3R0MW5LZ1prQW5P?=
 =?utf-8?B?YWRUYmM0MGZMSzVjOEx4bm5kZUtJTUJMUG5FZ0JqOTJYc2lCdFZVdlp3Z0xC?=
 =?utf-8?B?dzRPemFVZkFBTmtPei9MYTVGV1A1WTFOcnlNQmJEL2ZLak4yWm5CcU1sMXU1?=
 =?utf-8?B?ZWtqTmdlaVVRVWtKdytCdHM3ZGlobmZabDdvSVF3MWNYVzNrWVc0VXVFRm1w?=
 =?utf-8?B?RFI4ZldBcjNSK1AyL21tVVhIYXk3YThKd2JHNmk1L1U1d2xkMzJIeFN5QkNC?=
 =?utf-8?B?RWxKU3c0a2xKcTVVa05JVmlVRElVZ1BNd0ljdWJoRDZJSGlQZUdwb1FUTnpT?=
 =?utf-8?B?SVE2T3FneitZSlNkNWQxQTVmc2tGdERad2M4ZHBSMTZQMHYwZXVjczNhRTVW?=
 =?utf-8?B?c0haNS83S0JvNkhBQXBzS2F4a1FZVmJobHVMMUFQNEFmdFBFa1kwOS9NYUZU?=
 =?utf-8?B?Y2Ftb1l2RVdDdDU2dllUL21lcGlUMFl0bHo0SjNMbGt3bDhWdysvM0NHTWZa?=
 =?utf-8?B?bmxhdXFZUXQ0cmI1SGFDRSt3bHFuemppQTNvOG9uSUVXNU5OVVViVmhKa2Zs?=
 =?utf-8?B?cG8xRkZ5TWtYTXNGdkJNZzJ3UnNLVFlwUzdOcUZiVUd0a1I1ck9iN0k3RjQ2?=
 =?utf-8?B?N0VHTWZjYkRVMFBvREREcWUxakc0ZkhmSjgxVDFRYVRlYWx6TDAxOVczY0dG?=
 =?utf-8?B?S2NNZDc4dFVYRHR5RkU0WTZUTlJSdFpSOTNtdWtqMWVna2IyVytxV25Ydmg3?=
 =?utf-8?B?RkU1VGRNSlR3ZVdRbzlTZndSdDRSQkhObTRWcUxuUjBxSVE3NVhTRnc1aGFL?=
 =?utf-8?B?dWtlckNqVC9ndUEzWGV6SzF4YVVUdVpJWVBpTExEY0R5b2ZFdFdWTXZySDBZ?=
 =?utf-8?B?WnpQbVFBU0lQYWZWYnV0RHlXdGR0S3JVS20rUE9PckoxSkhIdmRPdGRpTm90?=
 =?utf-8?B?NFFYcDd5ZU5kMFF0TVNGSlh5clZCOTRESjdnTWZjYUJMSXFOZ2lMeVA1MGFn?=
 =?utf-8?B?Y0VqKzlmVS82ZHF1d3hHQU1zMTU2ZldqaXF6aWI1SGsraWwvVXdWc0o3UVEx?=
 =?utf-8?B?VDhsL2JnNzBBN1ZzdnExSVdsandmV2JuQTBZTkp3QzBleDc2VXVlaEU5RGU3?=
 =?utf-8?B?d09LMURFb2JqRTBHNStndkRlVHNGRlN0aXg1bDdVRVFDNEdoOTZGSGRra0p1?=
 =?utf-8?B?YjNGa3Yvc1lxei9kWVVGcHVRbllJWmdwV3BGTzFpaEs5T2xKd0hNTTgyVGZY?=
 =?utf-8?B?Y3JxTTI3NzVuUFY0UE1PcVZMQXhybTdheTRvVldxalZUU1BTTUpVdm9pMjNm?=
 =?utf-8?B?MDUxd3dQRXJjTFdyUit2Y0JlRDhZN1BWMXYwYmV4MzM1SUo1SW5zMXg0Vm9N?=
 =?utf-8?B?OHIyZzY2VTQ3ekZhWWlPTGJtekFtOVVDRDAxZmo1eGlTOXJ1Z00zZHFaakEy?=
 =?utf-8?B?R2RORENJbmtIQ252bnMwZG1leGxnamo0TG9uclhGOWR1NUlDVTZWUldvUDVU?=
 =?utf-8?B?VklidXJlNXlFeTY5OVJyRjN3ZVRDbGJicExBeHNEQmlFUDh5VUtqK283MGt6?=
 =?utf-8?B?OUc3YlBJYkRlUDFacHFrbHoyY1h4ZmxGVFdqSG5HT3d4TXd3UzZNZGFuWVF6?=
 =?utf-8?B?MEhmKzRZUlBLZlYvN3BVMzBsWWFmSmFQOXFIS0hFS1BEcTN3QnE1MlJRZit3?=
 =?utf-8?B?djY2R2dEaTRKWCtoblFLTFBGRVNpLzJnZWJXMGsxSnRhdUorZlgydWNIQWlo?=
 =?utf-8?B?bGx6aUFwcnVmaXRXZ2k0bmQzM2JvM3ZkZVZJeWFRTWd0S2JCK255cTMrK0sv?=
 =?utf-8?B?cE9za0hYWXZYaDBuVW5lRytPWGxlNjBQRm5TTlpBaGVFZEVVZHd3dlkxYmFu?=
 =?utf-8?B?TTBTaVRzbWZUR0N2YmNiWFEwMEZmV3BjM0tlUDFSOWRNUVllemtuZ0RKY21I?=
 =?utf-8?B?UE1xQ3NuS3BFVXkvQ1NESU82TXU0MFlyNG5GekkzWXR3bHM2eEJoMWFhMm5j?=
 =?utf-8?B?WkExRkM4VmRPWW96SEJVbHRUdmZ4ck0ycE1VRlhWR1hxOWFMRW9SQT09?=
X-OriginatorOrg: siemens.com
X-MS-Exchange-CrossTenant-Network-Message-Id: fa848164-5dd7-40a8-abea-08df59d16a47
X-MS-Exchange-CrossTenant-AuthSource: AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 14 Dec 2026 11:00:07.6967
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 38ae3bcd-9579-4fd4-adda-b42e1495d55a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 3KK57ecAkxtTMGN46e1+Tj5UU79BUJqgYFRjNe2wHTdyJYDYnXMXB3a8xwZ0lfDMY9AJ5rD9Dxdr5wvIm4Rz/Q==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DU0PR10MB5388

On 14.12.26 09:46, 刘杨 wrote:
> Hi xenomai:
>     When RTCAP is enabled in the kernel but the system does not load it with modprobe, we observed an increase in task jitter on the Intel E3634 platform. After applying the following modifications, the jitter has been reduced to some extent. Is there any potential issue with my modification?
> 
>     kernel/drivers/net/stack/include/rtskb.h | 8 ++++----
>  1 file changed, 4 insertions(+), 4 deletions(-)
> 
> diff --git a/kernel/drivers/net/stack/include/rtskb.h b/kernel/drivers/net/stack/include/rtskb.h
> index 66c437277..e476b18aa 100644
> --- a/kernel/drivers/net/stack/include/rtskb.h
> +++ b/kernel/drivers/net/stack/include/rtskb.h
> @@ -782,11 +782,11 @@ static inline void rtcap_report_incoming(struct rtskb *skb)
>  {
>         rtdm_lockctx_t context;
> 
> -       rtdm_lock_get_irqsave(&rtcap_lock, context);
> -       if (rtcap_handler != NULL)
> +       if (rtcap_handler != NULL) {
> +               rtdm_lock_get_irqsave(&rtcap_lock, context);
>                 rtcap_handler(skb);
> -
> -       rtdm_lock_put_irqrestore(&rtcap_lock, context);
> +               rtdm_lock_put_irqrestore(&rtcap_lock, context);
> +       }

This would create race condition where rtcap_handler is read here as
non-NULL, rtcap_cleanup is running in parallel, voiding the
rtcap_handler and unloading the capture module before this function
completed.

But we can optimize the configured-but-unused case safely:

read rtcap_handler
if non-null
    take lock
    re-read rtcap_handler
    if non-null
        run handler
    unlock

Jan

-- 
Siemens AG, Foundational Technologies
Linux Expert Center
