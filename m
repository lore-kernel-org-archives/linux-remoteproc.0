Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.84.0
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797614445;
	b=VlB92WT/1Tw46mSSIUh5bpRNndkCPNh2+X/0Kevi93U0UJWiGDhjOy9aFbdOvOoSqfNd
	 m42hWbUawSQEn9M3EoTkVSdOlw4mztWQUw/LFe/Y4zoiIbdPuhQWL+aqWrfnWDmVfvCxD
	 ofOCeO+9zbeEcnrNZaXGTFzJlIPvnafx6EHTACHhw7PqLiXoNgA+iIRIaySa9lQUOUblL
	 nFZevRizJNZHAwzvT9K6Ge0uhlNuxrF8js3Uuw7Zwe/LRK5qydk5SQrY8aOZbHsflLt3d
	 POXFsGXhsfHIpTTKzk57qiF58T+dfMM7COQ0vLtYxqOpU02zhjR9hLeIE0zrooBjgTg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797614445;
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
	bh=p9+yvhkPn5tVbJP+9FVOhIDVROSQK3u5UVvxCbXsgRQ=;
	b=UnqIlwUwXt0p+C3A3pjz57zpxqaSJr+meQjNCz2V7E1xgT+ZL8u7dYF4J6Sh2ZPbApoi
	 AZHOY1t1Y745lhvsRSbAh55rF3yH7y7mZ/EZbw2qQviz3BP04TGhf94gDqAZ6m+33ysU0
	 SyOuiy03A374b+8ic3AlFU6exEU2A/oJQE9wp9C+j43u0C6ohIoseXIzW3D3wxEtAK013
	 IkssdCWFCR0cvzuJcMJaCn5prqg3leMDPg8SvPrJy0agO3ZWKZFh/vIEcUWIMAMFX0bD8
	 HCeVE8e/jja2U92Ym73LaMGmP0hR60P+fQSetemWB/OdEb9o3YpQUpFhUF2mtwyA96g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=foss.st.com;
	spf=pass smtp.mailfrom=foss.st.com;
	dkim=pass header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b="l+QSM/Gn";
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.84.0
Received: from DB3PR0202CU003.outbound.protection.outlook.com (mail-northeuropeazon11010000.outbound.protection.outlook.com [52.101.84.0])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 58EAD60A382A;
	Fri, 18 Dec 2026 17:20:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 58EAD60A382A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=foss.st.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=foss.st.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=l+QSM/Gn
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=M5Wm9PtItStoclIzdmhjUjRkgQ6vmfjFsAhqOmDgWa6yirSfj2h4eyzy7W0kNs09SoZ6mTgDd/q4IKyjN1dqpJhpF4tVkiWJElk/OtxdAjFTggBVB3vHhQMgWBo1kuix3dL2N8E8RPWuEUsiTOxUecDjpYa/Loq1Lr4Fm8p02RTLG7RHZO2N/xsZ1N6Cph2k+BpjDntXkUpd1LuQbtgXEPIHLtYmKau7nWDJGSW0qkQspNLAAWL/di9GORdw4XfbCE0hWG4fA6yfU8mDHa/0GQYzjxoOkKlYYVrR3O0vWJpdVJb9WTMgHCvxKfE036ZQA/rO69inaw/cItvQ3/Yycw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=p9+yvhkPn5tVbJP+9FVOhIDVROSQK3u5UVvxCbXsgRQ=;
 b=huzwxP3kUrTRGOKzTyvMZqFNS2anbIB+uIl2jFYODGVXnWBNOTd2KqG02QMMDYX1J21yCl5E3gr/h52PeScwfuwbXy/M0ZfwdPUlrgRzVVUMnURH6n+t6HvtuuZPBdHusteBjMZ3Fsxod4bTJo8SsyWqcJE/0xeCWajEETtNJpAfEkSxBAtpbpvV9ltTq7BQZ7NYN3bGtm5XWdTHJst1rnnaKrrYRjaq/oLJfYrBz7arMuwAiyerRweeYQeJA7AHTU7XHHnyDbyEFMcyGN2jUPowB4fXJN6NOO1qzs7TrAq9BeMoTMK/uCJgg73Usya1ZsxkoBf4RWIhbLbXUm2rPg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=fail (sender ip is
 164.130.1.59) smtp.rcpttodomain=linaro.org smtp.mailfrom=foss.st.com;
 dmarc=fail (p=none sp=none pct=100) action=none header.from=foss.st.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=foss.st.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=p9+yvhkPn5tVbJP+9FVOhIDVROSQK3u5UVvxCbXsgRQ=;
 b=l+QSM/GnUwuVlySqHr/FoIynocUipE53tXu4spN5FFSSY6NEA6P5+NDQV+96armX92sx0wMU53x92DkBc8OcOi0n/rZLRwGsruf6dg52AVqXVSmDc2HuAUEh1sLNUO2VO+I5coep0XvmqKtMDB2oBVlfyjeKty+Ju8l0Q/tbSLqYohtDcS4Inkr1L3ugPE0BH1U1YFprY9pnCOUBAhN1hFus8AlS+XKt68xAxUESo3q09fC1MKJ/iYSnl5H5tvtSR4bPB5Ek9JhmF3Az1ME0mfGqoJqSCdqHaOfITeTLv7+j/CUlAtO9N9aPfKlsfMR6qKHgi8wdU4Rs5dI0TAPpIA==
Received: from ZR0P278CA0049.CHEP278.PROD.OUTLOOK.COM (2603:10a6:910:1d::18)
 by AS8PR10MB6993.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:20b:5a4::10) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.10; Fri, 18 Dec
 2026 17:20:35 +0000
Received: from ZR1PEPF0000E6B1.eurprd05.prod.outlook.com
 (2603:10a6:910:1d:cafe::50) by ZR0P278CA0049.outlook.office365.com
 (2603:10a6:910:1d::18) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Fri,
 18 Dec 2026 17:20:35 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=fail (sender IP
 is 164.130.1.59) smtp.mailfrom=foss.st.com; dkim=none (message not signed)
 header.d=none;dmarc=fail action=none header.from=foss.st.com;
Received-SPF: Fail (protection.outlook.com: domain of foss.st.com does not
 designate 164.130.1.59 as permitted sender) receiver=protection.outlook.com;
 client-ip=164.130.1.59; helo=smtpO365.st.com;
Received: from smtpO365.st.com (164.130.1.59) by
 ZR1PEPF0000E6B1.mail.protection.outlook.com (10.167.241.88) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Fri, 18 Dec 2026 17:20:35 +0000
Received: from STKDAG1NODE2.st.com (10.75.128.133) by smtpo365.st.com
 (10.250.44.71) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Fri, 18 Dec
 2026 18:21:59 +0100
Received: from [10.48.87.127] (10.48.87.127) by STKDAG1NODE2.st.com
 (10.75.128.133) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Fri, 18 Dec
 2026 18:20:33 +0100
Message-ID: <60a77ebf-4d3f-4028-a8c1-c03b4b1794ee@foss.st.com>
Date: Fri, 18 Dec 2026 18:20:33 +0100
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
Subject: Re: [PATCH v24 4/6] remoteproc: Add TEE support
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
 <20261211-rproc_tee_v23-b4-v24-4-d447103b16aa@foss.st.com>
 <ayFhesJ3wl-nGzuI@p14s> <8d195f23-c002-4d04-acfe-777ee62429de@foss.st.com>
 <ayQSUHcux-_pezRY@p14s> <ayVWhMZf_WBgkRZX@p14s>
Content-Language: en-US
From: Arnaud POULIQUEN <arnaud.pouliquen@foss.st.com>
In-Reply-To: <ayVWhMZf_WBgkRZX@p14s>
Content-Type: text/plain; charset="UTF-8"; format=flowed
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: STKCAS1NODE1.st.com (10.75.128.134) To STKDAG1NODE2.st.com
 (10.75.128.133)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: ZR1PEPF0000E6B1:EE_|AS8PR10MB6993:EE_
