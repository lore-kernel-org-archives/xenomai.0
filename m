Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.69.63
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797001262;
	b=yN645zh1Ia37EHUS6AZuWrzvNqIUSO19grd9kFf6V/p864tfcTxRpuNn8QzcpNgVBA8C
	 Gus1dlypgop8Dz2n3hlWtv9xqW7fze3wN5m86i3WJffygMMh1qRxFPJd2fW7HXZFn9fR5
	 KGOJZosM8TMo1gHGmhKANJWFkWorskpUj37ynhQb5C29BTSrrE4DxMAjrrJ1CmVtXmEuz
	 6lhglVrc7596yePHH2HjiE5qfRmNZCQ/nRRHM/Do6aWu8NVfnNWyPNUq519eQGsLKD7sa
	 epSZlQ4zejf2RxEmTFpGPyCuxLa8K91WMP3jy+PBXIvlYP1T3Vw0K3bzPtl4f+///yA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797001262;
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
	bh=2ZPgkqU8bmQ6uP6UBTnh4gUszhgJ6Tp1amOI8dklREw=;
	b=zsoKYw6Ille4o4NBpQ/xMwSC5cWFyAiGuzGSg41XyeoIHwCjqjqx0uAlC1HJT4udXTRo
	 W885Jroca/yFVwYQQ6DJ7fbsyqyiIUdZr2WViIEUr7vWmlQ0ySGvSxO9JXXfgqctiJYP4
	 DFY6rV4Tfnxak0aUM3Pvewz0XatJ4Gk+STmbPvG8r5RYJs0W79e4mfCFFbsCEpFxZd4VN
	 obQoOVCOjsx9E848hNGGBagvm32RHS9H/QUxijM/x3fjtadQ9cxxtIEVjewlPRckQEVKp
	 J/ZK0l5Y+20jocrRmGNSRHcfk2dM7kG3SlBx0uH5k5zqOSTopXbrg35XwVZa7sK0rnA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=siemens.com;
	spf=pass smtp.mailfrom=siemens.com;
	dkim=pass header.d=siemens.com header.i=@siemens.com header.a=rsa-sha256 header.s=selector2 header.b=aJYVq61z;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.69.63
Received: from AM0PR83CU005.outbound.protection.outlook.com (mail-westeuropeazon11010063.outbound.protection.outlook.com [52.101.69.63])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E6B25606A31D
	for <xenomai@lists.linux.dev>; Fri, 11 Dec 2026 15:01:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E6B25606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=siemens.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=siemens.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=siemens.com header.i=@siemens.com header.a=rsa-sha256 header.s=selector2 header.b=aJYVq61z
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=kepHJNFw4JMww1YLUbjOpu/MBl9YeU5zMzGLfN5zBAo+jomcpVA2lJFgRtvd36zdhC/e8zVug3Yc2EWcJO0cyduaH4RDHKhnigoNyGnWn0+XqZnd1uhhMIaCUbWn8iTumBmZ0eEi8lzEkS3fUZdNdvUpQksMqLhwKnff0RpyXkk+bh0eSQaAm7GDZOfezrRXzHynq4en9VvT9UhcZYX89KDtl4K1ntE/WwpZYsCOh5Ygs20v9ySnIsNLIT6HUZeVN3j/skufHK2TRDtiFOLkHxZbmpY3OiHgdJhtJi1d/yyt+So7QnQjWWzU4eVeLM42vjxrZyK1OJE46lkd8HH5+A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=2ZPgkqU8bmQ6uP6UBTnh4gUszhgJ6Tp1amOI8dklREw=;
 b=FZNO5VcVN71CUW8nv5UegLz8++0hF3W7LZ3uGxsFWSHo07j/nUEs7LQa1HypZbd1midzYc5IP6oE2W4rNBMmncAHlyPmkh6RHyaeRBPc/3fFiiELFXB5M4Ki/Gcw3paG2BIrWYRrgrFXl2TwzWyMvpgCmtHB4pfzHIqYtLopUPcY1rHno/5d8vvyEoJPAYFqa182nfDtNA1tVYNPSgXbvOS/sJvNN1/tV8tHtT621kw0R1w9r1lNHDMWFvo2qjn6j8LET+6+ioycG4Kr5A+NojT+kxek3Tjp1e5P0NlYrwzDrdGbVnxv1fN5oXd1xBAPmnGtM6v4d3w9z7A9wNvEag==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=siemens.com; dmarc=pass action=none header.from=siemens.com;
 dkim=pass header.d=siemens.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=siemens.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=2ZPgkqU8bmQ6uP6UBTnh4gUszhgJ6Tp1amOI8dklREw=;
 b=aJYVq61z7465KvYxwZln7VCKKLIhGmW/7OHK2A/6EfybqdgVakqJ5mGHE1Joinm4sT9D+udnUTq2SziXiA+htjdwHvbUPhj2uCwldRCIiY/ty2hXBkGBYJeMNu/+h6EOEB6N+YBVLGzwVS9ntWO2pfU+tunNCYH7vmCWq+6cyBYrtQ7GCzndbI9SdgxlVtDWgttjMNpiDw0czK3mBGKNuo1+CGvNtIHWidhZ8JsKwg/9nXuh+OWkTfxfVFQER7RlFDDbbiwC/leLQrPbeYYkLtovY9ov2xdI1PFNk9HKknn97cbwyJvOj0EkE0mdHW+6jHERhVWmSpJwy4p1fHP7pA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=siemens.com;
