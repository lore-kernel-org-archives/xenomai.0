Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.162.53
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796112471;
	b=rIueOy+5AnTZ2vmPE1suPrxq2z0LcUMttHiWz6ira2fYYXrMCd+9WLMnt4sZawl+YV2v
	 7N5/RgNSWZS6RHtvR5b8KEyLlCfQ/POCAaJ1tDrupxa3SEb9bNbkE33y54EKilV9CCX2m
	 GqKm4vwcHuJ+KL1BW285HVvbp4Ii8nX1TCLSTqNWgmBqmivLVNQZgcuM1A6ULpbNYVuIo
	 YhiYKRlAx3NE7R2TO4R1xipH0feOxZ2BI/q6pdr2EQfNaZe2xNeLeVeCVQuJ2h2p4TWMP
	 m9wK9A2fH3Wi6vri4l++YzAfML7Kw1Y5DayU59U0w2jPPuUCVK0UU1O0ZvixBuuNluQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796112471;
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
	bh=Clynl8bqv0vVsEXZ6QRIswferkjQFQLvYtnSLU4Bkcs=;
	b=l3uYowzL5od8tvcbVnwvMtRfxuTh0KVpqaqxLZzV/c1wsXH8MfykKNyMfvdmReYytfIj
	 CWCxJjmKm0oEerBim1xinu5MbtfnChYZEJfLx00nA3g+1tX5ey0jJVbXDR+BPEe64thay
	 XZxPb9hQP1xtKfKQZ3la3LqSQuZe6y25UjjIewxPt0vgnhj1Ph4K83c1XPavY7f4rRNfu
	 9VltbSOKpFEp0wc/OUTw8ahskqAPg+QlO2dhgJLJn2cFg1/okgJ3o/XF/S/2QI5gKvrNu
	 r9xUpp5RXus1RdKRhN6PlqWqpr8ia/Efe78lLyE6MFdra6fAyZ5g9hN/YDvfNq64D3Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=siemens.com;
	spf=pass smtp.mailfrom=siemens.com;
	dkim=pass header.d=siemens.com header.i=@siemens.com header.a=rsa-sha256 header.s=selector2 header.b=Mk2Xnwl+;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.162.53
Received: from PA4PR04CU001.outbound.protection.outlook.com (mail-francecentralazon11013053.outbound.protection.outlook.com [40.107.162.53])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 957FB606A336
	for <xenomai@lists.linux.dev>; Tue,  1 Dec 2026 08:07:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 957FB606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=siemens.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=siemens.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=siemens.com header.i=@siemens.com header.a=rsa-sha256 header.s=selector2 header.b=Mk2Xnwl+
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=TccxGHbO7IcNcX8Rec2cNestauFrozCDHsFn1B7taW13cxFTu2+yxAMRup1FemCfQVghYHnhglxoBu1J62kWBAWX/tLKxxHVI/VgQmMeKtUmITvp6r4ipDr8keNfnawInELvKZAlWNncoPWtU8L2sMLAfp0fPDWUZCIjxkQgilRrOWQt3aIIvzKli02sgljt4hTvXK+1Gn89Sywk0kyNHc3D3WxS1EZ8B/W2iaJMlnbTRs8sXgIQPQ3LzwLIHMP+55aTQtmXRUEVcFdiMcB4T0PDoZciwFzECelB45pyhjqhfX4FXJaUgkXTi2RUwWujaZv7IS3rHMkw4Z3/C1qbHA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Clynl8bqv0vVsEXZ6QRIswferkjQFQLvYtnSLU4Bkcs=;
 b=ysWVsy47eB4RJqdy3syFWFRYtw/xeszxPDue/nQYE0Nzecg6E1TDnfGyQ+3IpENC3F5zdgDRMWT/4mX6inr7RgKlQCAUo4osn5fQkqRQaHalje0WLkPGwZ15d/BmvWGjAh3m/aCKhbkl1SPgXgpD4zKe7qpRComDUd8amkd9377HY1u+iW4hiYgcxeaj2kTDyFWJAcapmqUOt0sZCr5xRyQDkGK2avTX48KF36jcETEFWZ7ZaC+0nRZdyiJnPA0rVbbuRMk3Md1G64JsGDZ1YkqR4Bz6Mk0C6cXRGSwkg2rTWzg5rPDM3qSar+bFtbiXKnMISnDQfNusgUxSAkWKEg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=siemens.com; dmarc=pass action=none header.from=siemens.com;
 dkim=pass header.d=siemens.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=siemens.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Clynl8bqv0vVsEXZ6QRIswferkjQFQLvYtnSLU4Bkcs=;
 b=Mk2Xnwl+26KgoeLWpleUdTiL1U3DCQHxgJeyUBS9hFXK3ZZq18FTnf+rZJ6DuccZMlYnnhwdPV3rwSZW4iYucI3tUCX5UixFwp/2VB84IkmMXC8/HAvRkZxwHoxv6FP+KsRDxvaTETEvCRs0QVOVaWpqjvtHxDx6mPLEsio1dlV8/oj9mWb8y0juFA4N72tpquEG8jc0xCLolQGFFdZHNPPs/Hjl+yfybbjarW3zBUUtsBkQ3mWpbNVRx7/Ks7U2MsyBEicqtKcsx3o4blS0cFbGuZa8nOIojuYa6EyUdXf/kmRGYBTrhArVuZVHcBSy+nPuZF4nwoqWON7AnVDTGg==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=siemens.com;
