Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.69.31
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796557617;
	b=nTUHKWPwfV2seDvjiKXTwi05Ez/+YNz0HGUp4c8ItvEE1Jppj8tpkIDklgErIHX1DAOh
	 ii0uGgUb4+VQN+DHbCUJbSCblYm2IqwzrRUSIHGmMbeiGIB6OaNxMh89I3irArPml1YmO
	 hw7ajy0Tq52XpAMzHvE7vRfQLrVQsKEIIHdpC+NIrj71kuiYDt0oD0LCVihvxtNn35h/6
	 18B8vr2Buu7ciCEp3+j1JQLO/zatbk20U+4udHyK+xA3zF/JJySkF4lKPQU97J5SobRuJ
	 UMlqXYzz6C4VhjtgSdmiQFb4HEU8KUC2grxzPvB0pk4EdhGQtG1Yr8uItPocrtFba/w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796557617;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Message-ID:Date:
	 User-Agent:From:Subject:Content-Language:To:Autocrypt:Content-Type:
	 Content-Transfer-Encoding:X-ClientProxiedBy:MIME-Version:
	 X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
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
	bh=jw5Yqjlqmkkbhn1gMVoMSXlEqmAPBzEwXdWJr8gKmGs=;
	b=QS4FuRXxhdBQxT3r5LWy7JXswZIBP6LUFV/R3OyscXOFBRp7+0584GKByYTsthhHGIq6
	 rzWs1CvdE2Msh+B1f5TB51aqfis4bBKikfgxns4dgYYohHjCC+OXSaXMXKW+3gUyrB0ER
	 uvNvz8Yxm24YV1whLhT0EPje4irpyTHxbBkXA+qMCmlCF46WyXvj643fuvZ5ffP/MhzPP
	 WpBEB2G8ozhtRvjQEWOQ/16H1qj+KIvQB+4NoWlJRwVzRnnHXCxNmzQsDk7hDparKP14e
	 okzrpaR2Jjk3GcwPfRjmA+rlcIdZvn7d7rjSXO4/wpbp49CG8hSB/4Y97BqBazIsHbQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=siemens.com;
	spf=pass smtp.mailfrom=siemens.com;
	dkim=pass header.d=siemens.com header.i=@siemens.com header.a=rsa-sha256 header.s=selector2 header.b=sfS341yg;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.69.31
Received: from AM0PR83CU005.outbound.protection.outlook.com (mail-westeuropeazon11010031.outbound.protection.outlook.com [52.101.69.31])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9A881606A32F
	for <xenomai@lists.linux.dev>; Sun,  6 Dec 2026 11:46:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9A881606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=siemens.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=siemens.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=siemens.com header.i=@siemens.com header.a=rsa-sha256 header.s=selector2 header.b=sfS341yg
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=f2qCtQBxOtRJl18CFVx5CLO/8fUusUn8/fY5EjH4+J5OfbyZOGRBiJ1heIaaXfZBE/wv9wAhf5OE9txXAnFNgDqME6UbsY+5LYW2VMlkIGQ4KsYfjedU8Zh3E1X6b5o5haArBgap270tcXH2k/8J9r5+nzMq4wRsCgB1eP2wfz8SGGduVHKvgaCBKITk6vLg+TOHF5UGQZPas4eCnAKBN/kyAy28cjpK1I1O49Jy9waFSnZ4iM7daVaTB+kjDyuyucexCRCuozkpfKAPsVJg2rJiLPRtB/YxGxsxWuYyVc6hpb0TpVlY0ZFsYH1fK7kRJY1m2++3plKgKhvpIUeKsw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=jw5Yqjlqmkkbhn1gMVoMSXlEqmAPBzEwXdWJr8gKmGs=;
 b=hvTbNfzhCYxqFhmNIBbCGTychqh7BkFW31gUZfNXhuTnImAW2gbtKpf/O9wMlC7NOl6yYs96vLxP6cSOjNeOyb2fN2XsH+Clh88n5JiitDIMBL+hgSuzfIMPFY0t/Sg6aGhTK5dIc9s8P6LKaEx13hyzBYrTnjNrjnUrR7KmbwhLSqxRs5HzDXfL/shsnoj/4V2au12ooh7aUFt/8uqPnGi28l9VbYu8RoDSfZT7yhjGYaHbP3wRh15v6pZSLMN4JY3B7e9ny09muevye7qMAwfIgAL+sQA2B9EuAiNVV1+eExh0CLFJ25qdFvcTAA5GvNYQQsjbDYxHVt6A3qWNDA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=siemens.com; dmarc=pass action=none header.from=siemens.com;
 dkim=pass header.d=siemens.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=siemens.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=jw5Yqjlqmkkbhn1gMVoMSXlEqmAPBzEwXdWJr8gKmGs=;
 b=sfS341ygzprzmx+S8W8NXOPS8zsMO8MHQ0Jkkvzomg+aBCmaMQLvNSBe1clbCHfe2KFCO0p/vzzcNeu6ngEABk99UqZgeAz3zlTTCapT7ZF591/cUkFYYYuHY9xZmBeZLgAkDmwmf8wpgCAZHDJfIr8j5UC3oa8fIaypRZdCSbv9okMeKmhg0gmMZUx+e0w5peXgSCmhHmUE09nEv7WtHDGCTKQl9y7L0dV+HhUW847/Y5dPNPCZcAsEMwJy1eREbKwvVEQQOIvmku5ECvM5XVUxUGmHDe2pgDwLn4USeJtiSJGp1Bs2TaawE9yxSCbYABenWPTQ7qvVBDet7lsiRA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=siemens.com;
