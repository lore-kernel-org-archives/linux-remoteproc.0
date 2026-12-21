Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.72.14
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797845487;
	b=45JT10U0pXgImVDFPgIYcY2mTPC0xbKmGMU8DBbBHTK1rEVPTT5uuLc3y3rqnSg90Gt2
	 lHFyYfH43pZPQ4aQKX5eOga5VkRxlovVCzMltvevKE1ITRCWlN0nw6yM5UwP8W6LR7bCY
	 Xpdt+xtYmBylU06q0kzWZT1w4Sqhvom5BoyXhzR7AztLAIqeCyy0WpieAUEk0eBi+1DQw
	 Kcgh8FHGlo1k0WWYailRrdj6PCFbo0eH7wgW64U9CAo6vgkG1LR6UQ+RAWwWwL+WbelxF
	 gpKBtHYeTeyz5vvaBVfh/UYK926iXzCWSvMNr1jh4IawMKcF1WsCpoOijlg30XifnOw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797845487;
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
	bh=ULjpND5wdsyFRR+xNc1QqqgHPO2SRZuSuhp1qWiPkT8=;
	b=R4CI1lfYl4grVMpNHl1rHT6YfNLZnIL5EC/mC71hKj7JVTJAIliD4vKm5LUGiCR3QCwN
	 lVrfVT/NYiUmYguHrsZQZsEREolSceiNvfu2M+Fk9XhFH4US3apBV8OesttPxSvU3RR1F
	 hi6rNRe6jD6TbB5dq4r/K47AbSz6DdtDss1Zeg+uUx9ck7WBvKgemCv8YGeS7pR4FNmUg
	 QyyeC+Rz46R75H2vZSJcmwC7V8fExVGXtglb8t0CVKK73wstQS5g18PxSwcSLHn9jSVcS
	 SEhqze38Xy1+HwXOqsbLwaEBxYYuYfH14jgnlglQ8X3pfVYoIpKz4JXz/bibvbUIQEQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=foss.st.com;
	spf=pass smtp.mailfrom=foss.st.com;
	dkim=pass header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=FLFuKore;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.72.14
Received: from AM0PR02CU008.outbound.protection.outlook.com (mail-westeuropeazon11013014.outbound.protection.outlook.com [52.101.72.14])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 901DD606A339;
	Mon, 21 Dec 2026 09:31:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 901DD606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=foss.st.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=foss.st.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=FLFuKore
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=NVLp3sMqIxiVYCGeaSg96sQj4CMVOE8H+EPXfCBfQ02iBrz/BdFwioxH74k1SaBOBe+Tr+IkM700EMHtyEdEQbcS6fi7gymNGSQZJ+XCIcmaam9/oDoIzAi75ZQ2xAyMrN89x+CmujUPrC1NoVktE4piKILOLFZs9Lx4yWK12pumC3uFBtGfEReRjBgFeOPxK5M2xwiyM+Nk/+hFpdcqotAt95nDZtEvwukOWgsxkg7HBePKsbNYk/Wq23WcrGzUiEMs0pQRnef7wth2x8VLMcbBW9iA4OqvJsQsu6Tc24cH3YwXGK8xcJa5NQXH+FF/Ft+QYYP8tn7TEBSbpV1Kxg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=ULjpND5wdsyFRR+xNc1QqqgHPO2SRZuSuhp1qWiPkT8=;
 b=Ghz2K9IVK7ejDxNxWddweJhnTChEExjhqtiXn7e6CWY4tqTzkosapK55vu59wa1t0rZeHfj5pfxetTMqW9B77q18HeJ4CgWNA+Fpig1txZhKsEJxI3OsDHtZ3PyrSScim0+eIFkqJbhC/hN8JMgypMMjNvnpAD6J6hJqgCZujXrQ5dl/xMtLl6bLhkvWsI3pStczzBH2WLW6icHRn6qYjlmZXzGM8fkEa3XgBEqkd7nagVpEY8D6xR/UapTD44FRBsIY8YHFTovCtB8TIWoqGDGzBml+Du29TxhUz+avAH04DEyvapdbJwrlKIF3zhzklD+4J7ldNDPEuNorH/M9+A==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=fail (sender ip is
 164.130.1.60) smtp.rcpttodomain=kernel.org smtp.mailfrom=foss.st.com;
 dmarc=fail (p=none sp=none pct=100) action=none header.from=foss.st.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=foss.st.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=ULjpND5wdsyFRR+xNc1QqqgHPO2SRZuSuhp1qWiPkT8=;
 b=FLFuKoreqreFNlTDoiIQvvrDFOVMMtH43is2UavZ8kddfk3ommUmqyWSJvLYJ2C4xAy/kjHFvZYDp3u0Tc+wfY274J3rdIiTaHVDLQUzhgHNOBH9BeE1mzULbvII2cXPTFihArLCLR7RJFdehF6ndXSJAoeQvTgJ3UvGTlfFWf5EI8In0VS51Q7HI38ePYZnGHXfT2by0zsc0mshRZEwD2HK97T6O2yzzp0mPK5lXiMGLG4G2ZdiB6z5iSaTn/1RP9WJK6ff81QJiSjUdaRK7hF7zd87PpObXzDu4mjOmxnlfuJAwgXXb3R4Lk7NofVRjs97RsGNsXzdsw+WO3rKow==
