Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.53.1
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797611012;
	b=v3hepJhek1FVWtGFLdlFcxc+03Wow/sNy0l/kWWWmThhvNF6X8WuPYjgVg7Ob6C4MDw2
	 lNSoP4chSXbsUUG+mh7B6q2z+VKImvQgpQT8dIYExrD/vfrh8D5gq1u3Umv/BNrANZudO
	 C8guVXuH9VyBl/3NjEY85st5Uhy0PPEdKqca8jXO+h9Q9/ml7v6GzVJwyYFWo/h1xVDXB
	 hjQPpaWUwJO8zZIzj8hFSZ06f7An/4/XVL6K4o2A/qI3DDZpe9dC7G8RMW3q2w4UFG63m
	 i/OhYnHRLfGu4Y0QUsNtPfI0vaYHkztEdEVHVQpy20lCCLaynoo2pdxK/i1Et3oxOeQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797611012;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Message-ID:Date:
	 User-Agent:Subject:From:To:Cc:References:Content-Language:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-ClientProxiedBy:MIME-Version:
	 X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
	 X-MS-Office365-Filtering-Correlation-Id:X-MS-Exchange-SenderADCheck:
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
	bh=75ExjyfBvTnpMofG4Zk2y2xDwv8mXe9PWjjjzzkRGUU=;
	b=2ghsaUcCgUj/SSRIkODx4lTgq2hXd17Xd2uuv9GFi3jaKFVO9viYFz67cP3mz4ko5cmP
	 1EFMdaEI8PH2JpkNxaDGi6rGAyY1wstymHDwKJLnL2KUCbAd1cDGcvDCGpIq//b2fKyll
	 UpCxVfx4i2hVDwAjn+8BbfXi7ekz6umV2VauogpCUOpUDbL9ZNe7WWEiqSw6BEVsSClCf
	 prttCieFfnP9Zru+6dZXUrj59kUFzNoT9pQErz93Za+NNmn03TZyUQW/Xy1vejGaS3Hl4
	 nXA2TLTqCgPrgvz3BpU2etrquWs1XC2ZbYuQHE/q8+KzPQhD52soxt0MYOuJ2M5K+PA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=zg8nbU8G;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.53.1