Received: from AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM
 (2603:10a6:20b:785::10) by PA2PR10MB8395.EURPRD10.PROD.OUTLOOK.COM
 (2603:10a6:102:419::5) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Sun, 6 Dec 2026
 11:46:52 +0000
Received: from AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM
 ([fe80::fbce:789a:27cf:d1e]) by AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM
 ([fe80::fbce:789a:27cf:d1e%5]) with mapi id 15.21.0709.005; Sun, 6 Dec 2026
 11:46:52 +0000
Message-ID: <59fdd057-e4b2-481f-a4ae-8ea3eb93e475@siemens.com>
Date: Sun, 6 Dec 2026 12:46:51 +0100
User-Agent: Mozilla Thunderbird
From: Jan Kiszka <jan.kiszka@siemens.com>
Subject: [dovetail 6.18..7.3][PATCH] sched: irq_pipeline: make migration check
 oob-aware
Content-Language: en-US
To: Philippe Gerum <rpm@xenomai.org>, Xenomai <xenomai@lists.linux.dev>
Autocrypt: addr=jan.kiszka@siemens.com; keydata=
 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
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: FR0P281CA0063.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:49::11) To AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM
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
X-MS-TrafficTypeDiagnostic: AMCPR10MB992291:EE_|PA2PR10MB8395:EE_
X-MS-Office365-Filtering-Correlation-Id: 2c2ac9ec-74ce-4f63-47fe-08df538e9eac
X-MS-Exchange-AtpMessageProperties: SA
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|1800799024|376014|23010399003|55112099003|10067099003|56012099006|261021121427099003|261022105027099003|261102123227099003|261028144727099003|261026140227099003|18002099003|11063799006;
X-Microsoft-Antispam-Message-Info:
	8MF6rkYQsuZztZVX5+12VN7dU9A3C5P3/NhMu5u05QacQGu3OYbHJLU9lfEa15ZomViTbkZyVP29nCvyWAef4AF2syDvv+TrzyR0xHZ/9mSEa59MYGAn1Ij8IWZQabdgWL9lv4C/PSm/O4j33VVVXpg6po3ekbr8tqqaK5js7CPKbiLHdendA74vMcgv84QFF813cxqmSy74fMOECAGeuc8z6a7lAcWaKwMnM5aYaviv2YuYjHloHJH3UX/PWW4zgy+WoKbsSTLnQhLYvT9y2+E9IDYXNVr1zo7ibrab9UexYH9VwZe2WTnFBi0PoQgJcIrgDT8UDdPvGUt2QkbPXxYLwdvBNWoIbtjHXzJHvlFYbOXLodTPPwsg3IysuVm5rAFNJyiv5B9R2RvGJqej99CmG9u9IKH3JpH8iclqMaSvzbd4A98KXJb7Q4VKnil5OFIAxxZ1DLFdi7t8dBQ+P80BDxYTQCXFKzhMrAwtZTnR9rWlqnU9jN3n4rZq51M42PkD6B4IOFWFlM0UCRQdWaEwbkvGS0xz4mD6Xmambq4CtCo5xelT6deRZLqUUkN9cZu+fbINR9644TJMsxPYYj0RwN2SsjfhuQx8R7Rm7mNsv346p0E24PcnJPTmsUqA0gNxtn4V/a/G6op4xYHfPjkTFkZeg/YqFESQhuvWqK0=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(366016)(1800799024)(376014)(23010399003)(55112099003)(10067099003)(56012099006)(261021121427099003)(261022105027099003)(261102123227099003)(261028144727099003)(261026140227099003)(18002099003)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?QWE1bG95aDVsc2V3QzVMcjZVemU3MTdSL0hVKzBzWVpGKzFCME0rY0V0VTQ2?=
 =?utf-8?B?WFRIaDA1ODZyQXgvQi80WXVYcGtsL2VxZzNvN2U0bXVKOGcwaXF1elJoWldi?=
 =?utf-8?B?QlhEQVdhcGVnMmFuNUgxUDVWQ2ZEb0NBQ28wSXdaWnYyOWRNb0p3OXFlYi9a?=
 =?utf-8?B?NDZiakg3TGhUZXFpUUNyUFJnSkUweXJuS1BqdW94N0FZdWIrN2xuMUoyMjBY?=
 =?utf-8?B?amZHTXlPTXFvQ2ZiYVJMUUxwcEFMbzg4UGR5YVd1VTZxTnZ1ZGlXeFNWVHp6?=
 =?utf-8?B?SGRIZjJSTlJvSDJwWE5kQ0RuY3pPaUQyKzlsUFpTSXFEU0tJdjVUMGJCbTE1?=
 =?utf-8?B?YVJGYmVhL1huaC9ZVEIxN1pudnR0ZjV5N2swZjk2NU9WLzlseS9IcWF6Qmt0?=
 =?utf-8?B?WXlyS3FmZGdFL1Y4S2ZVdjcrOHlrRmlkOVdnY2xXL1hUZVJlVU1hRTlnbXZN?=
 =?utf-8?B?bGUreDExbHk3VmNJU0Y2VnFKSmRHNzBRd2RwN2g1aTd5KzFmNStuQW51Tnhh?=
 =?utf-8?B?aHAwRExWcjYvS2d4MDd1SDhRM05Scm1QOG1lMDhEU1lpSG1nTWNPSUEzMEVp?=
 =?utf-8?B?SzFhWCtta1BTTG5BeUZJQlJTY1lOeEtvY3hOd1hBeExxb0MzcEdrMndHK1pQ?=
 =?utf-8?B?cHFrUTlXWXhBVXowSXp1SWZoMUlKVExyYytjNXRKcEFUc0JNSmpmbTVIM3ZC?=
 =?utf-8?B?VERTUlhwcWNzZjY1NU00TkxXOXJrN3Y5b1NId2RZVitOTWtBTVpZOHBNMnUy?=
 =?utf-8?B?N2J3VHZvSUdIbkpGWXY0bUp4cGZtZ1FLYTd3VlVyb1lkQ0dJYUU3R2V0eitz?=
 =?utf-8?B?SFU1R2NtbkRLdE4wQ0xQUmhucHlYZG1oblFvaWxpeTIzd1lhNkhlVW40SWRE?=
 =?utf-8?B?ZDgyMlMvQ0NMU0o3WUxHMTByS1B4Tk16dStRbllIYUMwNEVJc2loNUUxVVVY?=
 =?utf-8?B?THh6U1IxQ2RUTDFRbEVOWlRLeWpMeXIzaEpTeG9qSzZTOEZmNW96d01nK3BE?=
 =?utf-8?B?ZE50ell0VlBtWUtjV3NGR09CQkl5a1EwUHd4dHNwcFFYbnFVQnNlVy9NRmJD?=
 =?utf-8?B?RHZKL2IzYzl2bDRoTHhoT3lJMGtaSGFpamdkcHR3TlJrMWxmN21NQmpIM25j?=
 =?utf-8?B?UEVvRitIbU5CZnRrcHJkaUlmTTFLTUxDNk15a2d0TU1ydDFkbFNyODBNUUZW?=
 =?utf-8?B?Slc4amxPVmZZVFE2cTRSczgyei9BU2l6eEEyTnR3bUhseVltUWRVSFB6STVK?=
 =?utf-8?B?Z0dkM0tPcGtGNGUyRXBxUlVacmpTcDZzeTdJWEZoZU1WSlBLd09aQ0g4Vlcx?=
 =?utf-8?B?WUJlQVVwTGR6UzRXSGFMeHFxNTBIYjRUTmFDK09QbnU1N2R6b2ZpV2dhQkxh?=
 =?utf-8?B?aituNTkyQWxBb3lMWUxCYW0rYUh1VU1telUwaEd2dXhteFUvbjNlUFNXT0tQ?=
 =?utf-8?B?d2dWd1ZDSTNML2hPeWJmZGswdkVnYndJK2MrUjFsS3JBbHdBZXV1QUN3Z1FQ?=
 =?utf-8?B?Y3FPNHo5eFBXMWkweUlGOFpsWlcxUXhIMU14ZFo0N3JwQ2s2b3BLQlNKbk5E?=
 =?utf-8?B?VGVLNHdPU2dlaXBEYlJ5bmVMR0xGVWVEZnE4cFdXWnJ0WE4wOHVHNkJFRko5?=
 =?utf-8?B?em1yK3E5YXR3cG1mU1BIRHFneUpYemY2aHBxQkpET1FtZnlGK2ZIUDdpTWM1?=
 =?utf-8?B?ZzM3bEE1OFZFR091V2w3UmNod2MxdURKRTlsdFQyay82Q2ZFbXFyYm56OXdH?=
 =?utf-8?B?NUFCM1BlY25rdG1JZEJ1dld4Uy8vMXUxTjFNQjRkcytqRXRoRGphZC96dWRt?=
 =?utf-8?B?a0x4Q0hEYTZ3V20xRVpoUENhbGM1L1BkQmVDSDVVWloxRjNKTlprTitQSEIy?=
 =?utf-8?B?UkZLL21LbStvUGlJS3dwdHoxdkNrRkxBTmtXczRpWWJBQzVDRHI1OVdNTDlP?=
 =?utf-8?B?a3N3S3VXVFNycmp2RHFCaXhkRlo3TjdhZFBuOWJzMk1hZzR6a0VidHBxK1BM?=
 =?utf-8?B?L2ZsQSt6VU5weEpXRnpITFdjbzlUVmo5QytzajYrdFlJVnM5V1FDcDU3T0JK?=
 =?utf-8?B?Qk9XTTJId3RqMEVOc2pRQjlpSDFUWjc2bFJIMTZCcm9yUDgyL09lTHFjSXZL?=
 =?utf-8?B?dWszUWNTekZkTERNY2RKckorU3lVM0pHdkpNTW53TWkybXFyM1BSazV2M1gr?=
 =?utf-8?B?eC90UUg0bzFoYm1HT2tEUThPaDhHVkRTNEFLWVBGUEFBSmxZdHZyeitHUUgz?=
 =?utf-8?B?ZVB1N2Jtb2VVcThxaFpjMXNpTng4dWF1djc1WGFNVElLOFo0cmhONHB4eTFl?=
 =?utf-8?B?d09qRFY4NEZ0bENDUXVzQ25Id2E0L2dkVFliYTBaaTIrRjNzeTBIdz09?=
