Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.70.14
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797611167;
	b=3tK2owmG10t3wlev0JVN1hAW4gEXlHxcSwL5toojzP6AGdmpZuOSNzhZ43aYSkPxmKOm
	 BuKcxsXPgOXTVpFdIPbJAZw+FQbOtruA8B4Vqc2MH7G4noaTl5cdOH9XH2dupZfIYiB7J
	 /0uLH0Kvfg+pALFI4sweSGG3KD2Anpmz6VZHDsUHLY5nZNV0oNqLKykZciegN7SuwAcBs
	 DtZqZpE6vruKk0n6DKlacngANBwiWC65IPRGbM1cO1MMZ0ebyynKlcYZrh/N1BtUNxbUg
	 2/OEXvxsAxnBUOwQIEuSrmNEqIVsWO37VeJOnq18q8XSS2bVZzw4v4YQO8CR683zEWg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797611167;
	h=DMARC-Filter:DKIM-Signature:Received:Received:
	 X-MS-Exchange-Authentication-Results:Received-SPF:Received:Received:
	 Received:Message-ID:Date:MIME-Version:User-Agent:Subject:To:CC:
	 References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Originating-IP:X-ClientProxiedBy:
	 X-EOPAttributedMessage:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
	 X-MS-Exchange-SenderADCheck:X-MS-Exchange-AntiSpam-Relay:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-Id:
	 X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=bhp5eajM4VBQGYVKuE3XmOgRcUEfFrMWNGf5Pd1owJ4=;
	b=u8LlGOA2dh9SyaF0IcxDWHub1hTeC5uzswszB0A1rZ0XtrQOt+P6Tmb4CCS/B/uFrtM8
	 s32AKojLDilWHKBlptX6VTnxjoSHnXflYIKPe7+KsXvr937YkoQr7AjzfaUkwMi6g3pmu
	 epmiuUm21FoU8WQFee+4suNxBSCzAK7mbMLkpBYppRv8xWS3jZ9qEchW1Jw8cz1pvr+M9
	 QUeaMbeMQd5VAG3D29jGtCxfju1CJFR7wdUtIV/w8/7baya6eIWi8bifEUygXGDV4w9UW
	 +xNOeMMTrb2EPp0Y224gDXGTZzBu+aZRlXpb+kSKjtKN9HJwpdyQVfA/1bFK2z7QUzQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=foss.st.com;
	spf=pass smtp.mailfrom=foss.st.com;
	dkim=pass header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=H6t9TkOt;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.70.14
Received: from AS8PR04CU009.outbound.protection.outlook.com (mail-westeuropeazon11011014.outbound.protection.outlook.com [52.101.70.14])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE9BA606A69F;
	Fri, 18 Dec 2026 16:26:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DE9BA606A69F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=foss.st.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=foss.st.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=H6t9TkOt
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Ar3masrFk0CcFM5WUj5oLdkss4Sz/Lh/+6fJwCZWnfox3yt5ThBP223Yd9D7NdNSvwPYuqgtkbOb1Cnkr1po6Wx8nHC3yh/XufecsXNum6ndoJ0KGYWe0DJDDUz7V35s5Dg1E7Fiv9UiRrqqzBvptOvEkwpb+KC+yf9uHn6LjDVD0VAYZevuZG1oBDhDzHrJx2WR10/jh0/HSTMRN/ky7jHUgvPEFIcHP1Owr378ygL9264To99TjkGWr7YhUeN4LjLbrLFN++4M7lxlTvawSwZpIshpNu8O+aSChTMX599gRCDBwpTRIOTfJVyHLuWgqkBmEgoz6sqbuAODttAHlQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=bhp5eajM4VBQGYVKuE3XmOgRcUEfFrMWNGf5Pd1owJ4=;
 b=ei/U4mZpiE1Ao4OEBhvh1WBpgs6JpP/8og2wQk4xBoP9gBgU20t112ljbdObKxVZcOhN+VMlsGmPqtanOzLiLsWpjOopJ1aJhSh883BPeN83zPtBu69i41sonWroxJvnGNG64VcRfORnV9OPKSID2q2zfhw0xpX4zynzYy3ZPmRy9PWBONW1XGPmrP31DSg/o/2tYMjw2g79Ao7UTAqy1rrZUw7fiJ2V+SZPi8z1p3OpNSum3SzOVy4pDosTrPLvkGMFt8a9YM1CQY4BAkLj1m8cwSIgz/UkJ52fiO/kcg916vJwn7Vjd9QVpFxqC700A9wdvkZMudxzju70COZZpA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=fail (sender ip is
 164.130.1.60) smtp.rcpttodomain=linaro.org smtp.mailfrom=foss.st.com;
 dmarc=fail (p=none sp=none pct=100) action=none header.from=foss.st.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=foss.st.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=bhp5eajM4VBQGYVKuE3XmOgRcUEfFrMWNGf5Pd1owJ4=;
 b=H6t9TkOtwzAJH739NWjPM8MRKAED1GQ1ZbHTEgVPNZfJ1jTwMBgGmu65XJ1nZ3pPmQCepp+psQ2ibogk7a00CfZWMmGxEGjTO1LqagR4ezednOaRHQroxB/X2XSJfot9kNm/S/GUA5izkehzhw/UW6BcWySjy3f+nAdTYsprYGH26BXA0mHGCtptorWu8gk8UOblIjiu/1pEt7aQBEUTZJn7uETeIszDFmMtW9oJHaATYWl1uB7pVclo7BwXvzp1Ti21C4g7KTqhg6FjmIELgg6B5hQXRR1oS6Bf0gEVlRouKmEgtNhXUC4zzduEgU8ZdAxMcOpD2a6XqiTqZWn8gQ==
