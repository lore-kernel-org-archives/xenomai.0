Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.130.31
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797582778;
	b=a86sCSExoT98SB7EBtiz02MmodDSNIyFt16pbBOuL957+pk1kpj90fmI3+j5nPAd/Gb8
	 8GbxKZzkJDcvDC65s23UCh+JTxIjFruNDKndgNkl35Tan6ltN9sS4bwHGkEw6RLrFIJfh
	 F+kDzpUQtx1IflZT04CAyL+MRqTi2Mk1b7GIu4xoMk7s5Ddb6YBRiSo/8nL+kR9JCdShH
	 hXJAu+az/QqZiE8+Oj8b5b1CwVYnYVgoR+uhSrdwxsP7KlXHQ5CM4x4QOo9ejsnuu7lKe
	 e3VxoMjOgCZK8AVvpkSZzK2TJ6cGVSkXd3pTfYDMvDWo30D+EXFP83lM5C3DyyIT1+g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797582778;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Message-ID:Date:
	 User-Agent:Content-Language:From:To:Subject:Autocrypt:Content-Type:
	 Content-Transfer-Encoding:X-ClientProxiedBy:MIME-Version:
	 X-MS-TrafficTypeDiagnostic:X-MS-PublicTrafficType:client-request-id:
	 request-id:X-MS-Office365-Filtering-Correlation-Id:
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
	bh=/+OmDuRNMgnUfwkq6La9sdvsW1q4B9Ou9i8CriyL+RA=;
	b=T+hHqjwYvhhZghFitmUfKiOZs9Xj9NKHCfK9nIgGZ6kIUPAxinQ7rfjAVSMO608PJvQI
	 Tj2ZsDC5UlXiLDPsi+j8vHo0Bud+Pv0NoNSdavXuw5f96kIHWRePexkWcvya6jCxKNOi+
	 ncUhD8KyC0w3R2xR2X7Lkawg96C1NMiJhHXQJhMRQ64AFwlPT7Zu+vGlW2J9OytDlAuiW
	 FMp/FeOfLbkwNzUwWti5ggKlPWjgYrd6AA8Ksky0coUZrJSoKn775amGPD8au64uQ0zZn
	 /B0mbvz0hhBjS+cZsw/hJyHE4NoJioxkGdYHmldppD52sUo4O4Jn6e5D3kQK2PVI9dQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=siemens.com;
	spf=pass smtp.mailfrom=siemens.com;
	dkim=pass header.d=siemens.com header.i=@siemens.com header.a=rsa-sha256 header.s=selector2 header.b=y8yj5iOE;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.130.31
Received: from MRWPR03CU001.outbound.protection.outlook.com (mail-francesouthazon11011031.outbound.protection.outlook.com [40.107.130.31])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2EAEC606A332
	for <xenomai@lists.linux.dev>; Fri, 18 Dec 2026 08:32:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2EAEC606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=siemens.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=siemens.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=siemens.com header.i=@siemens.com header.a=rsa-sha256 header.s=selector2 header.b=y8yj5iOE
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=rHc3mzGs06nU9FalwQIwuxWonTs4N8qMFkpS1divrzBIz7FQ+rQgKZAQ+4qWT4o6xsICkgFsyPGQ6oZ//54Dth869ZZECJuBjGS2uNBnJSPJ59HvbCafYODiiqSGNjEAubhgyv6FUzQaMEnDfsb0R4uLIz+Uep5YkkWhTytgA6dUH8+fTm0e+nNFDlulVLyQhqjmL/Q+nieTmKB5uPToFAxca3n1gTncMg18o/EiaEEN0UewqHf9utcrdIs17bAOiYtdOLy3lZFI8ZNHmccR916obEUEWJMXJnc2WvD8PR3C7Xs+LZmuCwCEPK5Z8W36c5P91m1HMxC1NC6GL5Hy8g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=/+OmDuRNMgnUfwkq6La9sdvsW1q4B9Ou9i8CriyL+RA=;
 b=jBgFIVy+kgCqyBQLoh6aeWr7gnAWNvBGkzIxoR/d2FOplCjipsZTVbClRX1PsvYaOlQDVuVcXflemzAD0BxctN6LNBMDHlQvTIFDxxKZIdN6itH+pLGPjrg4FAvLbosyg5jI+LD9ivFQv7fddYyOTqkrtyWIf+adEZUs+zdxrnPCFPO3B2TbWvCygesQ40dd3/mzZdz6Pr/hyo7iwaV1moz9dJqVt3uMCR2ZxjTHrX/2QtXriBuONWo/z2M7nPn4im+OBSlWqAVPN/xR+RrhinC9bno0TQKk9JA2+rrKFe9Sfc8S0CUxkkJuWLvAKqXR7G2dxIy/5+ERikxG8Jz4kw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=siemens.com; dmarc=pass action=none header.from=siemens.com;
 dkim=pass header.d=siemens.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=siemens.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=/+OmDuRNMgnUfwkq6La9sdvsW1q4B9Ou9i8CriyL+RA=;
 b=y8yj5iOE4IBAQm2tV3FL3iuIDOm2Ai/mkNgMnQmZhfLYGwpmx1sQToOyGcCjmC0pezponSiD3aWp+te59IVQgz+k6/j7O8pJS9AAAV3gR7htE+CnKL9kCnEVN1d+zxkxlY2V37GMwffQyiV3XtHA2PCdl10KbP6Bfvd8m9v1/WrMOkrcW3jop7NoG12uc1x3TgMeO35e5t6RwaxeK5n2NL0raZQrVbhq05aE9NyebZh0oy4OK8SSKtETO3UZiQUxlXI+WVQWAecdnpBitSus24giDwlPaurWgNJbto2s9Xqk+S4Xb1GtNcz8BDSGrDSv+ZdNLHhaB0Wpmn27JlBEdw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=siemens.com;
