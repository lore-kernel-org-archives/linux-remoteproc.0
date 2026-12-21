Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.162.40
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797845486;
	b=3SqEvMp+0EI4o8aChxqLRBHdBCcfyFsVPJELujuBcoJWPhICQC5KUu63ZmcZJtezAY9D
	 qxMKmzeRhQLOLAKhKrHCSLR4Bsakcprc8b1e/LLDREjZ2nOi75r8eZb6/T44LuVisobGg
	 nGvZMwrXAfS1F2aYnHpF/FrZm3tshJKOZS05GRUCNM6QPf1kGAhdmhhld+6HjJmTSOB5I
	 yUrL48eeXSY3qS9/BmVqcbOZDa1aUTmqrmZPPJl2q4OezxQgYXDlGk5fotH8NrBQ7PP1c
	 HkOmIE5eFDtKG5CKjZuX8PZym7w51HHtpDboj2cc993SNkggeM/Ob0Z8ShOQcKA9n9A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797845486;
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
	bh=lFiQp/a7sBz/f4/o0Zx4fPO96njULXLQwfIxqOvliXU=;
	b=eYdGjTcmOU8p3JwVtbIVtLpk2TRGwf7dQPU8FDCM2dVqPJamjpI5xJADz3Dq7kiD/Yzo
	 rZhj6yAulKRpoTPcPtscLh1TbOSTMQzv1hzoGLRrU0fGRhGT8BHcGD1aD5qMD4JHZUKDW
	 MRs8KdvFgNvf0cslXQviQlSwMDDxg9ZeLyhdSzgp51hOgE38GUFyWrlriMmpcLmZ8HWNl
	 J6Q8J/kTPGx87Q8ElvLQoMHv2qCcsQ9KHSv5X1x13+msEwe1HBM7XBI6IKTrizr90J2Ii
	 /P1z+iAy7+92vBxApeJsPeHosGSa5lXpad8R1bdzHMzZeRSwn1Gtu8bpe4zJXlvOLpw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=foss.st.com;
	spf=pass smtp.mailfrom=foss.st.com;
	dkim=pass header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=VpBHGFMo;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.162.40
Received: from PA4PR04CU001.outbound.protection.outlook.com (mail-francecentralazon11013040.outbound.protection.outlook.com [40.107.162.40])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AF976606A332;
	Mon, 21 Dec 2026 09:31:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AF976606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=foss.st.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=foss.st.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=VpBHGFMo
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=DSCJMGd3Ut8PvDA4pL5qlyhZJ74bXW5JIZiKZBisPNWfbYCNvbnHW1i2tPce+03kHFO1AjBJAt1YVBQkgYJ4fiaK6HONuZKspDchyOlIDK5I6I3qoRMeFq3v4LXCShPdJuGqzItzCK6c0wkooY2RaQezWqBmbmQRd6tqFiy/8Q5KzvCj9rEF+cnwBfq2B/f9+Q919G5XISwPpBrD6kh6BOhaUsB52KtTx35nSkNAolDpPKpP2A3xuOFkaAZ8YTVWZkjl2rSyjCcSWTdOCzeDS4l1ha5SXGlUG/UaPr+JBM1a/mllj7TJzPEn+8VQc2PljeCqMDAL2xN2JTAoEggmBQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=lFiQp/a7sBz/f4/o0Zx4fPO96njULXLQwfIxqOvliXU=;
 b=hs02dtyPVo0GhJIzAE1J0m2iKfoCfqAu/nTZyd6LVN6UoFsBuX6FXZ1BtAtPEYMUw3WBbqFy8hlCPKocAiXjDfKea/WT0pCP5e7Cg8fv0xW6E33FFran9YFcIkJ75HaAPSt0iGnzhDsIA6X/jHQIxKl/ZD7JkHyWORp7vM4rSAyeK9UGUZNZODU4SqgZ7GddXOZ0e+Rt/TZ2i7azHaPimEjLpAwkj148+bOqbz+rSq7rwGcwnQLvN5or0TDnEPUWpTc1/GFEgXGz/B0wJ1Om8WkNQZsYlZvG7PYtNnXKEFm9mVb+h7Tkt6IL81sMdOR6GUExqAX+hi1c0O2oW+xzEg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=fail (sender ip is
 164.130.1.60) smtp.rcpttodomain=kernel.org smtp.mailfrom=foss.st.com;
 dmarc=fail (p=none sp=none pct=100) action=none header.from=foss.st.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=foss.st.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=lFiQp/a7sBz/f4/o0Zx4fPO96njULXLQwfIxqOvliXU=;
 b=VpBHGFMoFoJHzcX4cv+8GVHfih/V1iz8Ge6djB2DaXTuXqyj1ESwAju00D2YZUkcoPlMoWcHSPuRgqDqbx2ufBDgvVFw20ghBYolawZZkbPXBpN69lmiNuqej/LHwW8DMxT+FISViCpLtTIxXiJvwXPO4axCHzx8v8tCP0ERWIX4bt2tqbvlubNNp9UTX0AwmH89cvRW70JmnHUf83M1gdUnle8qbOjFdbdnLvdXDfHZv/SLD89+UYrRrrYaulTU7UCdYovToQSo0U5XEajNxEzSWHVhzucKm+nSoNBn0+/MinLWwIl38AYMmE9a4ufKHzX6hveKt/FzgDZIX1FDoA==