Received: from PR1P264CA0110.FRAP264.PROD.OUTLOOK.COM (2603:10a6:102:2cf::16)
 by VE1PR10MB451566.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:800:1fa::9) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.10; Fri, 18 Dec
 2026 16:25:56 +0000
Received: from MAD0EPF000008BA.eurprd04.prod.outlook.com
 (2603:10a6:102:2cf:cafe::4a) by PR1P264CA0110.outlook.office365.com
 (2603:10a6:102:2cf::16) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Fri,
 18 Dec 2026 16:25:56 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=fail (sender IP
 is 164.130.1.60) smtp.mailfrom=foss.st.com; dkim=none (message not signed)
 header.d=none;dmarc=fail action=none header.from=foss.st.com;
Received-SPF: Fail (protection.outlook.com: domain of foss.st.com does not
 designate 164.130.1.60 as permitted sender) receiver=protection.outlook.com;
 client-ip=164.130.1.60; helo=smtpO365.st.com;
Received: from smtpO365.st.com (164.130.1.60) by
 MAD0EPF000008BA.mail.protection.outlook.com (10.167.241.169) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Fri, 18 Dec 2026 16:25:56 +0000
Received: from STKDAG1NODE2.st.com (10.75.128.133) by smtpO365.st.com
 (10.250.44.72) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Fri, 18 Dec
 2026 17:27:31 +0100
Received: from [10.48.87.127] (10.48.87.127) by STKDAG1NODE2.st.com
 (10.75.128.133) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Fri, 18 Dec
 2026 17:25:55 +0100
Message-ID: <d4b845b4-6247-4f3a-a476-7608076358ea@foss.st.com>
Date: Fri, 18 Dec 2026 17:25:53 +0100
X-Mailing-List: linux-remoteproc@vger.kernel.org
List-Id: <linux-remoteproc.vger.kernel.org>
List-Post: <mailto:linux-remoteproc@vger.kernel.org>
List-Help: <mailto:linux-remoteproc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-remoteproc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-remoteproc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-remoteproc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 4/4] remoteproc: core: Clean up after a failed recovery
To: Mathieu Poirier <mathieu.poirier@linaro.org>, Yonghao Zhang
	<hyz3367@gmail.com>
CC: <andersson@kernel.org>, <linux-remoteproc@vger.kernel.org>,
	<linux-kernel@vger.kernel.org>
References: <20261124071409.972-1-hyz3367@gmail.com>
 <20261124071409.972-5-hyz3367@gmail.com> <axgjGXH-ZWPKKe7G@p14s>
 <20261216155603.bhmoic3cyswviy37@gmail.com> <ayQV2u8LbcdD9xGt@p14s>
