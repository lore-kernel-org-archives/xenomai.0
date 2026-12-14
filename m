Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.66.7
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797234707;
	b=nav8yCBMz3HrPjGq0A5qYwJgg6C0nrS4FhIeGJNKjhC0qZuJ9QEdPn2pI+OCIROdOtwT
	 zB5tGVNBbQRg9mqwjkZG1coqs+4OqeoiCaw4WYHrVbBArZbcXJGiZ3kZc/G/rXegfSn8v
	 8/mo8KICinC0AfpTuhrevl2bVYcSHyM7xCZtLT4GFlACgLLRHvsBwApW5kycn/4foHBfs
	 du2LMr6w5CnCh6DUSatV3gkAsw3l9he5pQcwF5a08UKysy1XWtUDNfBiIJEBFmgBDKEi3
	 uPhtvSyehWFgNKLIQ5KNNPL9gQKjBMY/IzPEB04GBkM69MnhPRYX6q2bIp44cfmwreQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797234707;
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
	bh=rqswZaCC8HZbuVMj4gEyPoJcGm1Uau4IgurN1QyEYIQ=;
	b=oWuEbooL+oMzOU7rpJXMCy9OYWVoFooL4JokYsOgkqX8+kdahtl1ciaKDRv4IAP0dc5N
	 gGWOqAB/RPgt+4el1b/tAEez/VLGUFZdX+zyHyeMTz5bF9bi2GsKM5BTvNnIAKtjEIwvp
	 2X/JDd62MrF+XWdbupx9THEdU+FApgHbP7rIvXvXqt3no8kBBgljNZ2ASJnDuL4+dtwm8
	 csRqRBCFTGeIMqzeXlz2OqKEu4YTgPqh8vW2AAyWUzw6gi12pZ2h3hKsYLSkQqq4V0BY2
	 qE19dLY5nyViX0qDUvXt7QF/8QJoKJN9un2ULTkT59BFlwcO8dJvclSNaAMnPnB1BHA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=siemens.com;
	spf=pass smtp.mailfrom=siemens.com;
	dkim=pass header.d=siemens.com header.i=@siemens.com header.a=rsa-sha256 header.s=selector2 header.b=S0DFaXoB;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.66.7
Received: from DUZPR83CU001.outbound.protection.outlook.com (mail-northeuropeazon11012007.outbound.protection.outlook.com [52.101.66.7])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D0705606A31D
	for <xenomai@lists.linux.dev>; Mon, 14 Dec 2026 07:51:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D0705606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=siemens.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=siemens.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=siemens.com header.i=@siemens.com header.a=rsa-sha256 header.s=selector2 header.b=S0DFaXoB
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=EqxtysZwACBZNGNicQ8FRrHN4seQInD30e0SPsinfBrVStFvM/fvJKxwTSc83r9stkQe+i7XHkD70Oh3VHXN8VKBq5q+xnXfi9H1TgaOkCE5/09H/qFFv30p86I+5Y1xOKbLTZrvEFWsDPKeGRZA5MjCtFC3lIBufv3c8JLjDTLvH46tLtyJsKaYrXZ4vmcTM0aJWRLQyAy/D/qewJZyZlr6SiedLG9ISZ++G1QP1wogAm2h92R9VMHlU8Mk0LZ7/1LBkonj0mZdC9GbA0qJzI1dpck62alnqPGmM6GOg51VRE6kUBujZ2V8eCMxG5aBR7b/QPLAFG/b5izDaQUhWA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=rqswZaCC8HZbuVMj4gEyPoJcGm1Uau4IgurN1QyEYIQ=;
 b=v2g9f0Di7lY3pHCAAldoP+KCc99adS5KcMcS5tS8ECn25z7uMatQyvYylv19S20WyO2M8/iGXU5xp1WI4wSNVLsTP9PDRl+iI0eBA35sTjVV3T298vbaFruxZ+l7WUG0ZJ5RJlyeGLImJy59hXM2GxHhrfBu6NNcPY04GPIROneq0axNXhCVsycmKMiK71WA0lHpRfrEqS4JgIkUfGEHDkMOuSq+YkhAEl5UuoI/U1XLqvDizWVWCCY/TCl/6bQ7RAl8ZYvCRrh/GSdVnfcwwVyJsrSdVwni4aN+1jjpkj9qgJPIRsTdYqkrTfUreamTJmxoPj9X8hY+nUE48lgIIg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=siemens.com; dmarc=pass action=none header.from=siemens.com;
 dkim=pass header.d=siemens.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=siemens.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=rqswZaCC8HZbuVMj4gEyPoJcGm1Uau4IgurN1QyEYIQ=;
 b=S0DFaXoB0w34MlYzRZeEMOEPgrz73G+T4ejjsK9N9l2lf4Y6Nqm7+9n6o5OjWJ2LVcF1eu9HXv+LoWZh8HLi+Vh6UsU6ToUXRA9KR9VdL3wX4DPjWLCa87+HfUSu3uWAMCUrqYCSkN6NVEE1KnRRLHOaj+eLin4AV32Wd8IsEaoyObrUHJJnNQ6sxPN9QS40oCruSUB8oW8X4P5e16qp+EC2fQlNIPjrzdTkWM+TMhazed3JSrw4CxJdUJ1eZwdG8rt/lSJKFtK7cQk3UVGnf1OxjskFlzjCPkEmiNIUy9bSCzQK154YyFNMr/8WpiAyffYZxuSsTVZWyWPyD593DA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=siemens.com;
