Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.84.54
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797978808;
	b=Gcizgt4Yd9WpuaDD1/Q/5HzkTZvjMlcBhtqirgnSW50j5jNOpEUstYoeUfi+i/82tgw0
	 mP8Fo3NovBN1msxFnGWaamb/j2ELXunT2UaiIQp7zOkYo5UVPnjA35ZekVpIOJHg9S52V
	 wIZIDef9lp/dzaR28BMqnd3aAHoGFDWvHHb5rF4pQxTv1dUwU/8UtzCe1YPn44LixKuYC
	 FQsCsK0cz9MT3jr+iDpkF7Q9yZSQ0cJypkW4EVV+exiFUET5TympqE14uG/rDsuhP2wN7
	 ToIWtLnYv5d86/0g9I1mK+yBtgUbHunzJM/jsqBB//0DQ9Ww8J5frbY8xa2dsn0joFQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797978808;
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
	bh=g1JFf/alJl/u3uQEAJxPLldwQn8wic6i8NlQ+fI/xi8=;
	b=r9UX6D78zmhlAuKjSBwaIq44IOFWHKQCugllRN8PXyVTTXlOYWoyhem31293BFJVU2iI
	 hHVZO92Wj5HsxRorzbxkDCSSqf6987FjB+goKWt7v/v/K8V4e+UomcsttGjK8Poz0dkbf
	 yULLJ78Sprc7oBzsIDpWDAu81FfznR9Vh4AKC2FzGr4UTL0/wculqxmxv1SCxKwt7r4RK
	 JYaP/3o3XJ6Mqni2q+neVvbt6W4/hk5R2qv/cuxyfPp3VhgeEcLkbOxmg/E5yDlI3rI+T
	 7ezJmJbl1ioY2N+CNlHBFt3E8Jg370IoBoDT04ovyIvRPOYgyNFZ6y0fR/nyGcOJMYg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=siemens.com;
	spf=pass smtp.mailfrom=siemens.com;
	dkim=pass header.d=siemens.com header.i=@siemens.com header.a=rsa-sha256 header.s=selector2 header.b=hXagoPXb;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.84.54
Received: from DB3PR0202CU003.outbound.protection.outlook.com (mail-northeuropeazon11010054.outbound.protection.outlook.com [52.101.84.54])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B05CC606A31A
	for <xenomai@lists.linux.dev>; Tue, 22 Dec 2026 22:33:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B05CC606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=siemens.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=siemens.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=siemens.com header.i=@siemens.com header.a=rsa-sha256 header.s=selector2 header.b=hXagoPXb
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=nCA6XigXX7ydtA5xtRzk2ONgXHQjv8VYmh1bjr2mDJLBF9cgLZnoyGJIc+uR9HiHozTtq4L642G1QENXPugezB4hYALRPvh5W7FgNlBl8pUvEAJPYzeXFYsXk1VlcMB3vJSxNsvxzF9RXRMGZ+TOuWQfK6z2EYkZfXVRs1HZVt83APfNakXODnSPmjAPDYG2slnEmYbA01xx7YjtDiVdzfQWGaSS6Wxz/w0VWu7U1V5mAAXUP/1P/wn2bfRPx7lD0VWooAljYALmfzilwqvAXmgtcPamKhu4DrvBs0s1emcAEBW6ui4+WIJ7nUQpoomnozd0BxSSwew1dzdbHAtOvg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=g1JFf/alJl/u3uQEAJxPLldwQn8wic6i8NlQ+fI/xi8=;
 b=cPXoOpmB68zTL2BhC37mAZvV6N5KX/Dn93HbUUS2wo44Hi1ij8ubDvFruGUlchELw7CiMisz9Wa4ypjgk5LD4rihJuSnGMnrFOtJClyHq9fb+4l4BUOZj0h4Ez9Y3mEkdXkBFQydf7hNHgJQeFp1AakZF/B89n3yaYhDexz0j3ueZ/sb1GW56IBju09nWuCE4e+NfcJ7CLEgGvWQYNZTdHFD2MK6FOkXApFWovVqsCeWCK+CdliHcgfpC0oH7sHi9zkV9mA1tf8RVwgv6jFMnBb2u/s+wl011/5kX/Kd8L6rMjhsajBr/av7V5YKcohov6FG8V+MuPKPC95K5M0ySA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=siemens.com; dmarc=pass action=none header.from=siemens.com;
 dkim=pass header.d=siemens.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=siemens.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=g1JFf/alJl/u3uQEAJxPLldwQn8wic6i8NlQ+fI/xi8=;
 b=hXagoPXbiDSmJtuc+kh9rIVIMF38088j6ZuUV8H9bh4/W/J2TITilmJd6YVWY0ZMEK0vflvWGSMc/VD9dj3mXy9vW7voTjRK4JssNnDE0fnbcN/zr3ODZG5BlUedVJFHUSS/5I20Y5tCjAoVlNF6bFFEsazzECa40n7xDLt5M2to0p7eCsS3ercYERbkh65+q/eBt5MMqqZTHodqVL/4shg+rjQ6tWnNfQtJTW7WUanNiNPC99qzaQCIpGIwWi3AcpT3IHATmW4TdC/V1vNx++rM08zaQWIPvxdkR5qE3rIeiCFuCiJP47EkIkeRo2PPVTUqQTSuIJhVOnFbz7K/vA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=siemens.com;
