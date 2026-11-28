Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.83.26
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1795900118;
	b=nwg/hPy3dLQ2qJFUQlQix4RnwFqidnAtvnPvfBVf8dnb5O91iMPN+ypkniEw+8ySdxVq
	 VBEMs7s0R52DRYqrUbkUw4X4BTDPD7CHD76e2tnUtpPSokY4e1+PoEYK7B9WSBS4hSYn7
	 PgfIbAbtwiiNoLLUTyS5OiAZU6+5oyRC3ssQ5/IZ0Xnkntmry1wM5HFkQ2C+YjOM63cQb
	 dqXp/zKbl+I9XKAVyTM3k8lNYMokMHUyuZKzvKWEL73qCHPxN4NEX5cMrGXPNWYZQnhjC
	 JCLgtXIjpHvZjtdo9K7W0cEHzClbGvDCPwwDl5ERziTmQ7W/phn+mXJB8u3Jr2fegBg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795900118;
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
	bh=9fxKmLazCYNY7guAMTlV8RDLXJYWy7Z5KWSGfLNeUrg=;
	b=QYrErioQ64bV7ILvf66s28BRppVkwIzgENgeGy/G33P50ebzvKqn8PnalvhtRlkHgOax
	 fFY3zKWZ2thwxj6kgJSHNadBZNRLsohtJNJbzJciu1UBrFDDkgZRoqyRvSDaTKHYF3kVH
	 ctoXpH4YoXdtyjuGwyW01VYc64LO3c6OJEQPLmskrkCq+DKO38MxY1UBofUHL+Vxbayj9
	 15cZHRBQu9A5zLMnsdQr062pSUp/G3qHp8P3YHov5JA3L+nCvyib3Gn7Kvi9i6diMnRnV
	 UD99D2irn/USUT7rEXmO4WFb4/ME+K8ypj9P4tQ1Qdwf0z1GVZiKSXyzBLT7gFYqxHw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=siemens.com;
	spf=pass smtp.mailfrom=siemens.com;
	dkim=pass header.d=siemens.com header.i=@siemens.com header.a=rsa-sha256 header.s=selector2 header.b=fpQlPq5K;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.83.26
Received: from GVXPR05CU001.outbound.protection.outlook.com (mail-swedencentralazon11013026.outbound.protection.outlook.com [52.101.83.26])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 897EF606A31C
	for <xenomai@lists.linux.dev>; Sat, 28 Nov 2026 21:08:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 897EF606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=siemens.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=siemens.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=siemens.com header.i=@siemens.com header.a=rsa-sha256 header.s=selector2 header.b=fpQlPq5K
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=MpHcQr5Zi7MWWQU2CPPCUJ/x3SdC/iod/uCCcK9KWkrrCjfAI7lzqVsUX8+FRO/KwTkQHdMgz7YMsfPfprilFRT1PMsyl0znmXSZvI+77KLoPbxXSSxyL+a2OtKhB3fKNEZoXP/2qK7GTCApw1/jSiDjVXpudWvieLpnQBukFT1Ca+JJaRMoPFSL/OEmIWNLnNNZzUW9lU6rd7PZZf9z8dBFEUN7lft8ypyKTaIUokDbIQxCLpBBotpqgnoT+5YdxwJky+zk3fj8QK5uG3ZeB0lwaTvhfnikpbfZqhchQk6aE4Npl2cVj+MVxYXBDzc+RxOfAXOAZvOsKyjTrI4UOA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=9fxKmLazCYNY7guAMTlV8RDLXJYWy7Z5KWSGfLNeUrg=;
 b=V2dcY38QA8Vm3De76RkGhW5xAPFKd0jpS6uQUureVAre0fSn/gtY8D01nC4l9d1T1lnYEctyyj/gGXiGXnSJceoAT6YPRatEhDyVgKXqYdckpIQnrvJjK3QLGORRWTSOhb9hydC3oxHFYM2FaGKxpk7iN/68QofkqNPFMaRjrA/GnpxYOrE5kbO6a6YfmqmeW67t1LgZMSdrchjPZ1/R9lcfWuSbOHIWfjuey4Eeciihc1NhIaXGz+nnVMTB4wh0WI88Rfp9HVXMlRKj4JAWh+CHrEPbHnOvny+yFe/8c0iAP3eZgjHJ/nT7yTsbA6B0N3CdEkkcnAmqVathk+00vg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=siemens.com; dmarc=pass action=none header.from=siemens.com;
 dkim=pass header.d=siemens.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=siemens.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=9fxKmLazCYNY7guAMTlV8RDLXJYWy7Z5KWSGfLNeUrg=;
 b=fpQlPq5KUEA2bl/5pNnrDLn0dZWVdUFlvquck8Iy5rlGXnouLdAbJgp0auDEN6ptswPRO8jfjmef93m3Gxjehx3THumfnafcUafjwGKeIZpkHypFP+oInzMQFU8hSbA6D1ZJ32BD27TD/AGi3HsYXSD1Ncyu4oBWEHT4a69fX539t3aSBAMnYxNjjEjKPQr3V3y90giKhx4koxjLyck9H5eTlXtxuVXFjHrXfx6JNSMdNRC1cKF3knZ2LRGNFAcDxJhqSMwviEloECnoa3037UBsyISqM/KDRkIo/6hFTYHtJMdscJ2PJcYC9E1I4cKiTjz+Ak2CWrxFBLorH6D4vQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=siemens.com;