Received: from AM9PR10MB4992.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:20b:3dd::5)
 by AM0PR10MB3521.EURPRD10.PROD.OUTLOOK.COM with HTTP via P2P; Fri, 11 Dec
 2026 15:00:56 +0000
Received: from AM9PR10MB4992.EURPRD10.PROD.OUTLOOK.COM
 ([fe80::5f49:b0e9:d295:22d8]) by AM9PR10MB4992.EURPRD10.PROD.OUTLOOK.COM
 ([fe80::5f49:b0e9:d295:22d8%6]) with mapi id 15.21.0731.000; Fri, 11 Dec 2026
 15:00:55 +0000
From: Tobias Schaffner <tobias.schaffner@siemens.com>
To: xenomai@lists.linux.dev
Cc: Tobias Schaffner <tobias.schaffner@siemens.com>,
	jan.kiszka@siemens.com,
	rpm@xenomai.org
Subject: [RFC PATCH dovetail v3 5/7] rv: add oob_trap monitor
Date: Fri, 11 Dec 2026 16:01:04 +0100
Message-ID: <aabc03bf1af4077b98fd3492b633d836fea20443.1796046828.git.tobias.schaffner@siemens.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1796046828.git.tobias.schaffner@siemens.com>
References: <cover.1796046828.git.tobias.schaffner@siemens.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: FR3P281CA0067.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:4b::14) To AM9PR10MB4992.EURPRD10.PROD.OUTLOOK.COM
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
X-MS-TrafficTypeDiagnostic: AM9PR10MB4992:EE_|AM0PR10MB3521:EE_
X-MS-PublicTrafficType: Email
client-request-id: 8cfca204-8dd4-4b56-97c8-22f8e83d293d
request-id: 913b9f6a-532c-467e-acbb-08df57978aae
X-MS-Office365-Filtering-Correlation-Id: 913b9f6a-532c-467e-acbb-08df57978aae
X-MS-Exchange-AtpMessageProperties: SA
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|366016|23010399003|10070799003|1800799024|22082099003|55112099003|261022105027099003|261026121527099003|10067099003|261102123227099003|261009223027099003|261022075727099003|261026140227099003|261021123027099003|261028144727099003|261021121427099003|18002099003|11063799006|56012099006|6133799003|3023799007;
X-Microsoft-Antispam-Message-Info:
	3ZDfFn/wVr7paRpComc6b6Jl/RVsRxLDNHDk5eGvduAJicNAT17YE0zn3xLaUCc8ohCNYpvGgpKkEcbxIPAaIZTdj3QFVXjWxie7a8p4URpi0A3pVyPtzTDatxzM+XgcUiajqD5yT8KH+y0QtyOnkTuisCIjz83kEuOMDxWt63EcG0uDGe51KSvMoQ+po+jJk2+mplOtUPAVPj5JHXLV1y2dadl8GaT2I3W18HA2DvO0t5upcsttOqxuOGKty4SV9nQ38a7jjAEId6/pcuYR4kxYkF94WL0Lq4Z7F1w0ujKjOlVgbFUez6Oqu+ImgXYZjqTsLjb+s+1z/SnW69IG96iYRG6WqfGqW2IzTIsEon3LDE4kpb22xGmbNwpQ3RB0Rg9f/siOvBy8oLf0pIViRlKczrqzmHZtL6vDdP8PPEafe7RmsLTdskDC2d7/Oew1tLpSJf3f9z+k3/F4+a7KxaqgzPQf/rcPfdYhUSPuXyWx7psfuEqcm8Q3icuDVG/wSvKxQxTAquE8JCNnRKBfbaEQ+QEw1qdS7Ydfv3U28svy1cQzdo4bnazS+G9cDROhDk1NSRe/E3FroKp2cG1lLXnsHd7XLO/cqCZ+p9ko8yMKtwzcv8KXgvscwyLQtEAZM8VDnPYvAf2Wtn1UEgeUkWKl1cMCYOJhyP+816ciI3Q=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(376014)(366016)(23010399003)(10070799003)(1800799024)(22082099003)(55112099003)(261022105027099003)(261026121527099003)(10067099003)(261102123227099003)(261009223027099003)(261022075727099003)(261026140227099003)(261021123027099003)(261028144727099003)(261021121427099003)(18002099003)(11063799006)(56012099006)(6133799003)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?3zwV9EcJPb4Qstnx6PV3dbLl4pfO6E9g2AAoZKBgTRlR5+8p6uX8pmXdD0/V?=
 =?us-ascii?Q?62sObphIeGkhseG95bNclw0ywYLmx2zGrXmRSQFpYCEgAAFTZ886CDwE5dV3?=
 =?us-ascii?Q?20ihH1qUYAZCncTCWNTTP0Cf7sT//oASkntQkAKUkIPzMlIXGX9HZ6DUhFaB?=
 =?us-ascii?Q?lStGDzffWB9P06wJOH4Cu/1aaUU/aHCNMsaiTwHg1o6FWqC8TXj2rMXM9/sl?=
 =?us-ascii?Q?4zPv5MCt8VyF5EoJXzPyhJgvEeVcl+elzaB4GhgncNFltGXLSivNzhEEpkzA?=
 =?us-ascii?Q?I2Sxb2lmGSS+WxxdUu+NM9h0tbd5CcAgvZXQlhTcLKK62CA7+m0jxxvUqCvh?=
 =?us-ascii?Q?X5YQPpPR+v5NYYFplQeWCebS8+/1wjOHyWQhyW6gtJ8DODuEzdzbXvSsi2cj?=
 =?us-ascii?Q?A/qhlTimks2xRUGjpQjh7330HaVimlTQrP0UFDyIZCryPmCIdATChNgWgNL9?=
 =?us-ascii?Q?euerHcoJJd6yGp/JRWMuutzUFS3WbGRIiFWZ7UWfdLsadKxcS4SEAUJZLd3v?=
 =?us-ascii?Q?AwasWIkY48SOPD/WGLcoboB/47H+DdGOKrg+omp+SW1khZu20Y2z8/INFgIS?=
 =?us-ascii?Q?wqc6Y5/ykAmWT8QYWu3NJpf/IVMhaMX0l56vq+fLUixbAN19NTDj/XAAL5dy?=
 =?us-ascii?Q?pkNbupEQ+OTNR1ASpJHaDSCcA7IGRaKchH0mU9e1OAcB2WQbZM+8Yyd6pjaw?=
 =?us-ascii?Q?AtZI3NemKaExBiZBtjyA2ueawAXgubMtSd/G+DuUrfTQKPBERZgjfKgJKZro?=
 =?us-ascii?Q?zlo3RCuBW93yNbBwUNbar6PyyBrwKnaTD5CSEForvjIvW1dKATpRZ36EonEi?=
 =?us-ascii?Q?RM3J1buVZKYe8vgXwDZOBPyudjsl7/yEEdbibK8tK1wG1ytXT0DTXuxyUwe0?=
 =?us-ascii?Q?CL4AwVbcmDZUKyEExcxYGi2tx337LROcfFiwfi53EZAmPNGR4hLATDGTBioy?=
 =?us-ascii?Q?dQH9sv2vwPE9ZiKLmvfKk2A/27gwNiH0QHPMpJoYv99HO8ej1EDdMb4hSAYp?=
 =?us-ascii?Q?E2vG5N4p49oiZysW9sKCSQj24G4cnDDYn3nwkEKU1hJYRx0K+dRCv0jA6tKK?=
 =?us-ascii?Q?Jqf1iL62YhWSN4OCu1MoBTjeyba0PKBtjR5wxzEfeDwbm02e5tZz/x3J5UOZ?=
 =?us-ascii?Q?HbPQvshQFvl9shSu8+nnTkV2Pebfs/5p0+dkUIEAxiyvFujCnvEfOZTQqqtH?=
 =?us-ascii?Q?bVC/NAOtOB7b2b2lhUatWih1je5hmgC+aW6LKT1YwTrBxYFOOZRgoSzhLaNd?=
 =?us-ascii?Q?lb8KCRPxZ04SE9dTlxCOnTmn9MGzELoQfm6KHsdP/9DLrhyAM41xQ+QnBNva?=
 =?us-ascii?Q?M7ws58YnDTRC7KcKs+Bj8B1V7/twanUIdUOH56MS9GsCxtr7Q/UTgoGNtSzo?=
 =?us-ascii?Q?fVeE3zhgf+c2u3IHoldS/sCswEulNYcbYbBU6sHLlLSKbH1yjzNIWkgBMAFZ?=
 =?us-ascii?Q?A9SAxihWBdddo5KWcCXNJmREl5zqRVVNg/ZmM0mMploTSLbUmH3TrLDARunY?=
 =?us-ascii?Q?L9azTzez9nJuaUXX1Rc6tcxfaFx8/Qr9NPJrSizqfLHux15lGicnh/+J1Gko?=
 =?us-ascii?Q?6F4Latf0Dhi+VxmNBiZsdl1BFZDQ5LOB7yVfa625Iuxa24R3ZdS8GrGNAXt/?=
 =?us-ascii?Q?tA8D9WaIpYJsZ9W7b9Xj93QLa9Kit/wvtT2AsUE961ZeDYUJUkSd0m14r8te?=
 =?us-ascii?Q?lppyMw9AjzQnma9iilbXniLj7rWg4yN91a3q6453VRECaFW3YRYfRFDxYgp5?=
 =?us-ascii?Q?XRdiK1SpEFfEAQ/JeH5FkpsvtTxvUCUDtLo9YL870zuLAWkrWfrzA7mNE43Z?=
