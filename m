Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.72.44
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797315593;
	b=paCu1doZ6VDgDXbn7dz6SyEm4n4Yi3DxUy7Cv3MyTqUjsAC1iUYvKIusi/yo0v07BlnR
	 r8vr6pcevVlndt89ruraDDXVLjLmU+AknilmAK4Cdo2HTYVh2tv9Pzk3vXxN+KOkjFpfU
	 zjyIFG+SwZE1g8Zd/vi9SRCdmVI5VZtrzTW2QAvxdi+8pWBcZP/E0TIzxJIBvzdiP6kqx
	 0tM53V6EW8PXIHARerIoCOGn6F01EBSt6nWLla9yYFreJMKYTXHjFv06Pk1uhX8OulOYx
	 HdqFO8gddk0AhCZ+VL1GyuN6TlRWqvNWKF3irtfN5u7iQwg3MhM6HELfx/4Ad5j0FJg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797315593;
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
	bh=GPLEZGMzZqGQc11hTgeKmg9cHzb1Us8iDhREKVBL/FQ=;
	b=glVIRfXdmAxRwnlUIv36Bll4UjwtQoty50c6j0M+29BbugTApcHB3IdNEzwob1hUYd5D
	 vwdCuyOczu/Ij2KQsxDa6shKiWPUsVqoPIrnAkg6t/26PxRBg3+1VWN29mhE6q1E3GytN
	 D8SRzsKa9WqZ/iadrFWXiEHh7wjOkHlxJqL+5FjREc+az3IQXDuxLtrrkEgJjtWsWvgYs
	 hSMmagb0xCoJdij2WPd42Ga3gNOq9lsuXlruvd+GWo10zRQsGXb7d097CAo/VyoHUMNkU
	 Zm1E3p1BF63aezQw0isFADOnAkZFF1KzVZd4OEkOmr0oDXVHXrmpJU4a0aG4g/bVnlw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=siemens.com;
	spf=pass smtp.mailfrom=siemens.com;
	dkim=pass header.d=siemens.com header.i=@siemens.com header.a=rsa-sha256 header.s=selector2 header.b=CHL4JLHh;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.72.44
Received: from AM0PR02CU008.outbound.protection.outlook.com (mail-westeuropeazon11013044.outbound.protection.outlook.com [52.101.72.44])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A4707606A31D
	for <xenomai@lists.linux.dev>; Tue, 15 Dec 2026 06:19:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A4707606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=siemens.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=siemens.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=siemens.com header.i=@siemens.com header.a=rsa-sha256 header.s=selector2 header.b=CHL4JLHh
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ybqRkPRHp0rAuMtnJ2UEjc1ndnrsVW94fFSG/OlntPquhQUgWhV7DBHBdJBi+GTJvrv0OCYXrn9us+fnN6/5ZRdR+Mlqm1pdL2hQQlJweCWNLpbMxRjF1ByOewO2gVaQaJB2HPTmsf5zfYt3S8vx99nJwXr3kXbiyOYcByRWzPOWbMkNb4to5HhdEKuo8BhjR2njL4tLV3RL55B7JbbmThpedR1OObg47suoo/ynfpW1aj4j06Omh/3a4URyHXmz1Y0iouxXK6TppdxaSL5Fk4iTFN80f4582BHsfHVtO8IkLcmOn4zjr7xJlhXySbbSqCBuFSqVxjUXtaeDkHv7cA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=GPLEZGMzZqGQc11hTgeKmg9cHzb1Us8iDhREKVBL/FQ=;
 b=ksSeZDwu+coAgdH9+cnDpbNSspWu0ilZycgKlXx80dbgwL4G6ikpPg+9Z0WeadEf1g3OfqWGxLf/X2yMgwW3Rvz/at3j+wT0/Q/o3bUli7/2R/MzlJemL8BCkCLEneZm9aZjtDVbXr2QscUGHmeOgpA8Eis9/q4pKe+1vhjUyTMvcX5ezfqV4t43E7T/rGCIhrsEjHtYo2J+MlUtznqALrxZLjpflR5zjlOxjNwhLr85k27dlmsnCLioz3s58FogidswWxx0wxoreDVBybA59Wt51RsOttdMmFBPy/7YuRz8KE4Yocssvnj4py/zRcRkdzw+HspPkBZewhjwToS/6g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=siemens.com; dmarc=pass action=none header.from=siemens.com;
 dkim=pass header.d=siemens.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=siemens.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=GPLEZGMzZqGQc11hTgeKmg9cHzb1Us8iDhREKVBL/FQ=;
 b=CHL4JLHhmIKOl6WUXOFUyeHtZG0/rNiUYehmvNpALU9FVN7r6mjPgSn1SJo7rCFNss9BzLb79KypVpvPq15pEiD73tjSN4UKhRq97/ldm6x0/N6iG2MuANWwgdfUUbnIU6pCtw+iUHVAtulkG+tZ9yeYZuES4HBPII3gltHih7tbFTbwycN88kv3SiogWmBSX2rc+/PkfRhpsKBnf63iIZRTWKs7mkG/RyB0IJBF1cB8jwVyfsKnM5/hp0FXW4dYss34k8z6d4iWhrtOUO9dE7As5mwcjZLmV8V7hBVi3AF5N7xDyspRRcWFFVYg1kUJdtAx094+zQdmZERwyCl9bg==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=siemens.com;
