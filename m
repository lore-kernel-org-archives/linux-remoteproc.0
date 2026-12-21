Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.159.48
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797845479;
	b=vd17KEuWZYWxpJNYL8lDE5WZIsXS2G4ylP1mM2MJbW4pGPj/5iesnJxXlZPde6+uP1el
	 lbEsEKapF7HWARwAOJELsX/u7FKemNKPne55/ENqebTY1bbyl/8axmgisk9otEdxOKtaF
	 iuGEbHULchX7s39ew8znyEvgckOFXloDq6hYRBwsLh5aDDcPGw28ONPH9s8ghMMgM/yEV
	 u6dwSrwYy+uxes7bbL6GoFFP08xlR5mXmLo0J2keUVIdkdluTTrWI7DLKCL2K/iMdg/n6
	 4DxYK1rPRVMSiGE8MW91hnt9mZwkZn519qieVaOYeAPjbClev28achPsAZBHARRacYw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797845479;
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
	bh=l5OraI3rFoR0yOMuzSuVYsp9J2xCdE5xIlDInSrXvyg=;
	b=p9YaMtpeQnNrO4R2PklPsC6nR/iywQ1ZspDW2Ok2Eq24zjrIopP/pzlfsunK/seKNWOn
	 8DEFxmEOiYovGUMcnjN4Y+fQs2j0ycqv9OP24t19ZWGLq5S+iTN2jziH/ISJaPEubJn4l
	 YwtIaH67yp5vhh1CgWFpaZsfwoiTiDFxONncCcElSQ9wcLIm75H9SSv8UtEPx1KbVxj7/
	 rvjgdWRROkOWyP1EDlQDoc/2ulyqvJq3ogiooKJz+rKyu9GEZUUsjkxP5HKuGGNtihjNW
	 I5GZYpvF1y7QQqGWSGkw1uxJiIEnQ6PNCPFxDjzOHk1vGsRdY6uz5ijOSD6udFknomw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=foss.st.com;
	spf=pass smtp.mailfrom=foss.st.com;
	dkim=pass header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b="LT3fB4/x";
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.159.48
Received: from OSPPR02CU001.outbound.protection.outlook.com (mail-norwayeastazon11013048.outbound.protection.outlook.com [40.107.159.48])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1D558606A680;
	Mon, 21 Dec 2026 09:31:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1D558606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=foss.st.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=foss.st.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=LT3fB4/x
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=QQEIlVjLewlzwJyBjw9xHzlKTKS+cKGKXR6E4bwPrchi16zLZNOo0sTT0RMG8VFLp2UUiq33SgExvV8t9stAFkjPsntP4Cb1vr7fAF1ACJv3D06ESHEKccnVIKdQgj4lW6IyS+uQvyFkCpdShShW4jbtAGbk/tKK4y3HC6YLJtBtsvZDexVOq106CQxUq7liZTfl9kq39TWnFp+6GV/zh0+xtcZXALZH7MW0sl3vHYJEEcomEBgsqZD79AROtoZH/Bl+fPJdk6pk9Jq36Sy0+URdF1WXn4dxCpseBS+2RtnTQYX2ksbCkzzd7hYXGUtBFprtxrvgadwlPXxJLu0QYg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=l5OraI3rFoR0yOMuzSuVYsp9J2xCdE5xIlDInSrXvyg=;
 b=bUoiQVJF7eYRpzoNH1FzjU6Zv2R/s3AsEC4sCbhQPmcbBHtOWzHnUa3BiQQwAlE3ICU5qjO/LbZHAONHhdGCiQjf60UymK/D4q3IjFeH3OaoMAyqNb+d67k3DrEaThKcjJMXQvi9PIKJ+mViF7NHoSmshNkjyNkhhYgBro4VMR7vmljGPF/jT57cllPAMIDS//HsDa3IhAwOTufsZNyzHVN3C93UH3SJkMnyqXSdCWkDClgwpEZJt9bGctMegs3xsf9clTwJZn68mMvCDnOm/KB4kKMqtmsuKI4XD4GGciqTWZbYbeJGE32QJtL2qPkOm5LDIWbxORCZfTu6D8s2Lw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=fail (sender ip is
 164.130.1.59) smtp.rcpttodomain=kernel.org smtp.mailfrom=foss.st.com;
 dmarc=fail (p=none sp=none pct=100) action=none header.from=foss.st.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=foss.st.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=l5OraI3rFoR0yOMuzSuVYsp9J2xCdE5xIlDInSrXvyg=;
 b=LT3fB4/xnSeBJ+r0gxfSY0QVf5BAUrqknFHMyZn5HgipF4axXcS+8kxh/rEx0epuJ0jQCZnQGXhIk+mdeTFXMlXvQSH5fNk2R15b+2kUbe9IuToXIbdcfZkyQCiZdBYMi4YOiTmj/3yzBDUOPY3vRrJDh+z0XPcuG06e6QvQzR+Ol/6nOlhoPnRasFn5xVmHNqGzcN/RTOe4UjYrC6C4DjZ2xMNtczxKHvvau4MKEZZiCG3T+P9/xsTCnOrXlluq4Ka54vEoh330+SjOBa3X6W4gaqN9Rx5gZ31Z7VSESvgAVDbQA9iLv5HwE5OArbZtKoKRCRAKtTf6th+AZnzhQg==