X-MS-Exchange-AntiSpam-MessageData-1: 81BCk1QGsJN2MIZWI5TXx2vBXK78zIadE3U=
X-OriginatorOrg: siemens.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 913b9f6a-532c-467e-acbb-08df57978aae
X-MS-Exchange-CrossTenant-AuthSource: AM9PR10MB4992.EURPRD10.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 11 Dec 2026 15:00:49.1975
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 38ae3bcd-9579-4fd4-adda-b42e1495d55a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: hHkEA6WKv0qciOfZzwe2qiNlSsht7ByDnPrYy+ZRjSCaOXfIR3npBQfZc944hFjcXKD6s763blBgLAEHc7kUucWH0NanatmaZdtTzAJ/VSk=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AM0PR10MB3521

A trap handler missing oob_trap_unwind() leaves _TLF_OOBTRAP set and the
companion core is no longer notified about traps of that task.

Add a monitor checking that every out-of-band trap is unwound for the same
trap, by number and frame, before the task resumes out-of-band.

Signed-off-by: Tobias Schaffner <tobias.schaffner@siemens.com>
---
 Documentation/trace/rv/monitor_dovetail.rst   |  26 ++++
 kernel/trace/rv/Kconfig                       |   1 +
 kernel/trace/rv/Makefile                      |   1 +
 kernel/trace/rv/monitors/oob_trap/Kconfig     |  14 ++
 kernel/trace/rv/monitors/oob_trap/oob_trap.c  | 144 ++++++++++++++++++
 kernel/trace/rv/monitors/oob_trap/oob_trap.h  |  61 ++++++++
 .../rv/monitors/oob_trap/oob_trap_trace.h     |  19 +++
 kernel/trace/rv/rv_trace.h                    |   1 +
 tools/verification/models/oob_trap.dot        |  14 ++
 9 files changed, 281 insertions(+)
 create mode 100644 kernel/trace/rv/monitors/oob_trap/Kconfig
 create mode 100644 kernel/trace/rv/monitors/oob_trap/oob_trap.c
 create mode 100644 kernel/trace/rv/monitors/oob_trap/oob_trap.h
 create mode 100644 kernel/trace/rv/monitors/oob_trap/oob_trap_trace.h
 create mode 100644 tools/verification/models/oob_trap.dot