Received: from AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM
 (2603:10a6:20b:785::10) by MI9PR10MB838709.EURPRD10.PROD.OUTLOOK.COM with
 HTTP via P2P; Mon, 14 Dec 2026 07:51:43 +0000
Received: from AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM
 ([fe80::fbce:789a:27cf:d1e]) by AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM
 ([fe80::fbce:789a:27cf:d1e%5]) with mapi id 15.21.0709.005; Mon, 14 Dec 2026
 07:51:43 +0000
Message-ID: <734b928f-5ab9-4fee-8c92-0829f98762b9@siemens.com>
Date: Mon, 14 Dec 2026 08:51:41 +0100
User-Agent: Mozilla Thunderbird
Subject: Re: Teaching Sashiko Xenomai
To: Richard Weinberger <richard@sigma-star.at>, xenomai@lists.linux.dev,
 Florian Bezdeka <florian.bezdeka@siemens.com>
Cc: upstream+xenomai@sigma-star.at
References: <vYMOW02GReWwHMO_bsAxYA@sigma-star.at>
 <71ac7844-ee47-4b80-9264-10a8c87c7e45@siemens.com>
 <405KO2uaQe2wQmDMBkaP4Q@sigma-star.at>
From: Jan Kiszka <jan.kiszka@siemens.com>
Content-Language: en-US
Autocrypt: addr=jan.kiszka@siemens.com; keydata=
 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
