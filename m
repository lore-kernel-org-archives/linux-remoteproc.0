Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.65.8
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796997130;
	b=mU2bvxzicTh5ay4oaz+NHnaIvezU1sm769u0mo+NVmmfTWSAqah9AJ/EdgVn6yw5tehS
	 L9VAhDiy7rBpz2DnW0PH6aeGSEyyDSIrBdVRs1MeT/4NF80YB8HuIDyrpCiU2yFDZkzis
	 G0lNlKY8mCVByICpg7hUNVvy7RiMVgB7CTGjoC3E5cfFMW7t8jz9F4ngN+0wkdAraSiWj
	 BswoSKUPQm8963IeFKreDNwkmOmj8HPvKMczjFVqU4wHQDWSkfFzTuFoTaR7oDNtqR9cl
	 gg5ejQYruQBfe9WvpKKL9ZEe2tO2hhvRWCoaBPGhTSBPZTycBmy4vIE81+e7zh42a7w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796997130;
	h=DMARC-Filter:DKIM-Signature:Received:Received:
	 X-MS-Exchange-Authentication-Results:Received-SPF:Received:Received:
	 Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-ID:References:In-Reply-To:To:CC:
	 X-Mailer:X-Originating-IP:X-ClientProxiedBy:X-EOPAttributedMessage:
	 X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
	 X-MS-Office365-Filtering-Correlation-Id:X-MS-Exchange-SenderADCheck:
	 X-MS-Exchange-AntiSpam-Relay:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-Id:
	 X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=sT3M6jt4eKBQN4WKYoeO/h2GU/3NdWe9dBpMCV5D7t8=;
	b=YUaMZiJO9yjfn33CvRetEtDZLJjuyNhsgneQhslOGKYA8heXn1ocXD7phebzCg9I2X7H
	 LYo2K7uHHhzd4bXSyon1spclvXfKcmXsBhhzSHFKUuBepwsi28l5j7q8MWLwVM8tGFeRQ
	 4K6+KdRBVAD5yIOMI+avakksez3IL/478ZQjv1loqLJte+VLH3IpLBIQfHvLhHBzkH5K9
	 lBV7OdRzXviCH2Spkv2mhMY5sF7bRCm9YfxPrUxzYL6WdQ6p8PVfIjtC86zo39uGjGZWm
	 NWlPIjM5YIU/6/GuPc6qtn4Tqcm77lxtNwwaj+GUPQrZ4x/cTrT6xjC81/DhD3FSj0g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=foss.st.com;
	spf=pass smtp.mailfrom=foss.st.com;
	dkim=pass header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=IgXdRjJp;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.65.8
Received: from DU2PR03CU002.outbound.protection.outlook.com (mail-northeuropeazon11011008.outbound.protection.outlook.com [52.101.65.8])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 94CB1606A32F;
	Fri, 11 Dec 2026 13:52:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 94CB1606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=foss.st.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=foss.st.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=IgXdRjJp
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=W8zchJb4NV1Xk6/BBRR6r+IqpYzesEnZKZNZL7m9Bteuy0Rhpn09q7yGRhui+n4VO5XY/ilFOhVDw8BQoZ+4tXtBIO8DYMONzXM0clvDVhpkPvKd11JvCRc9nMIbcSrw+QVzxJGFtquSHNvuFIvm8+dOPDxOO14XF7CXOH0PCO1fVwsyh07lPWHk7J3svQzxnl8VpjEMGfYEiVWr+ox72ijeUiVETb+qBXaqRJAHcCcheqyMiusnpbDjrOcLkqns+EU9pSf3rjW2BcKGmVHWG4VC8o2V4C7EgwrRPkaMr4WJ6Qio65ihoNzYdd7/Q+N4vdSTAGUKSDlicTkJ2dDRew==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=sT3M6jt4eKBQN4WKYoeO/h2GU/3NdWe9dBpMCV5D7t8=;
 b=idVyBu1/8SWDcTn2WbdcGnFb1C3ozUxFuZmMhHJx2s5h9DCYfIx9MT5VWvRg5z1FWcqg6WmddsTD6KYgZV9hyVATa1j95re0h1zm10KJk3Gjxn6QHgVo7bGfzUOWQssVt5B7e9fBrmPAGrlgj8nTp8u+JjVc+M13foh9b5kulSSe3RFBa/IQSkzTtcN7seTDzQaDyiM7a5LtzXHjs/eXXOcHnbPUHf0HkT1RAh04iEg73QuNPO44bYCPSexMHDALZNb02XiAuBQmozcfQ5UoSTAeDCfZHBPE53s0pV61tMHvvo9fubE9IJRpM1Zq7LZNTEBKLYCKlM7/1I2m7kL5lg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=fail (sender ip is
 164.130.1.59) smtp.rcpttodomain=st-md-mailman.stormreply.com
 smtp.mailfrom=foss.st.com; dmarc=fail (p=none sp=none pct=100) action=none
 header.from=foss.st.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=foss.st.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=sT3M6jt4eKBQN4WKYoeO/h2GU/3NdWe9dBpMCV5D7t8=;
 b=IgXdRjJp9CPK4Jl6U64fB8pfz23pt4kyk//G1jjU9pyuH+KVwVF4ALLk1AW61GPvNaW+aEJ7m+gKRX0DGCGLlGgK++ktjtKtAfP+Ouazu4yJvfR134tPQIs1YvCX4lJTW8GbTSp5CWCVaGkYNmQ0v9awrb3uoFwPFQGHdEfLliiZe6McjZn6a1LnuPSCTGHwZ/ZnAL+9zo70PuWsNYhfIPYO42V7bcOafnzaZ+pCgrAObF5qwMLHag5fOhbS7nYiOuNarqFBtb05Z0v68LyMjm4kf/dWLWtOoovNjg4jzjW7WxBPKg2zVgtDsLySMjIil7wz0K9auxmpTMp4IyDVHA==
