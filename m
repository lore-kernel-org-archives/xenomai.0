Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.70.32
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797001259;
	b=hUmf5VmsW8YlwZyo2vIFEcnZHvjN7zYXcLFoLBC7dy0WWAc1+rfIiVLXdPwB8oclyH8b
	 3fYeNMgyOdraYPzYp8qKOoVHcYGlDS81MLsHw3i4386yYxV9dfOJFWWqigpI/HaL0WT6e
	 I3w8Q3z9YAH7wt+mTjnpSxy1/gm/V8KfN0hymMm+4Ss2ZvZMQ0eUVhALM08qewbKNkM0y
	 7qV7LHIoe1ZdgYyhjYUCYmDMmLQkXQhYrfQVHKzziWAQuuXArZpF+hG4Dj21lvvmb/adA
	 J/NDhP9gm7CvW8LeMYrAYuHxP6MEU5Cp2ZsLEuy+j/ddaQ5nu5/W2YsFqtC0FckiV5g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797001259;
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
	bh=+NxU72eBF4WvhIfFnMfV029RqbNt/6HTHmIjo1HZ3yY=;
	b=EgetwAaZ2uv8L30QM7ipex51uh91RLPBsoYuuSh0obnGgrCTkWXxE+Yja6TpI/J4mT7D
	 fHQmi6WbkZ5ZLBzWyW1Z3ZY/CFKXyWFRzabeTDMj/bCwD2Sv8Ko/CDUnpbxClHoex+ZWo
	 HNrAY/7akO0U0rw2v/XGmc+PdK/XKJnwuBNN7HnXz7vemZMJvkH3yG6lYZUSPAe7Qnkc4
	 kCB0xz0sdZhWY/iThhoqPps0sVTx+Ut2K49zalhXs+O9Qyp1+AZ5yEfqcMFQ96M7a5QCf
	 GOSnb/Rp3OlhZB8LRE3mFsL/A8R3JyMtjvH7CQcI9RSfcLgXRueVVAO4B1BA3AR6C2w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=siemens.com;
	spf=pass smtp.mailfrom=siemens.com;
	dkim=pass header.d=siemens.com header.i=@siemens.com header.a=rsa-sha256 header.s=selector2 header.b="y/HMuuxx";
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.70.32
Received: from AS8PR04CU009.outbound.protection.outlook.com (mail-westeuropeazon11011032.outbound.protection.outlook.com [52.101.70.32])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 32C5E606A327
	for <xenomai@lists.linux.dev>; Fri, 11 Dec 2026 15:00:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 32C5E606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=siemens.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=siemens.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=siemens.com header.i=@siemens.com header.a=rsa-sha256 header.s=selector2 header.b=y/HMuuxx
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=tAiMEnDU8nqAbb977/hTHhjM17wGN8+K2HN7wMjC0JW5PZAsloCK6C4DDn7RZeup2Vkj7qnWHB2OxCWPtkZdYv39l4bxCTxTLmDB/H2URzZ0Bbfa0S8T0Pk5PrtVBuX9JvBcW5PzKkjq12M4oHGrIUZg+TfimTB95IFE+DlCZaeIa8j0JydF3FffSNtZRTyBTdeyWyREauPovlnmFqiZMuCLjib6kYH0aGIh1kj2GQeGYFd6+Yv8wcVKu0UsGTwGj8mbkIQwePiUdQ8rAODazOM8eCDAwLynUz9gabwsR6XDmNi2xYdNOjelTeQyC7omU10hHd8+HECvopS+5k1Vlg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=+NxU72eBF4WvhIfFnMfV029RqbNt/6HTHmIjo1HZ3yY=;
 b=knbkNSb/9cId3So6SBL/q/XaNdMXeUTWF/jA8P9dc3zRz1lv9Ywb1E34hmjMxO4v39EPaXvdeBJUsGB/MMvg5NetQYlK7jhhg+mUb5j1BebbNnWcDNeFPqFNMI0+56Hxl0Us5zG7499KMwlhTWsz/SpZVU0NmUMWaawe4HGu8nP3AeekpUlQ+umcI+xhXzq5zdY1LG2upS/vBLLG8HbYjfsmnlGXkTC4WcfozMIyLlgJBPfQzI3TvkDlRt+21U1WigJTfo2i5be0+d4EfC3uarXH8YK35o5kDHepIKI40FqS6Ua77jrh0LGuTIcZOdCtzQCUmFK7cwR/ArPLPcmFPA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=siemens.com; dmarc=pass action=none header.from=siemens.com;
 dkim=pass header.d=siemens.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=siemens.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=+NxU72eBF4WvhIfFnMfV029RqbNt/6HTHmIjo1HZ3yY=;
 b=y/HMuuxxHWpZGiyfaHe4mZ3yF0eRVGqGL5S+FH8irCXMvuLdWVfE9gurePukP8ur3nTC15NFlIPlyTx/QHhYoxMFRpft/hG0vDoQY36YzEJNFxFvlUS1sZJE9lHi69K3fIx3E9TAKLJe6Lhv3lF9C4/SzXnLguGg+h+yNAf/JhmD6eUmyj3zwe7cei2gRE3+EG9zQWKBPj2KVzBpnbaBITEaMLIybYN6DdrxX88mc3V1OOYRMxI+piD/DUmXroDhOqBxMBrkGs3KBy5gIQzHIEFGCBLzgZATDftHreylJ2UBwOe4xxfeuG+4XHkCb2YoWmhk2xrybgaJCN2qjs9WfQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=siemens.com;