Received: from AM9PR10MB4992.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:20b:3dd::5)
 by AM7PR10MB3622.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:20b:131::17) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.8; Sat, 28 Nov
 2026 21:08:34 +0000
Received: from AM9PR10MB4992.EURPRD10.PROD.OUTLOOK.COM
 ([fe80::5f49:b0e9:d295:22d8]) by AM9PR10MB4992.EURPRD10.PROD.OUTLOOK.COM
 ([fe80::5f49:b0e9:d295:22d8%6]) with mapi id 15.21.0688.006; Sat, 28 Nov 2026
 21:08:34 +0000
From: Tobias Schaffner <tobias.schaffner@siemens.com>
To: xenomai@lists.linux.dev
Cc: rpm@xenomai.org,
	jan.kiszka@siemens.com,
	Tobias Schaffner <tobias.schaffner@siemens.com>
Subject: [PATCH libevl] lib/ring_ptr: riscv: do not swap entry half of a cell alone
Date: Sat, 28 Nov 2026 22:08:52 +0100
Message-ID: <20261128210852.1175429-1-tobias.schaffner@siemens.com>
X-Mailer: git-send-email 2.53.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: FR4P281CA0053.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:cc::18) To AM9PR10MB4992.EURPRD10.PROD.OUTLOOK.COM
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
X-MS-TrafficTypeDiagnostic: AM9PR10MB4992:EE_|AM7PR10MB3622:EE_
X-MS-Office365-Filtering-Correlation-Id: 7b1268dc-358d-48bb-c3d3-08df4d93c301
X-MS-Exchange-AtpMessageProperties: SA
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|1800799024|376014|23010399003|10070799003|10067099003|56012099006|261026121527099003|261026140227099003|261022105027099003|261028144727099003|261021121427099003|261021123027099003|261102123227099003|261009223027099003|18002099003|55112099003|11063799006;
X-Microsoft-Antispam-Message-Info:
	7PJATtYwtUyx+rc96z8niu3+BN3PcGNKEKwZMNXy1apF53yoayqWRXe3LXZ4NYiDcqUiZd7uCHFpuNqbc2pift21cJvOC4SvxiZmYXmcE9OwIi5oHDRH/mjOTAawUdeeKaKUjd6zyKoNYSSAEYOJQI3QikeVbsW4Eb1OFMfczhZKoAfOL6bElpZM/u88dTSoMlbC9oHiqmOAl5TOqh7zCwhS8JrHFBh0OHuYjoywdaIFT3zra69WJnvO85blt1LD3IYMYWS3L8AEI1wMByxa7AIP/odHR8XMtuhYS3GlXO35QPhLdMXZ4szso9QOtu1/oX9rfCn/dtPBCvO0po/5AyAorYCUIszflUHm7pRScezOvH7MZuZpO/2W/geZniUQpLTjwiIC5lL2DPfWUrKunR6pTGXfEr3xhnHBOxKM9DWeuJkVyJ8PmWyTzkH+p192i0yjxp/k8de6GYZQibtNlOsfFJ0/xfGkYNhAuClb7zMCZNqUsKFGQ61UOWVy1wpmLfE7Gdsssu9UhCv6wwZNNpGfkiSoCAf9Nm6GQKyOGnWYrxEWoOPqO+OI/A3+KkkRZ7Fs7EMBXW+SsSfhkrVz59aE7+KVyLAgXOYifNlr8rjPoRoJXX6jEfV/58fHQusK8g3UezI3PGB9gx6RxHxvkXQk0pOzPjhOKR+MnXJjyv4=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:AM9PR10MB4992.EURPRD10.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(366016)(1800799024)(376014)(23010399003)(10070799003)(10067099003)(56012099006)(261026121527099003)(261026140227099003)(261022105027099003)(261028144727099003)(261021121427099003)(261021123027099003)(261102123227099003)(261009223027099003)(18002099003)(55112099003)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?m5mBxUOIcI+E5I2wb6i/yN5GWSLGC3j4HZAFcFuh0R3YiHg8XPnArJGrefiI?=
 =?us-ascii?Q?PXQp0rbhsvJrsfueynAytqX7txGH8iK2l304x098twGxsjrb9C0WsCQJi9f/?=
 =?us-ascii?Q?rahpb+D3buMAKaKgJ8t3kkw7iFYSasg4lxA/TUZ1KGd9bw2FlvXbI4rVsvbo?=
 =?us-ascii?Q?/NKlJQSRk0J7nU48Eb383c/radmDqtNxgKTwIRIRnL58fzvTitYrHGnZxZDt?=
 =?us-ascii?Q?MWVrgVIgMKnNCxvyE1kdCBzlkD+abBTfmn2CVq1gOKjVtJItoZrRsUn55b/l?=
 =?us-ascii?Q?XVbQsh7Z05/XV01TdmyWYlovwNBsw0AQFJ2mkqTqY+sKiVkqiDdv2mr/4lQt?=
 =?us-ascii?Q?FJM+bF0IdNCfRsqqCnc5CprK5l71zAWZgGkL1RPOm3tP6vgM0uDupnUvNz/F?=
 =?us-ascii?Q?38SZvk9+kcdpOF+XfpwJ40e9hvgGEElA1uTxJghf9KbYwPsWjMyj5vfM6XEk?=
 =?us-ascii?Q?e4Hy0ukSV3zC3HAp/grBgN6SphBdZjV/cNUxjr/fxSONcjv0yYb5g82CJQXY?=
 =?us-ascii?Q?roMnP7qvrCEYJZrSzdrfbfTx+ZZu1lpbXBYTYFtIzRgsw2Snb2GBDvSCF7k4?=
 =?us-ascii?Q?oru8VlUm2Mx+s4k92Qvtl7ucA4wNknSteHs25HAl/SelM6NRSAR06DHCmvxY?=
 =?us-ascii?Q?xZ6l8EW4gUfx22lDMfSxV/JopWe5UdVlQdqtoC3WJFbmFr9GwEeHbvZXznej?=
 =?us-ascii?Q?1JjhKCub1WahAEaNw7mxdgaYxT1Ujb3kSJAGLiHHHCtC1B/P2LzqJ4IJcSw3?=
 =?us-ascii?Q?mbcMssG0fwcOxsWm4wDLY8SZ91VX+/I1k7HTIW/C+mD7yvYocSEAXBbPGuRQ?=
 =?us-ascii?Q?hyT5ZZIP88N5Lofup4tr8b0HbWPK8NZ1/a+xy7pqLkutmgtxLT2a2zjvhzK9?=
 =?us-ascii?Q?EapHiH1jKcTyiAcnk0BsKSHpjXlo+8CEl4pOzyCKw+JlwuBlwTaoY+zVeYmQ?=
 =?us-ascii?Q?mnfEsXeaU5lNRyxf3LwlIN/usq/GGmpGlwCejhgD6+pK5eiuBurbTQ5inAUl?=
 =?us-ascii?Q?zDgxxLwIP0uDJxASqCK+a0G1gHoBnNvKdvoBym4W8GeeT+VuCq96xb2FeOBx?=
 =?us-ascii?Q?kVOWIjMowrja+/OkEFNT3h3IhbLcyuS0/GKQbu2BF6rl9a3PdIsFrygM7Cd0?=
 =?us-ascii?Q?Jmv3ZQdDgrsORec56hwdDcbNXhHMUHjY6az4934OnfTLHjf85HqSxucnKEKw?=
 =?us-ascii?Q?2P48B5g2l/F+NvJ4FrekWhTuAxZAKmbaWfLx6N6SM7wylv16dLQB2TZdNd16?=
 =?us-ascii?Q?vo41olUw2EnWj3NkgN62Ksd9LuGu7RrgVuaRoWv8s+x0GLXDdkgyfIhha/bo?=
 =?us-ascii?Q?c0aFqOX205waUDfYaRCMidGdUlFxPp4NWxDLB9i2j43sWuSq+Sjf8HmPWvmg?=
 =?us-ascii?Q?JYDlLHjqAAnHdptwd7VyZ1vsO5DsIqOcEbtafe+TDQgC6KMnCbWJZJ/lV3Iq?=
 =?us-ascii?Q?tdEF1b+qIUHcJ8Kj4O470o3F11O7CQyStMi98xJDUzA0fykBloO0suaLeLjK?=
 =?us-ascii?Q?dmk4xQTUp5VgB7KRmesdcDNxC8cNz6S2Wb30/RG0WLTPbsX/2IK5MvX7bZkC?=
 =?us-ascii?Q?W6Cjzy35SS3kYvKd3hl3qKt5zqpQAGxp+Wyn1HKSsJZS7bOtZ9Av1bLFfvCz?=
 =?us-ascii?Q?CV4cqeq2RYBrMOHzxy5rIyUeWISQOLFvuz0wjgTA7GJMTxnrKut5PCGKKFUR?=
 =?us-ascii?Q?/o2WlQEdzNPa0dcGFFsFv9PbqHQaKHmTuBSLAilS7UNR7FtXM6Rs1Y67JKI+?=
 =?us-ascii?Q?9YBbTYUxyrgXoUVzra8l3kQcy19Tnj3VhKeFSTCCqqaZ+iwJRfxc1pfwP/nA?=
