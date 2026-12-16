Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.69.51
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797435303;
	b=wk/C2nrpHj7ayRj7GQ7o4hVsusGw5Yz2HsEYpVPInZ5bawFsTDc+lSI6sabbJJ2LXxrb
	 E/ZfB21Fl+r9hW05m5Q3w8E3diMOk6euuaAWbrbkRHPD0T+UJ9uvdyWfsFTvf8E8+3IgE
	 7T04nORbPJ31PkkXhAyLBzbW/+XtLtHgoraWsCOpFveILYOYNvMs6TnorG7Df+IjzHUO1
	 +4sCnERFu68MCkMggDlfGrj4Axct/KgkOJmB4LNz+9+Wn95SGUTW+gysZ+DDt+8Qh11p/
	 UENU74GS3fhYgLlRhbLHGkcq2x5g2KtJ+uPpK9M1MukyX5a099L5DSvOxicVymTC2EQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797435303;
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
	bh=G52iAt/ZPpgdWdI9hvw6VFyu4RfdWf3XybIMWF0dre4=;
	b=uQVKXOnuKEG6CC3UnHsZfpul1ZWNH3ust8dSCjNgh9JVzkEkaN/pTAJiCH3JsGc5Lnur
	 2AKx/06CCTXf0noONytXWlTGdK4jOhQp/IC3MKsPigYDoN8nFk3QgFzR6IfhzxftjH3AH
	 PpZWqzcEW6LhXSkkTCuOc9m4PFqdnNJZSTY9c2dw9y9Qx/DL/xZhphIvw0xHK/Jbf2371
	 98rvJYFjwR1NKk5cziMTHsDnBpHu1GvRDiVfoXdKp/Kk4jQsgbAKL1A7wrTWFj8JPLV0s
	 vnYxIyXGxz3EicNtsF57Z6R1XCeH5TXLRAxiXRALrLr+c3Kf72+cLkyayykA5R0IgWA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=foss.st.com;
	spf=pass smtp.mailfrom=foss.st.com;
	dkim=pass header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=B8fhyFjv;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.69.51
Received: from AM0PR83CU005.outbound.protection.outlook.com (mail-westeuropeazon11010051.outbound.protection.outlook.com [52.101.69.51])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 587AE606A31D;
	Wed, 16 Dec 2026 15:35:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 587AE606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=foss.st.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=foss.st.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=B8fhyFjv
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=OdTqTPxi5by/+sCfv4us+xaLo+b+j/g6mrqPH0bvwtlyK0CYl5EyUPOCmjnPgZjzZGfXlsbdtW+VIOrAMqHvt0x9Vdg7Orx9rYXK+6qR2boLLUdDZR4rEDBkt081sy1NxrfssOmOFMNRTZCoOmxwzTy8tnq8cpLXTJNi3sunMbeqrMXH9R1E7G6O4hPoP+gzI+miSw+9dcIT3F9jYJwlXkKN4TFf7Ww5c7ffoSzuRgeYCD/PIW9ALRGPxUIOR7PxR9Ww04jolpHiS/sDSXmWob1j+4nozYJFKOg6rHnegiXq35QhkhQ7Glnuk/lFk7USt28MARkjmCrNXKq6edGy4w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=G52iAt/ZPpgdWdI9hvw6VFyu4RfdWf3XybIMWF0dre4=;
 b=SY6uGDdcXPpWs9+tfiAEgWt0iNs0h9piAoM/li+ZggS6YmnTRH0nvlsRroZInaVoWaGLbKoLXujZdt/bZL3us703Che8zHOD6yYnzUljoyonVBhcu3Pvg7hxyJwZ8+6/tXP7bbQcsfUSdSyH+E/kSvaJWZzFQAAQKh2f/qkDZWirbiDLpLILH2mG3PMAIpPsHloY5nMdZams6X7H97Pvo8tmVxQaG+oj8P1ql5ruGdEYfH0An5NGBC4p9DdBfEJxeGxVhpEDt2C+tP736mUmC7le6/GeHJajVKDXhy6Q8LZiKCn7fc/gzZLqLmjR7OmI5Cjq/2qldFTHr/H6spNRoA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=fail (sender ip is
 164.130.1.59) smtp.rcpttodomain=linaro.org smtp.mailfrom=foss.st.com;
 dmarc=fail (p=none sp=none pct=100) action=none header.from=foss.st.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=foss.st.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=G52iAt/ZPpgdWdI9hvw6VFyu4RfdWf3XybIMWF0dre4=;
 b=B8fhyFjvdXa1KoWpK0D7DSST4FrRmkIXlwYETeCrt8ELJ2jqvOZBiVei7a6fkkX2NmcYgmn7bYiKZ71PAyIsl3555aHP+IrUkyX2xihPrZpnasAn6pcHR9hIxi706Lk+wkRK/8fVNSxUwZaMi+jw2Iigr1ute2Ptb653iX+XKHl+QzTr1m2tQcbRjSIUR2zkbzNHTIrrSFC277f57I3O536hzPNZLJlSStYCNxnp4HeVjQUpU9yJLEHqHyFQvhbV0SNZePB1eFbnxecyqJy4ZztrkHbgQUFx9qxVl3hjBvtXPsfEn33CQwY8nK/Y38d6gQsQ8lsIL9rkDDndHFojgg==