Received: from DUZPR01CA0085.eurprd01.prod.exchangelabs.com
 (2603:10a6:10:46a::17) by DU0PR10MB6060.EURPRD10.PROD.OUTLOOK.COM
 (2603:10a6:10:3e3::7) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.2; Fri, 11 Dec
 2026 13:52:04 +0000
Received: from DU2PEPF00028D08.eurprd03.prod.outlook.com
 (2603:10a6:10:46a:cafe::72) by DUZPR01CA0085.outlook.office365.com
 (2603:10a6:10:46a::17) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Fri,
 11 Dec 2026 13:52:03 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=fail (sender IP
 is 164.130.1.59) smtp.mailfrom=foss.st.com; dkim=none (message not signed)
 header.d=none;dmarc=fail action=none header.from=foss.st.com;
Received-SPF: Fail (protection.outlook.com: domain of foss.st.com does not
 designate 164.130.1.59 as permitted sender) receiver=protection.outlook.com;
 client-ip=164.130.1.59; helo=smtpO365.st.com;
Received: from smtpO365.st.com (164.130.1.59) by
 DU2PEPF00028D08.mail.protection.outlook.com (10.167.242.168) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Fri, 11 Dec 2026 13:52:03 +0000
Received: from STKDAG1NODE2.st.com (10.75.128.133) by smtpo365.st.com
 (10.250.44.71) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Fri, 11 Dec
 2026 14:53:14 +0100
Received: from localhost (10.48.87.127) by STKDAG1NODE2.st.com (10.75.128.133)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Fri, 11 Dec
 2026 14:52:02 +0100
From: Arnaud Pouliquen <arnaud.pouliquen@foss.st.com>
Date: Fri, 11 Dec 2026 14:51:53 +0100
Subject: [PATCH v24 3/6] remoteproc: Introduce optional release_fw
 operation
X-Mailing-List: linux-remoteproc@vger.kernel.org
List-Id: <linux-remoteproc.vger.kernel.org>
List-Post: <mailto:linux-remoteproc@vger.kernel.org>
List-Help: <mailto:linux-remoteproc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-remoteproc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-remoteproc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-remoteproc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-ID: <20261211-rproc_tee_v23-b4-v24-3-d447103b16aa@foss.st.com>
References: <20261211-rproc_tee_v23-b4-v24-0-d447103b16aa@foss.st.com>
In-Reply-To: <20261211-rproc_tee_v23-b4-v24-0-d447103b16aa@foss.st.com>
To: Bjorn Andersson <andersson@kernel.org>, Mathieu Poirier
	<mathieu.poirier@linaro.org>, Rob Herring <robh@kernel.org>, "Krzysztof
 Kozlowski" <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, "Maxime
 Coquelin" <mcoquelin.stm32@gmail.com>, Alexandre Torgue
	<alexandre.torgue@foss.st.com>, Fabien Dessenne
	<fabien.dessenne@foss.st.com>, Arnaud Pouliquen
	<arnaud.pouliquen@foss.st.com>, Philipp Zabel <p.zabel@pengutronix.de>
CC: <linux-remoteproc@vger.kernel.org>, <devicetree@vger.kernel.org>,
	<linux-stm32@st-md-mailman.stormreply.com>,
	<linux-arm-kernel@lists.infradead.org>, <linux-kernel@vger.kernel.org>
