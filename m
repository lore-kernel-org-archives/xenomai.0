Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.83.31
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796993763;
	b=CL+dwFApxE0BcHrTuZxpYUmdfUnfkp06KSvujyOq59BqsIfz2tWI+dEvKPcGjS7eBPYN
	 gssqLthOTf06x3n+W1Y5pxHXPFE5E8PTOIU1Uu8ceqjA41OpAovWhrR1ujmN287g5V8Hr
	 aQpcBXiODASnUAT2/MJAYNa5LPC9AvBorB7/RaSdGkWG/mR0wFc9ppNWJsT71maXZqbRi
	 8rbAiiNxY73MCVGcmfykltzdk/5jp3BffEwh1pR8BPbLJMniPFAoPfUPMI7m94CrwVBxF
	 uPAWlyDd0BBqjk7EDtvuzH1Sb15fQG9eHHPMfGZxk706ke4U8bYh4k+pPU7ntsQDD3w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796993763;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:
	 Content-Transfer-Encoding:Content-Type:X-ClientProxiedBy:MIME-Version:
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
	bh=MxMYqeTncpZUvSkrfD99QAgpOF+SAulcq0u+qgpGkPU=;
	b=zhWlgNATSlbsSZCoyN95hZsnbeSEtq1yZXeNGhJPHfQYbeVGBiec+A8RiORYLcCLGmPT
	 HWjVcBd9iiGZ62lf8qXzHXWaDtv3mU3+8qSlyLg1UIFalh3OfMFzJU1BJaWzpA+mufCnZ
	 zcq9otLt9usXGnW+8NpPBDtBnTzEQIlA3gOiltiI2JisVFiRvOdBQ83lmts4OTUwVGCS0
	 c1RiPONdfqf9cI5kFMkb63LeRqw8ccVh1mVGom+LaB5LJVSegoIoxkipUtR8XLEZoV4oL
	 tlTX7ewh8CIetPKz2jQdEinvkrQ6JA3xsJMn8nUT9FFnn7UvNSi4Z+sbukMNPk5TtfQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=siemens.com;
	spf=pass smtp.mailfrom=siemens.com;
	dkim=pass header.d=siemens.com header.i=@siemens.com header.a=rsa-sha256 header.s=selector2 header.b=SijkAmae;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.83.31