Received: from AS9PR04CA0113.eurprd04.prod.outlook.com (2603:10a6:20b:531::18)
 by AS1PR10MB5722.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:20b:47d::7) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.13; Mon, 21 Dec
 2026 09:31:12 +0000
Received: from AMS1EPF0000009A.eurprd02.prod.outlook.com
 (2603:10a6:20b:531:cafe::36) by AS9PR04CA0113.outlook.office365.com
 (2603:10a6:20b:531::18) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Mon,
 21 Dec 2026 09:31:12 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=fail (sender IP
 is 164.130.1.60) smtp.mailfrom=foss.st.com; dkim=none (message not signed)
 header.d=none;dmarc=fail action=none header.from=foss.st.com;
Received-SPF: Fail (protection.outlook.com: domain of foss.st.com does not
 designate 164.130.1.60 as permitted sender) receiver=protection.outlook.com;
 client-ip=164.130.1.60; helo=smtpO365.st.com;
Received: from smtpO365.st.com (164.130.1.60) by
 AMS1EPF0000009A.mail.protection.outlook.com (10.167.242.71) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Mon, 21 Dec 2026 09:31:12 +0000
Received: from STKDAG1NODE2.st.com (10.75.128.133) by smtpO365.st.com
 (10.250.44.72) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Mon, 21 Dec
 2026 10:32:49 +0100
Received: from localhost (10.48.87.127) by STKDAG1NODE2.st.com (10.75.128.133)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Mon, 21 Dec
 2026 10:31:11 +0100
From: Arnaud Pouliquen <arnaud.pouliquen@foss.st.com>
Date: Mon, 21 Dec 2026 10:30:59 +0100
Subject: [PATCH v25 2/6] remoteproc: core: Introduce rproc_pa_to_va helper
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
Message-ID: <20261221-rproc_tee_v23-b4-v25-2-4d6ee8c549af@foss.st.com>
References: <20261221-rproc_tee_v23-b4-v25-0-4d6ee8c549af@foss.st.com>
In-Reply-To: <20261221-rproc_tee_v23-b4-v25-0-4d6ee8c549af@foss.st.com>
To: Bjorn Andersson <andersson@kernel.org>, Mathieu Poirier
	<mathieu.poirier@linaro.org>, Rob Herring <robh@kernel.org>, "Krzysztof
 Kozlowski" <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, "Maxime
 Coquelin" <mcoquelin.stm32@gmail.com>, Alexandre Torgue
	<alexandre.torgue@foss.st.com>, Arnaud Pouliquen
	<arnaud.pouliquen@foss.st.com>, Philipp Zabel <p.zabel@pengutronix.de>,
	"Sumit Garg" <sumit.garg@kernel.org>
CC: <linux-remoteproc@vger.kernel.org>, <devicetree@vger.kernel.org>,
	<linux-stm32@st-md-mailman.stormreply.com>,
	<linux-arm-kernel@lists.infradead.org>, <linux-kernel@vger.kernel.org>