Content-Language: en-US
From: Arnaud POULIQUEN <arnaud.pouliquen@foss.st.com>
In-Reply-To: <ayQV2u8LbcdD9xGt@p14s>
Content-Type: text/plain; charset="UTF-8"; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: STKCAS1NODE1.st.com (10.75.128.134) To STKDAG1NODE2.st.com
 (10.75.128.133)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: MAD0EPF000008BA:EE_|VE1PR10MB451566:EE_
X-MS-Office365-Filtering-Correlation-Id: 03277fa0-cf75-4295-3224-08df5d2397cf
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|36860700016|23010399003|1800799024|376014|82310400026|18002099003|22082099003|10067099003|261021121427099003|261021123027099003|261009223027099003|261022075727099003|261022105027099003|261026121527099003|261026140227099003|261028144727099003|261102123227099003|6133799003|5023799004|11063799006|4143699003|56012099006;
X-Microsoft-Antispam-Message-Info:
	S00aC/K1XLrrSN+m7/jH6B4JYEMOWXiEBtcoks5XpCKYX73OgyTtizHsLUtHEOk/90A4F6vD54lTTs17LTEbqRQAjT8arLj70RXSslEVZn40AIuy2ZchTDco0EFSe2Vo1PGYpcecalTxM3JqJtCI1cb4r/99zjCrSTDu5SjCngGpibwFhf12H7R8aKXkwS4P+wpe0FkORVLIqAE0ueeQoMjzYPY/f3SpijpPpURCOqJouca1Uc/1MhJPss84jIWym+fj6GPMtEFa6K1LtxIE6msTnQfHTWivMbGuTMu/oXpr+Zqmsgn6P6yfwNiQrcor+vhwrhQYKE/xqTqj6PsTWyQHfbkx4ChKNsUPXhItr8A+ba44ogUQRZFgGeWqIuWvG2+b0R+C33LyKffBeTgUdRWgOFevrvy/Nr+A2nhFwpd9QXhnHQAnFcWKi+dC4XXodI53PnBav/a/4Qs5J+tOSmUzI0FNIdnp9BzBi6rQVvLddbMqUtC9TZhUJtbcTAfmB92P/a0C4pzP123v2i34WYEepp8qKrti85L+YoTKcdiTi8byi4zLijc/T/2tSuDtOLDlXOHVAJLMm/fMGp4I8kXviK/cOCirS9i42qalRQXGdk0dR2Wntm+07k640DGCgez1IKx2VERuGqiKZRYFrmv9VqQC9NYrRT4qXCuoAYwJxHFuVDN/Pxo9hR/XDzJyUC6XHyOAkSMd6NBfwGsBNw==