Received: from AM9PR10MB4992.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:20b:3dd::5)
 by AS8PR10MB6602.EURPRD10.PROD.OUTLOOK.COM with HTTP via P2P; Fri, 11 Dec
 2026 15:00:53 +0000
Received: from AM9PR10MB4992.EURPRD10.PROD.OUTLOOK.COM
 ([fe80::5f49:b0e9:d295:22d8]) by AM9PR10MB4992.EURPRD10.PROD.OUTLOOK.COM
 ([fe80::5f49:b0e9:d295:22d8%6]) with mapi id 15.21.0731.000; Fri, 11 Dec 2026
 15:00:49 +0000
From: Tobias Schaffner <tobias.schaffner@siemens.com>
To: xenomai@lists.linux.dev
Cc: Tobias Schaffner <tobias.schaffner@siemens.com>,
	jan.kiszka@siemens.com,
	rpm@xenomai.org
Subject: [RFC PATCH dovetail v3 1/7] dovetail: factor out the mayday check on return to user mode
Date: Fri, 11 Dec 2026 16:01:00 +0100
Message-ID: <5cf18bfecf865e480d85ec7ca8e4b0f89dad8936.1796046828.git.tobias.schaffner@siemens.com>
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
X-MS-TrafficTypeDiagnostic: AM9PR10MB4992:EE_|AS8PR10MB6602:EE_
X-MS-PublicTrafficType: Email
client-request-id: ddc3d074-c3e2-4547-a015-0a89d0fb9ca7
request-id: 52c0270f-6ff5-4d90-b37d-08df57978941
X-MS-Office365-Filtering-Correlation-Id: 52c0270f-6ff5-4d90-b37d-08df57978941
X-MS-Exchange-AtpMessageProperties: SA
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|23010399003|1800799024|376014|10070799003|55112099003|22082099003|18002099003|261028144727099003|261022105027099003|261026140227099003|261021121427099003|261009223027099003|261021123027099003|261102123227099003|10067099003|261026121527099003|56012099006|11063799006;
X-Microsoft-Antispam-Message-Info:
	a9upEygHWWYiKduuIvYNkyvTBurgkPHGQ16aTcSTKtTKjMwlhm8ZRJhP/Y89eafhEHWONNKSMx5+1xISKoFZcpj97EyRa5JNUTOyF59zeKnCTc/8EpNXKGI0qyriCcXnI46ri6lVp9kXsS0i4oLN7HkQtY8nntZIm4jjOsJ5ODKEW3wpRI5aEuj44e/Zn35Uw3j1xisyf7xJLVO6XBe0Ay9c1yqYuowLSYe7xLyVSwcsyiCUNzdhNmAU26ZCP8XLI3l0tyN9coNyNSgdeB2Hj8cFYgXXoi2ZdpgfiuB9z4EQ7rRTBawgK1XuB11iNp81bN4ydMsuFV1Oc6RRowGkYbep4+8aEeUtaQJTCUZG+qnr9smUI20QB30H+BWnAEEL/4SscXY5g7EG/8/JrevfhNt7qsSrAaF6Gs3E+irxOIg6tpWOedPVpG0YKHlOtAgdeVK6kq06aAyqizDeQdEZyaPBUj+bwL79A1UIrjJUOLURZR/ujLLO/DuQeUotjZ0MZKoQItvK35ylPz0whDHgMFC5LLzPUt+K2sVFRnPzo2tFmyWCir+ouAXhPIQNSzhOtfkdOLJq+WhBFVxXGKjHZh3RCssk8YSwqJ+rbmxuGcw8C1fHgCkop2VqwStflZKbF9nGEBY6cfloSAR3uFCUEc8Ynp25ZEEK495GeaY6Dmg=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(10070799003)(55112099003)(22082099003)(18002099003)(261028144727099003)(261022105027099003)(261026140227099003)(261021121427099003)(261009223027099003)(261021123027099003)(261102123227099003)(10067099003)(261026121527099003)(56012099006)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?/6ty2RqR57Df+o0y6De1JWnesE3FXaRYDRWJ84fYgvIVqLV/uiMjNH6k0Fyh?=
 =?us-ascii?Q?wCThKRFWrQYaR0Fwdq4ZnL5l9x1oICPXM1VSqRp+nFL6unmceilLFLTODMUt?=
 =?us-ascii?Q?pBrPg4glPcLBnweMV2/dtIdpIszx4vMnsAPYvpqo1gzOTdfJekbXhcp6guUk?=
 =?us-ascii?Q?4E8kHHfM3CQ+e7dOPh8Su3lAaEA9OUDtGQzEHxhwCoivMp6XwYPqJaH/KV9N?=
 =?us-ascii?Q?iyrhlxj9NlmEbtjGeqUrA8tj9Ow0IQPrNrzGGGZqdi31AxRyVWnL+7x/WzOQ?=
 =?us-ascii?Q?w4nh4rvo269ruxWtXuVFcmt8hOWqkFCbRduac+VE75Fc2n8rrJqZmDL3kUS+?=
 =?us-ascii?Q?EWmu0vGABO6GsikglTa1g3MYGeWiGzbxrTWfdRXq6GdprOzGzDAJmgZ5bPar?=
 =?us-ascii?Q?f6NQYTZBlryUxc+HqauLciamlWqtAXWFsayTTaP7E1+OSUHHafFEZHsn3c9C?=
 =?us-ascii?Q?Vo7iIXWstHewLQFivbyQDKREswG4PhYmE52BZSGbI8Sw9D9CnCCPROMeC/xg?=
 =?us-ascii?Q?9mB1XyfE+L/4PihKBW435mnoZjq3RDXFV9oY/V6T4MlTL2BDAgR7MrJEUrSj?=
 =?us-ascii?Q?pTGqagJYd9bHdOq/EJCAZrinV3OthGa0VF88cF4jh5p/MhO4OjWwUSDa5tWL?=
 =?us-ascii?Q?0Hjvd3vkxSho404uXILrYSxHpRozGp7hyCTkFHiM1TJdYxTC+jA3PC9SNSuA?=
 =?us-ascii?Q?2KqMx0se2TIcLSfOTPl/yecR1thz7XRO4iBfrRV2mx+qAcRKK+1gIht7sPYf?=
 =?us-ascii?Q?OBqEro8OyfVtNiJIwNVDA0hnjrOH1J1e1cRSJIv7mpXhnJo8ZilPSda2wx8G?=
 =?us-ascii?Q?5H73L/nznMpAsquqFFJ2xks2D0lrb4l7xtZJ0I2oIMLKGBtrk/yErD81wvs7?=
 =?us-ascii?Q?JTElz1++29pLvpaq7TXzLJ9kzkoOZtrZ8sP2WkN6kSnuC/b+2K4vTOnPxfvO?=
 =?us-ascii?Q?v/ivBxoZBM5BOrVbpfiO9wz0c6w4PYpqtzldaZfb6UFae4fObEZ+09yQvNOm?=
 =?us-ascii?Q?y/4rltBEs7C+3oDClemCpWbpmUiVzG08haTgPoayZj7Ro8oyjgj9tLb5/Am0?=
 =?us-ascii?Q?zB2Lb8Lvw9la5LV05fBH6A99LEbUJCq6okGcCKV3vanCOzhNCBMzh5Uithy0?=
 =?us-ascii?Q?MqFHwKL+uybiO8kqsj8t287MBD080GVpvDlXvdDz+iyNmhtprukKxFeAnjOE?=
 =?us-ascii?Q?sEpWzjkdzW/aA52wABssR5DEJBGfsXMTXW1VpmsF/RVcuUA1P+t6YTIBtxlS?=
 =?us-ascii?Q?0PRKox5jFbUD3byaLOuRlZ5dW9YiZg3KBQ3SKtIbc2f9E5h9R1KJoo0wNE0C?=
 =?us-ascii?Q?aRxQuqhO0cpKpOlBjU0pW2QXUJy6iVynvCqLSP4W4QTUbdIVL8KihqPsBJVa?=
 =?us-ascii?Q?31K9SiVOivpPH5QtIceIKJ3MlE6QidTumXUepb2OHcVdMAD64/PQxq4q2BWy?=
 =?us-ascii?Q?U+Co6CzBNUNii/kDOgmt6PWXYMsJAwuFl88v3EBYJYozYcFWCIAPC0tZ/frA?=
 =?us-ascii?Q?+Iq8rIZKrRFS8G4TZ2FJDIHhgFMksVefBK15Dn/4Ix43eLbfBuoqDScW3zex?=
 =?us-ascii?Q?l95aWyPRaR/gZ0vEfo5sj589/yKZnoqBkGwkkJYorusoWCVsCNY/mRuq+RD7?=
 =?us-ascii?Q?nkciOQ1DbFaXY5yfdCVrmk8j8GWHVcfodKaPKJiVOb3vR8ruMnin2rlB2Mo/?=
 =?us-ascii?Q?lCamOkf72AvaSYo+vp6hdOe66kuF3uZWBG1ec90fare3R82rAC66PJlaupbL?=
 =?us-ascii?Q?jtHzbpbWD+PMDfX7fLFsAfAZ5Fa1ZcPetkV2Zi7Wd8PvbgGD8ixjIFDugWXb?=