diff --git a/Documentation/trace/rv/monitor_dovetail.rst b/Documentation/trace/rv/monitor_dovetail.rst
index e46cd0ab0b8d..e660b5c9a1ea 100644
--- a/Documentation/trace/rv/monitor_dovetail.rst
+++ b/Documentation/trace/rv/monitor_dovetail.rst
@@ -27,6 +27,8 @@ dovetail_leave_inband_tp    oob     after a successful switch; oob stage
                                     stalled, hard IRQs off, the core may hold
                                     its runqueue lock
 dovetail_leave_oob_tp       oob     before the switch to in-band, in the core
+dovetail_trap_notify_tp     oob     hard IRQs off, before the core is notified
+dovetail_trap_unwind_tp     either  hard IRQs off, before the core is notified
 ==========================  ======  ============================================
 
 Monitor offstage
@@ -48,6 +50,29 @@ the companion core demoted the task would::
 ``sched_in`` is a ``sched_switch`` to the task, ``signal_self`` a
 ``signal_generate`` by the task for itself.
 
+Monitor oob_trap
+++++++++++++++++
+
+Every out-of-band trap notification is unwound for the same trap before the
+task goes out-of-band again. A handler missing the unwind leaves
+``_TLF_OOBTRAP`` set, and the companion core is no longer told about the
+traps of that task::
+
+                  trap_notify; reset(same_trap)
+          +-------+   ------------------------>   +---------+
+          | idle  |                               | trapped |
+          +-------+   <------------------------   +---------+
+           |     ^    trap_unwind; same_trap == 1
+           +-----+
+         leave_inband
+
+A trap is identified by its number and register frame, so an unwind with the
+wrong number, and the unwind of a trap nested in the in-band handling of
+another one, are reported too. A leak is only seen once the task goes
+out-of-band again. Traps taken in NMI context are ignored. The model uses no
+clock, so the hybrid automaton core arms no timer and is safe on the
+out-of-band stage.
+
 Usage
 -----
 
