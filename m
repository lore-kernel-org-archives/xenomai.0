Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.130.49
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797493805;
	b=BgLa82sb8skFGb3nH0Ajos1DKOj8zbzFdmN/CDUGD5bvFnXzXSAVctYLgWIrA7KLxpAS
	 5UFfzXgFpKGWPYXjJmGRus26tYvp193X1bxcCtnoSW5xbN9b/bdWBhX75e8HFyWbsE2LT
	 0IVacbj8283yeM/yLY4oWVvBUvQiYEi9UvFNLisW1ru0lJpDbyzOOXIMa1f3ESfXlYTXR
	 QAEoAS4wJO7giU3ZGVUDdLbwuQ59MAvGAC5UGmSludK18c3guy/8j1Soeox3e17ie2fmo
	 DlF81aAE+dTs5KzVo4jkD7KRaqFwRm1LGNbvRkezYNdHnQRznBBL6S9PWu05vCMLr8w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797493805;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Message-ID:Date:
	 User-Agent:From:To:Subject:Content-Language:Autocrypt:Content-Type:
	 Content-Transfer-Encoding:X-ClientProxiedBy:MIME-Version:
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
	bh=3Mh0ueyo7+2exUyUvZnU1yEFyy/xcCgcX63tIJDr/8I=;
	b=IZ3VQM1ob17HZSsKHpIrsmip5K7j09dA+KW69kyIqxk7dvIPo9VCz3uHZPsFXlliAeWD
	 MECtnByhcOQ/I4uh3o4ySNcAJ8+JCOD/hdKu7mZa+YSnhzB7UxdvmqFGHKjxTxwmGqQM/
	 e/CdPoiNlI9eMJKwmBWPSnewFnoSnTjW94bfDkmQ7IqeV+VNLux79Fr7f3NSMOngrcwsO
	 Ezrp79pyghUeAjunFAH07MS0LFJYR4A9MNimG+2T1blbEiS+x9Tcam3FXud6yBzDfsGtU
	 hXAKyD/hFaRgy9grEongaf3yH4eOWpMATfrLEwmTPGYQjX3JKey9EkQD+vcLh79pIzw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=siemens.com;
	spf=pass smtp.mailfrom=siemens.com;
	dkim=pass header.d=siemens.com header.i=@siemens.com header.a=rsa-sha256 header.s=selector2 header.b="u6Kf5Y/d";
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.130.49
Received: from MRWPR03CU001.outbound.protection.outlook.com (mail-francesouthazon11011049.outbound.protection.outlook.com [40.107.130.49])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 54C96606A31D
	for <xenomai@lists.linux.dev>; Thu, 17 Dec 2026 07:50:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 54C96606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=siemens.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=siemens.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=siemens.com header.i=@siemens.com header.a=rsa-sha256 header.s=selector2 header.b=u6Kf5Y/d
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=DnPlSFVZ5Km3bESVIdbegdPucDQ4DugZ2V6ixZv5drWiaRkLZU3HNPBKX52CDiC7pP8C6HlXbTX1Io0S4zP2HK312phkK+Jqb2yMFYHMdX8XQMHaTXEu19wK8PIlLr1eytO9zJPHrRd1b6EJAFQbC/wNtC8b+wFXPXarMQL6o0rRSGjMqsxfHdCKEdlQV8vtwba6PWXr4z7mVhBuU7yRBJNTGfr8EzQzlgNCezMTbUSMnwYdLAHL2fXWIH1he8S1v+KH5NOt7UA8o85Pgb58ZfDHkIeSIR1nLdS5pAzTQ84DO55ltkBh1cuvUC7qPIcAXRrDinLztibhk82a9vieyA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=3Mh0ueyo7+2exUyUvZnU1yEFyy/xcCgcX63tIJDr/8I=;
 b=ejlrxmRVhScwK8puCO1B3IMCedkBrGvIw6LYXSmkIa5SilTEdjNqBoXAnbpQWs8o/jaSkoRUEPKVlqWod7EVn5mkjv673SAKikk/8UqVP+isD0OcW0J7Ys8DecxxxbfVESec2+hekQnYVRsdKwNFZYlWIvPNWOHzxFQ/JkqllPJMvFc53Lz62upcQa8RzVbji4qn1xbXBCEsME00fSQT28lhUJ0x8rIVdUO1aEL5aiNzfH8uwSZ9ZboamXTiJ3K1gDRogj9YNDKhMCuXa3/c0LhNqUrgESDUBcGmekAPxKnCZaSJvMBpGT8bysDZ2lLmUq/jsnw7LY/O0KRzTAnPwA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=siemens.com; dmarc=pass action=none header.from=siemens.com;
 dkim=pass header.d=siemens.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=siemens.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=3Mh0ueyo7+2exUyUvZnU1yEFyy/xcCgcX63tIJDr/8I=;
 b=u6Kf5Y/dlrYpOPyNUzlrl72ewFJPK7EOeJR5q6BKIY84XuVwECZhhZ6qJO8kD9dy8EGZGS6nY95fzZDT7HyMbiZ7dzZDFsPYQwGgwNbLpAL0HFL8Dt1mQ+gpqtbOtPnzwYTTtkvYsVmcCWRRDW/BeS2QD5ZqyuWGs72LSNXvvN69SsxemtNIULz01iFa/UdGgRA4h6EAOjbhPAZ+x01+4VwjXsRn9sjgh/vn+z/YVGApu2KZSug70x850uDu5AsO4WNQRVz93YJzm8SqLblHvuXNgTgR5mv6J5f1cS+H/73sA20tvRRbF37/hHILba8uQvAHOiYnZdqvLZyXw8mPlA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=siemens.com;