X-MS-Exchange-AntiSpam-MessageData-1: 97xHlbzi2tBDndDCld95Nv8vhA/THMaJO6A=
X-OriginatorOrg: siemens.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 52c0270f-6ff5-4d90-b37d-08df57978941
X-MS-Exchange-CrossTenant-AuthSource: AM9PR10MB4992.EURPRD10.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 11 Dec 2026 15:00:46.6347
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 38ae3bcd-9579-4fd4-adda-b42e1495d55a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: ulDc3be3MwDUfyaEmChfDXBsLf/0KBCNiKzhVgFlHl/1+3n4QIoqs6W7CN7RkvbVTyHtk6pFR5DkRY10gQ2IKPBqOSPjV9CLCOOEpAmd35A=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AS8PR10MB6602

Dovetail checks for a pending mayday at three places before returning to
user mode out-of-band. Move the check into dovetail_oob_exit_to_user().
On the IRQ path it now runs only when returning out-of-band, as an
in-band task has no mayday pending.

Signed-off-by: Tobias Schaffner <tobias.schaffner@siemens.com>
---
 include/linux/dovetail.h | 7 +++++++
 kernel/dovetail.c        | 7 ++-----
 kernel/irq/pipeline.c    | 4 ++--
 3 files changed, 11 insertions(+), 7 deletions(-)