In-Reply-To: <405KO2uaQe2wQmDMBkaP4Q@sigma-star.at>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: FR4P281CA0301.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:f6::13) To AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM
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
X-MS-TrafficTypeDiagnostic: AMCPR10MB992291:EE_|MI9PR10MB838709:EE_
X-MS-PublicTrafficType: Email
client-request-id: 7705c84f-673b-44c6-bf80-d03ab0b4881e
request-id: c09240df-b24e-4bf2-5be4-08df59b718a3
X-MS-Office365-Filtering-Correlation-Id: c09240df-b24e-4bf2-5be4-08df59b718a3
X-MS-Exchange-AtpMessageProperties: SA
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|1800799024|366016|23010399003|22082099003|18002099003|55112099003|10067099003|56012099006|261028144727099003|261102123227099003|261009223027099003|261009221227099003|261022115727099003|261022075727099003|261022113327099003|261021135927099003|261021123027099003|261021130227099003|261021133027099003|261021121427099003|261022105027099003|261026135527099003|261026140227099003|261026121527099003|261026130827099003|6133799003|11063799006|4143699003|5023799004;
X-Microsoft-Antispam-Message-Info:
	HK9bNHitmqvkNxsXqPfbBVxVI8nI18ZYM9BUHl/fi0blDHn9ODtrNws7PX/XfPvck9VTyB3oe5pzrTyjsJih+88QhcqoJUi0oP2mEPSHt0KAo3/tRJaN8dNE92f76ZdqTmM1EpkecscxN1HoXWsInNl8l6Wi5SQbMsGw1sZvP+qM61fzxFXqcobQajCsyW69HW2cUzBevxnaLEpb+Q3EN5T43WvpzdiUQAZpESuN9iqW/yOqywaFdRO+GMW1nbmSvB/xdZCDrHqEcrm6j3yonsuIXBUwuL7B3IrRTLjMhcRpVXAsrg2azcfxaZGVhSm3WaFFGiPBb25qaasV4ZwdIXLGSqHo2LNsBYodw4sdNST+sMDsylATLDNT6rbkvFTvQvKE7jBzTH2NUIOoOlde32hmuW8YubjyUr9J8vFlVM9WCDxUyrvt2t3nUaqfRUaSLa8YGnbLcQtBW1HfVQixGAI9/o/26I0mupce5QUhaCbIOPxqeWJUrxFWHet4OdwJHQ14iQibfU6880uLKTVqQe6JZU41XipE8EL9w6lYeOXfixTG796k6cQgo6Kcgf0CSe+wmOzvOcfasA95jtfQTG4ps30PDhrBYW5OLItN1CTx0F/oCJtNsz9V1OXYw/pDpMZHvReyD6oFwyd/qrvphxMrpRpQc+U8AQJYN5loxF0=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(376014)(1800799024)(366016)(23010399003)(22082099003)(18002099003)(55112099003)(10067099003)(56012099006)(261028144727099003)(261102123227099003)(261009223027099003)(261009221227099003)(261022115727099003)(261022075727099003)(261022113327099003)(261021135927099003)(261021123027099003)(261021130227099003)(261021133027099003)(261021121427099003)(261022105027099003)(261026135527099003)(261026140227099003)(261026121527099003)(261026130827099003)(6133799003)(11063799006)(4143699003)(5023799004);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?WElXL3dCN2h1d0dOYk0wSEFtQ2Y3dnJ4cmhhM1VyNUNEUDhiZTZHV0psK1NV?=
 =?utf-8?B?aU0xWk15eWJlVTErYjhKSjZ4WkhLcEVNMTlQZE5TSTh1SGVDQzJ2a2E5MVFa?=
 =?utf-8?B?V1Y0VllJazlyb3QwOXI4TGprZDgvT0pvdXA3MGFNWGZaenA3dGhacjdNSjB4?=
 =?utf-8?B?N3RVM1prZVNDSDdlWGFXc1FsbFlWRUxzREhyUFJiUldmS3VzNTZMU05tQ1JO?=
 =?utf-8?B?Tjc3R3h1bnYrbE9RdUV4Z2Q1Mkp3WloxZEZKSW5yMUI4VjNoUmM5R3FFQ2xP?=
 =?utf-8?B?YjYxSGswdkpBUmVWTllpWlRRbEUxOEZuemRPQmFOeWxpN1VqSW8rdHhNYTBs?=
 =?utf-8?B?Q3ByYVQ4K01oVk55bFZTL2w3UWltV1VVN3ljVHN0VUR3UUN5MDd0QXJxTHBS?=
 =?utf-8?B?b2RtN2NUWHF0TDdqMDYyeDArdzhQNXJoMXNUc05JK3FGWlg5dm4ydTBadFpK?=
 =?utf-8?B?T0ZrbXBYejRFakZRNFV5RG9ZVnVlY2ZDM3VrMVdvTUVjWi9YT1l3UTZMRk5N?=
 =?utf-8?B?U0pLUHNER3pvczFvQnYreTJsYnBQQmovcWQvbTFJUEJIaElRWnhDZERqTXFO?=
 =?utf-8?B?VUNpaEpSM254MnA3aGs0bjU3Z3M4NjVVRlJ1SHJJN1EwUjJBQnd6NFBmeVJh?=
 =?utf-8?B?ZlJiYWZZUGxtNjFwQjFWWnNFT2Z1NGU3c2FMUS92Zk1RQlhpZW5HNy9xczZJ?=
 =?utf-8?B?bUVWaDY4aU1xaUpEeHJqOGg0T2ozSU9pSW1URlgvMTZxVUNHR1NqUGdWUGpz?=
 =?utf-8?B?Rm9CWStWUjQrcHpRaTYrS0praSt3OE1rQ1VBR1lyMVdycmhaUWRyWHZVdkpQ?=
 =?utf-8?B?Nk9UQjZneGRPVkgydXJJc0xKbUZBOTkwWEJwTHRwamVSV09nSm1oNzBvUzJr?=
 =?utf-8?B?S0lIR0I2b0dnTzAwS3I2bEI3dzVyRUs5NHhvUGVsZ2hHQW5OMlRTa2hwMjBx?=
 =?utf-8?B?cUxkaksrc3owVXVXT0s4VjJGT1U5YlRyNDJKR1FCT25Vckk0SFBTN2M4Ukw1?=
 =?utf-8?B?WDZzYUdrbVZlaWY3bkFhTFdyZXJkWldud2xCZEZLY2xJUTYySWZNTDdJd3JY?=
 =?utf-8?B?Tk81dGR4VVZHMVQ2eTJxbW4vb3hwSXJycldxV1RmQ3E2cXYwemo2blpJZzFF?=
 =?utf-8?B?VEN4a3lNZE5Qc21DOHNZQkM3NWlXeHYxTEVsdk1qUlcvdERCWStRaU83ZFdS?=
 =?utf-8?B?aGo1SytYZkpxYVAzaWEzdGUyMnVPRkpYTmREbHBMNHlxWHYxSnpZOFVPdWI1?=
 =?utf-8?B?a2tWODVvanI1cTdvQ2o0Z1ZhN3YvQUlPZkljSEJlWDRtZnVFaldYN2Y1Skwz?=
 =?utf-8?B?TDJFR1g1akhLVDh3TUdvVGRMd2lTSk41RkNWY2J0MXpYeHVyRWRjWUIvTEtJ?=
 =?utf-8?B?eU1lYlJ5OG1pZnI3cCtGNTRMNFFkTHhXVktpTVpZanRjeklIYXRyY0FQSWZJ?=
 =?utf-8?B?MjQ2N2poeDlUYkZmTmpqUS9EbGozbEdCbzVtK1NqRHhKMUdESjIyR2hFelM3?=
 =?utf-8?B?RDA1WXRjVCsxYW9JcCtYOGlBSVZxRXVUU3gwYis3MzQveC9JN2JobGZDNkp4?=
 =?utf-8?B?b0RiOWtscjVRV1FEbUUxM1NwQ1V1U0lmd0hxT3hMVEFRa2RhQWtGMEhrSUNY?=
 =?utf-8?B?eHhEUlNJZ01nWHpUWjI4ek9EbUx0dFFtWGx2VHNkVHNiQ0k3akdaN1dCU2U3?=
 =?utf-8?B?bmZYaHRwenpDa3pxM3k0QlNlaFpjTXgrL0JrY2dneGYwelQ4WkViTTE3dlhu?=
 =?utf-8?B?VEs3RXpiLzI2QjhuWm5hUFFvZm96emVaakdMYnVZcmNpbjlXT2o5Yi9JYm9J?=
 =?utf-8?B?T0VGckx0YlgwZ3phdDMxeS9kZC85djI5N2tqM3VaOWFVL3A0RG9mR0QybXZC?=
 =?utf-8?B?SnkyN0hSRHkxcE9yZFhmMHNwczZrWlJ2TUVqNjEvNW5tWnlBdnZHZjl3T1Vt?=
 =?utf-8?B?SEphR21OdndyRnF5NUlVK1ZndVhOV21NbUZybzhJL0pBZCtQNnNjdGZmWUtQ?=
 =?utf-8?B?YjZRTHVLTmtGaTZSOTVYcVNrdkJTMWt2aERaMys0azlhQWVrSXdEa2lBNlBI?=
 =?utf-8?B?amhkRjYveFJQRGQ4eFZUaVozaE5lYUcwcWo2RTZndWpzTWwwc25xbHlYMTVl?=
 =?utf-8?B?QUU5ZE5aSnBOeFRzZ0F6WVdSKzN4aHU2bDFhMmhsVVVJVTJrU21IVW44MVgr?=
 =?utf-8?B?ZVd0Wm0zY294Rmk2UGxVMDNqd0x5VElkbi8ySkZvSnlkNE9NclV3Y1FuRm15?=
 =?utf-8?B?OEJqd0J0WDY0OWprdHJ1TFZjZDBCTFR6a3VnWlNmWDhDOGZwZTgxTzJXSUpC?=
 =?utf-8?B?OUtPSEdTWm9acW5jdXlxdHBUOXpJY2N3L1V6TjBUMG12Q3VyV2tpZz09?=