Received: from AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM
 (2603:10a6:20b:785::10) by DU4PR10MB8573.EURPRD10.PROD.OUTLOOK.COM with HTTP
 via P2P; Fri, 18 Dec 2026 08:32:55 +0000
Received: from AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM
 ([fe80::fbce:789a:27cf:d1e]) by AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM
 ([fe80::fbce:789a:27cf:d1e%5]) with mapi id 15.21.0731.005; Fri, 18 Dec 2026
 08:32:55 +0000
Message-ID: <3c53ae1e-b853-4579-945f-8bd4bbe30e47@siemens.com>
Date: Fri, 18 Dec 2026 09:32:54 +0100
User-Agent: Mozilla Thunderbird
Content-Language: en-US
From: Jan Kiszka <jan.kiszka@siemens.com>
To: Xenomai <xenomai@lists.linux.dev>
Subject: Dovetail LTS kernel support overview
Autocrypt: addr=jan.kiszka@siemens.com; keydata=
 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
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: FR4P281CA0260.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:e8::7) To AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM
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
X-MS-TrafficTypeDiagnostic: AMCPR10MB992291:EE_|DU4PR10MB8573:EE_
X-MS-PublicTrafficType: Email
client-request-id: da598f02-50c9-45c6-b36e-e7ffec6ac557
request-id: 6f4a8365-68e3-4b6d-928c-08df5ce1834c
X-MS-Office365-Filtering-Correlation-Id: 6f4a8365-68e3-4b6d-928c-08df5ce1834c
X-MS-Exchange-AtpMessageProperties: SA
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|376014|366016|1800799024|56012099006|11063799006|6133799003|55112099003|18002099003|261022105027099003|261021121427099003|261026121527099003|261102123227099003|261028144727099003|261026140227099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	IYZaMFjz7LnPmZw6iHrntpBVn2+8q1XqBtOQzs6cC3GoglYTmcWcEmvzRbKZik/xWr2Y6itXrRW0a2p1tQEwB3yEAWK5qk9vvRk9JK+h3U3CM6gzFqK9DfE/cIdwD2Rv4zjYODbedwrPdYy9Xat9ahG0wLZUD4duG2kMEg6AtbtttvXFqfYuH3cccZP84UaNERf4DeYLg+cmm6oehYLJddNmOvE06vd30TcC0LsFNvMfdl8bZ2EXosfYldjnLeuAHJ5fJ5rSQulNVmt+nIZmtGp1EeHrxzZQTzYBZ53YKGOVGX+yGCNkrk6nZcwy6Se3lSXDwIkOMMFgbmVobdYqXS/X+8gbn4CqY++8mSlKcsbVO30petcPIXSn/QPazjcCLYyp2Su4KO8xkA7TyZNXe6s9Wg/Z8nurvssZmQG0fiYQLx7x1yUyL99kTdtKo9Q/URKl8/CZIuJvvKVKMkLG1tEAjfTjU25KS2fXOThm7cs/hDs79smCBUU+gHrR2831CKV2U8RU0e/vF9Hw4/QLrYmAFi82E52IKpBstpy2s7PmF2Vy9gUfJJd5dFa2pl3V15cqpjuifsdsGk+3d7G7yOFdlMQ0cCUKsNanuh2PDFZpI0jBzsA96BiTaEQK3DcnpgG+OkG8ALzWj8Ql+NO9/OtYedoBjU7UTVuUhHL2egI=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(376014)(366016)(1800799024)(56012099006)(11063799006)(6133799003)(55112099003)(18002099003)(261022105027099003)(261021121427099003)(261026121527099003)(261102123227099003)(261028144727099003)(261026140227099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?cDdGUlZsUG13ZWQyaUZKNHpaTW9MdHQ4TTdsM0VVaWExbTlHWUh0eloxQ0px?=
 =?utf-8?B?T2xEMXA4U2c0L1pxVWJ2ZExBTjBVZmd0QzJJV2U1MmNxMjVKSnhkTGdNL1lX?=
 =?utf-8?B?YjBlMG5FdDdzNVZEbEVxQzFUUDkzZzMxVzhvYmtZQzk5UXdMWTY1ZjY3aEhs?=
 =?utf-8?B?d2x6WmJGRTVTKy9qNm1iZlJCbU4vZEtqbjRTK1FmVHp6bmhhVFFWZTR2TEpr?=
 =?utf-8?B?VitJM2VtYmlIM056cG1UK1V1YnJ1OC9aNTNRSThrbGhSQitDdGFOVnZtL2dB?=
 =?utf-8?B?d0g2MGdldFBHdlByV1hibW1vQVd2ZTNLRWsvaUFjd0xQTy9LWW1LSHJMS1Ax?=
 =?utf-8?B?M0ZnMU9mcE95emVxc0xzRytIMjkxQ0FWQm1taXB5MTd6aVpwNlFaemVXdFZ5?=
 =?utf-8?B?TXphbEtSYkFXR1NrVDNOK2p3TzB2Z1V0SFlYaCtwZDNOcmQ2dUJaVXloT3g0?=
 =?utf-8?B?TUhxeHdidzhZem9KVXU4RDFIVGRsWFBjTWY2Qk9EdEZtbHlIRUQ3bkMzRFVI?=
 =?utf-8?B?VjRQSGFkOGdlNmdQMko2bC9mSFRUS2I0QkEzSkFYWHlyQ1VUVlRIQnZmOVNB?=
 =?utf-8?B?SncxMHBNTjhXUDliZmxEOFVwamtzYk81SDdpVzJ5N0xqUGdGYUdjTGNTTXBu?=
 =?utf-8?B?L1pGaUNJNjI3QnJmMnl5cS9WaitPTldqWDRxMjRTOUFscnprQWk2SXB4NWE5?=
 =?utf-8?B?OG9FZUh6Yytkcmw1SC9qVVUrU3IvclRueDM2VFRJQk9PM29lV2REYVJMUXJ5?=
 =?utf-8?B?TXRlNzFDRDlGUUZva21xM3FUTm1KWG9QKzVYUGw4TjR1QlA0bXRhSU5VNkFh?=
 =?utf-8?B?K3FLdEUxSW5nNWhRVmNMZ3RFQWc5R0QyUlE1TjdnVW45V1BNOXdGOGY4WXY5?=
 =?utf-8?B?aGUzTWhYbE5BVzVpd1RGcVY1Wk4vQmdFMllkd1QvdlBmL3dabGZUZTYvZkVI?=
 =?utf-8?B?dE5lbmpVbUdYdC9rM2gxbmx6QzZQZ0JWblRTcFRQdWp1b1M4dmFzNVB4cU8w?=
 =?utf-8?B?dkdHRTh3ZTE5QjdwRnRFVG4rQng5eGtxSUh3SzREWFhsWk9XMTNWVEo5ZEwy?=
 =?utf-8?B?NzlVK0Iwc2JZd2tET2pRSTE1dnQ0VXZJcjVSZHpjMTlsYzFYS2QzMldFVzZl?=
 =?utf-8?B?REhkdS91U3QyQTZtYjcrTEJZb0Z6L2p6WDJIbUdZU1VFVGQxM0pmbkRISDlY?=
 =?utf-8?B?Z0lGcmZaNTVJZ1UydEVHTERQOTdLVGlaTWJLbGZqZ2VXM0U1Sytrc0dvLy8r?=
 =?utf-8?B?RFFkdVo0WE1tZzk2bERhNnk1cmFQZlIwbkdleVVPREdWWnhzK1RkbURmSTIy?=
 =?utf-8?B?L1RFM3RncXhZUGoyMUhrbTVoT2RYTjErMnhrOThuUG9ncFVaZVZtUlNQYlhY?=
 =?utf-8?B?bk1EbUloZWY3RGJoWUZaWEo2OVI1R3RLUXJaQk1FRlR5dll1RFIrdEVZYzA3?=
 =?utf-8?B?VGhrVGFIUzRkb1BjVGhidWtKbS96ZHNUdEdiWGV2YXd2Z2VhWUJWWWpMbHA3?=
 =?utf-8?B?a3g4YmFvUDc1UTFqdXV3UDZkOGkvUXRldUREd3VHY1NySGlqVUZIaDFvWmhR?=
 =?utf-8?B?RERnZ3MxSi9XeXdEeDMwRzQrYkkyc1gwRVJIWmlDZEFPbVMzSStXU1NoWUZr?=
 =?utf-8?B?ZksxaGNmNnhiRVRLc3RRTWZDM0RXNXNjTXNnTkFkWUUwSFpXTkxzWHlMUlFZ?=
 =?utf-8?B?OEw4M3JMcVA2V1ZIRzMxUWo4VHVQZGY4S0lvRzlXZGx5UDFrMVBlUldyS2w3?=
 =?utf-8?B?RUkvem5RK0RJUkpWWi9EM1NQMVV0MFd0V3YrenFFN05XdlA5WEQvbG9Fakth?=
 =?utf-8?B?a2daQ3hHdnJPY05CVmtPa1pqWnFDblNVeFphcVNpVjlMaklzNTJucWFBdmNY?=
 =?utf-8?B?dTlZMmZ2a1lTdWpWS0lNbTJueTh6NFZhWVhoMmRZTk13OTltVE5hNWNDaFU0?=
 =?utf-8?B?M2huNU1aT3ZzWHFvSlRwSnJVY3FiNlhLc2tGVDhkWWh1UlRpWmNWT3F4eEJX?=
 =?utf-8?B?YUxDREFPNmxjOWROSFlWVmdKYURiWm51b3lENUVYM1hCQ01CSWFNQnQ2T1Vh?=
 =?utf-8?B?TElCR3pKMmJrajhxRzZ5R0Y5KzRtQ1pRK1B4KzFMMnY1V1k4bTk3WHdQMXhm?=
 =?utf-8?B?d3NWQ29uNGFoMm1tWXpwdWFlQ0VEUFk5cHpJVkZzdlE5SjBpYWxOb3JuUVJp?=
 =?utf-8?B?MWFvdkpBUjNyL1RId3VOZHV3Q0FrTGs4b040S1FmVWsvdGM4Y0FrVU92V3I5?=
 =?utf-8?B?TlczUWd4VTVFRmpTNmsyTEk5cFI2MDVvU3NGeDJjUm9nbSt3TEkyTmgrRHJI?=
 =?utf-8?B?cjBzYWxrdGR5LzVVUmtldENDeFZTcnNrUVdGbElaZTYrRkQyUzRRQT09?=
X-OriginatorOrg: siemens.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 6f4a8365-68e3-4b6d-928c-08df5ce1834c
X-MS-Exchange-CrossTenant-AuthSource: AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 08:32:55.0975
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 38ae3bcd-9579-4fd4-adda-b42e1495d55a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: RBG5tgYGByw3lFM2E/oPiF3S8Nc1vqB6Th7337vVzHbhDYsk69u2oLK+kGJw9+hR+A4rLoye8fTR1eClAQ5qgA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DU4PR10MB8573

Hi all,

brief update where we are standing with LTS dovetail kernels:

New EOL:
 - 5.15 - LTS was retired, no CIP support, last release was
   v5.15.227-dovetail1

Still maintained:
 - 5.10-y-cip-dovetail
 - 6.1.y-cip-dovetail
 - 6.12.y-cip-dovetail
 - 6.18.y-dovetail

Already EOL (just a reminder):
 - 6.6.y-dovetail
 - 4.4.y-cip

Half-life:
 - 4.19.y-cip - kept as last I-pipe reference, not not really updated
   anymore (IOW: get off ASAP)

You may wonder how long we maintain branches. First of all, not longer
than there is either LTS or CIP for the baseline available. The second
criteria is that we know of users for certain versions that cannot
migrate. At Siemens, we talk to our users, of course, but we need the
community to express actively their usage - keep than in mind!

Jan

-- 
Siemens AG, Foundational Technologies
Linux Expert Center