X-MS-Office365-Filtering-Correlation-Id: 8c8451bc-3c73-40a5-fd14-08df5d2b3a47
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|7416014|376014|1800799024|36860700016|23010399003|82310400026|18002099003|22082099003|10067099003|261028144727099003|261022113327099003|261022115727099003|261021135927099003|261021130227099003|261026135527099003|261102123227099003|261022075727099003|261021133027099003|261021123027099003|261102130727099003|261021121427099003|261022105027099003|261026121527099003|261026130827099003|261026140227099003|261009223027099003|261009221727099003|261009223327099003|261009220027099003|261009221227099003|6133799003|56012099006|4143699003|11063799006|5023799004|13003099007|3023799007;
X-Microsoft-Antispam-Message-Info:
	PnRNnAUq6NpKmtjraQJI53vheB+w5hBQXPxaTBkIZPsmHBTUPX44mmd9QF2kUEDuGeIvoIySeXdypw49xd2nUU/J2w1VMAAoHF6KsdVDablyuMFQNa9pSHCf4SQCfePetutjJzuNWS23eSou18cW903uKO64cSoBk+MSZvTaV4k5y8gf3OyqEBo9xCEB2XH/QV3oScbd+Ui9+3vAbPN/bKaK/x6dal4t8BxrzLlKBCPEDu+b9UpXQvUMzDBEKLmXLEcQRlJJ7bNSmGlJzo7WK/P8aWiasXRZ9Ta0+7yPo5+L5g9FsAXnUqViC/NvcZpKKKjewGYg+IRCc0AFBN7C7BWfg7A83EwMwm9JQmr7nn+jIMzY9LGdB++zEhK0zBQe0Cqr+rd3Y4yRqhpSzGoCrzIYCJ8mPQRU6/+QajP8rmzfIG/lQV9N7ATB9L5fQ+to+T2KQNWL+DdKs5BYt+fUdAoSaINK0RWpwoeVSW59Ta498Y/nZuFGCxzeXEdJ2RCj64AVUhyLMuNjnRRCFbkgqsZdkA+75YfTTpdyiwFONhTOuIRz7nVIS9crFGA09Xykj4XLaPKeuZCGXAUp82NbanznN3jdk7zkh1G+0XCivgmjwXA4gIopw6EvJnEXLXF0+Ygubjl3xAahQPPxXHi4UQ==
X-Forefront-Antispam-Report:
	CIP:164.130.1.59;CTRY:IT;LANG:en;SCL:1;SRV:;IPV:CAL;SFV:NSPM;H:smtpO365.st.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(7416014)(376014)(1800799024)(36860700016)(23010399003)(82310400026)(18002099003)(22082099003)(10067099003)(261028144727099003)(261022113327099003)(261022115727099003)(261021135927099003)(261021130227099003)(261026135527099003)(261102123227099003)(261022075727099003)(261021133027099003)(261021123027099003)(261102130727099003)(261021121427099003)(261022105027099003)(261026121527099003)(261026130827099003)(261026140227099003)(261009223027099003)(261009221727099003)(261009223327099003)(261009220027099003)(261009221227099003)(6133799003)(56012099006)(4143699003)(11063799006)(5023799004)(13003099007)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	b+HK/GHjJSUsX7QtDJUVMRgWPRu/smopAH4bNTT6M6jlLp8yNy8YsZO97b/u/dvZMUBPzGhqQjhMUUWqQmHWiDq+l1cJykDGpiK0ixnHcWxTUH4Kb5Iq5ouc30eZB0sW75H3Q4SdGrhUmazj5W9s9AQ6MtHuIW5f4eM+jCjnsSP4IHjgy4aD+koOPi8XOp8Rxp+RhGmCdzxq96N0k3ZTynP1osCUGWhjbG9QQb8fdu92fWhj7tSN0Bw/RHqlKyDOxOBO/8Rj9fEXPD/d+pXOJoUrMtC5RW6s2n1pqilSFko+ag1YgytD1WfO0YEcDHD4SiSqMHvP8siLv9PBmPRZwialjQQa+EcVD84SeSYXuPKQNM/w35Y3tZCYsQdhImeLe98fTjhYtBuDDspkzUDVkEWp+79nR79PA0u1M18VopyH3aGAHq9oZCiYnch9ZKtV
X-OriginatorOrg: foss.st.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 17:20:35.2349
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 8c8451bc-3c73-40a5-fd14-08df5d2b3a47
X-MS-Exchange-CrossTenant-Id: 75e027c9-20d5-47d5-b82f-77d7cd041e8f
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=75e027c9-20d5-47d5-b82f-77d7cd041e8f;Ip=[164.130.1.59];Helo=[smtpO365.st.com]
X-MS-Exchange-CrossTenant-AuthSource:
	ZR1PEPF0000E6B1.eurprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AS8PR10MB6993



