Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.130.64
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797845478;
	b=T5V/0NhtaLNJcvXdGN8Qbdxu4YpRu+476ANBeugaCjk/vohg1cMqw58nrXu5bG0KxSpU
	 DIaT8ICdEZHicQDL+zZgsD1sCJVFth/yl+WKpN327fSuluLHhS/VKF/Iof34pvqItqp8Y
	 HJvmhPO8WNgP1oOsVmkauMDCz2tLnRYWjLnBaVHrb9nUaNuPPwClFfMXHvmX+IPkY3uor
	 Nu/OqGfpu4eICUy0z2fzaYlfMVghit8ne6cNNDjEuanBWyJ8atQaihecH0OBy2pL3YOcP
	 poZS9taigquKsDQ5omKMfQKVqeBvKHlsg9bHJVMVfEzgiQI0U/e/NU65aynLezpz+Gw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797845478;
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
	bh=pLkiwFMnITDokXJBBG0uPr7y2Dsyy+YAT1popbSBWrY=;
	b=uC4mg1hWE9bSbO+CZ4QYiZJvhTTwDWhdM5hMaifrEXf6YmD365Se9qJs3DJ6ystbJsIW
	 C0Jqwv+yEfyvr2Arn2xxI5NS8FRPcY89eJefSVeXO4BWAx0o3gjg0AqpqfGvZO2ln4kHc
	 XvuOqiLWdc9vF4kUguVK04f20cikHo9FvzMGIioVsuy2zrQabIrIZvmuGKR6ECNTJAuRD
	 vpDECzPDCOi4zfPi7ql1Lmf+/Nenzgbn6lkto31M3IlyOWA0t7aPdZ47bn5tCaLSGJmhP
	 EPul4xORc2m+ERpETDpgmVR9qImLvOgU8YgaQy3Sp1bJ4QMC36Jwecgw91iWzs1XyfA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=foss.st.com;
	spf=pass smtp.mailfrom=foss.st.com;
	dkim=pass header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=ZTp5yyo9;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.130.64
Received: from MRWPR03CU001.outbound.protection.outlook.com (mail-francesouthazon11011064.outbound.protection.outlook.com [40.107.130.64])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2402E606A339;
	Mon, 21 Dec 2026 09:31:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2402E606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=foss.st.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=foss.st.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=ZTp5yyo9
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=cH5dy5SpCTipsf6GWxwi+XeqcpK4JW4BmIO42UaIsXIZdqwhJnXT/37t3ITX/NnAfKpYp7mLy03SHCIlVuFI2MbsCG8f8eplCzNgRFwwlVervGpZYJtjMsC16DNVCAySPVH0EahyVpsN+o/+I3oK06hDQzozKiZ+JNIYGnWfNukUgRdN1W+Rzf08R6ucCi6Xao1PgcE9EL8lEt28iE/ApULKgXPaoNQR2Tie+MFAwKd9T7SHtfENm8DBcMW33c//uNdaqeyF5+wkr9AJSgrprS5I4xqiWYYr+GOi886rbN425zLjY5p5RYrouwE8o9FGwnqXNkN/So9i2jWw+b4TgQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=pLkiwFMnITDokXJBBG0uPr7y2Dsyy+YAT1popbSBWrY=;
 b=RTGZXO3lQNqbDR5y89vgMLixFDZgkmun4gGKA4yGwoDYgXqm7Av4O5Srj3KOR22tikmS3PPeiLVhW2ZNs/NfJuT+4pDKuQpe/76Tda1XTx929tYUJv58bAZvOgtoPidSPc3JcitI0EkYKv7uAzA6+SHvxo36n4kbbeB4AFT9a3iQMDThVZ+MU+TLbUUDP5+YjrJBFXBSkeRFjyv4kCPUmwlcJjOD4TTsXqrat6MYAbuaOFxukG8o/QhAIITIegLD34ttDWUDZ/dYsPy3lt9qcsmMeoeh/p16Bcbixa+aYGOXnlOBGVSrpZbkGhJ9cRSLXnBzUX0lM9fn4WsF9u0Ntw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=fail (sender ip is
 164.130.1.59) smtp.rcpttodomain=kernel.org smtp.mailfrom=foss.st.com;
 dmarc=fail (p=none sp=none pct=100) action=none header.from=foss.st.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=foss.st.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=pLkiwFMnITDokXJBBG0uPr7y2Dsyy+YAT1popbSBWrY=;
 b=ZTp5yyo9edZptPEyMeS2B8Z6BSriDXqa4GEqj4NIdwDC8v7pf9Neyppr875TUEkrnZI4cA1VG1o3XZLb5zfTbqmCUztPSiVbiU7IqRqJnhov/F8uWNH4ToR9To7rSpyUODAj0I4aJs7Xz/OGt9qIkfT7nY4liNKKRlJwdNd0mvR24gNe9GAJVLnGSe79SpNa0OLCfLh51ZfMUb+TE4zrOdtjOjSA/dZ63eRcl4gSty1GqeouXw95HIMn5fLB3Fp5C77lGSpebpCup9hk+MlcrwoRupxMKzWOZCX6bw+bufXYrdY9V1kmrlFxuxi70EfniJmAO6KfZ7JxSCJZ4OpgcQ==