Received: from AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM
 (2603:10a6:20b:785::10) by PAVPR10MB7404.EURPRD10.PROD.OUTLOOK.COM
 (2603:10a6:102:2f8::7) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.9; Tue, 1 Dec 2026
 08:07:37 +0000
Received: from AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM
 ([fe80::fbce:789a:27cf:d1e]) by AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM
 ([fe80::fbce:789a:27cf:d1e%5]) with mapi id 15.21.0688.009; Tue, 1 Dec 2026
 08:07:37 +0000
Message-ID: <6017b069-9519-47ca-887f-602b7ccc612b@siemens.com>
Date: Tue, 1 Dec 2026 09:07:36 +0100
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] arm64: dovetail: Allow for fixed-up undef user traps
To: Florian Bezdeka <florian.bezdeka@siemens.com>,
 Philippe Gerum <rpm@xenomai.org>, Xenomai <xenomai@lists.linux.dev>
Cc: "Kowalsky, Clara" <clara.kowalsky@siemens.com>
References: <5e9c444b-2c99-478f-9340-a7a19369168d@siemens.com>
 <7a8b3975d327d77b63c59669d1a1c2e9040ca7bf.camel@siemens.com>
From: Jan Kiszka <jan.kiszka@siemens.com>
Content-Language: en-US
Autocrypt: addr=jan.kiszka@siemens.com; keydata=
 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
