Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.72.35
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797001254;
	b=lw/aXJi60+U9249Gg7I3vrKTh13WPN54XrdklnDFf9b0H6bXAvPn3OpOX+BzB2epL87J
	 cyba/gh+x4YOaxxdKqPTDer/prE1J+zChAvZ/zoCbo85/GIvHAIbo9j9xcNZZmIrVjy6b
	 rxsFWWDf8Gbg/s2+M/2MNmFX9rtnLL5l94djXdJce9/jbqnUVc0684Ef4FETfpjss54ZF
	 q8uFeik1o3J8/86bH/nWpuSbAxKnJ32yZLujqDhXTg2KPh+OhYP8QaYopWRfoA1Zris92
	 Vl67UhQB257R1TNToBVT7Li2bDN9XXleXp+CFZt4t8O2Nn1Z0qi26UtxLV56lWUp4zg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797001254;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:Content-Transfer-Encoding:Content-Type:
	 X-ClientProxiedBy:MIME-Version:X-MS-TrafficTypeDiagnostic:
	 X-MS-PublicTrafficType:client-request-id:request-id:
	 X-MS-Office365-Filtering-Correlation-Id:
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
	bh=uJZ+JI1WjlSEucSrNsX5ifOjzLmxu73AwcmDOnRg6Tg=;
	b=ZW6KhKWLApCdu4Hg67jjzIOJStv/xG5kkVP6zb7dtHWTrQk6V8UgSRLifYJMm4AKxiCr
	 RpiLGIORDffQm3oiWuqenxE0C77X9WVyMQOwGF4hNh3jNg0GRqyqNtKYg1eUCzZLJKeWL
	 1Wfml2mEv10RQvbG67BAmtTl7Q6xqXcmmAVVyWrcF43IcH3Or3VFubFEcmALdOnYEGlun
	 iCzNh+p3KtRRAjzqyQbQIKMCoOcZdb2x7Qrh3Oog72IKhFyLZlGbTzTpQ2vsSP2rGgnu4
	 EMtAhjD9gukCUHq9GI5wUakKUJkjC3nQbV6n5pexfIjFJYGH4SXexDjmq5iI6lQISIw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=siemens.com;
	spf=pass smtp.mailfrom=siemens.com;
	dkim=pass header.d=siemens.com header.i=@siemens.com header.a=rsa-sha256 header.s=selector2 header.b=F0xnDRdg;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.72.35
Received: from AM0PR02CU008.outbound.protection.outlook.com (mail-westeuropeazon11013035.outbound.protection.outlook.com [52.101.72.35])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E9DA8606A31D
	for <xenomai@lists.linux.dev>; Fri, 11 Dec 2026 15:00:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E9DA8606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=siemens.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=siemens.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=siemens.com header.i=@siemens.com header.a=rsa-sha256 header.s=selector2 header.b=F0xnDRdg
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=i0QaMNLoWWXmVIxCGxiFkiZDhsq0PLYLG1t7MCvHQRqkty8swB36ebkdBNSH0QwBkkpXgmVcT7i0NGao+vQFVWefI1koJbBQRy2jCeTqyw/VKq01ODWks04CjMJsYcVI/fS72DEDrp8RpNhT5hjh/bPQwHe/tQR6GOj7jVV9m/+yXJuQzCvKiD26jeqOCRV9uMq7BLNxvNj0F09GjLMh3u6IxAVRdibiBthjt2DR3Caodx/FsC7G+rL94EsIlM0TOdLBlxb/LJac+DeC8PVpziPDXtZ7flmQjjIoOE1FIJALpWkBLR+5kgATE0iEjGy+2IMNSA5Xf17hAZlItT40uQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=uJZ+JI1WjlSEucSrNsX5ifOjzLmxu73AwcmDOnRg6Tg=;
 b=VQrgcC+j7ivrWy/2JR7aa2j62h6j7/RtwuvXMt/6ly78KENPvRonRlwsm3fYouEs0JqUABrdjoWmpE5zwJobXYkP/BkxdJ//2qS9D1EREaUUooMKOqSfd/0tta99av9Hr7/DCh3XAym8xsLi4RkINxS0ESKBO6+PAoQpREsL72fZsLvg4r+JSQE7IoeWCndEsKCcuqmIb/OCfZQXS2IdFC5COQ5QQ0qi8z9mUvV8U4m3atLzRIW158beP4Hoks0tKhNXNuxEls5StZYrNltyws5FxrBpH7JGJoLK9z5TtbrYcTr5BWGUTktLYjm9E/kGmHVRVbm9CYQQsCCh6Rd++g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=siemens.com; dmarc=pass action=none header.from=siemens.com;
 dkim=pass header.d=siemens.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=siemens.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=uJZ+JI1WjlSEucSrNsX5ifOjzLmxu73AwcmDOnRg6Tg=;
 b=F0xnDRdgZSv7xorsGyHlCOvEDR/a0OxiLqacKcJPS24Q+VraEiTlcHmYMnWUbcgl9E/ZWLgtb6YMTSWfhCqZRND2RIqfXywQ1AtCxLFGJP9fKPAIc72KS5KIBDxr8tEHXeQ2BTJOBMqCHRmEg8Dd8Ebl2eHNH8wZSVJdRmk+epndW1W82SJlqGKT4QJVvBLLKldKnZpPXc7h05u30yQQ6ohqsKCwOePW2m3bsZ93xKqnBbQYPYY7X85KCegget9PQqQ3fmbVKU0kiahfa1gXFJl7+kCYX60DKGXzxJlUgWTj7CKbXtQm+5SiUWWvj+t4iwI4zN5EIBLEW2r3xu847w==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=siemens.com;