@@ -59,6 +84,7 @@ Usage
   # cat enabled_monitors
   dovetail
   dovetail:offstage
+  dovetail:oob_trap
 
 Violations are reported by the selected reactor and as ``error_*`` events in
 ``events/rv``. The models are in ``tools/verification/models/``.
diff --git a/kernel/trace/rv/Kconfig b/kernel/trace/rv/Kconfig
index 3f43cdfcbb32..d7207d7e9892 100644
--- a/kernel/trace/rv/Kconfig
+++ b/kernel/trace/rv/Kconfig
@@ -86,6 +86,7 @@ source "kernel/trace/rv/monitors/nomiss/Kconfig"
 
 source "kernel/trace/rv/monitors/dovetail/Kconfig"
 source "kernel/trace/rv/monitors/offstage/Kconfig"
+source "kernel/trace/rv/monitors/oob_trap/Kconfig"
 # Add new monitors here
 
 config RV_REACTORS
diff --git a/kernel/trace/rv/Makefile b/kernel/trace/rv/Makefile
index a684b0c9af2f..c5848be60f5b 100644
--- a/kernel/trace/rv/Makefile
+++ b/kernel/trace/rv/Makefile
@@ -22,6 +22,7 @@ obj-$(CONFIG_RV_MON_DEADLINE) += monitors/deadline/deadline.o
 obj-$(CONFIG_RV_MON_NOMISS) += monitors/nomiss/nomiss.o
 obj-$(CONFIG_RV_MON_DOVETAIL) += monitors/dovetail/dovetail.o
 obj-$(CONFIG_RV_MON_OFFSTAGE) += monitors/offstage/offstage.o
