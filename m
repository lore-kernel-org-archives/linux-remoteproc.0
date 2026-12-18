Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.84.25
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797614673;
	b=jYIggdQfYPLgCggLIapGIoTZLHESm1q03U2SzYNeWE7SDncBx5ErKAmkS1jLWazHdhoD
	 JnUsX7tzFsTCBvXS4pot0KEttB+zdLjX4gxnn4cvANw1DT+Jbc/DWMJl4wo8NEifqgtfs
	 uyKic2noCNKZIAYaR7rhQKbZ3fToFKIIOhRLsYtF2BiojCOcqioJYoqsLriNcvSofbm0N
	 2huBlnFrUc/+fECSTAYcgOsOBGhcOsCvh4frRmBfDpe5mDJJEjH9dRxwRCmLa4XLmm2X6
	 faXVPO7kDqGAAd+5NUQgZCfcvDIQngPdUBpe619ErtjzAaRVtL03iRtTTyni9wMdO/Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797614673;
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
	bh=L399vX6qzEP/KHvFbTJbwxGEg3qlB38gpMp3zPycfO8=;
	b=Xkoqk3RIjLtXEzXsVzCCOmW/5eXOLN0nqI2YwolZk7clUi0hZEaBpu3XUMftkA7rO7G1
	 OnBWbNqlkrkvbH3tN+zPfpOMfyKk/c+eIbmGfbtlVq8BdR5yN4LLuzBR5iEocvdshPysv
	 AR10o2Zq6xFEMsjLhkr3bhGpRDVMEPd+fpBZRDpfhrOjC4S1iyzZHQc2q9j7MVpEDlGg0
	 Q1/WLG0zSKCwIS1xUGOl0jaeOhaCZhg7Gnnigme5I+/xGqpsLGO2SecBP0Ca5HzHrjoCe
	 1+AE3rDbVqekMq5c6GkfHNSW6M/whjqh2BPddIjycKlX8fuuQOQpnl+fWv0I+J0f82A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=foss.st.com;
	spf=pass smtp.mailfrom=foss.st.com;
	dkim=pass header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=QCrMN4vb;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.84.25
Received: from DB3PR0202CU003.outbound.protection.outlook.com (mail-northeuropeazon11010025.outbound.protection.outlook.com [52.101.84.25])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 00C37606A32D;
	Fri, 18 Dec 2026 17:24:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 00C37606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=foss.st.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=foss.st.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=QCrMN4vb
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=DVNKipN/GO5Y172RK0TkrT3ypoU+NLLJ6j+z1/9qVPF5Kf85HMQfZWcVE4UKxJ8zE5ac+SdAUxE7junFxvGcT/J+h8MIYtZkaDOOiib/bfitmAdWgK5GRLb4NdYYhNF/ItATkkWQkDCaDx3BIyOe2lXs160mZzhEl3H5TFKbEJxldAGECgXNxOdRb6XGNHVBmr5x1ZEsWNfe6D7XWa16ABOvpxyWRBn3srtnt8HWIH+oiI7HBWG+Y8BICPv7eswzDxA0zmmDZ6P6APR28XqQ/UL22LdtjN/5QMFq4ql1TG29KSMJgpkIbWztIV2aahVvFhPoYMQ3EpFW2MQEOSP7ig==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=L399vX6qzEP/KHvFbTJbwxGEg3qlB38gpMp3zPycfO8=;
 b=k2e7WNS7HO6wltO7yWP26rFz61+U00beqbeEBjJOOFSGm+yS+dQMB5YRPRbPU24QHt7YZfjz3F0aTLzUUNM9Fymv6Uo9mmg0ZToqfEBOhnseRrfX8Icicad+W99Uiylv1/rSt9Wmtmw9b0qJ116w4ABf4KBgD6B8IwH7RgYlj1wA28HwbGnUhnQkcZJeHlFyoSodNpc+TRQboi512JbQwUuIoC4T1qIh397jQJKmpPpsVg+TrnxLJ9dvAtGcqI5bSTPvdZufOv8e+HXG603AoR6lPSSD9JwGukeZklcdC7sDVTOO6FhtQgAxgbTT/33c9IKYKc9r+2z8ZS3vBUpV7g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=fail (sender ip is
 164.130.1.59) smtp.rcpttodomain=kernel.org smtp.mailfrom=foss.st.com;
 dmarc=fail (p=none sp=none pct=100) action=none header.from=foss.st.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=foss.st.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=L399vX6qzEP/KHvFbTJbwxGEg3qlB38gpMp3zPycfO8=;
 b=QCrMN4vbqbW8ZCarvBeOEKchym/Wx/Fa32OyUcZvYbDZ1YGmLt3TK+731Qhy62WF0piclY9FkoyuTYpOwQ2tAXACGZjXh3xgqRVLLhX6SW8er0CH1xJqobl2k0Ypdzy6uRw3W8RI9RAgxoTE2jp2z1NsBaUFK+FArLWAQV2kGjrwm8Ct/9PvJsMV3lxwhU9F/b1IzYx9Av+yEjOYIXkcSnBhh1oQK+IYEhF/qSYhqbVagGPY/bnJQQf6yjAzUuCMMsiwRpp0kzk7o6owqnsX2jv3WsqoTIy8Kp1SravYZpTJSe6Rg3O2ffU4ywpvHstVRpKGn3REgemlNfchxczTTQ==
Received: from MAD0EPF000008EB.ESPP292.PROD.OUTLOOK.COM (2603:10b6:140::318)
 by AS2PR10MB6542.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:20b:55d::7) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.10; Fri, 18 Dec
 2026 17:24:23 +0000