X-Forefront-Antispam-Report:
	CIP:164.130.1.60;CTRY:IT;LANG:en;SCL:1;SRV:;IPV:CAL;SFV:NSPM;H:smtpO365.st.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(36860700016)(23010399003)(1800799024)(376014)(82310400026)(18002099003)(22082099003)(10067099003)(261021121427099003)(261021123027099003)(261009223027099003)(261022075727099003)(261022105027099003)(261026121527099003)(261026140227099003)(261028144727099003)(261102123227099003)(6133799003)(5023799004)(11063799006)(4143699003)(56012099006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	W6Z257exRHQ/E3tg1qR7RWEEcOJqt8yuGNpBAmu0zzKiNpO1suJNzvx13DvFDBOUx/cVtC4hCskRinzrqanxtONM/wL9adT5iim8m1kMPq2OCkTKp7ZEwraYJelrWnFOP2KYZIntBQgOS1srR5GjCis8qNyea8s9cD6JPf0zd6z/JH3xw8aWky3PKgyFxkrLv0BXIEm4+8WwTF3joOCRjyUZGs5vQ0TQIJni/OSUcdvuxeek4Bu19swc4Xtzh1qlmGx/Qx3gJ3VYqL3LmfLfALV2lX+29OZOLcV5V6IBgDNAbLyRpi6TSIEQbJhIzabU6cSrP+2iT4ZpNMmYEVJVx55ivRFIj02Is5hH93HqM8/gmrItrTrw3+By+3DP8W9/V6J1DXWHXOMoK7flVy/pqCBiqmsexNP5myateICdALrx9IJfXi+e/gYCyxjPNJ99
X-OriginatorOrg: foss.st.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 16:25:56.0883
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 03277fa0-cf75-4295-3224-08df5d2397cf
X-MS-Exchange-CrossTenant-Id: 75e027c9-20d5-47d5-b82f-77d7cd041e8f
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=75e027c9-20d5-47d5-b82f-77d7cd041e8f;Ip=[164.130.1.60];Helo=[smtpO365.st.com]
X-MS-Exchange-CrossTenant-AuthSource:
	MAD0EPF000008BA.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: VE1PR10MB451566



On 12/17/26 18:03, Mathieu Poirier wrote:
> On Wed, Dec 16, 2026 at 11:56:03PM +0800, Yonghao Zhang wrote:
>> Hi Mathieu
>>
>> Thanks for the review.
>>
>> On Tue, Dec 08, 2026 at 09:32:41AM -0600, Mathieu Poirier wrote:
>>> On Tue, Nov 24, 2026 at 03:14:09PM +0800, Yonghao Zhang wrote:
>>>> Release the resources on the failure paths of rproc_boot_recovery(),
>>>> the same way rproc_shutdown() does, and void the power count in
>>>> rproc_trigger_recovery() when a failed recovery leaves the processor
>>>> offline or detached.
>>>>
>>>> Fixes: ba194232edc0 ("remoteproc: Support attach recovery after rproc crash")
>>>> Signed-off-by: Yonghao Zhang <hyz3367@gmail.com>
>>>> ---
>>>>   drivers/remoteproc/remoteproc_core.c | 31 +++++++++++++++++++++++++++-
>>>>   1 file changed, 30 insertions(+), 1 deletion(-)
>>>>
>>>> diff --git a/drivers/remoteproc/remoteproc_core.c b/drivers/remoteproc/remoteproc_core.c
>>>> index 8c3fc85b8f04..3e700c94110d 100644
>>>> --- a/drivers/remoteproc/remoteproc_core.c
>>>> +++ b/drivers/remoteproc/remoteproc_core.c
>>>> @@ -1800,7 +1800,7 @@ static int rproc_boot_recovery(struct rproc *rproc)
>>>>   	ret = request_firmware(&firmware_p, rproc->firmware, dev);
>>>>   	if (ret < 0) {
>>>>   		dev_err(dev, "request_firmware failed: %d\n", ret);
>>>> -		return ret;
>>>> +		goto clean_up_resources;
>>>>   	}
>>>>   
>>>>   	/* boot the remote processor up again */
>>>> @@ -1808,6 +1808,24 @@ static int rproc_boot_recovery(struct rproc *rproc)
>>>>   
>>>>   	release_firmware(firmware_p);
>>>>   
>>>> +	if (ret < 0)
>>>> +		goto clean_up_resources;
>>>> +
>>>> +	return 0;
>>>> +
>>>> +clean_up_resources:
>>>> +	/*
>>>> +	 * rproc_stop() has already switched the remote processor off;
>>>> +	 * release the resources of the boot this recovery was trying to
>>>> +	 * restore.
>>>> +	 */
>>>> +	rproc_resource_cleanup(rproc);
>>>> +	/* release HW resources if needed */
>>>> +	rproc_unprepare_device(rproc);
>>>> +	rproc_disable_iommu(rproc);
>>>> +	kfree(rproc->cached_table);
>>>> +	rproc->cached_table = NULL;
>>>> +	rproc->table_ptr = NULL;
>>>
>>> I would rather leave it to users to trigger a shutdown via sysfs/debugfs to
>>> recover a remote processor that failed to recover properly.
>>>
>>
>> In rproc_boot_recovery(), rproc->state is already set to RPROC_OFFLINE
>> after rproc_stop() suceeds.  And rproc_attach_recovery() is also like that,
>> meaning __rproc_detach() sets rproc->state to RPROC_DETACHED, and
>> rproc_attach_recovery() cleans up the resources before calling
>> rproc_attach().
> 
> I took another look at this and agree with you assessment.  Moreover, calling
> rproc_resource_cleanup() here makes sense for Arnaud's work on interfacing a
> remote processor with a TEE.


I tested it with my remote TEE setup, and it works.
you can add Tested-by: Arnaud Pouliquen <arnaud.pouliquen@foss.st.com>

Regarding the amount of release done, it seems that we can factorize it.

Please find a patch at the end of this message. I have only tested 
recovery and shutdown with the standard rproc and my remoteproc TEE 
setup, with success.

Please feel free to add it to your patch series after testing it on your 
side. Otherwise, I can also push it later, after the Christmas period.

Regards,
Arnaud


rproc_attach_recovery
rproc_boot_recovery
__rproc_shutdown
rproc_detach

Regards
arnaud

> 
>>
>> So if request_firmware(), rproc_start(), or rproc_attach() fails after that,
>> the user can't shutdown or recover the remote core:
>>   - writing "stop" to sysfs state calls __rproc_shutdown(), which returns
>>     -EINVAL because state is not RUNNING/ATTACHED/CRASHED (and
>>     debugfs has no shutdown entry).
>>   - writing "recover" to sysfs (or debugfs) recovery calls
>>     rproc_trigger_recovery() , which does nothing because state is not
>>     RPROC_CRASHED.
>>   - writing "start" to sysfs state calls rproc_boot(), which sees
>>     rproc->power > 0 and returns 0 without starting anything.
>>   - rproc_del() also calls __rproc_shutdown(rproc, true), which hits the
>>     same state check and skips cleanup, leaking the resources.
>>
>> And if rproc->state is set to RPROC_CRASHED on failure so the user
>> could call rproc_shutdown(), __rproc_shutdown() would call rproc_stop()
>> one more time on an already stopped core.
>>
>> Given this, would you prefer cleaning up here (similar to
>> rproc_attach_recovery()) so the device is cleanly offline and the user
>> can write "start" again, or do you have another way in mind to let them
>> shut it down from that state?
>>
>>>>   	return ret;
>>>>   }
>>>>   
>>>> @@ -1848,6 +1866,17 @@ int rproc_trigger_recovery(struct rproc *rproc)
>>>>   	else
>>>>   		ret = rproc_boot_recovery(rproc);
>>>>   
>>>> +	/*
>>>> +	 * A failed recovery leaves the remote processor offline or
>>>> +	 * detached, where rproc_shutdown() cannot release the power
>>>> +	 * references: void them.
>>>> +	 */
>>>> +	if (ret && (rproc->state == RPROC_OFFLINE ||
>>>> +		    rproc->state == RPROC_DETACHED)) {
>>>> +		dev_err(dev, "failed to recover %s: %d\n", rproc->name, ret);
>>>> +		atomic_set(&rproc->power, 0);
>>>
>>> There is a number of failure path in rproc_attach_recovery() and
>>> rproc_boot_recovery() that will leave the remote processor in a CRASHED state.
>>>
>>> Thanks,
>>> Mathieu
>>>
>>
>> This condition is equivalent to (ret && rproc->state != RPROC_CRASHED).
>> When rproc_stop() or __rproc_detach() fails in rproc_boot_recovery() or
>> rproc_attach_recovery(), rproc->state stays RPROC_CRASHED. That is why
>> atomic_set(&rproc->power, 0) is only done for RPROC_OFFLINE and
>> RPROC_DETACHED: when it is still RPROC_CRASHED, the power count is kept
>> so users can still run rproc_shutdown() or recovery.
>>
>> The comment in v2 was a bit misleading since it sounded like every
>> failed recovery ends up offline or detached, and dev_err() should
>> probably be moved outside the state check so it prints for CRASHED
>> failures too.
> 
> Yes, ->power should be set to 0 when the remote processor is either offline or
> detached.  And an error messages should be printed if ret != 0, regardless of
> the state.
> 
>>
>> Thanks,
>> Yonghao
>>
>>>> +	}
>>>> +
>>>>   unlock_mutex:
>>>>   	mutex_unlock(&rproc->lock);
>>>>   	return ret;
>>>> -- 
>>>> 2.34.1
>>>>
> 

 From 6d1cdc476242f58de1fa571931b02cb751d4dd67 Mon Sep 17 00:00:00 2001
