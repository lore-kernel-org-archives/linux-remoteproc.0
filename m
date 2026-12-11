Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.72.5
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796997130;
	b=QVwwGByMjR8NsuJpRfB+HuKFNgWW2v4YIaJToxMj5EthWkCxZO5YGvKy4E/c+uXEvOs8
	 jnoVnx7IrhRHXaHLiTwssr8Vebe9eqhM8Iprh7W8nFP5gu8jNo6pPHMSbJXfhNhfALUF/
	 PuMKcnz0ZymyGSJho6FWYduiR4tHH8SPmlgYmTFtWx6Xi39cm5rVCxEgp3R2FPfk9sMKC
	 /3C9FJNS/JNBwbd8ol68sqM5EBXPn9GDHeCi39nfRRllhietbflqCJFj5vgBTsrqFEXyT
	 1qqCPqdZrpOt0Rievh9uL2mk+yKnJCB5mKeGYYJkTOS3PYClG2ZK78dBd2JrXii+GqA==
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
	bh=lFiQp/a7sBz/f4/o0Zx4fPO96njULXLQwfIxqOvliXU=;
	b=X0b25Rnt7Z3WCZySRDgoAYitX36VyUGiypX3ZNyDS2d9FM/PHFUAg0gBeJFlC/bZqc4/
	 X3oC4SGW9CUl8bDYSFjLyDekBfB1pH2wKugrOT6Ub0wrid2BrzPa78OWJnX2ZKy69+4zD
	 MHRv65edVYESPhpNDOoTScNaG9jdEd4FLeBP9kv3Bca3sAUGIRxUNevYspkv4P3AHhSp3
	 ETXHFC2MhPL0XW8KRDLsY8dR9XCuzGUCK2lVzoJEluCWN2wBhKQuoD2lfKN67vp+j/nNn
	 K90C2kVYPzp5ilW83jzBPVUYu8n/A4K0dgU8zUWQ6dK97yvnkL8QEBxvY081/ZhfpTg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=foss.st.com;
	spf=pass smtp.mailfrom=foss.st.com;
	dkim=pass header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=eXeEZRhr;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.72.5