Received: from AM9PR10MB4992.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:20b:3dd::5)
 by VI1PR10MB8253.EURPRD10.PROD.OUTLOOK.COM with HTTP via P2P; Fri, 11 Dec
 2026 15:00:46 +0000
Received: from AM9PR10MB4992.EURPRD10.PROD.OUTLOOK.COM
 ([fe80::5f49:b0e9:d295:22d8]) by AM9PR10MB4992.EURPRD10.PROD.OUTLOOK.COM
 ([fe80::5f49:b0e9:d295:22d8%6]) with mapi id 15.21.0731.000; Fri, 11 Dec 2026
 15:00:46 +0000
From: Tobias Schaffner <tobias.schaffner@siemens.com>
To: xenomai@lists.linux.dev
Cc: Tobias Schaffner <tobias.schaffner@siemens.com>,
	jan.kiszka@siemens.com,
	rpm@xenomai.org
Subject: [RFC PATCH dovetail v3 0/7] rv: runtime verification monitors for Dovetail
Date: Fri, 11 Dec 2026 16:00:59 +0100
Message-ID: <cover.1796046828.git.tobias.schaffner@siemens.com>
X-Mailer: git-send-email 2.53.0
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
X-MS-TrafficTypeDiagnostic: AM9PR10MB4992:EE_|VI1PR10MB8253:EE_
X-MS-PublicTrafficType: Email
client-request-id: e08ad1cb-a2a2-44bc-a44e-d79ab001ad64
request-id: 4ba6daa3-373d-4985-2ef4-08df579788ee
X-MS-Office365-Filtering-Correlation-Id: 4ba6daa3-373d-4985-2ef4-08df579788ee
X-MS-Exchange-AtpMessageProperties: SA
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|366016|23010399003|1800799024|10070799003|18002099003|55112099003|261102123227099003|10067099003|261021121427099003|261022075727099003|261022105027099003|261021123027099003|261026121527099003|261026140227099003|261028144727099003|261009223027099003|20046099003|11063799006|6133799003|56012099006;
X-Microsoft-Antispam-Message-Info:
	kVJ/zj4eJ0vKGLJrh/88z4DNDu2m3T8PajgEowufd9ic9Frdro4sePjBi8KhwJ7l8SVAVHPOalRZLPGgAodZKgAmKMCtLyZPjBJvdgPeLUccvGuMgikDfMnBFiako35+QRlHEw0gs7kaPXGP+USyhM+2Ji3N3gCtA3/g2nrqxkiVsxbvWaAbb/9ogSpwUlbb7nTsGX5HAx7drzLJKlvE3E5daMiZMNe/qonwzRV0IQpHX2PuGygf1pGzlD6Uy9PXuI7ARdkmQrbKxJ8RBPxFEL78CUTycwGF8mqzUyqVQ357EcBouGcBwLWGVkMlcVB5KMjg+zFGgLmFU3Gvo6/eM5RMzanwofUI5o0D/7AwFFh/4DtVy3ztqo8/2DUPKwXdTZaApNPwqF2Bp9K8SO1XwIHwRgBQW2MiAc5qW9qgQF8g5DVZq3cwAuNYpUvykohP/e6iOooi7qZhLWSOjARaMvgGUH0IRiKl8Q+lTudUoOhslr5u6Q8soFLekb5H5jjIlCued3xVJVOIN12I783YXs0DCZIYUixGQNJLmQpe0tyqiPEWv1rvQY/IchVooCzUzKFFuR70is9LhQbMn0feKLCqEux1ojg5fKaqk+qDUzP6L1utJtqLcItBP0pdhpjc
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(376014)(366016)(23010399003)(1800799024)(10070799003)(18002099003)(55112099003)(261102123227099003)(10067099003)(261021121427099003)(261022075727099003)(261022105027099003)(261021123027099003)(261026121527099003)(261026140227099003)(261028144727099003)(261009223027099003)(20046099003)(11063799006)(6133799003)(56012099006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?7ZaTzgYO9R/JeGuj6vvkbrieTebMUQhVg+hfyjDRdw953D2lxzfNrxfF/Zku?=
 =?us-ascii?Q?3K265eVwCVc4FzLpUzNSzNJtoh7rc/Ft5i9dOqTpZOJG3oGG7TlgVWXcjKUk?=
 =?us-ascii?Q?PezmCTqonEbbwogmAclZ8nvY7+XqsTza6VlkOgp23hiun3z/E2LnVm+Y79bA?=
 =?us-ascii?Q?86LuaJT3IZPrVR75hag9dZ6IvhTLdF52hXA4fT6DdQBbT2GZSGGlo7YvTJQg?=
 =?us-ascii?Q?0v9ki7uPcJF8V9BEket4wTB7/+k1xZ5cFZhdBnNRxXQwY9qrsrLDif9VC6bX?=
 =?us-ascii?Q?qZM73pHjfDJ8pbOHxKK0Ti2LRw83R4ijBPsApMLkC/fucBbEqZ3QwyRFWsNn?=
 =?us-ascii?Q?3JN3xir7FYlj3bV33QreO4rjiXCRNYTQ68iKYUI9exCZFluFXdRfjBVgVy6+?=
 =?us-ascii?Q?0Zw7g5++Vu/frlP2RBx+DgBafz3meV6fzseLbugDxr5TQ1Hpznl+J8kGnYSl?=
 =?us-ascii?Q?NilINPNFd6MInqbLsoZNQfyf+LxsDIBNwkxPY2d8FT5Lhr+6BZFirVu73bwO?=
 =?us-ascii?Q?6YEHs7NZcy8gX2lg1SL8j7HImyZz8uuGKOrHp/PfWyDC1CGlDCEYIuewAUSa?=
 =?us-ascii?Q?pkk/9TOb6tyj3qEQkqGBVGiJkA0RoTOHytNs7meWfJRc4Jm4uUJcE8U5rWyH?=
 =?us-ascii?Q?/JyRuBtHY0RuPwyzQVL66nCP5SPNIJh58v28LrJFZDxSAcOGsTYMiVyQVkGa?=
 =?us-ascii?Q?hRDkOlXxaLixpK3itifzpL8OeMz75G/o4HhCykaXUm3oj6addSuwdy6XCq9G?=
 =?us-ascii?Q?IuFx1uw+rTJ8a6UAB29HY9Si3/jJeWanF1Wrmm5mdsu/jHJ7d9HmsHN7td1+?=
 =?us-ascii?Q?62rDZQgba+tg3mo8uWe0p5gIn6Lq1y3sRaHnDlI8TyRNJAI+vLEEZlUc8ZSW?=
 =?us-ascii?Q?3T3XhdReExhAD2vBfCAcPqmV2bY1WX3crbZxRjerA6zSbOaBpYetH4Nx/W7Q?=
 =?us-ascii?Q?FyCHJXypMC22tPctRRTWDeQOg6x7Nnd1DiRQogNgv73JJmTdM2af8m2GMNVr?=
 =?us-ascii?Q?Pf8ywoNSWnkYA8V3r0JEFnL+FsjgX1yiLMXd8ROEAmNMhJ75D+B35l+3O5k8?=
 =?us-ascii?Q?2aKTI348UWqRMTGHs3hRnGd2b4G3YC6O45WlNpC7LM0mWa0j16+kvV4GE6oc?=
 =?us-ascii?Q?n3TlZPi+RoWTI29LeXOAhxYSX+X8a+fTHy52LcbpuF8c0RW1sI/1Vm+QKCsv?=
 =?us-ascii?Q?sfnqbDRIA6YVa84CDHwQvo0l108vqx2tVPjPMnYAiTklNpauvUH/UDtiT3o0?=
 =?us-ascii?Q?JAn4irmnnCyPBK/2A6xrq2V5PmNymWgMDfAsaURqw88D88Gde++E8XQNrPOA?=
 =?us-ascii?Q?n9rhXGPSUKDjAxazNKTLnNh8e6UDDkeS3HbDXQBDhsYIEEuWArlqD/ksYBZw?=
 =?us-ascii?Q?5vZKVuVo5WWASS60Xc3IJbm+Q3mB9dfzYhOu73jpo/dNGtGP4zGPGfjxpndQ?=
 =?us-ascii?Q?AtmdYT9SOtyR5bA3lpjfvy7CgtA0uyMgAU+TcctNaJBasV3AUU2VDXInnAlU?=
 =?us-ascii?Q?6JrilRDAMMvzFBv5N708XCCI9I6I3BAm76LRaKOQJYR0eUnugHgamRU4w/zA?=
 =?us-ascii?Q?bMNr1SvA8Ey6iewThS/Qva0J0924XBmx6qsFrGe6/sskjhNymof+uo/Z+H+n?=
 =?us-ascii?Q?cUs06hrfJu0tLMKeJ3/geWuQKOv41foZTdt8pm0vrWU19Tby1DaG38ZfaHFs?=
 =?us-ascii?Q?BFU+M06EzCfEOjHXVAHAnkcqUPTMkT0uGPtMEuuMlNorRwDixaNwqPS4x261?=
 =?us-ascii?Q?HMttJ1kSUpsc6R1gbjYyd3Y9g70IxwO2ahC3nQr8LJ8ADGl2tIW07HX2n5yJ?=
X-MS-Exchange-AntiSpam-MessageData-1: 3bj7iGy26EAeW7kG0jVrsDNmQOjipMw/oFg=
X-OriginatorOrg: siemens.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 4ba6daa3-373d-4985-2ef4-08df579788ee
X-MS-Exchange-CrossTenant-AuthSource: AM9PR10MB4992.EURPRD10.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 11 Dec 2026 15:00:46.0570
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 38ae3bcd-9579-4fd4-adda-b42e1495d55a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: dH8CXncDcMSQpbcsK1mVkVYGZanq002LFBL5xn7+iYo863iIdTwe6odhsGih0s6zTbX6eQOKOokbYFFiXv6Szg2gfThEbIWx4PeckgH69qw=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: VI1PR10MB8253

Hi all,

with this RFC I would like to propose using the Linux kernel Runtime
Verification (RV) system [1] for runtime verification of Dovetail based
cokernels.

Running a system with RV monitors active should ensure that the system
behaves as described in the model. As this is checked at runtime we can
verify if the system is even behaving as inteded when it is running the
real workload.

My ultimate goal is not only to use it for verification but also for wakeup
latency tracing and decomposition in EVL by describing the whole wakeup
path. I am working on upstreaming dwell time measurements in the RV system
in parallel for that [2].

This would allow us not only to get a worst case latency and decomposition
for a latency evaluation tool like latmus but to get a worst case latency
for any load applied to the system (e.g. the real application of the user).

This patch set proposes three Dovetail monitors bundled in one container:

 * offstage checks that Linux leaves a task alone while it runs out-of-band. It
must neither schedule the task nor let it raise a signal on itself.

 * oob_trap checks that every out-of-band trap notification is unwound for the
same trap before the task goes out-of-band again.

 * oob_signal checks that a task receiving a signal out-of-band is kicked
in-band. Once the cokernel handled the notification, the task must not return
to user mode out-of-band without a mayday pending. I think his monitor found
a present bug in EVL: since "evl/sched: get rid of this_evl_rq_thread()"
evl_kick_thread() skips the mayday for a thread running out-of-band on a
remote CPU, so the thread ignores all signals, even SIGKILL.

For the monitors the series adds a few bare tracepoints to Dovetail. They are
not exposed in tracefs.

The monitors can be built by setting CONFIG_RV_DOVETAIL, which enables RV,
the monitors and the printk reactor. oob_signal is not available on 32-bit
arm yet, as the out-of-band syscall fast path there is written in assembly.

To execute them:

  # cd /sys/kernel/tracing/rv
  # echo printk > monitors/dovetail/reactors
  # echo 1 > monitors/dovetail/enable

Looking forward to your feedback, input and ideas on how to use and improve
this further.

Changes in v3:
 * make dovetail_oob_exit_to_user() inline to keep it on the IRQ exit
   hot path

Changes in v2:
 * call the dovetail_leave_inband tracepoint directly from
   dovetail_leave_inband() and drop its helper

Best,
Tobias

[1] https://docs.kernel.org/trace/rv/runtime-verification.html
[2] https://lore.kernel.org/linux-trace-kernel/20260827072400.45734-1-tobias.schaffner@siemens.com

Tobias Schaffner (7):
  dovetail: factor out the mayday check on return to user mode
  dovetail: trace stage switches
  rv: add dovetail container and offstage monitor
  dovetail: trace out-of-band trap notifications
  rv: add oob_trap monitor
  dovetail: trace signal notifications and out-of-band returns
  rv: add oob_signal monitor

 Documentation/trace/rv/index.rst              |   1 +
 Documentation/trace/rv/monitor_dovetail.rst   | 124 +++++++++++++++
 include/linux/dovetail.h                      |  26 +++-
 include/trace/events/dovetail.h               |  40 +++++
 kernel/Kconfig.dovetail                       |  14 ++
 kernel/dovetail.c                             |  27 +++-
 kernel/irq/pipeline.c                         |   4 +-
 kernel/sched/core.c                           |   3 +
 kernel/trace/rv/Kconfig                       |   5 +
 kernel/trace/rv/Makefile                      |   4 +
 kernel/trace/rv/monitors/dovetail/Kconfig     |  13 ++
 kernel/trace/rv/monitors/dovetail/dovetail.c  |  41 +++++
 kernel/trace/rv/monitors/dovetail/dovetail.h  |   3 +
 kernel/trace/rv/monitors/offstage/Kconfig     |  15 ++
 kernel/trace/rv/monitors/offstage/offstage.c  | 114 ++++++++++++++
 kernel/trace/rv/monitors/offstage/offstage.h  |  61 ++++++++
 .../rv/monitors/offstage/offstage_trace.h     |  15 ++
 kernel/trace/rv/monitors/oob_signal/Kconfig   |  16 ++
 .../trace/rv/monitors/oob_signal/oob_signal.c | 114 ++++++++++++++
 .../trace/rv/monitors/oob_signal/oob_signal.h |  74 +++++++++
 .../rv/monitors/oob_signal/oob_signal_trace.h |  15 ++
 kernel/trace/rv/monitors/oob_trap/Kconfig     |  14 ++
 kernel/trace/rv/monitors/oob_trap/oob_trap.c  | 144 ++++++++++++++++++
 kernel/trace/rv/monitors/oob_trap/oob_trap.h  |  61 ++++++++
 .../rv/monitors/oob_trap/oob_trap_trace.h     |  19 +++
 kernel/trace/rv/rv_trace.h                    |   3 +
 tools/verification/models/offstage.dot        |  14 ++
 tools/verification/models/oob_signal.dot      |  23 +++
 tools/verification/models/oob_trap.dot        |  14 ++
 29 files changed, 1013 insertions(+), 8 deletions(-)
 create mode 100644 Documentation/trace/rv/monitor_dovetail.rst
 create mode 100644 include/trace/events/dovetail.h
 create mode 100644 kernel/trace/rv/monitors/dovetail/Kconfig
 create mode 100644 kernel/trace/rv/monitors/dovetail/dovetail.c
 create mode 100644 kernel/trace/rv/monitors/dovetail/dovetail.h
 create mode 100644 kernel/trace/rv/monitors/offstage/Kconfig
 create mode 100644 kernel/trace/rv/monitors/offstage/offstage.c
 create mode 100644 kernel/trace/rv/monitors/offstage/offstage.h
 create mode 100644 kernel/trace/rv/monitors/offstage/offstage_trace.h
 create mode 100644 kernel/trace/rv/monitors/oob_signal/Kconfig
 create mode 100644 kernel/trace/rv/monitors/oob_signal/oob_signal.c
 create mode 100644 kernel/trace/rv/monitors/oob_signal/oob_signal.h
 create mode 100644 kernel/trace/rv/monitors/oob_signal/oob_signal_trace.h
 create mode 100644 kernel/trace/rv/monitors/oob_trap/Kconfig
 create mode 100644 kernel/trace/rv/monitors/oob_trap/oob_trap.c
 create mode 100644 kernel/trace/rv/monitors/oob_trap/oob_trap.h
 create mode 100644 kernel/trace/rv/monitors/oob_trap/oob_trap_trace.h
 create mode 100644 tools/verification/models/offstage.dot
 create mode 100644 tools/verification/models/oob_signal.dot
 create mode 100644 tools/verification/models/oob_trap.dot


base-commit: a3ad77d7ba3eac8a73f64026272747c01dd84fc6
-- 
2.53.0