Received: from DU2PR04CA0208.eurprd04.prod.outlook.com (2603:10a6:10:28d::33)
 by DB9PR10MB7099.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:10:45b::12) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.13; Mon, 21 Dec
 2026 09:31:13 +0000
Received: from DU2PEPF00028D0A.eurprd03.prod.outlook.com
 (2603:10a6:10:28d:cafe::58) by DU2PR04CA0208.outlook.office365.com
 (2603:10a6:10:28d::33) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Mon,
 21 Dec 2026 09:31:13 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=fail (sender IP
 is 164.130.1.59) smtp.mailfrom=foss.st.com; dkim=none (message not signed)
 header.d=none;dmarc=fail action=none header.from=foss.st.com;
Received-SPF: Fail (protection.outlook.com: domain of foss.st.com does not
 designate 164.130.1.59 as permitted sender) receiver=protection.outlook.com;
 client-ip=164.130.1.59; helo=smtpO365.st.com;
Received: from smtpO365.st.com (164.130.1.59) by
 DU2PEPF00028D0A.mail.protection.outlook.com (10.167.242.170) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Mon, 21 Dec 2026 09:31:13 +0000
Received: from STKDAG1NODE2.st.com (10.75.128.133) by smtpo365.st.com
 (10.250.44.71) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Mon, 21 Dec
 2026 10:32:38 +0100
Received: from localhost (10.48.87.127) by STKDAG1NODE2.st.com (10.75.128.133)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Mon, 21 Dec
 2026 10:31:12 +0100
From: Arnaud Pouliquen <arnaud.pouliquen@foss.st.com>
Date: Mon, 21 Dec 2026 10:31:00 +0100
Subject: [PATCH v25 3/6] remoteproc: Introduce optional release_fw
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
Message-ID: <20261221-rproc_tee_v23-b4-v25-3-4d6ee8c549af@foss.st.com>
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
X-MS-TrafficTypeDiagnostic: DU2PEPF00028D0A:EE_|DB9PR10MB7099:EE_
X-MS-Office365-Filtering-Correlation-Id: c74a9ddf-668c-4810-5ee0-08df5f452806
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|376014|7416014|36860700016|1800799024|82310400026|261021135927099003|261021123027099003|261021121427099003|261009223027099003|10067099003|261022075727099003|261022105027099003|261022115727099003|261026140227099003|261026121527099003|261102130727099003|261028144727099003|261102123227099003|11063799006|56012099006|6133799003|921020|18002099003|22082099003;
X-Microsoft-Antispam-Message-Info:
	Tzh1nVsB+ztic7u/2/6NHzyaHtNfOtuRsTMzGsWb9g1CH0R5BUdvKNwbVELNCrtvwe/lQt687p061uKD0tTq13FVsklSZG0I41oSf4Ru6qXsLhOD5m7RU+gpueeRdu3jY3ZukXh7Z45+RRnLxbdrntNVlo0s6xa1OVngwLywJGYcFrA89Cg7QyWfjpaIIGAN7sBvrhN+oZjM0hpzHpHgC0aAKNcX7ONiUhr/Sh/xa5BGLc4aj/wd+kPN0IOtKeGwRzurWSb1u+ib84aFKhp0/S+nZbXjXwln8U6pIg7K8fUinS9rgOg61Pqld6wW5G3uheOZfqNM80E8HeHllXlcwm7Mhb1/Hfz04TDnPjkzRp+QtZZhpsciKQtqKWzJO9f20gtn1OEORzh1+IrsprfPACIo30GBmCElwLGrenFnKgmwUEb03IriWYpvhXEb+lcB0KDWRw2N9i0+VJ9UWm7S0tFksF2XcqwWG3bYPWxxrJOO7t1PBgBmCwUN0pVIq3/MQkraUN65Vj+eXmDv+wLaPX+8hr3Eluk9d8D6dhqyUfogfgZOMk5qFFFLB6SJaQR+YmoJEgrdrOxO0dSbPxS20BX1qst6RQ2MIBmqNVvQvQj1sRUimGVVbhxRrkgR3eYWCvSPmVNRAwj8i2xy6RP1gIe/WpWRM2g8J+LYx2TEkw92pSTBi1RBeVAWAPNFS4hloO9Xk3tFGtRlVrVmwLj0ADz0iSoSdpeU2fB65E4PtPjgLjTzcRTfr7UcJPjsVGr1