Received: from AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM
 (2603:10a6:20b:785::10) by PAVPR10MB6914.EURPRD10.PROD.OUTLOOK.COM with HTTP
 via P2P; Tue, 15 Dec 2026 06:19:48 +0000
Received: from AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM
 ([fe80::fbce:789a:27cf:d1e]) by AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM
 ([fe80::fbce:789a:27cf:d1e%5]) with mapi id 15.21.0731.005; Tue, 15 Dec 2026
 06:19:47 +0000
Message-ID: <994b70d3-f304-4330-8ecc-7bcb23ec43f7@siemens.com>
Date: Tue, 15 Dec 2026 07:19:45 +0100
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH xenomai-images 0/7] speed up the CI builds
To: "Moessbauer, Felix (FT RPD CPC OES-DE)" <felix.moessbauer@siemens.com>,
 "Schaffner, Tobias (FT RPD CPC OES-DE)" <tobias.schaffner@siemens.com>,
 "xenomai@lists.linux.dev" <xenomai@lists.linux.dev>
Cc: "Gylstorff, Quirin (FT RPD CPC OES-DE)" <quirin.gylstorff@siemens.com>
References: <20261211123932.568075-1-tobias.schaffner@siemens.com>
 <b023a8d5-d920-4db9-ba96-2a079cbd3808@siemens.com>
 <8cd98bad-33af-439a-858f-986325dc0d3d@siemens.com>
 <617459db-d943-4a5b-b4a3-9ab454f8d375@siemens.com>
 <2f233a6aa4482d56273c929ad44df0d11c627a69.camel@siemens.com>
From: Jan Kiszka <jan.kiszka@siemens.com>
Content-Language: en-US
Autocrypt: addr=jan.kiszka@siemens.com; keydata=
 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