Received: from AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM
 (2603:10a6:20b:785::10) by BESPR10MB992225.EURPRD10.PROD.OUTLOOK.COM with
 HTTP via P2P; Tue, 22 Dec 2026 22:33:24 +0000
Received: from AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM
 ([fe80::fbce:789a:27cf:d1e]) by AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM
 ([fe80::fbce:789a:27cf:d1e%5]) with mapi id 15.21.0731.011; Tue, 22 Dec 2026
 22:33:24 +0000
Message-ID: <a57ec196-7969-42cb-80b2-c5075793ef23@siemens.com>
Date: Tue, 22 Dec 2026 23:33:24 +0100
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 0/3] rtnet: Restore internal bug checks
To: Guangfeng Wang <guang_feng_wang@163.com>
Cc: xenomai@lists.linux.dev
References: <20261222171354.45252-1-guang_feng_wang@163.com>
From: Jan Kiszka <jan.kiszka@siemens.com>
Content-Language: en-US
Autocrypt: addr=jan.kiszka@siemens.com; keydata=
 xsFNBGZY+hkBEACkdtFD81AUVtTVX+UEiUFs7ZQPQsdFpzVmr6R3D059f+lzr4Mlg6KKAcNZ
 uNUqthIkgLGWzKugodvkcCK8Wbyw+1vxcl4Lw56WezLsOTfu7oi7Z0vp1XkrLcM0tofTbClW
 xMA964mgUlBT2m/J/ybZd945D0wU57k/smGzDAxkpJgHBrYE/iJWcu46jkGZaLjK4xcMoBWB
 I6hW9Njxx3Ek0fpLO3876bszc8KjcHOulKreK+ezyJ01Hvbx85s68XWN6N2ulLGtk7E/sXlb
 79hylHy5QuU9mZdsRjjRGJb0H9Buzfuz0XrcwOTMJq7e7fbN0QakjivAXsmXim+s5dlKlZjr
 L3ILWte4ah7cGgqc06nFb5jOhnGnZwnKJlpuod3pc/BFaFGtVHvyoRgxJ9tmDZnjzMfu8YrA
 +MVv6muwbHnEAeh/f8e9O+oeouqTBzgcaWTq81IyS56/UD6U5GHet9Pz1MB15nnzVcyZXIoC
 roIhgCUkcl+5m2Z9G56bkiUcFq0IcACzjcRPWvwA09ZbRHXAK/ao/+vPAIMnU6OTx3ejsbHn
 oh6VpHD3tucIt+xA4/l3LlkZMt5FZjFdkZUuAVU6kBAwElNBCYcrrLYZBRkSGPGDGYZmXAW/
 VkNUVTJkRg6MGIeqZmpeoaV2xaIGHBSTDX8+b0c0hT/Bgzjv8QARAQABzSNKYW4gS2lzemth
 IDxqYW4ua2lzemthQHNpZW1lbnMuY29tPsLBlAQTAQoAPhYhBABMZH11cs99cr20+2mdhQqf
 QXvYBQJmWPvXAhsDBQkFo5qABQsJCAcCBhUKCQgLAgQWAgMBAh4BAheAAAoJEGmdhQqfQXvY
 zPAP/jGiVJ2VgPcRWt2P8FbByfrJJAPCsos+SZpncRi7tl9yTEpS+t57h7myEKPdB3L+kxzg
 K3dt1UhYp4FeIHA3jpJYaFvD7kNZJZ1cU55QXrJI3xu/xfB6VhCs+VAUlt7XhOsOmTQqCpH7
 pRcZ5juxZCOxXG2fTQTQo0gfF5+PQwQYUp0NdTbVox5PTx5RK3KfPqmAJsBKdwEaIkuY9FbM
 9lGg8XBNzD2R/13cCd4hRrZDtyegrtocpBAruVqOZhsMb/h7Wd0TGoJ/zJr3w3WnDM08c+RA
 5LHMbiA29MXq1KxlnsYDfWB8ts3HIJ3ROBvagA20mbOm26ddeFjLdGcBTrzbHbzCReEtN++s
 gZneKsYiueFDTxXjUOJgp8JDdVPM+++axSMo2js8TwVefTfCYt0oWMEqlQqSqgQwIuzpRO6I
 ik7HAFq8fssy2cY8Imofbj77uKz0BNZC/1nGG1OI9cU2jHrqsn1i95KaS6fPu4EN6XP/Gi/O
 0DxND+HEyzVqhUJkvXUhTsOzgzWAvW9BlkKRiVizKM6PLsVm/XmeapGs4ir/U8OzKI+SM3R8
 VMW8eovWgXNUQ9F2vS1dHO8eRn2UqDKBZSo+qCRWLRtsqNzmU4N0zuGqZSaDCvkMwF6kIRkD
 ZkDjjYQtoftPGchLBTUzeUa2gfOr1T4xSQUHhPL8zsFNBGZY+hkBEADb5quW4M0eaWPIjqY6
 aC/vHCmpELmS/HMa5zlA0dWlxCPEjkchN8W4PB+NMOXFEJuKLLFs6+s5/KlNok/kGKg4fITf
 Vcd+BQd/YRks3qFifckU+kxoXpTc2bksTtLuiPkcyFmjBph/BGms35mvOA0OaEO6fQbauiHa
 QnYrgUQM+YD4uFoQOLnWTPmBjccoPuiJDafzLxwj4r+JH4fA/4zzDa5OFbfVq3ieYGqiBrtj
 tBFv5epVvGK1zoQ+Rc+h5+dCWPwC2i3cXTUVf0woepF8mUXFcNhY+Eh8vvh1lxfD35z2CJeY
 txMcA44Lp06kArpWDjGJddd+OTmUkFWeYtAdaCpj/GItuJcQZkaaTeiHqPPrbvXM361rtvaw
 XFUzUlvoW1Sb7/SeE/BtWoxkeZOgsqouXPTjlFLapvLu5g9MPNimjkYqukASq/+e8MMKP+EE
 v3BAFVFGvNE3UlNRh+ppBqBUZiqkzg4q2hfeTjnivgChzXlvfTx9M6BJmuDnYAho4BA6vRh4
 Dr7LYTLIwGjguIuuQcP2ENN+l32nidy154zCEp5/Rv4K8SYdVegrQ7rWiULgDz9VQWo2zAjo
 TgFKg3AE3ujDy4V2VndtkMRYpwwuilCDQ+Bpb5ixfbFyZ4oVGs6F3jhtWN5Uu43FhHSCqUv8
 FCzl44AyGulVYU7hTQARAQABwsF8BBgBCgAmFiEEAExkfXVyz31yvbT7aZ2FCp9Be9gFAmZY
 +hkCGwwFCQWjmoAACgkQaZ2FCp9Be9hN3g/8CdNqlOfBZGCFNZ8Kf4tpRpeN3TGmekGRpohU
 bBMvHYiWW8SvmCgEuBokS+Lx3pyPJQCYZDXLCq47gsLdnhVcQ2ZKNCrr9yhrj6kHxe1Sqv1S
 MhxD8dBqW6CFe/mbiK9wEMDIqys7L0Xy/lgCFxZswlBW3eU2Zacdo0fDzLiJm9I0C9iPZzkJ
 gITjoqsiIi/5c3eCY2s2OENL9VPXiH1GPQfHZ23ouiMf+ojVZ7kycLjz+nFr5A14w/B7uHjz
 uL6tnA+AtGCredDne66LSK3HD0vC7569sZ/j8kGKjlUtC+zm0j03iPI6gi8YeCn9b4F8sLpB
 lBdlqo9BB+uqoM6F8zMfIfDsqjB0r/q7WeJaI8NKfFwNOGPuo93N+WUyBi2yYCXMOgBUifm0
 T6Hbf3SHQpbA56wcKPWJqAC2iFaxNDowcJij9LtEqOlToCMtDBekDwchRvqrWN1mDXLg+av8
 qH4kDzsqKX8zzTzfAWFxrkXA/kFpR3JsMzNmvextkN2kOLCCHkym0zz5Y3vxaYtbXG2wTrqJ
 8WpkWIE8STUhQa9AkezgucXN7r6uSrzW8IQXxBInZwFIyBgM0f/fzyNqzThFT15QMrYUqhhW
 ZffO4PeNJOUYfXdH13A6rbU0y6xE7Okuoa01EqNi9yqyLA8gPgg/DhOpGtK8KokCsdYsTbk=