X-Mailer: b4 0.16.0
X-ClientProxiedBy: STKCAS1NODE1.st.com (10.75.128.134) To STKDAG1NODE2.st.com
 (10.75.128.133)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DU2PEPF00028D08:EE_|DU0PR10MB6060:EE_
X-MS-Office365-Filtering-Correlation-Id: e805e184-9301-4d49-c67d-08df578defff
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|7416014|376014|82310400026|36860700016|23010399003|1800799024|11063799006|56012099006|5023799004|6133799003|921020|18002099003|22082099003|10067099003|261021135927099003|261021123027099003|261026140227099003|261022115727099003|261021121427099003|261022105027099003|261026121527099003|261022075727099003|261009223027099003|261102123227099003|261028144727099003;
X-Microsoft-Antispam-Message-Info:
	1KjxzuuDQjJCQHo36HkRNddv3iphY2ztH9FlReb02VPgKWXjAtv0Z1bHFFhrEAljzp9hSE4iIQTOtlgzZ0LczmflLe1aE6al67hH2Q+q0hmyBMsJdvGY9u/9AKMMZ7uVofvPH7tbDoz4KaHW8hELD1snFbl1H9MUt+SQvRxi4OY3j4uv0IFdTYKoxfLXJ0xRmggj9W5tzZpg7hY10Bnt6BMcHSBKmvxnhbaszKi28hoRwTvCRqtrBAX9JlQP/5ECYU+VPMZGnCsCzA3xLAx8Q3/44NzzOjSZYBr2td2CHjIZnv+mZcgCHVLDkbv5t8AfWafD+J7Ivb0OFqGiv00yyjbf6LAg0KfXwcfsXcQDVUHBHrxQ9DlYRcqcr5gFfbfJzAnU3Uu/hplw6OCpGuyNrcJJeOeSrFPgqeBzKx6xs9A9JUfPE99VRpoyLEU4w7uzbh1PrtVmziGeYFIhNz6iE8/ftUvWblv9qZLRAJlk2P5ebwh4ivDAiqleXBBe1PcDWiwKFx2O3NPCS+bUHbIP9hrmzkPZ6Xav22TmcJAPyfrvFO6JgJP4fqmP1aQ/bJyeX/cg11r32nwsy2OUAoOdtOVWNcNNeeZggmnPQN6NnPERqBRn3iNEkyyvPHijQbItOBQAbohmLBDcBuCB+7ptwljLdOxqGlEldbgyoka7kgZvtSPFT8PCU8qKXD36n0ofIdsqHbWFdyeQyQE2L7OvuTJJVrRRgXwKLx9Vwy3O2Zz8bk1iOmYXZdVncE8KeeFf