Received: from AS9PR04CA0126.eurprd04.prod.outlook.com (2603:10a6:20b:531::8)
 by GV1PR10MB8320.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:150:1cc::11) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.13; Mon, 21 Dec
 2026 09:31:17 +0000
Received: from AMS1EPF0000009A.eurprd02.prod.outlook.com
 (2603:10a6:20b:531:cafe::5f) by AS9PR04CA0126.outlook.office365.com
 (2603:10a6:20b:531::8) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Mon,
 21 Dec 2026 09:31:17 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=fail (sender IP
 is 164.130.1.60) smtp.mailfrom=foss.st.com; dkim=none (message not signed)
 header.d=none;dmarc=fail action=none header.from=foss.st.com;
Received-SPF: Fail (protection.outlook.com: domain of foss.st.com does not
 designate 164.130.1.60 as permitted sender) receiver=protection.outlook.com;
 client-ip=164.130.1.60; helo=smtpO365.st.com;
Received: from smtpO365.st.com (164.130.1.60) by
 AMS1EPF0000009A.mail.protection.outlook.com (10.167.242.71) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Mon, 21 Dec 2026 09:31:17 +0000
Received: from STKDAG1NODE2.st.com (10.75.128.133) by smtpO365.st.com
 (10.250.44.72) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Mon, 21 Dec
 2026 10:32:51 +0100
Received: from localhost (10.48.87.127) by STKDAG1NODE2.st.com (10.75.128.133)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Mon, 21 Dec
 2026 10:31:14 +0100
