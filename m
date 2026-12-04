Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.162.70
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796398074;
	b=Lf0rbbUGAoi5hJQi+JSdOjI9dmwIzoAq+Om4MmXmsNm7CrfYus8HtaKIt2QMOr9PgmbO
	 J/ojQNDobvaIn8V+x26BMpgvhREZj0r4OzVi1Vt/D5I40Ci0da84GPmBGVUWdjSNaVDWT
	 gyqyBFHFfd84iLNtgdMDAVd8GRjEeZ7T3C9wH2poQYLlc3BTqA90s9FFmgt+S07wlDoIA
	 aD97RlSCTUa3rLfEtHXOmgISfBh/nJu7abkP+/Np3i2R9W+4HpNarJAqXiB+f9CPXkUTa
	 LQCvdncOv3L23AJ3UZKjZwEuwTL6UeamVM7TbfckiRodz5ZINRMDBwhXItgm3EFW4sA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796398074;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:Content-Transfer-Encoding:Content-Type:
	 X-ClientProxiedBy:MIME-Version:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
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
	bh=/SmphmMnQa8MRsSZ+sLOMIynYPFaqkMp1nQaY14lGVc=;
	b=M5LetPJF8OmZGPq98Jj1clir94v6wiFRrf35PiCmTTxlJlYNyK7+E37Ab5LKE6VmN1uV
	 p99FnUAF48JH+uaHh04KYPDbLfswRfbHwAA8f83GkuoiP54NTzHlJp0RWWPwxZ1MLdbQp
	 f57dFq82zua4RcCf5u3W7s6BXij0vDabdnEo2wWHTCqX5/CIv5lR82rsOR3PrJVwU7oWR
	 4gkyDF/Z9quZb4oDRCuCV0HnDhYrqPsHbUZSah0MgjgAKxtjuFIYnIZjov5SYnLcAqnh/
	 /5Dwl40YVx0+FwvvLvs/STIzHUErf3IOEO7TtjV0xwwNAR42iikFPvpMfx73JakaFPw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=siemens.com;
	spf=pass smtp.mailfrom=siemens.com;
	dkim=pass header.d=siemens.com header.i=@siemens.com header.a=rsa-sha256 header.s=selector2 header.b="siQ7YEq/";
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.162.70
Received: from PA4PR04CU001.outbound.protection.outlook.com (mail-francecentralazon11013070.outbound.protection.outlook.com [40.107.162.70])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CC0D1606A322
	for <xenomai@lists.linux.dev>; Fri,  4 Dec 2026 15:27:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CC0D1606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=siemens.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=siemens.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=siemens.com header.i=@siemens.com header.a=rsa-sha256 header.s=selector2 header.b=siQ7YEq/
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=cVIVyHmF3Wv5XrMCQMMFGnkIIQAXKdtqazeWpDQRR4sZwHbICpbJ/1rBEnDajGG524MU2UGgUQ8OQME2lkJJ2zUr4p+DqDy6BEKOQPK6XYzSgv/QI9tzinH1BZcYdzqQ+acy9Sl1OKeTzz6Q+v8IQkalUYVRG0Xpxj/yd0W2vUPeP3ptsWGcB62g2LhjphDKAQn9rXeyxmorU9SQmfOlmBc8kLAxWLdS5g0LjfGfS2dIdhINL/y9IXAWQn+LG72Yiz92ZlljwZ8mjgt3Nauz0TjlupVP3qqFzJTz1VOc38T9aExTIJIvHQBrg4LcheoX/RhSm28JyZXKK8tL6gJI6Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=/SmphmMnQa8MRsSZ+sLOMIynYPFaqkMp1nQaY14lGVc=;
 b=TFoLqd60iu9UJjq5wR+VbIj76Ju5AOED7dhjx9h5hWZgFMUHGcOGOd0nZ2rHacev1dBaZXriTIdNAMZ1NdAc4feEVR5sSO/BzelcGd3kyaiM7Yrr4Sbf3SrKWB3J4u9mY9xMOIBXrISuRlmlyiuK3/03PePEPbvv/d5K7UQzXR+L262cXjsEpqPdeKTZCQRjpnWy/dM0ROl6K+KF4L37u4bruPIwmo9Bq+KAUM6m+oC/LJGluoPguAaCpTbWkMbP8VYPkexFkPuWjwVFI1eQZMf6jTpjINQELD/C/mgNWTQ85cacstIyZVG7+8qDyAlknIrLbE8OblHScbhTeKuAPA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=siemens.com; dmarc=pass action=none header.from=siemens.com;
 dkim=pass header.d=siemens.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=siemens.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=/SmphmMnQa8MRsSZ+sLOMIynYPFaqkMp1nQaY14lGVc=;
 b=siQ7YEq/ySN1qkVAWyy1AZm9UVgUNqsKm5IApdL/XvqcV9D/q/ZV0pFZK+Y6m2qRibvHEKQhy6RxcHVi4M1/K3qN8FI6x6Md1Hfy9tJFlyEYhSmBdhN9t9cWnvlJEe+HfKxBUZujJzhyaSduNqi/ID0SidsKHjIZxeAm+AO4jV2BWz5eVuageDy7GfDOskLYTzrCMvhDVrP93s+nTmhUaT4WPzsUidYCivdq7lScuFvxH4ZsQppnI2rxzYMth7PSXT7GQaI6r7bwtAu9+pGx0fG6gFue/qB0n6/hptKNiunTyowDPu1JKmPYOcQB1HSccVl1sfZT/Qyu+X0jSJVPcA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=siemens.com;