Received: from GVXPR05CU001.outbound.protection.outlook.com (mail-swedencentralazon11013031.outbound.protection.outlook.com [52.101.83.31])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B79E8606A69C
	for <xenomai@lists.linux.dev>; Fri, 11 Dec 2026 12:56:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B79E8606A69C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=siemens.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=siemens.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=siemens.com header.i=@siemens.com header.a=rsa-sha256 header.s=selector2 header.b=SijkAmae
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=s7/4uJgIq3NcBhsbMV5TtO0PVtp8mlj9vWpl3SvB7aWge6AD/EXspjkAsMELIVlR5v05FvJkVsoMzggsyaXUgeTK5FVF3j7IVzMRzzqqgwRJ6vgE6sJXmn6HNik+n2fjQUSEpof316mnMSDNK2ndr136L/9OpExmpmHjhVB97KZ6yk5px6TBh0HkmNymMGheVYKij+Q4mRD77Yt4/je1RQA4oF/3EzkNFgNYwd4+sKpoUlFmZZNlpspal+rFlIN/scZdyrfnlWyW05mmzqFm+fd90f+ywLMAs3a0nkGI99edB+7r3V01KpH7xC9dT30P5KNapk5e8/6P0zAFTGFOnA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=MxMYqeTncpZUvSkrfD99QAgpOF+SAulcq0u+qgpGkPU=;
 b=qfeapi4Pok2u/GcJDAH8aOMT7qeUHEq2chshuywj2RWD7xKcCbVaseb885PsaInVdkwVu6qFpw7a6Lkv/XzV7cJHm1sF3i14zxlpAlorlHRXsCp0uUCyDI5gpYc5+eeOpCxk0WVVZVSutUt/FORy4iqLxGyDt7BNx6OFuPLm2Lbhh1TBJUa3NxLsvRA7h8IQvCLDsQjF02pR7ogAn/wKdos6aBV0fIMGx8llOpdh0q1nDWEZqv7hjdYtjEbOS/3SWlsGOMkngm+ekxBgiqwCL7AVUnnYgee9QpMlE+Dy7Nzgq5bI7Ds/H1kcVTb28JK5YUhcg/Xfxd3Jr3PmTJN26Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=siemens.com; dmarc=pass action=none header.from=siemens.com;
 dkim=pass header.d=siemens.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=siemens.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=MxMYqeTncpZUvSkrfD99QAgpOF+SAulcq0u+qgpGkPU=;
 b=SijkAmaeAxf6zOmlJ4Nl7bwXKujvRSzGnUrq29up7GftZz/HfQUkF8VeqkfcTKfKz8h1o9SR44+uRApxIEXsONtkyVqhXZW46sJX0RdfrME8d/vfDCEwPZpHnbr06C6995lQk07+Axsbx+yBSC4wzC4rIPEMfv7p77VgqgwW7rCqUibIwjnvFn3M76HM9RS/ZjVYNtkJVtX3FYzQZowvAxITZhwahrAKwCEMEimfp17mF/jutApSofNiGszxqCcFjZD0F3GoPlcRaby8TJizWKrmxlJ0j3xh26nB3uSpMc6BsOvFUyYtU1n6mmP4ZvbiZ81yG4ZKyWOz6o26vPBPCQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=siemens.com;
Received: from AM9PR10MB4992.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:20b:3dd::5)
 by GV1PR10MB6196.EURPRD10.PROD.OUTLOOK.COM with HTTP via P2P; Fri, 11 Dec
 2026 12:55:58 +0000
Received: from AM9PR10MB4992.EURPRD10.PROD.OUTLOOK.COM
 ([fe80::5f49:b0e9:d295:22d8]) by AM9PR10MB4992.EURPRD10.PROD.OUTLOOK.COM
 ([fe80::5f49:b0e9:d295:22d8%6]) with mapi id 15.21.0731.000; Fri, 11 Dec 2026
 12:55:58 +0000
From: Tobias Schaffner <tobias.schaffner@siemens.com>
To: xenomai@lists.linux.dev
Cc: Jan Kiszka <jan.kiszka@siemens.com>,
	Tobias Schaffner <tobias.schaffner@siemens.com>
Subject: [PATCH xenomai-images v2 1/4] xenomai, libevl: add the commit to the version of branch builds
Date: Fri, 11 Dec 2026 13:56:18 +0100
Message-ID: <20261211125621.571369-2-tobias.schaffner@siemens.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261211125621.571369-1-tobias.schaffner@siemens.com>
References: <20261211125621.571369-1-tobias.schaffner@siemens.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: FR3P281CA0087.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:1f::9) To AM9PR10MB4992.EURPRD10.PROD.OUTLOOK.COM
 (2603:10a6:20b:3dd::5)
