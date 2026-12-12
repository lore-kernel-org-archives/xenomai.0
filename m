Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.69.47
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797063127;
	b=t87mnzw7mU9lTg12FTHbq9EXnqdocMxFOHkodyCrh26RlvBuaU1MYXCd+JHCIuY0qTep
	 N5ZQoOrL2NBsbEnMW8sUSyz8/4hstzgx3lYdhhI2YabFUxrzQJMbq1JGpgmVSmVWA2Gep
	 s7xTRGM1fHTeWLne0o7Nml2dxclSqUl5VqKBeoGlVocD2oflTi/T+Y6sKZkjoMjmrZrwS
	 Jl45N5vzjbPdXywN9w0WZeoJ1UWUPZoMOeaNmtpSJYYvETPu7a1vD9DjqpFU4yZFjItVw
	 WdBUAeEvoAjiY2vgGg12/MsBz3ebBZCfNd/9f0LGz1lViqRVikBSPsgymD9zN/Cb+bg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797063127;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Message-ID:Date:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-ClientProxiedBy:MIME-Version:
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
	bh=9Q7C6r2AsZpnSSrl8vcXUD0ceKKWMUfWyjBGtKImwPw=;
	b=b2Ndf7W7XD8QpeB+8Oj4SBGLAOHYQFH4RKoOG0fbwRMNKaOlMzpSSkdDQy9djr9IjotR
	 HseTcZwil9qoAkQEVX8TBiawagJqJJPlPQ8ueBTwofuJ+aRpPv3pK0iuW5KOhOMdznVKO
	 Lc8JD2efzpB1B4FZJfQlwH9GHYuivQeBFjeNkERWkBxLZLJgn1SXQ60Q3Ag1IMFhqyAgp
	 vpfdf3C70c8Fw/t8WfQx7y+4rVYDaeYDKBWylXDWokqGAQQ8kWjDRFfy+ZINS7NupRAjN
	 /4fQFzyO3BoPJaWDirwtDegLTuws4w7gJq6olQmmdX7cEw2vFpXGOag06kGTWGJnCQQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=siemens.com;
	spf=pass smtp.mailfrom=siemens.com;
	dkim=pass header.d=siemens.com header.i=@siemens.com header.a=rsa-sha256 header.s=selector2 header.b=NnnwiNsC;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.69.47