Received: from AM9PR10MB4992.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:20b:3dd::5)
 by PAWPR10MB6781.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:102:335::13) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.7; Fri, 4 Dec 2026
 15:27:50 +0000
Received: from AM9PR10MB4992.EURPRD10.PROD.OUTLOOK.COM
 ([fe80::5f49:b0e9:d295:22d8]) by AM9PR10MB4992.EURPRD10.PROD.OUTLOOK.COM
 ([fe80::5f49:b0e9:d295:22d8%6]) with mapi id 15.21.0709.005; Fri, 4 Dec 2026
 15:27:50 +0000
From: Tobias Schaffner <tobias.schaffner@siemens.com>
To: xenomai@lists.linux.dev
Cc: rpm@xenomai.org,
	florian.bezdeka@siemens.com,
	jan.kiszka@siemens.com,
	Tobias Schaffner <tobias.schaffner@siemens.com>
Subject: [PATCH v2] lib/ring_ptr: riscv: do not swap entry half of a cell alone
Date: Fri,  4 Dec 2026 16:28:11 +0100
Message-ID: <20261204152811.1483298-1-tobias.schaffner@siemens.com>
X-Mailer: git-send-email 2.53.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: FR2P281CA0002.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:a::12) To AM9PR10MB4992.EURPRD10.PROD.OUTLOOK.COM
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
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: AM9PR10MB4992:EE_|PAWPR10MB6781:EE_
X-MS-Office365-Filtering-Correlation-Id: 39e1fb9c-befb-45fc-b50c-08df521b2816
X-MS-Exchange-AtpMessageProperties: SA
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|1800799024|23010399003|376014|10070799003|55112099003|10067099003|56012099006|261022105027099003|261026121527099003|261026140227099003|261028144727099003|261021121427099003|261021123027099003|261102123227099003|261009223027099003|18002099003|11063799006|3023799007;
X-Microsoft-Antispam-Message-Info:
	lYPSu0pbmqOiP1l+0nOR/SX2g/9HPEGY464+JrCaDWLClm50IEIkTg5NXOzMclUfUafgRNoveV1YOnYx+OeR7UrQlqyiq+oINg7XO5hktq73OLH3ETqRRV6gTI0TxV32YiupfifBudJwLjSgfpioydhCbzxPyWggTT5GDfSFgP9G2NEL01uYkziOxZSfkD9AXbN5GfLbMo20LorKKBAjQrE+JYhyoeQpC8T+FQFSW8kPxCmqtsG7bOnaf0mvAU+3ysXh/16LhYFP0BteIS8Ug2qPx8NcjWt8OJe+PEaFmwXfI6aRdtNwn/UxiRdgPwFvpQfqrwM3PCthYJ67dXpHQRr1mSV+TGF7isYf3KlMk5sXXyTK3uWv2iNx8AxmCwaxf3pVspqW3pxn4abiQUsFtjdw+GLm0JLgF9DmkRlZiZm8JvytruT+wE3p3Ws09yrDYxmiwokk6wbXwNhMTTtAWSPt3h3bk1myLtESP3EMmFGra8bP9ZcaZOMoYL3w0uWoXxa0BVtIPyyfk6jo8pmKFROADgq3loy+BA0BoPfZOYRN7aDeTD9GIljxzMYLW6lNYnRrKnZb+fYaNE1juL6XZ38bPrH5clweEO832TWfcQzPfDoSNCmZp8tpIxxVn94Bpwsnbk6d4ecd91UklK3Iabot6pO3/AOHv4S68NFK1JE=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:AM9PR10MB4992.EURPRD10.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(366016)(1800799024)(23010399003)(376014)(10070799003)(55112099003)(10067099003)(56012099006)(261022105027099003)(261026121527099003)(261026140227099003)(261028144727099003)(261021121427099003)(261021123027099003)(261102123227099003)(261009223027099003)(18002099003)(11063799006)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?zhwjOznJ+iETB81/dyHI93WckChAFJKIamPdW3Kqq6Fow1Uiq+PONmA9G4pq?=
 =?us-ascii?Q?chb2TFCagLzG69IQs6eaFS7ky+xtIjg/XHbB0ysq4yPc2zcF84Ofo12SZMfu?=
 =?us-ascii?Q?CH22Uw+DHbivQL+TH3N6tj5Y9/cTT03HZKcBMmvH3oF6qYB5AmBUAR+nuJAb?=
 =?us-ascii?Q?gYzWBkELZW7B0sagCjkVHbJWZg2rYxjFkZF1A1qCz374PcZsnYFKd1eXICsv?=
 =?us-ascii?Q?jC6lp8NLRP/NixkveIJltJ0upXeQ/Fp8h3rtmNtBkQ0PkuViWHRNBAxVAMzJ?=
 =?us-ascii?Q?CDpZ3LfD6tz8hKbWGlwlnC2p++ty8uqX5urbuBhUem/UnIEDC+tlDuQF1nGa?=
 =?us-ascii?Q?+eAfatS0f85/1ArhOV5P0rRvX2RtEVx5cZnuCFL27TdoFKa9mPmJ+sNI5PD0?=
 =?us-ascii?Q?75FmXSrtD90UAEZWeVhKgdgEaDbPSVWiSjZrTVRAlVxa39YvNiIssWNsOjMo?=
 =?us-ascii?Q?ep0czDumIFeT20ZyM/s4/VGqPT9IUyLnkKsUbzDbUhfXrkxv4csVOW+GySOx?=
 =?us-ascii?Q?+Lv7iCtSARy8Bty1VmcnPPTvIxEw1QNhqA53OmS0u4Q1LIrigZ0ap1srTClh?=
 =?us-ascii?Q?nZ8eMaQknu2C1Jha7OwbM+d7QCs+EZPQuR43oVJvHh5DeL8Q4eEYrm1/+Zrj?=
 =?us-ascii?Q?MIMLIx4b4mqWX2NbnKJtkKqu9g9auAoCdHIzv3AqbqUnJDHtCTfySvfZQqqa?=
 =?us-ascii?Q?Hf155VZTk81ZDDBw2yx1s+WS9ru8Iuy5E8n4InRF8mP6tWMTGhLi6ZHXWhJm?=
 =?us-ascii?Q?lZNg0JHB4TANtIG+Lpp9vUHXWPWuuHE0B/5fdLOccziwzrFRUEG1O3se/Fc9?=
 =?us-ascii?Q?UxhTz4DLYKPh0Wqn09o/SbG2LcbcXpORtRV1kYiXntRLDEDhm/QY1lqMzhG2?=
 =?us-ascii?Q?xxCJGK0WUcP0AJYbIroSJa1PbuRInhZnfM3H1sFeRRtiM59VViDq2qacaCBT?=
 =?us-ascii?Q?N9BrMKMtQGITF1l4HmxTCF1EUvVQR+gjmXlMkN2nwMFlskjxLsR0t4X0wxqw?=
 =?us-ascii?Q?0iOHrxtFNWVwADTIjdVbDB7goHUPa45RupZXQmNtaRta4TyGSiWsABuq38xN?=
 =?us-ascii?Q?by9XBGWgkjPUV8lYb8t2i3XCWt6Zcf7/OMmwwsEITg20yAAE8AXkAaYmJGBB?=
 =?us-ascii?Q?hfqs6OOQezYmVs3bpsVoYNJ0Th6V5o8jGYcKU015KHHTtQonzs8ZrdpgN4LZ?=
 =?us-ascii?Q?M1QPkudkzQrbw0BEOkwJCql1CHLJWxc3ymo/8PFWJ94UO3iHhFFT40Y/P8sJ?=
 =?us-ascii?Q?CBtTz8twJHDdafcdZDVNro27hsajCMBjRlnKsNiTFvkneFRj5nW/5uNebYBE?=
 =?us-ascii?Q?nmszc7U4C5HldjcsGYBMjMsM8D9o8YLdRh0TKS7e6VUHRodRsBrG1qOyC/S4?=
 =?us-ascii?Q?Xwyq6gIhofiptmvATL169KOtApLw05yPtwPQ3LT9V7y90Pn1XPUyY6/9IzBf?=
 =?us-ascii?Q?1ulWclWMscvTi4Gb7u2bqV9xKf6Lf1JjIdpIFr2VrLnArRkUr7V0RedqXFvq?=
 =?us-ascii?Q?2rLo9gcV1k3Djkx/4RetGQkoUnvKlHdOZ8q+MdyXmqUPrkeZxbzjmKLsm1Yo?=
 =?us-ascii?Q?AFuwzSCAb/KKg2rgg3vwdkoVMGXgLMAujnSIcEwvuDqggIX/JqINpm+lYXbD?=
 =?us-ascii?Q?2FG5YZEzHFS18rqG8MeAG39cE6BAnU/wAf+PERsngjy113PmP6A6ZH2uSNBm?=
 =?us-ascii?Q?I3Bu+wxTvPEqzDZOYv5C5u3wZdByENh+IanTX6ZdHVQRUD+QIpyzHiFqLaGu?=
 =?us-ascii?Q?zqyzB2vErH4ZPtB1x2yBrUakcoEX02Xr14fRXodDkGJraClMtVuhqOsRbIlN?=