Received: from MA3PEPF00000408.eurprd04.prod.outlook.com (2603:10b6:140::199)
 by MAD0EPF000008EB.outlook.office365.com (2603:10b6:140::318) with Microsoft
 SMTP Server (version=TLS1_3, cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11
 via Frontend Transport; Fri, 18 Dec 2026 17:24:23 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=fail (sender IP
 is 164.130.1.59) smtp.mailfrom=foss.st.com; dkim=none (message not signed)
 header.d=none;dmarc=fail action=none header.from=foss.st.com;
Received-SPF: Fail (protection.outlook.com: domain of foss.st.com does not
 designate 164.130.1.59 as permitted sender) receiver=protection.outlook.com;
 client-ip=164.130.1.59; helo=smtpO365.st.com;
Received: from smtpO365.st.com (164.130.1.59) by
 MA3PEPF00000408.mail.protection.outlook.com (10.167.241.153) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.662.3 via Frontend Transport; Fri, 18 Dec 2026 17:24:23 +0000
Received: from STKDAG1NODE2.st.com (10.75.128.133) by smtpo365.st.com
 (10.250.44.71) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Fri, 18 Dec
 2026 18:25:47 +0100
Received: from [10.48.87.127] (10.48.87.127) by STKDAG1NODE2.st.com
 (10.75.128.133) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Fri, 18 Dec
 2026 18:24:21 +0100
Message-ID: <5d424750-b308-46e9-9c76-1d82a1a4e94e@foss.st.com>
Date: Fri, 18 Dec 2026 18:24:20 +0100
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
To: Sumit Garg <sumit.garg@kernel.org>
CC: Bjorn Andersson <andersson@kernel.org>, Mathieu Poirier
	<mathieu.poirier@linaro.org>, Rob Herring <robh@kernel.org>, "Krzysztof
 Kozlowski" <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, "Maxime
 Coquelin" <mcoquelin.stm32@gmail.com>, Alexandre Torgue
	<alexandre.torgue@foss.st.com>, Fabien Dessenne
	<fabien.dessenne@foss.st.com>, Philipp Zabel <p.zabel@pengutronix.de>,
	<linux-remoteproc@vger.kernel.org>, <devicetree@vger.kernel.org>,
	<linux-stm32@st-md-mailman.stormreply.com>,
	<linux-arm-kernel@lists.infradead.org>, <linux-kernel@vger.kernel.org>
References: <20261211-rproc_tee_v23-b4-v24-0-d447103b16aa@foss.st.com>
 <20261211-rproc_tee_v23-b4-v24-4-d447103b16aa@foss.st.com>
 <179758887244.13118.8596350418937951977.b4-review@b4>
Content-Language: en-US
From: Arnaud POULIQUEN <arnaud.pouliquen@foss.st.com>
In-Reply-To: <179758887244.13118.8596350418937951977.b4-review@b4>
Content-Type: text/plain; charset="UTF-8"; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: STKCAS1NODE1.st.com (10.75.128.134) To STKDAG1NODE2.st.com
 (10.75.128.133)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: MA3PEPF00000408:EE_|AS2PR10MB6542:EE_
X-MS-Office365-Filtering-Correlation-Id: 56c18fb2-2c11-4a67-1934-08df5d2bc21e
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|7416014|376014|82310400026|36860700016|23010399003|1800799024|11063799006|5023799004|56012099006|4143699003|6133799003|261009223027099003|3023799007|22082099003|18002099003|261021130227099003|261102130727099003|261021121427099003|261022075727099003|261021123027099003|261026121527099003|261026130827099003|261026140227099003|261026135527099003|261022113327099003|261021135927099003|261022115727099003|261021133027099003|261022105027099003|261028144727099003|261102123227099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	FPgyb4SfEH/jEKUgqX82Er+QNE/lFX4hj40BZ/YzknfMMi6pI2loeXQz2YRlqgOy4gEm3+K+mnk2nr6Zr9Xx0NPY4BXuaTtLflOFMng9WSMtWYz22IiZx7GPt+iNYOWFIbPc3Hf5CcZR0vUUME6rIcsTGqhpHILO1ujbIjcoePGtcDfoIRol5ZThKkOJxMN88w9bjeyLETd3mjaC6joW8O4dGgztCo4W8EEhXKNjDU4UEtNKstiIOz66p4HlFVf5NhTSGJFKS4Fw0BK/CWRCqBwHIo+LRoj20JMKNUimbuvBGnv6PdEm2LDjDg+k42QYMSxkqWlS+JrzAtGPleQ3D01QiaMhipWC+4hedwqnYb+Y9+QgjsBE9npxhSXWNJPVi1pDHJ1UGOALQT8U6C8NtKoZ9bXY3y8IYbS+qBLFG4+1KZiHB20ajP7lKas4dIoXsDP/yFd+eLWf1oyQUNNg6EF8oLj8b/OzufhH3qTU6UJw8qwCJ4wUbDgCXMfoG4PKzbmGpiPc1PDLLjSx0jzb6o6qws75tkH4ZM2UJ2km12XqI/9OgZpJs3V6K/VF+a3LTRqkPXUR9J+aLVSK6y5aX9PrK/0I4Le45SN+n1WVi/YjYxDr6b5FTtSUhoT3NAZIjW+hY+QLDz2k/MsRF1pOaPZbBSAJV8m08BT8H3ycJSxp6IjwleJSut55DuxUE4ZurwHYxHEDx7HTZkpDIp3nDw==
X-Forefront-Antispam-Report:
	CIP:164.130.1.59;CTRY:IT;LANG:en;SCL:1;SRV:;IPV:CAL;SFV:NSPM;H:smtpO365.st.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(7416014)(376014)(82310400026)(36860700016)(23010399003)(1800799024)(11063799006)(5023799004)(56012099006)(4143699003)(6133799003)(261009223027099003)(3023799007)(22082099003)(18002099003)(261021130227099003)(261102130727099003)(261021121427099003)(261022075727099003)(261021123027099003)(261026121527099003)(261026130827099003)(261026140227099003)(261026135527099003)(261022113327099003)(261021135927099003)(261022115727099003)(261021133027099003)(261022105027099003)(261028144727099003)(261102123227099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	lZ3wFb1/JXR3gqGsRQQap68tIb0rWodclYDU8O6Z9DTsEykpDH29EBy+G3tjm1TK+moKUkvrgtubxQ2fFCiROjbyrpTDAxWuEBVzjouw1+EcM6exxkALL/850o7gRe9D+8oQ0d482/qf8rbuTAXtkCxoa46aM+RPFT1qzv3FVrSCfVAZ5uWJmSzOb1iilEpaHmP0hyYuz82TKMXYgevvqT+XbDz8QBFutkDO6XMxW/wMe9tkNbSZNDYVLcZuqgYxa19UNbg38V558rKPLzKG4BydZ0W/fIpihI866mIA/Pg/BDYOUE5IFSQhH9EQ3uqKoeP21Z7rxe295iDcM342Yb6W49IObPfNRYS8yx9QyyIMTYMwMuW7+mabmNQQpG3DieuuETZ4vP+vKVFokZF506tcpj0WzCge7HELzFCN/2AVOWDXaKAch6+d+U+e2yC8
X-OriginatorOrg: foss.st.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 17:24:23.0576
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 56c18fb2-2c11-4a67-1934-08df5d2bc21e
X-MS-Exchange-CrossTenant-Id: 75e027c9-20d5-47d5-b82f-77d7cd041e8f
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=75e027c9-20d5-47d5-b82f-77d7cd041e8f;Ip=[164.130.1.59];Helo=[smtpO365.st.com]
X-MS-Exchange-CrossTenant-AuthSource:
	MA3PEPF00000408.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AS2PR10MB6542

Hello Sumit

On 12/18/26 11:14, Sumit Garg wrote:
>> Add a remoteproc TEE (Trusted Execution Environment) driver that will be
>> probed by the TEE bus. If the associated Trusted application is supported
>> on the secure part, this driver offers a client interface to load firmware
>> by the secure part.
>> This firmware could be authenticated by the secure trusted application.
>>
>> A specificity of the implementation is that the firmware has to be
>> authenticated and optionally decrypted to access the resource table.
>>
>> Consequently, the boot sequence is:
>>
>> 1) rproc_parse_fw --> rproc_tee_parse_fw
>>     remoteproc TEE:
>>     - Requests the TEE application to authenticate and load the firmware
>>       in the remote processor memories.
>>     - Requests the TEE application for the address of the resource table.
>>     - Creates a copy of the resource table stored in rproc->cached_table.
>>
>> 2) rproc_load_segments --> rproc_tee_load_fw
>>     remoteproc TEE:
>>     - Requests the TEE application to load the firmware. Nothing is done
>>       at the TEE application as the firmware is already loaded.
>>     - In case of recovery, the TEE application has to reload the firmware.
>>
>> 3) rproc_tee_find_loaded_rsc_table
>>     remoteproc TEE requests the TEE application for the address of the
>>     resource table.
>>
>> 4) rproc_start --> rproc_tee_start
>>     - Requests the TEE application to start the remote processor.
>>
>> The shutdown sequence is:
>>
>> 5) rproc_stop --> rproc_tee_stop
>>     - Requests the TEE application to stop the remote processor.
>>
>> 6) rproc_tee_release_fw
>>     This function is used to request the TEE application to perform actions
>>     to return to the initial state on stop or on error during the boot
>>     sequence.
>>
>> Signed-off-by: Arnaud Pouliquen <arnaud.pouliquen@foss.st.com>
>>
>> diff --git a/drivers/remoteproc/Kconfig b/drivers/remoteproc/Kconfig
>> index 70dec8c3fe4e..dfab4fb2c5ee 100644
>> --- a/drivers/remoteproc/Kconfig
>> +++ b/drivers/remoteproc/Kconfig
>> @@ -32,6 +32,16 @@ config AMD_MBV_BRAM_REMOTEPROC
>>   
>>   	  If unsure, say N.
>>   
>> +config REMOTEPROC_TEE
>> +	tristate "Remoteproc support by a TEE application"
>> +	depends on OPTEE
>> +	help
>> +	  Support a remote processor that is managed by an application running in a Trusted
>> +	  Execution Environment (TEE). This application is responsible for loading the remote
>> +	  processor firmware image and managing its lifecycle.
>> +
>> +	  It's safe to say N if the remote processor is not managed by a TEE.
>> +
>>   config IMX_REMOTEPROC
>>   	tristate "i.MX remoteproc support"
>>   	depends on ARCH_MXC
>> @@ -326,6 +336,7 @@ config ST_SLIM_REMOTEPROC
>>   config STM32_RPROC
>>   	tristate "STM32 remoteproc support"
>>   	depends on ARCH_STM32 || COMPILE_TEST
>> +	depends on REMOTEPROC_TEE || !REMOTEPROC_TEE
>>   	select MAILBOX
>>   	help
>>   	  Say y here to support STM32 MCU processors via the
>> diff --git a/drivers/remoteproc/Makefile b/drivers/remoteproc/Makefile
>> index 689686de0d41..fb72038d0274 100644
>> --- a/drivers/remoteproc/Makefile
>> +++ b/drivers/remoteproc/Makefile
>> @@ -11,6 +11,7 @@ remoteproc-y				+= remoteproc_sysfs.o
>>   remoteproc-y				+= remoteproc_virtio.o
>>   remoteproc-y				+= remoteproc_elf_loader.o
>>   obj-$(CONFIG_REMOTEPROC_CDEV)		+= remoteproc_cdev.o
>> +obj-$(CONFIG_REMOTEPROC_TEE)		+= remoteproc_tee.o
>>   obj-$(CONFIG_AMD_MBV_BRAM_REMOTEPROC)	+= amd_mbv_bram_rproc.o
>>   obj-$(CONFIG_IMX_REMOTEPROC)		+= imx_rproc.o
>>   obj-$(CONFIG_IMX_DSP_REMOTEPROC)	+= imx_dsp_rproc.o
>> diff --git a/drivers/remoteproc/remoteproc_tee.c b/drivers/remoteproc/remoteproc_tee.c
>> new file mode 100644
>> index 000000000000..a9e9cdb7f657
>> --- /dev/null
>> +++ b/drivers/remoteproc/remoteproc_tee.c
>> @@ -0,0 +1,773 @@
>> +// SPDX-License-Identifier: GPL-2.0-or-later
>> +/*
>> + * Copyright (C) STMicroelectronics 2025
>> + * Author: Arnaud Pouliquen <arnaud.pouliquen@foss.st.com>
>> + */
>> +
>> +#include <linux/firmware.h>
>> +#include <linux/io.h>
>> +#include <linux/module.h>
>> +#include <linux/of.h>
>> +#include <linux/mutex.h>
>> +#include <linux/remoteproc.h>
>> +#include <linux/remoteproc_tee.h>
>> +#include <linux/slab.h>
>> +#include <linux/tee_drv.h>
>> +
>> +#include "remoteproc_internal.h"
>> +
>> +#define MAX_TEE_PARAM_ARRAY_MEMBER	4
>> +
>> +/*
>> + * Authentication and load of the firmware image in the remote processor
>> + * memories by the TEE. After this step the firmware is installed in destination
>> + * memories, which can then be locked to prevent access by Linux.
>> + *
>> + * [in]  params[0].value.a: remote processor identifier
>> + * [in]  params[1].memref:  buffer containing a temporary copy of the signed
>> + *			    image to load.
>> + */
>> +#define TA_RPROC_CMD_LOAD_FW		1
>> +
>> +/*
>> + * Start the remote processor by the TEE
>> + *
>> + * [in]  params[0].value.a: remote processor identifier
>> + */
>> +#define TA_RPROC_CMD_START		2
>> +
>> +/*
>> + * Stop the remote processor by the TEE
>> + *
>> + * [in]  params[0].value.a: remote processor identifier
>> + */
>> +#define TA_RPROC_CMD_STOP		3
>> +
>> +/*
>> + * Return the address of the resource table, or 0 if not found.
>> + *
>> + * [in]  params[0].value.a: remote processor identifier
>> + * [out] params[1].value.a: 32bit LSB resource table memory address
>> + * [out] params[1].value.b: 32bit MSB resource table memory address
>> + * [out] params[2].value.a: 32bit LSB resource table memory size
>> + * [out] params[2].value.b: 32bit MSB resource table memory size
>> + */
>> +#define TA_RPROC_CMD_GET_RSC_TABLE	4
>> +
>> +/*
>> + * Release remote processor firmware images and associated resources.
>> + * This command should be used in case an error occurs between the loading of
>> + * the firmware images (TA_RPROC_CMD_LOAD_FW) and the starting of the remote
>> + * processor (TA_RPROC_CMD_START) or after stopping the remote processor
>> + * to release associated resources (TA_RPROC_CMD_STOP).
>> + *
>> + * [in]  params[0].value.a: remote processor identifier
>> + */
>> +#define TA_RPROC_CMD_RELEASE_FW		6
>> +
>> +/**
>> + * struct rproc_tee_context - Global TEE backend context
>> + * @rproc_list: List of registered TEE-backed remoteprocs
>> + * @tee_ctx:    TEE context handle
>> + * @dev:        TEE client device
>> + */
>> +struct rproc_tee_context {
>> +	struct list_head	rproc_list;
>> +	struct tee_context	*tee_ctx;
>> +	struct device		*dev;
>> +};
>> +
>> +/**
>> + * struct rproc_tee - TEE remoteproc structure
>> + * @node:       Reference in global list
>> + * @rproc:      Remoteproc reference
>> + * @rproc_id:   remote processor identifier
>> + * @session_id: TEE session identifier
>> + * @session_open: true until the TEE session is closed
>> + */
>> +struct rproc_tee {
>> +	struct list_head node;
>> +	struct rproc *rproc;
>> +	u32 rproc_id;
>> +	u32 session_id;
>> +	bool session_open;
>> +};
>> +
>> +static struct rproc_tee_context rproc_tee_ctx = {
>> +	.rproc_list = LIST_HEAD_INIT(rproc_tee_ctx.rproc_list),
>> +};
>> +
>> +static DEFINE_MUTEX(ctx_lock); /* Protects concurrent manipulations of the rproc_tee_ctx*/
>> +
>> +static struct rproc_tee *rproc_to_trproc(struct rproc *rproc)
>> +{
>> +	struct rproc_tee *trproc;
>> +
>> +	lockdep_assert_held(&ctx_lock);
>> +
>> +	list_for_each_entry(trproc, &rproc_tee_ctx.rproc_list, node) {
>> +		if (trproc->rproc == rproc)
>> +			return trproc;
>> +	}
>> +
>> +	return NULL;
>> +}
>> +
>> +static void rproc_tee_prepare_args(struct rproc_tee *trproc, int cmd,
>> +				   struct tee_ioctl_invoke_arg *arg,
>> +				   struct tee_param *param,
>> +				   unsigned int num_params)
>> +{
>> +	memset(arg, 0, sizeof(*arg));
>> +	memset(param, 0, MAX_TEE_PARAM_ARRAY_MEMBER * sizeof(*param));
>> +
>> +	arg->func = cmd;
>> +	arg->session = trproc->session_id;
>> +	arg->num_params = num_params + 1;
>> +
>> +	param[0] = (struct tee_param) {
>> +		.attr = TEE_IOCTL_PARAM_ATTR_TYPE_VALUE_INPUT,
>> +		.u.value.a = trproc->rproc_id,
>> +	};
>> +}
>> +
>> +static int rproc_tee_sanity_check(struct device_node *tee_np)
>> +{
>> +	/* Only OP-TEE implements the remoteproc TA today */
>> +	if (!of_device_is_compatible(tee_np, "linaro,optee-tz"))
>> +		return -EINVAL;
>> +
>> +	/* Backend not probed yet */
>> +	if (!rproc_tee_ctx.dev)
>> +		return -EPROBE_DEFER;
>> +
>> +	return 0;
>> +}
>> +
>> +/**
>> + * rproc_tee_release_fw() - Release the firmware for a TEE-based remote processor
>> + * @rproc: Pointer to the struct rproc representing the remote processor
>> + *
>> + * This function invokes the TA_RPROC_CMD_RELEASE_FW TEE client function to
>> + * release the firmware. It should only be called when the remoteproc state is
>> + * RPROC_OFFLINE or RPROC_DETACHED. The function requests the TEE remoteproc
>> + * application to release the firmware loaded by rproc_tee_load_fw().
>> + * If the firmware release is skipped, the TA would keep the previous firmware
>> + * loaded.
>> + *
>> + * The request is ignored if the rproc state is RPROC_DETACHED as the remote
>> + * processor is still running.
>> + */
>> +void rproc_tee_release_fw(struct rproc *rproc)
>> +{
>> +	struct tee_param param[MAX_TEE_PARAM_ARRAY_MEMBER];
>> +	struct rproc_tee *trproc;
>> +	struct tee_ioctl_invoke_arg arg;
>> +	int ret;
>> +
>> +	mutex_lock(&ctx_lock);
>> +	if (!rproc_tee_ctx.dev) {
>> +		dev_err(&rproc->dev, "no device available\n");
>> +		goto out;
>> +	}
>> +
>> +	trproc = rproc_to_trproc(rproc);
>> +	if (!trproc) {
>> +		dev_err(rproc_tee_ctx.dev, "no trproc available\n");
>> +		goto out;
>> +	}
>> +
>> +	/*
>> +	 * If the remote processor state is RPROC_DETACHED, just ignore the
>> +	 * request, as the remote processor is still running.
>> +	 */
>> +	if (rproc->state == RPROC_DETACHED)
>> +		goto out;
>> +
>> +	if (rproc->state != RPROC_OFFLINE) {
>> +		dev_err(rproc_tee_ctx.dev, "unexpected rproc state: %d\n", rproc->state);
>> +		goto out;
>> +	}
>> +
>> +	rproc_tee_prepare_args(trproc, TA_RPROC_CMD_RELEASE_FW, &arg, param, 0);
>> +
>> +	ret = tee_client_invoke_func(rproc_tee_ctx.tee_ctx, &arg, param);
>> +	if (ret < 0 || arg.ret != 0) {
>> +		dev_err(rproc_tee_ctx.dev,
>> +			"TA_RPROC_CMD_RELEASE_FW invoke failed TEE err: %#x, ret:%d\n",
>> +			arg.ret, ret);
>> +	}
>> +
>> +out:
>> +	mutex_unlock(&ctx_lock);
>> +}
>> +EXPORT_SYMBOL_GPL(rproc_tee_release_fw);
>> +
>> +/**
>> + * rproc_tee_load_fw() - Load firmware from TEE application
>> + * @rproc: Pointer to the struct rproc representing the remote processor
>> + * @fw: Pointer to the firmware structure containing the firmware data and size
>> + *
>> + * This function invokes the TA_RPROC_CMD_LOAD_FW TEE client function to load
>> + * the firmware. It registers the fw->data as a shared memory region with the
>> + * TEE, and requests the TEE to load the firmware. This function can be called
>> + * twice during the remote processor boot: first by rproc_tee_parse_fw() to
>> + * access the resource table, then through the rproc load() operation. The
>> + * TEE application ignores the second request if the firmware is already
>> + * loaded.
>> + *
>> + * Return: 0 on success, or an error code on failure
>> + */
>> +int rproc_tee_load_fw(struct rproc *rproc, const struct firmware *fw)
>> +{
>> +	struct tee_param param[MAX_TEE_PARAM_ARRAY_MEMBER];
>> +	struct rproc_tee *trproc;
>> +	struct tee_ioctl_invoke_arg arg;
>> +	struct tee_shm *fw_shm;
>> +	int ret;
>> +
>> +	ret = mutex_lock_interruptible(&ctx_lock);
>> +	if (ret)
>> +		return ret;
>> +
>> +	if (!rproc_tee_ctx.dev) {
>> +		ret = -ENODEV;
>> +		goto out;
>> +	}
>> +
>> +	trproc = rproc_to_trproc(rproc);
>> +	if (!trproc) {
>> +		ret = -EINVAL;
>> +		goto out;
>> +	}
>> +
>> +	fw_shm = tee_shm_register_kernel_buf(rproc_tee_ctx.tee_ctx, (void *)fw->data, fw->size);
>> +	if (IS_ERR(fw_shm)) {
>> +		ret = PTR_ERR(fw_shm);
>> +		goto out;
>> +	}
>> +
>> +	rproc_tee_prepare_args(trproc, TA_RPROC_CMD_LOAD_FW, &arg, param, 1);
>> +
>> +	/* Provide the address of the firmware image */
>> +	param[1] = (struct tee_param) {
>> +		.attr = TEE_IOCTL_PARAM_ATTR_TYPE_MEMREF_INPUT,
>> +		.u.memref = {
>> +			.shm = fw_shm,
>> +			.size = fw->size,
>> +			.shm_offs = 0,
>> +		},
>> +	};
>> +
>> +	ret = tee_client_invoke_func(rproc_tee_ctx.tee_ctx, &arg, param);
>> +	if (ret < 0 || arg.ret != 0) {
>> +		dev_err(rproc_tee_ctx.dev,
>> +			"TA_RPROC_CMD_LOAD_FW invoke failed TEE err: %#x, ret:%d\n",
>> +			arg.ret, ret);
>> +		if (!ret)
>> +			ret = -EIO;
>> +	}
>> +
>> +	tee_shm_free(fw_shm);
>> +
>> +out:
>> +	mutex_unlock(&ctx_lock);
>> +	return ret;
>> +}
>> +EXPORT_SYMBOL_GPL(rproc_tee_load_fw);
>> +
>> +static int rproc_tee_get_loaded_rsc_table(struct rproc *rproc, phys_addr_t *rsc_pa,
>> +					  size_t *table_sz)
>> +{
>> +	struct tee_param param[MAX_TEE_PARAM_ARRAY_MEMBER];
>> +	struct rproc_tee *trproc;
>> +	struct tee_ioctl_invoke_arg arg;
>> +	u64 pa, size;
>> +	int ret;
>> +
>> +	ret = mutex_lock_interruptible(&ctx_lock);
>> +	if (ret)
>> +		return ret;
>> +
>> +	if (!rproc_tee_ctx.dev) {
>> +		ret = -ENODEV;
>> +		goto out;
>> +	}
>> +
>> +	trproc = rproc_to_trproc(rproc);
>> +	if (!trproc) {
>> +		ret = -EINVAL;
>> +		goto out;
>> +	}
>> +
>> +	rproc_tee_prepare_args(trproc, TA_RPROC_CMD_GET_RSC_TABLE, &arg, param, 2);
>> +
>> +	param[1].attr = TEE_IOCTL_PARAM_ATTR_TYPE_VALUE_OUTPUT;
>> +	param[2].attr = TEE_IOCTL_PARAM_ATTR_TYPE_VALUE_OUTPUT;
>> +
>> +	ret = tee_client_invoke_func(rproc_tee_ctx.tee_ctx, &arg, param);
>> +	if (ret < 0 || arg.ret != 0) {
>> +		dev_err(rproc_tee_ctx.dev,
>> +			"TA_RPROC_CMD_GET_RSC_TABLE invoke failed TEE err: %#x, ret:%d\n",
>> +			arg.ret, ret);
>> +		if (!ret)
>> +			ret = -EIO;
>> +		goto out;
>> +	}
>> +
>> +	/* The TA returns each value as two 32-bit words (LSB in a, MSB in b) */
>> +	pa = (param[1].u.value.b << 32) | lower_32_bits(param[1].u.value.a);
>> +	size = (param[2].u.value.b << 32) | lower_32_bits(param[2].u.value.a);
>> +
>> +	if (!size) {
>> +		*rsc_pa = 0;
>> +		*table_sz = 0;
>> +		goto out;
>> +	}
>> +
>> +	/* Reject values the kernel cannot represent instead of truncating them */
>> +	if (!rproc_u64_fit_in_size_t(size) || pa > PHYS_ADDR_MAX) {
>> +		dev_err(rproc_tee_ctx.dev,
>> +			"invalid resource table %#llx+%#llx\n", pa, size);
>> +		ret = -EINVAL;
>> +		goto out;
>> +	}
>> +
>> +	*rsc_pa = pa;
>> +	*table_sz = size;
>> +
>> +out:
>> +	mutex_unlock(&ctx_lock);
>> +	return ret;
>> +}
>> +
>> +/**
>> + * rproc_tee_parse_fw() - Get the resource table from TEE application
>> + * @rproc: Pointer to the struct rproc representing the remote processor
>> + * @fw: Pointer to the firmware structure containing the firmware data and size
>> + *
>> + * This function retrieves the loaded resource table and creates a cached_table
>> + * copy. Since the firmware image is signed and potentially encrypted, the
>> + * firmware must be loaded first to access the loaded resource table.
>> + *
>> + * Return: 0 on success, or an error code on failure
>> + */
>> +int rproc_tee_parse_fw(struct rproc *rproc, const struct firmware *fw)
>> +{
>> +	phys_addr_t rsc_table;
>> +	void *rsc_va;
>> +	size_t table_sz;
>> +	int ret;
>> +
>> +	if (!rproc)
>> +		return -EINVAL;
>> +
>> +	/* We need first to Load the firmware, to be able to get the resource table. */
>> +	ret = rproc_tee_load_fw(rproc, fw);
>> +	if (ret)
>> +		return ret;
>> +
>> +	ret = rproc_tee_get_loaded_rsc_table(rproc, &rsc_table, &table_sz);
>> +	if (ret)
>> +		goto release_fw;
>> +
>> +	/* A missing resource table is valid for some firmware images. */
>> +	if (!table_sz) {
>> +		rproc->table_ptr = NULL;
>> +		rproc->table_sz = 0;
>> +		return 0;
>> +	}
>> +
>> +	/*
>> +	 * We assume here that the memory mapping is the same between the TEE
>> +	 * and Linux kernel contexts. Else a new TEE remoteproc service could be
>> +	 * needed to get a copy of the resource table.
>> +	 */
>> +	rsc_va = memremap(rsc_table, table_sz, MEMREMAP_WC);
>> +	if (!rsc_va) {
>> +		dev_err(rproc_tee_ctx.dev, "Unable to map memory region: %pa+%zx\n",
>> +			&rsc_table, table_sz);
>> +		ret = -ENOMEM;
>> +		goto release_fw;
>> +	}
>> +
>> +	/*
>> +	 * Create a copy of the resource table to have the same behavior as the
>> +	 * ELF loader. This cached table will be used by the remoteproc core
>> +	 * after the remoteproc stops to free resources and for crash recovery
>> +	 * to reapply the settings.
>> +	 * The cached table will be freed by the remoteproc core.
>> +	 */
>> +	rproc->cached_table = kmemdup(rsc_va, table_sz, GFP_KERNEL);
>> +	memunmap(rsc_va);
>> +
>> +	if (!rproc->cached_table) {
>> +		ret = -ENOMEM;
>> +		goto release_fw;
>> +	}
>> +
>> +	rproc->table_ptr = rproc->cached_table;
>> +	rproc->table_sz = table_sz;
>> +
>> +	return 0;
>> +
>> +release_fw:
>> +	rproc_tee_release_fw(rproc);
>> +	return ret;
>> +}
>> +EXPORT_SYMBOL_GPL(rproc_tee_parse_fw);
>> +
>> +/**
>> + * rproc_tee_find_loaded_rsc_table() - Find the loaded resource table loaded by
>> + *				       the TEE application
>> + * @rproc: Pointer to the struct rproc representing the remote processor
>> + * @fw: Pointer to the firmware structure containing the firmware data and size
>> + *
>> + * This function retrieves the physical address and size of the resource table
>> + * loaded by the TEE application.
>> + *
>> + * Return: pointer to the resource table if found, or NULL if not found or size
>> + * is 0
>> + */
>> +struct resource_table *rproc_tee_find_loaded_rsc_table(struct rproc *rproc,
>> +						       const struct firmware *fw)
>> +{
>> +	phys_addr_t rsc_table;
>> +	size_t table_sz;
>> +	int ret;
>> +
>> +	ret = rproc_tee_get_loaded_rsc_table(rproc, &rsc_table, &table_sz);
>> +	if (ret)
>> +		return NULL;
>> +
>> +	rproc->table_sz = table_sz;
>> +	if (!table_sz)
>> +		return NULL;
>> +
>> +	/*
>> +	 * At this step the memory area that contains the resource table should
>> +	 * have been registered by the remote proc platform driver and allocated
>> +	 * by rproc_alloc_registered_carveouts().
>> +	 */
>> +	return rproc_pa_to_va(rproc, rsc_table, table_sz, NULL);
>> +}
>> +EXPORT_SYMBOL_GPL(rproc_tee_find_loaded_rsc_table);
>> +
>> +/**
>> + * rproc_tee_start() - Request the TEE application to start the remote processor
>> + * @rproc: Pointer to the struct rproc representing the remote processor
>> + *
>> + * This function invokes the TA_RPROC_CMD_START command to start the remote
>> + * processor.
>> + *
>> + * Return: 0 on success, negative errno on failure
>> + */
>> +int rproc_tee_start(struct rproc *rproc)
>> +{
>> +	struct tee_param param[MAX_TEE_PARAM_ARRAY_MEMBER];
>> +	struct rproc_tee *trproc;
>> +	struct tee_ioctl_invoke_arg arg;
>> +	int ret;
>> +
>> +	ret = mutex_lock_interruptible(&ctx_lock);
>> +	if (ret)
>> +		return ret;
>> +
>> +	if (!rproc_tee_ctx.dev) {
>> +		ret = -ENODEV;
>> +		goto out;
>> +	}
>> +
>> +	trproc = rproc_to_trproc(rproc);
>> +	if (!trproc) {
>> +		ret = -EINVAL;
>> +		goto out;
>> +	}
>> +
>> +	rproc_tee_prepare_args(trproc, TA_RPROC_CMD_START, &arg, param, 0);
> 
> This all can rather be simplified with a common helper, the locking,
> device check, trproc lookup, invoke and error handling is repeated for
> every TA command here. Something like:
> 
> static int rproc_tee_invoke(struct rproc *rproc, u32 cmd,
> 			    struct tee_param *param, unsigned int num_params)
> {
> 	struct tee_ioctl_invoke_arg arg = {};
> 	struct rproc_tee *trproc;
> 	int ret;
> 
> 	lockdep_assert_held(&ctx_lock);
> 
> 	if (!rproc_tee_ctx.dev)
> 		return -ENODEV;
> 
> 	trproc = rproc_to_trproc(rproc);
> 	if (!trproc)
> 		return -EINVAL;
> 
> 	arg.func = cmd;
> 	arg.session = trproc->session_id;
> 	arg.num_params = num_params;
> 	param[0].attr = TEE_IOCTL_PARAM_ATTR_TYPE_VALUE_INPUT;
> 	param[0].u.value.a = trproc->rproc_id;
> 
> 	ret = tee_client_invoke_func(rproc_tee_ctx.tee_ctx, &arg, param);
> 	if (ret < 0 || arg.ret) {
> 		dev_err(rproc_tee_ctx.dev, "TA cmd %u failed, TEE err: %#x, ret: %d\n",
> 			cmd, arg.ret, ret);
> 		return ret ?: -EIO;
> 	}
> 
> 	eturn 0;
> }
> 
> int rproc_tee_start(struct rproc *rproc)
> {
> 	struct tee_param param[1] = {};
> 
> 	guard(mutex)(&ctx_lock);
> 
> 	return rproc_tee_invoke(rproc, TA_RPROC_CMD_START, param, 1);
> }
> 
> Similarly for stop, release_fw, get_rsc_table and load_fw (which just
> needs to register/free the shm around it). Using guard(mutex) also
> avoids the interruptible lock in the stop and release paths.
> 

Thanks for the advice! It significantly simplifies the code.

Arnaud

>> +
>> +	ret = tee_client_invoke_func(rproc_tee_ctx.tee_ctx, &arg, param);
>> +	if (ret < 0 || arg.ret != 0) {
>> +		dev_err(rproc_tee_ctx.dev,
>> +			"TA_RPROC_CMD_START invoke failed TEE err: %#x, ret:%d\n", arg.ret, ret);
>> +		if (!ret)
>> +			ret = -EIO;
>> +	}
>> +
>> +out:
>> +	mutex_unlock(&ctx_lock);
>> +	return ret;
>> +}
>> +EXPORT_SYMBOL_GPL(rproc_tee_start);
>> +
>> +/**
>> + * rproc_tee_stop() - Request the TEE application to stop the remote processor
>> + * @rproc: Pointer to the struct rproc representing the remote processor
>> + *
>> + * This function invokes the TA_RPROC_CMD_STOP command to stop the remote
>> + * processor.
>> + *
>> + * Return: 0 on success, negative errno on failure
>> + */
>> +int rproc_tee_stop(struct rproc *rproc)
>> +{
>> +	struct tee_param param[MAX_TEE_PARAM_ARRAY_MEMBER];
>> +	struct rproc_tee *trproc;
>> +	struct tee_ioctl_invoke_arg arg;
>> +	int ret;
>> +
>> +	ret = mutex_lock_interruptible(&ctx_lock);
>> +	if (ret)
>> +		return ret;
>> +
>> +	if (!rproc_tee_ctx.dev) {
>> +		ret = -ENODEV;
>> +		goto out;
>> +	}
>> +
>> +	trproc = rproc_to_trproc(rproc);
>> +	if (!trproc) {
>> +		ret = -EINVAL;
>> +		goto out;
>> +	}
>> +
>> +	rproc_tee_prepare_args(trproc, TA_RPROC_CMD_STOP, &arg, param, 0);
>> +
>> +	ret = tee_client_invoke_func(rproc_tee_ctx.tee_ctx, &arg, param);
>> +	if (ret < 0 || arg.ret != 0) {
>> +		dev_err(rproc_tee_ctx.dev,
>> +			"TA_RPROC_CMD_STOP invoke failed TEE err: %#x, ret:%d\n", arg.ret, ret);
>> +		if (!ret)
>> +			ret = -EIO;
>> +	}
>> +
>> +out:
>> +	mutex_unlock(&ctx_lock);
>> +	return ret;
>> +}
>> +EXPORT_SYMBOL_GPL(rproc_tee_stop);
>> +
>> +/**
>> + * rproc_tee_register() - Register a remote processor controlled by the TEE application
>> + * @dev: Client rproc device
>> + * @rproc: Pointer to the struct rproc representing the remote processor
>> + * @tee_phandle: Backend phandle args (np + 1 cell: rproc_id)
>> + *
>> + * The phandle must point to the TEE firmware node.
>> + *
>> + * Return: 0 on success or a negative error code.
>> + */
>> +int rproc_tee_register(struct device *dev, struct rproc *rproc,
>> +		       const struct of_phandle_args *tee_phandle)
>> +{
>> +	struct tee_param param[MAX_TEE_PARAM_ARRAY_MEMBER];
>> +	unsigned int rproc_id;
>> +	struct device_node *tee_np;
>> +	struct tee_ioctl_open_session_arg sess_arg;
>> +	struct tee_client_device *tee_device;
>> +	struct device_link *link;
>> +	struct rproc_tee *trproc;
>> +	int ret;
>> +
>> +	if (!tee_phandle || !tee_phandle->np || tee_phandle->args_count < 1)
>> +		return -EINVAL;
>> +
>> +	rproc_id = tee_phandle->args[0];
>> +	tee_np = tee_phandle->np;
>> +
>> +	ret = mutex_lock_interruptible(&ctx_lock);
>> +	if (ret)
>> +		return ret;
>> +
>> +	ret = rproc_tee_sanity_check(tee_np);
>> +	if (ret)
>> +		goto out;
>> +
>> +	trproc = kzalloc_obj(*trproc);
>> +	if (!trproc) {
>> +		ret = -ENOMEM;
>> +		goto out;
>> +	}
>> +
>> +	tee_device = to_tee_client_device(rproc_tee_ctx.dev);
>> +	memset(&sess_arg, 0, sizeof(sess_arg));
>> +	memcpy(sess_arg.uuid, tee_device->id.uuid.b, TEE_IOCTL_UUID_LEN);
>> +
>> +	sess_arg.clnt_login = TEE_IOCTL_LOGIN_REE_KERNEL;
>> +	sess_arg.num_params = 1;
>> +
>> +	param[0] = (struct tee_param) {
>> +		.attr = TEE_IOCTL_PARAM_ATTR_TYPE_VALUE_INPUT,
>> +		.u.value.a = rproc_id,
>> +	};
>> +
>> +	ret = tee_client_open_session(rproc_tee_ctx.tee_ctx, &sess_arg, param);
>> +	if (ret < 0 || sess_arg.ret != 0) {
>> +		dev_err(dev, "tee_client_open_session failed, err: %#x\n",
>> +			sess_arg.ret);
>> +		if (!ret)
>> +			ret = -EINVAL;
>> +		goto free_trproc;
>> +	}
>> +
>> +	trproc->rproc_id = rproc_id;
>> +	trproc->session_id = sess_arg.session;
>> +	trproc->session_open = true;
>> +	trproc->rproc = rproc;
>> +
>> +	/* Create device link between the rproc device and the TEE device */
>> +	link = device_link_add(dev, rproc_tee_ctx.dev,
>> +			       DL_FLAG_AUTOREMOVE_CONSUMER);
>> +	if (!link) {
>> +		ret = -ENOMEM;
>> +		goto close_tee;
>> +	}
>> +
>> +	list_add(&trproc->node, &rproc_tee_ctx.rproc_list);
>> +	mutex_unlock(&ctx_lock);
>> +
>> +	ret = rproc_add(rproc);
>> +	if (ret)
>> +		goto del_trproc;
>> +
>> +	return 0;
>> +
>> +del_trproc:
>> +	mutex_lock(&ctx_lock);
>> +	list_del(&trproc->node);
>> +close_tee:
>> +	/* The backend may have been removed while ctx_lock was released */
>> +	if (trproc->session_open &&
>> +	    tee_client_close_session(rproc_tee_ctx.tee_ctx, trproc->session_id))
>> +		dev_err(dev, "tee_client_close_session failed\n");
>> +free_trproc:
>> +	kfree(trproc);
>> +out:
>> +	mutex_unlock(&ctx_lock);
>> +	return ret;
>> +}
>> +EXPORT_SYMBOL_GPL(rproc_tee_register);
>> +
>> +/**
>> + * rproc_tee_unregister - Unregister a remote processor controlled by the TEE
>> + *                        application.
>> + * @dev: Pointer to client rproc device
>> + * @rproc: Pointer to the struct rproc representing the remote processor
>> + *
>> + * This function unregisters a remote processor previously registered by the
>> + * rproc_tee_register() function.
>> + *
>> + * Return: Returns 0 on success, or an error code on failure
>> + */
>> +int rproc_tee_unregister(struct device *dev, struct rproc *rproc)
>> +{
>> +	struct rproc_tee *trproc;
>> +	int ret = 0;
>> +
>> +	/*
>> +	 * Always unregister the rproc: the caller frees it afterwards. ctx_lock
>> +	 * must not be held, stopping the remote processor calls the TEE ops.
>> +	 */
>> +	rproc_del(rproc);
>> +
>> +	mutex_lock(&ctx_lock);
>> +
>> +	trproc = rproc_to_trproc(rproc);
>> +	if (!trproc) {
>> +		ret = -EINVAL;
>> +		goto out_unlock;
>> +	}
>> +
>> +	/* The backend may have been removed while ctx_lock was released */
>> +	if (trproc->session_open) {
>> +		ret = tee_client_close_session(rproc_tee_ctx.tee_ctx,
>> +					       trproc->session_id);
>> +		if (ret < 0)
>> +			dev_err(dev, "tee_client_close_session failed, err: %d\n",
>> +				ret);
>> +	}
>> +
>> +	list_del(&trproc->node);
>> +	kfree(trproc);
>> +
>> +out_unlock:
>> +	mutex_unlock(&ctx_lock);
>> +	return ret;
>> +}
>> +EXPORT_SYMBOL_GPL(rproc_tee_unregister);
>> +
>> +static int rproc_tee_ctx_match(struct tee_ioctl_version_data *ver,
>> +			       const void *data)
>> +{
>> +	/* Today we support only OP-TEE; could be extended to other TEEs */
>> +	return ver->impl_id == TEE_IMPL_ID_OPTEE;
>> +}
>> +
>> +static const struct tee_client_device_id rproc_tee_id_table[] = {
>> +	{UUID_INIT(0x80a4c275, 0x0a47, 0x4905, 0x82, 0x85, 0x14, 0x86, 0xa9, 0x77, 0x1a, 0x08)},
>> +	{ /* sentinel */ }
>> +};
>> +MODULE_DEVICE_TABLE(tee, rproc_tee_id_table);
>> +
>> +static int rproc_tee_probe(struct tee_client_device *tee_dev)
>> +{
>> +	struct device *dev = &tee_dev->dev;
>> +	struct tee_context *tee_ctx;
>> +	int ret;
>> +
>> +	/* Open context with TEE driver */
>> +	tee_ctx = tee_client_open_context(NULL, rproc_tee_ctx_match, NULL, NULL);
>> +	if (IS_ERR(tee_ctx))
>> +		return PTR_ERR(tee_ctx);
>> +
>> +	ret = mutex_lock_interruptible(&ctx_lock);
>> +	if (ret)
>> +		goto close_ctx;
>> +
>> +	rproc_tee_ctx.dev = dev;
>> +	rproc_tee_ctx.tee_ctx = tee_ctx;
>> +
>> +	mutex_unlock(&ctx_lock);
>> +
>> +	return 0;
>> +
>> +close_ctx:
>> +	tee_client_close_context(tee_ctx);
>> +	return ret;
>> +}
>> +
>> +static void rproc_tee_remove(struct tee_client_device *tee_dev)
>> +{
>> +	struct rproc_tee *trproc;
>> +
>> +	mutex_lock(&ctx_lock);
>> +	/*
>> +	 * Remote processors still registered keep their entry, freed by
>> +	 * rproc_tee_unregister(), but their session must be closed before
>> +	 * the TEE context.
>> +	 */
>> +	list_for_each_entry(trproc, &rproc_tee_ctx.rproc_list, node) {
>> +		if (!trproc->session_open)
>> +			continue;
>> +		tee_client_close_session(rproc_tee_ctx.tee_ctx, trproc->session_id);
>> +		trproc->session_open = false;
> 
> Isn't the device link added in rproc_tee_register() already ensuring that
> the remoteproc device gets unbound (calling rproc_tee_unregister()) before
> the TEE device is removed? If yes then this session_open book keeping can
> rather be dropped.
> 
> -Sumit
> 
>> +	}
>> +	rproc_tee_ctx.dev = NULL;
>> +	tee_client_close_context(rproc_tee_ctx.tee_ctx);
>> +	rproc_tee_ctx.tee_ctx = NULL;
>> +	mutex_unlock(&ctx_lock);
>> +}
>> +
>> +static struct tee_client_driver rproc_tee_fw_driver = {
>> +	.id_table	= rproc_tee_id_table,
>> +	.probe		= rproc_tee_probe,
>> +	.remove		= rproc_tee_remove,
>> +	.driver		= {
>> +		.name		= KBUILD_MODNAME,
>> +	},
>> +};
>> +
>> +module_tee_client_driver(rproc_tee_fw_driver);
>> +
>> +MODULE_DESCRIPTION("remote processor TEE module");
>> +MODULE_LICENSE("GPL");
>> diff --git a/include/linux/remoteproc_tee.h b/include/linux/remoteproc_tee.h
>> new file mode 100644
>> index 000000000000..4d8e7df8f15e
>> --- /dev/null
>> +++ b/include/linux/remoteproc_tee.h
>> @@ -0,0 +1,88 @@
>> +/* SPDX-License-Identifier: GPL-2.0-or-later */
>> +/*
>> + * Copyright(c) 2025 STMicroelectronics
>> + */
>> +
>> +#ifndef REMOTEPROC_TEE_H
>> +#define REMOTEPROC_TEE_H
>> +
>> +#include <linux/tee_drv.h>
> 
> nit: tee_drv.h isn't needed in this header.
> 
> -Sumit
> 