Received: from AM0PR83CU005.outbound.protection.outlook.com (mail-westeuropeazon11010047.outbound.protection.outlook.com [52.101.69.47])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4805E606A31A
	for <xenomai@lists.linux.dev>; Sat, 12 Dec 2026 08:12:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4805E606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=siemens.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=siemens.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=siemens.com header.i=@siemens.com header.a=rsa-sha256 header.s=selector2 header.b=NnnwiNsC
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=I1syoBhiH/HhKtxvM5jecQgmXA8dxlXYJ3CxDrzyN696BohEXudV1I5ph2VTcKdjWyEUIuDRFX4dyfwoRXvheIfrUSP6rIlp62eFCYnCHT4fdLsKJlSXIebKuhD5jxTQYiPBCqP4SLoyOg3oJvGPRyNWiBmtIrDjUmIPiWAOfvSAdG937Y491QdkAYQVUYRB6GsNAPR5U42DxlcDnwFa7mdQzs+DvWnHrK7S8lNRpjEIMCm1siRsF1fO93pzmVa+pm12zIAI3t5H6OF3758iK7D8jiWOWpWholNn1BjtMzXCT8yBHlnIWu7o+M2hks895EY73mLnLWueHSPSJVoKkg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=9Q7C6r2AsZpnSSrl8vcXUD0ceKKWMUfWyjBGtKImwPw=;
 b=Wu+q2lXqzTIilxpHYPZBDb+vaiircNYjec1A9BWH5ZA9PkNPgnTWcrfHGVvH3Ox+B9a5rCd/Sk6Du2x41Ry/kuzBu1hrlGeGT8vEBm292lQTaGZSN3rTmMU68U1T6pm/sHYBdp7rtx/51u1XozZfj5deULqTybklWX4k1dKNKEro0J7q8h5SN+uosexe/aLoxb7sFqH/lv+PsfWw87Noe6PmbYLlJ92LvHT3nkJhviBLydYuSZMpOLQNCWrGM6uYlxof5lTjWcC2Yfz4eoNrVRzU3ET1pahd840K2BH7a1LBM/F6i624yhdpYXIrBxSaQXuY2wexNydqt4N+T95cCg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=siemens.com; dmarc=pass action=none header.from=siemens.com;
 dkim=pass header.d=siemens.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=siemens.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=9Q7C6r2AsZpnSSrl8vcXUD0ceKKWMUfWyjBGtKImwPw=;
 b=NnnwiNsCZpvzjavK7rNPSy8uGrFVgD51qD36ybwTrHcP3wqq4Ej3Ygzy1kh7gU0oSqlCsN2t/rbJaFKGqZNci9w6a7dtOmaiL4jSgymc93JKWIFqgQfXPhrgQmSEsBAnLJneaisJ5WmVLB5UEWUgubU78EzyjSr0iYEZmoH99Gba6VxBcIfJodqvcKw9hnMe5NIX0W8ayHOXGTOSr1WL4RyDqG8aHt+PLIdD7AQV2ctDCBF5vafNb0x0IgoCrjKccQzl7AJIBUU1Oo+gJs5yjbzqBRIJLd3FWk6m3QIDPCijHunqv7PLMJ3nshKnIaNdbTB4tWqpCCMuqe/oW99QZQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=siemens.com;
Received: from AM9PR10MB4992.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:20b:3dd::5)
 by GVXPR10MB8583.EURPRD10.PROD.OUTLOOK.COM with HTTP via P2P; Sat, 12 Dec
 2026 08:12:03 +0000
Received: from AM9PR10MB4992.EURPRD10.PROD.OUTLOOK.COM
 ([fe80::5f49:b0e9:d295:22d8]) by AM9PR10MB4992.EURPRD10.PROD.OUTLOOK.COM
 ([fe80::5f49:b0e9:d295:22d8%6]) with mapi id 15.21.0731.000; Sat, 12 Dec 2026
 08:12:02 +0000
Message-ID: <617459db-d943-4a5b-b4a3-9ab454f8d375@siemens.com>
Date: Sat, 12 Dec 2026 09:12:33 +0100
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH xenomai-images 0/7] speed up the CI builds
To: Jan Kiszka <jan.kiszka@siemens.com>, xenomai@lists.linux.dev
Cc: Quirin Gylstorff <quirin.gylstorff@siemens.com>,
 Felix Moessbauer <felix.moessbauer@siemens.com>
References: <20261211123932.568075-1-tobias.schaffner@siemens.com>
 <b023a8d5-d920-4db9-ba96-2a079cbd3808@siemens.com>
 <8cd98bad-33af-439a-858f-986325dc0d3d@siemens.com>
