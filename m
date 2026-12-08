Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.130.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796749203;
	b=vI4w/gTSv7Uxdv+RrFXl7KGA7QAXSl3g8HhwKv53gKcDFP7J3SMjkfimwSxiwBvy5I0B
	 CGGE6+iFh4d1759WPkXesD4rJI2BI0eYTOGIsuXV79H0pa0WIO1EoIbD3XIPcRV65HrCL
	 WvsIZ+LcViwbspO3PIwbmEIz2JzeRj0ksiQ4MW7H5O2MSsCbaXDnIyDCiF4PTwDAS0YzS
	 DJLQDNimM+0Q3AKsf+CqJyhKyol0KmmPV5KWm79k0AF0z7QNNX1adFVl54ZVcqdWZTqE9
	 txEN/D0M0wl5Gi7qD/crkTigX1heqj9LLYQgXbefrkB6cT6xak16YXgSWBQ+N6UQBXg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796749203;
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
	bh=66JVRKAXLEkzwd9BB7eDkQyybmxkbMpvymc+vtsntsQ=;
	b=09m44WOEGQnWi8uT3NeuIg2Fn3zCGuFusFsJrGAGIvKAHEjwygQpBo17MuLQrlWYISN0
	 EPJkSFY2HRcJzpFNd0v4r44nK1iaHAb07QPCPWlMzDbg04l4he2Q9DBH3WT4cQHZqoObQ
	 JFI+2BoTI0d1sR/8cyqMVzkk+q35ao8Y8uh+f+EvIjrSIbWaMJSHiCtV4tx/Zax5nF82f
	 CzA6o1ITTMCJ478N6NWnUjsc1gp0M9eAp22Gn4shcwAm06AxbS1kf/91cI8jX7h1NtYRp
	 Rs44DtHfeC+a02oDVBQVQL3u/xPb9up8yQxv6zEKrtDcMzSEmddA0lH2fDZq+1SJN4w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=foss.st.com;
	spf=pass smtp.mailfrom=foss.st.com;
	dkim=pass header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=HSydIBN7;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.130.13
