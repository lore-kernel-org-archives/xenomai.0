Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.130.39
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797001261;
	b=AIQUr2uQg533ojrpz2yBR/+2tVHx8KzGZi2CS0MPHpRFiRO0NC/gSdNGXeYvJQuodf0c
	 P45/nwch1XfIaZAGlUTL8I/I0n5pkOSDPah/6oKgJpZY8Xx9vI3OaZ8Y/5qD34Y/CJkWu
	 uvsZBL7LMJExrbi+Wg0zPK+XQo1KLmlz4RXkm6I88AOinUECNmAgjoEO5r/y0G7F3puHM
	 j1LNsmS88jFFBDqksGcVd5PIJdGj9FCtS3wGnuDqKfjzPvqLjjyMghruCwsQV+/aft60l
	 TpY38N0OWMt40rrpgW80hLElNrQSxTfskXgdIVzIrX9EAArFGUYoz7ba/0Qtkg1nggQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797001261;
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
	bh=yPrAZ/v4tSoPFKkSMrEYeDTlbKw0QNijlTk/TecKcO8=;
	b=4dOFGhRdYLOkrSPhQvE4e4TV9EGVJNzZTk5X+Yelyt7u93X3yE5w6Dml/axl5DQ9igfu
	 ZSLLafIWVNYKF2zborzPmurPaFfng+OGMOVlPfXHi7ertLUkwNycR3pc5zcJkEeZvu2Oa
	 /GcvGYBfWMixnqkANSejQFN6XtnmNWtZJagZ6sEmmlDMhS+oQ6Cgw4bgPo4T/uRqRp/Mw
	 O5LiKA1YLggTqCLC6Sdg9m68cNVkPFeKHb1lfGc9AUM28guoUJt0bXwTAqAzv5WE14g8+
	 z+tFoZME8QVgcsb37QkFPM08CBqzSWiOFd1PfKa0SHiaV6KTMDORoRZA24HJxkPzm5A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=siemens.com;
	spf=pass smtp.mailfrom=siemens.com;
	dkim=pass header.d=siemens.com header.i=@siemens.com header.a=rsa-sha256 header.s=selector2 header.b=FB0CXs5a;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.130.39
Received: from MRWPR03CU001.outbound.protection.outlook.com (mail-francesouthazon11011039.outbound.protection.outlook.com [40.107.130.39])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 259C4606A327
	for <xenomai@lists.linux.dev>; Fri, 11 Dec 2026 15:01:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 259C4606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=siemens.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=siemens.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=siemens.com header.i=@siemens.com header.a=rsa-sha256 header.s=selector2 header.b=FB0CXs5a
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=qvYQ1vDbEEZkYRD1Q2FJne2ncwCJH9JsQTKIuF7E9gkVFRXjvWA1y9AI96QKAFJxG6ar277fchSaAh5I8rJXLwlyIUKAepa2jYuBtqMWSIrUxJrq+74RmHrqfk3VNhhpXb05adJdeSGnG1fUlAYHNjVfmo3VpNnTsCWrIevzpWcJ50swRD1wYlnrraCJX5GaEkTyrZpwiqxEjnm8qdXpKAWi3vS3uoj9JNlFCrglQ7a4G3u+FYcr5AxOzsy1SHyVWuRDcM00G3h0TVZLDOpm/cfmZzPpprAF5AXLnlSMM38VgxBa7BdsF9+fe5fax49//5drC/idvDqw9n2uIC9qfA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=yPrAZ/v4tSoPFKkSMrEYeDTlbKw0QNijlTk/TecKcO8=;
 b=PSDzBSBcvfuIw4MKWIhGNAIr5+0+jUhqi1hk6uMH6qu+abc9QUZ+06qhD8iGr0R4fWfwiE+d1P1QO2lrYF/oYsHDAZ8lWHA8I1NSH39DaumIps4tePEqE2tgMJELnFe7km813iraF5czASrU0f6eGteM5eL2BAtQRgYlm8fhFfR6wXbnlW3PWz4TTE4l0CQBSPKr5X0mZ3RioXI9ziwdeZj+ER2IP3A5DqhvVUBK97RXATIZE86JLr47bbgkj+qMsjOeNb2Gq6Ptaa7QLhHEazbrayWR436w7fkINZcAuEsAfy+kVsfGgKl5u0Lltr6Z9ExtN1ka1pZhwd61ygj/dA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=siemens.com; dmarc=pass action=none header.from=siemens.com;
 dkim=pass header.d=siemens.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=siemens.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=yPrAZ/v4tSoPFKkSMrEYeDTlbKw0QNijlTk/TecKcO8=;
 b=FB0CXs5aGSe3NYou+aakbJNIcrjaNVWIsY781aWOh4cjs2J7UXKfydWvEn4zt6tPBUFaBylKXt+u3SZa7v+567ntcgsq+lyW/5kk0+F9UVFIGsLmfKIY+tpAwkpNayUpwSC6YQWsxD3QlsAxnO3MSONrdojoO3F9EDbVUWNVpCz6jIMKSfRH2YN8LlxtE39mmMBBoW79H9hJ4o9eBJqD/qMvYm9yE0Do/cxzJRoP/6kbkLfOpJlkrAJeqL0vxPYaYJtxKNi5oNk2bLIzhmgDLOGNzDguD7qF9LWOs9MHkYDVbi4g9820NFY7v/y5RKgHb8ZlTvBvFbPlhw2asZHt0w==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=siemens.com;