X-MS-Exchange-AntiSpam-MessageData-1: hZPR+KYo5T8HFYSqukiOQsnFnVnkth9mrD8=
X-OriginatorOrg: siemens.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 7b1268dc-358d-48bb-c3d3-08df4d93c301
X-MS-Exchange-CrossTenant-AuthSource: AM9PR10MB4992.EURPRD10.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 28 Nov 2026 21:08:33.9348
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 38ae3bcd-9579-4fd4-adda-b42e1495d55a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: gphGmOIKJcqDZgUpw6Vza0j9xvk5Ym3jz5wktOiL3MItit/ob/fg53Ih7a7c+e6gQ4CJGt3KhlSco0StssaY3Ul05lIps+atitHcbv4wYc4=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AM7PR10MB3622

Each ring cell is a 16-byte pair of entry and pointer. Enqueue updates
the whole pair with a 16-byte copy and swap operation. Dequeue only the
swaps entry half. The SiFive U74 does not have the zacas extension and
therefore has no 16-byte copy and swap operation. As a result libatomic
emulates it under a lock.

Still the 8-byte deque is running native on the U74 as 8byte copy and
swap operations are supported and therefore do not need a lock. The
libatomic 16byte operations lock but that lock is not used on the
dequeue side.

Thats why the dequeue can slip between the two libatomic operations on
enque. Items get lost and ring-stress livelocks.