On 12/18/26 16:51, Mathieu Poirier wrote:
> On Thu, Dec 17, 2026 at 10:48:16AM -0600, Mathieu Poirier wrote:
>> On Wed, Dec 16, 2026 at 04:39:02PM +0100, Arnaud POULIQUEN wrote:
>>> On 12/15/26 16:49, Mathieu Poirier wrote:
>>>> On Fri, Dec 11, 2026 at 02:51:54PM +0100, Arnaud Pouliquen wrote:
>>>>> Add a remoteproc TEE (Trusted Execution Environment) driver that will be
>>>>> probed by the TEE bus. If the associated Trusted application is supported
>>>>> on the secure part, this driver offers a client interface to load firmware
>>>>> by the secure part.
>>>>> This firmware could be authenticated by the secure trusted application.
>>>>>
>>>>> A specificity of the implementation is that the firmware has to be
>>>>> authenticated and optionally decrypted to access the resource table.
>>>>>
>>>>> Consequently, the boot sequence is:
>>>>>
>>>>> 1) rproc_parse_fw --> rproc_tee_parse_fw
>>>>>      remoteproc TEE:
>>>>>      - Requests the TEE application to authenticate and load the firmware
>>>>>        in the remote processor memories.
>>>>>      - Requests the TEE application for the address of the resource table.
>>>>>      - Creates a copy of the resource table stored in rproc->cached_table.
>>>>>
>>>>> 2) rproc_load_segments --> rproc_tee_load_fw
>>>>>      remoteproc TEE:
>>>>>      - Requests the TEE application to load the firmware. Nothing is done
>>>>>        at the TEE application as the firmware is already loaded.
>>>>>      - In case of recovery, the TEE application has to reload the firmware.
>>>>>
>>>>> 3) rproc_tee_find_loaded_rsc_table
>>>>>      remoteproc TEE requests the TEE application for the address of the
>>>>>      resource table.
>>>>>
>>>>> 4) rproc_start --> rproc_tee_start
>>>>>      - Requests the TEE application to start the remote processor.
>>>>>
>>>>> The shutdown sequence is:
>>>>>
>>>>> 5) rproc_stop --> rproc_tee_stop
>>>>>      - Requests the TEE application to stop the remote processor.
>>>>>
>>>>> 6) rproc_tee_release_fw
>>>>>      This function is used to request the TEE application to perform actions
>>>>>      to return to the initial state on stop or on error during the boot
>>>>>      sequence.
>>>>>
>>>>> Signed-off-by: Arnaud Pouliquen <arnaud.pouliquen@foss.st.com>
>>>>> ---
>>>>> Version 23 updates:
>>>>> - Drop the TA-UUID compatible node: the TA is discovered on the TEE bus
>>>>>     by UUID only, and st,rproc-tee now references the linaro,optee-tz node.
>>>>>     rproc_tee_register() checks the phandle target compatible instead of
>>>>>     comparing it with an of_node attached to the TEE client device.
>>>>> - Remove uuid_to_str(), of_find_compatible_node() and
>>>>>     device_add_of_node()/device_remove_of_node().
>>>>> - rproc_add() is now called without ctx_lock (deadlock with auto-boot)
>>>>> - teardown paths use mutex_lock()
>>>>> - rproc_tee_unregister() always calls rproc_del()
>>>>> - backend removal under ctx_lock, with sessions closed the resource-table
>>>>>     address and size are checked
>>>>> - REMOTEPROC_TEE is now tristate
>>>>> - rproc_tee_pa_to_da() is removed (no more used since v22).
>>>>>
>>>>> Version 22 updates:
>>>>> - Revert to version 19, as the st,stm32-rproc-tee compatible has been
>>>>>     rejected. As a consequence, we cannot have a rproc_stm32-tee.c driver
>>>>>     and must reuse the rproc_stm32.c driver.
>>>>> - Protect rproc_to_trproc() with lockdep_assert_held().
>>>>>
>>>>> Version 21 updates:
>>>>> - introduce uuid_to_str() to comput the compatible from the TEE UUID
>>>>> - update rproc_tee_register() to provide phandle referenced in the
>>>>>     remoteproc driver client.
>>>>> - use device_link_add() to link the remoteproc driver client.
>>>>>
>>>>> Version 20 updates:
>>>>> - rework probe. the remoteproc-tee now probe the remoteproc devices
>>>>>     defined in device tree as child.
>>>>>     - creation of rproc-service-80a4c275-0a47-4905-8285-1486a9771a08 compatible
>>>>>     - use of of_find_compatible_node() to find node in DT
>>>>>     - use of of_platform_populate() to probe remoteproc devices
>>>>> - remove device_link_add() as now managed by of_platform_populate)
>>>>> - add "auto_boot" parameter in rproc_tee_register()
>>>>> - rename TA_RPROC_FW_CMD_* TEE CMD in  TA_RPROC_CMD_* command
>>>>> - use of DEFINE_MUTEX
>>>>>
>>>>> Version 19 updates:
>>>>> - rework/fix function headers
>>>>> - use memremap instead of ioremap for the resource table.
>>>>> - realign comments to 80 chars limit, with few exceptions for readability
>>>>> - replace spinlock by mutex and and protect APIs from concurrent access
>>>>> - add support of 64-bit address in rproc_tee_get_loaded_rsc_table()
>>>>> - update copyright year
>>>>>
>>>>> Version 18 updates
>>>>> Fix warning:
>>>>> warning: EXPORT_SYMBOL() is used, but #include <linux/export.h> is missing
>>>>> ---
>>>>>    drivers/remoteproc/Kconfig          |  11 +
>>>>>    drivers/remoteproc/Makefile         |   1 +
>>>>>    drivers/remoteproc/remoteproc_tee.c | 773 ++++++++++++++++++++++++++++++++++++
>>>>>    include/linux/remoteproc_tee.h      |  88 ++++
>>>>>    4 files changed, 873 insertions(+)
>>>>>
>>>>> diff --git a/drivers/remoteproc/Kconfig b/drivers/remoteproc/Kconfig
>>>>> index 70dec8c3fe4e..dfab4fb2c5ee 100644
>>>>> --- a/drivers/remoteproc/Kconfig
>>>>> +++ b/drivers/remoteproc/Kconfig
>>>>> @@ -32,6 +32,16 @@ config AMD_MBV_BRAM_REMOTEPROC
>>>>>    	  If unsure, say N.
>>>>> +config REMOTEPROC_TEE
>>>>> +	tristate "Remoteproc support by a TEE application"
>>>>
>>>> "Remoteproc lifecycle handled by a TEE application"
>>>>
>>>>> +	depends on OPTEE
>>>>> +	help
>>>>> +	  Support a remote processor that is managed by an application running in a Trusted
>>>>
>>>> "Support for a remote..."
>>>>
>>>>> +	  Execution Environment (TEE). This application is responsible for loading the remote
>>>>> +	  processor firmware image and managing its lifecycle.
>>>>> +
>>>>> +	  It's safe to say N if the remote processor is not managed by a TEE.
>>>>> +
>>>>>    config IMX_REMOTEPROC
>>>>>    	tristate "i.MX remoteproc support"
>>>>>    	depends on ARCH_MXC
>>>>> @@ -326,6 +336,7 @@ config ST_SLIM_REMOTEPROC
>>>>>    config STM32_RPROC
>>>>>    	tristate "STM32 remoteproc support"
>>>>>    	depends on ARCH_STM32 || COMPILE_TEST
>>>>> +	depends on REMOTEPROC_TEE || !REMOTEPROC_TEE
>>>>>    	select MAILBOX
>>>>>    	help
>>>>>    	  Say y here to support STM32 MCU processors via the
>>>>> diff --git a/drivers/remoteproc/Makefile b/drivers/remoteproc/Makefile
>>>>> index 689686de0d41..fb72038d0274 100644
>>>>> --- a/drivers/remoteproc/Makefile
>>>>> +++ b/drivers/remoteproc/Makefile
>>>>> @@ -11,6 +11,7 @@ remoteproc-y				+= remoteproc_sysfs.o
>>>>>    remoteproc-y				+= remoteproc_virtio.o
>>>>>    remoteproc-y				+= remoteproc_elf_loader.o
>>>>>    obj-$(CONFIG_REMOTEPROC_CDEV)		+= remoteproc_cdev.o
>>>>> +obj-$(CONFIG_REMOTEPROC_TEE)		+= remoteproc_tee.o
>>>>>    obj-$(CONFIG_AMD_MBV_BRAM_REMOTEPROC)	+= amd_mbv_bram_rproc.o
>>>>>    obj-$(CONFIG_IMX_REMOTEPROC)		+= imx_rproc.o
>>>>>    obj-$(CONFIG_IMX_DSP_REMOTEPROC)	+= imx_dsp_rproc.o
>>>>> diff --git a/drivers/remoteproc/remoteproc_tee.c b/drivers/remoteproc/remoteproc_tee.c
>>>>> new file mode 100644
>>>>> index 000000000000..a9e9cdb7f657
>>>>> --- /dev/null
>>>>> +++ b/drivers/remoteproc/remoteproc_tee.c
>>>>> @@ -0,0 +1,773 @@
>>>>> +// SPDX-License-Identifier: GPL-2.0-or-later
>>>>> +/*
>>>>> + * Copyright (C) STMicroelectronics 2025
>>>>> + * Author: Arnaud Pouliquen <arnaud.pouliquen@foss.st.com>
>>>>> + */
>>>>> +
>>>>> +#include <linux/firmware.h>
>>>>> +#include <linux/io.h>
>>>>> +#include <linux/module.h>
>>>>> +#include <linux/of.h>
>>>>> +#include <linux/mutex.h>
>>>>> +#include <linux/remoteproc.h>
>>>>> +#include <linux/remoteproc_tee.h>
>>>>> +#include <linux/slab.h>
>>>>> +#include <linux/tee_drv.h>
>>>>> +
>>>>> +#include "remoteproc_internal.h"
>>>>> +
>>>>> +#define MAX_TEE_PARAM_ARRAY_MEMBER	4
>>>>> +
>>>>> +/*
>>>>> + * Authentication and load of the firmware image in the remote processor
>>>>> + * memories by the TEE. After this step the firmware is installed in destination
>>>>> + * memories, which can then be locked to prevent access by Linux.
>>>>> + *
>>>>> + * [in]  params[0].value.a: remote processor identifier
>>>>> + * [in]  params[1].memref:  buffer containing a temporary copy of the signed
>>>>> + *			    image to load.
>>>>> + */
>>>>> +#define TA_RPROC_CMD_LOAD_FW		1
>>>>> +
>>>>> +/*
>>>>> + * Start the remote processor by the TEE
>>>>> + *
>>>>> + * [in]  params[0].value.a: remote processor identifier
>>>>> + */
>>>>> +#define TA_RPROC_CMD_START		2
>>>>> +
>>>>> +/*
>>>>> + * Stop the remote processor by the TEE
>>>>> + *
>>>>> + * [in]  params[0].value.a: remote processor identifier
>>>>> + */
>>>>> +#define TA_RPROC_CMD_STOP		3
>>>>> +
>>>>> +/*
>>>>> + * Return the address of the resource table, or 0 if not found.
>>>>> + *
>>>>> + * [in]  params[0].value.a: remote processor identifier
>>>>> + * [out] params[1].value.a: 32bit LSB resource table memory address
>>>>> + * [out] params[1].value.b: 32bit MSB resource table memory address
>>>>> + * [out] params[2].value.a: 32bit LSB resource table memory size
>>>>> + * [out] params[2].value.b: 32bit MSB resource table memory size
>>>>> + */
>>>>> +#define TA_RPROC_CMD_GET_RSC_TABLE	4
>>>>> +
>>>>> +/*
>>>>> + * Release remote processor firmware images and associated resources.
>>>>> + * This command should be used in case an error occurs between the loading of
>>>>> + * the firmware images (TA_RPROC_CMD_LOAD_FW) and the starting of the remote
>>>>> + * processor (TA_RPROC_CMD_START) or after stopping the remote processor
>>>>> + * to release associated resources (TA_RPROC_CMD_STOP).
>>>>> + *
>>>>> + * [in]  params[0].value.a: remote processor identifier
>>>>> + */
>>>>> +#define TA_RPROC_CMD_RELEASE_FW		6
>>>>> +
>>>>> +/**
>>>>> + * struct rproc_tee_context - Global TEE backend context
>>>>> + * @rproc_list: List of registered TEE-backed remoteprocs
>>>>> + * @tee_ctx:    TEE context handle
>>>>> + * @dev:        TEE client device
>>>>> + */
>>>>> +struct rproc_tee_context {
>>>>> +	struct list_head	rproc_list;
>>>>> +	struct tee_context	*tee_ctx;
>>>>> +	struct device		*dev;
>>>>> +};
>>>>> +
>>>>> +/**
>>>>> + * struct rproc_tee - TEE remoteproc structure
>>>>> + * @node:       Reference in global list
>>>>> + * @rproc:      Remoteproc reference
>>>>> + * @rproc_id:   remote processor identifier
>>>>> + * @session_id: TEE session identifier
>>>>> + * @session_open: true until the TEE session is closed
>>>>> + */
>>>>> +struct rproc_tee {
>>>>> +	struct list_head node;
>>>>> +	struct rproc *rproc;
>>>>> +	u32 rproc_id;
>>>>> +	u32 session_id;
>>>>> +	bool session_open;
>>>>> +};
>>>>
>>>> This structure needs to be renamed to "rproc_tee_interface" and added as a
>>>> pointer to struct rproc.  Something like:
>>>>
>>>> struct rproc {
>>>>           ...
>>>>           rproc_tee_interface *tee_interface;
>>>>           ...
>>>>           ...
>>>> };
>>>
>>> This was the design up to v15: struct rproc had a pointer to the
>>> TEE context.
>>>
>>> Bjorn asked for it to be removed in his v15 review [1]:
>>>
>>>    "TEE is just one specific remoteproc implementation, why does it need
>>>     to infest the core data structure? Do you want a stm32_rproc here as
>>>     well?"
>>>
>>> So since v16 [2], struct rproc has had no TEE-specific field, and the
>>> per-rproc TEE context (including the TEE phandle and remote processor
>>> identifier) is private to remoteproc_tee.c.
>>>
>>
>> Thanks for the background information.
>>   
>>>
>>> I am aligned with Bjorn here; we should avoid this dependency.
>>>
>>> Do you see any blocker to keeping it this way?
>>>
>>
>> No
>>
>>> If we do not change that, is the "rproc_tee_interface" renaming still
>>> valid?”
>>>
>>
>> To me this whole file is about "interfacing" with the TEE world.  @rproc_id,
>> @session_id and @session_open are needed to interface with the TEE world.  It is
>> not mandatory to rename the structure but I think it would add clarity.
>>
>> And now that I'm taking a second look at the structure, is @session_open needed?
>> Could a @session_id different than '0' acheive the same result?
>>
>>>
>>> [1] https://lore.kernel.org/linux-remoteproc/6fufphs3ajlc7htj74qus6gifdd4yd64l5yjn2zyjrtdezoe4f@cqbbzg63acv4/
>>> [2] https://lore.kernel.org/linux-remoteproc/yvax326sikpqkaygfldunjpziwwlwccfzmi6r5ikaqoyvfvama@w7kifjv5yt47/
>>>
>>>>
>>>> Moreover, I suggest moving tee_phandle from stm32_rproc to struct
>>>> rproc_tee_interface.
>>>
>>> i'm not sure that it make sense here. The remoteproc_tee driver does
>>> not need it, and the structure is private so the rproc_stm32 driver
>>> has no access to the structure.
>>> What I propose for v25 is to replace tee_phandle in stm32_rproc by a bolean
>>> such as "tee_mode".
>>>
>>> Does is seems ok to you?
>>
>> The reason behind suggesting the above, and the integration of struct
>> rproc_tee_interface into struct rproc, was to get rid of rproc_tee_register().
>> I really don't like how a platform driver has to call rproc_add() when dealing
>> with a non-secure lifecycle and rproc_tee_register() otherwise.  My goal was to
>> call rproc_add() and let the core deal with the specifics.
>>
>> I'm also fine with not proceeding that way.  But I would like to see rproc_add()
>> coming out of rproc_tee_register(), simply call both from the platform driver.
>> And since rproc_tee_register() opens a session with the TEE, I suggest renaming
>> it rproc_tee_open_session().
> 
> And thinking about this further, the comment in rproc_fw_boot() [1] is very
> enlightening, i.e, "Prepare rproc for firmware loading if needed".  If we call
> rproc_tee_open_session() from stm32_rproc_tee_prepare(), we don't have to call
> it before rproc_add().  That way we get rid of a clumsy first step and the extra
> steps associated with interfacing with a TEE naturally integrate to the current
> remote processor flow.
> 
> [1]. https://elixir.bootlin.com/linux/v7.4-rc2/source/drivers/remoteproc/remoteproc_core.c#L1399