X-Forefront-Antispam-Report:
	CIP:164.130.1.59;CTRY:IT;LANG:en;SCL:1;SRV:;IPV:CAL;SFV:NSPM;H:smtpO365.st.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(23010399003)(376014)(7416014)(36860700016)(1800799024)(82310400026)(261021135927099003)(261021123027099003)(261021121427099003)(261009223027099003)(10067099003)(261022075727099003)(261022105027099003)(261022115727099003)(261026140227099003)(261026121527099003)(261102130727099003)(261028144727099003)(261102123227099003)(11063799006)(56012099006)(6133799003)(921020)(18002099003)(22082099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	A1eVg34OGUFYI1CNjZUR3Din++tBBwBcnVZuKDIhS7EhqSI/1Uw6ytn99ng2061OGorUfCc60X3ku4rm5aCzWIRT21vgWTSmCosA9/UQ/yvmMmtpKBS3jJ/BOOpDoK8jeqSDEVbNoQUzTEi7Trmv/Uqjo2m29B9Ao+9KcZJgSWVb/Uq79RI2cQKG5birg6cAlQVFj2jd3EueG/tujdXcwXvZ8MobhcD78rsc8oQ8kU+Osz/jhfCUk1gMZfpZwRnRvd9V/gx95YB+0EB/+hDUcxvpO1tGfYqLCfFkrVkbGF3iTfI+5xYMt+FyCKGoH91/jaqsXtKjGv7HfFn2sH4OiqMjIsP+f+gPcF5GCm3j/6CJLMFkScmoxWYX2EEw4Xv92KeoM3rP+7Yl5/tq7XGi418M6amcKOcRzho3d12C3Qp2wD31Kdumc4nx93F9UPcD
X-OriginatorOrg: foss.st.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 21 Dec 2026 09:31:13.7693
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: c74a9ddf-668c-4810-5ee0-08df5f452806
X-MS-Exchange-CrossTenant-Id: 75e027c9-20d5-47d5-b82f-77d7cd041e8f
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=75e027c9-20d5-47d5-b82f-77d7cd041e8f;Ip=[164.130.1.59];Helo=[smtpO365.st.com]
X-MS-Exchange-CrossTenant-AuthSource:
	DU2PEPF00028D0A.eurprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DB9PR10MB7099

Some remoteproc backends acquire resources while parsing or loading the
firmware that are not tracked by the remoteproc core. For instance, a
TEE backend authenticates and loads the firmware image during
parse_fw(), and the trusted application must be told to release it.

Introduce an optional release_fw() operation, called from
rproc_resource_cleanup() so that the firmware is released with the other
remoteproc resources, both on shutdown and on boot failure, and before
the device and the IOMMU are released.

A fw_release_pending flag, set once parse_fw() succeeds, ensures that
release_fw() is called once per boot, and only when firmware resources
have been acquired.

Signed-off-by: Arnaud Pouliquen <arnaud.pouliquen@foss.st.com>

---

Version 25 updates:
- Call release_fw() only from rproc_resource_cleanup()
- Add rproc::fw_release_pending to only release the firmware after a
  successful parse_fw(), and not for attached or detached remote
  processors
- Do not call release_fw() during recovery

Version 19 updates:
- Rewrite rproc_ops::release_fw documentation
- Improve commit message

Version 17 updates:
- Removed the rproc:load_fw() ops introduced in previous version.
- Removed duplicate calls to rproc_release_fw in rproc_fw_boot and rproc_boot.
---
 drivers/remoteproc/remoteproc_core.c     |  6 ++++++
 drivers/remoteproc/remoteproc_internal.h | 11 +++++++++++
 include/linux/remoteproc.h               |  8 ++++++++
 3 files changed, 25 insertions(+)

diff --git a/drivers/remoteproc/remoteproc_core.c b/drivers/remoteproc/remoteproc_core.c
index 49ea577cae81..b79e0a987e90 100644
--- a/drivers/remoteproc/remoteproc_core.c
+++ b/drivers/remoteproc/remoteproc_core.c
@@ -1328,6 +1328,10 @@ void rproc_resource_cleanup(struct rproc *rproc)
 	device_for_each_child(&rproc->dev, NULL, rproc_unregister_vdev_pdev);
 
 	rproc_coredump_cleanup(rproc);
+
+	/* A detached remote processor still runs the loaded firmware */
+	if (rproc->state != RPROC_DETACHED)
+		rproc_release_fw(rproc);
 }
 EXPORT_SYMBOL(rproc_resource_cleanup);
 