Update the entry with a 16-byte copy and swap of the whole pair instead,
also for the dequeue so all writers of a cell take the same lock.

x86 and arm64 have a native 16-byte CAS and their generated code is
unchanged.

Signed-off-by: Tobias Schaffner <tobias.schaffner@siemens.com>
---
 evl/include/evl/ring_ptr.h | 26 +++++++++++++++++++++++---
 1 file changed, 23 insertions(+), 3 deletions(-)

diff --git a/evl/include/evl/ring_ptr.h b/evl/include/evl/ring_ptr.h
index d938b8f..76262b0 100644
--- a/evl/include/evl/ring_ptr.h
+++ b/evl/include/evl/ring_ptr.h
@@ -108,6 +108,27 @@ static inline lfatomic_big_t __evl_ringptr_load(_Atomic(lfatomic_big_t) *cell)
 	return pair;
 }
 
+static __always_inline
+bool __evl_ringptr_cmpxchg_entry(_Atomic(lfatomic_big_t) *cell,
+				lfatomic_t *entry, lfatomic_t entry_new)
+{
+#ifdef __riscv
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
+#else
+	return atomic_try_cmpxchg_weak(__evl_ringptr_array_entry(cell),
+				entry, entry_new);
+#endif
+}
+
 static inline size_t __evl_ringptr_map(lfatomic_t idx, size_t order, size_t n)
 {
 	return __evl_ring_map(idx, order, n, EVL_RINGPTR_MINORDER);
@@ -206,9 +227,8 @@ bool __evl_ringptr_dequeue(struct __evl_ringptr *ring, size_t order,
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
-- 
2.53.0