Content-Language: en-US
From: Tobias Schaffner <tobias.schaffner@siemens.com>
In-Reply-To: <8cd98bad-33af-439a-858f-986325dc0d3d@siemens.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: FR4P281CA0319.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:eb::17) To AM9PR10MB4992.EURPRD10.PROD.OUTLOOK.COM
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
X-MS-TrafficTypeDiagnostic: AM9PR10MB4992:EE_|GVXPR10MB8583:EE_
X-MS-PublicTrafficType: Email
client-request-id: ffc38ddd-e8ee-4ce4-b07b-2a33cb5054eb
request-id: 0d46f788-769e-41ff-133f-08df58279a46
X-MS-Office365-Filtering-Correlation-Id: 0d46f788-769e-41ff-133f-08df58279a46
X-MS-Exchange-AtpMessageProperties: SA
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|10070799003|1800799024|366016|23010399003|376014|56012099006|4143699003|11063799006|6133799003|55112099003|18002099003|22082099003|261028144727099003|261022105027099003|260925021911599003|260925022911599003|260925021311599003|261026121527099003|261022115727099003|261022075727099003|261021121427099003|261021123027099003|261102123227099003|261026140227099003|10067099003|261009223027099003|261021135927099003;
X-Microsoft-Antispam-Message-Info:
	VhqboEuwzDd1TH6DvJWImCIZSrOOyowDRoO9a7ICCTviJPVKNx1shLLD402ZlNHEM+XDOnTtE6ESy0KV2QSHkwyhby8RlXMHAJRmg7FBbZK/+/jtN6zof877HbjRqlAplsruYlt+iQmFYyBe7FsEF03jHZjjJLWa239Q0molzTdOWal6tUDeKqNktcN1U65+5B1IotwaIfwglmOPcNA8l0w97OXCjoQCxQfGPEwxpDCjVEJfLBsGS5DndYltt/J1BxyViTYY9733fqmUnpZ2rMzxzLyym9uOpRSZ0VJvePdE0rEfyIrMW0fzU36QEXCWRA+AkwmsImDa91UCRhpKsibJiejQps+7ix1k6rhhxtjMzmPZ4b/S3Inuw+DZfrl7znSCyperMdT8Lfl3rkc6Xg9fmv7xWY7DVzqVxHjYUEMbBK4355FP7g3R0sYWPVth7qUBeRx6uFBkIn0Z9tZgojOISRU9lHNp0W9yJkxduyh3pTBCQnSrHchLWFJC++L2VxxCWsmf/fBag9D/dotvPO8digY5IbAl5rkvHPvaj7mD4n5Aybvi/ZFGJyiZEw5HfJoQv1n3lCK+gP7xWqRIUH/JbggtHzL46aWPdbUqxxeRdHnIFSDqu4xW+j9o7LxQ3UQNooLXOT3rGo5OlW3By5uuv4+pZONc4C/j0DLZOO8=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(10070799003)(1800799024)(366016)(23010399003)(376014)(56012099006)(4143699003)(11063799006)(6133799003)(55112099003)(18002099003)(22082099003)(261028144727099003)(261022105027099003)(260925021911599003)(260925022911599003)(260925021311599003)(261026121527099003)(261022115727099003)(261022075727099003)(261021121427099003)(261021123027099003)(261102123227099003)(261026140227099003)(10067099003)(261009223027099003)(261021135927099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?ZDZGOHJ2U3NVMFdMV282VzVhOTZDeWNkdUNrMTFhUTJHZUdPYTIrYzJBclJ4?=
 =?utf-8?B?ZzAydklXb0o5UTVpanhwTWhRSHJkTWVOL1dORTk2dmZWNnhOQ25uUy95OTFs?=
 =?utf-8?B?K0VmVEh2LzgwNytDSmVGZGtEbFBzMHpwc2wvRDZzYlNvYkMzK29uRjF2TnlB?=
 =?utf-8?B?ZFB3dTBnaDBsWTJ3WnhkUVFVUGxua25YVVNsTHJxazYvc054RUpxajYvQTkz?=
 =?utf-8?B?VFRXZUQzMklpSUpuRnJ3RHdDMzU2MWlTOE5hM3VJY3FabUh3YTF0bTZvQ2cw?=
 =?utf-8?B?YkJGYWo2Q01yd2huNy9MZUZiL3NHcHFTanQwZk91aVdEbkJrd0MrUXMrTU9Z?=
 =?utf-8?B?YnRtV2pLUFlLMGJJU24yY0V4ZzZndGRvYS9qMWgxY2lTMWMyNnJhU0grV3pj?=
 =?utf-8?B?Yk1lN1c5SXlKR01vMjhyaHpWdmlPUDZmN0ZYOTFVV0UzK0lrWUpVU3R2ZFhx?=
 =?utf-8?B?aU1Pdmkva1NnZXFFNmdPY2kvbU52Myt4dmRaNWV1akwvSlZKS3MvYmhFQ2Ur?=
 =?utf-8?B?V3BUcWpZdWwvODlFS2FyellNbm5tUGEzZWVWTC9qYkNkU0ZjRWl6QU1kK0gy?=
 =?utf-8?B?YlhuMXNwaEpiZmJ6c3ZVZFVTT3BaSGVueVFVaE1mZVBkbGFwRklrcU92OEZC?=
 =?utf-8?B?NFZVcWQ5Mk14RkRPVWNWMDhSQUdsVE00aSs3MGVORUZjUFFjd25GWjBIRWt3?=
 =?utf-8?B?Q1Q0NDJCUTR2bUVyTi9udHZsak5RRklUYmFONXVpdVlDTFFaZ3FUSXpWWTB4?=
 =?utf-8?B?c0srZ29Ib29DK3F6dG9QZkJMaHZ3ZlF3OGdSSU9MNkxZQWFmdmtwaE5oU3du?=
 =?utf-8?B?REVwOVE2OTFib0NqNUxCQW9BRmJZdXl0YXNydVNjSktJVFJqTGRQb3YydkQ2?=
 =?utf-8?B?YUUxWVl6YTVBeXlMT0x2ODhTRDF4MDQ5TDJkQzNOQkdwaXdCRlk1dmRSODhM?=
 =?utf-8?B?NE5pNmlZSk9mYnM5bFh4VExxZDM0bVkvWDZCbUl4SEhDRm9FRUgrTUZlV3hl?=
 =?utf-8?B?elJDb3ZjZGFFTG54SmZQNnhaQXk5SjdDdUJJY2xaYmFJdUkzaXdUUjBkd3lF?=
 =?utf-8?B?eTRMNW41c2UyZHQwU2pKWUNMVEllZGZhTFdtUUdDSDllRW1lWGdHM3psd2ho?=
 =?utf-8?B?Smo1c3k2eGZLV1NUaHJma2w2dlN2Zk1xSzdOcjUySXdnTUYwUVhlQUV6eHlM?=
 =?utf-8?B?akQ5YnUvU2R3a0J0dlFQWW1qVi9MU3pMYmdqM1ZsM0ptZllzVHNETGlselFZ?=
 =?utf-8?B?Q0duNWhaUm4xU3QrenBQcnFESWJXZWorbkJUOStSSFZZVzcyZzdQSHdyQjZz?=
 =?utf-8?B?ak1YbkIvVG9uYVo5NUI1SkhzMHlLdlJNUG9IMmdQTGlYNktmSTV6RWhoZmwv?=
 =?utf-8?B?TnVDUnNxdWtFaVowZ2pKR1dxMm5EMzNGV0tHZ2pycHB5dnZHSk9lZHhpaXhx?=
 =?utf-8?B?akUwQWZNWWROWWhQeVRQaXdReU45VitRak9tSzU4Nk4vVVJYNEFCVHdMVnhO?=
 =?utf-8?B?bmZUZXBQK0wwT0hJVVZFaVBWVXNsWWJJa25rcWdmck9VY1N2aXB2UWJ3aVpn?=
 =?utf-8?B?eDFESU5MZWlwbi8vRzZ1aWdYa21naDR2V204KzVEMXc1cWVYRVlZVkd5VTZW?=
 =?utf-8?B?alVTS0c4T3dueFlnc2p0N3FUTVh3a1N0OFZZejVkcVhCemkzc1VtY1BydFpx?=
 =?utf-8?B?enhldVdnYVpZSGRlaEptbGl5Wmd6aFE3UGtaTEo1Y3dmTS9QR0pFZG9aTTIy?=
 =?utf-8?B?ZEVDRUc2R1ZCVk5JSGt6WHYvVEF6Z05NL1ZOZTJsSnJBWTh4RnRXUnhQTDBx?=
 =?utf-8?B?dW5oQWxUb3ZHTFdRaCtISzhtNmExU1lldERKWjd5b2JadmJ5ZUMzbU16cExi?=
 =?utf-8?B?VXJ4YStqUWpKU0ZSNlRla2RiZmMzaERZcmhsbkp0T0hlVFlrQWluSGtmcVdE?=
 =?utf-8?B?QzBYYXk3bTU3blE4ZHdGeXJTa2doUmFHY0xNOFlYM1VycGRxcFZxQlpLeER2?=
 =?utf-8?B?eDNETlliUVNqMVdzSFF2SzZvZGs4aWNVTk5xdjNnSUZEczBuaGJ4QStpckN3?=
 =?utf-8?B?RzdEQ1crbDhSajhKSlRQQ1dHMGdEYnBic1c1bHN2dUtDYVczTlFBckpqdEIy?=
 =?utf-8?B?N1RFQ3lOanlHT2hsWVdQV1ZIN2xKQktHWHB5MWZ6YUJOL1dnbWllOGdVeGpl?=
 =?utf-8?B?djI0K3U0K2VYazVBSFdZMjZKckduTFZhNWVJZ2NXL0FCUk9JQXdSNWZvNm9N?=
 =?utf-8?B?RUhEZERKSXlReks3OGJ1OG9MdGR4UmFDVGJqMjNjNWU0L0hqQ3dSTzlhVXhG?=
 =?utf-8?B?dHR5Q1ZMWFZWWHErUklRQnVFWFdZc0R6YTZyTVFOcFhMMmRURm5oQndJOUMz?=
 =?utf-8?Q?2DtGNvqKBIWLN1HiPYATrFe5CrksW1orc+zLQEzD2AVcF?=
X-MS-Exchange-AntiSpam-MessageData-1: hapBdo7V4fXDdygAW8CkA+KzIBKJ5PZDdU4=
X-OriginatorOrg: siemens.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 0d46f788-769e-41ff-133f-08df58279a46
X-MS-Exchange-CrossTenant-AuthSource: AM9PR10MB4992.EURPRD10.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 12 Dec 2026 08:12:02.7276
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 38ae3bcd-9579-4fd4-adda-b42e1495d55a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: repNI4pJQybOZlgREMXlwLUtsonHixG5TFu2fVoGvrXJ4c2Etu1xSdi8Cxm6T/1+we61meN+Wd+t6IzftJcxPR8GkFZISM0GBh3iDqsumjQ=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: GVXPR10MB8583

On 12/12/26 08:07, Jan Kiszka wrote:
> On 11.12.26 13:58, Jan Kiszka wrote:
>> On 11.12.26 13:39, Tobias Schaffner wrote:
>>> Hi all,
>>>
>>> this series cuts the time of the CI build jobs. On our runners, a
>>> rebuild of an unchanged state took 14 minutes and a cold build 49.
>>> Most of that was spent outside of the build itself:
>>>
>>>   * three full listings of the remote sstate cache per job (~3 min each)
>>>   * one aws process per sstate object (~20-30 s each)
>>>   * gzip -9 of the image (1:30)
>>>   * the kernel compile after every new commit, as ccache was lost with
>>>     each job
>>>
>>> Patches 1 and 2 drop the sstate listings from the build jobs: the
>>> statistics only come with SSTATE_DEBUG, and the cleanup moves into its
>>> own pipeline (ONLY_RUN=sstate-clean), which should be scheduled nightly.
>>>
>>> Patch 3 compresses the test images with multi-threaded zstd. LAVA
>>> supports it, and lava-dispatcher depends on zstd. In a local test,
>>> gzip -9 took 524 s on a 5.8 GB tar, zstd -T0 7 s, with a 6% smaller
>>> result.
>>>
>>> Patch 4 skips fsync in dpkg and the man pages in the CI images to speed
>>> up the rootfs preperations in the ci build.
>>>
>>> Patch 5 reads the sstate cache through the existing CloudFront
>>> distribution instead of aws, so builds without AWS credentials can use
>>> it as well. Uploads still go to s3://.
>>>
>>> Patches 6 and 7 keep the ccache of each build job in the S3 cache, next
>>> to the downloads. Doing this per arch does not really pay off so I decided
>>> do it per job which brings great improvements even with the limit to 2 GB
>>> Still this comes at the price of 2GB of ccache per Job which results in a
>>> maximum of ~170 GiB of space used on aws as well as generated traffic in
>>> this order of magnitude of download/upload for a full pipeline.
>>> Feel free to drop this if this will get to expensive.
>>>
>>> Note that patch 4 changes the sstate hash of all rootfs, so the first
>>> pipeline after it rebuilds everything once.
>>>
>>> Tested with internal runners.
>>>
>>> Best,
>>> Tobias
>>>
>>> Tobias Schaffner (7):
>>>    ci: print the sstate statistics only with SSTATE_DEBUG
>>>    ci: clean the remote sstate cache in a separate pipeline
>>>    ci: compress the test images with zstd instead of gzip
>>>    ci: speed up the rootfs installation of the CI images
>>>    ci: read the sstate cache over https
>>>    scripts: s3-cache: take the cache name and directory as arguments
>>>    ci: keep the ccache of each build job in the S3 cache
>>>
>>>   .gitlab-ci.yml                              |  8 +++++
>>>   ci/lib/gitlab-ci-base.yml                   | 17 +++++-----
>>>   ci/sstate_clean.yml                         | 25 +++++++++++++++
>>>   kas/opt/ci.yaml                             |  8 ++++-
>>>   scripts/deploy_to_aws.sh                    |  6 ++--
>>>   scripts/run-lava-tests.sh                   |  2 +-
>>>   scripts/s3-cache.sh                         | 35 +++++++++++----------
>>>   tests/README.md                             |  3 ++
>>>   tests/jobs/xenomai-beagle-bone-black.yml    |  4 +--
>>>   tests/jobs/xenomai-hikey.yml                |  4 +--
>>>   tests/jobs/xenomai-qemu-amd64.yml           |  4 +--
>>>   tests/jobs/xenomai-qemu-arm64.yml           |  4 +--
>>>   tests/jobs/xenomai-qemu-armhf.yml           |  4 +--
>>>   tests/jobs/xenomai-qemu-riscv64.yml         |  4 +--
>>>   tests/jobs/xenomai-rpi4.yml                 |  4 +--
>>>   tests/jobs/xenomai-starfive-visionfive2.yml |  4 +--
>>>   tests/jobs/xenomai-x86-64-efi.yml           |  4 +--
>>>   17 files changed, 94 insertions(+), 46 deletions(-)
>>>   create mode 100644 ci/sstate_clean.yml
>>>
>>
>> Nice! Let me give this a try soon - I have workload...
>>
> 
> Applied the following:
>   - 1
>   - 2 with further cleanup
>   - 3
>   - 5
>   - 6 with fix
> 
> I factored out the man-page removal from patch 4. Its rest needs to go
> via Isar. Patch 7 has been rewritten.

Thanks for polishing this.

> I still have the feeling that our cluster runs with breaks-on most of
> the time. Startup of instances is often taking minutes. And then the
> nodes are overloaded, either compute or I/O-wise. An uncached build
> should take 20 min. at most, not 40 or more.

That's a limitation of the AWS cluster and out of our control right now
right?

> In order to test ccache, I ran sstate-clean with MAX_AGE=0, dropping all
> artifacts [1]. The result were failing builds, e.g. [2], because the
> sstate database is apparently still pointing to some of the dropped
> bits. Looks like an Isar issue as well.

I will have a look at that next week.

Best,
Tobias

> Thanks,
> Jan
> 
> [1] https://gitlab.com/Xenomai/xenomai-images/-/jobs/18907733447
> [2] https://gitlab.com/Xenomai/xenomai-images/-/jobs/18898211079
> 