Received: from DU2P251CA0026.EURP251.PROD.OUTLOOK.COM (2603:10a6:10:230::28)
 by PAVPR10MB7331.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:102:31e::5) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.15; Wed, 16 Dec
 2026 15:34:58 +0000
Received: from DU2PEPF00028D07.eurprd03.prod.outlook.com
 (2603:10a6:10:230:cafe::74) by DU2P251CA0026.outlook.office365.com
 (2603:10a6:10:230::28) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Wed,
 16 Dec 2026 15:34:58 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=fail (sender IP
 is 164.130.1.59) smtp.mailfrom=foss.st.com; dkim=none (message not signed)
 header.d=none;dmarc=fail action=none header.from=foss.st.com;
Received-SPF: Fail (protection.outlook.com: domain of foss.st.com does not
 designate 164.130.1.59 as permitted sender) receiver=protection.outlook.com;
 client-ip=164.130.1.59; helo=smtpO365.st.com;
Received: from smtpO365.st.com (164.130.1.59) by
 DU2PEPF00028D07.mail.protection.outlook.com (10.167.242.167) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Wed, 16 Dec 2026 15:34:58 +0000
Received: from STKDAG1NODE2.st.com (10.75.128.133) by smtpo365.st.com
 (10.250.44.71) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Wed, 16 Dec
 2026 16:36:15 +0100
Received: from [10.48.87.127] (10.48.87.127) by STKDAG1NODE2.st.com
 (10.75.128.133) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Wed, 16 Dec
 2026 16:34:51 +0100
Message-ID: <a7d22663-c96c-45b7-a78a-c24f6adbe818@foss.st.com>
Date: Wed, 16 Dec 2026 16:34:49 +0100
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
Subject: Re: [PATCH v24 3/6] remoteproc: Introduce optional release_fw
 operation
To: Mathieu Poirier <mathieu.poirier@linaro.org>
CC: Bjorn Andersson <andersson@kernel.org>, Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>,
	Maxime Coquelin <mcoquelin.stm32@gmail.com>, Alexandre Torgue
	<alexandre.torgue@foss.st.com>, Fabien Dessenne
	<fabien.dessenne@foss.st.com>, Philipp Zabel <p.zabel@pengutronix.de>,
	<linux-remoteproc@vger.kernel.org>, <devicetree@vger.kernel.org>,
	<linux-stm32@st-md-mailman.stormreply.com>,
	<linux-arm-kernel@lists.infradead.org>, <linux-kernel@vger.kernel.org>
References: <20261211-rproc_tee_v23-b4-v24-0-d447103b16aa@foss.st.com>
 <20261211-rproc_tee_v23-b4-v24-3-d447103b16aa@foss.st.com>
 <ayFY1I0Ot4Bik0sC@p14s>
Content-Language: en-US
From: Arnaud POULIQUEN <arnaud.pouliquen@foss.st.com>
In-Reply-To: <ayFY1I0Ot4Bik0sC@p14s>
Content-Type: text/plain; charset="UTF-8"; format=flowed
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: ENXCAS1NODE2.st.com (10.75.128.138) To STKDAG1NODE2.st.com
 (10.75.128.133)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DU2PEPF00028D07:EE_|PAVPR10MB7331:EE_