+obj-$(CONFIG_RV_MON_OOB_TRAP) += monitors/oob_trap/oob_trap.o
 # Add new monitors here
 obj-$(CONFIG_RV_REACTORS) += rv_reactors.o
 obj-$(CONFIG_RV_REACT_PRINTK) += reactor_printk.o
diff --git a/kernel/trace/rv/monitors/oob_trap/Kconfig b/kernel/trace/rv/monitors/oob_trap/Kconfig
new file mode 100644
index 000000000000..7a1709d3a8f3
--- /dev/null
+++ b/kernel/trace/rv/monitors/oob_trap/Kconfig
@@ -0,0 +1,14 @@
+# SPDX-License-Identifier: GPL-2.0-only
+#
+config RV_MON_OOB_TRAP
+	depends on RV
+	depends on RV_MON_DOVETAIL
+	default y
+	select HA_MON_EVENTS_ID
+	bool "oob_trap monitor"
+	help
+	  Per-task monitor checking that every out-of-band trap notification
+	  is unwound for the same trap before the task goes out-of-band again.
+
+	  For further information, see:
+	    Documentation/trace/rv/monitor_dovetail.rst
diff --git a/kernel/trace/rv/monitors/oob_trap/oob_trap.c b/kernel/trace/rv/monitors/oob_trap/oob_trap.c
new file mode 100644
index 000000000000..47e7ddd95aa1
--- /dev/null
+++ b/kernel/trace/rv/monitors/oob_trap/oob_trap.c
@@ -0,0 +1,144 @@
+// SPDX-License-Identifier: GPL-2.0
+/*
+ * oob_trap: out-of-band trap notifications are balanced.
+ *
+ * Copyright (C) 2026 Siemens AG
+ * Author: Tobias Schaffner <tobias.schaffner@siemens.com>
+ */
+#include <linux/ftrace.h>
+#include <linux/tracepoint.h>
+#include <linux/kernel.h>
+#include <linux/module.h>
+#include <linux/init.h>
+#include <linux/rv.h>
+#include <rv/instrumentation.h>
+
+#define MODULE_NAME "oob_trap"
+
+#include <trace/events/dovetail.h>
+#include <trace/events/sched.h>
+#include <rv_trace.h>
+#include <monitors/dovetail/dovetail.h>
+
+#define RV_MON_TYPE RV_MON_PER_TASK
+#include "oob_trap.h"
+#include <rv/ha_monitor.h>
+
+/*
+ * Both trap tracepoints fire with hard IRQs off, and NMIs are ignored. A trap
+ * is identified by its number and frame; on 64-bit, kernel addresses share
+ * their top byte.
+ */
+static DEFINE_PER_CPU(u64, oob_trap_key);
+
+static u64 oob_trap_key_of(unsigned int trapnr, struct pt_regs *regs)
+{
+	return ((u64)trapnr << 56) ^ (unsigned long)regs;
+}
+
+static u64 ha_get_env(struct ha_monitor *ha_mon, enum envs_oob_trap env, u64 time_ns)
+{
+	if (env == same_trap_oob_trap)
+		return READ_ONCE(ha_mon->env_store[env]) == __this_cpu_read(oob_trap_key);
+	return ENV_INVALID_VALUE;
+}
+
+static void ha_reset_env(struct ha_monitor *ha_mon, enum envs_oob_trap env, u64 time_ns)
+{
+	if (env == same_trap_oob_trap)
+		WRITE_ONCE(ha_mon->env_store[env], __this_cpu_read(oob_trap_key));
+}
+
+static inline bool ha_verify_guards(struct ha_monitor *ha_mon,
+				    enum states curr_state, enum events event,
+				    enum states next_state, u64 time_ns)
+{
+	bool res = true;
+
+	if (curr_state == idle_oob_trap && event == trap_notify_oob_trap)
+		ha_reset_env(ha_mon, same_trap_oob_trap, time_ns);
+	else if (curr_state == trapped_oob_trap && event == trap_unwind_oob_trap)
+		res = ha_monitor_env_invalid(ha_mon, same_trap_oob_trap) ||
+		      ha_get_env(ha_mon, same_trap_oob_trap, time_ns) == 1ull;
+	return res;
+}
+
+static bool ha_verify_constraint(struct ha_monitor *ha_mon,
+				 enum states curr_state, enum events event,
+				 enum states next_state, u64 time_ns)
+{
+	return ha_verify_guards(ha_mon, curr_state, event, next_state, time_ns);
+}
+
+static void handle_trap_notify(void *data, unsigned int trapnr, struct pt_regs *regs)
+{
+	if (in_nmi())
+		return;
+	__this_cpu_write(oob_trap_key, oob_trap_key_of(trapnr, regs));
+	da_handle_start_run_event(current, trap_notify_oob_trap);
+}
+
+static void handle_trap_unwind(void *data, unsigned int trapnr, struct pt_regs *regs)
+{
+	if (in_nmi())
+		return;
+	__this_cpu_write(oob_trap_key, oob_trap_key_of(trapnr, regs));
+	da_handle_event(current, trap_unwind_oob_trap);
+}
+
+static void handle_leave_inband(void *data, struct task_struct *p)
+{
+	da_handle_start_run_event(p, leave_inband_oob_trap);
+}
+
+static int enable_oob_trap(void)
+{
+	int retval;
+
+	retval = ha_monitor_init();
+	if (retval)
+		return retval;
+
+	rv_attach_trace_probe("oob_trap", dovetail_trap_notify_tp, handle_trap_notify);
+	rv_attach_trace_probe("oob_trap", dovetail_trap_unwind_tp, handle_trap_unwind);
+	rv_attach_trace_probe("oob_trap", dovetail_leave_inband_tp, handle_leave_inband);
+
+	return 0;
+}
+
+static void disable_oob_trap(void)
+{
+	rv_this.enabled = 0;
+
+	rv_detach_trace_probe("oob_trap", dovetail_trap_notify_tp, handle_trap_notify);
+	rv_detach_trace_probe("oob_trap", dovetail_trap_unwind_tp, handle_trap_unwind);
+	rv_detach_trace_probe("oob_trap", dovetail_leave_inband_tp, handle_leave_inband);
+
+	ha_monitor_destroy();
+}
+
+static struct rv_monitor rv_this = {
+	.name = "oob_trap",
+	.description = "out-of-band trap notifications are balanced",
+	.enable = enable_oob_trap,
+	.disable = disable_oob_trap,
+	.reset = da_monitor_reset_all,
+	.enabled = 0,
+};
+
+static int __init register_oob_trap(void)
+{
+	return rv_register_monitor(&rv_this, &rv_dovetail);
+}
+
+static void __exit unregister_oob_trap(void)
+{
+	rv_unregister_monitor(&rv_this);
+}
+
+module_init(register_oob_trap);
+module_exit(unregister_oob_trap);
+
+MODULE_LICENSE("GPL");
+MODULE_AUTHOR("Tobias Schaffner <tobias.schaffner@siemens.com>");
+MODULE_DESCRIPTION("oob_trap: out-of-band trap notifications are balanced");
diff --git a/kernel/trace/rv/monitors/oob_trap/oob_trap.h b/kernel/trace/rv/monitors/oob_trap/oob_trap.h
new file mode 100644
index 000000000000..7d73dc10560f
--- /dev/null
+++ b/kernel/trace/rv/monitors/oob_trap/oob_trap.h
@@ -0,0 +1,61 @@
+/* SPDX-License-Identifier: GPL-2.0 */
+/*
+ * Automatically generated C representation of oob_trap automaton
+ * For further information about this format, see kernel documentation:
+ *   Documentation/trace/rv/deterministic_automata.rst
+ */
+
+#define MONITOR_NAME oob_trap
+
+enum states_oob_trap {
+	idle_oob_trap,
+	trapped_oob_trap,
+	state_max_oob_trap,
+};
+
+#define INVALID_STATE state_max_oob_trap
+
+enum events_oob_trap {
+	leave_inband_oob_trap,
+	trap_notify_oob_trap,
+	trap_unwind_oob_trap,
+	event_max_oob_trap,
+};
+
+enum envs_oob_trap {
+	same_trap_oob_trap,
+	env_max_oob_trap,
+	env_max_stored_oob_trap = env_max_oob_trap,
+};
+
+_Static_assert(env_max_stored_oob_trap <= MAX_HA_ENV_LEN, "Not enough slots");
+
+struct automaton_oob_trap {
+	char *state_names[state_max_oob_trap];
+	char *event_names[event_max_oob_trap];
+	char *env_names[env_max_oob_trap];
+	unsigned char function[state_max_oob_trap][event_max_oob_trap];
+	unsigned char initial_state;
+	bool final_states[state_max_oob_trap];
+};
+
+static const struct automaton_oob_trap automaton_oob_trap = {
+	.state_names = {
+		"idle",
+		"trapped",
+	},
+	.event_names = {
+		"leave_inband",
+		"trap_notify",
+		"trap_unwind",
+	},
+	.env_names = {
+		"same_trap",
+	},
+	.function = {
+		{          idle_oob_trap,       trapped_oob_trap,          INVALID_STATE },
+		{          INVALID_STATE,          INVALID_STATE,          idle_oob_trap },
+	},
+	.initial_state = idle_oob_trap,
+	.final_states = { 1, 0 },
+};
diff --git a/kernel/trace/rv/monitors/oob_trap/oob_trap_trace.h b/kernel/trace/rv/monitors/oob_trap/oob_trap_trace.h
new file mode 100644
index 000000000000..fcb2f5bc6965
--- /dev/null
+++ b/kernel/trace/rv/monitors/oob_trap/oob_trap_trace.h
@@ -0,0 +1,19 @@
+/* SPDX-License-Identifier: GPL-2.0 */
+
+/*
+ * Snippet to be included in rv_trace.h
+ */
+
+#ifdef CONFIG_RV_MON_OOB_TRAP
+DEFINE_EVENT(event_da_monitor_id, event_oob_trap,
+	     TP_PROTO(int id, char *state, char *event, char *next_state, bool final_state),
+	     TP_ARGS(id, state, event, next_state, final_state));
+
+DEFINE_EVENT(error_da_monitor_id, error_oob_trap,
+	     TP_PROTO(int id, char *state, char *event),
+	     TP_ARGS(id, state, event));
+
+DEFINE_EVENT(error_env_da_monitor_id, error_env_oob_trap,
+	     TP_PROTO(int id, char *state, char *event, char *env),
+	     TP_ARGS(id, state, event, env));
+#endif /* CONFIG_RV_MON_OOB_TRAP */
diff --git a/kernel/trace/rv/rv_trace.h b/kernel/trace/rv/rv_trace.h
index 9bda8ef3b96f..bcd7ee424e89 100644
--- a/kernel/trace/rv/rv_trace.h
+++ b/kernel/trace/rv/rv_trace.h
@@ -190,6 +190,7 @@ DECLARE_EVENT_CLASS(error_env_da_monitor_id,
 
 #include <monitors/stall/stall_trace.h>
 #include <monitors/nomiss/nomiss_trace.h>
+#include <monitors/oob_trap/oob_trap_trace.h>
 // Add new monitors based on CONFIG_HA_MON_EVENTS_ID here
 
 #endif
diff --git a/tools/verification/models/oob_trap.dot b/tools/verification/models/oob_trap.dot
new file mode 100644
index 000000000000..97ef5c3b9431
--- /dev/null
+++ b/tools/verification/models/oob_trap.dot
@@ -0,0 +1,14 @@
+digraph state_automaton {
+	{node [shape = plaintext, style=invis, label=""] "__init_idle"};
+	{node [shape = ellipse] "idle"};
+	{node [shape = plaintext] "trapped"};
+	"__init_idle" -> "idle";
+	"idle" [label = "idle", color = green3];
+	"idle" -> "trapped" [ label = "trap_notify;reset(same_trap)" ];
+	"trapped" -> "idle" [ label = "trap_unwind;same_trap == 1" ];
+	"idle" -> "idle" [ label = "leave_inband" ];
+	{ rank = min ;
+		"__init_idle";
+		"idle";
+	}
+}
-- 
2.53.0

