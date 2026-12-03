Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.130.3
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796280268;
	b=G3k7aG/dlicmoZtEL1AMuTPDfwVS+JBZS+FHAc+/QtgFTO547/z2d4BR0h27R23t5beC
	 zAuqw/sXnmc6BajCdsLARvQYoV73HXm/4e/U6IetdRnygdwgpjeS9kXMRYEaThzGbYXg8
	 55yKICL/1BcCHBgpgJyIU4xwuTyMrZQ32BlGl2oAKJXNRTifZbTlOY8Dir4BFQyalzKWY
	 1s9Xv16P67mGqtDW+fGokXua88LKsQVivqhomsx1qvd0LI/N3H2AY8VtEa/9RyxKxRGv4
	 8g6/Bk6s5hEv4Mzwdbri9fxgm3HQfwL5QI6sq70AQMuR27+BVMYa2zyfbTLDCq4ZcGw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796280268;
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
	bh=zcpvbGxorEj2fSlBz4P+sWxKb6g6JYt2haJxsZedNHg=;
	b=Xl2XniL3kKIimvs5bW5UoL7kwcJ1FA+elMEyeHtBsbocs69/cnf9ceC1mAQvpAyquTgb
	 jTiG8pUOpU49gp7CXoSpUuIK3g8O9oSjKtYgczUiD5LQO+9GCrQLz1HFOQ5mPYFBNkVrD
	 XaFPkDcH/9dVyqc2PTN0musTLyksjX+NtLnmDyo7eZVLArrWoI4OySDG9FshtKUbpNfJ8
	 nEybtJZGQZCL0Sd3wkwrVfiyyPWb1LNDVgQ3oiwOFGZhu3ac29omAcivsq92aX2yk9Y+A
	 dyOosBzmNpxgZCAJ7Z5huwqEdWFhbk0LgJ0aTD2XSHUt3TC1tOotZpxMSQWDMEQRNDQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=siemens.com;
	spf=pass smtp.mailfrom=siemens.com;
	dkim=pass header.d=siemens.com header.i=@siemens.com header.a=rsa-sha256 header.s=selector2 header.b=Yz7AgE5M;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.130.3
Received: from MRWPR03CU001.outbound.protection.outlook.com (mail-francesouthazon11011003.outbound.protection.outlook.com [40.107.130.3])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B0197606A322
	for <xenomai@lists.linux.dev>; Thu,  3 Dec 2026 06:44:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B0197606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=siemens.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=siemens.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=siemens.com header.i=@siemens.com header.a=rsa-sha256 header.s=selector2 header.b=Yz7AgE5M
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=tQx4zLjwQPGUlbrIFRv/fsMrjj1KrdqQxhdupibwkA5SSoJzeMRln5VG5/ySs/Dj80DxIL6F78A7n9nujoB9qGpRFk5XIy1hl15kf21rMQqBbk/wRo3o7aQyxJrRhHdSjBQzbZPE2hb59BsPlntKmRFBE1XHQwiBCBPwm4pyy/ZIWOjSP7SsKRxIwXQo6FIPXOnLdMBGCL0MkUdL0rryxUbI9zv7S47p219qkQ1zIaWxrAUv4QRp/KinfvP73HSL9Ql/fqF/NGkODgsYUnDQ7gs4myCBQ0Jc9j7AKoFE1ESEtV1Y98ep2nA/eX8ym2/Lh4TWx0s3g+LodmolZo//jQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=zcpvbGxorEj2fSlBz4P+sWxKb6g6JYt2haJxsZedNHg=;
 b=PA0h/FvtdtayiDVt92lSkUdJ059oFdNwSPhE4c890yynlwT9oS33F1Qp7ZynBUB/pGNQOMy75YkbQbjJCd8c5F5tt5tqhZuIC8p4RNRCXDQdkyAr7u3NVUcdwPzlN/dbf7kUfoRlrYQZDH4tKli5ZwKe+5IvATyRlH0g6Rv0J9Hj23Pw3Ey1KwgeOf2fzKrUmsrVO4eyc0HBLGw/W12aT59PBA3ht03tK346OmIvvtf/tIkh3VT9BbKZs5+iZrI7HvCZ4tt9fIVg3nKHaqrh6wFNm1E87laUTKPPs4pZJlQCo8WVXI1wqwtd5XYHazb7Gm4X4tboX0Ls54Q/f/WKAg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=siemens.com; dmarc=pass action=none header.from=siemens.com;
 dkim=pass header.d=siemens.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=siemens.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=zcpvbGxorEj2fSlBz4P+sWxKb6g6JYt2haJxsZedNHg=;
 b=Yz7AgE5M4FGrLImw771xb8vYmUy9B1O1IVjADz2oB5qBHsX6NzqcKy8YPDIo3fto2xwFXJA4xUjMshKmR6kybAtlcgCQ9Pr5kw+9NbVIC7+Hp+fEXQZtvtbDyGM8gJdcov/wRjOTRP791ZrVRUmMkye3qYZTL675vFQammRpnrqn61unqZPv0qyFMZP3Zjy97o3OHwefO/BxrDcyF74ItGUPyHXwelKK1DEv/n+oaM5bo3ESDgPc5We5Xu+yT9daJG3mymG70dZROiXBVaXfMcWbJ4ztJ0xNCVcJEP/oQjbBIKnEHLmpTpvkAJps8c2KcR8z2qshrgiemhLV1akhWQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=siemens.com;