X-MS-Office365-Filtering-Correlation-Id: 2687e867-2275-453c-19a4-08df5b8a2452
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|82310400026|23010399003|36860700016|1800799024|7416014|30052699003|4143699003|5023799004|11063799006|6133799003|261022075727099003|261022105027099003|261021123027099003|261026121527099003|261026140227099003|261022115727099003|261021135927099003|261021121427099003|18002099003|22082099003|56012099006|261009223027099003|261102123227099003|261028144727099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	wDuSrpFaZF3EZliyoD01uqIqwGqpODpL5vjdytVRttPfg5czvoNOkeY1UfF3APBafy/O/Uz/8DqqXp/6wLYoEsWwY2mH3Asl4QmbnFMnM9l3GZc4rPFdQwsSV4LN9NnXYR8SYmBrUBTx640umU1o9fCtbhQhEr8D/nRUVtkCQ/G25WmMrYxSWfskD+XzHnOb/pQE6nS9QNfTefRZf0YHmHPa6h2OebYxIdSGws9+8WR2EB30o1d9MmPA+qVAqMPCTLK3YEGQYlt3n8LImwgzZIixjjg0n41k7c9oTUKvZEbdhxIww88OBxqjLQDDZcSPzhidmAkhbQXgWWSEahtFgn6eZuS/1Jl0p9EfV1L8EOGRvIwQB2SlUTLNjA9BQlrh3u56zv9ewBOcVytoRO48mnu+wdS015WSJ0ncn6ERt1dVnZTeRJUGlHUIwaiRarLJk6C+OgOElQncCO9c5MY6AA1pGkANQtIGHWlphoDgXmWNkO5X2Mgrj8qC3fbLAbLiUPqcbIJYJaPILqwSlkOY82sORvArLvH0DKLaMCpEro3smck9lJIzj5E3fAJGUcue4frU7Xl3ZRb7pkz9hW0vmp3sUTRGzEvbyaJcPc4d8TJMOOKW7dD1opFkOt8xIVtbbg5obzM5it05yiPxaDtsd5soNy88OmgD2oGzm+xYZQxrgelt+kvAR45ItCsPf38sjj590I4AayKE8+aSkzwq+w==
X-Forefront-Antispam-Report:
	CIP:164.130.1.59;CTRY:IT;LANG:en;SCL:1;SRV:;IPV:CAL;SFV:NSPM;H:smtpO365.st.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(376014)(82310400026)(23010399003)(36860700016)(1800799024)(7416014)(30052699003)(4143699003)(5023799004)(11063799006)(6133799003)(261022075727099003)(261022105027099003)(261021123027099003)(261026121527099003)(261026140227099003)(261022115727099003)(261021135927099003)(261021121427099003)(18002099003)(22082099003)(56012099006)(261009223027099003)(261102123227099003)(261028144727099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	4uY9PkFymPoT8yAAAuCfMZA7wtjlRNpKmVlVykIQkoanyIvGzFEN+vcy1nCzb1iEXRMrcMyec2mdon6NLR1dKWDg/mL2f+mFiw7IIeXcQSvR1k0r7vTcmijmrRlU9XQlBlYkPBrrihLa5RKxpKpWdB8DTLygIhfyDOBjsUoh21Y1Jkx9f2jxlJOS61Ocr/rL8jkdcEzyjy8QOswd7ojHaoqDxQL8L/yn5hs73OLnazWNBMwqZ/W3ccJDSWOg7XCdflrp8bZvD593WPTvL7Wq0vNHNCpXLsOu14S3ei8Vrj3YIm/OUbEjPG/3lmv3hq5EKnhXnDSHm4M+5xvM34W0C6OUk/zSP3XIXaPZ6/4Hwaj8xyXRqMkjUEHfiuHYojEGb37G4/2GcsPPS2rIl+fhqZfO+tvP8J3pwuJVuJDbnWYObOXuYuN3y7M6/BCEfRC6
X-OriginatorOrg: foss.st.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 15:34:58.1742
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 2687e867-2275-453c-19a4-08df5b8a2452
X-MS-Exchange-CrossTenant-Id: 75e027c9-20d5-47d5-b82f-77d7cd041e8f
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=75e027c9-20d5-47d5-b82f-77d7cd041e8f;Ip=[164.130.1.59];Helo=[smtpO365.st.com]
X-MS-Exchange-CrossTenant-AuthSource:
	DU2PEPF00028D07.eurprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PAVPR10MB7331

Hello Mathieu,

On 12/15/26 16:12, Mathieu Poirier wrote:
> Hi,
> 
> I spent a fair amount of time looking at this set.  My comments will be
> scattered over several patches, starting with this one.

Thanks for the review! I know this series is complex and has a long history.

I also keep in mind that you may not have all the context in mind 
anymore, so
please don’t hesitate to ask if you need a refresher on any of the previous
discussions or specific points.For you information, as I consider it 
blocking the upstreaming of the
STM32MP2 platform (i.e update of rproc_stm32.c), it has become one of my
priorities. Please let me know if you estimate that this series has no 
chance
of landing in a reasonable time frame. In that case, I would put it on hold
and focus on STM32MP2 support (mode without remoteproc-tee), and then
come back on this series.

> 
> On Fri, Dec 11, 2026 at 02:51:53PM +0100, Arnaud Pouliquen wrote:
>> The release_fw operation allows releasing remote processor resources
>> configured during rproc_parse_fw() and rproc_load_segments().
>> For example, it can release carveouts mapped during these operations.
>>
>> This operation is invoked in the following cases:
>>   - When an error occurs during remote processor boot.
>>   - When an error occurs during remote processor recovery start.
>>   - After stopping the remote processor.
>>
>> This operation is required for the remoteproc_tee implementation following
>> a stop or upon encountering an error. Since the remoteproc image is loaded
>> during resource table parsing, multiple failure scenarios may occur prior
>> to remote processor startup, including issues with resource handling and
>> carveout allocation.
>>
>> Signed-off-by: Arnaud Pouliquen <arnaud.pouliquen@foss.st.com>
>>
>> ---
>>
>> Updates from version 18:
>> - Rewrite rproc_ops::release_fw documentation
>> - Improve commit message
>>
>> Updates from version 16:
>> - Removed the rproc:load_fw() ops introduced in previous version.
>> - Removed duplicate calls to rproc_release_fw in rproc_fw_boot and rproc_boot.
>> ---
>>   drivers/remoteproc/remoteproc_core.c     | 6 ++++++
>>   drivers/remoteproc/remoteproc_internal.h | 6 ++++++
>>   include/linux/remoteproc.h               | 5 +++++
>>   3 files changed, 17 insertions(+)
>>
>> diff --git a/drivers/remoteproc/remoteproc_core.c b/drivers/remoteproc/remoteproc_core.c
>> index 49ea577cae81..390d68470c7c 100644
>> --- a/drivers/remoteproc/remoteproc_core.c
>> +++ b/drivers/remoteproc/remoteproc_core.c
>> @@ -1869,6 +1869,8 @@ static int rproc_boot_recovery(struct rproc *rproc)
>>   
>>   	/* boot the remote processor up again */
>>   	ret = rproc_start(rproc, firmware_p);
>> +	if (ret)
>> +		rproc_release_fw(rproc);
>>   
>>   	release_firmware(firmware_p);
> 
> Releasing the FW image on the secure side should be part of of
> rproc_resource_cleanup() rather than peppered thoughout the code as it is
> proposed here.

rproc_resource_cleanup() is not called by rproc_boot_recovery(). I still 
need
to call it in this function if an error occurs. For the other cases, it 
should
be covered by rproc_resource_cleanup().

Thanks,
Arnaud

> 
>>   
>> @@ -2020,6 +2022,8 @@ int rproc_boot(struct rproc *rproc)
>>   		}
>>   
>>   		ret = rproc_fw_boot(rproc, firmware_p);
>> +		if (ret)
>> +			rproc_release_fw(rproc);
>>   
>>   		release_firmware(firmware_p);
>>   	}
>> @@ -2072,6 +2076,8 @@ static int __rproc_shutdown(struct rproc *rproc, bool force)
>>   
>>   	rproc_disable_iommu(rproc);
>>   
>> +	rproc_release_fw(rproc);
>> +
>>   	/* Free the copy of the resource table */
>>   	kfree(rproc->cached_table);
>>   	rproc->cached_table = NULL;
>> diff --git a/drivers/remoteproc/remoteproc_internal.h b/drivers/remoteproc/remoteproc_internal.h
>> index d587a3301811..fa6c43c72a4b 100644
>> --- a/drivers/remoteproc/remoteproc_internal.h
>> +++ b/drivers/remoteproc/remoteproc_internal.h
>> @@ -275,4 +275,10 @@ bool rproc_u64_fit_in_size_t(u64 val)
>>   	return val <= SIZE_MAX;
>>   }
>>   
>> +static inline void rproc_release_fw(struct rproc *rproc)
>> +{
>> +	if (rproc->ops->release_fw)
>> +		rproc->ops->release_fw(rproc);
>> +}
>> +
>>   #endif /* REMOTEPROC_INTERNAL_H */
>> diff --git a/include/linux/remoteproc.h b/include/linux/remoteproc.h
>> index 80488b6077e1..7ecb5754a678 100644
>> --- a/include/linux/remoteproc.h
>> +++ b/include/linux/remoteproc.h
>> @@ -93,6 +93,10 @@ enum rsc_handling_status {
>>    * @panic:	optional callback to react to system panic, core will delay
>>    *		panic at least the returned number of milliseconds
>>    * @coredump:	  collect firmware dump after the subsystem is shutdown
>> + * @release_fw:	Optional function to release resources allocated during
>> + *		parse_fw() or load() operations. This function is called after
>> + *		stopping the remote processor or in case of an error during the
>> + *		boot or recovery sequence.
>>    */
>>   struct rproc_ops {
>>   	int (*prepare)(struct rproc *rproc);
>> @@ -118,6 +122,7 @@ struct rproc_ops {
>>   	u64 (*get_boot_addr)(struct rproc *rproc, const struct firmware *fw);
>>   	unsigned long (*panic)(struct rproc *rproc);
>>   	void (*coredump)(struct rproc *rproc);
>> +	void (*release_fw)(struct rproc *rproc);
>>   };
>>   
>>   /**
>>
>> -- 
>> 2.43.0
>>
> 