It seems like a very interesting approach on paper.

The main limitation is that we would no longer benefit from deferred 
probing and
devlink.

In such case I propose to add add something like this in stm32_rproc_probe()

struct platform_device *tee_pdev;
bool bound;

tee_pdev = of_find_device_by_node(ddata->tee_phandle.np);
if (!tee_pdev)
     return -EPROBE_DEFER;			/* device not created yet */

bound = device_is_bound(&tee_pdev->dev);	/* driver probed? */
put_device(&tee_pdev->dev);
if (!bound)
     return -EPROBE_DEFER;
I will test this for v25 ( I need also to determine impact on the devlink)
Thanks,
Arnaud

> 
> 
>>
>> Enacting the above, along with proper cleanup, is a noble goal for v25.
>>
>>>
>>> Thanks,
>>> Arnaud
>>>>
>>>>> +
>>>>> +static struct rproc_tee_context rproc_tee_ctx = {
>>>>> +	.rproc_list = LIST_HEAD_INIT(rproc_tee_ctx.rproc_list),
>>>>> +};
>>>>> +
>>>>> +static DEFINE_MUTEX(ctx_lock); /* Protects concurrent manipulations of the rproc_tee_ctx*/
>>>>> +
>>>>> +static struct rproc_tee *rproc_to_trproc(struct rproc *rproc)
>>>>> +{
>>>>> +	struct rproc_tee *trproc;
>>>>> +
>>>>> +	lockdep_assert_held(&ctx_lock);
>>>>> +
>>>>> +	list_for_each_entry(trproc, &rproc_tee_ctx.rproc_list, node) {
>>>>> +		if (trproc->rproc == rproc)
>>>>> +			return trproc;
>>>>> +	}
>>>>> +
>>>>> +	return NULL;
>>>>> +}
>>>>> +
>>>>> +static void rproc_tee_prepare_args(struct rproc_tee *trproc, int cmd,
>>>>> +				   struct tee_ioctl_invoke_arg *arg,
>>>>> +				   struct tee_param *param,
>>>>> +				   unsigned int num_params)
>>>>> +{
>>>>> +	memset(arg, 0, sizeof(*arg));
>>>>> +	memset(param, 0, MAX_TEE_PARAM_ARRAY_MEMBER * sizeof(*param));
>>>>> +
>>>>> +	arg->func = cmd;
>>>>> +	arg->session = trproc->session_id;
>>>>> +	arg->num_params = num_params + 1;
>>>>> +
>>>>> +	param[0] = (struct tee_param) {
>>>>> +		.attr = TEE_IOCTL_PARAM_ATTR_TYPE_VALUE_INPUT,
>>>>> +		.u.value.a = trproc->rproc_id,
>>>>> +	};
>>>>> +}
>>>>> +
>>>>> +static int rproc_tee_sanity_check(struct device_node *tee_np)
>>>>> +{
>>>>> +	/* Only OP-TEE implements the remoteproc TA today */
>>>>> +	if (!of_device_is_compatible(tee_np, "linaro,optee-tz"))
>>>>> +		return -EINVAL;
>>>>> +
>>>>> +	/* Backend not probed yet */
>>>>> +	if (!rproc_tee_ctx.dev)
>>>>> +		return -EPROBE_DEFER;
>>>>> +
>>>>> +	return 0;
>>>>> +}
>>>>> +
>>>>> +/**
>>>>> + * rproc_tee_release_fw() - Release the firmware for a TEE-based remote processor
>>>>> + * @rproc: Pointer to the struct rproc representing the remote processor
>>>>> + *
>>>>> + * This function invokes the TA_RPROC_CMD_RELEASE_FW TEE client function to
>>>>> + * release the firmware. It should only be called when the remoteproc state is
>>>>> + * RPROC_OFFLINE or RPROC_DETACHED. The function requests the TEE remoteproc
>>>>> + * application to release the firmware loaded by rproc_tee_load_fw().
>>>>> + * If the firmware release is skipped, the TA would keep the previous firmware
>>>>> + * loaded.
>>>>> + *
>>>>> + * The request is ignored if the rproc state is RPROC_DETACHED as the remote
>>>>> + * processor is still running.
>>>>> + */
>>>>> +void rproc_tee_release_fw(struct rproc *rproc)
>>>>> +{
>>>>> +	struct tee_param param[MAX_TEE_PARAM_ARRAY_MEMBER];
>>>>> +	struct rproc_tee *trproc;
>>>>> +	struct tee_ioctl_invoke_arg arg;
>>>>> +	int ret;
>>>>> +
>>>>> +	mutex_lock(&ctx_lock);
>>>>> +	if (!rproc_tee_ctx.dev) {
>>>>> +		dev_err(&rproc->dev, "no device available\n");
>>>>> +		goto out;
>>>>> +	}
>>>>> +
>>>>> +	trproc = rproc_to_trproc(rproc);
>>>>> +	if (!trproc) {
>>>>> +		dev_err(rproc_tee_ctx.dev, "no trproc available\n");
>>>>> +		goto out;
>>>>> +	}
>>>>> +
>>>>> +	/*
>>>>> +	 * If the remote processor state is RPROC_DETACHED, just ignore the
>>>>> +	 * request, as the remote processor is still running.
>>>>> +	 */
>>>>> +	if (rproc->state == RPROC_DETACHED)
>>>>> +		goto out;
>>>>> +
>>>>> +	if (rproc->state != RPROC_OFFLINE) {
>>>>> +		dev_err(rproc_tee_ctx.dev, "unexpected rproc state: %d\n", rproc->state);
>>>>> +		goto out;
>>>>> +	}
>>>>> +
>>>>> +	rproc_tee_prepare_args(trproc, TA_RPROC_CMD_RELEASE_FW, &arg, param, 0);
>>>>> +
>>>>> +	ret = tee_client_invoke_func(rproc_tee_ctx.tee_ctx, &arg, param);
>>>>> +	if (ret < 0 || arg.ret != 0) {
>>>>> +		dev_err(rproc_tee_ctx.dev,
>>>>> +			"TA_RPROC_CMD_RELEASE_FW invoke failed TEE err: %#x, ret:%d\n",
>>>>> +			arg.ret, ret);
>>>>> +	}
>>>>> +
>>>>> +out:
>>>>> +	mutex_unlock(&ctx_lock);
>>>>> +}
>>>>> +EXPORT_SYMBOL_GPL(rproc_tee_release_fw);
>>>>> +
>>>>> +/**
>>>>> + * rproc_tee_load_fw() - Load firmware from TEE application
>>>>> + * @rproc: Pointer to the struct rproc representing the remote processor
>>>>> + * @fw: Pointer to the firmware structure containing the firmware data and size
>>>>> + *
>>>>> + * This function invokes the TA_RPROC_CMD_LOAD_FW TEE client function to load
>>>>> + * the firmware. It registers the fw->data as a shared memory region with the
>>>>> + * TEE, and requests the TEE to load the firmware. This function can be called
>>>>> + * twice during the remote processor boot: first by rproc_tee_parse_fw() to
>>>>> + * access the resource table, then through the rproc load() operation. The
>>>>> + * TEE application ignores the second request if the firmware is already
>>>>> + * loaded.
>>>>> + *
>>>>> + * Return: 0 on success, or an error code on failure
>>>>> + */
>>>>> +int rproc_tee_load_fw(struct rproc *rproc, const struct firmware *fw)
>>>>> +{
>>>>> +	struct tee_param param[MAX_TEE_PARAM_ARRAY_MEMBER];
>>>>> +	struct rproc_tee *trproc;
>>>>> +	struct tee_ioctl_invoke_arg arg;
>>>>> +	struct tee_shm *fw_shm;
>>>>> +	int ret;
>>>>> +
>>>>> +	ret = mutex_lock_interruptible(&ctx_lock);
>>>>> +	if (ret)
>>>>> +		return ret;
>>>>> +
>>>>> +	if (!rproc_tee_ctx.dev) {
>>>>> +		ret = -ENODEV;
>>>>> +		goto out;
>>>>> +	}
>>>>> +
>>>>> +	trproc = rproc_to_trproc(rproc);
>>>>> +	if (!trproc) {
>>>>> +		ret = -EINVAL;
>>>>> +		goto out;
>>>>> +	}
>>>>> +
>>>>> +	fw_shm = tee_shm_register_kernel_buf(rproc_tee_ctx.tee_ctx, (void *)fw->data, fw->size);
>>>>> +	if (IS_ERR(fw_shm)) {
>>>>> +		ret = PTR_ERR(fw_shm);
>>>>> +		goto out;
>>>>> +	}
>>>>> +
>>>>> +	rproc_tee_prepare_args(trproc, TA_RPROC_CMD_LOAD_FW, &arg, param, 1);
>>>>> +
>>>>> +	/* Provide the address of the firmware image */
>>>>> +	param[1] = (struct tee_param) {
>>>>> +		.attr = TEE_IOCTL_PARAM_ATTR_TYPE_MEMREF_INPUT,
>>>>> +		.u.memref = {
>>>>> +			.shm = fw_shm,
>>>>> +			.size = fw->size,
>>>>> +			.shm_offs = 0,
>>>>> +		},
>>>>> +	};
>>>>> +
>>>>> +	ret = tee_client_invoke_func(rproc_tee_ctx.tee_ctx, &arg, param);
>>>>> +	if (ret < 0 || arg.ret != 0) {
>>>>> +		dev_err(rproc_tee_ctx.dev,
>>>>> +			"TA_RPROC_CMD_LOAD_FW invoke failed TEE err: %#x, ret:%d\n",
>>>>> +			arg.ret, ret);
>>>>> +		if (!ret)
>>>>> +			ret = -EIO;
>>>>> +	}
>>>>> +
>>>>> +	tee_shm_free(fw_shm);
>>>>> +
>>>>> +out:
>>>>> +	mutex_unlock(&ctx_lock);
>>>>> +	return ret;
>>>>> +}
>>>>> +EXPORT_SYMBOL_GPL(rproc_tee_load_fw);
>>>>> +
>>>>> +static int rproc_tee_get_loaded_rsc_table(struct rproc *rproc, phys_addr_t *rsc_pa,
>>>>> +					  size_t *table_sz)
>>>>> +{
>>>>> +	struct tee_param param[MAX_TEE_PARAM_ARRAY_MEMBER];
>>>>> +	struct rproc_tee *trproc;
>>>>> +	struct tee_ioctl_invoke_arg arg;
>>>>> +	u64 pa, size;
>>>>> +	int ret;
>>>>> +
>>>>> +	ret = mutex_lock_interruptible(&ctx_lock);
>>>>> +	if (ret)
>>>>> +		return ret;
>>>>> +
>>>>> +	if (!rproc_tee_ctx.dev) {
>>>>> +		ret = -ENODEV;
>>>>> +		goto out;
>>>>> +	}
>>>>> +
>>>>> +	trproc = rproc_to_trproc(rproc);
>>>>> +	if (!trproc) {
>>>>> +		ret = -EINVAL;
>>>>> +		goto out;
>>>>> +	}
>>>>> +
>>>>> +	rproc_tee_prepare_args(trproc, TA_RPROC_CMD_GET_RSC_TABLE, &arg, param, 2);
>>>>> +
>>>>> +	param[1].attr = TEE_IOCTL_PARAM_ATTR_TYPE_VALUE_OUTPUT;
>>>>> +	param[2].attr = TEE_IOCTL_PARAM_ATTR_TYPE_VALUE_OUTPUT;
>>>>> +
>>>>> +	ret = tee_client_invoke_func(rproc_tee_ctx.tee_ctx, &arg, param);
>>>>> +	if (ret < 0 || arg.ret != 0) {
>>>>> +		dev_err(rproc_tee_ctx.dev,
>>>>> +			"TA_RPROC_CMD_GET_RSC_TABLE invoke failed TEE err: %#x, ret:%d\n",
>>>>> +			arg.ret, ret);
>>>>> +		if (!ret)
>>>>> +			ret = -EIO;
>>>>> +		goto out;
>>>>> +	}
>>>>> +
>>>>> +	/* The TA returns each value as two 32-bit words (LSB in a, MSB in b) */
>>>>> +	pa = (param[1].u.value.b << 32) | lower_32_bits(param[1].u.value.a);
>>>>> +	size = (param[2].u.value.b << 32) | lower_32_bits(param[2].u.value.a);
>>>>> +
>>>>> +	if (!size) {
>>>>> +		*rsc_pa = 0;
>>>>> +		*table_sz = 0;
>>>>> +		goto out;
>>>>> +	}
>>>>> +
>>>>> +	/* Reject values the kernel cannot represent instead of truncating them */
>>>>> +	if (!rproc_u64_fit_in_size_t(size) || pa > PHYS_ADDR_MAX) {
>>>>> +		dev_err(rproc_tee_ctx.dev,
>>>>> +			"invalid resource table %#llx+%#llx\n", pa, size);
>>>>> +		ret = -EINVAL;
>>>>> +		goto out;
>>>>> +	}
>>>>> +
>>>>> +	*rsc_pa = pa;
>>>>> +	*table_sz = size;
>>>>> +
>>>>> +out:
>>>>> +	mutex_unlock(&ctx_lock);
>>>>> +	return ret;
>>>>> +}
>>>>> +
>>>>> +/**
>>>>> + * rproc_tee_parse_fw() - Get the resource table from TEE application
>>>>> + * @rproc: Pointer to the struct rproc representing the remote processor
>>>>> + * @fw: Pointer to the firmware structure containing the firmware data and size
>>>>> + *
>>>>> + * This function retrieves the loaded resource table and creates a cached_table
>>>>> + * copy. Since the firmware image is signed and potentially encrypted, the
>>>>> + * firmware must be loaded first to access the loaded resource table.
>>>>> + *
>>>>> + * Return: 0 on success, or an error code on failure
>>>>> + */
>>>>> +int rproc_tee_parse_fw(struct rproc *rproc, const struct firmware *fw)
>>>>> +{
>>>>> +	phys_addr_t rsc_table;
>>>>> +	void *rsc_va;
>>>>> +	size_t table_sz;
>>>>> +	int ret;
>>>>> +
>>>>> +	if (!rproc)
>>>>> +		return -EINVAL;
>>>>> +
>>>>> +	/* We need first to Load the firmware, to be able to get the resource table. */
>>>>> +	ret = rproc_tee_load_fw(rproc, fw);
>>>>> +	if (ret)
>>>>> +		return ret;
>>>>> +
>>>>> +	ret = rproc_tee_get_loaded_rsc_table(rproc, &rsc_table, &table_sz);
>>>>> +	if (ret)
>>>>> +		goto release_fw;
>>>>> +
>>>>> +	/* A missing resource table is valid for some firmware images. */
>>>>> +	if (!table_sz) {
>>>>> +		rproc->table_ptr = NULL;
>>>>> +		rproc->table_sz = 0;
>>>>> +		return 0;
>>>>> +	}
>>>>> +
>>>>> +	/*
>>>>> +	 * We assume here that the memory mapping is the same between the TEE
>>>>> +	 * and Linux kernel contexts. Else a new TEE remoteproc service could be
>>>>> +	 * needed to get a copy of the resource table.
>>>>> +	 */
>>>>> +	rsc_va = memremap(rsc_table, table_sz, MEMREMAP_WC);
>>>>> +	if (!rsc_va) {
>>>>> +		dev_err(rproc_tee_ctx.dev, "Unable to map memory region: %pa+%zx\n",
>>>>> +			&rsc_table, table_sz);
>>>>> +		ret = -ENOMEM;
>>>>> +		goto release_fw;
>>>>> +	}
>>>>> +
>>>>> +	/*
>>>>> +	 * Create a copy of the resource table to have the same behavior as the
>>>>> +	 * ELF loader. This cached table will be used by the remoteproc core
>>>>> +	 * after the remoteproc stops to free resources and for crash recovery
>>>>> +	 * to reapply the settings.
>>>>> +	 * The cached table will be freed by the remoteproc core.
>>>>> +	 */
>>>>> +	rproc->cached_table = kmemdup(rsc_va, table_sz, GFP_KERNEL);
>>>>> +	memunmap(rsc_va);
>>>>> +
>>>>> +	if (!rproc->cached_table) {
>>>>> +		ret = -ENOMEM;
>>>>> +		goto release_fw;
>>>>> +	}
>>>>> +
>>>>> +	rproc->table_ptr = rproc->cached_table;
>>>>> +	rproc->table_sz = table_sz;
>>>>> +
>>>>> +	return 0;
>>>>> +
>>>>> +release_fw:
>>>>> +	rproc_tee_release_fw(rproc);
>>>>> +	return ret;
>>>>> +}
>>>>> +EXPORT_SYMBOL_GPL(rproc_tee_parse_fw);
>>>>> +
>>>>> +/**
>>>>> + * rproc_tee_find_loaded_rsc_table() - Find the loaded resource table loaded by
>>>>> + *				       the TEE application
>>>>> + * @rproc: Pointer to the struct rproc representing the remote processor
>>>>> + * @fw: Pointer to the firmware structure containing the firmware data and size
>>>>> + *
>>>>> + * This function retrieves the physical address and size of the resource table
>>>>> + * loaded by the TEE application.
>>>>> + *
>>>>> + * Return: pointer to the resource table if found, or NULL if not found or size
>>>>> + * is 0
>>>>> + */
>>>>> +struct resource_table *rproc_tee_find_loaded_rsc_table(struct rproc *rproc,
>>>>> +						       const struct firmware *fw)
>>>>> +{
>>>>> +	phys_addr_t rsc_table;
>>>>> +	size_t table_sz;
>>>>> +	int ret;
>>>>> +
>>>>> +	ret = rproc_tee_get_loaded_rsc_table(rproc, &rsc_table, &table_sz);
>>>>> +	if (ret)
>>>>> +		return NULL;
>>>>> +
>>>>> +	rproc->table_sz = table_sz;
>>>>> +	if (!table_sz)
>>>>> +		return NULL;
>>>>> +
>>>>> +	/*
>>>>> +	 * At this step the memory area that contains the resource table should
>>>>> +	 * have been registered by the remote proc platform driver and allocated
>>>>> +	 * by rproc_alloc_registered_carveouts().
>>>>> +	 */
>>>>> +	return rproc_pa_to_va(rproc, rsc_table, table_sz, NULL);
>>>>> +}
>>>>> +EXPORT_SYMBOL_GPL(rproc_tee_find_loaded_rsc_table);
>>>>> +
>>>>> +/**
>>>>> + * rproc_tee_start() - Request the TEE application to start the remote processor
>>>>> + * @rproc: Pointer to the struct rproc representing the remote processor
>>>>> + *
>>>>> + * This function invokes the TA_RPROC_CMD_START command to start the remote
>>>>> + * processor.
>>>>> + *
>>>>> + * Return: 0 on success, negative errno on failure
>>>>> + */
>>>>> +int rproc_tee_start(struct rproc *rproc)
>>>>> +{
>>>>> +	struct tee_param param[MAX_TEE_PARAM_ARRAY_MEMBER];
>>>>> +	struct rproc_tee *trproc;
>>>>> +	struct tee_ioctl_invoke_arg arg;
>>>>> +	int ret;
>>>>> +
>>>>> +	ret = mutex_lock_interruptible(&ctx_lock);
>>>>> +	if (ret)
>>>>> +		return ret;
>>>>> +
>>>>> +	if (!rproc_tee_ctx.dev) {
>>>>> +		ret = -ENODEV;
>>>>> +		goto out;
>>>>> +	}
>>>>> +
>>>>> +	trproc = rproc_to_trproc(rproc);
>>>>> +	if (!trproc) {
>>>>> +		ret = -EINVAL;
>>>>> +		goto out;
>>>>> +	}
>>>>> +
>>>>> +	rproc_tee_prepare_args(trproc, TA_RPROC_CMD_START, &arg, param, 0);
>>>>> +
>>>>> +	ret = tee_client_invoke_func(rproc_tee_ctx.tee_ctx, &arg, param);
>>>>> +	if (ret < 0 || arg.ret != 0) {
>>>>> +		dev_err(rproc_tee_ctx.dev,
>>>>> +			"TA_RPROC_CMD_START invoke failed TEE err: %#x, ret:%d\n", arg.ret, ret);
>>>>> +		if (!ret)
>>>>> +			ret = -EIO;
>>>>> +	}
>>>>> +
>>>>> +out:
>>>>> +	mutex_unlock(&ctx_lock);
>>>>> +	return ret;
>>>>> +}
>>>>> +EXPORT_SYMBOL_GPL(rproc_tee_start);
>>>>> +
>>>>> +/**
>>>>> + * rproc_tee_stop() - Request the TEE application to stop the remote processor
>>>>> + * @rproc: Pointer to the struct rproc representing the remote processor
>>>>> + *
>>>>> + * This function invokes the TA_RPROC_CMD_STOP command to stop the remote
>>>>> + * processor.
>>>>> + *
>>>>> + * Return: 0 on success, negative errno on failure
>>>>> + */
>>>>> +int rproc_tee_stop(struct rproc *rproc)
>>>>> +{
>>>>> +	struct tee_param param[MAX_TEE_PARAM_ARRAY_MEMBER];
>>>>> +	struct rproc_tee *trproc;
>>>>> +	struct tee_ioctl_invoke_arg arg;
>>>>> +	int ret;
>>>>> +
>>>>> +	ret = mutex_lock_interruptible(&ctx_lock);
>>>>> +	if (ret)
>>>>> +		return ret;
>>>>> +
>>>>> +	if (!rproc_tee_ctx.dev) {
>>>>> +		ret = -ENODEV;
>>>>> +		goto out;
>>>>> +	}
>>>>> +
>>>>> +	trproc = rproc_to_trproc(rproc);
>>>>> +	if (!trproc) {
>>>>> +		ret = -EINVAL;
>>>>> +		goto out;
>>>>> +	}
>>>>> +
>>>>> +	rproc_tee_prepare_args(trproc, TA_RPROC_CMD_STOP, &arg, param, 0);
>>>>> +
>>>>> +	ret = tee_client_invoke_func(rproc_tee_ctx.tee_ctx, &arg, param);
>>>>> +	if (ret < 0 || arg.ret != 0) {
>>>>> +		dev_err(rproc_tee_ctx.dev,
>>>>> +			"TA_RPROC_CMD_STOP invoke failed TEE err: %#x, ret:%d\n", arg.ret, ret);
>>>>> +		if (!ret)
>>>>> +			ret = -EIO;
>>>>> +	}
>>>>> +
>>>>> +out:
>>>>> +	mutex_unlock(&ctx_lock);
>>>>> +	return ret;
>>>>> +}
>>>>> +EXPORT_SYMBOL_GPL(rproc_tee_stop);
>>>>> +
>>>>> +/**
>>>>> + * rproc_tee_register() - Register a remote processor controlled by the TEE application
>>>>> + * @dev: Client rproc device
>>>>> + * @rproc: Pointer to the struct rproc representing the remote processor
>>>>> + * @tee_phandle: Backend phandle args (np + 1 cell: rproc_id)
>>>>> + *
>>>>> + * The phandle must point to the TEE firmware node.
>>>>> + *
>>>>> + * Return: 0 on success or a negative error code.
>>>>> + */
>>>>> +int rproc_tee_register(struct device *dev, struct rproc *rproc,
>>>>> +		       const struct of_phandle_args *tee_phandle)
>>>>> +{
>>>>> +	struct tee_param param[MAX_TEE_PARAM_ARRAY_MEMBER];
>>>>> +	unsigned int rproc_id;
>>>>> +	struct device_node *tee_np;
>>>>> +	struct tee_ioctl_open_session_arg sess_arg;
>>>>> +	struct tee_client_device *tee_device;
>>>>> +	struct device_link *link;
>>>>> +	struct rproc_tee *trproc;
>>>>> +	int ret;
>>>>> +
>>>>> +	if (!tee_phandle || !tee_phandle->np || tee_phandle->args_count < 1)
>>>>> +		return -EINVAL;
>>>>> +
>>>>> +	rproc_id = tee_phandle->args[0];
>>>>> +	tee_np = tee_phandle->np;
>>>>> +
>>>>> +	ret = mutex_lock_interruptible(&ctx_lock);
>>>>> +	if (ret)
>>>>> +		return ret;
>>>>> +
>>>>> +	ret = rproc_tee_sanity_check(tee_np);
>>>>> +	if (ret)
>>>>> +		goto out;
>>>>> +
>>>>> +	trproc = kzalloc_obj(*trproc);
>>>>> +	if (!trproc) {
>>>>> +		ret = -ENOMEM;
>>>>> +		goto out;
>>>>> +	}
>>>>> +
>>>>> +	tee_device = to_tee_client_device(rproc_tee_ctx.dev);
>>>>> +	memset(&sess_arg, 0, sizeof(sess_arg));
>>>>> +	memcpy(sess_arg.uuid, tee_device->id.uuid.b, TEE_IOCTL_UUID_LEN);
>>>>> +
>>>>> +	sess_arg.clnt_login = TEE_IOCTL_LOGIN_REE_KERNEL;
>>>>> +	sess_arg.num_params = 1;
>>>>> +
>>>>> +	param[0] = (struct tee_param) {
>>>>> +		.attr = TEE_IOCTL_PARAM_ATTR_TYPE_VALUE_INPUT,
>>>>> +		.u.value.a = rproc_id,
>>>>> +	};
>>>>> +
>>>>> +	ret = tee_client_open_session(rproc_tee_ctx.tee_ctx, &sess_arg, param);
>>>>> +	if (ret < 0 || sess_arg.ret != 0) {
>>>>> +		dev_err(dev, "tee_client_open_session failed, err: %#x\n",
>>>>> +			sess_arg.ret);
>>>>> +		if (!ret)
>>>>> +			ret = -EINVAL;
>>>>> +		goto free_trproc;
>>>>> +	}
>>>>> +
>>>>> +	trproc->rproc_id = rproc_id;
>>>>> +	trproc->session_id = sess_arg.session;
>>>>> +	trproc->session_open = true;
>>>>> +	trproc->rproc = rproc;
>>>>> +
>>>>> +	/* Create device link between the rproc device and the TEE device */
>>>>> +	link = device_link_add(dev, rproc_tee_ctx.dev,
>>>>> +			       DL_FLAG_AUTOREMOVE_CONSUMER);
>>>>> +	if (!link) {
>>>>> +		ret = -ENOMEM;
>>>>> +		goto close_tee;
>>>>> +	}
>>>>> +
>>>>> +	list_add(&trproc->node, &rproc_tee_ctx.rproc_list);
>>>>> +	mutex_unlock(&ctx_lock);
>>>>> +
>>>>
>>>> 1) Add a new function to rproc_ops called "find_tee_phandle()" or something like
>>>> that.
>>>> 2) Allocate your specific function to rproc_ops::find_tee_phandle in
>>>> stm32_rproc.c
>>>> 3) Rename rproc_tee_register() to rproc_tee_open_session().
>>>> 4) In rproc_add(), if rproc_ops::find_tee_phandle is implemented and a valid
>>>> node is returned, allocate memory for rproc::tee_interface, and call
>>>> rproc_tee_open_session().
>>>> 5) Rename rproc_tee_unregister() to rproc_tee_close_session().
>>>> 6) In rproc_resource_cleanup(), if rproc->tee_interface is valid then call
>>>> rproc_tee_unregister().  I'm also thinking that releasing of the fw image on the
>>>> TEE side should happen in rproc_tee_unregister().
>>>>
>>>> There might be more modifications needed but starting with the above should
>>>> help.
>>>>
>>>>> +	ret = rproc_add(rproc);
>>>>> +	if (ret)
>>>>> +		goto del_trproc;
>>>>> +
>>>>> +	return 0;
>>>>> +
>>>>> +del_trproc:
>>>>> +	mutex_lock(&ctx_lock);
>>>>> +	list_del(&trproc->node);
>>>>> +close_tee:
>>>>> +	/* The backend may have been removed while ctx_lock was released */
>>>>> +	if (trproc->session_open &&
>>>>> +	    tee_client_close_session(rproc_tee_ctx.tee_ctx, trproc->session_id))
>>>>> +		dev_err(dev, "tee_client_close_session failed\n");
>>>>> +free_trproc:
>>>>> +	kfree(trproc);
>>>>> +out:
>>>>> +	mutex_unlock(&ctx_lock);
>>>>> +	return ret;
>>>>> +}
>>>>> +EXPORT_SYMBOL_GPL(rproc_tee_register);
>>>>> +
>>>>> +/**
>>>>> + * rproc_tee_unregister - Unregister a remote processor controlled by the TEE
>>>>> + *                        application.
>>>>> + * @dev: Pointer to client rproc device
>>>>> + * @rproc: Pointer to the struct rproc representing the remote processor
>>>>> + *
>>>>> + * This function unregisters a remote processor previously registered by the
>>>>> + * rproc_tee_register() function.
>>>>> + *
>>>>> + * Return: Returns 0 on success, or an error code on failure
>>>>> + */
>>>>> +int rproc_tee_unregister(struct device *dev, struct rproc *rproc)
>>>>> +{
>>>>> +	struct rproc_tee *trproc;
>>>>> +	int ret = 0;
>>>>> +
>>>>> +	/*
>>>>> +	 * Always unregister the rproc: the caller frees it afterwards. ctx_lock
>>>>> +	 * must not be held, stopping the remote processor calls the TEE ops.
>>>>> +	 */
>>>>> +	rproc_del(rproc);
>>>>> +
>>>>> +	mutex_lock(&ctx_lock);
>>>>> +
>>>>> +	trproc = rproc_to_trproc(rproc);
>>>>> +	if (!trproc) {
>>>>> +		ret = -EINVAL;
>>>>> +		goto out_unlock;
>>>>> +	}
>>>>> +
>>>>> +	/* The backend may have been removed while ctx_lock was released */
>>>>> +	if (trproc->session_open) {
>>>>> +		ret = tee_client_close_session(rproc_tee_ctx.tee_ctx,
>>>>> +					       trproc->session_id);
>>>>> +		if (ret < 0)
>>>>> +			dev_err(dev, "tee_client_close_session failed, err: %d\n",
>>>>> +				ret);
>>>>> +	}
>>>>> +
>>>>> +	list_del(&trproc->node);
>>>>> +	kfree(trproc);
>>>>> +
>>>>> +out_unlock:
>>>>> +	mutex_unlock(&ctx_lock);
>>>>> +	return ret;
>>>>> +}
>>>>> +EXPORT_SYMBOL_GPL(rproc_tee_unregister);
>>>>> +
>>>>> +static int rproc_tee_ctx_match(struct tee_ioctl_version_data *ver,
>>>>> +			       const void *data)
>>>>> +{
>>>>> +	/* Today we support only OP-TEE; could be extended to other TEEs */
>>>>> +	return ver->impl_id == TEE_IMPL_ID_OPTEE;
>>>>> +}
>>>>> +
>>>>> +static const struct tee_client_device_id rproc_tee_id_table[] = {
>>>>> +	{UUID_INIT(0x80a4c275, 0x0a47, 0x4905, 0x82, 0x85, 0x14, 0x86, 0xa9, 0x77, 0x1a, 0x08)},
>>>>> +	{ /* sentinel */ }
>>>>> +};
>>>>> +MODULE_DEVICE_TABLE(tee, rproc_tee_id_table);
>>>>> +
>>>>> +static int rproc_tee_probe(struct tee_client_device *tee_dev)
>>>>> +{
>>>>> +	struct device *dev = &tee_dev->dev;
>>>>> +	struct tee_context *tee_ctx;
>>>>> +	int ret;
>>>>> +
>>>>> +	/* Open context with TEE driver */
>>>>> +	tee_ctx = tee_client_open_context(NULL, rproc_tee_ctx_match, NULL, NULL);
>>>>> +	if (IS_ERR(tee_ctx))
>>>>> +		return PTR_ERR(tee_ctx);
>>>>> +
>>>>> +	ret = mutex_lock_interruptible(&ctx_lock);
>>>>> +	if (ret)
>>>>> +		goto close_ctx;
>>>>> +
>>>>> +	rproc_tee_ctx.dev = dev;
>>>>> +	rproc_tee_ctx.tee_ctx = tee_ctx;
>>>>> +
>>>>> +	mutex_unlock(&ctx_lock);
>>>>> +
>>>>> +	return 0;
>>>>> +
>>>>> +close_ctx:
>>>>> +	tee_client_close_context(tee_ctx);
>>>>> +	return ret;
>>>>> +}
>>>>> +
>>>>> +static void rproc_tee_remove(struct tee_client_device *tee_dev)
>>>>> +{
>>>>> +	struct rproc_tee *trproc;
>>>>> +
>>>>> +	mutex_lock(&ctx_lock);
>>>>> +	/*
>>>>> +	 * Remote processors still registered keep their entry, freed by
>>>>> +	 * rproc_tee_unregister(), but their session must be closed before
>>>>> +	 * the TEE context.
>>>>> +	 */
>>>>> +	list_for_each_entry(trproc, &rproc_tee_ctx.rproc_list, node) {
>>>>> +		if (!trproc->session_open)
>>>>> +			continue;
>>>>> +		tee_client_close_session(rproc_tee_ctx.tee_ctx, trproc->session_id);
>>>>> +		trproc->session_open = false;
>>>>> +	}
>>>>> +	rproc_tee_ctx.dev = NULL;
>>>>> +	tee_client_close_context(rproc_tee_ctx.tee_ctx);
>>>>> +	rproc_tee_ctx.tee_ctx = NULL;
>>>>> +	mutex_unlock(&ctx_lock);
>>>>> +}
>>>>> +
>>>>> +static struct tee_client_driver rproc_tee_fw_driver = {
>>>>> +	.id_table	= rproc_tee_id_table,
>>>>> +	.probe		= rproc_tee_probe,
>>>>> +	.remove		= rproc_tee_remove,
>>>>> +	.driver		= {
>>>>> +		.name		= KBUILD_MODNAME,
>>>>> +	},
>>>>> +};
>>>>> +
>>>>> +module_tee_client_driver(rproc_tee_fw_driver);
>>>>> +
>>>>> +MODULE_DESCRIPTION("remote processor TEE module");
>>>>> +MODULE_LICENSE("GPL");
>>>>> diff --git a/include/linux/remoteproc_tee.h b/include/linux/remoteproc_tee.h
>>>>> new file mode 100644
>>>>> index 000000000000..4d8e7df8f15e
>>>>> --- /dev/null
>>>>> +++ b/include/linux/remoteproc_tee.h
>>>>> @@ -0,0 +1,88 @@
>>>>> +/* SPDX-License-Identifier: GPL-2.0-or-later */
>>>>> +/*
>>>>> + * Copyright(c) 2025 STMicroelectronics
>>>>> + */
>>>>> +
>>>>> +#ifndef REMOTEPROC_TEE_H
>>>>> +#define REMOTEPROC_TEE_H
>>>>> +
>>>>> +#include <linux/tee_drv.h>
>>>>> +#include <linux/firmware.h>
>>>>> +#include <linux/remoteproc.h>
>>>>> +
>>>>> +#if IS_ENABLED(CONFIG_REMOTEPROC_TEE)
>>>>> +
>>>>> +int rproc_tee_register(struct device *dev, struct rproc *rproc,
>>>>> +		       const struct of_phandle_args *tee_phandle);
>>>>> +int rproc_tee_unregister(struct device *dev, struct rproc *rproc);
>>>>> +int rproc_tee_parse_fw(struct rproc *rproc, const struct firmware *fw);
>>>>> +int rproc_tee_load_fw(struct rproc *rproc, const struct firmware *fw);
>>>>> +void rproc_tee_release_fw(struct rproc *rproc);
>>>>> +struct resource_table *rproc_tee_find_loaded_rsc_table(struct rproc *rproc,
>>>>> +						       const struct firmware *fw);
>>>>> +int rproc_tee_start(struct rproc *rproc);
>>>>> +int rproc_tee_stop(struct rproc *rproc);
>>>>> +#else
>>>>> +
>>>>> +static inline int rproc_tee_register(struct device *dev, struct rproc *rproc,
>>>>> +				     const struct of_phandle_args *tee_phandle)
>>>>> +{
>>>>> +	return -ENODEV;
>>>>> +}
>>>>> +
>>>>> +static inline int rproc_tee_parse_fw(struct rproc *rproc, const struct firmware *fw)
>>>>> +{
>>>>> +	/* This shouldn't be possible */
>>>>> +	WARN_ON(1);
>>>>> +
>>>>> +	return 0;
>>>>> +}
>>>>> +
>>>>> +static inline int rproc_tee_unregister(struct device *dev, struct rproc *rproc)
>>>>> +{
>>>>> +	/* This shouldn't be possible */
>>>>> +	WARN_ON(1);
>>>>> +
>>>>> +	return 0;
>>>>> +}
>>>>> +
>>>>> +static inline int rproc_tee_load_fw(struct rproc *rproc, const struct firmware *fw)
>>>>> +{
>>>>> +	/* This shouldn't be possible */
>>>>> +	WARN_ON(1);
>>>>> +
>>>>> +	return 0;
>>>>> +}
>>>>> +
>>>>> +static inline int rproc_tee_start(struct rproc *rproc)
>>>>> +{
>>>>> +	/* This shouldn't be possible */
>>>>> +	WARN_ON(1);
>>>>> +
>>>>> +	return 0;
>>>>> +}
>>>>> +
>>>>> +static inline int rproc_tee_stop(struct rproc *rproc)
>>>>> +{
>>>>> +	/* This shouldn't be possible */
>>>>> +	WARN_ON(1);
>>>>> +
>>>>> +	return 0;
>>>>> +}
>>>>> +
>>>>> +static inline void rproc_tee_release_fw(struct rproc *rproc)
>>>>> +{
>>>>> +	/* This shouldn't be possible */
>>>>> +	WARN_ON(1);
>>>>> +}
>>>>> +
>>>>> +static inline struct resource_table *
>>>>> +rproc_tee_find_loaded_rsc_table(struct rproc *rproc, const struct firmware *fw)
>>>>> +{
>>>>> +	/* This shouldn't be possible */
>>>>> +	WARN_ON(1);
>>>>> +
>>>>> +	return NULL;
>>>>> +}
>>>>> +#endif /* CONFIG_REMOTEPROC_TEE */
>>>>> +#endif /* REMOTEPROC_TEE_H */
>>>>>
>>>>> -- 
>>>>> 2.43.0
>>>>>
>>>