From: Arnaud Pouliquen <arnaud.pouliquen@foss.st.com>
Date: Mon, 21 Dec 2026 10:31:03 +0100
Subject: [PATCH v25 6/6] remoteproc: stm32: add OP-TEE backend support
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
Message-ID: <20261221-rproc_tee_v23-b4-v25-6-4d6ee8c549af@foss.st.com>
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
X-MS-TrafficTypeDiagnostic: AMS1EPF0000009A:EE_|GV1PR10MB8320:EE_
X-MS-Office365-Filtering-Correlation-Id: 2abf2a9d-5dc2-4036-c6f2-08df5f452a0e
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|7416014|82310400026|36860700016|23010399003|1800799024|56012099006|11063799006|6133799003|261009223027099003|13003099007|921020|22082099003|18002099003|261022105027099003|261102123227099003|261021123027099003|261028144727099003|261021121427099003|261022075727099003|261026121527099003|261026140227099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	tLt5hcF1Z2wjvK5xi3k+tvBaoiXb+VPPioay7bbCbHfabmFCEXovPM6WOGRey5FZJ60QOw1S/y/QBMPxJC+GLE01UNU9E+T1d8b5Mx2oHF6aNG3gpm7R+9A9YC2SL0YLfNniJEbOLsqCf4EeeFA97eKifK2PoN9rFLo6fW4XBfXV+lEBr7t4iqZWDvmJhy/c01BxzHSK7Z3UQsy6/Cfc2qptghSM/1QWMKB2PPcnrUBn4S+uqssFbi0U2AtLoEyLpWNbvMjSTUlY38gwK/PbnPsVs6j+1xLo6i/pav2XjWuZkIaflR6zpVi9+ipZ9hbCFrlhJzasOWetR2LUrO4Hvughri5GnnZ+iuLS+koV9oK+U/cC+HGaLyNC5pfm5ECj1anUcrtRENF1EMhWdo5dHg3MHgjTenByJ/g9XIOnhlKzgs+jWV0Yj+QYOq3y9Y8KKgpxXzbFuEXppIgmMbxoQ1abcjB8NDVf3nVTwpjMZ4XHPspl2Fz8Xn0og2PUQ/ZzU3n1yOTaNkSw+lDFAtEidLYtwCkkd2RIYyIT5Rikv7srW1icPMVmuIzGCPMVMdRLD32Nc51HptgGA+m4zIfHeRb19A2iHvbn0Dg97+a/QbheCtdvjcB/uMvW5Z/NUKhhhvLZc7M1yZkCJpBnYHaYwIR85RhdWAIhtRbUTKKStD41PdT5m6mpBmQjTq9jIqROSVjwhPuT7dgQL5GieMmlFA==
X-Forefront-Antispam-Report:
	CIP:164.130.1.60;CTRY:IT;LANG:en;SCL:1;SRV:;IPV:CAL;SFV:NSPM;H:smtpO365.st.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(376014)(7416014)(82310400026)(36860700016)(23010399003)(1800799024)(56012099006)(11063799006)(6133799003)(261009223027099003)(13003099007)(921020)(22082099003)(18002099003)(261022105027099003)(261102123227099003)(261021123027099003)(261028144727099003)(261021121427099003)(261022075727099003)(261026121527099003)(261026140227099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	R8asU7uSB70T/accSAdkp/CYfIC0IWJCMKxBZG/9y6A9CEtyxKyt+85lyx+qucQVpVNj7BcTTN6W2Ro07S5DVx40rXMgCrh9gecQhHhg4An9BmoYmyTaA/Hv1fdN2T+Px1q7e6AVXC0BtJia2x0W+NrzPZ9MgCMfHWOj4YzF+cb3+trY1mHi/o7TN5NtGgglxv4J+yO0/+nfCobKX9UyW7IemccTl8R+/cr7GgCCi3SmULluztp7UdQTgsUiV26Zk3f0//7yyI4D0ebPPFXBIHES1KChGc9M1SDxsu9wts/ROIOd/BBQnA7WX2gstJrvBD/ifrJv06MhwCc6HRrm+FaKPDIoUYSms8PNP06fkBZrIpXhk5Kvj4KC6ZM/JZE1UbgAOSfQogmx6j0m0UR46omSlg0niXC2FgbmtIs4RQzBekizqS+ZaKyxLnyLTCw0
X-OriginatorOrg: foss.st.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 21 Dec 2026 09:31:17.2107
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 2abf2a9d-5dc2-4036-c6f2-08df5f452a0e
X-MS-Exchange-CrossTenant-Id: 75e027c9-20d5-47d5-b82f-77d7cd041e8f
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=75e027c9-20d5-47d5-b82f-77d7cd041e8f;Ip=[164.130.1.60];Helo=[smtpO365.st.com]
X-MS-Exchange-CrossTenant-AuthSource:
	AMS1EPF0000009A.eurprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: GV1PR10MB8320

Integrate OP-TEE-controlled firmware loading into stm32_rproc, adding
support for the st,rproc-tee devicetree property.

When st,rproc-tee is present, the driver:
- parses the OP-TEE node phandle and the remote processor ID from DT;
- defers its probe until the remoteproc TEE backend is bound, and links
  its device to the backend device so that it is unbound first;
- uses the remoteproc_tee operation set, opening the TEE session in
  prepare() and closing it in unprepare();
- keeps reset/holdboot handling only for the non-TEE case;
- uses a TEE-specific stop sequence.

Notice that the attach/detach is not yet supported and should be part
of a separate patchset.

Signed-off-by: Arnaud Pouliquen <arnaud.pouliquen@foss.st.com>
---
V25 updates:
- call rproc_add()/rproc_del() from the driver in both modes, as they
  are no more called by the remoteproc TEE driver
- open and close the TEE session in new prepare()/unprepare() TEE ops
  instead of at probe time
- remove the IS_ENABLED(CONFIG_REMOTEPROC_TEE) check.
- check at probe that the TEE backend is bound, with
  rproc_tee_get_device(), and create the device link from the driver
- check that the st,rproc-tee node is available before any allocation
- release the st,rproc-tee node reference in a single error path
- close in remove() a TEE session left open by a failed stop or recovery
- v24: https://lore.kernel.org/all/20261211-rproc_tee_v23-b4-v24-6-d447103b16aa@foss.st.com/

V23 updates:
- parse st,rproc-tee once in probe, before selecting the rproc ops
- fail with -ENODEV instead of deferring forever when the st,rproc-tee
  node is disabled
- unregister the rproc before freeing the mailboxes and the workqueue,
  as before this patch
- v22: https://lore.kernel.org/all/20260414152904.1679724-8-arnaud.pouliquen@foss.st.com/

V21 updates:
- reapply the V19 patch as the stm32_rproc-tee driver can no more
  be used.
- update v19 patch to support the st,rproc-tee phandle.
- rework the commit message.
---
 drivers/remoteproc/stm32_rproc.c | 199 ++++++++++++++++++++++++++++++---------
 1 file changed, 153 insertions(+), 46 deletions(-)

diff --git a/drivers/remoteproc/stm32_rproc.c b/drivers/remoteproc/stm32_rproc.c
index 6edf9a99e7d3..2f9cb428f40a 100644
--- a/drivers/remoteproc/stm32_rproc.c
+++ b/drivers/remoteproc/stm32_rproc.c
@@ -18,6 +18,7 @@
 #include <linux/pm_wakeirq.h>
 #include <linux/regmap.h>
 #include <linux/remoteproc.h>
+#include <linux/remoteproc_tee.h>
 #include <linux/reset.h>
 #include <linux/slab.h>
 #include <linux/workqueue.h>
@@ -89,6 +90,7 @@ struct stm32_rproc {
 	struct stm32_rproc_mem *rmems;
 	struct stm32_mbox mb[MBOX_NB_MBX];
 	struct workqueue_struct *workqueue;
+	struct of_phandle_args tee_phandle;
 	bool hold_boot_smc;
 	void __iomem *rsc_va;
 };
@@ -226,6 +228,19 @@ static int stm32_rproc_release(struct rproc *rproc)
 	return 0;
 }
 