Received: from DU2PR04CA0201.eurprd04.prod.outlook.com (2603:10a6:10:28d::26)
 by GV1PR10MB7571.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:150:3d::6) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.13; Mon, 21 Dec
 2026 09:31:14 +0000
Received: from DU2PEPF00028D0A.eurprd03.prod.outlook.com
 (2603:10a6:10:28d:cafe::92) by DU2PR04CA0201.outlook.office365.com
 (2603:10a6:10:28d::26) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Mon,
 21 Dec 2026 09:31:14 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=fail (sender IP
 is 164.130.1.59) smtp.mailfrom=foss.st.com; dkim=none (message not signed)
 header.d=none;dmarc=fail action=none header.from=foss.st.com;
Received-SPF: Fail (protection.outlook.com: domain of foss.st.com does not
 designate 164.130.1.59 as permitted sender) receiver=protection.outlook.com;
 client-ip=164.130.1.59; helo=smtpO365.st.com;
Received: from smtpO365.st.com (164.130.1.59) by
 DU2PEPF00028D0A.mail.protection.outlook.com (10.167.242.170) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Mon, 21 Dec 2026 09:31:14 +0000
Received: from STKDAG1NODE2.st.com (10.75.128.133) by smtpo365.st.com
 (10.250.44.71) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Mon, 21 Dec
 2026 10:32:39 +0100
Received: from localhost (10.48.87.127) by STKDAG1NODE2.st.com (10.75.128.133)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Mon, 21 Dec
 2026 10:31:13 +0100
From: Arnaud Pouliquen <arnaud.pouliquen@foss.st.com>
Date: Mon, 21 Dec 2026 10:31:02 +0100
Subject: [PATCH v25 5/6] remoteproc: stm32: Create sub-functions to request
 shutdown and release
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
Message-ID: <20261221-rproc_tee_v23-b4-v25-5-4d6ee8c549af@foss.st.com>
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
X-MS-TrafficTypeDiagnostic: DU2PEPF00028D0A:EE_|GV1PR10MB7571:EE_
X-MS-Office365-Filtering-Correlation-Id: c32303a6-b40a-4a8d-4d45-08df5f452844
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|82310400026|23010399003|1800799024|36860700016|376014|7416014|261021123027099003|261021121427099003|261009223027099003|10067099003|261022105027099003|261028144727099003|261026121527099003|261026140227099003|261102123227099003|11063799006|56012099006|6133799003|921020|22082099003|18002099003;
X-Microsoft-Antispam-Message-Info:
	4t77Twc8Y45E2dQHi+PxG0eKFWmUEz3KcfVEYsFvBJGFMurNgjlrBqn6+iAX63g8H8ls7d3jYWN608mTMV7Ye3OJlhPzkaC4Mpyh6WT+AG/wUFocMXqwO8duEMCX7dHntwbikieaZ+wB/qUBRFJpnDfOOEVxGh3Xd6mfpwbgKY385tJDpK8h9DBr0/9K+lPYB/a7fiffrviHRfrx/ek9BYUbQzU/eSTT/PxPSZq1netEMYVcd7rRm3C64om+BNrZDKME9vWP4p1JgqKyq24HVgeKcHgjLcmmPmXAP0u05eK0Q5VHBPAxQ3jXBwwCK++YGYjPcqHAUjYdtECJUIdl1/i0WJhBl4aRqyKZv+yVI7y3NEsC8P7j/mjFXqWXy7xnE9G+ZzUW43PtVXVO7QxkqSrSjra2BX8wucdarUVTypY+Ny2PiX9VbN+EBHm8nO3wR4iYLGuL2OuvJnT2jSeIl9kuVj7tm1yBv2iBr8S7NEqotB6zSVuITWQA5SSczDXesqo/tv3aZCUykBYEaw+ucjgfszvzsgi9q36VcrU4qg/c+5eFIS61l/oumQZPPEFQGvRXpip6nhlbRA/qtCRM09AQQjdb37SSj2aArD8aIu/Yb6wUIC06NDhGYf8zJkcnJNRFqQOz9jSLZOmBdjRG1C8WTZg4i7xds1EX0ZpuGfsxjPoxBAEptMyO4VHamQLUJL+uqLreTVpQA9lFbph2Kze7Ry+bn6LzuUvRubV/FQWmH5ARczXBlBALshdw9O0j