In-Reply-To: <20261222171354.45252-1-guang_feng_wang@163.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: FR2P281CA0128.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:9e::9) To AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM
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
X-MS-TrafficTypeDiagnostic: AMCPR10MB992291:EE_|BESPR10MB992225:EE_
X-MS-PublicTrafficType: Email
client-request-id: 93917d09-cec8-4ab1-a30a-314c95355482
request-id: 5b6a3e94-9476-42a1-42ff-08df607b9768
X-MS-Office365-Filtering-Correlation-Id: 5b6a3e94-9476-42a1-42ff-08df607b9768
X-MS-Exchange-AtpMessageProperties: SA
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|376014|23010399003|1800799024|11063799006|6133799003|261021123027099003|261009223027099003|261021121427099003|18002099003|22082099003|55112099003|56012099006|261022075727099003|261026121527099003|261102123227099003|261022105027099003|261028144727099003|261026140227099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	43+gw6nCzViUQy80RRdsSj9mwcxzzi2gcJvunQwEvXDKFo9cVCBAHBRwz86AeWrBPcSv3GiZ5GXDa5/tEcfwiaJT8aEqoK9oDCNH+BQGrhEAtPDuocpXKKnyHn1B69N+xIG2tDsRJ5pjb0K2FfgSM8wPRvu7rmV57cAGazGbOrZufXMY6+8ryIKyvwe/pXgz9CIGj8/bwWt0dxPsyGHdA/sDjr9Vqz4W5jyDtSuVXNV7YUGZLcFJ1eH3+mJ6xLvy518oYsWynhBTu24awdUO7ND7mJQqbmFdqs5SguRjnPGvQHUhvm9IF72RIbgmlgESrAvCgXWFTzhrNMCXaj+DvPIxfYytzHJjj0QoqUzH5WnWBhaPHQSjfCKARWdQ4nzsf5AKgaOzVgbRBu0bsKUm8VD1SYp0QDvtnXrzT7Vy4ueAE9cV11M8m97LAJnKpGKNTGe70vBvTMdh6iP2ZwVBnfECj2niZKEqlTmRxYlmNE3YtCTgZBOsxGNLzJVGz+ccvrsFREbXF+U91IuArlk9jjZKLZyileZmEgOePqCHLJGZaDENMtocMe0Bx8L01pv2hLveAJVnkicrmIK1G5uKSbNVGvTyMmp02VgscAfnIltobisKaqPnwaSnqhyyeSRhi7TCtaiAg3uuah29E2jbIXH6S1ZPKaB32CAQPL3FoDo=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(366016)(376014)(23010399003)(1800799024)(11063799006)(6133799003)(261021123027099003)(261009223027099003)(261021121427099003)(18002099003)(22082099003)(55112099003)(56012099006)(261022075727099003)(261026121527099003)(261102123227099003)(261022105027099003)(261028144727099003)(261026140227099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?YmIwSDNTUDNWUlp0NnJ6cVR0ZXVFZHM2ZThGOVl3enFyOTU3aDVkMlV3SXJJ?=
 =?utf-8?B?clp0RHBrMFNoMFJHTmltVWZmakxTbExlbks3MUpJOUg1NFpldWMvaXFjZ1dW?=
 =?utf-8?B?VUs5Q3hIV01obFpQMG1ON3RmMUJuQ2l4N1FhRktMVENVUHZaVjFueWRCU25R?=
 =?utf-8?B?azN6V2ZnOEFSSkx5d1RDR3FqTFdoRTZ1TlZXVURoakZzVFo4VU42Wmp4blda?=
 =?utf-8?B?R1NKcDNyUVFKS3N2VXcySmY4VGY5WnFrUDNBdWJLK2J0T0I4WlVMZ2ZKTzg3?=
 =?utf-8?B?MjVwVWlOOVFHRTJyem5vUmNSMWRwVFBwamZGVEVzMkVadU96VXB1cDFlK3pN?=
 =?utf-8?B?ZUU3bGhzalRsZnJ0QldkSGMrVnZoK1ZBaTlmVTRBNkhRakkxeEZoUXdaTVlH?=
 =?utf-8?B?ZytZMzRTbEdCNmliYklobWFwTVZOcWVMcEE3Z0hiOEUxTWNhLytQV1RieTFX?=
 =?utf-8?B?bEVJbGRkTWYyVDJNTUdmWkg0SGFoR1pIVmJHVTVyK3Vob1labzlLQTNaMFZE?=
 =?utf-8?B?NEFkM0JiMzVubGpka3hOazZEL0NHbGY2RkZJb0Z4MndEZ2phWWJKUmxSSkN1?=
 =?utf-8?B?ZEdRUkJEQ1VieXh5Y2Q4R1lzTU1hbUZ3S0xQbTFMeSs4NXFVK2dkUWVDdjVx?=
 =?utf-8?B?cDBqS0t3YVZNNnF0UWNialhOWXZFZUNjMXBFT09kaHl5eVJ0emVLcjVkbXZO?=
 =?utf-8?B?RmdrNHhQQjJ5TllScFBUVFkzMXFBVDQ0bTM4cXZHbFJhbWp6Zyt0VHlxQ0M5?=
 =?utf-8?B?V2xjQjlzZFgrYlpvdmdsbjBRZWgvOTM0ek5CNk85TGM3bHZPam4vaXdScTFT?=
 =?utf-8?B?MEdITzNZTHZLOWplcEhwaUZlQVo0WkFwbE0rbGhrZFpuZUd3WldaaXZjL0hy?=
 =?utf-8?B?SGVZYi9oNmpCbWZxK09BR2Z2YmthYnl0TTlRY3dBK3UxZUhNOTl5bmh4c2xi?=
 =?utf-8?B?WVZWMjRaVU1kUm9xK2t1dCtyVGs1Y1R1SW1nKzdmY1VacXY5VXFTa2R2T0kz?=
 =?utf-8?B?RDlqYVdrbmVGSVhjb290bjZsZjFGMTlEbjZ4NDlya1Y3dVc1bExMWVdTNXFz?=
 =?utf-8?B?aXBQRlhNNHBlanNDcmlkS3pKb01EU3JWQ0JOMHpEajEvaVQxSzB5dFBCZm9k?=
 =?utf-8?B?enovaVJ3Qy9lR3hLRitaWmRLTDVnSU5KSTF6cmdJVUtYVzRjYlNWSXcxUW0x?=
 =?utf-8?B?TGUrNkVid2xLV1BDeVpNdjVvSUt6U1VzaXhVZ0d2UDlMcTNObjVQTmhWTElB?=
 =?utf-8?B?NWkxZG0zc0lhdkFUOGppU3JQK09iMTFJT2pDSUM2QjdkWUZINXQ0cFl4cklE?=
 =?utf-8?B?SHNFZFRIa1lJdzkzNUJVUmNURmgvRlBHNWUvdFBsc3MxaEsyTTV0QVpQZU40?=
 =?utf-8?B?d05ZSW1sdWU0bzFpQnppSDJsZHZLNXYxYzN1aXUvMFF6YzJaUkZLUEkxT0x4?=
 =?utf-8?B?UUFBdzNrUXBYempIbkZtMFU0QlVDYmxoK21aeGxUdjkrU0lpRUJ4M1BDVnFa?=
 =?utf-8?B?R1FuTWNTdEk5dWtoYi9uMU5NL1FiWmo2RWwxWkN6ZmV4VGx4MmZWUFdOeWU2?=
 =?utf-8?B?R0p0cExjOERHVEJjSy9lMkMrMnhoSFdYSEZ6RENqNVpYc0dibTI1UXNLUkt4?=
 =?utf-8?B?anZtSURWNDJPUE5BaXBYc1B0NVZNMG5RN1pTbFR5ZkRSUmpKT2ZwTzdBSlpT?=
 =?utf-8?B?clZkb1N3eVJTVkJ4eUhzOEVyVHBaK1JnWlZ5dlBYeUk2RXdSL2tuMU9PalY0?=
 =?utf-8?B?aDZxYVBXRzhhOEYwR2RwWUFhTHVTYTE4bXV2YTZidjF5R1QzLzdkYytYNlhs?=
 =?utf-8?B?M0ZvVFpmRkEwT2RZZkZvYVNOcm5yVW45cnlsbFdqV2pLTWdVWFVJOXZuVStZ?=
 =?utf-8?B?OC9kV0kva3RJZVVpejE5bzE3WGxnRTdiSDhTNUl1UGljNUlUWEpWSGJNQ2lZ?=
 =?utf-8?B?WkJjSDlxSVNoRnl0K0pnTWJvQ2NhemNPam1JUjUvdjJOejZ6UWtOcXliSVE2?=
 =?utf-8?B?K2JxdWs4UmNUdkNwVGcxM0NRTjg2UWtJL051bllyQnliVVZhdm96NzBUaFFR?=
 =?utf-8?B?aWdUd3lUZzFnL1kyVUpONUM4c1hRRzUxZk5VbDFJSHZsMmhBUDdtR1pDT3Vl?=
 =?utf-8?B?OGE4d0diVnMwY0FkKzZXaXdzZWR5MkRPbWZlalVoWnB1NkliTlYxK0kvdk9Y?=
 =?utf-8?B?Nk5nSlN5cDlOWU5ZcHo5VG43VERJdHBKZ0NLMzdJZzhFNmw4eDVOWS9qYWhB?=
 =?utf-8?B?K0N3NzdEazNuOGRiVlNxQm5hVUYvUTFJMVF0Rk81OTY0MUpqU3RablZHa0Rj?=
 =?utf-8?B?S2krVlE0eHhIYkpReW1OVm9ERU5RT2kwZkJya1JjR2Y2ZzkvdWV3Zz09?=
X-OriginatorOrg: siemens.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 5b6a3e94-9476-42a1-42ff-08df607b9768
X-MS-Exchange-CrossTenant-AuthSource: AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 22 Dec 2026 22:33:24.7798
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 38ae3bcd-9579-4fd4-adda-b42e1495d55a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: ZbwEZB2xXLQgZaRBL2/hDszHPVHrN5QxVH5F4ieLatuR23xP9TjseKT8K+4PtsNksKrmpGq1rW2W0HHG4KHKHg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BESPR10MB992225

On 22.12.26 18:13, Guangfeng Wang wrote:
> The RTnet "Internal Bug Checks" option has been ineffective
> due to a mismatch between the configuration symbol defined
> in Kconfig and the one used in the RTnet stack.
> 
> Although the current CI configuration enables
> XENO_DRIVERS_RTNET_CHECKED, the corresponding RTnet assertions
> remain compiled out.
> 
> Correcting the configuration symbol exposes two existing
> build issues: an invalid reference count assertion and
> the use of the obsolete current_text_addr() helper.
> 
> The series fixes both build issues before restoring the
> RTnet internal bug checks.
> 
> The RTnet stack was successfully built on x86-64 using a
> Dovetail-patched Linux 6.12.90-cip24 kernel with
> CONFIG_XENO_DRIVERS_RTNET_CHECKED enabled.
> 
> Guangfeng Wang (3):
>   rtnet: Fix reference count assertion in rt_unregister_rtnetdev()
>   rtnet: Replace current_text_addr() with _THIS_IP_
>   rtnet: Fix configuration symbol mismatch for RTnet bug checks
> 
>  kernel/drivers/net/stack/include/rtnet_internal.h | 4 ++--
>  kernel/drivers/net/stack/include/rtskb.h          | 8 ++++----
>  kernel/drivers/net/stack/rtdev.c                  | 2 +-
>  kernel/drivers/net/stack/rtmac/tdma/tdma_proto.c  | 2 +-
>  kernel/drivers/net/stack/rtnet_module.c           | 2 +-
>  kernel/drivers/net/stack/rtskb.c                  | 6 +++---
>  6 files changed, 12 insertions(+), 12 deletions(-)
> 

Thanks, applied.

Jan

-- 
Siemens AG, Foundational Technologies
Linux Expert Center