X-Forefront-Antispam-Report:
	CIP:164.130.1.59;CTRY:IT;LANG:en;SCL:1;SRV:;IPV:CAL;SFV:NSPM;H:smtpO365.st.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(7416014)(376014)(82310400026)(36860700016)(23010399003)(1800799024)(11063799006)(56012099006)(5023799004)(6133799003)(921020)(18002099003)(22082099003)(10067099003)(261021135927099003)(261021123027099003)(261026140227099003)(261022115727099003)(261021121427099003)(261022105027099003)(261026121527099003)(261022075727099003)(261009223027099003)(261102123227099003)(261028144727099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	FnqF0NSjwWx1VhBt+StSudvOWE18KcvKllS2sFnxN1fkcMnmDt0aWuwPk1xbkzDVamkQ82VJpG7stAdVBEN/eQrCCBviCbOJzFwyEUWgo1S07jCVkWIeAFDNwQ9bzZ4l/JoAIMufhC1mc1nOLBtNoNw6M48qOnrAHgIx4cGNve3UAujrPH6aLPWg81uyWc4ZInWnHr3nKZ5LZfHfVkgPcCdC4PY7BIsEmTNYkd29019NBATuV3BpARVKyUgH7EcIvB+h3suIBrbqun9uJGnAPyLJonbyqKaGRRMezvt300yR7/h3FgwmLk7Jw2DpigCG1BdHDrZ+ZkcvN80MrpKW+AEo+UBdhi+4sVI8VvXSzPCzDu6npOlT9PWM1ppP1vQkbNarams57+6Iheu7Z08/IK/W7rBn1PVMDzu7dD2H9fOsBO4GR7q1kmYIHADp/yYB
X-OriginatorOrg: foss.st.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 11 Dec 2026 13:52:03.7276
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: e805e184-9301-4d49-c67d-08df578defff
X-MS-Exchange-CrossTenant-Id: 75e027c9-20d5-47d5-b82f-77d7cd041e8f
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=75e027c9-20d5-47d5-b82f-77d7cd041e8f;Ip=[164.130.1.59];Helo=[smtpO365.st.com]
X-MS-Exchange-CrossTenant-AuthSource:
	DU2PEPF00028D08.eurprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DU0PR10MB6060

The release_fw operation allows releasing remote processor resources
configured during rproc_parse_fw() and rproc_load_segments().
For example, it can release carveouts mapped during these operations.

This operation is invoked in the following cases:
 - When an error occurs during remote processor boot.
 - When an error occurs during remote processor recovery start.
 - After stopping the remote processor.

This operation is required for the remoteproc_tee implementation following
a stop or upon encountering an error. Since the remoteproc image is loaded
during resource table parsing, multiple failure scenarios may occur prior
to remote processor startup, including issues with resource handling and
carveout allocation.

Signed-off-by: Arnaud Pouliquen <arnaud.pouliquen@foss.st.com>

---

Updates from version 18:
- Rewrite rproc_ops::release_fw documentation
- Improve commit message

Updates from version 16:
- Removed the rproc:load_fw() ops introduced in previous version.
- Removed duplicate calls to rproc_release_fw in rproc_fw_boot and rproc_boot.
---
 drivers/remoteproc/remoteproc_core.c     | 6 ++++++
 drivers/remoteproc/remoteproc_internal.h | 6 ++++++
 include/linux/remoteproc.h               | 5 +++++
 3 files changed, 17 insertions(+)

diff --git a/drivers/remoteproc/remoteproc_core.c b/drivers/remoteproc/remoteproc_core.c
index 49ea577cae81..390d68470c7c 100644
--- a/drivers/remoteproc/remoteproc_core.c
+++ b/drivers/remoteproc/remoteproc_core.c
@@ -1869,6 +1869,8 @@ static int rproc_boot_recovery(struct rproc *rproc)
 
 	/* boot the remote processor up again */
 	ret = rproc_start(rproc, firmware_p);
+	if (ret)
+		rproc_release_fw(rproc);
 
 	release_firmware(firmware_p);
 
@@ -2020,6 +2022,8 @@ int rproc_boot(struct rproc *rproc)
 		}
 
 		ret = rproc_fw_boot(rproc, firmware_p);
+		if (ret)
+			rproc_release_fw(rproc);
 
 		release_firmware(firmware_p);
 	}
@@ -2072,6 +2076,8 @@ static int __rproc_shutdown(struct rproc *rproc, bool force)
 
 	rproc_disable_iommu(rproc);
 
+	rproc_release_fw(rproc);
+
 	/* Free the copy of the resource table */
 	kfree(rproc->cached_table);
 	rproc->cached_table = NULL;
diff --git a/drivers/remoteproc/remoteproc_internal.h b/drivers/remoteproc/remoteproc_internal.h
index d587a3301811..fa6c43c72a4b 100644
--- a/drivers/remoteproc/remoteproc_internal.h
+++ b/drivers/remoteproc/remoteproc_internal.h
@@ -275,4 +275,10 @@ bool rproc_u64_fit_in_size_t(u64 val)
 	return val <= SIZE_MAX;
 }
 
+static inline void rproc_release_fw(struct rproc *rproc)
+{
+	if (rproc->ops->release_fw)
+		rproc->ops->release_fw(rproc);
+}
+
 #endif /* REMOTEPROC_INTERNAL_H */
diff --git a/include/linux/remoteproc.h b/include/linux/remoteproc.h
index 80488b6077e1..7ecb5754a678 100644
--- a/include/linux/remoteproc.h
+++ b/include/linux/remoteproc.h
@@ -93,6 +93,10 @@ enum rsc_handling_status {
  * @panic:	optional callback to react to system panic, core will delay
  *		panic at least the returned number of milliseconds
  * @coredump:	  collect firmware dump after the subsystem is shutdown
+ * @release_fw:	Optional function to release resources allocated during
+ *		parse_fw() or load() operations. This function is called after
+ *		stopping the remote processor or in case of an error during the
+ *		boot or recovery sequence.
  */
 struct rproc_ops {
 	int (*prepare)(struct rproc *rproc);
@@ -118,6 +122,7 @@ struct rproc_ops {
 	u64 (*get_boot_addr)(struct rproc *rproc, const struct firmware *fw);
 	unsigned long (*panic)(struct rproc *rproc);
 	void (*coredump)(struct rproc *rproc);
+	void (*release_fw)(struct rproc *rproc);
 };
 
 /**

-- 
2.43.0