X-Forefront-Antispam-Report:
	CIP:164.130.1.59;CTRY:IT;LANG:en;SCL:1;SRV:;IPV:CAL;SFV:NSPM;H:smtpO365.st.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(82310400026)(23010399003)(1800799024)(36860700016)(376014)(7416014)(261021123027099003)(261021121427099003)(261009223027099003)(10067099003)(261022105027099003)(261028144727099003)(261026121527099003)(261026140227099003)(261102123227099003)(11063799006)(56012099006)(6133799003)(921020)(22082099003)(18002099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	Mkn35BFFjLDQ365F8VNR8YAf9NhHQCgfhukAQqEQ9WI3Mlv++cfwFc4NlMm+FJfLcQJx6QL42JWz7prjq3yI+HqKFlNPxE1X73sNJoFjahY/+fKUQd86RONOKoQnpKGguuukq7KK41kw7BkThfoVFYe0CFSIZYcF3/QWTZDnQUBTWnysbUG+2Ixz7vy8BVQmIeJeKX3pahN1TamiSc7sG50mN6TjBIBvceYrz8CpF8CYrGSl2FVH8/Q3cH7aMK9HXtWf8rH4bATOUK6qFLuWXdC1w3CYfQh8CBhMOSK1JPOT5R9cfdmxDYYMCjNImaIQf1bmQpzu3cpaWO0wdlaCAF3sHjyk0ENaz32/UhMu+MD0Ea7Wzjg/nAiRr5bzwcaymiA3XDcv5GeHN/NP+hTex9hwhnnG11yZmh9TfpEhDCRyKh+S9yelE/xMyxHBxrK6
X-OriginatorOrg: foss.st.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 21 Dec 2026 09:31:14.1653
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: c32303a6-b40a-4a8d-4d45-08df5f452844
X-MS-Exchange-CrossTenant-Id: 75e027c9-20d5-47d5-b82f-77d7cd041e8f
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=75e027c9-20d5-47d5-b82f-77d7cd041e8f;Ip=[164.130.1.59];Helo=[smtpO365.st.com]
X-MS-Exchange-CrossTenant-AuthSource:
	DU2PEPF00028D0A.eurprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: GV1PR10MB7571

To prepare for the support of TEE remoteproc, create sub-functions
that can be used in both cases, with and without remoteproc TEE support.

Signed-off-by: Arnaud Pouliquen <arnaud.pouliquen@foss.st.com>
---
 drivers/remoteproc/stm32_rproc.c | 82 ++++++++++++++++++++++++----------------
 1 file changed, 49 insertions(+), 33 deletions(-)

diff --git a/drivers/remoteproc/stm32_rproc.c b/drivers/remoteproc/stm32_rproc.c
index 1443a4013d6c..6edf9a99e7d3 100644
--- a/drivers/remoteproc/stm32_rproc.c
+++ b/drivers/remoteproc/stm32_rproc.c
@@ -180,6 +180,52 @@ static int stm32_rproc_mbox_idx(struct rproc *rproc, const unsigned char *name)
 	return -EINVAL;
 }
 