X-MS-Exchange-AntiSpam-MessageData-1: kA6ns51kfI60NnjluhQsuZZwRnunVkqHGJU=
X-OriginatorOrg: siemens.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 39e1fb9c-befb-45fc-b50c-08df521b2816
X-MS-Exchange-CrossTenant-AuthSource: AM9PR10MB4992.EURPRD10.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 04 Dec 2026 15:27:50.1459
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 38ae3bcd-9579-4fd4-adda-b42e1495d55a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: X/DfGjutoMnX2iQb5yOemEQfWNaKbCeP83XaHwP+5kSOneasnb4RhWg9wZ5gK28Ganan4L9vGzUo/HYAjjVghx/qm3azm1UiaAVG1j0EYgE=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PAWPR10MB6781

Enqueue updates a 16-byte ring cell with one CAS, dequeue only its
entry half with an 8-byte CAS. On riscv gcc and clang always call
libatomic for the 16-byte CAS, even with Zacas, and libatomic takes a
lock the native 8-byte CAS bypasses: items get lost and ring-stress
livelocks. Update the entry with a CAS of the whole cell on riscv, in
an arch header which is installed along with evl/ring_ptr.h.

Signed-off-by: Tobias Schaffner <tobias.schaffner@siemens.com>
---
 evl/include/evl/ring_ptr.h                   | 20 ++++++++++--
 evl/include/meson.build                       |  9 ++++++
 evl/lib/arch/riscv/include/asm/evl/ring_ptr.h | 32 +++++++++++++++++++
 3 files changed, 58 insertions(+), 3 deletions(-)
 create mode 100644 evl/lib/arch/riscv/include/asm/evl/ring_ptr.h