X-OriginatorOrg: siemens.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 2c2ac9ec-74ce-4f63-47fe-08df538e9eac
X-MS-Exchange-CrossTenant-AuthSource: AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 06 Dec 2026 11:46:52.3597
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 38ae3bcd-9579-4fd4-adda-b42e1495d55a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 9irlL1lysHhJJio7MfLv8JrNcgYfwxMKMWkjlds5Kq3d7gZpVnS2oiOqnIn9lwsABqPyeLJeQ3gtkRf+VFvtFQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PA2PR10MB8395

From: Philippe Gerum <philippe.gerum@exail.com>

Signed-off-by: Philippe Gerum <philippe.gerum@exail.com>
---

The LLM says: "__cant_migrate() lost its oob check in the v6.17 port". 
Let's restore it.

 kernel/sched/core.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/kernel/sched/core.c b/kernel/sched/core.c
index 919cb0e775143..74c457a3e3c18 100644
--- a/kernel/sched/core.c
+++ b/kernel/sched/core.c
@@ -9381,6 +9381,9 @@ void __cant_migrate(const char *file, int line)
 {
 	static unsigned long prev_jiffy;
 
+	if (irqs_pipelined() && (running_oob() || hard_irqs_disabled()))
+		return;
+
 	if (irqs_disabled())
 		return;
 
-- 
2.47.3