X-Mailer: b4 0.13.0
X-ClientProxiedBy: STKCAS1NODE1.st.com (10.75.128.134) To STKDAG1NODE2.st.com
 (10.75.128.133)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: AMS1EPF0000009A:EE_|AS1PR10MB5722:EE_
X-MS-Office365-Filtering-Correlation-Id: 488aabb6-98ae-438e-1c09-08df5f452708
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|7416014|376014|1800799024|36860700016|23010399003|82310400026|18002099003|22082099003|921020|10067099003|261021121427099003|261009223027099003|261022105027099003|261026121527099003|261102130727099003|261026140227099003|261028144727099003|261102123227099003|261022075727099003|6133799003|56012099006|11063799006;
X-Microsoft-Antispam-Message-Info:
	Ovar3z2I1/ie2DbMVDYPNKIkYZ/hjDj2PiKOF9bXqy27vOqz+fpTGxnjnpdTnXnCsrJG3DlYZqsI1a+19Xcr97OO9gp4i63QBwo1cY+NBj3wrNKjz6HTqKvUPSY9U1i40BRg72Oozwlw7qNmYQXAHe/0wd0Jtv0YtyIqkwRjzKzxosLMefKt8nCvHgDuG2nIXEpw2T8yj43EbsewGQtY4RwzcM+MSFHZc4oEw1nAP9/dZsQO5by+CbNqbhHdTSdcA8S4Ao87UdR1dYDJKceHEvdABfzaWti8aVoFrWXneg8Hft+BMX5uIutZ+TB2QOuJWx//rSdVoRFg9XGMN93SmdhdrN0UcO8l8UR3Sx9p/xE3wYVxA79QMTh3U1OrFZ/kbpTtUSrETkRxoFJ9rcAjxKxLOAxDrVqGBIUZWLBBEwmekKU+z/mK3vadUOMmeEahVcKrnDM4dzrB2TCJWL2dVPdnHbBlemG6VwJ7OouNBPQjhNySZNHP+mRJkbBeCFJ9Pn98MbldCtoX2mlD6K5iDyNUL9KUQtC87RgLRdM3tbqLhPnif/XOhRHWCYaKMZooHfFgshFpoInCv59KXXze/8wmnaoM4n42rOeeuwz+kc8DdTw12Z47anQ+NN7b8HMKzcT28+BIZx8sajgbhzwEtCoemL6il0IMVA1V5D82+861uaquA6jFk7oebK2khhb9E5klJxuusC9MytlP8BKxMk14PzXbTC2YcQ1QiTyEmaGpOlag0Jgk2WNGtHWBx964
X-Forefront-Antispam-Report:
	CIP:164.130.1.60;CTRY:IT;LANG:en;SCL:1;SRV:;IPV:CAL;SFV:NSPM;H:smtpO365.st.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(7416014)(376014)(1800799024)(36860700016)(23010399003)(82310400026)(18002099003)(22082099003)(921020)(10067099003)(261021121427099003)(261009223027099003)(261022105027099003)(261026121527099003)(261102130727099003)(261026140227099003)(261028144727099003)(261102123227099003)(261022075727099003)(6133799003)(56012099006)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	0kTLdp8X9FceoQpv5tu20byGCSX0kCxX7sLoaVAP7JncZyLjghIH68jPgyiz5e/NWwPXjPw6TIlk4/tXeulnBMgg6+VK4PTuQxincOuWjLIR5vBZCXg9HftGbD9FrY+H+5wm+nP3rKIu9i5Thw9I92br3nuOU57Xvb89Oj7Jv2EwuzfTL8RqvBC/UnEgJ/4/1tWUsK+v5kpQmon6+IP1ndw01+6sJ+kddcmX15bs7zlg3gnLVXGCTkV6vxEYIb8rh4EXJS0MPMrDpUpQZti7MYJZeqDqKyuO0mbO20zaIczfDYURHgX8GjymoJKhWBHlIS3FA9puoXbJWRTJ2OsZR8g8AuP5fcGOr4zHt25qJtJhbGk2LMMI2o9xSRVQAFpFJL2sEpOO2dOz8GBwT75TzIGwG9fd4XgORXFEN5ZDl1WrRNBpOkFYzUWo1HMF9+sl