diff --git a/evl/include/evl/ring_ptr.h b/evl/include/evl/ring_ptr.h
index d938b8f..ac30e21 100644
--- a/evl/include/evl/ring_ptr.h
+++ b/evl/include/evl/ring_ptr.h
@@ -108,6 +108,21 @@ static inline lfatomic_big_t __evl_ringptr_load(_Atomic(lfatomic_big_t) *cell)
 	return pair;
 }
 
+/* An architecture may override the update of the entry half of a cell. */
+#if __has_include(<asm/evl/ring_ptr.h>)
+#include <asm/evl/ring_ptr.h>
+#endif
+
+#ifndef __evl_ringptr_cmpxchg_entry
+static __always_inline
+bool __evl_ringptr_cmpxchg_entry(_Atomic(lfatomic_big_t) *cell,
+				lfatomic_t *entry, lfatomic_t entry_new)
+{
+	return atomic_try_cmpxchg_weak(__evl_ringptr_array_entry(cell),
+				entry, entry_new);
+}
+#endif
+
 static inline size_t __evl_ringptr_map(lfatomic_t idx, size_t order, size_t n)
 {
 	return __evl_ring_map(idx, order, n, EVL_RINGPTR_MINORDER);
@@ -206,9 +221,8 @@ bool __evl_ringptr_dequeue(struct __evl_ringptr *ring, size_t order,
 				entry_new = hcycle | (entry & 0x2);
 			}
 		} while (__evl_ring_cmp(ecycle, <, hcycle) &&
-			!atomic_try_cmpxchg_weak(
-				__evl_ringptr_array_entry(&ring->array[hidx]),
-				&entry, entry_new));
+			!__evl_ringptr_cmpxchg_entry(&ring->array[hidx],
+						&entry, entry_new));
 
 		tail = atomic_read(&ring->base.tail);
 		if (__evl_ring_cmp(tail, <=, head + 1)) {
diff --git a/evl/include/meson.build b/evl/include/meson.build
index f29e643..6608d65 100644
--- a/evl/include/meson.build
+++ b/evl/include/meson.build
@@ -52,6 +52,15 @@ install_headers(
     subdir : 'evl'
 )
 
+# evl/ring_ptr.h picks this one up if the architecture provides it.
+arch_ring_ptr_h = arch_incdir / 'asm/evl/ring_ptr.h'
+if import('fs').exists(arch_ring_ptr_h)
+    install_headers(
+        arch_ring_ptr_h,
+        subdir : 'asm/evl'
+    )
+endif
+
 libevl_intrinsics_headers = [
     'evl/intrinsics/clock.h',
     'evl/intrinsics/event.h',
diff --git a/evl/lib/arch/riscv/include/asm/evl/ring_ptr.h b/evl/lib/arch/riscv/include/asm/evl/ring_ptr.h
new file mode 100644
index 0000000..eb75ad6
--- /dev/null
+++ b/evl/lib/arch/riscv/include/asm/evl/ring_ptr.h
@@ -0,0 +1,32 @@
+/*
+ * SPDX-License-Identifier: MIT
+ *
+ * Included by <evl/ring_ptr.h>, do not include directly.
+ */
+
+#ifndef _LIB_EVL_RISCV_RING_PTR_H
+#define _LIB_EVL_RISCV_RING_PTR_H
+
+/*
+ * The compilers do not inline a 16-byte CAS on riscv, even with
+ * Zacas: libatomic emulates it under a lock. Update the entry with a
+ * CAS of the whole cell, so that all writers of a cell take that lock.
+ */
+static __always_inline
+bool __evl_ringptr_cmpxchg_entry(_Atomic(lfatomic_big_t) *cell,
+				lfatomic_t *entry, lfatomic_t entry_new)
+{
+	lfatomic_t ptr = __evl_ringptr_pointer(__evl_ringptr_load(cell));
+	lfatomic_big_t pair = __evl_ringptr_pair(*entry, ptr);
+
+	if (atomic_try_cmpxchg_weak(cell, &pair,
+				__evl_ringptr_pair(entry_new, ptr)))
+		return true;
+
+	*entry = __evl_ringptr_entry(pair);
+
+	return false;
+}
+#define __evl_ringptr_cmpxchg_entry __evl_ringptr_cmpxchg_entry
+
+#endif /* !_LIB_EVL_RISCV_RING_PTR_H */
-- 
2.53.0