In-Reply-To: <7a8b3975d327d77b63c59669d1a1c2e9040ca7bf.camel@siemens.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: FR4P281CA0114.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:bb::15) To AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM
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
X-MS-TrafficTypeDiagnostic: AMCPR10MB992291:EE_|PAVPR10MB7404:EE_
X-MS-Office365-Filtering-Correlation-Id: a16cf502-29fc-487b-3959-08df4f822980
X-MS-Exchange-AtpMessageProperties: SA
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|366016|1800799024|23010399003|55112099003|10067099003|56012099006|261102123227099003|11063799006|261028144727099003|261009223027099003|261021123027099003|261021121427099003|261026121527099003|261022105027099003|261026140227099003|18002099003|22082099003|4143699003|6133799003;
X-Microsoft-Antispam-Message-Info:
	IP656uvkTTr9Y+uN4uGGpze3PJqUj+6rQd9bHdjyIMFGob3G0Yzgjh53SCyDSHsH6oGItGxGbliQFCatqW6QGgtYyBdp79o+ODAbUlVCb9ufJJr5sFl6HeJL+wWPZO3pZLvjK4JwnRzNja9di6whtzYE5BJTwOqXg3xLtEe07tyLpssALjzRMbC5pk6/+I6sMFMxW8NIASBrdYP7mBFBdd5gy1pLAFfVTtx2utT6x+vVLINFmyIoCX8fRe+wP/qdLrDbOtURjo7hvGAHqNPKvHXcA00gJgAKW+4u5R/fB/Z6T8hzz7+mvIUDyIrSHbRmCv3C81dP3M3G13+ZnGuMu8e3XzOXZzCAiGNOAvkSWunvyhVoNZeLDQo4WGyytq3e4LjKQllNx8uBXJpTMpw3S/PoKGQD5MqGGryeyUZNO5a59bJoMplK03GKL/47BXKEVv9dWxVRK6TXDTfMIkYTi3mly6wee7SDQPQhmEWiZiGaQZhtKwvTW85mI0ALsBWpkbAawYLX3wps92dnZXcK9TO7AnEzcIfJiKxvO078sdpH73wp84S3PtSw2qQXe3Kk+nTIxZiD+YabTfW0HFyZB0ppnpGSMA8L7eVKZfwSY7p7WOUKLf9HaNa2Yodmyxq8lOMw+rGof+dubJb05AcjVuJFDQw/UxtXsIcu4E92E80=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(376014)(366016)(1800799024)(23010399003)(55112099003)(10067099003)(56012099006)(261102123227099003)(11063799006)(261028144727099003)(261009223027099003)(261021123027099003)(261021121427099003)(261026121527099003)(261022105027099003)(261026140227099003)(18002099003)(22082099003)(4143699003)(6133799003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?cDh3U1dtRDlUd28zMXAyRllZRnpacStjQzZHYmZNTWNiV2YwZG8zM0Fhd1VJ?=
 =?utf-8?B?R3NzTmJoanFoKzRUaWt5RnRYOUlOMUt2bXlzdThISUlaQTZlUkIyRlIyV3Jh?=
 =?utf-8?B?K1NxTEorcktTWjFMTkJRbjM4NUYyZW5wdjlvb2ZPQ2I0WjlFNDJYM3ZKUTdk?=
 =?utf-8?B?bDVQOVRjdG5lb1pKNGdBVmk3cllKeUFGckNXWW9ET0F1VnVqWDJXZFIyUjZT?=
 =?utf-8?B?YW9DVHFvYUk2WG96ckVNVzNUTEdWM1dEdlY5VHhzb2hJMnJBSkVNZXlIRm9T?=
 =?utf-8?B?SDJ0eGZUS3k2ZFE0WldScGh2aHdMUDVQQ1FHOXA0ZitTT2F4RHcvVFVxL2NB?=
 =?utf-8?B?NjI4ckJ2L0EwaDhMMHB1aHpaRkxCY2RMTXJvUzdaSXRVcE80RVYrbjJsV1Vn?=
 =?utf-8?B?WHdKcjVlcDNyRUdlWERJNVRaNWtyRWVBS3FuSDVmOTVCMSswT1hnd25qL3Rw?=
 =?utf-8?B?SWpHT25VSzNwN0k0eElVUUxrV2I2R0kvNHlvTk1DRy9QYi9hU3FKVEtsTkxB?=
 =?utf-8?B?SUJNVllCK3Z3YmZrSm5Ld2VYWkR3cGIwczVTK0hMRzRrT0lCbXo0RlB6d3l2?=
 =?utf-8?B?Wk55VEc1d015cXpESlZ1OGxibW1zWkcrOHV5OVNGMnVDeVRXUzdNY0l5a2FJ?=
 =?utf-8?B?N2lHVkNaTFJhclMwWU8yd3kyM01JKzVpL05tVm9mV1NKeXB0L2NuU0RVdDE4?=
 =?utf-8?B?NnFBRWhjTTU3bWtOeThRbGJ2TFh5bytTYWczRDkxN0ZkQ0k4SUhYZTlzaFVm?=
 =?utf-8?B?RHFXS2RKQTFNSm5PZG1ieHVZNUJvRnVmOExPR01NYzFmT0hzN1ZXWi9MS1B3?=
 =?utf-8?B?WCt4UHFBVHRBejY2TXo2QXJyb1RyeC9CVU1UNVpxWnhOQUlISExQWHAyRDJw?=
 =?utf-8?B?SzFUc20xb1p4RHdPdTRhUENvc0h3TmY0bHhmNXJPOGtKbmZJZE5oTGg5S1pv?=
 =?utf-8?B?aStSUW5Na0NNeGhrc3BHZW9qcTdZc1MwdlpEcnlGRC9zTVltSGxDMHVWeXVJ?=
 =?utf-8?B?R2F2LzkzZUlDWTZXR09yNDZzZjlJcndQWmJYWllYMnM4ZjRIT1pqRkhKUys0?=
 =?utf-8?B?dC82S09tOWVlRmlZL0pzVVY2ajkwekhCY3VNUng3eHFpRUNwTG41N3RuZk9p?=
 =?utf-8?B?ZytJczVVaFRKOXVZR21PM1FnZWQ2c3RNejdoMGpxWG42dVhrRjVuV3dHOElK?=
 =?utf-8?B?d2tBS3pNTjF6eVhrUG1aZlExbjU0L2lwaEVxbTMwQUthSWlrc0E5S2lLeUVI?=
 =?utf-8?B?ek9DeXE3TlpqQzR4dEJaYXVINy9ubTM0b2FoVzVEd1NmWlM3S285T1JmZktK?=
 =?utf-8?B?ZjdHUitIVEd4L2pGRkgyZmRuTVMxSzEzSVFUOVNxcVppRHJMZ1g3NXBYMGE5?=
 =?utf-8?B?NmVUaWxESEF5NzlWNXhLS3R6bzRVcGM2T05lOTlNY1lFaWZlMGc3L2QxZFRC?=
 =?utf-8?B?UUlWZlBMRW9hSjVEYXdEVlZhNHpPcGpkUi8zVTZLazYzc0d4Y0J6OFVSWlAw?=
 =?utf-8?B?WUVERXlzMFp5Z0QwTkIza1hMcXJlR3ZaR2RUNEZwWDA3bEppclRUdDBzL3By?=
 =?utf-8?B?R2NhNitpQWdEMExrRzRhMDhwaGdpS3N2ZEorZlJBeTJyUXp5UFQrZWpQcGVm?=
 =?utf-8?B?dmkwTWZ4T1c1STNqem16NUFoS0ZyUFhPS0xuOE9MYmhaTzFBUms2VnVIVjJp?=
 =?utf-8?B?b2M5N2h3NXo3SVAxc1lVUzlGbnhaRFVRQ0hNOEhDbDZmeWxJNkR6YUlvKy83?=
 =?utf-8?B?OU5HbUFhR0dlejIwbkZZNXNSVWpBWXdqTUM1SzcwREtsYlFjRmFwVEQ3b0FM?=
 =?utf-8?B?RXhTekFJM3RaM2lManJRK3g0TWN5YVVKUUlBdXUyczhkQkZiOFZiNGlPeWVX?=
 =?utf-8?B?Z3h0SG0zWW9vT09iK2J6dkNqZFVwZXA2Qnc3MFhTUGpVclYvbmtYV3lQcEVF?=
 =?utf-8?B?emhIbHFWc1IyUWtzU242d0J4SnNlK0FnUVBwQ0paVVo1NDUyamQvQ1FvQXla?=
 =?utf-8?B?Qjl0Q05PV1JVQTk0MURPQ1RyV3VmeW9hbSt1WXVER21hRS82QmZrU29lWWc1?=
 =?utf-8?B?Y3VtZk8zYllqOTk5dWIyNHZWUS9vanhuZHdDcmVpOEtUVHIvOS8rcDJiZ3pn?=
 =?utf-8?B?UEliOHgzWVpGUFFDbWdIZi9sSGJMemVBQ3pWVEV0VmxKRUhtTXdRLzgwY09I?=
 =?utf-8?B?VjJhYSt3eGpPODFoZTVJbG1iL0ZJUDlTTnZFMEpQeXNLT3VKOWx2dVFkZFFM?=
 =?utf-8?B?eXRCZzV1Q1ozL2xLUmtqakljVEVBenhqNzVvbVh2L2lnbXVrNThYbkN5a3pE?=
 =?utf-8?B?cDBwdm1lSFF4TU1ZUjBiMmhlVHAvS3gxdzQyQjJkazE1UG12WTBiZz09?=
X-OriginatorOrg: siemens.com
X-MS-Exchange-CrossTenant-Network-Message-Id: a16cf502-29fc-487b-3959-08df4f822980
X-MS-Exchange-CrossTenant-AuthSource: AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Dec 2026 08:07:37.1431
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 38ae3bcd-9579-4fd4-adda-b42e1495d55a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: VSfD8wGEB5Vr19j754oE2qXlzAgDEemW3TfgZ3CljQqFTn7Kcu+vTsF3K8Y+897WxJEKeyyCVl7ynmUbH8VK/w==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PAVPR10MB7404

On 01.12.26 00:10, Florian Bezdeka wrote:
> On Mon, 2026-11-30 at 16:22 +0100, Jan Kiszka wrote:
>> From: Jan Kiszka <jan.kiszka@siemens.com>
>>
>> a26701e265e51 added an early return from the arm64 do_undefinstr while
>> the actual interception happened only later in the function. The LLM
>> suspects that this hunk was actually meant for 32-bit ARM, but there is
>> no prove. ca33f993e tried to complete/correct the arm64 trap handling,
>> but missed this wrong pattern:
>>
>> mark_trap_entry assumes that there is no fix-up possible and actually
>> BUGs if it is attempted. That makes running_oob is pointless. To permit
>> a fixup, we have to use mark_cond_trap_entry, and we must return
>> immediately, skipping the mark_trap_exit call.
>>
>> Signed-off-by: Jan Kiszka <jan.kiszka@siemens.com>
>> ---
>>
>> The LLM noted that 5.10 and 5.15 are inconsistent here and said that 
>> 5.10 was bad but the actual issue was mark_trap -> mark_cond_trap.
>>
>>  arch/arm64/kernel/traps.c | 10 ++--------
>>  1 file changed, 2 insertions(+), 8 deletions(-)
>>
>> diff --git a/arch/arm64/kernel/traps.c b/arch/arm64/kernel/traps.c
>> index c4b29129022fa..306907ece8e33 100644
>> --- a/arch/arm64/kernel/traps.c
>> +++ b/arch/arm64/kernel/traps.c
>> @@ -457,14 +457,8 @@ void do_el0_undef(struct pt_regs *regs, unsigned long esr)
>>  {
>>  	u32 insn;
>>  
>> -	mark_trap_entry(ARM64_TRAP_UNDI, regs);
>> -
>> -	/*
>> -	 * If the companion core did not switched us to in-band
>> -	 * context, we may assume that it has handled the trap.
>> -	 */
>> -	if (running_oob())
>> -		goto out_exit;
>> +	if (!mark_cond_trap_entry(ARM64_TRAP_UNDI, regs))
>> +		return;
> 
> Ha, just learned that the co-kernel is able to handle ARM64_TRAP_UNDI
> from the oob stage completely. That's the difference to the other traps.
> 
> As we are entering over EL0, we don't have to check for user_regs().
> 
> But what about EL1? Seems we have a co-kernel notification on arm
> (__und_svc) but I couldn't find the notification on arm64.
> 

Internally and at Richard's customer, we are using OOB trap handling on
x86 at least. But ARM and ARM64 are not fully enabled upstream, or at
least fully tested. I'm pretty sure we will find more corner cases if we
dig deeper or let the AI do this.

Jan

-- 
Siemens AG, Foundational Technologies
Linux Expert Center