Received: from AM0PR02CU008.outbound.protection.outlook.com (mail-westeuropeazon11013005.outbound.protection.outlook.com [52.101.72.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D14E8606A33F;
	Fri, 11 Dec 2026 13:52:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D14E8606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=foss.st.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=foss.st.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=eXeEZRhr
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=pTXfNSsSYl5oEwbjqtyU6Lr5Pr0y+1uImmCuRESWrbWguotSkJm0M0MDu7760KneptmULaTTqGKe9zK1C6EY5P9ov/aLPBmTWPTQwsQyMshcS2J3EXNJ43WpHDXcR7tnteX3JTStUh3Ih7iMBGm1eOPujq6X7ptZZWVWnRsr1eBcHYorXF1mmdebaMFsC00diwVnr5eY2uoeGy7CwhtyQX8+hm+Zx2F5/d+L2yPKeKSDUHJ+UEFM0q9L17Lu9TNyW9dOgIqMSVkZn4LmfPqhfK+ldo/ev/xEJ3NUnEtkX5o9VCgX4Pc0PIHCnNT+cHbKsrpeqTwFQauQj+hAktBrGw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=lFiQp/a7sBz/f4/o0Zx4fPO96njULXLQwfIxqOvliXU=;
 b=BrTeygXVgMDmpUiToW2csR2Rr9sDrohgdTHRc3+PNZWmK3A2arI8ZIJ133Rj57RQ8fFZeBJkLnMrjoy/E8Q+zyZdEKGxBlHUBrGhFXtl3nxbOhLaeXySkwn9TTFc3Bx+3q+9YrUid7efcpxXfOlOWrZos/VrWlLKQFv0mKShiv9snHMTo6RAk3HLZukeYKScv1FJeGACkOq75JArcP8VWzFyfYGuXejBn6oFooRznhULEw1oc/TlyVH6nZtDCo1gj6ESckdf3LGn0FQwutdccHJuWPvDKQNKRNSEgBt53b182WVtamCejPuzzh0dUS01EphvPC4vbCYtgTOc4ykYEw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=fail (sender ip is
 164.130.1.60) smtp.rcpttodomain=st-md-mailman.stormreply.com
 smtp.mailfrom=foss.st.com; dmarc=fail (p=none sp=none pct=100) action=none
 header.from=foss.st.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=foss.st.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=lFiQp/a7sBz/f4/o0Zx4fPO96njULXLQwfIxqOvliXU=;
 b=eXeEZRhrEYHQOckmyt2JrWGnztpalF2MxfUS0AjWJUfqkFt9Pc4GekG8VGooB1sMUwGuvg4JU7KaP3GX+oHKi6qN1M9Hgh0qWKe+eZrWGK4UViIMlIDC1Y5Lq+si/s0mDKhLLra/27JLhkIGMZEGr2ENiKjo435UuoHjCmBrGIRDO1k8AZsusHnbVXsjKdIAKyJIANajD2qIdDtcdPUo7eRTM7H+JuTfQRelyobEoE9kgH8SicpVoV8eIBZqVpRbrR9Jpg+9GFhvg5Ku+dvxqI8Mr8CTTjS+AIN9CRBSiGd/55nsFWBYhgosyfPk214M1hTuCLMRRbFxnlIa/9HPBQ==
Received: from DUZPR01CA0089.eurprd01.prod.exchangelabs.com
 (2603:10a6:10:46a::12) by PA1PR10MB8979.EURPRD10.PROD.OUTLOOK.COM
 (2603:10a6:102:443::18) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.0; Fri, 11 Dec
 2026 13:52:03 +0000
Received: from DU2PEPF00028D04.eurprd03.prod.outlook.com
 (2603:10a6:10:46a:cafe::2a) by DUZPR01CA0089.outlook.office365.com
 (2603:10a6:10:46a::12) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Fri,
 11 Dec 2026 13:52:03 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=fail (sender IP
 is 164.130.1.60) smtp.mailfrom=foss.st.com; dkim=none (message not signed)
 header.d=none;dmarc=fail action=none header.from=foss.st.com;
Received-SPF: Fail (protection.outlook.com: domain of foss.st.com does not
 designate 164.130.1.60 as permitted sender) receiver=protection.outlook.com;
 client-ip=164.130.1.60; helo=smtpO365.st.com;
Received: from smtpO365.st.com (164.130.1.60) by
 DU2PEPF00028D04.mail.protection.outlook.com (10.167.242.164) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Fri, 11 Dec 2026 13:52:03 +0000
Received: from STKDAG1NODE2.st.com (10.75.128.133) by smtpO365.st.com
 (10.250.44.72) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Fri, 11 Dec
 2026 14:53:27 +0100
Received: from localhost (10.48.87.127) by STKDAG1NODE2.st.com (10.75.128.133)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Fri, 11 Dec
 2026 14:52:02 +0100
From: Arnaud Pouliquen <arnaud.pouliquen@foss.st.com>
Date: Fri, 11 Dec 2026 14:51:52 +0100
Subject: [PATCH v24 2/6] remoteproc: core: Introduce rproc_pa_to_va helper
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
Message-ID: <20261211-rproc_tee_v23-b4-v24-2-d447103b16aa@foss.st.com>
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
X-MS-TrafficTypeDiagnostic: DU2PEPF00028D04:EE_|PA1PR10MB8979:EE_
X-MS-Office365-Filtering-Correlation-Id: 409e1d79-53be-480b-d1af-08df578def92
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|36860700016|376014|23010399003|1800799024|82310400026|7416014|18002099003|921020|22082099003|261026140227099003|10067099003|56012099006|261102130727099003|261026121527099003|261021121427099003|261028144727099003|261022075727099003|261022105027099003|261102123227099003|261009223027099003|6133799003|11063799006;
X-Microsoft-Antispam-Message-Info:
	2VSFKEnJF8/9imi3YiwuuiJHqOGIdA7m3NJfMPOFIRklLDZ5pORGaRXuS7rabrn52SP2LTm5fSTtjwUFcHNAmYftH8VrqRXSTHivVR1nPlQOszBlEqQ69QSXlDNcO4L4hBf3zokqYmbZ4szUTn+qZZxwI0Qzu2dtSM0Rb9S28nAghvbNK9beqgd+AB4e/GDLUYgkzfoFOeWhmxS5pAKvvQvEJWDzVLTDsGYKMdSC2fDlwokqLldJbU/63E0gP8Yri6rCx9ROLbF/uz+iby1yVkcrzL1EC5KdEfwcEJ8sYogCISPHubg7fUdHWQPAMAHh4Qa9NaRPcJSEH31VJx94Sjpp+leH8Zcn5YLoGTcoExV8nwi+fTBV9S+O45Xwen0IiNH2+NoFKxR6fUgpn3qIk4tRnZYUa6rYENq15U0V2qKNRhqnJ7MYyFjabmJsS+eATIStt7r8xeSQ1xjgVf/AF6QbK4iflrawfE2zglXRipyMfLcid8iaeRhkz7RYQPulllqJ3VsfmeyXHwwAbU5pxAbHeQMFd8OlC4upOmyfWvw1pEz86Hc06gPQ2PRHs1fwjRxhSWrH3w3f16/HBcjdYbe6h6dR4EYqOIJfHLXLgq5Zi75YtHuqKunu0O7D85ipEAdmn2AB1gVUnM9p1YP/0splWViXCqbIZuW4cbfsAPGDFPk1V62t+WgyO8LmZbnnwIge7H8a8JyUzZIVI7jTXqnivRyPnVEptSQQB3BM7XGPELLm8CzQy4/1xp1YJlA/
X-Forefront-Antispam-Report:
	CIP:164.130.1.60;CTRY:IT;LANG:en;SCL:1;SRV:;IPV:CAL;SFV:NSPM;H:smtpO365.st.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(36860700016)(376014)(23010399003)(1800799024)(82310400026)(7416014)(18002099003)(921020)(22082099003)(261026140227099003)(10067099003)(56012099006)(261102130727099003)(261026121527099003)(261021121427099003)(261028144727099003)(261022075727099003)(261022105027099003)(261102123227099003)(261009223027099003)(6133799003)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	o59h605VfJ55dfaDO8xlLFFpCGwn497sZHWHnmB846smUAlJIR5AClTXpD8oEFPj5jhTYGDMv3yvu31cFwzr518ZSPGsUQEuAQi/3LtvBD4ERxKvw35Cxv5IE87JL2MmKbwzpuUSXo6SKuCuCn0mqx52cYO9fD2wfTNeSR+6U+cpBxXVsh1XmBgKOvwkQt0fW3Ap6rU7QxDpMq7IMvXiaCMfvkM39LF9kQLx3jErK5bpzLSwdufzJBnyjkHmPubBBidck3r8ybqwwG67HmVJpARTj0drI0Nm6Udy5SpWfz+JPDK6l3eGuP5I5TDghm0NmLjqq0gXCpao+5cxZyGqHkCcAw3OS8XFHTi3Ky1qP+8o41MxRo2UaMaTDWWY86V4hCV+AYrOJ60a7UOKHHCSRL9RN5Xuc8/v+riT+PvZ/LnS3lfWFMBCrBy66+31xuVZ
X-OriginatorOrg: foss.st.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 11 Dec 2026 13:52:03.0157
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 409e1d79-53be-480b-d1af-08df578def92
X-MS-Exchange-CrossTenant-Id: 75e027c9-20d5-47d5-b82f-77d7cd041e8f
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=75e027c9-20d5-47d5-b82f-77d7cd041e8f;Ip=[164.130.1.60];Helo=[smtpO365.st.com]
X-MS-Exchange-CrossTenant-AuthSource:
	DU2PEPF00028D04.eurprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PA1PR10MB8979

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