@@ -1480,6 +1484,8 @@ static int rproc_fw_boot(struct rproc *rproc, const struct firmware *fw)
 	if (ret)
 		goto unprepare_rproc;
 
+	rproc->fw_release_pending = true;
+
 	/* reset max_notifyid */
 	rproc->max_notifyid = -1;
 
diff --git a/drivers/remoteproc/remoteproc_internal.h b/drivers/remoteproc/remoteproc_internal.h
index d587a3301811..2f0ab4f1abf4 100644
--- a/drivers/remoteproc/remoteproc_internal.h
+++ b/drivers/remoteproc/remoteproc_internal.h
@@ -275,4 +275,15 @@ bool rproc_u64_fit_in_size_t(u64 val)
 	return val <= SIZE_MAX;
 }
 
+static inline void rproc_release_fw(struct rproc *rproc)
+{
+	if (!rproc->fw_release_pending)
+		return;
+
+	rproc->fw_release_pending = false;
+
+	if (rproc->ops->release_fw)
+		rproc->ops->release_fw(rproc);
+}
+
 #endif /* REMOTEPROC_INTERNAL_H */
diff --git a/include/linux/remoteproc.h b/include/linux/remoteproc.h
index 80488b6077e1..a475ff9697e9 100644
--- a/include/linux/remoteproc.h
+++ b/include/linux/remoteproc.h
@@ -93,6 +93,10 @@ enum rsc_handling_status {
  * @panic:	optional callback to react to system panic, core will delay
  *		panic at least the returned number of milliseconds
  * @coredump:	  collect firmware dump after the subsystem is shutdown
+ * @release_fw:	optional function to release the resources acquired by the
+ *		parse_fw() and load() operations. It is called once after a
+ *		successful parse_fw(), when the remoteproc resources are
+ *		cleaned up on shutdown or on a boot failure.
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
@@ -261,6 +266,8 @@ enum rproc_features {
  * @elf_machine: firmware ELF machine
  * @cdev: character device of the rproc
  * @cdev_put_on_release: flag to indicate if remoteproc should be shutdown on @char_dev release
+ * @fw_release_pending: flag to indicate that the firmware resources acquired by
+ *			parse_fw() and load() must be released by release_fw()
  * @features: indicate remoteproc features
  */
 struct rproc {
@@ -306,6 +313,7 @@ struct rproc {
 	u16 elf_machine;
 	struct cdev cdev;
 	bool cdev_put_on_release;
+	bool fw_release_pending;
 	DECLARE_BITMAP(features, RPROC_MAX_FEATURES);
 };
 

-- 
2.43.0