Received: from AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM
 (2603:10a6:20b:785::10) by AS2PR10MB7840.EURPRD10.PROD.OUTLOOK.COM
 (2603:10a6:20b:64e::18) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.5; Thu, 3 Dec 2026
 06:44:24 +0000
Received: from AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM
 ([fe80::fbce:789a:27cf:d1e]) by AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM
 ([fe80::fbce:789a:27cf:d1e%5]) with mapi id 15.21.0709.005; Thu, 3 Dec 2026
 06:44:24 +0000
Message-ID: <5596b1f2-6df7-4556-b0de-e353ae1fc372@siemens.com>
Date: Thu, 3 Dec 2026 07:44:23 +0100
User-Agent: Mozilla Thunderbird
Subject: Re: [xenomai-images][RFC 3/3] ci: run QEMU tests with lava-run on the
 runner
To: Quirin Gylstorff <quirin.gylstorff@siemens.com>, xenomai@lists.linux.dev
References: <20261202123559.582019-1-quirin.gylstorff@siemens.com>
 <20261202123559.582019-4-quirin.gylstorff@siemens.com>
From: Jan Kiszka <jan.kiszka@siemens.com>
Content-Language: en-US
Autocrypt: addr=jan.kiszka@siemens.com; keydata=
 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
In-Reply-To: <20261202123559.582019-4-quirin.gylstorff@siemens.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: FR4P281CA0115.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:bb::20) To AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM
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
X-MS-TrafficTypeDiagnostic: AMCPR10MB992291:EE_|AS2PR10MB7840:EE_
X-MS-Office365-Filtering-Correlation-Id: 748c5e91-baf9-4523-3545-08df5108de70
X-MS-Exchange-AtpMessageProperties: SA
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|23010399003|376014|1800799024|11063799006|4143699003|6133799003|261009223027099003|18002099003|22082099003|3023799007|55112099003|10067099003|56012099006|261102123227099003|261026130827099003|261026140227099003|261026135527099003|261028144727099003|261026121527099003|261021121427099003|261021135927099003|261021133027099003|261021130227099003|261021123027099003|261022115727099003|261022113327099003|261022105027099003|261022075727099003;
X-Microsoft-Antispam-Message-Info:
	yrofzMWOROCWomQNByRWMNKbmVUGBP1iHdoAl+pKYJNqK5+H23LKVovAXBD8o7w7yIq4ctk0ng7pf2E6fWRZXAloPngohs82M5iZK6CapY67Xtjz+NMF8/87/5rlnTd22lG28Q4RfGzj4yMdH4t8wGSfauDbu+Ow1wfx6Q+7mHpV5dHCSOqZO4YCGdPfnjJ96xrBsq6tbHI0cVKu9B6ErFqMuPSvl9jes26f1wXXMKaRUghkC/UafUrfwvqALNivIaluqiKDNHq1JFAgl0azNmZFx4hv4L+mEPrjiE/ubusF7nTyvttyUmtU/hNm6UjuBoZk2xOOIVpu0yF20hrraJlQddAqacxgi1BYxtM72O94JDCIh838AivBtfXe0wI+Fp3CrRXKBDm1G8dfn8ob86c4tyUoOEdAm+ADHUrt7zBx2xP7Ss7h6zfq4yBK1D/T4cTmnv9BnDjk6FSVS3JCfLBm51033igJ08clebMFtU/iVD1G3UcAiYwqJA+quGfLcso8ZRiOT+RW3eRsjs31VpZxGKCNNGUwkU+Kuutzclu+YBrvkBFzpsr+3iTQXnGmB2sBmqmQJMz4dAAUdy58pYn6LvbQ0/xFEtMrH08kRWfkmOfOj1CcAv/uy4DApfvdzQpO4Mgiq9qaUCs89YVugtj+CHieHkD6JkUOnieh9PI=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(376014)(1800799024)(11063799006)(4143699003)(6133799003)(261009223027099003)(18002099003)(22082099003)(3023799007)(55112099003)(10067099003)(56012099006)(261102123227099003)(261026130827099003)(261026140227099003)(261026135527099003)(261028144727099003)(261026121527099003)(261021121427099003)(261021135927099003)(261021133027099003)(261021130227099003)(261021123027099003)(261022115727099003)(261022113327099003)(261022105027099003)(261022075727099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?QjZRZURQeUc1b212bmJrKzFPWjluREUzMkd4S0JIR0pZclRVTk5JZzFDRk8w?=
 =?utf-8?B?UzRVTEJvKzdKUnl0YW9aYlMrQ2duMy82QmtPNWpCMjRIVGo3d0x1aExxZFQ2?=
 =?utf-8?B?VEltcU1icWd2SlVaK2pxaEJWV1hnemtsWE80ZGRtYXFXY3dlZENoQjRydFlk?=
 =?utf-8?B?NFA4bUV4NXpUSncxR3pYMXFvUEUvMGtVbkt1a0N3OVNjck0yQXhVSTZMU0FT?=
 =?utf-8?B?RWtvRkIwMVNid09pMTIrdVBmU29UTzR3aFU1QnhFRnA5OXFXMUYwais4VTBS?=
 =?utf-8?B?S1JTTzBWTGZycnhtZHBZZm9HcWpMaVVEeGIyTEN1S3NZcDJvcHlaRnJ3RFcx?=
 =?utf-8?B?RnFyYi9RaTVrVjI3OGpQMXVBQVYvNnBYZkVsL0cwdzBFTWZ5cGVIOW1kQ0F1?=
 =?utf-8?B?ZStkdnNXK3F6UEVNTDJBbXZlZm8wNGJKMmtqaWszZjVWVks1R1hYa1FHYWRE?=
 =?utf-8?B?MExIS3IyUC9YRm9tWEtXZ1hZVU9iSFFhaDVDMGttbFVmTnFHay8weUt3Q1FB?=
 =?utf-8?B?ekQxOGh6VmxQeWRQbmhBKzI1bnlYTEtac0ZyOWRYd1pBTWw2MzEvb0NXOFJp?=
 =?utf-8?B?dGxCVlUxK1pCU2hZTm92Y1dDV281akNZUEFkdFBRd2w2VUVCQm1MSXIzZnBB?=
 =?utf-8?B?UVBiZnBOMnpjSlp2NE83SnFqTHNydVc0MG55VmJ6M3dLVjh2cGRjSEV6T3Na?=
 =?utf-8?B?MWpJWVpRK3AxVUZhTE9DcUlnK1hXWWw5UmdRcDA4VWFKVmJua0xDQTN6bXJI?=
 =?utf-8?B?M2gwcnJjcU9JNm83akRWNWVtSlU3a24yTmE2bFhDV0t1cHAwWk51b0tITk05?=
 =?utf-8?B?emw4S2VJNk1MOVoxY2NJdVZ6QVlhemVkeDlkNDR0RmV5RWJMKzFXK2U2NTNC?=
 =?utf-8?B?MGI2QlZqaVREWVlsZGYzdTQyWFBrRjRjRW9iak43eXBIQTV2UmlWYU55ZXRp?=
 =?utf-8?B?YnhaRktIMXpkdFhCTktCelM3elRncktqbXBPNEhvSjN5NUx1QTNWZFE2YTcx?=
 =?utf-8?B?SHJVc0lPUlJFSXUvK2pxYUErT2l2ekl1alpOWGhEaHBXaFk2c3B5Yi9rODQ4?=
 =?utf-8?B?QmsweW5pZTduUWE0QmpDdFBlZSs1MzZZZU94cm5WWkp3Sld1cExEUDhhR1RM?=
 =?utf-8?B?VUxwR2RaV2dLa2hQVCtHVDVUWmkwdDAweU1zWUxKSU9xeEIvNkxGTFVyZzVh?=
 =?utf-8?B?M0hjVS80MDQ1enk4S1l4YUtVVWlsMjNpRjZ6UzlvanM1aS9KbHowajNJSFVZ?=
 =?utf-8?B?bmJ3T3BSYThNdWY4Y25VZmVjNEJPaXdmUmJmemZ0bnNoZHgrZmkrRGdzSjdq?=
 =?utf-8?B?NVdCUXdRNXd6QThrenl4Z3lGbFpneXFFSzJDanhjMm8zaVRzK1NvWnpMMG91?=
 =?utf-8?B?UjZqbXdpUVVUMFlVU0lEUWpPNTVKTHhrcWx2S3VONldvNGUzclpyK1lQdDRE?=
 =?utf-8?B?dGtSeG1CTnlRb0kzT0Qva2lZRmhqTm1iKzJaSHVnU2d5NjNQSjIwakw2VmdV?=
 =?utf-8?B?OW1EKzgybnN0SmF5Z2IvSUFSangzU1p2MkpFbE1FL3FvRXRmdDRnbklsOGR3?=
 =?utf-8?B?VVlmeG9HcU4rNkF5MVRZVlBXdFYzQS9mODVwWk10ZW1rS29wRmkwK3U4UzM2?=
 =?utf-8?B?SWlpU3JqblZFRHUrSzlGK3lNSjdwODV3Z0x6Z3R3TDlBNG0zTWwrakhKYXZK?=
 =?utf-8?B?OWY0dktIUExpMlFlTmNEcjd0dUN5ek5CbytCNGdBUFJqZjN4c0ZIWUVTL2JK?=
 =?utf-8?B?YkE5Y2c2NG1GZXV0WWkyWjBaNDZaRHNCVnIwbVpOWW85UVBkVS9CVTUxSGdF?=
 =?utf-8?B?bm9Ec1hNbFZJODg3VitrejVWRE1ySFVlS2dCR3B1aVFRWmxhQzVISEFMNmtL?=
 =?utf-8?B?VlBqR2hLdzJXWldqU3E3SDBRV0d4bU9IVGg0NzlHNDRxby9qeFB2NVFWVHlN?=
 =?utf-8?B?SFp3cmt1WkpCNXJITFRHRFNxNHkyRXR0T2RGWkNBTGg3ak1CSjRUZnZPMU5s?=
 =?utf-8?B?QnIweURKcytOcEJ1aGVCazFhbkF6d0ZTSThQMGRWTzBiOVdEWVpCbjJuSDFH?=
 =?utf-8?B?bXdQTDZYbklpRXZSYm80YjMzeXZUc05qSXBLb0RwN2JCZnJ4M0FVMGkrdGtt?=
 =?utf-8?B?dFVoZ2dDaFRXclY5ZVlJcGErSmV4eStuaUI2ZW16S3ZqdEpDMzEySE9haGxm?=
 =?utf-8?B?UDY0WnpMelVxQXJxTXZYYWtzZGEwdDB4RjJWQTBlYjZMZFgyY2tQWDBGL3pz?=
 =?utf-8?B?T1FxeGF5WE9reG5PMnFCem1mRlR3V05xdHVscmFPK0pSV0Uzbnh0OFRLTXVF?=
 =?utf-8?B?ZmduNThNS3VTaG1nNzY0S2FBTzFTWGM3anBNNGlmQ2t3Yi9QZXhmZz09?=
X-OriginatorOrg: siemens.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 748c5e91-baf9-4523-3545-08df5108de70
X-MS-Exchange-CrossTenant-AuthSource: AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 03 Dec 2026 06:44:24.4115
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 38ae3bcd-9579-4fd4-adda-b42e1495d55a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: Kdc+7WBTjA9gPNukFeCJ+M3qXAzzix71MCsBwMHyOQjTaMeriwT9gpYrtTe3KiCAW7Ei3e7wOfcnJRcbMMXSvA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AS2PR10MB7840

On 02.12.26 13:35, Quirin Gylstorff wrote:
> This reduce the time to wait for the results of the QEMU and should
> speed up the pipeline runs.
> 
> Replace the lava-test jobs of the QEMU targets (amd64, arm64, armhf and
> riscv64) with lava-local-test jobs, which run the same job definitions
> in the lava-ci container on the CI runner. The jobs keep the rules of the
> removed jobs, including LAVA_TESTS_ENABLED and the kernel selection with
> KERNEL_VERSION_WITH_QEMU. Results are published as JUnit report and logs.
> The boards still use the remote LAVA server.
> 
> Setting DEPLOY_URL_OVERRIDE skips the qemu builds and tests the artifacts
> of an earlier pipeline.
> 

We still have problems fully exploiting the sstate cache for rebuilds
that are actually not seeing any changes. This works locally IIRC, so
something is wrong with sstate management in CI. If we fixed that, we
would not need this override.

Jan

-- 
Siemens AG, Foundational Technologies
Linux Expert Center