Received: from AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM
 (2603:10a6:20b:785::10) by DU4PR10MB8515.EURPRD10.PROD.OUTLOOK.COM with HTTP
 via P2P; Thu, 17 Dec 2026 07:49:58 +0000
Received: from AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM
 ([fe80::fbce:789a:27cf:d1e]) by AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM
 ([fe80::fbce:789a:27cf:d1e%5]) with mapi id 15.21.0731.005; Thu, 17 Dec 2026
 07:49:58 +0000
Message-ID: <b2877a75-ce72-4092-87a0-4effefe75530@siemens.com>
Date: Thu, 17 Dec 2026 08:49:54 +0100
User-Agent: Mozilla Thunderbird
From: Jan Kiszka <jan.kiszka@siemens.com>
To: Xenomai <xenomai@lists.linux.dev>
Subject: [xenomai-images][PATCH] Retire 5.15 kernel
Content-Language: en-US
Autocrypt: addr=jan.kiszka@siemens.com; keydata=
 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
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: FR4P281CA0340.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:ea::19) To AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM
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
X-MS-TrafficTypeDiagnostic: AMCPR10MB992291:EE_|DU4PR10MB8515:EE_
X-MS-PublicTrafficType: Email
client-request-id: 5f01bf2e-773e-4377-9d69-7d5cec8c259d
request-id: 2c448e63-19cd-494f-15fd-08df5c125947
X-MS-Office365-Filtering-Correlation-Id: 2c448e63-19cd-494f-15fd-08df5c125947
X-MS-Exchange-AtpMessageProperties: SA
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|376014|366016|10070799003|1800799024|10067099003|11063799006|18002099003|56012099006|55112099003|261028144727099003|261022105027099003|261021121427099003|261022075727099003|261021123027099003|261026140227099003|261026121527099003|261102123227099003|261009223027099003;
X-Microsoft-Antispam-Message-Info:
	0zkRsu49L45bfWwrBHYUKLVNm4Qh9N3zqMXBr6+SDbk8paaVPEwa1zf+2l434Zv4f8oDvGtyBmruNUN1lH7R7c212bmIiUzmEnEzt0evS1ygoj/C9G58spulTo1rWQxztcLPO3eHRbTXbPXH0rKNoza8LY1+gdAkECCRu+XwWum0u4A1Noge+HcOQkzqINMDYxfBgGi1e6IGrLZBGtLGaNPAktGkNsqYgdbhyi4MC5hW0VvL7aqlPuq1moeOpuklPrA22Sc4YyCmUAVCs2OFaNjsdygaQs47LnOQaBJl9CpUWKoLbutX9OZcQP2zGq2JWUJiqUbeNr7uRmqrxu9TKYpVBG0koMBPjsSpmX858G1QesoqILpBX8ucss8nQAcN5F7fWo/jiYQyX8IA6D3fJ4qPDfp5Tz3oHnQkkrZfpye8193T07XMhChjI3Lxe+zTjTQFUDSYzySKgA+mHdnK4PrSpllI7sHutQgv6Rg7k+dssNmzmmSCcgrmDWglVa6jwZwAIhpJxTYpJVBJ4QOL2jZk3Ae5rrfYIa2KhKR02xrvGYV7UnGHoHObcia8BsS5bllPhHHu7oWb3GfjDwt3QpwjZ1arFgjxygw7FDv2juaKG6TWfCj3aOKhdNu8XYebZCM2cFCdt6ct3XxcNj+hkjHMkGw0tkrXXuzwzjAA5M4=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(376014)(366016)(10070799003)(1800799024)(10067099003)(11063799006)(18002099003)(56012099006)(55112099003)(261028144727099003)(261022105027099003)(261021121427099003)(261022075727099003)(261021123027099003)(261026140227099003)(261026121527099003)(261102123227099003)(261009223027099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?WFR0UjdYOTBzSityZkhIS244bE5FbFFVOWFrU2JZZWMvSXpCcXM2NW1DRk5T?=
 =?utf-8?B?QWNISUVDM0x2QnZBWERIQy8xMHFoM3kzWWwzQjc2VUVlaGFzK0pqSEJ1SHB0?=
 =?utf-8?B?Nkg2ZnU1MHM2RFpaa0VaSUQrK01MWWxhSnk4ZWJtY0VxS0JYaHE5bm5UMEoz?=
 =?utf-8?B?a3pvNzNpTlpRb1lHOWtOT1FTQXRYYnpqQ0dUcksvOFlSd21INWRoZzF4enI1?=
 =?utf-8?B?eERYcWttSTV3aTEwcm9kSUtvcXZrSGtTTlp1ZzM5alVMVmZGWVBwSEVpVmVi?=
 =?utf-8?B?TUUzRFZFKzl3ZzNoNnkxaVNFQU5WMFd2ZndhQVE5bVpZTVhsRy9kRHVxdzVv?=
 =?utf-8?B?b3VRWk1rUzd1YlFUWGNQc0g4dkxGV3ZlOWpYNWR6a0lHVGoyZ3FtNDRPK091?=
 =?utf-8?B?TDRJaENhb2NuUjdNbnV2dTdzTnNnekVpdlczMVlnSitBdTZRdXpReFlhaFhV?=
 =?utf-8?B?VlliaTBvSkpRb2hoTWIvbWJJN05QWFdOZnY2QmtXaFBYblQvSHRYb2puemxP?=
 =?utf-8?B?MFRIZTNZSnljQ2VlNzdVTzB5SFduM3RqMTYzbEVaakRSbEs5S25oUjA5a0ln?=
 =?utf-8?B?Y2poaEgvekdnWGN3ait4bmxhVStaS2lqZXRTa3A0QlJiSFVaNU9RN0taTSt1?=
 =?utf-8?B?QkQxZzFORmhXdjg3R3B2NXQ3Y0trV0xyUWt5b0JJNHVlUzBSazN0cC9NRkpH?=
 =?utf-8?B?cHordHFtUklIUmdJalJhQU9OQmNNajk3TzQ1YldGWXpaRk4wbjNmSWE0cDVD?=
 =?utf-8?B?UnNzdzkvNUVRa3hlam1nN2R3Z3pYNkZoWkJZRTZtN3k0T09iR2dGd3VPTmo1?=
 =?utf-8?B?aGxmVis3MlQ2VkZXcy95K1lxbGNuT3lTYWNjZTh5UmEyZWg0Qk16MmJlWEFW?=
 =?utf-8?B?RDdNN1FxcVZqZ2hkTDVzZDFrT3ExeVJqZG1FTWtLakFCZmpNcEJlQnVSeXNp?=
 =?utf-8?B?QlZmeVZlQklzUXFoUnU4UUErRExkUENpSkNKNENEWENDTDF5ZTFybUgrTXl5?=
 =?utf-8?B?MWloMDFMclZiK3hmVCt1YWNDZTJkbHhvcWEyUTJMVU1rdU05QUt1RWJJaitG?=
 =?utf-8?B?S1AzcGhBSkh4NHNPN2x2R3BCdnJLVXNQcUdvaSs4emdYcldoMHk3K2VsSyt6?=
 =?utf-8?B?RWFibHJUdXRGbWJBR3p6SmtUeXA4ZlBHTlNLMS9TSGNqSDN5ek9kUWJJb0xX?=
 =?utf-8?B?UkRrbE9DWWJwdEFIZTVzaTBUNzRPanBKUW5MK0I1eUlab1NoQjFPTmVVblZx?=
 =?utf-8?B?YjN3RHFnV2llNURBNmxsK1lJSkVQMVJiVCs0REtOelpYSHo5VndqWFcxbnhu?=
 =?utf-8?B?NWtuMk1FRGFrcGMrcGhxaEI0cjN3azE4OXhCejVpZkdSeG13TmVLU0cwNGJo?=
 =?utf-8?B?SnVEMGFrMmxDN0NkbW1ia1BvREdYV0JQUjE1c0srdjdxNnA2ZURNWVlKMlNZ?=
 =?utf-8?B?MWpySzErMzN3SDJ4dllLUzErTnk1cjNDTkN0clBFWm9vRmxkb3UxckJQaEFz?=
 =?utf-8?B?TXZsVGtaREEyd09YVjkwMHZoSDhMaFFKOFhJTXdsVnVEQ091bTdNQUhEV2dL?=
 =?utf-8?B?Rm9Id2hwaGRGdkZTOEpEZVhYdjIxaktqT05tV2JFZkVGOVRMNlF1VlZuSzdT?=
 =?utf-8?B?a2xRcmdzb3hnYzdaZzFRREtacGp0NEtSZk1wZGFiNDlLM0V5a0RRalpXbnVn?=
 =?utf-8?B?UGEwbTJ6UmdBTkw3ajc1YWtpcUxMZGFMTDR2R2Ywd3VCa3V6dGRoYjE4MWJQ?=
 =?utf-8?B?ZXhJUGhXRjBQOFVnWHMvcWFJQjl0NnhoWU9iY3MvQlhaTkJBVEpWNVZsOFE3?=
 =?utf-8?B?dE1GVDUraE9UNldhQ1pjK053bTd4MDVqaEVleVFHT2gzMlJkUHUzS0xQR2xp?=
 =?utf-8?B?V3Y4Ulp2c3FRSE9SeGZIMUNVK1NLUWltQ0ErZWtZQVJET0lpNVVGcXRaYko5?=
 =?utf-8?B?K1BObzIzS2d6ckxKbjJldmowWUtvM01LVDZKcEwxQnUvUnJxcitsY1JnZVBa?=
 =?utf-8?B?b1lKSVlpeHpKRDhzeTljdWl3dHpiM0lUeC9kd0JoSzVNdWtQMlM5dFhSRmZ4?=
 =?utf-8?B?ckorNlRSOENJdHo2Tm1IQTZVM1R3TzFwdVFmL2pvajh1NHJ5MDJIaGxibGFV?=
 =?utf-8?B?S2dRUlBTbnFvODV2VGt6ZFo4L1BqME1aeWZ5TWFZRjcwdEtpTzRjcHRtNUwy?=
 =?utf-8?B?cjVmdk1oVjV6RVA3OFMwSzhpLy91aFZhaXpXSEdlRDJOU2tGZjVUU3luYlNw?=
 =?utf-8?B?RUNVQVUxNkZPb0ZGajJPaDhtQkw1clkxSG1rRzNqVFJ1NGJnc09XeVI5bTlM?=
 =?utf-8?B?UVpLTVBqRnpjNGl2U0tTVVArWjBUUFd4YUZTL3RrQXFEQ3RSVStYcWFGQS9s?=
 =?utf-8?Q?msDF57aqdi9GI1oDWBbH9Ucndp44yPt/D0E7agjIkQmD/?=
X-MS-Exchange-AntiSpam-MessageData-1: oC6cm4EB8gRAPQ==
X-OriginatorOrg: siemens.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 2c448e63-19cd-494f-15fd-08df5c125947
X-MS-Exchange-CrossTenant-AuthSource: AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 07:49:58.7959
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 38ae3bcd-9579-4fd4-adda-b42e1495d55a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: EvQP3x1lT5OboT1OHhQZImkHQro9DzxXGRo3E2cafIUD8kLoM+n2jom24SeyXPmQO0pAwYDa1DMhoTmms0trhQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DU4PR10MB8515

From: Jan Kiszka <jan.kiszka@siemens.com>

This LTS kernel is EOL, and so is now its dovetail series. Reduce our
support and test matrix accordingly.

Signed-off-by: Jan Kiszka <jan.kiszka@siemens.com>
---
 Kconfig                                       | 10 ---
 ci/lib/kernel/5_15.yml                        | 88 -------------------
 ci/xenomai_3_2_x.yml                          |  1 -
 ci/xenomai_3_3_x.yml                          |  1 -
 ci/xenomai_3_dovetail.yml                     |  5 +-
 kas/opt/linux-5.15-head.yaml                  | 18 ----
 kas/opt/linux-5.15.yaml                       | 17 ----
 recipes-kernel/linux/linux-xenomai-3_5.15.bb  | 14 ---
 .../linux/linux-xenomai-3_latest.bb           |  3 -
 9 files changed, 1 insertion(+), 156 deletions(-)
 delete mode 100644 ci/lib/kernel/5_15.yml
 delete mode 100644 kas/opt/linux-5.15-head.yaml
 delete mode 100644 kas/opt/linux-5.15.yaml
 delete mode 100644 recipes-kernel/linux/linux-xenomai-3_5.15.bb

diff --git a/Kconfig b/Kconfig
index e09b040..76aeee1 100644
--- a/Kconfig
+++ b/Kconfig
@@ -158,14 +158,6 @@ config KERNEL_6_1
 	bool "Latest 6.1 Dovetail release"
 	depends on XENOMAI_HEAD || XENOMAI_3_3_HEAD || XENOMAI_3_3 || XENOMAI_3_2_HEAD || XENOMAI_3_2
 
-config KERNEL_5_15_HEAD
-	bool "Head of 5.15 Dovetail branch"
-	depends on XENOMAI_3_3_HEAD || XENOMAI_3_3 || XENOMAI_3_2_HEAD || XENOMAI_3_2
-
-config KERNEL_5_15
-	bool "Latest 5.15 Dovetail release"
-	depends on XENOMAI_3_3_HEAD || XENOMAI_3_3 || XENOMAI_3_2_HEAD || XENOMAI_3_2
-
 config KERNEL_5_10_HEAD
 	bool "Head of 5.10 Dovetail branch"
 	depends on XENOMAI_3_3_HEAD || XENOMAI_3_3 || XENOMAI_3_2_HEAD || XENOMAI_3_2
@@ -193,8 +185,6 @@ config KAS_INCLUDE_KERNEL
 	default "kas/opt/linux-6.12.yaml" if KERNEL_6_12
 	default "kas/opt/linux-6.1-head.yaml" if KERNEL_6_1_HEAD
 	default "kas/opt/linux-6.1.yaml" if KERNEL_6_1
-	default "kas/opt/linux-5.15-head.yaml" if KERNEL_5_15_HEAD
-	default "kas/opt/linux-5.15.yaml" if KERNEL_5_15
 	default "kas/opt/linux-5.10-head.yaml" if KERNEL_5_10_HEAD
 	default "kas/opt/linux-5.10.yaml" if KERNEL_5_10
 	default "kas/opt/linux-4.19-head.yaml" if KERNEL_4_19_HEAD
diff --git a/ci/lib/kernel/5_15.yml b/ci/lib/kernel/5_15.yml
deleted file mode 100644
index 768200c..0000000
--- a/ci/lib/kernel/5_15.yml
+++ /dev/null
@@ -1,88 +0,0 @@
-#
-# Xenomai Real-Time System
-#
-# Copyright (c) Siemens AG, 2022-2025
-#
-# Authors:
-#  Jan Kiszka <jan.kiszka@siemens.com>
-#
-# SPDX-License-Identifier: MIT
-#
-
-build-5.15:qemu-amd64:
-  extends: .build:qemu-amd64
-  variables:
-    LINUX_BUILD_OPTION: ":kas/opt/linux-5.15-head.yaml"
-    KERNEL_VERSION: "5.15"
-    CACHE_KERNEL: dovetail
-
-lava-test-5.15:qemu-amd64:
-  needs: [ "build-5.15:qemu-amd64" ]
-  extends: .lava-test:qemu-amd64
-  variables:
-    KERNEL_VERSION: "5.15"
-
-build-5.15:qemu-armhf:
-  extends: .build:qemu-armhf
-  variables:
-    LINUX_BUILD_OPTION: ":kas/opt/linux-5.15-head.yaml"
-    KERNEL_VERSION: "5.15"
-    CACHE_KERNEL: dovetail
-
-lava-test-5.15:qemu-armhf:
-  needs: [ "build-5.15:qemu-armhf" ]
-  extends: .lava-test:qemu-armhf
-  variables:
-    KERNEL_VERSION: "5.15"
-
-build-5.15:qemu-arm64:
-  extends: .build:qemu-arm64
-  variables:
-    LINUX_BUILD_OPTION: ":kas/opt/linux-5.15-head.yaml"
-    KERNEL_VERSION: "5.15"
-    CACHE_KERNEL: dovetail
-
-lava-test-5.15:qemu-arm64:
-  needs: [ "build-5.15:qemu-arm64" ]
-  extends: .lava-test:qemu-arm64
-  variables:
-    KERNEL_VERSION: "5.15"
-
-build-5.15:rpi4:
-  extends: .build:rpi4
-  variables:
-    LINUX_BUILD_OPTION: ":kas/opt/linux-5.15-head.yaml"
-    KERNEL_VERSION: "5.15"
-    CACHE_KERNEL: dovetail
-
-lava-test-5.15:rpi4:
-  needs: [ "build-5.15:rpi4" ]
-  extends: .lava-test:rpi4
-  variables:
-    KERNEL_VERSION: "5.15"
-
-build-5.15:beagle-bone-black:
-  extends: .build:beagle-bone-black
-  variables:
-    LINUX_BUILD_OPTION: ":kas/opt/linux-5.15-head.yaml"
-    KERNEL_VERSION: "5.15"
-    CACHE_KERNEL: dovetail
-
-lava-test-5.15:beagle-bone-black:
-  needs: [ "build-5.15:beagle-bone-black" ]
-  extends: .lava-test:beagle-bone-black
-  variables:
-    KERNEL_VERSION: "5.15"
-
-build-5.15:x86-64-efi:
-  extends: .build:x86-64-efi
-  variables:
-    LINUX_BUILD_OPTION: ":kas/opt/linux-5.15-head.yaml"
-    KERNEL_VERSION: "5.15"
-    CACHE_KERNEL: dovetail
-
-lava-test-5.15:x86-64-efi:
-  needs: [ "build-5.15:x86-64-efi" ]
-  extends: .lava-test:x86-64-efi
-  variables:
-    KERNEL_VERSION: "5.15"
diff --git a/ci/xenomai_3_2_x.yml b/ci/xenomai_3_2_x.yml
index 9eb4e12..5da520f 100644
--- a/ci/xenomai_3_2_x.yml
+++ b/ci/xenomai_3_2_x.yml
@@ -13,7 +13,6 @@ include:
   - local: '/ci/lib/gitlab-ci-base.yml'
   - local: '/ci/lib/kernel/4_19.yml'
   - local: '/ci/lib/kernel/5_10.yml'
-  - local: '/ci/lib/kernel/5_15.yml'
   - local: '/ci/lib/kernel/6_1.yml'
   - local: '/ci/lib/compat/xenomai_3_2_x.yml'
 
diff --git a/ci/xenomai_3_3_x.yml b/ci/xenomai_3_3_x.yml
index a64ddb7..07fea88 100644
--- a/ci/xenomai_3_3_x.yml
+++ b/ci/xenomai_3_3_x.yml
@@ -12,7 +12,6 @@
 include:
   - local: '/ci/lib/gitlab-ci-base.yml'
   - local: '/ci/lib/kernel/5_10.yml'
-  - local: '/ci/lib/kernel/5_15.yml'
   - local: '/ci/lib/kernel/6_1.yml'
   - local: '/ci/lib/kernel/6_12.yml'
   - local: '/ci/lib/compat/xenomai_3_3_x.yml'
diff --git a/ci/xenomai_3_dovetail.yml b/ci/xenomai_3_dovetail.yml
index ffb903a..94a38db 100644
--- a/ci/xenomai_3_dovetail.yml
+++ b/ci/xenomai_3_dovetail.yml
@@ -16,9 +16,6 @@ include:
   - local: '/ci/lib/kernel/5_10.yml'
     rules:
       - if: '$KERNEL_VERSION == "5.10"'
-  - local: '/ci/lib/kernel/5_15.yml'
-    rules:
-      - if: '$KERNEL_VERSION == "5.15"'
   - local: '/ci/lib/kernel/6_1.yml'
     rules:
       - if: '$KERNEL_VERSION == "6.1"'
@@ -35,7 +32,7 @@ include:
   # select xenomai config
   - local: '/ci/lib/dovetail/xenomai_3_3_x.yml'
     rules:
-      - if: '$KERNEL_VERSION == "5.10" || $KERNEL_VERSION == "5.15"'
+      - if: '$KERNEL_VERSION == "5.10"'
   - local: '/ci/lib/dovetail/xenomai_3_next.yml'
     rules:
       - if: '$KERNEL_VERSION == "6.1" || $KERNEL_VERSION == "6.12" || $KERNEL_VERSION == "6.18" || $KERNEL_VERSION == "head"'
diff --git a/kas/opt/linux-5.15-head.yaml b/kas/opt/linux-5.15-head.yaml
deleted file mode 100644
index aeca6a8..0000000
--- a/kas/opt/linux-5.15-head.yaml
+++ /dev/null
@@ -1,18 +0,0 @@
-#
-# Xenomai Real-Time System
-#
-# Copyright (c) Siemens AG, 2022
-#
-# Authors:
-#  Jan Kiszka <jan.kiszka@siemens.com>
-#
-# SPDX-License-Identifier: MIT
-#
-
-header:
-  version: 14
-
-local_conf_header:
-  linux-xenomai-version: |
-    PREFERRED_VERSION_linux-xenomai-3 = "9999-%"
-    LATEST_GIT_BRANCH = "5.15"
diff --git a/kas/opt/linux-5.15.yaml b/kas/opt/linux-5.15.yaml
deleted file mode 100644
index c02ad37..0000000
--- a/kas/opt/linux-5.15.yaml
+++ /dev/null
@@ -1,17 +0,0 @@
-#
-# Xenomai Real-Time System
-#
-# Copyright (c) Siemens AG, 2022
-#
-# Authors:
-#  Jan Kiszka <jan.kiszka@siemens.com>
-#
-# SPDX-License-Identifier: MIT
-#
-
-header:
-  version: 14
-
-local_conf_header:
-  linux-xenomai-version: |
-    PREFERRED_VERSION_linux-xenomai-3 = "5.15%"
diff --git a/recipes-kernel/linux/linux-xenomai-3_5.15.bb b/recipes-kernel/linux/linux-xenomai-3_5.15.bb
deleted file mode 100644
index d84de49..0000000
--- a/recipes-kernel/linux/linux-xenomai-3_5.15.bb
+++ /dev/null
@@ -1,14 +0,0 @@
-#
-# Xenomai Real-Time System
-#
-# Copyright (c) Siemens AG, 2021-2026
-#
-# Authors:
-#  Jan Kiszka <jan.kiszka@siemens.com>
-#
-# SPDX-License-Identifier: MIT
-#
-
-require recipes-kernel/linux/linux-xenomai-3-dovetail.inc
-
-SRCREV ?= "v5.15.198-dovetail1"
diff --git a/recipes-kernel/linux/linux-xenomai-3_latest.bb b/recipes-kernel/linux/linux-xenomai-3_latest.bb
index fbd9e3c..4ff71aa 100644
--- a/recipes-kernel/linux/linux-xenomai-3_latest.bb
+++ b/recipes-kernel/linux/linux-xenomai-3_latest.bb
@@ -38,7 +38,6 @@ GIT_REPO = "${@ \
 GIT_BRANCH = "${@ \
     'ipipe-x86-4.19.y-cip' if is_kernel(d, '4.19') \
     else 'v5.10.y-cip-dovetail-rebase' if is_kernel(d, '5.10') \
-    else 'v5.15.y-dovetail-rebase' if is_kernel(d, '5.15') \
     else 'v6.1.y-cip-dovetail-rebase' if is_kernel(d, '6.1') \
     else 'v6.12.y-cip-dovetail-rebase' if is_kernel(d, '6.12') \
     else 'v6.18.y-dovetail-rebase' if is_kernel(d, '6.18') \
@@ -50,7 +49,6 @@ GIT_REPO:armhf = "${@ \
 GIT_BRANCH:armhf = "${@ \
     'ipipe/4.19.y-cip' if is_kernel(d, '4.19') \
     else 'v5.10.y-cip-dovetail-rebase' if is_kernel(d, '5.10') \
-    else 'v5.15.y-dovetail-rebase' if is_kernel(d, '5.15') \
     else 'v6.1.y-cip-dovetail-rebase' if is_kernel(d, '6.1') \
     else 'v6.12.y-cip-dovetail-rebase' if is_kernel(d, '6.12') \
     else 'v6.18.y-dovetail-rebase' if is_kernel(d, '6.18') \
@@ -62,7 +60,6 @@ GIT_REPO:arm64 = "${@ \
 GIT_BRANCH:arm64 = "${@ \
     'ipipe/4.19.y-cip' if is_kernel(d, '4.19') \
     else 'v5.10.y-cip-dovetail-rebase' if is_kernel(d, '5.10') \
-    else 'v5.15.y-dovetail-rebase' if is_kernel(d, '5.15') \
     else 'v6.1.y-cip-dovetail-rebase' if is_kernel(d, '6.1') \
     else 'v6.12.y-cip-dovetail-rebase' if is_kernel(d, '6.12') \
     else 'v6.18.y-dovetail-rebase' if is_kernel(d, '6.18') \
-- 
2.47.3