Received: from AM9PR10MB4992.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:20b:3dd::5)
 by CPHPR10MB502253.EURPRD10.PROD.OUTLOOK.COM with HTTP via P2P; Fri, 11 Dec
 2026 15:00:58 +0000
Received: from AM9PR10MB4992.EURPRD10.PROD.OUTLOOK.COM
 ([fe80::5f49:b0e9:d295:22d8]) by AM9PR10MB4992.EURPRD10.PROD.OUTLOOK.COM
 ([fe80::5f49:b0e9:d295:22d8%6]) with mapi id 15.21.0731.000; Fri, 11 Dec 2026
 15:00:58 +0000
From: Tobias Schaffner <tobias.schaffner@siemens.com>
To: xenomai@lists.linux.dev
Cc: Tobias Schaffner <tobias.schaffner@siemens.com>,
	jan.kiszka@siemens.com,
	rpm@xenomai.org
Subject: [RFC PATCH dovetail v3 6/7] dovetail: trace signal notifications and out-of-band returns
Date: Fri, 11 Dec 2026 16:01:05 +0100
Message-ID: <dfc35fba218ff1829fd546cba59687bf12811d94.1796046828.git.tobias.schaffner@siemens.com>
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
X-MS-TrafficTypeDiagnostic: AM9PR10MB4992:EE_|CPHPR10MB502253:EE_
X-MS-PublicTrafficType: Email
client-request-id: 1a336fcd-8e8d-4320-beec-25fc16f9b188
request-id: ddd07df5-4cf1-40b2-95f0-08df57978b29
X-MS-Office365-Filtering-Correlation-Id: ddd07df5-4cf1-40b2-95f0-08df57978b29
X-MS-Exchange-AtpMessageProperties: SA
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|1800799024|10070799003|366016|23010399003|18002099003|22082099003|55112099003|10067099003|261102123227099003|261026121527099003|261028144727099003|261022105027099003|261021123027099003|261021121427099003|261026140227099003|261009223027099003|11063799006|56012099006;
X-Microsoft-Antispam-Message-Info:
	MYf/fHSOXfBQbNW+yWZ6cBdvM9ezNM1jTGFbCl0Pma8DgZxQJ3lFfKGOAJjMz0zvWSWfncuFsreMZxjxmcHvN7pHGtKlpB6iUull5M07BmzHiiBlt7X7DQh0HX6WHy7/lh7H1zBjk4GotIDcjOW7p2REbTnbWdzlyddPFxTHWmk7QbGg3xiwrZQoEj4fOwuh2lXrFjQDz7D31B8ishyMMrauY3Mofk9DE37+Gty+1/HO6ZQ1nmxnOYdJLQHbWDjdGPsIpiCGTYc7/xUgE2DN6rUz9Uw6Efe5DssD+R7pmiJBGatuw+PC8aMSrEcrJsyXyo309X6EV7KiP0zppRDP/EJ4hx5Pv5sZvQZIf6s6KxeaO8kttIqu/N2SONrUYuk5a4EWFJH2xljQkjmeLuNdai1wcNFSBKdIm98RXGRQlNoKHunMtMZttx4fvo9hnVHxKZvmJuKHbQDvicNKhrd5NPFshFioiT9aVt2gfop+b2hIlLhwaa0Ztidat5JKCBvoNlrJ/f7UG5r3pe2sJu82qAfdqMu/5oGyFfrHXExqUpGwwc8Y45jaFdDHG+qX54KYWBFhSJTQ1y2pm9Y0zUQlGCxQKZgARS7v755roo7dKDCSkWMHpIIE7A67o8/tbHp9eLbxiv71dF+jVnDo+0MaihaI+bSD0gSJ5bOp7RN5E7g=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(376014)(1800799024)(10070799003)(366016)(23010399003)(18002099003)(22082099003)(55112099003)(10067099003)(261102123227099003)(261026121527099003)(261028144727099003)(261022105027099003)(261021123027099003)(261021121427099003)(261026140227099003)(261009223027099003)(11063799006)(56012099006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?4CA1R3NSHK2Tvuoz2ugPolarwaMKlSG0uyqveqw1aiBM41u8cOasCwZTzign?=
 =?us-ascii?Q?6WT+Y/bePnioT37xyYytpajh4asydVyjuoUZbWVMeWtlPXJt/inlqmvhw9wE?=
 =?us-ascii?Q?otPJEszrUIJ0HXSDn+w9UZThHBxyHpRUMDvWfRcmmVy+TeaQchZHBl9aWAiC?=
 =?us-ascii?Q?cTDt/h24nSuSr6Wj+0CX71pwp+7OOjZRVltv0yWD2slVubI6jnzPVcSElLzR?=
 =?us-ascii?Q?mSqraPWewZWBiqIeCxT4YxxTCgsATJMDdMSPYq5c/GwGGIc3NBmvuycwbVHe?=
 =?us-ascii?Q?bAvVd/TGAf1/bJ7c+uAmCtRIdY0SzlLFoRAx8XkuLF6B5KP9dOARPCVmTx7W?=
 =?us-ascii?Q?Tm9t/j49NRkKK65kixSa9RpOq/oUA/XWV/hil+x+IV9vgEaNcftwzvi73vTj?=
 =?us-ascii?Q?3xXFxDJR8nwcJCJTLYBX7uFNhHZIYEEyXGjPgniSdJvdewf46I+C5RHKw1wX?=
 =?us-ascii?Q?r65YIYXVaslaSeJQqanbuNdmjWNFkA3gBqWUtRhqudN5+qbVh7L38VDhYQPl?=
 =?us-ascii?Q?Y9pfo4BK9x6cknOtuOwfVNSoM2wRmmAxUSlcAm52uXk+G1A9ivoZgDZ8pHdF?=
 =?us-ascii?Q?PsGBHzBpvVYzrr4Us2VWLEGxZhuPZayX8c8uFGbMeQ5EBLhnF7lSHTPoGSmS?=
 =?us-ascii?Q?mitLJ9SBLyp12+e5cL2I8nu7SA10wLu7YdyH/HmBWFO7t/oY59D4LaWDJT8z?=
 =?us-ascii?Q?DVqoL0xsBfttwtXmupo21ku2RRlVfTPjRg4oNKjZzbBQzzf479RfgPFdcubh?=
 =?us-ascii?Q?2M85dCAufxReSskPFJt6WcYEyTlwU2glkoJvnSwX885XFcFwmN7OhC/ldhY6?=
 =?us-ascii?Q?hwchS/c5MVaHr/llZbXZknVvi5yE9BmUS0dz3RGb1tNCgQo1g+JGI4n4BhzH?=
 =?us-ascii?Q?tGSU85aRx/64p4A6DaUfjHyPG1WVWvteZtFr302wYMRLicto17J9ALVto+JV?=
 =?us-ascii?Q?zS39KvdnLDbpyUouojv9nu+TMJoIbFISC0YX649Dlo702Pc724TY3l5Fm1Um?=
 =?us-ascii?Q?LqvwInQqnCnmhQAyY+k/Etk62pWtUxX26Y7sufjRasfcIOsz4QgXza5LUSam?=
 =?us-ascii?Q?uzkpY/SYYxyt7ARK9UaR0m2NythvPyGL04AGspNblQPSmURoB1rucgbAYtPO?=
 =?us-ascii?Q?Je+3WMwjslrqy42rSJPpq37DmDDrLpTJ4jT6s1TUiqxwFlCwVv/NVvHGfwE1?=
 =?us-ascii?Q?Lhsu7uuPMIBy2JflSaj45fXLKIEJf5FaP0s97aPQT3BaNGVSyW5dkZEtfXfh?=
 =?us-ascii?Q?VZza6ifcvYwLzy20creoSWMZf02rT4cVx56P3nC+gnX1VsU3JoZdmpdprSC9?=
 =?us-ascii?Q?OI0H5PMmwZDev5uKi2k/zFSOhmIBGmurkr8oPP69dgc4hP1Un11nFJmXzaRD?=
 =?us-ascii?Q?7lLJFpUIVHGBbErjd+gntT8Ecj0D9hv75c5GduIoLLd7vzncJTJ1gtci3/C2?=
 =?us-ascii?Q?UoVwYcAmfg7V1huYY6TyeiRdUD3y1UA9Ekidw7Dx6B5co1SRbmuGITQ6qwQB?=
 =?us-ascii?Q?gJWlgzDiXDcX+dkViqwy2WYXdVTPq5gOOPEBp5pPPL2V+Uq0SMTFFgrXZFTV?=
 =?us-ascii?Q?pQO/PJOG8yN7+cfLH3lo+N7rmAj+ZWzDy6Hay/CiDpbPF8IKlzbhmR+lU9Pu?=
 =?us-ascii?Q?N5nFPjuYeyO2YFl6J7cBmSbUgHhDv9b3n34ugsaJE4a6c/EUHNxh9tP4n43F?=
 =?us-ascii?Q?OZj3vqTjMjL/ryhzYBMGnXVflmo+kd39BENApTtHvigDkwj+ZquYrpwinTIG?=
 =?us-ascii?Q?qa3EXIUgMq4aThifpnduMwSdmgzcpU0GqIb9vcHN8Oav7dJCvzjzPiKhbN/5?=
X-MS-Exchange-AntiSpam-MessageData-1: sypJE+PvkwggwMVXljgQGEW0WHGKYBo4ahg=
X-OriginatorOrg: siemens.com
X-MS-Exchange-CrossTenant-Network-Message-Id: ddd07df5-4cf1-40b2-95f0-08df57978b29
X-MS-Exchange-CrossTenant-AuthSource: AM9PR10MB4992.EURPRD10.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 11 Dec 2026 15:00:49.8141
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 38ae3bcd-9579-4fd4-adda-b42e1495d55a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: qVB4yroxW5kCnX2m/FV0//ATfojjSGFKEV26qV8zgGBLHfS9gx6M60ZqiW8I7yJP0gNRDqF5of5p1GO1Vizqry5htR1NyBwfteXIsdDJGMg=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CPHPR10MB502253

Add a tracepoint for the signal notification to the companion core, fired
once the core handled it, and one in dovetail_oob_exit_to_user(), for use
by the oob_signal RV monitor. Both callers are inline in a header, so the
tracepoints are called through out-of-line helpers behind
tracepoint_enabled().

Signed-off-by: Tobias Schaffner <tobias.schaffner@siemens.com>
---
 include/linux/dovetail.h        | 13 ++++++++++++-
 include/trace/events/dovetail.h |  8 ++++++++
 kernel/dovetail.c               | 10 ++++++++++
 3 files changed, 30 insertions(+), 1 deletion(-)

diff --git a/include/linux/dovetail.h b/include/linux/dovetail.h
index a78c2c1662b9..3b1eb4577e10 100644
--- a/include/linux/dovetail.h
+++ b/include/linux/dovetail.h
@@ -85,10 +85,16 @@ void inband_event_notify(enum inband_event_type,
 
 void inband_clock_was_set(void);
 
+DECLARE_TRACEPOINT(dovetail_signal_notify_tp);
+void __trace_dovetail_signal_notify(struct task_struct *p);
+
 static inline void inband_signal_notify(struct task_struct *p)
 {
-	if (test_ti_local_flags(task_thread_info(p), _TLF_DOVETAIL))
+	if (test_ti_local_flags(task_thread_info(p), _TLF_DOVETAIL)) {
 		inband_event_notify(INBAND_TASK_SIGNAL, p);
+		if (tracepoint_enabled(dovetail_signal_notify_tp))
+			__trace_dovetail_signal_notify(p);
+	}
 }
 
 static inline void inband_migration_notify(struct task_struct *p, int cpu)
@@ -204,9 +210,14 @@ struct oob_mm_state *dovetail_mm_state(void)
 
 void dovetail_call_mayday(struct pt_regs *regs);
 
+DECLARE_TRACEPOINT(dovetail_oob_return_tp);
+void __trace_dovetail_oob_return(void);
+
 /* Returning to user mode on the out-of-band stage. */
 static inline void dovetail_oob_exit_to_user(struct pt_regs *regs)
 {
+	if (tracepoint_enabled(dovetail_oob_return_tp))
+		__trace_dovetail_oob_return();
 	if (test_thread_flag(TIF_MAYDAY))
 		dovetail_call_mayday(regs);
 }
diff --git a/include/trace/events/dovetail.h b/include/trace/events/dovetail.h
index 86d6405e84f5..6ac5a7fed420 100644
--- a/include/trace/events/dovetail.h
+++ b/include/trace/events/dovetail.h
@@ -26,6 +26,14 @@ DECLARE_TRACE(dovetail_trap_unwind,
 	TP_PROTO(unsigned int trapnr, struct pt_regs *regs),
 	TP_ARGS(trapnr, regs));
 
+DECLARE_TRACE(dovetail_oob_return,
+	TP_PROTO(struct task_struct *p),
+	TP_ARGS(p));
+
+DECLARE_TRACE(dovetail_signal_notify,
+	TP_PROTO(struct task_struct *p),
+	TP_ARGS(p));
+
 #endif /* _TRACE_DOVETAIL_H */
 
 /* This part must be outside protection */
diff --git a/kernel/dovetail.c b/kernel/dovetail.c
index fb61d84e140e..502d9be8522c 100644
--- a/kernel/dovetail.c
+++ b/kernel/dovetail.c
@@ -20,6 +20,16 @@ void __trace_dovetail_leave_oob(void)
 	trace_dovetail_leave_oob_tp(current);
 }
 
+void __trace_dovetail_signal_notify(struct task_struct *p)
+{
+	trace_dovetail_signal_notify_tp(p);
+}
+
+void __trace_dovetail_oob_return(void)
+{
+	trace_dovetail_oob_return_tp(current);
+}
+
 static bool dovetail_enabled;
 
 void __weak arch_inband_task_init(struct task_struct *p)
-- 
2.53.0