X-OriginatorOrg: siemens.com
X-MS-Exchange-CrossTenant-Network-Message-Id: c09240df-b24e-4bf2-5be4-08df59b718a3
X-MS-Exchange-CrossTenant-AuthSource: AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 14 Dec 2026 07:51:43.7927
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 38ae3bcd-9579-4fd4-adda-b42e1495d55a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: aBXb2mT4BmRtKk7HMdWGMKipcOWVf7vyoMVpaACxkFuS3d7xYnJ/Xi7HHFXOvnYuEfX1/YTYSnZtkgmdROqiFQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MI9PR10MB838709

On 14.12.26 08:19, Richard Weinberger wrote:
> On Montag, 14. Dezember 2026 07:28 Jan Kiszka wrote:
>> And do you have any stats? Both regarding correctness and efforts (tokens)?
> 
> Well, nothing scientific.
> It correctly identified the issues in old commits. But that's also the data it
> was trained on...
> But in general I find the reviews of Sashiko quite useful.
> 
> Speaking of tokens, no, I just glued ChatGPT Pro subscription to it and didn't care
> further.
> 

We have to, for many reasons.

>>> So, please have a look at the prompts, I bet there is still room for improvement.
>>>
>>> If you like my approach, I'd ask the Sashiko maintainers to integrate Xenomai.
>>> As a next step we could try getting Sashiko on the mailing list.
>>
>> Well, integrating is the one thing, and there are some non-kernel
>> projects already upstream [1]. But the key question is who will sponsor
>> the operation? I'm not seeing any progress with QEMU [2], e.g., only
>> many concerns that costs will kill you if you are trying that on your
>> own (heard that offline as well).
> 
> Why so pessimistic? Xenomai is a Linux related project.
> Rust4linux also has it, we can at least ask.
> Especially since Xenomai has not much patches floating around.

