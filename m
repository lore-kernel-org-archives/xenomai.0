Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.130.22
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796392897;
	b=BDKp0vluRTgy7kBm0NiLJt18sysnZnKojaPAR8MVIMV/YcMvhxZLnqazCCE6ch9yEHyk
	 x8Jt2mOkHyWg0f90oGKka6+iSOEP88jwW8WUQcNHZmXHuyMewjKIxlzACTMPMeKYNRjq6
	 NAoonQawGWaN0pYm6TK47MAmsThFOO7kiJv12X+8DLESz1MvwPcr+WRCe1SOvI/pvuete
	 FI3BmtTE8XFa8UI7oLzUSUTz/ZY9C6td6kc300oxCw2gBIIchsjxKP/FzoeTvbY3jGnbO
	 41ODUpGiaJjeTPQp7Xqbinac1zncY7FAmHDOWtGe71yyREEC+93tsiyCCxdvySC0iqQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796392897;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Message-ID:Date:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-ClientProxiedBy:MIME-Version:
	 X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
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
	bh=/XPCQuWIaDRq2c52sOzcTUygynKoTJljFIJyFx6TPQE=;
	b=5Flvu2/Gj0CkKz+E3pLvodZBh66aBfky8USJWE0DjzePvQ6rDw4gtFcJ4c9IceTRO+kR
	 3kqbhpSjphHw4rDnp/r4q93lOQjtDYwBpRyYtNYoqCXwbihJwFJagZSsoLCVXUwByEHHU
	 EgO9N8vvLSBJ1Ww9WMis40wrmA8rpECFtL8ckvDRoxKe6eFrdk0CzLrJQ8D4eoQaEo6Y/
	 E6o6b7Ol8OgMi1tQaCtcGWhCIwUQBFFyFJlL6D9cMWV4bRiu7vgFTUzmKgwbp3e/u787Z
	 mU9Z9xrcK2vddw9OL6jsxo/kObyvN2ncbSWPsLrdEp1qVZcPNVKwqIadbTgmZmUG/JQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=siemens.com;
	spf=pass smtp.mailfrom=siemens.com;
	dkim=pass header.d=siemens.com header.i=@siemens.com header.a=rsa-sha256 header.s=selector2 header.b=UwY09bPT;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.130.22
Received: from MRWPR03CU001.outbound.protection.outlook.com (mail-francesouthazon11011022.outbound.protection.outlook.com [40.107.130.22])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 66B03606A333
	for <xenomai@lists.linux.dev>; Fri,  4 Dec 2026 14:01:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 66B03606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=siemens.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=siemens.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=siemens.com header.i=@siemens.com header.a=rsa-sha256 header.s=selector2 header.b=UwY09bPT
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=FJKEeCLwRinZT1C0njSbi5yL8pDYcTgSsDJXwj10f4mZVWDtiAYyGsZAITD6+zoVBzhhLRuGW9AExGYp/AcgwhcrE/XaJxYIObc2uFooWSFxtN/S5fnJmHhuHtB2lIao5zzCjB6G5oUhN88cx/RHqfrS/6XM6f7zAvDBEoFPj+9R9QkO+LV7M4P0x6NBNn+UW9phFXp/bA07GMRI729Y/WE7Hj3XzUpA8g+a3JoLHxnh2uka7uKic0tZXwwIPncJGKQpoZCfLJxrmumL1/4p1yWg7ARrelrVSImBnhY+VCUdXRcs92aH/UKhktdy5K6hPZZpLZajJS3rICdySeZt5Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=/XPCQuWIaDRq2c52sOzcTUygynKoTJljFIJyFx6TPQE=;
 b=v0ORHnT+zQoe7XRHUQz8/55vaK5Cxp29FhRSudcDxx4wZgQrSoueclNT6TUl3/PPzX7izZWuhjAgyGN5rTf1oJHwc8Ibx+T/hk1YZmo5NqDBN4vKdQBqhWwaCa/PB8zjkGg9H5Y+3Y2zES5q/47eTvKe47vt5QmRSa9UA2GSpSZKM3h5Muh335NPncMbHdc+tD4JAcy3pjgr9gMkdZiUmt7LKH9flMfzydZLNswI6U63U5VS39ohLA3XVtiq0/OCrzFA4GTKCEX0QBdjIk6UkbAhbE3k43AgfshZ6GDZKy38NBIqCQEpbJznarMual21Z6fA3gFFPZHDkxDYqdYx0Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=siemens.com; dmarc=pass action=none header.from=siemens.com;
 dkim=pass header.d=siemens.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=siemens.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=/XPCQuWIaDRq2c52sOzcTUygynKoTJljFIJyFx6TPQE=;
 b=UwY09bPTiDonJB0LTulb9qLfA5/4253s55IJ7coBX/aiQsWX/s4VoCT7cBrvoskyKPSA5gcKOoP61bzYhsp923pmd84x0DXhJRMxFcezTqaiiNSuT/BYocnIVXTt8oKoTdRKjdS3LYskMZc7PYhzNj3f2DzcORfBUqdNcb6IykWWoVdNZIyXbkWH95R0BmcB3I46xmXwWAx8kE7TKSpEUanCo5MJ0O1d/akiW+jO+/jZ8bHhloNA7wWSeHPR28AL7O0i5r1YinDtAeP6eazo50r9tD26mowqOSpj+OZQZF6nX3qPDQw8nQTpu/edWSTEnEzH4pEpgpSCUUGq+MF0OQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=siemens.com;