From: Arnaud Pouliquen <arnaud.pouliquen@foss.st.com>
Date: Fri, 18 Dec 2026 15:42:09 +0100
Subject: [PATCH] remoteproc: core: Factor out rproc_release_resources()

The sequence releasing the resources acquired at boot or attach time
(resource cleanup, device unprepare, IOMMU disable and release of the
cached resource table) is duplicated in rproc_attach_recovery(),
rproc_boot_recovery(), __rproc_shutdown() and rproc_detach().

Factor it out into rproc_release_resources() so that the teardown
sequence is defined in a single place, and simplify the
rproc_boot_recovery() error path accordingly.

Signed-off-by: Arnaud Pouliquen <arnaud.pouliquen@foss.st.com>
---
  drivers/remoteproc/remoteproc_core.c | 67 +++++++++-------------------
  1 file changed, 20 insertions(+), 47 deletions(-)

diff --git a/drivers/remoteproc/remoteproc_core.c 
b/drivers/remoteproc/remoteproc_core.c
index 462d9849a779..1d3cbf3afedc 100644
--- a/drivers/remoteproc/remoteproc_core.c
+++ b/drivers/remoteproc/remoteproc_core.c
@@ -1829,15 +1829,9 @@ static int __rproc_detach(struct rproc *rproc)
  	return 0;
  }