diff --git a/include/linux/dovetail.h b/include/linux/dovetail.h
index 1140c5b7c99f..127d7a680cc7 100644
--- a/include/linux/dovetail.h
+++ b/include/linux/dovetail.h
@@ -198,6 +198,13 @@ struct oob_mm_state *dovetail_mm_state(void)
 
 void dovetail_call_mayday(struct pt_regs *regs);
 
+/* Returning to user mode on the out-of-band stage. */
+static inline void dovetail_oob_exit_to_user(struct pt_regs *regs)
+{
+	if (test_thread_flag(TIF_MAYDAY))
+		dovetail_call_mayday(regs);
+}
+
 static inline void dovetail_send_mayday(struct task_struct *castaway)
 {
 	struct thread_info *ti = task_thread_info(castaway);
diff --git a/kernel/dovetail.c b/kernel/dovetail.c
index d2ea78913fb6..77be202217eb 100644
--- a/kernel/dovetail.c
+++ b/kernel/dovetail.c
@@ -137,7 +137,6 @@ bool in_oob_syscall(struct pt_regs *regs)
 
 int __pipeline_syscall(struct pt_regs *regs)
 {
-	struct thread_info *ti = current_thread_info();
 	struct irq_stage *caller_stage, *target_stage;
 	struct irq_stage_data *p, *this_context;
 	unsigned long flags;
@@ -189,8 +188,7 @@ int __pipeline_syscall(struct pt_regs *regs)
 		if (stage_irqs_pending(p))
 			sync_current_irq_stage();
 	} else {
-		if (test_ti_thread_flag(ti, TIF_MAYDAY))
-			call_mayday(ti, regs);
+		dovetail_oob_exit_to_user(regs);
 	}
 
 	hard_local_irq_restore(flags);
@@ -244,8 +242,7 @@ int pipeline_syscall(unsigned int nr, struct pt_regs *regs)
 		local_flags = READ_ONCE(ti_local_flags(ti));
 		if (likely(ret)) {
 			if (local_flags & _TLF_OOB) {
-				if (test_ti_thread_flag(ti, TIF_MAYDAY))
-					dovetail_call_mayday(regs);
+				dovetail_oob_exit_to_user(regs);
 				return 1; /* don't pass down, no tail work. */
 			} else {
 				WARN_ON_ONCE(dovetail_debug() && irqs_disabled());
diff --git a/kernel/irq/pipeline.c b/kernel/irq/pipeline.c
index 88911489aeb6..f9c9c13d7137 100644
--- a/kernel/irq/pipeline.c
+++ b/kernel/irq/pipeline.c
@@ -1244,8 +1244,8 @@ int handle_irq_pipelined_finish(struct irq_stage_data *prevd,
 	 * Sending MAYDAY is in essence a rare case, so prefer test
 	 * then maybe clear over test_and_clear.
 	 */
-	if (user_mode(regs) && test_thread_flag(TIF_MAYDAY))
-		dovetail_call_mayday(regs);
+	if (user_mode(regs) && running_oob())
+		dovetail_oob_exit_to_user(regs);
 #endif
 
 	return running_inband() && !irqs_disabled();
-- 
2.53.0