+static void stm32_rproc_request_shutdown(struct rproc *rproc)
+{
+	struct stm32_rproc *ddata = rproc->priv;
+	int err, idx;
+
+	/* Request shutdown of the remote processor */
+	if (rproc->state != RPROC_OFFLINE && rproc->state != RPROC_CRASHED) {
+		idx = stm32_rproc_mbox_idx(rproc, STM32_MBX_SHUTDOWN);
+		if (idx >= 0 && ddata->mb[idx].chan) {
+			err = mbox_send_message(ddata->mb[idx].chan, "detach");
+			if (err < 0)
+				dev_warn(&rproc->dev, "warning: remote FW shutdown without ack\n");
+		}
+	}
+}
+
+static int stm32_rproc_release(struct rproc *rproc)
+{
+	struct stm32_rproc *ddata = rproc->priv;
+	int err = 0;
+
+	/* To allow platform Standby power mode, set remote proc Deep Sleep */
+	if (ddata->pdds.map) {
+		err = regmap_update_bits(ddata->pdds.map, ddata->pdds.reg,
+					 ddata->pdds.mask, 1);
+		if (err) {
+			dev_err(&rproc->dev, "failed to set pdds\n");
+			return err;
+		}
+	}
+
+	/* Update coprocessor state to OFF if available */
+	if (ddata->m4_state.map) {
+		err = regmap_update_bits(ddata->m4_state.map,
+					 ddata->m4_state.reg,
+					 ddata->m4_state.mask,
+					 M4_STATE_OFF);
+		if (err) {
+			dev_err(&rproc->dev, "failed to set copro state\n");
+			return err;
+		}
+	}
+
+	return 0;
+}
+
 static int stm32_rproc_prepare(struct rproc *rproc)
 {
 	struct device *dev = rproc->dev.parent;
@@ -481,17 +527,9 @@ static int stm32_rproc_detach(struct rproc *rproc)
 static int stm32_rproc_stop(struct rproc *rproc)
 {
 	struct stm32_rproc *ddata = rproc->priv;
-	int err, idx;
+	int err;
 
-	/* request shutdown of the remote processor */
-	if (rproc->state != RPROC_OFFLINE && rproc->state != RPROC_CRASHED) {
-		idx = stm32_rproc_mbox_idx(rproc, STM32_MBX_SHUTDOWN);
-		if (idx >= 0 && ddata->mb[idx].chan) {
-			err = mbox_send_message(ddata->mb[idx].chan, "detach");
-			if (err < 0)
-				dev_warn(&rproc->dev, "warning: remote FW shutdown without ack\n");
-		}
-	}
+	stm32_rproc_request_shutdown(rproc);
 
 	err = stm32_rproc_set_hold_boot(rproc, true);
 	if (err)
@@ -503,29 +541,7 @@ static int stm32_rproc_stop(struct rproc *rproc)
 		return err;
 	}
 
-	/* to allow platform Standby power mode, set remote proc Deep Sleep */
-	if (ddata->pdds.map) {
-		err = regmap_update_bits(ddata->pdds.map, ddata->pdds.reg,
-					 ddata->pdds.mask, 1);
-		if (err) {
-			dev_err(&rproc->dev, "failed to set pdds\n");
-			return err;
-		}
-	}
-
-	/* update coprocessor state to OFF if available */
-	if (ddata->m4_state.map) {
-		err = regmap_update_bits(ddata->m4_state.map,
-					 ddata->m4_state.reg,
-					 ddata->m4_state.mask,
-					 M4_STATE_OFF);
-		if (err) {
-			dev_err(&rproc->dev, "failed to set copro state\n");
-			return err;
-		}
-	}
-
-	return 0;
+	return stm32_rproc_release(rproc);
 }
 
 static void stm32_rproc_kick(struct rproc *rproc, int vqid)

-- 
2.43.0