X-Mailing-List: xenomai@lists.linux.dev
List-Id: <xenomai.lists.linux.dev>
List-Post: <mailto:xenomai@lists.linux.dev>
List-Help: <mailto:xenomai+help@lists.linux.dev>
List-Subscribe: <mailto:xenomai+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:xenomai+unsubscribe@lists.linux.dev>
List-Owner: <mailto:xenomai+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: AM9PR10MB4992:EE_|GV1PR10MB6196:EE_
X-MS-PublicTrafficType: Email
client-request-id: b1796df3-1393-47ad-b4f6-f77731e6ffbd
request-id: b3b9a83e-fc1c-4a66-7942-08df57861a03
X-MS-Office365-Filtering-Correlation-Id: b3b9a83e-fc1c-4a66-7942-08df57861a03
X-MS-Exchange-AtpMessageProperties: SA
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|23010399003|1800799024|376014|10070799003|55112099003|22082099003|18002099003|261028144727099003|261022105027099003|261026140227099003|261021121427099003|261102123227099003|261009221727099003|261021123027099003|261009221227099003|261009223027099003|261009223327099003|10067099003|261009220027099003|261026121527099003|56012099006|11063799006|3023799007;
X-Microsoft-Antispam-Message-Info:
	cXuvh/CqN04nbxQLpgJdcqKIVyecAE+BO+rh/EvTNG/VWUQYMlQMMUsVxhJR35DI5DsIdEOjnUanKFeaah8oQxTaYvbCVnuCiZGdDkkQ4gw8EgxqRT7RomcWdXqWhdNgNvLsLZlJs5JT3xEF/scSoFI+jo7h+xxqreA0xwLFvrTCNImTkGmbLoWnti+QCfCqfsqUHNQaEWFPF1yWLVsWGy4YDuH83GzVZkQTj0ZNd398E42hlaYd+CqIIWfDDXe1gDx+3vfp81NsOcu2pVw+hSqDFJVUusa7iAjwaJM39gGGUq2EMp7UxGSWTTHjkN/YghMFQTCNDV9CZezmGyKf6z+iNUMtKrg59nv0VnqR0kD2x/vDIMSsViWk6UwUMszDq+ein0Cac8mI6cQ4GtiNmcN5RkmrLOviuejjNStKlxOjYJk5WLmhOuCNy7ku7ecotRtT0FH+xfTGgIK8jB9k1vCPfwQVidBPGrCi/IIdU9IpJ7tMec7v8jJQuqIRiyiiaNVVWYpClfXUiLodGp8/V/xzlMdiEwMx3Z9OkNzISfa+m86W7YTKQDO8SCIzkVjBtA1CQzIUdSKLu8OotDQW2tGNbrQL2psmoIuMN4CdLvaeu8BYxshMK+D9ykJOkQYP1sxwFEjJuXE7O34JAXsfo5lzf11WYtq71ESXf017iBg=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(10070799003)(55112099003)(22082099003)(18002099003)(261028144727099003)(261022105027099003)(261026140227099003)(261021121427099003)(261102123227099003)(261009221727099003)(261021123027099003)(261009221227099003)(261009223027099003)(261009223327099003)(10067099003)(261009220027099003)(261026121527099003)(56012099006)(11063799006)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?woNDa7Vc8jQzyPYXnLpRP4OuU4HSc7vos2nmWglDobji2lH/hHlNwrRcIi4U?=
 =?us-ascii?Q?4/f1vohD3ijRU1oXqz9OrgcpSo/UXnJvW7XyOD3/c+4fom4sGj3qodxHtQG8?=
 =?us-ascii?Q?KuZM+gHRLBWLUQZG6psqCYhauREOIrCa4H98F6BMkxl86F9nFxh88K9GrSlQ?=
 =?us-ascii?Q?qjv6oH/oNXoTHYA+dg6qt4v0fI7IWFy9QEPZ5TdVu5OOSXmd3R9ZQtUa5rI3?=
 =?us-ascii?Q?s+0VR/Lux2V8Q3t+ksMbt+jwBDsqz15j4368Z5yeSn7EP1RUhzPHoQuXPGRZ?=
 =?us-ascii?Q?GOSOWsQkXlGFSB1C9g/CXiDdfl9OKGVEeji2CQe20cXFKFiOwkcizjy4SfCJ?=
 =?us-ascii?Q?H3BWXu9LIfDPjiH0KXfT4erpleaVIvMGjhNRH9XWGBsHmaZTXN3x17EkVGKF?=
 =?us-ascii?Q?0gOXoaWn6/E7zGXADn80aMzt8GAUqLprZmHYAiosd+o6dEkNP2xfriQj1oVU?=
 =?us-ascii?Q?wjO8eG6dhfKUXXuSUkdPdXtK5vUXO8JkCszcsZoVzskxjEelfVXy0sr4i6p0?=
 =?us-ascii?Q?4GuKyl1/X8V/kFk77qXH7e+V9qOB8W2DjLR7rPN5oQHAB5iKlMR84gAXxVy2?=
 =?us-ascii?Q?XJlblBPa0s4EmkNBl0+DaDpA7PWaUfK7O4ZmNftOm9FGlLaCTPZjw3+C2ATh?=
 =?us-ascii?Q?hzR3vIGEjVqEnmE/KoNUffQmLy1uEewkjy/C1mxHbJHCROeSWQ+WDg8S0Qkg?=
 =?us-ascii?Q?3xfP3V03XcqRnD8pjOXbfTE94Ngn5bF6NLubE5BJBITGHzYjThth+mSupnHc?=
 =?us-ascii?Q?yWiojlYGmW/U8MElf9itRsGQV5Dm0iu/uLQzPqBS6BSS3g5PudfpbGZHJ2Px?=
 =?us-ascii?Q?W919SznpYvhOCsqmzuP00Kg4VNiJFZR638L2J5CYA7V6QIPqDnzuyi8ynq4R?=
 =?us-ascii?Q?8GSYuetxWRQIiE64PyXkeQtf7/9LN7WCtE2BC8wFLfiS6NhGMRX48L0ax84R?=
 =?us-ascii?Q?/ZN5lLO4+ftZQ/gVJq7YFRV1/0gJbDeLFcm4v7He+wZnvWtYseDCS38xsBnQ?=
 =?us-ascii?Q?EXNLVCgNg1ffHoPtlfnuTbjyxRF3AtaljlvkT1upWODHdi8DZ8vV5FKB938J?=
 =?us-ascii?Q?yKSb5Mu9nMU/Ut070j8iVcLNMsNKkW8zXLjpEfyL43AO3zerm57+yeDHWNRG?=
 =?us-ascii?Q?t7YfHMN1KLXltEJ4PsAxer5la/aGVN4GndoOZhioORJ3kfnDTvG1asVy8UCu?=
 =?us-ascii?Q?rnp43ulSI52X6zQb9hp950WxHxPZ/nlYNJwd2DoDH4JsUpTrvY2sClMBX59A?=
 =?us-ascii?Q?y169ju9WYtROACqIZSaeDD9dQPZiGl334T5zso+bpOLt//gzyEF4f/pFxNng?=
 =?us-ascii?Q?KxgQUB5yf9VyDdr9at9IbB+wfywGhfpzoFzMYtN/fmsLWnGRyaZWxbpcZKqO?=
 =?us-ascii?Q?MgixJFTRDmwxGSddlNGl0eob56Vwga0k0sCb8FKSQC8XfPfon11os+6qWvt5?=
 =?us-ascii?Q?+Hu/4r+t/1v5bhuFA0meDEuSTq1Zf6Iw/b6e83qmOJfTOyd3fW8Lks86KNbC?=
 =?us-ascii?Q?/5KNobX4/zzlQaKURIgUFi/ahVvjXmoXKcmCpkJ3zE2WyVjBFLH+bIab1Ezd?=
 =?us-ascii?Q?0DxlKrhhd7vZjAgllru29nZBb+73rNAQMbJ8nCGxcDY0dMeklGk59AGJUzUx?=
 =?us-ascii?Q?LlgNwWEhYsjvPcTB0+iB3Y1g9xqyA374lP0e9+Zl5FxyjI26pQJWHly+EA9Z?=
 =?us-ascii?Q?8k+O+YOLhqgIKypsJJ6oAlxVo+x3pdZIK1dNcd3E3bvfENQpYODH6jc4t968?=
 =?us-ascii?Q?BUj44Ah3l1LspYV4tkOywUWFpasUnWb3Qn3DfRmIZvUGJab+RIq567xlTFLx?=