Received: from BL0PR03CU003.outbound.protection.outlook.com (mail-eastusazon11012001.outbound.protection.outlook.com [52.101.53.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 72F66606A6B7;
	Fri, 18 Dec 2026 16:23:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 72F66606A6B7
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=zg8nbU8G
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=U/ScFKjTNoU/DwICd/5T+ZOFoWrREMeyAWXU1PtxZftToiJhA2Rgv3wAAHAVs4FXkNHZ7+65qmfzKssjsJ1ZlsR0Xk6HYCd8AHTAF2d0t60dtP9I4OUURIScnG95NX4LXb8B+qATqs50BONk1F4QpvVSWVHiKkGCYpCeeK+KshyiimWANl+t2Xb2CktxgSAi5Eef6vftXcGZn0fhq8BMExsCtOOLA+jz1L2tYiQPHHY3roYfZk9Yjszqnz+wuhS6yQ81/kKH+H/pAIz1OHaJHehqRBJsbiAsOsDFAlqxswzgxoq6luz55YgNTSORAxtiDD/3I66qN8Zt53Mn5u2PmA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=75ExjyfBvTnpMofG4Zk2y2xDwv8mXe9PWjjjzzkRGUU=;
 b=t0usvtOX5s70kj6bk1053E+ENgOUpV3V0RE/1MjYaAW1Z63g9INhxQ8rjzwN4ZwQrA9PhkbyrFB3YlQGsihzNt+TEuhu1eUqowjcMXHYYBiDRq2rNnpMUeacQKH9qYUilXQCTxGNu6YGjyGQBRD/FqpZZ9Qf7mc2tb4uwFWne9GJDOSMbF5VDgZt8Bsy6wnJCWH9e0/+VjeB9EQi3JDSKLX5c70r3qw8vc6C2q2OZWUlFlyhqIrAXz0WgI6gPRk//GN4dkiGwZTmP8ZvtQE7o/GpDjbJRG1oQfhBE8mIFlpdxnJ92FJnYDZ34SDm6Fnguia6TnQIkhWAGFVCW42Oog==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=75ExjyfBvTnpMofG4Zk2y2xDwv8mXe9PWjjjzzkRGUU=;
 b=zg8nbU8GtphLu5SINCXTJbOX3LJHKaupMnKJKh5LKW89z/8wziOlIMwumZKu425C1x2NKZzxBiy7JDnZ79YvZGjLc012NhjgiSW/03bJxI6/S23dl82/sFLec6MzLb25VOTrV4e/z+9fFJV4a8uaaTEJ3SJ7TQrjWFbN/YRDLWA=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from IA0PR12MB8695.namprd12.prod.outlook.com (2603:10b6:208:485::8)
 by CH2PR12MB4120.namprd12.prod.outlook.com (2603:10b6:610:7b::13) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.15; Fri, 18 Dec
 2026 16:23:15 +0000
Received: from IA0PR12MB8695.namprd12.prod.outlook.com
 ([fe80::5ac3:10c4:b749:65e4]) by IA0PR12MB8695.namprd12.prod.outlook.com
 ([fe80::5ac3:10c4:b749:65e4%6]) with mapi id 15.21.0731.005; Fri, 18 Dec 2026
 16:23:15 +0000
Message-ID: <7cf9d258-ca38-45ed-92c8-4a2854adc4fe@amd.com>
Date: Fri, 18 Dec 2026 08:23:11 -0800
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v4 4/4] remoteproc: amd_mbv_bram: Add RPMsg support
From: Ben Levinsky <blevinsk@amd.com>
To: Mathieu Poirier <mathieu.poirier@linaro.org>,
 Ben Levinsky <ben.levinsky@amd.com>
Cc: Bjorn Andersson <andersson@kernel.org>,
 Jassi Brar <jassisinghbrar@gmail.com>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
 <conor+dt@kernel.org>, michal.simek@amd.com, tanmay.shah@amd.com,
 linux-remoteproc@vger.kernel.org, devicetree@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
References: <20261203175731.661503-1-ben.levinsky@amd.com>
 <20261203175731.661503-5-ben.levinsky@amd.com> <ayK_iFlVOtlyLf4P@p14s>
 <284a6f95-c407-4cd8-a3f7-d9273d3fa8c7@amd.com>
Content-Language: en-US
In-Reply-To: <284a6f95-c407-4cd8-a3f7-d9273d3fa8c7@amd.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: SJ0PR05CA0204.namprd05.prod.outlook.com
 (2603:10b6:a03:330::29) To IA0PR12MB8695.namprd12.prod.outlook.com
 (2603:10b6:208:485::8)
X-Mailing-List: linux-remoteproc@vger.kernel.org
List-Id: <linux-remoteproc.vger.kernel.org>
List-Post: <mailto:linux-remoteproc@vger.kernel.org>
List-Help: <mailto:linux-remoteproc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-remoteproc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-remoteproc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-remoteproc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: IA0PR12MB8695:EE_|CH2PR12MB4120:EE_
X-MS-Office365-Filtering-Correlation-Id: 3a3ab9d0-e0b4-423c-86cf-08df5d2337eb
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|7416014|23010399003|376014|1800799024|366016|18002099003|22082099003|261028144727099003|261022105027099003|10067099003|261026140227099003|261021123027099003|261021135927099003|261026121527099003|11063799006|4143699003|56012099006;
X-Microsoft-Antispam-Message-Info:
	RnhxE75KZ45/f3XGjEJIz8b3WDHVL7IXhV15jY9oAnZ9XwnpgNCi1U6g7OAv8jvlM6CiXED3zUyffiC2eNuDRxCJWa2GQNm33HAAbvJibexO/2SAjiTxJ9XDoEN0PgEa5ZCWMXtnrntpJ4Fn12OxtLsyItocQBccQUBBvIfe3XdUw15nO+ayLxt8rDxJ/+oNS8+vIGKoi+TDR+yQx6TXxVCRJz1v3/idYiGYprNaLN++ZEi7djulENRF0R9HRD9p672BjmchXwv71bhOZspkfXHSMHQzts/cTLWjffXrh1eDwxdpWqLNFyxhU9/sYPLEfGYX/AnRMA0zSbFFWi+06JQWir/Kobu79uPjlwf6FdoUdT705hDyOPNQODkhDvoK3LjudQoYL0leK4flMwCTSnIl8Nl5UzLHyUrf6l46M3wllZ9ihGxN2Qql8I/0Y81JEW37m4CY8uw/Mut0GAb/Gk7HZrGTRp1SGIgpgXa4atcYjAl+UiNJ6+2dMM/SPo0KdxcrnVd8gSXECwgmskkpMsFYp4DRH29WztbfYkzwiRbV4u1yzOgPuuKD6ir+gjcA7zdlYxgzY8BCyFAMAJMB73O3xedsMXwttjHJpasJvDlQZ1fj7tkWcL/k5xclVllLKJmBi/DElzZAuBj/+dbIQRLVToQd8qBeLANikj7csAA=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:IA0PR12MB8695.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(7416014)(23010399003)(376014)(1800799024)(366016)(18002099003)(22082099003)(261028144727099003)(261022105027099003)(10067099003)(261026140227099003)(261021123027099003)(261021135927099003)(261026121527099003)(11063799006)(4143699003)(56012099006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?a2R6bDFXWE5Pa0poR2V5ditqcSsyYktHY1RqMU1NaVVQVkZLQS9NN0gwK1BP?=
 =?utf-8?B?VklUaCtpc0crYnNJS2NjeGU4aVVmVUczdlBDZTVJaDZKYnB6Qkl0Z1JSUTli?=
 =?utf-8?B?Z2M0TTUzMi9LOTM5ZlZJbCtabStpekJqV2FCci9zZUg3VkhwRExHRERrWVQx?=
 =?utf-8?B?MzVzSmd5UWQ4R1VDM2Y2Z2VQUEgrSkhCN2VIWFkxdndOZ3BBUnlRaVlGVVhy?=
 =?utf-8?B?S3lNWUFMZ2lDWUNCRVdmb1orSGtGUDU0N01wa2p3T0M4OXVERHVGb3htWEh1?=
 =?utf-8?B?T2UyUWJKL2NoQ0ZpV2Jaek1NTFVrL3BhM1RLeDJadFJmNGhlL0drNmg3QTla?=
 =?utf-8?B?VkMwTUJyZnN1WGREWkZJc2haWXRxUjN6YlBRaUpEa1pSZVpvME1qSUI5WWtQ?=
 =?utf-8?B?ZHJtcTRUb0xFdXZ0SGZRcWxJWXZCcVBOZ3lqN1NQTS9tbzMwbjZMS3hoUGZx?=
 =?utf-8?B?dmhDaUMzK1BlWkgveVBPVnA1aCtadUFyRFhHaENPUUQzcFMxR29vTmFUNmQx?=
 =?utf-8?B?bjBXeGh1MmJEZlB1SmJtT0V4dkU3bG9PdWxFcmhLZ2dMNUFZNFVoVkx1QlFy?=
 =?utf-8?B?NFRTdi9pMVJxejlEQzczUzRyNzJsbEJwMm4yaHhzUXBmWGxVcGtTa0gxMlBR?=
 =?utf-8?B?T2FBQVlQWUZlb2w3aTc4NkU3UzEyVk1zOEdRZHp2ankvUTdpbGpoc1RrUzFC?=
 =?utf-8?B?VG5JeU1Ia1FwUWJidkw2S1lZTy9LbCs2WmJtRTJIdlJ5cHhBY1NtQTVHQWF2?=
 =?utf-8?B?UGI1OTFmS1czK2RHUkhHTVNrN21DWUxjclp6SXRONmZOaStiMnUyV2ozOWZM?=
 =?utf-8?B?eGQ3REJUdDAvN25uZGpRdzcyeDJEVG9aTzVUSTFWVHpQOThMaTI4SUxWSGxz?=
 =?utf-8?B?UVdRN204NWs5R1pvejdWNFR0TzQ5djBBeGRoc0xsWjlwTDBQbXY3dWhUQmpS?=
 =?utf-8?B?OHpJdUhTRHhjOGRoTmZlR0pQQTc4ai9mVmhRSVovYUxsb0NyRnhUSTFzZTlK?=
 =?utf-8?B?bWhhbTI4UVl2T2tyK21MeHFhT285emlyQzJVSU5jUVpRR1JMWk1XNTU1ME9F?=
 =?utf-8?B?WVJXS09rYmJsZDVZdVY0aWNYQngrckQ4Um51Y3RmYk15dkIwRVZyNWpMYnk2?=
 =?utf-8?B?ZlJOaHRxOGxNOGRVZlhUN2pHYmQrMXBKS28zWHcwZVBrT0NVMGErMGNnbWlZ?=
 =?utf-8?B?YkE0SzNBQW5NQUwzL0xXcTVFUVdTZ2tTQVJkbSthc2gxYnZ1SXh2Q21ENE1J?=
 =?utf-8?B?U2Z0WmxHUlZOWXlmS01ZM1E4Z2xpa011RFMwQWphbE5CTmZjZTZrWmtYM0cx?=
 =?utf-8?B?d3M5NndSWXdoZkkweUxudHVvTlNESzNjcmZBL1pXTW5FdEJmZ3VJMDNJU0dS?=
 =?utf-8?B?dXZXYncrZTNLQTROSjk4UFBaMWFNbyttS2d0djd4ZW9QbzhHZm1RczI0WjFH?=
 =?utf-8?B?MllkNHduMldPem9rcHZndFN1Q04xald6bGVvS0RKaEhyRFdLYTkxMFVYdkVt?=
 =?utf-8?B?Nm9CZEdod2U3QVFNMTk4MWxPUGJCRXpkc0Z1RGxKY0JBU0pBa2wyc1lMVU9Q?=
 =?utf-8?B?STRpbE1yVzIwckp5ZlEwU04yR0d5RDYyZ0NWZjRWQTVFMkxpc1BYWmYveis5?=
 =?utf-8?B?dXZzd3dyN0RNUThHQ09wK09iN2VQSzh1S0RuMnBrNEt5RlhxU3FiVUVhT1pq?=
 =?utf-8?B?SnJpU0l3ZFZ6UXhUK3hXWnMzWDFoQnMvcnEyVjFjVnpZQmVMclFGMjNlUnEr?=
 =?utf-8?B?NzlUU3NjVyttQjMzbHRuazRKajZxS2VrMlRTVE5yZHZSdk5TYVJOYWRPTTAr?=
 =?utf-8?B?SGxRYXIzRGcrV1RxVm51WUFiMm9BZ2NWaGRIVXpWTWtQSnlrUXpJUy9uZUE0?=
 =?utf-8?B?RUprbkVXaHdkNVV3eGwwQlhrMW5Md0JTSHREcExWOXM3YlcyKzZFU2p0MXZ5?=
 =?utf-8?B?bHRaQUZodnFTNEw5QTJtVG1BbFZ1MkcxZnNiT0FFeExQUDNjR1ExL3IwVE1J?=
 =?utf-8?B?alNIRFhYU0FmT1VybjJZQzNpN082cG91aG0vV1JSY1RkWFVHVjcrMlNZTHhh?=
 =?utf-8?B?b05mY0FDbTJDTXBpb3NLNnNNRVN5NmNEMlVIRFFMZCtFTlUxSHhFaUp4OU1V?=
 =?utf-8?B?Y2U0T1k0OXA2ZkxDaVRWUVZJUnU2dTF1UVR3UklRMVlXak10VXZxdVVPazRz?=
 =?utf-8?B?RTFhMTNmV0tRWUZFQ0ozMTRWSHN4dVMxckRQOHZuRzk1dG9yVmRkcGZlNkkx?=
 =?utf-8?B?Myt1a2h6MmxzYjgxaEdaV1RUVHM1QUEzVFJaSXBlNWRQR1U0L29INHB6VVhF?=
 =?utf-8?B?S0xWY2FpVUVsRUZGYmp4NW1hdklMK2UyWUt3TkI4aTB5TDk2L0dSQT09?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 3a3ab9d0-e0b4-423c-86cf-08df5d2337eb
X-MS-Exchange-CrossTenant-AuthSource: IA0PR12MB8695.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 16:23:15.4668
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: /SP/4tg3/YVdM1uh4044bHsvD8+1SrDp7z4e+6vtSGFaNganbFUqT4RTFPKQrtJrHZcFYdl147m393f1CLqs9g==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH2PR12MB4120



On 12/16/26 9:05 AM, Ben Levinsky wrote:
> Hi Mathieu,
> 
> Thanks for your review
> 
> On 12/16/26 8:42 AM, Mathieu Poirier wrote:
>> On Thu, Dec 03, 2026 at 09:57:31AM -0800, Ben Levinsky wrote:
> ...
>>> +	  RPMsg communication additionally needs the mailbox controller
>>> +	  referenced by the mboxes property, such as AMD_PL_MAILBOX, and
>>> +	  RPMSG_VIRTIO.
>>> +
>>
>> Please remove.  
> 
> I'll drop the added Kconfig help paragraph in v5.
> 
>>
> ...
>>>  
>>> @@ -31,13 +36,266 @@
>>>   * @dev: device pointer
>>>   * @reset: GPIO descriptor for reset control (active-low)
>>>   * @clk: processor clock
>>> + * @rproc: remote processor instance
>>> + * @tx_client: mailbox client used for virtqueue kicks
>>> + * @rx_client: mailbox client used for remote notifications
>>> + * @tx_chan: transmit mailbox channel
>>> + * @rx_chan: receive mailbox channel
>>> + * @notify_msgs: persistent mailbox payload storage indexed by notify ID
>>> + * @pending_notify_ids: notifications awaiting process-context dispatch
>>> + * @rx_work: work item that dispatches received virtqueue notifications
>>>   */
>>>  struct amd_bram_rproc {
>>>  	struct device *dev;
>>>  	struct gpio_desc *reset;
>>>  	struct clk *clk;
>>> +	struct rproc *rproc;
>>> +	struct mbox_client tx_client;
>>> +	struct mbox_client rx_client;
>>
>> Any specific reason to use two mbox_client rather than a single one for both
>> tx_chan and rx_chan?  I don't see one.
>>
>> I will continue reviewing your work tomorrow.
>>
>> Thanks,
>> Mathieu

Just checking back - are there further comments or should I re-spin?

> 
>   I used separate clients to attach the receive callback only to the RX
>   channel. The controller delivers receive notifications through the RX
>   channel, so one client is sufficient. I'll use a single mbox_client
>   and keep the two channel handles.
> 
>   Thanks,
>   Ben
> 
>>
>>> +	struct mbox_chan *tx_chan;
>>> +	struct mbox_chan *rx_chan;
>>> +	struct zynqmp_ipi_message *notify_msgs[256];
>>> +	DECLARE_BITMAP(pending_notify_ids, 256);
>>> +	struct work_struct rx_work;
>>>  };
>>>  
>>> +static void amd_bram_rproc_rx_work(struct work_struct *work)
>>> +{
>>> +	struct amd_bram_rproc *priv =
>>> +		container_of(work, struct amd_bram_rproc, rx_work);
>>> +	unsigned long notifyid;
>>> +
>>> +	for_each_set_bit(notifyid, priv->pending_notify_ids,
>>> +			 ARRAY_SIZE(priv->notify_msgs)) {
>>> +		clear_bit(notifyid, priv->pending_notify_ids);
>>> +		if (rproc_vq_interrupt(priv->rproc, notifyid) == IRQ_NONE)
>>> +			dev_dbg(priv->dev, "no virtqueue for notifyid %lu\n",
>>> +				notifyid);
>>> +	}
>>> +}
>>> +
> 
>  
> 
> 