No other project than the kernel with its in-tree subsystems seem to run
on Google budget so far, that's my concern. And Xenomai is out-of-tree,
not an upstream subsystem - why should Google spend even just a few $10K
on tokens for us?

> 
>> At CIP, Ulrich was working on local LLMs and tuned prompts for backport
>> reviews [3][4]. While this would likely require quite some additional
>> tuning effort and implies certain hosting costs as well (unless everyone
>> runs on their own notebooks over night...), the approach may provide
>> better control and long-term stability. And it's much greener (to the
>> degree AI can be).
> 
> Sure, I hope the Christkind has this year a fancy GPU cluster for me. :-)
> 
>> For my recent dovetail reviews and backports, I was using Opus a lot,
>> spending something between 200 and 500 token-dollars last month (token
>> economic forbids to let you know who actually charged what and to whom,
>> specifically when working for a large company...). Advantage: only
>> minimal prompting was needed, no fancy agents.md etc. But this does not
>> scale very well to other contributors, obviously.
> 
> Yeah, Opus and Fable help a lot. Especially with Rik van Riels kernel skills:
> https://github.com/rikvanriel/kernel-style
> But from my impressions, Sashiko finds more.
> 

I was way more impressed about how well Opus and Fable (the latter made
really no difference) understood dovetail without ANY additional
hand-holding. I dislike the latter anyway as it can drift away from
reality and confuse the next generation of models, just like docs.

Jan

-- 
Siemens AG, Foundational Technologies
Linux Expert Center