In-Reply-To: <2f233a6aa4482d56273c929ad44df0d11c627a69.camel@siemens.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: FR4P281CA0414.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:d0::7) To AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM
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
X-MS-TrafficTypeDiagnostic: AMCPR10MB992291:EE_|PAVPR10MB6914:EE_
X-MS-PublicTrafficType: Email
client-request-id: 34cc029f-02d0-473e-902a-7f26ae9c580e
request-id: becacdcd-aff0-472e-ea04-08df5a736abe
X-MS-Office365-Filtering-Correlation-Id: becacdcd-aff0-472e-ea04-08df5a736abe
X-MS-Exchange-AtpMessageProperties: SA
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|366016|1800799024|376014|18002099003|22082099003|55112099003|10067099003|261028144727099003|261022105027099003|261021121427099003|261026140227099003|261102123227099003|6133799003|11063799006|5023799004|4143699003|56012099006;
X-Microsoft-Antispam-Message-Info:
	wBf88d75EBJPVmx79q72oY3R2AWTnr+HyXOJEosQWOkAI8LeJhTSS9lsmJTg843tk/HeecfGOacGTRtjFdsEPL3JL9iG4TySXPw9qNVIsmA+RfXSfrHmfYCzCxGvtwVmXBCJAWvf3gPXJWb2B/FlN6KhVPGM2FzO7jJ5UhLRYZaN2Tq7mzXPNkZVK5w9/3Bn3dPcPBPevnvBWbMttpCeFlhTxxa9Bi4h7v+fvWTcyelmpqT91m4ESEThTPHA02Kyduse5k+mMjBnsSpvseMgQ7wn0mHzsec2ZvT43xHkFmwK3bBQtSkQJbNieYKold33gYj/JpRlHxOcdbIH4upgGZAfHjLsAbd2KeFPTqW8i4W3VAMuZz9Nv/mFt+DUgcZDFjwLUaBCIvK/V1fyCyhPnmTR+q/uNf8/k4Va1V05IVUbztrZGI/nto1yQgb3nuC75RCdgqMJuDN2JPoKAxWM7Hny8bkDG6RcJZC/yppHOmrOn291KyqBEeDy37mlUlkgdHm0GH8pTxasBuXH3WXcUhuKCRQlOvxgOHS7UInmolfASETvJyYubTlZNA5wGUECDXsOrEntrxPdIbtaeOviNMlxVJNkpvcyJyvJyIHMpWf6GJHHbFSW2g38ZtxTOCF3zR3ewZty8yjr4QT8n0Yh5qsVXUIqupIL1OGDDW+xLRM=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(1800799024)(376014)(18002099003)(22082099003)(55112099003)(10067099003)(261028144727099003)(261022105027099003)(261021121427099003)(261026140227099003)(261102123227099003)(6133799003)(11063799006)(5023799004)(4143699003)(56012099006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?R0cwc3ZFcHZLc0lBK2RhK1VlWVJWQ2RqZFRQQzNJa2hhU2w0VDBQanRRS3I1?=
 =?utf-8?B?WGpTN0M1eVpzVTlnWGNGZ01qQ2tuaTFwaFhJckI2UjhWMTdITWw1bENXRHFw?=
 =?utf-8?B?UHAwWWV0OGx2UW9PLzJJNWdYemF1YUg0TUxnSmo5KzdsYUVOMjdCbStRcjlN?=
 =?utf-8?B?ZGd0cXdBbFhoMDhxNUIvNmZCbjU2d1dQcUU5Tzk0TnlPbytyRVh2MzhpbEg1?=
 =?utf-8?B?TnRkMy9laGw3cjhZZWd0RDROeFRuMERRRFhESHg1WkRxZStHRGVZUXcwbnR0?=
 =?utf-8?B?MENRUmpJei9NandNcE5WcktVV3paSkVLbFpacEcxc2RhRkNaS3g4YkEralpx?=
 =?utf-8?B?dTU1MmNqK2syTGhYV2ZTWlN3YU1aSER2SjlOWkU4RkQvVVRRK2NnUWgzT25a?=
 =?utf-8?B?bnEreDR3YmhWQjM1Y1JVT2NNVnFhSWt0cFJETCtWbTNqRE83MW9manRjMTBL?=
 =?utf-8?B?NHlrOWhrakJUTEhOd1p6QjJBNFQrT3pwcklqRWhZN0tZSkh1ZnZ3S3ZxZ2J0?=
 =?utf-8?B?SXFRQ3R6SnNzOWRPakhOUkFIZ1NOc0FPYU8xNXJUQktFSTd0VzNEelB0d04v?=
 =?utf-8?B?TDA0L1hVQVhMK1pkTy82S2xkOWNQUmI2Y3FKZUJiL2Y4R08rRUczb0xudUh1?=
 =?utf-8?B?NVV3dzBLZ1drYm8xb2tNS0RITVlQTFZoWXdhNk5UclJFUG1sWkhITnYvVGEv?=
 =?utf-8?B?ekl2REVQenFJSndXelZiQ3Zsc2wyN2NrSmhtUm51a1dDLytaREkybWwwTEdE?=
 =?utf-8?B?UlJKcmtGUTdtNGdIdDhSazQxTEpFOHJkcndBUmFWOTZnNmFPdHAzVjJ2cGVD?=
 =?utf-8?B?NG9VMDBwd29QTVNNVnpWVXRMNXJsNmdDdmQ4QzZ4RDNNSUw3c0tmeHpsNmxZ?=
 =?utf-8?B?RC9DUm9sTkFwL2JKRmp4TkNyREVRZUhscVdLaTdRU2tQQW5hOEZZNnhZUWty?=
 =?utf-8?B?UFBTTGZVRXJZdGxjVEQ5cWdVSjZWcVZKaCtBOHZQZS9ZdW1SQ05teERZN2N2?=
 =?utf-8?B?Y01xZmEvbVFXUWN3TTdhaWRZZ0gwSkJyajFNSXQ4Vm5lTmwwYTRyaHVCdWdZ?=
 =?utf-8?B?MjhGUVdsazB2dkV3aU9sOEJ1OFg2QWVKZ0hJY0U3VFRsUDZzTjIzbDJBeTVE?=
 =?utf-8?B?aHVDQmR5RkZmbFJRVFg1bDdSZWRSK2RpNU1DMHoxS0dhdmxockt6Q3ZuQWsy?=
 =?utf-8?B?Tzc4Zld6Y2dCbTBxYkErZzNWQXFrTFdsWEIxcnBWYTJETkhJM01DczZpb1M5?=
 =?utf-8?B?amgzTmV2ZExRRG41VmF5enFXQ2ExTlJ3K1k3NDZYMXJaZUpLcm9iL2hyMGFl?=
 =?utf-8?B?aFBpNVZ6cDBpWHg3cG1ST09Teis3MGRTcVgyMjRzNURTZGoxVFgvaGkvM3My?=
 =?utf-8?B?YzQ2U1cvRVJSY3pBMDR1allJK29OWHB4QXBKb2QyR3d3WmVQNVZuanRuWEoz?=
 =?utf-8?B?TkdocVpsZklQVDNEcTZpdG8rdGRjSlo4ZHhQekg4c2ZzcGN6S1dXcC9xWStY?=
 =?utf-8?B?d1lObzVESU5zUjl3SVFUMVhsdm1MMlcrNXpYV1J6bVRlRTU0VDRZMVBCYy90?=
 =?utf-8?B?YmMyQVVoOTUyUFc5WVVIVVVwWXVXRWx4U2tBTzR2MWxuaGN2MnJqNXh0NjlE?=
 =?utf-8?B?L0xuVWN2VEUrTC9EbVRmaktSWllPOExZTXJaNm43Z3l4ZkVSRUpHMUlQU0Rn?=
 =?utf-8?B?eFd3cy9qbmEwTTk4cytEZGNrcU51OEppOUYzdUFRMzk3a1BaVTRrSEtVRnJw?=
 =?utf-8?B?ZE1tTFdHVFg3MHFLb1dHSVJHWC9CbTNwM3VubDVSU0pEY3Z0Z2VJdGxwSk1F?=
 =?utf-8?B?VGZwUW5QbFByeTRpSlRFYWxoOXhsVTUvMElqMlhlWTBJcUdvYjl1alRDWkFo?=
 =?utf-8?B?MGgxQUpqc3owSFA4ZGtYcVNYVlBUaWtNaTE5Zms2YlhJNmhWU2JRYytsKzZi?=
 =?utf-8?B?YVZBV3J2ZTlXNnpZRExiQ1lhdDJHTklmOFBmQmJPVzdGeW96aFdKMEZsR0dC?=
 =?utf-8?B?YlBiemNDTmkwRUZLcjFYYk56dG5tMlkxajkvY2dSWko2NGxnVWhYVEJ0bkpm?=
 =?utf-8?B?RldFRHhhdVdkQ0dTTUVMS1BFTENUVTJBSytSODJ4MHl0RTVGSm9LS0lXYlBL?=
 =?utf-8?B?QU1NRFZEemxFT204Yno0bWpSNkNGQ2ZmSmtMTjFVb0RtT1hwYmljZVgzeGp4?=
 =?utf-8?B?ZHM1K25QSVkwRThjZDBzRW5SV3NPTDRlTlBzNlQvc3dycmM1RzRYSThmVk9P?=
 =?utf-8?B?S0NtOGhPUFpONGpWN29tTFJQc0sxQTJhMWdRdlV5TjI3N0p3WmVlZFFSQjZa?=
 =?utf-8?B?dUpsTlNDdERBK3NmTnFDK0Y2dDdQVXE0bXJDdExBQkhocGIrMVdNUT09?=
X-OriginatorOrg: siemens.com
X-MS-Exchange-CrossTenant-Network-Message-Id: becacdcd-aff0-472e-ea04-08df5a736abe
X-MS-Exchange-CrossTenant-AuthSource: AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 06:19:46.9805
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 38ae3bcd-9579-4fd4-adda-b42e1495d55a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: rGXRJ3cNFoxnSy+2qD4GSoCwDE2o0t7WWmmCuFdC7f+zlp/X8EdyOAOuTLhgv5D+Y6g4xogGiqziXk+l+g+6bg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PAVPR10MB6914

On 14.12.26 13:03, Moessbauer, Felix (FT RPD CPC OES-DE) wrote:
>>>>>   * the kernel compile after every new commit, as ccache was lost with
>>>>>     each job
> 
> Sharing the ccache across builds is tricky (at least in the general
> case). If you found a reliable solution, please also share it with
> upstream isar.
> 

This is actually trivial, nothing Isar-specific. Important is to key the
cache according to the job so that relevant artifacts survive uploads
because ccache is not working live against s3. We already apply that
pattern for many years in the Xenomai smoke-test kernel builds.

Jan

-- 
Siemens AG, Foundational Technologies
Linux Expert Center