X-OriginatorOrg: foss.st.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 21 Dec 2026 09:31:12.1342
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 488aabb6-98ae-438e-1c09-08df5f452708
X-MS-Exchange-CrossTenant-Id: 75e027c9-20d5-47d5-b82f-77d7cd041e8f
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=75e027c9-20d5-47d5-b82f-77d7cd041e8f;Ip=[164.130.1.60];Helo=[smtpO365.st.com]
X-MS-Exchange-CrossTenant-AuthSource:
	AMS1EPF0000009A.eurprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AS1PR10MB5722

When a resource table is loaded by an external entity such as U-boot or
OP-TEE, we do not necessarily get the device address(da) but the physical
address(pa).
This helper performs similar translation than the rproc_da_to_va()
but based on a physical address.

Signed-off-by: Arnaud Pouliquen <arnaud.pouliquen@foss.st.com>
---
V23 updates:
- use phys_addr_t for offset to avoid truncation with LPAE

V22 updates:
-  use size_t for offset and remove its comparaison with 0
---
 drivers/remoteproc/remoteproc_core.c | 50 ++++++++++++++++++++++++++++++++++++
 include/linux/remoteproc.h           |  1 +
 2 files changed, 51 insertions(+)

diff --git a/drivers/remoteproc/remoteproc_core.c b/drivers/remoteproc/remoteproc_core.c
index 34214ad12c11..49ea577cae81 100644
--- a/drivers/remoteproc/remoteproc_core.c
+++ b/drivers/remoteproc/remoteproc_core.c
@@ -227,6 +227,56 @@ void *rproc_da_to_va(struct rproc *rproc, u64 da, size_t len, bool *is_iomem)
 }
 EXPORT_SYMBOL(rproc_da_to_va);
 
+/**
+ * rproc_pa_to_va() - lookup the kernel virtual address for a physical address of a remoteproc
+ * memory
+ *
+ * @rproc: handle of a remote processor
+ * @pa: remoteproc physical address
+ * @len: length of the memory region @pa is pointing to
+ * @is_iomem: optional pointer filled in to indicate if @pa is iomapped memory
+ *
+ * This function is a helper function similar to rproc_da_to_va() but it deals with physical
+ * addresses instead of device addresses.
+ *
+ * Return: a valid kernel address on success or NULL on failure
+ */
+void *rproc_pa_to_va(struct rproc *rproc, phys_addr_t pa, size_t len, bool *is_iomem)
+{
+	struct rproc_mem_entry *carveout;
+	void *ptr = NULL;
+	phys_addr_t offset;
+
+	list_for_each_entry(carveout, &rproc->carveouts, node) {
+		/* Verify that carveout is allocated */
+		if (!carveout->va)
+			continue;
+
+		/* try next carveout if pa is too small */
+		if (pa < carveout->dma)
+			continue;
+
+		offset = pa - carveout->dma;
+
+		/* try next carveout if pa is too large */
+		if (offset > carveout->len)
+			continue;
+
+		if (len > carveout->len - offset)
+			continue;
+
+		ptr = carveout->va + offset;
+
+		if (is_iomem)
+			*is_iomem = carveout->is_iomem;
+
+		break;
+	}
+
+	return ptr;
+}
+EXPORT_SYMBOL(rproc_pa_to_va);
+
 /**
  * rproc_find_carveout_by_name() - lookup the carveout region by a name
  * @rproc: handle of a remote processor
diff --git a/include/linux/remoteproc.h b/include/linux/remoteproc.h
index d8a2eb3eb4d8..80488b6077e1 100644
--- a/include/linux/remoteproc.h
+++ b/include/linux/remoteproc.h
@@ -408,6 +408,7 @@ int rproc_detach(struct rproc *rproc);
 int rproc_set_firmware(struct rproc *rproc, const char *fw_name);
 void rproc_report_crash(struct rproc *rproc, enum rproc_crash_type type);
 void *rproc_da_to_va(struct rproc *rproc, u64 da, size_t len, bool *is_iomem);
+void *rproc_pa_to_va(struct rproc *rproc, phys_addr_t pa, size_t len, bool *is_iomem);
 
 /* from remoteproc_coredump.c */
 void rproc_coredump_cleanup(struct rproc *rproc);

-- 
2.43.0