X-MS-Exchange-AntiSpam-MessageData-1: YZAuQ7IQQkbhxX1jx/NbTBTS+1czRYu+dg4=
X-OriginatorOrg: siemens.com
X-MS-Exchange-CrossTenant-Network-Message-Id: b3b9a83e-fc1c-4a66-7942-08df57861a03
X-MS-Exchange-CrossTenant-AuthSource: AM9PR10MB4992.EURPRD10.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 11 Dec 2026 12:55:58.4750
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 38ae3bcd-9579-4fd4-adda-b42e1495d55a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: XP+6X5x/zOECmETX2+O9nBwjmAsrW5jGay4l0qAROgeK2VwRqPPbgJRlYCLAyJpISZHfloyX9SF8NqNXLCL1bOo/PTlULWA0woBdT4qZ+FI=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: GV1PR10MB6196

The xenomai and libevl recipes that build a branch head package it as
e.g. 9999-next, which does not say which commit was built. Append
-g<commit>, as the latest kernel recipes already do, so dpkg on the
target and the package names show it (e.g. 9999-next-gc45ba49170).
Release builds keep their version.

Signed-off-by: Tobias Schaffner <tobias.schaffner@siemens.com>
---
 recipes-xenomai/libevl/libevl_master.bb         | 2 +-
 recipes-xenomai/xenomai/xenomai_master.bb       | 2 +-
 recipes-xenomai/xenomai/xenomai_stable-3.3.x.bb | 2 +-
 3 files changed, 3 insertions(+), 3 deletions(-)