Received: from MRWPR03CU001.outbound.protection.outlook.com (mail-francesouthazon11011013.outbound.protection.outlook.com [40.107.130.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 43816606A333;
	Tue,  8 Dec 2026 17:00:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 43816606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=foss.st.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=foss.st.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=HSydIBN7
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=nDEdjlKsocmRvTcZuEE4JHnRUaqTw5wGVj8N3klt8Ar2zVbwUxUZ6pFx+dmHHXcRS2RqGq77qJDhJt5KgD4DMHy1RBbCZAJs3mvNVw+uwWP8ARnvAzKGF6RmfpaUqobbLtYLzXfSOw3HYPaLfYKfneCnboSE2qmREaI19Y0YymFCn2rTDVEuCRwG3D8CtK9nRkbTgm2l/+eq1Lmepf6wwIetnuDjbY8lM9sO3hsRkEuBIWfEE+tNCN9uQ20G8UCYLVOSFDgQHgmbc+9cALeeUCe5k1z4NZzXsyoEEuCJi6iGFAJI4JHwdQs6VrXfLatWBCAFcsdrVGc3cLPgo8KM8Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=66JVRKAXLEkzwd9BB7eDkQyybmxkbMpvymc+vtsntsQ=;
 b=xj0hgmplQQLq2jbCSqGkO/4k/P3FSvTh5zed2TbHX+F31jdWndE80gXOaJtLrBzNShp3UG0sFR4GP0rmZHXWsjdHCDyG+nuY3TRN1IskRebNWqfOP0J8zgzvjxKCL1MY0A2aXsP51ZLMfVrfZx6zpP+VVxwFGBHu6TCUXav6XYto4+xyvnrQO3MsOvQXtPGsMc0J7WX/WVj2wIq+GAFBkDpbWRXHh4kHcat0uuoZjiQXLBYewCRKH7+UZpyiPj1vwxvBiYLfDRJRShAhavLQcTn2Q3sQ2AEMFCBHQz4oR49ZeEGXxHEc2JKqu1PLSjdpBwdw7PTVWni6osRWso46jw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=fail (sender ip is
 164.130.1.60) smtp.rcpttodomain=kernel.org smtp.mailfrom=foss.st.com;
 dmarc=fail (p=none sp=none pct=100) action=none header.from=foss.st.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=foss.st.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=66JVRKAXLEkzwd9BB7eDkQyybmxkbMpvymc+vtsntsQ=;
 b=HSydIBN7spqG78KoyJb0/z36U99sGpI2syo0gAySg3LslvAIDGyRfy1R5jO7o7SiW39aJpar6LSbgZuXA2poygSET2LNMqxfg94N6ov2uneCcMSVzfEplAJfaAhvdNOnN4Qpy8O4onj9Fs8kmS41pidogQfP4NnGMpKt63j1fguiMc23R9emX4ZzpR0ItnunRKYuiNcN77bcS91X8sQomYrG/MBDyFF6oB+i2EC5yfvEXof7GOj/MtV4yxQKeeSoaqr7YAkpnLdLyKI1mItPJSaf1HOBSnG5MvFPzF5WNBYT5Ukx5YHM5zGvH7Nt3VmeEuSs4Q+gjV88lesOx6Aucg==
Received: from OS6P279CA0063.NORP279.PROD.OUTLOOK.COM (2603:10a6:e10:3f::18)
 by PAVPR10MB7377.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:102:31c::12) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Tue, 8 Dec 2026
 16:59:53 +0000
Received: from CPH1EPF0000051E.eurprd04.prod.outlook.com
 (2603:10a6:e10:3f:cafe::61) by OS6P279CA0063.outlook.office365.com
 (2603:10a6:e10:3f::18) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.9 via Frontend Transport; Tue, 8
 Dec 2026 16:59:53 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=fail (sender IP
 is 164.130.1.60) smtp.mailfrom=foss.st.com; dkim=none (message not signed)
 header.d=none;dmarc=fail action=none header.from=foss.st.com;
Received-SPF: Fail (protection.outlook.com: domain of foss.st.com does not
 designate 164.130.1.60 as permitted sender) receiver=protection.outlook.com;
 client-ip=164.130.1.60; helo=smtpO365.st.com;
Received: from smtpO365.st.com (164.130.1.60) by
 CPH1EPF0000051E.mail.protection.outlook.com (10.167.241.233) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Tue, 8 Dec 2026 16:59:52 +0000
Received: from STKDAG1NODE2.st.com (10.75.128.133) by smtpO365.st.com
 (10.250.44.72) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Tue, 8 Dec
 2026 18:01:13 +0100
Received: from [10.48.87.127] (10.48.87.127) by STKDAG1NODE2.st.com
 (10.75.128.133) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Tue, 8 Dec
 2026 17:59:49 +0100
Message-ID: <366d3049-248d-4f3c-bcfd-ca66cf8a69d2@foss.st.com>
Date: Tue, 8 Dec 2026 17:59:48 +0100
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
Subject: Re: [Linux-stm32] [PATCH] dt-bindings: hwlock: st, stm32-hwspinlock:
 add mailbox cells and interrupt
To: "Rob Herring (Arm)" <robh@kernel.org>, Gerard Marull-Paretas
	<gerard@teslabs.com>
CC: <devicetree@vger.kernel.org>, Conor Dooley <conor+dt@kernel.org>, "Maxime
 Coquelin" <mcoquelin.stm32@gmail.com>, Bjorn Andersson
	<andersson@kernel.org>, Jassi Brar <jassisinghbrar@gmail.com>,
	<linux-remoteproc@vger.kernel.org>, Fabien Dessenne
	<fabien.dessenne@foss.st.com>, Baolin Wang <baolin.wang@linux.alibaba.com>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	<linux-stm32@st-md-mailman.stormreply.com>,
	<linux-arm-kernel@lists.infradead.org>
References: <20261125135231.98914-1-gerard@teslabs.com>
 <179666299634.1007109.8835763286712470402.robh@kernel.org>
Content-Language: en-US
From: Arnaud POULIQUEN <arnaud.pouliquen@foss.st.com>
In-Reply-To: <179666299634.1007109.8835763286712470402.robh@kernel.org>
Content-Type: text/plain; charset="UTF-8"; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: STKCAS1NODE1.st.com (10.75.128.134) To STKDAG1NODE2.st.com
 (10.75.128.133)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CPH1EPF0000051E:EE_|PAVPR10MB7377:EE_
X-MS-Office365-Filtering-Correlation-Id: 34e025b5-2212-4c75-2a0f-08df554cadb2
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|36860700016|7416014|376014|1800799024|82310400026|23010399003|10067099003|261028144727099003|261022105027099003|56012099006|261026140227099003|261021121427099003|261009223027099003|261026121527099003|261102123227099003|22082099003|18002099003|11063799006|4143699003;
X-Microsoft-Antispam-Message-Info:
	H1UwkUbcRI1OmBbV3FmVZu6N2dGsH5Kr6JSHMPxWq87Jpt6b2kqSR6lPp9aWlwpxTkPP6Ln/wwBQ9SxOH3qBvH2Aqt0tW6klxnFEuhT8gOGL9HyoxWRCdfolyFtzk1QWzRB3sIcXyaI6ct6YQDv7UifJ+RsPfCMoLlT/l76uMu9SU6TfdrLf0OH080VF6bcipygbPDSNgGZHTu83RR5vtLrXvmAij4heIxP+l3THKTHKlM6EERcuHL/0XI6ax/hUi4EB4K/MyOUSSp5J0hry65d0Xs8Fk+AzOSDcYq7xLaFivo/9idCTanStAcytcYaFmdIYbL5LcwxUOHHwmdknsDkJBLmnTFt2Cvf/IdzpTMYc5QoSSFfz/W0fq6nWR4riVZcXyNhIJqsZ+MqbD/MW5gk6QcVoQrA+dXA+lFPUNrdNVcGnI3WYkNuegjAzcbjOoKRZ3mhEeGwEiMOHAQLbxqAmd8y9noqVV6cntXotCkcDr9/3Z5uow1yBF8BPKaw3imGvBVqGAVBmVphruW70TbqucPFHYHxZmVJNyEudkmencxcR73GPyWNGqUGNYYEqFwc0zFk2K91oMACz9ymzFiDcutyeOR8ebAZAV3y82PcHP+L7kxSe3I5Djb6f0V8kg+D2n1tYq3XxRadyyghx0A==
X-Forefront-Antispam-Report:
	CIP:164.130.1.60;CTRY:IT;LANG:en;SCL:1;SRV:;IPV:CAL;SFV:NSPM;H:smtpO365.st.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(36860700016)(7416014)(376014)(1800799024)(82310400026)(23010399003)(10067099003)(261028144727099003)(261022105027099003)(56012099006)(261026140227099003)(261021121427099003)(261009223027099003)(261026121527099003)(261102123227099003)(22082099003)(18002099003)(11063799006)(4143699003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	D2KjEJG+/kXC0sbAeF1dPIvsD4aNCy1o0smKJ2jab+j+aasEGMsRsJcNVRwtjTbHQemnh+vQPZWJjk/dvhM2GnN4jx1ps0bSzgoRqFqDY0xpFiJq5nXzfLXJW0N/bi7qA42V/r96/JmEH2AGXgy8uCTp1derTRlGLx3DQjJjWq9O9YNdSEkdrWsHKWVQCltibL6MgMqC9eOcSf6nyuC/c/wmDPhiT/XwGMWCB+UVfIdRuxMVzT874t3ZSlJeYhxzDwqXS8sWOYNLYwKLTbB+EgZyoAnV/tBSdrZkU1vTM6Ln2pJ1wmqJJYTFHcTCym2yvr3VjP7/QhLrOGlE4GkqAEp5/zaKgur649GP+47cKWKCqBXLliybyQiyX9mOX2Ue6W5Nry4+rFh/qm3GuxdNPQiHab+nl+ExVf9dhSTce8IOGXUa1MwpLZgOkvKR7RGI
X-OriginatorOrg: foss.st.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Dec 2026 16:59:52.8922
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 34e025b5-2212-4c75-2a0f-08df554cadb2
X-MS-Exchange-CrossTenant-Id: 75e027c9-20d5-47d5-b82f-77d7cd041e8f
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=75e027c9-20d5-47d5-b82f-77d7cd041e8f;Ip=[164.130.1.60];Helo=[smtpO365.st.com]
X-MS-Exchange-CrossTenant-AuthSource:
	CPH1EPF0000051E.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PAVPR10MB7377

Hello,

On 12/7/26 18:03, Rob Herring (Arm) wrote:
> 
> On Wed, 25 Nov 2026 14:52:31 +0100, Gerard Marull-Paretas wrote:
>> Besides locking, releasing a hardware semaphore raises the interrupt of
>> each core that enabled it for that semaphore. On multi-core parts
>> without an IPCC, such as the STM32H745/H747/H755/H757 (Cortex-M7 and
>> Cortex-M4), this is how the cores signal each other, each semaphore
>> serving as a doorbell.
>>
>> Allow '#mbox-cells', its cell being the semaphore, and the interrupt of
>> the semaphores. Each core has an interrupt of its own (HSEM1 for the
>> Cortex-M7, HSEM2 for the Cortex-M4 on STM32H747), so a description
>> gives the one of the CPU it is for.
>>
>> PebbleOS, whose STM32H747 port uses the semaphores as doorbells between
>> its two cores, describes and uses these.
>>
>> Signed-off-by: Gerard Marull-Paretas <gerard@teslabs.com>
>> ---
>>   .../bindings/hwlock/st,stm32-hwspinlock.yaml       | 14 ++++++++++++++
>>   1 file changed, 14 insertions(+)
>>
> 
> Reviewed-by: Rob Herring (Arm) <robh@kernel.org>

This binding seems to be for Zephyr, which uses the HSEM peripheral as
a mailbox on the STM32H7 series.

The HSEM Linux driver defined in drivers/hwspinlock/stm32_hwspinlock.c
does not implement the mailbox support.

In consequence, do these mailbox bindings make sense here?

Or, perhaps I missed something?

Regards,
Arnaud

> 
> _______________________________________________
> Linux-stm32 mailing list
> Linux-stm32@st-md-mailman.stormreply.com
> https://st-md-mailman.stormreply.com/mailman/listinfo/linux-stm32