-static int rproc_attach_recovery(struct rproc *rproc)
+/* Release the resources acquired at boot or attach time */
+static void rproc_release_resources(struct rproc *rproc)
  {
-	int ret;
-
-	ret = __rproc_detach(rproc);
-	if (ret)
-		return ret;
-
-	/* clean up all acquired resources */
  	rproc_resource_cleanup(rproc);

  	/* release HW resources if needed */
@@ -1849,6 +1843,17 @@ static int rproc_attach_recovery(struct rproc *rproc)
  	kfree(rproc->cached_table);
  	rproc->cached_table = NULL;
  	rproc->table_ptr = NULL;
+}
+
+static int rproc_attach_recovery(struct rproc *rproc)
+{
+	int ret;
+
+	ret = __rproc_detach(rproc);
+	if (ret)
+		return ret;
+
+	rproc_release_resources(rproc);

  	return rproc_attach(rproc);
  }
@@ -1870,7 +1875,7 @@ static int rproc_boot_recovery(struct rproc *rproc)
  	ret = request_firmware(&firmware_p, rproc->firmware, dev);
  	if (ret < 0) {
  		dev_err(dev, "request_firmware failed: %d\n", ret);
-		goto clean_up_resources;
+		goto release_resources;
  	}

  	/* boot the remote processor up again */
@@ -1879,23 +1884,13 @@ static int rproc_boot_recovery(struct rproc *rproc)
  	release_firmware(firmware_p);

  	if (ret < 0)
-		goto clean_up_resources;
+		goto release_resources;

  	return 0;

-clean_up_resources:
-	/*
-	 * rproc_stop() has already switched the remote processor off;
-	 * release the resources of the boot this recovery was trying to
-	 * restore.
-	 */
-	rproc_resource_cleanup(rproc);
-	/* release HW resources if needed */
-	rproc_unprepare_device(rproc);
-	rproc_disable_iommu(rproc);
-	kfree(rproc->cached_table);
-	rproc->cached_table = NULL;
-	rproc->table_ptr = NULL;
+release_resources:
+	/* rproc_stop() has already switched the remote processor off */
+	rproc_release_resources(rproc);
  	return ret;
  }

@@ -2099,18 +2094,7 @@ static int __rproc_shutdown(struct rproc *rproc, 
bool force)
  		goto out;
  	}

-	/* clean up all acquired resources */
-	rproc_resource_cleanup(rproc);
-
-	/* release HW resources if needed */
-	rproc_unprepare_device(rproc);
-
-	rproc_disable_iommu(rproc);
-
-	/* Free the copy of the resource table */
-	kfree(rproc->cached_table);
-	rproc->cached_table = NULL;
-	rproc->table_ptr = NULL;
+	rproc_release_resources(rproc);
  out:
  	mutex_unlock(&rproc->lock);
  	return ret;
@@ -2191,18 +2175,7 @@ int rproc_detach(struct rproc *rproc)
  		goto out;
  	}

-	/* clean up all acquired resources */
-	rproc_resource_cleanup(rproc);
-
-	/* release HW resources if needed */
-	rproc_unprepare_device(rproc);
-
-	rproc_disable_iommu(rproc);
-
-	/* Free the copy of the resource table */
-	kfree(rproc->cached_table);
-	rproc->cached_table = NULL;
-	rproc->table_ptr = NULL;
+	rproc_release_resources(rproc);
  out:
  	mutex_unlock(&rproc->lock);
  	return ret;
-- 
2.43.0