diff --git a/recipes-xenomai/libevl/libevl_master.bb b/recipes-xenomai/libevl/libevl_master.bb
index f59949d..e9f3bcd 100644
--- a/recipes-xenomai/libevl/libevl_master.bb
+++ b/recipes-xenomai/libevl/libevl_master.bb
@@ -15,5 +15,5 @@ GIT_BRANCH = "${PV}"
 
 SRC_URI += "git://gitlab.com/Xenomai/xenomai4/libevl.git;protocol=https;branch=${GIT_BRANCH}"
 
-CHANGELOG_V = "9999-${PV}"
+CHANGELOG_V = "9999-${PV}-g${COMMIT}"
 SRCREV = "${AUTOREV}"
diff --git a/recipes-xenomai/xenomai/xenomai_master.bb b/recipes-xenomai/xenomai/xenomai_master.bb
index 7438f63..774aed6 100644
--- a/recipes-xenomai/xenomai/xenomai_master.bb
+++ b/recipes-xenomai/xenomai/xenomai_master.bb
@@ -12,7 +12,7 @@
 
 require xenomai.inc
 
-CHANGELOG_V = "9999-${PV}"
+CHANGELOG_V = "9999-${PV}-g${COMMIT}"
 
 SRC_URI = " \
     git://gitlab.com/Xenomai/xenomai3/xenomai.git;protocol=https;branch=${PV}"
diff --git a/recipes-xenomai/xenomai/xenomai_stable-3.3.x.bb b/recipes-xenomai/xenomai/xenomai_stable-3.3.x.bb
index 132d1ce..9f92b6d 100644
--- a/recipes-xenomai/xenomai/xenomai_stable-3.3.x.bb
+++ b/recipes-xenomai/xenomai/xenomai_stable-3.3.x.bb
@@ -13,7 +13,7 @@
 require xenomai.inc
 
 XENOMAI_VERSION = "${@d.getVar('PV').split('-')[1]}"
-CHANGELOG_V = "${XENOMAI_VERSION}-head"
+CHANGELOG_V = "${XENOMAI_VERSION}-head-g${COMMIT}"
 
 SRC_URI = " \
     git://gitlab.com/Xenomai/xenomai3/xenomai.git;protocol=https;branch=stable/v${XENOMAI_VERSION}"
-- 
2.53.0