Received: from AM9PR10MB4992.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:20b:3dd::5)
 by DB8PR10MB3324.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:10:115::16) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Fri, 4 Dec
 2026 14:01:33 +0000
Received: from AM9PR10MB4992.EURPRD10.PROD.OUTLOOK.COM
 ([fe80::5f49:b0e9:d295:22d8]) by AM9PR10MB4992.EURPRD10.PROD.OUTLOOK.COM
 ([fe80::5f49:b0e9:d295:22d8%6]) with mapi id 15.21.0709.005; Fri, 4 Dec 2026
 14:01:33 +0000
Message-ID: <537ada7b-622c-4a31-99fc-d9c8da0924f9@siemens.com>
Date: Fri, 4 Dec 2026 15:02:01 +0100
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH libevl] lib/ring_ptr: riscv: do not swap entry half of a
 cell alone
To: Florian Bezdeka <florian.bezdeka@siemens.com>, xenomai@lists.linux.dev
Cc: rpm@xenomai.org, jan.kiszka@siemens.com
References: <20261128210852.1175429-1-tobias.schaffner@siemens.com>
 <86836b8ccc06aaa8784ac7e481225e7a14dc7a8d.camel@siemens.com>
Content-Language: en-US
From: Tobias Schaffner <tobias.schaffner@siemens.com>
In-Reply-To: <86836b8ccc06aaa8784ac7e481225e7a14dc7a8d.camel@siemens.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: FR0P281CA0158.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:b3::16) To AM9PR10MB4992.EURPRD10.PROD.OUTLOOK.COM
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
X-MS-TrafficTypeDiagnostic: AM9PR10MB4992:EE_|DB8PR10MB3324:EE_
X-MS-Office365-Filtering-Correlation-Id: 699fd358-c34f-4a16-50b1-08df520f1a3d
X-MS-Exchange-AtpMessageProperties: SA
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|10070799003|1800799024|23010399003|366016|4143699003|6133799003|18002099003|22082099003|55112099003|261021121427099003|11063799006|10067099003|261026140227099003|56012099006|261009223027099003|261102124527099003|261022105027099003|261021123027099003|261022075727099003|261026121527099003|261102123227099003|261028144727099003;
X-Microsoft-Antispam-Message-Info:
	VWsR2zOjFqBthGm8N7z0jq20q9o4BwTxqzU4k8pNEip+AccJpkfTYUKSvNcAs63kMtUcIC27K4Muu03ShkXRz8FnW/iBJojqS1QtQeJWA6NeUNeuzVhthuo2tDufEVRj71j+sXaJ/ZmSFCUHSoQmfGA+qzb/7QxL+lSW94VojeTBpW4xmx2XJj75fMlJEE6vmCdxTvBcsjY3Ulrtw9HABIHoROiPnUPnT8AkJggmK64ezKJvNEJympXO4NXyekYXkdSvhYv/JkI9y4j9fH7kJZD+kAnIF1quAD5itLEyL1tFahQkvNKaNcZWD4H0SnNUtF5tm6FqCnY30gEMrwkw8uvv8zUlcaFdXK3xdR+h31eIkPYETdon5o9BWdy0q+3NcJaq5z7031COaWMhIRuiJka+Y/rRWVZqRIMqaXEr1kbuHfhRjmDvxDmHPsxKrN/92YcUtHmsM/3OvNw968ws+tCH7zdqYqwdVwH+anqontwYipgXoVZoBej9SeOROsJKwYAZ4tgBQ6+H5/ocuMqvlHbsTA3wN9oKDfTzZOoRh5D8UiWIZWGhLgBWKA2wSwhPdj96BtbqcGp8rDHBbMBAEQQxh+dWWY8LdwDSfzh4LeDJeAwNPutVHvfAFzYLzSMhh0xsnKI2FaXGvdPJQUohp84qDzu2GGmbTIRcNcCM+Gs=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:AM9PR10MB4992.EURPRD10.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(376014)(10070799003)(1800799024)(23010399003)(366016)(4143699003)(6133799003)(18002099003)(22082099003)(55112099003)(261021121427099003)(11063799006)(10067099003)(261026140227099003)(56012099006)(261009223027099003)(261102124527099003)(261022105027099003)(261021123027099003)(261022075727099003)(261026121527099003)(261102123227099003)(261028144727099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?ZGREQ2x6d09hem5mMUhpM0FZbk52amhjb0F6QWoyR1N2Rk5XZTZ6QWpTNnVN?=
 =?utf-8?B?OHI1S1RuQ0xaQWFhU0hZSjZ1d3UveU5qNUIyby9FNzlpZ0F6cWpZQm0zWFAr?=
 =?utf-8?B?UXJrOFVVUG5VODBVYWFCaWVrQ0tkdEhvSnlpNGl3NTkrWDBYMmZKV1pYeGVs?=
 =?utf-8?B?RTJRR1dXVnUyc1FBOFZEZFNZZGFGbFVuejErTTZNTXV4VWg1SVZmTDZVdjVp?=
 =?utf-8?B?OTFMZWpMQTJvTG5LYlFUY3pGeGZQd3hHYmxkMlRLUVgyUVVaNGtoWkRvV0hC?=
 =?utf-8?B?K1g2a1BMV05rb3hFdURPUU1tV3huZU5xUk9nd0tWaTRxa21WcHBDaXRPZnV4?=
 =?utf-8?B?VEZPNUlWd3hybjVWTXRSelNjbm0wUnlYY3pFcVNockdxRElIRGxWbStXMlBq?=
 =?utf-8?B?MVhyMXFlQVhzalovdUlFOHE1cmJxZnRTbzc0SHRJL1pmaUppUWU1UU4yUWJ1?=
 =?utf-8?B?UkE1emdETHdGd0pFaGp1UmQyS0xCdkJ4SlRSdXRlOVNnbW9BcWlhZlNMSlVL?=
 =?utf-8?B?M2hVVzZRR25QRjJQaGNzdkR0ekRQODRncFJMSDExelBuYUpVSHB2V1lGWWVN?=
 =?utf-8?B?dUtTTkovTjhzdXA3aGd6NEp4aHZUaEZlRjh5MXNxT2lEYTk2NXdTS1hUTzlW?=
 =?utf-8?B?eHRXZlZOOEdDZFd0WFZBbkE5SE9rTVAvK3NudTR4MmpKSmoyTlR1Q0MrNVRF?=
 =?utf-8?B?d2JFV3JpQi9GQnlhQ0J2SmhjNXlXc01mQ1dEbmtKQVlHM1p4ZytsR0oyYSs1?=
 =?utf-8?B?MWtyNWhrNEV3c2F1ajErWmFPOEIxekFrY3V3cE5jUlc0WjZKZ0pYRExlRXRv?=
 =?utf-8?B?Z25DekloZVJ2cVZKcENqZ2V6Rnl6ZUhXcmJTOW5XSmh5L0VVSWw0a0tHRFNl?=
 =?utf-8?B?Q2VFdmlueUZhMFEvRVhnSXhHcXQ3ekhqZ09zeHBuWVZGeFpxL2tXSTFwWExk?=
 =?utf-8?B?cDcybDI5KzM1N1d6cnNxTGNPb0tybkxuTXFBWDVRTjlLVnhPeDdiRzd6NldX?=
 =?utf-8?B?Nm1LWC9RY1NmQmFnOUdQSisyQjRUakJMeVlBRjFuOUcyMTNxeldXMDhvTzlX?=
 =?utf-8?B?L0lST2VWaWN3ODZ3eXBiQ1o5bE9oV3dzQXVvREJOd01uUlUwSjdZTFVKY2FI?=
 =?utf-8?B?WEh6VEtIYUQ0YzBFKy9LR2U5dkk2ajFTNUk3RlBMV3BhSzdDMS9ycUJIS1Ru?=
 =?utf-8?B?amJvUjU5QURqaEt5Wm1reHpMQkduSFRLVmJyS2VKTE5HSk5tSEMzQUp2MnhB?=
 =?utf-8?B?OTA4T0R4Q3pJZlg2WXJMVUFoMFVCUi9OOW1mTVFlZm1lbjh4MWxYYXR6Z3Nr?=
 =?utf-8?B?WXd2Si9qRWM5YUd5bGczeGEvZkJYWlBFTTE4N3E1Y1NwTDdPQjl0bS9pMGFW?=
 =?utf-8?B?SnVXdzhXWlhnWFROTGtJTWlzQUZZMklHNVBnQlFGajRESXI5UUZUU3gvbjUw?=
 =?utf-8?B?ekdMTTIxV0xrS3ZKUFBvRElxUEtqV0gzdTJWSDZFUGpGMTM0MGQ4cFU5UHB5?=
 =?utf-8?B?akxZTS9zVE9hQmJrZVQrMWFLZHlsTXVxbzlGeFlUWEVZZ2tJQk9ZRERiVHhz?=
 =?utf-8?B?Uk02OEVxcFhQbm4yUFNFYm5BNTQ1UVpQdEtQMkRjVkZaeHliSk5TVGJ4RXVu?=
 =?utf-8?B?V00xVGE0ZEJHZVpXQWdtVUdwcTYwRWFBcjRzcXZ2dHo4YTJqcTh3S3hnLzIz?=
 =?utf-8?B?VkVLd0c5TFczTXZTRFQ4UUpJdzBVL1VWc2Q1SVhrVXJNMzRPSUtWWlJUNjJs?=
 =?utf-8?B?Q1FmcjdpU3VHb1pSdGVwQWlhQ1FhTjRkN3g2UHBVdXZPL214NCtpSWVnRito?=
 =?utf-8?B?MTVVM2ZGbEpSR1RWY0lmVHBNc2YyMjFySWNvYldmL0E5R1ZPcjdhNFhnZVA5?=
 =?utf-8?B?eVJvSGdVVlRTc2ZDa1Q1Q1hBOUtiaEJWMFdObVcxdkVWVXQ5UllNQW9EU09x?=
 =?utf-8?B?U3ZRRWtuZkwvSDFmTnhuWWxNeXhpbXhwUTNLRExZZkRhQlF5ams3c2JSTklN?=
 =?utf-8?B?SEFtbEJZaWsydVN4cUgwSCs4bnNjbHFsMmNEc0taVTNQUUF6aWo1WnhnNzls?=
 =?utf-8?B?dW03UDBpMEVyZlN0bXlNdC9haGs1RjVLTGozcXRVWCt5SGY5b1BKVFVibjZK?=
 =?utf-8?B?MzQvdTR0RytNTzlObjFlcUlKUk1paUJCVWRidWI2aUlCYWRWcXNnNk9SeGlh?=
 =?utf-8?B?ZE1tcUpGOEkvSk9odGtmUlFFQTB6NTJ1c0IxVTVMMUJMUnZSd1pZc25xdmZk?=
 =?utf-8?B?K2FxLzZnSFRteUhqaUthNTdYdVdvRGt0cDVteFZSWE9zOFJaY0Z2cHNpTnJz?=
 =?utf-8?B?ZHoyYitDalkwcEZrVVA2MlpoTHNHTXNxeW9NR0EvVElueWRTbXVNY1V2R01n?=
 =?utf-8?Q?YJwzhX/umO3fDMHQjohdaHYHGzRjmDw/wWqRL4fRcIOOU?=
X-MS-Exchange-AntiSpam-MessageData-1: zhKEe0s7txGI3o7kCmGnpuT08hRu/4cF2tY=
X-OriginatorOrg: siemens.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 699fd358-c34f-4a16-50b1-08df520f1a3d
X-MS-Exchange-CrossTenant-AuthSource: AM9PR10MB4992.EURPRD10.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 04 Dec 2026 14:01:33.0853
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 38ae3bcd-9579-4fd4-adda-b42e1495d55a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: wuyXIziWj4QfR/YbRwwKPuC+LhHlUr2+dyZb0O9hDRhJucRVAfDF7nwtniTf38FRxVWyL0+1HwtapGp0JT+iyhZg+qRpZPkkwX3sqT4XGro=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DB8PR10MB3324

On 11/30/26 16:29, Florian Bezdeka wrote:
> On Sat, 2026-11-28 at 22:08 +0100, Tobias Schaffner wrote:
>> Each ring cell is a 16-byte pair of entry and pointer. Enqueue updates
>> the whole pair with a 16-byte copy and swap operation. Dequeue only the
>> swaps entry half. The SiFive U74 does not have the zacas extension and
>> therefore has no 16-byte copy and swap operation. As a result libatomic
>> emulates it under a lock.
>>
>> Still the 8-byte deque is running native on the U74 as 8byte copy and
>> swap operations are supported and therefore do not need a lock. The
>> libatomic 16byte operations lock but that lock is not used on the
>> dequeue side.
>>
>> Thats why the dequeue can slip between the two libatomic operations on
>> enque. Items get lost and ring-stress livelocks.
>>
>> Update the entry with a 16-byte copy and swap of the whole pair instead,
>> also for the dequeue so all writers of a cell take the same lock.
>>
>> x86 and arm64 have a native 16-byte CAS and their generated code is
>> unchanged.
>>
>> Signed-off-by: Tobias Schaffner <tobias.schaffner@siemens.com>
>> ---
>>   evl/include/evl/ring_ptr.h | 26 +++++++++++++++++++++++---
>>   1 file changed, 23 insertions(+), 3 deletions(-)
>>
>> diff --git a/evl/include/evl/ring_ptr.h b/evl/include/evl/ring_ptr.h
>> index d938b8f..76262b0 100644
>> --- a/evl/include/evl/ring_ptr.h
>> +++ b/evl/include/evl/ring_ptr.h
>> @@ -108,6 +108,27 @@ static inline lfatomic_big_t __evl_ringptr_load(_Atomic(lfatomic_big_t) *cell)
>>   	return pair;
>>   }
>>   
>> +static __always_inline
>> +bool __evl_ringptr_cmpxchg_entry(_Atomic(lfatomic_big_t) *cell,
>> +				lfatomic_t *entry, lfatomic_t entry_new)
>> +{
>> +#ifdef __riscv
> 
> This is true for all riscv systems, not only for those without zacas
> extension.
> 
> This likely needs a build configuration setting - assumption: compiler
> does not know about available extensions.

This is a good thought and we could just check if __riscv_zacas is
is undefined here.

But even with zacas neither gcc nor clang inline the 16-byte CAS, both
always call libatomic which takes the lock. Maybe because there is no
real hardware with zacas implemented available yet.

So at least at the moment this hits all riscv systems.

Best,
Tobias

>> +	lfatomic_t ptr = __evl_ringptr_pointer(__evl_ringptr_load(cell));
>> +	lfatomic_big_t pair = __evl_ringptr_pair(*entry, ptr);
>> +
>> +	if (atomic_try_cmpxchg_weak(cell, &pair,
>> +				__evl_ringptr_pair(entry_new, ptr)))
>> +		return true;
>> +
>> +	*entry = __evl_ringptr_entry(pair);
>> +
>> +	return false;
>> +#else
>> +	return atomic_try_cmpxchg_weak(__evl_ringptr_array_entry(cell),
>> +				entry, entry_new);
>> +#endif
>> +}
>> +
>>   static inline size_t __evl_ringptr_map(lfatomic_t idx, size_t order, size_t n)
>>   {
>>   	return __evl_ring_map(idx, order, n, EVL_RINGPTR_MINORDER);
>> @@ -206,9 +227,8 @@ bool __evl_ringptr_dequeue(struct __evl_ringptr *ring, size_t order,
>>   				entry_new = hcycle | (entry & 0x2);
>>   			}
>>   		} while (__evl_ring_cmp(ecycle, <, hcycle) &&
>> -			!atomic_try_cmpxchg_weak(
>> -				__evl_ringptr_array_entry(&ring->array[hidx]),
>> -				&entry, entry_new));
>> +			!__evl_ringptr_cmpxchg_entry(&ring->array[hidx],
>> +						&entry, entry_new));
>>   
>>   		tail = atomic_read(&ring->base.tail);
>>   		if (__evl_ring_cmp(tail, <=, head + 1)) {
>> -- 
>> 2.53.0