+static int stm32_rproc_tee_stop(struct rproc *rproc)
+{
+	int err;
+
+	stm32_rproc_request_shutdown(rproc);
+
+	err = rproc_tee_stop(rproc);
+	if (err)
+		return err;
+
+	return stm32_rproc_release(rproc);
+}
+
 static int stm32_rproc_prepare(struct rproc *rproc)
 {
 	struct device *dev = rproc->dev.parent;
@@ -278,6 +293,43 @@ static int stm32_rproc_prepare(struct rproc *rproc)
 	}
 }
 
+static int stm32_rproc_tee_prepare(struct rproc *rproc)
+{
+	struct stm32_rproc *ddata = rproc->priv;
+	int ret;
+
+	ret = rproc_tee_open_session(rproc, &ddata->tee_phandle);
+	if (ret)
+		return ret;
+
+	ret = stm32_rproc_prepare(rproc);
+	if (ret)
+		rproc_tee_close_session(rproc);
+
+	return ret;
+}
+
+static int stm32_rproc_tee_unprepare(struct rproc *rproc)
+{
+	return rproc_tee_close_session(rproc);
+}
+
+static int stm32_rproc_tee_link(struct device *dev, struct device_node *tee_np)
+{
+	struct device_link *link;
+	struct device *tee_dev;
+
+	tee_dev = rproc_tee_get_device(tee_np);
+	if (IS_ERR(tee_dev))
+		return PTR_ERR(tee_dev);
+
+	/* create a managed link with the TEE device ensuring proper cleanup */
+	link = device_link_add(dev, tee_dev, DL_FLAG_AUTOREMOVE_CONSUMER);
+	put_device(tee_dev);
+
+	return link ? 0 : -ENOMEM;
+}
+
 static int stm32_rproc_parse_fw(struct rproc *rproc, const struct firmware *fw)
 {
 	rproc_elf_load_rsc_table_optional(rproc, fw, dev_warn,
@@ -653,6 +705,18 @@ static const struct rproc_ops st_rproc_ops = {
 	.get_boot_addr	= rproc_elf_get_boot_addr,
 };
 
+static const struct rproc_ops st_rproc_tee_ops = {
+	.prepare	= stm32_rproc_tee_prepare,
+	.unprepare	= stm32_rproc_tee_unprepare,
+	.start		= rproc_tee_start,
+	.stop		= stm32_rproc_tee_stop,
+	.kick		= stm32_rproc_kick,
+	.load		= rproc_tee_load_fw,
+	.parse_fw	= rproc_tee_parse_fw,
+	.find_loaded_rsc_table = rproc_tee_find_loaded_rsc_table,
+	.release_fw	= rproc_tee_release_fw,
+};
+
 static const struct of_device_id stm32_rproc_match[] = {
 	{ .compatible = "st,stm32mp1-m4" },
 	{},
@@ -710,58 +774,60 @@ static int stm32_rproc_parse_dt(struct platform_device *pdev,
 		dev_info(dev, "wdg irq registered\n");
 	}
 
-	ddata->rst = devm_reset_control_get_optional(dev, "mcu_rst");
-	if (!ddata->rst) {
-		/* Try legacy fallback method: get the first reset */
-		ddata->rst = devm_reset_control_get_exclusive(dev, NULL);
-	}
-	if (IS_ERR(ddata->rst))
-		return dev_err_probe(dev, PTR_ERR(ddata->rst),
-				     "failed to get mcu_reset\n");
+	if (!ddata->tee_phandle.np) {
+		ddata->rst = devm_reset_control_get_optional(dev, "mcu_rst");
+		if (!ddata->rst) {
+			/* Try legacy fallback method: get the first reset */
+			ddata->rst = devm_reset_control_get_exclusive(dev, NULL);
+		}
+		if (IS_ERR(ddata->rst))
+			return dev_err_probe(dev, PTR_ERR(ddata->rst),
+					     "failed to get mcu_reset\n");
 
-	/*
-	 * Three ways to manage the hold boot
-	 * - using SCMI: the hold boot is managed as a reset
-	 *    The DT "reset-mames" property should be defined with 2 items:
-	 *        reset-names = "mcu_rst", "hold_boot";
-	 * - using SMC call (deprecated): use SMC reset interface
-	 *    The DT "reset-mames" property is optional, "st,syscfg-tz" is required
-	 * - default(no SCMI, no SMC): the hold boot is managed as a syscon register
-	 *    The DT "reset-mames" property is optional, "st,syscfg-holdboot" is required
-	 */
+		/*
+		 * Three ways to manage the hold boot
+		 * - using SCMI: the hold boot is managed as a reset
+		 *    The DT "reset-mames" property should be defined with 2 items:
+		 *        reset-names = "mcu_rst", "hold_boot";
+		 * - using SMC call (deprecated): use SMC reset interface
+		 *    The DT "reset-mames" property is optional, "st,syscfg-tz" is required
+		 * - default(no SCMI, no SMC): the hold boot is managed as a syscon register
+		 *    The DT "reset-mames" property is optional, "st,syscfg-holdboot" is required
+		 */
 
-	ddata->hold_boot_rst = devm_reset_control_get_optional(dev, "hold_boot");
-	if (IS_ERR(ddata->hold_boot_rst))
-		return dev_err_probe(dev, PTR_ERR(ddata->hold_boot_rst),
-				     "failed to get hold_boot reset\n");
+		ddata->hold_boot_rst = devm_reset_control_get_optional(dev, "hold_boot");
+		if (IS_ERR(ddata->hold_boot_rst))
+			return dev_err_probe(dev, PTR_ERR(ddata->hold_boot_rst),
+					     "failed to get hold_boot reset\n");
+
+		if (!ddata->hold_boot_rst && IS_ENABLED(CONFIG_HAVE_ARM_SMCCC)) {
+			/* Manage the MCU_BOOT using SMC call */
+			err = stm32_rproc_get_syscon(np, "st,syscfg-tz", &tz);
+			if (!err) {
+				err = regmap_read(tz.map, tz.reg, &tzen);
+				if (err) {
+					dev_err(dev, "failed to read tzen\n");
+					return err;
+				}
+				ddata->hold_boot_smc = tzen & tz.mask;
+			}
+		}
 
-	if (!ddata->hold_boot_rst && IS_ENABLED(CONFIG_HAVE_ARM_SMCCC)) {
-		/* Manage the MCU_BOOT using SMC call */
-		err = stm32_rproc_get_syscon(np, "st,syscfg-tz", &tz);
-		if (!err) {
-			err = regmap_read(tz.map, tz.reg, &tzen);
+		if (!ddata->hold_boot_rst && !ddata->hold_boot_smc) {
+			/* Default: hold boot manage it through the syscon controller */
+			err = stm32_rproc_get_syscon(np, "st,syscfg-holdboot",
+						     &ddata->hold_boot);
 			if (err) {
-				dev_err(dev, "failed to read tzen\n");
+				dev_err(dev, "failed to get hold boot\n");
 				return err;
 			}
-			ddata->hold_boot_smc = tzen & tz.mask;
 		}
-	}
 
-	if (!ddata->hold_boot_rst && !ddata->hold_boot_smc) {
-		/* Default: hold boot manage it through the syscon controller */
-		err = stm32_rproc_get_syscon(np, "st,syscfg-holdboot",
-					     &ddata->hold_boot);
-		if (err) {
-			dev_err(dev, "failed to get hold boot\n");
-			return err;
-		}
+		err = stm32_rproc_get_syscon(np, "st,syscfg-pdds", &ddata->pdds);
+		if (err)
+			dev_info(dev, "failed to get pdds\n");
 	}
 
-	err = stm32_rproc_get_syscon(np, "st,syscfg-pdds", &ddata->pdds);
-	if (err)
-		dev_info(dev, "failed to get pdds\n");
-
 	*auto_boot = of_property_read_bool(np, "st,auto-boot");
 
 	/*
@@ -812,6 +878,7 @@ static int stm32_rproc_probe(struct platform_device *pdev)
 	struct device *dev = &pdev->dev;
 	struct stm32_rproc *ddata;
 	struct device_node *np = dev->of_node;
+	struct of_phandle_args tee_phandle = {};
 	const char *fw_name;
 	struct rproc *rproc;
 	unsigned int state;
@@ -826,11 +893,34 @@ static int stm32_rproc_probe(struct platform_device *pdev)
 	if (ret < 0 && ret != -EINVAL)
 		return ret;
 
-	rproc = devm_rproc_alloc(dev, np->name, &st_rproc_ops, fw_name, sizeof(*ddata));
-	if (!rproc)
-		return -ENOMEM;
+	if (of_property_present(np, "st,rproc-tee")) {
+		ret = of_parse_phandle_with_fixed_args(np, "st,rproc-tee", 1, 0,
+						       &tee_phandle);
+		if (ret)
+			return dev_err_probe(dev, ret, "failed to parse st,rproc-tee\n");
+
+		if (!of_device_is_available(tee_phandle.np)) {
+			ret = dev_err_probe(dev, -ENODEV, "st,rproc-tee node is disabled\n");
+			goto put_tee_np;
+		}
+
+		ret = stm32_rproc_tee_link(dev, tee_phandle.np);
+		if (ret) {
+			dev_err_probe(dev, ret, "failed to link to the TEE backend\n");
+			goto put_tee_np;
+		}
+	}
+
+	rproc = devm_rproc_alloc(dev, np->name,
+				 tee_phandle.np ? &st_rproc_tee_ops : &st_rproc_ops,
+				 fw_name, sizeof(*ddata));
+	if (!rproc) {
+		ret = -ENOMEM;
+		goto put_tee_np;
+	}
 
 	ddata = rproc->priv;
+	ddata->tee_phandle = tee_phandle;
 
 	rproc_coredump_set_elf_info(rproc, ELFCLASS32, EM_NONE);
 
@@ -846,8 +936,14 @@ static int stm32_rproc_probe(struct platform_device *pdev)
 	if (ret)
 		goto free_rproc;
 
-	if (state == M4_STATE_CRUN)
+	if (state == M4_STATE_CRUN) {
+		if (ddata->tee_phandle.np) {
+			dev_err(dev, "TEE support not yet compatible with attached state\n");
+			ret = -EINVAL;
+			goto free_rproc;
+		}
 		rproc->state = RPROC_DETACHED;
+	}
 
 	rproc->has_iommu = false;
 	ddata->workqueue = create_workqueue(dev_name(dev));
@@ -880,6 +976,8 @@ static int stm32_rproc_probe(struct platform_device *pdev)
 		dev_pm_clear_wake_irq(dev);
 		device_init_wakeup(dev, false);
 	}
+put_tee_np:
+	of_node_put(tee_phandle.np);
 	return ret;
 }
 
@@ -893,6 +991,15 @@ static void stm32_rproc_remove(struct platform_device *pdev)
 		rproc_shutdown(rproc);
 
 	rproc_del(rproc);
+
+	/*
+	 * unprepare() closes the TEE session on shutdown, but a failed stop or
+	 * recovery can leave it open: close it before the rproc is released.
+	 */
+	if (ddata->tee_phandle.np)
+		rproc_tee_close_session(rproc);
+	of_node_put(ddata->tee_phandle.np);
+
 	stm32_rproc_free_mbox(rproc);
 	destroy_workqueue(ddata->workqueue);
 

-- 
2.43.0

